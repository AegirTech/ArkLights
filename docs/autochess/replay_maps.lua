-- 回放主循环，首回合准备后才允许判图，后续回合须保留已部署棋子。
local function read(path)
    local file = assert(io.open(path, "r"))
    local source = file:read("*a")
    file:close()
    return source
end
local source = read("autochess.lua")
local pointSource = read("point.lua")
point = {}
for key, samples in pointSource:gmatch('(卫戍协议独立地图m%d+)%s*=%s*"([^"]+)"') do
    point[key] = samples
end

-- 本赛季第 4～9 列、第 1～4 行。R 为可拦截的道路或加速格，+ 包含 m03 (4,3) 的远程射击台。
local terrain = {
    m01 = { "RRRRR-", "R-++R-", "R--+R-", "R---RR" },
    m02 = { "RRRRR-", "++RRR-", "++R---", "RRR--R" },
    m03 = { "-+RRR-", "--R---", "+RR++-", "RRRRRR" },
    m04 = { "------", "RR+RR-", "RR+RR-", "R---RR" },
    m05 = { "+RRR--", "+R+R--", "+R-R--", "RR-RRR" },
    m06 = { "--++R-", "-++++-", "+++++-", "RRRRRR" },
    m09 = { "RRRRR-", "+R++--", "-R++--", "RR-+RR" },
    m10 = { "RRRRR-", "R+RRR-", "R+R+R-", "RRR+-R" },
    m11 = { "++RRR-", "RRR++-", "+-RRR-", "RRR+--" },
    m12 = { "+RRR--", "RR-RR-", "RR-+--", "+RRRRR" },
}

function scale(value) return value end
local plans, grid, identify, speed, scan, scanItems = assert(loadstring(source .. [[
return 独立模拟部署方案, map2, 识别独立地图, 极速模拟部署方案, 整备区快照, 装备区快照
]], "@autochess.lua"))()
log = setmetatable({ debug = function() end }, { __call = function() end })
function readFile(name)
    if name == "autochess_strategy_data.json" then return strategyData end
    if name == "autochess_data.json" then return { season = strategyData.season } end
    return {}
end
function JsonDecode(data) return data end
function ssleep() end
function disappear() end
function appear() return true end
function find_color() end
function wait(fn)
    for _ = 1, 3 do
        local result = fn()
        if result then return result end
    end
end

local directions = { 上 = { 0, -1 }, 下 = { 0, 1 }, 左 = { -1, 0 }, 右 = { 1, 0 } }

-- 将相对位置投影到医疗朝向，按向前两格、左右各一格估算覆盖。
local function inRange(medic, xy)
    local x, y = xy[1] - medic[1], xy[2] - medic[2]
    local dx, dy = unpack(directions[medic.朝向 or "右"])
    local forward, side = x * dx + y * dy, x * dy - y * dx
    return forward >= 0 and forward <= 2 and math.abs(side) <= 1
end

