add_lunch_combo twrp_p771-eng

# 内核 Image 被切成多份以绕过 GitHub 单文件上传限制，这里自动合并
_DEVICE_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$_DEVICE_DIR/prebuilt/Image.gz" ]; then
    echo "[p771] using gzip kernel"
fi
if [ ! -f "$_DEVICE_DIR/prebuilt/Image" ]; then
    if [ -f "$_DEVICE_DIR/prebuilt/Image.part01" ]; then
        echo "[p771] merging kernel parts..."
        cat "$_DEVICE_DIR"/prebuilt/Image.part* > "$_DEVICE_DIR/prebuilt/Image"
        chmod 644 "$_DEVICE_DIR/prebuilt/Image"
        echo "[p771] kernel merged: $(stat -c %s "$_DEVICE_DIR/prebuilt/Image" 2>/dev/null || wc -c < "$_DEVICE_DIR/prebuilt/Image") bytes"
    fi
fi
