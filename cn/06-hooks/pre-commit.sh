#!/bin/bash
# Run tests before commit — 提交前运行测试
# Hook: PreToolUse (matcher: Bash) - checks if the command is a git commit — 在 Bash 执行前检查命令是否为 git commit
# Note: There is no "PreCommit" hook event. Use PreToolUse with a Bash matcher — 注意，没有名为 PreCommit 的钩子事件。请在 PreToolUse 中匹配 Bash，
# and inspect the command to detect git commit operations. — 再检查命令内容以识别 git commit 操作。
#
# Exit codes: 2 blocks the tool call and surfaces stderr as the block reason. — 退出码 2 会阻止工具调用，并将标准错误输出显示为阻止原因。
# Any other non-zero value is a NON-blocking error — the commit would proceed. — 其他非零退出码均表示不阻止操作的错误，提交仍会继续。
# Source: https://code.claude.com/docs/en/hooks — 钩子文档来源

# Read the hook JSON from stdin; only run the tests for git commit commands — 从标准输入读取钩子 JSON，仅对 git commit 命令运行测试
INPUT=$(cat)
# Extract tool_input.command. The pattern skips escaped quotes (\"), so a command — 提取 tool_input.command，匹配时跳过转义引号，
# like `cd "app" && git commit` is read in full instead of stopping at the first \" — 完整读取带引号的命令，避免在首个转义引号处截断。
COMMAND=$(echo "$INPUT" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -1)
if ! echo "$COMMAND" | grep -q 'git commit'; then
  exit 0
fi

echo "🧪 Running tests before commit..."

# Check if package.json exists (Node.js project) — 在 Node.js 项目中检查 package.json 是否存在
if [ -f "package.json" ]; then
  if grep -q "\"test\":" package.json; then
    npm test
    if [ $? -ne 0 ]; then
      echo "❌ Tests failed! Commit blocked." >&2
      exit 2
    fi
  fi
fi

# Check if pytest is available (Python project) — 在 Python 项目中检查 pytest 是否可用
if [ -f "pytest.ini" ] || [ -f "setup.py" ]; then
  if command -v pytest &> /dev/null; then
    pytest
    if [ $? -ne 0 ]; then
      echo "❌ Tests failed! Commit blocked." >&2
      exit 2
    fi
  fi
fi

# Check if go.mod exists (Go project) — 在 Go 项目中检查 go.mod 是否存在
if [ -f "go.mod" ]; then
  go test ./...
  if [ $? -ne 0 ]; then
    echo "❌ Tests failed! Commit blocked." >&2
    exit 2
  fi
fi

# Check if Cargo.toml exists (Rust project) — 在 Rust 项目中检查 Cargo.toml 是否存在
if [ -f "Cargo.toml" ]; then
  cargo test
  if [ $? -ne 0 ]; then
    echo "❌ Tests failed! Commit blocked." >&2
    exit 2
  fi
fi

echo "✅ All tests passed! Proceeding with commit."
exit 0
