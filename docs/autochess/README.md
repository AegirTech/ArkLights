# 卫戍协议独立模拟策略

## 主脚本

根目录的 `autochess.lua` 使用当前赛季商店和策略数据，在每次普通购买或免费三选一前重新比较候选阵容。购买、刷新、升本和拖动仍由原商店流程执行。极速模拟沿用原有批量选人策略。

- 场上目标为 3 名不同的精准干员。同名副本留待合成，满 3 名后可用更合适的精准替换原成员。换人时保住已激活的副盟约，优先激活灵巧、奥术或一个阵营盟约，再争取两个近战位凑齐坚守。
- 远见、奇迹各按场上和整备区合计 2 名不同干员规划。夏栎、星源、复奏、老鲤及精锐镜匠换下后仍可保留。整备区通常留两格用于换人、合成和领取奖励。
- 四本及以下的同名干员整局最多付费买 3 张，免费奖励不计，合成和售出不重置。升到四本后优先用能配合现有盟约的四本及以上医疗替换低本医疗。

`autochess.卫戍协议独立模拟通关循环()` 尝试在开始模拟前识别规程等级。识别不到唯一等级时按规程 1 的开放盟约规划。本赛季规程 1–4 没有灵巧和奇迹，规程 5 起开放。也可调用 `autochess.卫戍协议独立模拟通关循环(5)` 指明已选规程，参数只用于策略筛选，游戏内难度保持不变。

只验证主脚本和当前资源可执行以下命令。回放使用 LuaJIT 和模拟的商店识别结果，无需加载 `extra_mode`。

```powershell
uv run --no-project --with lupa==2.8 -- python docs/autochess/run_offline.py --shop-only
```

## 独立模拟部署方案

首回合出现「战斗准备就绪」并等卡栏展开后，按 `point.lua` 中的 `卫戍协议独立地图mXX` 比对棋盘。每张地图取 4 个点，至少 3 个点相符且只有一张图符合时才加载。连续 2 秒无法确定地图时，循环返回 `false`，停在整备页保留当前对局。极速模拟沿用固定站位。

在 `autochess.lua` 的 `独立模拟部署方案` 表内按地图编号调整坐标。每格用 `{列, 行}` 表示，左上为 `{0, 0}`。前 3 回合从下路出怪，近战先下后上。5 个远程位按表内顺序使用，医疗靠左居中，全员朝右。备选格单独保存在 `state.远程备选格子Point`，当前商店只使用 8 个主力格。后续回合包括第 14、15 回合均保留已上场棋子。

常规离线回放包含 10 张图的格位检查和 15 回合模拟。若本地已有按地图编号核对的 `captures.json`、`round1/groups.json` 和对应原图，可额外回放 1080p 原图与 720p 缩放图。

```powershell
uv run --no-project --with lupa==2.8 --with Pillow -- python docs/autochess/run_offline.py --shop-only --map-images screencap/autochess
```

## 首回合采图

在 1920×1080 的模拟器上打开卫戍协议首页，选择个人模拟，保留游戏内已选规程。采集使用项目的 .env、Lazy-IDE 扩展的 CLI 和 Python 的 Pillow 包。默认设备为 emulator-5556。脚本创建临时工程，不改动工作区的 main.lua。

每局在首回合整备画面保存全屏 PNG，核对回合、规程和准备按钮后暂时离开，再放弃本局并返回活动首页。全程不购买、不部署、不开战。默认只采一局。首页有未完成的记录时停止。若明确要采集当前已打开的首回合并结束这局，可加 --current。

```powershell
python docs/autochess/collect_maps.py
python docs/autochess/collect_maps.py --count 60 --target 10
python docs/autochess/collect_maps.py --group-only
```

默认输出在 `screencap/autochess/round1/`。每局一张原图，`groups.json` 按本方棋盘画面相似度分组。第二条命令最多新开 60 局，计入目录中已有截图，达到 10 组提前停止。第三条命令仅重新分组已有截图。采集时可在输出目录放一个名为 `STOP` 的空文件，脚本在下一张截图确认后结束该局并停止，续跑前需移走该文件。

本赛季规程 5–8 覆盖 m01–m06 和 m09–m12，规程 1–4 只有 m01，规程 9 以上不含 m01。画面分组用于筛选重复截图，地图 ID 需按地形和预设物核对。编写位置时按 `map1[x][y]` 读取静止坐标，按 `map2[x][y]` 读取拖动坐标，左上为 (0,0)。

## 离线策略模块

策略模块使用独立模拟的棋子、盟约和回合规则评估购买与部署。默认规程等级为 5，离线用例也覆盖规程等级 9。第 1–5 回合优先建立场面再发育，第 6–7 回合补齐输出与生存效果，第 8–13 回合按局势补强。第 14 回合起优先处理能在当轮兑现的收益，隐秘核心使用单独的第 15 回合快照。

### Lua 接口

```lua
local strategy = require("autochess_strategy")
local action, report = strategy.decide(snapshot, rules, {
    damageBond = "preferred_damage_bond_id",
    survivalBond = "preferred_survival_bond_id",
})
```

