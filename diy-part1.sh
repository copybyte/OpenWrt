#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

# 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash



# 拉取指定Commit版本
# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814


# ==============================
# 自定义 Linux 内核版本
# ==============================

KERNEL_VERSION="${KERNEL_VERSION:-5.15}"

echo "===== 选择 Linux 内核：${KERNEL_VERSION} ====="

# 检查内核版本定义
if [ ! -f "include/kernel-${KERNEL_VERSION}" ]; then
    echo "错误：不存在 kernel-${KERNEL_VERSION}"
    exit 1
fi

# 检查 N1 对应内核配置
if [ ! -f "target/linux/amlogic/mesongx/config-${KERNEL_VERSION}" ]; then
    echo "错误：缺少 Meson GX ${KERNEL_VERSION} 配置"
    exit 1
fi

# 修改 Amlogic 默认内核版本
sed -i "s/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=${KERNEL_VERSION}/" \
    target/linux/amlogic/Makefile

# 删除仓库配置中的旧内核选择
sed -i '/^CONFIG_LINUX_[0-9_]*=y$/d' \
    "$GITHUB_WORKSPACE/.config"

# 写入本次指定的新内核版本
NEW_KERNEL_CONFIG="CONFIG_LINUX_${KERNEL_VERSION//./_}=y"
echo "$NEW_KERNEL_CONFIG" >> "$GITHUB_WORKSPACE/.config"

echo "===== 已写入新内核配置 ====="
grep '^CONFIG_LINUX_[0-9_]*=y$' "$GITHUB_WORKSPACE/.config"

# 禁用测试内核选择
sed -i '/^CONFIG_TESTING_KERNEL=y$/d' \
    "$GITHUB_WORKSPACE/.config"

echo "===== 内核版本设置完成 ====="
grep 'KERNEL_PATCHVER' target/linux/amlogic/Makefile




