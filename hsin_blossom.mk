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
#$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product, vendor/hsin/build/product/hsin_product.mk)

scr_resolution := 720
TARGET_SUPPORTS_BLUR := true
TARGET_ENABLE_BLUR := true
TARGET_BOOT_ANIMATION_RES := 720

PRODUCT_NAME := hsin_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

HSIN_GAPPS := false
HSIN_MASTER := fiyuu

# Browser: Cromite, when the tree has it (packages/apps/Cromite from the CI manifest, or vendor/cromite_browser)
ifneq ($(wildcard packages/apps/Cromite/Android.bp)$(wildcard vendor/cromite_browser/Android.bp),)
PRODUCT_PACKAGES += Cromite
endif
