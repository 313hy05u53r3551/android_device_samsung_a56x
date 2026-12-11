# Ported from hardware/samsung_slsi-linaro/config/BoardConfig8845.mk by mk_device_tree.py.
# The SoC-specific values below (acryl scaler, MFC/codec flags, HWC/HDR) were taken from the old SoC and
# are NOT verified for the new one: check them against the stock libacryl/codec2/hwc blobs.
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

TARGET_LINUX_KERNEL_VERSION := 6.6

# slsi source repos only have platform code for the donor SoC family (no s5e8855 upstream yet)
TARGET_SOC_BASE := s5e8845

# Acryl
BOARD_LIBACRYL_DEFAULT_SCALER := mscl_sbwc_v2_8

# Codec2
BOARD_GPU_TYPE := sgpu
BOARD_SUPPORT_MFC_ENC_BT2020 := true
BOARD_SUPPORT_MFC_ENC_RGB := true
BOARD_USE_CSC_FILTER := true
BOARD_USE_FLEXIBLE_P010 := true
BOARD_USE_FULL_ST2094_40 := true
BOARD_USE_GDC := true
BOARD_USE_HDR10PLUS_STAT_ENC := true
BOARD_USE_SUPPORT_GPU_SBWC := true

# Gralloc
BOARD_USES_EXYNOS_GRALLOC_VERSION := sgr

# HWC
BOARD_LIBHDR_PLUGIN ?= //device/samsung/a56x:libhdr_s5e8855
BOARD_USES_DEFAULT_LIBHDR_HEADER := true
BOARD_USES_DISPLAY_COLOR_INTERFACE := true
BOARD_USES_EXYNOS_SAJC_FEATURE := true
BOARD_USES_VIRTUAL_DISPLAY := true
HWC_SUPPORT_COLOR_TRANSFORM := true
TARGET_USES_DISPLAY_RENDER_INTENTS := true

include hardware/samsung_slsi-linaro/config/BoardConfigCommon.mk
