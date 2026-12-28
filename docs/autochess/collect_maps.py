"""通过 Lazy-IDE 在独立模拟的第一回合保存原图，确认图片落盘后再退出本局。"""

import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from uuid import uuid4

from PIL import Image, ImageChops, ImageStat

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


def prepare(cli, project, options):
    # 复用插件的脚本转码和资源打包，所有写入都发生在临时工程内。
    sys.path.insert(0, str(cli.parent))
    import independent

    env = independent.load_env(str(ROOT))
    config = independent.build_config(str(ROOT), env)
    lcproj, = Path(env['mainProjectPath']).glob('*.lcproj')
    shutil.copy2(lcproj, project / lcproj.name)
    config['_mainProjectPath'] = str(project)
    independent.sync(str(ROOT), config, log=lambda _: None)
    adb = os.getenv('LAZYIDE_ADB') or shutil.which('adb') or independent.packlib.ADB
    os.environ['LAZYIDE_ADB'] = adb
    entry = project / '脚本/main.lua'
    main = entry.read_text('gb18030')
    main = main[:main.index('backup_config()')].replace('hotUpdate()', 'disable_hotupdate = true')
    main += 'loadUIConfig()\nupdate_state_from_debugui()\nconsole.dismiss()\n'
    script = (HERE / 'capture_maps.lua').read_text('utf-8')
    entry.write_text(main + options + script + '\nexit()\n', encoding='gb18030')
    return adb


def verify(path):
    with Image.open(path) as image:
        image.load()
        if image.format != 'PNG' or image.size != (1920, 1080):
            raise ValueError('需要 1920×1080 的完整 PNG')
        # 首回合数字 1 的笔画、左右底色、规程等级橙色图标和整备按钮。
        def gray(x, y):
            return image.getpixel((x, y))[0]
        if not (all(gray(746, y) < 90 for y in (42, 49, 55, 59)) and
                all(gray(x, y) > 120 for x, y in [(733, 50), (739, 58), (751, 42), (753, 57), (740, 53)])):
            raise ValueError('回合数字与 1 不符，保留当前进度')
        r, g, b = image.getpixel((1718, 165))[:3]
        if not (r < 80 and g > 135 and b > 100):
            raise ValueError('未看到准备就绪按钮')
        # 两种模式的标题都是橙色。独立模拟的交叉双剑在左右两端有橙色剑尖。
        for xy in [(169, 42), (190, 41), (174, 47)]:
            r, g, b = image.getpixel(xy)[:3]
            if not (r > 170 and 45 < g < 115 and b < 45):
                raise ValueError('未看到独立模拟的规程图标')


def board_image(path):
    # 只对比本方棋盘，避开商店、金币和队伍信息。原图保持不变。
    with Image.open(path) as image:
        return image.crop((650, 170, 1360, 574)).convert('RGB').resize((116, 64))


def add_image(groups, file):
    verify(file)
    board = board_image(file)
    for name, (reference, files) in groups.items():
        diff = ImageChops.difference(reference, board)
        if sum(ImageStat.Stat(diff).mean) / 3 < 6:
            files.append(file.name)
            return name
    groups[file.name] = (board, [file.name])
    return file.name


def save_groups(out, groups):
    summary = {name: files for name, (_, files) in groups.items()}
    (out / 'groups.json').write_text(json.dumps(summary, indent=2) + '\n', 'utf-8')
    print(f'共 {sum(map(len, summary.values()))} 张截图，按棋盘画面分为 {len(groups)} 组', flush=True)


def load_groups(out):
    out.mkdir(parents=True, exist_ok=True)
    groups = {}
    for file in sorted(out.glob('????????????_???.png'), key=lambda path: path.stat().st_mtime):
        add_image(groups, file)
    return groups


def run(args, groups, cli, project):
    out = args.output.resolve()
    session = uuid4().hex[:12]
    token = f'/sdcard/Pictures/maptest_{session}_'
    options = (f'local captureToken = "{token}"\nlocal captureLimit = {args.count}\n'
               f'local captureCurrent = {str(args.current).lower()}\n')
    adb = prepare(cli, project, options)
    if (out / 'STOP').exists():
        raise RuntimeError('输出目录有 STOP 标记，未启动采集')
    cmd = [sys.executable, str(cli), '--json']
    device = ['-s', args.device]
    received = finished = 0
    complete = False
    with subprocess.Popen(cmd + ['debug', str(project), *device, '--logs', '--timeout', '0'],
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT, encoding='utf-8', errors='replace') as proc:
        for line in proc.stdout:
            try:
                event = json.loads(line)
            except ValueError:
                print(line.strip())
                continue
            msg = event.get('message', '')
            if event.get('event') not in ('progress', 'stream'):
                print(msg or event, flush=True)
            match = re.fullmatch(r'MAP_(READY|EXIT) (\d+)', msg)
            if not match:
                continue
            index = int(match[2])
            if match[1] == 'EXIT':
                finished = index
                continue
            if index != received + 1:
                raise RuntimeError('截图序号不连续')
            file = out / f'{session}_{index:03d}.png'
            pending = out / f'pending_{file.name}'
            subprocess.run(cmd + ['screencap', *device, '-o', str(pending)], check=True, timeout=15)
            verify(pending)
            pending.rename(file)
            group = add_image(groups, file)
            save_groups(out, groups)
            received = index
            complete = (args.target and len(groups) >= args.target) or index == args.count or (out / 'STOP').exists()
            flag = 'done' if complete else 'next'
            subprocess.run([adb, *device, 'shell', 'touch', f'{token}{index}.{flag}'], check=True, timeout=5)
            print('已保存', file, '本组首图', group, flush=True)
        if proc.wait() or not complete or received != finished:
            raise RuntimeError(f'采集未正常完成，保存 {received} 张，已退出 {finished} 局')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--device', default='emulator-5556')
    parser.add_argument('--current', action='store_true', help='从已打开的首回合整备页开始，截图后退出该局')
    parser.add_argument('--count', type=int, default=1, help='最多采集局数')
    parser.add_argument('--target', type=int, help='已有和新增的棋盘画面达到指定组数后提前结束')
    parser.add_argument('--group-only', action='store_true', help='仅重新分组本地图片，不连接设备')
    parser.add_argument('--output', type=Path, default=ROOT / 'screencap/autochess/round1')
    parser.add_argument('--cli', type=Path)
    args = parser.parse_args()
    if args.count < 1 or (args.target is not None and args.target < 1):
        parser.error('局数必须为正整数')
    groups = load_groups(args.output)
    if args.group_only or (args.target and len(groups) >= args.target):
        save_groups(args.output, groups)
        return
    cli = args.cli or max(Path.home().glob('.vscode/extensions/lazyide.lazyide-*/res/cli/cli.py'),
                          key=lambda p: p.stat().st_mtime, default=None)
    if not cli or not cli.is_file():
        parser.error('未找到 Lazy-IDE CLI，可用 --cli 指定 cli.py 路径')
    os.environ.update(PYTHONUTF8='1', MSYS_NO_PATHCONV='1', PYTHONUNBUFFERED='1')
    with TemporaryDirectory(prefix='maptest_') as directory:
        run(args, groups, cli.resolve(), Path(directory))


if __name__ == '__main__':
    main()
