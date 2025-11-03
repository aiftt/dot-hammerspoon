-- Hammerspoon 配置文件
-- 作者: lizhicheng
-- 版本: 1.0

-- 禁用动画以提高性能
hs.window.animationDuration = 0

-- 自动重载配置
function reloadConfig(files)
    doReload = false
    for _,file in pairs(files) do
        if file:sub(-4) == ".lua" then
            doReload = true
        end
    end
    if doReload then
        hs.reload()
    end
end
myWatcher = hs.pathwatcher.new(os.getenv("HOME") .. "/.hammerspoon/", reloadConfig):start()
hs.alert.show("配置已重载")

-- 加载各个模块
require("window-management")
require("app-launcher")
require("hotkeys")
require("utils")

-- 显示启动消息
hs.alert.show("Hammerspoon 配置已加载", 2)

-- 设置日志级别
hs.logger.defaultLogLevel = "info"

-- 创建主日志记录器
local log = hs.logger.new('init', 'info')
log.i("Hammerspoon 配置初始化完成")