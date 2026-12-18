#!/usr/bin/env python3
"""Plays every level the way a player does on the game server, under the default strict rules.

Run after `lake build`:  python3 scripts/check_playable.py

For each level this
1. submits the sample proof to the game server's `Runner` with difficulty 2 (the default), so
   tactics and theorems which are not unlocked yet are errors, as they are for a player. Like
   the server, it also fails on warnings in the proof (e.g. `sorry`): a level with a warning is
   not marked as completed;
2. checks that the visible "Type: ..." / "Try: ..." hints spell out the whole proof, so that
   a player following them is never left without the next step. Levels with hidden hints
   (the exams, and Public-Key Cryptography Level 4) leave steps out on purpose and are
   skipped here;
3. checks that every world kept its title and introduction. A level which imports a single
   level of another world, instead of the whole world, erases them.
"""
import json
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# the options of the `Game` package, see `lakefile.lean`
OPTIONS = ["-Dlinter.all=false", "-Dpp.showLetValues=true", "-Dtactic.hygienic=false"]


# the server also reads the name of the game from here
GAME = ROOT / ".lake" / "gamedata" / "game.json"


def parse(path):
    source = path.read_text(encoding="utf-8")
    world = re.search(r'^World "(.*)"', source, re.M).group(1)
    level = int(re.search(r"^Level (\d+)", source, re.M).group(1))
    block = re.search(r"^Statement\b.*?:= by\n(.*?)(?=^\S)", source, re.M | re.S).group(1)
    lines = [line for line in block.splitlines() if line.strip()]
    hints = [line for line in lines if line.strip().startswith("Hint")]
    proof = [line for line in lines if line not in hints]
    return source, world, level, hints, proof


def check(path):
    source, world, level, hints, proof = parse(path)
    problems = []

    if not any("(hidden := true)" in hint for hint in hints):
        typed = [m.group(1).strip() for hint in hints
                 if (m := re.search(r'(?:Type|Try): `?(.*?)`?"\s*$', hint))]
        steps = [line.strip() for line in proof]
        if typed != steps:
            missing = [step for step in steps if step not in typed]
            problems.append(f"hints don't spell out: {missing or steps}")

    game = json.loads(GAME.read_text(encoding="utf-8"))["name"]
    runner = f'Runner "{game}" "{world}" {level} (difficulty := 2) (inventory := []) := by\n'
    head = f"import GameServer\n{source}\n\n"
    runner_line = head.count("\n") + 1
    content = head + runner + "\n".join(proof) + "\n"
    with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False, encoding="utf-8") as f:
        f.write(content)
    try:
        run = subprocess.run(["lake", "env", "lean", *OPTIONS, f.name], cwd=ROOT,
                             capture_output=True, text=True)
    finally:
        os.unlink(f.name)
    output = run.stdout + run.stderr
    errors = re.findall(r"error(?:\([^)]*\))?: (.*)", output)
    # warnings in the level file itself, above the `Runner`, don't concern the player
    warnings = [m.group(2) for m in re.finditer(r":(\d+):\d+: warning(?:\([^)]*\))?: (.*)", output)
                if int(m.group(1)) >= runner_line]
    if run.returncode != 0 or errors or warnings:
        problems += errors + [f"warning: {w}" for w in warnings] or [
            output.strip()[-500:] or f"exit code {run.returncode}"]
    return world, level, path.relative_to(ROOT), problems


def worlds_without_text():
    worlds = json.loads(GAME.read_text(encoding="utf-8"))["worlds"]["nodes"]
    return sorted(name for name, world in worlds.items()
                  if not world.get("title") or not world.get("introduction"))


def level_count():
    worlds = json.loads(GAME.read_text(encoding="utf-8"))["worlds"]["nodes"]
    return sum(len(world["levels"]) for world in worlds.values())


def main():
    incomplete = worlds_without_text()
    for world in incomplete:
        print(f"FAIL {world}: the world lost its title or introduction")

    paths = sorted((ROOT / "Game" / "Levels").glob("*/L*.lean"))
    with ThreadPoolExecutor(max_workers=int(os.environ.get("JOBS", "3"))) as pool:
        results = list(pool.map(check, paths))
    if len(results) != level_count():
        print(f"FAIL the game has {level_count()} levels, but {len(results)} level files were checked")
        incomplete.append("level count")
    failed = [result for result in results if result[3]]
    for world, level, path, problems in failed:
        print(f"FAIL {world} {level} ({path})")
        for problem in problems:
            print(f"     {problem}")
    print(f"{len(results) - len(failed)} of {len(results)} levels can be played by following the sample proof.")
    sys.exit(1 if failed or incomplete or not results else 0)


if __name__ == "__main__":
    main()
