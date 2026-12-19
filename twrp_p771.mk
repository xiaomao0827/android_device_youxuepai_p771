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

# 注意：recovery ramdisk 里的 /etc 是指向 system/etc 的符号链接，
# 所以只装到 system/etc/ 即可，TWRP 读 /etc/recovery.fstab 会自动跟随链接。
# 千万不要再往 root/etc/ 写文件 —— rsync 会因 root/etc 无法从目录变成符号链接而失败。
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab
# USB configfs 初始化（原厂 init.recovery.mt6771.rc 里的关键两行）；
# 同时装 mt6771 和 mt8788 两个名字，ro.hardware 用哪个都能导入。
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/init.recovery.mt6771.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6771.rc \
    $(DEVICE_PATH)/init.recovery.mt8788.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt8788.rc