local function checkPlan(id, plan)
    assert(#plan.召唤物 == 2, id)
    local slots = { plan.近战[1], plan.近战[2], unpack(plan.远程) }
    slots[8], slots[9] = plan.医疗, plan.远程备选
    assert(#plan.近战 == 2 and #plan.远程 == 5, id)
    if plan == speed then
        assert(slots[1][2] == 1 and slots[2][2] == 3, "极速模拟仍先守上路")
    elseif id == "m05" then -- 两路在右下汇合，双近战和医疗都在第 4 行。
        assert(slots[1][2] == 4 and slots[2][2] == 4 and plan.医疗[2] == 4, id)
    else
        assert(slots[1][2] >= slots[2][2], id .. " 优先部署下路近战")
    end
    local used, covered = {}, 0
    for i, xy in ipairs(slots) do
        local x, y = unpack(xy)
        assert(directions[xy.朝向 or "右"], id .. " 未知朝向")
        local tile = terrain[id][y]:sub(x - 3, x - 3)
        assert(x >= 4 and x <= 9 and tile ~= "-" and (i > 2 or tile == "R"), id)
        assert(not used[10 * x + y], id .. " 主力或备选位置重叠")
        used[10 * x + y] = true
        if i <= 8 and inRange(plan.医疗, xy) then
            covered = covered + 1
        end
    end
    assert(covered >= ((id == "m05" or id == "m12") and 4 or 5), id .. " 医疗范围不足")

    for _, xy in ipairs(plan.召唤物) do
        assert(directions[xy.朝向 or "右"], id .. " 召唤物未知朝向")
        local x, y = unpack(xy)
        assert(x >= 4 and x <= 9 and terrain[id][y]:sub(x - 3, x - 3) == "R", id .. " 召唤物需要可部署道路")
        assert(not used[10 * x + y], id .. " 召唤物与已有位置重叠")
        assert(id ~= "m10" or x ~= 6 or y ~= 4, "避开盐坨子炮")
        used[10 * x + y] = true
    end
    return slots
end

local function replay(id, fail, explicitLevel, boardLabel)
    local plan = plans[id]
    assert(plan.远程备选, id)
    local slots = checkPlan(id, plan)
    local home, ready, locked = true, false, false
    local shots, rounds, started = 0, 0, 0
    function ocrex(rect)
        if ready and boardLabel and rect[3] < 455 then return { { text = boardLabel } } end
        return {}
    end
    function tap(key)
        if key == "卫戍协议独立模拟" then home = false end
        if key == "卫戍协议战斗准备就绪" then started = started + 1 end
    end
    function findOne(key)
        if key == "卫戍协议首页" then return home or rounds == 15 end
        if key == "卫戍协议个人模拟" then return true end
        if key == "卫戍协议战斗准备就绪" then ready = true return true end
    end
    function keepCapture()
        assert(ready and not locked and rounds == 0)
        shots, locked = shots + 1, true
    end
    function releaseCapture() assert(locked) locked = false end
    function cmpColorEx(sample)
        if shots == 1 then return 0 end -- 过渡帧
        local samples = point["卫戍协议独立地图" .. id]
        if fail then return 1 end -- 多图命中不能随意选图
        return samples:find(sample, 1, true) and samples:sub(1, #sample) ~= sample and 1 or 0
    end
    local marker = {}
    function autochess.商店购买(state, data, round)
        local advanced = id ~= "m01" or boardLabel == "规程等级5"
        if explicitLevel then advanced = explicitLevel >= 5 end
        assert((data.activeBonds.奇迹 == 2) == advanced and (data.activeBonds.灵巧 == 2) == advanced)
        -- 主循环用 pcall 捕获商店异常，断言都通过后才计入成功回合。
        assert(not locked and state.mapId == id and rounds + 1 == round)
        assert(#state.已部署格子 == 8 and #state.已部署格子Kinds == 8 and #state.已部署格子Points == 8)
        for i, xy in ipairs(slots) do
            local target = i == 9 and state.远程备选格子Point or state.已部署格子Points[i]
            assert(target == grid[xy[1]][xy[2]])
            local direction = i == 9 and state.远程备选格子朝向 or state.已部署格子朝向[i]
            assert(direction == (xy.朝向 or "右"), id .. " 格位朝向不符")
            if i < 9 then
                assert(state.已部署格子Kinds[i] == (i <= 2 and "近战格子" or i == 8 and "医疗格子" or "远程格子"))
                assert(state.已部署格子[i] == (round > 1 and i == 1 and marker or false))
            end
        end
        assert(#state.召唤物格子 == 2)
        for i, xy in ipairs(plan.召唤物) do
            local slot = state.召唤物格子[i]
            assert(slot.point == grid[xy[1]][xy[2]] and slot.朝向 == (xy.朝向 or "右"))
            assert((slot.已占用 == true) == (round > 1 and i == 1))
        end
        state.召唤物格子[1].已占用 = true
        state.已部署格子[1], rounds = marker, round
    end
    local result = autochess.卫戍协议独立模拟通关循环(explicitLevel)
    assert(not locked)
    if fail then
        assert(result == false and rounds == 0 and started == 0 and shots == 3)
    else
        assert(result == true and rounds == 15 and shots == 2, id)
    end
end
checkPlan("m01", speed)
for id in pairs(terrain) do replay(id) end
for id in pairs(plans) do assert(terrain[id], id) end
replay("m01", true)
replay("m01", false, nil, "规程等级5")
replay("m01", false, 4, "规程等级5")
replay("m01", false, 5, "规程等级4")
print("OK  首回合读取规程等级、未识别时按地图判断开放盟约、显式规程优先")
print("OK  极速与独立模拟共 22 个召唤物格、八主一备的坐标与朝向、首回合重试、歧义停手和跨回合保留")

-- 可选截图回放使用实图像素，覆盖模拟商店提供的颜色。
local mockBench = dofile("docs/autochess/replay_bench.lua")
local function checkEmpty(width, pixel)
    function scale(n) return math.floor(n * width / 1920 + .5) end
    mockBench(width, false)
    getColor = pixel
    for slot, occupied in ipairs(scan({})) do
        if occupied then return slot end
    end
    local items = scanItems({})
    for slot = 1, 5 do
        if items[slot] ~= false then return "装备区第 " .. slot .. " 格" end
    end
end
return identify, checkEmpty
