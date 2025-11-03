-- 系统工具模块
-- 提供各种实用的系统功能和工具

local log = hs.logger.new('utils', 'info')

-- 工具模块
local utils = {}

-- 系统信息获取
function utils.getSystemInfo()
    local info = {
        hostname = hs.host.localizedName(),
        username = os.getenv("USER"),
        os_version = hs.host.operatingSystemVersionString(),
        uptime = hs.host.uptime(),
        battery = hs.battery.percentage(),
        wifi = hs.wifi.currentNetwork()
    }
    return info
end

-- 显示系统信息
function utils.showSystemInfo()
    local info = utils.getSystemInfo()
    local message = string.format(
        "主机名: %s\n用户: %s\nOS版本: %s\n运行时间: %.1f 小时\n电池: %d%%\nWiFi: %s",
        info.hostname,
        info.username,
        info.os_version,
        info.uptime / 3600,
        info.battery or 0,
        info.wifi or "未连接"
    )
    
    hs.alert.show(message, 5)
    log.i("显示系统信息")
end

-- 绑定系统信息热键
hs.hotkey.bind({"cmd", "ctrl"}, "I", utils.showSystemInfo)

-- 清理系统缓存
function utils.clearCache()
    local commands = {
        "sudo purge",  -- 清理内存
        "sudo dscacheutil -flushcache",  -- 清理DNS缓存
        "sudo killall -HUP mDNSResponder"  -- 重启DNS服务
    }
    
    hs.alert.show("开始清理系统缓存...")
    
    for _, cmd in ipairs(commands) do
        hs.task.new("/bin/bash", function(exitCode, stdOut, stdErr)
            if exitCode == 0 then
                log.i("执行成功: " .. cmd)
            else
                log.e("执行失败: " .. cmd .. " - " .. stdErr)
            end
        end, {"-c", cmd}):start()
    end
    
    hs.timer.doAfter(3, function()
        hs.alert.show("系统缓存清理完成")
    end)
end

-- 网络诊断工具
function utils.networkDiagnostic()
    local testHosts = {"8.8.8.8", "baidu.com", "google.com"}
    local results = {}
    
    hs.alert.show("开始网络诊断...")
    
    for _, host in ipairs(testHosts) do
        hs.task.new("/sbin/ping", function(exitCode, stdOut, stdErr)
            local status = exitCode == 0 and "✓" or "✗"
            table.insert(results, host .. ": " .. status)
            
            if #results == #testHosts then
                local message = "网络诊断结果:\n" .. table.concat(results, "\n")
                hs.alert.show(message, 5)
                log.i("网络诊断完成")
            end
        end, {"-c", "1", host}):start()
    end
end

-- 绑定网络诊断热键
hs.hotkey.bind({"cmd", "ctrl"}, "N", utils.networkDiagnostic)

-- 快速切换输入法
function utils.switchInputMethod()
    local currentSource = hs.keycodes.currentSourceID()
    local sources = hs.keycodes.layouts()
    
    -- 在可用输入法之间循环切换
    for i, source in ipairs(sources) do
        if source == currentSource then
            local nextIndex = (i % #sources) + 1
            hs.keycodes.setLayout(sources[nextIndex])
            hs.alert.show("切换到: " .. sources[nextIndex])
            log.i("切换输入法到: " .. sources[nextIndex])
            break
        end
    end
end

-- 绑定输入法切换热键
hs.hotkey.bind({"cmd", "ctrl"}, "Space", utils.switchInputMethod)

-- 快速打开网址
function utils.openURL(url)
    hs.task.new("/usr/bin/open", nil, {url}):start()
    log.i("打开网址: " .. url)
end

-- 常用网址快捷键
function utils.bindURLHotkeys()
    -- 打开 GitHub
    hs.hotkey.bind({"cmd", "ctrl", "shift"}, "G", function()
        utils.openURL("https://github.com")
    end)
    
    -- 打开 Google
    hs.hotkey.bind({"cmd", "ctrl", "shift"}, "S", function()
        utils.openURL("https://google.com")
    end)
    
    -- 打开百度
    hs.hotkey.bind({"cmd", "ctrl", "shift"}, "B", function()
        utils.openURL("https://baidu.com")
    end)
    
    log.i("网址快捷键已绑定")
end

-- 剪贴板历史管理
local clipboardHistory = {}
local maxClipboardHistory = 10

function utils.addToClipboardHistory(content)
    -- 避免重复添加相同内容
    for i, item in ipairs(clipboardHistory) do
        if item == content then
            table.remove(clipboardHistory, i)
            break
        end
    end
    
    -- 添加到历史记录开头
    table.insert(clipboardHistory, 1, content)
    
    -- 限制历史记录数量
    if #clipboardHistory > maxClipboardHistory then
        table.remove(clipboardHistory)
    end
end

function utils.showClipboardHistory()
    if #clipboardHistory == 0 then
        hs.alert.show("剪贴板历史为空")
        return
    end
    
    local choices = {}
    for i, content in ipairs(clipboardHistory) do
        local preview = string.sub(content, 1, 50)
        if string.len(content) > 50 then
            preview = preview .. "..."
        end
        
        table.insert(choices, {
            text = preview,
            subText = "剪贴板历史 #" .. i,
            content = content
        })
    end
    
    local chooser = hs.chooser.new(function(choice)
        if choice then
            hs.pasteboard.setContents(choice.content)
            hs.alert.show("已复制到剪贴板")
        end
    end)
    
    chooser:choices(choices)
    chooser:placeholderText("选择剪贴板历史...")
    chooser:show()
end

-- 监控剪贴板变化
local clipboardWatcher = hs.pasteboard.watcher.new(function()
    local content = hs.pasteboard.getContents()
    if content and string.len(content) > 0 then
        utils.addToClipboardHistory(content)
    end
end)
clipboardWatcher:start()

-- 绑定剪贴板历史热键
hs.hotkey.bind({"cmd", "ctrl"}, "V", utils.showClipboardHistory)

-- 快速记事本
local quickNotes = {}

function utils.addQuickNote()
    local note = hs.dialog.textPrompt("快速记事", "输入你的笔记:", "", "保存", "取消")
    if note then
        table.insert(quickNotes, {
            content = note,
            timestamp = os.date("%Y-%m-%d %H:%M:%S")
        })
        hs.alert.show("笔记已保存")
        log.i("添加快速笔记")
    end
end

function utils.showQuickNotes()
    if #quickNotes == 0 then
        hs.alert.show("暂无笔记")
        return
    end
    
    local choices = {}
    for i, note in ipairs(quickNotes) do
        local preview = string.sub(note.content, 1, 50)
        if string.len(note.content) > 50 then
            preview = preview .. "..."
        end
        
        table.insert(choices, {
            text = preview,
            subText = note.timestamp,
            content = note.content,
            index = i
        })
    end
    
    local chooser = hs.chooser.new(function(choice)
        if choice then
            hs.pasteboard.setContents(choice.content)
            hs.alert.show("笔记已复制到剪贴板")
        end
    end)
    
    chooser:choices(choices)
    chooser:placeholderText("选择笔记...")
    chooser:show()
end

-- 绑定快速记事热键
hs.hotkey.bind({"cmd", "ctrl"}, "Q", utils.addQuickNote)
hs.hotkey.bind({"cmd", "ctrl", "shift"}, "Q", utils.showQuickNotes)

-- 初始化工具模块
function utils.init()
    utils.bindURLHotkeys()
    log.i("系统工具模块初始化完成")
end

-- 自动初始化
utils.init()

log.i("系统工具模块已加载")

-- 导出模块
return utils