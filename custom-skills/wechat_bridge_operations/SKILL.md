---
name: wechat-bridge-operations
description: 微信桥运维：微信桥、微信回复停了、桥更新、扫码登录、主动推送或图片接收失败时使用。先查桥健康状态与日志再判断，切换通道前提醒回复会暂停，凭证不外露。
---

# WeChat Bridge Operations

## Know which bridge is live

- Treat the gfydfhcf wechat-ilink-muse-bridge at `~/workspace/wechat-ilink-muse-bridge` as the live bridge since the switch on 2026-12-13.

- Keep the data dir at `~/wechat-ilink-data` and the hook wrapper at `~/hooks/scripts/wechat-inbox-watch.sh`, which sets `ILINK_DATA_DIR`, `ILINK_CLIENT` and the vendor `PYTHONPATH` before running the repo example hook.

- Treat the reply path as confirmed on 2026-12-14 after user messages in WeChat were received and answered and the morning briefing push succeeded through the new bridge, and as confirmed again on 2026-12-19 after the 2026-12-18 update to Release 1.3.3, when a fresh WeChat round trip succeeded. Treat image receiving as still unreliable until a new image download succeeds end to end.

- Treat the older `muse-wechat-bot` skill and its single file `bridge.py` under `~/wechat-bot` as rollback reference only while the new bridge is live.

- Do not deploy the old bridge steps, old paths or old `send-stdin` command from that older skill unless the user explicitly asks to roll back.

- Read the repo `AGENTS.md` and the hook README in `examples/muse-hook` before changing hook behavior, because the poll and commit contract lives there.

## Check health before you explain anything

- Run `ILINK_DATA_DIR=~/wechat-ilink-data python3 ~/workspace/wechat-ilink-muse-bridge/ilink.py health` and read the auth, queue, owner and verdict lines before telling the user the bridge is up or down.

- Run `ILINK_DATA_DIR=~/wechat-ilink-data python3 ~/workspace/wechat-ilink-muse-bridge/ilink.py watchdog` to check hook heartbeat freshness.

- Treat a network probe warning in `health` as a warning only when auth shows logged in, the owner list is readable and the queue is readable.

- Never print session, owner or token file contents while diagnosing, and keep those files at their existing permissions.

## Log in and bind an owner

- Run `python3 ~/workspace/wechat-ilink-muse-bridge/ilink.py preflight` before a fresh login to confirm Python, cryptography, network and writable dirs.

- Detach long QR waits from the foreground command and send their output to a log file under `/tmp`, because foreground long polls time out and lose their output.

- Generate the QR with `qrcode`, poll it with `status`, and send the saved PNG image to the user with a short expiry warning.

- Regenerate the QR at once when the user reports expiry, and confirm the login wait process is still running before sending a replacement image.

- Run `login` to save the token after the user confirms the scan in WeChat.

- Open the binding window with `bind` only after login succeeds, then ask the user to send any one message to the bot in WeChat.

- Stop the old bridge before binding finishes only when two bridges would otherwise poll the same account, and warn the user first that replies pause until the new hook is installed.

- Install and enable the new hook before you declare the switch done, because binding success alone leaves messages unanswered.

- Verify end to end by sending a test proactive message, then asking the user to reply in WeChat and confirming that reply arrives and gets answered.

- Do not claim the bridge works until that user reply has been received and answered.

## Switch bridges without losing the reply path

- Review the new bridge code for network destinations, credential storage and owner filtering before running it, and state the result in plain words.

- Ask for explicit consent before running code that triggers an execution risk intercept, and stop if the user declines.

- Give one honest recommendation, then execute on explicit consent without re-litigating the choice.

- Back up the old hook definition and scripts before replacing them, and keep the old bridge files on disk for rollback.

- Migrate every consumer of the old bridge in the same switch, including scheduled job bodies that push to WeChat, the inbox hook, and any push helper scripts.

- Use the main agent to update scheduled job bodies when a delegated worker lacks that permission, and verify the updated body before the next scheduled run.

## Update the live bridge

- Check for a newer release and read the repo update notes before telling the user an update is or is not installing, and ask before updating when they only asked whether one is running.

