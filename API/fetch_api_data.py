#!/usr/bin/env python3
"""Fetch the capstone's public GitHub profile and sample posts."""
import argparse
import json
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

GITHUB_USERNAME = "ayushpratapsingh71900-del"
ENDPOINTS = {
    "github_profile.json": f"https://api.github.com/users/{GITHUB_USERNAME}",
    "sample_posts.json": "https://jsonplaceholder.typicode.com/posts",
}


def fetch_json(url: str):
    request = Request(url, headers={"Accept": "application/json", "User-Agent": "CS-Fundamentals-Capstone"})
    with urlopen(request, timeout=20) as response:
        if response.status != 200:
            raise RuntimeError(f"{url} returned HTTP {response.status}")
        return json.loads(response.read().decode("utf-8"))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path(__file__).resolve().parent,
        help="directory for the two JSON files (default: this API folder)",
    )
    args = parser.parse_args()
    args.output_dir.mkdir(parents=True, exist_ok=True)

    try:
        for filename, url in ENDPOINTS.items():
            payload = fetch_json(url)
            output_path = args.output_dir / filename
            output_path.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
            print(f"Saved {url} -> {output_path}")
    except (HTTPError, URLError, TimeoutError, json.JSONDecodeError, RuntimeError) as error:
        parser.exit(1, f"API request failed: {error}\n")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
