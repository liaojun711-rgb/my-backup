# First-run setup and source repair

Read when either root setup or repair gate applies. This file holds the gates,
consent rules, and routing; the host flow you actually run lives in a detail
file listed at the end — open only that one. After onboarding, resume the original
requested route, including discovery; do not replace it with ordinary topic
research.

**Local safe configuration (this install, user-approved 2026-12-19) overrides
the generic flows in the detail files.** Always run with `FROM_BROWSER=off
BROWSER_CONSENT=false EXCLUDE_SOURCES=linkedin,amazon
LAST30DAYS_ENGINE=python LAST30DAYS_AUTO_CAPTURE=off` and
`--no-browser-cookies`. No paid API keys, no ScrapeCreators/treg signup, no
auto-install of CLIs/Rust/yt-dlp, no hook/watchlist/publish. Free sources only
unless the user explicitly approves otherwise. Full note: `../SAFE-CONFIG.md`.
Where a flow offers cookies, paid signup, or installs, that offer is
skipped on this install unless the user lifts the restriction for that run.

**Repair entry (including when `SETUP_COMPLETE=true`):** For a requested repair
or a doctor's host-specific prescription, go directly to the applicable
subsection of `setup-manual-repair.md`. Skip Step 0, its welcome, offers,
source-tier prompts, and topic picker. The manual guide's completion tail
applies only to onboarding: during repair, do not write `SETUP_COMPLETE=true`,
and do not start research unless it was requested. Return to the original
request after the authorized repair or repair guidance.

Carry out only the authorized repair. Reading this guide or a doctor
prescription does not authorize installs, browser launches, cookie reads, or
configuration writes. Browser access requires explicit browser-cookie consent.
Existing authorization still applies; a refusal, skip, or no answer is not
consent. On a `LAST30DAYS_HOST=grok-bot` host, use only **X on a Grok Bot
(repair)** in `setup-manual-repair.md` for X; never read a browser session or
use the Linux / Mac mini repair. Preserve the MacBook exception, human login
handoff, and block/challenge/rate-limit stop rules in the applicable
subsection.

## Step 0: First-Run Setup Wizard

**CRITICAL: ALWAYS execute Step 0 BEFORE Step 1 (topic research in the
research runbook), even when the user provided a topic.** If the user typed
`/last30days Mercer Island`, preserve that topic while handling the first-run
choice. The wizard may ask for browser-cookie consent, but declining or
skipping X must never stop the requested research.

**RESEARCH CONTINUATION OVERRIDE (dominates every optional onboarding step):**
When the invocation already includes a topic and the user declines
X/browser-cookie access inside Auto setup, run the cookie-free setup path, then
immediately research that topic with the sources that are available. When the
user chooses Skip for now, mark setup complete and immediately research without
running setup. In either case, skip the ScrapeCreators offer, source-tier
prompt, treg offer, retry prompt, and first-topic picker until after the
useful research response. Do not ask another X question in the same run. After
the findings, report X once as an optional omitted source without an unlock
pitch, **then RESUME the deferred onboarding in the SAME run: present the
ScrapeCreators offer, source opt-in if a key gets saved, then the treg
offer.** Deferred is not dropped — `SETUP_COMPLETE=true` is already written, so
a later invocation skips Step 0 entirely and this run is the only chance to
make the offer. The first-topic picker stays skipped (a topic was already
supplied), and the resume never re-asks X/browser-cookie consent.
Browser-cookie reads still require explicit consent; a skip or no answer is
never consent. (On this install the local safe configuration already declines
cookies and paid offers, so the deferred offers stay skipped unless the user
lifts it.)

**You are the conversational driver.** The Python setup script does only
mechanical work (cookie reads, tool installs, the GitHub device-auth flow) —
it CANNOT prompt the user, because it runs as a non-interactive subprocess. So
consent happens HERE, in chat: you ask, the user answers, and you gate each
subprocess call on the answer. Do NOT just run `setup` and report the result.

**First-run detection (silent, no commands, no output to user):**
- If `SETUP_COMPLETE=true` is available from process env, project config
  (`.claude/last30days.env`), global config (`~/.config/last30days/.env`), or
  the setup check reports configured credentials, skip Step 0 entirely and
  return to the root dispatch for the original request (for topic research,
  the research runbook's Parse User Intent). Do NOT announce that setup is
  complete. The user does not need a status message on every run.
- Do NOT treat the absence of `~/.config/last30days/.env` alone as a first
  run. Credentials may live in process env, project config, macOS Keychain
  (`last30days-<KEY>`), pass(1), or host-provided auth.
- Detect first-run from key presence and setup status, not by dumping files.
  Do not print `.env` contents or credential values.
- `--preflight` is an opt-in inspector (what this run would read or write,
  ignored project config). Do not run it as a required first-run step.
- If no setup marker or credential source is present, this is a first run.

**Modal requirement** (subject to the local safe configuration above): preserve the guided welcome → Auto/Manual/Skip → cookie
consent → Reddit session (X yes only) → ScrapeCreators offer → source opt-in →
treg offer → first-topic picker flow. Do not replace the modal flow with silent
setup or prose-only onboarding.

**Platform split — run exactly ONE branch:**
- **Claude Code (you HAVE WebSearch and AskUserQuestion):** open
  `setup-modal-flow.md` with `muse.read` and run it.
- **Non-modal (OpenClaw, Codex, Cursor, Gemini CLI, raw CLI):** open
  `setup-prose-flows.md` with `muse.read` and run its Non-Modal Prose Flow.
  Cursor stays in this branch.
- **Grok Bot** (the GROK BOT HOST RULE in the root SKILL.md): open
  `setup-prose-flows.md` with `muse.read` and run its Grok Bot Prose Flow.
  The bot's own X tools come first, any backup key is written only through
  the engine, and no browser session is read.
- **Manual setup chosen, configuring by hand, or any repair:** open
  `setup-manual-repair.md` with `muse.read`.

The ScrapeCreators offer, source opt-in/tier, and treg offer (including the
existing-key `treg-disclosure-pending` question) are stated once in
`setup-paid-offers.md`; each host flow points there at its offer step.

## Detail Files

- `setup-modal-flow.md` — Claude Code modal flow: exact welcome/setup modal,
  Skip and Auto branches, cookie-consent question and mechanics, CLI installs,
  extras-host X login, macOS permission remediation, first-topic picker. Open
  with `muse.read` only for first-run setup on a Claude Code host.
- `setup-prose-flows.md` — Non-modal prose flow (welcome verbatim, cookie
  consent, completion/project-config rules) and Grok Bot prose flow (host key,
  X-tools check and post envelope, backup key, plain setup). Open with
  `muse.read` only for first-run setup on those hosts.
- `setup-paid-offers.md` — treg offer (disclosure text, sign-in/store steps,
  existing-key question) and ScrapeCreators offer/source opt-in (terms, GitHub
  signup statuses, `INCLUDE_SOURCES` tiers, prose deltas). Open with
  `muse.read` when a host flow reaches an offer step — on this install only
  if the user lifts the local safe configuration.
- `setup-manual-repair.md` — Manual Setup Guide and all source repair: X
  credential options, X on Grok Bot / Linux / Mac mini repair, Reddit,
  YouTube, Digg, GitHub, optional sources, and the never-overwrite-`.env`
  rule. Open with `muse.read` for Manual setup, hand configuration, or any
  requested/doctor-indicated repair.
- `../SAFE-CONFIG.md` — this install's user-approved safe configuration
  (2026-12-19) that overrides the generic offers above. Open with `muse.read`
  before any setup, signup, cookie read, or install on this install.
