---
name: find-skills
description: 帮用户发现和安装 agent skills。用户问「怎么做 X」「找个 skill 做 X」「有没有 skill 能…」，或任务需要现有技能库没有的新能力时使用。先去 skills.sh 搜索合适的 Skill，核实质量，呈现给用户确认后，再安装配置。
---

# Find Skills（找技能）

来源：vercel-labs/skills 仓库的 find-skills（https://github.com/vercel-labs/skills/tree/main/skills/find-skills），2026-12-10 应用户要求安装，并按 Muse 环境适配（安装位置、确认流程、代码审查）。

## 何时使用

- 用户问「怎么做 X」，而 X 是可能已有现成 skill 的常见任务
- 用户说「找个 skill 做 X」「有没有 skill 能…」
- 用户问「你能做 X 吗」，而 X 是专门能力
- 用户想扩展能力、找工具/模板/工作流
- 任务卡住且现有技能库（系统 skill + ~/workspace/custom-skills/）没有合适方法时（与 active-learning 配合：先查记忆和方法库，再走这里）

## Skills CLI

`npx skills` 是开放 agent skills 生态的包管理器（本机有 node/npx 可用）：

- `npx skills find [query] [--owner <owner>]` — 按关键词搜索，可限定 GitHub 作者
- `npx skills add <package>` — 从 GitHub 等来源安装
- `npx skills update` — 更新已装 skills
- 浏览：https://skills.sh/（排行榜按安装量排序）

## 流程

### 1. 理解需求
领域（如 React、测试、设计、部署）、具体任务、是否常见到大概率有现成 skill。

### 2. 先查排行榜
跑 CLI 搜索前，先看 skills.sh 排行榜，找该领域已被大量验证的 skill。例如 vercel-labs/agent-skills（React/Next.js/Web 设计）、anthropics/skills（前端设计、文档处理）。

### 3. 搜索
排行榜没有覆盖时运行 `npx skills find [query]`，关键词要具体（如 "react testing" 而非 "testing"），可换同义词多试（deploy/deployment/ci-cd）。

### 4. 核实质量（不要只看搜索结果就推荐）
1. 安装量：优先 1K+；低于 100 要谨慎
2. 来源信誉：官方来源（vercel-labs、anthropics、microsoft）优先于不知名作者
3. GitHub stars：来源仓库 <100 stars 的要怀疑

### 5. 呈现选项，等用户确认
把候选 skill 的名称、用途、安装量、来源、skills.sh 链接呈现给用户。**未经用户确认不安装**（用户 2026-12-10 定下的规矩）。

### 6. 安装配置（确认后）
1. 先审代码：skill 目录里若有脚本，逐个看它会访问什么数据、执行什么命令；来路不明、要求凭证、绕过安全机制的，不装并说明原因
2. 安装位置：`~/workspace/custom-skills/<skill-name>/`（不用 `npx skills add -g` 全局装，那是给其他 agent 工具的路径）；`npx skills add` 可用于下载，再把文件放进 custom-skills 并按 Muse 环境适配
3. 装完在 AGENTS.md 路由表加一行触发词，并在 MEMORY.md 记一笔来源与日期
4. 验证能正常读取/触发，再向用户汇报

## 常见类别与搜索词

| 类别 | 示例查询 |
|---|---|
| Web 开发 | react, nextjs, typescript, css, tailwind |
| 测试 | testing, jest, playwright, e2e |
| DevOps | deploy, docker, kubernetes, ci-cd |
| 文档 | docs, readme, changelog, api-docs |
| 代码质量 | review, lint, refactor, best-practices |
| 设计 | ui, ux, design-system, accessibility |
| 效率 | workflow, automation, git |

热门来源：vercel-labs/agent-skills、ComposioHQ/awesome-claude-skills。

## 找不到时

如实告诉用户没找到合适的，用现有能力直接帮他做；若是高频任务，可提议自写一个 skill 放进 custom-skills。
