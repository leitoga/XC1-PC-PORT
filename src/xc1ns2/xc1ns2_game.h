// SPDX-License-Identifier: GPL-3.0-or-later
// Xenoblade Chronicles: Definitive Edition - Nintendo Switch 2 Edition: ficha del juego para el runtime.
#pragma once
#include <cstdint>
#include "nxrt/game.h"

void nxrt_register_game_xc1ns2_core();

namespace nxrt::games::xc1ns2 {
const game::Info& data_info();
const game::Info& core_info();
}  // namespace nxrt::games::xc1ns2