- Back up the current commit, any uncommitted local patch, the watch script, and the hook wrapper before pulling, and note every local adaptation such as keeping poll stderr in a log file.

- Review the update diff the same way as a bridge switch, with added attention to credential file permissions and atomic writes and owner filtering that fails closed, and state the result in plain words before running the new code.

- Compare single files against the remote before assuming the whole tree is old, because one file may already match the new release while the rest still needs the pull.

- Pull fast forward only, keep untracked vendor files and the hook wrapper environment intact, and never rescan or rebind for a routine update.

- Name the exact checks waiting when an execution risk intercept pauses verification, so the consent the switch section requires covers running the new code for those checks.

- Reapply each local adaptation after the pull or say plainly that it was dropped, then run `health` and `watchdog` and report login, owner allowlist, and heartbeat from those outputs rather than from the pull result.

- Treat a healthy report after an update as incomplete until a fresh WeChat round trip succeeds, and say that part is still unconfirmed when it has not happened yet.

## Send replies and proactive pushes

- Reply through the hook contract in the repo example, using the batch idempotency key so a retry never delivers twice.

- Send proactive pushes through `ilink.py proactive` or `python3 ~/wechat-ilink-data/push-stdin.py` with stdin JSON shaped as `{"text": "..."}`, and respect the roughly 24 hour window since the user last messaged the bot.

- Fall back to the main chat when a proactive push fails, and do not retry in a loop.

- Keep WeChat replies free of internal mechanism words such as hook, queue, poll or claim.

## Recover from common failures

- Treat a user report that the bot seems disconnected during a switch as a likely missing reply path first, so check `health` and `watchdog` and the hook state before asking for a rescan.

- Treat a successful bind with no answers as a hook install gap, so install the hook and send a test message before asking the user to rescan.

- Treat image download failures on the new bridge as a vendor path or cryptography problem first, so confirm the wrapper exports the repo `vendor` directory on `PYTHONPATH` and that `cryptography` imports under the hook Python.

- Reproduce an image download failure manually with stderr kept, because the watch script discards stderr and leaves the cause hidden.

- Ask the user for a text description when an image still does not arrive, and say plainly that the image was not received rather than guessing its contents.

- Treat outbound voice as unreliable on this channel, so prefer text or media files for anything the user must hear or see.

- Roll back with `ilink.py rollback` only after checking `health`, and tell the user before any rollback that changes the reply path.

## Keep continuity across chats

- Search saved memory and the other chat history before you tell the user a conversation did not happen, because WeChat and the main chat share one memory but their transcripts do not sync in real time.

- Read the WeChat chat record through `chat.read_messages` or the bridge data files when the user references a WeChat discussion you cannot find in this chat, and quote the recovered line back with its time.

- Own a sync miss plainly, record the recovered fact into shared memory in the same turn, and tell the user it is now remembered on both sides instead of asking the user to repeat it.

- Create and verify any reminder or scheduled job a WeChat side worker could not create itself, checking for an existing duplicate first, and confirm to the user only after the job exists with its first run time.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [gfydfhcf/wechat-ilink-muse-bridge](https://github.com/gfydfhcf/wechat-ilink-muse-bridge) for the live bridge code and its hook contract. Carry the repo version and any update notes into `browser.browse` when reviewing an update, and verify the commit before running new code.

- [Tencent openclaw-weixin](https://github.com/Tencent/openclaw-weixin) for the official iLink protocol documentation. Carry the specific protocol question into `browser.browse` and verify error codes there before changing bridge code.

## Alternatives for better results

- Prefer the repo hook over a separate daemon when both would poll the same account, because the repo locks shared between the hook and the daemon stop the second driver quietly.

- Prefer a short text follow-up over repeated QR regeneration when the user cannot scan quickly, and agree a scan window before generating the next QR.

- Prefer `smoke-test --no-send` for a read only chain check, and use a real test send only with the user present to confirm receipt.

## References

- `~/workspace/wechat-ilink-muse-bridge/AGENTS.md` for the repo rules on polling, commits and updates. Open it with `muse.read` before changing hook behavior or updating the bridge.

- `~/workspace/wechat-ilink-muse-bridge/examples/muse-hook/README.md` for the hook contract, locks and wake payloads. Open it with `muse.read` before editing the watch script or its prompt.
