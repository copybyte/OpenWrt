#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#


# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814



# ==============================
# 修改 Amlogic N1 内核版本为 5.15
# ==============================

echo "===== 设置 Linux Kernel 5.15 ====="

# 检查内核文件
test -f target/linux/amlogic/Makefile || {
    echo "错误：找不到 Amlogic Makefile"
    exit 1
}

test -f include/kernel-5.15 || {
    echo "错误：找不到 kernel-5.15"
    exit 1
}

test -f target/linux/amlogic/mesongx/config-5.15 || {
    echo "错误：缺少 Meson GX 5.15 配置"
    exit 1
}

# 设置默认内核版本
sed -i 's/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=5.15/' \
    target/linux/amlogic/Makefile

# 禁止测试内核覆盖默认版本
if [ -f "$GITHUB_WORKSPACE/.config" ]; then
    sed -i '/^CONFIG_TESTING_KERNEL=y$/d' \
        "$GITHUB_WORKSPACE/.config"
fi

echo "===== 内核版本检查 ====="
grep -n 'KERNEL_PATCHVER' target/linux/amlogic/Makefile

echo "===== Linux 5.15 定义 ====="
cat include/kernel-5.15

echo "===== N1 内核修改完成 ====="




# 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash



