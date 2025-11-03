-- 热键配置模块
-- 集中管理所有自定义热键和快捷键

local log = hs.logger.new('hotkeys', 'info')

-- 热键管理器
local hotkeys = {}

-- 系统控制热键
function hotkeys.bindSystemHotkeys()
    -- 锁屏
    hs.hotkey.bind({"cmd", "ctrl"}, "L", function()
        hs.caffeinate.lockScreen()
        log.i("系统已锁屏")
    end)
    
    -- 睡眠
    hs.hotkey.bind({"cmd", "ctrl"}, "S", function()
        hs.caffeinate.systemSleep()
        log.i("系统进入睡眠")
    end)
    
    -- 重启 Hammerspoon
    hs.hotkey.bind({"cmd", "ctrl"}, "R", function()
        hs.reload()
    end)
    
    -- 显示 Hammerspoon 控制台
    hs.hotkey.bind({"cmd", "ctrl"}, "C", function()
        hs.openConsole()
        log.i("打开 Hammerspoon 控制台")
    end)
    
    log.i("系统控制热键已绑定")
end

-- 音量控制热键
function hotkeys.bindVolumeHotkeys()
    -- 静音/取消静音
    hs.hotkey.bind({"cmd", "ctrl"}, "M", function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(not device:muted())
        local status = device:muted() and "静音" or "取消静音"
        hs.alert.show("音频 " .. status)
        log.i("音频状态: " .. status)
    end)
    
    -- 音量增加
    hs.hotkey.bind({"cmd", "ctrl"}, "Up", function()
        local device = hs.audiodevice.defaultOutputDevice()
        local currentVolume = device:volume()
        local newVolume = math.min(100, currentVolume + 10)
        device:setVolume(newVolume)
        hs.alert.show("音量: " .. math.floor(newVolume) .. "%")
        log.i("音量调整到: " .. newVolume .. "%")
    end)
    
    -- 音量减少
    hs.hotkey.bind({"cmd", "ctrl"}, "Down", function()
        local device = hs.audiodevice.defaultOutputDevice()
        local currentVolume = device:volume()
        local newVolume = math.max(0, currentVolume - 10)
        device:setVolume(newVolume)
        hs.alert.show("音量: " .. math.floor(newVolume) .. "%")
        log.i("音量调整到: " .. newVolume .. "%")
    end)
    
    log.i("音量控制热键已绑定")
end

-- 亮度控制热键
function hotkeys.bindBrightnessHotkeys()
    -- 亮度增加
    hs.hotkey.bind({"cmd", "ctrl", "shift"}, "Up", function()
        local currentBrightness = hs.brightness.get()
        local newBrightness = math.min(100, currentBrightness + 10)
        hs.brightness.set(newBrightness)
        hs.alert.show("亮度: " .. math.floor(newBrightness) .. "%")
        log.i("亮度调整到: " .. newBrightness .. "%")
    end)
    
    -- 亮度减少
    hs.hotkey.bind({"cmd", "ctrl", "shift"}, "Down", function()
        local currentBrightness = hs.brightness.get()
        local newBrightness = math.max(0, currentBrightness - 10)
        hs.brightness.set(newBrightness)
        hs.alert.show("亮度: " .. math.floor(newBrightness) .. "%")
        log.i("亮度调整到: " .. newBrightness .. "%")
    end)
    
    log.i("亮度控制热键已绑定")
end

-- 截图热键
function hotkeys.bindScreenshotHotkeys()
    -- 全屏截图
    hs.hotkey.bind({"cmd", "shift"}, "3", function()
        hs.task.new("/usr/sbin/screencapture", function(exitCode, stdOut, stdErr)
            if exitCode == 0 then
                hs.alert.show("全屏截图已保存")
                log.i("全屏截图完成")
            end
        end, {"-c"}):start()
    end)
    
    -- 区域截图
    hs.hotkey.bind({"cmd", "shift"}, "4", function()
        hs.task.new("/usr/sbin/screencapture", function(exitCode, stdOut, stdErr)
            if exitCode == 0 then
                hs.alert.show("区域截图已保存")
                log.i("区域截图完成")
            end
        end, {"-s", "-c"}):start()
    end)
    
    log.i("截图热键已绑定")
end

