#!/bin/bash
# Security scan on file write — 写入文件时进行安全扫描
# Hook: PostToolUse (matcher: Write) — 写入后触发，匹配 Write 工具
#
# Scans files for hardcoded secrets, API keys, and credentials. — 扫描文件中硬编码的密钥、API 密钥和凭据。
# Outputs a non-blocking warning via additionalContext when issues are found. — 发现问题时，通过 additionalContext 发出不阻止操作的警告。
#
# Compatible with: macOS, Linux, Windows (Git Bash) — 兼容 macOS、Linux 和使用 Git Bash 的 Windows

# Read JSON input from stdin (Claude Code hook protocol) — 按 Claude Code 钩子协议从标准输入读取 JSON
INPUT=$(cat)

# Extract file_path using sed (compatible with all platforms including Windows Git Bash) — 使用跨平台的 sed 提取 file_path，兼容 Windows Git Bash
# Avoids grep -P (not available on Windows Git Bash) and python3 dependency — 避免依赖 Windows Git Bash 不支持的 grep -P，也无需 python3
FILE_PATH=$(echo "$INPUT" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Skip binary files, vendor dirs, and build artifacts — 跳过二进制文件、第三方依赖目录和构建产物
case "$FILE_PATH" in
  *.png|*.jpg|*.jpeg|*.gif|*.svg|*.ico|*.woff|*.woff2|*.ttf|*.eot) exit 0 ;;
  */node_modules/*|*/.git/*|*/dist/*|*/build/*) exit 0 ;;
esac

ISSUES=""

# Check for hardcoded passwords — 检查硬编码的密码
# Handles both JSON format ("password": "value") and code format (password = 'value') — 同时处理 JSON 和源代码中的赋值形式
# Use \\n as separator — it is a valid JSON newline escape and passes through printf safely — 以转义换行符分隔，既符合 JSON 格式，也可安全传给 printf
if grep -qiE '"password"[[:space:]]*:[[:space:]]*"[^"]+"' "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: Potential hardcoded password detected\\n"
elif grep -qiE '(password|passwd|pwd)[[:space:]]*=[[:space:]]*'"'"'[^'"'"']+'"'"'' "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: Potential hardcoded password detected\\n"
fi

# Check for hardcoded API keys — 检查硬编码的 API 密钥
if grep -qiE '"(api[_-]?key|apikey|access[_-]?token)"[[:space:]]*:[[:space:]]*"[^"]+"' "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: Potential hardcoded API key detected\\n"
fi

# Check for hardcoded secrets and tokens — 检查硬编码的密钥和令牌
if grep -qiE '(secret|token)[[:space:]]*=[[:space:]]*['"'"'"][^'"'"'"]+['"'"'"]' "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: Potential hardcoded secret or token detected\\n"
fi

# Check for private keys — 检查私钥
if grep -q "BEGIN.*PRIVATE KEY" "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: Private key detected\\n"
fi

# Check for AWS keys — 检查 AWS 密钥
if grep -qE "AKIA[0-9A-Z]{16}" "$FILE_PATH" 2>/dev/null; then
  ISSUES="${ISSUES}- WARNING: AWS access key detected\\n"
fi

# Scan with semgrep if available (stdout suppressed to avoid mixing with JSON output) — 若已安装 semgrep 则执行扫描，抑制标准输出以免混入 JSON
if command -v semgrep &> /dev/null; then
  semgrep --config=auto "$FILE_PATH" --quiet >/dev/null 2>/dev/null
fi

# Scan with trufflehog if available (stdout suppressed to avoid mixing with JSON output) — 若已安装 trufflehog 则执行扫描，抑制标准输出以免混入 JSON
if command -v trufflehog &> /dev/null; then
  trufflehog filesystem "$FILE_PATH" --only-verified --quiet >/dev/null 2>/dev/null
fi

# If issues found, output as additionalContext (non-blocking warning) — 发现问题时以 additionalContext 返回警告，允许操作继续
# Use hookSpecificOutput format required by Claude Code PostToolUse protocol — 使用 Claude Code 的 PostToolUse 协议要求的 hookSpecificOutput 格式
if [ -n "$ISSUES" ]; then
  # Escape file path for JSON (backslash and double-quote) — 按 JSON 规则转义文件路径中的反斜杠和双引号
  # ISSUES already uses \\n as separator (valid JSON escape) — only escape double-quotes — ISSUES 已用有效的 JSON 换行转义序列分隔，只需转义双引号
  SAFE_PATH=$(printf '%s' "$FILE_PATH" | sed 's/\\/\\\\/g; s/"/\\"/g')
  SAFE_ISSUES=$(printf '%s' "$ISSUES" | sed 's/"/\\"/g')
  printf '{"hookSpecificOutput": {"hookEventName": "PostToolUse", "additionalContext": "Security scan found issues in %s:\\n%sPlease review and use environment variables instead."}}' "$SAFE_PATH" "$SAFE_ISSUES"
fi

exit 0
