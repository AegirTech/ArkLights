local 是否保全图 = 0
local 添加低信赖 = false -- 编入信赖队员会加大ocr次数数量,会有可能闪退,先禁用

-- 常量定义
local DEFAULT_SKILL_CD = 10
MAX_SKILL_NOT_READY_COUNT = 25
MAX_SKILL_NOT_READY_COUNT_LOW = 40
MAX_SWIPE_PAGES = 18
local MAX_CARD_CHANGE = 3
DELAYED_SKILLS = { "爆裂黎明", "黄昏", "灯火不灭", "饱和复仇" } -- 技能黄标延迟消失技能
STORY_DIALOGS = { "剧情中", "剧情中2", "剧情中3", "剧情中4", "剧情中5", "剧情中6", "剧情中7", "生息演算剧情上" } -- 剧情对话标志
local BATTLE_STATES = { "作战中", "暂停中", "作战中2", "顶部目标生命值" }
DIRECTION_MAP = { Left = 4, Right = 2, Up = 1, Down = 3, None = 2 } --部署方向

-- 检查干员是否可部署（全局）
function canDeployOperator(costPos)
    if #costPos <= 1 then return false end
    local x = costPos[1] + scale(5)
    local y1 = costPos[2]
    local y2 = costPos[2] - scale(20) --点一下头像会上移20像素
    return cmpColor(x, y1, "FFFFFF", 0.95) == 1 or cmpColor(x, y2, "FFFFFF", 0.95) == 1
end

-- 处理技能数据的公共函数（全局）
function processSkillData(oper)
    if table.findk(oper, "skill_usage") then
        if oper["skill_usage"] == 1 then
            table.insert(无限放技能干员, oper["name"])
        elseif oper["skill_usage"] == 2 then
            技能指定次数干员[oper["name"]] = { oper["skill_times"] or 1, 0 }
        end
    end
    if table.findk(oper, "skill") then
        队员技能[oper["name"]] = oper["skill"]
    end
end

-- 初始化作业数据（全局）
function initHomeworkData(作业名, 是否自带, 不点赞)
    群组 = {}
    部署 = {}
    队员技能 = {}
    无限放技能干员 = {}
    技能指定次数干员 = {}
    作业 = loadHomework(作业名, 是否自带, 不点赞)
    log(作业, "读取作业成功")
end

-- 处理群组和干员数据（普通模式，全局）
function processGroupsAndOperatorsNormal(作业, 群组, 队员技能, 无限放技能干员, 技能指定次数干员)
    local groups = 作业["groups"]
    if groups and #groups > 0 then
        for _, group in ipairs(groups) do
            群组[group["name"]] = group["opers"]
            for _, oper in ipairs(group["opers"]) do
                processSkillData(oper)
            end
            if table.findk(group, "skill") then
                for _, oper in ipairs(group["opers"]) do
                    队员技能[oper["name"]] = group["skill"]
                end
            end
        end
    end
    for _, oper in ipairs(作业["opers"]) do
        processSkillData(oper)
    end
end

-- 处理群组和干员数据（保全模式，全局：sss.lua 复用）
function processGroupsAndOperatorsSSS()
    local groups = 作业["groups"]
    if groups and #groups > 0 then
        for _, group in ipairs(groups) do
            群组[group["name"]] = group["opers"]
            群组[group["name"]]["qty_reqd"] = group["qty_reqd"] or 1
            for _, oper in ipairs(group["opers"]) do
                processSkillData(oper)
            end
            if table.findk(group, "skill") then
                for _, oper in ipairs(group["opers"]) do
                    队员技能[oper["name"]] = group["skill"]
                end
            end
        end
    end
end

-- 初始化编队相关变量
local function initTeamVariables()
    local 编入数量 = 0
    local 未编入 = {}
    local 未编入干员 = {}
    local 未编入数量 = 0
    local 干员职业 = JsonDecode(readFile("character_type_list.json"))
    log("读取干员职业成功")
    local printChar = function(t)
        for _, i in ipairs(t) do
            log("需要干员", i["name"], ",职业", 干员职业[i["name"]])
        end
    end
    return 编入数量, 未编入, 未编入干员, 未编入数量, 干员职业, printChar
end

-- 等待编队界面并清空选择
local function waitTeamInterfaceAndClear(快捷编队按钮)
    appear(快捷编队按钮, 3)
    if not wait(function()
            if findOne("编队清空选择") then return true end
            tap(快捷编队按钮)
            sleep(10)
        end, 5) then
        return false
    end
    if not wait(function()
            if findOne("无干员选中") then return true end
            tap("编队清空选择")
        end, 5) then
        return false
    end
    if not findOne("职业选择") then
        tap("职业选择")
        appear("职业选择", 2)
    end
    if not findOne("等级降序") then
        tap("等级降序")
        appear("等级降序", 2)
    end
    return true
end

-- 创建choseChar函数（公共核心逻辑）
local function createChoseChar(干员职业, 未编入, 未编入干员, 未编入数量, 编入数量, isSSS)
    return function(干员, 是否群组)
        local 记录未编入数量
        local group_selected = 0
        local 群组需要数量 = 1
        if 是否群组 then
            记录未编入数量 = 未编入数量
            if isSSS then
                群组需要数量 = 干员["qty_reqd"]
            end
        end

        for i = 1, 8 do
            local 干员名字字符串 = ""
            local 干员目录 = {}
            for _, item in ipairs(干员) do
                if 干员职业[item["name"]] == operator_job[i] then
                    干员名字字符串 = 干员名字字符串 .. item["name"]
                    if not isSSS then
                        item["skill"] = item["skill"] or 1
                    end
                    table.insert(干员目录, item["name"] .. item["skill"])
                end
            end

            if 干员名字字符串 ~= "" and group_selected == 0 then
                if not findOne("普通作战编队列表" .. i) then
                    tap("普通作战编队列表" .. i)
                    appear("普通作战编队列表" .. i)
                    sleep(200)
                end

                local 选择干员参数 = isSSS and { 干员目录, "待编队干员", 是否群组, 群组需要数量 } or { 干员目录, "待编队干员", 是否群组 }
                未编入 = 选择干员(table.unpack(选择干员参数))

                if not isSSS then
                    log("未编入结果", 未编入[1], 未编入[2])
                    if 未编入[1] > 0 then
                        --按等级升序再找一遍，只传入未选择的干员避免重复选择
                        local 未选择目录 = 未编入[3]
                        tap("等级降序")
                        ssleep(.8)
                        swipe_next_page(1)
                        ssleep(.8)
                        未编入 = 选择干员(未选择目录, "待编队干员", 是否群组)
                        tap("等级降序")
                        ssleep(.8)
                    end
                end

                未编入数量 = 未编入数量 + 未编入[1]
                if 是否群组 and 未编入[1] == 0 then
                    group_selected = 1
                    未编入数量 = 记录未编入数量
                    编入数量 = 编入数量 + 1
                end

                if 未编入数量 == 1 and 未编入干员[1] == nil then
                    log(i, 未编入[2])
                    未编入干员 = { i, 未编入[2] }
                elseif 是否群组 == nil and 未编入数量 > 1 then
                    log("缺少干员超过1个")
                    if isSSS then
                        exitScript()
                    else
                        return false
                    end
                end

                if not 是否群组 then 编入数量 = #干员目录 + 编入数量 end
            end

            if i == 8 then
                if not findOne("职业选择all") then
                    tap("职业选择all")
                    appear("职业选择all", 2)
                    sleep(300)
                end
            end
        end
    end
end

-- 处理编队完成后的逻辑
local function handleTeamComplete(未编入数量, 未编入干员, 快捷编队按钮, isSSS)
    if 未编入数量 >= 1 then
        log.warn("编队未完成，需要手动编队")
        sleep(1000)
        if isSSS then
            path.跳转("首页")
        else
            captureqqimagedeliver("WARN", "自动战斗编队失败", "缺少干员过多,编队未完成")
        end
        return false
    end
    return true
end

-- 创建do_strategy函数（公共，全局）
function createDoStrategy(已部署干员, 延迟消失技能, 技能名称范围, 查找技能偏移)
    技能名称范围 = 技能名称范围 or "技能名称范围"
    查找技能偏移 = 查找技能偏移 or 0
    local isIB = (技能名称范围 == "ib_技能名称范围")
    return function()
        for k, v in pairs(技能指定次数干员) do log(k, v) end
        for k, v in pairs(已部署干员) do
            if table.search(无限放技能干员, k) or (技能指定次数干员[k] and 技能指定次数干员[k][2] < 技能指定次数干员[k][1]) then
                地图坐标 = 地图数据0[v[2] + 1][v[1] + 1]
                log("干员 " .. k .. " 实际坐标", scale(地图坐标[1]), scale(地图坐标[2]))
                local intX, intY = 查找技能(地图坐标[1], 地图坐标[2], 查找技能偏移)
                if intX > -1 then
                    log("干员" .. k .. "技能就绪,实际坐标", scale(地图坐标[1]), scale(地图坐标[2]))
                    tap({ scale(地图坐标[1]), scale(地图坐标[2]) })
                    if isIB then
                        sleep(550)
                    else
                        sleep(30)
                        点暂停()
                        appear("暂停中", 0.5)
                        sleep(300)
                    end
                    keepCapture()
                    local p = findOne("技能ready")
                    local skill_name = ocro(技能名称范围)
                    if p then
                        tap({ p[1] - 20, p[2] - 50 })
                    else
                        tap("开技能")
                    end
                    if isIB then
                        sleep(550)
                    else
                        sleep(300)
                    end
                    releaseCapture()
                    if not findOne("子弹时间", 0.85) then
                        if 技能指定次数干员[k] then 技能指定次数干员[k][2] = 技能指定次数干员[k][2] + 1 end
                        if isIB then
                            sleep(150)
                            if skill_name and table.includes(延迟消失技能, skill_name) then sleep(500) end
                        else
                            点战斗()
                            local sleepTime = 150
                            if skill_name and table.includes(延迟消失技能, skill_name) then sleepTime = 400 end
                            sleep(sleepTime)
                        end
                    end
                    if isIB then
                        tap("点cost")
                        sleep(100)
                    else
                        tap("点cost")
                        sleep(50)
                    end
                end
            end
        end
    end
