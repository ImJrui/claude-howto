#!/bin/bash
# Pre-tool safety check for Bash commands — 在调用 Bash 工具前进行安全检查
# Hook: PreToolUse (matcher: Bash) — 在 Bash 工具执行前触发
#
# This hook runs before every Bash tool execution and blocks or warns on — 此钩子在每次调用 Bash 工具前运行，
# potentially destructive or high-risk shell commands. — 对可能造成破坏或风险较高的 Shell 命令进行拦截或警告。
#
# Setup: — 安装步骤
#   cp 06-hooks/pre-tool-check.sh ~/.claude/hooks/
#   chmod +x ~/.claude/hooks/pre-tool-check.sh
#
# Configure in ~/.claude/settings.json: — 在用户设置文件中配置
#   {
#     "hooks": {
#       "PreToolUse": [
#         {
#           "matcher": "Bash",
#           "hooks": [
#             {
#               "type": "command",
#               "command": "~/.claude/hooks/pre-tool-check.sh"
#             }
#           ]
#         }
#       ]
#     }
#   }
#
# Input: JSON via stdin with the shape: — 通过标准输入传入以下格式的 JSON
#   { "tool_name": "Bash", "tool_input": { "command": "..." } }
#
# Output convention (per Claude Code hook protocol): — 按 Claude Code 钩子协议约定输出
#   - exit 0 → allow. stdout may contain JSON (hookSpecificOutput); stderr — 退出码 0 表示允许，标准输出可以包含 hookSpecificOutput JSON。
#     is silently discarded, so warnings printed to stderr are NOT visible. — 标准错误输出会被静默丢弃，因此写到该处的警告不可见。
#     For observability on allowed commands, write to an audit log file. — 如需跟踪获准执行的命令，请写入审计日志。
#   - exit 2 → block. stderr is surfaced back to Claude as the block reason. — 退出码 2 表示阻止，标准错误输出会作为原因反馈给 Claude。
#     Any echo explaining *why* a command was blocked MUST be redirected to — 用于解释阻止原因的 echo 必须重定向至标准错误流，
#     stderr with `>&2`, otherwise Claude Code reports "No stderr output". — 否则 Claude Code 会提示没有标准错误输出。
#
# Audit log: every invocation is recorded to — 每次调用都会记录到以下审计日志中
#   $CLAUDE_PROJECT_DIR/.claude/hooks/audit.log
# with the decision (BLOCK/WARN/ALLOW), so you can observe WARN-tier — 日志包含拦截、警告或允许的决定，因此仍能查到 WARN 级别的匹配，
# matches even though their stderr output is dropped by Claude Code. — 即使 Claude Code 丢弃了对应的标准错误输出。

# Read the full JSON input from stdin — 从标准输入读取完整的 JSON
INPUT=$(cat)

# Extract the command using portable sed (compatible with macOS and Linux). — 使用兼容 macOS 和 Linux 的 sed 提取命令。
# The pattern skips escaped quotes (\"), so `echo \"x\"; rm -rf /` is read in — 匹配时跳过转义引号，确保能完整读取包含引号的命令，
# full instead of stopping at the first \". The value stays JSON-encoded (a — 不会在第一个转义引号处停止。值仍保留 JSON 编码，
# newline is the two characters \n), and a pattern list is easy to get around — 换行符仍由两个字符表示。仅靠模式列表很容易漏判，
# (`rm -r -f /`), so treat this hook as a guardrail, not a security boundary. — 所以此钩子只起辅助保护作用，不能作为安全边界。
COMMAND=$(echo "$INPUT" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -1)

# Fall back to the raw input if extraction fails — 提取失败时回退到原始输入
if [ -z "$COMMAND" ]; then
  COMMAND="$INPUT"
fi

