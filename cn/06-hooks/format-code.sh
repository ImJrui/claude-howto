#!/bin/bash
# Auto-format code after writing — 写入后自动格式化代码
# Hook: PostToolUse (matcher: Write) — 写入后触发，匹配 Write 工具
#
# Reads the target file path from stdin JSON and runs the appropriate formatter — 从标准输入的 JSON 读取目标路径并选择格式化工具，
# in-place on the file after Claude writes it. — 在 Claude 写入后直接格式化该文件。
#
# Compatible with: macOS, Linux, Windows (Git Bash) — 兼容 macOS、Linux 和使用 Git Bash 的 Windows

# Read JSON input from stdin (Claude Code hook protocol) — 按 Claude Code 钩子协议从标准输入读取 JSON
INPUT=$(cat)

# Extract file_path using sed (compatible with all platforms) — 用兼容各平台的 sed 提取 file_path
FILE_PATH=$(echo "$INPUT" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Detect file type and format accordingly — 根据文件类型选择相应的格式化方式
case "$FILE_PATH" in
  *.js|*.jsx|*.ts|*.tsx)
    if command -v prettier &> /dev/null; then
      prettier --write "$FILE_PATH" 2>/dev/null
    fi
    ;;
  *.py)
    if command -v black &> /dev/null; then
      black "$FILE_PATH" 2>/dev/null
    fi
    ;;
  *.go)
    if command -v gofmt &> /dev/null; then
      gofmt -w "$FILE_PATH" 2>/dev/null
    fi
    ;;
  *.rs)
    if command -v rustfmt &> /dev/null; then
      rustfmt "$FILE_PATH" 2>/dev/null
    fi
    ;;
  *.java)
    if command -v google-java-format &> /dev/null; then
      google-java-format -i "$FILE_PATH" 2>/dev/null
    fi
    ;;
esac

exit 0
