# Phicomm N1 固件编译与配置导出说明

本仓库用于通过 GitHub Actions 编译适用于 **斐讯 N1（Phicomm N1）** 的
OpenWrt/LEDE 固件。

本文主要介绍如何开启 Actions 的 SSH 调试环境，在 Xshell
中进入编译环境修改 `.config`（实际文件名为
`.config`），然后把修改后的配置文件手动下载到本地并更新到 GitHub 仓库。

## 一、启动 GitHub Actions 并开启 SSH

1.  打开本仓库的 GitHub 页面。
2.  进入顶部的 **Actions** 页面。
3.  在左侧选择本仓库的固件编译工作流。
4.  点击 **Run workflow**。
5.  在工作流参数中，将 **SSH** 选项设置为开启（`true`）。
6.  点击 **Run workflow** 开始运行。

> 注意：需要运行带有 SSH 功能的工作流。工作流运行期间，GitHub Actions
> 会启动临时编译环境。不要在完成配置导出前取消或结束这次运行。

## 二、从 Actions 日志复制 SSH 命令

1.  打开刚刚启动的工作流运行记录。
2.  点击正在运行的任务（Job），进入详细日志。
3.  找到名称类似 **SSH connection**、**Start SSH** 或提示 SSH
    已启动的步骤。
4.  在日志中找到完整的 SSH 连接命令。
5.  复制整条命令，注意不要漏掉用户名、主机地址、端口或其他参数。

如果日志中提供的是一条完整命令，直接复制即可；不要自行修改其中的连接参数。

## 三、使用 Xshell 连接编译环境

1.  打开 Xshell。
2.  新建会话，或打开一个本地终端窗口。
3.  将刚才从 GitHub Actions 日志复制的 SSH 命令粘贴进去。
4.  按回车执行。
5.  如果首次连接出现主机指纹确认提示，确认连接后继续。
6.  按日志提示完成连接。

连接成功后，就可以在 Xshell 的终端中操作 GitHub Actions
上的临时编译环境。

> SSH 环境由本次 Actions 运行临时提供。请保持对应的 Actions
> 任务处于运行状态；如果任务结束，SSH 连接通常也会失效。

## 四、进入 LEDE 源码目录并打开配置界面

在 Xshell 终端中执行：

``` bash
cd /home/runner/lede
```

确认当前目录正确后，执行：

``` bash
make menuconfig
```

这会打开 LEDE
的图形化文本配置界面。使用键盘方向键、回车键和空格键进行选择。

### Phicomm N1 目标平台

确认目标设备选择为：

-   Target System：Amlogic
-   Subtarget：Meson GX
-   Target Profile：Phicomm N1

对应的关键配置应为：

``` text
CONFIG_TARGET_amlogic=y
CONFIG_TARGET_amlogic_mesongx=y
CONFIG_TARGET_amlogic_mesongx_DEVICE_phicomm_n1=y
CONFIG_TARGET_PROFILE="DEVICE_phicomm_n1"
```

请以当前源码版本的 `menuconfig` 实际选项为准。不要选择 `armsr/armv8` 或
`meson8b` 作为 Phicomm N1 的目标平台。

### 修改软件包时的注意事项

-   按需选择或取消软件包，不要误删原来需要的软件包。
-   修改完成后，选择界面底部的 **Save** 保存配置。
-   保存后选择 **Exit** 退出；如有再次确认保存的提示，选择保存。
-   不要在没有确认保存的情况下直接关闭终端。

## 五、确认 `.config` 已保存

退出 `menuconfig` 后，在 Xshell 中执行：

``` bash
cd /home/runner/lede
ls -la .config
```

确认 `.config` 文件存在。还可以检查 N1 目标配置：

``` bash
grep -E '^CONFIG_TARGET_(amlogic|PROFILE)' .config
```

应能看到 Amlogic、Meson GX 和 Phicomm N1 对应的配置。若没有看到正确的 N1
目标配置，请重新运行 `make menuconfig` 检查并保存。

## 六、通过 Xshell 手动下载 `.config`

`.config`
是以点号开头的隐藏文件。下载时要注意显示隐藏文件，否则文件列表中可能看不到它。

1.  在 Xshell 中打开文件传输/SFTP 文件管理功能（具体入口名称因 Xshell
    版本而异）。

2.  进入远程目录：

    ``` text
    /home/runner/lede/
    ```

3.  开启显示隐藏文件的选项。

4.  在文件列表中找到 **`.config`**。

5.  将远程的 `.config` 下载到自己的电脑。

6.  下载后确认本地文件名仍然是 `.config`，不要误保存成 `config` 或
    `.config.txt`。

建议先把文件下载到本地一个容易找到的位置，例如桌面或下载目录。

## 七、更新 GitHub 仓库中的 `.config`

1.  回到本地电脑上的 GitHub 仓库工作目录，或打开 GitHub 网页仓库。
2.  找到仓库根目录下原来的 `.config` 文件。
3.  用刚刚从 Xshell 下载的新 `.config` 替换旧文件。
4.  检查文件名必须是 `.config`，并确认它位于仓库根目录。
5.  将修改后的 `.config` 提交并推送到 GitHub。

完成后，仓库中的 `.config` 就更新为这次在 `menuconfig`
中保存的配置。之后运行新的编译任务时，工作流会把仓库根目录的 `.config`
复制到 LEDE 源码目录，再进行配置整理和编译。

## 八、重要提醒

-   **先保存，再下载：** 必须在 `menuconfig`
    中保存配置后，才能下载到最新内容。
-   **下载正确文件：** 需要下载
    `/home/runner/lede/.config`，不是其他目录下的配置文件。
-   **显示隐藏文件：** `.config` 以点号开头，SFTP
    文件管理器可能默认不显示。
-   **不要提前结束 Actions：** 下载完成前保持本次 Actions
    运行任务处于运行状态。
-   **更新仓库配置：** 下载到本地不等于自动更新 GitHub
    仓库；还需要手动替换、提交并推送。
-   **保留原配置：** 如果只是调整少量选项，建议先备份旧
    `.config`，避免误操作后无法恢复。

------------------------------------------------------------------------

**流程简图：**

``` text
GitHub Actions 开启 SSH
        ↓
从 Actions 日志复制 SSH 命令
        ↓
Xshell 粘贴命令并连接
        ↓
cd /home/runner/lede
        ↓
make menuconfig
        ↓
修改配置并 Save 保存
        ↓
Xshell/SFTP 显示隐藏文件
        ↓
下载 /home/runner/lede/.config
        ↓
替换 GitHub 仓库根目录的 .config
        ↓
提交并推送到 GitHub
        ↓
下次 Actions 编译使用新配置
```
