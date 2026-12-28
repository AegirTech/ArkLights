-- ===========================================
--               卫戍协议
-- ===========================================

autochess = {}

-- 平时坐标(拖拽前/放技能视角)
-- map1[x][y]:x=列(0起,左到右),y=行(0起,上到下),来源 res/maps/act3autochess_m01.json
local map1 = {
    [0] = { [0] = { 434, 213 }, [1] = { 418, 285 }, [2] = { 401, 362 }, [3] = { 382, 444 }, [4] = { 362, 532 }, [5] = { 340, 627 }, [6] = { 317, 719 } },
    [1] = { [0] = { 530, 213 }, [1] = { 517, 285 }, [2] = { 502, 362 }, [3] = { 487, 444 }, [4] = { 471, 532 }, [5] = { 454, 627 }, [6] = { 435, 719 } },
    [2] = { [0] = { 625, 213 }, [1] = { 615, 285 }, [2] = { 604, 362 }, [3] = { 593, 444 }, [4] = { 580, 532 }, [5] = { 567, 627 }, [6] = { 553, 719 } },
    [3] = { [0] = { 721, 213 }, [1] = { 714, 285 }, [2] = { 706, 362 }, [3] = { 698, 444 }, [4] = { 690, 532 }, [5] = { 681, 627 }, [6] = { 671, 719 } },
    [4] = { [0] = { 816, 213 }, [1] = { 812, 285 }, [2] = { 808, 362 }, [3] = { 804, 444 }, [4] = { 799, 532 }, [5] = { 794, 627 }, [6] = { 789, 719 } },
    [5] = { [0] = { 911, 213 }, [1] = { 911, 285 }, [2] = { 910, 362 }, [3] = { 909, 444 }, [4] = { 908, 532 }, [5] = { 908, 627 }, [6] = { 907, 719 } },
    [6] = { [0] = { 1007, 213 }, [1] = { 1009, 285 }, [2] = { 1012, 362 }, [3] = { 1015, 444 }, [4] = { 1018, 532 }, [5] = { 1021, 627 }, [6] = { 1025, 719 } },
    [7] = { [0] = { 1102, 213 }, [1] = { 1108, 285 }, [2] = { 1114, 362 }, [3] = { 1120, 444 }, [4] = { 1127, 532 }, [5] = { 1135, 627 }, [6] = { 1143, 719 } },
    [8] = { [0] = { 1197, 213 }, [1] = { 1206, 285 }, [2] = { 1216, 362 }, [3] = { 1226, 444 }, [4] = { 1236, 532 }, [5] = { 1248, 627 }, [6] = { 1261, 719 } },
    [9] = { [0] = { 1293, 213 }, [1] = { 1305, 285 }, [2] = { 1317, 362 }, [3] = { 1331, 444 }, [4] = { 1346, 532 }, [5] = { 1361, 627 }, [6] = { 1378, 719 } },
    [10] = { [0] = { 1388, 213 }, [1] = { 1403, 285 }, [2] = { 1419, 362 }, [3] = { 1437, 444 }, [4] = { 1455, 532 }, [5] = { 1475, 627 }, [6] = { 1496, 719 } },
}

--拖拽后坐标(放置干员视角)
-- map2[x][y]:x=列(0起,左到右),y=行(0起,上到下),来源 res/maps/act3autochess_m01.json
local map2 = {
    [0] = { [0] = { 402, 264 }, [1] = { 380, 350 }, [2] = { 357, 445 }, [3] = { 332, 547 }, [4] = { 305, 658 }, [5] = { 275, 781 }, [6] = { 243, 906 } },
    [1] = { [0] = { 513, 264 }, [1] = { 496, 350 }, [2] = { 478, 445 }, [3] = { 459, 547 }, [4] = { 437, 658 }, [5] = { 414, 781 }, [6] = { 388, 906 } },
    [2] = { [0] = { 625, 264 }, [1] = { 612, 350 }, [2] = { 599, 445 }, [3] = { 585, 547 }, [4] = { 569, 658 }, [5] = { 552, 781 }, [6] = { 533, 906 } },
    [3] = { [0] = { 736, 264 }, [1] = { 728, 350 }, [2] = { 720, 445 }, [3] = { 711, 547 }, [4] = { 701, 658 }, [5] = { 690, 781 }, [6] = { 678, 906 } },
    [4] = { [0] = { 848, 264 }, [1] = { 844, 350 }, [2] = { 841, 445 }, [3] = { 837, 547 }, [4] = { 833, 658 }, [5] = { 828, 781 }, [6] = { 823, 906 } },
    [5] = { [0] = { 959, 264 }, [1] = { 960, 350 }, [2] = { 962, 445 }, [3] = { 963, 547 }, [4] = { 965, 658 }, [5] = { 966, 781 }, [6] = { 968, 906 } },
    [6] = { [0] = { 1071, 264 }, [1] = { 1076, 350 }, [2] = { 1083, 445 }, [3] = { 1089, 547 }, [4] = { 1096, 658 }, [5] = { 1104, 781 }, [6] = { 1113, 906 } },
    [7] = { [0] = { 1182, 264 }, [1] = { 1192, 350 }, [2] = { 1203, 445 }, [3] = { 1215, 547 }, [4] = { 1228, 658 }, [5] = { 1242, 781 }, [6] = { 1258, 906 } },
    [8] = { [0] = { 1294, 264 }, [1] = { 1308, 350 }, [2] = { 1324, 445 }, [3] = { 1341, 547 }, [4] = { 1360, 658 }, [5] = { 1381, 781 }, [6] = { 1403, 906 } },
    [9] = { [0] = { 1405, 264 }, [1] = { 1424, 350 }, [2] = { 1445, 445 }, [3] = { 1468, 547 }, [4] = { 1492, 658 }, [5] = { 1519, 781 }, [6] = { 1548, 906 } },
    [10] = { [0] = { 1517, 264 }, [1] = { 1540, 350 }, [2] = { 1566, 445 }, [3] = { 1594, 547 }, [4] = { 1624, 658 }, [5] = { 1657, 781 }, [6] = { 1693, 906 } },
}

--整备区卡片卡位1~10:map1 格子[x,y],右到左
local 整备区 = {
    [1] = { 9, 6 },
    [2] = { 8, 6 },
    [3] = { 7, 6 },
    [4] = { 6, 6 },
    [5] = { 5, 6 },
    [6] = { 4, 6 },
    [7] = { 3, 6 },
    [8] = { 2, 6 },
    [9] = { 1, 6 },
    [10] = { 0, 6 },
}
--装备区箱子卡位1~5:map1 格子[x,y],右到左
local 装备区 = { [1] = { 8, 5 }, [2] = { 7, 5 }, [3] = { 6, 5 }, [4] = { 5, 5 }, [5] = { 4, 5 }, }

--- 目标等级按回合索引，后续回合沿用最后一项。卡片数量按商店等级索引，含最左侧的一张装备。
local 模拟模式 = {
    极速模拟 = {
        首领回合 = { [9] = true },
        回合目标等级 = { 3, 4, 4, 4, 4, 5 },
        商店卡片数量 = { 4, 5, 5, 5, 5, 6 },
    },
    独立模拟 = {
        首领回合 = { [14] = true, [15] = true },
        -- 升至 2～5 本的初始费用分别为 5、8、11、12 金，前期优先留钱买干员。
        回合目标等级 = { 1, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6 },
        商店卡片数量 = { 4, 5, 5, 6, 6, 6 },
        等级点位 = { [4] = "卫戍协议独立模拟商店等级4", [5] = "卫戍协议独立模拟商店等级5" },
    },
}

--map 数据是 1080p 基线坐标,point 体系由 convert_coords 全表换算,map1/map2 需自行 scale
for _, m in ipairs({ map1, map2 }) do
    for _, col in pairs(m) do
        for y, p in pairs(col) do
            col[y] = { scale(p[1]), scale(p[2]) }
        end
    end
end

--整备区/装备区存的是 map1 格子索引,解析成已换算的实际坐标
for _, t in ipairs({ 整备区, 装备区 }) do
    for i, xy in ipairs(t) do
        t[i] = map1[xy[1]][xy[2]]
    end
end

--无ocr版随意放置格子
local 格子序号 = { { 4, 4 }, { 3, 3 }, { 3, 2 }, { 4, 2 }, { 3, 1 }, { 4, 3 }, { 3, 4 }, { 4, 1 }, { 4, 2 } }


-- ===== 卫戍协议商店识别购买/部署 =====
-- 每回合按模式和等级选卡栏布局，卡位从右往左编号。
-- 名称OCR查 autochess_data.json 的盟约、character_type_list.json 的职业,名字对不上时OCR盟约区兜底。
-- 极速模拟沿用精准优先的批量计划。独立模拟逐张比较场上盟约、近战、医疗和整备收益。
-- 同名干员合成后，精锐落在场上最左上方的同名一星位置，场上没有同名一星时才落整备区。
-- 合成后右起三个卡位出现免费奖励，选人沿用当前模式的策略。
-- 升本按各模式的回合目标逐本升，没升到时后续回合接着补升。
-- 刷新费1,回合结束金币清零,每回合一直刷新直到刷新按钮变灰(买不起)把金币花光;或刷新后所有干员都不可买也提前收手。

