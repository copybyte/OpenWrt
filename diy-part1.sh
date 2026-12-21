#!/usr/bin/env bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

set -euo pipefail

echo "===== 执行 diy-part1.sh ====="

# 切换版本
# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814


# 在这里添加第三方 feeds（示例，按需取消注释）
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default

echo "===== diy-part1.sh 执行完成 ====="
