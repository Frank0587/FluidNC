// Copyright (c) 2026 - FluidNC contributors
// Use of this source code is governed by a GPLv3 license that can be found in the LICENSE file.

#pragma once

#include "PWMSpindle.h"

#include <atomic>

namespace FluidNC {
    class HotWireMonitor;
}

namespace Spindles {
    class HotWire : public PWM {
    public:
        HotWire(const char* name) : PWM(name) {}

        void init() override;
        void setSpeedfromISR(uint32_t dev_speed) override;
        IsrSpeedFn isr_speed_fn() override;
        void setState(SpindleState state, SpindleSpeed speed) override;
        void poll() override;

        void group(Configuration::HandlerBase& handler) override {
            // @default_for speed_map
            // @default ""
            // @default_note empty; without a custom map, S values are target current in mA, capped at ina226.max_current_amps
            PWM::group(handler);

            // @config control_mode
            // @default 0
            // @tuning per-machine
            // Processvariable for PWM controller (0: Voltage; 1: Iavg; 2: Ieff; 3: Ieff2; ...).
            handler.item("control_mode", _control_mode, 0, 5);

            // @config max_output_voltage
            // @default 12.0
            // @tuning per-machine
            // Maximum hot-wire output voltage, estimated from INA226 bus voltage and PWM duty.
            handler.item("max_output_voltage", _max_output_voltage, 0.0f, 36.0f);

            // @config current_kp
            // @default 10.0
            // @tuning per-machine
            // Proportional gain in PWM percentage points per ampere of current error.
            handler.item("current_kp", _current_kp, 0.0f, 10000.0f);

            // @config current_ki
            // @default 2.0
            // @tuning per-machine
            // Integral gain in PWM percentage points per ampere-second of current error.
            handler.item("current_ki", _current_ki, 0.0f, 10000.0f);
        }

    protected:
        float                 _current_kp = 10.0f;
        float                 _current_ki = 2.0f;
        float                 _max_output_voltage = 12.0f;
        float                 _integral   = 0.0f;
        float                 _max_current_ma = 0.0f;
        uint32_t              _last_update_ms = 0;
        std::atomic<uint32_t> _target_current_ma{0};
        FluidNC::HotWireMonitor* _monitor = nullptr;
        bool                     _ready = false;
        bool                     _enabled = false;
        bool                     _sensor_fault = false;
        uint8_t                  _control_mode = 0;  // 0: Voltage; 1: Iavg; 2: Ieff; 3: Ieff2; ...
        enum {
            control_VoltageSet = 0,
            control_Iavg       = 1,
            control_Ieff       = 2,
            control_Ieff2      = 3,
        };
        float                   _prev1_duty = 0.0f;
        float                   _prev2_duty = 0.0f;
    };
}
