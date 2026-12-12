"""Save core-period allocation and exposure separately from endpoint counts."""

import csv
import sys
from search import fetch

ids = "NCT03367403,NCT01767311,NCT05108922,NCT05738486"
d = fetch(
    "https://clinicaltrials.gov/api/v2/studies",
    {"query.id": ids, "fields": "NCTId,ParticipantFlowModule"},
)
rows = []
for s in d["studies"]:
    f = s["resultsSection"]["participantFlowModule"]
    n = s["protocolSection"]["identificationModule"]["nctId"]
    period = f["periods"][0]
    allocation, treated = period["milestones"][:2]
    assert allocation["type"] == "STARTED"
    assert "dose" in treated["type"].lower() or treated["type"] == "Treated"
    for g in f["groups"]:

        def count(m):
            (item,) = [a for a in m["achievements"] if a["groupId"] == g["id"]]
            return int(item["numSubjects"])

        if count(allocation) > 0:
            rows.append(
                [
                    n,
                    period["title"],
                    g["id"],
                    g["title"],
                    count(allocation),
                    count(treated),
                ]
            )
assert len(rows) == 15
with open(sys.argv[1], "x", newline="") as out:
    w = csv.writer(out, lineterminator="\n")
    w.writerow("id period flow_group arm started treated".split())
    w.writerows(sorted(rows))
