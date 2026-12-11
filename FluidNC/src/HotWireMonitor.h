#pragma once

#include "Machine/I2CBus.h"

namespace FluidNC {
    class HotWireMonitor {
    public:
        static void init(Machine::I2CBus* bus);
        static void poll();

    private:
        static bool read_register(uint8_t reg, uint16_t& value);
        static bool write_register(uint8_t reg, uint16_t value);

        static Machine::I2CBus* _bus;
        static bool             _active;
        static uint32_t         _last_poll_ms;
    };
}
