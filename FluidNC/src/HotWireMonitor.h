#pragma once

#include "Configuration/Configurable.h"
#include "Machine/I2CBus.h"

namespace FluidNC {
    class HotWireMonitor : public Configuration::Configurable {
    public:
        void group(Configuration::HandlerBase& handler) override;
        void validate() override;

        void init(Machine::I2CBus* bus);
        bool read_measurement(float& current, float& bus_voltage);
        float max_current_amps() const { return _max_current_amps; }

    private:
        bool read_register(uint8_t reg, uint16_t& value);
        bool write_register(uint8_t reg, uint16_t value);

        Machine::I2CBus* _bus = nullptr;
        bool             _active = false;
        float            _shunt_ohms = 0.002f;
        float            _max_current_amps = 15.0f;
        float            _current_lsb = 0.0f;
    };
}
