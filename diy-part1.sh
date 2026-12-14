#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#


# Uncomment a feed source

# 切换版本
git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814

# 写入Makefile改内核版本
# sed -i '14i KERNEL_TESTING_PATCHVER:=5.15' target/linux/amlogic/Makefile
# sed -i "s/KERNEL_PATCHVER:=*.*/KERNEL_PATCHVER:=6.1/g" target/linux/amlogic/Makefile
# sed -i "s/KERNEL_TESTING_PATCHVER:=*.*/KERNEL_TESTING_PATCHVER:=6.1/g" target/linux/amlogic/Makefile

# 内核改变，编译前建议清理下,输入以下命令： 
# make dirclean

# 如果编译失败（缓存问题 删除 bin 目录和 build_dir 等目录）, 在输入以下命令：
# make clean


# 1. 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 3. 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash

