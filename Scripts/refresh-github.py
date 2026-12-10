#!/usr/bin/env python3
"""Fetches all public non-fork, non-archived Aemi-Studio repositories into _data/github.json
and organization profile metadata into _data/github-profile.json."""

import json
import os
import pathlib
import subprocess
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "_data"
DATA_DIR.mkdir(exist_ok=True)

token = os.environ.get("GH_TOKEN", "").strip()
if not token:
    try:
        token = subprocess.check_output(["gh", "auth", "token"], text=True, stderr=subprocess.DEVNULL).strip()
    except Exception:
        token = ""

headers = {"Accept": "application/vnd.github+json", "User-Agent": "aemi-studio-refresh"}
if token:
    headers["Authorization"] = f"Bearer {token}"


def get(url: str):
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=20) as resp:
        return json.loads(resp.read().decode())


existing_path = DATA_DIR / "github.json"
existing = json.loads(existing_path.read_text(encoding="utf-8")) if existing_path.exists() else {}

discovered = []
page = 1
while True:
    batch = get(f"https://api.github.com/orgs/Aemi-Studio/repos?per_page=100&type=public&sort=pushed&page={page}")
    if not batch:
        break
    discovered.extend(batch)
    if len(batch) < 100:
        break
    page += 1

excluded = {
    "aemi-studio.github.io",
    ".github",
    "aemiswift",
    "aemiutilities",
    "aemiui",
    "aemiglass",
}
eligible = [
    r
    for r in discovered
    if not r.get("fork")
    and not r.get("archived")
    and (r.get("name") or "").lower() not in excluded
    and not (r.get("description") or "").startswith("Read-only push mirror")
]

snapshot = {}
for info in sorted(eligible, key=lambda r: r["full_name"].lower()):
    full = info["full_name"]
    prev = existing.get(full, {})
    owner, name = full.split("/", 1)
    langs = prev.get("languages") or ({info["language"]: 1} if info.get("language") else {})
    release = prev.get("release")
    weekly = prev.get("weekly_commits")

    try:
        langs = get(f"https://api.github.com/repos/{full}/languages")
    except Exception:
        pass
    try:
        rel = get(f"https://api.github.com/repos/{full}/releases/latest")
        release = rel.get("tag_name")
    except Exception:
        pass
    try:
        part = get(f"https://api.github.com/repos/{full}/stats/participation")
        if isinstance(part, dict) and isinstance(part.get("all"), list):
            weekly = part["all"]
    except Exception:
        pass

    snapshot[full] = {
        "owner": owner,
        "name": name,
        "description": (info.get("description") or prev.get("description") or "").strip(),
        "homepage": (info.get("homepage") or "").strip() or None,
        "topics": info.get("topics") or [],
        "license": (info.get("license") or {}).get("spdx_id"),
        "release": release,
        "pushed": info.get("pushed_at", ""),
        "stars": info.get("stargazers_count", prev.get("stars", 0)),
        "weekly_commits": weekly,
        "languages": langs,
    }

if snapshot:
    existing_path.write_text(json.dumps(snapshot, indent=2, sort_keys=True) + "\n", encoding="utf-8")

profile_path = DATA_DIR / "github-profile.json"
try:
    org = get("https://api.github.com/orgs/Aemi-Studio")
    if isinstance(org.get("public_repos"), int):
        profile_path.write_text(
            json.dumps({"public_repos": org["public_repos"]}, indent=2, sort_keys=True) + "\n",
            encoding="utf-8",
        )
except Exception as exc:
    print(f"Skipping org profile: {exc}")

print(f"Refreshed {len(snapshot)} eligible Aemi-Studio repos")
