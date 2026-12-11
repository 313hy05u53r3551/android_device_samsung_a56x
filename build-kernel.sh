#!/bin/bash
# Build the a56x kernel from source with Kleaf and stage it for the LineageOS build.
# usage: device/samsung/a56x/build-kernel.sh      (run from anywhere; no lunch needed)
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
TOP=${ANDROID_BUILD_TOP:-$(cd "$HERE/../../.." && pwd)}
KSRC=$TOP/kernel/samsung/a56x
DIST=$KSRC/out/a56x/dist
OUT=$HERE/kernel-out
LISTS=$HERE/configs/kernel/modules

( cd "$KSRC" && tools/bazel run --config=mx8855_userdebug //exynos/device/mx/mx8855:a56x_lineage_dist )

rm -rf "$OUT"; mkdir -p "$OUT/modules" "$OUT/dtb"
cp "$DIST/Image" "$DIST/dtbo.img" "$OUT/"
cp "$DIST/s5e8855.dtb" "$OUT/dtb/"
for g in vendor_boot vendor_dlkm system_dlkm; do
  mkdir -p "$OUT/modules/$g"
  : > "$OUT/modules/$g.modules.load"
  while read -r m; do
    [ -n "$m" ] || continue
    [ -f "$DIST/$m" ] || { echo "listed module missing from Kleaf output: $m" >&2; exit 1; }
    cp "$DIST/$m" "$OUT/modules/$g/$m"
    echo "$m" >> "$OUT/modules/$g.modules.load"
  done < "$LISTS/$g.modules.load"
  echo "$g: $(wc -l < "$OUT/modules/$g.modules.load") modules"
done
echo "kernel staged in $OUT"
