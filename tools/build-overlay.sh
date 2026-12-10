#!/bin/bash
# Builds sbc-port-overlay's preload shim for AArch64 into build-overlay/libspo_preload.so.
# Usage: tools/build-overlay.sh
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
image=slaytheprincess-overlay-build
docker build -q --platform linux/arm64 -t "$image" "$root/docker/overlay" > /dev/null
rm -rf "$root/build-overlay"
mkdir "$root/build-overlay"
docker run --rm --platform linux/arm64 -u "$(id -u):$(id -g)" \
  -v "$root/third_party/sbc-port-overlay:/src:ro" -v "$root/build-overlay:/build" "$image" sh -ec '
    cmake -S /src -B /build -DCMAKE_BUILD_TYPE=Release -DSPO_BUILD_PRELOAD=ON -DSPO_BUILD_TESTS=OFF
    cmake --build /build --target spo_preload -j
    strip --strip-unneeded /build/libspo_preload.so'
ls -l "$root/build-overlay/libspo_preload.so"
