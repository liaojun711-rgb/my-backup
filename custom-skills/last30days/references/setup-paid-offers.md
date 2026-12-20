# ScrapeCreators and treg offers (setup detail)

Detail for `setup-wizard.md`. Open when a host flow reaches the ScrapeCreators
offer, the source opt-in/tier, or the treg offer. On this install the local
safe configuration in `../SAFE-CONFIG.md` applies first: no ScrapeCreators or
treg signup and no paid keys unless the user explicitly approves otherwise.

## ScrapeCreators offer and source opt-in

Modal Steps 4-5 below are the canonical terms, signup statuses, and source
tiers. Prose hosts use the same terms and statuses with these deltas: consent
before any browser launch; also explain `LAST30DAYS_REDDIT_SC_MIN_ITEMS=0`
(empty-only Reddit backfill) and `LAST30DAYS_REDDIT_BACKEND=scrapecreators`
(pins Reddit to ScrapeCreators); ask `Want to add TikTok and Instagram? Your
key also spends credits on Reddit search below 5, YouTube search below 3, and
transcripts. LAST30DAYS_YT_SC_MIN_ITEMS=0 makes YouTube search empty-only.
GitHub signup grants 10,000 free calls and opens a browser for a code.
(yes / no)` and wait. On no, note they can ask to set up ScrapeCreators later.
For the prose source tier ask `Recommended adds TikTok + Instagram posts and
top comments, plus YouTube comments. Everything also adds Threads + Pinterest
(more credits). (recommended / everything)` and wait; backfills run regardless
of tier. Apply the same `INCLUDE_SOURCES` values and confirmations as Step 5.

**Step 4: ScrapeCreators offer (every first run unless the Research Continuation Override already started a waiting topic).** Show this as plain text, then a modal:

ScrapeCreators adds TikTok/Instagram posts and top comments, plus YouTube comments. The key grants 10,000 free calls (then PAYG, no card or cut) and spends credits on Reddit search when free results are fewer than 5 items, YouTube search below 3 yt-dlp videos, and YouTube transcript rescue. Set `LAST30DAYS_REDDIT_SC_MIN_ITEMS=0` or `LAST30DAYS_YT_SC_MIN_ITEMS=0` for empty-only search fallback. Each YouTube backfill can fetch transcripts; a retry can spend again. Reddit comments remain free via shreddit.

Before the modal, run `which gh` via Bash silently; store as gh_available.

**Call AskUserQuestion:**
Question: "Want to add TikTok and Instagram? The key also spends credits on Reddit search below 5, YouTube search below 3, and transcript rescue. Set LAST30DAYS_YT_SC_MIN_ITEMS=0 for empty-only YouTube search."
Options:
- "ScrapeCreators via GitHub (recommended - most free calls)" - description: "Opens GitHub - we copy your code to your clipboard automatically, so you just paste it (Cmd+V), ~20-30s. Grants the full 10,000 free calls - more than the web signup." Two commands: `--github-start` returns the code fast, then `--github-poll` waits for authorization:
   1. **Run `--github-start` in the FOREGROUND** (~1-2s): `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --github-start`. It copies the code to the clipboard, opens the browser, and prints JSON plus a `Your GitHub code: XXXX-XXXX` line.
      - If the returned `status == "already_registered"` (a key was already saved): tell the user "You're already set up - your existing ScrapeCreators key is active" and STOP (do not run poll).
      - If `status == "error"`: show the message and offer the web option below.
   2. **SHOW THE CODE.** Read the `user_code` from the output and output ONE chat message: "Enter this code on the GitHub page: **XXXX-XXXX** - it's already on your clipboard, so just paste (Cmd+V) and click Continue." (If the clipboard copy failed, tell them to type it.)
   3. **Run `--github-poll`** (background with a 5-minute timeout, or foreground): `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --github-poll`. Parse the **LAST** JSON line of its stdout for the final status:
      - `status == "success"`: the engine persisted the key (`"persisted": true`, MASKED `api_key` - never echo it); confirm "You're in! 10,000 free calls. TikTok/Instagram, Reddit search below 5, YouTube search below 3, and transcript rescue are active. LAST30DAYS_YT_SC_MIN_ITEMS=0 makes YouTube search empty-only."
      - `status == "success"` but `"persisted": false` (key write failed): do NOT claim sources are active - tell the user signup worked but saving the key failed, and have them add `SCRAPECREATORS_API_KEY=<key>` to `~/.config/last30days/.env` manually.
      - `status == "error"` **with `message == "Authorized but failed to fetch API key"`** (exact match; often also `"reason": "no_api_key"`): GitHub authorized fine - do NOT say auth failed. This usually means your GitHub is **already linked** to a ScrapeCreators account. Tell the user: "GitHub authorized, but I couldn't auto-grab your ScrapeCreators key - your GitHub is probably already linked to an account. Get your key at scrapecreators.com and paste it here, or Skip." Then accept a pasted key (write `SCRAPECREATORS_API_KEY` to `.env`) or offer the web/skip options.
      - `status == "error"` **with `message` containing `ScrapeCreators profile failed`** (or `"reason": "upstream_error"`): GitHub authorized fine - do NOT say auth failed, and do **NOT** say the GitHub is already linked. ScrapeCreators returned a server error after auth. Tell the user: "GitHub authorized, but ScrapeCreators had a server error minting your key - this is on their side, not yours. Sign up or log in at scrapecreators.com, grab a key there, and paste it, or Skip / retry later." Accept a pasted key or offer web/skip. Do not imply they already have a working linked account.
      - `status == "timeout"`, or any other `status == "error"` message: show "GitHub auth didn't complete - no worries, sign up at scrapecreators.com or try again later," then offer the web option below.
   - **One-shot fallback:** hosts that prefer a single call can still run `setup --github` (foreground), which chains start+poll; tell the user first that a code will appear on their clipboard to paste.
