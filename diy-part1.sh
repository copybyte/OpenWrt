#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#


# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814



# ==============================
# N1 内核版本修改为 5.15
# ==============================

echo "===== 修改 Amlogic 内核为 5.15 ====="

# 检查必要文件
test -f target/linux/amlogic/Makefile || exit 1
test -f include/kernel-5.15 || exit 1
test -f target/linux/amlogic/mesongx/config-5.15 || exit 1

# 修改默认内核版本
sed -i 's/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=5.15/' \
target/linux/amlogic/Makefile

# 禁用测试内核选项
sed -i '/^CONFIG_TESTING_KERNEL=y$/d' \
"$GITHUB_WORKSPACE/.config"

echo "===== 内核版本修改完成 ====="
grep 'KERNEL_PATCHVER' target/linux/amlogic/Makefile

# 禁用原有内核版本
sed -i '/^CONFIG_LINUX_[0-9_]*=y$/d' \
"$GITHUB_WORKSPACE/.config"

# 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash



