#!/bin/bash
# Log all bash commands — 记录全部 Bash 命令
# Hook: PostToolUse (matcher: Bash) — 在 Bash 工具执行后触发
#
# Reads the executed command from stdin JSON and logs it to a file. — 从标准输入的 JSON 读取执行过的命令并记入文件。
#
# Compatible with: macOS, Linux, Windows (Git Bash) — 兼容 macOS、Linux 和使用 Git Bash 的 Windows

# Read JSON input from stdin (Claude Code hook protocol) — 按 Claude Code 钩子协议从标准输入读取 JSON
INPUT=$(cat)

# Extract the bash command from tool_input — 从 tool_input 提取 Bash 命令
# The pattern skips escaped quotes (\"), so double-quoted strings are logged in — 匹配时跳过转义引号，确保完整记录双引号内的字符串。
# full. The command is logged as it appears in the JSON: \" stays \" and a — 按 JSON 原有编码记录命令，保留转义引号，
# newline is written as \n, which keeps each entry on one line. — 并把换行写成转义序列，确保每条记录只占一行。
COMMAND=$(echo "$INPUT" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -1)

if [ -z "$COMMAND" ]; then
  exit 0
fi

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
LOGFILE="$HOME/.claude/bash-commands.log"

# Create log directory if it doesn't exist. — 不存在日志目录时创建它。
# The log can contain secrets passed as command arguments (tokens, passwords, — 日志可能包含通过命令参数传入的令牌、密码或 API 密钥。
# API keys), so new files and directories are created owner-only, and an — 因此，新文件和目录只允许所有者访问。
# existing log from an older version is tightened to 0600. — 旧版本留下的日志也会收紧权限至 0600。
umask 077
mkdir -p "$(dirname "$LOGFILE")"
touch "$LOGFILE"
chmod 600 "$LOGFILE"

# Log the command — 记录命令
echo "[$TIMESTAMP] $COMMAND" >> "$LOGFILE"

exit 0
