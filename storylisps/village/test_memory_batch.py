"""The memory campaign shares the transport and rates, never the gift campaign's queue."""
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from . import memory_batch as m


class MemoryCampaignTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.jobs = [j for j in m.assignments() if j["source"] in m.PILOTS]
        cls.drafts = [dict(j, text=m.live(j).read_text()) for j in cls.jobs]

    def test_author_revisions(self):
        before, revised = [], []
        for job in self.jobs:
            file = {"dovecote": "flick.hy", "alderbank":"ida.hy", "fernwick":"lena.hy"}[job["source"].split("-")[0]]
            folder = m.SAMPLES/"agents"
            before.append(dict(job,text=(folder/"first"/file).read_text()))
            revised.append(dict(job,text=(folder/file).read_text()))
        result = m.replay(before + revised + self.drafts)
        self.assertEqual(sum("error" in r for r in result[:3]), 2)
        for group in (result[3:6],result[6:]):
            self.assertEqual(sum(len(r["replays"]) for r in group), 7)

    def test_reject_bad_input(self):
        job = self.drafts[0]
        text = job["text"]
        bad = [text+" (print 1)", text.replace("(when-ending", "(import",1),
               text.replace('"choose-', '"missing-',1)]
        self.assertTrue(all("error" in r for r in m.replay([dict(job,text=t) for t in bad])))

    def test_cache_and_menus(self):
        common = m.prefix()
        menus = m.replay(self.jobs)
        bodies = [m.request(common, {**j,**menu},Path("0")) for j,menu in zip(self.jobs,menus,strict=True)]
        self.assertEqual(len({b["prompt_cache_key"] for b in bodies}),1)
        self.assertEqual({b["service_tier"] for b in bodies},{"flex"})
        self.assertEqual({b["model"] for b in bodies},{"gpt-6.1-terra"})
        self.assertTrue(all(len(card["choices_by_target_key"])>=2 for card in menus))
        self.assertTrue(all(b["input"][0]==bodies[0]["input"][0] for b in bodies))

    def test_ingest_publish_and_refuse_overwrite(self):
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp)
            with patch.object(m,"OUT",root/"stage"), patch.object(m,"LIVE",root/"live"):
                m.ingest(self.jobs, m.SAMPLES/"agents")
                self.assertEqual({m.stage(j)[0] for j in self.jobs},{"review"})
                m.publish(self.jobs,m.PILOTS)
                self.assertEqual({m.stage(j)[0] for j in self.jobs},{"live"})
                with self.assertRaises(ValueError):
                    m.publish(self.jobs,m.PILOTS)
