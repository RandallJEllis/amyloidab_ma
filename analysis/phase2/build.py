"""Offline screening inventory and descriptive randomized arm differences."""

import csv
import hashlib
import sys
from decimal import Decimal
from io import StringIO
from pathlib import Path

import database

if not __debug__:
    raise RuntimeError("Run without -O so validation checks are enabled")

root = Path(__file__).resolve().parent
data = root / "data"


def read(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def output(name, header, rows):
    buf = StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(header.split())
    w.writerows(rows)
    path = root / name
    if "--check" in sys.argv:
        if path.read_bytes() != buf.getvalue().encode():
            raise ValueError(name)
    else:
        path.write_bytes(buf.getvalue().encode())


sources = sorted(data.glob("*.csv")) + sorted((root / "inputs").glob("*.csv"))
output(
    "checksums.csv",
    "file sha256",
    [
        (p.relative_to(root).as_posix(), hashlib.sha256(p.read_bytes()).hexdigest())
        for p in sources
    ],
)
raw = root.parent / "reproducibility/data/raw/cochrane/CD016297-study-data"
pending = {
    r["Study"]
    for status in ["ongoing", "awaiting"]
    for r in read(raw / f"CD016297-{status}-study-information.csv")
}
decisions = read(data / "decisions.csv")
assert len(pending) == 8 and pending <= {r["source_record"] for r in decisions}
registry = read(data / "registry.csv")
ids = {r["id"]: r for r in registry}
assert len(ids) == len(registry) == 83
cells = read(data / "outcomes.csv")
assert all(r["updated"] == ids[r["id"]]["updated"] for r in cells)
assert all(not r["value"] for r in cells if r["reporting_status"] == "NOT_POSTED")


def diff(nct, outcome, visit, control, active, units):
    rows = [
        r
        for r in cells
        if r["id"] == nct
        and r["outcome"] == str(outcome)
        and r["class"] == visit
        and r["reporting_status"] == "POSTED"
    ]

    def val(arm):
        (r,) = [r for r in rows if r["arm"].split(": ")[-1] == arm]
        assert r["units"].lower() == units
        return Decimal(r["value"])

    return val(control) - val(active)


pairs = []
n = "NCT03367403"


def tb(o, u):
    return diff(n, o, "", "Placebo", "Donanemab Monotherapy (Donanemab-M)", u)


pairs.append(
    [
        n,
        "76 weeks",
        "Donanemab",
        tb(6, "centiloids"),
        tb(3, "score on a scale"),
        "placebo",
    ]
)
for month in (12, 18):
    for dose in [
        "2.5 mg/kg Biweekly",
        "5 mg/kg Monthly",
        "5 mg/kg Biweekly",
        "10 mg/kg Monthly",
        "10 mg/kg Biweekly",
    ]:
        arm = "Lecanemab " + dose

        def lec(o, u):
            return diff("NCT01767311", o, f"Change at Month {month}", "Placebo", arm, u)

        pairs.append(
            [
                "NCT01767311",
                f"{month} months",
                arm,
                lec(3, "centiloids"),
                lec(5, "score on a scale"),
                "shared placebo",
            ]
        )
assert pairs[0][3:5] == [Decimal("85.06"), Decimal("0.36")]
assert len({row[0] for row in pairs}) == 2
assert len({tuple(row[:3]) for row in pairs}) == len(pairs) == 11
assert all(row[-1] == "shared placebo" for row in pairs if row[0] == "NCT01767311")
output(
    "paired.csv",
    "id visit active extra_removal_cl less_cdr_sb_worsening comparator",
    pairs,
)

database.build(root, read, output)
database.export_sqlite(root, "--check" in sys.argv)
