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
        测试医疗位兼容远程 = false, -- 各回合均可用，远程空位用完后优先于第二近战位。改为 false 关闭。
        测试第二近战位兼容远程 = true, -- 第 9 回合起，远程格满后可用近战[2]。改为 false 关闭。
        首领回合 = { [14] = true, [15] = true },
        -- 升至 2～5 本的初始费用分别为 5、8、11、12 金，前期优先留钱买干员。
        回合目标等级 = { 1, 1, 2, 2, 3, 3, 3, 4, 4, 4, 5 },
        --回合目标等级 = { 1, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 5, 6 },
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

-- 无 OCR 版的固定部署顺序。
local 格子序号 = {
    { 4, 4, 朝向 = "上" }, { 3, 3 }, { 3, 2 },
    { 4, 2, 朝向 = "上" }, { 3, 1 }, { 4, 3, 朝向 = "上" },
    { 3, 4 }, { 4, 1 }, { 4, 2, 朝向 = "上" },
}


-- ===== 卫戍协议商店识别购买/部署 =====
-- 每回合按模式和等级选卡栏布局，卡位从右往左编号。
-- 名称OCR查 autochess_data.json 的盟约和部署位置、character_type_list.json 的职业,名字对不上时OCR盟约区兜底。
-- 极速模拟沿用精准优先的批量计划。独立模拟逐张比较场上盟约、近战、医疗和整备收益。
-- 独立模拟合成时优先保留装备多的场上同名一星位置，同数先上后左。场上没有同名一星时才落整备区。
-- 合成后右起三个卡位出现免费奖励，选人沿用当前模式的策略。
-- 升本按各模式的回合目标逐本升，没升到时后续回合接着补升。
-- 刷新费 1，回合结束金币清零。独立模拟刷新后没有买得起的目标时，检查灰卡并按需冻结。

--- 所有部署格都可写成 {列, 行, 朝向 = "下"}，可选上、下、左、右，省略时朝右。
--- 极速模拟固定站位，按原顺序先上路、后下路。
local 极速模拟部署方案 = {
    近战 = { { 8, 1 }, { 8, 3 } },
    医疗 = { 6, 2 },
    远程 = { { 7, 2 }, { 7, 3 }, { 7, 1 }, { 6, 1 }, { 8, 2 } },
    召唤物 = { { 9, 4 }, { 8, 4 } },
}

--- 干员、盟约是独立模拟的选位倾向。其他精准先去没有指定干员的精准格。
--- 独立模拟首领回合棋盘坐标 {列, 行}，从 0 开始。各类按上场顺序排列，默认朝右。
--- 召唤物优先选第 8、9 列空闲道路，避开八个主力位、远程备选和工事。
--- 备选远程留给人事部文档。
local 独立模拟首领部署方案 = {
    m01 = {
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 7, 3, 盟约 = "灵巧" },
            { 7, 1, 盟约 = "灵巧" }, { 6, 1 }, { 8, 2 },
        },
        远程备选 = { 5, 1 },
        召唤物 = { { 9, 4 }, { 8, 4 } },
    },
    m02 = { -- 下路沿第 9 列上行，从第 2 行拐入。
        近战 = { { 8, 2 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 7, 1, 盟约 = "精准" },
            { 6, 1, 盟约 = "精准" }, { 5, 2 }, { 6, 3 },
        },
        远程备选 = { 5, 1 },
        召唤物 = { { 9, 4 }, { 5, 4 } },
    },
    m03 = { -- 左侧两个远程位使用第 5 列，避开左下射击台。
        近战 = { { 8, 4 }, { 6, 3 } },
        医疗 = { 6, 4 },
        远程 = {
            { 7, 3, 盟约 = "精准" }, { 8, 3, 盟约 = "精准" },
            { 7, 4, 干员 = "空弦", 盟约 = "精准" }, { 5, 3 }, { 5, 4 },
        },
        远程备选 = { 5, 1 },
        召唤物 = { { 9, 4 }, { 6, 2 } },
    },
    m04 = { -- 两个源石格留给最后两个远程位，第 5～9 列只剩一格给召唤物。
        近战 = { { 8, 3 }, { 8, 2 } },
        医疗 = { 6, 2 },
        远程 = {
            { 6, 3, 干员 = "空弦", 盟约 = "精准" }, { 7, 3 },
            { 5, 3, 盟约 = "精准" }, { 7, 2, 盟约 = "精准" }, { 5, 2 },
        },
        远程备选 = { 4, 3 },
        召唤物 = { { 9, 4 }, { 8, 4 } },
    },
    m05 = { -- 两路从右下汇合，沿第 7 列向上走。
        近战 = { { 7, 4 }, { 8, 4 } },
        医疗 = { 5, 3 },
        远程 = {
            { 7, 3, 盟约 = "精准" }, { 5, 4, 盟约 = "精准" },
            { 7, 2 }, { 6, 2, 干员 = "空弦", 盟约 = "精准" }, { 5, 2 },
        },
        远程备选 = { 6, 1 },
        召唤物 = { { 9, 4 }, { 7, 1, 朝向 = "下" } },
    },
    m06 = {
        近战 = { { 8, 4 }, { 7, 4 } },
        医疗 = { 6, 3 },
        远程 = {
            { 8, 3, 盟约 = "精准" }, { 6, 4 },
            { 6, 2, 盟约 = "精准" }, { 5, 4, 干员 = "空弦", 盟约 = "精准" }, { 5, 3 },
        },
        远程备选 = { 7, 2 },
        召唤物 = { { 9, 4 }, { 8, 1 } },
    },
    m09 = {
        近战 = { { 8, 4 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 6, 3, 仅高台 = true, 盟约 = "精准" }, { 7, 2, 干员 = "空弦", 盟约 = "精准" },
            { 7, 1, 盟约 = "精准" }, { 6, 1 }, { 7, 3 },
        },
        远程备选 = { 7, 4 },
        召唤物 = { { 9, 4 }, { 5, 2 } },
    },
    m10 = { -- 避开盐坨子炮瞄准的 (6, 4)。
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 7, 3, 盟约 = "精准" },
            { 7, 1, 盟约 = "精准" }, { 6, 1 }, { 8, 2 },
        },
        远程备选 = { 7, 4 },
        召唤物 = { { 9, 4 }, { 6, 3, 朝向 = "上" } },
    },
    m11 = { -- 第 8 列可用格均有主力，第 9 列不可部署。
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 8, 2 },
            { 7, 3, 盟约 = "精准" }, { 6, 3, 盟约 = "精准" }, { 7, 1 },
        },
        远程备选 = { 7, 4, 朝向 = "上" },
        召唤物 = { { 6, 1 }, { 6, 4, 朝向 = "上" } },
    },
    m12 = { -- 第 6 列中间禁用，医疗从第 7 列上方向下覆盖。
        近战 = { { 8, 4 }, { 8, 2 } },
        医疗 = { 7, 1, 朝向 = "下" },
        远程 = {
            { 7, 4, 盟约 = "精准" }, { 7, 3 },
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 5, 3, 盟约 = "精准" }, { 6, 4 },
        },
        远程备选 = { 5, 4 },
        召唤物 = { { 9, 4 }, { 5, 2 } },
    },
}

--- 普通回合前 3 轮只出下路。近战、召唤物按下路接敌顺序排列，远程从下往上填，同排按表内顺序。
--- 空弦身前位置按实际朝向计算，灵巧按两名干员的八邻域并集选位。
local 独立模拟普通部署方案 = {
    m01 = {
        近战 = { { 8, 3 }, { 8, 1 } },
        医疗 = { 6, 2 },
        远程 = {
            { 7, 2, 干员 = "空弦", 盟约 = "精准" }, { 7, 3, 盟约 = "灵巧" },
            { 7, 1, 盟约 = "灵巧" }, { 6, 1 }, { 8, 2 },
        },
        远程备选 = { 5, 1 },
        召唤物 = { { 9, 4 }, { 8, 4 } },
    },
    m02 = { -- 主力留在第 1、2 行，医疗向右覆盖第 6 列。
        近战 = { { 6, 2 }, { 6, 1 } },
        医疗 = { 4, 2 },
        远程 = {
            { 5, 2, 盟约 = "精准" }, { 3, 2, 盟约 = "精准" },
            { 4, 1, 干员 = "空弦", 盟约 = "精准" }, { 5, 1 }, { 6, 3, 朝向 = "上" },
        },
        远程备选 = { 3, 1 },
        召唤物 = { { 7, 2 }, { 7, 1 } },
    },
    m03 = { -- 两个射击台仅高台可用，上门在第 6 列转向。
        近战 = { { 6, 4 }, { 5, 3 } },
        医疗 = { 4, 3, 仅高台 = true },
        远程 = {
            { 4, 4, 干员 = "空弦", 盟约 = "精准" }, { 5, 4 }, { 7, 3, 盟约 = "精准" },
            { 3, 3, 仅高台 = true, 盟约 = "精准" }, { 5, 1, 朝向 = "下" },
        },
        远程备选 = { 3, 4 },
        召唤物 = { { 7, 4 }, { 6, 3, 朝向 = "上" } },
    },
    m04 = { -- 上门到近战前的第 9 列不可部署，两个召唤物都守下门。
        近战 = { { 8, 3 }, { 8, 2 } },
        医疗 = { 6, 2 },
        远程 = {
            { 6, 3, 干员 = "空弦", 盟约 = "精准" }, { 7, 3 },
            { 5, 3, 盟约 = "精准" }, { 7, 2, 盟约 = "精准" }, { 5, 2 },
        },
        远程备选 = { 4, 3 },
        召唤物 = { { 9, 4 }, { 8, 4 } },
    },
    m05 = { -- 两路合流后沿第 7 列北上，接着依次经过 (6, 1)、(5, 1)。
        近战 = { { 6, 1 }, { 5, 1 } },
        医疗 = { 4, 2, 仅高台 = true },
        远程 = {
            { 5, 3, 盟约 = "精准" }, { 4, 3, 仅高台 = true, 盟约 = "精准" },
            { 5, 2, 干员 = "空弦", 盟约 = "精准" }, { 6, 2 }, { 4, 1, 仅高台 = true },
        },
        远程备选 = { 5, 4 },
        召唤物 = { { 7, 2, 朝向 = "下" }, { 7, 1, 朝向 = "下" } },
    },
    m06 = { -- 医疗向下覆盖第 4 行的两名近战。
        近战 = { { 7, 4 }, { 6, 4 } },
        医疗 = { 6, 2, 朝向 = "下" },
        远程 = {
            { 5, 4, 盟约 = "精准" }, { 5, 3, 干员 = "空弦", 盟约 = "精准" },
            { 6, 3 }, { 5, 2, 仅高台 = true, 盟约 = "精准" }, { 6, 1, 仅高台 = true },
        },
        远程备选 = { 4, 4 },
        召唤物 = { { 8, 4 }, { 8, 1 } },
    },
    m09 = { -- 下路从草地绕到第 2 行，上路沿第 1 行或经第 2 行。
        近战 = { { 5, 2 }, { 5, 1 } },
        医疗 = { 3, 2 },
        远程 = {
            { 3, 3, 盟约 = "精准" }, { 5, 3, 盟约 = "精准" },
            { 4, 2 }, { 3, 1, 干员 = "空弦", 盟约 = "精准" }, { 4, 1 },
        },
        远程备选 = { 4, 4 },
        召唤物 = { { 6, 2 }, { 6, 1 } },
    },
    m10 = { -- 主力避开盐坨子炮瞄准的 (6, 4)。
        近战 = { { 6, 2 }, { 6, 1 } },
        医疗 = { 4, 2 },
        远程 = {
            { 4, 3, 盟约 = "精准" },
            { 5, 2 }, { 5, 1 }, { 4, 1, 干员 = "空弦", 盟约 = "精准" }, { 5, 3, 盟约 = "精准" },
        },
        远程备选 = { 6, 3 },
        召唤物 = { { 7, 2 }, { 7, 1 } },
    },
    m11 = { -- 医疗朝上覆盖第 2、3 行。
        近战 = { { 6, 3 }, { 6, 2, 朝向 = "上" } },
        医疗 = { 5, 4, 朝向 = "上" },
        远程 = {
            { 4, 4, 盟约 = "精准" }, { 6, 4, 盟约 = "精准" },
            { 4, 3, 仅高台 = true }, { 4, 2, 干员 = "空弦", 盟约 = "精准" }, { 5, 2 },
        },
        远程备选 = { 5, 1 },
        召唤物 = { { 7, 3 }, { 6, 1 } },
    },
    m12 = { -- 两路沿第 5 列相向接近，召唤物各守外侧一格。
        近战 = { { 5, 3, 朝向 = "下" }, { 5, 2, 朝向 = "上" } },
        医疗 = { 3, 3 },
        远程 = {
            { 4, 4, 盟约 = "精准" }, { 3, 4, 盟约 = "精准" },
            { 4, 3 }, { 3, 2, 干员 = "空弦", 盟约 = "精准" }, { 4, 2 },
        },
        远程备选 = { 4, 1 },
        召唤物 = { { 5, 4 }, { 5, 1 } },
    },
}

-- map2 坐标由不同地图共用，朝向单独保存在本局的格位上，换人时不变。
local function 部署点和朝向(xy)
    return map2[xy[1]][xy[2]], xy.朝向 or "右"
end

-- 独立模拟首领回合的静止棋盘右移半格。透视使各行宽度不同，map1 已按分辨率缩放。
local function 场上拖动起点(state, xy)
    local x, y = xy[1], xy[2]
    local origin = map1[x][y]
    if state.mode ~= "独立模拟" or not state.bossRound then return origin end
    local neighbor = (map1[x + 1] or map1[x - 1])[y]
    local half = math.floor(math.abs(neighbor[1] - origin[1]) / 2 + .5)
    return { origin[1] + half, origin[2] }
end

local function 更新部署坐标(state, index, xy)
    state.已部署格子坐标[index] = xy
    state.已部署格子Points[index], state.已部署格子朝向[index] = 部署点和朝向(xy)
    state.场上拖动起点[index] = 场上拖动起点(state, xy)
end

local function 添加部署格子(state, xy, kind)
    local index = #state.已部署格子 + 1
    state.已部署格子[index] = false
    state.已部署格子Kinds[index] = kind
    更新部署坐标(state, index, xy)
end

--- 只在本局购买前初始化一次。商店和合成按同一顺序访问八个主力格。
local function 初始化部署格子(state, plan)
    state.场上拖动起点 = {}
    state.已部署格子朝向 = {}
    state.已部署格子坐标 = {}
    for _, xy in ipairs(plan.近战) do 添加部署格子(state, xy, "近战格子") end
    for _, xy in ipairs(plan.远程) do 添加部署格子(state, xy, "远程格子") end
    添加部署格子(state, plan.医疗, "医疗格子")
    if plan.远程备选 then
        state.远程备选 = plan.远程备选
        state.远程备选格子Point, state.远程备选格子朝向 = 部署点和朝向(plan.远程备选)
    end
    -- 召唤物单独记占用，不参与干员的选位、合成和盟约计算。
    state.召唤物格子 = {}
    for i, xy in ipairs(plan.召唤物) do
        local tile, direction = 部署点和朝向(xy)
        state.召唤物格子[i] = { point = tile, 朝向 = direction }
    end
end

-- 独立模拟换阵另建目标棋盘，保留本局已解锁的第九格。
local function 初始化独立部署格子(state, plan, extra)
    state.部署方案 = plan
    state.已部署格子, state.已部署格子Kinds, state.已部署格子Points = {}, {}, {}
    初始化部署格子(state, plan)
    if extra and state.远程备选 then
        添加部署格子(state, state.远程备选, "远程格子")
        state.远程备选 = nil
    end
    for i, slot in ipairs(state.召唤物格子) do slot.坐标 = plan.召唤物[i] end
end

--- 在同一帧内比对地形，允许一个取色点被特效遮挡。多个地图命中时重新截图。
local function 识别独立地图()
    local matched
    for id in pairs(独立模拟普通部署方案) do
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
    state.普通部署方案 = 独立模拟普通部署方案[state.mapId]
    state.首领部署方案 = 独立模拟首领部署方案[state.mapId]
    log("独立模拟首回合地图", state.mapId)
    初始化独立部署格子(state, state.普通部署方案)
    return true
end

local coreBond = "精准"
local 近战职业 = { WARRIOR = true, TANK = true }
local 医疗职业 = { MEDIC = true }
local badgeList = { "FF9C1B", "8CE0CC" } --角标颜色:黄色,彩色
local badgeGold = "7C5201"               --价格徽章ring金色=可购买(实测(124,82,1),80帧抖动±3,不动画)
local badgeGray = "7F7E7B"               --价格徽章ring灰色=买不起(实测(127,126,123));
--卡边框金光是~0.5s闪烁动画(亮态黄白扫光,暗态露出底层边框),不能作可买依据
local borderSelected = "128E74"          --卡被选中待确认的边框色(18,142,116),再点一次才真正购买
local borderEmpty = "454545"             --空卡位灰板色(69,69,69),比无卡位的深色背景(约27,32,34)亮
local waitingZoneLimit = 10              --整备区共10格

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
        ["鱼"] = "幽灵鲨",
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

local function 商店道具名(data, text)
    if not text or not data.items then return end
    local name = text:gsub("%s", ""):gsub("　", "")
    if data.items[name] then return name end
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
    if name == "" or name:find("无法购买", 1, true) then return nil end
    -- 升本不会立即补齐卡位，上一档的装备可能仍在干员扫描范围内。
    if 商店道具名(data, name) then return nil end
    card.name = name
    local opName = matchOperator(data, name)
    if opName then
        local info = data.operators[opName]
        card.name = opName
        card.level = info.level
        card.prof = info.prof
        card.price = info.price
        card.upgradeCount = info.upgradeCount
        card.position = info.position
        card.bonds = info.bonds or ocrBonds(data, slotIndex)
    else
        card.bonds = ocrBonds(data, slotIndex)
    end
    return card
end

-- 按 character_table 的 position 选择地面或高台，医疗另用专属格。
-- ALL、NONE 和没有位置数据的旧卡沿用职业偏好。独立模拟的近战招募限制另行检查。
local function 格子KindOf(info, name, data)
    -- 独立模拟开放灵巧后，云迹按远程输出排位，实际落点仍须允许地面部署。
    if name == "云迹" and data.activeBonds and data.activeBonds.灵巧 then return "远程格子" end
    if info.position == "MELEE" then return "近战格子" end
    if 医疗职业[info.prof] then return "医疗格子" end
    if info.position == "RANGED" then return "远程格子" end
    return 近战职业[info.prof] and "近战格子" or "远程格子"
end

--卡片判断(readCard 只带识别结果,判断在这里补):能否购买(failedSlots 卡位直接跳过,不做名称OCR)、
--是否核心盟约、职业对应部署格;跳过商店最左侧的装备位;
-- 三选一和冻结预判会跳过可买检查。灰卡只用于预判，不传入购买流程。
local analyzeCard = function(data, slotIndex, failedSlots, skipBuyable)
    if not skipBuyable and (failedSlots[slotIndex] or not slotBuyable(slotIndex)) then
        return { slot = slotIndex, buyable = false }
    end
    local card = readCard(data, slotIndex)
    if not card then return { slot = slotIndex, buyable = false } end
    card.slot = slotIndex
    card.buyable = true
    card.core = card.bonds[coreBond] == true
    card.格子Kind = 格子KindOf(card, card.name, data)
    return card
end

--- 首领回合整备区右移半格，角标与拖动起点使用同一偏移。
local function 整备区偏移(state)
    return state.bossRound and scale(60) or 0
end

--- 罗马数字有白、青、黄等颜色，取最亮通道，避免按地图背景颜色判断占用。
local function 角标亮度(x, y)
    local rgb = tonumber(getColor(x, y), 16)
    return math.max(math.floor(rgb / 65536), math.floor(rgb / 256) % 256, rgb % 256)
end

local function 角标有占用(state, key, slot)
    local center = point[key .. slot]
    local x, y = center[1] + 整备区偏移(state), center[2]
    -- 等级框上下内沿均为半透明暗底。多查右上方，排除 m05 地砖的明暗交界。
    local dy = scale(15)
    if 角标亮度(x, y - dy) > 85 or 角标亮度(x + scale(10), y - dy) > 85 or
        角标亮度(x, y + dy) > 85 then
        return false
    end
    -- 装备角标会与场上干员重叠，核对亮色下边框，排除幽灵鲨等干员衣服上的动画高光。
    if key == "卫戍协议装备区角标列表" and 角标亮度(x, y + scale(20)) < 95 then return false end
    -- I～VI 的笔画位置不同，空地即使很暗也必须有亮笔画才能算占用。
    local dx = scale(4)
    return 角标亮度(x, y) >= 125 or 角标亮度(x - dx, y) >= 125 or 角标亮度(x + dx, y) >= 125 or
        角标亮度(x - scale(1), y) >= 125 or 角标亮度(x + scale(1), y) >= 125
end

--- 一次取完同一帧的角标，避免买卡和合成动画跨帧产生不存在的空位。
local function 读取格位(state, key, count, slot)
    if slot then return 角标有占用(state, key, slot) end
    local slots = {}
    for i = 1, count do
        slots[i] = 角标有占用(state, key, i)
    end
    return slots
end

local function 同帧读取(read, ...)
    keepCapture()
    local ok, result = pcall(read, ...)
    releaseCapture()
    if not ok then error(result) end
    return result
end

