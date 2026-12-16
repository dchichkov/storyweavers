"""Offline tests for selective commissioning, compilation, witness checks and review."""
import json
from pathlib import Path
import unittest
from unittest.mock import patch

from . import connection_batch as c
from . import connection_review as editor
from . import connection_campaign as campaign


class CampaignTests(unittest.TestCase):
    def test_partition(self):
        rows = c.plan()
        self.assertEqual(len({j["target"] for j in rows}), 1728)
        self.assertEqual({r["kind"] for r in rows}, {*c.MEMORIES,*c.cb.KINDS,"gift"})
        self.assertEqual([r["target"] for r in c.ordered("witness")[:12]], list(c.briefs()))
        self.assertEqual(len(c.briefs()),12)
        self.assertEqual(len({c.live(j) for j in rows if j["stage"]!="built-in"}),1726)

    def test_compiler_uses_only_unambiguous_keys(self):
        menu = {"finish":{"choice":{}}}
        full = '(when-ending "begin" "finish" "choice" "Some text.")'
        for branch in (full,full.replace('"choice" ',''),full.replace('"finish" ','')):
            self.assertEqual(c.compile_memory(branch,menu),full)
        short = full.replace('"choice" ','')
        self.assertEqual(c.compile_memory(short,{"finish":{"a":{}, "b":{}}}),short)
        self.assertEqual(c.compile_memory(short,{}),short)

    def test_consequence_labels_survive_reordering(self):
        named = '(after "a" "b" :result "done" :pending "wait" :action "start" :payoff "speak")'
        full = '(after "a" "b" "c" "start" "wait" "speak" "done")'
        self.assertEqual(c.cb.expand(named,{"b":{"c":{}}}),full)
        self.assertEqual(c.cb.expand(full,{"b":{"c":{}}}),full)

    def test_all_prototype_paths(self):
        pilots = [c.ordered(k)[0] for k in c.cb.KINDS]
        results = c.cb.replay([dict(j,text=c.live(j).read_text()) for j in pilots])
        self.assertEqual([len(r["replays"]) for r in results],[2,2,4])
        for r in results:
            self.assertTrue(all(x["pending"]!=x["result"] for x in r["replays"]))

    def test_editor_cannot_change_id_or_inject_code(self):
        fields = {"one":"Good afternoon."}
        source = '(when-ending "one" "b" "c" "Good afternoon.")'
        for key,text in [("source","id"),("one",'a" (print 1)'),("one","x\ny")]:
            with self.assertRaises(ValueError):
                editor.revise(source, fields, dict(decision="revise",reason="test",edits=[dict(key=key,text=text)]))
        reply = dict(decision="revise",reason="voice",edits=[dict(key="one",text="Good morning.")])
        self.assertEqual(editor.revise(source,fields,reply),source.replace("afternoon","morning"))

    def test_duplicate_prose_is_scoped_by_gift_field(self):
        text = '(relay "from" "to" :result "Yes." :before "No." :after "Yes.")'
        reply = dict(decision="revise",reason="answer",edits=[dict(key="after",text="Yes, it is.")])
        self.assertEqual(editor.revise(text,{"after":"Yes."},reply),
                         text.replace(':after "Yes."',':after "Yes, it is."'))

    def test_prewrite_does_not_ignore_backlog(self):
        jobs=[dict(target=str(i)) for i in range(12)]
        with patch.object(c,"ordered",return_value=jobs), patch.object(c,"run") as run, \
             patch.object(c,"stage",side_effect=[("review",None)]*11+[("write",None)]+[("live",None)]*12), \
             patch.object(campaign.time,"sleep") as wait:
            self.assertFalse(campaign.prewrite("witness"))
            wait.assert_called_once()
            run.assert_not_called()

    def test_dispatch_slots_shared_across_workers(self):
        import asyncio
        from tempfile import TemporaryDirectory
        async def simulate():
            running=peak=0
            async def one():
                nonlocal running,peak
                async with c.slot():
                    running+=1
                    peak=max(peak,running)
                    await asyncio.sleep(.005)
                    running-=1
            await asyncio.gather(*(one() for _ in range(15)))
            self.assertEqual(peak,10)
        with TemporaryDirectory() as root, patch.object(c,"OUT",Path(root)):
            asyncio.run(simulate())

    def test_flex_and_breakpoint(self):
        jobs = [(r,Path("0")) for r in c.ordered("witness")[:2]]
        requests = list(c.bodies(jobs))
        self.assertEqual(requests[0]["input"][0],requests[1]["input"][0])
        for body in requests:
            self.assertEqual((body["model"],body["service_tier"]),("gpt-6.1-terra","flex"))
            self.assertEqual(body["prompt_cache_options"],{"mode":"explicit","ttl":"30m"})
            self.assertIn("suggestion",json.loads(body["input"][1]["content"]))

    def test_ledger_includes_earlier_pilots(self):
        with patch.object(c.b,"budget_used",side_effect=[.1,.2,2.1]):
            self.assertAlmostEqual(c.spent(),2.4)
