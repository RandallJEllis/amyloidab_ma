"""Archive structured summary statistics without participant data or full text."""

import csv
import json
import sys
from pathlib import Path

from search import fetch

dest = Path(sys.argv[1])
dest.mkdir(exist_ok=True)
ids = [
    r["id"] for r in csv.DictReader(open("inputs/trials.csv")) if r["results_posted"]
]
for i in range(0, len(ids), 6):
    batch = ids[i : i + 6]
    target = dest / ("batch%d.json" % i)
    if target.exists():
        continue
    d = fetch(
        "https://clinicaltrials.gov/api/v2/studies",
        {
            "query.id": ",".join(batch),
            "fields": "NCTId,LastUpdatePostDate,OutcomeMeasuresModule",
            "format": "json",
        },
    )
    assert len(d["studies"]) == len(batch)
    target.write_text(json.dumps(d))
