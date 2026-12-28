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
local setup, readLevel, analyze, plan, formation = assert(loadstring(source .. [[
return loadIndependentRules, readRegulation, analyzeCard, independentPlan, formation
]], "@autochess.lua"))()
local data = shopData
local function card(name, star)
    function ocro() return name end
    local op = analyze(data, 1, {}, true)
    assert(op.name == name and op.level, name)
    op.star = star or 1
    return op
end
local function board(names, bench, level)
    local state = {
        mode = "独立模拟", level = level or 5, purchases = {}, refreshCount = 0,
        已部署格子 = {}, 已部署格子Kinds = {}, 已部署格子Points = {},
        waitingZoneSlots = {}, waitingZone1Star = {}, waitingZone2Star = {},
    }
    for i = 1, 8 do
        state.已部署格子Kinds[i] = i <= 2 and "近战格子" or i == 8 and "医疗格子" or "远程格子"
        state.已部署格子[i] = names[i] and card(names[i]) or false
        state.已部署格子Points[i] = { i, 1 }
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
assert(pick(state, { "霜叶", "青枳" }).card.name == "青枳", "低规程禁用灵巧")
assert(not data.activeBonds.奇迹 and data.activeBonds.远见 == 2)
function ocrex() return { { text = "规程等级 5" }, { text = "AC-SP-1" } } end
assert(not readLevel())
setup(data, readLevel())
assert(not data.activeBonds.灵巧 and not data.activeBonds.奇迹, "规程不确定时按基础盟约规划")
function ocrex() return { { text = "AC-SP-5" } } end
setup(data, readLevel())
assert(pick(state, { "青枳", "霜叶" }).格子Index == 2)
assert(pick(state, { "青枳", "霜叶" }).card.name == "霜叶", "激活灵巧比第二名坚守优先")
state.已部署格子[2] = card("霜叶")
assert(not pick(state, { "青枳" }), "不能拆掉灵巧补坚守")
state.已部署格子[3] = card("灰喉")
for _, name in ipairs({ "温蒂", "青枳", "罗比菈塔" }) do
    assert(pick(state, { name }).格子Index == 2, "坚守应部署在近战格")
end
local team = { "拜松", "角峰", "灰喉", "雪猎", "空弦", "卡达", "星源", "褐果" }
state = board(team)
state.已部署格子[3].star = 2
local choice = pick(state, { "霍尔海雅" })
assert(choice.reason == "激活副盟约" and choice.格子Index ~= 3, "激活奥术时优先保留精锐")
assert(formation(state, data, choice.格子Index, choice.card).core == 3)
state = board({ "拜松", "角峰", "灰喉", "雪猎", "深靛", "蓝毒", "引星棘刺", "褐果" })
choice = pick(state, { "迷迭香" })
assert(not choice or formation(state, data, choice.格子Index, choice.card).secondary == 1, "不能拆掉伊比利亚")
state = board({ "拜松", "角峰", "灰喉", "雪猎", "空弦" })
choice = pick(state, { "截云" })
assert(not choice or formation(state, data, choice.格子Index, choice.card).core == 3, "有空位也不铺第四名精准")
assert(pick(state, { "灰喉" }).action == "waitingZone", "同名精准留待合成")
state = board({ [3] = "灰喉", [4] = "折光" })
assert(pick(state, { "灰喉", "青枳", "截云" }).card.name == "截云", "优先三名不同精准")
state = board({ [3] = "深靛", [4] = "蓝毒", [8] = "褐果" }, {}, 3)
assert(not pick(state, { "流明" }))
state.level = 4
assert(pick(state, { "华法琳", "夜莺", "流明" }).card.name == "流明", "四本医疗配合阵营")
state = board({ [3] = "承曦格雷伊", [8] = "褐果" }, {}, 4)
assert(pick(state, { "夜莺", "华法琳" }).card.name == "华法琳")
state.已部署格子[8] = card("华法琳")
choice = pick(state, { "流明", "纯烬艾雅法拉" })
assert(choice.action == "waitingZone" and choice.reason == "远见", "保住医疗激活的灵巧")
print("OK  独立模拟规程、精准、副盟约、坚守和医疗")

