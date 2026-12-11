#!/usr/bin/env bash
# Apply the a56x patches to the other repos of a LineageOS tree.
# Run from the tree root (or with ANDROID_BUILD_TOP set), after `repo sync`.
# Safe to run more than once: patches that are already applied are skipped.
set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP="${ANDROID_BUILD_TOP:-$PWD}"
rc=0

apply() {
    local patch="$HERE/$1" dir="$TOP/$2"
    if [ ! -d "$dir" ]; then
        echo "MISSING DIR  $2 (is the tree synced?)"; rc=1; return
    fi
    if git -C "$dir" apply --reverse --check "$patch" >/dev/null 2>&1; then
        echo "already applied  $1"
    elif git -C "$dir" apply --check "$patch" >/dev/null 2>&1; then
        git -C "$dir" apply "$patch" && echo "applied          $1 -> $2"
    else
        echo "FAILED           $1 -> $2 (does not apply cleanly)"; rc=1
    fi
}

apply hardware_samsung_slsi-linaro-sbwc-guards.patch              hardware/samsung_slsi-linaro/codec2
apply hardware_samsung_slsi-linaro-exynos-videodev2-header.patch  hardware/samsung_slsi-linaro/exynos
apply vendor_lineage-clean-sched-types.patch                      vendor/lineage

exit $rc
