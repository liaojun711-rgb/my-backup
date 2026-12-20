# Research planning and execution detail

Open from `research-runbook.md` when the topic is collision-prone, Polymarket/jobs/optional lanes are in play, passing host Reddit/shortform evidence, using non-default engine options, choosing Step 2 supplement queries, or appending supplements to comparison artifacts. Every engine invocation below takes the runbook's safe-configuration prefix (`env FROM_BROWSER=off BROWSER_CONSENT=false EXCLUDE_SOURCES=linkedin,amazon LAST30DAYS_ENGINE=python LAST30DAYS_AUTO_CAPTURE=off`) and `--no-browser-cookies`; options here do not lift that configuration.

## Query plan shape

```json
{
  "intent": "breaking_news",
  "freshness_mode": "strict_recent",
  "cluster_mode": "story",
  "subqueries": [
    {
      "label": "primary",
      "search_query": "kanye west",
      "ranking_query": "What notable events involving Kanye West happened in the last 30 days?",
      "sources": ["reddit", "x", "hackernews", "youtube", "tiktok", "instagram"],
      "weight": 1.0
    },
    {
      "label": "album",
      "search_query": "kanye west bully album",
      "ranking_query": "How was Kanye West's BULLY album received?",
      "sources": ["youtube", "reddit", "tiktok", "instagram"],
      "weight": 0.8
    }
  ]
}
```

## Plan rules in full

- Emit 1 to 4 subqueries (more for multi-faceted topics, fewer for simple ones).
- **Primary: include every applicable source from `ACTIVE_SOURCES_LIST`.** Preserve X whenever it is active. Keep active Reddit and YouTube. Never add unavailable sources. Leave out only `grounding`, `corpus`, `perplexity` (engine-attached), `amazon` / `meta_ads` (passed via `--search`), and explicit omissions. Name `linkedin` only for professional topics (company, working person, industry, tech); if it is on only via treg, unnamed means off. For a company or the person who leads it, name `jobs` (unlisted) plus top-level `jobs_queries`: 2-4 product or team terms, not the company name.
- Above quick depth, an unnamed optional lane is added to the primary subquery unless it cannot run (Trustpilot when `trustpilot_can_run` is false); exclusions win. To avoid backfilling a lane (digg, arxiv, techmeme, news_rss, bluesky, truthsocial, stocktwits, linkedin, dripstack, devto, v2ex, juejin, telegram, trustpilot, podcasts), omit it from all subqueries and list it in top-level `"omit_sources": ["arxiv"]`. Never omit a user-requested source.
- `search_query` is concise and keyword-heavy, matching how content is titled on platforms. `ranking_query` reads like a natural-language question.
- **X disambiguation:** express disambiguation intent in `ranking_query` (e.g. "What are people saying about Rome the city in Italy, not AS Roma or Rome Odunze?"). Do not phrase-quote `search_query` for X or invent X operators; the engine handles X query compilation internally.
- For collision-prone people, set `"person_identity_anchors"` to bare verified org names (`["Digg"]`); for an org whose first word also names others, its full name (`["Pace Capital"]`, never a descriptor like `Stripe payments`). Evidence must name one. Only the X subject is exempt.
- For Polymarket, set `"polymarket_hints": {"kind": "team", "aliases": ["San Francisco 49ers"], "related": [{"name": "...", "relation": "player"}]}` when you know the subject. `kind`: team, company, person, product, or other; `team` keeps its title odds even when low. `aliases` name the same subject (Formula 1 → "F1", Claude Code → "Claude"). `related`: people or products tied to it right now (`relation` player, person, or product), e.g. the Warriors' stars and current rookie; they count only when leading a race. Unsure who? Check Step 0.55 WebSearch. At most 5 each.
- **Disambiguation is mandatory for collision-prone names.** When the topic name is a common word or has non-product meanings ("Loom" = weaving tool, "Tella" = soccer player), or is a person whose name collides with other public figures or common words, anchor the `search_query` with a specific named entity resolved in Step 0.5/0.55 (a company, product or firm, not a generic domain word), in every subquery and in the `ranking_query`. Examples: `"kevin rose digg founder"` not `"kevin rose"`; `"lan xuezhao basis set ventures"` not `"lan xuezhao"`; `"trevin chow compound engineering"` not `"trevin chow"`; `"tella screen recording"` not `"tella"`. The `ranking_query` carries the same anchor. Globally unambiguous names (Kanye West, Nvidia, Peter Steinberger/OpenClaw) need no anchor.
- For comparison queries, each main-entity subquery includes TOPIC_A's product category: "tella screen recorder review" not just "tella review". Create the host plan for TOPIC_A only, following `comparison.md`; peer sub-runs plan independently. Keep peer targeting in `--competitors-plan` and head-to-head WebSearch supplements in the comparison flow.
- Never include temporal phrases in `search_query`: no "last 30 days", "recent", month names, or year numbers. Never include meta-research phrases: no "news", "updates", "public appearances". Preserve exact proper nouns and entity strings from the topic.
- Route product queries to YouTube (reviews), Reddit (discussions), TikTok (demos); predictions include Polymarket; how_to prioritizes YouTube (tutorials) and Reddit (guides).
- Weights: primary 1.0, secondary 0.6-0.8, peripheral 0.3-0.5.

