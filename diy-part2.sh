#!/usr/bin/env bash
#
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

set -euo pipefail

echo "===== 执行 diy-part2.sh ====="

KERNEL_VERSION="${KERNEL_VERSION:-}"
TARGET_MK="target/linux/amlogic/Makefile"

if [ -n "$KERNEL_VERSION" ]; then
  echo "===== 切换 Linux 内核：${KERNEL_VERSION} ====="

  if [ ! -f "$TARGET_MK" ]; then
    echo "错误：未找到 $TARGET_MK，请确认源码是否包含 amlogic target！"
    ls -la target/linux/
    exit 1
  fi

  if grep -qE '^KERNEL_PATCHVER:=' "$TARGET_MK"; then
    sed -i -E "s/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=${KERNEL_VERSION}/" "$TARGET_MK"
    echo "已将 $TARGET_MK 中的 KERNEL_PATCHVER 修改为: ${KERNEL_VERSION}"
  else
    echo "警告：$TARGET_MK 中未找到 KERNEL_PATCHVER:=，请检查文件内容："
    grep -n "KERNEL" "$TARGET_MK" || true
  fi

  grep -n '^KERNEL_PATCHVER' "$TARGET_MK" || true
else
  echo "未传入 KERNEL_VERSION，保持源码默认内核"
fi


# N1 镜像的系统分区固定为 1536MB
sed -i 's/256 \$(IMAGE_ROOTFS)/1536 $(IMAGE_ROOTFS)/' target/linux/amlogic/image/Makefile
grep -nF '1536 $(IMAGE_ROOTFS)' target/linux/amlogic/image/Makefile

echo "===== diy-part2.sh 执行完成 ====="