end

-- 创建sleep_and_do_strategy函数（公共，全局）
function createSleepAndDoStrategy(do_strategy, useSSleep)
    return function(delay)
        local start = time()
        while time() - start < delay do
            keepCapture()
            do_strategy()
            if useSSleep then
                ssleep(1) -- 1s检查一次 太卡了
            else
                sleep(100)
            end
        end
        releaseCapture()
    end
end

-- 处理部署指令（公共逻辑）
local function processDeployInstruction(部署指令, 干员列表, 群组, 已部署干员, 训练地图, isSSS, 已部署格子, 部署顺序)
    local 需要cost = {}
    local 干员排位 = table.search(干员列表, 部署指令["name"])
    local shouldSkip = false
    local shouldMoveToEnd = false
    log(部署指令["name"], "在第", 干员排位)

    if 干员排位 then
        已部署干员[部署指令["name"]] = 部署指令["location"]
        需要cost = 坐标列表[干员排位]
        if not isSSS then
            log("干员列表", 干员列表)
        end
    elseif 群组[部署指令["name"]] then
        local 找到 = false

        if isSSS then
            local 行 = 部署指令["location"][1]
            local 列 = 部署指令["location"][2]
            log("群组部署命令", 部署指令["name"])

            if 已部署格子[行][列]["终端"] and 已部署格子[行][列]["times"] > 5 then
                log("行", 行, "列", 列, 已部署格子[行][列]["终端"], 已部署格子[行][列]["times"])
                shouldMoveToEnd = false
                goto 跳过检测
            end
            if string.finds(部署指令["name"], { "终端" }) and 已部署格子[行][列]["times"] < 5 then
                log("行", 行, "列", 列, 已部署格子[行][列]["times"])
                goto 跳过检测
            end
            if string.finds(部署指令["name"], { "工具人" }) and 已部署格子[行][列]["times"] >= 4 then
                shouldMoveToEnd = false
                goto 跳过检测
            end
            shouldMoveToEnd = true
        end

        for i, v in ipairs(群组[部署指令["name"]]) do
            干员排位 = table.search(干员列表, v["name"])
            if 干员排位 then
                已部署干员[v["name"]] = 部署指令["location"]
                需要cost = 坐标列表[干员排位]
                if isSSS then
                    local 行 = 部署指令["location"][1]
                    local 列 = 部署指令["location"][2]
                    已部署格子[行][列]["name"] = v["name"]
                end
                找到 = true
                break
            end
        end

        ::跳过检测::
        if isSSS and shouldMoveToEnd then
            table.insert(部署, 部署[部署顺序])
        end

        if not 找到 and 训练地图 == 0 then
            shouldSkip = true
        end
    else
        log("未找到干员,干员列表", 干员列表)
        if 训练地图 == 0 then
            shouldSkip = true
        end
    end

    return 需要cost, 干员排位, shouldSkip
end

-- 处理部署操作后的逻辑（保全模式需要更新已部署格子）
local function afterDeployOperator(部署指令, 干员排位, 下排干员数量, isSSS, 已部署格子)
    if isSSS and 部署指令 then
        local 行 = 部署指令["location"][1]
        local 列 = 部署指令["location"][2]
        log(已部署格子[行][列])
        if string.finds(部署指令["name"], { "终端" }) then
            已部署格子[行][列]["终端"] = true
        elseif string.finds(部署指令["name"], { "核心" }) then
            已部署格子[行][列]["核心"] = true
        end
        已部署格子[行][列]["times"] = 已部署格子[行][列]["times"] + 1
    end
    return 下排干员数量 - 1
end

-- MAA协议Swipe的extra_swipe方向偏移,1/2/3/4=上/下/左/右
local EXTRA_SWIPE_OFFSET = { { 0, -1 }, { 0, 1 }, { -1, 0 }, { 1, 0 } }

-- 在MAA协议720p基准矩形[x,y,w,h]内随机取点并转设备坐标,w、h过小视为精确点
local 随机矩形取点 = function(rect)
    local x = scale(rect[1] * 1.5)
    local y = scale(rect[2] * 1.5)
    local w = scale((rect[3] or 0) * 1.5)
    local h = scale((rect[4] or 0) * 1.5)
    if w <= 1 and h <= 1 then return x, y end
    -- 三角分布取点,集中在矩形中心附近,近似MAA的正态分布采样
    return math.floor(x + (math.random() + math.random()) / 2 * w),
        math.floor(y + (math.random() + math.random()) / 2 * h)
end

-- MAA协议Click(点击)指令:rect像素区域或location格子二选一,rect优先,不做识别直接点击
执行点击指令 = function(指令)
    点战斗()
    local x, y
    if 指令["rect"] then
        x, y = 随机矩形取点(指令["rect"])
    elseif 指令["location"] then
        local 行 = 地图数据0[指令["location"][2] + 1]
        if not 行 or not 行[指令["location"][1] + 1] then
            log("点击格子超出地图数据", 指令["location"][1], 指令["location"][2])
            return
        end
        local 地图坐标 = 行[指令["location"][1] + 1]
        x, y = scale(地图坐标[1]), scale(地图坐标[2])
    else
        log("点击指令缺少rect和location,跳过")
        return
    end
    log("执行点击", x, y)
    tap({ x, y })
end

-- MAA协议Swipe(滑动)指令:从begin矩形滑动到end矩形
-- gesture按距离匀速分发,无法复现slope_in/slope_out的非默认变速轨迹(MAA默认斜率1.0即匀速直线),故忽略
执行滑动指令 = function(指令)
    if not 指令["begin"] or not 指令["end"] then
        log("滑动指令缺少begin或end,跳过")
        return
    end
    点战斗()
    local x1, y1 = 随机矩形取点(指令["begin"])
    local x2, y2 = 随机矩形取点(指令["end"])
    local duration = math.floor(tonumber(指令["duration"]) or 0)
    if duration <= 0 then duration = 200 end
    local extra = tonumber(指令["extra_swipe"]) or 0
    -- extra_swipe:主滑结束后停150ms,再用第二根手指接力补偿滑动100px·200ms(同deploy finger2的错峰写法)
    local fingers = {
        { point = { { x1, y1 }, { x2, y2 } }, duration = duration },
    }
    local 总时长 = duration
    if extra >= 1 and extra <= 4 then
        local dist = scale(150)
        local offset = EXTRA_SWIPE_OFFSET[extra]
        总时长 = duration + 150 + 200
        table.insert(fingers, {
            point = { { x2, y2 }, { x2 + offset[1] * dist, y2 + offset[2] * dist } },
            duration = 200,
            start = duration + 150,
        })
    end
    log("执行滑动", x1, y1, x2, y2, duration, "extra", extra)
    gesture(fingers)
    local waited = 0
    -- with_pause:滑动距离超过阈值(MAA 20px@720p)后按一次返回键暂停
    if 指令["with_pause"] then
        local 暂停距离 = scale(30)
        local 滑动距离 = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
        if 滑动距离 > 暂停距离 then
            local t = math.floor(duration * 暂停距离 / 滑动距离)
            sleep(t)
            waited = waited + t
            keyPress(4)
        end
    end
    sleep(max(0, 总时长 - waited))
end

-- 处理指令类型（公共逻辑）
local function processInstructionType(部署指令, 已部署干员, 波数依赖, 波数依赖顺序, 部署顺序, 训练地图)
    if 部署指令["type"] == "Retreat" or 部署指令["type"] == "retreat" or 部署指令["type"] == "撤退" then
        if not 部署指令["location"] then
            部署指令["location"] = 已部署干员[部署指令["name"]]
        end
        撤退干员(部署指令["location"])
        点战斗()
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "Skill" or 部署指令["type"] == "skill" or 部署指令["type"] == "技能" then
        波数依赖顺序 = 部署顺序
        波数依赖[波数依赖顺序] = 部署指令
        波数依赖命令数 = 波数依赖顺序
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "SpeedUp" or 部署指令["type"] == "BulletTime" then
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "SkillUsage" then
        if 部署指令["skill_usage"] == 1 then
            table.insert(无限放技能干员, 部署指令["name"])
        elseif 部署指令["skill_usage"] == 0 then
            table.removev(无限放技能干员, 部署指令["name"])
        elseif 部署指令["skill_usage"] == 2 then
            table.insert(无限放技能干员, 部署指令["name"])
        end
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "Output" then
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "MoveCamera" then
        移动相机(部署指令["distance"])
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "Click" or 部署指令["type"] == "click" or 部署指令["type"] == "CLICK" or 部署指令["type"] == "点击" then
        执行点击指令(部署指令)
        部署顺序 = 部署顺序 + 1
    elseif 部署指令["type"] == "Swipe" or 部署指令["type"] == "swipe" or 部署指令["type"] == "SWIPE" or 部署指令["type"] == "滑动" then
        执行滑动指令(部署指令)
        部署顺序 = 部署顺序 + 1
    elseif 训练地图 == 0 then
        log("跳过指令")
        部署顺序 = 部署顺序 + 1
    end
    return 部署顺序, 波数依赖顺序
end

-- 处理波数依赖指令中的Deploy类型（公共逻辑）
local function processWaveDeployInstruction(wave依赖指令, 干员列表, 群组, 已部署干员, 下排干员数量, cost, isSSS, 已部署格子)
    local 干员排位 = table.findk(干员列表, wave依赖指令["name"])
    log(wave依赖指令["name"], "干员排位", 干员排位)

    if 干员排位 and 干员排位 > 0 then
        local 需要 = 费用列表(干员排位)
        log(需要)
        if cost >= 需要 then
            部署操作(干员排位, wave依赖指令)
            已部署干员[wave依赖指令["name"]] = wave依赖指令["location"]
            下排干员数量 = 下排干员数量 - 1
            if isSSS then
                local 行 = wave依赖指令["location"][1]
                local 列 = wave依赖指令["location"][2]
                已部署格子[行][列]["name"] = wave依赖指令["name"]
                已部署格子[行][列]["times"] = 已部署格子[行][列]["times"] + 1
            end
            点战斗()
            return true, 下排干员数量
        end
    elseif 群组[wave依赖指令["name"]] then
        log(干员列表)
        for i, v in ipairs(群组[wave依赖指令["name"]]) do
            干员排位 = table.search(干员列表, v["name"])
            log(v["name"], "群组内干员排位", 干员排位)
            if 干员排位 then
                local 需要 = 费用列表(干员排位)
                if cost >= 需要 then
                    部署操作(干员排位, wave依赖指令)
                    已部署干员[v["name"]] = wave依赖指令["location"]
                    下排干员数量 = 下排干员数量 - 1
                    if isSSS then
                        local 行 = wave依赖指令["location"][1]
                        local 列 = wave依赖指令["location"][2]
                        已部署格子[行][列]["name"] = v["name"]
                        已部署格子[行][列]["times"] = 已部署格子[行][列]["times"] + 1
                    end
                    点战斗()
                    return true, 下排干员数量
                end
            end
        end
    end
    return false, 下排干员数量
