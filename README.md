# Claude Kimi Agent

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-blueviolet)](https://claude.com/claude-code)
[![Kimi CLI](https://img.shields.io/badge/Kimi_CLI-Required-orange)](https://github.com/anthropics/kimi-cli)

> 让 Claude Code 拥有 Kimi AI 执行秘书 — "Claude 决策 + Kimi 执行"的双 AI 协作模式

## 简介

Claude Kimi Agent 将 Moonshot AI 的 [Kimi](https://kimi.moonshot.cn/) 集成为 Claude Code 的子 Agent，实现双 AI 协作：

- Claude 作为**决策层**：负责任务拆解、架构设计、质量把控
- Kimi 作为**执行层**：负责代码编写、文件处理、数据分析等具体执行

```
用户需求 → Claude (决策/规划) → Kimi (执行/实现) → 结果返回 → Claude (验证/交付)
```

## 功能特性

| 组件 | 说明 | 路径 |
|------|------|------|
| `/kimi` 技能 | 在 Claude Code 中通过 `/kimi <任务>` 直接调用 Kimi | `skills/kimi/SKILL.md` |
| `kimi-secretary` 子Agent | Claude 自动将执行类任务委派给 Kimi | `agents/kimi-secretary.md` |
| 委派策略 | 配置 Claude 的任务分发规则 | `claude-md-snippet.md` |

### Kimi 执行秘书能力一览

- **代码开发** — Python / JavaScript / TypeScript / Shell 多语言编写、重构、Bug 修复
- **文件处理** — Word / PDF / Excel / CSV 读写、批量操作、格式转换
- **文档排版** — 学术论文格式适配、python-docx 自动化、LaTeX 转换
- **数据分析** — 数据清洗、统计分析、可视化图表生成
- **自动化** — Shell 脚本、环境配置、包管理、Git 操作
- **信息收集** — Web 搜索、文献分析、信息汇总

## 前置要求

| 依赖 | 说明 |
|------|------|
| [Claude Code](https://claude.com/claude-code) | Anthropic 官方 CLI |
| [kimi-cli](https://pypi.org/project/kimi-cli/) | Moonshot AI 的 Kimi 命令行工具 |
| Kimi 账号 | 需完成 `kimi login` 认证 |

## 快速安装

### 方式一：一键安装

```bash
git clone https://github.com/YOUR_USERNAME/claude-kimi-agent.git
cd claude-kimi-agent
bash install.sh
```

### 方式二：手动安装

```bash
# 1. 安装 kimi-cli
pip install kimi-cli

# 2. 登录 Kimi
kimi login

# 3. 复制技能文件
mkdir -p ~/.claude/skills/kimi
cp skills/kimi/SKILL.md ~/.claude/skills/kimi/SKILL.md

# 4. 复制子Agent文件
mkdir -p ~/.claude/agents
cp agents/kimi-secretary.md ~/.claude/agents/kimi-secretary.md

# 5. 将 claude-md-snippet.md 内容追加到 CLAUDE.md
cat claude-md-snippet.md >> ~/.claude/CLAUDE.md
```

### 配置委派策略

将 `claude-md-snippet.md` 的内容添加到你的 `~/.claude/CLAUDE.md`（全局）或项目根目录的 `CLAUDE.md` 中。

这会告诉 Claude 哪些任务应该自动委派给 Kimi 执行。

## 使用方式

### 1. 直接调用（/kimi 技能）

在 Claude Code 中输入：

```
/kimi 帮我写一个 Python 脚本，批量将 PNG 转为 WebP
```

```
/kimi 分析 data.csv 并生成统计图表
```

### 2. 自动委派（配置委派策略后）

配置委派策略后，Claude 会自动识别执行类任务并委派给 Kimi：

```
你: 帮我重构 src/utils.py，提取公共方法到 src/helpers.py
Claude: (分析任务) → (自动委派给 Kimi 执行) → (验证结果) → 返回给你
```

## Windows 注意事项

在 Windows 环境下，调用 Kimi CLI 时**必须**设置编码环境变量，否则中文会乱码：

```bash
PYTHONIOENCODING=utf-8 kimi --quiet -p "你的任务" -w "工作目录"
```

安装脚本和技能文件已内置此配置，通常无需手动处理。

## 项目结构

```
claude-kimi-agent/
├── README.md              # 中文文档
├── README.en.md           # English documentation
├── skills/
│   └── kimi/
│       └── SKILL.md       # /kimi 技能定义
├── agents/
│   └── kimi-secretary.md  # Kimi 执行秘书子Agent
├── claude-md-snippet.md   # CLAUDE.md 委派策略片段
├── install.sh             # 一键安装脚本
└── LICENSE                # MIT License
```

## 工作原理

```
┌─────────────────────────────────────────────┐
│                  用户                        │
│              (提出需求)                      │
└──────────────────┬──────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────┐
│           Claude Code (主Agent)              │
│                                             │
│  - 理解用户意图                              │
│  - 任务拆解与规划                            │
│  - 架构设计与技术决策                        │
│  - 质量审查与验证                            │
└──────────────────┬──────────────────────────┘
                   │ 委派执行任务
                   ▼
┌─────────────────────────────────────────────┐
│           Kimi CLI (执行秘书)                │
│                                             │
│  - 代码编写与重构                            │
│  - 文件读写与批量处理                        │
│  - 数据分析与格式转换                        │
│  - 文档生成与排版                            │
└──────────────────┬──────────────────────────┘
                   │ 返回执行结果
                   ▼
┌─────────────────────────────────────────────┐
│           Claude Code (验证交付)              │
│                                             │
│  - 检查执行结果                              │
│  - 必要时调整并重新委派                      │
│  - 向用户交付最终结果                        │
└─────────────────────────────────────────────┘
```

## 贡献

欢迎提交 Issue 和 Pull Request。

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

## 许可证

本项目基于 [MIT License](LICENSE) 开源。

---

如果这个项目对你有帮助，欢迎给个 Star!
