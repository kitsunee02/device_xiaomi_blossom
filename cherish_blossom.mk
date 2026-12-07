#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/blossom/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/cherish/config/common_full_phone.mk)

scr_resolution := 720
TARGET_SUPPORTS_BLUR := true
TARGET_ENABLE_BLUR := true
TARGET_BOOT_ANIMATION_RES := 720

PRODUCT_NAME := cherish_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Cherisify
CHERISH_MAINTAINER := fiyuu | フィユー
WITH_GMS := false

-include vendor/lineage-priv/keys/keys.mk

PRODUCT_BUILD_PROP_OVERRIDES += \
      BuildDesc="blossom-userdebug 14 AP1A.240505.005 202611 release-keys" \
      BuildFingerprint=Xiaomi/blossom/blossom:14/AP1A.240505.005/eng.fiyuu.2026:userdebug/release-keys

PRODUCT_PACKAGES += Cromite