Normal source candidates are reddit, x, youtube, podcasts, tiktok, instagram, hackernews, and polymarket; X remains in the normal set when active and is omitted when unavailable. Optional: bluesky, truthsocial, threads, pinterest, grounding (web search, only with a Brave/Exa/Serper key), digg (only if `digg-pp-cli` is on PATH), v2ex (only when enabled with `INCLUDE_SOURCES=v2ex`; when the user asks for V2EX or Chinese developer discussion, add `v2ex` to the full `--search` list), juejin (only when enabled with `INCLUDE_SOURCES=juejin`; when the user asks for Juejin/掘金 or Chinese developer articles, add `juejin` to the full `--search` list). `amazon` and `meta_ads` go in `--search`, not the plan.

## Engine invocation variants

`SKILL_DIR` is already bound to the directory containing the loaded root `SKILL.md`. Never rebind it to the references directory or search other installations.

No-plan invocation — for a supported hosted request (as-is), or local research without host WebSearch (add `--auto-resolve` and the targeting flags the user supplied). With host WebSearch on the local route, use the plan invocation below instead:

```bash
if [ ! -f "$SKILL_DIR/scripts/last30days.py" ]; then
  echo "ERROR: scripts/last30days.py not found under SKILL_DIR=$SKILL_DIR" >&2
  echo "Re-check SKILL_DIR against the root SKILL.md loaded by the host; never use a reference directory." >&2
  exit 1
fi

# Keep the quoted heredoc outside command substitution: macOS Bash 3.2
# can misparse apostrophes/backticks in a heredoc nested inside $(...).
IFS= read -r -d '' RESEARCH_TOPIC <<'TOPIC_EOF' || true
{TOPIC}
TOPIC_EOF
# read reaches EOF without a NUL delimiter; drop the heredoc's final newline.
RESEARCH_TOPIC=${RESEARCH_TOPIC%$'\n'}
"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" "$RESEARCH_TOPIC" --emit=compact --save-dir="${LAST30DAYS_MEMORY_DIR}" --save-suffix=v3
```

With a host plan (Steps 0.55 and 0.75 done), add targeting flags before the heredoc. `--plan -` reads JSON from stdin; the quoted delimiter keeps apostrophes, dollar signs, and backticks literal without a temporary file or cleanup. Choose a delimiter that does not occur as a line in the JSON.

```bash
"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" "$RESEARCH_TOPIC" --emit=compact --save-dir="${LAST30DAYS_MEMORY_DIR}" --save-suffix=v3 --plan - <<'PLAN_EOF'
{QUERY_PLAN_JSON_FROM_STEP_0.75}
PLAN_EOF
```

When host Reddit threads or shortform URLs were found, send one JSON object containing the plan and evidence. Include each used source's matching flag and field, serialize each value as JSON, and choose a quoted delimiter absent from the data. Omit unused flags and fields together. With one stdin flag, send its bare JSON as above.

```bash
"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" "$RESEARCH_TOPIC" --emit=compact --save-dir="${LAST30DAYS_MEMORY_DIR}" --save-suffix=v3 --plan - --reddit-threads - --shortform-urls - <<'INPUT_EOF'
{
  "plan": {QUERY_PLAN_JSON_FROM_STEP_0.75},
  "reddit_threads": {"schema":"last30days-reddit-threads/1","topic":"{TOPIC}","threads":[{"url":"{THREAD_URL}"}]},
  "shortform_urls": {"schema":"last30days-shortform-urls/1","topic":"{TOPIC}","urls":[{"url":"{POST_URL}"}]}
}
INPUT_EOF
```

