-- 由 run_offline.py 注入本赛季商店、职业、策略表。只在回放环境访问主脚本的局部函数。
function scale(value) return value end
function readFile(name) assert(name == "autochess_strategy_data.json") return strategyData end
function JsonDecode(data) return data end
function ssleep() end
log = setmetatable({ debug = function() end }, { __call = function() end })
screen = { width = 1920, height = 1080 }
local file = assert(io.open("autochess.lua", "r"))
local source = file:read("*a")
file:close()
local setup, readLevel, analyze, plan, formation, init, maps, itemKinds = assert(loadstring(source .. [[
return loadIndependentRules, readRegulation, analyzeCard, independentPlan, formation, 初始化部署格子, 独立模拟部署方案, 装备类别
]], "@autochess.lua"))()
local pointFile = assert(io.open("point.lua", "r"))
local pointSource = pointFile:read("*a")
pointFile:close()
local upgrade5 = assert(pointSource:match('卫戍协议独立模拟商店等级5%s*=%s*"([^"]+)"'))
local upgrade6 = assert(loadstring("return " .. pointSource:match("卫戍协议商店等级列表%s*=%s*(%b{})")))()[6]
local data = shopData
local function card(name, star)
    function ocro() return name end
    local op = analyze(data, 1, {}, true)
    assert(op.name == name and op.level, name)
    op.star = star or 1
    return op
end
local function board(names, bench, level, map)
    local state = {
        mode = "独立模拟", level = level or 5, purchases = {}, refreshCount = 0,
        已部署格子 = {}, 已部署格子Kinds = {}, 已部署格子Points = {},
        waitingZoneSlots = {}, waitingZone1Star = {}, waitingZone2Star = {},
    }
    init(state, map or maps.m05)
    for i = 1, 8 do
        state.已部署格子[i] = names[i] and card(names[i]) or false
    end
    for i, name in pairs(bench or {}) do
        state.waitingZoneSlots[i] = card(name)
        state.waitingZone1Star[name] = (state.waitingZone1Star[name] or 0) + 1
    end
    return state
end
local function pick(state, names, free, occupied)
    local cards = {}
    for i, name in ipairs(names) do cards[i] = card(name) end
    return plan(cards, state, data, occupied or 0, free)[1]
end

function ocrex() return { { text = "独立模拟" }, { text = "规程等级 4" } } end
assert(readLevel() == 4)
setup(data, readLevel())
local state = board({ "拜松", "杰克", "承曦格雷伊" })
assert(pick(state, { "霜叶", "蛇屠箱" }).card.name == "蛇屠箱", "低规程禁用灵巧")
assert(not data.activeBonds.奇迹 and data.activeBonds.远见 == 2)
function ocrex() return { { text = "规程等级 5" }, { text = "AC-SP-1" } } end
assert(not readLevel())
setup(data, readLevel())
assert(not data.activeBonds.灵巧 and not data.activeBonds.奇迹, "规程不确定时按基础盟约规划")
function ocrex(rect)
    assert(rect[1] <= 213 and rect[3] >= 337 and rect[3] < 455)
    return { { text = "规程 等级" }, { text = "5" } }
end
assert(readLevel(true) == 5, "首回合从左上角补读规程")
setup(data, nil, "m06")
assert(data.activeBonds.奇迹 == 2 and data.activeBonds.灵巧 == 2)
setup(data, nil, "m01")
assert(not data.activeBonds.奇迹, "m01 无法证明规程至少为 5")
setup(data, 4, "m06")
assert(not data.activeBonds.奇迹, "明确指定的规程优先")
function ocrex() return { { text = "AC-SP-5" } } end
setup(data, readLevel())
assert(pick(state, { "蛇屠箱", "霜叶" }).格子Index == 2)
assert(pick(state, { "蛇屠箱", "霜叶" }).card.name == "霜叶", "激活灵巧比第二名坚守优先")
state.已部署格子[2] = card("霜叶")
assert(not pick(state, { "蛇屠箱" }), "不能拆掉灵巧补坚守")
state.已部署格子[3] = card("灰喉")
assert(not pick(state, { "蛇屠箱" }), "保留唯一的灵巧成员，避免补坚守后重复买回")
state.已部署格子[2] = card("杰克")
for _, name in ipairs({ "摆渡人", "蛇屠箱", "车尔尼" }) do
    assert(pick(state, { name }).格子Index == 2, "坚守应部署在近战格")
end
-- 地面部署能力不等于近战位招募资格。补盟约、凑精锐和三选一也必须遵守职业限制。
for _, name in ipairs({ "温蒂", "青枳", "罗比菈塔", "伊桑", "白铁", "野鬃" }) do
    assert(not pick(board({}), { name }), name .. "不能用于填空位或改去远程位")
    assert(not pick(state, { name }) and not pick(state, { name }, true), name .. "不能为补盟约换掉近卫")
    assert(not pick(board({}, { name, name }), { name }), name .. "不为近战位购买第三张合成")
end
for _, name in ipairs({ "老鲤", "云迹", "凯瑟琳", "历阵锐枪芬" }) do
    assert(pick(board({}), { name }).action == "waitingZone", name .. "只留整备区")
end
for _, name in ipairs({ "旅骨", "伺夜", "星源" }) do
    assert(pick(board({}), { name }).格子Index == 3, name .. "仍能用于远程位")
end
assert(pick(board({ "蛇屠箱", [3] = "卡达" }), { "伊桑", "棘刺" }).card.name == "棘刺")
print("OK  独立模拟近战位只招募近卫和重装，保留其他职业的高台和整备区用途")
local team = { "拜松", "角峰", "灰喉", "雪猎", "空弦", "卡达", "星源", "褐果" }
state = board(team)
state.已部署格子[3].star = 2
local choice = pick(state, { "霍尔海雅" })
assert(choice.格子Index ~= 3 and choice.reason ~= "激活副核心", "补奥术时优先保留精锐")
assert(formation(state, data, choice.格子Index, choice.card).core == 3)
state = board({ "拜松", "角峰", "灰喉", "雪猎", "深靛", "蓝毒", "引星棘刺", "褐果" })
choice = pick(state, { "迷迭香" })
local after = formation(state, data, choice.格子Index, choice.card)
assert(not state.锁定阵营 and after.core == 3 and not after.counts.伊比利亚, "自然凑齐伊比利亚也不锁定、不保护")
state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦" })
choice = pick(state, { "截云" })
assert(not choice or formation(state, data, choice.格子Index, choice.card).core == 3, "副核心和助力还没齐时不铺第四名精准")
assert(pick(state, { "灰喉" }).action == "waitingZone", "同名精准留待合成")
state = board({ [3] = "灰喉", [4] = "折光" })
assert(pick(state, { "灰喉", "蛇屠箱", "截云" }).card.name == "截云", "优先三名不同精准")
state = board({ [3] = "深靛", [4] = "蓝毒", [8] = "褐果" }, {}, 3)
assert(not pick(state, { "流明" }))
state.level = 4
assert(pick(state, { "夜莺", "流明" }).card.name == "夜莺", "医疗不为第三名伊比利亚优先选流明")
assert(pick(state, { "流明", "华法琳" }).card.name == "华法琳", "四本医疗仍可补灵巧")
state = board({ [3] = "承曦格雷伊", [8] = "褐果" }, {}, 4)
assert(pick(state, { "夜莺", "华法琳" }).card.name == "华法琳")
state.已部署格子[8] = card("华法琳")
choice = pick(state, { "流明", "纯烬艾雅法拉" })
assert(choice.action == "waitingZone" and choice.reason == "远见", "保住医疗激活的灵巧")
print("OK  独立模拟规程、精准、副盟约、坚守和医疗")

state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦", "卡达", "深靛", "褐果" })
assert(formation(state, data).subCore == 1, "一名卡达不能独自激活灵巧或奥术")
assert(not pick(state, { "灵知" }) and not pick(state, { "灵知" }, true), "付费和免费选人均不追第三名谢拉格")
choice = pick(state, { "灵知", "霍尔海雅" })
assert(choice.card.name == "霍尔海雅" and choice.reason ~= "激活副核心")
state.已部署格子[7] = card("初雪")
assert(not pick(state, { "灵知" }) and not state.锁定阵营, "自然凑齐谢拉格后不为同阵营升档")
choice = pick(state, { "艾雅法拉" })
assert(choice.格子Index == 7 and choice.reason == "补副盟约成员", "允许换下初雪激活奥术")
state.已部署格子[7] = choice.card
assert(formation(state, data).arcane == 2 and not pick(state, { "灵知" }), "不专门恢复阵营")
assert(not pick(state, { "圣聆初雪" }), "保留唯一的灵巧成员卡达")
state = board({ "拜松", "角峰", "雪猎", "截云", "承曦格雷伊", "初雪", "卡达", "褐果" })
assert(not pick(state, { "烛煌", "灵知" }), "不为凑炎或谢拉格选人")
state = board({ "拜松", "赫德雷", "灰喉", "雪猎", "空弦", "深靛", "蓝毒", "褐果" })
assert(not pick(state, { "余" }), "不再为了同阵营换掉坚守近战")
state = board({ "拜松", "角峰", "雪猎", "迷迭香", "承曦格雷伊", "星源", "淬羽赫默", "褐果" })
assert(formation(state, data).assist == 3 and pick(state, { "寒檀" }).action == "waitingZone", "普通补强保住三人助力")
choice = pick(state, { "卡达" })
assert(choice.格子Index == 6 and choice.keep == "整备特质", "激活灵巧允许拆三人助力，星源留整备区")
state = board({ "杰克", "霜叶", "迷迭香", "灰喉", "承曦格雷伊", "星源", "深靛", "褐果" })
choice = pick(state, { "淬羽赫默" })
assert(formation(state, data).assist == 2 and choice.格子Index == 7 and choice.reason == "凑齐三人助力")
print("OK  副核心优先、允许拆副盟约、停用阵营、保留三人助力")

