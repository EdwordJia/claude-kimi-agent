#!/bin/bash
# Claude Code Kimi Agent 一键安装脚本
# https://github.com/YOUR_USERNAME/claude-kimi-agent

set -e

CLAUDE_DIR="${HOME}/.claude"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================"
echo "  Claude Kimi Agent Installer"
echo "========================================"
echo ""

# 检查 kimi-cli
if ! command -v kimi &> /dev/null; then
    echo "[!] 未检测到 kimi-cli，正在安装..."
    pip install kimi-cli
    if [ $? -eq 0 ]; then
        echo "[OK] kimi-cli 安装成功"
    else
        echo "[FAIL] kimi-cli 安装失败，请手动运行: pip install kimi-cli"
        exit 1
    fi
else
    echo "[OK] kimi-cli 已安装"
fi

# 复制技能文件
mkdir -p "${CLAUDE_DIR}/skills/kimi"
cp "${SCRIPT_DIR}/skills/kimi/SKILL.md" "${CLAUDE_DIR}/skills/kimi/SKILL.md"
echo "[OK] 已安装 /kimi 技能 -> ${CLAUDE_DIR}/skills/kimi/SKILL.md"

# 复制子Agent文件
mkdir -p "${CLAUDE_DIR}/agents"
cp "${SCRIPT_DIR}/agents/kimi-secretary.md" "${CLAUDE_DIR}/agents/kimi-secretary.md"
echo "[OK] 已安装 kimi-secretary 子Agent -> ${CLAUDE_DIR}/agents/kimi-secretary.md"

echo ""
echo "========================================"
echo "  安装完成"
echo "========================================"
echo ""
echo "后续步骤："
echo "  1. 将 claude-md-snippet.md 的内容添加到你的 ~/.claude/CLAUDE.md"
echo "  2. 首次使用前运行: kimi login"
echo "  3. 重启 Claude Code 即可使用"
echo ""
echo "使用方式："
echo "  - 在 Claude Code 中输入 /kimi <任务> 直接调用"
echo "  - 配置委派策略后，Claude 会自动将执行任务委派给 Kimi"
echo ""
