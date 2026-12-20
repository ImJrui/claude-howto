#!/usr/bin/env bash
# SessionEnd hook: records the modules worked on, then appends a session record — 会话结束时记录学过的模块，并追加一条会话记录，
# to ~/.claude-howto-progress.json for persistent learning progress tracking. — 将学习进度持久保存到指定文件。
#
# Fires once when the Claude Code session terminates — not after every response. — Claude Code 会话终止时仅触发一次，每次回复后不会触发。
# Hooks run without a controlling terminal (/dev/tty is unavailable), so modules and — 钩子运行时没有控制终端，无法使用 /dev/tty，
# notes come from the CLAUDE_HOWTO_MODULES / CLAUDE_HOWTO_NOTES environment variables. — 因此从指定的两个环境变量中读取模块和笔记。
#
# Install: add to .claude/settings.json under the "SessionEnd" event (see below). — 安装时添加到项目设置的 SessionEnd 事件下，见下文。

PROGRESS_FILE="$HOME/.claude-howto-progress.json"

# Guard: only run inside this repo — 仅允许在本仓库内运行
if [[ "$CLAUDE_PROJECT_DIR" != *"claude-howto"* ]] && [[ "$PWD" != *"claude-howto"* ]]; then
  exit 0
fi

# Create progress file if it doesn't exist — 若进度文件不存在则创建
if [ ! -f "$PROGRESS_FILE" ]; then
  echo '{"sessions":[]}' > "$PROGRESS_FILE"
fi

DATE=$(date +"%Y-%m-%d")
TIME=$(date +"%H:%M")

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo " Claude Code — Learning Session End"
echo " $DATE $TIME"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
# Modules worked on, e.g. launch with: CLAUDE_HOWTO_MODULES=06,07 claude — 启动时可用环境变量指定学习过的模块
# 01=Slash  02=Memory  03=Skills  04=Subagents  05=MCP — 模块 01–05：斜杠命令、记忆、技能、子代理、MCP
# 06=Hooks  07=Plugins 08=Checkpoints 09=Advanced 10=CLI — 模块 06–10：钩子、插件、检查点、高级功能、CLI
INPUT="${CLAUDE_HOWTO_MODULES:-}"

if [ -z "$INPUT" ] || [ "$INPUT" = "skip" ]; then
  echo " Skipped — no session logged."
  echo ""
  exit 0
fi

# Map short numbers to module names (for loop avoids pipeline+while, which bash 3.2 can't parse) — 将编号映射为模块名，用 for 循环避免 Bash 3.2 无法解析的管道与 while 组合
IFS=',' read -ra PARTS <<< "$INPUT"
MODULES_JSON=""
for m in "${PARTS[@]}"; do
  m="${m// /}"  # strip spaces — 去掉空格
  case "$m" in
    01) label='"01-slash-commands"' ;;
    02) label='"02-memory"' ;;
    03) label='"03-skills"' ;;
    04) label='"04-subagents"' ;;
    05) label='"05-mcp"' ;;
    06) label='"06-hooks"' ;;
    07) label='"07-plugins"' ;;
    08) label='"08-checkpoints"' ;;
    09) label='"09-advanced-features"' ;;
    10) label='"10-cli"' ;;
    *)  label="\"$m\"" ;;
  esac
  MODULES_JSON="${MODULES_JSON:+$MODULES_JSON,}$label"
done

# Optional notes, e.g. CLAUDE_HOWTO_NOTES="tried the pre-commit example" — 可选的学习笔记
NOTES="${CLAUDE_HOWTO_NOTES:-}"

# Pass NOTES as a separate argument so Python handles JSON escaping — — 将 NOTES 作为独立参数传入，让 Python 处理 JSON 转义，
# avoids broken JSON when notes contain quotes or backslashes. — 避免笔记中的引号或反斜杠破坏 JSON 格式。
python3 - "$PROGRESS_FILE" "$DATE" "$TIME" "$MODULES_JSON" "$NOTES" <<'PYEOF'
import sys, json

path, date, time_str, modules_raw, notes = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5]

new_session = {
    "date": date,
    "time": time_str,
    "modules": json.loads(f"[{modules_raw}]") if modules_raw else [],
    "notes": notes,
}

with open(path, 'r') as f:
    data = json.load(f)

data.setdefault('sessions', []).append(new_session)

with open(path, 'w') as f:
    json.dump(data, f, indent=2)
PYEOF

echo ""
echo " Saved to $PROGRESS_FILE"
[ -n "$NOTES" ] && echo " Notes: $NOTES"
echo ""

exit 0