end

-- 处理保全换牌逻辑
handleCardChange = function(alreadyTapped)
    if findOne("开始行动保全") then
        if not alreadyTapped then
            tap("开始行动保全")
        end
        是否保全图 = 1
    end
    if findOne("保全换牌") then
        local 换牌数 = 0
        while true do
            if findOne("保全换牌") then
                干员列表 = 获取费用列表()
                local 需要换牌的职业 = { "特种", "辅助", "医疗", "召唤物" }
                for _, i in ipairs(干员列表) do
                    if table.search(需要换牌的职业, i[1]) then
                        tap({ scale(i[3]), scale(i[4]) })
                        换牌数 = 换牌数 + 1
                        sleep(50)
                        if 换牌数 > MAX_CARD_CHANGE then
                            break
                        end
                    end
                end
                tap("保全换牌")
                break
            end
            sleep(500)
        end
    end
end

fetchMaps = function()
    local path = getWorkPath() .. '/maps.zip'
    local extract_path = getWorkPath() .. '/maps'
    toast("开始更新地图,大概耗时10s左右,请等待完成提示")
    ui.setButton("map_online", "联网更新地图包(正在下载)")
    if download_from_alist("maps.zip", getWorkPath()) then
        unZip(path, extract_path)
        toast("地图包更新成功")
        ui.setButton("map_online", "联网更新地图包(下载完成)")
    else
        log.warn("地图包版本获取失败,请稍后再试")
        ui.setButton("map_online", "联网更新地图包(下载失败，请重试)")
    end
    load_map_version()
end

load_map_version = function()
    local version_path = getWorkPath() .. '/maps/version.json'
    if fileExist(version_path) then
        local f = io.open(version_path, "r")
        local version = f:read("*a")
        f:close()
        ui.setText("map_ver_text", "当前地图版本: " .. version)
    end
end

fetchLocalMaps = function()
    local path = "mnt/sdcard/Pictures/maps.zip"
    if not fileExist(path) then
        toast("本地地图包不存在,请检查后重试")
        ssleep(2)
        exit()
    end
    toast("开始更新地图包")
    local extract_path = getWorkPath() .. '/maps'
    unZip(path, extract_path)
    log("本地更新地图成功")
    exit()
end

--加载地图格子数据
loadMap = function(关卡名)
    return JsonDecode(readFile(getWorkPath() .. '/maps/' .. 关卡名 .. ".json"))
end

--- 加载作业
--- @param levelName string 关卡名字
--- @param isLocal boolean 是否自带
--- @param 不点赞 boolean 是否不点赞
loadHomework = function(levelName, isLocal, 不点赞)
    local levelName = levelName or ''
    if isLocal then --自带的作业,比如肉鸽的
        return JsonDecode(readFile(levelName .. ".json"))
    else
        local prtsCode = levelName or ''
        log("读取PRTS作业站作业", prtsCode, "并自动点赞")

        local url = 'https://prts.maa.plus/copilot/get/' .. prtsCode
        ::重试::
        local ret, code = httpGet(url)
        -- log(ret)
        local status, data = pcall(JsonDecode, ret)
        if not status then
            toast("未解析到作业,15s后重试")
            ssleep(15)
            goto 重试
        end
        local x = get(data, 'data', 'content')
        local levelInfo = JsonDecode(x)
        if not 不点赞 then
            local ret, code = httpPost('https://prts.maa.plus/copilot/rating',
                JsonEncode({ rating = "Like", id = tonumber(prtsCode), }), 30,
                "Content-Type: application/json")
            log(prtsCode, ret)
        end
        return levelInfo
    end
end

-- 辅助作战，手打时自动放技能
auto_skill = function()
    --特殊fix，部分蠢蛋技能需要限制使用次数
    local skillMaxUseTimes = { 横扫架势 = 1, 我无 = 5, 雪境生存法则 = 1, 玲珑 = 1 }

    --特殊fix，部分蠢蛋技能充值太快
    local skillCd = { 异刃斩 = 5, RMA长钉 = 5, 辉煌裂片 = 5, 除恶 = 2, 我无 = 3, 自走车出击！ = 3, 解构与爆破 = 5 }

    local skillUseTimes = {}
    local skillArray = {}
    local skillFind
    local blackList = { { -1, -1 } }

    local skillRelease = function()
        log("try skillRelease")
        wait(function()
            local p = findOne("技能ready")
            if p then
                tap({ p[1] - 20, p[2] - 50 })
            else
                tap("开技能")
            end
            if disappear("生命值蓝", 1) then
                return true
            else
                tap("点cost")
                disappear("生命值蓝", 1)
            end
        end)
    end

    local isInBlackList = function(tb1, tb2)
        if tb2 and #tb2 > 0 then
            for _, v in ipairs(tb2) do
                if math.abs(tb1[1] - v[1]) + math.abs(tb1[2] - v[2]) < 20 then
                    return true
                end
            end
        end
    end

    while true do
        --skillFind1 = findOne("技能亮",0.93)
        skillFindAll = findOnes("技能亮", 0.93)
        --[===[        if skillFind then
			log(skillFind)
			log(skillFindAll)
        end]===]

        startBattle = findOne("开始行动")
        --startBattle = false
        if startBattle then
            blackList = { { -1, -1 } }
            skillArray = {}
            skillUseTimes = {}
            --log("重新开始战斗，清理")
        end
        --log(skillFindAll)
        for i = 1, #skillFindAll do
            skillFind = { skillFindAll[i]["x"], skillFindAll[i]["y"] }

            -- xy坐标 + 此次找到的时间戳 + 技能最低冷却间隔
            local skillUse = { skillFind[1], skillFind[2], os.time(), DEFAULT_SKILL_CD }
            local usedTimeGap = -1
            local findIndex = 0

            -- 查找历史使用记录
            for j = 1, #skillArray do
                local dx = skillArray[j][1] - skillUse[1]
                local dy = skillArray[j][2] - skillUse[2]
                if math.abs(dx) + math.abs(dy) < 10 then
                    findIndex = j
                    usedTimeGap = skillUse[3] - skillArray[j][3]
                    skillUse[4] = skillArray[j][4]
                    break
                end
            end

            if isInBlackList(skillFind, blackList) or (usedTimeGap ~= -1 and usedTimeGap < skillUse[4]) then
                if usedTimeGap ~= -1 and usedTimeGap < skillUse[4] then
                    log("技能CD中，忽略本次查找到的结果")
                end
                goto continue
            end

            tap({ skillFind[1], skillFind[2] + scale(140) })
            -- appear("技能ready", 5)
            ssleep(0.1)
            appear("生命值蓝", 5)
            --ocr 干员技能名字
            local skillName = ocr("技能名称范围")

            --查不到技能就点就完事了
            if skillName and #skillName > 0 then
                --print (blackList,skillFind)
                local skill = skillName[1]["text"]

                -- 有特殊CD时间的，塞进去
                if skillCd[skill] then
                    skillUse[4] = skillCd[skill]
                end

                -- 记一次技能使用
                if not skillUseTimes[skill] then
                    skillUseTimes[skill] = 1
                else
                    skillUseTimes[skill] = skillUseTimes[skill] + 1
                end

                -- 判定此次使用后使用次数是否超限
                if skillMaxUseTimes[skill]
                    and skillUseTimes[skill] >= skillMaxUseTimes[skill] then
                    --print("禁用技能")
                    --print(skill)
                    table.insert(blackList, skillFind)
                end
            end
            --使用技能
            skillRelease()

            -- 存入使用记录
            if findIndex == 0 then
                --log("新增使用记录")
                table.insert(skillArray, skillUse)
            else
                skillArray[findIndex] = skillUse
            end

            ::continue::
        end
        ssleep(0.3)
    end
    exit()
end

