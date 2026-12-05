$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

DEVICE_PATH := device/youxuepai/p771

PRODUCT_DEVICE := p771
PRODUCT_NAME := twrp_p771
PRODUCT_BRAND := YOUXUEPAI
PRODUCT_MODEL := P771
PRODUCT_MANUFACTURER := YOUXUEPAI

PRODUCT_SHIPPING_API_LEVEL := 31
PRODUCT_TARGET_VNDK_VERSION := 31

# TWRP 只从 /etc/recovery.fstab 读分区表（twrp.cpp:393），
# 同时保留 /system/etc/ 一份供 fs_mgr 逻辑使用。
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/etc/recovery.fstab \
    $(DEVICE_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab
