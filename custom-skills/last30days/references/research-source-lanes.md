# Research source lanes (conditional detail)

Open from `research-runbook.md` only when a condition below applies. The local safe configuration stated there (2026-12-19, user approved; `../SAFE-CONFIG.md`) governs every lane here: a lane described below does not reactivate a source it excludes, and no lane is used with a paid key, cookie read, or signup unless the user explicitly approves otherwise.

## treg disclosure

If `--diagnose` stderr prints `treg-disclosure-pending`, read the setup-wizard reference's **treg offer** and ask its existing-key question once before research. After an accepted answer, rerun diagnosis and use its fresh output. Do not sign up for treg under the local safe configuration.

## Hosted API route

When diagnosis reports `research_backend=hosted`, check HTML/export intent before submitting research. Stop before a hosted search when the user asked for HTML as the main output or an additional copy, including natural-language requests such as "give me a shareable HTML brief"; ask whether to run locally to produce the HTML.

Ask whether to run locally for an explicit comparison or competitor request before peer discovery or submitting a hosted search. Per-entity research, peer discovery, and comparison synthesis use the local route. Wait for the user's choice. If the user chooses local research for any of these requests, leave `LAST30DAYS_API_BASE` unset for this run, repeat diagnosis, and follow the local route.

For a supported hosted request, announce the hosted backend without listing local sources. Run Step 0.45, skip Steps 0.5 through 0.75, and use the first Step 1 command without `--plan`, `--auto-resolve`, host-generated targeting flags, or host X/Reddit envelopes. This applies to named entities as well. Preserve explicit user scope and output requests. Surface any unsupported-option error before offering a local run. Relay the server's finished report and its citations.

## Local corpus source

If the user asks to include their own notes/documents, preserve each supplied directory as a repeatable `--corpus <dir>` engine flag. `LAST30DAYS_CORPUS_DIRS` activates persistent registered directories automatically. Do not WebSearch, upload, quote into a hosted request, or otherwise expose those paths or contents. Corpus retrieval is an offline source lane; its candidates bypass remote reranker/fun-scoring prompts and use deterministic local scoring. The engine renders matches under the 🔒 **From your files** badge.

The normal recency window uses file modification time; add `--corpus-all-time` only when the user explicitly asks to include older files. Corpus evidence is excluded from `--publish-html`, `library feed --publish`, and agent JSON by default. `LAST30DAYS_CORPUS_IN_EXPORT=1` is the explicit agent-JSON privacy opt-in; never enable it on the user's behalf. When a corpus is configured alongside `LAST30DAYS_API_KEY`/`LAST30DAYS_API_BASE`, the engine deliberately bypasses the hosted backend and runs locally.

## Perplexity and deep research

Pass `--perplexity-search-type fast` (or `web`) only when the user asks for Perplexity Fast Search or a specific Perplexity search type, never on your own or because a key is configured. It changes only direct Perplexity Search API and Agent `web_search` requests, does not enable the Perplexity source (add it only if the user also asked for Perplexity), and needs a direct `PERPLEXITY_API_KEY`; OpenRouter Sonar ignores it.

Use the Perplexity source only when requested (including Deep Research or paid grounded synthesis) or enabled in `INCLUDE_SOURCES`/`--search`. Prefer `PERPLEXITY_API_KEY`. In direct mode, `agent` (default, deprecated alias `sonar`) forces `web_search`, its only tool, for citations, with bounded steps and local instructions. `search` returns raw rows and `both` combines them. `OPENROUTER_API_KEY` uses one synchronous Sonar call in every mode. Use `LAST30DAYS_PERPLEXITY_AGENT_PRESET` only with a direct key at the user's request. Cap at one whole-topic subquery per command across competitors. Skip thin-source retries.

`--deep-research` requires one normal positional topic. Exclude discovery, drill, cached-only, competitor, and vs modes. Use one paid background `high` preset with a direct key, or synchronous `perplexity/sonar-deep-research` with OpenRouter. A local timeout can leave the remote job running. Report safe model and response metadata. Keep headers and raw tool traces private.

## Web and Reddit backend pins

Before host search, check `doctor --cached --json` `sources.web.pinned`, passing any explicit `--web-backend`. A pin uses no-host planning; `none` disables web. Do not read credential files.

