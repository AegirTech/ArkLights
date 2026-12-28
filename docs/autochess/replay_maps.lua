-- 回放主循环，首回合准备后才允许判图，后续回合须保留已部署棋子。
local function read(path)
    local file = assert(io.open(path, "r"))
    local source = file:read("*a")
    file:close()
    return source
end
local source = read("autochess.lua")
point = {}
for key, samples in read("point.lua"):gmatch('(卫戍协议独立地图m%d+)%s*=%s*"([^"]+)"') do
    point[key] = samples
end

-- 本赛季第 5～9 列、第 1～4 行，排除禁用格、固定工事和装置。R 为可拦截的道路或加速格。
local terrain = {
    m01 = { "RRRR-", "-++R-", "--+R-", "---RR" },
    m02 = { "RRRR-", "+RRR-", "+R---", "RR--R" },
    m03 = { "+RRR-", "-R---", "RR++-", "RRRRR" },
    m04 = { "-----", "R+RR-", "R+RR-", "---RR" },
    m05 = { "RRR--", "R+R--", "R-R--", "R-RRR" },
    m06 = { "-++R-", "++++-", "++++-", "RRRRR" },
    m09 = { "RRRR-", "R++--", "R++--", "R-+RR" },
    m10 = { "RRRR-", "+RRR-", "+R+R-", "RR+-R" },
    m11 = { "+RRR-", "RR++-", "-RRR-", "RR+--" },
    m12 = { "RRR--", "R-RR-", "R-+--", "RRRRR" },
}

function scale(value) return value end
local plans, grid, identify, speed = assert(loadstring(source .. [[
return 独立模拟部署方案, map2, 识别独立地图, 极速模拟部署方案
]], "@autochess.lua"))()
assert(speed.近战[1][2] == 1 and speed.近战[2][2] == 3, "极速模拟仍先守上路")
log = setmetatable({ debug = function() end }, { __call = function() end })
function readFile() return {} end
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

local function replay(id, fail)
    local plan = plans[id]
    assert(plan.远程备选, id)
    local slots = { plan.近战[1], plan.近战[2], unpack(plan.远程) }
    slots[8], slots[9] = plan.医疗, plan.远程备选
    assert(#plan.近战 == 2 and #plan.远程 == 5 and slots[1][2] > slots[2][2], id)
    assert(plan.医疗[2] == 2 or plan.医疗[2] == 3, id)
    local used, covered = {}, 0
    for i, xy in ipairs(slots) do
        local x, y = unpack(xy)
        local tile = terrain[id][y]:sub(x - 4, x - 4)
        assert(x >= 5 and x <= 9 and tile ~= "-" and (i > 2 or tile == "R"), id)
        assert(not used[10 * x + y] and x >= plan.医疗[1], id)
        used[10 * x + y] = true
        if i <= 8 and x - plan.医疗[1] <= 2 and math.abs(y - plan.医疗[2]) <= 1 then
            covered = covered + 1
        end
    end
    assert(covered >= 5, id .. " 医疗范围不足")

    local home, ready, locked = true, false, false
    local shots, rounds, started = 0, 0, 0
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
    function autochess.商店购买(state, _, round)
        -- 主循环用 pcall 捕获商店异常，断言都通过后才计入成功回合。
        assert(not locked and state.mapId == id and rounds + 1 == round)
        assert(#state.已部署格子 == 8 and #state.已部署格子Kinds == 8 and #state.已部署格子Points == 8)
        for i, xy in ipairs(slots) do
            local target = i == 9 and state.远程备选格子Point or state.已部署格子Points[i]
            assert(target == grid[xy[1]][xy[2]])
            if i < 9 then
                assert(state.已部署格子Kinds[i] == (i <= 2 and "近战格子" or i == 8 and "医疗格子" or "远程格子"))
                assert(state.已部署格子[i] == (round > 1 and i == 1 and marker or false))
            end
        end
        state.已部署格子[1], rounds = marker, round
    end
    local result = autochess.卫戍协议独立模拟通关循环(5)
    assert(not locked)
    if fail then
        assert(result == false and rounds == 0 and started == 0 and shots == 3)
    else
        assert(result == true and rounds == 15 and shots == 2, id)
    end
end
for id in pairs(terrain) do replay(id) end
for id in pairs(plans) do assert(terrain[id], id) end
replay("m01", true)
print("OK  独立模拟十张地图、八主一备、首回合重试、歧义停手和跨回合保留")
return identify
