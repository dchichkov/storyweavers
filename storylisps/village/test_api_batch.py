"""No key or network is used by these tests."""
import asyncio
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import AsyncMock

from . import api_batch as b


class BatchTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.out = Path(self.temp.name)
        self.prefix = "same engine"
        self.manifest = dict(prefix_sha256=b.digest(self.prefix), reasoning="medium")
        self.body = b.request(self.manifest, self.prefix, dict(primary="one"))

    def test_cache_is_shared_by_jobs_and_repairs(self):
        other = b.request(self.manifest, self.prefix, dict(primary="two"), {"error": "failure"})
        for body in (self.body, other):
            self.assertEqual((body["model"], body["service_tier"]), ("gpt-6.1-terra", "flex"))
            self.assertFalse(body["store"])
            self.assertEqual(body["prompt_cache_options"], {"mode": "explicit", "ttl": "30m"})
            self.assertEqual(body["input"][0]["content"][0]["prompt_cache_breakpoint"], {"mode":"explicit"})
        self.assertEqual(self.body["input"][0], other["input"][0])
        self.assertEqual(self.body["prompt_cache_key"], other["prompt_cache_key"])
        self.assertNotEqual(self.body["input"][1], other["input"][1])
        with self.assertRaises(ValueError):
            b.request(self.manifest, "changed", {})

    def test_selection_and_output_paths(self):
        facts = {k: dict(kind="person", fields={}, district=k[0]) for k in ("a1","a2","b1","b2")}
        c = dict(facts=facts, entries={"published":dict(focus="a1")})
        self.assertEqual(set(b.choose(c, 2, 20, None, {"b1"})), {"b2", "a2"})
        for focus in (["a1"], ["a2", "a2"], ["b1"], ["unknown"]):
            with self.assertRaises(ValueError):
                b.choose(c, 1, 20, focus, {"b1"})
        with self.assertRaises(ValueError):
            b.filename("../secrets")

    def test_cost_subtracts_writes_and_cache_reads(self):
        usage = dict(input_tokens=1000, output_tokens=40,
                     input_tokens_details=dict(cached_tokens=800, cache_write_tokens=150))
        self.assertAlmostEqual(b.cost(usage), (50*.5 + 800*.025 + 150*.625 + 40*2.5)/1e6)
        with self.assertRaises(ValueError):
            b.cost(dict(usage, input_tokens=900))

    def test_size_alone_never_requests_a_repair(self):
        from .api_review import assess
        from unittest.mock import patch
        for size in (14400, 20000, 27500):
            report = assess({"worlds": {"a": {"source_bytes": size}}})
            self.assertTrue(report["passed"])
            self.assertEqual("a" in report["size_advisories"], size != 20000)
            path = self.out / "a/0/draft.hy"
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("x" * size)
            b.save(path.parent / "check.json", dict(report, sha256=b.digest(path.read_text())))
            with patch.object(b, "generate") as generate:
                b.repair(self.out, {"jobs":[{"slug":"a"}]}, 3)
                generate.assert_not_called()

    def test_flex_only_and_no_truncated_drafts(self):
        for tier, status in [("default","completed"), ("flex","incomplete")]:
            with self.assertRaises(ValueError):
                b.source_text(dict(model=b.MODEL, service_tier=tier, status=status))

    def test_budget_and_crash_recovery(self):
        client = SimpleNamespace(responses=SimpleNamespace(create=AsyncMock(side_effect=TimeoutError)))
        directory = self.out / "one" / "0"
        def send(out, target, budget):
            return asyncio.run(b.dispatch(client, out, target, self.body, budget))
        with self.assertRaisesRegex(RuntimeError, "budget"):
            send(self.out, directory, .001)
        client.responses.create.assert_not_called()
        with self.assertRaises(TimeoutError):
            send(self.out, directory, 10)
        self.assertEqual(b.budget_used(self.out), b.reservation(self.body))
        with self.assertRaisesRegex(RuntimeError, "unresolved"):
            send(self.out, directory, 10)
        variant = self.out / "rebrief"
        with self.assertRaisesRegex(RuntimeError, "budget"):
            send(variant, variant / "one/0", b.reservation(self.body) * 1.5)
        client.responses.create.assert_awaited_once()

    def test_completed_calls_resume_without_spending_again(self):
        raw = dict(status="completed", model=b.MODEL, service_tier="flex",
                   usage=dict(input_tokens=11, output_tokens=4),
                   output=[dict(type="message", content=[dict(type="output_text", text="(setv x 1)")])])
        client = SimpleNamespace(responses=SimpleNamespace(create=AsyncMock(
            return_value=SimpleNamespace(model_dump=lambda **kwargs: raw))))
        directory = self.out / "story" / "0"
        for _ in range(2):
            response = asyncio.run(b.dispatch(client, self.out, directory, self.body, 10))
            self.assertEqual(b.source_text(response), "(setv x 1)\n")
        client.responses.create.assert_awaited_once()
        self.assertEqual(b.budget_used(self.out), b.cost(raw["usage"]))

    def test_timeout_recovery_reserves_twice_and_reuses_request_id(self):
        client = SimpleNamespace(responses=SimpleNamespace(create=AsyncMock(side_effect=TimeoutError)))
        directory = self.out/"example/0"
        directory.mkdir(parents=True)
        amount = b.reservation(self.body)
        b.save(directory/"attempt-000.json",dict(status="APITimeoutError", request_id="earlier",
               request_sha256=b.digest(b.compact(self.body)),reserved_usd=amount))
        def send(budget, recover):
            return asyncio.run(b.dispatch(client,self.out,directory,self.body,budget,recover_timeout=recover))
        with self.assertRaisesRegex(RuntimeError,"unresolved"):
            send(10,False)
        with self.assertRaisesRegex(RuntimeError,"budget"):
            send(1.5*amount,True)
        client.responses.create.assert_not_called()
        with self.assertRaises(TimeoutError):
            send(10,True)
        headers = client.responses.create.call_args.kwargs["extra_headers"]
        self.assertEqual(headers["Idempotency-Key"],"earlier")
        self.assertAlmostEqual(b.budget_used(self.out),2*amount)

    def test_word_edits_are_limited_to_prose_and_reduce_unknown_forms(self):
        from .api_wording import forms, passages, revised
        source = '(setv key "quietly-1" command "ask quietly about the room" line "She came quietly into the room.")'
        snippets = passages(source, {"quietly"})
        self.assertEqual(len(snippets), 1)
        old = "She came quietly into the room."
        new = "She came into the room."
        for bad in ['She came "into" the room.', "She ran into the room.",
                    "She came into the room 12.", "She came into the room.\\"]:
            self.assertEqual(revised(source, snippets, [dict(id=0, text=bad)], forms(new)), (source, 0))
        self.assertEqual(revised(source, snippets, [dict(id=0, text=new)], forms(new)),
                         (source.replace(old, new), 1))

    def test_editor_keeps_recurring_title_roles(self):
        from .api_wording import forms, passages, revised
        source = '"The mayor sat beside the chair."'
        new = "The leader sat beside the chair."
        self.assertEqual(revised(source, passages(source, {"mayor"}), [dict(id=0, text=new)],
                                 forms(new), "The Mayor's Hat"), (source, 0))