-- 灵巧是唯一副核心，奥术不占副核心名额。低规程不要求未开放的灵巧。
do
    local names = { "帕拉斯", "角峰", "灰喉", "霍尔海雅", "迷迭香", "星源", "艾雅法拉", "褐果" }
    local s = board(names)
    local team = formation(s, data)
    assert(team.subCore == 1 and team.arcane == 2 and team.assist == 3, "两名奥术不能代替灵巧")
    local p = pick(s, { "塔露拉", "仇白" }, true)
    assert(p.card.name == "仇白" and p.格子Index == 2 and not s.锁定副核心, "优先激活灵巧，奥术不能锁定副核心")
    assert(pick(s, { "承曦格雷伊" }).格子Index == 3, "升级精准并补灵巧时优先保留奥术")
    s.已部署格子[3] = card("承曦格雷伊")
    p = pick(s, { "塔露拉" })
    assert(p.格子Index == 2 and s.锁定副核心 == "灵巧" and p.reason == "凑齐三人奥术")
    team = formation(s, data, p.格子Index, p.card)
    assert(team.subCore == 2 and team.arcane == 3 and team.core == 3 and team.assist == 3)
    s = board({ "帕拉斯", "棘刺", "灰喉", "霍尔海雅", "迷迭香", "星源", "艾雅法拉", "褐果" })
    p = pick(s, { "仇白" })
    team = formation(s, data, p.格子Index, p.card)
    assert(p.格子Index == 2 and team.subCore == 2 and team.arcane == 2 and team.assist == 3, "灵巧可以拆三人奥术")
    s = board({ "拜松", "角峰", "雪猎", "迷迭香", "霍尔海雅", "星源", "淬羽赫默", "华法琳" })
    assert(not pick(s, { "艾雅法拉" }), "不能为奥术拆三人助力")
    assert(pick(s, { "卡达" }).格子Index == 6, "灵巧可以拆副盟约")
    s = board({ "帕拉斯", "棘刺", "霍尔海雅", "迷迭香", "灰喉", "星源", "深靛", "褐果" })
    assert(pick(s, { "空弦" }).格子Index == 5, "灵巧未激活时奥术不能放行第四精准")
    s.已部署格子[8] = card("华法琳")
    p = pick(s, { "空弦", "艾雅法拉" })
    assert(p.card.name == "艾雅法拉" and p.格子Index == 7, "第三名奥术优先于第四名精准")
    s.已部署格子[7] = p.card
    assert(formation(s, data).arcane == 3 and pick(s, { "空弦" }).格子Index == 5, "升级精准保住三人奥术")
    assert(not pick(s, { "流明" }), "三人奥术也不能代替灵巧")
    s.已部署格子[7] = card("截云")
    p = pick(s, { "艾雅法拉" })
    team = formation(s, data, p.格子Index, p.card)
    assert(team.core == 3 and team.assist == 3 and team.arcane == 3, "多余的精准位可给第三名奥术")
    setup(data, 4)
    s = board(names)
    assert(pick(s, { "仇白", "塔露拉" }, true).card.name == "塔露拉" and not s.锁定副核心)
    s.已部署格子[7] = card("深靛")
    assert(pick(s, { "空弦" }).格子Index == 7, "低规程灵巧未开放时可以增加精准，无需把奥术当作副核心")
    setup(data, 5)
    print("OK  灵巧是唯一副核心，奥术与助力各补三人，低规程跳过未开放的灵巧")
end

-- 精准三人是基础目标，额外精准须保住灵巧和三人助力。
local ready = { "帕拉斯", "角峰", "灰喉", "承曦格雷伊", "迷迭香", "星源", "深靛", "华法琳" }
state = board(ready)
choice = pick(state, { "空弦" })
assert(choice.格子Index == 7, "第四名精准应替换深靛，保留灰喉和助力星源")
after = formation(state, data, choice.格子Index, choice.card)
assert(after.core == 4 and after.subCore == 2 and after.assist == 3 and after.guards == 1)
state.已部署格子[7] = false
assert(pick(state, { "截云" }).格子Index == 7, "精准满三名后优先使用空位")
assert(pick(state, { "灰喉" }).action == "waitingZone", "同名副本不占第四个精准位")
state.已部署格子[7] = card("空弦")
assert(not pick(state, { "深靛" }), "普通补强不减少精准人数")
choice = pick(state, { "蕾缪安" })
assert(choice.格子Index == 3 and choice.reason == "升级精准", "四精准仍能升档，不挤掉第三名助力")
state.已部署格子[7] = false
state.已部署格子[6] = card("蓝毒")
assert(pick(state, { "截云" }).格子Index == 3, "助力差一人时只升档")
state.已部署格子[6] = card("星源")
state.已部署格子[4] = card("雪猎")
state.已部署格子[8] = card("褐果")
assert(pick(state, { "截云" }).格子Index == 3, "灵巧只差一人也要先保留位置")
state = board({ "帕拉斯", "角峰", "灰喉", "承曦格雷伊", "雪猎", "星源", "深靛", "华法琳" })
choice = pick(state, { "安哲拉", "迷迭香" })
assert(choice.card.name == "迷迭香" and choice.格子Index == 7, "优先同一步凑齐助力并多上一名精准")
state = board({ "帕拉斯", "棘刺", "灰喉", "迷迭香", "旅骨", "星源", "深靛", "褐果" })
choice = pick(state, { "霍尔海雅" })
assert(choice.格子Index == 3 and choice.reason == "升级精准", "补奥术不会绕过灵巧要求增加精准")
state = board({ "帕拉斯", "角峰", "灰喉", "承曦格雷伊", "迷迭香", "截云", "星源", "华法琳" })
assert(pick(state, { "折光" }).格子Index == 3, "不为第五名精准换掉第三名助力")
state = board({ "帕拉斯", "角峰", "灰喉", "承曦格雷伊", "截云", "安哲拉", "淬羽赫默", "华法琳" })
state.已部署格子[6].star = 2
assert(pick(state, { "迷迭香" }).格子Index == 7, "有一星干员可换时保留精锐")
state = board(ready, { [2] = "空弦" })
state.purchases.空弦 = 3
state.waitingZoneSlots[2] = { name = "空弦", star = 1, bonds = data.operators.空弦.bonds }
choice = pick(state, { "蕾缪安" })
assert(choice.card.name == "空弦" and choice.from == 2 and choice.格子Index == 7, "同样能增员时先用整备区，不重复付费")
assert(pick(state, { "截云" }, true).card.name == "截云", "免费三选一期间只选奖励卡")
state.已部署格子[7] = card("卡达")
assert(pick(state, {}).格子Index == 7, "换下卡达后仍能保持灵巧和三人助力")
state.已部署格子[7] = card("深靛", 2)
assert(pick(state, {}).格子Index == 7, "只有精锐可换时也能在不拆盟约的前提下增员")
state.已部署格子[6] = card("蓝毒")
assert(not pick(state, {}), "缺助力时不从整备区增员")
state = board({ "帕拉斯", "角峰", "灰喉", "承曦格雷伊", "星源", "截云", "空弦", "华法琳" })
choice = pick(state, { "安哲拉" })
assert(choice.格子Index == 3 and choice.reason == "凑齐三人助力", "多余精准应给第三名助力让位")
state.已部署格子[3] = choice.card
assert(not pick(state, { "灰喉" }), "不能买回灰喉拆助力")
print("OK  多上不同名精准、保住副核心与三人助力、同一步完成多个目标")

state = board(team, { [2] = "空弦", [7] = "星源" })
state.waitingZoneSlots[4] = { unknown = true }
local counts = formation(state, data).counts
assert(counts.远见 == 1 and counts.奇迹 == 1 and counts.精准 == 3)
assert(pick(state, { "渡桥" }).reason == "远见")
assert(pick(state, { "吉星" }).reason == "奇迹")
state.waitingZoneSlots[3], state.waitingZoneSlots[5] = card("渡桥"), card("吉星")
assert(not pick(state, { "寒檀", "星极" }), "各两名后无需再买")
assert(pick(state, { "夏栎" }, false, 9) and not pick(state, { "夏栎" }, false, 10), "整备区十格满员后不再买入")
state = board(team)
choice = pick(state, { "寒檀" })
assert(choice.格子Index == 7 and choice.keep == "整备特质", "高台满后把星源留在整备区")
assert(not pick(board({}, { "夏栎" }), { "夏栎" }), "整备区已有同名时不为补位买第二张")
state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦", "深靛", "蓝毒", "褐果" })
for _, name in ipairs({ "夏栎", "星源", "复奏", "老鲤" }) do
    assert(pick(state, { name }).action == "waitingZone", name .. "应留在整备区")
end
state = board({ "镜匠", "拜松" })
assert(not pick(state, { "角峰" }).keep)
state.已部署格子[1].star = 2
assert(pick(state, { "角峰" }).keep == "整备特质")
state = board({ [3] = "灰喉" })
state.purchases.灰喉, state.purchases.迷迭香 = 3, 3
assert(not pick(state, { "灰喉" }))
state.已部署格子[3] = false
assert(not pick(state, { "灰喉" }) and pick(state, { "灰喉" }, true).格子Index == 3)
assert(pick(state, { "迷迭香" }), "五本不受三张限制")
print("OK  独立模拟整备特质、跨区去重、容量和购买上限")

-- 模拟商店和格位探针。点击结果由回放指定，不用规划器自己推导成功与否。
point = { 卫戍协议右下角 = {} }
for i = 1, 6 do
    point["卫戍协议商店卡位列表" .. i] = { i, 0 }
    point["卫戍协议商店徽章列表" .. i] = { 10 + i, 0 }
