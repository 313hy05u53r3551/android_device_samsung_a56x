#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from a56x device
$(call inherit-product, device/samsung/a56x/device.mk)

# Device identifier, this must come after all inclusions
PRODUCT_DEVICE := a56x
PRODUCT_NAME := lineage_a56x
PRODUCT_MODEL := SM-A566B

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a56xnaxx-user 14 UP1A.231005.007 A566BXXSIDZI3 release-keys" \
    BuildFingerprint=samsung/a56xnaxx/a56x:14/UP1A.231005.007/A566BXXSIDZI3:user/release-keys \
    DeviceProduct=a56xnaxx \
    SystemName=a56xnaxx

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss
