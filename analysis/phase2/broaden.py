"""Network acquisition. Output to a new directory. Keep abstracts in temporary cache only."""

import csv
import re
import sys
from pathlib import Path

from search import fetch, literature, registry, terms

more = " OR ".join(
    "SHR-1707 SHR1707 ACU-193 GSK933776 ponezumab AAB-001 R1450 MABT5102A LY2062430 LY2599666 LY2811376 RO7126209 ABBV-916 ABBV916 MEDI1814 SAR228810 GSK4527226 PRX012 BMS-986446 UB-311 BAT4406F PMN310 ALZ-101".split()
)
names = terms + " OR " + more
classq = '("amyloid" AND ("monoclonal antibody" OR "monoclonal antibodies"))'
epmc = f'(TITLE_ABS:({names}) OR TITLE_ABS:{classq}) AND TITLE_ABS:alzheimer* AND (PUB_TYPE:"Randomized Controlled Trial" OR (TITLE_ABS:(random* OR placebo) AND TITLE_ABS:(phase OR double-blind))) AND FIRST_PDATE:[1900-01-01 TO 2026-12-12]'
pub = (
    "("
    + " OR ".join('"' + x + '"[tiab]' for x in names.split(" OR "))
    + ' OR (amyloid[tiab] AND antibodies, monoclonal[mh])) AND Alzheimer*[tiab] AND (randomized controlled trial[pt] OR clinical trial[pt]) AND ("1900/01/01"[dp] : "2026/12/12"[dp])'
)


def save(name, fields, rows):
    with (dest / (name + ".csv")).open("x", newline="", encoding="utf8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(fields.split())
        w.writerows(sorted(rows))


def collect(what):
    if what == "ct":
        d = fetch(
            "https://clinicaltrials.gov/api/v2/studies",
            {
                **registry,
                "query.intr": names + ' OR "anti-amyloid" OR "anti-Abeta"',
                "fields": registry["fields"]
                + ",InterventionName,PrimaryOutcomeMeasure,SecondaryOutcomeMeasure,OfficialTitle,SecondaryId",
            },
        )
        assert len(d["studies"]) == d["totalCount"]
        rows = []
        for s in d["studies"]:
            p = s["protocolSection"]
            i = p["identificationModule"]
            j = p["statusModule"]
            k = p["designModule"]
            def date(key):
                return j.get(key + "Struct", {}).get("date", "")
            outcomes = p.get("outcomesModule", {})
            rows.append(
                [
                    i["nctId"],
                    i["briefTitle"],
                    j["overallStatus"],
                    date("lastUpdatePostDate"),
                    date("primaryCompletionDate"),
                    date("resultsFirstPostDate"),
                    "|".join(k.get("phases", [])),
                    k.get("enrollmentInfo", {}).get("count", ""),
                    "|".join(
                        x["name"] for x in p["armsInterventionsModule"]["interventions"]
                    ),
                    i.get("officialTitle", ""),
                    "|".join(x["measure"] for a in outcomes.values() for x in a),
                ]
            )
        save(
            "trials",
            "id title status updated primary_completion results_posted phase enrollment interventions official endpoints",
            rows,
        )
    elif what == "pub":
        d = fetch(
            "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi",
            {"db": "pubmed", "retmode": "json", "retmax": 5000, "term": pub},
        )["esearchresult"]
        assert len(d["idlist"]) == int(d["count"]) > 0
        save("pubmed", "id", [[x] for x in d["idlist"]])
    else:
        q = {"wide": epmc, "update": literature}.get(what)
        if what == "extra":
            ids = set(x["id"] for x in csv.DictReader(open(dest / "pubmed.csv")))
            for f in ("wide", "update"):
                ids -= set(x["id"] for x in csv.DictReader(open(dest / (f + ".csv"))))
            q = "SRC:MED AND EXT_ID:(" + " OR ".join(sorted(ids)) + ")"
            if not ids:
                return
        rows = []
        cursor = "*"
        while True:
            d = fetch(
                "https://www.ebi.ac.uk/europepmc/webservices/rest/search",
                {
                    "query": q,
                    "format": "json",
                    "pageSize": 200,
                    "cursorMark": cursor,
                    "resultType": "core",
                },
            )
            for x in d["resultList"]["result"]:
                abst = x.get("abstractText", "")
                (cache / (x["source"] + x["id"] + ".txt")).write_text(abst)
                rows.append(
                    [
                        x["source"],
                        x["id"],
                        x.get("doi", ""),
                        x.get("firstPublicationDate", ""),
                        x.get("title", ""),
                        "|".join(x.get("pubTypeList", {}).get("pubType", [])),
                        "|".join(sorted(set(re.findall("NCT[0-9]{8}", abst)))),
                        bool(abst),
                    ]
                )
            if len(rows) >= d["hitCount"]:
                break
            assert cursor != d["nextCursorMark"]
            cursor = d["nextCursorMark"]
        assert len(rows) == d["hitCount"]
        save(
            what, "source id doi date title types registry_ids abstract_available", rows
        )


if __name__ == "__main__":
    dest, cache = map(Path, sys.argv[1:3])
    for p in (dest, cache):
        p.mkdir(exist_ok=True)
    collect(sys.argv[3])
