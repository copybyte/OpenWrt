#!/usr/bin/env bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

set -euo pipefail

echo "===== 执行 diy-part1.sh ====="

# 仅当 5.15 内核 >= .209 时替换过时的 s905d dts 补丁
sub=$(sed -n 's/^LINUX_VERSION-5\.15 *= *\.//p' include/kernel-5.15 2>/dev/null || true)
if [ "${sub:-0}" -ge 209 ]; then
  f=arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dts
  printf '%s\n' "--- a/$f" "+++ b/$f" \
    '@@ -90,4 +90,3 @@' \
    ' \t\tinterrupts = <25 IRQ_TYPE_LEVEL_LOW>;' \
    '-\t\teee-broken-1000t;' \
    ' \t};' ' };' | sed 's/\\t/\t/g' \
    > target/linux/amlogic/patches-5.15/001-dts-s905d-fix-high-load.patch
  echo "已替换 s905d dts 补丁"
fi

echo "===== diy-part1.sh 执行完成 ====="
