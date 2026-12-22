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

# Inherit some common CherishOS stuff.
$(call inherit-product, vendor/cherish/config/common_full_phone.mk)

scr_resolution := 720
TARGET_SUPPORTS_BLUR := true
TARGET_ENABLE_BLUR := true

PRODUCT_NAME := cherish_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

TARGET_BUILD_APERTURE_CAMERA := false
BUILD_WITH_GAPPS := true
WITH_GMS := true
CHERISH_MAINTAINER := kitsune | キツネ 
CHERISH_CHIPSET := B2 Lancer
CHERISH_BATTERY := 10x50mAh
CHERISH_DISPLAY := 720x1600

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.cherish.maintainer=kitsune | キツネ

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="blossom-userdebug 13 TKQ1.220829.002 release-keys" \
    BuildFingerprint=Xiaomi/blossom/blossom:13/TKQ1.220829.002/eng.fiyuu:userdebug/release-keys



