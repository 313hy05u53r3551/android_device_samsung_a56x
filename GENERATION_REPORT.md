# Generation report: a56x

Template: `/home/fr0z3nw173r/src/android_device_samsung_a55x` (a55x, platform `s5e8845`, model `SM-A556B`)
Stock: `/home/fr0z3nw173r/fw/SM-A566B_AP`, platform `s5e8855`, model `SM-A566B`

## Values derived from stock (written to BoardConfig.mk)
- `BOARD_SUPER_PARTITION_SIZE` = `14680064000`
- `BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_ODMIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE` = `erofs`
- `BOARD_BOOTIMAGE_PARTITION_SIZE` = `67108864`
- `BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE` = `16777216`
- `BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE` = `117440512`
- `BOARD_DTBOIMG_PARTITION_SIZE` = `8388608`
- `BOARD_BOOT_HEADER_VERSION` = `4`
- `BOARD_KERNEL_PAGESIZE` = `2048`
- `BOARD_KERNEL_BASE` = `0x10000000`
- `BOARD_KERNEL_OFFSET` = `0x00008000`
- `BOARD_RAMDISK_OFFSET` = `0x0`
- `BOARD_KERNEL_TAGS_OFFSET` = `0x0`
- `BOARD_DTB_OFFSET` = `0x1f00000`
- `BOARD_KERNEL_CMDLINE` = `panic_on_warn=0 bootconfig loop.max_part=7`
- `BOARD_BOOTCONFIG` = `buildtime_bootconfig=enable androidboot.serialconsole=0`
- `VENDOR_SECURITY_PATCH` = `2026-10-05`
- `TARGET_BOARD_PLATFORM` = `s5e8855`
- `TARGET_BOOTLOADER_BOARD_NAME` = `s5e8855`
- `BOARD_GROUP_BASIC_SIZE` = `14675869696`
- `BOARD_GROUP_BASIC_PARTITION_LIST` = `system odm product system_dlkm system_ext vendor vendor_dlkm`
- `BOARD_PREBUILT_DTBOIMAGE` = `$(DEVICE_PATH)/prebuilt/dtbo.img`
- `BOARD_PREBUILT_DTBIMAGE_DIR` = `$(DEVICE_PATH)/prebuilt/dtb`

Partition sizes of boot/init_boot/vendor_boot/dtbo come from image file sizes; verify them against the real partition sizes (`blockdev --getsize64` on device).

## Boot header info
- boot: `{'boot magic': 'ANDROID!', 'kernel_size': '38976000', 'ramdisk size': '0', 'os version': 'None', 'os patch level': 'None', 'boot image header version': '4', 'command line args': '', 'boot.img signature size': '0'}`
- vendor_boot: `{'boot magic': 'VNDRBOOT', 'vendor boot image header version': '4', 'page size': '0x00000800', 'kernel load address': '0x10008000', 'ramdisk load address': '0x10000000', 'vendor ramdisk total size': '52063560', 'vendor command line args': 'panic_on_warn=0 bootconfig loop.max_part=7', 'kernel tags load address': '0x10000000', 'product name': 'SRPXH01A014', 'vendor boot image header size': '2128', 'dtb size': '273360', 'dtb address': '0x0000000011f00000', 'vendor ramdisk table size': '324', 'vendor ramdisk table': '[', 'vendor_ramdisk00': '{', 'size': '20564958', 'offset': '31498602', 'type': '0x3', 'name': '16K', 'board_id': '[', 'vendor_ramdisk01': '{', 'vendor_ramdisk02': '{', 'vendor bootconfig size': '56'}`

## Platform name candidates
- ro.board.platform: `erd8855`
- ro.product.board: `s5e8855`
- vendor_boot fstab suffix: `s5e8855`
- vendor/lib64/hw suffix: `s5e8855`
- chosen (file names and TARGET_BOARD_PLATFORM): `s5e8855`

## vendor_boot ramdisk fragments
- vendor_ramdisk00: type `0x1`, name `None`, size `24285951`
- vendor_ramdisk01: type `0x3`, name `dlkm`, size `7212651`
- vendor_ramdisk02: type `0x3`, name `16K`, size `20564958`
- bootconfig: `buildtime_bootconfig=enable
androidboot.serialconsole=0`

