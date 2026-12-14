#!/bin/bash

# 1. 修改默认后台管理 IP（LEDE 默认为 192.168.1.1，N1 做旁路由通常改为与主路由同网段，如 192.168.1.2）
sed -i 's/192.168.1.1/192.168.1.2/g' package/base-files/files/bin/config_generate

# 2. 修改主机名（默认 OpenWrt）
# sed -i 's/OpenWrt/Phicomm-N1/g' package/base-files/files/bin/config_generate

# 3. 修改默认主题为 Argon（前提是已勾选 luci-theme-argon）
# sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# 4. 清除 root 默认密码（默认密码为 password，取消注释后首次登录无需密码）
# sed -i 's/$1$V4UetPzk$CYXluq4wUazHjmCDBCqXF.//g' package/lean/default-settings/files/zzz-default-settings