end
local mockBench = dofile("docs/autochess/replay_bench.lua")
-- 角标与整备区共用同一套锁帧探针。用原截图的暗底、罗马数字和亮边模拟装备状态。
local function mockItems(s, items, results, occupied)
    local baseColor, baseTap, baseSwipe, baseOcr, baseFind = getColor, tap, swipe_slow, ocro, findOne
    local viewing, replacing, purchases = nil, false, 0
    local free, benchName, baseBadge = nil, nil, findOneStr
    function wait(fn) return fn() end
    function findOneStr(key)
        if free and key == (free.freeSlot + 4) .. "|25|59F4CA" then return true end
        return baseBadge(key)
    end
    local xs, offset = { 1248, 1135, 1021, 908, 794 }, s.bossRound and 60 or 0
    local function originSlot(p)
        for slot, x in ipairs(xs) do if p[1] == x + offset and p[2] == 627 then return slot end end
    end
    function getColor(x, y)
        if y < 460 or y > 510 then return baseColor(x, y) end
        for slot, cx in ipairs({ 1205, 1089, 972, 856, 739 }) do
            if math.abs(x - offset - cx) <= 10 then
                if y == 487 then return items[slot] and "B3B3B3" or "888788" end
                if y == 507 then return items[slot] and "828082" or "201820" end
                return "251F1A"
            end
        end
        error("装备角标未随首领棋盘移动")
    end
    function findOne(key)
        if key == "卫戍协议战斗准备就绪" then return true end
        if key == "卫戍协议格位详情" then return viewing or replacing end
        if key == "卫戍协议装备已满" then return replacing end
        return baseFind(key)
    end
    function disappear(key) return not findOne(key) end
    function ocro(key)
        if key == "卫戍协议格位名称" or key == "卫戍协议装备技能名称" then
            if viewing == "bench" then return benchName end
            local item = assert(items[viewing])
            if key == "卫戍协议格位名称" and item.retry then return "" end
            return item.name
        end
        assert(not viewing and not replacing, "看详情时不能读商店")
        return baseOcr(key)
    end
    function tap(p)
        if p == "卫戍协议关闭格位详情" then viewing = nil return end
        if p == "卫戍协议取消替换装备" then assert(replacing) replacing = false return end
        if type(p) == "table" and p[2] == 719 then
            assert(p[1] == 1378 + offset and benchName)
            viewing = "bench"
            return
        end
        local slot = type(p) == "table" and originSlot(p)
        if slot then
            local item = assert(items[slot], "点了空装备格")
            item.reads = (item.reads or 0) + 1
            viewing = slot
            return
        end
        assert(not viewing and not replacing, "未收起详情或装备替换弹窗")
        if type(p) == "table" and free then
            assert(p[1] == 116 + free.freeSlot, "只能选择免费卡位")
            free.taps = (free.taps or 0) + 1
            local reward = free.reward
            if free.taps == 2 then
                items[1] = reward
                free = nil
            end
            if reward then return end
        end
        if type(p) == "table" then
            purchases = purchases + 1
            local result = results[math.ceil(purchases / 2)]
            if result.equipped then assert(result.equipped(s), "购买之前应先用道具") end
            if result.newItem and purchases % 2 == 0 then items[1] = result.newItem end
        end
        return baseTap(p)
    end
    function swipe_slow(origin, target)
        local slot = originSlot(origin)
        if not slot then return baseSwipe(origin, target) end
        local item = assert(items[slot])
        assert(not viewing and not replacing and item.index and target == s.已部署格子Points[item.index], item.name .. " 分配错误")
        assert(not item.tried, "本轮重复拖动 " .. item.name)
        item.tried = true
        if item.full then replacing = true return end
        if item.failed then return end
        items[slot] = nil
        if item.bench then occupied[1], benchName = true, item.bench end
        if item.freeSlot then free = item end
    end
end

