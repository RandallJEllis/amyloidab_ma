"""Rebuild screened records and effect tables offline. Run from build.py."""

import csv
import html
import math
import re
import sqlite3
import tempfile
from collections import Counter, defaultdict
from pathlib import Path


def build(root, read, output):
    inp = root / "inputs"
    raw = root.parent / "reproducibility/data/raw/cochrane/CD016297-study-data"

    def load(table):
        return read(inp / (table + ".csv"))

    def index(rows, key):
        result = {r[key]: r for r in rows}
        assert len(result) == len(rows)
        return result

    trials = index(load("trials"), "id")
    review = index(load("registry_review"), "key")
    assert (
        trials.keys() == review.keys()
        and {r["id"] for r in read(root / "data/registry.csv")} <= trials.keys()
    )
    allocation = load("allocation")
    for n in ("NCT03367403", "NCT01767311", "NCT05108922", "NCT05738486"):
        arms = [r for r in allocation if r["id"] == n]
        started = sum(int(r["started"]) for r in arms)
        enrollment = int(trials[n]["enrollment"])
        if n == "NCT05738486":
            # Registry enrollment includes addenda outside the four-arm core.
            assert (started, enrollment) == (843, 1175)
        else:
            assert started == enrollment
        assert all(0 <= int(r["treated"]) <= int(r["started"]) for r in arms)
    assert (
        sum(
            int(r["started"])
            for r in allocation
            if r["id"] == "NCT03367403" and "Combination" not in r["arm"]
        )
        == 257
    )
    reports = {}
    sources = defaultdict(list)
    for source in ("update", "wide", "extra"):
        for r in load(source):
            k = r["source"] + r["id"]
            if k in reports:
                assert reports[k]["title"] == r["title"]
            reports[k] = r
            sources[k].append(source)
    for r in load("pubmed"):
        k = "MED" + r["id"]
        assert k in reports
        sources[k].append("pubmed")
    assert {
        r["source"] + r["id"] for r in read(root / "data/literature.csv")
    } <= reports.keys()
    doi = [r["doi"].lower() for r in reports.values() if r["doi"]]
    assert len(doi) == len(set(doi))
    papers = index(load("report_review"), "key")
    assert papers.keys() == reports.keys()
    units = read(
        root.parent / "reproducibility/results/extended/tables/trial_annotations.csv"
    )
    # Two EXPEDITION registry IDs belong to a single pooled Cochrane analysis.
    links = {}
    for u in open(raw / "CD016297-included.ris").read().split("ER  -"):
        ns = re.search("NS  - (.*)", u)
        if ns:
            for n in re.findall(r"NCT[0-9]{8}", u):
                links[n] = ns[1].strip()
    links.update(
        NCT03887455="CLARITY AD 2023", NCT00904683="EXPEDITION - EXPEDITION 2 2016"
    )
    assert set(links.values()) == {r["Study"] for r in units}
    assert set(links) == {n for n, r in review.items() if r["decision"] == "frozen"}
    special = index(load("supplement"), "id")
    assert all(review[n]["decision"] == s["decision"] for n, s in special.items())
    screening = []
    families = []
    for n, t in trials.items():
        route = review[n]["decision"]
        s = special.get(n, {})
        families.append(
            [
                n,
                links.get(n, s.get("study", t["title"])),
                route,
                links.get(n),
                t["status"],
                t["enrollment"],
                t["phase"],
                t["updated"],
                t["results_posted"],
                s.get("note"),
                s.get("source", "https://clinicaltrials.gov/study/" + n),
            ]
        )
        screening.append(["CTGOV", n, "registry", route, n, t["title"]])
    for k, r in reports.items():
        p = papers[k]
        assert all(
            n in trials or n == "NCT04640077" for n in p["trial_link"].split("|") if n
        )
        screening.append(
            [
                r["source"],
                r["id"],
                "|".join(sources[k]),
                p["decision"],
                p["trial_link"],
                r["title"],
            ]
        )
    assert all(r[3] and r[3] != "pending" for r in screening)
    output("screening.csv", "source id searches decision trial_link title", screening)
    output(
        "families.csv",
        "id study decision frozen_unit status enrollment phase updated posted note source",
        families,
    )
    counts = Counter(
        ("registry" if r[0] == "CTGOV" else "literature", r[3]) for r in screening
    )
    output(
        "flow.csv",
        "stream decision records",
        [(*k, v) for k, v in sorted(counts.items())],
    )
    historical = []
    ris = (raw / "CD016297-excluded.ris").read_text(encoding="utf-8-sig")
    by_doi = {r["doi"].lower(): k for k, r in reports.items() if r["doi"]}
    references = defaultdict(set)
    for record in ris.split("ER  -"):
        label = re.search("NS  - (.*)", record)
        doi = re.search("DO  - (.*)", record)
        if label and doi and doi[1].strip().lower() in by_doi:
            references[label[1].strip()].add(by_doi[doi[1].strip().lower()])
    for r in read(raw / "CD016297-excluded-study-information.csv"):
        key = r["Study"]
        reason = html.unescape(
            re.sub("<[^>]*>", "", r["Char: Reason for exclusion"])
        ).strip()
        n = key.split()[0]
        if key.startswith(("Salloway 2023", "NCT05108922")):
            n = "NCT05108922"
        if key.startswith("EXPEDITION PRO"):
            n = "NCT02760602"
        if key == "Siemers 2025":
            n = "NCT04931459"
        if key in ("Swanson 2022", "Satlin 2016"):
            n = "NCT01767311"
        if key in ("Pontecorvo 2022", "Shcherbinin 2022"):
            n = "NCT03367403"
        if key == "Cantillon 2024":
            route = "mixed_severity"
        elif n in review:
            route = review[n]["decision"]
        elif reason.startswith("Follow-up"):
            route = "short_or_dose_finding"
        else:
            route = "retain_original_exclusion"
        historical.append(
            [
                key,
                reason,
                n if n in review else "",
                route,
                "|".join(sorted(references[key])),
            ]
        )
    assert len(historical) == 114
    output(
        "historical.csv",
        "record original_reason related_trial family_route matched_reports",
        historical,
    )
    endpoints = {(x["id"], x["outcome"]): x for x in load("endpoints")}
    assert {k[0] for k in endpoints} == {
        n for n, t in trials.items() if t["results_posted"]
    }
    for (n, o), r in endpoints.items():
        assert trials[n]["updated"] == r["updated"]
    cells = defaultdict(list)
    tests = defaultdict(list)
    for name, store in [("cells", cells), ("analyses", tests)]:
        for r in load(name):
            key = r["id"], r["outcome"]
            assert endpoints[key]["selected"] == "True"
            store[key].append(r)
    for n in ("NCT02760602", "NCT03639987"):
        assert set(
            re.findall("=([0-9]+)", endpoints[n, "1"]["participant_counts"])
        ) == {"0"}
    estimates = []
    pairs = []
    sensitivity = []
    for r in read(root.parent / "reproducibility/expansions/data/pet_clinical.csv"):
        (n,) = [n for n, name in links.items() if name.rsplit(" ", 1)[0] == r["study"]]
        pairs.append(
            [
                n,
                r["drug"],
                "pivotal",
                r["clinical_week"] + " weeks",
                r["reduction_cl"],
                -float(r["cdr_md"]),
                -float(r["cdr_high"]),
                -float(r["cdr_low"]),
                "frozen reported",
                "frozen",
                r["clinical_source"],
                r["terminal_source"],
            ]
        )
    for n, spec in [
        (
            "NCT03367403",
            {
                1: "iADRS",
                2: "ADAS-Cog13",
                3: "CDR-SB",
                4: "MMSE",
                5: "ADCS-iADL",
                6: "PET CL",
            },
        ),
        ("NCT05108922", {3: "PET CL", 6: "PET CL", 13: "PET CL"}),
    ]:
        for o, metric in spec.items():
            key = n, str(o)
            (x,) = tests[key]
            a, p = sorted(cells[key], key=lambda r: "Donanemab" not in r["arm"])
            assert "Donanemab" in a["arm"] and "Donanemab" not in p["arm"]
            assert x["ci_percent"] == "95" and x["sides"] == "TWO_SIDED"
            md = float(x["estimate"])
            assert abs(md - (float(a["value"]) - float(p["value"]))) < 0.02
            assert float(x["lower"]) < md < float(x["upper"])
            estimates.append(
                [
                    n,
                    o,
                    metric,
                    endpoints[key]["visit"],
                    a["arm"],
                    p["arm"],
                    a["outcome_n"],
                    p["outcome_n"],
                    md,
                    x["spread"],
                    x["lower"],
                    x["upper"],
                    x["p"],
                    x["method"],
                ]
            )
    tb = {r[2]: r for r in estimates if r[0] == "NCT03367403"}
    c = tb["CDR-SB"]

    def url(n):
        return "https://clinicaltrials.gov/study/" + n + "?tab=results"

    pairs.append(
        [
            c[0],
            "donanemab",
            "monotherapy",
            "76 weeks",
            -tb["PET CL"][8],
            -c[8],
            -float(c[11]),
            -float(c[10]),
            "reported",
            "phase2",
            url(c[0]),
            url(c[0]),
        ]
    )
    n = "NCT01767311"
    for month in (12, 18):
        vals = {}
        for o in ("3", "5"):
            group = {
                r["arm"].split(": ")[1]: r
                for r in cells[n, o]
                if r["block_label"] == f"Change at Month {month}"
            }
            assert len(group) == 6 and endpoints[n, o]["dispersion"] == "Standard Error"
            p = group.pop("Placebo")
            for arm, a in group.items():
                delta = round(float(p["value"]) - float(a["value"]), 5)
                vals[arm, o] = delta
                sa, sp = float(a["spread"]), float(p["spread"])
                for rho in (-1, 0, 0.5, 1):
                    se = math.sqrt(max(0, sa**2 + sp**2 - 2 * rho * sa * sp))
                    sensitivity.append(
                        [
                            n,
                            o,
                            month,
                            arm,
                            a["block_n"],
                            p["block_n"],
                            rho,
                            delta,
                            se,
                            delta - 1.959964 * se,
                            delta + 1.959964 * se,
                        ]
                    )
        for arm in group:
            pairs.append(
                [
                    n,
                    "lecanemab",
                    arm,
                    f"{month} months",
                    vals[arm, "3"],
                    vals[arm, "5"],
                    None,
                    None,
                    "unknown covariance",
                    "shared placebo",
                    url(n),
                    url(n),
                ]
            )
    assert len(pairs) == 17 and len({x[0] for x in pairs}) == 8
    for p in read(root / "paired.csv"):
        (m,) = [
            r
            for r in pairs
            if r[0] == p["id"]
            and r[3] == p["visit"]
            and (r[2] == p["active"] or r[2] == "monotherapy")
        ]
        assert (
            abs(float(m[4]) - float(p["extra_removal_cl"])) < 1e-6
            and abs(float(m[5]) - float(p["less_cdr_sb_worsening"])) < 1e-6
        )
    output(
        "contrasts.csv",
        "id outcome metric visit active comparator active_n comparator_n active_minus_comparator se lower upper p method",
        estimates,
    )
    output(
        "effect_pairs.csv",
        "id drug regimen visit extra_removal_cl less_cdr_sb_worsening cdr_lower cdr_upper interval design clinical_source pet_source",
        pairs,
    )
    output(
        "study201_uncertainty.csv",
        "id outcome month arm arm_n placebo_n rho placebo_minus_active se lower upper",
        sensitivity,
    )
    print(
        len(trials),
        "registrations;",
        len(reports),
        "reports;",
        len(endpoints),
        "endpoints;",
        len(pairs),
        "paired rows",
    )
    # Reconcile the frozen and expanded Study 201 tables at the visit level.
    doses = read(root.parent / "reproducibility/expansions/dose_response/data/arms.csv")
    order = ["placebo", "2.5_q2w", "5_q4w", "5_q2w", "10_q4w", "10_q2w"]
    for num, metric in [("3", "Amyloid PET"), ("5", "CDR-SB")]:
        for a in cells[n, num]:
            if a["block_label"] != "Change at Month 18":
                continue
            arm = order[int(a["group"][2:])]
            (ref,) = [
                r
                for r in doses
                if r["trial"] == "Study 201"
                and r["arm"] == arm
                and r["endpoint"] == metric
            ]
            assert a["block_n"] == ref["n_at_visit"]
            assert float(a["value"]) == float(ref["adjusted_change"])
            assert float(a["spread"]) == float(ref["arm_se"])
    regimen = []
    for o, metric in [("1", "ARIA-E"), ("4", "ARIA-H")]:
        arms = {r["group"]: r for r in cells["NCT05738486", o]}
        for g in ["OG001", "OG002", "OG003"]:
            a, p = arms[g], arms["OG000"]
            regimen.append(
                [
                    a["id"],
                    "24 weeks",
                    metric,
                    "percent",
                    a["arm"],
                    a["value"],
                    p["value"],
                    round(float(a["value"]) - float(p["value"]), 3),
                    url(a["id"]) + "#outcome-" + o,
                ]
            )
    for r in load("regimen76"):
        regimen.append(
            [
                r["id"],
                r["visit"],
                r["endpoint"],
                r["units"],
                "Modified titration",
                r["modified"],
                r["standard"],
                round(float(r["modified"]) - float(r["standard"]), 3),
                r["source"],
            ]
        )
    output(
        "regimens.csv",
        "id visit metric units regimen active standard active_minus_standard source",
        regimen,
    )


