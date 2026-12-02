#
# Copyright (C) 2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from RMX2170 device
$(call inherit-product, device/realme/RMX2170/device.mk)

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

ifeq ($(strip $(LINEAGE_BUILD)),)
    LINEAGE_BUILD := RMX2170
endif
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier
PRODUCT_NAME := lunaris_RMX2170
PRODUCT_DEVICE := RMX2170
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 7 Pro
PRODUCT_MANUFACTURER := realme

PRODUCT_SYSTEM_NAME := RMX2170
PRODUCT_SYSTEM_DEVICE := RMX2170

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="atoll-user 11 RKQ1.200903.002 1621946429926 release-keys" \
    BuildFingerprint=realme/RMX2170/RMX2170L1:11/RKQ1.200903.002/1621946429926:user/release-keys \
    DeviceName=RMX2170 \
    DeviceProduct=RMX2170 \
    SystemDevice=RMX2170 \
    SystemName=RMX2170

# Lunaris AOSP
TARGET_ENABLE_FP_OVERRIDE := false
TARGET_CUSTOM_UDFPS := true
WITH_GMS := true
TARGET_SUPPORTED_REFRESH_RATES := 60

# ROM-specific resource overlays.
DEVICE_PACKAGE_OVERLAYS += device/realme/RMX2170/overlay-lineage
DEVICE_PACKAGE_OVERLAYS += device/realme/RMX2170/overlay-lunaris
