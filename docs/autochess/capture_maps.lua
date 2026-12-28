-- 只在 collect_maps.py 构建的临时 Lazy-IDE 工程运行。保持当前规程，不买卡、不开战。
local function 等待页面(key, seconds)
    assert(appear(key, seconds, .15), "未等到" .. key)
    ssleep(.25)
end

local function 开新局()
    等待页面("卫戍协议首页", 6)
    assert(not findOne("卫戍协议放弃模拟"), "存在未完成的模拟，停止采集")
    if not findOne("卫戍协议个人模拟") then
        tap("卫戍协议个人模拟")
        等待页面("卫戍协议个人模拟", 3)
    end
    tap("卫戍协议独立模拟")
    等待页面("卫戍协议开始模拟", 6)
    tap("卫戍协议开始模拟")
    等待页面("卫戍协议准备就绪", 12)
    tap("卫戍协议准备就绪")
    等待页面("卫戍协议选择分队", 15)
    tap("卫戍协议选择血最多分队")
    ssleep(.6)
    tap("卫戍协议准备就绪")
    -- 第三步还要确认自选编队，按钮的配色与前一步略有差异。
    if wait(function()
        return findOneStr("853|74|4ED8AF,862|80|4ED8AF,954|64|FFFFFF", .90)
            and findOne("卫戍协议准备就绪", .88)
    end, 6, .12) then
        ssleep(.3)
        tap("卫戍协议准备就绪")
    end
end

--- 仅在本机收到完整首回合截图并确认后，才允许退出本局。
local function 保存首回合(index)
    等待页面("卫戍协议战斗准备就绪", 95)
    ssleep(1.2)
    assert(findOne("卫戍协议战斗准备就绪"), "整备画面不稳定")
    print("MAP_READY " .. index)
    local ack = captureToken .. index
    local result = wait(function()
        if fileExist(ack .. ".done") then return "done" end
        if fileExist(ack .. ".next") then return "next" end
    end, 35, .2)
    assert(result and findOne("卫戍协议战斗准备就绪"), "未收到截图确认或整备画面已变化")
    delfile(ack .. "." .. result)
    return result
end

--- 退出和开战的确认按钮同色。只从左上角返回，并校验离开提示。
local function 退出本局()
    tap("卫戍协议战斗返回")
    等待页面("卫戍协议金币清零确定", 5)
    local label = ocro({ scale(510), scale(426), scale(1410), scale(533) }) or ""
    log("离开提示", label)
    assert(label:find("暂时离开") or label:find("模拟记录"), "未识别到离开提示")
    tap("卫戍协议金币清零确定")
    等待页面("卫戍协议放弃模拟", 40)
    assert(findOne("卫戍协议首页"), "未返回卫戍协议首页")
    tap("卫戍协议放弃模拟")
    等待页面("卫戍协议金币清零确定", 6)
    tap("卫戍协议金币清零确定")
    ssleep(1.2)
    assert(wait(function()
        if findOne("卫戍协议首页") then return not findOne("卫戍协议放弃模拟") end
        if findOne("卫戍协议结算返回主页") or findOne("卫戍协议返回主页") then
            tap("卫戍协议结算返回主页")
            ssleep(.6)
        end
    end, 25, .25), "结算后未回到空闲首页")
end

showControlBar(false)
assert(screen.width == 1920 and screen.height == 1080, "采集点位仅支持 1920x1080")
for index = 1, captureLimit do
    if not (index == 1 and captureCurrent) then 开新局() end
    local result = 保存首回合(index)
    退出本局()
    print("MAP_EXIT " .. index)
    if result == "done" then break end
end
