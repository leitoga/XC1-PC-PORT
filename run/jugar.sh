#!/usr/bin/env bash
# Lanza Xenoblade Chronicles: Definitive Edition (Switch 2 Edition) nativo en Linux.
#   - 4K con NVIDIA NGX DLSS 4
#   - Audio nativo Linux por SDL3, Opus de software
#   - Menú de opciones en juego: ESC (o F1)
set -u
cd "$(dirname "$0")" || exit 1

export MANGOHUD=0
export DISABLE_MANGOHUD=1
export NXRT_NVN_FRONT_FACE_MODE=2
export NXRT_NVN_QUAD_SPLIT=16
export NXRT_IPC_STUB_RESULT=0
export XC1_301_BOOTPARAM=1
export XC1_301_VAMM=1
export XC1_301_OPUS=1
export XC1_301_AUDIO=1
export NXRT_SYSTEM_LANGUAGE=${NXRT_SYSTEM_LANGUAGE:-LatinAmericanSpanish}
export NXRT_FS_SAVE_DIR="$PWD/save"
export NXRT_INI="$PWD/nxrt.ini"
export NXRT_AUDIO_SINK=${NXRT_AUDIO_SINK:-auto}

exec ../build/boot/xc1_boot --exefs "$(cd .. && pwd)/dump/exefs" --gfx window "$@"
