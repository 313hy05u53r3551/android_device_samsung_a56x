# android_device_samsung_a56x

LineageOS 24 (Android 17) device tree for the Samsung Galaxy A56 5G
(SM-A566B).

Base firmware is stock **A566BXXUEDZJ1** (ZJ1). Vendor blobs must come from that
firmware, as other Android 17 firmware versions are untested.

## Related repositories

- Kernel: [android_kernel_samsung_a56x](https://github.com/313hy05u53r3551/android_kernel_samsung_a56x/tree/lineage-24.0) (branch `lineage-24.0`), checked out as `kernel/samsung/a56x`
- LineageOS `android_device_samsung_a55x` was used as the template.

## Building

1. Set up a LineageOS 24 tree:

   ```bash
   mkdir lineage && cd lineage
   repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
   ```

2. Add this device tree and its local manifest, then sync:

   ```bash
   git clone -b lineage-24.0 https://github.com/313hy05u53r3551/android_device_samsung_a56x.git device/samsung/a56x
   mkdir -p .repo/local_manifests
   cp device/samsung/a56x/a56x.local_manifest.xml .repo/local_manifests/
   repo sync -c --no-tags
   ```

   The local manifest adds the kernel repo and the pinned AOSP projects the kernel
   build needs.

3. Apply the patches to the other repos (safe to run again):

   ```bash
   bash device/samsung/a56x/patches/apply.sh
   ```

4. Vendor blobs. They are not in this repo. `proprietary-files.txt`,
   `extract-files.py` and `setup-makefiles.py` are provided to extract them from a
   stock ZJ1 dump into `vendor/samsung/a56x`. This step has not been verified.

5. Build the kernel from source. This must come before the Android build, because
   Android reads the kernel module list when it parses the tree:

   ```bash
   bash device/samsung/a56x/build-kernel.sh
   ```

   It runs the kernel repo's Kleaf target and stages `Image`, `dtbo.img`, the DTB
   and the modules (235 vendor_boot, 60 vendor_dlkm, 78 system_dlkm) into
   `device/samsung/a56x/kernel-out/`.

6. Build the ROM:

   ```bash
   source build/envsetup.sh
   lunch lineage_a56x-cp2a-userdebug
   mka bacon
   ```

   The zip is written to `out/target/product/a56x/`.

## Layout

| Path | What it is |
| --- | --- |
| `BoardConfig.mk`, `BoardConfig8855.mk`, `device.mk`, `lineage_a56x.mk` | Product and board configuration |
| `build-kernel.sh` | Builds the kernel with Kleaf and stages it in `kernel-out/` |
| `configs/kernel/modules/` | Static module load lists for vendor_boot, vendor_dlkm and system_dlkm |
| `configs/vintf/` | Device manifest and framework compatibility matrix |
| `kernel-headers/` | UAPI header that Soong adds automatically for the media codec libraries |
| `hardware/`, `shims/`, `libinit/` | Samsung HAL implementations, shims and init |
| `sepolicy/`, `rro_overlays/`, `include/` | SELinux policy, overlays, headers |
| `patches/` | Patches for other repos (see below) |

## Patches

`patches/` holds changes to other LineageOS repos that this tree needs. `apply.sh`
applies them in order and skips any that are already applied.

| Patch | Repo | Purpose |
| --- | --- | --- |
| `hardware_samsung_slsi-linaro-sbwc-guards.patch` | `hardware/samsung_slsi-linaro/codec2` | Guards for SBWC code paths |
| `hardware_samsung_slsi-linaro-exynos-videodev2-header.patch` | `hardware/samsung_slsi-linaro/exynos` | Adds `videodev2_exynos_media.h`, needed by `libexynosutils` |
| `vendor_lineage-clean-sched-types.patch` | `vendor/lineage` | Fixes scheduler types in the header-cleaning script |

Notes:
- The build uses the prebuilt kernel from build-kernel.sh.
- SELinux is Permissive (need live log denials for writting the allowlist).