auto_prts = function(作业名, 需要编队, 是否自带)
    local 技能未就绪 = 0
    local homework = 作业名
    log("prts作战开始", homework)
    local 干员名单 = ""

    initHomeworkData(作业名, 是否自带, false)
    processGroupsAndOperatorsNormal(作业, 群组, 队员技能, 无限放技能干员, 技能指定次数干员)
    log("读取群组成功")
    --print(地图)
    log(作业["stage_name"])
    local status, 地图数据 = pcall(loadMap, 作业["stage_name"])
    if not status then
        stop("地图数据读取失败,请去测试功能内更新地图包", '', true, true)
    end
    地图数据0 = 地图数据[1] --放技能坐标
    地图数据1 = 地图数据[2] --放置干员坐标
    地图类型 = 地图数据[3] --地图类型,主要用来区别杀敌数位置:1普通，2剿灭, 3保全, 4肉鸽, 5悖论模拟
    训练地图 = 地图数据[4] --是否是教学关0否,1是
    log("读取地图数据成功", "地图类型", 地图类型, "训练地图", 训练地图)
    if findOne("沙盘推演确定") then
        log("沙盘推演选择界面")
        log(作业["sandtable"])
        ssleep(.2)
        if 作业["sandtable"] then --没有就不打
            if not appear("沙盘推演1级列表" .. 作业["sandtable"][1], 2) then
                tap("沙盘推演1级列表" .. 作业["sandtable"][1])
            end
            appear("沙盘推演2级红")
            ssleep(.2)
            if not appear("沙盘推演2级列表" .. 作业["sandtable"][2], 2) then
                tap("沙盘推演2级列表" .. 作业["sandtable"][2])
            end
            ssleep(.2)
        else
            tap("返回")
            return
        end
        tap("沙盘推演确定")
        ssleep(.8)
        if not appear("开始险地作战") then
            log("沙盘推演选择错误")
        end
        tap("开始险地作战")
        appear("快捷编队", 3)
    end
    if 需要编队 == true and 训练地图 == 0 then
        if 地图类型 == 5 then
            tap("悖论模拟界面")
            -- 悖论模拟选技能
            local function selectParadoxSkill()
                if not wait(function()
                        if findOne("悖论模拟选择技能") then return true end
                    end, 3) then
                    log("低星干员无技能,跳过选择技能")
                    return
                end
                local skillNum = 作业["opers"][1]["skill"]
                if skillNum and skillNum >= 1 and skillNum <= 3 then
                    tap("悖论模拟技能" .. skillNum)
                    sleep(400)
                    tap("悖论模拟技能" .. skillNum)
                end
            end
            selectParadoxSkill()
        else
            if 自动编队(作业["opers"], 群组) == false then return "编队失败" end
        end
        releaseCapture()
    end
    handleCardChange(false)
    if 地图类型 ~= 5 and not wait(function()
            local p = findAny({ "开始行动红按钮", "开始行动突袭", "开始行动演习", "开始行动肉鸽", "开始行动悖论模拟", "开始行动磨难", "开始行动故事集S" })
            log(p)
            if p then
                tap(p)
                -- TODO 2秒太慢 => 一开始就用0秒, 2秒内增加至2秒
                return disappear(p, 5)
            end
        end, 10) then
        return
    end
    if not wait(function()
            --[===[if findOne(肉鸽返回) == true then
	tap(肉鸽返回[1], 肉鸽返回[2])
	elseif findOne(肉鸽开始行动) == true then
	tap(肉鸽开始行动[1], 肉鸽开始行动[2])
	else]===]
            if findOne("跳过剧情") then
                log("跳过战斗前剧情")
                path.跳过剧情()
                sleep(3000)
            elseif findOne("剧情中6", .9) then
                wait(function()
                    tap("点cost")
                    ssleep(.3)
                    if findAny(BATTLE_STATES) then return true end
                end, 30)
            elseif findOne("开始行动故事集S确认") then
                tap("开始行动故事集S确认")
            elseif findOne("作战中") then
                return true
            end
        end, 120) then
        return true
    end
    log("抄作业")
    抄作业(作业, tonumber(地图类型))

    if not wait(function()
            --[===[if findOne(肉鸽返回) == true then
	tap(肉鸽返回[1], 肉鸽返回[2])
	elseif findOne(肉鸽开始行动) == true then
	tap(肉鸽开始行动[1], 肉鸽开始行动[2])
	else]===]
            if findOne("跳过剧情") then
                log("跳过战斗后剧情")
                path.跳过剧情()
            elseif findOne("作战中") then
                return true
            end
        end, 15) then
        return true
    end
    sleep(3000)
    return true
end

auto_sss = function(作业名, 需要编队, 是否自带, 是否续打)
    local 技能未就绪 = 0
    local homework = 作业名
    log("prts保全派驻开始", homework)
    local 干员名单 = ""

    initHomeworkData(作业名, 是否自带, true)
    if 作业 and 作业["type"] == "SSS" then
        log("检测到MAA保全派驻协议作业,转交sss模块")
        return sss.自动保全(需要编队, 是否续打)
    end
    processGroupsAndOperatorsSSS()
    log("读取群组成功")
    log(groups)
    log(作业["stage_name"])

    ------------------------init部分完毕
    if not 是否续打 then
        if not wait(function()
                if findOne("开始保全作战", 0.9) then
                    tap("开始保全作战")
                    sleep(10)
                end
                if findOne("选择导能元件") then return true end
            end, 5) then
            log.warn("进入保全失败")
            return
        end
        local 导能元件 = tonumber(作业["buff"]) or 3 --默认用第三个元件
        tap("导能元件列表" .. 导能元件)
        if not appear("导能元件确认选择蓝", 2) then return false end
        sleep(100)
        tap("导能元件确认选择蓝")
        if not appear("选择战术装备", 3) then return false end
        sleep(100)
        local 战术装备 = 作业["equipment"]
        log(战术装备)
        for i = 1, 8 do
            if 战术装备[i] ~= "A" or not findOne("战术装备列表" .. i, 0.9) then
                tap("战术装备列表" .. i)
                sleep(50)
            end
        end
        tap("导能元件确认选择蓝")
        disappear("正在提交反馈至神经", network_timeout)
        sleep(100)

        if not appear("保全快捷编队", 3) then return false end
        if 需要编队 == true then
            if 保全自动编队(作业["opers"], 群组, 作业["tool_men"], 作业["blacklist"]) == false then return false end
            releaseCapture()
        end

        if not appear("导能元件确认选择蓝", 3) then
            log("选人出现错误,没有选满")
            return false
        else
            tap("导能元件确认选择蓝")
            ssleep(4)
        end
        toast('等待2S 跳过教程')
        wait(function()
            tap("隐秘战线教程关闭")
        end, 2)
    end

    --------------------循环抄作业部分
    for i = 1, 6 do
        local 当前层数 = tonumber(utf8.right(ocro("保全层数范围"), 1) or 1)
        i = 当前层数
        log("当前层数" .. 当前层数, 作业["stages"][当前层数]["stage_name"])
        local status, 地图数据

        status, 地图数据 = pcall(loadMap, 作业["stages"][当前层数]["stage_name"])
        if not status then
            stop("地图数据读取失败,请去测试功能内更新地图包", '', true, true)
        end
        地图数据0 = 地图数据[1] --放技能坐标
        地图数据1 = 地图数据[2] --放置干员坐标
        地图类型 = 地图数据[3] --地图类型,主要用来区别杀敌数位置:1普通，2剿灭, 3保全, 4肉鸽, 5悖论模拟
        训练地图 = 地图数据[4] --是否是教学关0否,1是
        log("读取地图数据成功", "地图类型", 地图类型, "训练地图", 训练地图)
        tap("开始行动保全")
        ssleep(1)
        if 当前层数 > 1 then
            if not wait(function()
                    if findOne("开始行动保全") then return true end
                    if findOne("保全增调干员") then
                        tap("保全增调干员")
                        ssleep(.3)
                        tap("保全放弃调用")
                        ssleep(.3)
                    end
                    if findOne("导能配件甄选") then
                        tap("导能配件甄选列表" .. (作业["buff_upgrade"] or 1))
                        ssleep(.3)
                        tap("保全放弃调用")
                        ssleep(.3)
                    end
                    ssleep(.3)
                end, 15) then
                log.warn("进入保全失败")
                return
            end
        end
        ssleep(.3)
        if appear("开始行动保全", 15) then
            if not wait(function()
                    tap("开始行动保全")
                    ssleep(.3)
                    if disappear("开始行动保全") then return true end
                end, 15) then
                log.warn("进入保全失败")
                return
            end
            handleCardChange(true)
        end
        sleep(1000)
        log("抄作业")
        保全抄作业(作业["stages"][当前层数], tonumber(地图类型))

        if not wait(function()
                tap("隐秘战线教程关闭")
                ssleep(2)
                if findOne("开始行动保全") then return true end
            end, 15) then
            return
        end
        ssleep(1)
    end
end

自动编队 = function(干员, 群组)
    local 编入数量, 未编入, 未编入干员, 未编入数量, 干员职业, printChar = initTeamVariables()

    if not waitTeamInterfaceAndClear("快捷编队") then
        return
    end

    local choseChar = createChoseChar(干员职业, 未编入, 未编入干员, 未编入数量, 编入数量, false)

    printChar(干员)
    choseChar(干员)
    for _, group in pairs(群组) do
        printChar(group)
        choseChar(group, 1)
    end

    -- 添加低信赖干员
    if 编入数量 < 10 and 添加低信赖 then
        if not findOne("普通作战编队自定义排序") then
            tap("普通作战编队自定义排序")
            appear("普通作战编队自定义排序", 2)
        end
        if not findOne("普通作战编队信赖升序") then
            tap("普通作战编队信赖升序")
            sleep(10)
            tap("普通作战编队信赖升序")
            sleep(10)
        end
        if not findOne("职业选择") then
            tap("普通作战编队自定义排序关闭")
            appear("职业选择", 2)
        end
        log("编入低信赖干员")
        for i = 编入数量, 9 do
            tap({ scale(740 + math.floor(i / 2) * 217), scale(1080 - 754 + (i % 2) * 421) })
        end
    end

    tap("编队确认")
    appear("快捷编队", 3)
    log(未编入干员)
    return handleTeamComplete(未编入数量, 未编入干员, "快捷编队", false)
end

保全自动编队 = function(干员, 群组)
    local 编入数量, 未编入, 未编入干员, 未编入数量, 干员职业, printChar = initTeamVariables()

    if not waitTeamInterfaceAndClear("保全快捷编队") then
        return
    end

    local choseChar = createChoseChar(干员职业, 未编入, 未编入干员, 未编入数量, 编入数量, true)

    printChar(干员)
    choseChar(干员)
    for name, group in pairs(群组) do
        log(name)
        -- 工具人特殊处理
        if string.finds(name, { "工具人" }) then
            if not findOne("稀有度升序", 0.9) then
                tap("稀有度升序")
                sleep(50)
                tap("稀有度升序")
                appear("等级降序", 2)
            end
        else
            if not findOne("等级降序") then
                tap("等级降序")
                appear("等级降序", 2)
            end
        end
        printChar(group)
        choseChar(group, 1)
    end

    tap("编队确认")
    appear("保全快捷编队", 3)
    log(未编入干员)
    return handleTeamComplete(未编入数量, 未编入干员, "保全快捷编队", true)
end

