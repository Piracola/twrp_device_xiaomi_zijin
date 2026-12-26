# SPDX-License-Identifier: Apache-2.0
DEVICE_PATH := device/xiaomi/zijin

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression_with_xor.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_NAME := twrp_zijin
PRODUCT_DEVICE := zijin
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Xiaomi Civi 1S
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_SHIPPING_API_LEVEL := 31
# The 5.4.274-qgki version string cannot establish the required ART UFFD features.
PRODUCT_ENABLE_UFFD_GC := false
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_SUPER_PARTITION := false
PRODUCT_BUILD_SUPER_EMPTY_IMAGE := false
PRODUCT_BUILD_VENDOR_IMAGE := false
PRODUCT_BUILD_ODM_IMAGE := false
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false
