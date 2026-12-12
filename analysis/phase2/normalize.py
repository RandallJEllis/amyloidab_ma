"""Reduce the API batches to outcome metadata, cells and posted statistical tests."""

import csv
import json
import re
import sys
from pathlib import Path


def counts(section):
    return {
        c["groupId"]: c["value"]
        for d in section.get("denoms", [])
        if d["units"].lower() == "participants"
        for c in d["counts"]
    }


def normalize(cache, dest):
    endpoints = []
    cells = []
    analyses = []
    seen = set()
    for batch in sorted(cache.glob("batch*.json")):
        for study in json.loads(batch.read_text())["studies"]:
            protocol = study["protocolSection"]
            n = protocol["identificationModule"]["nctId"]
            assert n not in seen
            seen.add(n)
            updated = protocol["statusModule"]["lastUpdatePostDateStruct"]["date"]
            for i, x in enumerate(
                study["resultsSection"]["outcomeMeasuresModule"]["outcomeMeasures"], 1
            ):
                key = [n, i]
                title = x["title"]
                selected = bool(
                    re.search(
                        r"amyloid|ARIA[- ]|\bARIA\b|dementia rating|CDR|ADAS|ADCS|ADCOM|iADRS|daily living|mini.mental|MMSE|integrated alzheimer|centiloid|plaque|tau|assessment scale",
                        title,
                        re.I,
                    )
                )
                den = counts(x)
                endpoints.append(
                    key
                    + [
                        updated,
                        title,
                        x.get("timeFrame"),
                        x["type"],
                        x.get("reportingStatus"),
                        selected,
                        x.get("paramType"),
                        x.get("dispersionType"),
                        x.get("unitOfMeasure"),
                        x.get("populationDescription"),
                        "|".join(g + "=" + str(v) for g, v in den.items()),
                    ]
                )
                if not selected:
                    continue
                groups = {g["id"]: g["title"] for g in x.get("groups", [])}
                for b, block in enumerate(x.get("classes", []), 1):
                    for c, category in enumerate(block.get("categories", []), 1):
                        for m in category["measurements"]:
                            g = m["groupId"]
                            cells.append(
                                key
                                + [
                                    b,
                                    c,
                                    block.get("title"),
                                    category.get("title"),
                                    g,
                                    groups[g],
                                    den.get(g),
                                    counts(block).get(g),
                                    counts(category).get(g),
                                    m.get("value"),
                                    m.get("spread"),
                                    m.get("lowerLimit"),
                                    m.get("upperLimit"),
                                    m.get("comment"),
                                ]
                            )
                for j, a in enumerate(x.get("analyses", []), 1):
                    analyses.append(
                        key
                        + [j, "|".join(a.get("groupIds", []))]
                        + [
                            a.get(k)
                            for k in "statisticalMethod paramType paramValue dispersionType dispersionValue ciPctValue ciNumSides ciLowerLimit ciUpperLimit pValue groupDescription".split()
                        ]
                    )
    assert seen == {
        r["id"]
        for r in csv.DictReader(open("inputs/trials.csv"))
        if r["results_posted"]
    }
    for name, headers, rows in [
        (
            "endpoints",
            "id outcome updated title visit role posting selected parameter dispersion units population participant_counts",
            endpoints,
        ),
        (
            "cells",
            "id outcome block category block_label category_label group arm outcome_n block_n category_n value spread lower upper comment",
            cells,
        ),
        (
            "analyses",
            "id outcome analysis groups method parameter estimate dispersion spread ci_percent sides lower upper p description",
            analyses,
        ),
    ]:
        with (dest / (name + ".csv")).open("x", newline="") as f:
            w = csv.writer(f, lineterminator="\n")
            w.writerow(headers.split())
            w.writerows(sorted(rows))
        print(name, len(rows))


if __name__ == "__main__":
    normalize(*map(Path, sys.argv[1:]))