Reddit defaults to the free keyless backend. With `SCRAPECREATORS_API_KEY`, ScrapeCreators Reddit **search** backfills when the free path returns **fewer than 5 items** (at most one backfill per distinct query, date window and subreddit set per run, roughly 10 API calls at default depth). To avoid that spend, suggest `LAST30DAYS_REDDIT_SC_MIN_ITEMS=0` (backfill only when the free path returns nothing; any other `<N>` backfills below N). If public Reddit is shallow, bot-gated, or missing nested comments, suggest `LAST30DAYS_REDDIT_BACKEND=scrapecreators` with the key to make ScrapeCreators primary, free path as fallback. Do not set these automatically for normal runs.

## Doctor detail

When the user asks for a health check ("is X working?", "why is a source missing?", "what's broken?", "did setup work?"), run `"${LAST30DAYS_PYTHON}" "${SKILL_DIR}/scripts/last30days.py" doctor` (append `--json` for the machine contract) and relay the audit and fix prescriptions. `doctor` renders a four-state audit (WORKING, TURNED ON - UNVERIFIED, NOT WORKING, COULD BE ON), one line per source, plus CLI health and backup/comment sub-lanes. `doctor --postmortem` reports what broke in the last run; use it right after a run that returned less than expected. `doctor --probe` runs a bounded live test of free and keyless sources (never credit-gated ones); a plain `doctor` auto-probes when there is no fresh run.

