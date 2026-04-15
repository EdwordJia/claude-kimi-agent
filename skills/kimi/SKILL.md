---
name: kimi
description: 调用 Kimi Code CLI (Moonshot AI) 作为子代理执行开发任务。支持代码生成、分析、重构等。使用 /kimi <prompt> 将任务委派给 Kimi AI Agent。
---

# Kimi Code CLI 集成

通过 Kimi Code CLI 调用 Moonshot AI 的 Kimi 模型执行开发任务。

## 使用方法

- `/kimi <任务描述>` — 将任务委派给 Kimi 处理
- `/kimi` — 无参数时，提示用户输入任务

## 参数说明

用户在 `/kimi` 后面输入的所有文本作为 prompt 传递给 Kimi。

## 执行步骤

1. 获取用户的 prompt（从 `/kimi` 后的参数中提取）
2. 如果没有提供 prompt，询问用户要让 Kimi 做什么
3. 确定工作目录（使用当前工作目录）
4. 使用 `kimi --quiet` 模式调用 Kimi CLI，只获取最终回复
5. 将 Kimi 的回复展示给用户

## 运行命令

```bash
# 基本调用（quiet 模式，只输出最终回复）
# 必须设置 PYTHONIOENCODING=utf-8 解决 Windows 中文乱码
PYTHONIOENCODING=utf-8 kimi --quiet -p "用户的prompt" -w "工作目录"

# 如果需要完整输出（包含思考过程）
PYTHONIOENCODING=utf-8 kimi --print -p "用户的prompt" -w "工作目录"

# 指定模型
PYTHONIOENCODING=utf-8 kimi --quiet -m "kimi-k2" -p "用户的prompt" -w "工作目录"
```

## 编码注意事项（Windows 必须）

在 Windows 上调用 kimi 时，必须在命令前加 `PYTHONIOENCODING=utf-8`，否则中文输出会乱码。

## 重要说明

- Kimi CLI 需要先登录：用户需在终端执行 `kimi login` 完成认证
- `--quiet` 模式 = `--print --output-format text --final-message-only`，只输出最终结果
- `--print` 模式自动启用 `--yolo`（自动批准所有操作）
- 使用 `-w` 参数传递当前工作目录，让 Kimi 能访问项目文件
- 超时建议设置为 300 秒（5分钟），复杂任务可能需要更长时间
- 如果 Kimi 返回认证错误，提示用户运行 `! kimi login` 登录

## 依赖

- kimi-cli（已通过 pip install kimi-cli 安装）
- 需要 Kimi 账号并完成登录
