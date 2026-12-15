"""Offline regression tests for the village production queue."""
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch
from . import production_queue as queue
from . import production_release as release
from . import api_batch as b


class ProductionTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        for mod in (queue, release):
            p = patch.object(mod, "OUT", self.root)
            p.start()
            self.addCleanup(p.stop)
        self.job = dict(slug="test-village-unregistered")

    def save_draft(self, step, words, passed=True):
        folder = self.root/self.job["slug"]/step
        folder.mkdir(parents=True)
        path = folder/"draft.hy"
        source = "x"*28000
        path.write_text(source)
        b.save(folder/"check.json", dict(passed=passed, sha256=b.digest(source),
               audit=dict(added_words=words), size_advisories={self.job["slug"]:len(source)}))
        return path

    def test_size_does_not_trigger_a_new_request(self):
        self.assertEqual(queue.next_step(self.job), "0")
        path = self.save_draft("0",["bird"])
        self.assertEqual(queue.next_step(self.job), "done")
        self.assertEqual(release.candidate(self.job)[0], path)
        path.write_text("changed")
        with self.assertRaises(ValueError):
            release.candidate(self.job)

    def test_repair_and_edit_cannot_change_a_passing_story_unchecked(self):
        self.save_draft("0",[],False)
        self.assertEqual(queue.next_step(self.job), "1")
        original = self.save_draft("1",["smiles","blink"])
        self.assertEqual(queue.next_step(self.job), "edit1")
        self.assertIsNone(release.candidate(self.job))
        edited = self.save_draft("edit1",["blink"])
        self.assertEqual(release.candidate(self.job)[0], edited)
        check = edited.parent/"check.json"
        b.save(check,dict(b.read(check),passed=False))
        self.assertEqual(release.candidate(self.job)[0], original)

    def test_mismatched_memory_fails(self):
        row = dict(stops=[["a",["won",[]]],["b",["lost",[]]]],
                   turns=[dict(command="What solved the problem?",reply=s) for s in ("A","A","B")])
        self.assertEqual(release.tours([row])["matching_retellings"],1)
        row["turns"][1]["reply"] = "B"
        with self.assertRaises(ValueError):
            release.tours([row])

    def test_patch_keeps_a_paragraph_separator_inside_a_hy_string(self):
        source = self.root/"draft.hy"
        source.write_text('"First line.\u2029Next paragraph."\n')
        (self.root/"index.hy").write_text('(setv entries {\n        "x" (StoryEntry "X" "room" "x")})\n')
        slug = self.job["slug"]
        b.save(self.root/"replays.json", {slug:{}})
        report = {"audit":{"worlds":{slug:dict(title="Example",entry_room="road")}}}
        release.render_review(self.root, [(dict(self.job,primary="p"),source)], report, self.root)
        patch_text = (self.root/"village.patch").read_text()
        self.assertIn('@@ -0,0 +1 @@\n+' + source.read_text(), patch_text)

    def test_source_review_is_read_only(self):
        good = self.root/"one.hy"
        good.write_text('(import storylisps.village.catalog [Village]) (setv v (Village) a (v.fact "item"))')
        bad = []
        for n, source in enumerate(['(import os)', '(setv x (open "file"))', '(setv obj.id "new")',
                                    '(defn f [a] (a.__class__))', '(setv a (eval "1"))']):
            path = self.root/f"bad{n}.hy"
            path.write_text(source)
            bad.append(str(path))
        errors = json.loads(subprocess.check_output(["hy","-m","storylisps.village.api_guard",good,*bad]))
        self.assertEqual(set(errors),set(bad))