选择干员 = function(干员目录, 字典, 是否群组, 群组需要数量)
    local 需要干员数 = #干员目录
    local 已选择 = {}
    local selected = 0
    local 干员组, 技能组 = {}, {}
    local 群组需要数量 = 群组需要数量 or 1
    log(需要干员数, "群组需要数量", 群组需要数量)
    for i = 1, #干员目录 do
        干员组[i] = string.sub(干员目录[i], 1, string.len(干员目录[i]) - 1)
        技能组[i] = tonumber(string.sub(干员目录[i], -1)) or 1
    end
    local 找干员 = function(识别结果) --当前页面
        for i = 1, 需要干员数 do
            -- print "需要干员", i, 干员组[i]
            if 已选择[i] == nil then
                log(干员组[i], "未编入")
                for _, 结果 in ipairs(识别结果) do
                    --print(结果)
                    if 结果["text"] == 干员组[i] then
                        if 字典 == "待编队干员" then
                            tap({ 结果["r"] - 100, 结果["b"] - 200 })
                        else
                            tap({ 结果["r"] - 100, 结果["b"] - 200 }) --肉鸽?
                        end
                        --加一个appear出现角色选择的蓝框
                        log(干员组[i], "正在编入,选择", 技能组[i], "技能")
                        sleep(300)
                        选择技能(技能组[i])
                        已选择[i] = 1
                        selected = selected + 1
                        break
                    end
                end
                log("已选择", selected, "个干员")
                if 是否群组 and selected >= 群组需要数量 then break end
            else
                log(干员组[i], "已编入")
            end
        end
    end
    log(干员组, 技能组)
    keepCapture()
    for i = 1, MAX_SWIPE_PAGES do
        log("识别上")
        local 识别结果 = 干员名ocr校正(ocrex("上排干员范围"))
        找干员(识别结果)
        if 是否群组 and selected >= 群组需要数量 then return { 0 } end

        log("识别下")
        识别结果 = 干员名ocr校正(ocrex("下排干员范围"))
        找干员(识别结果)
        log("已选择", selected, "个干员")

        if 是否群组 and selected >= 群组需要数量 then return { 0 } end
        if selected >= 需要干员数 then
            return { 0 }
        end

        log("下一页搜索")
        swipe_next_page()
        keepCapture()
    end

    local notselected = 0
    local 未选择目录 = {}
    local 未选择干员名 = nil
    for i = 1, 需要干员数 do
        if 已选择[i] == nil then
            log("干员", 干员组[i], "未选择")
            notselected = notselected + 1
            未选择干员名 = 干员组[i]
            table.insert(未选择目录, 干员目录[i])
        end
    end
    if notselected == 1 then
        return { notselected, 未选择干员名, 未选择目录 }
    elseif notselected > 1 then
        log("2名干员缺失")
        return { notselected, nil, 未选择目录 }
    end
end

--作战时编队滑动翻页
swipe_next_page = function(left, nodelay)
    local duration
    local finger
    local delay
    if left then
        local x1 = scale(600)
        local x2 = scale(10000 / 720 * 1080)
        local y1 = scale(533)
        duration = 400
        finger = { { point = { { x1, y1 }, { x2, y1 } }, duration = duration } }
        delay = 750
    else
        local x = scale(600)
        local y = scale(533)
        local y2 = scale(900)
        --修改x2坐标，滑动两个位置是1035 滑动三个位置是1252 滑动四个位置1470
        local x2 = scale(1252)
        local x3 = scale(1695)
        local y3 = scale(952)
        local slids = 50
        local slidd = 200
        local taps = slids + slidd + 150
        local tapd = 200
        local downd = taps + 100
        duration = downd
        finger = {
            { point = { { x, y }, { x, y2 } },    start = 0,     duration = downd },
            { point = { { x2, y }, { x2, y3 } },  start = slids, duration = slidd },
            { point = { { x3, y3 }, { x3, y3 } }, start = taps,  duration = tapd },
        }
        delay = 250
    end
    --log(JsonEncode(finger))
    gesture(finger)
    sleep(duration + (nodelay and 0 or delay))
    return nodelay and delay or 0
end

查找技能 = function(地图坐标1, 地图坐标2, x)
    keepCapture()
    local x = x or 5 --其他模式的技能图标横向偏移
    --local y = y or 0
    local intX, intY = findMultiColor(scale(地图坐标1 - 10 - x), scale(地图坐标2 - 180), scale(地图坐标1 + 10 + x),
        scale(地图坐标2 - 80), "F29F02-101010",
        -- x|y|主色-容差|
        scale(-21) .. "|" .. scale(-21) .. "|F0A102-101010|" ..
        scale(5) .. "|" .. scale(-11) .. "|280500-101010|" ..
        scale(21) .. "|" .. scale(-21) .. "|F3A901-101010|" ..
        scale(-6) .. "|" .. scale(-9) .. "|2E1501-101010",
        0, 0.87)
    if intX == -1 then
        log.debug("技能图标未找到")
        intX, intY = findMultiColor(scale(地图坐标1 - 10 - x), scale(地图坐标2 - 170), scale(地图坐标1 + 10 + x),
            scale(地图坐标2 - 70), "F9D400-101010",
            -- x|y|主色-容差|
            scale(-21) .. "|" .. scale(-11) .. "|F0A102-101010|" ..
            scale(5) .. "|" .. scale(-1) .. "|280500-101010|" ..
            scale(21) .. "|" .. scale(-11) .. "|F3A901-101010|" ..
            scale(-6) .. "|" .. scale(1) .. "|2E1501-101010",
            0, 0.86)
    end
    releaseCapture()
    return intX, intY --中心点坐标
end

选择技能 = function(a)
    --print("选择技能", a)
    if a == 3 then
        gesture({
            {
                point = { { scale(103), screen.height * 0.95 }, { scale(103), screen.height / 2 } },
                start = 0,
                duration = 500,
            },
        })
        sleep(300)
        tap("选择三技能")
    elseif a == 1 then
        tap("选择一技能")
        sleep(30)
    else
        local intY = scale(403)
        keepCapture()
        for i = 1, a do
            local ret, intX, intY = findColor(scale(13), scale(1078), scale(14), intY + scale(i * 157), "121212", 0, 0.85) --找左上角黑点
            --print(ret,intX, intY, i)
            if i == a and intX > -1 then
                tap({ intX, intY })

                sleep(30)
            end
        end
    end
end

抄作业 = function(作业, maptype)
    -- local 慢放 = 需要慢放干员
    if maptype == 4 then
        local 行动下标 = {}
        local 操作
        local 行动 = 作业["actions"]
        for i = 1, #行动 do
            操作 = 行动[i]
            --print(操作)
            if 操作["type"] == "Deploy" or 操作["type"] == "SkillUsage" then
                if 操作["kills"] or 操作["cost"] then
                    break
                else
                    table.insert(部署, 操作)
                    table.insert(行动下标, i)
                end
            end
        end
        波数依赖 = 作业["actions"]
        for i = #行动下标, 1, -1 do
            table.remove(波数依赖, 行动下标[i])
        end

        波数依赖命令数 = #波数依赖
    else
        --prts普通作战兼容模式
        部署 = 作业["actions"]
        波数依赖命令数 = 0
        波数依赖 = { "无命令" }
    end

    local 是否剿灭图 = (maptype == 2 or maptype == 3) and 2 or 1
    log(maptype, "是否剿灭图", 是否剿灭图)
    部署顺序 = 1
    部署命令数 = #部署
    波数依赖顺序 = 1
    log(部署命令数, 波数依赖命令数)

    local cost = 0
    local wave = 0
    local wavetxt
    local 部署指令, 需要cost
    local wave依赖指令, 地图坐标
    local 下排干员数量, 数量变化
    local 需要
    local 已部署干员 = {}
    local 延迟消失技能 = DELAYED_SKILLS

    if findOne("剧情中3") then
        tap("剧情中")
        log("跳过无按钮剧情")
        appear("作战中", 2)
        加速()
    end

    点暂停(1)
    加速()
    干员列表 = 识别未部署干员()
    下排干员数量 = 识别未部署干员数量()

    local do_strategy = createDoStrategy(已部署干员, 延迟消失技能, "技能名称范围", 0)
    local sleep_and_do_strategy = createSleepAndDoStrategy(do_strategy, false)

    while true do
        点战斗()
        cost = tonumber(获得cost(cost) or cost) or cost
        wavetxt = 获得敌人数(是否剿灭图) or 0
        --print("当前波次", wavetxt)
        local number = tonumber(string.match(wavetxt, "%d+")) or 0
        if number and number - wave < 5 then wave = number end
        log("当前cost", cost, "已击败敌人数", wave)

        if 部署顺序 <= 部署命令数 then
            部署指令 = 部署[部署顺序]
            log("部署指令", 部署指令)
            -- 规范化指令的kills和costs
            部署指令["kills"] = 部署指令["kills"] or 0
            部署指令["costs"] = 部署指令["costs"] or 0

            if findAny(STORY_DIALOGS) then
                tap("剧情中")
                log("跳过无按钮剧情")
                appear("作战中", 2)
                加速()
            end
            if wave >= 部署指令["kills"] and cost >= 部署指令["costs"] then
                if 部署指令["pre_delay"] then
                    log("前置延时")
                    sleep_and_do_strategy(部署指令["pre_delay"])
                end
                if 干员列表 and (部署指令["type"] == "Deploy" or 部署指令["type"] == "deploy" or 部署指令["type"] == "部署") then
                    local 需要cost, 干员排位, shouldSkip = processDeployInstruction(部署指令, 干员列表, 群组, 已部署干员, 训练地图, false, nil,
                        部署顺序)
                    if shouldSkip then
                        部署顺序 = 部署顺序 + 1
                    else
                        --干员是否可部署
                        if canDeployOperator(需要cost) then
                            部署指令 = 部署干员(干员排位)
                            下排干员数量 = afterDeployOperator(部署指令, 干员排位, 下排干员数量, false, nil)
                            点战斗()
                        end
                    end
                else
                    部署顺序, 波数依赖顺序 = processInstructionType(部署指令, 已部署干员, 波数依赖, 波数依赖顺序, 部署顺序, 训练地图)
                end
                -- 处理后置延时
                if 部署指令 then
                    local delay = 部署指令["post_delay"] or 部署指令["rear_delay"]
                    if delay then
                        sleep_and_do_strategy(delay)
                    end
                end
            end
        end
        if 波数依赖顺序 <= 波数依赖命令数 then
            wave依赖指令 = 波数依赖[波数依赖顺序]
            -- 规范化指令的kills和costs
            wave依赖指令["kills"] = wave依赖指令["kills"] or 0
            wave依赖指令["costs"] = wave依赖指令["costs"] or 0
            if wave依赖指令["type"] == "SpeedUp" then
                加速()
                波数依赖顺序 = 波数依赖顺序 + 1
            else
                if wave >= wave依赖指令["kills"] and cost >= wave依赖指令["costs"] then
                    -- If 操作时间戳1 <> 波数依赖顺序 Then
                    --     操作前延时 = TickCount()
                    --     操作时间戳1 = 波数依赖顺序
                    -- End If
                    if wave依赖指令["type"] == "Skill" or wave依赖指令["type"] == "skill" or wave依赖指令["type"] == "技能" then
                        if wave依赖指令["location"] then
                            wave依赖指令 = 释放坐标技能(wave依赖指令["location"])
                        elseif 已部署干员[wave依赖指令["name"]] then
                            wave依赖指令 = 释放坐标技能(已部署干员[wave依赖指令["name"]])
                        else
                            wave依赖指令 = 释放技能(wave依赖指令["name"])
                        end
                    elseif wave依赖指令["type"] == "Deploy" or wave依赖指令["type"] == "deploy" or wave依赖指令["type"] == "部署" then
                        local deployed, newCount = processWaveDeployInstruction(wave依赖指令, 干员列表, 群组, 已部署干员, 下排干员数量, cost,
                            false, nil)
                        下排干员数量 = newCount
                        if deployed then
                            波数依赖顺序 = 波数依赖顺序 + 1
                        else
                            波数依赖顺序 = 波数依赖顺序 + 1
                        end
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    elseif wave依赖指令["type"] == "Retreat" or wave依赖指令["type"] == "retreat" or wave依赖指令["type"] == "撤退" then
                        if not wave依赖指令["location"] then
                            wave依赖指令["location"] = 已部署干员[wave依赖指令["name"]]
                        end
                        撤退干员(wave依赖指令["location"])
                        点战斗()
                        波数依赖顺序 = 波数依赖顺序 + 1
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    elseif wave依赖指令["type"] == "Click" or wave依赖指令["type"] == "click" or wave依赖指令["type"] == "CLICK" or wave依赖指令["type"] == "点击" then
                        执行点击指令(wave依赖指令)
                        波数依赖顺序 = 波数依赖顺序 + 1
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    elseif wave依赖指令["type"] == "Swipe" or wave依赖指令["type"] == "swipe" or wave依赖指令["type"] == "SWIPE" or wave依赖指令["type"] == "滑动" then
                        执行滑动指令(wave依赖指令)
                        波数依赖顺序 = 波数依赖顺序 + 1
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    end
                end
            end
        end
        do_strategy()

        -- 更新干员列表
        数量变化 = 识别未部署干员数量() - 下排干员数量
        log("下排干员数量", 下排干员数量, "数量变化", 数量变化)
        if 数量变化 ~= 0 then
            更新未部署干员(数量变化)
            下排干员数量 = 识别未部署干员数量()
        end

        点战斗()
        sleep(50)

        -- 处理剧情和战斗状态检查
        if findOne("跳过剧情") then
            path.跳过剧情()
            log.debug("战斗中跳过剧情")
            appear("作战中", 3)
            加速()
        end
        sleep(450)

        if not findAny(BATTLE_STATES) then
            sleep(1000)
            if findAny(STORY_DIALOGS) then
                tap("剧情中")
                tap({ scale(531), scale(471) })
                tap({ scale(959), scale(351) })
                tap({ scale(1244), scale(341) })
                tap("开技能")
                log("跳过无按钮剧情")
                appear("作战中", 2)
                加速()
            elseif findAny(BATTLE_STATES) then
            else
                if appear(STORY_DIALOGS, 3) then
                    wait(function()
                        tap("点cost")
                        ssleep(.3)
                        if findAny(BATTLE_STATES) then return true end
                    end, 30)
                else
                    log("结束抄作业")
                    break
                end
            end
        end
    end
