# Phicomm N1 LEDE 云编译 SSH 配置与导出 `.config` 流程

## 1. 触发 GitHub Actions 并开启 SSH

1. 打开你的 GitHub 仓库，点击顶部的 **Actions**。
2. 在左侧选择 **Build LEDE for Phicomm N1**，点击右侧 **Run workflow**。
3. 按以下参数填写：
   - **ssh**：设为 `true`（开启 SSH 远程调试）
   - **kernel_version**：选择你要编译的 Linux 内核版本（如 `6.6`、`6.18`）
   - **lede_commit**：填入指定的 LEDE Commit SHA（留空则默认使用最新 `master` 分支）
   - **debug_single_thread**：保持 `false`
4. 点击 **Run workflow** 开始运行，等待前面的源码拉取、feeds 更新步骤执行完成。

---

## 2. 获取 SSH 连接命令

1. 点进正在运行的 Workflow 任务，展开 **`Optional SSH session for menuconfig`** 步骤。
2. 在日志中找到类似下面格式的连接命令：

```text
ssh xxxxxxxxxxxxxxxx@ny.upterm.dev
```

- `@` 前面的一串随机字符是 **用户名（Username）**
- `@` 后面的地址（如 `ny.upterm.dev`）是 **主机地址（Host）**
- 默认端口：**`22`**（无需密码，直接通过 SSH 会话连接）

---

## 3. 在 Xshell 中连接主机

1. 打开 **Xshell**，点击左上角 **新建（New）** 会话。
2. 在 **连接（Connection）** 选项卡中填写：
   - **名称**：随意（如 `GitHub-LEDE`）
   - **协议**：`SSH`
   - **主机**：填入 `@` 后面的地址（例如 `ny.upterm.dev`）
   - **端口号**：`22`
3. 切换到左侧 **用户身份验证（User Authentication）** 选项卡：
   - **方法**：选择 `Public Key` 或 `Password`（upterm 通常直接放行，如果弹窗提示选择，点默认或留空密码直接确认）
   - **用户名**：填入 `@` 前面的随机字符串
   - **密码**：留空
4. 点击 **连接（Connect）**；若弹出 **SSH 安全警告**（未知主机密钥），点击 **接受并保存**。
5. 连接成功后，即可看到云编译服务器的终端命令行。

> **快捷方式**：也可以直接在 Xshell 本地命令行窗口里粘贴整条 `ssh xxxx@xxx.upterm.dev` 回车连接，省去手动建会话的步骤。

---

## 4. 进入 `menuconfig` 选择平台和设备

1. 在终端中进入 LEDE 源码目录：

```bash
cd lede
```

2. 启动配置菜单：

```bash
make menuconfig
```

3. 按以下路径选择 Phicomm N1 对应的平台与设备：
   - **Target System**：`Amlogic`（或对应 `amlogic/mesongx` 所属项）
   - **Subtarget**：`Meson GX`（以当前源码实际分类为准）
   - **Target Profile**：`Phicomm N1`
4. 如需勾选插件，可在 `LuCI -> Applications` 中按空格键勾选（`[*]` 为编入固件）。

---

## 5. 保存配置并导出 `.config`

1. 在 `menuconfig` 界面中，用方向键移动到底部的 **`< Save >`**，按回车确认文件名 `.config`，再连续选择 **`< Exit >`** 退出菜单。
2. （可选）如果需要的是**精简/纯差异配置**（`diffconfig`），在终端执行：

```bash
./scripts/diffconfig.sh > my.config
```

   如果直接用完整配置文件（匹配当前 workflow 里 `cp "$WORKSPACE_DIR/.config" .config` 的逻辑），则直接使用刚生成的 `.config`。

3. 查看当前目录确认文件已生成：

```bash
ls -la .config
```

4. **导出 `.config` 到本地**：
   - **方法一（Xshell / Xftp）**：如果已安装 `lrzsz`，可直接执行以下命令触发下载；或者打开 Xshell 配套的 **Xftp**，在右侧找到 `lede/.config` 拖回本地电脑。

```bash
sz .config
```

   - **方法二（终端直接查看/复制）**：执行以下命令打印有效配置项，手动复制保存为本地 `.config` 文件：

```bash
grep -v '^#' .config | grep -v '^$'
```

---

## 6. 上传 `.config` 到仓库

1. 打开你的 GitHub 仓库主页，点击右上角 **Add file -> Upload files**。
2. 将本地保存好的 `.config` 文件拖拽上传到仓库**根目录**（若仓库已有旧的 `.config`，可直接点击原文件用 **Edit** 覆盖粘贴，或上传同名文件替换）。
3. 填写 Commit 信息（如 `Update N1 .config`），点击 **Commit changes** 提交。
4. 完成后，下次触发 **Build LEDE for Phicomm N1** 时将 **`ssh` 设为 `false`**，工作流就会自动读取你仓库根目录的 `.config` 进行编译。

> **提示**：导出并上传完成后，在 SSH 终端中输入 `exit` 即可结束会话并停止占用编译时间。
