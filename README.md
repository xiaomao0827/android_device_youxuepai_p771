# TWRP device tree for YOUXUEPAI P771

MT6771 / Android 12 / 1200x1920

## 硬件参数
- SoC: MT8788 (8 core, arm64)
- Kernel: 4.19.191
- Display: 1200x1920 @ 320dpi
- Touch: Himax ("himax-touchscreen", event7), ABS_X 0-1199, ABS_Y 0-1919（mtk-tpd / event8 是死设备）
- Brightness: /sys/class/leds/lcd-backlight/brightness

## 分区
- boot: 33554432
- recovery: 33554432
- dtbo: 8388608
- vendor_boot: 67108864
- super: 10744758272 (system, vendor, product)

## 云编译参数
MANIFEST_URL      = https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp
MANIFEST_BRANCH   = twrp-12.1
DEVICE_TREE_URL   = <你的仓库地址>
DEVICE_TREE_BRANCH= main
DEVICE_PATH       = device/youxuepai/p771
DEVICE_NAME       = p771
MAKEFILE_NAME     = twrp_p771
BUILD_TARGET      = recovery
