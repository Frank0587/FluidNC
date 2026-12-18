#include "HotWireMonitor.h"

#include "Report.h"

#include <cstdio>

namespace FluidNC {
    namespace {
        constexpr uint8_t  INA226_ADDRESS        = 0x40;
        constexpr uint8_t  INA226_REG_CONFIG     = 0x00;
        constexpr uint8_t  INA226_REG_BUS_VOLTAGE = 0x02;
        constexpr uint8_t  INA226_REG_CURRENT    = 0x04;
        constexpr uint8_t  INA226_REG_CALIBRATION = 0x05;
        constexpr float    INA226_SHUNT_OHMS     = 0.002f;
        constexpr float    INA226_MAX_CURRENT    = 15.0f;
        constexpr float    INA226_CURRENT_LSB    = INA226_MAX_CURRENT / 32768.0f;
        constexpr uint16_t INA226_CALIBRATION =
            static_cast<uint16_t>(0.00512f / (INA226_CURRENT_LSB * INA226_SHUNT_OHMS));
    }

    Machine::I2CBus* HotWireMonitor::_bus = nullptr;
    bool             HotWireMonitor::_active = false;
    uint32_t         HotWireMonitor::_last_poll_ms = 0;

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

        if (!write_register(INA226_REG_CONFIG, 0x4127)) {
            log_warn("HotWireMonitor: INA226 configuration write failed");
            return;
        }
        if (!write_register(INA226_REG_CALIBRATION, INA226_CALIBRATION)) {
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

    void HotWireMonitor::poll() {
        if (!_active) {
            return;
        }

        uint32_t now = millis();
        if (now - _last_poll_ms < 1000) {
            return;
        }
        _last_poll_ms = now;

        uint16_t bus_raw = 0;
        uint16_t current_raw = 0;
        if (!read_register(INA226_REG_BUS_VOLTAGE, bus_raw) || !read_register(INA226_REG_CURRENT, current_raw)) {
            log_warn("HotWireMonitor: INA226 read failed");
            return;
        }

        float bus_voltage = bus_raw * 0.00125f;
        int16_t signed_current = static_cast<int16_t>(current_raw);
        float current = signed_current * INA226_CURRENT_LSB;

        char message[96];
        snprintf(message, sizeof(message), "[MSG:HotWire: %.2f A | %.2f V]\r\n", current, bus_voltage);
        log_info(message);
    }
}
