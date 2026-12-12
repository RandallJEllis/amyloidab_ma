"""Run with python3 -m unittest test_phase2 from this directory."""

import math
import sqlite3
import unittest
from pathlib import Path


class EvidenceTest(unittest.TestCase):
    def setUp(self):
        path = Path(__file__).resolve().with_name("evidence.sqlite")
        self.db = sqlite3.connect(path.as_uri() + "?mode=ro", uri=True)
        self.addCleanup(self.db.close)

    def row(self, sql):
        (row,) = self.db.execute(sql)
        return row

    def test_pooling_units(self):
        self.assertEqual(
            self.row(
                "SELECT count(*),count(distinct frozen_unit) FROM families WHERE frozen_unit is not null"
            ),
            (18, 17),
        )
        self.assertEqual(
            self.row(
                "SELECT count(*),count(distinct id),count(distinct drug) FROM paired_trials"
            ),
            (17, 8, 4),
        )
        self.assertEqual(
            self.row(
                "SELECT count(*) FROM paired_trials WHERE decision NOT IN ('placebo_core','frozen')"
            ),
            (0,),
        )

    def test_linkage(self):
        for name in ("cells", "analyses", "contrasts"):
            self.assertEqual(
                self.row(
                    f"SELECT count(*) FROM {name} LEFT JOIN endpoints USING(id,outcome) WHERE endpoints.id IS NULL"
                ),
                (0,),
            )
        self.assertEqual(
            self.row(
                "SELECT count(*) FROM linked_reports WHERE decision='placebo_core' AND trial_link IS NOT NULL"
            ),
            (2,),
        )
        self.assertEqual(
            self.row(
                "SELECT count(*) FROM cells JOIN endpoints USING(id,outcome) WHERE posting='NOT_POSTED'"
            ),
            (0,),
        )

    def test_denominators(self):
        self.assertEqual(
            self.row(
                "SELECT sum(started),sum(treated) FROM allocation WHERE id='NCT05738486'"
            ),
            (843, 842),
        )
        self.assertEqual(
            self.row(
                "SELECT outcome_n,block_n FROM cells WHERE id='NCT01767311' AND outcome='5' AND block='2' AND \"group\"='OG005'"
            ),
            ("152", "84"),
        )
        self.assertEqual(
            self.row(
                "SELECT active_n,comparator_n FROM contrasts WHERE metric='CDR-SB'"
            ),
            (93, 90),
        )

    def test_contrasts(self):
        self.assertEqual(
            self.row(
                "SELECT extra_removal_cl,less_cdr_sb_worsening,cdr_lower,cdr_upper FROM paired_trials WHERE id='NCT03367403'"
            ),
            (85.06, 0.36, -0.12, 0.83),
        )
        self.assertEqual(
            self.row(
                "SELECT count(*) FROM effect_pairs WHERE id='NCT01767311' AND cdr_lower IS NULL"
            ),
            (10,),
        )
        se, delta = self.row(
            "SELECT se,placebo_minus_active FROM study201_uncertainty WHERE month=18 AND outcome='5' AND arm LIKE '%10 mg/kg Biweekly' AND rho=0"
        )
        self.assertAlmostEqual(se, math.hypot(0.213, 0.160))
        self.assertAlmostEqual(delta, 1.499 - 1.102)
        self.assertEqual(
            self.row(
                "SELECT active_minus_standard FROM regimens WHERE metric='ARIA-E' AND visit='76 weeks'"
            ),
            (-8.6,),
        )
