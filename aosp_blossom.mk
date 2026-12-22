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
$(call inherit-product, vendor/aosp/config/common_full_phone.mk)

scr_resolution := 720
TARGET_SUPPORTS_BLUR := true
TARGET_ENABLE_BLUR := true

PRODUCT_NAME := aosp_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

ifneq ($(wildcard packages/apps/Cromite/Android.bp)$(wildcard vendor/cromite_browser/Android.bp),)
PRODUCT_PACKAGES += Cromite
else
PRODUCT_PACKAGES += ViaBrowser
endif

-include vendor/lineage-priv/keys/keys.mk

VOID_MAINTAINER := kitsune | キツネ
CUSTOM_BUILD_TYPE := UNOFFICIAL

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="blossom-userdebug 14 UQ1A.240205.002 release-keys" \
    BuildFingerprint=Xiaomi/blossom/blossom:14/UQ1A.240205.002/eng.fiyuu:userdebug/release-keys
