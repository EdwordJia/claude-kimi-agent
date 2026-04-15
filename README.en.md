# Claude Kimi Agent

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-blueviolet)](https://claude.com/claude-code)
[![Kimi CLI](https://img.shields.io/badge/Kimi_CLI-Required-orange)](https://github.com/anthropics/kimi-cli)

> Give Claude Code a Kimi AI Executive Secretary — Dual-AI collaboration: "Claude decides, Kimi executes"

[中文文档](README.md)

## Introduction

Claude Kimi Agent integrates Moonshot AI's [Kimi](https://kimi.moonshot.cn/) as a sub-agent for Claude Code, enabling dual-AI collaboration:

- Claude as the **Decision Layer**: task decomposition, architecture design, quality control
- Kimi as the **Execution Layer**: code writing, file processing, data analysis

```
User Request → Claude (Plan/Decide) → Kimi (Execute/Implement) → Result → Claude (Verify/Deliver)
```

## Features

| Component | Description | Path |
|-----------|-------------|------|
| `/kimi` Skill | Invoke Kimi directly via `/kimi <task>` in Claude Code | `skills/kimi/SKILL.md` |
| `kimi-secretary` Sub-Agent | Claude auto-delegates execution tasks to Kimi | `agents/kimi-secretary.md` |
| Delegation Strategy | Configure Claude's task routing rules | `claude-md-snippet.md` |

### Kimi Secretary Capabilities

- **Code Development** — Python / JavaScript / TypeScript / Shell, refactoring, bug fixes
- **File Processing** — Word / PDF / Excel / CSV read/write, batch operations, format conversion
- **Document Formatting** — Academic paper formatting, python-docx automation, LaTeX conversion
- **Data Analysis** — Data cleaning, statistical analysis, chart generation
- **Automation** — Shell scripts, environment setup, package management, Git operations
- **Information Gathering** — Web search, literature analysis, information summarization

## Prerequisites

| Dependency | Description |
|-----------|-------------|
| [Claude Code](https://claude.com/claude-code) | Anthropic's official CLI |
| [kimi-cli](https://pypi.org/project/kimi-cli/) | Moonshot AI's Kimi CLI tool |
| Kimi Account | Must complete `kimi login` authentication |

## Quick Start

### Option 1: One-Click Install

```bash
git clone https://github.com/YOUR_USERNAME/claude-kimi-agent.git
cd claude-kimi-agent
bash install.sh
```

### Option 2: Manual Install

```bash
# 1. Install kimi-cli
pip install kimi-cli

# 2. Login to Kimi
kimi login

# 3. Copy skill file
mkdir -p ~/.claude/skills/kimi
cp skills/kimi/SKILL.md ~/.claude/skills/kimi/SKILL.md

# 4. Copy sub-agent file
mkdir -p ~/.claude/agents
cp agents/kimi-secretary.md ~/.claude/agents/kimi-secretary.md

# 5. Append delegation strategy to CLAUDE.md
cat claude-md-snippet.md >> ~/.claude/CLAUDE.md
```

### Configure Delegation Strategy

Add the contents of `claude-md-snippet.md` to your `~/.claude/CLAUDE.md` (global) or project-level `CLAUDE.md`.

This tells Claude which tasks should be automatically delegated to Kimi.

## Usage

### 1. Direct Invocation (/kimi Skill)

In Claude Code, type:

```
/kimi Write a Python script to batch convert PNG to WebP
```

```
/kimi Analyze data.csv and generate statistical charts
```

### 2. Auto-Delegation (After Configuring Strategy)

With the delegation strategy configured, Claude automatically identifies execution tasks and delegates to Kimi:

```
You: Refactor src/utils.py and extract common methods to src/helpers.py
Claude: (Analyze) → (Auto-delegate to Kimi) → (Verify result) → Deliver to you
```

## Windows Notes

On Windows, you **must** set the encoding environment variable when calling Kimi CLI, otherwise Chinese characters will be garbled:

```bash
PYTHONIOENCODING=utf-8 kimi --quiet -p "your task" -w "working directory"
```

The install script and skill files have this built-in, so manual handling is usually unnecessary.

## Project Structure

```
claude-kimi-agent/
├── README.md              # Chinese documentation
├── README.en.md           # English documentation
├── skills/
│   └── kimi/
│       └── SKILL.md       # /kimi skill definition
├── agents/
│   └── kimi-secretary.md  # Kimi secretary sub-agent
├── claude-md-snippet.md   # CLAUDE.md delegation strategy snippet
├── install.sh             # One-click install script
└── LICENSE                # MIT License
```

## How It Works

```
┌─────────────────────────────────────────────┐
│                   User                       │
│             (Makes a request)                │
└──────────────────┬──────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────┐
│          Claude Code (Main Agent)            │
│                                             │
│  - Understand user intent                    │
│  - Task decomposition & planning             │
│  - Architecture & technical decisions        │
│  - Quality review & verification             │
└──────────────────┬──────────────────────────┘
                   │ Delegate execution tasks
                   ▼
┌─────────────────────────────────────────────┐
│         Kimi CLI (Executive Secretary)       │
│                                             │
│  - Code writing & refactoring                │
│  - File I/O & batch processing               │
│  - Data analysis & format conversion         │
│  - Document generation & formatting          │
└──────────────────┬──────────────────────────┘
                   │ Return execution results
                   ▼
┌─────────────────────────────────────────────┐
│        Claude Code (Verify & Deliver)        │
│                                             │
│  - Check execution results                   │
│  - Re-delegate if needed                     │
│  - Deliver final results to user             │
└─────────────────────────────────────────────┘
```

## Contributing

Issues and Pull Requests are welcome.

1. Fork this repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the [MIT License](LICENSE).

---

If you find this project helpful, please give it a Star!
