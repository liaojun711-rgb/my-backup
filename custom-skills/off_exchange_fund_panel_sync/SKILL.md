---
name: off-exchange-fund-panel-sync
description: 场外基金面板同步：场外基金方案变更、记录买入、同步基金台账与跟踪面板和每日复盘定时任务时使用。先读最新方案台账，核对各处参数一致与待确认份额算术，再汇报总额。
---

# Off-Exchange Fund Panel Sync

## Read the latest scheme first

- Read the fund ledger at `~/workspace/goals/goal/files/fund-250k-ledger-20261210.md` with `muse.read` before any fund conclusion, and treat the ledger as canonical when numbers disagree elsewhere.

- Search memory with `muse.memory_search` for the latest scheme decision, including decisions made in other chats, before quoting targets, guardrails or tranche amounts.

- Never quote scheme amounts from memory alone, and never describe a scheme as synced until the ledger, the saved memory entries, the review schedules and the panel plan parameters all carry the same version.

## Update every consumer in the same turn

- Update the ledger first when a scheme changes, and mark the superseded scheme void in place with its amounts labeled do not use.

- Update each affected scheduled job with `cron.view` and `cron.update`, covering the daily morning review and the afternoon recheck, and read each job back to verify the new body before the next run.

- Update the panel plan parameters and fund targets through the panel declared actions, and update the saved memory entries to the same scheme version.

- Report any consumer still pending by name, and do not say the scheme is fully synced while one remains.

## Record buys and verify the panel arithmetic

- Record each buy through the panel declared trade action, and keep same-day buys pending until the trade date NAV publishes that evening.

- Show pending buys at invested cost in market value, and exclude pending amounts from floating profit and loss, because subtracting unconfirmed cost from confirmed market value creates a fake loss and a false guardrail warning.

- Invoke the panel `getDashboard` action after recording, and check invested total, pending total, market value, floating profit and loss, and plan parameters against the ledger before reporting.

- Run `artifact.inspect` with repair authorized set to false to see the rendered panel, and compare its totals with the ledger totals.

- Treat a user screenshot that disagrees with the panel as evidence to inspect and repair, and recheck the totals before telling the user the recording is correct.

- Confirm the next day that the nightly NAV refresh has confirmed the pending shares and that the totals have normalized.

## Present the result

- State the scheme version and date used, what changed in each consumer, and the verified totals.

- Separate confirmed holdings from pending buys in every total you report, and remind the user that off-exchange buys price at the close NAV with the 15:00 cutoff.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Prefer a short screenshot check from the user over repeated panel edits when the panel and the ledger disagree, and repair from the screenshot evidence first.
