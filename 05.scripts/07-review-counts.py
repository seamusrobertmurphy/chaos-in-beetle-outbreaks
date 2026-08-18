#!/usr/bin/env python3
# HAND-WRITTEN review tooling, not generated from the manuscript. Governed by
# docs/science-superpowers/prior-work/2026-08-17-review-protocol.md. Prints every
# count quoted in the prior-work survey, so no number in that document comes
# from a terminal snippet that was not saved. Re-runnable; reads only.

import collections
import csv
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[1]
DERIVED = ROOT / "02.inputs" / "derived"

# Title terms that make a no-abstract exclusion suspect: the record may be
# relevant and the mechanical screen had nothing but the title to match on.
KEY_TERMS = ["period", "cycle", "oscillat", "outbreak", "synchron", "bifurcat",
             "chaos", "chaotic", "intermitten", "spread", "wave", "beetle",
             "budworm", "insect", "forest", "survey", "feigenbaum", "dynamic"]


def main():
    log = list(csv.DictReader(open(DERIVED / "review-search-log.csv")))
    rows = list(csv.DictReader(open(DERIVED / "review-records.csv")))

    queries = [r for r in log if r["route"].startswith("q")]
    chases = [r for r in log if r["route"].startswith("chase")]
    n_q = sum(int(r["retrieved"]) for r in queries)
    n_c = sum(int(r["retrieved"]) for r in chases)

    print("IDENTIFICATION")
    print(f"  queries run:                        {len(queries)}")
    print(f"  records retrieved by query:         {n_q}")
    print(f"  citation chases run:                {len(chases)}")
    print(f"  records retrieved by chasing:       {n_c}")
    print(f"  total retrieved:                    {n_q + n_c}")
    print(f"  unique after deduplication:         {len(rows)}")
    print(f"  duplicates removed:                 {n_q + n_c - len(rows)}")

    reasons = collections.Counter(r["reason"] for r in rows if r["reason"])
    n_pass = sum(1 for r in rows if r["decision"] == "pass")
    print("\nMECHANICAL SCREEN")
    for k in sorted(reasons):
        print(f"  excluded, {k:<14}          {reasons[k]}")
    print(f"  excluded, total:                    {sum(reasons.values())}")
    print(f"  passed:                             {n_pass}")

    no_abs_pass = sum(1 for r in rows
                      if r["decision"] == "pass" and r["abstract_present"] == "no")
    no_abs_excl = [r for r in rows
                   if r["decision"] == "exclude" and r["abstract_present"] == "no"]
    risky = [r for r in no_abs_excl
             if any(t in r["title"].lower() for t in KEY_TERMS)]
    print("\nKNOWN INCOMPLETENESS")
    print(f"  passed but carrying no abstract:    {no_abs_pass}")
    print(f"  excluded carrying no abstract:      {len(no_abs_excl)}")
    print(f"  of those, relevant term in title:   {len(risky)}")
    print("  (the last group is the screen's blind spot: the vocabulary test had")
    print("   only a title to match on, and a relevant record can be lost there)")

    print("\nPASSED RECORDS BY ROUTE (a record may hold several)")
    by_route = collections.Counter()
    for r in rows:
        if r["decision"] == "pass":
            for route in r["routes"].split(";"):
                by_route[route] += 1
    for k in sorted(by_route):
        print(f"  {k:<36}{by_route[k]}")


if __name__ == "__main__":
    main()