end

保全抄作业 = function(作业, maptype)
    -- local 慢放 = 需要慢放干员

    --prts普通作战兼容模式
    部署 = 作业["actions"]
    波数依赖命令数 = 0
    波数依赖 = { "无命令" }

    local 是否剿灭图 = (maptype == 2 or maptype == 3) and 2 or 1
    log(maptype, "是否剿灭图", 是否剿灭图)
    部署顺序 = 1
    波数依赖顺序 = 1
    log(#部署, 波数依赖命令数)

    local cost = 0
    local wave = 0
    local wavetxt
    local 部署指令, 需要cost
    local wave依赖指令, 地图坐标
    local 下排干员数量, 数量变化, 差值
    local 需要
    local 已部署干员 = {}
    createTransposedArray = function(originalArray)
        local rows = #originalArray    -- 原数组的行数
        local cols = #originalArray[1] -- 原数组的列数
        local transposedArray = {}     -- 创建一个新的空数组
        -- 初始化新数组的行
        for i = 1, cols do
            transposedArray[i] = {}
        end
        -- 填充新数组
        for i = 1, rows do
            for j = 1, cols do
                transposedArray[j][i] = {
                    name = "无",
                    终端 = false,
                    核心 = false,
                    times = 0,
                }
            end
        end
        return transposedArray
    end
    local 已部署格子 = createTransposedArray(地图数据0)
    log(已部署格子)
    local 延迟消失技能 = DELAYED_SKILLS

    if findOne("剧情中3") then
        tap("剧情中")
        log("跳过无按钮剧情")
        appear("作战中", 2)
        加速()
    end

    点暂停(1)
    加速()
    干员列表 = 识别未部署干员()
    下排干员数量 = 识别未部署干员数量()

    local do_strategy = createDoStrategy(已部署干员, 延迟消失技能, "技能名称范围", 0)
    local sleep_and_do_strategy = createSleepAndDoStrategy(do_strategy, false)

    while true do
        点战斗()
        cost = tonumber(获得cost(cost) or cost) or cost

        wavetxt = 获得敌人数(是否剿灭图) or 0
        --print("当前波次", wavetxt)
        local number = tonumber(string.match(wavetxt, "%d+"))
        if number and number - wave < 5 then wave = number end

        log("当前cost", cost, "已击败敌人数", wave)

        if 部署顺序 <= #部署 then
            部署指令 = 部署[部署顺序]
            -- 规范化指令的kills和costs
            部署指令["kills"] = 部署指令["kills"] or 0
            部署指令["costs"] = 部署指令["costs"] or 0
            local 行 = 部署指令["location"][1]
            local 列 = 部署指令["location"][2]
            log("部署指令", 行, 列, 部署顺序, 部署指令)
            -- 处理剧情
            if findAny(STORY_DIALOGS) then
                tap("剧情中")
                log("跳过无按钮剧情")
                appear("作战中", 2)
                加速()
            end
            if wave >= 部署指令["kills"] and cost >= 部署指令["costs"] then
                -- 前置延时
                if 部署指令["pre_delay"] then
                    log("前置延时")
                    sleep_and_do_strategy(部署指令["pre_delay"])
                end
                if 干员列表 and (部署指令["type"] == "Deploy" or 部署指令["type"] == "deploy" or 部署指令["type"] == "部署") then
                    local 需要cost, 干员排位, shouldSkip = processDeployInstruction(部署指令, 干员列表, 群组, 已部署干员, 训练地图, true, 已部署格子,
                        部署顺序)
                    if shouldSkip then
                        部署顺序 = 部署顺序 + 1
                    else
                        --干员是否可部署
                        if canDeployOperator(需要cost) then
                            部署指令 = 部署干员(干员排位)
                            下排干员数量 = afterDeployOperator(部署指令, 干员排位, 下排干员数量, true, 已部署格子)
                            点战斗()
                        end
                    end
                else
                    部署顺序, 波数依赖顺序 = processInstructionType(部署指令, 已部署干员, 波数依赖, 波数依赖顺序, 部署顺序, 训练地图)
                end
                -- 处理后置延时
                if 部署指令 then
                    local delay = 部署指令["post_delay"] or 部署指令["rear_delay"]
                    if delay then
                        sleep_and_do_strategy(delay)
                    end
                end
            end
        end
        if 波数依赖顺序 <= 波数依赖命令数 then
            wave依赖指令 = 波数依赖[波数依赖顺序]
            -- 规范化指令的kills和costs
            wave依赖指令["kills"] = wave依赖指令["kills"] or 0
            wave依赖指令["costs"] = wave依赖指令["costs"] or 0
            local 行 = wave依赖指令["location"][1]
            local 列 = wave依赖指令["location"][2]
            if wave依赖指令["type"] == "SpeedUp" then
                加速()
                波数依赖顺序 = 波数依赖顺序 + 1
            else
                if wave >= wave依赖指令["kills"] and cost >= wave依赖指令["costs"] then
                    -- If 操作时间戳1 <> 波数依赖顺序 Then
                    --     操作前延时 = TickCount()
                    --     操作时间戳1 = 波数依赖顺序
                    -- End If

                    if wave依赖指令["type"] == "Skill" or wave依赖指令["type"] == "skill" or wave依赖指令["type"] == "技能" then
                        if wave依赖指令["location"] then
                            wave依赖指令 = 释放坐标技能(wave依赖指令["location"])
                        elseif 已部署干员[wave依赖指令["name"]] then
                            wave依赖指令 = 释放坐标技能(已部署干员[wave依赖指令["name"]])
                        else
                            wave依赖指令 = 释放技能(wave依赖指令["name"])
                        end
                    elseif wave依赖指令["type"] == "Deploy" or wave依赖指令["type"] == "deploy" or wave依赖指令["type"] == "部署" then
                        local deployed, newCount = processWaveDeployInstruction(wave依赖指令, 干员列表, 群组, 已部署干员, 下排干员数量, cost,
                            true, 已部署格子)
                        下排干员数量 = newCount
                        波数依赖顺序 = 波数依赖顺序 + 1
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    elseif wave依赖指令["type"] == "Retreat" or wave依赖指令["type"] == "retreat" or wave依赖指令["type"] == "撤退" then
                        if not wave依赖指令["location"] then
                            wave依赖指令["location"] = 已部署干员[wave依赖指令["name"]]
                        end
                        撤退干员(wave依赖指令["location"])
                        点战斗()
                        波数依赖顺序 = 波数依赖顺序 + 1
                        wave依赖指令 = 波数依赖[波数依赖顺序]
                    end
                end
            end
        end
        do_strategy()

        -- 保全模式抽卡逻辑
        差值 = 识别未部署干员数量()
        log("差值", 差值)
        if 差值 < 9 then
            releaseCapture()
            if findOne("保全调配干员") then
                log("抽卡")
                tap("保全抽卡")
                sleep(300)
                for i = 1, 9 - 差值 do
                    if findOne("保全调配干员") then
                        log("抽卡")
                        tap("保全抽卡")
                        sleep(300)
                    end
                end
                sleep(1100)
            end
        end

        -- 更新干员列表
        数量变化 = 识别未部署干员数量() - 下排干员数量
        log("下排干员数量", 下排干员数量, "数量变化", 数量变化)
        if 数量变化 ~= 0 then
            更新未部署干员(数量变化)
            下排干员数量 = 识别未部署干员数量()
        end

        点战斗()
        sleep(75)

        -- 处理剧情和战斗状态检查
        if findOne("跳过剧情") then
            path.跳过剧情()
            log("跳过剧情")
            appear("作战中", 3)
            加速()
        end

        if not findAny(BATTLE_STATES) then
            sleep(500)
            if findAny(STORY_DIALOGS) then
                tap("剧情中")
                tap({ scale(1040), scale(384) })
                tap({ scale(1306), scale(608) })
                log("跳过无按钮剧情")
                appear("作战中", 2)
                加速()
            elseif findAny(BATTLE_STATES) then
            else
                if appear("剧情中6", 3) then
                    wait(function()
                        tap("点cost")
                        ssleep(.3)
                        if findAny(BATTLE_STATES) then return true end
                    end, 30)
                else
                    log("结束抄作业")
                    break
                end
            end
        end
    end
end

部署干员 = function(干员排位)
    local 指令 = 部署[部署顺序]
    部署操作(干员排位, 指令)
    部署顺序 = 部署顺序 + 1
    if 部署顺序 <= #部署 then
        return 部署[部署顺序]
    end
end

部署操作 = function(干员排位, 指令)
    点战斗()
    log("点战斗，部署第" .. 干员排位 .. "位干员")

    local 地图坐标 = 地图数据1[指令["location"][2] + 1][指令["location"][1] + 1]

    -- direction: 上1 右2 下3 左4
    local direction = DIRECTION_MAP[指令["direction"]] or DIRECTION_MAP.None
    if 指令["location"][2] <= 2 then 地图坐标[2] = 地图坐标[2] + 10 end
    if 指令["location"][1] == 2 then 地图坐标[1] = 地图坐标[1] - 2 end
    deploy(坐标列表[干员排位][1], scale(地图坐标[1]), scale(地图坐标[2]), direction)

    table.remove(干员列表, 干员排位)
    table.remove(费用列表, 干员排位)
    if 是否保全图 == 1 and 职业列表[干员排位] == "辅助" then
        点战斗()
        sleep(500)
        点暂停()
        sleep(500)
    end
    -- 重置技能释放次数
    local 干员名 = 干员列表[干员排位]
    if 干员名 and 技能指定次数干员[干员名] then
        log("重置释放次数", 技能指定次数干员[干员名])
        技能指定次数干员[干员名][2] = 0
    end
    table.remove(职业列表, 干员排位)
    sleep(50)
end

识别未部署干员数量 = function()
    local 干员数 = 0
    local BX = scale(1900)
    坐标列表 = {}
    while true do
        local intX = findMultiColor(scale(19), scale(896), BX, scale(896), "000000",
            scale(5) .. "|" .. scale(-5) .. "|000000|" ..
            scale(5) .. "|" .. scale(4) .. "|000000|" ..
            scale(4) .. "|" .. scale(-7) .. "|FFFFFF-808080|" ..
            scale(6) .. "|0|FFFFFF-808080",
            2, 0.95)
        if intX < 0 then
            break
        else
            BX = intX - scale(40)
            干员数 = 干员数 + 1
            坐标列表[干员数] = { intX, scale(896) }
        end
    end
    return 干员数
end

识别未部署干员 = function()
    local 干员列表 = 获取费用列表()
    releaseCapture()
    -- print("_1378", 干员列表)
    local 干员数 = #干员列表
    -- print("待部署干员" .. 干员数 .. "名")
    if 干员数 > 0 then
        local 干员名字表 = {}
        for 序号, 干员 in pairs(干员列表) do
            tap({ 干员[3], 干员[4] })
            appear(生命值蓝, 0.3)
            local 干员名字 = 战斗识别干员()
            if 干员名字 then
                干员[1] = 干员名字
            end
            if 干员数 >= (12 - 是否保全图) and (序号 == 4 or 序号 == 5) then
                -- 因为人太多点开之后会偏移漏掉,点回去
                tap({ 干员[3], 干员[4] })
                disappear(生命值蓝, 0.3)
            end
            -- print("干员" .. 干员[1] .. ",cost" .. 干员[2])
            table.insert(干员名字表, 干员[1])
            BX, BY = 干员[3], 干员[4]
        end
        tap({ BX, BY })
        sleep(200)
        return 干员名字表
    end
end

更新未部署干员 = function(数量变化)
    if math.abs(数量变化) > 1 or 干员列表 == nil or #干员列表 ~= #职业列表 then
        干员列表 = 识别未部署干员()
        return
    end
    local 旧费用列表, 旧职业列表
    local 坐标, 识别结果, 更新
    local 更新列表
    旧职业列表 = shallowCopy(职业列表)
    旧费用列表 = shallowCopy(费用列表)
    更新列表 = 获取费用列表()
    log.warn("更新未部署干员")
    log("费用列表", 费用列表)
    log("职业列表", 职业列表)

    if 数量变化 > 0 then
        log("干员增加", 数量变化)
        for _ = 1, 数量变化 do
            log("旧费用列表", 旧费用列表)
            log("旧职业列表", 旧职业列表)
            log("旧干员列表", 干员列表)

            for i = 1, #费用列表 do
                if 旧费用列表[i] ~= 费用列表[i] or 旧职业列表[i] ~= 职业列表[i] then
                    --if table.search(旧职业列表,职业列表[i]) then return 识别未部署干员() end
                    坐标 = 坐标列表[i]
                    tap({ 坐标[1], 坐标[2] })
                    sleep(400)
                    识别结果 = 战斗识别干员()
                    log("第", i, "位干员需要更新,是", 识别结果)
                    if table.search(干员列表, 识别结果) then
                        tap({ 坐标[1], 坐标[2] })
                        sleep(300)
                        干员列表 = 识别未部署干员()
                        log("更新后干员列表", 干员列表)
                        return
                    end
                    if 识别结果 then
                        table.insert(旧费用列表, i, 费用列表[i])
                        table.insert(旧职业列表, i, 职业列表[i])
                        table.insert(干员列表, i, 识别结果)
                        log("更新后干员列表", 干员列表)
                        -- end
                    else
                        table.insert(旧费用列表, i, 费用列表[i])
                        table.insert(旧职业列表, i, 职业列表[i])
                        更新 = 更新列表[i]
                        log("更新", 更新[1])
                        table.insert(干员列表, i, 更新[1])
                        log("更新后干员列表", 干员列表)
                    end
                    tap({ 坐标[1], 坐标[2] })
                    sleep(300)
                    break
                end
            end
        end
    elseif 数量变化 < 0 then
        log("干员减少", 数量变化)
        for _ = 1, math.abs(数量变化) do
            -- 旧费用列表 = clone(费用列表)
            -- 更新列表 = 获取费用列表()
            log(旧费用列表)
            log(旧职业列表)
            -- print(费用列表)
            log(干员列表)
            for i = #费用列表, 1, -1 do
                if 旧费用列表[i] ~= 费用列表[i] or 旧职业列表[i] ~= 职业列表[i] then
                    table.remove(干员列表, i)
                    table.remove(旧费用列表, i)
                    table.remove(旧职业列表, i)
                    log("干员列表", 干员列表)
                    break
                end
            end
        end
    end
end

移动相机 = function(delta)
    log("移动相机", delta[1], delta[2])

    local number = tonumber(string.match(获得敌人数(1), "%d+"))

    -- 还没转场的时候
    if number ~= 0 then
        wait_until_end(false)
    end

    wave = 0

    m_camera_shift[1] = m_camera_shift[1] + delta[1]
    m_camera_shift[2] = m_camera_shift[2] + delta[2]

    calc_tiles_info(m_stage_name, -m_camera_shift[1], m_camera_shift[2])
    return update_deployment(true)
end

获取费用列表 = function()
    local 干员数 = 0
    local 干员列表 = {}
    local BX = scale(1900)

    费用列表 = {}
    职业列表 = {}
    点暂停()

    while true do
        local intX = findMultiColor(scale(19), scale(896), BX, scale(896), "000000",
            scale(5) .. "|" .. scale(-5) .. "|000000|" ..
            scale(5) .. "|" .. scale(4) .. "|000000|" ..
            scale(4) .. "|" .. scale(-7) .. "|FFFFFF-808080|" ..
            scale(6) .. "|0|FFFFFF-808080",
            2, 0.95)

        if intX < 0 then
            break
        else
            BX = intX - 40
            干员数 = 干员数 + 1
            --print(intX)
            point["干员费用范围"] = { intX - scale(18), scale(906), intX + scale(25), scale(932) }
            --二值化("FFFFFF-404040|7E7E7E-202020")
            --不识别试试能不能降低性能消耗
            --local ret = ocrex("干员费用范围")
            local 干员cost = 999 --灰色识别不到
            --[[if ret ~= {} and #ret ~= 0 then
			干员cost = tonumber(ret[1].text) or 999
			end]]
            --print(干员cost)
            local 干员职业 = "未识别干员"
            if cmpColor(intX - scale(20), scale(896), "FFD800", 0.85) == 1 then -- 黄
                if cmpColor(intX - scale(27), scale(912), "292929", 0.9) == 1 then
                    干员职业 = "重装"
                elseif cmpColor(intX - scale(26), scale(907), "292929", 0.9) == 1 then
                    干员职业 = "先锋"
                else
                    干员职业 = "近卫"
                end
            elseif cmpColor(intX - scale(20), scale(896), "B11722", 0.85) == 1 then -- 红
                if cmpColor(intX - scale(52), scale(930), "292929", 0.9) == 1 then
                    干员职业 = "狙击"
                else
                    干员职业 = "术师"
                end
            elseif cmpColor(intX - scale(20), scale(896), "0098DC", 0.85) == 1 then -- 蓝
                if cmpColor(intX - scale(41), scale(930), "292929", 0.9) == 1 then
                    干员职业 = "医疗"
                else
                    干员职业 = "辅助"
                end
            elseif cmpColor(intX - scale(20), scale(896), "8FC31F", 0.85) == 1 then -- 绿
                干员职业 = "特种"
            elseif cmpColor(intX - scale(20), scale(896), "888888", 0.85) == 1 then -- 灰
                干员职业 = "召唤物"
            end
            --print(干员职业)
            干员列表[干员数] = { 干员职业, 干员cost, intX, scale(1026) }
            费用列表[干员数] = 干员cost
            职业列表[干员数] = 干员职业
        end
    end

    return 干员列表
end

获得敌人数 = function(a)
    local ret
    if use_local_dictionary then
        ret = TURING.OCR_TURING({ { 屏幕范围 = point["敌人数范围" .. a] }, { { 二值化 = { "41-166" } } }, { 范围投影 = { 1, 1 } }, { 六十四进制字库数组 = { 杀敌数字库(screen.height) } }, { 0 } }) or
            0
    else
        ret = ocro("敌人数范围" .. a)
    end
    return ret
end

获得cost = function(cost)
    local ret = cost
    if use_local_dictionary then
        ret = TURING.OCR_TURING({ { 屏幕范围 = point["cost范围"] }, { { 二值化 = { "0-100" } } }, { 范围投影 = { 2, 1 } }, { 六十四进制字库数组 = { cost字库(screen.height) } }, { 0 } })
    else
        ret = ocro("cost范围")
    end
    return ret
end

识别战斗干员名 = function(范围名)
    -- 干员名靠左显示，右侧的立绘有时也会产生识别框。
    local 最大左边界 = point[范围名][1] + scale(48)
    local 候选
    for _, 结果 in ipairs(ocrex(范围名)) do
        if 结果.l <= 最大左边界 then
            if 候选 then return nil end
            候选 = 结果
        end
    end
    if 候选 then
        return 干员名ocr校正({ 候选 })[1].text
    end
end

战斗识别干员 = function()
    point["战斗中干员名字范围"] = { scale(20 - 12 * 是否保全图), scale(275 - 是否保全图 * 118), scale(318), scale(318 - 是否保全图 * 118) }
    return 识别战斗干员名("战斗中干员名字范围")
end

释放技能 = function(干员)
    local 技能表 = {}
    local t

    波数依赖顺序 = 波数依赖顺序 + 1
    if 波数依赖顺序 <= 波数依赖命令数 then
        return 波数依赖[波数依赖顺序]
    end
end

释放坐标技能 = function(坐标)
    点战斗()
    log("释放技能,格子坐标", 坐标[1], 坐标[2])
    local 地图坐标 = 地图数据0[坐标[2] + 1][坐标[1] + 1]
    appear("作战中", 0.5)
    if 坐标[2] <= 1 then
        tap({ scale(地图坐标[1]), scale(地图坐标[2]) })
        sleep(500)
        for i = 1, 6 do
            local p = findOne("技能ready")
            if p then
                sleep(30)
                tap({ p[1] - 20, p[2] - 50 })
                技能未就绪 = 0
                波数依赖顺序 = 波数依赖顺序 + 1
                sleep(100)
                tap("点cost")
                break
            elseif findOne("开技能") then
                sleep(30)
                tap("开技能")
                技能未就绪 = 0
                波数依赖顺序 = 波数依赖顺序 + 1
                sleep(100)
                tap("点cost")
                sleep(100)
                break
            else
                tap("点cost")
                技能未就绪 = 技能未就绪 + 1
                if 技能未就绪 > MAX_SKILL_NOT_READY_COUNT then
                    技能未就绪 = 0
                    波数依赖顺序 = 波数依赖顺序 + 1
                end
            end
            sleep(200)
        end
        sleep(250)
    else
        for i = 1, 6 do
            keepCapture()
            local intX, intY = 查找技能(地图坐标[1], 地图坐标[2])
            log(intX, intY)
            if intX > -1 then
                tap({ scale(地图坐标[1]), scale(地图坐标[2]) })
                点暂停()
                appear("暂停中", 0.5)
                sleep(100)
                -- 释放技能
                keepCapture()
                local p = findOne("技能ready")
                if p then
                    sleep(30)
                    tap({ p[1] - 20, p[2] - 50 })
                else
                    tap("开技能")
                end
                releaseCapture()
                点战斗()
                sleep(100)
                技能未就绪 = 0
                波数依赖顺序 = 波数依赖顺序 + 1
                break
            else
                技能未就绪 = 技能未就绪 + 1
                if 技能未就绪 > MAX_SKILL_NOT_READY_COUNT_LOW then
                    技能未就绪 = 0
                    波数依赖顺序 = 波数依赖顺序 + 1
                end
            end
            sleep(300)
        end
    end
    sleep(200)
    if 波数依赖顺序 <= 波数依赖命令数 then
        return 波数依赖[波数依赖顺序]
    end
end

撤退干员 = function(坐标)
    log("撤退干员,格子坐标", 坐标[1], 坐标[2])
    local 地图坐标 = 地图数据0[坐标[2] + 1][坐标[1] + 1]
    点战斗()
    --if findOne("子弹时间", 0.85) then
    --    地图坐标 = 地图数据1[坐标[2] + 1][坐标[1] + 1]
    --end
    sleep(10)
    log(坐标[1], 坐标[2], "实际坐标", scale(地图坐标[1]), scale(地图坐标[2]))
    tap({ scale(地图坐标[1]), scale(地图坐标[2]) })
    点暂停()
    sleep(500)
    tap("点撤退")
    sleep(300)
    tap("点cost")
    sleep(150)
    releaseCapture()
    --点战斗()
end

点暂停 = function(a)
    if a then
        if not wait(function()
                if findOne("暂停中") then return true end
                tap("剧情中")
                ssleep(.1)
            end, 20) then
            return
        end
    else
        if findOne("作战中") then keyPress(4) end
    end
end

点战斗 = function()
    if findOne("暂停中") then keyPress(4) end
end

加速 = function(a)
    if a then
        if not wait(function()
                if findOne("暂停中") then return true end
                tap("剧情中")
                ssleep(.1)
            end, 20) then
            return
        end
    else
        if findOne("一倍速") then tap("两倍速") end
    end
end

进子弹时间 = function()
    if not findOne("子弹时间", 0.85) then tap("右下角干员") end
end

-- 编队及战斗界面干员/召唤物/陷阱的校正
干员名ocr校正 = function(t)
    local 替换 = {
        ["森"] = "森蚺",
        ["铜"] = "锏",
        ["白面鸭"] = "白面鸮",
        ["3"] = "山",
        ["白面鸦"] = "白面鸮",
        ["白面鹗"] = "白面鸮",
        ["日面骂"] = "白面鸮",
        ["0"] = "山",
        ["E"] = "山",
        ["1"] = "山",
        ["T"] = "山",
        ["任"] = "山",
        ["正"] = "山",
        ["在"] = "山",
        ["乐"] = "山",
        ["灰"] = "灰烬",
        ["灰烟"] = "灰烬",
        ["委"] = "黍",
        ["默德克萨斯"] = "缄默德克萨斯",
        ["翎羽羽"] = "翎羽",
        ["纯烟艾雅法拉"] = "纯烬艾雅法拉",
        ["纯艾雅法拉"] = "纯烬艾雅法拉",
        ["林纯艾雅法拉"] = "纯烬艾雅法拉",
        ["哞"] = "吽",
        ["哗"] = "吽",
        ["子"] = "孑",
        ["墨键"] = "黑键",
        ["愧影"] = "傀影",
        ["佛影"] = "傀影",
        ["狮蜴"] = "狮蝎",
        ["圣约送葬"] = "圣约送葬人",
        ["霸叶"] = "霜叶",
        ["灰亳"] = "灰毫",
        ["势"] = "芬",
        ["淫灭之相"] = "湮灭之相",
        ["漂御银灰"] = "凛御银灰",
        ["整"] = "望",
        ["塑"] = "望",
        ["赤刃明雪陈"] = "赤刃明霄陈",
    }

    if t == nil or #t == 0 then return "" end
    for i = 1, #t do
        local 原文本 = (t[i]["text"])
        log.debug(原文本)
        if 替换[原文本] then
            t[i]["text"] = 替换[原文本]
        elseif #原文本 >= 9 and 原文本:sub(1, 3) == 原文本:sub(4, 6) and 原文本 ~= "苏苏洛" then
            -- 如果原文本开头的两个汉字相同,则去掉开头第一个汉字
            t[i]["text"] = 原文本:sub(4)
        elseif 原文本:match("^白面.*$") then
            t[i]["text"] = "白面鸮"
        elseif 原文本:find("纯") and 原文本:find("艾雅法拉") then
            t[i]["text"] = "纯烬艾雅法拉"
        elseif 原文本:find("默") and 原文本:find("德克萨斯") then
            t[i]["text"] = "缄默德克萨斯"
        elseif 原文本:find("荒芜") and 原文本:find("拉普") then
            t[i]["text"] = "荒芜拉普兰德"
        elseif 原文本:find("司") and 原文本:find("惊") then
            t[i]["text"] = "司霆惊蛰"
        elseif 原文本:find("赤刃") and 原文本:find("陈") then
            t[i]["text"] = "赤刃明霄陈"
        end
        -- 去除开头的书名号
        t[i]["text"] = t[i]["text"]:gsub("^《", "")
        --开头和结尾的半角引号替换成全角
        t[i]["text"] = t[i]["text"]:gsub("^\"(.-)\"$", "“%1”")

        log("修正后ocr结果：" .. t[i]["text"])
    end

    return t
end
