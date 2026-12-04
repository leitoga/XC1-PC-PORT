#!/bin/bash
# Enlaza build/boot/xc1_boot: arranque propio + los 7 modulos traducidos + el runtime nativo (Vulkan/NVN/DLSS 4/Opus/SDL3).
set -euo pipefail
cd "$(dirname "$0")/.."
R=${XC1_RUNTIME_SRC:-$PWD/runtime-src}
G=${XC1_RUNTIME:-$PWD/build/runtime-ngx}
OUT=build/boot; mkdir -p $OUT/obj
INC=(-I "$R/include" -I "$PWD/recomp/include" -I "$PWD/src" -I "$G/_deps"
     -I "$G/_deps/volk-src" -I "$G/_deps/vulkan_headers-src/include" -I "$G/_deps/vma-src/include")
for f in $(pkg-config --cflags-only-I sdl3 2>/dev/null); do INC+=("$f"); done
FL=(-std=c++23 -O2 -w -fno-strict-aliasing -DXC1_DEFAULT_EXEFS="\"$PWD/dump/exefs\"" -DXC1_MODULES_7 -DUNICODE -D_UNICODE)
clang++ "${FL[@]}" "${INC[@]}" -c src/xc1_boot.cpp -o $OUT/obj/xc1_boot.o
clang++ "${FL[@]}" "${INC[@]}" -c src/xc1ns2/xc1ns2_game.cpp -o $OUT/obj/xc1ns2_game.o
clang++ "${FL[@]}" "${INC[@]}" -c src/x1_opus301.cpp -o $OUT/obj/x1_opus301.o
clang++ "${FL[@]}" "${INC[@]}" -c src/x1_audio301.cpp -o $OUT/obj/x1_audio301.o
L=()
for n in nxrt_gfx nxrt nxrt_imgui nxrt_tiling nxrt_volk nxrt_zstd nxrt_astc2bc7; do L+=("$G/lib$n.a"); done
SDL3=$(ls "$G"/_deps/sdl3-build/libSDL3.a 2>/dev/null || ls "$G"/_deps/sdl3-build/*/libSDL3.a 2>/dev/null | head -1)
NGX_LIB=()
if [ -f "$PWD/third_party/ngx-sdk/lib/libnvsdk_ngx.a" ]; then NGX_LIB+=("$PWD/third_party/ngx-sdk/lib/libnvsdk_ngx.a"); fi
clang++ $OUT/obj/xc1_boot.o $OUT/obj/xc1ns2_game.o $OUT/obj/x1_opus301.o $OUT/obj/x1_audio301.o \
  -Wl,--start-group build/lib/nxmod_main.a build/lib/nxmod_sdk.a build/lib/nxmod_subsdk0.a \
  build/lib/nxmod_subsdk1.a build/lib/nxmod_subsdk2.a build/lib/nxmod_subsdk3.a build/lib/nxmod_rtld.a -Wl,--end-group \
  "${L[@]}" "${NGX_LIB[@]}" "$SDL3" $(pkg-config --libs dav1d) ${XC1_EXTRA_LIBS:--lvpx -lvorbis -logg -lopus} -pthread -ldl -lm -rdynamic \
  "-Wl,-Map=$OUT/xc1_boot.map" -o $OUT/xc1_boot
ls -la $OUT/xc1_boot
echo LINK_OK