Targeting flags to add before the heredoc, omitting any unresolved value: `--x-handle={RESOLVED_HANDLE}`, `--subreddits={RESOLVED_SUBREDDITS}` (broad/category), `--dedicated-subreddits={RESOLVED_DEDICATED_SUBREDDITS}` (entity-home, pulled in full and floor-exempt), `--tiktok-hashtags={RESOLVED_HASHTAGS}`, `--devto-tags={t1,t2}`, `--tiktok-creators={RESOLVED_TIKTOK_CREATORS}`, `--ig-creators={RESOLVED_IG_CREATORS}`, `--ticker="{SYMBOL}:{Company}"`, `--company="{Name}:{site}"`, `--jobs-board={URL}`, `--github-user={RESOLVED_GITHUB_USER}` (person only), `--github-repo={RESOLVED_GITHUB_REPOS}` (product/project only), `--trustpilot-domain={RESOLVED_TRUSTPILOT_DOMAIN}` (only when `trustpilot_can_run`; also activates Trustpilot), `--podcast-channels={ch1,ch2}` (at most 3 `@handle` or `UC...` IDs, single-topic only).

## Output item formats

YouTube: `**{video_id}** (score:N) {channel_name} [N views, N likes]`, then title, URL, transcript highlights, and an optional full transcript in a collapsible section. TikTok: `**{TK_id}** (score:N) @{creator} [N views, N likes]`, caption, URL, hashtags, optional caption snippet. Instagram Reels: `**{IG_id}** (score:N) @{creator} (date) [N views, N likes]`, caption, URL, optional transcript.

## Engine options

- `--days=N` / `--lookback-days=N`: look back N days instead of 30.
- `--as-of=YYYY-MM-DD`: end date for the lookback window; `--days` counts back from this date.
- `--quick`: faster, fewer sources (8-12 each). Default balanced (20-30 each). `--deep`: comprehensive (50-70 Reddit, 40-60 X).
- `--register={default,exec,dev,creator,eli5}`: named audience template for the standard single-topic brief. Pass through to the engine; do not treat its value as topic text. Registers do not apply to JSON, discover, drill, library, or comparison output.
- `--max-results=N`, `--max-per-source=N`, `--max-source-fetches=N`: raise ranked-pool, per-stream, and per-source fetch caps on high-volume topics where defaults under-cover.
- `--verify-freshness` / `--no-verify-freshness`: re-check source-grounded claims after research, or explicitly disable that check.
- `--synthesis-file=PATH`: Markdown synthesis to embed in `--emit=html` output.
- `--publish-password=PASS`: shared password for `--publish-html` / `--publish`; prefer `LAST30DAYS_PUBLISH_PASSWORD` in the environment so the secret never appears in process lists.
- `--debug`: HTTP debug logging, troubleshooting only.
- `--store`: persist ranked findings to the SQLite research store.
- `--polymarket-keywords="kw1,kw2"`: disambiguate Polymarket for ambiguous single-token topics ("Warriors" → `nba,gsw,golden-state`).

## Step 2 supplement queries by type

- **RECOMMENDATIONS:** `best {TOPIC} recommendations`, `{TOPIC} list examples`, `most popular {TOPIC}` — find specific names, not generic advice.
- **NEWS:** `{TOPIC} news`, `{TOPIC} announcement update` — current events and recent developments.
- **PROMPTING:** `{TOPIC} prompts examples`, `{TOPIC} techniques tips` — techniques and examples for copy-paste prompts.
- **GENERAL:** `{TOPIC}`, `{TOPIC} discussion` — what people are actually saying.

For all types: use the user's exact terminology, do not substitute or add tech names from your knowledge; exclude reddit.com, x.com, twitter.com (covered by the engine); include blogs, tutorials, docs, news, GitHub repos.

## Step 2.5 appendix locations and format

Locate the saved raw file via the engine's `[last30days] Saved output to {path}` log line, not a hardcoded path. Single-topic runs append to the one Markdown raw file shown. Comparison runs locate the `[last30days] Comparison artifact set: main=...; peers=...` line and, for compact/Markdown runs, append the same `## WebSearch Supplemental Results` section to every listed per-entity Markdown raw file, because the comparison synthesis draws from all of them and there is no separate merged Markdown raw file. For HTML/JSON-only artifacts, do not append Markdown text to `.html` or `.json`; keep the appendix in the Markdown raw artifacts from the source run.

Canonical bullet format, one line each, no sub-bullets:

```
## WebSearch Supplemental Results

- **{Publisher}** ({url}) — {1-2 sentence excerpt of what you found}
```

Publisher is the site name or author; the URL is verbatim so later readers and runs can link it.
