#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#


# git checkout 4f5a34e801dd41fe9d4125e7caa5056aa6575814


# 添加 PassWall 依赖与主程序源
# echo 'src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main' >> feeds.conf.default
# echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main' >> feeds.conf.default


# 添加 OpenClash 源（直接克隆到 package 目录，无需走 feeds）
# git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash

