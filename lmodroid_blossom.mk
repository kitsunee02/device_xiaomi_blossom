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
$(call inherit-product, vendor/lmodroid/config/common_full_phone.mk)

scr_resolution := 720
TARGET_SUPPORTS_BLUR := true
TARGET_ENABLE_BLUR := true
TARGET_BOOT_ANIMATION_RES := 720

PRODUCT_NAME := lmodroid_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

-include vendor/lineage-priv/keys/keys.mk

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="blossom-userdebug 15 BP1A.250505.005 202612 release-keys" \
    BuildFingerprint=Xiaomi/blossom/blossom:15/BP1A.250505.005/eng.fiyuu:userdebug/release-keys

PRODUCT_SYSTEM_PROPERTIES += \
    ro.lmodroid.maintainer=kitsune | キツネ

WITH_GMS := false
