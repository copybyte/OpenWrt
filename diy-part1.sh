#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#


# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814



# 修改 Amlogic 平台默认内核为 5.15
echo "===== 设置 Linux Kernel 5.15 ====="

if [ ! -f target/linux/amlogic/Makefile ]; then
    echo "错误：找不到 Amlogic Makefile"
    exit 1
fi

if [ ! -f include/kernel-5.15 ]; then
    echo "错误：找不到 kernel-5.15 定义文件"
    exit 1
fi

sed -i 's/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=5.15/' \
target/linux/amlogic/Makefile

grep -n 'KERNEL_PATCHVER' target/linux/amlogic/Makefile

echo "===== 内核版本修改完成 ====="


# 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash



