-- 窗口管理模块
-- 提供窗口布局、移动、调整大小等功能

local log = hs.logger.new('window-management', 'info')

-- 获取主屏幕
local screen = hs.screen.mainScreen()
local max = screen:frame()

-- 窗口布局函数
local windowLayout = {}

-- 左半屏
function windowLayout.leftHalf()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x,
            y = max.y,
            w = max.w / 2,
            h = max.h
        })
        log.i("窗口移动到左半屏")
    end
end

-- 右半屏
function windowLayout.rightHalf()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x + (max.w / 2),
            y = max.y,
            w = max.w / 2,
            h = max.h
        })
        log.i("窗口移动到右半屏")
    end
end

-- 上半屏
function windowLayout.topHalf()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x,
            y = max.y,
            w = max.w,
            h = max.h / 2
        })
        log.i("窗口移动到上半屏")
    end
end

-- 下半屏
function windowLayout.bottomHalf()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x,
            y = max.y + (max.h / 2),
            w = max.w,
            h = max.h / 2
        })
        log.i("窗口移动到下半屏")
    end
end

-- 全屏
function windowLayout.fullScreen()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame(max)
        log.i("窗口全屏显示")
    end
end

-- 居中显示
function windowLayout.center()
    local win = hs.window.focusedWindow()
    if win then
        local f = win:frame()
        f.x = max.x + (max.w - f.w) / 2
        f.y = max.y + (max.h - f.h) / 2
        win:setFrame(f)
        log.i("窗口居中显示")
    end
end

-- 四分之一屏幕布局
function windowLayout.topLeft()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x,
            y = max.y,
            w = max.w / 2,
            h = max.h / 2
        })
        log.i("窗口移动到左上角")
    end
end

function windowLayout.topRight()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x + (max.w / 2),
            y = max.y,
            w = max.w / 2,
            h = max.h / 2
        })
        log.i("窗口移动到右上角")
    end
end

function windowLayout.bottomLeft()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x,
            y = max.y + (max.h / 2),
            w = max.w / 2,
            h = max.h / 2
        })
        log.i("窗口移动到左下角")
    end
end

function windowLayout.bottomRight()
    local win = hs.window.focusedWindow()
    if win then
        win:setFrame({
            x = max.x + (max.w / 2),
            y = max.y + (max.h / 2),
            w = max.w / 2,
            h = max.h / 2
        })
        log.i("窗口移动到右下角")
    end
end

-- 窗口在屏幕间移动
function windowLayout.moveToNextScreen()
    local win = hs.window.focusedWindow()
    if win then
        local nextScreen = win:screen():next()
        win:moveToScreen(nextScreen)
        log.i("窗口移动到下一个屏幕")
    end
end

-- 绑定热键
hs.hotkey.bind({"cmd", "alt"}, "Left", windowLayout.leftHalf)
hs.hotkey.bind({"cmd", "alt"}, "Right", windowLayout.rightHalf)
hs.hotkey.bind({"cmd", "alt"}, "Up", windowLayout.topHalf)
hs.hotkey.bind({"cmd", "alt"}, "Down", windowLayout.bottomHalf)
hs.hotkey.bind({"cmd", "alt"}, "F", windowLayout.fullScreen)
hs.hotkey.bind({"cmd", "alt"}, "C", windowLayout.center)

-- 四分之一屏幕热键
hs.hotkey.bind({"cmd", "alt", "shift"}, "Left", windowLayout.topLeft)
hs.hotkey.bind({"cmd", "alt", "shift"}, "Right", windowLayout.topRight)
hs.hotkey.bind({"cmd", "alt", "shift"}, "Down", windowLayout.bottomLeft)
hs.hotkey.bind({"cmd", "alt", "shift"}, "Up", windowLayout.bottomRight)

-- 移动到下一个屏幕
hs.hotkey.bind({"cmd", "alt"}, "N", windowLayout.moveToNextScreen)

log.i("窗口管理模块已加载")

-- 导出模块
return windowLayout