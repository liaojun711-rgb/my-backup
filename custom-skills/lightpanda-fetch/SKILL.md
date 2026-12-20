---
name: lightpanda-fetch
description: 用 Lightpanda 轻量无头浏览器批量抓取公开动态网页并转 Markdown。批量查基金净值页、公开数据页、多页并行抓取时使用。只抓公开页，不登录、不带 Cookie、不替代内置浏览器。
---

# Lightpanda 窄用途抓取

来源：lightpanda-io/browser（AGPL-3.0），2026-12-17 应用户确认保留。版本固定 1.0.9，官方发布二进制，安装脚本经审查、SHA256 校验通过。二进制在 `~/workspace/tools/lightpanda/bin/lightpanda`，不在 PATH，未注册 MCP，未装官方 agent-skill（其路由要求替代内置抓取，与本机规矩冲突，故自写窄包装）。

## 何时用

- 一次抓多个公开动态页（典型：天天基金多只基金净值页并行抓，实测 4 页约 5.2 秒）
- 公开页需要执行 JS 后才有数据、且只要文本/Markdown 时
- 定时脚本里反复抓同一批公开页

## 何时不用（用内置浏览器/连接器）

- 登录、验证码、表单提交、购物下单、截图确认
- 需要真实渲染、Canvas/WebGL、像素级检查的页面
- 单页普通阅读（内置 `browser.open` 够用且更稳）
- 任何带账号状态、Cookie、私人数据的页面

## 用法

```bash
python3 ~/workspace/custom-skills/lightpanda-fetch/scripts/lp_fetch.py <url> [<url> ...]
```

- 单个 URL：Markdown 直接输出
- 多个 URL（≤20）：输出 JSON，含每页 `url / http_status / error / content`
- 可选：`--wait-ms`（默认 5000）、`--wait-until networkidle|settled|load`、`--strip clutter`、`--max-bytes`

## 固定规矩（包装脚本已强制）

- 遥测关闭：`LIGHTPANDA_DISABLE_TELEMETRY=true`；core dump 关闭
- `--obey-robots` 始终开启
- 只允许 http/https 公开地址；localhost、私网 IP、`.local/.internal` 直接拒绝
- 不传 Cookie、不登录、不启用 agent 模式（需模型 Key，没必要）
- 不用 `--block-private-networks`：本机环境下它会让所有抓取 CouldntConnect（2026-12-17 实测）

## 已知坑（2026-12-17 实测）

- 默认等待可能停在 Loading 或返回空白（如 weather.com.cn）；内容不对先试 `--wait-until networkidle` 并加大 `--wait-ms`
- `--strip clutter` 可能误删关键表格（天气温度表被删过）；抓数据页默认不 strip，拿到后自己筛
- 真实站点有轮询请求时会等满 `--wait-ms`，单页不一定比内置浏览器快；优势在多页并行
- 页面 JS 报错不等于失败，天天基金页有 JS 错误但净值数据完整；以目标字段是否抓到为准，并与已知值交叉核对
- 抓到的数字用于基金决策前，仍按原有纪律核对日期与来源，不因抓得快就跳过复核

## 维护

- 升级：重跑 `~/workspace/tools/lightpanda/install.sh <新版本>`（先审脚本有无变化），装后重测基金四页批量抓取
- 卸载：删 `~/workspace/tools/lightpanda/` 与本技能目录，并移除 AGENTS.md 路由行
- 试装记录：`~/workspace/tools/lightpanda/TRIAL-NOTES.md`
