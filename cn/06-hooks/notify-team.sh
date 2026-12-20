#!/bin/bash
# Send notifications on events — 事件发生时发送通知
# Hook: PostToolUse (matcher: Bash) — runs after every Bash call; the script exits unless the command is a git push — 每次调用 Bash 后触发，只有 git push 命令会继续执行本脚本。
# Note: Claude Code has no native PostPush event. To trigger on git push, check the bash command — 注意，Claude Code 没有内置 PostPush 事件。要检测 git push，
# string for "git push" using a matcher or conditional logic within this script. — 请使用匹配器或脚本内的条件逻辑检查命令字符串。

# Read the hook input and exit unless the Bash command is a git push — 读取钩子输入，遇到非 git push 命令时退出
INPUT=$(cat)
# Extract the command (escaped quotes like \"msg\" are kept) and match "git push" as a command word anywhere in it — 提取命令并保留转义引号，按完整命令词匹配任意位置的 git push
COMMAND=$(echo "$INPUT" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -1)
printf '%s\n' "$COMMAND" | grep -qE '(^|[^[:alnum:]_-]|\\n)git[[:space:]]+push([^[:alnum:]_-]|$)' || exit 0

REPO_NAME=$(basename "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null)
COMMIT_MSG=$(git log -1 --pretty=%B 2>/dev/null)
AUTHOR=$(git log -1 --pretty=%an 2>/dev/null)
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)

# Keep at most $2 bytes of $1, without splitting a UTF-8 character. — 从第一个参数中最多保留第二个参数指定的字节数，不截断 UTF-8 字符。
# The cut counts bytes (LC_ALL=C) so it works in any locale, then drops the — 强制按字节截取，以适应不同的区域设置，
# lead and continuation bytes of a character it cut through, so the result — 再去除末尾被截断字符的起始字节和后续字节，
# is still valid UTF-8 and the payload is still valid JSON. — 确保结果是有效的 UTF-8，消息体也是有效的 JSON。
truncate_utf8() {
  local LC_ALL=C s=$1
  if (( ${#s} > $2 )); then
    s=${s:0:$2}
    case $s in
      *[$'\xc0'-$'\xff']) s=${s%?} ;;
      *[$'\xe0'-$'\xff'][$'\x80'-$'\xbf']) s=${s%??} ;;
      *[$'\xf0'-$'\xff'][$'\x80'-$'\xbf'][$'\x80'-$'\xbf']) s=${s%???} ;;
    esac
  fi
  printf '%s' "$s"
}

# Slack suggests keeping a message under 4,000 characters and cuts it off past — Slack 建议消息不超过 4,000 个字符，超过 40,000 个字符时会截断。
# 40,000, so a notification only needs the start of the commit message. The caps — 因此通知只需包含提交说明的开头。
# also bound the time json_string takes, which grows faster than the input when — 长度上限也能限制 json_string 的运行时间，
# a hostile commit fills it with quotes or control characters. — 避免大量引号或控制字符导致处理耗时增长过快。
COMMIT_MSG=$(truncate_utf8 "$COMMIT_MSG" 4000)
AUTHOR=$(truncate_utf8 "$AUTHOR" 256)
BRANCH=$(truncate_utf8 "$BRANCH" 256)

