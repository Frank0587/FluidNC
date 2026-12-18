// Copyright (c) 2026 - FluidNC contributors
// Use of this source code is governed by a GPLv3 license that can be found in the LICENSE file.

#include "HotWireSpindle.h"

#include "Machine/MachineConfig.h"
#include "Platform.h"
#include "System.h"

#include <Arduino.h>
#include <algorithm>

namespace Spindles {
    namespace {
        constexpr uint32_t CURRENT_CONTROL_PERIOD_MS = 100;
        constexpr float DEFAULT_POWER_VOLTAGE = 24.0f;
    }

    void HotWire::init() {
        _ready = false;
        _enabled = false;
        _integral = 0.0f;
        _target_current_ma.store(0);
        _sensor_fault = false;

#if MAX_N_I2C
        _monitor = config ? config->_ina226 : nullptr;
#else
        _monitor = nullptr;
#endif
        if (_monitor) {
            if(_control_mode == control_VoltageSet) {
                _max_current_ma = DEFAULT_POWER_VOLTAGE * 1000.0f;
            }else {
                _max_current_ma = _monitor->max_current_amps() * 1000.0f;
            }
            if (_speeds.empty()) {
                linearSpeeds(static_cast<SpindleSpeed>(_max_current_ma), 100.0f);
            }
        } else {
            _max_current_ma = 0.0f;
            log_error(name() << " requires an ina226: section");
        }

        PWM::init();
        _output_pin.setDuty(0);
        _current_pwm_duty = 0;
        is_reversable = false;

        if (!_monitor || _max_current_ma <= 0.0f || !_output_pin.defined()) {
            set_enable(false);
            return;
        }

        setupSpeeds(static_cast<uint32_t>(_max_current_ma));
        _last_update_ms = millis();
        _ready = true;
    }

    void HotWire::setState(SpindleState state, SpindleSpeed speed) {
        if (sys.abort()) {
            return;
        }

        if (!_ready) {
            set_output(0);
            set_enable(false);
            _current_state = SpindleState::Disable;
            return;
        }

        uint32_t target = mapSpeed(state, speed);
        _target_current_ma.store(target);
        _enabled = state != SpindleState::Disable;
        if (!_enabled) {
            _integral = 0.0f;
        }
        _last_update_ms = millis();

        if (_enabled) {
            _sensor_fault = false;
            set_enable(true);
        } else {
            set_output(0);
            set_enable(false);
        }

        _current_state = state;
        _current_speed = speed;
        spindleDelay(state, speed);
    }

    void IRAM_ATTR HotWire::setSpeedfromISR(uint32_t dev_speed) {
        _target_current_ma.store(dev_speed, std::memory_order_relaxed);
    }

