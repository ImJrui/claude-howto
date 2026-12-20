#!/usr/bin/env python3
"""
setup-auto-mode-permissions.py

Seed ~/.claude/settings.json with a conservative baseline of safe permissions — 在用户设置文件中写入一组保守的安全权限作为起点。
for Claude Code. The default set is read-only and local-inspection oriented; — Claude Code 默认仅获准执行只读和本地检查操作。
optional flags let you widen the allowlist for editing, test execution, git — 可通过可选参数扩大允许范围，包括编辑、测试和 Git 写入，
write operations, package installs, and GitHub CLI writes. — 以及安装依赖包和通过 GitHub CLI 写入。

Usage: — 用法
    python3 setup-auto-mode-permissions.py
    python3 setup-auto-mode-permissions.py --dry-run
    python3 setup-auto-mode-permissions.py --include-edits --include-tests
"""

from __future__ import annotations

import argparse
import json
import tempfile
from pathlib import Path
from typing import Iterable

SETTINGS_PATH = Path.home() / ".claude" / "settings.json"

# Core baseline: read-only inspection and low-risk local shell commands. — 基础权限，仅允许只读检查和低风险的本地 Shell 命令。
#
# Deliberately NOT in the baseline: — 以下项目有意排除在基础权限之外。
# - sort / uniq: `sort -o FILE` and `uniq IN OUT` overwrite a file, and a — sort 和 uniq 的部分参数会覆盖文件，
#   trailing-wildcard rule approves any arguments. — 而末尾通配符规则会放行任意参数。
# - env / printenv: print every environment variable, API keys and tokens — env 和 printenv 会将全部环境变量写入对话记录，包括 API 密钥和令牌。
#   included, into the transcript; `env CMD` also runs CMD. — env 还可以运行后接的命令。
# - find: Claude Code already runs read-only `find` without a prompt, and — Claude Code 已允许无需确认的只读 find 操作。
#   since v2.1.113 a find rule can't approve -exec/-delete, so a rule adds — 自 v2.1.113 起，find 规则无法批准执行命令或删除文件的参数，
#   nothing. (In Manual mode, `find` with an unquoted glob prompts anyway.) — 因此额外规则没有益处。手动模式下，未加引号的通配符仍会触发提示。
# Argument-constraining patterns are fragile, so leave these tools out. — 依赖参数匹配来限制命令并不可靠，因此不加入这些工具。
CORE_PERMISSIONS = [
    "Read(*)",
    "Grep(*)",
    "Agent(*)",
    "Skill(*)",
    "WebSearch(*)",
    "WebFetch(*)",
    "Bash(ls:*)",
    "Bash(pwd:*)",
    "Bash(which:*)",
    "Bash(echo:*)",
    "Bash(cat:*)",
    "Bash(head:*)",
    "Bash(tail:*)",
    "Bash(wc:*)",
    "Bash(dirname:*)",
    "Bash(basename:*)",
    "Bash(realpath:*)",
    "Bash(file:*)",
    "Bash(stat:*)",
    "Bash(diff:*)",
    "Bash(md5sum:*)",
    "Bash(sha256sum:*)",
    "Bash(date:*)",
    "Bash(git status:*)",
    "Bash(git log:*)",
    "Bash(git diff:*)",
    "Bash(git branch:*)",
    "Bash(git show:*)",
    "Bash(git rev-parse:*)",
    "Bash(git remote -v:*)",
    "Bash(git remote get-url:*)",
    "Bash(git stash list:*)",
]

# Optional but still local: file edits and task bookkeeping. — 可选的本地操作，包括文件编辑和任务记录。
EDITING_PERMISSIONS = [
    "Edit(*)",
    "TaskCreate(*)",
    "TaskUpdate(*)",
]

# Optional dev/test commands. These can still execute arbitrary project scripts, — 开发及测试命令可能执行任意项目脚本，
# so keep them opt-in rather than part of the default baseline. — 因此仅按需启用，不纳入默认权限。
TEST_AND_BUILD_PERMISSIONS = [
    "Bash(npm test:*)",
    "Bash(cargo test:*)",
    "Bash(go test:*)",
    "Bash(pytest:*)",
    "Bash(python3 -m pytest:*)",
    "Bash(make:*)",
    "Bash(cmake:*)",
]

# Optional local git write operations. History-rewriting commands stay out of — 本地 Git 写入为可选权限。改写历史的命令容易误用，
# the default baseline because they are easy to misuse. — 所以不纳入默认权限。
GIT_WRITE_PERMISSIONS = [
    "Bash(git add:*)",
    "Bash(git commit:*)",
    "Bash(git checkout:*)",
    "Bash(git switch:*)",
    "Bash(git stash:*)",
    "Bash(git tag:*)",
]

