---
name: parallel-search
description: 用 Parallel MCP 免登录版查公开资料、批量读公开页面。核官方信息、对比多个公开链接、读公开 PDF 链接时使用。只查公开内容，查询发往第三方，不替代内置浏览器。
---

# Parallel 公开资料搜索（窄用途试用）

来源：X 帖推荐后核官网确认，2026-12-20 经用户确认试装。官方端点 `https://mcp.parallel.ai/mcp`，免账号免 API Key。客户端与完整说明见 [Parallel MCP 连接器](~/workspace/custom-connectors/custom.parallel/CONNECTOR.md)。

## 何时用

- 核官方信息：收费、免费额度、权限规则，优先让它翻官方一手页面
- 一次对比多个公开链接，或读公开文档、PDF 链接的要点
- 内置搜索结果不够、想要带摘录和出处的一次性批量查询

## 何时不用

- 登录、验证码、表单、购买、截图确认：用内置浏览器
- 单页普通阅读：内置 `browser.open` 够用
- 基金净值等批量动态页：已有 Lightpanda 窄用途抓取
- 任何需要用户私人数据的查询

## 隐私红线

- 查询会发往 Parallel 第三方。严禁塞入用户个人信息、账号、持仓金额、凭证、验证码、私人链接和未公开文件内容。
- 查询前先脱敏：只留公开主题和关键词。拿不准算不算私人信息时，改用内置搜索。

## 用法

- 先把参数写成 JSON 文件，再调用。搜索必填 `objective` 和 `search_queries`，抓页面必填 `urls`：

```text
python3 ~/workspace/custom-connectors/custom.parallel/bin/client.py call-tool --name web_search --arguments-file <参数JSON路径>
python3 ~/workspace/custom-connectors/custom.parallel/bin/client.py call-tool --name web_fetch --arguments-file <参数JSON路径>
```

- 只启用 `web_search` 和 `web_fetch`。`web_decisions`、`web_research` 等本次不启用，客户端白名单会本地拒绝。
- 输出很大。先解析 `structuredContent.results`，只取标题、链接、日期和必要摘录，不要整包贴回对话。
- `full_content` 默认不开，整页模式无大小上限。

## 核对规矩

- 结果必须带来源链接。价格、免费额度、权限类结论回官方页复核后再下结论，摘录可能过期或截断。
- 摘录互相冲突或明显不够时，用内置浏览器打开原文核对，不要只信打分或摘要。
- 遇到限流、要求登录或工具名变化，停下报告并换内置搜索。不要注册账号、不要加 API Key、不要绑卡。

## 实测记录（2026-12-20）

- `list-tools` 约 1.3 秒，返回 6 个工具，免登录无 `web_research`。
- 英文搜索查 Parallel 官方免费规则约 2.1 秒，官方文档居前，摘录可直接用。
- 中文搜索查 QDII 限购约 1.7 秒，有近两天的中文来源。
- 抓官方页约 2.1 秒成功。PDF、20 链接批量、限流阈值未测。

## Available connectors

- [Parallel MCP（免登录试用）](~/workspace/custom-connectors/custom.parallel/CONNECTOR.md) for keyless public web search and page fetch.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.
