-- 在仓库根目录运行。LuaJIT 支持脚本中的中文标识符。
-- uv run --no-project --with lupa==2.8 -- python -c "from lupa.luajit21 import LuaRuntime; LuaRuntime().execute('dofile([[docs/autochess/replay_shop.lua]])')"
local mockBench = dofile("docs/autochess/replay_bench.lua")

local function replay(round, width, mode)
    function scale(value) return math.floor(value * width / 1920 + .5) end
    dofile("autochess.lua")
    local boss = round == 9
    local star2 = mode == "star2" or mode == "missingStar2"
    local merging = mode == "choice" or mode == "missing" or mode == "failedMerge" or star2
    local card = merging and "合成" or "新卡"
    local taps, placements, sales = 0, 0, 0
    local summon = mode == "summon" or mode == "released" or mode == "lateSale" or mode == "summonTimeout"
    local summonAttempts = 0
    local nextSlot = mode == "summon" and 3 or 2
    local occupied = {}
    local swap = mode == "swap" or mode == "untracked"
    local selecting, sold = false, false
    local state = {
        level = 5, refreshCount = 0, waitingZoneSlots = {}, waitingZone1Star = {}, waitingZone2Star = {},
        已部署格子 = { false, false }, 已部署格子Kinds = { "远程格子", "远程格子" },
        已部署格子Points = { { scale(1203), scale(445) }, { scale(1215), scale(547) } },
        召唤物格子 = {
            { point = { scale(1492), scale(658) }, 朝向 = "右" },
            { point = { scale(1360), scale(658) }, 朝向 = "右" },
        },
    }
    if star2 then
        state.waitingZone1Star[card] = 2
        state.waitingZoneSlots[2] = { name = card, star = 1 }
        state.waitingZoneSlots[3] = { name = card, star = 1 }
    elseif merging then
        for i = 1, 2 do state.已部署格子[i] = { name = card, star = 1, core = true } end
    elseif mode == "swap" then
        for i = 1, 2 do state.已部署格子[i] = { name = "替补", star = 1 } end
    end
    local data = { operators = {} }
    for _, name in ipairs({ "合成", "新卡", "奖励" }) do
        data.operators[name] = { prof = "SNIPER", level = 4, bonds = { ["精准"] = true } }
    end

    log = setmetatable({ debug = function() end }, { __call = function() end })
    function ssleep() end
    function ocro() return taps < 2 and card or "奖励" end
    function tap(pos)
        if type(pos) ~= "table" then return end
        taps = taps + 1
        if summon and taps == 2 then occupied[card == "新卡" and 2 or nextSlot] = true end
    end
    point = { 卫戍协议商店卡位列表1 = { scale(1405), scale(965) }, 卫戍协议商店徽章列表1 = { scale(1523), scale(782) },
        卫戍协议右下角 = { scale(1808), scale(999) } }
    function findOneStr(probe)
        if (taps < 2 or mode == "failedMerge") and probe:find("7C5201") then return true end
    end
    function findOne(key)
        if key == "卫戍协议刷新按钮灰" then return true end
        if key == "卫戍协议选择朝向" then return selecting or nil end
        if key == "卫戍协议战斗准备就绪" then
            if mode == "lateSale" and sales == 1 then occupied[2] = nil end
            if mode == "summonTimeout" and summonAttempts > 0 then return end
            return mode ~= "noShop" and not selecting or nil
        end
    end
    -- 第 1、3 格已占用时，新卡应填补第 2 格。
    mockBench(width, boss, function(slot)
        if slot == 1 then return true end
        if summon then return occupied[slot] end
        if slot == 3 and (not star2 or taps < 2) then return true end
        if slot == 2 and mode == "missingStar2" then
            if taps < 2 then return true end
            return
        end
        if slot == 2 and mode ~= "missing" and (star2 or taps >= (merging and 4 or 2)) then
            if placements == 0 or mode == "blocked" or mode == "noShop" or (swap and not sold) then return true end
        end
    end)
    function appear(key) return findOne(key) end
    function swipe_slow(origin, tile)
        assert(origin, "拖动起点为空")
        local followup = summon and card == "奖励"
        local x = (followup and nextSlot == 3 and 1143 or 1261) + (boss and 60 or 0)
        assert(math.abs(origin[1] - scale(x)) <= 1 and origin[2] == scale(719), "拖错待部署格")
        if tile == point.卫戍协议右下角 then
            assert((swap or summon) and placements == 1 and not selecting and sales == 0, "误卖或重复出售")
            sales = sales + 1
            sold = not summon
        elseif summon and sales == 1 and not followup then
            summonAttempts = summonAttempts + 1
            assert(tile == state.召唤物格子[summonAttempts].point, "首领偏移只能用于起点，不能移动召唤物目标")
            -- 第一格不允许部署。第二格分别回放仍被拒绝和无需选择朝向即可落地。
            if mode == "released" and summonAttempts == 2 then occupied[2] = nil end
        else
            placements = placements + 1
            assert(placements == (followup and 2 or 1), "把刚换下的棋子换回场上")
            selecting = mode ~= "blocked"
            assert(tile == state.已部署格子Points[(mode == "choice" or followup) and 2 or 1], "部署格错误")
        end
    end
    function deploy0(_, direction)
        assert(selecting and direction == "右")
        selecting = false
        -- 第一张上场后第 2 格留下召唤物，第二张上场后原格清空。
        if summon and placements == 2 then occupied[nextSlot] = nil end
    end
    autochess.商店购买(state, data, round)
    if mode == "lateSale" or mode == "summonTimeout" then
        assert(sales == 1 and placements == 1 and state.已部署格子[1].name == card)
        assert(not state.召唤物格子[1].已占用 and not state.召唤物格子[2].已占用)
        if mode == "lateSale" then
            assert(summonAttempts == 0 and not state.waitingZoneSlots[2], "原格已清空仍在拖动")
        else
            assert(summonAttempts == 1 and state.waitingZoneSlots[2].unknown, "未返回整备界面就试了第二格")
        end
    elseif mode == "failedMerge" then
        assert(taps == 2 and state.已部署格子[1].star == 1 and state.已部署格子[2].star == 1, "原卡未消失，不能算合成")
    elseif mode == "missingStar2" then
        assert(placements == 0 and not state.已部署格子[1], "二星登记格已空，不能拖动其他干员")
    elseif mode == "missing" then
        assert(placements == 0 and not state.已部署格子[2], "未找到新卡时应跳过拖动")
    elseif mode == "blocked" or mode == "noShop" then
        assert(placements == 1 and sales == 0 and not state.已部署格子[1] and state.waitingZoneSlots[2].name == card)
    else
        assert(placements == 1 and not selecting, "未完成部署")
        if summon then
            assert(sales == 1 and summonAttempts == 2 and not state.召唤物格子[1].已占用)
            if mode == "released" then
                assert(not state.waitingZoneSlots[2] and state.召唤物格子[2].已占用)
            else
                assert(state.waitingZoneSlots[2].unknown and not state.召唤物格子[2].已占用)
            end
            assert(not next(state.waitingZone1Star), "把不可出售的召唤物计入合成")
        else
            assert(not state.waitingZoneSlots[2] and (not swap or sold), "换下的棋子未售出")
        end
        local placed = state.已部署格子[mode == "choice" and 2 or 1]
        assert(placed.name == (mode == "choice" and "奖励" or card))
        assert(placed.star == (mode == "star2" and 2 or 1))
        if summon then
            taps, card = 0, "奖励"
            autochess.商店购买(state, data, round)
            assert(placements == 2 and sales == 1 and state.已部署格子[2].name == card)
            assert((state.waitingZoneSlots[2] ~= nil) == (mode == "summon"))
        end
    end
end

for _, width in ipairs({ 1920, 1280 }) do
    for _, mode in ipairs({ "buy", "choice", "missing", "swap", "untracked", "summon", "released",
        "lateSale", "summonTimeout", "star2", "missingStar2", "failedMerge", "blocked", "noShop" }) do
        replay(8, width, mode)
        replay(9, width, mode)
    end
    print("OK  " .. width .. "px 极速模拟商店部署")
end