-- 文本处理热键
function hotkeys.bindTextHotkeys()
    -- 快速输入当前时间
    hs.hotkey.bind({"cmd", "ctrl"}, "T", function()
        local currentTime = os.date("%Y-%m-%d %H:%M:%S")
        hs.pasteboard.setContents(currentTime)
        hs.eventtap.keyStrokes(currentTime)
        log.i("插入当前时间: " .. currentTime)
    end)
    
    -- 快速输入当前日期
    hs.hotkey.bind({"cmd", "ctrl"}, "D", function()
        local currentDate = os.date("%Y-%m-%d")
        hs.pasteboard.setContents(currentDate)
        hs.eventtap.keyStrokes(currentDate)
        log.i("插入当前日期: " .. currentDate)
    end)
    
    log.i("文本处理热键已绑定")
end

-- WiFi 控制热键
function hotkeys.bindWiFiHotkeys()
    -- 切换 WiFi 开关
    hs.hotkey.bind({"cmd", "ctrl"}, "W", function()
        local wifiInterface = hs.wifi.interfaceDetails()
        if wifiInterface then
            local currentStatus = hs.wifi.currentNetwork()
            if currentStatus then
                -- WiFi 已连接，断开连接
                hs.task.new("/usr/sbin/networksetup", function(exitCode)
                    if exitCode == 0 then
                        hs.alert.show("WiFi 已关闭")
                        log.i("WiFi 已关闭")
                    end
                end, {"-setairportpower", "en0", "off"}):start()
            else
                -- WiFi 未连接，开启 WiFi
                hs.task.new("/usr/sbin/networksetup", function(exitCode)
                    if exitCode == 0 then
                        hs.alert.show("WiFi 已开启")
                        log.i("WiFi 已开启")
                    end
                end, {"-setairportpower", "en0", "on"}):start()
            end
        end
    end)
    
    log.i("WiFi 控制热键已绑定")
end

-- 快速打开常用目录
function hotkeys.bindDirectoryHotkeys()
    -- 打开用户目录
    hs.hotkey.bind({"cmd", "ctrl"}, "H", function()
        hs.task.new("/usr/bin/open", nil, {os.getenv("HOME")}):start()
        log.i("打开用户目录")
    end)
    
    -- 打开下载目录
    hs.hotkey.bind({"cmd", "ctrl"}, "J", function()
        hs.task.new("/usr/bin/open", nil, {os.getenv("HOME") .. "/Downloads"}):start()
        log.i("打开下载目录")
    end)
    
    -- 打开桌面目录
    hs.hotkey.bind({"cmd", "ctrl"}, "K", function()
        hs.task.new("/usr/bin/open", nil, {os.getenv("HOME") .. "/Desktop"}):start()
        log.i("打开桌面目录")
    end)
    
    log.i("目录快捷键已绑定")
end

-- 显示所有热键帮助
function hotkeys.showHelpChooser()
    local helpItems = {
        {text = "窗口管理", subText = "Cmd+Alt+方向键: 窗口布局"},
        {text = "应用启动", subText = "Cmd+Shift+字母: 快速启动应用"},
        {text = "系统控制", subText = "Cmd+Ctrl+L: 锁屏, Cmd+Ctrl+S: 睡眠"},
        {text = "音量控制", subText = "Cmd+Ctrl+M: 静音, Cmd+Ctrl+上下: 音量"},
        {text = "亮度控制", subText = "Cmd+Ctrl+Shift+上下: 亮度调节"},
        {text = "截图", subText = "Cmd+Shift+3/4: 全屏/区域截图"},
        {text = "文本工具", subText = "Cmd+Ctrl+T: 时间, Cmd+Ctrl+D: 日期"},
        {text = "WiFi控制", subText = "Cmd+Ctrl+W: 切换WiFi"},
        {text = "目录快捷", subText = "Cmd+Ctrl+H/J/K: 用户/下载/桌面目录"}
    }
    
    local chooser = hs.chooser.new(function(choice)
        -- 这里可以添加更详细的帮助信息
    end)
    
    chooser:choices(helpItems)
    chooser:placeholderText("Hammerspoon 热键帮助")
    chooser:show()
end

-- 绑定帮助热键
hs.hotkey.bind({"cmd", "ctrl"}, "/", hotkeys.showHelpChooser)

-- 初始化所有热键
function hotkeys.init()
    hotkeys.bindSystemHotkeys()
    hotkeys.bindVolumeHotkeys()
    hotkeys.bindBrightnessHotkeys()
    hotkeys.bindScreenshotHotkeys()
    hotkeys.bindTextHotkeys()
    hotkeys.bindWiFiHotkeys()
    hotkeys.bindDirectoryHotkeys()
    
    log.i("所有热键配置已加载")
end

-- 自动初始化
hotkeys.init()

log.i("热键配置模块已加载")

-- 导出模块
return hotkeys