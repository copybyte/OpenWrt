
#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1
#

set -e

# ==============================
# 自定义 Linux 内核版本
# 由 workflow.yml 传入
# ==============================

echo "===== 选择 Linux 内核：${KERNEL_VERSION} ====="

# 修改 Amlogic 默认内核版本
sed -i "s/^KERNEL_PATCHVER:=.*/KERNEL_PATCHVER:=${KERNEL_VERSION}/" \
    target/linux/amlogic/Makefile

# 清除原有内核版本配置
sed -i '/^CONFIG_LINUX_[0-9_]*=y$/d' \
    "$GITHUB_WORKSPACE/.config"

# 写入选择的内核版本
echo "CONFIG_LINUX_${KERNEL_VERSION//./_}=y" \
    >> "$GITHUB_WORKSPACE/.config"

# 禁用测试内核选择
sed -i '/^CONFIG_TESTING_KERNEL=y$/d' \
    "$GITHUB_WORKSPACE/.config"

echo "===== 内核版本修改完成 ====="

# 显示最终设置
grep '^KERNEL_PATCHVER' target/linux/amlogic/Makefile

grep '^CONFIG_LINUX_[0-9_]*=y$' "$GITHUB_WORKSPACE/.config"
