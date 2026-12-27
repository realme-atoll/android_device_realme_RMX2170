#
# Copyright (C) 2021 The Halium Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common LineageOS product configuration when present.
$(call inherit-product-if-exists, vendor/lineage/config/common.mk)

# Inherit from RMX2170 device
$(call inherit-product, device/realme/RMX2170/device.mk)

# Inherit Halium configuration
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/halium.mk)
$(call inherit-product-if-exists, vendor/halium/config/halium.mk)

# Device identifier
PRODUCT_NAME := halium_RMX2170
PRODUCT_DEVICE := RMX2170
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 7 Pro
PRODUCT_MANUFACTURER := realme

PRODUCT_SYSTEM_NAME := RMX2170
PRODUCT_SYSTEM_DEVICE := RMX2170

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="atoll-user 11 RKQ1.200903.002 1621946429926 release-keys"

BUILD_FINGERPRINT := realme/RMX2170/RMX2170L1:11/RKQ1.200903.002/1621946429926:user/release-keys