# Print a value as a JSON string literal, surrounding quotes included. — 将值输出为带双引号的 JSON 字符串字面量。
# The commit message, author and branch come from git, so anyone who can push — 提交说明、作者和分支均来自 Git，
# a commit controls them. Pasting them into the JSON unescaped would let a — 任何能推送提交的人都能控制这些字段。若不转义就直接写入 JSON，
# message like `x", "text": "...` rewrite the payload, and a newline or tab — 特殊的提交说明可能改写消息体，换行符或制表符也会导致 JSON 无效。
# would make it invalid. This escapes \ and " plus every control character — 这里会转义反斜杠、双引号和控制字符，
# U+0001-U+001F (a bash variable can't hold U+0000), as RFC 8259 requires. — 按 RFC 8259 处理 U+0001 至 U+001F，Bash 变量不能存放 U+0000。
# Pure bash, so the hook doesn't need jq or python3. LC_ALL=C makes the — 仅使用 Bash，无需 jq 或 python3。使用 C 区域设置后，
# replacements compare bytes instead of decoding UTF-8 characters, which is — 替换操作会按字节比较，无需解码 UTF-8 字符，
# hundreds of times faster on non-ASCII text. That is safe because \, " and the — 处理非 ASCII 文本时可快数百倍。这样做是安全的，
# control bytes never occur inside a multibyte UTF-8 character. — 因为 UTF-8 多字节字符内部不会出现反斜杠、双引号或控制字节。
json_string() {
  local LC_ALL=C s=$1 i hex ch
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/\\n}
  s=${s//$'\r'/\\r}
  s=${s//$'\t'/\\t}
  for ((i = 1; i < 32; i++)); do
    printf -v hex '%02x' "$i"
    printf -v ch '%b' "\\x$hex"
    s=${s//"$ch"/\\u00$hex}
  done
  printf '"%s"' "$s"
}

echo "📢 Sending notification to team..."

# Slack webhook example (replace with your webhook URL) — Slack webhook 示例，请换成自己的 URL
SLACK_WEBHOOK="${SLACK_WEBHOOK_URL:-}"

if [ -n "$SLACK_WEBHOOK" ]; then
  # Build the payload from escaped values only; printf's %s copies them as-is — 只使用转义后的值构建消息体，printf 的 %s 会原样复制这些值，
  # and it goes to curl on stdin, so a long commit message can't hit the argument size limit — 再通过标准输入传给 curl，避免长提交说明超出参数长度限制。
  printf -v PAYLOAD '{
  "text": %s,
  "attachments": [{
    "color": "good",
    "fields": [
      {"title": "Branch", "value": %s, "short": true},
      {"title": "Author", "value": %s, "short": true},
      {"title": "Commit", "value": %s}
    ]
  }]
}' \
    "$(json_string "New push to *$REPO_NAME*")" \
    "$(json_string "$BRANCH")" \
    "$(json_string "$AUTHOR")" \
    "$(json_string "$COMMIT_MSG")"

  printf '%s' "$PAYLOAD" | curl -X POST "$SLACK_WEBHOOK" \
    -H 'Content-Type: application/json' \
    --data-binary @- \
    --silent --output /dev/null

  echo "✅ Slack notification sent"
fi

# Discord webhook example (replace with your webhook URL) — Discord webhook 示例，请换成自己的 URL
DISCORD_WEBHOOK="${DISCORD_WEBHOOK_URL:-}"

if [ -n "$DISCORD_WEBHOOK" ]; then
  printf -v PAYLOAD '{
  "content": %s,
  "embeds": [{
    "title": %s,
    "color": 3066993,
    "fields": [
      {"name": "Branch", "value": %s, "inline": true},
      {"name": "Author", "value": %s, "inline": true}
    ]
  }]
}' \
    "$(json_string "**New push to $REPO_NAME**")" \
    "$(json_string "$COMMIT_MSG")" \
    "$(json_string "$BRANCH")" \
    "$(json_string "$AUTHOR")"

  printf '%s' "$PAYLOAD" | curl -X POST "$DISCORD_WEBHOOK" \
    -H 'Content-Type: application/json' \
    --data-binary @- \
    --silent --output /dev/null

  echo "✅ Discord notification sent"
fi

# Email notification example (plain text, so it uses the raw values, not JSON) — 邮件通知使用纯文本，直接传入原始值，无需 JSON 编码
EMAIL_TO="${TEAM_EMAIL:-}"

if [ -n "$EMAIL_TO" ]; then
  echo "New push to $REPO_NAME by $AUTHOR" | \
    mail -s "Git Push: $BRANCH" "$EMAIL_TO"

  echo "✅ Email notification sent"
fi

exit 0