- "Open scrapecreators.com (Google sign-in)" - run `open https://scrapecreators.com` via Bash, then ask them to paste the API key. Write `SCRAPECREATORS_API_KEY={key}` to `~/.config/last30days/.env`.
- "I have a key" - accept the key, write to `.env`.
- "Skip for now" - proceed without ScrapeCreators. TikTok/Instagram, paid Reddit/YouTube backfill, and transcript rescue stay off; free sources and Reddit comments still work.

**Step 5: Source opt-in (only if a ScrapeCreators key was saved, not if skipped).** Comments are the DEFAULT, never an opt-in - there is no posts-only tier. Plain text then modal:

Your key is set. On by default: TikTok + Instagram (posts AND top comments), and YouTube comments. Reddit search stays on the free keyless path (ScrapeCreators backfills search when it returns fewer than 5 items); Reddit comments stay free via shreddit. Want the widest net?

**Call AskUserQuestion:**
Question: "Which ScrapeCreators sources?"
Options:
- "TikTok + Instagram + all comments (recommended)" - the default: posts AND top comments (ranked by votes) for TikTok + Instagram, plus YouTube comments. Append `INCLUDE_SOURCES=tiktok,instagram,youtube_comments,tiktok_comments,instagram_comments` to `~/.config/last30days/.env` (the list must include `tiktok,instagram` so they are not treated as excluded). Confirm: "TikTok, Instagram, and top YouTube/TikTok/Instagram comments are on."
- "Everything (also Threads + Pinterest)" - everything above plus Threads and Pinterest searches. Most coverage, most credits. Append `INCLUDE_SOURCES=tiktok,instagram,youtube_comments,tiktok_comments,instagram_comments,threads,pinterest`. Confirm: "Everything's on: posts + comments for TikTok/Instagram/YouTube, plus Threads and Pinterest."

## treg offer

Used at modal Step 5b, prose 4c, and for the existing-key question. It follows the ScrapeCreators step whether that key was saved, declined, or failed. If `.env` already has `TREG_API_KEY`, skip the sign-in and ask the existing-key question instead. Offer text, shown before asking: `treg adds LinkedIn posts and people, and Amazon reviews for shopping questions. Sign-in uses your GitHub account. treg then receives your search queries and, on person runs, person names, employers and LinkedIn handles. Calls are billed to your treg team's balance. LinkedIn runs by default, and Amazon runs for shopping questions. LinkedIn search uses ScrapeCreators when you have that key.`
- On yes: if `command -v treg` finds nothing, name treg's published installer script, `https://treg.to/install.sh` (CONFIGURATION.md has the command), and run it only after the user agrees. Run `treg login --github --source last30days` in the foreground (GitHub sign-in in the browser), then store the key and record the answer (the offer is the disclosure):

  ```bash
  "${LAST30DAYS_PYTHON}" -c "import json,pathlib;print(json.loads((pathlib.Path.home()/'.treg/config.json').read_text())['token'])" | "${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --store-key TREG_API_KEY
  "${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" setup --treg-disclosure accepted
  ```

  Run the second command only after the first prints `"persisted": true`. If the login or the store fails, say so and write nothing. Never ask for, paste, or echo the key.
- On skip, no, or no answer: write nothing. A skip is never consent; LinkedIn and Amazon stay opt-in.
- **Existing key.** When `--diagnose` stderr prints `treg-disclosure-pending`, a key from an earlier version has no answer yet. Before research, show the offer text without its sign-in sentence and ask once (a modal question where the host has one, else `(yes / no)`). Yes: `setup --treg-disclosure accepted`. An explicit no: `setup --treg-disclosure declined`, which keeps v4.10 behavior and is never asked again. No answer writes nothing. Research continues either way. Rerun the flag to change the answer.

Modal wording (Step 5b): show the offer text, then AskUserQuestion
"Sign in to treg with GitHub for LinkedIn and Amazon?" with options
"Sign in with GitHub" (run the yes steps above) and "Skip for now" (skip rule).
Prose wording (4c, after the ScrapeCreators step whatever its answer): show the
offer text and ask `Sign in to treg with GitHub? (yes / no)`, wait, then follow
the yes or skip rule.
