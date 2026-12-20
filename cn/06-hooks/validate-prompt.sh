#!/bin/bash
# Validate user prompts — 验证用户提示词
# Hook: UserPromptSubmit — 在用户提交提示词时触发
#
# Reads the user prompt from stdin JSON and blocks dangerous operations. — 从标准输入的 JSON 读取用户提示词并拦截危险操作。
#
# Compatible with: macOS, Linux, Windows (Git Bash) — 兼容 macOS、Linux 和使用 Git Bash 的 Windows

# Read JSON input from stdin (Claude Code hook protocol) — 按 Claude Code 钩子协议从标准输入读取 JSON
INPUT=$(cat)

# Extract the prompt text from JSON input — 从输入的 JSON 提取提示词文本
# Claude Code sends the UserPromptSubmit text in the "prompt" field. — Claude Code 在 prompt 字段中传递 UserPromptSubmit 的文本。
# The pattern skips escaped quotes (\"), so a prompt like `say \"hi\" then — 匹配时跳过转义引号，确保含引号的提示词能得到完整检查，
# rm -rf /` is checked in full instead of stopping at the first \". — 不会在第一个转义引号处停止。
PROMPT=$(echo "$INPUT" | sed -nE 's/.*"prompt"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -1)

if [ -z "$PROMPT" ]; then
  exit 0
fi

# Check for dangerous operations — 检查危险操作
DANGEROUS_PATTERNS=(
  "rm -rf /"
  "delete database"
  "drop database"
  "format disk"
  "dd if="
)

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$PROMPT" | grep -qi "$pattern"; then
    printf '{"decision": "block", "reason": "Dangerous operation detected: %s"}' "$pattern"
    exit 0
  fi
done

# Check for production deployments — 检查是否部署到生产环境
if echo "$PROMPT" | grep -qiE "(deploy|push).*production"; then
  if [ ! -f ".deployment-approved" ]; then
    echo '{"decision": "block", "reason": "Production deployment requires approval. Create .deployment-approved file to proceed."}'
    exit 0
  fi
fi

# Check for required context in certain operations — 检查某些操作所需的上下文是否齐全
if echo "$PROMPT" | grep -qi "refactor"; then
  if [ ! -d "tests" ] && [ ! -d "test" ]; then
    printf '{"hookSpecificOutput": {"hookEventName": "UserPromptSubmit", "additionalContext": "Warning: Refactoring without tests may be risky. Consider writing tests first."}}'
  fi
fi

exit 0
