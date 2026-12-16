#!/usr/bin/env python3
"""Create, preview, and package separate NinebotDash themes. No Git writes."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "ninebot-themes.json"
TEMPLATE = "nightline_g_vivid"
sys.path.insert(0, str(ROOT / "vendor" / "ninebotdash"))
import theme_pkg as pkg


def require(valid, reason):
    if not valid:
        raise ValueError(reason)


def theme_dir(key):
    require(pkg.ID_PATTERN.fullmatch(key) and key not in pkg.RESERVED_BUILTIN_IDS,
            f"非法或保留的主题 ID {key!r}")
    folder = ROOT / "themes" / key
    require(not folder.is_symlink(), f"不支持链接目录 {folder}")
    return folder


def save(path, data):
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def inspect(folder):
    info = pkg.validate_package(folder)
    meta = json.loads((folder / "theme.json").read_text(encoding="utf-8"))
    require(meta["id"] == folder.name, f"{folder} 目录名和主题 ID 不一致")
    require(re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", meta["version"]), "版本格式应为 1.0.0")
    assets = meta["assets"]
    require(len(set(assets)) == len(assets), "assets 重复")
    wanted = {"theme.json", meta["entryFile"], *assets}
    if meta.get("preview"):
        wanted.add(meta["preview"])
    files = pkg.read_package_files(folder)
    require(wanted == set(files), f"目录和清单不符 {sorted(wanted ^ set(files))}")
    print(f'{folder.name} v{meta["version"]} · {len(files)} files · RGBA {info["totalRgbaMB"]} MiB', flush=True)
    return meta, files


def create(key, name):
    dest = theme_dir(key)
    require(not dest.exists(), f"{key} 已存在，拒绝覆盖")
    require(re.fullmatch(r"[^\r\n]{1,24}", name) and name.strip() == name, "名称应为 1 到 24 个字符且首尾无空格")
    base = theme_dir(TEMPLATE)
    meta, files = inspect(base)
    old_entry, old_file = meta["entry"], meta["entryFile"]
    stem = "".join(part.capitalize() for part in key.split("_")) + "Theme"
    meta.update(id=key, name=name, version="1.0.0", author="alery315",
                entry="draw" + stem, entryFile=stem + ".swift", shortTag=key[:8].upper(),
                subtitle="5-inch display / Six gears", description="Personal dashboard based on NIGHTLINE G.")
    source = files.pop(old_file).decode("utf-8")
    source = source.replace(TEMPLATE, key).replace(old_entry, meta["entry"])
    source = source.replace("// name: NIGHTLINE G", "// name: " + name)
    source = source.replace("// author: Trailblazer", "// author: alery315")
    with tempfile.TemporaryDirectory(dir=ROOT / "themes") as temp:
        draft = Path(temp) / key
        draft.mkdir()
        for filename, data in files.items():
            if filename != "theme.json":
                (draft / filename).parent.mkdir(parents=True, exist_ok=True)
                (draft / filename).write_bytes(data)
        save(draft / "theme.json", meta)
        (draft / meta["entryFile"]).write_text(source, encoding="utf-8")
        inspect(draft)
        draft.rename(dest)
    print(f"新草稿 {dest.relative_to(ROOT)}，完成编辑后运行 python3 tools/theme.py pack {key}")


def index_paths():
    paths = json.loads(INDEX.read_text(encoding="utf-8"))["themes"]
    require(isinstance(paths, list) and paths and len(paths) == len(set(paths)), "空索引或重复目录")
    for path in paths:
        require(isinstance(path, str) and re.fullmatch(r"themes/[a-z][a-z0-9_]{1,31}", path),
                f"无效的子目录 {path!r}")
    return paths


def archive_path(meta):
    return ROOT / "packages" / (meta["id"] + "-v" + meta["version"] + ".ndtheme")


def compare(archive, files):
    pkg.validate_package(archive)
    require(pkg.read_package_files(archive) == files,
            f"{archive.name} 与源码不一致。保留旧包，递增 theme.json 的 version 后重新 pack")


def pack(key):
    paths = index_paths()
    folder = theme_dir(key)
    meta, files = inspect(folder)
    archive = archive_path(meta)
    archive.parent.mkdir(exist_ok=True)
    if archive.exists():
        compare(archive, files)
    else:
        with tempfile.TemporaryDirectory(dir=archive.parent) as temp:
            tmp = Path(temp) / archive.name
            subprocess.run([sys.executable, pkg.__file__, "pack", folder, "-o", tmp], check=True)
            compare(tmp, files)
            tmp.replace(archive)
    rel = folder.relative_to(ROOT).as_posix()
    if rel not in paths:
        save(INDEX, {"themes": paths + [rel]})
    print(f"已就绪 {archive.relative_to(ROOT)} · {rel}")


def check():
    paths = index_paths()
    for path in paths:
        meta, files = inspect(theme_dir(Path(path).name))
        compare(archive_path(meta), files)
    print(f"索引、源码、离线包一致，共 {len(paths)} 套")


def preview(key, movie):
    folder = theme_dir(key)
    inspect(folder)
    out = ROOT / "build" / key
    out.mkdir(parents=True, exist_ok=True)
    package = out / (key + ".ndtheme")
    subprocess.run([sys.executable, pkg.__file__, "pack", folder, "-o", package], check=True)
    subprocess.run(["bash", ROOT / "tools" / "preview.sh", package, "movie" if movie else "states"],
                   cwd=ROOT, check=True)
    print(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    new = commands.add_parser("new", help="按 NIGHTLINE G 创建独立草稿")
    new.add_argument("id")
    new.add_argument("name")
    commands.add_parser("check", help="检查整个合集及离线包")
    commands.add_parser("pack", help="校验并打包，自动加入合集索引").add_argument("id")
    render = commands.add_parser("preview", help="用 macOS 渲染预览")
    render.add_argument("id")
    render.add_argument("--movie", action="store_true", help="输出六档模拟视频")
    args = parser.parse_args()
    if args.command == "new":
        create(args.id, args.name)
    elif args.command == "preview":
        preview(args.id, args.movie)
    elif args.command == "pack":
        pack(args.id)
    else:
        check()


if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, ValueError, TypeError, zipfile.BadZipFile, subprocess.CalledProcessError) as exc:
        sys.exit(f"失败 · {exc}")