# Optional dependency/package commands. These are intentionally excluded from — 依赖和包管理命令为可选权限，
# the default baseline because they can execute project hooks or fetch code. — 因为它们可能触发项目钩子或下载代码。
PACKAGE_MANAGER_PERMISSIONS = [
    "Bash(npm ci:*)",
    "Bash(npm install:*)",
    "Bash(pip install:*)",
    "Bash(pip3 install:*)",
]

# Optional GitHub CLI write access. — 可选的 GitHub CLI 写入权限。
GITHUB_WRITE_PERMISSIONS = [
    "Bash(gh pr create:*)",
]

# Optional extra GitHub CLI read access. — 可选的额外 GitHub CLI 读取权限。
GITHUB_READ_PERMISSIONS = [
    "Bash(gh pr view:*)",
    "Bash(gh pr list:*)",
    "Bash(gh issue view:*)",
    "Bash(gh issue list:*)",
    "Bash(gh repo view:*)",
]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Seed Claude Code settings with a conservative permission baseline."
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Preview the rules that would be added without writing settings.json",
    )
    parser.add_argument(
        "--include-edits",
        action="store_true",
        help="Add file-editing permissions (Edit/TaskCreate/TaskUpdate)",
    )
    parser.add_argument(
        "--include-tests",
        action="store_true",
        help="Add local build/test commands such as pytest, cargo test, and make",
    )
    parser.add_argument(
        "--include-git-write",
        action="store_true",
        help="Add local git mutation commands such as add, commit, checkout, and stash",
    )
    parser.add_argument(
        "--include-packages",
        action="store_true",
        help="Add package install commands such as npm ci, npm install, and pip install",
    )
    parser.add_argument(
        "--include-gh-write",
        action="store_true",
        help="Add GitHub CLI write permissions such as gh pr create",
    )
    parser.add_argument(
        "--include-gh-read",
        action="store_true",
        help="Add GitHub CLI read permissions such as gh pr view and gh repo view",
    )
    return parser.parse_args()


def load_settings(path: Path) -> dict:
    if not path.exists():
        return {}

    try:
        with path.open() as f:
            settings = json.load(f)
    except json.JSONDecodeError as exc:
        raise SystemExit(f"Invalid JSON in {path}: {exc}") from exc

    if not isinstance(settings, dict):
        raise SystemExit(f"Expected {path} to contain a JSON object.")

    return settings


def build_permissions(args: argparse.Namespace) -> list[str]:
    permissions = list(CORE_PERMISSIONS)

    if args.include_edits:
        permissions.extend(EDITING_PERMISSIONS)

    if args.include_tests:
        permissions.extend(TEST_AND_BUILD_PERMISSIONS)

    if args.include_git_write:
        permissions.extend(GIT_WRITE_PERMISSIONS)

    if args.include_packages:
        permissions.extend(PACKAGE_MANAGER_PERMISSIONS)

    if args.include_gh_write:
        permissions.extend(GITHUB_WRITE_PERMISSIONS)

    if args.include_gh_read:
        permissions.extend(GITHUB_READ_PERMISSIONS)

    return permissions


def append_unique(existing: list, new_items: Iterable[str]) -> list[str]:
    seen = set(existing)
    added: list[str] = []
    for item in new_items:
        if item not in seen:
            existing.append(item)
            seen.add(item)
            added.append(item)
    return added


def atomic_write_json(path: Path, payload: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(
        "w",
        encoding="utf-8",
        dir=str(path.parent),
        delete=False,
    ) as tmp:
        json.dump(payload, tmp, indent=2)
        tmp.write("\n")
        tmp_path = Path(tmp.name)

    tmp_path.replace(path)


def main() -> None:
    args = parse_args()
    permissions_to_add = build_permissions(args)

    settings = load_settings(SETTINGS_PATH)
    permissions = settings.setdefault("permissions", {})

    if not isinstance(permissions, dict):
        raise SystemExit("Expected permissions to be a JSON object.")

    allow = permissions.setdefault("allow", [])
    if not isinstance(allow, list):
        raise SystemExit("Expected permissions.allow to be a JSON array.")

    added = append_unique(allow, permissions_to_add)

    if not added:
        print("Nothing to add — all selected rules already present.")
        return

    print(f"{'Would add' if args.dry_run else 'Adding'} {len(added)} rule(s):")
    for rule in added:
        print(f"  + {rule}")

    if args.dry_run:
        print("\nDry run — no changes written.")
        return

    atomic_write_json(SETTINGS_PATH, settings)
    print(f"\nDone. {len(added)} rule(s) added to {SETTINGS_PATH}")


if __name__ == "__main__":
    main()
