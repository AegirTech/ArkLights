-- 读取正式点表，按中心锚点换算。商店回放只指定哪些格子有人，仍由主脚本识别每格。
local file = assert(io.open("point.lua", "r"))
local source = file:read("*a")
file:close()
local key = "卫戍协议整备区角标列表"
local centers = assert(loadstring("return " .. source:match(key .. "%s*=%s*(%b{})")))()
local itemKey = "卫戍协议装备区角标列表"
local itemCenters = assert(loadstring("return " .. source:match(itemKey .. "%s*=%s*(%b{})")))()
assert(#centers == 10 and #itemCenters == 5)

-- m05 第 14 回合满员截图和首回合空棋盘的实际像素，从右到左。
-- 每行依次为上沿、右上沿、下沿和数字中心横向偏移 0、-4、+4、-1、+1 的颜色。
local full = {
    "0A0C0B 0A0B0A 25211E AFAFAF 312C28 181614 9E9E9E B5B5B5",
    "25201C 27211E 27221D 37F2B8 2C2722 2A251F 37F0B6 3AFDC0",
    "25201B 2A2420 26201C 28231D FFFFFF FFFFFF 3A3530 27221D",
    "26201C 25201C 29231E 2A241F FFFFFF FFFFFF 36302B 332D28",
    "29231E 2B2520 26211C 2D2620 FFFFFF FFFFFF 332E29 3C3631",
    "181514 26211C 2A241F 37F1B7 232120 2F2923 37EFB6 3AFABE",
    "0A0B07 2A213B 080A06 37D8F0 1B1E0E 113538 227C8B 31C5DB",
    "151009 0C0D0D 211509 38F3B8 302112 070909 37F0B6 3BFEC1",
    "080909 151513 171514 221F16 FFCB00 FFCB00 7A630B 231F16",
    "16120C 141009 15110A 34CEE6 18120B 1C2520 2FADC1 32C5DC",
}
local empty = {
    "5A5B5A 565858 565757 585959 575959 565858 575858 585959",
    "7C6D60 7F6F61 847261 847364 867466 877566 847365 857364",
    "897769 907E6E 7F6E60 7D6D5F 827162 706052 7F6E5F 7C6B5C",
    "7C6C5E 7D6D5F 877665 7B6A5C 7A695C 7C6B5E 7B6A5C 7C6B5C",
    "8E7C6C 8C796A 7F7061 837162 7F6E5F 806E60 847262 837162",
    "BF9029 837162 8A7767 21251B 1D2118 907D6D 23261C 897867",
    "433469 79CCFF 41325D 473D69 765940 3F346B 946235 44396A",
    "333738 323638 313638 2F3334 313435 2D3031 303334 2E3133",
    "4D3E29 504025 593B18 524024 4E3D20 554429 503E22 534124",
    "454747 2D3336 30373C 494A4A 4C4D4D 454646 494A4A 4A4B4B",
}

return function(width, boss, occupied)
    local function anchor(n) return math.floor((n + .5) * width / 1920) end
    local offsets = { { 0, -15 }, { 10, -15 }, { 0, 15 }, { 0, 0 }, { -4, 0 }, { 4, 0 }, { -1, 0 }, { 1, 0 } }
    local samples, locked = {}, false
    for slot, xy in ipairs(centers) do
        point[key .. slot] = { anchor(xy[1]), anchor(xy[2]) }
    end
    for slot, xy in ipairs(itemCenters) do
        point[itemKey .. slot] = { anchor(xy[1]), anchor(xy[2]) }
    end
    function keepCapture() assert(not locked) locked = true end
    function releaseCapture() assert(locked) locked = false end
    if not occupied then return end
    for slot, x in ipairs({ 1338, 1217, 1096, 975, 854, 732, 611, 490, 369, 248 }) do
        for i, offset in ipairs(offsets) do
            local px = anchor(x) + scale(boss and 60 or 0) + scale(offset[1])
            local py = anchor(595) + scale(offset[2])
            samples[py * width + px] = { slot, (i - 1) * 7 + 1 }
        end
    end
    function getColor(x, y)
        assert(locked, "必须在同一帧内读取整备区")
        if y == anchor(487) - scale(15) then return "BBBBBB" end -- 默认空装备区
        local sample = assert(samples[y * width + x], "整备区取色位置偏移")
        local slot, start = unpack(sample)
        return (occupied(slot) and full or empty)[slot]:sub(start, start + 5)
    end
end
