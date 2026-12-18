#include "HotWireMonitor.h"

#include "Assertion.h"
#include "Report.h"

namespace FluidNC {
    namespace {
        constexpr uint8_t  INA226_ADDRESS        = 0x40;
        constexpr uint8_t  INA226_REG_CONFIG     = 0x00;
        constexpr uint8_t  INA226_REG_BUS_VOLTAGE = 0x02;
        constexpr uint8_t  INA226_REG_CURRENT    = 0x04;
        constexpr uint8_t  INA226_REG_CALIBRATION = 0x05;
        constexpr uint16_t INA226_CONFIG_VALUE   = 0x45BF;  // 16 samples, 4.156-ms bus and 8.244-ms shunt conversions (~198 ms)

        uint16_t calculate_calibration(float shunt_ohms, float max_current_amps, float& current_lsb) {
            current_lsb = max_current_amps / 32768.0f;
            float calibration_value = 0.00512f / (current_lsb * shunt_ohms);

            if (max_current_amps * shunt_ohms > 0.08192f || calibration_value < 1.0f || calibration_value > 65535.0f) {
                return 0;
            }

            return static_cast<uint16_t>(calibration_value);
        }
    }

    void HotWireMonitor::group(Configuration::HandlerBase& handler) {
        // @config shunt_ohms
        // @default 0.002
        // @tuning per-machine
        // Resistance of the INA226 current-sense shunt, in ohms.
        handler.item("shunt_ohms", _shunt_ohms, 0.000001f, 1.0f);

        // @config max_current_amps
        // @default 15.0
        // @tuning per-machine
        // Maximum expected current used to calculate the current scale and INA226 calibration register.
        handler.item("max_current_amps", _max_current_amps, 0.001f, 1000.0f);
    }

    void HotWireMonitor::validate() {
        float current_lsb = 0.0f;
        Assert(calculate_calibration(_shunt_ohms, _max_current_amps, current_lsb) != 0, "INA226 calibration settings exceed sensor range");
    }

    bool HotWireMonitor::read_register(uint8_t reg, uint16_t& value) {
        uint8_t data[2];
        if (_bus->write(INA226_ADDRESS, &reg, 1) != 1) {
            return false;
        }
        if (_bus->read(INA226_ADDRESS, data, 2) != 2) {
            return false;
        }
        value = (static_cast<uint16_t>(data[0]) << 8) | data[1];
        return true;
    }

    bool HotWireMonitor::write_register(uint8_t reg, uint16_t value) {
        uint8_t data[3] = {
            reg,
            static_cast<uint8_t>(value >> 8),
            static_cast<uint8_t>(value & 0xff),
        };
        return _bus->write(INA226_ADDRESS, data, 3) == 3;
    }

    void HotWireMonitor::init(Machine::I2CBus* bus) {
        _bus = bus;
        _active = false;

        if (!_bus) {
            log_warn("HotWireMonitor: I2C0 is not configured");
            return;
        }

        uint16_t calibration = calculate_calibration(_shunt_ohms, _max_current_amps, _current_lsb);
        if (calibration == 0) {
            log_warn("HotWireMonitor: INA226 calibration settings exceed sensor range");
            return;
        }
        if (!write_register(INA226_REG_CONFIG, INA226_CONFIG_VALUE)) {
            log_warn("HotWireMonitor: INA226 configuration write failed");
            return;
        }
        if (!write_register(INA226_REG_CALIBRATION, calibration)) {
            log_warn("HotWireMonitor: INA226 calibration write failed");
            return;
        }

        uint16_t manufacturer = 0;
        if (read_register(0xfe, manufacturer) && manufacturer == 0x5449) {
            _active = true;
            log_info("HotWireMonitor: INA226 initialized on I2C0");
        } else {
            log_warn("HotWireMonitor: INA226 not found at I2C address 0x40");
        }
    }

    bool HotWireMonitor::read_measurement(float& current, float& bus_voltage) {
        if (!_bus || !_active) {
            return false;
        }

        uint16_t bus_raw = 0;
        uint16_t current_raw = 0;
        if (!read_register(INA226_REG_BUS_VOLTAGE, bus_raw) || !read_register(INA226_REG_CURRENT, current_raw)) {
            return false;
        }

        bus_voltage = bus_raw * 0.00125f;
        int16_t signed_current = static_cast<int16_t>(current_raw);
        current = signed_current * _current_lsb;
        return true;
    }
}