--- 极速模拟固定站位，按原顺序先上路、后下路。
local 极速模拟部署方案 = {
    近战 = { { 8, 1 }, { 8, 3 } },
    医疗 = { 6, 2 },
    远程 = { { 7, 2 }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
}

--- 首回合棋盘坐标 {列, 行}，从 0 开始。各类按上场顺序排列，统一朝右。
--- 前三回合从下方红门出怪，先部署下路近战。医疗靠左居中，备选远程留给后续道具。
local 独立模拟部署方案 = {
    m01 = {
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 7, 2 }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
        远程备选 = { 5, 1 },
    },
    m02 = { -- 下路沿第 9 列上行，从第 2 行拐入。下方红门旁的孤格仅作备选。
        近战 = { { 8, 2 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 7, 2 }, { 7, 1 }, { 6, 1 }, { 6, 3 }, { 6, 4 } },
        远程备选 = { 5, 1 },
    },
    m03 = { -- 绕开中央两座射击台。
        近战 = { { 8, 4 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 7, 3 }, { 8, 3 }, { 7, 1 }, { 6, 1 }, { 6, 3 } },
        远程备选 = { 6, 4 },
    },
    m04 = { -- 两个源石格会持续掉血，留作最后一个输出位和备选位。
        近战 = { { 8, 4 }, { 8, 2 } },
        医疗 = { 5, 3 },
        远程 = { { 7, 2 }, { 7, 3 }, { 8, 3 }, { 6, 3 }, { 6, 2 } },
        远程备选 = { 5, 2 },
    },
    m05 = { -- 两路从右下汇合，沿第 7 列向上走。
        近战 = { { 7, 4 }, { 8, 4 } },
        医疗 = { 5, 4 },
        远程 = { { 7, 3 }, { 5, 2 }, { 7, 2 }, { 6, 2 }, { 5, 2 } },
        远程备选 = { 6, 1 },
    },
    m06 = {
        近战 = { { 8, 4 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 8, 3 }, { 8, 2 }, { 6, 3 }, { 6, 1 }, { 7, 2 } },
        远程备选 = { 7, 3 },
    },
    m09 = {
        近战 = { { 8, 4 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 6, 3 }, { 7, 2 }, { 7, 1 }, { 6, 1 }, { 7, 3 } },
        远程备选 = { 7, 4 },
    },
    m10 = { -- 避开盐坨子炮瞄准的 (6, 4)。
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 7, 2 }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
        远程备选 = { 7, 4 },
    },
    m11 = {
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = { { 7, 2 }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
        远程备选 = { 7, 4 },
    },
    m12 = { -- 第 6 列中间禁用，前排站两路加速格，均在医疗射程内。
        近战 = { { 7, 4 }, { 7, 2 } },
        医疗 = { 5, 3 },
        远程 = { { 7, 3 }, { 7, 1 }, { 6, 1 }, { 6, 4 }, { 5, 2 } },
        远程备选 = { 5, 4 },
    },
}

--- 只在本局购买前初始化一次。商店和合成按同一顺序访问八个主力格。
local function 初始化部署格子(state, plan)
    local function add(xy, kind)
        local index = #state.已部署格子 + 1
        state.已部署格子[index] = false
        state.已部署格子Kinds[index] = kind
        state.已部署格子Points[index] = map2[xy[1]][xy[2]]
    end
    for _, xy in ipairs(plan.近战) do add(xy, "近战格子") end
    for _, xy in ipairs(plan.远程) do add(xy, "远程格子") end
    add(plan.医疗, "医疗格子")
end

--- 在同一帧内比对地形，允许一个取色点被特效遮挡。多个地图命中时重新截图。
local function 识别独立地图()
    local matched
    for id in pairs(独立模拟部署方案) do
        local hits = 0
        for sample in point["卫戍协议独立地图" .. id]:gmatch("[^,]+") do
            if cmpColorEx(sample, .91) == 1 then hits = hits + 1 end
        end
        if hits >= 3 then
            if matched then return nil end
            matched = id
        end
    end
    return matched
end

--- 识别失败时保留当前对局，避免在未知地形反复购买、拖向禁用格。
local function 加载独立部署方案(state)
    state.mapId = wait(function()
        keepCapture()
        local ok, id = pcall(识别独立地图)
        releaseCapture()
        if ok then return id end
        log("独立模拟判图异常", id)
    end, 2, .25)
    if not state.mapId then
        log("独立模拟首回合地图未识别，停止购买并保留对局")
        return false
    end
    local plan = 独立模拟部署方案[state.mapId]
    log("独立模拟首回合地图", state.mapId)
    初始化部署格子(state, plan)
    local spare = plan.远程备选
    state.远程备选格子Point = map2[spare[1]][spare[2]]
    return true
end

local coreBond = "精准"
local 近战职业 = { WARRIOR = true, TANK = true }
local 远程职业 = { SNIPER = true, CASTER = true, SUPPORT = true }
local 医疗职业 = { MEDIC = true }
local badgeList = { "FF9C1B", "8CE0CC" } --角标颜色:黄色,彩色
local badgeGold = "7C5201"               --价格徽章ring金色=可购买(实测(124,82,1),80帧抖动±3,不动画)
local badgeGray = "7F7E7B"               --价格徽章ring灰色=买不起(实测(127,126,123));
--卡边框金光是~0.5s闪烁动画(亮态黄白扫光,暗态露出底层边框),不能作可买依据
local borderSelected = "128E74"          --卡被选中待确认的边框色(18,142,116),再点一次才真正购买
local borderEmpty = "454545"             --空卡位灰板色(69,69,69),比无卡位的深色背景(约27,32,34)亮
local waitingZoneLimit = 8               --整备区共10格,留2格余量