# ── Audit log ───────────────────────────────────────────────────────────────── — 审计日志
# Records every invocation with the final decision. This is the only reliable — 每次调用都会记录最终决定。若要可靠地查看 WARN 记录，
# way to observe the WARN tier, because Claude Code silently drops stderr on — 应查询审计日志，因为 Claude Code 会在退出码为 0 时丢弃标准错误输出。
# exit 0. Falls back to $(pwd) when the hook is invoked outside Claude Code — 在 Claude Code 之外调用钩子时，默认使用当前工作目录，
# (e.g. for local testing). — 例如进行本地测试时。
LOG_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}/.claude/hooks"
LOG_FILE="$LOG_DIR/audit.log"
mkdir -p "$LOG_DIR" 2>/dev/null
log_decision() {
  echo "$(date -u +%FT%TZ) [$1] $COMMAND" >> "$LOG_FILE"
}

# ── Blocked patterns ────────────────────────────────────────────────────────── — 拦截规则
# These commands are blocked unconditionally because they are almost always — 以下命令一律拦截，因为它们几乎总会造成破坏，
# destructive and rarely intentional in an automated context. — 而自动化环境中很少会有意执行它们。

BLOCKED_PATTERNS=(
  # Anchor `rm -rf /` so `/` must be followed by whitespace or end of line, — 限定根路径后的字符必须为空白或行尾，
  # otherwise substring matching would falsely flag e.g. `rm -rf /tmp/foo`. — 避免子串匹配误报对临时目录中普通路径的操作。
  "rm -rf /([[:space:]]|$)"
  "rm -rf \*"
  "dd if=/dev/zero"
  "dd if=/dev/random"
  ":\(\)\{:\|:&\};:"  # Fork bomb (regex metachars escaped) — 进程炸弹模式，已转义正则元字符
  "mkfs\."           # Filesystem format — 格式化文件系统
  "format c:"        # Windows disk format — 格式化 Windows 磁盘
)

for pattern in "${BLOCKED_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qE "$pattern"; then
    log_decision "BLOCK:$pattern"
    # These echoes MUST go to stderr — Claude Code surfaces stderr as the — 以下消息必须写入标准错误流，退出码为 2 时 Claude Code 会将其显示为阻止原因。
    # block reason on exit 2. Writing to stdout would show "No stderr output". — 写入标准输出会导致系统提示没有标准错误输出。
    echo "❌ Blocked: Potentially destructive command detected: $pattern" >&2
    echo "   Command: $COMMAND" >&2
    exit 2
  fi
done

# ── Warning patterns ────────────────────────────────────────────────────────── — 警告规则
# These patterns are risky but may be intentional. Log a warning and allow. — 这些操作有风险，但可能是有意为之。记录警告后放行。

WARNING_PATTERNS=(
  "rm -rf"
  "git push --force"
  "git reset --hard"
  "git clean -f"
  "chmod -R 777"
  "sudo rm"
  "DROP TABLE"
  "DROP DATABASE"
  "truncate"
)

MATCHED_WARNINGS=""
for pattern in "${WARNING_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qi "$pattern"; then
    MATCHED_WARNINGS="${MATCHED_WARNINGS:+$MATCHED_WARNINGS,}$pattern"
    # Mirror the warning on stderr for humans running the hook manually. — 同时向标准错误流写入警告，便于手动运行钩子时查看。
    # Claude Code drops this on exit 0 — the audit log is the reliable — 退出码为 0 时，Claude Code 会丢弃此输出，
    # record (see WARN entries). — 请以审计日志中的 WARN 条目为准。
    echo "⚠️  Warning: High-risk operation detected: $pattern" >&2
  fi
done

if [ -n "$MATCHED_WARNINGS" ]; then
  log_decision "WARN:$MATCHED_WARNINGS"
  echo "   Command: $COMMAND" >&2
  echo "   Proceeding — review the above warnings before continuing." >&2
else
  log_decision "ALLOW"
fi

# ── Allow ───────────────────────────────────────────────────────────────────── — 允许执行
exit 0
