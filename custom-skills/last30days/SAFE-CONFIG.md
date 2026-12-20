# Local safe configuration (2026-12-19, user approved)
Version pinned: v5.0.1. Always run with:
FROM_BROWSER=off BROWSER_CONSENT=false EXCLUDE_SOURCES=linkedin,amazon
LAST30DAYS_ENGINE=python LAST30DAYS_AUTO_CAPTURE=off
and --no-browser-cookies. No paid API keys, no ScrapeCreators/treg signup,
no auto-install of CLI/Rust/yt-dlp, no hook/watchlist/publish.
LAST30DAYS_ENGINE=python disables the native Rust core path entirely, so
future runs cannot auto-download/update it; updates are reviewed manually
(user confirmed 2026-12-19).
Free sources only unless user explicitly approves otherwise.