## Template substitutions applied
- `SM-A556B` -> `SM-A566B`: 10 occurrences
- `s5e8845` -> `s5e8855`: 27 occurrences
- `a55x` -> `a56x`: 60 occurrences
- `A55X` -> `A56X`: 0 occurrences
- `8845` -> `8855`: 4 occurrences
- `A55` -> `A56`: 28 occurrences

Digits-only substitutions can hit unrelated numbers; skim the diff.

## SoC board config (hardware/samsung_slsi-linaro/config)
- ported BoardConfig8845.mk -> BoardConfig8855.mk (kernel version 6.6); BoardConfig.mk now includes $(DEVICE_PATH)/BoardConfig8855.mk

## Duplicate destinations commented out in proprietary-files.txt: 25

## Auto-remapped to the stock equivalent (28) - already applied to proprietary-files.txt
- `vendor/lib64/lib_SoundAlive_play_plus_ver600.so` -> `vendor/lib64/lib_SoundAlive_play_plus_ver900.so` (same name, different version/date number (verify))
- `vendor/lib64/lib_SoundBooster_ver2000.so` -> `vendor/lib64/lib_SoundBooster_ver2060.so` (same name, different version/date number (verify))
- `vendor/firmware/OD_V3.4.10_11_17_QVGA_ROSE_ENN_BGRA.nnc` -> `vendor/firmware/OD_V3.4.10_11_14_QVGA_SANTA_ENN_BGRA.nnc` (same name, different version/date number (verify))
- `vendor/firmware/OD_V3.5.3_06_12_VGA_ROSE_ENN_BGRA.nnc` -> `vendor/firmware/OD_V3.5.3_11_14_VGA_SANTA_ENN_BGRA.nnc` (same name, different version/date number (verify))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/gps.rose.sh` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/bin/gps.santa.sh` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/init.gps.rose.apex.sh.rc` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/init.gps.santa.apex.sh.rc` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/vendor.samsung.hardware.gnss.lsi.rose-service.rc` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/vendor.samsung.hardware.gnss.santa-service.rc` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/gnss_aidl_lib.so` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/lib64/gnss_aidl_lib.so` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/libwrappergps.so` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/lib64/libwrappergps.so` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/vendor.samsung.hardware.gnss-V3-ndk.so` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/lib64/vendor.samsung.hardware.gnss-V4-ndk.so` (same name, different version/date number (verify))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/gpsd_K44` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/bin/gpsd_K45` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/vendor.samsung.hardware.gnss.lsi.rose-service` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/bin/vendor.samsung.hardware.gnss.santa-service` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.cfg` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/cfg/gps.santa.cfg` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.debug.cfg` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/cfg/gps.santa.debug.cfg` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.issuetracker.cfg` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/cfg/gps.santa.issuetracker.cfg` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/ca.pem` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/ca.pem` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/firmware/firmware_signed_a56xnaxx.bin` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/firmware/firmware_signed_a56xnaxx.bin` (GNSS rose->santa (K44->K45))
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/firmware/firmware_signed_a56xnsxx.bin` -> `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/firmware/firmware_signed_a56xnsxx.bin` (GNSS rose->santa (K44->K45))
- `vendor/etc/nfc/sec_s3nsen6_hwreg.bin` -> `vendor/etc/nfc/sec_s3nrn6h_hwreg.bin` (NFC chip s3nsen6 -> s3nrn6h (stock names; verify))
- `vendor/etc/nfc/sec_s3nsen6_swreg.bin` -> `vendor/etc/nfc/sec_s3nrn6h_swreg.bin` (NFC chip s3nsen6 -> s3nrn6h (stock names; verify))
- `vendor/firmware/nfc/sec_s3nsen6_firmware.bin` -> `vendor/firmware/nfc/sec_s3nrn6h_firmware.bin` (NFC chip s3nsen6 -> s3nrn6h (stock names; verify))
- `vendor/etc/vintf/manifest/vendor.samsung.hardware.radio_manifest_2_34.xml` -> `vendor/etc/vintf/manifest/vendor.samsung.hardware.radio_manifest_2_202404.xml` (radio vintf manifest version 2_34 -> 2_202404)
- `vendor/etc/vintf/manifest/vendor.samsung.hardware.sehradio_manifest_2_34.xml` -> `vendor/etc/vintf/manifest/vendor.samsung.hardware.sehradio_manifest_2_202404.xml` (radio vintf manifest version 2_34 -> 2_202404)
- `vendor/firmware/RTP_1.bin` -> `vendor/firmware/RTP1_RTP.bin` (haptic RTP file naming RTP_<n>.bin -> RTP<n>_RTP.bin (verify))
- `vendor/firmware/RTP_2.bin` -> `vendor/firmware/RTP2_RTP.bin` (haptic RTP file naming RTP_<n>.bin -> RTP<n>_RTP.bin (verify))
- `vendor/firmware/RTP_41.bin` -> `vendor/firmware/RTP41_RTP.bin` (haptic RTP file naming RTP_<n>.bin -> RTP<n>_RTP.bin (verify))
- `vendor/firmware/RTP_5.bin` -> `vendor/firmware/RTP5_RTP.bin` (haptic RTP file naming RTP_<n>.bin -> RTP<n>_RTP.bin (verify))
- `vendor/lib64/libcryptx.so` -> `vendor/lib64/libcrypto.so:vendor/lib64/libcryptx.so` (stock ships the vendor-private libcrypto.so; copied under the name the fixups expect (verify))

## No equivalent found, left commented out (28) - nearest stock names in the same directory
- `vendor/lib64/libSamsungPostProcessConvertor.so`: `vendor/lib64/libSamsngPowerHal.so`, `vendor/lib64/libSamsungHyper.so`, `vendor/lib64/lib_samsung_profiler.so`
- `vendor/lib64/lib_SoundAlive_SRC384_ver330.so`: `vendor/lib64/lib_SoundAlive_3DPosition_ver202.so`, `vendor/lib64/lib_SoundAlive_AlbumArt_ver105.so`, `vendor/lib64/lib_SoundAlive_play_plus_ver900.so`
- `vendor/lib64/lib_soundaliveresampler.so`: `vendor/lib64/libspeexresampler.so`, `vendor/lib64/lib_SoundAlive_play_plus_ver900.so`, `vendor/lib64/lib_SoundAlive_AlbumArt_ver105.so`
- `vendor/firmware/abox_solution_rev00.conf`: `vendor/firmware/abox_solution.conf`, `vendor/firmware/abox_system.conf`, `vendor/firmware/abox_tplg.conf`
- `vendor/firmware/abox_solution_ti.conf`: `vendor/firmware/abox_solution.conf`, `vendor/firmware/abox_system.conf`, `vendor/firmware/abox_tplg.conf`
- `vendor/firmware/dax_param.bin`: `vendor/firmware/abox_tplg.bin`, `vendor/firmware/rear3_dualcal_param.bin`, `vendor/firmware/spkamp.bin`
- `vendor/firmware/param_ti.bin`: `vendor/firmware/spkamp.bin`, `vendor/firmware/pablo_icpufw.bin`, `vendor/firmware/avsyncmix.bin`
- `vendor/firmware/tfa9878.bin`: `vendor/firmware/vts.bin`, `vendor/firmware/aw882xx_acf.bin`, `vendor/firmware/txse2.bin`
- `vendor/firmware/tfa98xx.cnt`
- `vendor/firmware/tismartpa_driver_tuning.bin`
- `vendor/firmware/setfile_gn5.bin`: `vendor/firmware/setfile_gc05a3.bin`, `vendor/firmware/setfile_3lc.bin`, `vendor/firmware/setfile_imx258.bin`
- `vendor/firmware/setfile_imx616.bin`: `vendor/firmware/setfile_imx906.bin`, `vendor/firmware/setfile_imx823.bin`, `vendor/firmware/setfile_imx258.bin`
- `vendor/lib64/libHDRMetaGenerator.so`: `vendor/lib64/libepicoperator.so`, `vendor/lib64/libenn_cpu_operators.so`, `vendor/lib64/libbt-vendor.so`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/etc/dqe/DQE_coef_data.xml`: `vendor/etc/dqe/calib_data_atc.xml`, `vendor/etc/dqe/calib_data_bypass.xml`, `vendor/etc/dqe/hlgLut_Default.xml`
- `vendor/etc/dqe/calib_data_colormode0_off.xml`: `vendor/etc/dqe/calib_data_colormode0.xml`, `vendor/etc/dqe/calib_data_colormode0_s6e3fc5_a56x_off.xml`, `vendor/etc/dqe/calib_data_colormode0_s6e3fc5_a56x.xml`
- `vendor/lib64/libegis_fp_normal_sensor_test.so`: `vendor/lib64/libsfp_sensor.so`, `vendor/lib64/libexynos_sensor_interface.so`, `vendor/lib64/libeis_core.so`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/tee/00000000-0000-0000-0000-46494e474552`: `vendor/tee/00000000-0000-0000-0000-46494e474502`, `vendor/tee/00000000-0000-0000-0000-42494f535542`, `vendor/tee/00000000-0000-0000-0000-4d704e434954`
- `vendor/firmware/tee/A566EXXSABYI4/driver/00000000-0000-0000-0000-494363447256`
- `vendor/firmware/tee/A566EXXSABYI4/driver/00000000-0000-0000-0000-53626f786476`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-0053545354ab`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-46494e474552`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-474154454b45`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-4b45594d5354`
- `vendor/firmware/RTP_119.bin`: `vendor/firmware/RTP19_RTP.bin`, `vendor/firmware/RTP11_RTP.bin`, `vendor/firmware/RTP111_RTP.bin`
- `vendor/firmware/RTP_124.bin`: `vendor/firmware/RTP24_RTP.bin`, `vendor/firmware/RTP14_RTP.bin`, `vendor/firmware/RTP12_RTP.bin`

## extract-files.py fixup regexes rewritten rose->santa / K44->K45 (12) - check against the stock files
- `.regex_replace('apex/com.samsung.android.gnss.lsi.rose', 'vendor')` -> `.regex_replace('apex/com.samsung.android.gnss.lsi.santa', 'vendor')`
- `.regex_replace('bin/gpsd_K44', 'bin/hw/gpsd_K44')` -> `.regex_replace('bin/gpsd_K45', 'bin/hw/gpsd_K45')`
- `.regex_replace('gps.rose', 'gps')` -> `.regex_replace('gps.santa', 'gps')`
- `.regex_replace('gps.rose.dcm', 'gps.dcm')` -> `.regex_replace('gps.santa.dcm', 'gps.dcm')`
- `.regex_replace('gps.rose.kdi', 'gps.kdi')` -> `.regex_replace('gps.santa.kdi', 'gps.kdi')`
- `'vendor/bin/hw/gpsd_K44': blob_fixup()` -> `'vendor/bin/hw/gpsd_K45': blob_fixup()`
- `'vendor/etc/init/init.gps.rose.rc',` -> `'vendor/etc/init/init.gps.santa.rc',`
- `.regex_replace('apex/com.samsung.android.gnss.lsi.rose', 'vendor')` -> `.regex_replace('apex/com.samsung.android.gnss.lsi.santa', 'vendor')`
- `.regex_replace('gps.rose.dcm.cfg', 'gps.dcm.cfg')` -> `.regex_replace('gps.santa.dcm.cfg', 'gps.dcm.cfg')`
- `.regex_replace('gps.rose.sh', 'gps.sh')` -> `.regex_replace('gps.santa.sh', 'gps.sh')`
- `.regex_replace('.lsi.rose', ''),` -> `.regex_replace(r'\.(lsi\.)?santa(?=-service)', ''),`
- `apex_path = os.path.join(sys.argv[1], 'vendor/apex/com.samsung.android.gnss.lsi.rose.signed')` -> `apex_path = os.path.join(sys.argv[1], 'vendor/apex/com.samsung.android.gnss.lsi.santa.signed')`

## extract-files.py fixups auto-remapped (0)
- none

## (raw list) Blobs in proprietary-files.txt missing from stock (56)
- `vendor/lib64/libSamsungPostProcessConvertor.so`
- `vendor/lib64/lib_SoundAlive_SRC384_ver330.so`
- `vendor/lib64/lib_SoundAlive_play_plus_ver600.so`
- `vendor/lib64/lib_SoundBooster_ver2000.so`
- `vendor/lib64/lib_soundaliveresampler.so`
- `vendor/firmware/abox_solution_rev00.conf`
- `vendor/firmware/abox_solution_ti.conf`
- `vendor/firmware/dax_param.bin`
- `vendor/firmware/param_ti.bin`
- `vendor/firmware/tfa9878.bin`
- `vendor/firmware/tfa98xx.cnt`
- `vendor/firmware/tismartpa_driver_tuning.bin`
- `vendor/firmware/setfile_gn5.bin`
- `vendor/firmware/setfile_imx616.bin`
- `vendor/lib64/libHDRMetaGenerator.so`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/etc/dqe/DQE_coef_data.xml`
- `vendor/etc/dqe/calib_data_colormode0_off.xml`
- `vendor/firmware/OD_V3.4.10_11_17_QVGA_ROSE_ENN_BGRA.nnc`
- `vendor/firmware/OD_V3.5.3_06_12_VGA_ROSE_ENN_BGRA.nnc`
- `vendor/lib64/libegis_fp_normal_sensor_test.so`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/gps.rose.sh`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/init.gps.rose.apex.sh.rc`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/vendor.samsung.hardware.gnss.lsi.rose-service.rc`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/gnss_aidl_lib.so`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/libwrappergps.so`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/lib64/vendor.samsung.hardware.gnss-V3-ndk.so`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/gpsd_K44`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/bin/vendor.samsung.hardware.gnss.lsi.rose-service`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.cfg`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.debug.cfg`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/cfg/gps.rose.issuetracker.cfg`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/ca.pem`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/firmware/firmware_signed_a56xnaxx.bin`
- `vendor/apex/com.samsung.android.gnss.lsi.rose.signed/etc/firmware/firmware_signed_a56xnsxx.bin`
- `vendor/etc/nfc/sec_s3nsen6_hwreg.bin`
- `vendor/etc/nfc/sec_s3nsen6_swreg.bin`
- `vendor/firmware/nfc/sec_s3nsen6_firmware.bin`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/firmware/tsp/gt9895_a56x.bin`
- `vendor/etc/vintf/manifest/vendor.samsung.hardware.radio_manifest_2_34.xml`
- `vendor/etc/vintf/manifest/vendor.samsung.hardware.sehradio_manifest_2_34.xml`
- `vendor/tee/00000000-0000-0000-0000-46494e474552`
- `vendor/firmware/tee/A566EXXSABYI4/driver/00000000-0000-0000-0000-494363447256`
- `vendor/firmware/tee/A566EXXSABYI4/driver/00000000-0000-0000-0000-53626f786476`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-0053545354ab`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-46494e474552`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-474154454b45`
- `vendor/firmware/tee/A566EXXSABYI4/00000000-0000-0000-0000-4b45594d5354`
- `vendor/firmware/RTP_1.bin`
- `vendor/firmware/RTP_119.bin`
- `vendor/firmware/RTP_124.bin`
- `vendor/firmware/RTP_2.bin`
- `vendor/firmware/RTP_41.bin`
- `vendor/firmware/RTP_5.bin`
- `vendor/lib64/libcryptx.so`

## extract-files.py fixups pointing at files missing from stock (0)
- none

## Stock vendor/odm files named after the device/platform but NOT in proprietary-files.txt (9)
- `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/firmware/firmware_signed_a56xskt.bin`
- `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/firmware/firmware_signed_a56xzc.bin`
- `vendor/apex/com.samsung.android.gnss.lsi.santa.signed/etc/firmware/firmware_signed_a56xzh.bin`
- `vendor/etc/dqe/calib_data_atc_s6e3fc5_a56x.xml`
- `vendor/etc/dqe/calib_data_colormode0_s6e3fc5_a56x_off.xml`
- `vendor/etc/dqe/calib_data_colormode0_s6e3fc5_a56x_srgb_dither_truncate.xml`
- `vendor/firmware/tsp_goodix/gt9916k_a56x.bin`
- `vendor/lib64/hw/gatekeeper.s5e8855.so`
- `vendor/overlay/framework-res__a56xnaxx__auto_generated_rro_vendor.apk`

## Vendor apexes unpacked
- `vendor/com.android.hardware.audio.exynos`: already extracted
- `vendor/com.android.hardware.cas.lazy`: already extracted
- `vendor/com.android.hardware.drm.clearkey`: already extracted
- `vendor/com.google.android.widevine.nonupdatable`: already extracted
- `vendor/com.samsung.android.authfw.ta.preload`: already extracted
- `vendor/com.samsung.android.biometrics.face.signed`: already extracted
- `vendor/com.samsung.android.biometrics.fingerprint.signed`: already extracted
- `vendor/com.samsung.android.camera.unihal.signed`: already extracted
- `vendor/com.samsung.android.gnss.lsi.santa.signed`: already extracted
- `vendor/com.samsung.android.media.swcodec.vendor.signed`: already extracted
- `vendor/com.samsung.android.rild.signed`: already extracted
- `vendor/com.samsung.android.sfa.signed`: already extracted
- `vendor/com.samsung.android.vital.signed`: already extracted

Template apex names with a likely stock replacement (same naming, different chip family):
- `com.samsung.android.gnss.lsi.rose.signed` -> `com.samsung.android.gnss.lsi.santa.signed`

## Which platform name do the stock vendor/odm scripts use?
- mentions in vendor/odm etc/ and bin/: `erd8855` x5, `s5e8855` x10
- files using the `ro.board.platform` property (0 uses): none
- device.mk PRODUCT_SHIPPING_API_LEVEL set from `ro.product.first_api_level` = `35`
- lineage_a56x.mk: no system build.prop in the dump

## Live recon (phone) cross-check

### Partition sizes (phone `blockdev --getsize64` vs firmware image)
- `BOARD_BOOTIMAGE_PARTITION_SIZE`: firmware `67108864`, phone `boot_a` = `67108864` -> match
- `BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE`: firmware `16777216`, phone `init_boot_a` = `16777216` -> match
- `BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE`: firmware `117440512`, phone `vendor_boot_a` = `117440512` -> match
- `BOARD_DTBOIMG_PARTITION_SIZE`: firmware `8388608`, phone `dtbo_a` = `8388608` -> match
- `BOARD_SUPER_PARTITION_SIZE`: firmware `14680064000`, phone `super` = `14680064000` -> match

### Firmware on the phone vs the firmware dump
- `ro.vendor.build.security_patch`: dump `2026-10-05`, phone `2026-05-05` -> DIFFERENT
- `ro.vendor.build.fingerprint`: dump `samsung/a56xnaxx/a56x:15/AP3A.240905.015.A2/A566BXXUEDZJ1:user/release-keys`, phone `samsung/a56xnaxx/a56x:15/AP3A.240905.015.A2/A566BXXSACZE2:user/release-keys` -> DIFFERENT
- `ro.build.version.incremental`: dump `A566BXXUEDZJ1`, phone `A566BXXSACZE2` -> DIFFERENT
- `ro.build.fingerprint`: dump `None`, phone `samsung/a56xnaeea/a56x:16/BP4A.251205.006/A566BXXSACZE2_OXMACZE2:user/release-keys` -> DIFFERENT

### Platform name, api levels
- `ro.board.platform` = `erd8855`
- `ro.hardware` = `s5e8855`
- `ro.product.board` = `s5e8855`
- `ro.product.first_api_level` = `35`
- `ro.board.api_level` = `202404`
- `ro.board.first_api_level` = `202404`
- `ro.vendor.api_level` = `202404`
- `ro.product.cpu.pagesize.max` = `16384`
- `dalvik.vm.isa.arm64.variant` = `cortex-a76`
- `ro.opengles.version` = `196610`
- `ro.sf.lcd_density` = `450`
- `hwservicemanager.disabled` = `true`

### Mounts on the phone that no fstab from the firmware mentions
- `/efs`: `ext4` on `/dev/block/by-name/sec_efs` (`rw,seclabel,nosuid,nodev,noatime,journal_checksum,noauto_da_alloc`)
- `/omr`: `ext4` on `/dev/block/by-name/omr` (`rw,seclabel,nosuid,nodev,noatime,journal_checksum,noauto_da_alloc`)

### Kernel modules loaded on the phone vs modules in the firmware
- phone: 370 loaded; firmware: 391 .ko files
- loaded on the phone but no .ko in the firmware (built into the kernel, or loaded by KernelSU): kernelsu, tls
- .ko in the firmware never loaded at the snapshot (23): first 40: clk_gate_test, clk_test, dev_addr_lists_test, ext4_inode_test, fat_test, hid_uclogic_test, iio_test_format, input_test, kunit, kunit_example_test, kunit_test, lib_test, mac80211, ptp_kvm, regmap_kunit, regmap_ram, regmap_raw_ram, scsc_bt_16k, soc_topology_test, soc_utils_test, time_test, wonder, zram

### Kernel cmdline supplied by the bootloader, not in the boot header
- stack_depot_disable=on cgroup_disable=pressure kasan.stacktrace=off kvm-arm.mode=protected ioremap_guard clk_ignore_unused clocksource=arch_sys_counter arm64.nomte rcupdate.rcu_expedited=1 swiotlb=noforce firmware_class.path=/vendor/firmware cpufreq.default_governor=energy_aware kvm-arm.protected_modules=exynos-pkvm-module,exynos-pkvm-s2mpu-module restrict_cma_redirect memblock_memsize=procfs fault_around_bytes=32768 kswapd_cpumask=0x7f kcompactd_cpumask=0x7f raise_min_free_kbytes=false transparent_hugepage=never cgroup.memory=nokmem,nosocket sgpu.lockup_timeout=10000 sgpu.mcbp=0 workqueue.panic_on_stall=2 oops=panic nowatchdog
- `androidboot.boot_devices` = `17100000.ufs`
- `androidboot.fstab_suffix` = `s5e8855`
- `androidboot.hardware` = `s5e8855`
- `androidboot.slot_suffix` = `_b`

### Running vendor/odm processes -> SELinux domains
- 62 processes map to a binary in the firmware's vendor/odm, 56 distinct domains (table: `stock-derived/live_domains.tsv`)
- hal_*/vendor_* domains with no matching binary in vendor/odm (apex or system): vendor_init (init)

### Sysfs nodes referenced by the template
- `/sys/class/power_supply/battery/charging_enabled` -> MISSING on this phone
- `/sys/class/sec/switch/afc_disable` -> present
- charging-related nodes that do exist: afc_disable, batt_full_capacity, batt_slate_mode, batt_soc_rechg, charge_otg_control, chg_soc_lim, store_mode

## proprietary-files.proposed.txt
- service closure: 411, device-named: 9, other firmware: 195

## Include/inherit paths that do not exist in the source tree
- none

## Template values NOT derived from stock (review)
- `device.mk:186: # MISSING-ON-PHONE (live): $(call soong_config_set,lineage_health,charging_control_charging_path,/sys/class/power_supply/battery/charging_enabled)`
- `device.mk:187: $(call soong_config_set,lineage_health,fast_charge_node,/sys/class/sec/switch/afc_disable)`

## Warnings
- stock ro.board.platform is `erd8855` but file names use `s5e8855`; the template was renamed to `s5e8855` - verify
- live: dump and phone differ in ro.vendor.build.security_patch: the blobs/modules you extract are not from the build running on the phone
- live: dump and phone differ in ro.vendor.build.fingerprint: the blobs/modules you extract are not from the build running on the phone
- live: dump and phone differ in ro.build.version.incremental: the blobs/modules you extract are not from the build running on the phone
- super group renamed samsung_dynamic_partitions -> group_basic
- stock has an odm partition: added TARGET_COPY_OUT_ODM := odm to BoardConfig.mk
- --adopt-proposed: the proposed blobs were appended (active) to proprietary-files.txt

## Still manual
- SELinux: stock contexts are in `stock-derived/selinux/`; the denial-driven `.te` work is the next stage
- Compare `stock-derived/` fstab/init/ueventd/vintf against the template's equivalents and port the differences
- Switch to `--dtb-mode kernel` once kernel DTS/DTBO sources are wired up
