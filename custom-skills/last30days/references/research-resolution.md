# Research resolution detail (Steps 0.5 and 0.55)

Open from `research-runbook.md` when resolving an entity-shaped, person, product, company, comparison, or working-person topic, or when any flag below may apply. Resolve every applicable flag before running the engine; do not stop after the first flag. Use the pre-engine isolated web search dispatch together with Step 0.55. Apply the `--days` and `--as-of` window to each entity, using sources from that period for historical handles and communities.

## Flag checklist

| Flag | Applies when |
|---|---|
| `--x-handle={handle}` | X is active and the topic is a person, brand, product, or creator with an X presence |
| `--official-site={domain}` | Company, product or service site. Live homepage links can fill `--x-handle` and `--github-user`. |
| `--no-x-handle="{reason}"` | X is active, the topic is entity-shaped, and no first-party X account was found |
| `--x-related={h1,h2,...}` | X is active and the topic has associated entities (founders, commentators, spouse, collaborators, media handles) |
| `--ticker="{SYMBOL}:{Company}"` | Topic is a listed company, a person who leads one, or a product or subsidiary of one |
| `--company="{Name}:{site}"` | A person's company or a product's maker, listed or not |
| `--jobs-board={URL}` | A search showed its job board |
| `--employer="{Name}[:{domain}]"` | The user named a working person's employer, current or recent. Never for a famous figure. Starts a person run: drops name-only evidence; reads the employer bio and LinkedIn. For a company the person leads, use `--company`. |
| `--linkedin={URL}` | The user supplied the person's LinkedIn URL; trusted as their identity |
| `--linkedin-candidate={URL}` | A profile URL you found; never `--linkedin` |
| `--email={address}` | The user supplied an email. A work domain anchors identity; a personal one only drives the LinkedIn lookup. |
| `--github-user={user}` | Topic is a person who ships code (developer, engineer, CEO-who-codes, researcher) |
| `--github-repo={owner/repo}` | Topic is a product / project / open-source tool |
| `--trustpilot-domain={domain}` | Topic is a company / brand / service and `--diagnose` reports `trustpilot_can_run` (the flag also activates the opt-in Trustpilot source; see `research-source-lanes.md`) |
| `--amazon-query={keyword}` | Recent buyer sentiment would materially inform the report AND `--diagnose` reports a non-null `amazon_backend`. Keyword is brand-plus-category (`Weber grill`). On a person topic, only for a product they make or sell, keyed to that product. Also add `amazon` to `--search`. Excluded locally. |
| `--meta-ads-page={page_id}` | Name-based advertiser resolution picked the wrong company, or the brand advertises only under product-line page names. Accepts a numeric Ad Library page id or an Ad Library URL with `view_all_page_id`; a facebook.com vanity URL is not a page id. Also add `meta_ads` to `--search`. |
| `--subreddits={sub1,sub2,...}` | Always — almost every topic has active Reddit communities |
| `--tiktok-hashtags={h1,h2,...}` | Always — inferred from topic |
| `--devto-tags={t1,t2}` | Tech topics: 1-3 lowercase tags (`claudecode,ai`); enables dev.to |
| `--tiktok-creators={c1,c2,...}` | Creator / influencer / brand topics |
| `--ig-creators={c1,c2,...}` | Named feeds: add `--ig-creator-feed` for photos/carousels |
| `--web-backend {backend}` | Explicit user request only. Otherwise automatic selection, including non-Latin topics. API backends require their resolved credential. |
| `--web-backend parallel-mcp` | Explicit user request only, when the user asks to use Parallel Search MCP. This opts the run into sending its search objective and queries to `https://search.parallel.ai/mcp`; never select it automatically. Anonymous use sends no authorization header; an existing `PARALLEL_API_KEY` is sent as Bearer auth. |
| `--auto-resolve` | Fallback: WebSearch is available but Step 0.55 could not resolve everything cleanly, or no host WebSearch |

## Working person

Locally, LinkedIn is excluded by the safe configuration (`EXCLUDE_SOURCES=linkedin,amazon`): do not pass `--linkedin`/`--linkedin-candidate` or rely on the employer run's LinkedIn read unless the user explicitly approves lifting that exclusion for the run. Otherwise, pass `--employer` (current, full name), `--linkedin`, and `--email` only as the user gave them, never asked for. Name alone: `--person`; search `<name> linkedin`. A found profile URL goes in `--linkedin-candidate`. Never import handles or employers from an uncertain profile. A former employer goes in the plan: full-name anchor (`Weber Grills`, not `Weber`), a `former_company` subquery, labeled former; no Amazon for its products. Background keeps a page only when the full name and a verified anchor share a passage.

## Section A: X handles

Only when X is active and the topic could have X accounts: people, creators, brands, products, tools, companies, communities. If X is not active, skip without prompting.

Restrict X searches with the tool's domain filter, not `site:x.com` (often ignored): `allowed_domains: ["x.com", "twitter.com"]`. Without a domain filter, keep only x.com / twitter.com URLs. No x.com URLs means the search failed: rephrase and retry.

A hosted run whose plan searches `x` for an entity-shaped topic exits 2 without `--x-handle` or `--no-x-handle="{reason}"`. Use the latter only after both lookups below come up empty.

1. **Primary handle.** Company, product, or service: pass `--official-site={domain}`; live runs read the site's X and GitHub links, and for a past cutoff pass the accounts used then. Otherwise, or when the site links no X account: `WebSearch("{TOPIC} on X", allowed_domains: ["x.com", "twitter.com"])`.
2. **Company or founder handle (bidirectional).** Person topic: resolve their company's X handle. Product/company topic: resolve the founder/creator's personal X handle, which often has the most candid content. Search `"{TOPIC} company CEO"` or `"{FOUNDER_NAME} {TOPIC} founder"` on the X domains. Get the founder's name from news first. Handles often omit the name (TypeSafe's Diogo Almeida is @CompleteSkeptic), so take it from evidence: an `x.com/{handle}/status/...` result titled "{Name} on X", or a "{Name} (@handle)" mention. Examples: Sam Altman -> @OpenAI, Dario Amodei -> @AnthropicAI, OpenClaw -> @steipete, Paperclip -> @dotta, Claude Code -> @alexalbert__.
3. **1-2 related handles** closely associated with the topic (spouse, collaborator, band member), plus 1-2 prominent commentator/media handles that regularly cover it: `WebSearch("{RELATED_PERSON_OR_ENTITY} on X", allowed_domains: ["x.com", "twitter.com"])`. Commentators: music accounts (@PopBase) for an artist, tech media (@TechCrunch) for a CEO, category reviewers for a product.

Take handles from `x.com/{handle}` profile URLs, "{Name} (@handle)" mentions, and "Follow @handle" lines. Skip fan, parody, and news accounts; prefer a verified account, one the official site links, and consistent naming (@thedorbrothers, not @DorBrosFan).

Pass handles without @: `--x-handle={handle}` and `--x-related={h1},{h2},{company},{commentators}`. Examples: Kanye West is `--x-handle=kanyewest --x-related=travisscott,PopBase,HotFreestyle`; Sam Altman is `--x-handle=sama --x-related=OpenAI,TechCrunch`. Related handles get weight 0.3 so they do not crowd out the primary entity.

@grok is xAI's AI on X. Cite it as "per Grok's AI analysis of [topic]", never as an independent human commentator.

Skip if the topic is a generic concept, not an entity ("best rap songs 2026", "how to use Docker", "AI ethics debate"); the topic already contains @; using `--quick` depth; or neither the official site nor an X-restricted search found a first-party account (pass `--no-x-handle="{reason}"`). Store `RESOLVED_HANDLE` and `RESOLVED_RELATED`.

## Section B: ticker, company, jobs board

When the topic is a company, a person who leads one, or a product or subsidiary of a listed company, find the ticker in the pre-engine dispatch and pass `--ticker="SYMBOL:Company"` (Waymo: `--ticker="GOOGL:Alphabet"`), folding the question into a planned search. Pass it only when sources agree the company is listed and trading: not a filed-but-unlisted ticker or one unconfirmed site. A person leading two gets both (`--ticker="TSLA:Tesla,SPCX:SpaceX"`). When unsure or not listed, pass nothing.

For a person who leads or founded a company, or a product of one, pass `--company="Name:site"`, the site being its homepage (Palmer Luckey: `--company="Anduril:anduril.com"`), listed or not. It can confirm a `--linkedin-candidate`, so never take it from that profile. When a search shows its job-board URL on Greenhouse, Ashby, Lever, Workable, SmartRecruiters or Workday, pass `--jobs-board={URL}`; when unsure, pass nothing.

## Step 0.5b: GitHub username (person topics)

Mandatory when the topic is a person (developer, creator, CEO, founder, engineer, researcher) and WebSearch is available. Resolve independently of the X handle. Without `--github-user={handle}`, GitHub search is a keyword match across all of GitHub (typically 5-10 thin unrelated items) instead of person mode scoped to `user:{handle}` (commits, PRs, releases, top-starred repos).

`WebSearch("{TOPIC} github profile", allowed_domains: ["github.com"])`. Take the username from a `github.com/{username}` URL whose bio or pinned repos match the person (common names return several profiles); pass without @. Examples: Peter Steinberger `steipete`, Matt Van Horn `mvanhorn`, Garry Tan `garrytan`. Person mode fetches PR velocity, top repos, releases, and READMEs.

Skip if the topic is not a person, the user already specified `--github-user`, using `--quick`, or WebSearch shows no GitHub profile (report "no GitHub handle found for this person" and proceed without fabricating one). Store `RESOLVED_GITHUB_USER`.

Checkpoint: a person-topic command must include both `--x-handle` and `--github-user` when resolved, or an explicit "no X account" / "no GitHub profile" note. Only one of the two is a regression.

## Step 0.5c: GitHub repos (product/project topics)

If the topic is a product, tool, or open source project (not a person), resolve its repo: `WebSearch("{TOPIC} github repo", allowed_domains: ["github.com"])`. Take `owner/repo` from `github.com/{owner}/{repo}` URLs and pass `--github-repo={owner/repo}`; for "X vs Y" pass both (`--github-repo=openclaw/openclaw,paperclipai/paperclip`). Project mode fetches live stars, READMEs, releases, and top issues.

Skip if the topic is a person (use `--github-user`), has no GitHub presence, or WebSearch shows no repo. Store `RESOLVED_GITHUB_REPOS`.

Trustpilot, Amazon, and Meta Ads resolution are in `research-source-lanes.md`.

## Step 0.55 detail

X handles are already resolved above; reference `RESOLVED_HANDLE` and `RESOLVED_RELATED`.

**Host Reddit threads (2b).** Keep up to 50 `reddit.com/r/<sub>/comments/<id>/` URLs (skip share/redirect links). The engine reads the URLs, rehydrates the threads and checks their dates and relevance. For single-topic runs, pass them in the `reddit_threads` field at Step 1 with `--reddit-threads -`.

**Host TikTok/Instagram URLs (2c).** If TikTok or Instagram is active and `has_scrapecreators` is false, run 2-3 searches (`{TOPIC} site:tiktok.com`, `{TOPIC} tiktok account`, `site:instagram.com reel {TOPIC}`). Keep up to 40 post and creator URLs, including older results. Add up to 5 relevant handles to `RESOLVED_TIKTOK_CREATORS`. For single-topic runs, pass the URLs in `shortform_urls` at Step 1 with `--shortform-urls -`.

**Inference patterns.** TikTok hashtags: "Kanye West" → `kanyewest,ye,bully`; "Claude Code" → `claudecode,aiagent,aicoding`. YouTube queries: music `'{TOPIC} album review'`, `'{TOPIC} reaction'`; products/SaaS `'{TOPIC} review'`, `'{TOPIC} tutorial'`; comparisons `'{TOPIC_A} vs {TOPIC_B}'`; people in the news `'{TOPIC} interview {YEAR}'`, `'{TOPIC} latest news'`.

**Worked examples.** Kanye West: 2 searches (subreddit + BULLY news), Reddit `Kanye,WestSubEver,hiphopheads,Music`, TikTok hashtags `kanyewest,ye,bully`, creators/IG inferred `kanyewest`, YouTube `kanye west bully review,kanye west bully reaction`. Sam Altman vs Dario: 2 searches, Reddit `artificial,MachineLearning,OpenAI,ClaudeAI`, hashtags `samaltman,openai,anthropic`, no TikTok/IG creators (CEOs), YouTube interviews. Tella (SaaS): 2 searches, Reddit `SaaS,Entrepreneur,screenrecording,productivity`, hashtags `tella,tellaapp,screenrecording`, TikTok creator found via the host-URL lane (2c), IG inferred `tella.tv`, YouTube `tella screen recorder review,tella tutorial`.

## Comparison per-entity resolution

For each entity, resolve: (1) project X handle, (2) project GitHub repo `owner/repo`, (3) founder/maintainer X handle, (4) project-specific and general-category subreddits, and (5) Trustpilot domain when the topic is a company/brand/service and `trustpilot_can_run` (peers carry `trustpilot_domain` in `--competitors-plan`; the main topic uses the outer `--trustpilot-domain` flag; either pin auto-activates Trustpilot).

A 3-way comparison is up to 12 lookups. Batch into 3-4 WebSearch calls by combining entities per query; do not fire one search per entity per type. Example for "OpenClaw vs Hermes vs Paperclip":

```
WebSearch("OpenClaw Hermes Paperclip github repos AI coding agent")
WebSearch("OpenClaw Hermes Paperclip founders twitter X handles")
WebSearch("OpenClaw Hermes Paperclip reddit subreddits community")
```

Display all per-entity results in the Resolved block before running the engine:

```
Resolved (comparison):
- OpenClaw: X @openclawai | GitHub openclaw/openclaw | Founder @steipete | Reddit r/openclaw, r/AI_Agents
- Hermes: X @hermesagent | GitHub nousresearch/hermes | Founder @NousResearch | Reddit r/hermesagent, r/LocalLLaMA
- Paperclip: X @paperclipai | GitHub dotta/paperclip | Founder @dotta | Reddit r/OpenClawInstall
```

A block listing only project handles, with no founders or GitHub repos, is a Step 0.55 regression.
