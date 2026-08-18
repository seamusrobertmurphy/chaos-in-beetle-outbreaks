#!/usr/bin/env python3
# HAND-WRITTEN review tooling, not generated from the manuscript. Governed by
# docs/science-superpowers/prior-work/2026-08-17-review-protocol.md, not by the
# pipe-purl do-not-edit rule. Searches Semantic Scholar bulk search and chases
# citations from the protocol's seed set. Writes
# 02.inputs/derived/review-search.jsonl (raw records, one per line, with route)
# and 02.inputs/derived/review-search-log.csv (per-query counts).

import csv
import json
import pathlib
import sys
import time
import urllib.parse
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parents[1]
DERIVED = ROOT / "02.inputs" / "derived"
OUT_JSONL = DERIVED / "review-search.jsonl"
OUT_LOG = DERIVED / "review-search-log.csv"

BASE = "https://api.semanticscholar.org/graph/v1"
FIELDS = "title,abstract,year,venue,externalIds,citationCount"
SLEEP = 1.5  # seconds between requests, unauthenticated shared rate limit

QUERIES = {
    "q1a-mpb-period": '"mountain pine beetle" (periodicity | "outbreak cycle" | "outbreak cycles" | "return interval")',
    "q1b-conifer-cycles": '("spruce budworm" | "bark beetle" | "spruce beetle" | "larch budmoth") ("outbreak cycle" | "outbreak cycles" | "outbreak periodicity" | "population cycles" | "cyclic outbreaks")',
    "q1c-mpb-treering": '"mountain pine beetle" outbreak (dendrochronology | "tree-ring" | "tree ring" | reconstruction)',
    "q2a-surrogates": '"surrogate data" ("time series" | spectral) (ecology | ecological | population)',
    "q2b-regime-detect": '("period doubling" | "period-doubling" | intermittency) (signature | detection | "time series") (population | ecological | insect)',
    "q3a-empirical-bif": '"bifurcation diagram" (empirical | field | observed | experimental) (population | ecological | insect | outbreak)',
    "q3b-feigenbaum-eco": 'Feigenbaum (ecology | ecological | population | insect | outbreak)',
    "q4-aos": '"aerial overview survey" | ("aerial detection survey" accuracy) | ("sketch mapping" forest accuracy)',
    "q5-synchrony": '("spatial synchrony" | "Moran effect") (insect | outbreak | "bark beetle" | budworm | defoliator)',
}

SEEDS = {
    "10.1134/S0006350916020147": "Perevaryukha 2016",
    "10.1007/s10559-019-00119-6": "Perevaryukha 2019",
    "10.2307/1942595": "Royama 1984",
    "10.1111/j.2006.0906-7590.04445.x": "Aukema 2006",
    "10.1093/ae/47.3.160": "Logan Powell 2001",
    "10.1038/s41559-022-01787-y": "Rogers 2022",
}


def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "prior-work-survey"})
    for attempt in range(5):
        try:
            with urllib.request.urlopen(req, timeout=60) as r:
                return json.load(r)
        except Exception as e:  # includes HTTP 429; back off and retry
            wait = 5 * (attempt + 1)
            print(f"  retry after {wait}s: {e}", file=sys.stderr)
            time.sleep(wait)
    raise RuntimeError(f"gave up on {url}")


def bulk_search(query):
    records, token = [], None
    while True:
        url = f"{BASE}/paper/search/bulk?query={urllib.parse.quote(query)}&fields={FIELDS}"
        if token:
            url += f"&token={urllib.parse.quote(token)}"
        r = get(url)
        records.extend(r.get("data") or [])
        token = r.get("token")
        time.sleep(SLEEP)
        if not token:
            return r.get("total", len(records)), records


def chase(doi, direction):
    # direction: "references" (backward) or "citations" (forward)
    key = "citedPaper" if direction == "references" else "citingPaper"
    records, offset = [], 0
    while True:
        url = (f"{BASE}/paper/DOI:{doi}/{direction}"
               f"?fields={FIELDS}&limit=500&offset={offset}")
        r = get(url)
        batch = [row.get(key) for row in (r.get("data") or [])]
        records.extend(p for p in batch if p)
        time.sleep(SLEEP)
        if r.get("next") is None or not batch:
            return records
        offset = r["next"]


def main():
    DERIVED.mkdir(parents=True, exist_ok=True)
    log_rows, n_written = [], 0
    with open(OUT_JSONL, "w") as out:
        for name, q in QUERIES.items():
            total, recs = bulk_search(q)
            log_rows.append({"route": name, "query": q, "retrieved": len(recs),
                             "reported_total": total})
            print(f"{name}: {len(recs)} records")
            for p in recs:
                p["route"] = name
                out.write(json.dumps(p) + "\n")
                n_written += 1
        for doi, label in SEEDS.items():
            for direction in ("references", "citations"):
                recs = chase(doi, direction)
                route = f"chase-{direction}-{label.replace(' ', '_')}"
                log_rows.append({"route": route, "query": f"DOI:{doi}",
                                 "retrieved": len(recs), "reported_total": len(recs)})
                print(f"{route}: {len(recs)} records")
                for p in recs:
                    p["route"] = route
                    out.write(json.dumps(p) + "\n")
                    n_written += 1
    with open(OUT_LOG, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["route", "query", "retrieved",
                                          "reported_total"])
        w.writeheader()
        w.writerows(log_rows)
    print(f"wrote {n_written} raw records to {OUT_JSONL}")


if __name__ == "__main__":
    main()