local function shop(s, cards, results, round, failDeployment, items)
    local occupied, taps, sales, from, drags = {}, 0, 0, nil, 0
    local attempts, targetSlot = 0, nil
    local directions = {}
    for slot in pairs(s.waitingZoneSlots) do occupied[slot] = true end
    mockBench(1920, round == 14 or round == 15, function(slot) return occupied[slot] end)
    function findOne(key)
        if key == "卫戍协议刷新按钮灰" then return true end
        local last = results[taps / 2]
        if key == "卫戍协议整备区已满" and last and last.full then return true end
    end
    function findOneStr(key)
        local x = tonumber(key:match("^%d+"))
        if key:find("7C5201") and cards[x - 10] then return true end
        if key:find("|25|59F4CA") and results[1] and results[1].options == cards and not results[1].consume then
            return cards[x - 4] and true or nil
        end
    end
    function ocro(key) return cards[tonumber(key:match("(%d+)$"))] end
    function appear(key)
        if failDeployment == "unconfirmed" then
            return key ~= "卫戍协议战斗准备就绪" or not next(directions)
        end
        return not failDeployment or key ~= "卫戍协议选择朝向"
    end
    function deploy0(target, direction)
        if targetSlot then
            assert(target == s.召唤物格子[targetSlot].point and direction == (targetSlot == 1 and "右" or "下"))
            occupied[from], targetSlot = nil, nil
        else
            directions[target] = direction
        end
    end
    function tap(pos)
        if type(pos) ~= "table" then return end
        taps = taps + 1
        local result = assert(results[math.ceil(taps / 2)], "重复购买或购买了不需要的棋子")
        local slot = pos[1] - 116
        assert(cards[slot] == result.name, "选卡错误，期望 " .. result.name .. "，实际 " .. tostring(cards[slot]))
        if taps % 2 == 1 or result.fail or result.full then return end
        cards[slot] = nil
        if results[taps / 2 - 1] and results[taps / 2 - 1].options then cards = {} end
        if result.options then
            cards = result.options
            if result.consume then occupied[result.consume] = nil end
        elseif not result.missing then
            from = 1
            while occupied[from] do from = from + 1 end
            assert(from <= 10)
            occupied[from] = true
        end
    end
    function swipe_slow(origin, target)
        local result = results[taps / 2] or {}
        from = nil
        for i, x in ipairs({ 1378, 1261, 1143, 1025, 907, 789, 671, 553, 435, 317 }) do
            if origin[1] == x + (s.bossRound and 60 or 0) then from = i end
        end
        assert(from and occupied[from] and origin[2] == 719, "应从实际占用的整备格拖出")
        if target == point.卫戍协议右下角 then
            sales = sales + 1
            if not result.summon and not result.saleFailed then occupied[from] = nil end
        else
            for i, tile in ipairs(s.已部署格子Points) do
                if tile == target then
                    drags = drags + 1
                    if failDeployment == true then return end
                    if not s.已部署格子[i] and not result.summon then occupied[from] = nil end
                    return
                end
            end
            attempts = attempts + 1
            targetSlot = result.summon
            assert(sales == 1 and attempts == 1 and target == s.召唤物格子[targetSlot].point, "召唤物错位或重复部署")
        end
    end
    if items then
        s.bossRound = round == 14 or round == 15
        mockItems(s, items, results, occupied)
    end
    autochess.商店购买(s, data, round or 10)
    assert(taps == 2 * #results, "漏买或漏选")
    return sales, attempts, drags, directions
end

-- 实图中的五本亮卡、灰卡及六本满级卡。对照正式点表，灰卡不能触发购买。
do
    local key = "卫戍协议独立模拟商店等级5"
    local maxKey = "卫戍协议商店等级列表6"
    local samples = {
        ["74|885"] = { "5AEBCE", "A0A0A0", "111916" }, ["92|927"] = { "5AEBCE", "A0A0A0", "0F1715" },
        ["108|890"] = { "5AEBCE", "A0A0A0", "131B17" }, ["94|892"] = { "0C2420", "363636", "679A90" },
        ["45|930"] = { "0A2C28", "39393A", "0F1916" }, ["134|930"] = { "0C231F", "343434", "1A2B28" },
        ["59|885"] = { "0E302A", "3B3B3B", "679A90" }, ["121|925"] = { "0D2420", "363637", "679A90" },
        ["43|928"] = { "10302C", "3F3F3F", "0F1916" }, ["100|885"] = { "0C2420", "353535", "679A90" },
        ["121|923"] = { "0D2421", "383838", "679A90" }, ["71|885"] = { "5AEBCE", "A0A0A0", "121A17" },
    }
    local function replayUpgrade(s, round, frame, success, expectedTaps, expectedLevel)
        local taps = 0
        mockBench(1920, round >= 14, function() return false end)
        function findOne(name) if name == "卫戍协议刷新按钮灰" then return true end end
        function findOneStr() end
        function appear(name)
            local pattern = name == key and upgrade5 or name == maxKey and upgrade6
            if not pattern then return end
            for xy, color in pattern:gmatch("(%d+|%d+)|(%x+)") do
                local pixel = assert(samples[xy], xy)[frame]
                for i = 1, 5, 2 do
                    if math.abs(tonumber(pixel:sub(i, i + 1), 16) - tonumber(color:sub(i, i + 1), 16)) > 12 then return end
                end
            end
            return name
        end
        function tap(name)
            if name == "卫戍协议刷新按钮" then return end
            assert(name == key and frame == 1, "只能点击可升级的五本卡")
            taps = taps + 1
            if taps == 2 and success then frame = 3 end
        end
        autochess.商店购买(s, data, round)
        assert(taps == expectedTaps and s.level == expectedLevel, "第" .. round .. "回合升六本或确认失败")
    end
    local s = board({}, {}, 5)
    replayUpgrade(s, 12, 1, true, 0, 5)
    replayUpgrade(s, 13, 1, true, 2, 6)
    replayUpgrade(s, 14, 3, true, 0, 6)
    s = board({}, {}, 5)
    replayUpgrade(s, 13, 2, false, 0, 5)
    replayUpgrade(s, 14, 1, false, 2, 5)
    replayUpgrade(s, 15, 1, true, 2, 6)
    replayUpgrade(board({}, {}, 5), 13, 3, true, 0, 6)
    print("OK  独立模拟第十三回合升六本，灰卡不点，未升成在首领及隐藏回合重试，满级不重复点击")
end

-- m06 第 8、12 回合出现过多次 Miss.Christine。能凑三张就合成，升档时保住必要的奥术人数。
do
    local name = "Miss.Christine"
    local s = board({ "摆渡人", "泡泡", "真理", "空弦", "承曦格雷伊", name, "旅骨", "褐果" },
        { "夏栎", "凯瑟琳", "承曦格雷伊", "旅骨", "星源" }, 3, maps.m06)
    s.purchases[name] = 2
    assert(not pick(s, { name }), "售出过一张且无法再买齐时不多占整备格")
    s.purchases[name] = 1
    assert(not pick(s, { name }, false, 9), "只为合成留副本时不能占最后一格")
    s.已部署格子[2].star, s.已部署格子[8].star = 2, 2
    shop(s, { "蓝毒", "凯瑟琳", "伊桑", name }, { { name = name } }, 8)
    assert(s.waitingZone1Star[name] == 1 and s.已部署格子[6].star == 1)
    shop(s, { "哈洛德", "哈洛德", "青枳", name }, {
        { name = name, consume = 6, options = { "远牙", "野鬃", "角峰" } }, { name = "角峰" },
    }, 8)
    assert(s.purchases[name] == 3 and s.已部署格子[6].star == 2 and not s.waitingZone1Star[name])
    assert(not pick(s, { name }), "合成后不再追第四张")
    s = board({ "棘刺", "泡泡", "真理", "空弦", "承曦格雷伊", name, "霍尔海雅", "华法琳" },
        { "星源", "星源", "凯瑟琳", "真理" }, 5, maps.m06)
    assert(not pick(s, { "涤火杰西卡" }), "规程 5 也不为双坚守降本换下棘刺")
    assert(pick(s, { "溯光星源" }).格子Index == 6, "同档奥术优先保留已有对子的真理")
    assert(pick(s, { "黑键" }).格子Index == 6, "有四名奥术时可用高本输出替换低本单盟约")
    s.已部署格子[1] = card("涤火杰西卡")
    assert(not pick(s, { "黑键" }), "不能为升档拆三人奥术")
    shop(s, { "维娜·维多利亚" }, { { name = "维娜·维多利亚" } }, 12)
    local counts = formation(s, data).counts
    assert(counts.远见 == 2 and counts.奇迹 == 2 and s.waitingZone1Star["维娜·维多利亚"] == 1)
    assert(not pick(s, { "吉星" }), "星源与维娜已经凑齐奇迹")
    print("OK  m06 Miss.Christine 预留合成与高本升档，远见和奇迹分别凑两人")
end

-- 低本对子可来自场上、整备区或同一批可买的卡。只延后付费购买第三张。
do
    local s = board({ "拜松", "角峰" }, {}, 2)
    shop(s, { "艾丝黛尔", "艾丝黛尔", "野鬃", "艾丝黛尔" }, {
        { name = "艾丝黛尔" }, { name = "艾丝黛尔" },
    }, 4)
    assert(s.waitingZone1Star.艾丝黛尔 == 2 and not s.purchases.野鬃 and not pick(s, { "艾丝黛尔" }))
    s.level = 3
    shop(s, { "艾丝黛尔" }, {
        { name = "艾丝黛尔", consume = 2, options = { "灰喉", "远牙", "野鬃" } }, { name = "灰喉" },
    }, 6)
    assert(s.waitingZone2Star.艾丝黛尔 == 1 and s.已部署格子[3].name == "灰喉" and s.purchases.艾丝黛尔 == 3)
    s = board({ "杰克" }, {}, 1)
    shop(s, { "杰克" }, { { name = "杰克" } }, 1)
    assert(not pick(s, { "杰克" }) and pick(s, { "杰克" }, true).reason == "合成精锐")
    -- 第三张仍是金卡。冻结后本回合不能再点击刷新或购买。
    local freezes = 0
    function findOne(key) if key == "卫戍协议可冻结" then return true end end
    function findOneStr(key) if key == "11|0|7C5201" then return true end end
    function ocro() return "杰克" end
    function tap(key) assert(key == "卫戍协议冻结按钮") freezes = freezes + 1 end
    autochess.商店购买(s, data, 2)
    autochess.商店购买(s, data, 2)
    assert(freezes == 1 and s.冻结回合 == 2)
    s.level = 2
    assert(pick(s, { "杰克" }).reason == "合成精锐", "一本成对，二本即可合成")
    assert(pick(board({ "星极" }, {}, 2), { "星极" }).reason == "合成精锐")
    s = board({ "拜松", "角峰" }, { "杰克" }, 2)
    assert(pick(s, { "杰克" }).action == "waitingZone")
    assert(not pick(s, { "杰克" }, false, 9) and not pick(s, { "艾丝黛尔", "艾丝黛尔" }, false, 8))
    assert(not pick(s, { "野鬃", "野鬃", "远牙", "远牙" }) and not pick(s, { "艾丝黛尔" }))
    s.level = 3
    assert(not pick(s, { "杰克", "艾丝黛尔", "艾丝黛尔" }), "三本起不再新买普通整备区对子")
    print("OK  一二本预留对子，升本后合成，保留周转格，免费奖励和星极不延后")
end

-- 只有上场的灵巧可以激活副核心。奥术可以独立补到三人。
do
    local s = board({ "棘刺", "帕拉斯" }, { [4] = "真理" })
    assert(pick(s, { "卡达" }) and not s.锁定副核心)
    shop(s, { "卡达" }, { { name = "卡达" } }, 8, true)
    assert(not s.锁定副核心 and s.waitingZone1Star.卡达 == 1)
    s = board({ "棘刺", "帕拉斯" })
    shop(s, { "卡达" }, { { name = "卡达" } }, 8)
    assert(s.锁定副核心 == "灵巧" and formation(s, data).arcane == 2)
    shop(s, { "艾雅法拉" }, { { name = "艾雅法拉" } }, 9)
    assert(s.锁定副核心 == "灵巧" and formation(s, data).arcane == 3)
    s = board({ "棘刺" }, { "卡达", "卡达" })
    shop(s, { "卡达" }, {
        { name = "卡达", consume = 2, options = { "塔露拉", "仇白", "角峰" } }, { name = "仇白" },
    })
    assert(s.已部署格子[3].star == 2 and s.锁定副核心 == "灵巧" and formation(s, data).arcane == 2)
    s = board({ "帕拉斯", "棘刺", "霍尔海雅", "迷迭香", "灰喉", "星源", "深靛", "褐果" }, { [3] = "逻各斯" })
    local p = pick(s, { "逻各斯", "空弦" })
    assert(p.from == 3 and p.格子Index == 7, "已有远见干员可补第三奥术时不重复购买")
    shop(s, {}, {}, 14)
    assert(s.已部署格子[7].name == "逻各斯" and not s.waitingZoneSlots[3] and not s.purchases.逻各斯)
    assert(formation(s, data).core == 3 and formation(s, data).arcane == 3 and formation(s, data).counts.远见 == 1)
    assert(not s.锁定副核心, "奥术三人也不触发副核心锁定")
    print("OK  仅灵巧上场后锁定，三选一优先灵巧，整备区可补第三奥术")
end

-- 刷新后用实际价格徽章区分灰卡、可买卡和空位，回放同一商店下回合自动解冻。
do
    local function roll(s, round, gray, expected, canRoll, gold, unavailable, sameColors)
        local refreshed, freezes, reads = false, 0, {}
        mockBench(1920, round >= 14, function(slot) return s.waitingZoneSlots[slot] end)
        function findOne(key)
            if key == "卫戍协议刷新按钮灰" then return refreshed and not canRoll or nil end
            if key == "卫戍协议可冻结" then return not unavailable and true or nil end
        end
        function findOneStr(key)
            local slot = tonumber(key:match("^%d+")) - 10
            if not refreshed and not sameColors then return key:find("7C5201") and slot == 1 and true or nil end
            if key:find("7F7E7B") and gray[slot] then return true end
            if key:find("7C5201") and gold and gold[slot] then return true end
        end
        function ocro(key)
            local slot = tonumber(key:match("(%d+)$"))
            if not refreshed then return "远牙" end
            assert(slot < (s.level == 1 and 4 or 6), "不应识别装备格")
            assert(gray[slot] or gold and gold[slot], "不能读取已购买空位")
            reads[slot] = true
            return gray[slot] or gold[slot]
        end
        function tap(pos)
            if pos == "卫戍协议刷新按钮" then
                assert(not refreshed, "灰卡有目标时不能再次刷新")
                refreshed = true
            else
                assert(pos == "卫戍协议冻结按钮" and refreshed, "不能点击买不起的卡")
                freezes = freezes + 1
            end
        end
        s.refreshCount = 0
        autochess.商店购买(s, data, round)
        assert(refreshed and freezes == expected, "冻结次数错误，期望 " .. expected .. "，实际 " .. freezes)
        if expected == 1 then
            assert(s.冻结回合 == round and next(reads), "应先识别灰卡再冻结")
            autochess.商店购买(s, data, round)
            assert(freezes == 1, "同一回合不能重复点击解冻")
        end
        return reads
    end
    local s = board({}, {}, 1)
    local reads = roll(s, 1, { [1] = "远牙", [3] = "灰喉", [4] = "空弦" }, 1)
    assert(reads[1] and reads[3] and not next(s.purchases) and not next(s.waitingZoneSlots))
    shop(s, { [3] = "灰喉" }, { { name = "灰喉" } }, 2)
    assert(s.purchases.灰喉 == 1 and s.已部署格子[3].name == "灰喉", "下回合正常买入已自动解冻的干员")
    s = board({}, {}, 6)
    s.purchases.灰喉 = 3
    roll(s, 11, { "远牙", "灰喉", "夏栎", "无法购买", "温蒂" }, 0)
    roll(s, 12, { [2] = "星源" }, 1, true, nil, false, true)
    roll(s, 13, { [3] = "灰喉", [4] = "空弦" }, 1, true, { "远牙" }, false, true)
    roll(s, 14, { [5] = "迷迭香" }, 1)
    roll(s, 15, { [5] = "迷迭香" }, 0)
    roll(board({}), 10, { "灰喉" }, 0, false, nil, true)
    s = board({ "帕拉斯", "角峰", "灰喉", "霍尔海雅", "迷迭香", "星源", "艾雅法拉", "褐果" })
    roll(s, 9, { "仇白", "远牙" }, 1)
    roll(s, 10, { "塔露拉" }, 1)
    -- 先买金卡，再冻结剩余灰卡。冻结预判不改变购买次数或提前锁定副核心。
    local refreshed, taps, frozen = false, 0, false
    s = board({ "棘刺", "角峰", "灰喉", "雪猎", "空弦", "蓝毒", "深靛", "褐果" })
    mockBench(1920, false, function(index) return index == 1 and taps == 2 end)
    function findOne(key) if key == "卫戍协议可冻结" then return true end end
    function findOneStr(key)
        if not refreshed then return end
        if key == "11|0|7C5201" and taps < 2 then return true end
        if key == "12|0|7F7E7B" then return true end
    end
    function ocro(key)
        if key == "卫戍协议商店名称列表1" then return "星源" end
        assert(key == "卫戍协议商店名称列表2" and taps == 2)
        return "艾雅法拉"
    end
    function tap(pos)
        if pos == "卫戍协议刷新按钮" then
            assert(not refreshed)
            refreshed = true
        elseif pos == "卫戍协议冻结按钮" then
            assert(not frozen and taps == 2)
            frozen = true
        else
            assert(pos[1] == 117 and not frozen)
            taps = taps + 1
        end
    end
    autochess.商店购买(s, data, 10)
    assert(frozen and s.purchases.星源 == 1 and not s.purchases.艾雅法拉 and not s.锁定副核心)
    print("OK  刷新后灰卡经购买策略筛选再冻结，跳过空位、装备、禁购、限购和末回合，下回合自动解冻")
end

-- 黑名单先于补精准、升档、合成和整备区增员生效。
assert(not pick(board({}), { "远牙" }) and not pick(board({}), { "远牙" }, true))
assert(not pick(board({}, { "远牙", "远牙" }), { "远牙" }), "不为合成购买黑名单干员")
assert(not pick(board(ready, { "远牙" }), {}), "不从整备区补上黑名单精准干员")
state = board({})
shop(state, { "远牙", "灰喉" }, { { name = "灰喉" } })
assert(state.已部署格子[3].name == "灰喉" and not state.purchases.远牙)

-- m10 第十回合原卡序，曾以升级精准为由买远牙换掉承曦格雷伊。
setup(data, 1)
state = board({ "蛇屠箱", "角峰", "艾雅法拉", "真理", "雪猎", "承曦格雷伊", "折光", "哈洛德" },
    { "承曦格雷伊", "星源", "复奏", "蛇屠箱", "历阵锐枪芬", "夏栎" }, 4, maps.m10)
state.已部署格子[5].star = 2
shop(state, { "赫拉格", "艾雅法拉", "远牙", "烈夏", "铸铁" }, { { name = "艾雅法拉" } }, 10)
assert(state.waitingZone1Star.艾雅法拉 == 1, "场上奥术可留第二张")
assert(state.已部署格子[6].name == "承曦格雷伊" and not state.purchases.远牙)

-- m10 第 14 回合。星源合成在第 2 格，奖励落到腾出的第 4 格，原逻辑默认选了第一张魔王。
state = board({ "蛇屠箱", "角峰", "艾雅法拉", "圣聆初雪", "雪猎", "远牙", "迷迭香", "纯烬艾雅法拉" },
    { "承曦格雷伊", "星源", "复奏", "星源", "帕拉斯", "历阵锐枪芬" }, 5, maps.m10)
state.已部署格子[1].star, state.已部署格子[5].star, state.purchases.星源 = 2, 2, 2
local bossSales, _, bossDrags = shop(state, { "归溟幽灵鲨", "黑键", "星源", "夜莺", "可露希尔" }, {
    { name = "星源", consume = 4, options = { "魔王", "塔露拉", "克莱门莎" } }, { name = "塔露拉" },
}, 14)
assert(bossSales == 1 and bossDrags == 1 and state.已部署格子[2].name == "塔露拉" and not state.purchases.塔露拉)
assert(state.已部署格子[1].name == "蛇屠箱" and state.已部署格子[1].star == 2 and not pick(state, { "角峰" }))
assert(state.waitingZoneSlots[2].star == 2 and state.waitingZone2Star.星源 == 1 and not state.waitingZoneSlots[4])
assert(formation(state, data).core == 3 and formation(state, data).arcane == 3 and not state.锁定副核心)
setup(data, 5)
print("OK  m10 第十四回合三选一塔露拉换角峰，保留精锐蛇屠箱和星源，不回购角峰")

-- 三选一必须领取。普通候选和无法上场的其他备选都优先于黑名单。
for _, name in ipairs({ "灰喉", "青枳" }) do
    state = board({ "星极" })
    local sold = shop(state, { "星极" }, {
        { name = "星极", options = { "远牙", "无法购买", name } }, { name = name },
    })
    assert(not next(state.waitingZoneSlots) and not state.waitingZone1Star[name])
    if name == "灰喉" then assert(sold == 0 and state.已部署格子[3].name == name) else assert(sold == 1) end
end
state = board({ "星极" })
local forcedSales, _, forcedPlacements = shop(state, { "星极" }, {
    { name = "星极", options = { "无法购买", "远牙", "远牙" } }, { name = "远牙" },
})
assert(forcedSales == 1 and forcedPlacements == 0 and not state.purchases.远牙 and not state.waitingZone1Star.远牙)
assert(not next(state.waitingZoneSlots), "强制领取的远牙只售一次，不能直接上场")
-- 失败的棋子不再售卖，后续凑齐盟约也不能从整备区上场。
state = board({ "星极", "帕拉斯", "灰喉", "承曦格雷伊", "迷迭香", "星源", "深靛", "华法琳" })
forcedSales, _, forcedPlacements = shop(state, { "星极" }, {
    { name = "星极", options = { "远牙", "远牙", "远牙" } }, { name = "远牙", saleFailed = true },
})
assert(forcedSales == 1 and forcedPlacements == 0 and state.waitingZoneSlots[1].已尝试售出)
assert(shop(state, {}, {}, 11) == 0 and state.已部署格子[7].name == "深靛" and state.waitingZone1Star.远牙 == 1)

-- 已有两张售出失败的远牙，强制领取第三张时完成连锁领奖，二星不占用空位。
state = board({ "星极" }, { "远牙", "远牙" })
for _, oper in pairs(state.waitingZoneSlots) do oper.已尝试售出 = true end
forcedSales, _, forcedPlacements = shop(state, { "星极" }, {
    { name = "星极", options = { "远牙", "远牙", "远牙" } },
    { name = "远牙", consume = 2, options = { "远牙", "角峰", "无法购买" } }, { name = "角峰" },
})
assert(forcedSales == 1 and forcedPlacements == 1 and state.已部署格子[2].name == "角峰" and not state.已部署格子[3])
assert(not state.waitingZone1Star.远牙 and not state.waitingZone2Star.远牙 and not next(state.waitingZoneSlots))
print("OK  独立模拟黑名单拦截远牙购买、m10 升档、整备增员和三选一，强制合成不上场，售出只试一次")

-- 免费奖励没有目标或拖不出去时仅出售该张，不能把原合成的精锐或其他同名牌卖掉。
do
    local s = board({ "星极", "蛇屠箱", "灰喉", "雪猎", "空弦", "卡达", "深靛", "褐果" })
    local sales, _, drags = shop(s, { "星极" }, {
        { name = "星极", options = { "魔王", "魔王", "魔王" } }, { name = "魔王" },
    })
    assert(sales == 1 and drags == 0 and s.已部署格子[1].star == 2 and not next(s.waitingZoneSlots))
    s = board({ "星极" }, { [2] = "星源" })
    sales, _, drags = shop(s, { "星极" }, {
        { name = "星极", options = { "角峰", "角峰", "角峰" } }, { name = "角峰" },
    }, 15, true)
    assert(sales == 1 and drags == 1 and not s.waitingZone1Star.角峰 and not s.已部署格子[2])
    assert(s.waitingZoneSlots[2].name == "星源" and not s.purchases.角峰)
    s = board({ "星极", "角峰", "灰喉", "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" }, { [2] = "灰喉" })
    sales, _, drags = shop(s, { "星极" }, {
        { name = "星极", options = { "魔王", "空弦", "远牙" } }, { name = "空弦" },
    }, 10, "unconfirmed")
    assert(sales == 0 and drags == 1 and s.waitingZoneSlots[2].name == "灰喉", "选朝向后结果不明不能卖旧人或副本")
    s = board({ "星极" })
    sales, _, drags = shop(s, { "星极" }, {
        { name = "星极", options = { "灰喉", "灰喉", "灰喉" } }, { name = "灰喉", saleFailed = true },
    }, 10, true)
    assert(sales == 1 and drags == 1 and s.waitingZoneSlots[1].已尝试售出 and shop(s, {}, {}, 11) == 0)
    s = board({ "星极" }, { "灰喉", "灰喉" })
    sales, _, drags = shop(s, { "星极" }, {
        { name = "星极", options = { "灰喉", "灰喉", "灰喉" } },
        { name = "灰喉", consume = 2, options = { "青枳", "青枳", "青枳" } }, { name = "青枳" },
    })
    assert(sales == 1 and drags == 1 and not next(s.waitingZoneSlots) and s.已部署格子[3].star == 2)
    print("OK  三选一无上场目标、拖动失败、售出失败和连锁领奖，保留原合成本体")
end

-- 记录实际传给 deploy0 的方向，换人、合成及奖励部署都应使用目标格的配置。
do
    local function checkDirection(s, index, direction, cards, results)
        local _, _, _, directions = shop(s, cards, results)
        assert(directions[s.已部署格子Points[index]] == direction, "场上格 " .. index .. " 应朝" .. direction)
    end
    local s = board({}, {}, 5, maps.m12)
    checkDirection(s, 8, "下", { "褐果" }, { { name = "褐果" } })
    checkDirection(s, 8, "下", { "华法琳" }, { { name = "华法琳" } })
    checkDirection(s, 3, "右", { "灰喉" }, { { name = "灰喉" } })
    local custom = {
        近战 = { { 8, 3, 朝向 = "左" }, { 8, 1 } },
        远程 = { { 7, 2, 朝向 = "上" }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
        医疗 = { 6, 2 }, 远程备选 = maps.m11.远程备选, 召唤物 = maps.m01.召唤物,
    }
    s = board({}, { "灰喉", "灰喉" }, 5, custom)
    local _, _, _, directions = shop(s, { "灰喉" }, {
        { name = "灰喉", consume = 2, options = { "角峰", "角峰", "角峰" } }, { name = "角峰" },
    })
    assert(s.已部署格子[3].star == 2 and directions[s.已部署格子Points[3]] == "上")
    assert(directions[s.已部署格子Points[1]] == "左" and s.远程备选格子朝向 == "上")
    checkDirection(board({}, {}, 5, maps.m01), 3, "右", { "灰喉" }, { { name = "灰喉" } })
    print("OK  m12 医疗首次部署及换人朝下，近战奖励朝左，远程合成朝上，未指定默认朝右")
end

state = board(ready, { [2] = "空弦" })
state.purchases.空弦 = 3
state.waitingZoneSlots[2] = { name = "空弦", star = 1, bonds = data.operators.空弦.bonds }
state.waitingZoneSlots[2].装备 = { "维式重锤" }
state.已部署格子[7].装备 = { "天马之枪", "谢拉格不融冰" }
assert(shop(state, {}, {}) == 1, "整备区空弦应直接换下深靛")
assert(#state.已部署格子[7].装备 == 1 and state.已部署格子[7].装备[1] == "维式重锤", "保留自己的装备，不继承深靛装备")
assert(state.已部署格子[7].name == "空弦" and state.已部署格子[7].level == 3 and state.purchases.空弦 == 3)
assert(not state.waitingZoneSlots[2] and not state.waitingZone1Star.空弦 and formation(state, data).core == 4)
state = board(ready, { [4] = "空弦", [6] = "空弦" }, 6)
state.已部署格子[7] = false
state.waitingZoneSlots[6].star = 2
state.waitingZone1Star.空弦, state.waitingZone2Star.空弦 = 1, 1
assert(shop(state, {}, {}, 14) == 0 and state.已部署格子[7].star == 2, "首领回合优先从整备区部署二星")
assert(not state.waitingZone2Star.空弦 and state.waitingZone1Star.空弦 == 1 and state.waitingZoneSlots[4])
state = board(ready)
assert(shop(state, { "空弦" }, { { name = "空弦" } }) == 1 and state.已部署格子[7].name == "空弦")
state = board({ "星极", "帕拉斯", "灰喉", "承曦格雷伊", "迷迭香", "星源", "深靛", "华法琳" })
assert(shop(state, { "星极" }, {
    { name = "星极", options = { "灰喉", "空弦", "雪猎" } }, { name = "空弦" },
}) == 1 and not state.purchases.空弦 and state.已部署格子[7].name == "空弦")
state = board(ready, { [3] = "空弦" }, 6)
local failedSales, _, drags = shop(state, {}, {}, 14, true)
assert(drags == 1 and failedSales == 0 and state.waitingZone1Star.空弦 == 1 and state.已部署格子[7].name == "深靛")
assert(shop(state, {}, {}, 15) == 1 and state.已部署格子[7].name == "空弦", "增员拖动失败后仅在下一回合重试")
print("OK  普通购买、三选一、整备区一星和二星增派精准，拖动失败不反复换人")

-- 商店和奖励使用同一职业限制。只有不合适的奖励可领时，合成的精锐也不上场。
state = board({})
shop(state, { "温蒂", "蛇屠箱", "罗比菈塔", "摆渡人", "青枳" }, { { name = "蛇屠箱" }, { name = "摆渡人" } })
assert(state.已部署格子[1].prof == "TANK" and state.已部署格子[2].prof == "WARRIOR" and formation(state, data).guards == 2)
state = board({ "星极" })
shop(state, { "星极" }, {
    { name = "星极", options = { "罗比菈塔", "温蒂", "摆渡人" } }, { name = "摆渡人" },
})
assert(state.已部署格子[2].name == "摆渡人" and not state.purchases.摆渡人)
state = board({ "星极" }, { "温蒂", "温蒂" })
local chainSales, _, forcedDrags = shop(state, { "星极" }, {
    { name = "星极", options = { "温蒂", "温蒂", "温蒂" } },
    { name = "温蒂", consume = 2, options = { "青枳", "伊桑", "罗比菈塔" } }, { name = "青枳" },
})
assert(chainSales == 2 and forcedDrags == 0 and not state.已部署格子[2] and not next(state.waitingZoneSlots))
assert(not state.waitingZone2Star.温蒂 and not state.waitingZone1Star.青枳)
print("OK  近战位商店和免费三选一优先近卫、重装，强制领取的特种精锐不上场")

-- 先确认升档成功，再从原来的格位出售低本副本，购买上限不能重置。
do
    local names = { "拜松", "角峰", "灰喉", "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" }
    local s = board(names, { [2] = "灰喉", [5] = "星源" })
    s.purchases.灰喉 = 2
    local sales = shop(s, { "空弦" }, { { name = "空弦" } }, 14)
    assert(sales == 2 and s.已部署格子[3].name == "空弦" and not s.waitingZone1Star.灰喉 and not s.waitingZoneSlots[2])
    assert(s.waitingZoneSlots[5].name == "星源" and s.purchases.灰喉 == 2)
    s = board(names, { [2] = "灰喉" })
    sales = shop(s, { "空弦" }, { { name = "空弦" } }, 10, true)
    assert(sales == 0 and s.已部署格子[3].name == "灰喉" and s.waitingZone1Star.灰喉 == 1 and s.waitingZone1Star.空弦 == 1)
    s = board(names, { [2] = "褐果", [5] = "褐果" })
    s.waitingZoneSlots[5].star, s.waitingZone2Star.褐果, s.waitingZone1Star.褐果 = 2, 1, 1
    sales = shop(s, { "流明" }, { { name = "流明" } }, 15)
    assert(sales == 3 and s.已部署格子[8].name == "流明" and not next(s.waitingZoneSlots))
    assert(not s.waitingZone1Star.褐果 and not s.waitingZone2Star.褐果)
    s = board({ "星极", "角峰", "灰喉", "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" }, { [2] = "灰喉" })
    sales = shop(s, { "星极" }, {
        { name = "星极", options = { "魔王", "空弦", "远牙" } }, { name = "空弦" },
    })
    assert(sales == 2 and s.已部署格子[3].name == "空弦" and not next(s.waitingZoneSlots) and not s.purchases.空弦)
    for _, name in ipairs({ "空弦", "吉星", "星源" }) do
        local bond = name == "空弦" and "远见" or "奇迹"
        s = board({ "拜松", "角峰", name, "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" },
            { [2] = name, [5] = "渡桥", [6] = "复奏" })
        for i = 4, 7 do s.已部署格子[i].star = 2 end
        sales = shop(s, { "蕾缪安" }, { { name = "蕾缪安" } })
        assert(s.已部署格子[3].name == "蕾缪安" and formation(s, data).counts[bond] == 2)
        assert(sales == (name == "星源" and 0 or 1) and s.waitingZoneSlots[2].name == name)
    end
    print("OK  高本换人清理同名副本，保留整备特质及远见、奇迹，换人失败保留原卡及副本")
end

-- m03 第 7 回合实测曾为补坚守购买青枳替换镜匠。
setup(data, 1)
state = board({ "拜松", "镜匠", "灰喉", "卡达", "承曦格雷伊", "截云", "Miss.Christine", "褐果" },
    { "复奏", "褐果", "历阵锐枪芬", "承曦格雷伊" }, 3, maps.m03)
shop(state, { "陨星", "野鬃", "空弦", "青枳" }, { { name = "空弦" } }, 7)
assert(state.已部署格子[2].name == "镜匠" and not state.purchases.青枳 and not state.purchases.野鬃)
assert(state.已部署格子[3].name == "空弦" and formation(state, data).counts.远见 == 2)
print("OK  m03 第七回合不买青枳或野鬃，保留镜匠，空弦与整备区历阵锐枪芬凑远见")

-- m06 第 10 回合。霍尔海雅上场后奥术有四人，不能为了双坚守把五本棘刺换回低本。
do
    local s = board({ "摆渡人", "泡泡", "真理", "空弦", "承曦格雷伊", "Miss.Christine", "旅骨", "褐果" },
        { "夏栎", "凯瑟琳", "承曦格雷伊", "旅骨", "星源", "摆渡人" }, 4, maps.m06)
    s.已部署格子[2].star, s.已部署格子[8].star = 2, 2
    shop(s, { "承曦格雷伊" }, {
        { name = "承曦格雷伊", consume = 3, options = { "Mon3tr", "溯光星源", "棘刺" } }, { name = "棘刺" },
    }, 10)
    assert(s.已部署格子[1].name == "棘刺" and formation(s, data).arcane == 3 and not s.purchases.棘刺)
    local offers = { "罗比菈塔", "奥尔佳", "星源", "伊桑", "霍尔海雅" }
    setup(data, nil, "m06")
    local agility = pick(s, offers)
    assert(agility.card.name == "奥尔佳" and agility.格子Index == 2, "补识别出灵巧时保留棘刺，换另一前排")
    -- 再按原日志未开放灵巧的状态，复现霍尔海雅上场后遇到涤火杰西卡。
    setup(data, 1)
    shop(s, offers, { { name = "霍尔海雅" }, { name = "星源" } }, 10)
    local team = formation(s, data)
    assert(s.已部署格子[7].name == "霍尔海雅" and team.counts.奥术 == 4 and team.arcane == 3 and team.guards == 1)
    local sold, _, drags = shop(s, { "莎草", "玛恩纳", "森蚺", "乌啾", "涤火杰西卡" }, {}, 10)
    assert(sold == 0 and drags == 0 and s.已部署格子[1].name == "棘刺")
    for _, name in ipairs({ "角峰", "蛇屠箱", "车尔尼", "涤火杰西卡" }) do
        assert(not pick(s, { name }) and not pick(s, { name }, true), "不为双坚守降本换上" .. name)
    end
    for _, name in ipairs({ "塞雷娅", "机械师" }) do
        assert(pick(s, { name }).格子Index == 1, "同本或更高本仍可补坚守：" .. name)
    end
    assert(not pick(board({ "赫拉格", "泡泡" }), { "车尔尼" }), "四本前排也不为坚守降本")
    assert(pick(board({ "斯卡蒂", "泡泡" }), { "角峰" }).格子Index == 1, "低本过渡位仍可优先凑双坚守")
    print("OK  m06 第十回合棘刺补三人奥术，四人奥术后不为双坚守降本")
end

-- m12 第 8 回合原始实测卡序，当时按基础盟约规划。
state = board({ "蛇屠箱", "摆渡人", "灰喉", "蓝毒", "旅骨", "承曦格雷伊", "卡达", "莎草" }, { "摆渡人" }, 4, maps.m12)
local sales = shop(state, { "归溟幽灵鲨", "空弦", "伊桑", "涤火杰西卡", "锡人" }, {
    { name = "空弦" },
}, 8)
assert(not state.purchases.伊桑 and state.已部署格子[2].name == "摆渡人" and state.已部署格子[3].name == "空弦")
after = formation(state, data)
assert(sales == 1 and after.core == 3 and after.subCore == 0 and after.arcane == 1 and after.guards == 2 and after.counts.远见 == 1 and not after.counts.伊比利亚)
assert(state.waitingZoneSlots[1].name == "摆渡人" and not state.waitingZoneSlots[2] and not state.waitingZone1Star.空弦)
assert(not pick(state, { "灰喉" }), "不应再买回灰喉")
setup(data, 5)
print("OK  m12 第八回合跳过伊桑保留双坚守，空弦仍可替换灰喉")

state = board({ "星极", "角峰", "灰喉", "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" }, { "渡桥" })
assert(not pick(state, { "蓝毒" }), "不为同阵营升档购买蓝毒替换深靛")
sales = shop(state, { "星极" }, {
    { name = "星极", options = { "空弦", "灰喉", "雪猎" } }, { name = "空弦" },
})
assert(sales == 1 and state.已部署格子[3].name == "空弦" and not state.purchases.空弦)
assert(formation(state, data).counts.远见 == 2, "三选一空弦上场后和整备区渡桥一起激活远见")
state = board({ [3] = "灰喉", [4] = "雪猎", [5] = "承曦格雷伊" })
assert(pick(state, { "空弦" }).格子Index == 3, "助力没齐时优先升级已有精准")
state.已部署格子[3].star = 2
assert(pick(state, { "空弦" }).格子Index == 4, "雪猎的谢拉格不再算作第二个目标盟约")
state.已部署格子[4] = card("迷迭香")
assert(pick(state, { "空弦" }).action == "waitingZone", "常规升档保留精锐和多盟约干员")
state.已部署格子[5] = false
assert(pick(state, { "空弦" }).格子Index == 5, "不足三人时优先补精准")
print("OK  精准升档、三选一换人、精锐和多盟约保护")

state = board({}, {}, 5)
for i = 1, 10 do state.waitingZoneSlots[i] = { unknown = true } end
shop(state, { "灰喉" }, {}, 14)
assert(not next(state.purchases) and state.refreshCount == 0 and state.level == 5)
state = board({}, {}, 6)
shop(state, { "折光", "灰喉" }, { { name = "折光", full = true } }, 15)
assert(not next(state.purchases) and state.refreshCount == 0 and not next(state.waitingZoneSlots))
state = board({ "星极", [3] = "灰喉" }, { "灰喉" })
shop(state, { "星极" }, {
    { name = "星极", options = { "无法购买", "灰喉", "灰喉" } }, { name = "灰喉", full = true },
})
assert(state.已部署格子[1].star == 2 and state.已部署格子[3].star == 1 and state.waitingZone1Star.灰喉 == 1)
assert(state.refreshCount == 0, "三选一满员后不能刷新或把未领取的奖励记为合成")
for _, text in ipairs({ "无法购买", "信无法购买", "" }) do
    function ocro() return text end
    assert(not analyze(data, 1, {}, true).buyable, "提示文字或空名称不应被当作干员名")
end
print("OK  m05 首领回合满员跳过商店、满员提示中断购买和刷新")

state = board({})
shop(state, { "灰喉", "折光", "截云" }, { { name = "折光" }, { name = "截云" }, { name = "灰喉" } })
assert(formation(state, data).core == 3 and state.purchases.灰喉 == 1)
shop(state, { "灰喉" }, { { name = "灰喉" } })
assert(state.waitingZone1Star.灰喉 == 1 and state.purchases.灰喉 == 2)
-- 合成后同一槽仍显示金色且同名，凭被消耗的同名副本确认，奖励免费。
shop(state, { "灰喉" }, { { name = "灰喉", consume = 1, options = { "灰喉", "角峰", "夏栎" } }, { name = "角峰" } })
assert(state.purchases.灰喉 == 3 and not state.purchases.角峰 and state.已部署格子[1].name == "角峰")
assert(state.已部署格子[5].star == 2 and not state.waitingZone1Star.灰喉)
state.已部署格子[5] = false
shop(state, { "灰喉" }, {})
assert(state.purchases.灰喉 == 3, "卖出后不能重置购买次数")
state = board({})
shop(state, { "折光", "灰喉" }, { { name = "折光", fail = true }, { name = "灰喉" } })
assert(not state.purchases.折光 and state.purchases.灰喉 == 1)
state = board({ "星极" })
shop(state, { "星极" }, { { name = "星极", fail = true } })
assert(not state.purchases.星极 and state.已部署格子[1].star == 1, "合成购买失败不能扣次数")
shop(state, { "星极" }, { { name = "星极", options = { "星源", "星源", "星源" } }, { name = "星源", missing = true } })
assert(state.已部署格子[1].star == 2 and not state.waitingZone1Star.星源, "未落位的三选一不能记入合成")
print("OK  独立模拟连续选人、购买失败、合成、三选一与整局限购")

for _, round in ipairs({ 14, 15 }) do
    state = board({ "拜松", "角峰", "灰喉", "折光", "星源", "深靛", "蓝毒", "褐果" })
    state.已部署格子[5].star = 2
    state.已部署格子[6].star, state.已部署格子[7].star = 2, 2
    state.已部署格子[5].装备 = { "莱塔尼亚小鼓" }
    local sold = shop(state, { "截云" }, { { name = "截云" } }, round)
    assert(state.waitingZoneSlots[1].装备[1] == "莱塔尼亚小鼓" and not state.已部署格子[5].装备)
    assert(sold == 0 and state.已部署格子[5].name == "截云" and state.bossRound)
    assert(state.waitingZoneSlots[1].name == "星源" and state.waitingZone2Star.星源 == 1)
    sold = shop(state, { "流明" }, { { name = "流明", summon = 1 } }, round)
    assert(sold == 1 and not state.waitingZoneSlots[2] and state.已部署格子[8].name == "流明")
    assert(state.召唤物格子[1].已占用 and not state.召唤物格子[2].已占用 and state.waitingZoneSlots[1].name == "星源")
end
state = board({})
for i, name in ipairs({ "折光", "截云", "灰喉" }) do
    local sales, attempts = shop(state, { name }, { { name = name, summon = i } }, 12 + i)
    assert(sales == 1 and attempts == (i < 3 and 1 or 0), "召唤物满员后不能顶替旧召唤物")
    assert(formation(state, data).core == i and not next(state.waitingZone1Star))
end
assert(state.waitingZoneSlots[1].unknown and #state.已部署格子 == 8 and state.rank == 3)
print("OK  独立模拟保留换下的精锐，召唤物售出一次后按格部署，跨回合不顶替")

state = board({ "星极", "角峰", "灰喉", "截云", "雪猎", "夏栎", "陨星", "褐果" })
state.purchases.艾雅法拉 = 3
local sold = shop(state, { "星极" }, {
    { name = "星极", options = { "灰喉", "艾雅法拉", "杰克" } }, { name = "艾雅法拉" },
})
assert(sold == 0 and state.waitingZone1Star.夏栎 == 1 and state.已部署格子[6].name == "艾雅法拉")
assert(state.purchases.艾雅法拉 == 3, "免费换人不计入四本限购")
print("OK  独立模拟三选一换下夏栎并保留")

state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦", "卡达", "深靛", "褐果" })
shop(state, { "灵知" }, {})
shop(state, { "灵知", "圣聆初雪" }, { { name = "圣聆初雪" } })
assert(not state.purchases.灵知 and not state.锁定阵营 and formation(state, data).arcane == 2 and not state.锁定副核心)
assert(state.已部署格子[7].name == "圣聆初雪", "有阵营标签的干员仍可因奥术上场")
print("OK  不为第三名谢拉格购买灵知，圣聆初雪仍可激活奥术")

state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦", "深靛", "蓝毒", "褐果" })
for _ = 1, 2 do shop(state, { "星源" }, { { name = "星源" } }) end
assert(state.waitingZone1Star.星源 == 2 and state.waitingZoneSlots[1].name == "星源" and state.waitingZoneSlots[2].name == "星源")
assert(formation(state, data).counts.奇迹 == 1 and formation(state, data).assist == 0, "同名星源不重复计盟约")
shop(state, { "星源" }, {
    { name = "星源", consume = 2, options = { "星源", "星源", "星源" } }, { name = "星源" },
})
assert(state.purchases.星源 == 3 and state.waitingZone2Star.星源 == 1 and not state.waitingZone1Star.星源)
assert(state.waitingZoneSlots[1].star == 2 and not state.waitingZoneSlots[2] and not pick(state, { "星源" }))
state = board(team)
assert(pick(state, { "星源" }).action == "waitingZone" and not pick(state, { "星源" }, false, 10))
print("OK  复数星源跨区保留、整备区合成精锐与免费奖励、同名限购和周转容量")

-- m05 场上第三格与整备区两格同时有夏栎。用空位数字 0 和 3 的采样笔画模拟出售前后。
local function replaySale(failure)
    local s = board({ [3] = "夏栎", [4] = "灰喉" }, { [2] = "夏栎", [3] = "星源", [8] = "夏栎" }, 6)
    s.waitingZoneSlots[8].star = 2
    s.waitingZone1Star.夏栎, s.waitingZone2Star.夏栎, s.purchases.夏栎 = 1, 1, 3
    local occupied, sold = {}, {}
    for i = 1, 10 do
        occupied[i] = true
        s.waitingZoneSlots[i] = s.waitingZoneSlots[i] or { unknown = true }
    end
    mockBench(1920, false, function(i) return occupied[i] end)
    local benchColor = getColor
    local zero = "000011110000000110001100001000000110001000000010010000000010001000000010001000000110000111111100000000100000000000000000000000000000"
    local three = "000000000000000000000000000100001100001000000110000000000010010000100010001001100010001111110110000000011000000000000000000000000000"
    point.卫戍协议剩余可放置角色识别范围 = { 1881, 568, 1902, 599 }
    function getColor(x, y)
        if x < 1881 then return benchColor(x, y) end
        local index = (x - 1881) / 2 * 12 + (y - 575) / 2 + 1
        local mask = sold[3] and not failure and three or zero
        if sold[3] and failure == "blank" then return "000000" end
        return mask:sub(index, index) == "1" and "FFFFFF" or "151515"
    end
    function swipe_slow(origin, target)
        assert(s.round == 12 and target == point.卫戍协议右下角, "夏栎不应当作召唤物部署")
        local slot = ({ [1261] = 2, [553] = 8, [1120] = 3 })[origin[1]]
        assert(slot and not sold[slot] and origin[2] == (slot == 3 and 444 or 719), "拖动位置错误或重复售卖")
        sold[slot] = true
        if slot ~= 3 and not failure then occupied[slot] = nil end
    end
    function findOne(key) if key == "卫戍协议刷新按钮灰" then return true end end
    function findOneStr() end
    function appear(key) return key == "卫戍协议战斗准备就绪" end
    function tap(pos) assert(pos == "卫戍协议刷新按钮") end
    for _, round in ipairs({ 11, 12, 12, 13 }) do autochess.商店购买(s, data, round) end
    assert(sold[2] and sold[8] and sold[3] and s.purchases.夏栎 == 3)
    assert(s.waitingZoneSlots[3].name == "星源" and s.waitingZoneSlots[1].unknown and s.已部署格子[4].name == "灰喉")
    if failure then
        assert(s.已部署格子[3].name == "夏栎" and s.waitingZone1Star.夏栎 == 1 and s.waitingZone2Star.夏栎 == 1)
    else
        assert(not s.已部署格子[3] and not s.waitingZoneSlots[2] and not s.waitingZoneSlots[8])
        assert(not s.waitingZone1Star.夏栎 and not s.waitingZone2Star.夏栎 and s.refreshCount > 0)
    end
end
replaySale(false)
replaySale("unchanged")
replaySale("blank")
state = board({ "星极" }, {}, 6)
shop(state, { "夏栎" }, {}, 12)
assert(not pick(state, { "夏栎" }, true) and not state.purchases.夏栎)
sold = shop(state, { "星极" }, {
    { name = "星极", options = { "夏栎", "夏栎", "夏栎" } }, { name = "夏栎" },
}, 12)
assert(sold == 1 and not state.waitingZone1Star.夏栎 and not next(state.waitingZoneSlots))
print("OK  第十二回合满员先卖夏栎、场上和整备区各售一次、失败留登记、后续禁购和三选一处理")

-- 验证分配顺序、实际装备归属和失败后的处理，与商店流程一起回放。
do
    local counts = { 生存 = 0, 输出 = 0, 医疗 = 0, 一次性 = 0 }
    for name, item in pairs(data.items) do
        local kind = assert(itemKinds[name], name)
        counts[kind] = counts[kind] + 1
        assert((kind == "一次性") == (item.desc:find("销毁") ~= nil), name)
    end
    assert(counts.生存 == 18 and counts.输出 == 34 and counts.医疗 == 2 and counts.一次性 == 16)
    for _, round in ipairs({ 7, 14, 15 }) do
        local s = board({ "幽灵鲨", "慕斯", "卡达", "折光", "复奏", [8] = "褐果" }, {}, 6, maps.m03)
        s.已部署格子[1].装备 = { "维式重锤", "坚守盾牌" }
        local items = {
            { name = "天马之枪", index = 4 }, { name = "莱塔尼亚小鼓", index = 4 },
            { name = "坚守盾牌", index = 2 }, { name = "护盾无人机", index = 8, retry = true },
            { name = "盟约之币", index = 4 },
        }
        shop(s, {}, {}, round, nil, items)
        assert(not next(items) and #s.已部署格子[4].装备 == 2 and #s.已部署格子[1].装备 == 2)
        assert(s.已部署格子[2].装备[1] == "坚守盾牌" and s.已部署格子[8].装备[1] == "护盾无人机")
        items = { { name = "谢拉格不融冰", index = 5 }, { name = "盟约之币", index = 5 }, { name = "未知" }, { name = "信标" } }
        shop(s, {}, {}, round, nil, items)
        assert(#s.已部署格子[5].装备 == 1 and items[3] and items[4] and not items[1] and not items[2])
    end
    local s = board({ "幽灵鲨" }, {}, 6)
    s.已部署格子[1].装备 = { "坚守盾牌", "维式重锤" }
    local items = { { name = "盟约之币", index = 3 }, { name = "聚合急救箱", index = 8 } }
    shop(s, { "灰喉", "褐果" }, {
        { name = "灰喉" },
        { name = "褐果", equipped = function() return not items[1] and items[2] end, newItem = { name = "维式重锤", index = 3 } },
    }, 7, nil, items)
    assert(not next(items) and s.已部署格子[8].装备[1] == "聚合急救箱" and #s.已部署格子[3].装备 == 1)
    local bad = { name = "谢拉格不融冰", index = 3, failed = true }
    local full = { name = "精准狙击镜", index = 3, full = true }
    shop(s, { "角峰" }, { { name = "角峰" } }, 9, nil, { bad, full })
    assert(bad.tried and full.tried and bad.reads == 1 and full.reads == 1)
    assert(#s.已部署格子[3].装备 == 1 and s.已部署格子[3].装备已满 and s.已部署格子[2].name == "角峰")
    s = board({ "星极" }, {}, 6, maps.m11)
    s.已部署格子[1].装备 = { "维式重锤", "坚守盾牌" }
    items = { { name = "坚守盾牌", index = 1 } }
    shop(s, { "星极" }, { { name = "星极", options = { "灰喉", "灰喉", "灰喉" } }, { name = "灰喉" } }, 8, nil, items)
    assert(s.已部署格子[1].star == 2 and #s.已部署格子[1].装备 == 1 and not next(items))
    items = { { name = "人事部文档", index = 3 }, { name = "博士投影", index = 3 } }
    shop(s, {}, {}, 9, nil, items)
    assert(not next(items) and #s.已部署格子 == 9 and s.已部署格子Points[9] == s.远程备选格子Point)
    assert(s.已部署格子朝向[9] == "上" and s.已部署格子Kinds[9] == "远程格子")
    shop(s, {}, {}, 10)
    assert(s.已部署格子[3].star == 2 and not s.已部署格子[3].装备)
    s = board({ "幽灵鲨", [3] = "灰喉" }, {}, 6)
    items = {
        { name = "简易通讯机", index = 3, bench = "星源" },
        { name = "一次性促销券", index = 3, freeSlot = 6, reward = { name = "维式重锤", index = 3 } },
    }
    shop(s, {}, {}, 14, nil, items)
    assert(not next(items) and not next(s.purchases) and s.waitingZoneSlots[1].name == "星源")
    assert(s.waitingZone1Star.星源 == 1 and s.已部署格子[3].装备[1] == "维式重锤")
    s = board({ "拜松", "角峰", "灰喉", "雪猎", "承曦格雷伊", "卡达", "深靛", "褐果" }, { "灰喉" }, 6)
    s.已部署格子[3].装备 = { "维式重锤" }
    items = { { name = "紧急调度券", index = 4, bench = "星源", freeSlot = 2 } }
    local function refillChecked()
        return s.waitingZoneSlots[1].name == "星源" and s.已部署格子[3].star == 2
    end
    shop(s, { [2] = "空弦" }, { { name = "空弦", equipped = refillChecked } }, 8, nil, items)
    assert(refillChecked() and s.waitingZone1Star.星源 == 1 and not s.waitingZone1Star.灰喉)
    assert(not s.已部署格子[3].装备 and not next(s.purchases) and s.已部署格子[4].name == "空弦")
    print("OK  进阶调度券触发灰喉合成，星源回填同一格，单张免费奖励空弦换雪猎后不误卖星源")
    print("OK  增员道具按首领偏移读取新整备格，促销券领取后重扫配发，均不记购买次数")
    print("OK  70 件装备分类、五格首领偏移、按职业分配、每次购买前重扫、一次性与两件上限、满装取消、合成和九人位")
end