def export_sqlite(root, check):
    """SQLite is a derivative. Compare rows, not platform-dependent file bytes."""
    sources = {p.stem: p for p in (root / "inputs").glob("*.csv")}
    for name in (
        "screening",
        "families",
        "flow",
        "historical",
        "contrasts",
        "regimens",
        "study201_uncertainty",
        "effect_pairs",
    ):
        sources[name] = root / (name + ".csv")
    sources["carryover"] = root / "data/decisions.csv"
    pkg = root.parent / "reproducibility"
    sources["frozen_effects"] = pkg / "results/audit/tables/calculation_inputs.csv"
    sources["frozen_matched"] = (
        pkg / "expansions/daily_function/results/matched_effects.csv"
    )
    sources["frozen_doses"] = (
        pkg / "expansions/dose_response/results/dose_contrasts.csv"
    )
    sources["frozen_pet"] = pkg / "expansions/data/pet_clinical.csv"
    path = root / "evidence.sqlite"
    db = sqlite3.connect(":memory:")
    numeric = set(
        "month rho placebo_minus_active active_minus_standard active_minus_comparator extra_removal_cl less_cdr_sb_worsening cdr_lower cdr_upper se lower upper arm_n placebo_n active_n comparator_n".split()
    )
    for table, p in sorted(sources.items()):
        with p.open(encoding="utf-8-sig", newline="") as f:
            reader = csv.reader(f)
            columns = next(reader)
            # Registry cells can contain bounds and text qualifiers. Preserve as text.
            defs = ",".join(
                '"'
                + c
                + '" '
                + (
                    "REAL"
                    if table
                    in ("contrasts", "regimens", "effect_pairs", "study201_uncertainty")
                    and c in numeric
                    else "TEXT"
                )
                for c in columns
            )
            db.execute(f'CREATE TABLE "{table}" ({defs})')
            db.executemany(
                f'INSERT INTO "{table}" VALUES ({",".join("?" for _ in columns)})',
                ([v if v else None for v in r] for r in reader),
            )
    db.executescript("""
        CREATE UNIQUE INDEX trial_pk ON trials(id);
        CREATE UNIQUE INDEX family_pk ON families(id);
        CREATE UNIQUE INDEX endpoint_pk ON endpoints(id,outcome);
        CREATE UNIQUE INDEX cell_pk ON cells(id,outcome,block,category,"group");
        CREATE UNIQUE INDEX report_pk ON screening(source,id);
        CREATE UNIQUE INDEX pair_pk ON effect_pairs(id,regimen,visit);
        CREATE VIEW registry_arms AS
          SELECT e.id,e.outcome,e.title,e.visit,e.role,e.units,e.dispersion,e.population,
                 c.block_label,c.category_label,c.arm,c.outcome_n,c.block_n,c.category_n,
                 c.value,c.spread,c.lower,c.upper,c.comment
          FROM endpoints e JOIN cells c USING(id,outcome);
        CREATE VIEW reports AS
          SELECT DISTINCT source,id,doi,date,title,types,registry_ids,abstract_available FROM wide
          UNION SELECT * FROM "update" UNION SELECT * FROM extra;
        CREATE VIEW linked_reports AS
          SELECT r.*,s.decision,s.trial_link
          FROM reports r JOIN screening s USING(source,id);
        CREATE VIEW paired_trials AS
          SELECT f.study,f.decision,p.* FROM effect_pairs p JOIN families f USING(id);
    """)
    assert db.execute("select count(*) from reports").fetchone() == (464,)
    assert db.execute("select count(*) from linked_reports").fetchone() == (464,)
    assert db.execute("select count(*) from registry_arms").fetchone() == (2017,)
    if check:
        archive = sqlite3.connect(path.as_uri() + "?mode=ro", uri=True)
        assert archive.execute("pragma integrity_check").fetchone() == ("ok",)
        for name in [
            *sources,
            "reports",
            "registry_arms",
            "paired_trials",
            "linked_reports",
        ]:
            sql = f'SELECT * FROM "{name}"'
            assert Counter(db.execute(sql)) == Counter(archive.execute(sql)), name
        archive.close()
    else:
        with tempfile.NamedTemporaryFile(dir=root, delete=False) as tmp:
            archive = sqlite3.connect(tmp.name)
            db.backup(archive)
            archive.close()
        Path(tmp.name).replace(path)
        path.chmod(0o644)
    db.close()