`rules` 是 `res/char_type/autochess_strategy_data.json` 解码后的表。偏好表可省略。候选动作按场面缺口、当轮目标、花费和换位次数排序，最多前看三项决策，每层保留前 24 项。返回的 `action` 是当前的一步，买入动作的 `next` 仅描述评分中考虑的后续部署。`report` 包含前后战力缺口、盟约档位、成长收益、预计花费及选择理由。`score(snapshot, rules, preferences)` 可单独评估快照。

| 快照字段 | 约定 |
| --- | --- |
| `modeId`, `round` | 规程 ID 和当前回合。`modeId` 默认 `mode_single_5`。`stage = "settled"` 表示已结算。 |
| `board`, `bench` | 格位 ID 到 `chessId` 的映射。可用 `benchSlots` 指定整备区格位顺序。 |
| `tiles`, `primaryLanes` | 允许部署的地块及主要路线。地块提供 `placement`，可补充 `row`、`col`、`lanes`、`blockLanes`、`damageLanes`、`healLanes` 或 `healTargets`。用 `blockedTiles` 标记禁用格。`equipment` 用场上格位 ID 表示已确认装备。 |
| `shop`, `choices` | 普通商店和晋级奖励列表。条目包含 `id`、`slot`、可选的实际 `price` 和 `affordable`。`choicesPending` 表示奖励已触发且选项待观察。 |
| `coins`, `shopLevel`, `upgradePrice`, `refreshPrice` | 可确认的本轮资金、商店等级和实际价格。`freeRefreshes` 可表示已确认的免费刷新次数。缺失值保持未知。 |
| `stacks`, `teamId`, `coreBond`, `recentResults` | 已确认的层数、分队、核心盟约及近期战果。层数可用数字表示已知的永久层数且临时层为零，或用 `{ permanent, temporary }` 独立表示两项。`recentResults` 按时间顺序提供 `hpLoss`。 |

`action.type` 包含 `buy`、`claim`、`deploy`、`swap`、`upgrade`、`refresh`、`observe` 和 `end`。`apply(snapshot, rules, action)` 计算合法动作的离线结果，动作有待观察或已失效时返回 `nil`。合成后用下一份快照提供奖励选项。刷新和升本后用下一份快照提供当时的商店数据。`advance(snapshot, rules, nextRound, nextRoundIncome)` 结算可确认的休整触发并清理临时层，调用者提供下轮回合和可选的已知新收入。

## 离线验证

在仓库根目录执行以下命令。换池时先生成商店与策略资源。验证时从 `--check` 开始，检查解包表、商店和策略的版本与干员数据，并用 Lua 5.4 运行回放。脚本从仓库根目录或 `extra_mode/` 加载策略模块。

```powershell
python -B res/char_type/autochess_data.py
python res/char_type/autochess_strategy_data.py
python res/char_type/autochess_strategy_data.py --check
uv run --no-project --with lupa==2.8 -- python docs/autochess/run_offline.py
```

已有独立 Lua 5.4 解释器时，也可运行 `lua5.4 docs/autochess/replay.lua`。回放用合成局面比较旧购买优先级和新策略，检查第 8 回合的场面补强、两类盟约覆盖、金币预算和首领回合选择。当前输出和生存评分以职业、棋子职责、精锐状态、站位覆盖和已知盟约为代理。获得的装备按确认的数量计入发育分，实际装备效果通过局面输入确认。解包缺少独立模拟的完整商店牌池概率，调度等级暂以棋子档位作为可达性近似。通关率需独立模拟实战数据验证。

换池和规则变更按 [版本更新 Skill](../../.agents/skills/autochess-resource-update/SKILL.md) 处理。

## act3autochess V3_1_1 换池记录

活动表和干员表均取自 [ArknightsGameResource 1ae8d7b](https://github.com/yuanyan3060/ArknightsGameResource/commit/1ae8d7b2eb7cbcddbe46c0fd4354b0fbcdc6f3eb)。同一活动保留了 `V3_1`，两个生成器按版本开始时间和排序号选取新版。

- 商店新增截云、诗怀雅、镜匠，移出矩、乌有。另有 52 名干员的盟约或说明更新。现有 142 名干员、284 个普通和精锐棋子版本，70 件商店装备未变。精准新增截云、折光，移出黑键，共 13 人。
- 截云是二阶五星狙击，普通和精锐均属炎、精准，三张合成。获得时按调度中心等级的 1 倍或 2 倍增加炎层数。商店已收录普通版说明，离线推演暂不结算 `garrison_35_a/b` 的动态层数。
- 五个盟约仍按在场 3 人和 6 人分档。炎的元素损伤比例提高至 20%，卡西米尔的附加真实伤害比例降至 55%，萨尔贡的技能期间流沙伤害提高。谢拉格六人档改为每 25 秒施加全场寒冷，按全队生存计分。叙拉古六人档改为隐匿、概率真伤和恐惧，按成员输出与生存计分。
- 20 个规程的启用盟约、特殊休整、首领回合和已导出的分队规则未变。离线策略未支持的效果 ID 从 178 个减至 176 个，清单见 `coverage.unsupportedEffectIds`。阿戈尔和调和仍未完整计分。
- 两份资源重复生成一致，14 个策略回放全部通过。另用截云实数据在 1920 和 1280 宽度下回放了极速、独立模拟的购买与部署。