state = board(team, { [2] = "空弦", [7] = "星源" })
state.waitingZoneSlots[4] = { unknown = true }
local counts = formation(state, data).counts
assert(counts.远见 == 1 and counts.奇迹 == 1 and counts.精准 == 3)
assert(pick(state, { "渡桥" }).reason == "远见")
assert(pick(state, { "吉星" }).reason == "奇迹")
state.waitingZoneSlots[3], state.waitingZoneSlots[5] = card("渡桥"), card("吉星")
assert(not pick(state, { "寒檀", "星极" }), "各两名后无需再买")
assert(not pick(state, { "夏栎" }, false, 8), "保留两格周转")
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
assert(not pick(state, { "灰喉" }) and pick(state, { "灰喉" }, true))
assert(pick(state, { "迷迭香" }), "五本不受三张限制")
print("OK  独立模拟整备特质、跨区去重、容量和购买上限")

-- 模拟商店和格位探针。点击结果由回放指定，不用规划器自己推导成功与否。
point = { 卫戍协议右下角 = {} }
for i = 1, 5 do
    point["卫戍协议商店卡位列表" .. i] = { i, 0 }
    point["卫戍协议商店徽章列表" .. i] = { 10 + i, 0 }
end
local function shop(s, cards, results, round)
    local occupied, taps, sales, from = {}, 0, 0, nil
    for slot in pairs(s.waitingZoneSlots) do occupied[slot] = true end
    function findOne(key)
        if key == "卫戍协议刷新按钮灰" then return true end
        local slot = assert(key:match("待部署区存在干员列表(%d+)$"))
        return occupied[tonumber(slot)]
    end
    function findOneStr(key)
        local x = tonumber(key:match("^%d+"))
        if key:find("7C5201") and cards[x - 10] then return true end
        if key:find("|25|59F4CA") and results[1].options == cards and not results[1].consume then
            return cards[x - 4] and true or nil
        end
    end
    function ocro(key) return cards[tonumber(key:match("(%d+)$"))] end
    function appear() return true end
    function deploy0() end
    function tap(pos)
        if type(pos) ~= "table" then return end
        taps = taps + 1
        local result = assert(results[math.ceil(taps / 2)], "重复购买或购买了不需要的棋子")
        local slot = pos[1] - 116
        assert(cards[slot] == result.name, "选卡错误，期望 " .. result.name .. "，实际 " .. tostring(cards[slot]))
        if taps % 2 == 1 or result.fail then return end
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
        assert(from and occupied[from])
        if target == point.卫戍协议右下角 then
            sales = sales + 1
            if not results[taps / 2].summon then occupied[from] = nil end
        elseif not s.已部署格子[target[1]] then
            occupied[from] = nil
        end
    end
    autochess.商店购买(s, data, round or 10)
    assert(taps == 2 * #results, "漏买或漏选")
    return sales
end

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
    state = board({ "拜松", "角峰", "灰喉", "折光", "夏栎", "深靛", "蓝毒", "褐果" })
    state.已部署格子[5].star = 2
    state.已部署格子[6].star, state.已部署格子[7].star = 2, 2
    local sold = shop(state, { "截云" }, { { name = "截云" } }, round)
    assert(sold == 0 and state.已部署格子[5].name == "截云" and state.bossRound)
    assert(state.waitingZoneSlots[1].name == "夏栎" and state.waitingZone2Star.夏栎 == 1)
    sold = shop(state, { "流明" }, { { name = "流明", summon = true } }, round)
    assert(sold == 1 and state.waitingZoneSlots[2].unknown and state.已部署格子[8].name == "流明")
end
print("OK  独立模拟首领回合保留换下的精锐、召唤物只尝试售出一次")

state = board({ "星极", "角峰", "灰喉", "截云", "雪猎", "夏栎", "陨星", "褐果" })
state.purchases.艾雅法拉 = 3
local sold = shop(state, { "星极" }, {
    { name = "星极", options = { "灰喉", "艾雅法拉", "杰克" } }, { name = "艾雅法拉" },
})
assert(sold == 0 and state.waitingZone1Star.夏栎 == 1 and state.已部署格子[6].name == "艾雅法拉")
assert(state.purchases.艾雅法拉 == 3, "免费换人不计入四本限购")
print("OK  独立模拟三选一换下夏栎并保留")