Before research that depends on login-backed sources (X via cookies, Reddit's ScrapeCreators backfill), consult `doctor --cached --json` — it serves the report cached at `~/.config/last30days/doctor-cache.json` within its TTL (`LAST30DAYS_DOCTOR_TTL` seconds, default 900) for the cost of one file read. Re-run live `doctor` only when the cache is stale or the previous run reported a degraded login-backed source. When X is in ACTIVE_SOURCES_LIST, announce its predicted backend from the report's `sources.x.active_backend` (e.g. "X will use: bird") in the pre-research status line.

## Grok X backend

The grok CLI backend for X reports `ok`, `expired` (access_token `expires_at` is past), or `missing` (never signed in). When doctor reports grok **degraded** with an expiry timestamp, say "Grok session expired at {timestamp}; will attempt refresh at run time. If refresh fails, run `grok login --device-auth`", never "Grok CLI is not signed in". An expired access_token does not prove the refresh_token is dead; only a run failing with `auth_revoked` or `invalid_grant` needs a re-login.

When `sources.x.run_outcome.state` is `auth-failed` after a prior `ok`, say "X used {fallback} after the Grok session expired — run `grok login --device-auth` to restore first-party X." Do not proactively install or prompt about grok unless the user asks for first-party X search; the cookie and XAI_API_KEY paths need no Grok subscription.

X research needs a stable `grok` build at 1.0.46 or newer; the engine audits each new build locally (no credits, no xAI traffic) before staging credentials. `unsupported grok CLI version` means the build is older or not stable: suggest updating grok. `failed the grok tool-boundary audit` means the build exposed forbidden tools: suggest updating grok, removing the `LAST30DAYS_X_BACKEND=grok` pin, or another X backend. `could not complete the grok tool-boundary audit` retries next run. Never bypass the build check or the audit, or retry with unrestricted Grok tools.

## Trustpilot lane (Step 0.5d)

Do this step only when `--diagnose` reports `trustpilot_can_run: true` (a fresh `trustpilot-pp-cli` session or a cached company record; the engine never opens a browser, so otherwise the lane skips). When it is false, skip the step: no lookup, no flag.

When the topic is a company, brand, or service and you want Trustpilot review evidence, resolve its review-page domain. Pages are keyed by domain (`www.thriftbooks.com`), not company name — a bare name 404s. Passing `--trustpilot-domain` (or a per-entity `trustpilot_domain` in `--competitors-plan`) activates the opt-in source for that run without `INCLUDE_SOURCES=trustpilot`.

The runbook's first-party positioning step fetches the official site — capture the bare hostname there. Otherwise use one lookup, `WebSearch("{TOPIC} official site")`, and pass `--trustpilot-domain={domain}`. The flag is used verbatim and bypasses the engine's brand-shape gate, so it also unlocks Trustpilot for multi-word company names ("Stanley Steemer carpet cleaning"). For comparisons, put a per-entity `trustpilot_domain` in each peer entity's `--competitors-plan` entry; the main topic's domain must ride the outer `--trustpilot-domain` flag (the engine does not read a main-topic entry out of the plan).

Without the flag, the engine resolves name to domain itself via the CLI's search **only when Trustpilot is already active** (`INCLUDE_SOURCES=trustpilot` or `--search` includes it); a headless `--auto-resolve` hint is verified but does not activate the source. Resolve the flag when the domain is in hand or the company name is ambiguous (lookalike or same-named companies): an explicit domain is the only way to guarantee the right company *and* turn the source on.

Skip if `trustpilot_can_run` is false, the topic is a person, event, or abstract concept, or `EXCLUDE_SOURCES=trustpilot` is set. Store `RESOLVED_TRUSTPILOT_DOMAIN`.

## Amazon buyer-signal lane (Step 0.5e)

This lane exists only when `--diagnose` reports a non-null `amazon_backend` (`brightdata`, or `treg` once its disclosure is accepted). Then fire it for product topics, no `INCLUDE_SOURCES` opt-in needed. If null, skip it silently. It is excluded by the local safe configuration.

Ask: *would recent Amazon buyer sentiment materially inform this report?* Fire for a brand topic where review signal is core evidence ("Weber Grills" → `Weber grill`), a buying question ("best bluetooth speaker under $100" → `bluetooth speaker`), a brand line ("Bentgo Box" → `Bentgo lunch box`), a person's company products ("Okafor Kitchen knives"), or their own book. Do not fire for a person with nothing on Amazon, a celebrity with no product, or a topic with nothing to buy.

The keyword is yours to choose and is often not the topic. Map a brand or buying question to its product line using what Step 0.55 surfaced. A person topic gets Amazon only for a product they make or sell (company line, own brand, book), never their bare name. Phrase it as brand plus category, never bare brand: a bare `Bentgo` search returned 57 competitor ads and missed the flagship, while `Bentgo lunch box` surfaced it.

`--search` is replace-not-add. Include the full intended set, e.g. `--search reddit,x,youtube,amazon` — never a bare `--search amazon`, which would silently drop every other source.

Cost and latency: one paid call for the product search plus one per review pull, about 4 per run. Review sampling adds 30 seconds to 2 minutes at default depth; quick depth pulls none.

Store `AMAZON_QUERY`; pass `--amazon-query="{AMAZON_QUERY}"` and add `amazon` to `--search`. Skip if no backend is available, the topic is a person with no product on Amazon, the topic has no consumer-product dimension, or the user set `EXCLUDE_SOURCES=amazon`.

## Meta Ads lane (Step 0.5f)

This lane exists only when `SCRAPECREATORS_API_KEY` is configured (`--diagnose` reports `has_scrapecreators`). Without it, skip this step entirely — do not mention it, do not suggest signing up mid-run.

Ask: *is there a brand here whose own paid message is evidence?* The lane answers "what is this company paying to say right now" — live creatives, products being pushed, promo codes, and what video ads say out loud. It is not a conversation source: nothing here is what people think about the brand.

Fire for a consumer brand, retailer/membership warehouse (current promotions), or direct-to-consumer startup (positioning in ad copy). Do not fire for a person/executive/creator (their company might qualify as the topic), an AI tool/framework/developer product (resolution returns unrelated advertisers; one live check returned 1,467 wrong-entity ads), or a news/politics/culture topic.

Resolution can pick the wrong company, and the footer tells you when it did: the 📣 footer line names the resolved page and says `matched by partial name` on the weakest match, so check it. If it is not the intended brand, re-run with `--meta-ads-page`: `WebSearch("{TOPIC} facebook ad library")`, open the Ad Library result, and take the digits from `view_all_page_id=`. A `facebook.com/<name>` vanity URL is not a page id; the flag rejects it. Use `--meta-ads-page` also when name-based resolution picked the wrong company or the brand advertises only under product-line page names.

A brand that advertises under product-line names still resolves; matching works in both directions. What does not resolve is a brand whose pages share no word with the topic; that is the override's main use.

The window means launched, not running. Items are creatives that *started* inside the last 30 days. Long-running creatives from before are counted on the footer but never ranked.

`--search` is replace-not-add: include the full intended set, e.g. `--search reddit,x,youtube,meta_ads`, never a bare `--search meta_ads`.

Cost and latency: one or two credits to resolve the advertiser (a second only when the first search finds no name match), up to two more for creatives, and up to three for video transcripts — at most seven per default-depth run against a 10,000-call free tier. Transcripts add roughly 15 to 45 seconds. Quick depth pulls no transcripts, though it still spends the resolve and one page.

Store `META_ADS_PAGE`; add `meta_ads` to `--search`, and pass `--meta-ads-page="{META_ADS_PAGE}"` only when you have a page id. Skip if no ScrapeCreators key is set, the topic has no brand whose advertising is evidence, or the user set `EXCLUDE_SOURCES=meta_ads`.
