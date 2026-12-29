import requests
import json
import os
import re

if __package__:
    from .autochess_strategy_data import select_season
else:
    from autochess_strategy_data import select_season

# 获取当前脚本所在目录
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# 游戏数据表优先从 res/ArknightsGameResource 子模块(稀疏检出)读取，子模块缺失时回退在线拉取
SUBMODULE_DIR = os.path.normpath(os.path.join(SCRIPT_DIR, "..", "ArknightsGameResource"))

# 卫戍协议赛季数据(activity_table.json, 含盟约/商店/装备); 干员名查 character_table.json
url = "https://raw.githubusercontent.com/yuanyan3060/ArknightsGameResource/main/gamedata/excel/activity_table.json"
url_char = "https://raw.githubusercontent.com/yuanyan3060/ArknightsGameResource/main/gamedata/excel/character_table.json"
# k佬解包库(子模块缺 activity_table 且 yuanyan3060 落后时的备选)
# url = "https://raw.githubusercontent.com/Kengxxiao/ArknightsGameData/master/zh_CN/gamedata/excel/activity_table.json"


def load_game_data(rel_path, fallback_url):
    """优先读取子模块中的游戏数据表，缺失时回退 fallback_url 在线获取，失败返回 None"""
    local = os.path.join(SUBMODULE_DIR, *rel_path.split("/"))
    if os.path.isfile(local):
        print(f"使用子模块数据: {rel_path}")
        with open(local, "r", encoding="utf-8") as f:
            return json.load(f)
    print(f"子模块缺失，回退在线获取: {fallback_url}")
    resp = requests.get(fallback_url, timeout=120)
    if resp.status_code == 200:
        return json.loads(resp.text)
    return None


def save_to_json(file_name, data):
    try:
        file_path = os.path.join(SCRIPT_DIR, file_name)
        with open(file_path, "w", encoding="utf-8") as f:
            json.dump(data, f, ensure_ascii=False)
        print(f"JSON数据保存成功: {file_path}")
    except IOError as e:
        print(f"保存失败: {e}")


# 卡片/资源文本里的富文本标记(<@ba.vup>+2</>、<$ba.stun> 等)全部去掉
RICH_TAG = re.compile(r"<@ba\.[a-z]+>|<\$ba\.[a-z]+>|</>|<i>|</i>")


def clean(text):
    if text is None:
        return None
    return RICH_TAG.sub("", str(text)).strip()


def pick_season(activity_table):
    """商店和离线策略共用选版规则，同一活动可能包含多次换池。"""
    if not activity_table.get("activity", {}).get("AUTOCHESS"):
        return None, None, None
    return select_season(activity_table, None, None)


def main():
    activity_table = load_game_data("gamedata/excel/activity_table.json", url)
    character_table = load_game_data("gamedata/excel/character_table.json", url_char)
    if activity_table is None or character_table is None:
        print("无法获取游戏数据")
        return

    act_id, version, v = pick_season(activity_table)
    if v is None:
        print("activity_table 中没有 AUTOCHESS 赛季数据")
        return
    print(f"当前赛季: {act_id} {version}")

    auto = activity_table["autoChessData"]
    # 盟约 id→中文名(当季 bondInfoDict 为准，缺的用全局补)
    bond_names = {}
    for src in (auto.get("bondInfoDict", {}), v.get("bondInfoDict", {})):
        for bid, b in src.items():
            bond_names[bid] = b["name"]

    # 商店干员池: chessId→charId(diy 自选位 charId 为空,跳过)
    # level 取最高档,desc 多条时换行合并,bonds 用 {盟约名:true} 表便于 Lua 查成员
    operators = {}
    for chess_id, e in v["charShopChessDatas"].items():
        if e.get("isHidden") or not e.get("charId"):
            continue
        character = character_table.get(e["charId"])
        if not character or not character.get("name"):
            print(f"!! 干员名缺失: {e['charId']}")
            continue
        # 与 MAA 的 battle_data 一样按 charId 取原始 position，职业不能决定地面或高台。
        name = character["name"]
        position = character["position"]
        if position not in {"MELEE", "RANGED", "ALL", "NONE"}:
            raise ValueError(f"未知部署位置: {e['charId']} {name} {position}")
        cc = v["charChessDataDict"].get(chess_id, {})
        entry = operators.setdefault(name, {
            "level": 0, "star": None, "position": position, "bonds": {}, "desc": "",
        })
        if entry["position"] != position:
            raise ValueError(f"同名干员部署位置冲突: {name}")
        level = e.get("chessLevel") or 0
        if level > entry["level"]:
            entry["level"] = level
        for b in cc.get("bondIds") or []:
            entry["bonds"][bond_names.get(b, b)] = True
        d = clean(cc.get("desc"))
        if d and d not in entry["desc"]:
            entry["desc"] = f"{entry['desc']}\n{d}" if entry["desc"] else d
        if entry["star"] is None:
            rarity = character.get("rarity")
            entry["star"] = rarity + 1 if rarity is not None else None

    # 装备池: itemId→trapChessDataDict→effectInfoDataDict(名称/效果/purchasePrice)
    # level 为第一字段; 同名多档时保留先出现的并告警
    items = {}
    for item_id, e in v["trapShopChessDatas"].items():
        tc = v["trapChessDataDict"].get(item_id, {})
        eff = v["effectInfoDataDict"].get(tc.get("effectId"), {})
        name = clean(eff.get("effectName"))
        if name is None:
            print(f"!! 装备名缺失: {item_id}")
            continue
        item = {
            "level": e.get("itemLevel") or 1,
            "price": tc.get("purchasePrice"),
            "desc": clean(eff.get("effectDesc")),
            "giveBond": bond_names.get(tc.get("giveBondId")) if tc.get("canGiveBond") else None,
        }
        if name in items:
            print(f"!! 装备同名多档,保留先出现的: {name}")
            continue
        items[name] = item

    autochess_data = {
        "season": f"{act_id} {version}",
        "operators": operators,
        "items": items,
    }
    save_to_json("autochess_data.json", autochess_data)
    print(f"干员 {len(operators)} 装备 {len(items)}")


if __name__ == "__main__":
    main()
