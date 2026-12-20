---
name: safe-third-party-skill-install
description: 第三方技能安全安装：安装或更新外部技能、插件、仓库脚本前审查时使用。先审代码与外联、付费密钥、Cookie、hook 等风险，固定版本、写安全配置，经用户确认后才装。
---

# Safe Third Party Skill Install

## Review before downloading for use

- Read the repository readme, the skill file itself and its configuration guide before installing, and note which parts are documentation only and which parts are scripts the agent will run.

- Check stars, release date and maintenance pace as a weak trust signal only, and say plainly when scripts have not been audited line by line.

- List every paid key, browser cookie, login session, hook, scheduled watch, publish step and outbound destination the full version wants, and match each one against the boundaries the user set.

- Check whether the tool inherits model or search keys already present in the shell environment, because an automatic mode can spend on a key nobody meant to give it.

- Present one recommended restricted form with its limits, such as weak coverage for the language or sources the user cares about, and install only after the user confirms that form.

## Pin and restrict before the first run

- Pin the exact release or commit the user approved, copy only the skill subdirectory when the repository holds more than the skill, and review the diff before any later update instead of tracking latest automatically.

- Write the safe configuration before the trial run, not after it, covering no paid keys, no browser cookies, excluded paid or login based sources, and no hook, watchlist or publishing.

- Disable automatic downloading of native cores, command line tools and other components in configuration before the first run, because a first run wizard or engine check can install them by default even when the install plan forbade it.

- Verify the disabling setting took effect from the tool status or engine mode output before the trial run, and treat an unverified setting as still able to auto install.

- Stop at an execution risk intercept and ask for explicit consent naming what will be reviewed, copied and trial run, and delete the temporary download if the user declines.

## Trial run and report

- Trial run one harmless topic or task on free sources only, and report which sources returned results, which were blocked by the source site, and that no paid key or login state was used.

- Report at once if the tool installed or updated anything on its own despite the boundary, name what it installed and its version, then close that path and verify the closure before calling the install finished.

- Explain in plain words why automatic installation stays off, as an upstream compromise could otherwise install a bad component quietly, and note that updates will be reviewed first and normal use is unaffected.

- Record the pinned version, the safe configuration location and the disabled paths where the next session will find them, without recording any key or cookie value.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Check the skills already installed before adding a forwarded one, because a duplicate adds review and update load without new capability.

- Judge the installed skill by its trial result on the kind of task the user actually gives it rather than its star count or the post that recommended it.