    void HotWire::poll() {
        if (!_ready || !_enabled) {
            return;
        }

        uint32_t now = millis();
        uint32_t elapsed_ms = now - _last_update_ms;
        if (elapsed_ms < CURRENT_CONTROL_PERIOD_MS) {
            return;
        }
        _last_update_ms = now;

        float output_percent = 0.0f;
        float target = _target_current_ma.load(std::memory_order_relaxed) / 1000.0f; // target current in amps (or Volts if control mode is voltage set)
        float average_current = 0.0f;
        float bus_voltage = 0.0f;

        if(_control_mode != control_VoltageSet) {
            if (!_monitor->read_measurement(average_current, bus_voltage)) {
                if (!_sensor_fault) {
                    log_warn(name() << " INA226 read failed; heating disabled");
                }
                _sensor_fault = true;
                _enabled = false;
                _integral = 0.0f;
                set_output(0);
                set_enable(false);
                return;
            }
        }

        // if all working, but no Powersupply (e.g. by USB), assume normal voltage to test output
        if (bus_voltage < 0.3f) bus_voltage = DEFAULT_POWER_VOLTAGE;

        switch (_control_mode) {
            case control_VoltageSet: {
                    output_percent = std::clamp(target / DEFAULT_POWER_VOLTAGE * 100.0f, 0.0f, 100.0f);
                }
                break;

            case control_Iavg: {
                    float error = target - average_current;

                    float dt = elapsed_ms / 1000.0f;
                    float proportional = _current_kp * error;
                    float candidate_integral = _integral + _current_ki * error * dt;
                    float unconstrained = proportional + candidate_integral;
                    float max_output_percent = bus_voltage > 0.0f
                                                ? std::min(100.0f, _max_output_voltage / bus_voltage * 100.0f)
                                                : 0.0f;

                    if (!((unconstrained > max_output_percent && error > 0.0f) || (unconstrained < 0.0f && error < 0.0f))) {
                        _integral = candidate_integral;
                    }

                    output_percent = std::clamp(proportional + _integral, 0.0f, max_output_percent);
                }
                break;

            case control_Ieff: {
                    float pwm_fraction = spindle ? spindle->get_current_pwm_fraction() : 0.0f;
                    float effective_current = pwm_fraction > 0.0f ? average_current / std::sqrt(pwm_fraction) : 0.0f;
                    float error = target - effective_current;

                    float dt = elapsed_ms / 1000.0f;
                    float proportional = _current_kp * error;
                    float candidate_integral = _integral + _current_ki * error * dt;
                    float unconstrained = proportional + candidate_integral;
                    float max_output_percent = bus_voltage > 0.0f
                                                ? std::min(100.0f, _max_output_voltage / bus_voltage * 100.0f)
                                                : 0.0f;

                    if (!((unconstrained > max_output_percent && error > 0.0f) || (unconstrained < 0.0f && error < 0.0f))) {
                        _integral = candidate_integral;
                    }

                    output_percent = std::clamp(proportional + _integral, 0.0f, max_output_percent);
                }
                break;

            case control_Ieff2: {
                    float pwm_fraction = spindle ? spindle->get_current_pwm_fraction() : 0.0f;

                    // 1. Wurzel-Mittelung für das 200-ms-Messfenster
                    float sqrt_d_avg = 0.5f * (sqrtf(_prev1_duty) + sqrtf(_prev2_duty));
                    if (sqrt_d_avg < 0.05f) sqrt_d_avg = 0.05f; // Schutz ab D < 0,25 %

                    // 2. Effektivstrom berechnen
                    float effective_current = average_current / sqrt_d_avg;

                    // 3. Regelfehler & I-Anteil
                    float error = target - effective_current;
                    float dt = elapsed_ms / 1000.0f;

                    float proportional = _current_kp * error;
                    float candidate_integral = _integral + _current_ki * error * dt;
                    float unconstrained = proportional + candidate_integral;

                    // 4. Begrenzung (Sicherheitsschutz)
                    float max_output_percent = bus_voltage > 0.0f
                                                ? std::min(100.0f, _max_output_voltage / bus_voltage * 100.0f)
                                                : 0.0f;

                    if (!((unconstrained > max_output_percent && error > 0.0f) || (unconstrained < 0.0f && error < 0.0f))) {
                        _integral = candidate_integral;
                    }
                    output_percent = std::clamp(proportional + _integral, 0.0f, max_output_percent);

                    // 5. Historie weiterschieben
                    _prev2_duty = _prev1_duty;
                    _prev1_duty = pwm_fraction;

                }
                break;

            default:
                log_error(name() << " invalid control mode");
                set_enable(false);
                return;
        }

        uint32_t duty = static_cast<uint32_t>(output_percent * _output_pin.maxDuty() / 100.0f + 0.5f);
        set_output(duty);
    }

    namespace {
        SpindleFactory::InstanceBuilder<HotWire> registration("HotWire");
    }

    static void IRAM_ATTR hotwire_speed_thunk(Spindle* s, uint32_t dev_speed) {
        static_cast<HotWire*>(s)->HotWire::setSpeedfromISR(dev_speed);
    }

    Spindle::IsrSpeedFn HotWire::isr_speed_fn() {
        return hotwire_speed_thunk;
    }
}
