-- 应用快速启动模块
-- 提供快速启动和切换应用的功能

local log = hs.logger.new('app-launcher', 'info')

-- 应用启动器
local appLauncher = {}

-- 常用应用配置
local apps = {
    ["Safari"] = "Safari",
    ["Chrome"] = "Google Chrome",
    ["Firefox"] = "Firefox",
    ["Terminal"] = "Terminal",
    ["iTerm"] = "iTerm",
    ["VSCode"] = "Visual Studio Code",
    ["Finder"] = "Finder",
    ["Mail"] = "Mail",
    ["Calendar"] = "Calendar",
    ["Notes"] = "Notes",
    ["Slack"] = "Slack",
    ["WeChat"] = "WeChat",
    ["QQ"] = "QQ",
    ["Spotify"] = "Spotify",
    ["Music"] = "Music"
}

-- 启动或聚焦应用
function appLauncher.launchOrFocus(appName)
    local app = hs.application.find(appName)
    if app then
        -- 如果应用已运行，聚焦到它
        if app:isFrontmost() then
            -- 如果已经是前台应用，隐藏它
            app:hide()
            log.i("隐藏应用: " .. appName)
        else
            -- 否则聚焦到应用
            app:activate()
            log.i("聚焦到应用: " .. appName)
        end
    else
        -- 如果应用未运行，启动它
        hs.application.launchOrFocus(appName)
        log.i("启动应用: " .. appName)
    end
end

-- 快速启动应用的热键绑定
function appLauncher.bindHotkeys()
    -- 使用 Cmd+Shift+字母 来快速启动应用
    hs.hotkey.bind({"cmd", "shift"}, "S", function() appLauncher.launchOrFocus(apps["Safari"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "C", function() appLauncher.launchOrFocus(apps["Chrome"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "T", function() appLauncher.launchOrFocus(apps["Terminal"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "V", function() appLauncher.launchOrFocus(apps["VSCode"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "F", function() appLauncher.launchOrFocus(apps["Finder"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "M", function() appLauncher.launchOrFocus(apps["Mail"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "N", function() appLauncher.launchOrFocus(apps["Notes"]) end)
    hs.hotkey.bind({"cmd", "shift"}, "W", function() appLauncher.launchOrFocus(apps["WeChat"]) end)
    
    log.i("应用启动热键已绑定")
end

-- 应用选择器 (使用 hs.chooser)
function appLauncher.showAppChooser()
    local choices = {}
    
    -- 添加配置的应用到选择列表
    for key, appName in pairs(apps) do
        table.insert(choices, {
            text = key,
            subText = appName,
            appName = appName
        })
    end
    
    -- 创建选择器
    local chooser = hs.chooser.new(function(choice)
        if choice then
            appLauncher.launchOrFocus(choice.appName)
        end
    end)
    
    chooser:choices(choices)
    chooser:placeholderText("选择要启动的应用...")
    chooser:show()
end

-- 绑定应用选择器热键
hs.hotkey.bind({"cmd", "shift"}, "A", appLauncher.showAppChooser)

-- 窗口切换器
function appLauncher.showWindowChooser()
    local windows = {}
    local allWindows = hs.window.allWindows()
    
    for _, win in ipairs(allWindows) do
        if win:isStandard() and win:isVisible() then
            local app = win:application()
            if app then
                table.insert(windows, {
                    text = win:title(),
                    subText = app:name(),
                    window = win
                })
            end
        end
    end
    
    local chooser = hs.chooser.new(function(choice)
        if choice and choice.window then
            choice.window:focus()
        end
    end)
    
    chooser:choices(windows)
    chooser:placeholderText("选择要切换的窗口...")
    chooser:show()
end

-- 绑定窗口切换器热键
hs.hotkey.bind({"cmd", "shift"}, "W", appLauncher.showWindowChooser)

-- 快速切换到上一个应用
function appLauncher.switchToPreviousApp()
    local currentApp = hs.application.frontmostApplication()
    local allApps = hs.application.runningApplications()
    
    for _, app in ipairs(allApps) do
        if app ~= currentApp and not app:isHidden() and app:mainWindow() then
            app:activate()
            log.i("切换到上一个应用: " .. app:name())
            break
        end
    end
end

-- 绑定快速切换热键 (类似 Alt+Tab)
hs.hotkey.bind({"cmd"}, "Tab", appLauncher.switchToPreviousApp)

-- 初始化
appLauncher.bindHotkeys()

log.i("应用启动器模块已加载")

-- 导出模块
return appLauncher