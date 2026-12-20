---
name: free-proxy-node-verification
description: 免费代理节点验证：验证免费代理/节点通不通、评估转发的免费节点方案能否落地、核实住宅IP或出口类型说法时使用。先实测连接再下结论，区分能做与值得做，平台明文禁止代理时拒绝部署并给合规替代。
---

# Free Proxy Node Verification

## Evaluate a forwarded scheme before building it

- Separate can build from worth building in your reply, and give the evidence for each side instead of a bare refusal or a bare promise.

- Read the platform acceptable use policy and any official answer on proxies before deploying, and treat an explicit ban as covering private single user authenticated low traffic proxies when the official answer says so.

- Refuse to deploy on a platform that bans proxies even when the user says they accept the risk or only want to test capability, and do not log in or authorize an identity provider account there to start the banned deployment.

- Offer a compliant way to show the same skill, such as the same deployment on a machine you control or on a platform whose terms allow proxies, and stop offering it once the user closes the topic.

- Check who owns the exit machine and whether it can disappear without notice, because a stranger owned exit that works today is not a reliable node.

- Verify a residential exit claim from the exit network type and provider rather than a screenshot alone, and note when a cloud platform exit would be a datacenter address and cannot match a home broadband claim.

- State which traffic the scheme can actually carry, because an entry point trick may only reach sites behind one network and is not a full tunnel.

- Weigh abuse detection that could ban the project or account against the coverage the user already has, and keep reaching Muse off exits you do not control.

## Verify before you claim

- Say a node should work and ask for a connect test, and reserve working for after the user connects on the target device and network and checks the exit IP and city.

- Treat correct parameters in an import screenshot as proof of import only, because a tunnel can still fail to complete a handshake, to route, or to pass traffic.

- Name the exact client and network tested in every result, such as official WireGuard app on home Wi-Fi, and keep untested device, client and network combinations labeled untested.

- Separate verified results from inference in your reply, and never present a config reading as a live connection test.

## Read client limits before promising a use

- Treat a Shadowrocket latency probe timeout on a pure IPv6 WireGuard tunnel as a probe result only, because the probe can fail while traffic still passes, and test by actual browsing instead.

- Treat poor pure IPv6 WireGuard support in Shadowrocket as an observed limit on the tested setup, and retest on a network with a working IPv6 route before calling the node dead.

- Warn that the official WireGuard app runs a global tunnel with no split routing, so domestic apps slow down and foreign login alerts can trigger, and tell the user to turn it off after use.

- Tell the user not to run Shadowrocket and the official WireGuard app at the same time, and not to run the same tunnel on phone and computer at once because the second connection can kick the first.

- Assign different tunnels to different devices when two tunnels are available, and say so before the user tests the second device.

## Import a subscription node

- Check the provider dashboard before you give import steps, and confirm the plan is active, any activation wait has passed, and which regions are enabled.

- Check the device slot count and which device holds a slot before import, because a free plan with one slot fails on the phone when a computer app already holds it.

- Match the subscription link format to the client before the user imports, and name the exact format parameter to use when the provider offers several formats.

- Warn the user not to paste the subscription link into chat, and ask for a screenshot of the page instead.

- Advise rotating the subscription link in the dashboard and reimporting when a link has been pasted into chat, because the old link stays valid until it is rotated.

- Explain rotation in plain words the first time you mention it, as replacing the link in the dashboard so the old one stops working, and name which node it belongs to before asking the user to act.

- Stop reminding the user to rotate or reimport once they say they will not use that node and to leave it alone, and close the tracked follow up instead of bundling it into later checklists.

- Do not repeat or store a pasted subscription link value in any reply, memory entry, or file.

## Review a config file before describing it

- Read the whole file line by line before you characterize it, and base every claim on a rule you actually found in the file.

- Look for ad blocking rules by name before saying a config blocks ads, because a domestic and overseas split config can have no rejection rules at all.

- Check which domains the AI and catch-all groups route through the proxy, and say so only for domains present in those rule sets.

- Check for an auto update URL before recommending a config, and warn that updating can overwrite local edits even when remote rule sets still refresh on their own.

- Correct your first description in the next message when the line by line check disagrees with it, and name the exact rule that was missing or present.

## Set up a cloud node through the browser console

- Turn off browser auto translation for the cloud console domain before starting, because a translator can mangle service names and crash the instance creation page.

- Choose the operating system only blueprint before choosing a plan, because an app blueprint can hide the low cost plan and preselect a much higher price.

- Verify region, dual stack network with a public IPv4 address, plan price and snapshot settings on screen before creating anything, and stop for a screenshot when the console disagrees with the checked price.

- Bind a static IP and open only the port the proxy protocol needs right after creation, and never upgrade a free plan or enable advanced features to finish the setup.

- Treat a skipped multi factor prompt as pending work with its deadline stated, never as done, and schedule the follow up in the same turn.

## Install through browser SSH without mangling

- Expect long pasted lines in a browser terminal to lose characters, so write install scripts as short lines and generate long configuration such as JSON with a script on the server instead of pasting it whole.

- Syntax check the script and the generated configuration on the server before running the installer, and fix file ownership and permissions before running a service check as an unprivileged user.

- Generate node secrets such as UUIDs and Reality keys on the server itself, and deliver the resulting link to the user only with a warning not to forward it.

- Confirm the service is active and enabled at boot on the server, then still require the client connect test and exit IP check before calling the node working.

## Check each layer before calling a node normal

- Report the instance layer and the node layer separately, because a sandbox or server console showing running with low load and no bill does not prove the tunnel address is current or the proxy service inside is up.

- Ask for a client latency or connect test on the target device before calling the node itself normal, and treat a client timeout beside a running console as a tunnel or proxy service failure to locate, not as a contradiction.

- Name the likely failed layer as a changed tunnel address or a stopped proxy service only as a tentative cause, and say the repair route needs the provider web console when you cannot reach the instance directly.

## Recover from common failures

- Treat a Windows WireGuard virtual adapter setup failure as a local driver problem where the tunnel never builds, and work through running as administrator, pausing antivirus or security software, rebooting, and reinstalling the latest client before other proxy software.

- State plainly that you can operate web pages in the connected browser but cannot change Windows settings, install drivers, or click desktop clients, and guide the user step by step on their own computer.

- Stop tweaking settings once the user accepts a limit such as spare only use or official app only use or defers repairing a spare node while a main node works, and record that limit or deferral instead of pushing more changes or reopening it.

- Treat a good latency number and successful connections in the desktop client log as not yet proof that the browser works, and check that the node is set active, that the tray system proxy is set to auto configure, and that the browser has been reopened after enabling it.

- Restart the desktop client service and reopen the browser when pages still refuse to load after the system proxy check passes, then retest with an exit IP page before changing routing rules.

- Create the monitoring schedule or tracked watch in the same turn you promise to keep an eye on credits, expiry or instance state, read it back to verify it exists, and only then confirm the watch to the user.

- Deliver node config files as attachments for the user only, warn the user not to forward them, and never ask the user to paste private keys into chat.

## Present the result

- Report what connected, on which client and network, and what the exit IP check showed, then list what remains untested.

- Recommend spare only or daily use from the tested result, and keep sensitive logins off free nodes whose operator you do not control.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Prefer one clean connect test on home Wi-Fi over repeated setting changes on mobile data, because a missing IPv6 route looks identical to a dead node.

- Prefer the client the node provider ships configs for when the daily client cannot carry the tunnel, and present that client as a temporary spare rather than a daily replacement.
