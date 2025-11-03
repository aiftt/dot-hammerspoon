# Hammerspoon 配置

这是一个功能丰富的 Hammerspoon 配置，提供了窗口管理、应用启动、系统控制等多种实用功能。

## 功能模块

### 1. 窗口管理 (window-management.lua)
- **Cmd+Alt+方向键**: 窗口布局
  - `Cmd+Alt+Left`: 左半屏
  - `Cmd+Alt+Right`: 右半屏
  - `Cmd+Alt+Up`: 上半屏
  - `Cmd+Alt+Down`: 下半屏
  - `Cmd+Alt+F`: 全屏
  - `Cmd+Alt+C`: 居中显示
- **Cmd+Alt+Shift+方向键**: 四分之一屏幕布局
- **Cmd+Alt+N**: 移动窗口到下一个屏幕

### 2. 应用启动器 (app-launcher.lua)
- **Cmd+Shift+字母**: 快速启动应用
  - `Cmd+Shift+S`: Safari
  - `Cmd+Shift+C`: Chrome
  - `Cmd+Shift+T`: Terminal
  - `Cmd+Shift+V`: VSCode
  - `Cmd+Shift+F`: Finder
  - `Cmd+Shift+M`: Mail
  - `Cmd+Shift+N`: Notes
  - `Cmd+Shift+W`: WeChat
- **Cmd+Shift+A**: 显示应用选择器
- **Cmd+Tab**: 快速切换到上一个应用

### 3. 系统控制 (hotkeys.lua)
- **系统操作**:
  - `Cmd+Ctrl+L`: 锁屏
  - `Cmd+Ctrl+S`: 系统睡眠
  - `Cmd+Ctrl+R`: 重载 Hammerspoon 配置
  - `Cmd+Ctrl+C`: 打开 Hammerspoon 控制台
- **音量控制**:
  - `Cmd+Ctrl+M`: 静音/取消静音
  - `Cmd+Ctrl+Up/Down`: 音量调节
- **亮度控制**:
  - `Cmd+Ctrl+Shift+Up/Down`: 亮度调节
- **截图**:
  - `Cmd+Shift+3`: 全屏截图
  - `Cmd+Shift+4`: 区域截图
- **文本工具**:
  - `Cmd+Ctrl+T`: 插入当前时间
  - `Cmd+Ctrl+D`: 插入当前日期
- **网络控制**:
  - `Cmd+Ctrl+W`: 切换 WiFi 开关
- **目录快捷键**:
  - `Cmd+Ctrl+H`: 打开用户目录
  - `Cmd+Ctrl+J`: 打开下载目录
  - `Cmd+Ctrl+K`: 打开桌面目录
- **帮助**:
  - `Cmd+Ctrl+/`: 显示热键帮助

### 4. 系统工具 (utils.lua)
- **系统信息**:
  - `Cmd+Ctrl+I`: 显示系统信息
- **网络诊断**:
  - `Cmd+Ctrl+N`: 网络连通性测试
- **输入法切换**:
  - `Cmd+Ctrl+Space`: 切换输入法
- **网址快捷键**:
  - `Cmd+Ctrl+Shift+G`: 打开 GitHub
  - `Cmd+Ctrl+Shift+S`: 打开 Google
  - `Cmd+Ctrl+Shift+B`: 打开百度
- **剪贴板管理**:
  - `Cmd+Ctrl+V`: 显示剪贴板历史
- **快速记事**:
  - `Cmd+Ctrl+Q`: 添加快速笔记
  - `Cmd+Ctrl+Shift+Q`: 查看快速笔记

## 安装和使用

1. 确保已安装 [Hammerspoon](https://www.hammerspoon.org/)
2. 将配置文件放置在 `~/.hammerspoon/` 目录下
3. 重载 Hammerspoon 配置或重启 Hammerspoon
4. 配置会自动加载并显示启动消息

## 自定义配置

你可以根据需要修改各个模块的配置：

- 修改 `app-launcher.lua` 中的 `apps` 表来自定义应用启动快捷键
- 调整 `hotkeys.lua` 中的热键绑定
- 在 `utils.lua` 中添加更多实用工具

## 注意事项

- 首次使用时，macOS 可能会要求授予 Hammerspoon 辅助功能权限
- 某些功能（如系统控制）可能需要管理员权限
- 配置文件会自动监控变化并重载

## 故障排除

如果遇到问题：
1. 检查 Hammerspoon 控制台的错误信息 (`Cmd+Ctrl+C`)
2. 确保所有模块文件都在正确位置
3. 重启 Hammerspoon 应用程序

---

享受高效的 macOS 使用体验！