--多段文本拼接(盟约区可能分多行),单元素识别用 ocro 取第一段
local ocrText = function(pointKey)
    if not pointKey then return "" end
    local segments = {}
    for _, segment in ipairs(ocrex(pointKey) or {}) do
        segments[#segments + 1] = segment.text or ""
    end
    return (table.concat(segments):gsub("[%s　]+", ""))
end

local findNoBadgeTeam = function()
    local n = autochess_badeg_goal or 0
    local text = { "黄色", "彩色" }
    local x = 1114
    local y = 286
    local dx = 210
    local dy = 210
    for col = 0, 3 do
        for row = 0, 3 do
            --只框角标圆角方框(x起10~55,y起0~39):原55x55会把左下角的头像框进来,青色高光的头发/皮肤会撞彩色角标色(2026-12-04)
            local l = scale(x + row * dx + 10)
            local t = scale(y + col * dy)
            local b = scale(y + col * dy + 39)
            local r = scale(x + row * dx + 55)

            if find_color({ l, t, r, b }, badgeList[2], 1, 0.9) then
                log("第", col + 1, "行第", row + 1, "列有", text[2], "角标")
            elseif n == 0 and find_color({ l, t, r, b }, badgeList[1], 1, 0.9) then
                log("第", col + 1, "行第", row + 1, "列有", text[1], "角标")
            else
                log("第", col + 1, "行第", row + 1, "列没有", text[n + 1], "角标")
                return math.abs((l + r) / 2), math.abs((t + b) / 2)
            end
        end
    end
    return nil, nil
end

--- 读等级和点击升级共用同一个点位，独立模拟在 4、5 本时升级卡左移一格。
local shopLevelKey = function(mode, level)
    return mode.等级点位 and mode.等级点位[level] or "卫戍协议商店等级列表" .. level
end

-- 获取商店等级:升级卡LEVEL图标的罗马数字与几号模板对上就是几本,一个都对不上返回nil。
--先从记录等级往上找(记录落后时校正),都没有再往下找(点了没生效时记录会偏高);升级卡买不起时会整卡变灰,同样读不到
local readLevel = function(mode, beginLevel)
    beginLevel = beginLevel or 1
    local order = { beginLevel }
    for levelIndex = beginLevel + 1, #mode.商店卡片数量 do order[#order + 1] = levelIndex end
    for levelIndex = beginLevel - 1, 1, -1 do order[#order + 1] = levelIndex end
    for index, levelIndex in ipairs(order) do
        if appear(shopLevelKey(mode, levelIndex), index == 1 and 2 or 0.5) then
            return levelIndex
        end
    end
    return nil
end

--卡位(右起1-6)边框比色:亮=可购买,灰=已购/买不起,都不是=空槽(现仅用于空槽灰板判定)
local slotColor = function(slotIndex, borderColor)
    local slotPoint = point["卫戍协议商店卡位列表" .. slotIndex]
    if not slotPoint then return false end
    return findOneStr(slotPoint[1] .. "|" .. slotPoint[2] .. "|" .. borderColor) ~= nil
end

--价格徽章比色(卡顶八边形价格框,见 point.卫戍协议商店徽章列表):金=可购买,灰=买不起。
--可买判定不用卡边框:已拥有卡的边框金光是~0.5s闪烁动画(亮态黄白扫光色与任何标定色调不符,暗态露出底层边框),
--单点单次比色对已拥有卡是掷硬币(2026-11-22 连拍实测),徽章颜色稳定无此问题
local badgeColor = function(slotIndex, color)
    local badgePoint = point["卫戍协议商店徽章列表" .. slotIndex]
    if not badgePoint then return false end
    return findOneStr(badgePoint[1] .. "|" .. badgePoint[2] .. "|" .. color) ~= nil
end

local slotBuyable = function(slotIndex)
    return badgeColor(slotIndex, badgeGold)
end

local slotHasCard = function(slotIndex)
    return slotBuyable(slotIndex) or badgeColor(slotIndex, badgeGray)
end

--卡位是否存在:有卡(价格徽章金/灰)或空槽灰板,都比"无卡位"的深色背景亮
local slotExists = function(slotIndex)
    return slotHasCard(slotIndex) or slotColor(slotIndex, borderEmpty)
end

local 卫戍协议干员ocr校正 = function(name)
    if not name or name == "" then return name end
    local nameFixes = {
        ["野鬘"] = "野鬃",
        ["灰亳"] = "灰毫",
        ["墨键"] = "黑键",
        ["愧影"] = "傀影",
        ["狮蜴"] = "狮蝎",
        ["霸叶"] = "霜叶",
        ["翎羽羽"] = "翎羽",
        ["哞"] = "吽",
        ["哗"] = "吽",
        ["子"] = "孑",
        ["委"] = "黍",
        ["铜"] = "锏",
        ["势"] = "芬",
        ["纯烟艾雅法拉"] = "纯烬艾雅法拉",
        ["纯艾雅法拉"] = "纯烬艾雅法拉",
        ["缄默德克萨斯"] = "缄默德克萨斯",
        ["圣约送葬"] = "圣约送葬人",
    }
    if nameFixes[name] then return nameFixes[name] end
    --开头两个汉字相同(OCR把首字重复了)则去掉第一个,如"琴琴柳"→"琴柳"
    if #name >= 9 and name:sub(1, 3) == name:sub(4, 6) and name ~= "苏苏洛" then
        return name:sub(4)
    end
    return name
end

--名字匹配干员 key:先全等,再包含匹配(OCR 常掉字)
local matchOperator = function(data, name)
    if name and data.operators[name] then return name end
    if name and #name >= 3 then --1个汉字=3字节
        for opKey in pairs(data.operators) do
            if #opKey >= 3 and (opKey:find(name, 1, true) or name:find(opKey, 1, true)) then
                return opKey
            end
        end
    end
end

--盟约区OCR对已知盟约名:池外干员(JSON里只有职业)和JSON读不到时的兜底识别
local ocrBonds = function(data, slotIndex)
    local bonds = {}
    local bondText = ocrText("卫戍协议商店盟约列表" .. slotIndex)
    for bondName in pairs(data.bonds) do
        if bondText:find(bondName, 1, true) then bonds[bondName] = true end
    end
    return bonds
end

--读卡(只识别不判断):名称必须读到(金光/动画可能让单次 OCR 为空,等一会重试);
--名字对上 JSON 直接拿盟约/职业(池外干员补OCR盟约),否则OCR盟约区;能否购买/分类/部署格等判断在 analyzeCard
local readCard = function(data, slotIndex)
    local card = {}
    local name = ""
    for _ = 1, 4 do
        name = 卫戍协议干员ocr校正(ocro("卫戍协议商店名称列表" .. slotIndex)) or ""
        if name ~= "" then break end
        ssleep(.5)
    end
    if name == "" then log.debug("识别:卡位" .. slotIndex .. "名称多次OCR为空") end
    card.name = name
    local opName = matchOperator(data, name)
    if opName then
        local info = data.operators[opName]
        card.name = opName
        card.level = info.level
        card.prof = info.prof
        card.upgradeCount = info.upgradeCount
        card.格子Kind = info.格子Kind
        card.bonds = info.bonds or ocrBonds(data, slotIndex)
    else
        card.bonds = ocrBonds(data, slotIndex)
    end
    return card
end

--职业→部署格:近战职业归近战格,医疗职业归医疗格,其余(远程职业/先锋/特种/池外未知)归远程格
local 格子KindOf = function(prof)
    if 近战职业[prof] then return '近战格子' end
    if 远程职业[prof] then return '远程格子' end
    if 医疗职业[prof] then return '医疗格子' end
    return '远程格子'
end

--卡片判断(readCard 只带识别结果,判断在这里补):能否购买(failedSlots 卡位直接跳过,不做名称OCR)、
--是否核心盟约、职业对应部署格;卡栏最后一位固定是装备(循环里不读),其余卡位都是干员,无需分类;
--skipBuyable=跳过边框比色(3选1的卡背景与商店不同,暂无标定素材,只按名称识别)
local analyzeCard = function(data, slotIndex, failedSlots, skipBuyable)
    if not skipBuyable and (failedSlots[slotIndex] or not slotBuyable(slotIndex)) then
        return { slot = slotIndex, buyable = false }
    end
    local card = readCard(data, slotIndex)
    card.slot = slotIndex
    card.buyable = true
    card.core = card.bonds[coreBond] == true
    card.格子Kind = card.格子Kind or 格子KindOf(card.prof)
    return card
end

-- 首领回合只有拖拽前的整备区右移半格，拖拽后的棋盘仍用 map2。
local waitingZoneOccupied = function(state, slot)
    local key = state.bossRound and "卫戍协议首领整备区存在干员列表" or "卫戍协议整备区存在干员列表"
    return findOne(key .. slot, .88) ~= nil
end

local waitingZoneRecognize = function(state)
    for i = #整备区, 1, -1 do
        if waitingZoneOccupied(state, i) then return i end
    end
    return 0
end

--整备区逐格占用快照:记录1~10每格是否有干员。三合一会在中间腾出空位,新卡不一定落在占用末尾,
--所以定位新卡要按"哪一格从空变成有"来判,不能只看waitingZoneRecognize的末尾下标
local waitingZoneSlots = function(state)
    local slots = {}
    for i = 1, #整备区 do
        slots[i] = waitingZoneOccupied(state, i)
    end
    return slots
end

--新卡落位:与买卡/拿卡前的快照比,从1往10找第一个新出现的格位
--(三合一消失的干员腾出的空位,由新卡按"最靠前"补入)
local waitingZoneNewSlot = function(state, before)
    for i = 1, #整备区 do
        if not before[i] and waitingZoneOccupied(state, i) then return i end
    end
end

--整备区逐格登记:探针只能看出"有没有人",合成时要定位2星占哪一格,就得记下每张卡落在哪格。
--游戏规则:2星占三张同名1星里最靠前的格位,三选一补入的是合成腾出的另一个空位(按取卡前后快照差异找)
local waitingZonePut = function(state, slot, name, star, bonds)
    state.waitingZoneSlots[slot] = { name = name, star = star, bonds = bonds }
end

local waitingZoneDrop = function(state, slot)
    state.waitingZoneSlots[slot] = nil
end

--整备区里同名指定星级的格位,按格位升序(最靠前的在前)
local waitingZoneSameSlots = function(state, name, star)
    local slots = {}
    for slot, v in pairs(state.waitingZoneSlots) do
        if v.name == name and v.star == star then slots[#slots + 1] = slot end
    end
    table.sort(slots)
    return slots
end

--state.已部署格子:按格子下标记录 {name=干员名, star=1/2, prof=职业} 或 false=空
--state.已部署格子Kinds:每格类别('近战格子'/'远程格子'/'医疗格子'),干员按职业进对应部署格,没有同类空格就不部署
local findFree格子 = function(state, wantKind)
    for 格子Index = 1, #state.已部署格子 do
        if not state.已部署格子[格子Index] and state.已部署格子Kinds[格子Index] == wantKind then return 格子Index end
    end
end

-- 同 kind 选部署格(按近/远/医分类):1.空位 2.没有空位则顶替非核心干员 3.该类全是核心且新卡4级以上,
-- 则顶替3级及以下里等级最低(同级取星级低)的核心
local findDeploy格子 = function(state, card)
    local wantKind = card.格子Kind
    local freeIndex = findFree格子(state, wantKind)
    if freeIndex then return freeIndex, false end
    for 格子Index = 1, #state.已部署格子 do
        local oper = state.已部署格子[格子Index]
        if oper and state.已部署格子Kinds[格子Index] == wantKind and oper.core ~= true then
            return 格子Index, true
        end
    end
    if (card.level or 0) >= 4 then
        local weakIndex
        for 格子Index = 1, #state.已部署格子 do
            local oper = state.已部署格子[格子Index]
            if oper and oper.core and oper.level and oper.level <= 3 and state.已部署格子Kinds[格子Index] == wantKind then
                local worst = weakIndex and state.已部署格子[weakIndex]
                if not worst
                    or oper.level < worst.level
                    or (oper.level == worst.level and oper.star < worst.star) then
                    weakIndex = 格子Index
                end
            end
        end
        if weakIndex then return weakIndex, true end
    end
end

--场上是否还有空部署格(近战/远程/医疗任一)
local anyFree格子 = function(state)
    for 格子Index = 1, #state.已部署格子 do
        if not state.已部署格子[格子Index] then return true end
    end
end

local fieldTanks = function(state)
    local tankCount = 0
    for _, oper in ipairs(state.已部署格子) do
        if oper and oper.prof == "TANK" then tankCount = tankCount + 1 end
    end
    return tankCount
end

--场上同名1星数量(合成计数用,2星不参与1星三合一)
local fieldSameCount = function(state, name)
    local sameCount = 0
    for _, oper in ipairs(state.已部署格子) do
        if oper and oper.star == 1 and oper.name == name then sameCount = sameCount + 1 end
    end
    return sameCount
end

--极速模拟统计场上精准，凑齐三人后同名副本也上场。
local fieldCoreNames = function(state)
    local names, count = {}, 0
    for _, oper in ipairs(state.已部署格子) do
        if oper and oper.core and not names[oper.name] then
            names[oper.name] = true
            count = count + 1
        end
    end
    return names, count
end

--顶替放行判定:非核心一星,或3级及以下核心(4级以上新核心的顶替目标,见findDeploy格子)
local replaceable = function(oper)
    return oper ~= nil and (oper.core ~= true and oper.star == 1
        or oper.core == true and oper.level and oper.level <= 3)
end

--购买优先级:1=核心新名字部署 2=重装补位(场上≤2)/凑齐三人后同名核心补场 3=非核心补位(重装/近卫/医疗/远程等,
--优先把8个格子部署满) 4=核心新名字上架 5=同名核心上架(攒合成)
local evaluate = function(card, state, waitingZoneCount)
    local fielded, coreDistinct = fieldCoreNames(state)

    if card.core then
        local 格子Index, overwrite = findDeploy格子(state, card)
        local deployable = 格子Index ~= nil

        if not fielded[card.name] then
            if deployable then return 1, "deploy", 格子Index, overwrite end
            if waitingZoneCount < waitingZoneLimit then return 4, "waitingZone" end
            return
        end

        if coreDistinct >= 3 and deployable then return 2, "deploy", 格子Index, overwrite end
        if waitingZoneCount < waitingZoneLimit then return 5, "waitingZone" end
        return
    end

    if card.格子Kind then
        local 格子Index = findFree格子(state, card.格子Kind)
        if 格子Index and (card.prof ~= "TANK" or fieldTanks(state) < 2) then
            return 3, "deploy", 格子Index
        end
    end
end

--- 将赛季表中本局能用的规则按干员名、盟约名索引。运行时不依赖离线购买模块。
local 副盟约人数 = {
    灵巧 = 2,
    奥术 = 2,
    炎 = 3,
    萨尔贡 = 3,
    维多利亚 = 3,
    谢拉格 = 3,
    阿戈尔 = 3,
    叙拉古 = 3,
    卡西米尔 = 3,
    乌萨斯 = 3,
    伊比利亚 = 3,
    莱塔尼亚 = 3,
}
local 整备盟约 = { "远见", "奇迹" }

--- 在选定规程的页面读取等级。多个不同等级同时可见时不猜测选中项。
local function readRegulation()
    local level
    local margin = math.max(1, scale(1))
    local ok, lines = pcall(ocrex, { margin, margin, screen.width - 1 - margin, screen.height - 1 - margin })
    if not ok then return end
    for _, line in ipairs(lines or {}) do
        local label = (line.text or ""):gsub("%s", "")
        local value = tonumber(label:match("^规程等级(%d+)$") or label:match("^AC%-SP%-(%d+)$"))
        if value and value >= 1 and value <= 20 then
            if level and level ~= value then return end
            level = value
        end
    end
    return level
end

local function loadIndependentRules(data, level)
    local ok, rules = pcall(function() return JsonDecode(readFile("autochess_strategy_data.json")) end)
    if not ok or type(rules) ~= "table" or rules.season ~= data.season or not rules.modes or not rules.modes.mode_single_1 then
        log("独立模拟策略资源缺失或赛季不匹配，仅规划基础盟约")
        data.activeBonds = { 远见 = 2, 坚守 = 2, 精准 = 2, 聚合 = 2, 协防干员 = 2 }
        for name, count in pairs(副盟约人数) do
            if name ~= "灵巧" and name ~= "阿戈尔" and name ~= "卡西米尔" then data.activeBonds[name] = count end
        end
        return
    end
    local mode = level and rules.modes["mode_single_" .. level]
    log("独立模拟规程", mode and level or "未识别，按基础盟约规划")
    mode = mode or rules.modes.mode_single_1
    data.activeBonds = {}
    for _, id in ipairs(mode.activeBonds) do
        local rule = rules.bonds[id]
        data.activeBonds[rule.name] = rule.minCount
    end
    for _, unit in pairs(rules.units) do
        local info = data.operators[unit.name]
        if info then
            if not unit.elite then
                info.upgradeCount = unit.upgradeCount
                if unit.placement and unit.placement[1] == "ground" then info.格子Kind = "近战格子" end
            end
            for _, effect in ipairs(unit.effects or {}) do
                if effect.zone == "any" and (effect.trigger == "prep_end" or effect.trigger == "prep_start"
                        or effect.trigger == "refresh") then
                    if unit.elite then info.eliteReserve = true else info.reserve = true end
                end
            end
        end
    end
end

local function hasReserveEffect(data, oper)
    local info = data.operators[oper.name]
    if not info then return false end
    if oper.star == 2 and info.eliteReserve then return true end
    return info.reserve or (info.desc or ""):find("在整备区也生效", 1, true) ~= nil
end

local function bondsOf(data, oper)
    local info = data.operators[oper.name]
    return oper.bonds or (info and info.bonds) or {}
end

local function bondEnabled(data, name)
    return not data.activeBonds or data.activeBonds[name] ~= nil
end

--- 普通与精锐同名只算一人。只有远见、奇迹计入整备区，未知格只占容量。
--- target、card 用于比较假设换人后的阵容，不写入实际棋盘。
local function formation(state, data, target, card)
    local result = { field = {}, owned = {}, counts = {}, core = 0, guards = 0, secondary = 0 }
    local function count(oper, kind)
        if not oper or not oper.name or oper.unknown then return end
        local name = oper.name
        local bonds = bondsOf(data, oper)
        if kind and not result.field[name] then
            result.field[name] = oper
            if oper.core or bonds[coreBond] then result.core = result.core + 1 end
            if kind == "近战格子" and bonds.坚守 then result.guards = result.guards + 1 end
            for bond in pairs(bonds) do
                if bond ~= "远见" and bond ~= "奇迹" and bondEnabled(data, bond) then
                    local n = (result.counts[bond] or 0) + 1
                    result.counts[bond] = n
                    if 副盟约人数[bond] then
                        local needed = data.activeBonds and data.activeBonds[bond] or 副盟约人数[bond]
                        result.secondary = math.max(result.secondary, math.min(n / needed, 1))
                    end
                end
            end
        end
        if result.owned[name] then return end
        result.owned[name] = true
        for _, bond in ipairs(整备盟约) do
            if bonds[bond] and bondEnabled(data, bond) then
                result.counts[bond] = (result.counts[bond] or 0) + 1
            end
        end
    end
    for i, oper in ipairs(state.已部署格子) do
        count(i == target and card or oper, state.已部署格子Kinds[i])
    end
    for _, oper in pairs(state.waitingZoneSlots) do count(oper) end
    return result
end

--- 返回保留原因。换人时传入已经移除旧干员、计入新干员的阵容。
local function reserveReason(data, team, oper, swapping)
    if swapping and hasReserveEffect(data, oper) then return "整备特质" end
    if team.owned[oper.name] then return end
    local bonds = bondsOf(data, oper)
    for _, bond in ipairs(整备盟约) do
        if bonds[bond] and bondEnabled(data, bond) and (team.counts[bond] or 0) < 2 then return bond end
    end
    if hasReserveEffect(data, oper) then return "整备特质" end
end

--- 只在真正补成副盟约时允许牺牲坚守。换掉医疗须达到四本且不降低医疗档位。
local function deploymentReason(state, before, after, card, old, synergy, keep)
    if after.core > 3 or after.core < math.min(3, before.core) then return end
    if old and card.prof == "MEDIC" then
        if state.level < 4 or (card.level or 0) < math.max(4, old.level or 0) then return end
    end
    if before.secondary == 1 and after.secondary < 1 then return end
    if after.core > before.core then return 1, "补精准" end
    if after.secondary == 1 and before.secondary < 1 then return 2, "激活副盟约" end
    if after.guards < before.guards then return end
    if after.guards > before.guards then return 3, "补近战坚守" end
    -- 远见和奇迹满两人后，不再为普通补位或替换整备特质干员而买第三人。
    if not card.core and card.prof ~= "MEDIC" then
        for _, bond in ipairs(整备盟约) do
            if card.bonds[bond] and (before.counts[bond] or 0) >= 2 and (after.counts[bond] or 0) > 2 then return end
        end
    end
    if not old then return 4, "补空位" end
    if old.star == 2 and not (card.prof == "MEDIC" and (old.level or 0) < 4) then return end
    if card.prof == "MEDIC" and synergy > 0 then return 5, "医疗配合盟约" end
    if before.secondary > 0 and after.secondary > before.secondary and (card.level or 0) >= (old.level or 0) then
        return 5, "补副盟约成员"
    end
    if (card.level or 0) > (old.level or 0) then
        if card.prof == "MEDIC" and ((old.level or 0) < 4 or synergy >= 0) then return 6, "升级医疗" end
        if card.level >= 4 and after.secondary >= before.secondary then
            if card.core and old.core then return 7, "升级精准" end
            if keep == "整备特质" and (card.prof == "SNIPER" or card.prof == "CASTER") then
                return 7, "转入整备区，补强输出"
            end
        end
    end
end

--- 参考离线策略的逐项比较。优先保住已成型的盟约，同等条件再比较补位和档位。
local function betterPick(candidate, best)
    if not best then return true end
    for i, value in ipairs(candidate.rank) do
        if value ~= best.rank[i] then return value > best.rank[i] end
    end
    return false
end

local function mergeSize(card)
    return card.upgradeCount or 3
end

local function willMerge(state, card)
    return fieldSameCount(state, card.name) + (state.waitingZone1Star[card.name] or 0) + 1 >= mergeSize(card)
end

--- 只决定当前一步，执行后重新读卡。合成、召唤物和换人都会改变下一张的可用格。
local function independentPlan(cards, state, data, benchCount, freeChoice)
    local before = formation(state, data)
    log.debug("独立模拟阵容", "精准", before.core, "近战坚守", before.guards, "副盟约已激活", before.secondary == 1,
        "远见", before.counts.远见 or 0, "奇迹", before.counts.奇迹 or 0, "整备区占用", benchCount)
    local best
    local function consider(card, priority, reason, index, after)
        after = after or before
        local old = index and state.已部署格子[index]
        local keep = old and reserveReason(data, after, old, true)
        if keep and benchCount >= waitingZoneLimit and not freeChoice then return end
        local function matches(oper)
            local total = 0
            for bond in pairs(bondsOf(data, oper)) do
                local count = before.counts[bond] or 0
                if old and bondsOf(data, old)[bond] then count = count - 1 end
                if count > 0 then total = total + 1 end
            end
            return total
        end
        local synergy = matches(card) - (old and matches(old) or 0)
        if index then
            priority, reason = deploymentReason(state, before, after, card, old, synergy, keep)
            if not priority then return end
            if before.owned[card.name] and not freeChoice and priority >= 4 then return end
            -- 能同时补齐整备盟约和改善场面时，优先把新干员部署上场。
            for _, bond in ipairs(整备盟约) do
                if before.counts[bond] == 1 and after.counts[bond] == 2 then priority = math.min(priority, 4) end
            end
        end
        local pick = {
            card = card,
            action = index and "deploy" or "waitingZone",
            格子Index = index,
            overwrite = old and true or false,
            keep = keep,
            reason = reason,
            rank = { -priority, after.secondary == 1 and 1 or 0, after.guards, index and 1 or 0, old and 0 or 1,
                old and -(old.star or 1) or 0, after.secondary, synergy, (card.level or 0) - (old and old.level or 0) },
        }
        if betterPick(pick, best) then best = pick end
    end
    local function evaluateCard(card)
        if not card.buyable or not card.name or card.name == "" then return end
        if not freeChoice and (card.level or 0) <= 4 and (state.purchases[card.name] or 0) >= 3 then return end
        local fielded = before.field[card.name]
        if willMerge(state, card) then
            consider(card, 5, "合成精锐")
            return
        end
        if not fielded then
            local free = findFree格子(state, card.格子Kind)
            for i, kind in ipairs(state.已部署格子Kinds) do
                local old = state.已部署格子[i]
                if kind == card.格子Kind and (not free or i == free or (card.core and before.core >= 3 and old and old.core)) then
                    local after = formation(state, data, i, card)
                    consider(card, nil, nil, i, after)
                end
            end
        end
        if benchCount >= waitingZoneLimit and not freeChoice then return end
        local reserve = reserveReason(data, before, card)
        if reserve then
            consider(card, (before.counts[reserve] or 0) == 1 and 4 or 7, reserve)
        elseif fielded and fielded.star == 1 and (card.core or card.bonds.坚守 or
                (card.prof == "MEDIC" and (state.level < 4 or (card.level or 0) >= 4))) then
            consider(card, 8, "预留合成")
        end
    end
    for _, card in ipairs(cards) do evaluateCard(card) end
    return best and { best } or {}
end

--贪心规划:在占位快照上反复挑当前最优(priority 小者优先,同级取高档),直到没有可买
local buildFastPlan = function(cards, state)
    local sim格子 = {}
    for 格子Index = 1, #state.已部署格子 do sim格子[格子Index] = state.已部署格子[格子Index] end
    local sim = { 已部署格子 = sim格子, 已部署格子Kinds = state.已部署格子Kinds }
    local waitingZoneCount = waitingZoneRecognize(state)
    local candidates = {}
    for _, card in ipairs(cards) do
        if card.buyable then candidates[#candidates + 1] = card end
    end
    local plan = {}
    while #candidates > 0 do
        local best, bestIndex, bestPriority
        for candidateIndex, card in ipairs(candidates) do
            local priority, action, 格子Index, overwrite = evaluate(card, sim, waitingZoneCount)
            if priority and (not bestPriority or priority < bestPriority or (priority == bestPriority and (card.level or 0) > (best.card.level or 0))) then
                best, bestIndex, bestPriority =
                    { priority = priority, action = action, 格子Index = 格子Index, card = card, overwrite = overwrite, },
                    candidateIndex,
                    priority
            end
        end
        if not best then break end
        local bestCard = best.card
        if best.action == "deploy" then
            sim.已部署格子[best.格子Index] = {
                name = bestCard.name,
                star = 1,
                prof = bestCard.prof,
                core = bestCard.core,
                level = bestCard.level
            }
        else
            waitingZoneCount = waitingZoneCount + 1
        end
        plan[#plan + 1] = best
        table.remove(candidates, bestIndex)
    end
    return plan
end

--- 整备区可能有空洞，按实际占用格数预留合成、换人的空间。
local function benchOccupancy(state)
    local count = 0
    for _, occupied in ipairs(waitingZoneSlots(state)) do
        if occupied then count = count + 1 end
    end
    return count
end

local function buildPlan(cards, state, data, freeChoice, occupied)
    if state.mode ~= "独立模拟" then return buildFastPlan(cards, state) end
    return independentPlan(cards, state, data, occupied or benchOccupancy(state), freeChoice)
end

--- 奖励卡也有金色徽章。三选一的价格数字为青色 0，普通商店价格为黄色。
local function hasFreeChoice()
    local matches = 0
    for i = 1, 3 do
        local badge = point["卫戍协议商店徽章列表" .. i]
        if badge then
            local x, y = badge[1] - scale(6), badge[2] + scale(25)
            if findOneStr(x .. "|" .. y .. "|59F4CA", .85) then matches = matches + 1 end
        end
    end
    return matches >= 2
end

--- 原卡位可能已变成同名奖励。用同名副本消失、原卡位清空或奖励界面确认合成。
local function mergeConfirmed(state, card, beforeSlots)
    if state.mode ~= "独立模拟" or not slotHasCard(card.slot) then return true end
    for _, slot in ipairs(waitingZoneSameSlots(state, card.name, 1)) do
        if beforeSlots[slot] and not waitingZoneOccupied(state, slot) then return true end
    end
    return hasFreeChoice()
end

--买卡:双击卡位购买(单击只是选中,隔久了再点会变成取消),买后卡位清空成灰板(NO INFO);
--购买成功判定:比对整备区占用快照,新出现一格=已落位,返回落位格位(后续部署直接从这里拖);
--新卡补的是最靠前的空位(三合一可能留下中间空位,不一定在占用末尾);
--合成会消耗新卡，不一定有新格，交给 mergeConfirmed 和 addAndMerge 处理。
local buyCard = function(card, state)
    local slotIndex = card.slot
    local slotPoint = point["卫戍协议商店卡位列表" .. slotIndex]
    local clickPos = { slotPoint[1] + scale(116), scale(930) }
    local beforeSlots = waitingZoneSlots(state)
    -- 与 addAndMerge 共用同名一星合成门槛，星极只需两张。
    local merging = willMerge(state, card)
    log("整备区1星数量", state.waitingZone1Star[card.name], "场上数量", fieldSameCount(state, card.name), "判断", merging)
    if badgeColor(slotIndex, badgeGray) then
        log("购买转灰(金币不足):" .. card.name)
        return false
    end
    tap(clickPos)
    ssleep(.5)
    tap(clickPos)
    --新卡落架有动画,等到出现新格为止(最多等4秒):第9回合三选一之后紧接着的购买实测要1~3秒才落位
    --(1~8回合都在1秒内),只查一次会误判失败,买到的卡不入账,之后同名凑三会被漏判
    ssleep(1)
    local landingGrid
    for _ = 1, 7 do
        landingGrid = waitingZoneNewSlot(state, beforeSlots)
        if landingGrid then break end
        ssleep(.5)
    end
    if landingGrid then
        waitingZonePut(state, landingGrid, card.name, 1, card.bonds)
        log("购买:" .. card.name .. (card.core and "(核心)" or "") ..
            (card.prof and "[" .. card.prof .. "]" or "") .. " 落位格" .. landingGrid)
        return true, landingGrid
    elseif merging and mergeConfirmed(state, card, beforeSlots) then
        log("购买:" .. card.name .. "(新卡被合成消耗)")
        return true
    else
        log("购买失败:" .. card.name)
        return false
    end
end

--- 等待整备区归位，确认原格清空后才移除登记。
local clearWaitingSlot = function(state, slot)
    ssleep(.4)
    if waitingZoneOccupied(state, slot) then
        ssleep(.4)
        if waitingZoneOccupied(state, slot) then return false end
    end
    waitingZoneDrop(state, slot)
    return true
end

--- 普通购买、三选一和合成共用同一套起点。返回值表示新棋子是否已上场。
local deployBought = function(state, from, 格子Index, keep)
    local origin = 整备区[from]
    if not origin then
        log("未找到待部署格，跳过本次部署")
        return false
    end
    if state.bossRound then origin = { origin[1] + scale(60), origin[2] } end

    local tile = state.已部署格子Points[格子Index]
    log("从待部署格", from, "部署到场上格", 格子Index)
    swipe_slow(origin, tile)
    if not appear("卫戍协议选择朝向", 1, .05) then
        log("未进入朝向选择，保留待部署棋子")
        return false
    end
    deploy0(tile, "右")
    if not appear("卫戍协议战斗准备就绪", 2, .1) then
        log("朝向确认后未返回商店，跳过出售")
        return false
    end
    if clearWaitingSlot(state, from) then return true end

    local old = state.已部署格子[格子Index]
    if keep and old then
        waitingZonePut(state, from, old.name, old.star, old.bonds)
        local counts = old.star == 2 and state.waitingZone2Star or state.waitingZone1Star
        counts[old.name] = (counts[old.name] or 0) + 1
        log("整备区保留", old.name, keep, "格位", from)
        return true
    end

    -- 即使本地把目标格记为空，实际换人后旧棋子仍会回到起点。再次上场会把新棋子换回来。
    log("尝试出售换下的棋子，待部署格", from)
    swipe_slow(origin, point["卫戍协议右下角"])
    if clearWaitingSlot(state, from) then
        log("已售出换下的棋子，待部署格", from)
    else
        -- 原格也可能是新干员自带的召唤物。只尝试出售一次，剩余占位不参与同名合成。
        state.waitingZoneSlots[from] = { unknown = true }
        log("待部署格仍有占位，不再出售", from)
    end
    return true
end

--买到的干员入整备区并检查三合一;合成时场上最左上方部署的同名1星原地变2星、其余同名1星撤下,
--返回"field"=2星已自动落场无需拖拽 / "waitingZone"=场上没有同名1星,2星落整备区需要拖部署 / nil=没合成
local addAndMerge = function(state, card)
    local name = card.name
    state.waitingZone1Star[name] = (state.waitingZone1Star[name] or 0) + 1
    local fieldSame = fieldSameCount(state, name)
    log("整备区1星数量", state.waitingZone1Star[name], "场上数量", fieldSame)
    local required = mergeSize(card)
    if state.waitingZone1Star[name] + fieldSame < required then return end
    --选位:最左上方部署的同名1星(Points={x,y},先比y取上排,同排再比x取最左)
    local firstGrid
    for 格子Index, oper in ipairs(state.已部署格子) do
        if oper and oper.star == 1 and oper.name == name then
            if not firstGrid then
                firstGrid = 格子Index
            else
                local pos, bestPos = state.已部署格子Points[格子Index], state.已部署格子Points[firstGrid]
                if pos[2] < bestPos[2] or (pos[2] == bestPos[2] and pos[1] < bestPos[1]) then firstGrid = 格子Index end
            end
        end
    end
    local consumed = required - fieldSame
    state.waitingZone1Star[name] = state.waitingZone1Star[name] - consumed
    if state.waitingZone1Star[name] <= 0 then state.waitingZone1Star[name] = nil end
    --逐格登记同步:合成吃掉整备区consumed张同名1星,最靠前的那格留给2星;
    --场上有同名1星时2星落场不占整备区,整备区被吃掉的格全部清掉
    local sameSlots = waitingZoneSameSlots(state, name, 1)
    if firstGrid then
        for k = 1, math.min(consumed, #sameSlots) do waitingZoneDrop(state, sameSlots[k]) end
        local keepRank = state.已部署格子[firstGrid].rank
        for 格子Index, oper in ipairs(state.已部署格子) do
            if oper and oper.star == 1 and oper.name == name and 格子Index ~= firstGrid then
                state.已部署格子[格子Index] = false
            end
        end
        state.已部署格子[firstGrid] = {
            name = name,
            star = 2,
            prof = card.prof,
            core = card.core,
            bonds = card.bonds,
            level = card.level,
            rank = keepRank
        }
        log("合成:" .. name .. "→2星(自动落场)")
        return "field"
    end
    if #sameSlots > 0 then
        waitingZonePut(state, sameSlots[1], name, 2, card.bonds)
        for k = 2, math.min(consumed, #sameSlots) do waitingZoneDrop(state, sameSlots[k]) end
    end
    state.waitingZone2Star[name] = (state.waitingZone2Star[name] or 0) + 1
    log("合成:" .. name .. "→2星(整备区)")
    return "waitingZone"
end

--2星落在整备区(场上没有同名1星时)才需要拖部署:部署到同类空格;没空格就留在整备区等后续
local deployStar2 = function(state, card, data)
    local 格子Index = findFree格子(state, card.格子Kind)
    if not 格子Index then return end
    if state.mode == "独立模拟" then
        local team = formation(state, data)
        if team.field[card.name] or (card.core and team.core >= 3) then return end
        if hasReserveEffect(data, { name = card.name, star = 2 }) then return end
    end
    ssleep(1) --等合成撤人动画
    -- 二星只从合成登记格拖出，占用末尾可能是其他干员。
    local from = waitingZoneSameSlots(state, card.name, 2)[1]
    if from and not waitingZoneOccupied(state, from) then ssleep(.5) end
    if not from or not waitingZoneOccupied(state, from) then
        log("未找到2星待部署格，跳过部署:" .. tostring(card.name))
        return
    end
    if deployBought(state, from, 格子Index) then
        local name = card.name
        state.rank = (state.rank or 0) + 1
        state.已部署格子[格子Index] = {
            name = name,
            star = 2,
            prof = card.prof,
            core = card.core,
            bonds = card.bonds,
            level = card.level,
            rank = state.rank
        }
        state.waitingZone2Star[name] = (state.waitingZone2Star[name] or 1) - 1
        if state.waitingZone2Star[name] <= 0 then state.waitingZone2Star[name] = nil end
        log("部署2星:" .. tostring(card.name))
    end
end

--- 普通购买和免费三选一共用部署及换人登记。极速模拟还需要复核批量计划中的旧占位。
local function deployPick(state, pick, landingGrid)
    local card, index = pick.card, pick.格子Index
    local old = state.已部署格子[index]
    if old and not (pick.overwrite and (state.mode == "独立模拟" or replaceable(old))) then
        index = findFree格子(state, card.格子Kind)
    end
    if not index then return end
    if not deployBought(state, landingGrid, index, pick.keep) then
        log("部署失败", card.name)
        return
    end
    state.rank = (state.rank or 0) + 1
    state.已部署格子[index] = {
        name = card.name,
        star = 1,
        prof = card.prof,
        core = card.core,
        bonds = card.bonds,
        level = card.level,
        rank = state.rank,
    }
    local remaining = (state.waitingZone1Star[card.name] or 1) - 1
    state.waitingZone1Star[card.name] = remaining > 0 and remaining or nil
end

--合成后右起三个卡位为免费奖励。沿用各模式的选人和部署策略，领取后也可能再次合成。
local choose = function(state, data)
    for _ = 1, 3 do
        ssleep(2) --等合成动画+自动刷新+3选1出现
        local options = {}
        for slotIndex = 1, 3 do
            options[slotIndex] = analyzeCard(data, slotIndex, {}, true) --3选1背景不同,跳过边框比色只按名称识别
        end
        log(options)
        local plan = buildPlan(options, state, data, true)
        local pick = plan[1] or { card = options[1] } --三个都不值得买时也随便选一个,别让3选1卡住商店
        local card = pick.card
        local slotPoint = point["卫戍协议商店卡位列表" .. card.slot]
        local clickPos = { slotPoint[1] + scale(116), scale(930) }
        local beforeSlots = waitingZoneSlots(state)
        tap(clickPos)
        ssleep(.5)
        tap(clickPos)
        ssleep(1)
        log("三选一:" .. tostring(card.name) .. (card.core and "(核心)" or ""))
        --落位:三合一腾出的空位由最靠前的补上,不一定是占用末尾,按快照差异找新出现的格子;
        --合成时新卡被吃掉不会有新格,且merge分支用不到landingGrid,不用等
        local landingGrid
        if not willMerge(state, card) then
            for _ = 1, 4 do
                landingGrid = waitingZoneNewSlot(state, beforeSlots)
                if landingGrid then break end
                ssleep(.5)
            end
            if not landingGrid then
                log("三选一未识别到新增待部署格，跳过部署:" .. tostring(card.name))
                break
            end
            waitingZonePut(state, landingGrid, card.name, 1, card.bonds)
        end
        local merge = addAndMerge(state, card)
        if merge == "waitingZone" then
            deployStar2(state, card, data)
        elseif not merge and pick.action == "deploy" then
            deployPick(state, pick, landingGrid)
        end
        if not merge then break end --拿走的干员没触发合成,不会再出3选1
    end
end

--执行规划:返回 "progress" 有购买 / "none" 没买成 / "changed" 合成后卡栏刷新 / "retry" 跳过失败卡位重选
local execute = function(plan, state, data, failedSlots)
    local bought = false
    log("plan:", plan)
    for _, pick in ipairs(plan) do
        local card = pick.card
        local ok, landingGrid = buyCard(card, state)
        if ok then
            bought = true
            local name = card.name
            if state.mode == "独立模拟" then
                state.purchases[name] = (state.purchases[name] or 0) + 1
            end
            local merge = addAndMerge(state, card)
            if merge then
                --2星合成:场上没有同名1星时2星落整备区需要拖部署;商店随后自动刷新一次出现3选1,
                --剩余计划的卡位已被刷新作废,处理完3选1就返回让外层重新扫描
                if merge == "waitingZone" then
                    deployStar2(state, card, data)
                end
                choose(state, data)
                return "changed"
            elseif pick.action == "deploy" then
                deployPick(state, pick, landingGrid)
            end
        else
            failedSlots[card.slot] = true
            if state.mode == "独立模拟" then return "retry" end
        end
    end
    return bought and "progress" or "none"
end

-- 升级商店:先确认屏幕上是当前等级(罗马数字出现),再对升级卡打一对双击,点完就算升上一本;
--不靠升完之后识别下一级:升到新等级后若下一级买不起,升级卡会变灰读不到,会误判没升成
local upgradeShop = function(mode, currentLevel)
    local key = shopLevelKey(mode, currentLevel)
    if not appear(key, 3) then
        log("升本取消:当前" .. currentLevel .. "本的罗马数字没出现")
        return false
    end
    tap(key)
    ssleep(.5)
    tap(key)
    ssleep(.5)
    log("升本到" .. currentLevel + 1 .. "本")
    return true
end

--卡位状态签名(徽章金/徽章灰/空槽/背景),用于判定刷新是否生效(徽章颜色稳定,无金光闪烁噪声)
local makeSignature = function(cardCount)
    local sigParts = {}
    for slotIndex = 1, cardCount - 1 do
        sigParts[slotIndex] = slotBuyable(slotIndex) and "1" or
            (badgeColor(slotIndex, badgeGray) and "2" or (slotColor(slotIndex, borderEmpty) and "3" or "0"))
    end
    return table.concat(sigParts)
end

--刷新商店(费1):一直点刷新,直到刷新按钮变灰(买不起)为止,不做硬次数限制;
--刷没刷动仍用"卡位签名或首个亮槽卡名变化"判定(全亮商店签名可能巧合相同,以卡名为准);
--刷新生效后若所有干员卡位都不可买(刷不出买得起的卡),按钮没灰也返回false收手;
--刷不动且按钮没变灰(比色失效兜底)时两者都不变,返回false收手
local refresh = function(state, cardCount, cards)
    local prevSig = makeSignature(cardCount)
    local checkSlot, oldName
    for _, card in ipairs(cards) do
        if card.buyable and card.name and card.name ~= "" then
            checkSlot, oldName = card.slot, card.name
            break
        end
    end
    for _ = 1, 2 do
        tap("卫戍协议刷新按钮")
        state.refreshCount = state.refreshCount + 1
        ssleep(.8)
        if findOne("卫戍协议刷新按钮灰") then
            log("刷新按钮已灰,停止刷新(本回合共" .. state.refreshCount .. "次)")
            return false
        end
        local newSig = makeSignature(cardCount)
        if newSig ~= prevSig or (checkSlot and ocro("卫戍协议商店名称列表" .. checkSlot) ~= oldName) then
            log("刷新第" .. state.refreshCount .. "次")
            for slotIndex = 1, cardCount - 1 do --最后一位固定是装备,只看干员卡位
                if slotBuyable(slotIndex) then return true end
            end
            log("刷新后所有干员都不可买,停止刷新(本回合共" .. state.refreshCount .. "次)")
            return false
        end
    end
    log("刷新无效(按钮未灰但卡栏没变)")
    return false
end

--模拟一轮商店:升本到本回合目标等级→按优先级买/部署→刷新循环,刷新按钮变灰(金币花光)就收手
autochess.商店购买 = function(state, data, round)
    local mode = 模拟模式[state.mode or "极速模拟"]
    if state.mode == "独立模拟" then state.purchases = state.purchases or {} end
    state.bossRound = mode.首领回合[round] == true
    log(state)
    local targets = mode.回合目标等级
    local target = math.min(targets[math.min(round, #targets)], #mode.商店卡片数量)
    if state.level < target then --后续要写成判断金额再升级更加智能一些
        --只信屏幕上读到的等级:读不到(升级卡买不起变灰/被遮挡)时本回合不升,沿用上次等级,下一回合再试
        local shown = readLevel(mode, state.level)
        if shown then
            if shown ~= state.level then log("本数校准:" .. state.level .. "→" .. shown) end
            state.level = shown
            while state.level < target and upgradeShop(mode, state.level) do
                state.level = state.level + 1
            end
        else
            log("读不到升级卡等级(买不起变灰/被遮挡),本回合不升本")
        end
    end
    local cardCount = mode.商店卡片数量[state.level]
    log.debug("商店等级: ", state.level, "本回合目标", target, "卡片数量", cardCount)

    if state.mode ~= "独立模拟" and not anyFree格子(state) and waitingZoneRecognize(state) >= waitingZoneLimit then
        log("商店已满载,跳过购买")
        return
    end

    local failedSlots = {}
    for _ = 1, 25 do
        ssleep(.3)
        local occupied = state.mode == "独立模拟" and benchOccupancy(state)
        if occupied and occupied >= #整备区 then return end
        local cards = {}
        for slotIndex = 1, cardCount - 1 do --最后一位固定是装备,其余都是干员
            cards[slotIndex] = analyzeCard(data, slotIndex, failedSlots)
        end
        log("cards:", cards)
        if state.mode ~= "独立模拟" then
            local _, coreCount = fieldCoreNames(state)
            log.debug("场上精准不同名:" .. coreCount .. "/3")
        end
        local result = "none"
        local plan = buildPlan(cards, state, data, false, occupied)
        if #plan > 0 then
            result = execute(plan, state, data, failedSlots)
            if result == "changed" then failedSlots = {} end
        end
        if result == "none" then
            if refresh(state, cardCount, cards) then
                failedSlots = {}
            else
                log("商店收手:本回合刷新" .. state.refreshCount .. "次")
                return
            end
        end
    end
    log("商店动作步数用尽")
end

autochess.卫戍协议进入 = function()
    path.跳转("首页")
    ssleep(.2)
    tap("面板作战")
    if not appear("主页") then return false end
    if not wait(function()
            if findOne("终端卫戍协议选中") then return true end
            tap("终端卫戍协议入口")
        end, 5) then
        return false
    end
    if not wait(function()
            if findOne("卫戍协议首页") then return true end
            tap("终端卫戍协议进入")
            ssleep(.2)
        end, 25) then
        return false
    end
    log("卫戍协议进入成功")
    --ssleep(1)
    if appear("阿米娅", 1) then
        if not autochess.卫戍协议教程() then
            return false
        end
        autochess.自动借人()
    end
end

autochess.卫戍协议教程 = function()
    log("卫戍协议教程")
    if not wait(function()
            if findOne("卫戍协议选配助战") or findOne("卫戍协议借助战") then return true end
            if findOne("卫戍协议准备就绪") then
                tap("卫戍协议战斗准备就绪")
                ssleep(.3)
                if findOne("卫戍协议金币清零确定") then
                    tap("卫戍协议金币清零勾")
                    ssleep(.1)
                    tap("卫戍协议金币清零确定")
                end
            end
            if findOne("卫戍协议教程放人黄点") then
                log("发现教程放人黄点")
                -- 放第一个人
                swipe_slow(整备区[1], map2[4][3])
                deploy0(map2[4][3], "上")
                -- 放第二个人
                swipe_slow(整备区[1], map2[3][3])
                deploy0(map2[3][3], "右")
            end
            if findOne("卫戍协议教程放装备黄点") then
                log("发现教程放装备黄点")
                swipe_slow(装备区[1], map2[4][3])
            end
            tap("卫戍协议右下角")
            ssleep(.1)
            tap("卫戍协议物资调配处")
            ssleep(.1)
            tap("卫戍协议准备就绪")
            ssleep(.1)
            tap("卫戍协议物资调配处第一个干员")
            ssleep(.1)
            tap("卫戍协议物资调配处道具")
            ssleep(.1)
            for i = 1, #point.卫戍协议教程列表 do
                tap("卫戍协议教程列表" .. i)
                ssleep(.1)
            end
            tap("卫戍协议战斗准备就绪")
            ssleep(.1)
            tap("卫戍协议战斗准备就绪")
            ssleep(.1)
            tap("卫戍协议战斗准备就绪")
            ssleep(.1)
            tap("卫戍协议战斗准备就绪")
            ssleep(.1)
        end, 60 * 18, 1) then --教程大概10分钟
        log("尝试过教程失败，卡住超过了10s，准备重启游戏")
        exec('su root am force-stop  ' .. appid)
        return false
    end
    return true
end

autochess.借人 = function()
    local res = findOne("卫戍协议去借用")
    log.debug("去借用识别结果", res)
    while findOne("卫戍协议去借用") do
        local res = findOne("卫戍协议去借用")
        log.debug("去借用识别结果", res)
        wait(function()
            tap(res)
            log.info("点击去借用")
            appear("卫戍协议借人更新", 2)
            ssleep(3)
            disappear("正在提交反馈至神经", network_timeout)
            if findOne("卫戍协议借人空") then
                back()
            else
                tap("卫戍协议借人空")
                ssleep(3)
                disappear("正在提交反馈至神经", network_timeout)
                return true
            end
        end, 30, .5)
    end
    return true
end

autochess.自动借人 = function()
    if not findOne("卫戍协议首页") then
        autochess.卫戍协议进入()
    end
    if not appear("卫戍协议首页", 5) then return end
    ssleep(.2)
    tap("卫戍协议物资调配处")
    disappear("卫戍协议首页", 3)
    appear("卫戍协议选配助战", 3)
    ssleep(.2)
    tap("卫戍协议选配助战")
    disappear("卫戍协议选配助战", 3)
    ssleep(.2)
    for i = 1, 10 do
        autochess.借人()
        swipe_slow(point["卫戍协议借人翻页起点"], point["卫戍协议借人翻页终点"], 0.5)
    end
end

autochess.卫戍协议放弃 = function()
    appear("卫戍协议放弃模拟", 60)
    ssleep(.5)
    tap("卫戍协议放弃模拟")
    ssleep(.5)
    tap("卫戍协议金币清零确定")
    if not wait(function()
            tap("卫戍协议准备就绪")
            ssleep(2)
            disappear("正在提交反馈至神经", network_timeout)
            if findOne("卫戍协议首页") then
                log("卫戍协议一轮循环结束")
                return true
            end
        end, 30, 1) then
        log("可能是卡住了,点一下返回首页")
        tap("卫戍协议准备就绪")
    end
end

autochess.卫戍协议奖励 = function()
    if not findOne("卫戍协议首页") then
        autochess.卫戍协议进入()
    end
    if not appear("卫戍协议首页", 5) then return end
    ssleep(.2)
    if findOne("卫戍协议关键目标红点") then
        tap("卫戍协议关键目标")
        appear("卫戍协议奖励一键领取", 2)
        tap("卫戍协议奖励一键领取")
        appear("获得物资", 5)
        ssleep(.1)
        tap("卫戍协议奖励一键领取")
        log("卫戍协议奖励已领取")
    else
        return
    end
end

autochess.卫戍协议循环 = function()
    log("卫戍协议循环")

    if not findOne("卫戍协议首页") then
        autochess.卫戍协议进入()
    end
    if not appear("卫戍协议首页", 5) then return end
    if findOne("卫戍协议放弃模拟") then
        return autochess.卫戍协议放弃()
    end
    if findOne("卫戍协议等级max") then
        log("卫戍协议等级已满")
        captureqqimagedeliver("INFO", "卫戍协议等级已满", "卫戍协议等级已满")
        return true
    end
    if not wait(function()
            if findOne("卫戍协议个人模拟") then return true end
            tap("卫戍协议个人模拟")
            ssleep(.1)
        end, 2) then
        return false
    end

    tap("卫戍协议极速模拟")
    disappear("卫戍协议首页", 3)
    appear("卫戍协议开始模拟", 3)
    ssleep(.2)
    tap("卫戍协议开始模拟")

    if not wait(function()
            if findOne("卫戍协议选择分队") then return true end
            tap("卫戍协议准备就绪")
        end, 10, 1) then
    end
    ssleep(.5)
    tap("卫戍协议选择血最多分队")
    ssleep(2)
    wait(function()
        tap("卫戍协议准备就绪")
    end, 5, 1)
    ssleep(10)
    appear("卫戍协议战斗准备就绪", 40)
    log("卫戍协议进入第一回合战斗")

    for i = 1, 8 do
        if appear("卫戍协议战斗准备就绪", 65) then
            ssleep(.1)
            log("第" .. i .. "回合")
            if i == 1 or i == 2 or i == 3 then
                local 方向 = { "上", "右", "右", "上", "右", "上", "右", "右", "上" }
                for j = 1, 3 do
                    local n = j + i * 3 - 3
                    local 格子 = map2[格子序号[n][1]][格子序号[n][2]]
                    tap("卫戍协议购买列表" .. j)
                    ssleep(.2)
                    tap("卫戍协议购买列表" .. j)
                    ssleep(.8)
                    swipe_slow(整备区[1], 格子)
                    deploy0(格子, 方向[n])
                    ssleep(.2)
                end
            end
            tap("卫戍协议战斗准备就绪")
            ssleep(.5)
            if appear("卫戍协议金币清零确定") then
                tap("卫戍协议金币清零勾")
                ssleep(.1)
                tap("卫戍协议金币清零确定")
            end
            ssleep(15)
        end
        if findOne("卫戍协议返回主页") then
            log("卫戍协议战斗失败")
            ssleep(.2)
            tap("卫戍协议返回主页")
            return true
        end
    end
    appear("卫戍协议战斗准备就绪", 60)
    tap("卫戍协议战斗返回")
    ssleep(.5)
    tap("卫戍协议金币清零确定")
    ssleep(8)
    autochess.卫戍协议放弃()
end

autochess.卫戍协议极速模拟通关循环 = function()
    log("卫戍协议极速模拟通关循环")

    --购买识别数据:盟约/干员/装备(autochess_data.json),职业(character_type_list.json)并入干员信息,
    --TRAP/TOKEN是装置召唤物丢弃,池外真干员只留职业;读不到时退化成纯OCR盟约识别
    --(声明需在goto之前,否则goto relink会跳进局部变量作用域)
    local data = { operators = {}, items = {}, bonds = {} }
    local readOk, readRet = pcall(JsonDecode, readFile("autochess_data.json"))
    if readOk and readRet then
        data.operators = readRet.operators or {}
        data.items = readRet.items or {}
        for _, v in pairs(data.operators) do
            for bondName in pairs(v.bonds or {}) do data.bonds[bondName] = true end
        end
    end
    readOk, readRet = pcall(JsonDecode, readFile("character_type_list.json"))
    if readOk and readRet then
        for opName, prof in pairs(readRet) do
            if prof ~= "TRAP" and prof ~= "TOKEN" then
                local info = data.operators[opName]
                if info then
                    info.prof = prof
                else
                    data.operators[opName] = { prof = prof }
                end
            end
        end
    end

    local state = { -- state:回合内共享状态
        mode = "极速模拟",
        level = 1, -- 商店等级
        refreshCount = 0, -- 刷新次数
        rank = 0, -- 部署次序
        已部署格子 = {}, -- 已经部署的格子站位
        已部署格子Points = {}, -- 各格坐标
        已部署格子Kinds = {}, -- 各格坐标与类别(近/远/医)
        waitingZone1Star = {}, -- 整备区1星
        waitingZone2Star = {}, -- 整备区2星
        waitingZoneSlots = {} -- 整备区逐格: [格位]={name,star},定位合成后2星的位置
    }
    初始化部署格子(state, 极速模拟部署方案)

    if not findOne("卫戍协议首页") then
        autochess.卫戍协议进入()
    end
    if not appear("卫戍协议首页", 5) then return end
    if findOne("卫戍协议放弃模拟") then
        return autochess.卫戍协议放弃()
    end
    if findOne("卫戍协议等级max") then
        log("卫戍协议等级已满")
        captureqqimagedeliver("INFO", "卫戍协议等级已满", "卫戍协议等级已满")
        return true
    end
    if not wait(function()
            if findOne("卫戍协议个人模拟") then return true end
            tap("卫戍协议个人模拟")
            ssleep(.1)
        end, 2) then
        return false
    end

    tap("卫戍协议极速模拟")
    disappear("卫戍协议首页", 3)
    appear("卫戍协议开始模拟", 3)
    ssleep(.2)
    tap("卫戍协议开始模拟")
    appear("卫戍协议准备就绪", 10)
    ssleep(.2)
    tap("卫戍协议准备就绪")
    disappear("卫戍协议准备就绪", 3)
    appear("卫戍协议选择分队", 10)
    ssleep(.4)
    log("寻找没有角标的分队")
    local team_x, team_y = findNoBadgeTeam()
    if not team_x then
        log("第一页没有找到没有角标的分队")
        tap("卫戍协议分队滚动条中间")
        ssleep(.5)
        team_x, team_y = findNoBadgeTeam()
        if not team_x then
            log("第二页没有找到没有角标的分队2")
        end
    end

    if team_x and team_y then
        tap({ team_x, team_y })
    else
        tap("卫戍协议选择血最多分队")
    end
    ssleep(2)
    wait(function()
        tap("卫戍协议准备就绪")
    end, 5, .8)
    ssleep(10)
    appear("卫戍协议战斗准备就绪", 40)
    log("卫戍协议进入第一回合战斗")

    for roundNo = 1, 9 do
        if appear("卫戍协议战斗准备就绪", 65) then
            ssleep(.1)
            log("第" .. roundNo .. "回合")
            state.refreshCount = 0

            ssleep(1) --等卡栏展开动画
            local shopOk, shopErr = pcall(autochess.商店购买, state, data, roundNo)
            if not shopOk then
                log("商店购买异常:" .. tostring(shopErr))
            end

            wait(function()
                tap("卫戍协议战斗准备就绪")
                ssleep(.5)
                if appear("卫戍协议金币清零确定") then
                    tap("卫戍协议金币清零勾")
                    ssleep(.1)
                    tap("卫戍协议金币清零确定")
                end
            end, 4, 0.3)
            ssleep(15)
        end
        if findOne("卫戍协议返回主页") then
            ssleep(.2)
            tap("卫戍协议结算返回主页")
            ssleep(1)
            return true
        end
    end

    if wait(function()
            if findOne("卫戍协议结算返回主页") then
                ssleep(.2)
                tap("卫戍协议结算返回主页")
                ssleep(.5)
            end
            if findOne("卫戍协议首页") then return true end
        end, 120, 1) then
        return true
    end
    log("未等到通关结算页,按中途退出处理")
    tap("卫戍协议战斗返回")
    ssleep(.5)
    tap("卫戍协议金币清零确定")
    ssleep(8)
    return autochess.卫戍协议放弃()
end

--- 可传入当前规程等级，仅用于过滤未开放的盟约，游戏内仍沿用已选规程。
autochess.卫戍协议独立模拟通关循环 = function(规程等级)
    log("卫戍协议独立模拟尝试通关循环")

    --购买识别数据:盟约/干员/装备(autochess_data.json),职业(character_type_list.json)并入干员信息,
    --TRAP/TOKEN是装置召唤物丢弃,池外真干员只留职业;读不到时退化成纯OCR盟约识别
    --(声明需在goto之前,否则goto relink会跳进局部变量作用域)
    local data = { operators = {}, items = {}, bonds = {} }
    local readOk, readRet = pcall(JsonDecode, readFile("autochess_data.json"))
    if readOk and readRet then
        data.season = readRet.season
        data.operators = readRet.operators or {}
        data.items = readRet.items or {}
        for _, v in pairs(data.operators) do
            for bondName in pairs(v.bonds or {}) do data.bonds[bondName] = true end
        end
    end
    readOk, readRet = pcall(JsonDecode, readFile("character_type_list.json"))
    if readOk and readRet then
        for opName, prof in pairs(readRet) do
            if prof ~= "TRAP" and prof ~= "TOKEN" then
                local info = data.operators[opName]
                if info then
                    info.prof = prof
                else
                    data.operators[opName] = { prof = prof }
                end
            end
        end
    end

    local state = { -- state:回合内共享状态
        mode = "独立模拟",
        purchases = {}, -- 整局按名字累计付费购买次数，不随售出、合成清零
        level = 1, -- 商店等级
        refreshCount = 0, -- 刷新次数
        rank = 0, -- 部署次序
        已部署格子 = {}, -- 已经部署的格子站位
        已部署格子Points = {}, -- 各格坐标
        已部署格子Kinds = {}, -- 各格坐标与类别(近/远/医)
        waitingZone1Star = {}, -- 整备区1星
        waitingZone2Star = {}, -- 整备区2星
        waitingZoneSlots = {} -- 整备区逐格: [格位]={name,star},定位合成后2星的位置
    }

    if not findOne("卫戍协议首页") then
        autochess.卫戍协议进入()
    end
    if not appear("卫戍协议首页", 5) then return end
    if findOne("卫戍协议放弃模拟") then
        return autochess.卫戍协议放弃()
    end
    if not wait(function()
            if findOne("卫戍协议个人模拟") then return true end
            tap("卫戍协议个人模拟")
            ssleep(.1)
        end, 2) then
        return false
    end

    tap("卫戍协议独立模拟")
    disappear("卫戍协议首页", 3)
    appear("卫戍协议开始模拟", 3)
    ssleep(.2)
    loadIndependentRules(data, 规程等级 or readRegulation())
    tap("卫戍协议开始模拟")
    appear("卫戍协议准备就绪", 10)
    ssleep(.2)
    tap("卫戍协议准备就绪")
    disappear("卫戍协议准备就绪", 3)
    appear("卫戍协议选择分队", 10)
    ssleep(.4)
    log("寻找没有角标的分队")
    local team_x, team_y = findNoBadgeTeam()
    if not team_x then
        log("第一页没有找到没有角标的分队")
        tap("卫戍协议分队滚动条中间")
        ssleep(.5)
        team_x, team_y = findNoBadgeTeam()
        if not team_x then
            log("第二页没有找到没有角标的分队2")
        end
    end

    if team_x and team_y then
        tap({ team_x, team_y })
    else
        tap("卫戍协议选择血最多分队")
    end
    ssleep(2)
    wait(function()
        tap("卫戍协议准备就绪")
    end, 5, .8)
    ssleep(10)
    -- 道具补给不占回合。第 14 回合后可能直接结算，也可能进入隐藏关。
    local function isSettlement()
        return findOne("卫戍协议结算返回主页") or findOne("卫戍协议返回主页")
    end

    local function waitForPreparation()
        if isSettlement() then return "结算" end
        if findOne("卫戍协议首页") then return "首页" end
        if findOne("卫戍协议道具补给") then
            log("道具补给")
            ssleep(.2)
            for i = 1, 3 do
                log.debug("第", i, "个道具", ocro("卫戍协议道具补给名称ocr范围列表" .. i))
            end
            tap("卫戍协议道具补给选择列表1")
            ssleep(.5)
            tap("卫戍协议道具补给确认选择列表1")
            ssleep(1.5)
        elseif findOne("卫戍协议战斗准备就绪") then
            return "准备"
        end
    end

    for roundNo = 1, 15 do
        local phase = wait(waitForPreparation, 120, .3)
        if phase == "首页" then return true end
        if phase == "结算" then break end
        if phase ~= "准备" then
            log("未等到第" .. roundNo .. "回合准备，检查结算页")
            break
        end

        log("第" .. roundNo .. "回合")
        state.refreshCount = 0
        ssleep(1) --等卡栏展开动画
        if roundNo == 1 and not 加载独立部署方案(state) then return false end
        local shopOk, shopErr = pcall(autochess.商店购买, state, data, roundNo)
        if not shopOk then
            log("商店购买异常:" .. tostring(shopErr))
        end

        wait(function()
            tap("卫戍协议战斗准备就绪")
            ssleep(.5)
            if appear("卫戍协议金币清零确定") then
                tap("卫戍协议金币清零勾")
                ssleep(.1)
                tap("卫戍协议金币清零确定")
            end
        end, 4, 0.3)
        ssleep(15)
    end

    if wait(function()
            if isSettlement() then
                ssleep(.2)
                tap("卫戍协议结算返回主页")
                ssleep(.5)
            end
            if findOne("卫戍协议首页") then return true end
        end, 120, 1) then
        return true
    end
    log("未等到通关结算页,按中途退出处理")
    tap("卫戍协议战斗返回")
    ssleep(.5)
    tap("卫戍协议金币清零确定")
    ssleep(8)
    return autochess.卫戍协议放弃()
end
