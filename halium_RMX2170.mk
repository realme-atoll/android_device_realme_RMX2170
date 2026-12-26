#
# Copyright (C) 2021 The Halium Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/realme/RMX2170/lineage_RMX2170.mk)
$(call inherit-product-if-exists, vendor/halium/config/halium.mk)

PRODUCT_NAME := halium_RMX2170
PRODUCT_DEVICE := RMX2170
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 7 Pro
PRODUCT_MANUFACTURER := realme
