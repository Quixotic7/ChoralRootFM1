#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-only
# The emulator's firmware side as standalone WebAssembly modules, for tests only (no page, nothing published; the
# browser emulator left in 3y327: https://remotefm1.com/?fw=choralroot plays ChoralRoot in the browser):
#   sh tools/emu/wasm/build_wasm.sh
#   -> build/emu-wasm/choralroot.wasm         the FM-1's: web/test_layout.mjs compares the layout viewer's frames with
#                                             its LCD, tools/layout/emu_sheet.mjs draws from it
#   -> build/emu-wasm/choralroot-smk37.wasm   the SMK-37's (SMK37.md, tools/emu/emu_smk_hal.h): the BOARD_SMK37 firmware
#                                             on a modelled SMK-37 panel, run by tools/emu/wasm/test_smk.mjs
# Needs emcc (the Emscripten SDK: ~/emsdk/emsdk_env.sh is sourced when emcc is not on the PATH) and the firmware's
# generated headers (build/gen: the generate step of tools/build.py runs when they are missing, as build.sh does).
# The version is firmware/src/choralroot.c's FELUCCA_VERSION ("... -smk37" for the SMK-37's).
set -e
ROOT=$(cd "$(dirname "$0")/../../.." && pwd)
cd "$ROOT"
# P5's factory header follows the shipped list (assets/prophet5-factory/shipped.txt; written only when its text changes)
[ -d build/gen ] && python3 tools/gen_prophet_factory.py build/gen/melodee_prophet_factory.h >/dev/null
# the compiled layouts follow their designs (tools/gen_layout.py; written only when its text changes)
[ -d build/gen ] && python3 tools/gen_layout.py build/gen/cr_layouts.h >/dev/null
if ! command -v emcc >/dev/null 2>&1; then
    for e in "${EMSDK:-}/emsdk_env.sh" "$HOME/emsdk/emsdk_env.sh"; do
        [ -f "$e" ] && { . "$e" >/dev/null 2>&1; break; }
    done
fi
command -v emcc >/dev/null 2>&1 || { echo "emcc not found: install the Emscripten SDK (~/emsdk)"; exit 1; }
export DYLD_FALLBACK_LIBRARY_PATH=/opt/homebrew/lib${DYLD_FALLBACK_LIBRARY_PATH:+:$DYLD_FALLBACK_LIBRARY_PATH}
for h in ui_fonts.h ui_icons.h ui_keycaps.h ui_palettes.h felucca_tables.h felucca_fm6.h felucca_samples.h cr_fonts.h cr_layouts.h; do
    if [ ! -f "build/gen/$h" ]; then
        echo "build/gen/$h missing: running the generate step (tools/build.py)"
        python3 tools/build.py
        break
    fi
done
VER=$(sed -n 's/^#define FELUCCA_VERSION "\(.*\)".*/\1/p' firmware/src/choralroot.c | head -1)   # (.*: the line's comment
                                                                                          # is not the version's)
OUT=build/emu-wasm
W=tools/emu/wasm
mkdir -p "$OUT"
# the firmware unit as build.sh builds it (warnings off: the firmware's own code), single-threaded, no JS runtime;
# through tests/hostcc.sh: compiled again only when the command (the version is in it) or a file it was compiled from
# has changed (hashes, not dates; HOSTCC_FORCE=1: always)
wasm() {   # wasm FILE VERSION [flags]
    f=$1 v=$2
    shift 2
    sh tests/hostcc.sh emcc -O2 -w -std=gnu11 -I$W/compat -Ibuild/gen -Ifirmware/src -DEMU_WEB "$@" \
        "-DFELUCCA_VERSION=\"$v\"" --no-entry -sSTANDALONE_WASM -sFILESYSTEM=0 -sSTACK_SIZE=1048576 \
        -sINITIAL_MEMORY=33554432 -o "$OUT/$f" $W/emu_web.c
    printf 'emu-wasm: %-28s %8d B (%s)\n' "$OUT/$f" "$(wc -c < "$OUT/$f")" "$v"
}
wasm choralroot.wasm "$VER"
wasm choralroot-smk37.wasm "$VER-smk37" -DEMU_SMK37=1 -DBOARD_SMK37=1
