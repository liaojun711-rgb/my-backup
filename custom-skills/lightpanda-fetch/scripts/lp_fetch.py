#!/usr/bin/env python3
"""Narrow Lightpanda wrapper: public pages only, telemetry off, robots obeyed.

Usage:
  lp_fetch.py <url> [<url> ...] [--wait-ms 5000] [--wait-until networkidle]
              [--strip clutter] [--max-bytes 60000]

One URL  -> Markdown on stdout.
Many URLs -> JSON {"results": [{url, http_status, error, content}, ...]}
"""
import argparse
import ipaddress
import json
import os
import subprocess
import sys
from urllib.parse import urlparse

BIN = os.path.expanduser("~/workspace/tools/lightpanda/bin/lightpanda")


def check_url(url: str) -> None:
    p = urlparse(url)
    if p.scheme not in ("http", "https") or not p.hostname:
        sys.exit(f"refused (not http/https): {url}")
    host = p.hostname.lower()
    if host in ("localhost",) or host.endswith((".local", ".internal")):
        sys.exit(f"refused (local host): {url}")
    try:
        ip = ipaddress.ip_address(host)
    except ValueError:
        return
    if ip.is_private or ip.is_loopback or ip.is_link_local or ip.is_reserved:
        sys.exit(f"refused (private IP): {url}")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("urls", nargs="+")
    ap.add_argument("--wait-ms", type=int, default=5000)
    ap.add_argument("--wait-until", default=None,
                    choices=["domcontentloaded", "load", "networkidle",
                             "networkalmostidle", "settled", "done"])
    ap.add_argument("--strip", default=None,
                    choices=["clutter", "shell", "invisible", "ui", "css", "js"])
    ap.add_argument("--max-bytes", type=int, default=60000)
    args = ap.parse_args()

    if len(args.urls) > 20:
        sys.exit("refused: max 20 URLs per batch")
    for u in args.urls:
        check_url(u)
    if not os.access(BIN, os.X_OK):
        sys.exit(f"lightpanda binary missing: {BIN}")

    cmd = [BIN, "fetch", "--obey-robots",
           "--wait-ms", str(args.wait_ms),
           "--dump", "markdown",
           "--dump-max-bytes", str(args.max_bytes)]
    if args.wait_until:
        cmd += ["--wait-until", args.wait_until]
    if args.strip:
        cmd += ["--strip-mode", args.strip]
    if len(args.urls) > 1:
        cmd.append("--json")
    cmd += args.urls

    env = dict(os.environ,
               LIGHTPANDA_DISABLE_TELEMETRY="true",
               LIGHTPANDA_DISABLE_CORE_DUMP="1")
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True,
                              timeout=90, env=env)
    except subprocess.TimeoutExpired:
        sys.exit("lightpanda timed out after 90s")

    if len(args.urls) == 1:
        sys.stdout.write(proc.stdout)
        if proc.returncode != 0:
            sys.stderr.write(proc.stderr[-2000:])
        return proc.returncode

    try:
        data = json.loads(proc.stdout)
    except json.JSONDecodeError:
        sys.stderr.write(proc.stderr[-2000:])
        sys.exit("lightpanda returned non-JSON output")
    out = {"results": [
        {"url": r.get("url"), "http_status": r.get("http_status"),
         "error": r.get("error"), "content": r.get("content", "")}
        for r in data.get("results", [])]}
    print(json.dumps(out, ensure_ascii=False))
    return proc.returncode


if __name__ == "__main__":
    raise SystemExit(main())
