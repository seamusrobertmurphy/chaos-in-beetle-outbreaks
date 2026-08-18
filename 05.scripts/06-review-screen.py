#!/usr/bin/env python3
# HAND-WRITTEN review tooling, not generated from the manuscript. Governed by
# docs/science-superpowers/prior-work/2026-08-17-review-protocol.md. Applies the
# protocol's mechanical screening criteria to review-search.jsonl and writes
# 02.inputs/derived/review-records.csv with one row per unique record, its
# decision and its exclusion reason. Judgement criteria are NOT applied here;
# records passing this screen go to the reading stage.

import csv
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[1]
DERIVED = ROOT / "02.inputs" / "derived"
IN_JSONL = DERIVED / "review-search.jsonl"
OUT_CSV = DERIVED / "review-records.csv"

NOT_RESEARCH = re.compile(
    r"^(correction|corrigendum|erratum|editorial|retraction|reply to|"
    r"comment on|response to|in memoriam|book review)\b", re.I)

DYN_TERMS = ["period", "cycle", "cyclic", "oscillat", "outbreak", "dynamic",
             "chaos", "chaotic", "bifurcat", "intermitten", "synchron",
             "spectral", "time series", "time-series", "surrogate",
             "feigenbaum", "aerial survey", "aerial detection",
             "overview survey", "sketch map", "population"]

ECO_TERMS = ["insect", "beetle", "budworm", "moth", "forest", "tree",
             "population", "ecolog", "species", "pest", "plankton", "animal",
             "vegetat", "pine", "spruce", "fir", "larch", "host", "predator",
             "prey", "epidemi", "fish", "rodent", "vole", "lemming", "aphid",
             "defoliat"]

METHODS_TERMS = ["surrogate", "time series", "time-series", "spectral",
                 "period doubling", "period-doubling", "intermitten",
                 "nonlinear", "lyapunov"]

COLLISION_TERMS = ["cardiac", "patient", "clinical", "neuron", "laser",
                   "plasma", "semiconductor", "circuit", "reactor",
                   "combustion", "river channel", "financ", "stock market"]


def norm_title(t):
    return re.sub(r"[^a-z0-9]+", " ", (t or "").lower()).strip()


def decide(text, title, routes):
    if NOT_RESEARCH.search(title or ""):
        return "exclude", "not-research"
    if not any(t in text for t in DYN_TERMS):
        return "exclude", "no-dynamics"
    if not any(t in text for t in ECO_TERMS):
        if any(r.startswith("q2") for r in routes) and \
                any(t in text for t in METHODS_TERMS):
            return "pass", ""
        if any(t in text for t in COLLISION_TERMS):
            return "exclude", "off-topic"
        return "exclude", "not-ecology"
    return "pass", ""


def main():
    seen, order = {}, []
    n_raw = 0
    with open(IN_JSONL) as f:
        for line in f:
            p = json.loads(line)
            n_raw += 1
            doi = (p.get("externalIds") or {}).get("DOI", "")
            key = ("doi:" + doi.lower()) if doi else \
                  ("title:" + norm_title(p.get("title")))
            if key in seen:
                seen[key]["routes"].add(p["route"])
            else:
                seen[key] = {"doi": doi, "title": p.get("title") or "",
                             "year": p.get("year") or "",
                             "venue": p.get("venue") or "",
                             "citations": p.get("citationCount") or 0,
                             "abstract": p.get("abstract") or "",
                             "routes": {p["route"]}}
                order.append(key)
    n_dup = n_raw - len(order)

    counts = {}
    with open(OUT_CSV, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["doi", "title", "year", "venue", "citations", "routes",
                    "abstract_present", "decision", "reason"])
        for key in order:
            r = seen[key]
            text = (r["title"] + " " + r["abstract"]).lower()
            year_ok = (not r["year"]) or (1960 <= int(r["year"]) <= 2026)
            if not year_ok:
                decision, reason = "exclude", "off-topic"
            else:
                decision, reason = decide(text, r["title"], r["routes"])
            counts[reason or "pass"] = counts.get(reason or "pass", 0) + 1
            w.writerow([r["doi"], r["title"], r["year"], r["venue"],
                        r["citations"], ";".join(sorted(r["routes"])),
                        "yes" if r["abstract"] else "no", decision, reason])

    print(f"raw records: {n_raw}")
    print(f"unique records: {len(order)}  (duplicates removed: {n_dup})")
    for k in sorted(counts):
        print(f"  {k}: {counts[k]}")


if __name__ == "__main__":
    main()
