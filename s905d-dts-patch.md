# S905D（斐讯 N1）dts 补丁修复说明

## 问题

编译时报错：

```
Hunk #1 FAILED at 86.
Patch failed! Please fix .../patches-5.15/001-dts-s905d-fix-high-load.patch!
```

## 原因

原补丁做两件事：把网卡 PHY 中断号从 29 改为 25，并删除 `eee-broken-1000t;`。

从内核 5.15.209 起，源码里的中断号已经是 25（5.15.208 仍是 29），旧补丁找不到 29 这一行，整段应用失败。

## 修复方法

以下代码放在 `diy-part1.sh` 中。当 5.15 内核版本 >= .209 时，它会覆盖旧补丁，只保留删除 `eee-broken-1000t;` 这一项。

```bash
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
```

## 生成的补丁内容

缩进为 Tab。

```diff
--- a/arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dts
@@ -90,4 +90,3 @@
 		interrupts = <25 IRQ_TYPE_LEVEL_LOW>;
-		eee-broken-1000t;
 	};
 };
```

## 版本对照

| LEDE 版本 | 5.15 内核 | 脚本行为 |
|---|---|---|
| 4f5a34e | 5.15.181 | 跳过，使用原补丁 |
| 3e55a98 | 5.15.225 | 替换补丁 |
| 最新 master（2026-12-25 查询） | 5.15.227 | 替换补丁 |

## 测试范围

- 新补丁在 5.15.209、.224、.225、.227 的 dts 上试打（dry-run）通过。
- 没有编译完整固件，也没有上机测试。
- 删除 `eee-broken-1000t;` 后如果千兆网络不稳定，可以改为直接删除旧补丁文件。

## 查看运行结果

在 workflow 第 5 步日志中，出现“已替换 s905d dts 补丁”表示已替换；5.15.181 上没有这行属于正常。