local function 整备区快照(state, slot)
    return 同帧读取(读取格位, state, "卫戍协议整备区角标列表", #整备区, slot)
end

local function 装备区快照(state, slot)
    return 同帧读取(读取格位, state, "卫戍协议装备区角标列表", #装备区, slot)
end

-- 一次只获得一名干员时，恰好新增两格且没有旧格消失，编号较大的格子是附赠召唤物。
-- 按实际空格比较，允许两个新增格之间已有干员。
local function 单张新增格(before, after)
    local first, second, ambiguous
    for i = 1, #整备区 do
        if before[i] and not after[i] then
            ambiguous = true
        elseif not before[i] and after[i] then
            if not first then
                first = i
            elseif not second then
                second = i
            else
                ambiguous = true
            end
        end
    end
    if ambiguous then return first end
    return first, second
end

local function 登记附赠召唤物(state, slot, owner, first)
    if not slot or state.waitingZoneSlots[slot] then return end
    state.waitingZoneSlots[slot] = { unknown = true, 召唤物 = true, 待部署 = true }
    log("识别附赠召唤物", owner, "干员整备格", first, "召唤物整备格", slot)
end

--- 合成和极速模拟沿用首个新增格。单张落位再看一帧，兼容两个角标先后亮起。
local function waitingZoneNewSlot(state, before, single)
    local after = 整备区快照(state)
    if state.mode ~= "独立模拟" or not single then
        for i = 1, #整备区 do
            if not before[i] and after[i] then return i end
        end
        return
    end
    local first, second = 单张新增格(before, after)
    if not first then return end
    ssleep(.25)
    local landing, summon = 单张新增格(before, 整备区快照(state))
    if summon and (landing ~= first or summon ~= second) then
        -- 第二格刚出现，确认两个落点稳定后才把后格当作召唤物拖出。
        ssleep(.15)
        local confirmed, extra = 单张新增格(before, 整备区快照(state))
        if confirmed ~= landing or extra ~= summon then return confirmed end
    end
    if summon and not state.waitingZoneSlots[landing] then
        登记附赠召唤物(state, summon, single.name, landing)
    end
    return landing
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

local 展开 = table.unpack or unpack

local function 允许落位(xy, oper, data)
    local info = data and data.operators[oper.name]
    return not (xy and xy.仅高台 and
        (oper.name == "塔露拉" or (oper.position or (info and info.position)) == "MELEE"))
end

-- 独立模拟按卡面本数放开地面先锋、特种。高台干员和按远程排位的云迹仍走远程规则。
local function 近战位干员(name, info, data)
    if not info then return false end
    local kind = info.格子Kind or (data and 格子KindOf(info, name, data))
    if kind ~= "近战格子" then return false end
    return 近战职业[info.prof] or
        ((info.prof == "PIONEER" or info.prof == "SPECIAL") and (info.level or 0) >= 5)
end

local function 第二近战位兼容远程(state)
    return state.mode == "独立模拟" and 模拟模式.独立模拟.测试第二近战位兼容远程 and (state.round or 0) >= 9
end

local function 医疗位兼容远程(state)
    return state.mode == "独立模拟" and 模拟模式.独立模拟.测试医疗位兼容远程
end

-- 格子用途不随占用改变。场上合成后只保留干员名、职业等信息，按招募时的规则还原类别。
local function 场上格子类别(state, i, oper, data)
    if oper and state.mode == "独立模拟" then
        if oper.格子Kind then return oper.格子Kind end
        local info = data and data.operators[oper.name] or oper
        if info.prof or info.position then return 格子KindOf(info, oper.name, data or {}) end
    end
    return state.已部署格子Kinds[i]
end

-- 空格与整队共用借位规则。返回 nil 表示不可用，数字越小越优先。第九格只在解锁后参与。
local function 格位代价(state, i, kind, role, flexible, talulah)
    if kind == role then return 0 end
    if state.mode ~= "独立模拟" then return end
    if kind == "医疗格子" then
        if 医疗位兼容远程(state) and (role == "远程格子" or flexible or talulah) then
            return role == "远程格子" and 1 or 2
        end
    elseif kind == "近战格子" and role == "远程格子" then
        -- 两格都能借时，优先给前排保留第一格。前两档不受第二格开关和回合限制。
        if flexible or (i == 2 and 第二近战位兼容远程(state)) then return i == 2 and 2 or 3 end
    elseif flexible or (role == "近战格子" and (talulah or i == 9)) then
        return 1
    end
end

-- 选空位和整队换阵共用同一套评分。只统计已开放的干员格，坐标按格位朝向投影。
local function 站位评分器(state, data, target, active)
    local 朝向偏移 = { 上 = { 0, -1 }, 下 = { 0, 1 }, 左 = { -1, 0 }, 右 = { 1, 0 } }
    local 空弦身前 = { 承曦格雷伊 = 4, 艾雅法拉 = 3, 霍尔海雅 = 2, 云迹 = 1 }
    target = target or state
    local tiles = target.已部署格子坐标
    local opening = state.普通部署方案 and target.部署方案 == state.普通部署方案
        and state.round and state.round >= 1 and state.round <= 3
    local front, back, near = {}, {}, {}
    local medic, anchor
    for i, xy in ipairs(tiles) do
        if target.已部署格子Kinds[i] == "医疗格子" then medic = i end
        if xy.干员 == "空弦" then anchor = i end
        local offset = 朝向偏移[target.已部署格子朝向[i]]
        near[i] = {}
        for j, other in ipairs(tiles) do
            local dx, dy = other[1] - xy[1], other[2] - xy[2]
            if dx == offset[1] and dy == offset[2] then front[i] = j end
            if dx == -offset[1] and dy == -offset[2] then back[i] = j end
            near[i][j] = math.abs(dx) <= 1 and math.abs(dy) <= 1
        end
    end
    -- 整队时同一对干员会被反复比较。按干员名缓存方向和受益条件，不在每个排列里解析特质。
    local effects = {}
    local function 方向效果(info)
        local desc = info and info.desc or ""
        local offset = desc:find("身前", 1, true) and front or desc:find("身后", 1, true) and back
        if not offset then return false end
        local trigger = desc:find("“获得时”", 1, true) and "<获得时>" or
            desc:find("“休整期结束时”", 1, true) and "<休整期结束时>"
        local required = desc:match("一格(【.-】)干员")
        local stack = desc:find("干员提升盟约层数时", 1, true)
        local shared = desc:find("已激活的盟约", 1, true)
        local pairsByName = {}
        local function 配合分(other)
            local receiver = data.operators[other.name]
            local text = receiver and receiver.desc or ""
            local bonds = other.bonds or (receiver and receiver.bonds) or {}
            -- 铃兰、塞雷娅要求受益者有对应的真实触发标签，凛御银灰要求特定盟约。
            if trigger and not text:find(trigger, 1, true) then return 0 end
            if required then
                for bond in required:gmatch("【(.-)】") do
                    if bonds[bond] then return 16 end
                end
                return 0
            end
            if stack and not text:match("<战斗中>[^<]*层数") then return 0 end
            local value = 12
            if shared and active then
                for bond in pairs(bonds) do
                    if active[bond] then value = value + 2 end
                end
            end
            return value
        end
        return function(i, board)
            local j = offset[i]
            if not j then return 0 end
            local other = board[j]
            if not other then return 2 end
            if not other.name then return 0 end
            if not pairsByName[other.name] then pairsByName[other.name] = 配合分(other) end
            return pairsByName[other.name]
        end
    end
    local agility = not data.activeBonds or data.activeBonds.灵巧
    return function(board)
        local score, arch, agile, order = 0, nil, {}, 0
        for i, oper in ipairs(board) do
            if oper then
                local xy, info = tiles[i], data.operators[oper.name]
                -- 先比较占了哪些格，再比较谁站在哪格。医疗位与第九格不计入开局主力格顺序。
                if opening and i <= 7 then
                    -- 下门来敌可能先绕到上排，近战按路线配置顺序，远程按行优先。
                    local row = i <= 2 and 1 or xy[2]
                    order = order + row * #tiles - i
                end
                local bonds = oper.bonds or (info and info.bonds) or {}
                if xy.盟约 and bonds[xy.盟约] and not (oper.name == "空弦" and xy.盟约 == "精准") then
                    score = score + 8
                end
                if xy.干员 then
                    score = score + (xy.干员 == oper.name and 40 or -16)
                end
                if oper.name == "空弦" and (not arch or i == front[medic]) then arch = i end
                if agility and bonds.灵巧 then agile[#agile + 1] = i end
                if effects[oper.name] == nil then effects[oper.name] = 方向效果(info) end
                if effects[oper.name] then score = score + effects[oper.name](i, board) end
            end
        end

        -- 先按预留格排身前人选，空弦到场后以其实际位置和朝向为准。
        local nextOper = board[front[arch or anchor]]
        local priority = nextOper and 空弦身前[nextOper.name]
        -- 医疗位已借给远程时，不再按医疗给空弦的身前配合加分。
        if arch and arch == front[medic] and
            场上格子类别(state, medic, board[medic], data) == "医疗格子" then
            -- 医疗前方没有连续两格远程时，优先保留相邻一行的空弦身前配合。
            local blocked = anchor and anchor ~= arch and 场上格子类别(state, front[arch], nextOper, data) ~= "远程格子"
            score = score + (blocked and 16 or 160)
        end
        if priority then score = score + (arch and 240 or 32) + priority * 3 end

        -- 同名不激活。只算最佳两人的八邻域并集，覆盖人数相同时优先分开、兼顾空位。
        local best = 0
        for n, a in ipairs(agile) do
            for m = n + 1, #agile do
                local b = agile[m]
                if board[a].name ~= board[b].name then
                    local coverage = near[a][b] and 0 or 10
                    for i, oper in ipairs(board) do
                        if i ~= a and i ~= b and (near[a][i] or near[b][i]) then
                            coverage = coverage + (oper and 32 or 1)
                        end
                    end
                    best = math.max(best, coverage)
                end
            end
        end
        return score + best, order
    end
end

-- 先按职业和地形过滤，换人仍先比较原有阵容收益，同分时再按站位取舍。
local 站位优先级
local function findFree格子(state, card, data, active, value)
    local slots, scores, costs = {}, {}, {}
    local independent = state.mode == "独立模拟"
    local role = card.格子Kind
    if independent and role == "近战格子" and not 近战位干员(card.name, card, data) then return nil, slots end
    if independent and data and not value then
        local evaluate, current = 站位优先级(state, data, card)
        value, active = evaluate(card), active or current
    end
    local score = independent and data and state.已部署格子坐标 and 站位评分器(state, data, nil, active)
    local board = score and { 展开(state.已部署格子) }
    local order = score and {}
    local flexible = value and value >= 4
    for i, kind in ipairs(state.已部署格子Kinds) do
        local xy = state.已部署格子坐标 and state.已部署格子坐标[i]
        costs[i] = 格位代价(state, i, kind, role, flexible, card.name == "塔露拉")
        if costs[i] and (not independent or 允许落位(xy, card, data)) then
            slots[#slots + 1] = i
            if score then
                board[i] = card
                scores[i], order[i] = score(board)
                board[i] = state.已部署格子[i]
            end
        end
    end
    if score then
        table.sort(slots, function(a, b)
            if order[a] ~= order[b] then return order[a] > order[b] end
            if scores[a] ~= scores[b] then return scores[a] > scores[b] end
            return a < b
        end)
    end
    -- 优先原生空格。同代价时沿用下路顺序和实际朝向配合的排序。
    local free
    for _, i in ipairs(slots) do
        if not state.已部署格子[i] and (not free or costs[i] < costs[free]) then free = i end
    end
    return free, slots
end

-- 同 kind 选部署格(按近/远/医分类):1.空位 2.没有空位则顶替非核心干员 3.该类全是核心且新卡4级以上,
-- 则顶替3级及以下里等级最低(同级取星级低)的核心
local findDeploy格子 = function(state, card)
    local wantKind = card.格子Kind
    local freeIndex = findFree格子(state, card)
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

local function 同名一星数(state, name)
    return fieldSameCount(state, name) + (state.waitingZone1Star[name] or 0)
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
        local 格子Index = findFree格子(state, card)
        if 格子Index and (card.prof ~= "TANK" or fieldTanks(state) < 2) then
            return 3, "deploy", 格子Index
        end
    end
end

--- 将赛季表中本局能用的规则按干员名、盟约名索引。运行时不依赖离线购买模块。
local 前期副核心 = { 助力 = 2 }
local 前期副盟约 = { 精准 = 2, 奥术 = 2 }
local 后期副核心 = { 灵巧 = 2, 奥术 = 3 }
local 后期副盟约 = { 助力 = 3 }
local 优先补位截止回合 = 4
local 后期起始回合 = 8
local 升档优先起始回合 = 13
local 前期优先干员 = { 镜匠 = true }
local 开放阵营 = { 莱塔尼亚 = 3 }
local 阵营列表 = { "炎", "萨尔贡", "维多利亚", "谢拉格", "阿戈尔", "叙拉古", "卡西米尔", "乌萨斯", "伊比利亚", "莱塔尼亚" }
local 阵营盟约 = {}
for _, name in ipairs(阵营列表) do 阵营盟约[name] = true end
-- 按识别校正后的完整干员名匹配。新增条目可直接写 ["干员名"] = true。
local 独立模拟干员黑名单 = {
    ["远牙"] = true,
    ["史尔特尔"] = true,
    ["褐果"] = true,
    ["地灵"] = true,
}
local 镜匠出售回合 = 12
local 整备盟约 = { "远见", "奇迹" }

-- 截止回合当天仍生效。仅在决策时换算，不改卡面本数、整局限购或已部署记录。
local 临时干员本数 = {
    折光 = { 截止回合 = 12, 本数 = 4 },
    黑键 = { 截止回合 = 13, 本数 = 2 },
    镜匠 = { 截止回合 = 10, 本数 = 5 },
    云迹 = { 截止回合 = 13, 本数 = 5 },
    承曦格雷伊 = { 截止回合 = 13, 本数 = 5 },
    空弦 = { 截止回合 = 13, 本数 = 5 },
    Mon3tr = { 截止回合 = 15, 本数 = 4 },
    淬羽赫墨 = { 截止回合 = 13, 本数 = 5 },
    卡达 = { 截止回合 = 12, 本数 = 5 },
    霍尔海雅 = { 截止回合 = 14, 本数 = 5 },
    艾雅法拉 = { 截止回合 = 15, 本数 = 6 },
    华法琳 = { 截止回合 = 13, 本数 = 5 },
}

local function 策略本数(state, oper, baseLevel)
    if not oper then return 0 end
    local rule = 临时干员本数[oper.name]
    if rule and state.mode == "独立模拟" and state.round and state.round <= rule.截止回合 then
        return rule.本数
    end
    return baseLevel or oper.level or 0
end

--- 在选定规程的页面读取等级。多个不同等级同时可见时不猜测选中项。
local function readRegulation(onBoard)
    local level
    local margin = math.max(1, scale(1))
    local rect = onBoard and { scale(201), scale(22), scale(398), scale(77) } or
        { margin, margin, screen.width - 1 - margin, screen.height - 1 - margin }
    local ok, lines = pcall(ocrex, rect)
    if not ok then return end
    -- 首回合左上角只裁规程标签，兼容标题和数字被拆成两段。
    if onBoard then
        local parts = {}
        for i, line in ipairs(lines or {}) do parts[i] = line.text or "" end
        lines = { { text = table.concat(parts) } }
    end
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

local function 读取独立规则(data)
    local ok, rules = pcall(function() return JsonDecode(readFile("autochess_strategy_data.json")) end)
    if not ok or type(rules) ~= "table" or rules.season ~= data.season or not rules.modes or not rules.modes.mode_single_1 then
        return
    end
    return rules
end

local function loadIndependentRules(data, level, mapId, pool, cachedRules)
    if pool and (not level or (level < 5) ~= (pool.规程下限 < 5)) then
        log("按确认页阵营数量校正盟约范围", pool.规程下限)
        level = pool.规程下限
    end
    data.盟约人数上限 = pool and pool.可用
    -- 本赛季规程 1～4 只会出现 m01，其他已知地图至少开放规程 5 的盟约。
    if not level and mapId ~= "m01" and 独立模拟普通部署方案[mapId] then
        log("规程未识别，按地图可确定的最低盟约范围规划", mapId)
        level = 5
    end
    -- 满员腾位保护按赛季的生效区域判断，独立于本回合主动追求的盟约。
    data.整备生效盟约 = { 远见 = true, 奇迹 = true, 投资人 = true }
    local rules = cachedRules or 读取独立规则(data)
    if not rules then
        log("独立模拟策略资源缺失或赛季不匹配，仅规划基础盟约")
        data.activeBonds = { 远见 = 2, 坚守 = 2, 精准 = 3, 协防干员 = 2, 奥术 = 2, 助力 = 2 }
        for _, name in ipairs(阵营列表) do
            if name ~= "阿戈尔" and name ~= "卡西米尔" then data.activeBonds[name] = 3 end
        end
        return
    end
    local mode = level and rules.modes["mode_single_" .. level]
    log("独立模拟规程", mode and level or "未识别，按基础盟约规划")
    mode = mode or rules.modes.mode_single_1
    data.整备生效盟约 = {}
    for _, rule in pairs(rules.bonds) do
        if rule.countZone == "board_bench" and (not pool or pool.开放[rule.name]) then
            data.整备生效盟约[rule.name] = true
        end
    end
    data.activeBonds = {}
    for _, id in ipairs(mode.activeBonds) do
        local rule = rules.bonds[id]
        if not pool or pool.开放[rule.name] then data.activeBonds[rule.name] = rule.minCount end
    end
    for _, unit in pairs(rules.units) do
        local info = data.operators[unit.name]
        if info then
            if not unit.elite then
                info.price = unit.price
                info.upgradeCount = unit.upgradeCount
                -- 旧版商店 JSON 没有 position 时才用策略表补齐。
                if not info.position and unit.placement and #unit.placement == 1 then
                    info.position = ({ ground = "MELEE", high = "RANGED" })[unit.placement[1]]
                end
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

-- 只有列入策略的特质才值得占用整备格，实际生效星级仍由赛季资源判断。
local 整备特质留牌 = { 夏栎 = true, 星源 = true, 复奏 = true, 老鲤 = true, 镜匠 = true }
local function hasReserveEffect(data, oper)
    if not 整备特质留牌[oper.name] then return false end
    local info = data.operators[oper.name]
    if not info then return false end
    if oper.star == 2 and info.eliteReserve then return true end
    return info.reserve or (info.desc or ""):find("在整备区也生效", 1, true) ~= nil
end

local function bondsOf(data, oper)
    local info = data.operators[oper.name]
    return oper.bonds or (info and info.bonds) or {}
end

local function 前期补位(state)
    return state.round and state.round <= 优先补位截止回合
end

-- 回合切换只改变规划目标，保留原始盟约，便于重算棋盘、整备区和下回合冻结候选。
local function 前期双核心(state)
    return state.round and state.round < 后期起始回合
end

local function 盟约目标人数(data, name, count)
    local limit = data.盟约人数上限 and data.盟约人数上限[name]
    return limit and math.min(limit, count) or count
end

local function 精准目标(state, data)
    return 盟约目标人数(data, coreBond, 前期双核心(state) and 前期副盟约.精准 or 3)
end

local function bondEnabled(state, data, name)
    if data.activeBonds and not data.activeBonds[name] then return false end
    if 开放阵营[name] then return true end
    -- 只跟踪当前阶段的目标。助力、精准在第 8 回合切换优先级。
    if 前期双核心(state) then
        return name == "灵巧" or name == "奇迹" or 前期副核心[name] ~= nil or 前期副盟约[name] ~= nil
    end
    return name == coreBond or 后期副核心[name] ~= nil or 后期副盟约[name] ~= nil or name == "奇迹" or name == "远见"
end

-- 云迹、空弦兼有场上目标和整备盟约。前七回合未追远见时，空弦仍按精准安排。
local function 兼任场上盟约(state, data, bonds)
    if not (bonds[coreBond] or (bonds.灵巧 and bondEnabled(state, data, "灵巧"))) then return false end
    for _, bond in ipairs(整备盟约) do
        if bonds[bond] then return true end
    end
    return false
end

--- 普通与精锐同名只算一人。只有远见、奇迹计入整备区，未知格只占容量。
--- target、card 用于模拟换人，ignoreSlot 用于检查卖掉该副本后还能否维持整备盟约。
local function formation(state, data, target, card, ignoreSlot)
    local result = { field = {}, owned = {}, counts = {}, core = 0, factionCount = 0 }
    local function count(oper, kind)
        if not oper or not oper.name or oper.unknown then return end
        local name = oper.name
        local bonds = bondsOf(data, oper)
        if kind and not result.field[name] then
            result.field[name] = oper
            if oper.core or bonds[coreBond] then result.core = result.core + 1 end
            for bond in pairs(bonds) do
                if bond ~= "远见" and bond ~= "奇迹" and bondEnabled(state, data, bond) then
                    result.counts[bond] = (result.counts[bond] or 0) + 1
                end
            end
        elseif kind and oper.star == 2 then
            -- 普通与精锐同时上场时，追购判断始终看到精锐，人数仍只计一次。
            result.field[name] = oper
        end
        if result.owned[name] then return end
        result.owned[name] = true
        for _, bond in ipairs(整备盟约) do
            if bonds[bond] and bondEnabled(state, data, bond) then
                result.counts[bond] = (result.counts[bond] or 0) + 1
            end
        end
    end
    for i, oper in ipairs(state.已部署格子) do
        count(i == target and card or oper, state.已部署格子Kinds[i])
    end
    for slot, oper in pairs(state.waitingZoneSlots or {}) do
        if slot ~= ignoreSlot then count(oper) end
    end
    local counts = result.counts
    -- core 始终记录实际精准人数，subCore 记录灵巧进度，按回合决定二者的优先级。
    result.subCore = math.min(2, counts.灵巧 or 0)
    local arcaneGoal = 前期双核心(state) and 前期副盟约.奥术 or 后期副核心.奥术
    result.arcane = math.min(盟约目标人数(data, "奥术", arcaneGoal), counts.奥术 or 0)
    local assistGoal = 前期双核心(state) and bondEnabled(state, data, "莱塔尼亚") and 前期副核心.助力 or 后期副盟约.助力
    result.assist = math.min(盟约目标人数(data, "助力", assistGoal), counts.助力 or 0)
    for name, targetCount in pairs(开放阵营) do
        local n = math.min(targetCount, counts[name] or 0)
        if (not state.锁定阵营 or name == state.锁定阵营) and n > result.factionCount then
            result.faction, result.factionCount = name, n
        end
    end
    return result
end

-- 冻结按下一回合预判，两个目标表都要独立构建，不能改写当前回合。
local function 更新盟约目标(state, data)
    local early = 前期双核心(state)
    local function enabled(config)
        local targets = {}
        for name, n in pairs(config) do
            if bondEnabled(state, data, name) then targets[name] = 盟约目标人数(data, name, n) end
        end
        return targets
    end
    state.副核心盟约 = enabled(early and 前期副核心 or 后期副核心)
    state.副盟约 = enabled(early and 前期副盟约 or 后期副盟约)
    -- 看本局开放表。莱塔尼亚开放但还没看到成员时，仍按原阶段规划。
    if not bondEnabled(state, data, "莱塔尼亚") and bondEnabled(state, data, "助力") then
        state.副核心盟约.助力 = 盟约目标人数(data, "助力", 后期副盟约.助力)
        state.副盟约.助力 = nil
    end
    local faction = state.副核心阵营
    if faction and bondEnabled(state, data, faction) then state.副核心盟约[faction] = 开放阵营[faction] end
end

-- 从首回合开始，首次看见莱塔尼亚即加入本局目标。只有场上不同名干员能达标。
local function 识别副核心阵营(state, data, cards)
    if state.副核心阵营 or not bondEnabled(state, data, "莱塔尼亚") then return end
    for _, oper in pairs(cards) do
        if oper and oper.name and not oper.unknown and bondsOf(data, oper).莱塔尼亚 then
            state.副核心阵营 = "莱塔尼亚"
            log("独立模拟新增副核心", state.副核心阵营, oper.name)
            return
        end
    end
end

--- 只在实际棋盘上锁定，候选阵容和整备区都不能触发。
local function 当前阵容(state, data)
    识别副核心阵营(state, data, state.已部署格子)
    识别副核心阵营(state, data, state.waitingZoneSlots)
    local team = formation(state, data)
    更新盟约目标(state, data)
    if not 前期双核心(state) and not state.已激活灵巧 and team.subCore == 2 then
        state.已激活灵巧 = true
        log("独立模拟锁定双灵巧")
    end
    if not state.锁定阵营 and team.factionCount == 3 then
        state.锁定阵营 = team.faction
        log("独立模拟锁定阵营", team.faction)
    end
    return team
end

local function 禁用干员(state, oper)
    if state.mode ~= "独立模拟" then return false end
    return 独立模拟干员黑名单[oper.name] or (oper.name == "镜匠" and (state.round or 0) >= 镜匠出售回合)
end

-- 场上和整备区的记录不一定带价格，统一读取赛季资源的普通版价格。
local function 一费精锐(data, oper)
    local info = oper and not oper.unknown and oper.star == 2 and data.operators[oper.name]
    return info and info.price == 1
end

-- 对子按实际持有的一星计数，换人前后都包含被换下的那张。
local function 换下留牌原因(state, data, oper)
    local info = data.operators[oper.name]
    if oper.star == 1 and info and info.price == 1 then return "换下一费" end
    if oper.star == 1 and 同名一星数(state, oper.name) >= 2 then return "保留对子" end
end

--- 返回保留原因。换人时传入已经移除旧干员、计入新干员的阵容。
local function reserveReason(state, data, team, oper, swapping)
    if 禁用干员(state, oper) then
        if swapping and oper.已尝试售出 then return "已尝试售出" end
        return
    end
    if swapping then
        if 一费精锐(data, oper) then return end
        if hasReserveEffect(data, oper) then return "整备特质" end
        local keep = 换下留牌原因(state, data, oper)
        if keep then return keep end
    end
    -- 普通镜匠要先合成精锐才有整备特质，前排已满也可从第一张开始攒。
    if oper.name == "镜匠" and (swapping or not team.owned[oper.name]) then return "镜匠留合成" end
    if team.owned[oper.name] then return end
    local bonds = bondsOf(data, oper)
    for _, bond in ipairs(整备盟约) do
        if bonds[bond] and bondEnabled(state, data, bond) and (team.counts[bond] or 0) < 2 then return bond end
    end
    if hasReserveEffect(data, oper) then return "整备特质" end
end

-- 三合一奖励先补齐两名不同干员。已达标时只比较整备格的卡面本数，绝不拿场上干员腾位。
-- 结算时 team 不包含奖励本身，以免把刚拿到的干员算成已经持有的同名副本。
function 整备盟约.奖励留牌(state, data, team, card, three)
    if 前期双核心(state) then
        if reserveReason(state, data, team, card) == "奇迹" then return "奇迹" end
        return
    end
    if not three or not state.round or team.owned[card.name] or 禁用干员(state, card) then return end
    for _, bond in ipairs(整备盟约) do
        if card.bonds[bond] and bondEnabled(state, data, bond) then
            local n = team.counts[bond] or 0
            if n == 1 then return bond end
            if n >= 2 and card.level and card.level >= 4 then
                local chosen, lowest = nil, card.level
                for slot = 1, #整备区 do
                    local old = state.waitingZoneSlots[slot]
                    local info = old and not old.unknown and not old.召唤物 and data.operators[old.name]
                    if info and info.level and info.level < lowest and old.name ~= card.name and
                        not old.投影回合 and not old.已尝试售出 and old.上次部署回合 ~= state.round and
                        bondsOf(data, old)[bond] then
                        chosen, lowest = slot, info.level
                    end
                end
                if chosen then return bond, chosen end
            end
        end
    end
end

--- 阵营锁定后，其他阵营不再给选卡、医疗配合或换人提供加分。
local function 目标阵营(state, name)
    return 开放阵营[name] and (not state.锁定阵营 or state.锁定阵营 == name)
end

-- 一次规划内，候选和在场干员共用换人前的激活情况。每次买入、调动或跨回合再重算。
local function 干员优先级计算(state, data, team)
    local targets, active, cache, stacks = {}, {}, {}, {}
    local function add(name, minimum)
        if not bondEnabled(state, data, name) then return end
        targets[name] = true
        local count = name == coreBond and team.core or (team.counts[name] or 0)
        if count >= minimum then active[name] = true end
    end
    if 前期双核心(state) then
        add("灵巧", 2)
        add("奇迹", 2)
    else
        add(coreBond, 2)
    end
    for name in pairs(state.副核心盟约 or {}) do
        add(name, (data.activeBonds and data.activeBonds[name]) or 开放阵营[name] or 2)
    end

    local function 涉及激活盟约(body)
        if not next(active) then return false end
        if body:find("已激活的盟约", 1, true) then return true end
        for name in body:gmatch("【(.-)】") do
            if active[name] then return true end
        end
    end
    local function score(oper)
        local hits = 0
        for name in pairs(bondsOf(data, oper)) do
            if targets[name] then hits = hits + 1 end
        end
        -- 同名副本不再增加盟约人数。即使首张命中多个目标，也要单独读取实际叠层效果。
        local info = data.operators[oper.name]
        local result = hits == 1 and 策略本数(state, oper, info and info.level) >= 4 and 1 or 0
        if hits >= 2 then result = 5 end
        local stack = 0
        -- 按触发标签分段，保留段内换行。逻各斯的「层数」只属于获得时。
        for trigger, body in (info and info.desc or ""):gmatch("<([^<>]+)>([^<]*)") do
            if trigger == "获得时" or trigger == "进入休整期时" then result = math.max(result, 2) end
            if (trigger == "战斗中" or trigger == "休整期结束时" or trigger == "进入休整期时") and
                body:find("层数", 1, true) and 涉及激活盟约(body) then
                if trigger == "战斗中" then
                    stack = 4
                    break
                end
                stack = 3
            end
        end
        return math.max(result, stack), stack
    end
    local function 优先级(oper)
        if not oper or not oper.name or oper.unknown then return 0 end
        if not cache[oper.name] then cache[oper.name], stacks[oper.name] = score(oper) end
        return cache[oper.name]
    end
    local function 叠层优先级(oper)
        优先级(oper)
        return stacks[oper.name] or 0
    end
    return 优先级, active, 叠层优先级
end

-- 直接查空格和换阵也按当前回合重算，试排不改变本局的阵营记录。
站位优先级 = function(state, data, card)
    local stage = setmetatable({}, { __index = state })
    识别副核心阵营(stage, data, state.已部署格子)
    if card then 识别副核心阵营(stage, data, { card }) end
    更新盟约目标(stage, data)
    return 干员优先级计算(stage, data, formation(stage, data))
end

-- 前七回合的规划进度封顶两人，保护按实际不同名人数，第三名也要保住。
local function 助力保护人数(state, team)
    local n, round = team.counts.助力 or 0, state.round or 15
    -- 第 13 回合起按已激活档位换人，助力在副核心或副盟约时均保护。
    if state.round and round >= 升档优先起始回合 and
        ((state.副核心盟约 and state.副核心盟约.助力) or (state.副盟约 and state.副盟约.助力)) then
        return n >= 2 and math.min(n, 3) or 0
    end
    if n >= 3 and round <= 11 then return 3 end
    if n >= 2 and round <= 10 then return 2 end
    return 0
end

-- 远见、奇迹按场上和整备区合计，换到整备区不用占用场上名额。
local function 场上目标(state, data, name)
    return bondEnabled(state, data, name) and
        (name == coreBond or name == "灵巧" or name == "奥术" or name == "助力" or 目标阵营(state, name))
end

local function 换人特征(state, data, old, card)
    local important, sharedBond = 0, nil
    for name in pairs(bondsOf(data, old)) do
        if 场上目标(state, data, name) then
            -- 助力进入副核心时参与兼任判断，档位保护仍按原回合期限。
            if name ~= "助力" or state.副核心盟约.助力 then important = important + 1 end
            if card.bonds[name] then sharedBond = name end
        end
    end
    return important >= 2, sharedBond
end

-- 未开放灵巧的规程直接跳过该要求，奥术不代替灵巧。
local function 可增加精准(state, team)
    if 前期双核心(state) then return false end
    for name, n in pairs(state.副核心盟约) do
        if (team.counts[name] or 0) < n then return false end
    end
    return true
end

local function 高本副核心近战(state, data, oper)
    return 近战位干员(oper.name, oper, data) and 策略本数(state, oper) >= 4 and bondEnabled(state, data, "灵巧") and
        bondsOf(data, oper).灵巧
end

local function 推进副核心(state, before, after)
    return after.subCore > before.subCore or after.factionCount > before.factionCount or
        (state.副核心盟约.奥术 and after.arcane > before.arcane)
end

--- 前七回合灵巧必须上场，奇迹在整备区也计数，由选卡时统一评估。第八回合起优先精准三人。
local function deploymentReason(state, data, before, after, card, old, synergy, keep, freeChoice, meleeSwap,
                                value, oldValue)
    -- 先保护已激活档位，再比较补盟约、效果和升档。退回整备区的奇迹成员仍然计数。
    if (after.counts.助力 or 0) < 助力保护人数(state, before) then return end
    local early = 前期双核心(state)
    if early and not keep and (before.counts.奇迹 or 0) >= 2 and (after.counts.奇迹 or 0) < 2 then return end
    if state.锁定阵营 and after.factionCount < before.factionCount then return end
    local level, oldLevel = 策略本数(state, card), 策略本数(state, old)
    local target = 精准目标(state, data)
    local assistCore = state.副核心盟约.助力
    local addAssistCore = assistCore and after.assist > before.assist
    if before.subCore == 2 and after.subCore < 2 then return end
    if before.core >= 2 and after.core < math.min(target, before.core) then return end
    if before.arcane >= 2 and after.arcane < before.arcane then return end
    -- 最后三回合，先守住已激活档位，再按本数升档。兼任、叠层和超额人数均不锁住低本位置。
    -- 仍可为实际点亮下一档而换人。同本只允许推进缺少的目标，不因效果互换。
    if old and state.round and state.round >= 升档优先起始回合 then
        if after.core > before.core and before.core < target and after.core >= 2 then return 1, "补精准" end
        if after.subCore > before.subCore and after.subCore == 2 then return 2, "激活副核心" end
        if after.arcane > before.arcane and after.arcane >= 2 then
            return 2, after.arcane == 3 and "凑齐三人奥术" or "凑齐两人奥术"
        end
        if after.factionCount > before.factionCount and after.factionCount == 3 then return 2, "激活阵营" end
        if after.assist > before.assist and after.assist >= 2 then
            return assistCore and 2 or 3, after.assist == 3 and "凑齐三人助力" or "凑齐两人助力"
        end
        if oldLevel > 0 and level > oldLevel then return 4, "高本替换低本" end
        if level ~= oldLevel or level == 0 then return end
        local function progress(team)
            return math.min(team.core, target) + team.subCore + team.arcane + team.factionCount + team.assist
        end
        if progress(after) > progress(before) then return 5, "同本补盟约" end
        return
    end
    -- 免费重装允许从四本开始替换低本前排，付费商店仍按五本升档。
    local rewardTank = freeChoice and card.prof == "TANK" and level >= 4 and oldLevel < 4
    local meleeUpgrade = meleeSwap and oldLevel > 0 and level > oldLevel and (level >= 5 or rewardTank)
    if old and card.prof == "MEDIC" and old.prof == "MEDIC" and
        (state.level < 4 or level < math.max(4, oldLevel)) then
        return
    end
    local protected, sharedBond
    if old then protected, sharedBond = 换人特征(state, data, old, card) end

    -- 叠层副本只补空位或换下效果较弱的干员，不能靠重复姓名推进盟约。
    if before.field[card.name] and value >= 3 then
        if old and value <= oldValue then return end
        return old and 6 or 5, value == 4 and "同名战斗叠层" or "同名休整叠层", protected
    end
    -- 不为未激活的一人进度反换掉刚上场的叠层副本。能实际补齐盟约时仍按原规则比较。
    if old and after.field[old.name] and oldValue >= 3 and value < oldValue and
        not (after.core > before.core and after.core >= 2 and before.core < target) and
        not (after.subCore > before.subCore and after.subCore == 2) and
        not (after.arcane > before.arcane and after.arcane >= 2) and
        not (after.factionCount > before.factionCount and after.factionCount == 3) and
        not (addAssistCore and after.assist >= 2) then
        return
    end
    if early then
        if after.subCore < before.subCore then return end
        if after.subCore > before.subCore then return 1, "补灵巧", protected end
        -- 助力与已识别的莱塔尼亚同级。未成型的精准可以让位。
        if after.assist < before.assist or after.factionCount < before.factionCount then return end
        if after.assist > before.assist then return 2, "补助力", protected end
    else
        if after.core < math.min(target, before.core) then return end
        if before.core < target and after.core > before.core then return 1, "补精准", protected end
    end
    local extra = not early and before.core >= target and after.core > before.core
    local advance = 推进副核心(state, before, after) or addAssistCore
    if extra and not advance and value < 3 and not 可增加精准(state, after) then return end
    -- 同为副核心，不以丢掉另一组进度为代价反复换人。补第三精准时先选损失最小的格子。
    if (not early and after.arcane < before.arcane) or after.factionCount < before.factionCount then return end
    if before.subCore < 2 and after.subCore == 2 then return 2, "激活副核心", protected end
    if after.subCore < before.subCore then return end
    local elite = old and old.star == 2 and oldLevel >= 4
    if after.factionCount > before.factionCount and after.factionCount == 3 then
        return 2, "激活阵营", protected
    end
    if after.arcane > before.arcane and after.arcane == 3 then
        return 2, "凑齐三人奥术", protected
    end
    if advance and (not elite or meleeUpgrade) and level >= oldLevel then
        if not early and after.arcane > before.arcane and after.factionCount > before.factionCount then
            return 4, "补奥术和莱塔尼亚", protected
        end
        if after.factionCount > before.factionCount then return early and 2 or 4, "补莱塔尼亚", protected end
        if after.arcane > before.arcane then return 4, "补奥术", protected end
    end
    if after.subCore > before.subCore and (not elite or meleeUpgrade) then
        return 4, "补副核心成员", protected
    end
    -- 替补副核心和奥术同档。保护期后避免为补助力把刚上场的高优先级干员换回去。
    if addAssistCore and (not old or 助力保护人数(state, after) > 0 or
            value > oldValue or (value == oldValue and level >= oldLevel)) then
        if after.assist == assistCore then
            return 2, assistCore == 3 and "凑齐三人助力" or "凑齐两人助力", protected
        end
        if (not elite or meleeUpgrade) and level >= oldLevel then return 4, "补助力", protected end
    end
    if early then
        if after.core < math.min(target, before.core) or after.arcane < before.arcane then return end
        if before.core < target and after.core > before.core then return 3, "补精准", protected end
        -- 前七回合奥术只追两名。可以为激活换人，首名不强拆更高档的干员。
        if after.arcane > before.arcane then
            if after.arcane == 前期副盟约.奥术 then return 3, "凑齐两人奥术", protected end
            if not old or (not elite and not protected and value >= oldValue and level >= oldLevel) then
                return 4, "补奥术", protected
            end
        end
    elseif state.副盟约.助力 then
        local goal = state.副盟约.助力
        -- 不为副盟约把刚上场的高优先级干员换回去。保护期后同档也不为助力降本。
        if after.assist > before.assist and not protected and not elite and after.core >= before.core and
            (not old or value > oldValue or (value == oldValue and
                ((state.round or 15) <= 11 or level >= oldLevel))) then
            if after.assist == goal then return 5, "凑齐三人助力" end
            if not old or (before.assist > 0 and level >= oldLevel) then return 5, "补助力" end
        end
    end
    -- 阵容已成型时也能因效果换人。同档仍按原规则，普通升本不能换回较低优先级的干员。
    if old then
        if not extra and value > oldValue and (value >= 3 or (not elite and level >= 4 and level >= oldLevel)) then
            return 6, "提升干员优先级", protected
        end
        if value < oldValue and (oldValue >= 3 or oldLevel >= 4 or level <= oldLevel) then return end
    end
    -- 增员已验证换后盟约，兼任干员和精锐仅在没有更合适的格子时换下。
    if protected and not extra then return end
    if extra then return 5, "增加精准人数", protected end
    -- 已成型后，普通换人不能减少精准人数。高优先级的补盟约仍可让额外精准让位。
    if not early and after.core < before.core and after.arcane <= before.arcane then return end
    -- 同阵营或同目标盟约按当前回合的策略本数比较。
    local upgrade = sharedBond and oldLevel > 0 and oldLevel < 4 and level > oldLevel
    local factionUpgrade = upgrade and 阵营盟约[sharedBond]
    -- 只在满足盟约保护后升档，允许换下低本精锐前排。
    if meleeUpgrade then
        if 高本副核心近战(state, data, card) then return 6, "高本副核心近战升档" end
        return 8, "高本近战升档"
    end
    if meleeSwap and oldLevel > 0 and oldLevel < 4 and 高本副核心近战(state, data, card) then
        return 6, "高本副核心近战升档"
    end
    -- 灵巧按两人保护。多出的低本高台可由任一合法的高本远程接替，不限狙击和术师。
    local surplus = oldLevel > 0 and oldLevel < 4 and level >= 4 and card.格子Kind == "远程格子" and
        (before.counts.灵巧 or 0) > 2 and bondsOf(data, old).灵巧 and after.subCore == 2
    -- 远见和奇迹满两人后，不再为普通补位或替换整备特质干员而买第三人。
    if not surplus and card.prof ~= "MEDIC" and not 兼任场上盟约(state, data, card.bonds) then
        for _, bond in ipairs(整备盟约) do
            if card.bonds[bond] and (before.counts[bond] or 0) >= 2 and (after.counts[bond] or 0) > 2 then return end
        end
    end
    if not old then return 5, "补空位" end
    if elite then return end
    -- 阵营人数的保护只计到三人。锁定后，同档医疗优先带阵营的那张，避免协防等配合分打平。
    if card.prof == "MEDIC" and state.锁定阵营 and card.bonds[state.锁定阵营] and
        not bondsOf(data, old)[state.锁定阵营] then
        return 4, "锁定阵营医疗"
    end
    if upgrade then return 6, factionUpgrade and "同阵营升档" or ("升级" .. sharedBond) end
    if card.prof == "MEDIC" and synergy > 0 then return 7, "医疗配合盟约" end
    if level >= 4 and level > oldLevel then
        if card.prof == "MEDIC" then
            if oldLevel < 4 or synergy >= 0 then return 8, "升级医疗" end
            -- 华法琳可能是第三名灵巧。仍有两人激活灵巧时，多出的配合分不阻止免费升档。
            if freeChoice and (before.counts.灵巧 or 0) > 2 and
                bondsOf(data, old).灵巧 and after.arcane >= before.arcane then
                return 13, "奖励升级医疗，保留双灵巧"
            end
        end
        if after.factionCount >= before.factionCount then
            if card.core and old.core then return 9, "升级精准" end
            if surplus and after.arcane >= before.arcane then
                return 9, "高本替换多余灵巧"
            end
            -- 奥术超出目标人数时，允许高本输出接替低本单盟约高台。
            local oldBonds = bondsOf(data, old)
            if oldLevel > 0 and oldLevel < 4 and (early or oldBonds.奥术) and
                (card.prof == "SNIPER" or card.prof == "CASTER") and
                after.arcane >= before.arcane then
                return 9, "高本输出升档"
            end
            if keep == "整备特质" and (card.prof == "SNIPER" or card.prof == "CASTER") then
                return 9, "转入整备区，补强输出"
            end
        end
    end
    if freeChoice and level >= 5 and oldLevel > 0 and oldLevel < 4 and
        after.core >= before.core and after.arcane >= before.arcane then
        return 10, "奖励替换低本干员"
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

-- 整备特质干员（含五本老鲤）也按每局三张付费购买上限计算。
local function 限购三张(card)
    return 整备特质留牌[card.name] or ((card.level or 0) <= 4 and card.price ~= 1)
end

local function willMerge(state, card)
    return 同名一星数(state, card.name) + 1 >= mergeSize(card)
end

-- 保留地面标记，避免把不符合近战位条件的干员改派到高台。
local function 仅限整备区(card)
    return card.格子Kind == "近战格子" and not 近战位干员(card.name, card)
end

-- 前三回合共用两张额度。按确认买入的张数累计，合成、换人和出售不返还。
local function 剩余近战购买数(state, data)
    if not state.round or state.round < 1 or state.round > 3 then return end
    local remaining = 2
    for name, count in pairs(state.purchases) do
        if 近战位干员(name, data.operators[name], data) then
            remaining = remaining - count
            if remaining <= 0 then return 0 end
        end
    end
    return remaining
end

-- 按卡面本数分组，镜匠的临时本数只影响原有的升档和保护判断。
local function 一本近战优先级(card)
    if card.level ~= 1 or not 近战位干员(card.name, card) then return end
    if card.name == "镜匠" then return 5 end
    if card.name == "摆渡人" then return 4 end
    if card.prof == "TANK" then return 3 end
    if card.name == "拉普兰德" then return 2 end
    return 1
end

-- 阵营激活后，场上成员和在整备区叠层的复奏都可以继续买到精锐。
local function 追购阵营副本(state, data, team, card)
    if not state.锁定阵营 or not card.bonds[state.锁定阵营] then return false end
    local fielded = team.field[card.name]
    if fielded then return fielded.star == 1 end
    return state.waitingZone1Star[card.name] and hasReserveEffect(data, card)
end

--- 只决定当前一步，执行后重新读卡。合成、召唤物和换人都会改变下一张的可用格。
local function independentPlan(cards, state, data, benchCount, freeChoice, shopOnly, rewardReceived, threeReward)
    识别副核心阵营(state, data, cards)
    local before = 当前阵容(state, data)
    local 选人优先级, active, 叠层优先级 = 干员优先级计算(state, data, before)
    local 优先原因 = { "单盟约高本", "获得或进入休整", "休整叠层", "战斗叠层", "复数核心或副核心" }
    local fill = 前期补位(state)
    local early, target = 前期双核心(state), 精准目标(state, data)
    local late = not early
    local byLevel = state.round and state.round >= 升档优先起始回合
    local miracle = before.counts.奇迹 or 0
    local needMiracle = early and miracle < 2 and bondEnabled(state, data, "奇迹")
    log.debug("独立模拟阵容", early and "灵巧+奇迹优先" or "精准优先", "精准", before.core, "目标", target,
        "灵巧", before.counts.灵巧 or 0, "奇迹", miracle, "阵营", state.锁定阵营 or before.faction,
        "阵营人数", before.factionCount, "副核心目标", state.副核心盟约,
        "副盟约目标", state.副盟约, "助力", before.counts.助力 or 0, "奥术", before.arcane,
        "远见", before.counts.远见 or 0, "整备区占用", benchCount)
    local best, deferred, bestMelee, meleePriority
    local offers, merging = {}, {}
    if not freeChoice then
        local remaining = 剩余近战购买数(state, data)
        for _, card in ipairs(cards) do
            if card.buyable and card.name then
                local count = (offers[card.name] or 0) + 1
                -- 同批留对也只能按剩余额度计算，避免只够买一张却为凑对花钱。
                if remaining and card.name ~= "镜匠" and 近战位干员(card.name, card, data) then
                    count = math.min(count, remaining)
                end
                offers[card.name] = count
            end
        end
    end
    local function 目标进度(team, targets)
        local done, progress = 0, 0
        for name, n in pairs(targets) do
            local count = name == coreBond and team.core or (team.counts[name] or 0)
            if count >= n then done = done + 1 end
            progress = progress + math.min(count, n)
        end
        return done, progress
    end
    -- 复奏等干员退回整备区后，特质和奇迹/远见仍然生效。场上盟约另按换人后的人数判断。
    local function 整备仍生效(oper)
        if not hasReserveEffect(data, oper) then return false end
        local bonds = bondsOf(data, oper)
        for _, name in ipairs(整备盟约) do
            if bonds[name] and bondEnabled(state, data, name) then return true end
        end
        return false
    end
    -- 只给免费上场方案中新激活的其他阵营加分，不改变付费规划、目标阵营和锁定状态。
    local function 奖励激活阵营(card, after)
        for name in pairs(card.bonds) do
            local need = data.activeBonds and data.activeBonds[name]
            if need and 阵营盟约[name] and not 开放阵营[name] then
                local function count(team)
                    local n = 0
                    for _, oper in pairs(team.field) do
                        if bondsOf(data, oper)[name] then n = n + 1 end
                    end
                    return n
                end
                if count(before) < need and count(after) >= need then return name end
            end
        end
    end
    local function consider(card, priority, reason, index, after, from)
        after = after or before
        local old = index and state.已部署格子[index]
        local keep = old and reserveReason(state, data, after, old, true)
        if keep and not byLevel and benchCount + 1 >= waitingZoneLimit and not freeChoice and not from and
            not (before.core < target and after.core > before.core) and
            after.assist <= before.assist and not 推进副核心(state, before, after) then
            return
        end
        local copy = before.field[card.name]
        local otherCopy = old and after.field[old.name]
        local function matches(oper)
            local total = 0
            for bond in pairs(bondsOf(data, oper)) do
                local count = before.counts[bond] or 0
                if old and not otherCopy and bondsOf(data, old)[bond] then count = count - 1 end
                -- 达标后不为多出的同盟干员计配合分。
                local cap = state.副核心盟约[bond] or state.副盟约[bond] or (early and 2)
                if count > 0 and (not cap or count < cap) and
                    场上目标(state, data, bond) then
                    total = total + 1
                end
            end
            return total
        end
        local synergy = (copy and 0 or matches(card)) - (old and not otherCopy and matches(old) or 0)
        -- 近战专属升档按场上干员实际类别判断，兼容位也可能站远程。
        local meleeSwap = old and card.格子Kind == "近战格子" and 场上格子类别(state, index, old, data) == "近战格子"
        local protected
        local level, oldLevel = 策略本数(state, card), 策略本数(state, old)
        local value = copy and 叠层优先级(card) or 选人优先级(card)
        local oldValue = otherCopy and 叠层优先级(old) or 选人优先级(old)
        if index then
            if keep == "整备特质" and level > oldLevel and 整备仍生效(old) and
                after.assist >= before.assist and after.factionCount >= before.factionCount then
                oldValue = 0
            end
            -- 整备区也能生效的干员，只有能补场上目标时才调回或换下更高本干员。
            if not byLevel and old and (from or level < oldLevel) and 整备仍生效(card) and
                after.assist <= before.assist and after.core <= before.core and
                after.arcane <= before.arcane and not 推进副核心(state, before, after) then
                return
            end
            priority, reason, protected = deploymentReason(state, data, before, after, card, old, synergy, keep,
                freeChoice, meleeSwap, value, oldValue)
            if not priority then return end
            if before.owned[card.name] and not freeChoice and not from and priority >= 5 and not (copy and value > 0) then
                if not (fill and not old and copy) then return end
                reason = "前四回合同名补位"
            end
            -- 能同时补齐整备盟约和改善场面时，优先把新干员部署上场。
            for _, bond in ipairs(整备盟约) do
                if before.counts[bond] == 1 and after.counts[bond] == 2 then
                    priority = math.min(priority, 5)
                end
            end
        end
        -- 镜匠优先于普通补位和一费牌，仍先满足当前阶段的核心和副核心目标。
        if fill and 前期优先干员[card.name] then
            if index or reason == "合成精锐" then
                priority = math.min(priority, 3)
            else
                priority = math.min(priority, 6) -- 只留对子时先填棋盘空位
            end
        end
        -- 奇迹按拥有的不同名干员计算，留整备区和上场都能补齐。
        local addMiracle = needMiracle and card.bonds.奇迹 and not before.owned[card.name]
        if addMiracle then
            priority = 1
            -- 新奇迹在整备区也会点亮盟约。若这让原干员的叠层生效，优先留在场上。
            if old and miracle == 1 and after.counts.奇迹 == 2 then
                local activated = 干员优先级计算(state, data, after)
                oldValue = math.max(oldValue, activated(old))
            end
        end
        local completeAgility = before.subCore < 2 and after.subCore == 2
        local completed = early and ((completeAgility and 1 or 0) + (addMiracle and miracle == 1 and 1 or 0)) or 0
        local progress = early and (after.subCore - before.subCore + (addMiracle and 1 or 0)) or 0
        -- 副核心进度优先。副盟约先看是否达标，未达标时保留原有换人保护再比人数。
        local secondaryDone, secondary = 目标进度(after, state.副核心盟约)
        local minorDone, minor = 目标进度(after, state.副盟约)
        -- 高本近战优先换本数较低的位置。
        local tank = freeChoice and index and card.prof == "TANK"
        local meleeGain = meleeSwap and oldLevel > 0 and (level >= 5 or (tank and level >= 4)) and
            math.max(0, level - oldLevel) or 0
        local factionBonus = freeChoice and index and not copy and 奖励激活阵营(card, after)
        -- 相同任务优先买一费，免费奖励与整备区调动不加价差分。
        local cheap = not freeChoice and not from and card.price == 1
        -- 同名仅在实际部署时计入叠层效果，单纯留对或合成不加分。
        local benefit = (index or addMiracle) and value or 0
        local pick = {
            card = card,
            from = from,
            action = index and "deploy" or "waitingZone",
            格子Index = index,
            overwrite = old and true or false,
            keep = keep,
            reason = reason,
            额外激活阵营 = factionBonus or nil,
        }
        if byLevel and old then
            -- 先比较新激活的档位。同一任务优先派高本，再选本数最低的合法换下者。
            pick.rank = {
                -priority, level, -oldLevel, secondaryDone, minorDone,
                math.min(after.core, target), secondary, minor, after.core,
                old.star == 2 and -1 or 0, old.装备 and -#old.装备 or 0,
                factionBonus and 1 or 0, tank and 1 or 0, from and 1 or 0,
                copy and -1 or 0, synergy, cheap and 1 or 0,
            }
        else
            pick.优先原因 = 优先原因[benefit]
            pick.rank = { benefit, -priority, completed, progress, secondaryDone, secondary, minorDone, -oldValue,
                index and copy and -1 or 0, fill and from and 1 or 0, cheap and 1 or 0, after.subCore,
                late and after.factionCount == 3 and 1 or 0,
                after.arcane >= 2 and after.arcane or 0, early and 0 or after.core, protected and -1 or 0,
                meleeGain, index and 1 or 0, old and 0 or 1,
                old and old.star == 2 and oldLevel >= 4 and -1 or 0,
                from and card.star or 0, keep == "整备特质" and 1 or 0, minor, late and after.factionCount or 0,
                after.arcane,
                synergy,
                level - oldLevel,
                factionBonus and 1 or 0, tank and 1 or 0, old and state.waitingZone1Star[old.name] and -1 or 0 }
            -- 第十三回合起仍优先填空位，留对和合成按原任务档位与换人比较。
            if byLevel then table.insert(pick.rank, 1, index and 0 or -priority) end
        end
        -- 只在可付费购买的一本近战之间排序。同档及同名不同落点仍比较原有阵容收益。
        local order = not byLevel and not freeChoice and not from and 一本近战优先级(card)
        if order then
            if not bestMelee or order > meleePriority or (order == meleePriority and betterPick(pick, bestMelee)) then
                bestMelee, meleePriority = pick, order
            end
        elseif betterPick(pick, best) then
            best = pick
        end
        return true
    end
    local function 阵营医疗(prof, bonds)
        return prof == "MEDIC" and state.锁定阵营 and bonds[state.锁定阵营]
    end
    local 补齐奥术 = before.arcane + 1 == (state.副核心盟约.奥术 or state.副盟约.奥术)
    -- 这里只检查有效目标，是否能调动现有对子由整备区遍历时判断。
    local function 可从整备区增员(bonds)
        for name in pairs(bonds) do
            local n = state.副核心盟约[name] or state.副盟约[name]
            if n and (before.counts[name] or 0) < n then return true end
        end
    end
    local function 优先调动(oper)
        if before.field[oper.name] and 叠层优先级(oper) > 0 then return true end
        -- 整备特质干员若兼任多个核心或副核心，也要参与上场比较。
        local value = 选人优先级(oper)
        return value > 0 and (value == 5 or not hasReserveEffect(data, oper)) and
            (state.waitingZone1Star[oper.name] or 0) < 2
    end
    local function considerDeployment(card, from)
        if 禁用干员(state, card) or 仅限整备区(card) then return end
        local free, slots = findFree格子(state, card, data, active, 选人优先级(card))
        -- 叠层副本有合法空位就直接补位。普通副本仍只在前四回合填空。
        if before.field[card.name] then
            local stack = 叠层优先级(card)
            if free and (fill or stack > 0) then
                return consider(card, nil, nil, free, formation(state, data, free, card), from)
            end
            if stack == 0 then return end
        end
        -- 兼任干员在整备区也按商店同样的补位、增员和升档规则重新比较。
        local direct = (byLevel and not free) or not from or 兼任场上盟约(state, data, card.bonds) or 阵营医疗(card.prof, card.bonds) or
            优先调动(card)
        local deployable = false
        for _, i in ipairs(slots) do
            local old = state.已部署格子[i]
            local upgrade = card.core and before.core >= target and old and old.core and (direct or 补齐奥术)
            if (not old or old.name ~= card.name) and (not free or i == free or (upgrade and not byLevel)) then
                local after = formation(state, data, i, card)
                -- 后期整备特质精锐留在整备区，只有确实能凑齐助力时才单为助力调出。
                local addAssist = after.assist > before.assist and (early or not from or
                    after.assist == (state.副核心盟约.助力 or state.副盟约.助力) or
                    card.star ~= 2 or not hasReserveEffect(data, card))
                if direct or (fill and i == free) or (after.core > before.core and (not early or before.core < target)) or
                    addAssist or after.arcane > before.arcane or 推进副核心(state, before, after) then
                    if consider(card, nil, nil, i, after, from) then deployable = true end
                end
            end
        end
        return deployable
    end
    local function evaluateCard(card)
        if not card.buyable or not card.name or card.name == "" or 禁用干员(state, card) then return end
        if offers[card.name] == 0 then return end -- 前三回合近战已买满，免费奖励和整备区调动不受限
        if not freeChoice and state.本轮已售 and state.本轮已售[card.name] == state.round then return end
        -- 连锁奖励已登记在整备区，只重算上场目标，不能再按新领一张判断合成。
        if rewardReceived then return considerDeployment(card) end
        local reserveUnit = 整备特质留牌[card.name]
        local paid = state.purchases[card.name] or 0
        if not freeChoice and 限购三张(card) and paid >= 3 then return end
        local reserve = reserveReason(state, data, before, card)
        local rewardBond, lower
        if freeChoice and threeReward and not early then
            rewardBond, lower = 整备盟约.奖励留牌(state, data, before, card, threeReward)
        end
        if 仅限整备区(card) and not reserve and not rewardBond then return end
        local fielded = before.field[card.name]
        local dual = 兼任场上盟约(state, data, card.bonds)
        local faction = state.锁定阵营 and card.bonds[state.锁定阵营]
        local chase = not freeChoice and 追购阵营副本(state, data, before, card)
        -- 免费副本也能提前合成。已有精锐时不再为前四回合补位或留对买下一组。
        local hasElite = (fielded and fielded.star == 2) or state.waitingZone2Star[card.name]
        if (dual or faction or reserveUnit) and not freeChoice and hasElite then return end
        -- 免费奖励若在整备区合成，也要先评估精锐能否上场。
        if (not freeChoice or fieldSameCount(state, card.name) > 0) and willMerge(state, card) then
            if not freeChoice and not shopOnly and state.对子本数 and state.对子本数[card.name] == state.level then
                deferred = { card = card, reason = "升本后合成" }
            else
                local preferred = chase or (not freeChoice and card.price == 1)
                merging[card.name] = true
                consider(card, preferred and 5 or 6, "合成精锐")
            end
            return
        end
        -- 先调动整备区同名卡，付费副本用于凑对。兼任干员能上场时不再比较纯留牌。
        local preferField = dual or 阵营医疗(card.prof, card.bonds)
        local useBench = not freeChoice and not fielded and before.owned[card.name] and
            (preferField or (not shopOnly and (可从整备区增员(card.bonds) or 优先调动(card))))
        if not useBench and (not fielded or fill or 叠层优先级(card) > 0) then
            local deployable = considerDeployment(card)
            if deployable and (preferField or rewardBond) then return end
        end
        if freeChoice then
            if early and reserve == "奇迹" then consider(card, 1, reserve) end
            if rewardBond then
                -- 上场和场上合成优先，其次补齐整备盟约，再考虑用更高本替换已达标的成员。
                consider(card, lower and 12 or 11, lower and ("整备区" .. rewardBond .. "升档") or rewardBond)
            end
            -- 直接合成或上场优先。四本医疗也可留第二张等三合一，至少留一格周转。
            local minTier = card.prof == "MEDIC" and 4 or 5
            if fielded and fielded.star == 1 and 策略本数(state, card) >= minTier and mergeSize(card) == 3 and
                not state.waitingZone1Star[card.name] and not state.waitingZone2Star[card.name] and
                benchCount + 1 < waitingZoneLimit then
                consider(card, 12, "高本奖励留对")
            end
            return
        end
        -- 已有一张一星时允许买第二张占第十格。普通单卡仍需留一格周转。
        local held = 同名一星数(state, card.name)
        local pair = held == 1 and mergeSize(card) == 3
        if benchCount >= waitingZoneLimit or (benchCount + 1 == waitingZoneLimit and not pair) then return end
        if reserve then
            consider(card, (before.counts[reserve] or 0) == 1 and 5 or 9, reserve)
            return
        end
        -- 留对前检查剩余购买次数能否凑齐。
        if 限购三张(card) and paid + mergeSize(card) - held > 3 then return end
        -- 即便已有同名精锐，也可重新凑一组一费牌换取奖励，先为合成所需的普通副本留足空间。
        if card.price == 1 and (pair or benchCount + mergeSize(card) - held <= waitingZoneLimit) then
            consider(card, held > 0 and 7 or 8, "一费攒合成")
        elseif held == 1 and not hasElite and (fielded or dual or chase or reserveUnit) then
            -- 整备特质可以直接在整备区攒到精锐，不要求已上场或锁定阵营。
            local complete = held + (offers[card.name] or 0) >= mergeSize(card)
            consider(card, complete and 5 or (chase and 7 or 10), chase and "锁定阵营留对" or "预留合成")
        elseif state.level <= 2 and offers[card.name] and card.level and mergeSize(card) == 3 and not hasElite then
            -- 一、二本也可从同一批卡中直接买两张普通干员。
            if held + offers[card.name] >= 2 and benchCount + 2 - held <= waitingZoneLimit then
                consider(card, held == 1 and 10 or 11, "低本留对")
            end
        end
    end
    for _, card in ipairs(cards) do evaluateCard(card) end
    -- 已能购买第三张时直接合成，不先把整备区的第二张拖出换人。
    -- 补本阶段的场上目标也检查整备区。三选一和冻结只评估当前卡栏。
    if not freeChoice and not shopOnly then
        for slot = 1, #整备区 do
            local oper = state.waitingZoneSlots[slot]
            local info = oper and not oper.unknown and data.operators[oper.name]
            local bonds = info and bondsOf(data, oper)
            if bonds and not (merging[oper.name] and before.field[oper.name] and oper.star == 1) and
                (byLevel or fill or 优先调动(oper) or bonds[coreBond] or 兼任场上盟约(state, data, bonds) or 阵营医疗(info.prof, bonds) or
                    (early and (bonds.灵巧 or bonds.助力)) or
                    (可从整备区增员(bonds) and ((补齐奥术 and bonds.奥术) or (state.waitingZone1Star[oper.name] or 0) < 2))) and
                not oper.已尝试售出 and not 一费精锐(data, oper) and
                (not state.round or oper.上次部署回合 ~= state.round) then
                considerDeployment({
                    name = oper.name,
                    star = oper.star,
                    bonds = bonds,
                    core = bonds[coreBond] == true,
                    level = info.level,
                    prof = info.prof,
                    格子Kind = 格子KindOf(info, oper.name, data),
                }, slot)
            end
        end
    end
    -- 组内胜出的近战用自身实际收益与远程、医疗、高本和整备区方案比较。
    if bestMelee and betterPick(bestMelee, best) then best = bestMelee end
    return best and { best } or {}, deferred
end

--贪心规划:在占位快照上反复挑当前最优(priority 小者优先,同级取高档),直到没有可买
local buildFastPlan = function(cards, state, waitingZoneCount)
    local sim格子 = {}
    for 格子Index = 1, #state.已部署格子 do sim格子[格子Index] = state.已部署格子[格子Index] end
    local sim = { 已部署格子 = sim格子, 已部署格子Kinds = state.已部署格子Kinds }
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
local function benchOccupancy(slots)
    local count = 0
    for _, occupied in ipairs(slots) do
        if occupied then count = count + 1 end
    end
    return count
end

--- “干员已满”提示可能在格子腾出后仍显示，只拦截付费买干员。增员和领奖按实际格数判断。
local function 暂停购买干员(occupied)
    return occupied >= #整备区 or findOne("卫戍协议整备区已满", .88) ~= nil
end

local function buildPlan(cards, state, data, freeChoice, occupied, threeReward)
    if state.mode ~= "独立模拟" then return buildFastPlan(cards, state, occupied) end
    return independentPlan(cards, state, data, occupied, freeChoice, nil, nil, threeReward)
end

--- 奖励卡也有金色徽章。三选一的价格数字为青色 0，普通商店价格为黄色。
local function 免费卡位(i)
    local badge = point["卫戍协议商店徽章列表" .. i]
    if not badge then return end
    local x, y = badge[1] - scale(6), badge[2] + scale(25)
    return findOneStr(x .. "|" .. y .. "|59F4CA", .85)
end

-- 道具赠送的奖励可能只有一张，也可能落在第 4～6 格。按青色 0 价逐格确认。
local function 首个免费卡位(count)
    for slot = 1, count do
        if 免费卡位(slot) then return slot end
    end
end

local function 等待免费卡位(count, timeout)
    return wait(function() return 首个免费卡位(count) end, timeout, .15)
end

local function hasFreeChoice()
    local matches = 0
    for i = 1, 3 do
        if 免费卡位(i) then matches = matches + 1 end
    end
    return matches >= 2
end

local 格位详情 = {}

-- 商店 OCR 可能只读出名字或盟约，职业表中还有不在本季棋池里的干员。
function 格位详情.资料完整(info)
    return info and info.level and info.prof and info.bonds and info.position
end

-- 付费和三选一的新增格先留待核实，不按猜测的姓名登记购买、合成或部署。
function 格位详情.标记待补读(state, slot, card, paid, threeReward)
    if state.mode ~= "独立模拟" or not slot or 格位详情.资料完整(card) then return false end
    state.waitingZoneSlots[slot] = {
        unknown = true, 待补读 = true, 付费 = paid, 原名 = card.name,
        三合一 = threeReward and not 前期双核心(state) or nil,
    }
    log("干员资料不全，待补读整备格", slot, card.name)
    return true
end

--- 原卡位可能已变成同名奖励。用同名副本消失、原卡位清空或奖励界面确认合成。
local function mergeConfirmed(state, card, beforeSlots, reward)
    if not slotHasCard(card.slot) then return true end
    for _, slot in ipairs(waitingZoneSameSlots(state, card.name, 1)) do
        if beforeSlots[slot] and not 整备区快照(state, slot) then return true end
    end
    -- 领奖前就有零价选项，必须确认本张已消失、已换批，或有同名副本被消耗。
    if reward then
        local name = 卫戍协议干员ocr校正(ocro("卫戍协议商店名称列表" .. card.slot))
        return name and name ~= "" and not name:find("无法购买", 1, true) and name ~= card.name
    end
    return hasFreeChoice()
end

--买卡:双击卡位购买(单击只是选中,隔久了再点会变成取消),买后卡位清空成灰板(NO INFO);
-- 购买成功后按整备区差异定位干员。独立模拟单卡附赠的召唤物单独登记。
--新卡补的是最靠前的空位(三合一可能留下中间空位,不一定在占用末尾);
--合成会消耗新卡，不一定有新格，交给 mergeConfirmed 和 addAndMerge 处理。
local buyCard = function(card, state)
    local slotIndex = card.slot
    local slotPoint = point["卫戍协议商店卡位列表" .. slotIndex]
    local clickPos = { slotPoint[1] + scale(116), scale(930) }
    local beforeSlots = 整备区快照(state)
    if 暂停购买干员(benchOccupancy(beforeSlots)) then return "full" end
    -- 与 addAndMerge 共用同名一星合成门槛，星极只需两张。
    local merging = willMerge(state, card)
    log("整备区1星数量", state.waitingZone1Star[card.name], "场上数量", fieldSameCount(state, card.name), "判断", merging)
    if badgeColor(slotIndex, badgeGray) then
        log("购买转灰(金币不足):" .. card.name)
        return "failed"
    end
    tap(clickPos)
    ssleep(.5)
    tap(clickPos)
    --新卡落架有动画,等到出现新格为止(最多等4秒):第9回合三选一之后紧接着的购买实测要1~3秒才落位
    --(1~8回合都在1秒内),只查一次会误判失败,买到的卡不入账,之后同名凑三会被漏判
    ssleep(1)
    -- 买入最后一格也会弹“干员已满”。先确认新增格，避免漏记并中断原定的上场或替换。
    local landingGrid, full
    for _ = 1, 7 do
        landingGrid = waitingZoneNewSlot(state, beforeSlots, not merging and card)
        if landingGrid then break end
        full = full or findOne("卫戍协议整备区已满", .88)
        ssleep(.5)
    end
    if landingGrid then
        waitingZonePut(state, landingGrid, card.name, 1, card.bonds)
        log("购买:" .. card.name .. (card.core and "(精准)" or "") ..
            (card.prof and "[" .. card.prof .. "]" or "") .. " 落位格" .. landingGrid)
        return "bought", landingGrid
    elseif merging and mergeConfirmed(state, card, beforeSlots) then
        log("购买:" .. card.name .. "(新卡被合成消耗)")
        return "bought"
    elseif full then
        return "full"
    else
        log("购买失败:" .. card.name)
        return "failed"
    end
end

--- 等待整备区归位，确认原格清空后才移除登记。
local clearWaitingSlot = function(state, slot)
    ssleep(.4)
    if 整备区快照(state, slot) then
        ssleep(.4)
        if 整备区快照(state, slot) then return false end
    end
    waitingZoneDrop(state, slot)
    return true
end

--- 比较「剩余可放置角色」数字的白色笔画。场上拖走干员后空位增加，避免把出售失败误记成空格。
local function 剩余位置笔画()
    local rect = point["卫戍协议剩余可放置角色识别范围"]
    local mask, strokes = {}, 0
    for x = 0, 20, 2 do
        for y = 7, 30, 2 do
            local rgb = tonumber(getColor(rect[1] + scale(x), rect[2] + scale(y)), 16)
            local white = math.min(math.floor(rgb / 65536), math.floor(rgb / 256) % 256, rgb % 256) >= 146
            mask[#mask + 1] = white
            if white then strokes = strokes + 1 end
        end
    end
    if strokes >= 5 and strokes < #mask / 2 then return mask end
end

local function 空位数已变化(before)
    if not before then return false end
    for _ = 1, 2 do
        ssleep(.4)
        local after = 同帧读取(剩余位置笔画)
        if after then
            local changed = 0
            for j, white in ipairs(before) do
                if white ~= after[j] then changed = changed + 1 end
            end
            -- 1080p 和 720p 样本里同数字波动不超过 3 点，不同数字至少差 9 点。
            if changed >= 6 then return true end
        end
    end
    return false
end

--- 只售出原先登记的棋子，防止合成或换人后误卖同格的其他干员。售出失败保留登记，不重试。
local function 出售整备区干员(state, slot, oper, requireOccupied)
    if not oper or oper.unknown or not oper.name or oper.已尝试售出 or state.waitingZoneSlots[slot] ~= oper then return end
    if 整备区快照(state, slot) then
        local origin = 整备区[slot]
        oper.已尝试售出 = true
        log("尝试出售整备区干员", oper.name, slot)
        swipe_slow({ origin[1] + 整备区偏移(state), origin[2] }, point["卫戍协议右下角"])
        if not clearWaitingSlot(state, slot) then
            log("整备区干员仍在原位，停止重试", oper.name, slot)
            return
        end
    elseif requireOccupied then
        -- 调位时角标可能暂时消失，不能当成已经卖出或直接抹掉登记。
        return
    else
        waitingZoneDrop(state, slot)
    end
    local counts = oper.star == 2 and state.waitingZone2Star or state.waitingZone1Star
    local remaining = (counts[oper.name] or 1) - 1
    counts[oper.name] = remaining > 0 and remaining or nil
    if state.mode == "独立模拟" and state.对子本数 and oper.star == 1 then state.对子本数[oper.name] = nil end
    return true
end

-- 等连锁奖励领完再按当前登记格出售。兼顾道具合成、上回合遗留和同格回填，不触碰场上精锐。
local function 清理一费精锐(state, data)
    if state.mode ~= "独立模拟" then return end
    for slot = 1, #整备区 do
        local oper = state.waitingZoneSlots[slot]
        if 一费精锐(data, oper) and not oper.已尝试售出 and not oper.投影回合 then
            if 首个免费卡位(6) or not appear("卫戍协议战斗准备就绪", 2, .1) then return end
            log("清理整备区一费精锐", oper.name, slot)
            出售整备区干员(state, slot, oper)
        end
    end
end

--- 强制领取的黑名单干员只从整备区回收一次。第 12 回合起同时清理场上的镜匠。
local function 清理禁用干员(state)
    if state.mode ~= "独立模拟" then return end
    for slot = 1, #整备区 do
        local oper = state.waitingZoneSlots[slot]
        if oper and 禁用干员(state, oper) then 出售整备区干员(state, slot, oper) end
    end
    if (state.round or 0) < 镜匠出售回合 then return end
    for i, oper in ipairs(state.已部署格子) do
        if oper and oper.name == "镜匠" and not oper.已尝试售出 then
            local before = 同帧读取(剩余位置笔画)
            oper.已尝试售出 = true
            swipe_slow(state.场上拖动起点[i], point["卫戍协议右下角"])
            ssleep(.3)
            if appear("卫戍协议战斗准备就绪", 2, .1) and 空位数已变化(before) then
                state.已部署格子[i] = false
                log("已出售场上镜匠", i)
            else
                log("未确认场上镜匠售出，保留格位记录", i)
            end
        end
    end
end

--- 附赠召唤物和售后仍在原格的棋子共用落点，每个空闲格最多尝试一次。
local function 部署召唤物(state, from, origin)
    state.waitingZoneSlots[from] = { unknown = true }
    if state.mode == "独立模拟" then state.waitingZoneSlots[from].召唤物 = true end
    for i, slot in ipairs(state.召唤物格子 or {}) do
        if not slot.已占用 then
            if not appear("卫戍协议战斗准备就绪", 1, .1) then return end
            if not 整备区快照(state, from) then
                waitingZoneDrop(state, from)
                return
            end
            log("尝试部署召唤物，整备格", from, "召唤物格", i)
            swipe_slow(origin, slot.point)
            -- 只在出现朝向提示时补划，兼容无需选方向的召唤物。
            if appear("卫戍协议选择朝向", 1, .05) then deploy0(slot.point, slot.朝向) end
            if not appear("卫戍协议战斗准备就绪", 2, .1) then return end
            if clearWaitingSlot(state, from) then
                slot.已占用 = true
                log("召唤物已部署，格位", i)
                return
            end
        end
    end
    log("召唤物无可用落点，保留整备格", from)
end

-- 先结算干员和连锁奖励，再从各自的整备格直接部署附赠召唤物，不试卖。
local function 处理附赠召唤物(state)
    if state.mode ~= "独立模拟" then return end
    for slot, p in ipairs(整备区) do
        local oper = state.waitingZoneSlots[slot]
        if oper and oper.召唤物 and oper.待部署 then
            部署召唤物(state, slot, { p[1] + 整备区偏移(state), p[2] })
        end
    end
end

-- 独立模拟里，调位和从整备区上场都直接划完朝向，不依赖短暂的选向提示。
local function 独立模拟拖动部署(origin, tile, direction)
    swipe_slow(origin, tile)
    ssleep(.2)
    deploy0(tile, direction)
end

--- 划完方向后检查整备格，只用于处理被换回的棋子。
local deployBought = function(state, from, 格子Index, keep, checkSlot)
    -- 起点格缺失时也不在本回合反复尝试同一张卡。
    local oper = state.waitingZoneSlots[from]
    if state.mode == "独立模拟" and oper then oper.上次部署回合 = state.round end
    if checkSlot and not 整备区快照(state, from) then return false end
    local origin = 整备区[from]
    if not origin then
        log("未找到待部署格，跳过本次部署")
        return false
    end
    origin = { origin[1] + 整备区偏移(state), origin[2] }

    local tile = state.已部署格子Points[格子Index]
    log("从待部署格", from, "部署到场上格", 格子Index)
    if state.mode == "独立模拟" then
        local direction = state.已部署格子朝向 and state.已部署格子朝向[格子Index]
        独立模拟拖动部署(origin, tile, direction or "右")
    else
        swipe_slow(origin, tile)
        if not appear("卫戍协议选择朝向", 1, .05) then
            log("未进入朝向选择，部署失败")
            return false
        end
        local direction = state.已部署格子朝向 and state.已部署格子朝向[格子Index]
        deploy0(tile, direction or "右")
        if not appear("卫戍协议战斗准备就绪", 2, .1) then
            log("朝向确认后未返回商店，跳过出售")
            return nil
        end
    end
    if clearWaitingSlot(state, from) then return true end

    local old = state.已部署格子[格子Index]
    if old and (keep or 禁用干员(state, old)) then
        state.waitingZoneSlots[from] = old
        local counts = old.star == 2 and state.waitingZone2Star or state.waitingZone1Star
        counts[old.name] = (counts[old.name] or 0) + 1
        if keep then
            log("整备区保留", old.name, keep, "格位", from)
        else
            出售整备区干员(state, from, old)
        end
        return true
    end

    -- 即使本地把目标格记为空，实际换人后旧棋子仍会回到起点。再次上场会把新棋子换回来。
    log("尝试出售换下的棋子，待部署格", from)
    swipe_slow(origin, point["卫戍协议右下角"])
    if clearWaitingSlot(state, from) then
        log("已售出换下的棋子，待部署格", from)
    else
        部署召唤物(state, from, origin)
    end
    return true
end

-- 买到的干员入整备区并检查合成。场上被选中的同名一星原地变精锐，其余同名一星撤下。
--返回"field"=2星已自动落场 / "waitingZone",格号=2星落在整备区 / nil=没合成
local addAndMerge = function(state, card)
    local name = card.name
    state.waitingZone1Star[name] = (state.waitingZone1Star[name] or 0) + 1
    local fieldSame = fieldSameCount(state, name)
    log("整备区1星数量", state.waitingZone1Star[name], "场上数量", fieldSame)
    local required = mergeSize(card)
    local total = state.waitingZone1Star[name] + fieldSame
    if state.mode == "独立模拟" and required == 3 and (state.level <= 2 or state.对子本数) then
        -- 以实际落位为准。免费领取、道具和星极的两张合成不受付费留对限制。
        state.对子本数 = state.对子本数 or {}
        state.对子本数[name] = total == 2 and state.level <= 2 and state.level or nil
    end
    if total < required then return end
    -- 独立模拟先比合成前的常驻装备数。件数相同或极速模拟沿用先上后左的顺序。
    local firstGrid, bestCount
    for 格子Index, oper in ipairs(state.已部署格子) do
        if oper and oper.star == 1 and oper.name == name then
            local count = 0
            if state.mode == "独立模拟" then
                -- 看到满装备弹窗时，即使本地漏记了装备名，也能确认已有两件。
                count = oper.装备已满 and 2 or (oper.装备 and #oper.装备 or 0)
            end
            if not firstGrid or count > bestCount then
                firstGrid, bestCount = 格子Index, count
            elseif count == bestCount then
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
                if state.mode == "独立模拟" then
                    log("精锐落点", name, "保留格", firstGrid, "合成前装备数", bestCount, "腾空格", 格子Index)
                end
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
    return "waitingZone", sameSlots[1]
end

--2星落在整备区(场上没有同名1星时)才需要拖部署:部署到同类空格;没空格就留在整备区等后续
local deployStar2 = function(state, card, data)
    local team, value, active, stack
    if state.mode == "独立模拟" then
        if 禁用干员(state, card) or 仅限整备区(card) then return end
        team = 当前阵容(state, data)
        value, active, stack = 干员优先级计算(state, data, team)
    end
    local 格子Index = findFree格子(state, card, data, active, value and value(card))
    if not 格子Index then return end
    if team and not 前期补位(state) then
        if team.field[card.name] and stack(card) == 0 then return end
        if not 前期双核心(state) and card.core and team.core >= 3 and value(card) < 3 and
            not 可增加精准(state, formation(state, data, 格子Index, card)) then
            return
        end
        if value(card) < 5 and hasReserveEffect(data, { name = card.name, star = 2 }) then return end
    end
    ssleep(1) --等合成撤人动画
    -- 二星只从合成登记格拖出，占用末尾可能是其他干员。
    local from = waitingZoneSameSlots(state, card.name, 2)[1]
    if from and not 整备区快照(state, from) then ssleep(.5) end
    if not from or not 整备区快照(state, from) then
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
        if state.mode == "独立模拟" then 当前阵容(state, data) end
        log("部署2星:" .. tostring(card.name))
    end
end

--- 升档后逐张检查同名副本，保留一费、对子、整备特质和必要的远见、奇迹。
local function 清理低本副本(state, data, name, landingGrid)
    for slot = 1, #整备区 do
        local oper = state.waitingZoneSlots[slot]
        if slot ~= landingGrid and oper and oper.name == name and not oper.已尝试售出 then
            local remaining = formation(state, data, nil, nil, slot)
            if not reserveReason(state, data, remaining, oper, true) then
                出售整备区干员(state, slot, oper)
            end
        end
    end
end

--- 普通购买、免费三选一和整备区增员共用部署及换人登记。极速模拟还需要复核批量计划中的旧占位。
local function deployPick(state, pick, landingGrid, data)
    local card, index = pick.card, pick.格子Index
    local old = state.已部署格子[index]
    if old and not (pick.overwrite and (state.mode == "独立模拟" or replaceable(old))) then
        index = findFree格子(state, card, data)
        old = nil
    end
    if not index then return false end
    local incoming = state.waitingZoneSlots[landingGrid]
    local deployed = deployBought(state, landingGrid, index, pick.keep, pick.from ~= nil)
    if not deployed then
        log("部署失败", card.name)
        return deployed
    end
    local star = pick.from and card.star or 1
    state.rank = (state.rank or 0) + 1
    state.已部署格子[index] = {
        name = card.name,
        star = star,
        装备 = incoming and incoming.装备,
        装备已满 = incoming and incoming.装备已满,
        投影回合 = incoming and incoming.投影回合,
        prof = card.prof,
        core = card.core,
        bonds = card.bonds,
        level = card.level,
        rank = state.rank,
    }
    if state.mode == "独立模拟" then
        当前阵容(state, data)
    end
    local counts = star == 2 and state.waitingZone2Star or state.waitingZone1Star
    local remaining = (counts[card.name] or 1) - 1
    counts[card.name] = remaining > 0 and remaining or nil
    if state.mode == "独立模拟" and old then
        -- 确认旧卡回到整备区后才保护实际格位。合成会自然清除标记，不影响新卡。
        if pick.keep and state.waitingZoneSlots[landingGrid] == old and 换下留牌原因(state, data, old) then
            for _, slot in ipairs(waitingZoneSameSlots(state, old.name, old.star)) do
                state.waitingZoneSlots[slot].换下保留回合 = state.round
            end
        end
        if old.level and 策略本数(state, card) > 策略本数(state, old) then
            清理低本副本(state, data, old.name, landingGrid)
        end
    end
    return true
end

-- 无合适的上场目标时仍须领奖，只有黑名单干员可领时才选他们。
local function 奖励备选优先级(state, card)
    if state.mode ~= "独立模拟" then return 1 end
    if 独立模拟干员黑名单[card.name] then return 4 end
    if 禁用干员(state, card) then return 3 end
    if 仅限整备区(card) then return 2 end
    return 1
end

-- 连锁领奖或补读可能改变落点。排除奖励本人重算，核实两格占用后才卖旧人，失败时保留高本。
function 格位详情.保留整备奖励(state, data, slot, card, three)
    local before = formation(state, data, nil, nil, slot)
    local bond, lower = 整备盟约.奖励留牌(state, data, before, card, three)
    if not bond then return end
    if lower then
        local old = state.waitingZoneSlots[lower]
        if 整备区快照(state, slot) and 出售整备区干员(state, lower, old, true) then
            log("三合一整备区升档", bond, old.name, lower, "换成", card.name, slot)
        else
            log("未确认低本售出，保留三合一奖励", bond, card.name, slot)
        end
    else
        log("保留三选一整备盟约", bond, card.name, "整备格", slot)
    end
    return true
end

--- 只处理免费领取后落在整备区的棋子。连锁合成结束后依次处理，前一张上场可能改变后续目标。
local function 处理三选一奖励(state, data, rewards)
    清理一费精锐(state, data)
    for _, reward in ipairs(rewards) do
        local slot, oper, pick = reward.slot, reward.oper, reward.pick
        if oper and state.waitingZoneSlots[slot] == oper and not oper.已尝试售出 and not 一费精锐(data, oper) then
            if not appear("卫戍协议战斗准备就绪", 2, .1) then return end
            local card = pick.card
            -- 留对的第二张已经在整备区。不能把它当作又一张新卡重新计算合成。
            local reserve = pick.action == "waitingZone" and oper.star == 1 and fieldSameCount(state, card.name) == 1
            if #rewards > 1 then
                local occupied = benchOccupancy(整备区快照(state))
                pick = independentPlan({ card }, state, data, occupied, true, false, true)[1]
                if pick then reserve = false end
            end
            local deployed = false
            if reserve then
                log("保留三选一高本对子", card.name, "整备格", slot)
            elseif pick and pick.action == "deploy" then
                pick.from, card.star = slot, oper.star
                deployed = deployPick(state, pick, slot, data)
                if deployed == nil then return end
                if not deployed and not appear("卫戍协议战斗准备就绪", 2, .1) then return end
            end
            if not reserve and not deployed then
                if not 格位详情.保留整备奖励(state, data, slot, card, reward.三合一) then
                    出售整备区干员(state, slot, oper)
                end
            end
        end
    end
    处理附赠召唤物(state)
end

--合成后右起三个卡位为免费奖励。沿用各模式的选人和部署策略，领取后也可能再次合成。
local choose = function(state, data, onlyFree, sources)
    local rewards, previous = {}, nil
    sources = sources or {}
    for batch = 1, onlyFree and 6 or 3 do
        local threeReward = table.remove(sources, 1) == 3
        ssleep(2) --等合成动画+自动刷新+3选1出现
        if onlyFree and not 等待免费卡位(3, .8) then break end
        local beforeSlots = 整备区快照(state)
        local occupied = benchOccupancy(beforeSlots)
        if occupied >= #整备区 then
            if not 首个免费卡位(3) then
                处理三选一奖励(state, data, rewards)
                return
            end
            log("免费干员暂无落位空格，保留奖励界面")
            return "pending"
        end
        local options = {}
        for slotIndex = 1, 3 do
            -- 寻呼模块可能不足三张，只读已确认的免费卡位。
            if not onlyFree or 免费卡位(slotIndex) then
                options[#options + 1] = analyzeCard(data, slotIndex, {}, true)
            end
        end
        log(options)
        if onlyFree then
            -- 道具和合成可能各排了一批奖励。只在零价候选确实变化后继续，避免重复点击滞留画面。
            local names = {}
            for _, option in ipairs(options) do
                names[#names + 1] = option.slot .. "=" .. (option.name or "")
            end
            local signature = table.concat(names, "|")
            if signature == "" then break end
            if signature == previous then
                log("免费候选未变化，停止重复领取", signature)
                break
            end
            previous = signature
        end
        local plan = buildPlan(options, state, data, true, occupied, threeReward)
        local pick = plan[1]
        if not pick then
            local best = math.huge
            for _, option in ipairs(options) do
                if option.buyable then
                    local priority = 奖励备选优先级(state, option)
                    if priority < best then best, pick = priority, { card = option } end
                end
            end
        end
        if not pick then break end
        local card = pick.card
        if onlyFree and not 免费卡位(card.slot) then break end
        local slotPoint = point["卫戍协议商店卡位列表" .. card.slot]
        local clickPos = { slotPoint[1] + scale(116), scale(930) }
        tap(clickPos)
        ssleep(.5)
        tap(clickPos)
        ssleep(1)
        local merging = willMerge(state, card)
        if merging and not mergeConfirmed(state, card, beforeSlots, true) then
            ssleep(.5)
            if not mergeConfirmed(state, card, beforeSlots, true) then
                log("未确认奖励合成，保留原登记", card.name)
                return "pending"
            end
        end
        log("三选一:" .. tostring(card.name) .. (card.core and "(精准)" or ""))
        if state.mode == "独立模拟" then
            local old = pick.格子Index and state.已部署格子[pick.格子Index]
            log("奖励计划", pick.reason or "无上场目标，领取后检查合成", "目标格", pick.格子Index or "-",
                "换下", old and old.name or "-", "优先原因", pick.优先原因 or "-", "额外激活阵营", pick.额外激活阵营 or "-")
        end
        --落位:三合一腾出的空位由最靠前的补上,不一定是占用末尾,按快照差异找新出现的格子;
        --合成时新卡被吃掉不会有新格,且merge分支用不到landingGrid,不用等
        local landingGrid
        if not merging then
            for _ = 1, 4 do
                landingGrid = waitingZoneNewSlot(state, beforeSlots, card)
                if landingGrid then break end
                ssleep(.5)
            end
            if not landingGrid then
                log("三选一未识别到新增待部署格，跳过部署:" .. tostring(card.name))
                if onlyFree or 首个免费卡位(3) then return "pending" end
                return
            end
            waitingZonePut(state, landingGrid, card.name, 1, card.bonds)
        end
        -- 连锁奖励可能仍遮住格位详情。领完后在商店重扫时再处理资料不全的干员。
        local pending = 格位详情.标记待补读(state, landingGrid, card, false, threeReward)
        local merge, mergedSlot
        if not pending then merge, mergedSlot = addAndMerge(state, card) end
        if state.mode == "独立模拟" then
            local slot = mergedSlot or (not pending and landingGrid)
            if slot then
                rewards[#rewards + 1] = { slot = slot, oper = state.waitingZoneSlots[slot], pick = pick, 三合一 = threeReward }
            end
            -- 进阶增员可能已有多批奖励在等待，连锁合成产生的新奖励排在后面。
            if merge then sources[#sources + 1] = mergeSize(card) end
        elseif merge == "waitingZone" then
            deployStar2(state, card, data)
        elseif not merge and pick.action == "deploy" then
            deployPick(state, pick, landingGrid, data)
        end
        if not merge then
            if not onlyFree then
                处理三选一奖励(state, data, rewards)
                return
            end
            -- 两批切换时卡位会短暂清空，等下一批出现后再读名字。
            if not 等待免费卡位(3, .8) then break end
            log("领取后仍有零价干员，检查下一批", batch + 1)
        elseif onlyFree and benchOccupancy(整备区快照(state)) < occupied then
            previous = nil -- 确认合成吃掉了副本，新奖励可能与上一批同名。
        end
    end
    if not onlyFree then return end
    if not wait(function() return not 首个免费卡位(3) end, 1, .1) then return "pending" end
    处理三选一奖励(state, data, rewards)
end

--执行规划:返回 "progress" 有购买或整备区部署 / "none" 没买成 / "changed" 合成后卡栏刷新 / "retry" 跳过失败卡位重选 / "full" 整备区已满
local execute = function(plan, state, data, failedSlots)
    local bought = false
    log("plan:", plan)
    for _, pick in ipairs(plan) do
        local card = pick.card
        if pick.from then
            deployPick(state, pick, pick.from, data)
            return "progress"
        end
        local result, landingGrid = buyCard(card, state)
        if result == "full" then return result end
        if result == "bought" then
            bought = true
            if 格位详情.标记待补读(state, landingGrid, card, true) then
                处理附赠召唤物(state)
                return "progress"
            end
            local name = card.name
            if state.mode == "独立模拟" then
                state.purchases[name] = (state.purchases[name] or 0) + 1
            end
            local merge = addAndMerge(state, card)
            if merge then
                -- 一费精锐在整备区等领奖后售出，即使棋盘有空位也不提前拖上场。
                if merge == "waitingZone" and not (state.mode == "独立模拟" and card.price == 1) then
                    deployStar2(state, card, data)
                end
                -- 合成后自动刷新，处理完奖励后重新扫描。
                return choose(state, data, nil, { mergeSize(card) }) or "changed"
            elseif pick.action == "deploy" then
                deployPick(state, pick, landingGrid, data)
            end
            处理附赠召唤物(state)
        else
            failedSlots[card.slot] = true
            if state.mode == "独立模拟" then return "retry" end
        end
    end
    return bought and "progress" or "none"
end

--- 确认可升级的罗马数字后双击。中间等级可能因余额不足变灰，独立模拟升到六本后有固定的满级标记。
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
    if mode == 模拟模式.独立模拟 and currentLevel == 5 and not appear(shopLevelKey(mode, 6), 2, .1) then
        log("未确认六本满级标记，保留五本记录，下回合重新识别")
        return false
    end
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

-- 刷新后返回 true 时重新执行购买规划，返回 false 时检查是否冻结并结束本轮商店。
-- 仅用卡位颜色无法区分同价干员。全亮时复核首个可买卡名，独立模拟出现灰卡时由外层重读。
local refresh = function(state, cardCount, cards, blocked)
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
        -- 满员时规划没读金卡名。即使价格颜色未变，每刷新一批也要回去重新判断留牌。
        if state.mode == "独立模拟" and (blocked or newSig:find("2", 1, true)) then
            -- 末轮即使全是灰价，也要重看能否筹钱买入，按钮仍亮时可继续刷下一批。
            if state.round >= 14 and newSig:find("2", 1, true) then return true end
            return newSig:find("1", 1, true) ~= nil
        end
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

-- 独立模拟只配发已经进入装备区的道具。按本赛季名称白名单匹配，未知道具留在原格。
local 装备类别 = {}
for kind, names in pairs({
    生存 = {
        "坚守盾牌", "歌利亚头盔", "奥术法阵", "坚固维式重锤", "乌萨斯呼吸器", "不退者之盾", "蜂鸣器",
        "M3茧甲", "天马之盔", "不退者力场", "不退者卫护系统", "天马之耀", "汲取者之喙", "佣兵名牌",
        "虹彩活血饮料", "雪祀之衣", "伪装服", "不屈弹射器",
    },
    输出 = {
        "维式重锤", "源石溶剂", "战栗维式重锤", "萨尔贡浓茶", "卫戍推荐信", "灵巧涡轮手套", "叙拉古正装",
        "精准狙击镜", "炎国短刀", "迅捷作战粮", "阿戈尔重刃", "加速维式重锤", "突袭手雷", "多功能补剂",
        "伊比利亚骨刺刀", "卡西米尔竞技旗", "灼燃维式重锤", "莱塔尼亚小鼓", "谢拉格不融冰", "可靠怀表",
        "驱逐者警棍", "动能单手弩", "双模机械臂", "电流维式重锤", "瓶装烈性反应", "驱逐者瓦斯", "天马之枪",
        "变形同构体", "动能加速器", "汲取者之心", "终极维式重锤", "动能轰击弩", "汲取者之镰", "驱逐者防暴装备",
    },
    医疗 = { "护盾无人机", "聚合急救箱" },
    一次性 = {
        "盟约之币", "随身身份牌", "紧急调度券", "精打细算玩偶", "简易通讯机", "见钱眼开玩偶", "驮兽储蓄罐",
        "定期存折", "寻呼模块", "一次性促销券", "信标", "拟态物质", "博士投影", "人事部记录", "投机骰子", "人事部文档",
    },
}) do
    for _, name in ipairs(names) do 装备类别[name] = kind end
end

-- 普通生存装给前排。减阻挡、降低仇恨或禁疗的装备给后排，避免削弱阻挡位。
local 后排生存 = { 雪祀之衣 = true, 伪装服 = true, 虹彩活血饮料 = true, 不屈弹射器 = true }
-- 详情标题不区分进阶版本，按可能的最大增员数量预留位置。
local 增员道具 = { 紧急调度券 = 2, 简易通讯机 = 2, 拟态物质 = 1 }
local function 装备目标(state, name, data)
    local kind = 装备类别[name]
    -- 信标会销毁目标，投机骰子会强制更换指令，留给手动操作。
    if not kind or name == "信标" or name == "投机骰子" then return end
    if name == "人事部文档" and not state.远程备选 then return end
    local best, bestScore
    for i, oper in ipairs(state.已部署格子) do
        if oper and oper.name and not oper.unknown and not 禁用干员(state, oper) then
            local role = 场上格子类别(state, i, oper, data)
            local melee, ranged, medic = role == "近战格子", role == "远程格子", role == "医疗格子"
            local count = oper.装备 and #oper.装备 or 0
            -- 一次性使用后不占格，但满两格时游戏仍会要求销毁一件旧装备。
            local eligible = count < 2 and not oper.装备已满 and not oper.投影回合
            local priority = 0
            if kind == "医疗" then
                eligible = eligible and medic
            elseif kind == "生存" then
                eligible = eligible and ((后排生存[name] and ranged) or (not 后排生存[name] and melee))
            elseif kind == "输出" then
                eligible = eligible and not medic and (name ~= "精准狙击镜" or ranged)
                if name == "战栗维式重锤" and melee or name == "灼燃维式重锤" and oper.prof == "CASTER" then
                    priority = 4
                elseif ranged then
                    priority = oper.core and 3 or 2
                end
            elseif name == "博士投影" then
                eligible = eligible and oper.star == 1
            elseif name == "拟态物质" and oper.star == 1 and state.waitingZone1Star[oper.name] then
                priority = 4
            end
            -- 同类目标优先精锐和高本。增益道具优先精准，再考虑已有装备数量。
            local score = priority * 100 + (oper.core and 30 or 0) + (oper.star or 1) * 10 +
                策略本数(state, oper) - count * .1
            if eligible and (not best or score > bestScore) then best, bestScore = i, score end
        end
    end
    return best
end

-- 点开后视角会变化，右上角准备按钮仍可见。只读左侧标题，避免匹配说明中的其他道具名。
function 格位详情.读取名称(data, origin, isItem)
    tap(origin)
    local name
    if appear("卫戍协议格位详情", 1, .08) then
        ssleep(.2)
        local keys = { "卫戍协议格位名称", isItem and "卫戍协议装备技能名称" or nil }
        for _, key in ipairs(keys) do
            local ok, text = pcall(ocro, key)
            if ok and text then
                text = text:gsub("%s", ""):gsub("　", "")
                if isItem and data.items[text] and 装备类别[text] then
                    name = text
                    break
                end
                if not isItem then
                    -- 只用校正后的完整姓名，召唤物或不完整文字不能通过包含匹配认成干员。
                    text = 卫戍协议干员ocr校正(text:gsub("奧", "奥"))
                    if 格位详情.资料完整(data.operators[text]) then
                        name = text
                        break
                    end
                end
            end
        end
    end
    tap("卫戍协议关闭格位详情")
    ssleep(.4)
    return name, disappear("卫戍协议格位详情", 1, .1) and appear("卫戍协议战斗准备就绪", 1, .1)
end

-- 驰援等来源可能直接填入整备区。按当前阵容评估一次，不沿用商店按残缺名字选出的格子。
function 格位详情.处理补读干员(state, data, slot, name, paid, occupied, threeReward)
    local info = data.operators[name]
    local card = {
        name = name,
        star = 1,
        prof = info.prof,
        level = info.level,
        position = info.position,
        price = info.price,
        upgradeCount = info.upgradeCount,
        buyable = true,
        bonds = info.bonds,
        core = info.bonds[coreBond] == true,
        格子Kind = 格子KindOf(info, name, data),
    }
    -- 实际占位已经确认，先按获得前的阵容选位，避免把同一张再算作留对或合成。
    local pick = independentPlan({ card }, state, data, occupied - 1, not paid, true, true)[1]
    local keep
    if not pick and not 禁用干员(state, card) then
        keep = 同名一星数(state, name) > 0 and "保留对子" or reserveReason(state, data, formation(state, data), card)
    end
    if paid then state.purchases[name] = (state.purchases[name] or 0) + 1 end
    if willMerge(state, card) then
        -- 详情仍在原格，不能仅凭旧计数推断曾经发生合成，也不能误卖可能已精锐的棋子。
        state.waitingZoneSlots[slot] = { unknown = true, 待补读 = true, 补读回合 = state.round, 三合一 = threeReward }
        log("补读结果与合成计数冲突，保留整备格", slot, name)
        return
    end
    waitingZonePut(state, slot, name, 1, card.bonds)
    addAndMerge(state, card)
    if pick and pick.格子Index then
        log("补读干员部署", name, slot, pick.格子Index, pick.reason)
        pick.from = slot
        deployPick(state, pick, slot, data)
    elseif threeReward and 格位详情.保留整备奖励(state, data, slot, card, true) then
        return
    elseif keep then
        log("补读干员保留", name, slot, keep)
    else
        log("补读干员计划售出", name, slot)
        出售整备区干员(state, slot, state.waitingZoneSlots[slot])
    end
end

-- 复用商店原有占位快照，已登记的干员和召唤物不点开。未识别的格子下回合再读。
function 格位详情.核对整备区(state, data, slots)
    for slot, p in ipairs(整备区) do
        local old = state.waitingZoneSlots[slot]
        if slots[slot] and (not old or (old.待补读 and old.补读回合 ~= state.round)) then
            if 首个免费卡位(3) then break end
            if 整备区快照(state, slot) then
                local origin = { p[1] + 整备区偏移(state), p[2] }
                local name, closed = 格位详情.读取名称(data, origin, false)
                if not closed then return end
                if name and 整备区快照(state, slot) then
                    log("补读整备格", slot, old and old.原名 or "未登记", name)
                    格位详情.处理补读干员(state, data, slot, name, old and old.付费, benchOccupancy(slots), old and old.三合一)
                    slots = 整备区快照(state)
                else
                    old = old or { unknown = true, 待补读 = true }
                    old.补读回合 = state.round
                    state.waitingZoneSlots[slot] = old
                    log("未确认整备格干员，暂时保留", slot)
                end
            end
        end
    end
    return slots
end

-- 拖动后等待视角复位，再连续两帧确认原格消失。失败不占装备格。
local function 配发装备(state, slot, origin, index, name)
    if not 装备区快照(state, slot) then return false end
    local oper = state.已部署格子[index]
    log("配发装备", slot, name, 装备类别[name], oper.name, index)
    swipe_slow(origin, state.已部署格子Points[index])
    ssleep(.55)
    if findOne("卫戍协议装备已满", .86) then
        tap("卫戍协议取消替换装备")
        oper.装备已满 = true
        -- 关闭替换弹窗后，格位详情和准备按钮可能分帧恢复。
        ssleep(.3)
        wait(function()
            return not findOne("卫戍协议装备已满", .86) and not findOne("卫戍协议格位详情") and
                findOne("卫戍协议战斗准备就绪")
        end, 2, .1)
        return false
    end
    if findOne("卫戍协议格位详情") then
        tap("卫戍协议关闭格位详情")
        ssleep(.5)
        return false
    end
    if not appear("卫戍协议战斗准备就绪", 1, .1) then return false end
    if 装备区快照(state, slot) then
        ssleep(.4)
        if 装备区快照(state, slot) then return false end
    end
    ssleep(.15)
    if 装备区快照(state, slot) then return false end
    if name == "人事部文档" then
        local xy = state.远程备选
        添加部署格子(state, xy, "远程格子")
        state.远程备选 = nil
        log("人事部文档已启用第九格（近战或远程）", state.mapId, xy[1], xy[2], xy.朝向 or "右")
    elseif name == "博士投影" then
        oper.投影回合 = state.round
    elseif 装备类别[name] ~= "一次性" then
        oper.装备 = oper.装备 or {}
        oper.装备[#oper.装备 + 1] = name
    end
    log("已配发", name, oper.name, "常驻装备", oper.装备 and #oper.装备 or 0)
    return true
end

-- 进阶增员道具可能连续送两张。首张触发合成时，第二张可能直接填回原格。
-- 在领取合成奖励前复核可能被吃掉的格子，不能用旧名字出售回填的干员。
local function 登记道具增员(state, data, before, count)
    ssleep(2)
    -- 整备格可能先腾空，稍后才显示零价候选。等动画稳定再核对增员和合成。
    local reward = 等待免费卡位(3, 1)
    local after = 整备区快照(state)
    local first, summon
    if count == 1 and not reward then first, summon = 单张新增格(before, after) end
    local observed, sources = {}, {}
    for slot, occupied in ipairs(after) do
        local old = state.waitingZoneSlots[slot]
        local info = old and old.star == 1 and data.operators[old.name]
        local merging = info and willMerge(state, { name = old.name, upgradeCount = info.upgradeCount })
        if occupied and slot ~= summon and (not before[slot] or (reward and merging)) then
            local p = 整备区[slot]
            local name, closed = 格位详情.读取名称(data, { p[1] + 整备区偏移(state), p[2] }, false)
            observed[slot] = name or false
            if not closed then return false end
        end
        if merging and before[slot] and (not occupied or (observed[slot] and observed[slot] ~= old.name)) then
            sources[#sources + 1] = mergeSize(info)
            addAndMerge(state, {
                name = old.name,
                level = info.level,
                prof = info.prof,
                bonds = info.bonds,
                core = (info.bonds or {})[coreBond],
                upgradeCount = info.upgradeCount
            })
        end
    end
    for slot, name in pairs(observed) do
        local old = state.waitingZoneSlots[slot]
        if old and old.name and old.name ~= name then
            local counts = old.star == 2 and state.waitingZone2Star or state.waitingZone1Star
            local n = (counts[old.name] or 1) - 1
            counts[old.name] = n > 0 and n or nil
        end
        if not name then
            state.waitingZoneSlots[slot] = { unknown = true, 待补读 = true, 补读回合 = state.round }
        elseif not old or old.name ~= name then
            waitingZonePut(state, slot, name, 1, data.operators[name].bonds)
            state.waitingZone1Star[name] = (state.waitingZone1Star[name] or 0) + 1
        end
    end
    if summon then
        登记附赠召唤物(state, summon, observed[first] or "道具增员", first)
        处理附赠召唤物(state)
    end
    -- 两次同时合成时，整备格号不能证明领奖顺序。来源不同则两批均不按三合一卖人。
    if #sources == 2 and sources[1] ~= sources[2] then sources = { 0, 0 } end
    if reward and choose(state, data, true, sources) then return false end
    清理禁用干员(state)
    return true
end

-- 促销券只领青色 0 价的装备，进阶券可领两件。普通商店的付费装备只在冻结后购买。
local function 领取免费装备()
    for _ = 1, 2 do
        local slot = 首个免费卡位(6)
        if not slot then break end
        local p = point["卫戍协议商店卡位列表" .. slot]
        local pos = { p[1] + scale(116), scale(930) }
        tap(pos)
        ssleep(.5)
        tap(pos)
        ssleep(1)
    end
end

-- 升为精锐时游戏会退回装备。普通三合一由 addAndMerge 创建新记录，博士投影另行登记。
local function 结算博士投影(state)
    for _, slots in ipairs({ state.已部署格子, state.waitingZoneSlots }) do
        for _, oper in pairs(slots) do
            if oper and oper.投影回合 and oper.投影回合 < state.round then
                if slots == state.waitingZoneSlots then
                    local n = (state.waitingZone1Star[oper.name] or 1) - 1
                    state.waitingZone1Star[oper.name] = n > 0 and n or nil
                    state.waitingZone2Star[oper.name] = (state.waitingZone2Star[oper.name] or 0) + 1
                end
                oper.star, oper.投影回合, oper.装备, oper.装备已满 = 2, nil, nil, nil
            end
        end
    end
end

-- 先用人事部文档开放近远通用的第九格，再按原顺序处理其他一次性和常驻装备。
local function 待配发装备(state, data, skipped)
    local slots = 装备区快照(state)
    local items = {}
    for slot, occupied in ipairs(slots) do
        local pending = skipped[slot]
        if not occupied then
            skipped[slot] = nil
        elseif not pending or (type(pending) == "string" and 装备目标(state, pending, data)) then
            if not appear("卫戍协议战斗准备就绪", 1, .1) or hasFreeChoice() then return end
            local p = 装备区[slot]
            local origin = { p[1] + 整备区偏移(state), p[2] }
            local name, closed = 格位详情.读取名称(data, origin, true)
            if not closed then return end
            if name then
                items[#items + 1] = { name = name, slot = slot, origin = origin }
            else
                skipped[slot] = true
                log("装备未识别，保留原格", slot)
            end
        end
    end
    table.sort(items, function(a, b)
        local aDoc, bDoc = a.name == "人事部文档", b.name == "人事部文档"
        if aDoc ~= bDoc then return aDoc end
        local aOnce, bOnce = 装备类别[a.name] == "一次性", 装备类别[b.name] == "一次性"
        if aOnce ~= bOnce then return aOnce end
        return a.slot < b.slot
    end)
    return items
end

local function 处理道具奖励(state, data, name, before)
    if 增员道具[name] then return 登记道具增员(state, data, before, 增员道具[name]) end
    local count = name == "寻呼模块" and 3 or 6
    if not 等待免费卡位(count, 4) then return false end
    if name == "寻呼模块" then return not choose(state, data, true) end
    领取免费装备()
    return wait(function() return not 首个免费卡位(count) end, 1, .1)
end

--- 合成退回的装备可能立即占回原格。复核增员落位、合成消耗和零价奖励，再决定是否继续配发。
local function 道具奖励已出现(state, name, before)
    local changed
    return wait(function()
        if 首个免费卡位(3) then return true end
        if not 增员道具[name] then return end
        for slot, occupied in ipairs(整备区快照(state)) do
            if occupied ~= before[slot] then
                if changed == slot then return true end
                changed = slot
                return
            end
        end
        changed = nil
    end, 2, .15)
end

-- 未识别、拖动失败的格子本轮不重复点。没有合适目标时保留名称，等新干员上场后重新确认。
local function 分配装备(state, data, skipped)
    if state.mode ~= "独立模拟" or not data.items or not next(data.items) then return true end
    for _ = 1, #装备区 + 1 do
        local items = 待配发装备(state, data, skipped)
        if not items then return false end
        local rescan = false
        for _, item in ipairs(items) do
            local name, slot = item.name, item.slot
            local index = 装备目标(state, name, data)
            local before
            if index and (增员道具[name] or name == "寻呼模块") then
                before = 整备区快照(state)
                local occupied = benchOccupancy(before)
                if occupied + (增员道具[name] or 1) > #整备区 then index = nil end
            end
            if not index then
                skipped[slot] = name
            else
                local used = 配发装备(state, slot, item.origin, index, name)
                if not used then
                    if findOne("卫戍协议装备已满", .86) or findOne("卫戍协议格位详情") then return false end
                    if before and 道具奖励已出现(state, name, before) then
                        log("按整备区变化或零价卡确认道具生效", name)
                        used = true
                    elseif not findOne("卫戍协议战斗准备就绪") then
                        return false
                    else
                        skipped[slot] = true
                        log("未确认装备消耗", slot, name)
                    end
                end
                if used and (before or name == "一次性促销券") then
                    skipped[slot] = nil
                    if not 处理道具奖励(state, data, name, before) then
                        log("道具奖励未结算", name)
                        return false
                    end
                    rescan = true
                    break
                end
            end
        end
        if not rescan then return true end
    end
    return true
end

-- 整备区出售按卡面本数区分对子，场上和整备区的一星合计。多个条件取最优先保留的一档。
function 格位详情.整备保留档(state, data, oper, info)
    local pair = oper.star == 1 and 同名一星数(state, oper.name) >= 2
    if pair and info.level >= 4 then return 6 end
    local bonds, reserve = bondsOf(data, oper), data.整备生效盟约 or {}
    if bonds.奇迹 and reserve.奇迹 then return 5 end
    if pair then return 4 end
    for name in pairs(reserve) do
        if bonds[name] then return 3 end
    end
    if hasReserveEffect(data, oper) then return 2 end
    return 1
end

-- 排除待购买目标本身和身份不可靠的格子。同档先卖低本普通干员，最后按格号稳定排序。
function 格位详情.出售顺序(state, data, targetName)
    local candidates = {}
    for slot = 1, #整备区 do
        local oper = state.waitingZoneSlots[slot]
        local info = oper and not oper.unknown and not oper.召唤物 and data.operators[oper.name]
        if 格位详情.资料完整(info) and not oper.已尝试售出 and not oper.投影回合 and
            oper.name ~= targetName and (not state.round or oper.上次部署回合 ~= state.round) then
            local rank = 格位详情.整备保留档(state, data, oper, info)
            candidates[#candidates + 1] = {
                slot = slot, oper = oper, 保留档 = rank,
                rank = { -rank, oper.star == 1 and 1 or 0, -info.level, oper.换下保留回合 == state.round and 0 or 1, -slot },
            }
        end
    end
    table.sort(candidates, betterPick)
    return candidates
end

local function 腾位候选(state, data, targetName)
    return 格位详情.出售顺序(state, data, targetName)[1]
end

-- 每次出售前还会核对原格登记，成功后避免本回合又买回同名卡。
function 格位详情.出售候选(state, candidate)
    local oper = candidate.oper
    if not 出售整备区干员(state, candidate.slot, oper, true) then return end
    state.本轮已售 = state.本轮已售 or {}
    state.本轮已售[oper.name] = state.round
    return true
end

-- 第十四回合起，灰卡筹钱或刷新见底时按当前占用重新选一人。一次只卖一张。
function 格位详情.末轮出售(state, data, target)
    if state.腾位失败回合 == state.round or 首个免费卡位(6) then return end
    local slots = 整备区快照(state)
    for _, candidate in ipairs(格位详情.出售顺序(state, data, target and target.name)) do
        if slots[candidate.slot] then
            if not appear("卫戍协议战斗准备就绪", 1, .1) or 首个免费卡位(6) then return end
            log("末轮整备区出售", state.round, candidate.oper.name, candidate.slot,
                "保留档", candidate.保留档, "目标", target and target.name or "继续刷新")
            if 格位详情.出售候选(state, candidate) then return true end
            state.腾位失败回合 = state.round
            return
        end
    end
end

-- 先调动已有干员。满十格且确认下一次购买或单人增员能执行时，才卖一张并重读商店。
local function 满员腾位(state, data, cardCount, failedSlots, skipped, occupied, cards)
    if state.mode ~= "独立模拟" or occupied ~= #整备区 or state.腾位失败回合 == state.round or
        not data.整备生效盟约 or 首个免费卡位(6) then return end
    local pending
    for name in pairs(skipped) do
        if (name == "寻呼模块" or 增员道具[name] == 1) and 装备目标(state, name, data) then
            pending = name
            break
        end
    end
    for slot = 1, cardCount - 1 do cards[slot] = analyzeCard(data, slot, failedSlots) end
    local pick = independentPlan(cards, state, data, occupied - 1, false)[1]
    if not pending and (not pick or pick.from or not pick.card.level) then return end
    local candidate = 腾位候选(state, data, pick and pick.card.name)
    if not candidate or not appear("卫戍协议战斗准备就绪", 1, .1) or 首个免费卡位(6) or
        benchOccupancy(整备区快照(state)) ~= occupied then return end

    state.腾位回合, state.腾位售出 = state.round, nil
    local oper = candidate.oper
    log("整备区腾位", occupied, "尝试售出", oper.name, candidate.slot, "后续目标", pending or pick.card.name)
    if not 格位详情.出售候选(state, candidate) then
        state.腾位失败回合 = state.round
        return
    end
    state.腾位售出 = oper.name
    log("腾位成功，重新检查道具和商店", oper.name)
    return true
end

--- 按下回合的付费规则预判。满员时金卡也暂时买不了，连同灰卡一起考虑冻结。
local function 冻结目标干员(state, data, cardCount, occupied, blocked, buyNow)
    if state.mode ~= "独立模拟" or (state.round >= 15 and not buyNow) then return false end
    local cards = {}
    for slot = 1, cardCount - 1 do
        if badgeColor(slot, badgeGray) or (blocked and slotBuyable(slot)) then
            local card = analyzeCard(data, slot, {}, true)
            if card.buyable and card.level then cards[#cards + 1] = card end
        end
    end
    if #cards == 0 then return false end
    log(buyNow and "末轮筹钱候选" or "独立模拟冻结候选", cards)
    识别副核心阵营(state, data, cards)
    更新盟约目标(state, data)
    local function plan(stage)
        return independentPlan(cards, stage, data, math.min(occupied, waitingZoneLimit - 1), false, true)[1]
    end
    -- 同一批灰卡只读一次。末轮先尝试本回合买入，再考虑下回合才有用的牌。
    if buyNow then
        local pick = plan(state)
        if pick or state.round >= 15 then return pick end
    end
    local frozen = plan(setmetatable({ round = state.round + 1 }, { __index = state }))
    if buyNow then return nil, frozen end
    return frozen
end

-- 冰层会遮住卡名，冻结前从可能的装备位找出金价道具。升本后旧卡栏可能还没刷新。
local function 可买道具(data, cardCount)
    if not data.items or not next(data.items) then return end
    for slot = cardCount, 4, -1 do
        if slotBuyable(slot) and not 免费卡位(slot) then
            local ok, text = pcall(ocro, "卫戍协议商店名称列表" .. slot)
            local name = ok and 商店道具名(data, text)
            if name then return slot, name end
        end
    end
end

local function 冻结商店(state, data, pick, cardCount, skipped)
    local slot, name = 可买道具(data, cardCount)
    log("冻结商店，留到下回合", pick.card.name, pick.reason)
    tap("卫戍协议冻结按钮")
    state.冻结回合 = state.round
    state.冻结目标 = { name = pick.card.name, slot = pick.card.slot }
    ssleep(.3)
    if not slot then return end
    if not appear("卫戍协议已冻结", 2, .1) or not findOne("卫戍协议战斗准备就绪") or
        not slotBuyable(slot) or 首个免费卡位(6) then
        log("冻结后未确认可购买，跳过道具", name)
        return
    end

    local before = 装备区快照(state)
    if benchOccupancy(before) == #装备区 then
        log("冻结后装备区已满，跳过道具", name)
        return
    end
    -- 道具不经过干员购买流程，避免误记整备区、合成和同名限购。
    local pos = { point["卫戍协议商店卡位列表" .. slot][1] + scale(116), scale(930) }
    tap(pos)
    ssleep(.5)
    tap(pos)
    ssleep(.6)
    local added = wait(function()
        for i, occupied in ipairs(装备区快照(state)) do
            if occupied and not before[i] then return i end
        end
    end, 2, .15)
    if not added then
        log("冻结后未确认道具入库，不重试", name)
        return
    end
    log("冻结后购买道具", name, "装备格", added)
    skipped[added] = nil
    if not 分配装备(state, data, skipped) then return "装备界面未确认" end
end

-- 锁定阵营后，升本前先复核上回合冻结的合成材料，避免升本花光买副本的金币。
local function 升本前购买阵营副本(state, data, failedSlots)
    local frozen = state.冻结目标
    if not frozen or state.冻结回合 ~= state.round - 1 or not state.锁定阵营 then return end
    if 同名一星数(state, frozen.name) == 0 then return end
    local occupied = benchOccupancy(整备区快照(state))
    if 暂停购买干员(occupied) or 首个免费卡位(6) then return end
    local card = analyzeCard(data, frozen.slot, failedSlots)
    if card.name ~= frozen.name or not 追购阵营副本(state, data, 当前阵容(state, data), card) then return end
    -- 重新检查限购、周转格和低本对子延后合成，不沿用上回合的模拟结果。
    local plan = independentPlan({ card }, state, data, occupied, false)
    if not plan[1] or plan[1].from then return end
    log("升本前购买冻结副本", card.name, plan[1].reason)
    return execute(plan, state, data, failedSlots)
end

-- 保留干员对象及其装备、星级和部署次序。
-- 后来拿到空弦或第二名灵巧时也能调整老队员。同分优先少拖动，再沿用原格号。
local function 编排站位(state, target, data)
    local evaluate, active = 站位优先级(state, data)
    local score = 站位评分器(state, data, target, active)
    local board, choices = target.已部署格子, {}
    -- 先枚举每个干员自己的合法格。跨回合失去资格时，允许原人延续原先借用的格型，
    -- 但不能把借位资格传给其他干员，也不能让地面干员落到仅高台。
    for i, oper in ipairs(state.已部署格子) do
        if oper then
            local role = 场上格子类别(state, i, oper, data)
            local flexible = evaluate(oper) >= 4
            local options = {}
            choices[i] = options
            for j, xy in ipairs(target.已部署格子坐标) do
                local kind = target.已部署格子Kinds[j]
                local penalty = 格位代价(state, j, kind, role, flexible, oper.name == "塔露拉")
                if not penalty and kind == state.已部署格子Kinds[i] and kind ~= "医疗格子" then
                    penalty = 3
                end
                if penalty and 允许落位(xy, oper, data) then
                    local stay = state.已部署格子Points[i] == target.已部署格子Points[j] and
                        state.已部署格子朝向[i] == target.已部署格子朝向[j]
                    options[#options + 1] = {
                        slot = j,
                        penalty = penalty,
                        moves = (stay and 0 or 10) + (i == j and 0 or 1)
                    }
                end
            end
            table.sort(options, function(a, b)
                if a.penalty ~= b.penalty then return a.penalty < b.penalty end
                return a.slot < b.slot
            end)
        end
    end
    -- 同样能站满时尽量回原格型，再比较开局顺序、方向与盟约配合，最后减少拖动。
    local best, bestPenalty, bestOrder, bestScore, cost
    local function assign(i, moves, penalty)
        if i > #state.已部署格子 then
            local value, order = score(board)
            if not best or penalty < bestPenalty or order > bestOrder or (order == bestOrder and
                    (value > bestScore or (value == bestScore and moves < cost))) then
                best, bestPenalty, bestOrder, bestScore, cost = { 展开(board) }, penalty, order, value, moves
            end
            return
        end
        local oper = state.已部署格子[i]
        if not oper then return assign(i + 1, moves, penalty) end
        for _, option in ipairs(choices[i]) do
            local total = penalty + option.penalty
            if best and total > bestPenalty then break end
            local j = option.slot
            if not board[j] then
                board[j] = oper
                assign(i + 1, moves + option.moves, total)
                board[j] = false
            end
        end
    end
    assign(1, 0, 0)
    return best
end

-- 以原格号跟踪干员对象，map2 的坐标对象作为物理格的键。
-- 先走到空目标或一次换好两人，剩余闭环直接互换。召唤物不参与选位或生成拖动。
local function 换位步骤(state, target, data)
    local sources, current, occupied, wanted, steps = {}, {}, {}, {}, {}
    for i, oper in ipairs(state.已部署格子) do
        if oper then
            local tile = state.已部署格子Points[i]
            if occupied[tile] or sources[oper] then return end
            sources[oper], current[i], occupied[tile] = i, state.已部署格子坐标[i], i
        end
    end
    local used = {}
    for j, tile in ipairs(target.已部署格子Points) do
        if used[tile] then return end
        used[tile] = true
        local oper = target.已部署格子[j]
        if oper then wanted[sources[oper]] = target.已部署格子坐标[j] end
    end
    for _, slot in ipairs(target.召唤物格子) do
        if used[slot.point] then return end
        used[slot.point] = true
    end

    -- 只有原地改朝向或高台限制使双方无法互换时才需要中转。
    local function buffer()
        -- m12 普通阵满员时两个常用中转点都被占用，转向可借用同图另一套方案的地面格。
        local other = state.bossRound and state.普通部署方案 or state.首领部署方案
        for _, group in ipairs({ state.部署方案.近战, target.部署方案.近战, { { 3, 4 }, { 4, 4 } },
            (第二近战位兼容远程(state) or 医疗位兼容远程(state) or #state.已部署格子 == 9)
            and other and other.近战 or {} }) do
            for _, xy in ipairs(group) do
                if not occupied[部署点和朝向(xy)] then return xy end
            end
        end
    end
    while true do
        local index, rank, turn
        for i = 1, #state.已部署格子 do
            local dest = wanted[i]
            if dest then
                local src = current[i]
                local from, oldDir = 部署点和朝向(src)
                local to, newDir = 部署点和朝向(dest)
                local other = occupied[to]
                if from == to then
                    if oldDir ~= newDir then turn = i end
                elseif not other or 允许落位(src, state.已部署格子[other], data) then
                    local priority = 2
                    if other then
                        local back, face = 部署点和朝向(wanted[other])
                        local _, oldFace = 部署点和朝向(current[other])
                        priority = back ~= from and 3 or (face == oldFace and 1 or 4)
                    end
                    if not rank or priority < rank then index, rank = i, priority end
                end
            end
        end
        if not index and not turn then break end
        local dest = index and wanted[index] or buffer()
        if not dest then return end
        index = index or turn
        local src = current[index]
        local from, to = 部署点和朝向(src), 部署点和朝向(dest)
        local other = occupied[to]
        local step = { index = index, src = src, dest = dest, other = other }
        if other then
            -- 被换回起点的干员未重新划方向，保留本人原朝向，地形取起点。
            step.back = { src[1], src[2], 朝向 = current[other].朝向, 仅高台 = src.仅高台 }
            current[other] = step.back
        end
        steps[#steps + 1] = step
        occupied[from], occupied[to], current[index] = other, index, dest
    end
    return steps
end

local function 调整站位(state, plan, data)
    local target = { mode = state.mode, bossRound = state.bossRound }
    初始化独立部署格子(target, plan, #state.已部署格子 == 9)
    target.已部署格子 = 编排站位(state, target, data)
    local steps = target.已部署格子 and 换位步骤(state, target, data)
    if not steps then
        log("找不到合法换位方案，保留原阵型")
        return false
    end
    if state.部署方案 == plan and #steps == 0 then return true end
    -- 仅保留后续部署需要的占用标记，召唤物不会单独搬到新阵型。
    local summons = {}
    for _, slot in ipairs(state.召唤物格子) do
        if slot.已占用 then summons[slot.point] = true end
    end
    for step, move in ipairs(steps) do
        local i, src, dest = move.index, move.src, move.dest
        local tile, direction = 部署点和朝向(dest)
        -- 首次换阵时旧阵仍存着普通回合的触点，按当前视角和本步实际起始格重算。
        local origin = 场上拖动起点(state, src)
        log("场上调位", state.已部署格子[i].name, src[1], src[2], "到", dest[1], dest[2],
            "步骤", step, #steps, "起点", origin, "落点", tile)
        state.换阵中 = true
        ssleep(.3) -- 等上一动作的视角复位。
        独立模拟拖动部署(origin, tile, direction)
        -- 划完朝向即按成功同步交换双方，避免提示漏识别导致停手或重复拖动。
        更新部署坐标(state, i, dest)
        if move.other then 更新部署坐标(state, move.other, move.back) end
        if summons[tile] then
            summons[部署点和朝向(src)], summons[tile] = true, nil
        end
    end
    for _, slot in ipairs(target.召唤物格子) do slot.已占用 = summons[slot.point] end
    state.换阵中 = nil
    state.远程备选, state.远程备选格子Point, state.远程备选格子朝向 = nil, nil, nil
    for key, value in pairs(target) do state[key] = value end
    return true
end

-- 升本后循环买入、部署和刷新。独立模拟最后两回合可逐张出售整备干员筹钱。
local function 模拟商店(state, data, round, mode)
    local skipped = {}
    local finalShop = state.mode == "独立模拟" and round >= 14
    local wanted, stopped
    if state.mode == "独立模拟" then
        if state.冻结回合 == round then return end -- 新回合由游戏自动解冻
        state.purchases = state.purchases or {}
        结算博士投影(state)
        清理一费精锐(state, data)
        清理禁用干员(state)
    end
    log(state)
    local targets = mode.回合目标等级
    local target = math.min(targets[math.min(round, #targets)], #mode.商店卡片数量)
    local failedSlots = {}
    if state.level < target then
        if not 分配装备(state, data, skipped) then return "装备界面未确认" end
        if state.mode == "独立模拟" then
            local result = 升本前购买阵营副本(state, data, failedSlots)
            if result == "pending" then return "装备界面未确认" end
            if (result == "changed" or result == "progress") and not 分配装备(state, data, skipped) then
                return "装备界面未确认"
            end
        end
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

    -- 末轮为十个整备格各预留一次售出和一次重读商店的机会。
    for _ = 1, finalShop and (25 + 2 * #整备区) or 25 do
        ssleep(.3)
        if not 分配装备(state, data, skipped) then return "装备界面未确认" end
        local slots = 整备区快照(state)
        if state.mode == "独立模拟" then
            slots = 格位详情.核对整备区(state, data, slots)
            if not slots then return "整备区详情未关闭" end
        end
        local occupied = benchOccupancy(slots)
        -- 只移除本次规划的付费候选。部署、换人、售出后回到循环重读，有空位就恢复购买。
        local blocked = 暂停购买干员(occupied)
        local cards = {}
        if blocked then
            log("整备区满员，暂停购买干员", occupied)
        else
            for slotIndex = 1, cardCount - 1 do
                cards[slotIndex] = analyzeCard(data, slotIndex, failedSlots)
            end
        end
        log("cards:", cards)
        if state.mode ~= "独立模拟" then
            local _, coreCount = fieldCoreNames(state)
            log.debug("场上精准不同名:" .. coreCount .. "/3")
        end
        local result = "none"
        local plan, deferred = buildPlan(cards, state, data, false, occupied)
        -- 筹钱期间先复核原卡位。其他卡先变金时不给它们花掉目标的预算。
        if wanted then
            local target = wanted.card
            local actual = cards[target.slot]
            if actual and actual.buyable and actual.name == target.name then
                local paid = independentPlan({ actual }, state, data, occupied, false, true)
                if paid[1] then plan = paid end
                wanted = nil
            elseif badgeColor(target.slot, badgeGray) and analyzeCard(data, target.slot, {}, true).name == target.name then
                plan = {}
            else
                wanted = nil
            end
        end
        if #plan > 0 then
            result = execute(plan, state, data, failedSlots)
            if result == "pending" then return "装备界面未确认" end
            if result == "changed" then failedSlots = {} end
        end
        if result == "none" and not wanted and occupied == #整备区 and
            满员腾位(state, data, cardCount, failedSlots, skipped, occupied, cards) then
            result = "retry"
        end
        if result == "none" and blocked and occupied < #整备区 then
            -- 格子已腾空时给提示一点消退时间，避免把本回合已能买的干员冻结到下回合。
            ssleep(.5)
            if not 暂停购买干员(occupied) then result = "retry" end
        end
        if result ~= "none" then
            stopped = nil
        elseif finalShop then
            -- 先用出售所得购买本批灰卡。刷新会自动解冻，冻结和买道具放在最后。
            local pick, freeze = wanted
            if not pick then pick, freeze = 冻结目标干员(state, data, cardCount, occupied, blocked, true) end
            freeze = round < 15 and (pick or deferred or freeze)
            if pick and 格位详情.末轮出售(state, data, pick.card) then
                wanted, stopped = pick, nil
            elseif freeze and findOne("卫戍协议可冻结") then
                return 冻结商店(state, data, freeze, cardCount, skipped)
            elseif stopped then
                -- 刷新可能刚好花完金币。上面已重读变更后的卡栏，确认按钮灰才为下次刷新卖一张。
                if pick or not findOne("卫戍协议刷新按钮灰") or not 格位详情.末轮出售(state, data) then
                    log("商店收手:本回合刷新" .. state.refreshCount .. "次")
                    return
                end
                stopped = nil
            else
                stopped = not refresh(state, cardCount, cards, blocked)
                wanted, failedSlots = nil, {}
            end
        else
            -- 优先为对子留第三张，其次为刷新后买不起的目标留牌。冻结后只买道具，不再刷新。
            -- 继承的冻结商店即使还没主动刷新，也要复核变灰的卡，避免升本后直接刷掉目标。
            local pick = deferred or ((blocked or state.refreshCount > 0 or state.冻结回合 == round - 1) and
                冻结目标干员(state, data, cardCount, occupied, blocked))
            if pick and round < 15 and findOne("卫戍协议可冻结") then
                return 冻结商店(state, data, pick, cardCount, skipped)
            end
            if not refresh(state, cardCount, cards, blocked) then
                pick = 冻结目标干员(state, data, cardCount, occupied, blocked)
                if pick and findOne("卫戍协议可冻结") then
                    return 冻结商店(state, data, pick, cardCount, skipped)
                end
                log("商店收手:本回合刷新" .. state.refreshCount .. "次")
                return
            end
            failedSlots = {}
        end
    end
    log("商店动作步数用尽")
end

autochess.商店购买 = function(state, data, round)
    local mode = 模拟模式[state.mode or "极速模拟"]
    state.bossRound = mode.首领回合[round] == true
    -- 首领换阵早于商店，先按当前回合判断兼容位。
    if state.mode == "独立模拟" then state.round = round end
    if state.mode ~= "独立模拟" or not state.首领部署方案 then
        return 模拟商店(state, data, round, mode)
    end
    if state.bossRound and state.部署方案 ~= state.首领部署方案 then
        if not 调整站位(state, state.首领部署方案, data) then return "换阵未确认" end
    end
    local result = 模拟商店(state, data, round, mode)
    -- 整轮购买、奖励、合成结束后统一排一次，避免每买一张都挪动棋盘。
    if not result and not 调整站位(state, state.部署方案, data) then
        return "换阵未确认"
    end
    return result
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
                for j = 1, 3 do
                    local n = j + i * 3 - 3
                    local 格子, 方向 = 部署点和朝向(格子序号[n])
                    tap("卫戍协议购买列表" .. j)
                    ssleep(.2)
                    tap("卫戍协议购买列表" .. j)
                    ssleep(.8)
                    swipe_slow(整备区[1], 格子)
                    deploy0(格子, 方向)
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
        tap("卫戍协议策略滚动条中间")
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

-- 顶栏塔标右侧的数字。个位数时塔标会右移，换裁剪范围复核，不把漏读当成零血。
local function 读取回合生命值()
    local first, mismatch
    for _, rect in ipairs({
        { scale(1187), scale(33), scale(1232), scale(66) },
        { scale(1189), scale(30), scale(1236), scale(69) },
        { scale(1191), scale(35), scale(1230), scale(64) },
    }) do
        local ok, text = pcall(ocrText, rect)
        local hp = ok and tonumber(text:match("^%d%d?$"))
        if hp and hp > 0 then
            if first == hp or mismatch == hp then return hp end
            if not first then first = hp else mismatch = hp end
        end
    end
    if not mismatch then return first end
end

-- 分级悬赏从左到右取首个明确的 I / II。W·悬赏等无等级的首领选项沿用原顺序。
local function 补给道具序号(names)
    -- 先检查全部三个选项，避免左侧的低阶悬赏抢先返回。人事部记录只刷新商店。
    for i = 1, 3 do
        if names[i] == "人事部文档" then return i end
    end
    local first, ordinary, graded, boss
    for i = 1, 3 do
        local name = names[i]
        if name and name ~= "" then
            first = first or i
            if not name:find("悬赏", 1, true) then
                ordinary = ordinary or i
            elseif name:find("·悬赏$") then
                boss = true
            elseif name ~= "悬赏" then
                graded = true
                -- 先合并混写的等级，再匹配整个后缀。ⅡI 是 III，ⅢⅢI 也不能只读末尾的 I。
                local text = name:upper():gsub("Ｉ", "I"):gsub("ı", "I"):gsub("Ⅰ", "I"):gsub("Ⅱ", "II")
                local tier = text:match("([A-Z0-9]+)$")
                -- 归一化后仍有 Unicode 罗马数字（U+2160～U+217F）时拒选。
                if (tier == "I" or tier == "II") and not text:find("\226\133[\160-\191]") then return i end
            end
        end
    end
    -- 首领名字偶尔只剩“悬赏”二字，用同批其他首领的后缀区分；全都漏读时重试。
    if boss and not graded then return first end
    return ordinary
end

local function 选择独立补给()
    local names = {}
    for i = 1, 3 do
        names[i] = ocrText("卫戍协议道具补给名称ocr范围列表" .. i)
        log.debug("第", i, "个道具", names[i])
    end
    local slot = 补给道具序号(names) or 1
    if not slot then return false end
    log("选择道具补给", slot, names[slot])
    tap("卫戍协议道具补给选择列表" .. slot)
    ssleep(.5)
    tap("卫戍协议道具补给确认选择列表" .. slot)
    ssleep(1.5)
    return true
end

local function 读取独立干员()
    --购买识别数据:盟约/干员/装备(autochess_data.json),职业(character_type_list.json)并入干员信息,
    --TRAP/TOKEN是装置召唤物丢弃,池外真干员只留职业;读不到时退化成纯OCR盟约识别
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
    return data
end

-- 独立模拟 1/3 确认页。只在本局传递已核对的选择，不修改赛季表或干员原始盟约。
local 开局盟约 = {}
do
    local 方向 = { "左", "右" }
    local 目标 = { "精准", "灵巧", "奇迹", "助力", "奥术", "莱塔尼亚", "远见" }

    -- 先满足两个阶段的核心，再比较副核心和副盟约。莱塔尼亚是见到才追的可选目标。
    local function 评分(pool)
        local n, active = pool.可用, pool.开放
        local function 达标(name, count)
            return active[name] and n[name] >= count and 1 or 0
        end
        -- 同时补多个目标的干员分别贡献人数。莱塔尼亚按一档三人计算，避免只看阵营人数。
        local breadth = 3 * (n.精准 + n.灵巧 + n.奇迹) + 2 * (n.助力 + n.奥术) +
            n.远见 + 2 * 开放阵营.莱塔尼亚 * 达标("莱塔尼亚", 开放阵营.莱塔尼亚)
        return {
            达标("精准", 3) + 达标("灵巧", 2) + 达标("奇迹", 2),
            达标("助力", 前期副核心.助力) + 达标("奥术", 后期副核心.奥术),
            达标("精准", 前期副盟约.精准) + 达标("奥术", 前期副盟约.奥术) + 达标("助力", 后期副盟约.助力),
            breadth,
        }
    end

    function 开局盟约.推演(data, rules, camps, lit)
        -- 规程 1～4 和 5～20 各自共用一套盟约。图标数可在尚未读到规程等级时确定集合。
        local level = #camps == 5 and 5 or 1
        local mode = rules.modes["mode_single_" .. level]
        local pool = { 阵营 = {}, 开放 = {}, 入池 = {}, 可用 = {}, 禁用 = {}, 规程下限 = level }
        local selected, active = pool.阵营, pool.开放
        for _, name in ipairs(camps) do selected[name] = true end
        for _, id in ipairs(mode.activeBonds) do
            local rule = rules.bonds[id]
            if not 阵营盟约[rule.name] or selected[rule.name] then active[rule.name] = rule.minCount end
        end
        local bench = {}
        for _, rule in pairs(rules.bonds) do
            if rule.countZone == "board_bench" then bench[rule.name] = true end
        end
        for name in pairs(active) do pool.入池[name], pool.可用[name] = 0, 0 end
        for _, name in ipairs(目标) do pool.可用[name] = 0 end
        local layout = { activeBonds = active }
        local total = 0
        for name, info in pairs(data.operators) do
            -- 职业表补入的池外干员没有本数。商店表按名字索引，普通和精锐只计一次。
            if info.level and info.bonds then
                total = total + 1
                local faction, extra, included = false, false, false
                for bond in pairs(info.bonds) do
                    if 阵营盟约[bond] then
                        faction = true
                        if selected[bond] then included = true end
                    elseif lit[bond] then
                        extra = true
                    end
                end
                -- 跨阵营只需选中任一所属阵营。无阵营干员才按任一亮起的附加盟约入池。
                if included or (not faction and extra) then
                    local deploy = 格子KindOf(info, name, layout) ~= "近战格子" or 近战位干员(name, info, layout)
                    for bond in pairs(info.bonds) do
                        if active[bond] then
                            pool.入池[bond] = pool.入池[bond] + 1
                            if not 独立模拟干员黑名单[name] and (deploy or bench[bond]) then
                                pool.可用[bond] = pool.可用[bond] + 1
                            end
                        end
                    end
                else
                    pool.禁用[name] = true
                end
            end
        end
        -- 灰色仅表示成员不完整。绝技按精锐计数，没有固定的绑定干员。
        for name, minimum in pairs(active) do
            if name ~= "绝技" and pool.可用[name] < minimum then active[name] = nil end
        end
        assert(total > 0, "商店干员资源不完整")
        pool.rank = 评分(pool)
        return pool
    end

    local function 比较(data, rules, groups, lit, current)
        local pools = {}
        for i, camps in ipairs(groups) do
            local pool = 开局盟约.推演(data, rules, camps, lit)
            pools[i] = pool
            local summary = {}
            for _, name in ipairs(目标) do
                summary[#summary + 1] = name .. pool.可用[name] .. "/" .. (pool.入池[name] or 0)
            end
            log("开局" .. 方向[i] .. "组", table.concat(camps, "、"), "可用/入池", table.concat(summary, " "),
                "核心 副核心 副盟约 人数分", table.concat(pool.rank, " "))
        end
        local other = 3 - current
        return pools, betterPick(pools[other], pools[current]) and other or current
    end

    local marks = {
        { 22, -10 }, { 0, -2 }, { 0, 18 }, { 4, 6 }, { -14, -20 }, { 10, 14 }, { -14, 2 },
        { -2, -24 }, { -2, 4 }, { 18, 2 }, { -22, 0 }, { 14, -20 }, { 12, -26 }, { 2, -24 },
        { -2, -12 }, { 18, -14 }, { 8, -14 }, { -28, -14 }, { -22, -10 }, { -20, -4 }, { 0, -8 },
        { 4,  -4 }, { -10, -18 }, { 22, -14 }, { -18, 2 }, { 0, 14 }, { -18, -14 }, { 22, -6 },
        { -10, 16 }, { 6, 14 }, { 20, 8 }, { -28, -4 }, { -22, 14 }, { 0, 22 }, { 14, 0 },
        { -10, -6 }, { 0, -18 }, { 16, -8 },
    }
    local templates = {
        ["乌萨斯"] = "10200110011000212111102112211121021221",
        ["谢拉格"] = "01010010200210100200020210000021200120",
        ["莱塔尼亚"] = "01111020111100210000212011122002221102",
        ["炎"] = "11110110112000100012110112021102212101",
        ["维多利亚"] = "00120011211001200001110011010022011210",
        ["萨尔贡"] = "01002000010012101000111000001010001011",
        ["伊比利亚"] = "12010200000000120112210101222000000121",
        ["卡西米尔"] = "01000100120000020021010020100210000202",
        ["阿戈尔"] = "01110021110001001002200021202010122100",
        ["叙拉古"] = "00221010012120002021021212010200112002",
    }
    -- 附加盟约图标，0 底色，1 图案，2 跳过边缘。首行 10 个高亮（低规程 8 个），第二行 1 亮、5 灰。
    local extraPoints = {
        { -27, -9 }, { -19, -19 }, { -1, 2 }, { -6, 19 }, { 16, 2 }, { -23, 1 }, { -7, 11 },
        { 0,   13 }, { 17, -19 }, { 10, 22 }, { -7, -17 }, { 7, 7 }, { -12, -4 }, { 7, 13 },
        { -1, 24 }, { -2, 8 }, { -1, 16 }, { -8, 26 }, { -16, 1 }, { 5, -13 }, { -27, 9 },
        { -9, 8 }, { 16, 20 }, { 5, 19 }, { 4, -18 }, { -1, -16 }, { 24, 9 }, { 12, -16 },
        { -19, 16 }, { -27, -1 }, { 11, -2 }, { -8, -14 }, { 17, -10 }, { 4, 11 }, { -12, -1 },
        { 22,  0 }, { 16, -1 }, { -11, 22 }, { -11, 4 }, { 4, 4 }, { -8, 14 }, { 27, 7 },
    }
    local extraPatterns = {
        ["迅捷"] = "100220110001100120110102121000100220111212",
        ["坚守"] = "020111102111110001210121110212212211111210",
        ["助力"] = "001102022122200210000021200102202021210100",
        ["远见"] = "000011210022002010110200210002010201100200",
        ["投资人"] = "000102210010211110210001110201211102022010",
        ["突袭"] = "001012010100102110100010010020120022110000",
        ["不屈"] = "102001121002101100111200221121100011200112",
        ["调和"] = "001110010000001111200001010020001200120020",
        ["协防干员"] = "112010011200100211101020002001101210122001",
        ["独行"] = "001112110211212120220121110202210102120120",
        ["绝技"] = "100100200012222000011201121200212220001112",
        ["聚合"] = "012010011000101210120000220100120210202200",
        ["精准"] = "001200010001021110012202010201022002002021",
        ["灵巧"] = "011221001012021200020212100111022001200220",
        ["奇迹"] = "012211211220112212110012110212112111122010",
        ["奥术"] = "001020110201121010120100010121121122221220",
    }

    -- 选中时深色纹样、亮底，未选时颜色相反。模板 2 表示图案边缘，匹配时忽略。
    local function icon(cx, cy, k, bright, points, patterns)
        local function match(x, y)
            local samples, green = {}, 0
            for i, p in ipairs(points) do
                local rgb = tonumber(getColor(math.floor(x + p[1] * k + .5), math.floor(y + p[2] * k + .5)), 16)
                if not rgb then return end
                local g = math.floor(rgb / 256) % 256
                if g > 130 and g - math.floor(rgb / 65536) > 65 then green = green + 1 end
                samples[i] = (bright and g < 116 or not bright and g > 130) and 49 or 48
            end
            if points == extraPoints and (bright and green < 5 or not bright and green > 3) then return end
            local best, first, second = nil, 2, 2
            for name, pattern in pairs(patterns) do
                local errors, valid = 0, 0
                for i, digit in ipairs(samples) do
                    local code = pattern:byte(i)
                    if code ~= 50 then
                        valid = valid + 1
                        if code ~= digit then errors = errors + 1 end
                    end
                end
                local loss = errors / valid
                if loss < first then
                    best, second, first = name, first, loss
                elseif loss < second then
                    second = loss
                end
            end
            if first <= .125 and second - first >= (points == extraPoints and .095 or .125) then return best, first end
        end
        local name, score = match(cx, cy)
        if name then return name end
        for _, p in ipairs({ { 0, 1 }, { 0, -1 }, { 1, 0 }, { -1, 0 } }) do
            local alt, loss = match(cx + p[1], cy + p[2])
            if alt and (not score or loss < score) then name, score = alt, loss end
        end
        return name
    end

    -- 选中组底部的青绿横条提供位置和缩放。避开中央三角形，排除过渡动画的大色块。
    local function bar(side, scrolled)
        local w, h = screen.width, screen.height
        local center = math.floor(w * (side == 1 and .182 or .52))
        local function green(x, y)
            local rgb = tonumber(getColor(math.floor(x + .5), y), 16)
            if not rgb then return false end
            local g, r, b = math.floor(rgb / 256) % 256, math.floor(rgb / 65536), rgb % 256
            return g > 130 and g - r > 65 and b - r > 45
        end
        local top, bottom
        for i = scrolled and 265 or 680, scrolled and 570 or 730, 3 do
            local y = math.floor(i * h / 1080 + .5)
            if green(center, y) and green(center - .09 * w, y) and green(center + .09 * w, y) then
                top, bottom = top or y, y
            end
        end
        if not top or bottom - top < .004 * h or bottom - top > .015 * h then return end
        local y = math.floor((top + bottom) / 2)
        local function edge(last)
            local first = center
            while math.abs(last - first) > 1 do
                local mid = math.floor((first + last) / 2)
                if green(mid, y) then first = mid else last = mid end
            end
            return first
        end
        local x0, x1 = edge(math.max(1, math.floor(center - w * .18))), edge(math.floor(center + w * .18))
        local k = (x1 - x0 + 1) / 633.5
        if math.abs(w / h - 1920 / 1080) < .001 and math.abs(k * 1920 / w - 1) < .01 then k = w / 1920 end
        if math.abs(k * 1920 / w - 1) > .03 then return end
        while top > 1 and green(center - w * .09, top - 1) do top = top - 1 end
        return { x = (x0 + x1) / 2, y = top, k = k, ky = top / h > .6485 and h / 1054 or k }
    end

    local function readRow(origin, selected, brightCount, nextRow)
        local row, k = {}, origin.k
        local x0 = origin.x - ((selected - 1) * 645 + 261.5) * k
        local y = origin.y + origin.ky * (nextRow and 421 or 204)
        if y + 34 * k >= screen.height then return end
        for i = 1, nextRow and 6 or 10 do
            row[i] = icon(x0 + (i - 1) * 129 * k, y, k, i <= brightCount, extraPoints, extraPatterns)
            if not row[i] then return end
        end
        return row
    end

    function 开局盟约.识别()
        local left, right = bar(1), bar(2)
        if (left == nil) == (right == nil) then return end
        local origin, selected = left or right, left and 1 or 2
        local groups, seen = {}, {}
        for i = 1, 2 do
            local x = origin.x + (i - selected) * 645 * origin.k
            local function at(dx, dy)
                return icon(x + dx * origin.k, origin.y + dy * origin.ky, origin.k, i == selected, marks, templates)
            end
            local row = at(0, -306) and { -150, 0, 150 } or { -75, 75 }
            local names = {}
            for _, dx in ipairs(row) do names[#names + 1] = at(dx, -306) end
            for _, dx in ipairs({ -75, 75 }) do names[#names + 1] = at(dx, -108) end
            if #names ~= #row + 2 then return end
            for _, name in ipairs(names) do
                if seen[name] then return end
                seen[name] = true
            end
            groups[i] = names
        end
        if #groups[1] ~= #groups[2] then return end
        local row = readRow(origin, selected, #groups[1] == 5 and 10 or 8, false)
        if row then return { groups = groups, selected = selected, row = row, origin = origin } end
    end

    local function snapshot(reader)
        keepCapture()
        local ok, result = pcall(reader)
        releaseCapture()
        if ok then return result end
        log("开局盟约取图异常", result)
    end

    local function confirm(before)
        for i = 1, 3 do
            if i > 1 then ssleep(.22) end
            if findOne("卫戍协议准备就绪") then
                local page = snapshot(开局盟约.识别)
                if page and (not before or (table.concat(page.groups[1]) == table.concat(before.groups[1]) and
                        table.concat(page.groups[2]) == table.concat(before.groups[2]) and
                        table.concat(page.row) == table.concat(before.row))) then
                    return page
                end
            end
        end
    end

    -- 两组共用一份附加盟约。亮起和灰色各自按赛季表顺序排列，能确定末项时省去滚动。
    local function readLit(page, rules)
        local high = #page.groups[1] == 5
        local mode = rules.modes[high and "mode_single_5" or "mode_single_1"]
        local order, extras, lit = {}, {}, {}
        for i, id in ipairs(mode.activeBonds) do
            local name = rules.bonds[id].name
            order[name] = i
            if not 阵营盟约[name] then extras[#extras + 1] = name end
        end
        for _, names in ipairs(page.groups) do
            for _, name in ipairs(names) do if not order[name] then return end end
        end
        local last = 0
        for i = 1, high and 10 or 8 do
            local name = page.row[i]
            if not order[name] or order[name] <= last then return end
            lit[name], last = true, order[name]
        end
        local tail
        if high then
            local final = page.row[10]
            if final == "独行" then
                tail = { "绝技" } -- 绝技每局固定亮起
            elseif final == "聚合" then
                tail = { "奥术" }
            elseif final == "绝技" then
                swipe_slow({ scale(612), scale(790) }, { scale(610), scale(554) }, .68)
                ssleep(.48)
                tail = snapshot(function()
                    local origin = bar(page.selected, true)
                    if origin then return readRow(origin, page.selected, 1, true) end
                end)
                swipe_slow({ scale(614), scale(235) }, { scale(614), scale(992) }, .23)
                ssleep(.6)
                page = confirm(page)
            end
            if not page or not tail or (order[tail[1]] or 0) <= last then return end
            lit[tail[1]] = true
        end
        local gray = {}
        for _, name in ipairs(extras) do
            if not lit[name] then gray[#gray + 1] = name end
        end
        if #gray ~= (high and 5 or 2) then return end
        if not high and (page.row[9] ~= gray[1] or page.row[10] ~= gray[2]) then return end
        if tail and #tail > 1 and table.concat(tail, "/", 2) ~= table.concat(gray, "/") then return end
        log("开局附加盟约灰色", table.concat(gray, "、"))
        return lit, page
    end

    local function choose(data, rules)
        if not rules or not data.operators or not next(data.operators) then return end
        local page = confirm()
        if not page then return end
        local lit, checked = readLit(page, rules)
        if not lit then return end
        local pools, wanted = 比较(data, rules, checked.groups, lit, checked.selected)
        if wanted ~= checked.selected then
            if not findOne("卫戍协议准备就绪") then return end
            local origin = checked.origin
            tap({ math.floor(origin.x + (wanted - checked.selected) * 645 * origin.k + .5),
                math.floor(origin.y - 116 * origin.ky + .5) })
            ssleep(.65)
            checked = confirm(checked)
            if not checked then return end
            if checked.selected ~= wanted then
                ssleep(.35)
                checked = confirm(checked)
                if not checked then return end
            end
        end
        local pool = pools[checked.selected]
        local banned = {}
        for name in pairs(pool.禁用) do banned[#banned + 1] = name end
        table.sort(banned)
        log("开局盟约推荐", 方向[wanted], "实际选中", 方向[checked.selected], "预计禁用干员", table.concat(banned, "、"))
        return pool
    end

    function 开局盟约.选择(data, rules)
        local ok, pool = pcall(choose, data, rules)
        if ok and pool then return pool end
        log("独立模拟未确认本局盟约，沿用规程范围", ok and "图标或资源不完整" or pool)
    end
end

--- 可传入当前规程等级，仅用于过滤未开放的盟约，游戏内仍沿用已选规程。
autochess.卫戍协议独立模拟通关循环 = function(规程等级)
    log("卫戍协议独立模拟尝试通关循环")

    local data = 读取独立干员()
    local state = { -- state:回合内共享状态
        mode = "独立模拟",
        回合生命值 = {},
        purchases = {},        -- 整局按名字累计付费购买次数，不随售出、合成清零
        level = 1,             -- 商店等级
        refreshCount = 0,      -- 刷新次数
        rank = 0,              -- 部署次序
        waitingZone1Star = {}, -- 整备区1星
        waitingZone2Star = {}, -- 整备区2星
        waitingZoneSlots = {}  -- 整备区逐格: [格位]={name,star},定位合成后2星的位置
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
    local initialLevel = 规程等级 or readRegulation()
    local rules = 读取独立规则(data)
    tap("卫戍协议开始模拟")
    appear("卫戍协议准备就绪", 10)
    ssleep(.2)
    local pool = 开局盟约.选择(data, rules)
    tap("卫戍协议准备就绪")
    disappear("卫戍协议准备就绪", 3)
    appear("卫戍协议选择分队", 10)
    ssleep(.4)
    log("寻找没有角标的分队")
    local team_x, team_y = findNoBadgeTeam()
    if not team_x then
        log("第一页没有找到没有角标的分队")
        tap("卫戍协议策略滚动条中间")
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
    log("选择卫戍协议策略:", ocro("卫戍协议策略名"))
    wait(function()
        tap("卫戍协议准备就绪")
    end, 5, .8)
    ssleep(10)
    -- 道具补给不占回合。第 14 回合后可能直接结算，也可能进入隐藏关。
    local function isSettlement()
        return findOne("卫戍协议结算返回主页") or findOne("卫戍协议返回主页")
    end

    local supplyMisses = 0
    local function waitForPreparation()
        if isSettlement() then return "结算" end
        if findOne("卫戍协议首页") then return "首页" end
        if findOne("卫戍协议道具补给") then
            log("道具补给")
            ssleep(.2)
            if 选择独立补给() then
                supplyMisses = 0
            else
                supplyMisses = supplyMisses + 1
                if supplyMisses >= 3 then return "补给未确认" end
            end
        elseif findOne("卫戍协议战斗准备就绪") then
            return "准备"
        end
    end

    for roundNo = 1, 15 do
        local phase = wait(waitForPreparation, 120, .3)
        if phase == "首页" then return true end
        if phase == "结算" then break end
        if phase == "补给未确认" then
            log("连续三次未识别到可选补给，保留本局")
            return false
        end
        if phase ~= "准备" then
            log("未等到第" .. roundNo .. "回合准备，检查结算页")
            break
        end

        state.refreshCount = 0
        ssleep(1) --等卡栏展开动画
        local hp = 读取回合生命值()
        local previous = state.回合生命值[roundNo - 1]
        state.回合生命值[roundNo] = hp
        local change = hp and previous and (" 上回合净损失 " .. (previous - hp)) or ""
        log("第" .. roundNo .. "回合 生命值 " .. (hp or "未识别") .. change)
        if roundNo == 1 then
            if not 加载独立部署方案(state) then return false end
            loadIndependentRules(data, 规程等级 or readRegulation(true) or initialLevel, state.mapId, pool, rules)
            rules, pool = nil, nil
        end
        local shopOk, shopErr = pcall(autochess.商店购买, state, data, roundNo)
        if state.换阵中 or shopErr == "换阵未确认" then
            log("场上换阵未确认，保留本局", shopErr)
            return false
        elseif not shopOk then
            log("商店购买异常:" .. tostring(shopErr))
        elseif shopErr == "整备区详情未关闭" then
            log("未确认整备区详情已关闭，保留本局")
            return false
        elseif shopErr == "装备界面未确认" then
            log("未确认装备详情或免费奖励已关闭，保留本局")
            return false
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
