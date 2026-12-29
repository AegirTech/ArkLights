"""Run the offline Lua replays and validate the current generated strategy resource."""

import argparse
import json
import os
from pathlib import Path

from lupa.lua54 import LuaRuntime
from lupa.luajit21 import LuaRuntime as LuaJIT


ROOT = Path(__file__).resolve().parents[2]


def lua_table(lua, value):
    if isinstance(value, dict):
        return lua.table_from({key: lua_table(lua, entry) for key, entry in value.items()})
    if isinstance(value, list):
        return lua.table_from([lua_table(lua, entry) for entry in value])
    return value


def check_shop(resources, rules):
    packaged = json.loads((ROOT / ".lazyide.build.json").read_bytes())["lr_resource"]
    for name in ("autochess_data.json", "autochess_strategy_data.json", "character_type_list.json"):
        assert f"res/char_type/{name}" in packaged, f"Lazy-IDE 打包清单缺少 {name}"
    shop = json.loads((resources / "autochess_data.json").read_bytes())
    professions = json.loads((resources / "character_type_list.json").read_bytes())
    assert shop["season"] == rules["season"], "商店与策略资源版本不一致"
    operators = shop["operators"]
    units = [unit for unit in rules["units"].values() if not unit["elite"]]
    assert operators.keys() == {unit["name"] for unit in units}, "商店与策略干员池不一致"
    for unit in units:
        name = unit["name"]
        bonds = {rules["bonds"][bid]["name"]: True for bid in unit["bonds"]}
        assert operators[name]["bonds"] == bonds, f"{name} 的盟约不一致"
        assert operators[name]["level"] == unit["tier"], f"{name} 的等阶不一致"
        assert professions.get(name) == unit["prof"], f"{name} 的职业不一致"
    print(f"OK  {shop['season']} 商店与策略资源一致，共 {len(operators)} 名干员")
    return shop, professions


def replay_map_images(lua, identify, check_empty, directory):
    """用已核对地图编号的本地截图回放判图，普通回放无需图片或 Pillow。"""
    from PIL import Image

    base = directory / "round1"
    groups = json.loads((base / "groups.json").read_bytes())
    maps = json.loads((directory / "captures.json").read_bytes())["maps"]
    # point.lua 已将坐标按中心锚点转换。这里在取样时重现相同的舍入。
    def compare(sample, confidence):
        x, y, color = sample.split("|")
        x = int((int(x) + .5) * image.width / 1920)
        y = int((int(y) + .5) * image.height / 1080)
        target = bytes.fromhex(color)
        return int(all(abs(a - b) <= 255 * (1 - confidence)
                       for a, b in zip(image.getpixel((x, y)), target)))

    def pixel(x, y):
        return bytes(image.getpixel((x, y))).hex()

    lua.globals().cmpColorEx = compare
    count = 0
    for expected, record in maps.items():
        for file in groups[record["original"]]:
            with Image.open(base / file) as original:
                for size in [(1920, 1080), (1280, 720)]:
                    image = original.resize(size).convert("RGB")
                    actual = identify()
                    assert actual == expected, (file, size, expected, actual)
                    occupied = check_empty(image.width, pixel)
                    assert occupied is None, (file, size, expected, "首回合整备区或装备区误判", occupied)
                    count += 1
    image = Image.new("RGB", (1920, 1080))
    assert identify() is None, "黑屏不能命中地图"
    print(f"OK  {len(maps)} 张地图，1080p 和 720p 共 {count} 次判图、整备区和装备区空位检查")


def replay_shop(shop, professions, rules, map_images):
    lua = LuaJIT()
    lua.execute('dofile("docs/autochess/replay_shop.lua")')
    for name, info in shop["operators"].items():
        info["prof"] = professions[name]
    lua.globals().shopData = lua_table(lua, shop)
    lua.globals().strategyData = lua_table(lua, rules)
    lua.execute('dofile("docs/autochess/replay_independent.lua")')
    identify, check_empty = lua.execute('return dofile("docs/autochess/replay_maps.lua")')
    if map_images:
        replay_map_images(lua, identify, check_empty, map_images)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--shop-only", action="store_true", help="只回放主脚本，不加载 extra_mode")
    parser.add_argument("--map-images", type=Path, help="包含 captures.json 和 round1 图片组的目录")
    args = parser.parse_args()
    os.chdir(ROOT)
    resources = ROOT / "res/char_type"
    rules = json.loads((resources / "autochess_strategy_data.json").read_bytes())
    shop, professions = check_shop(resources, rules)
    replay_shop(shop, professions, rules, args.map_images)
    if args.shop_only:
        return
    lua = LuaRuntime()
    lua.execute('package.path = package.path .. ";./extra_mode/?.lua"')
    lua.execute('dofile("docs/autochess/replay.lua")')
    lua.globals().currentRules = lua_table(lua, rules)
    lua.execute("""
        local strategy = require("autochess_strategy")
        local function members(bond, limit)
            local ids = {}
            for id, unit in pairs(currentRules.units) do
                if unit.upgradeTo then
                    for _, candidate in ipairs(unit.bonds) do
                        if candidate == bond then ids[#ids + 1] = id end
                    end
                end
            end
            table.sort(ids)
            assert(#ids >= limit, "棋子池中的盟约成员不足: " .. bond)
            return { table.unpack(ids, 1, limit) }
        end

        local precision = members("preciShip", 3)
        local vision = members("visiShip", 2)
        local state = { round = 7, modeId = "mode_single_5", coins = 5,
            board = { precision[1], precision[2] }, bench = vision, shop = {} }
        local before = strategy.score(state, currentRules)
        assert(before.bonds.preciShip.tier == 1 and before.bonds.preciShip.count == 2)
        assert(before.bonds.visiShip.active and before.bonds.visiShip.count == 2)
        state.board[3] = precision[3]
        state.round = 8
        local after = strategy.score(state, currentRules)
        assert(after.bonds.preciShip.tier == 2 and after.stage == "hard")
        assert(strategy.decide(state, currentRules).type == "end")

        state.modeId, state.round = "mode_single_9", 11
        assert(strategy.score(state, currentRules).specialPrep)
        state.round = 14
        assert(strategy.score(state, currentRules).stage == "boss")
        assert(strategy.advance(state, currentRules, 15).round == 15)
        print("OK  当前赛季资源与 Lua 模块联通")
    """)


if __name__ == "__main__":
    main()
