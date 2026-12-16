"""No live network or API key. Exercise Flex, rejection, replay and publication."""
import asyncio
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import AsyncMock, patch

from . import relay_batch as rb


class RelayCampaignTests(unittest.TestCase):
    def setUp(self):
        folder = TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.out = Path(folder.name)
        self.job = rb.jobs()[0]
        self.draft = rb.live(self.job["source"]).read_text()
        self.path = self.out/self.job["source"]/"0"
        self.cards = {key:{} for key in rb.PILOTS}

    def test_cycle(self):
        plan = rb.jobs()
        self.assertEqual(len(plan), 1728)
        self.assertEqual([j["target"] for j in plan], [j["source"] for j in plan[1:]+plan[:1]])
        self.assertEqual(len(set(j["source"] for j in plan)), 1728)
        self.assertEqual([j["source"] for j in plan[:6]], list(rb.PILOTS))

    def test_payload_and_repair(self):
        common = rb.prefix()
        a = rb.request(common, self.job, self.cards)
        b = rb.request(common, rb.jobs()[1], self.cards, {"error":"bad ending"})
        self.assertEqual(a["input"][0], b["input"][0])
        self.assertEqual(a["prompt_cache_key"], b["prompt_cache_key"])
        self.assertNotEqual(a["input"][1], b["input"][1])
        self.assertEqual(b["prompt_cache_options"], {"mode":"explicit", "ttl":"30m"})
        self.assertEqual(b["service_tier"], "flex")
        self.assertEqual(b["model"], "gpt-6.1-terra")
        self.assertFalse(a["store"])
        self.assertIn("bad ending", b["input"][1]["content"])

    def test_mock_send_and_review(self):
        body = rb.request(rb.prefix(),self.job,self.cards)
        raw = dict(model=rb.b.MODEL,service_tier="flex",status="completed",
                   usage=dict(input_tokens=16000,output_tokens=800,
                              input_tokens_details=dict(cached_tokens=8000)),
                   output=[dict(type="message",content=[dict(type="output_text",text=self.draft)])])
        async def run(budget):
            await rb.send(self.out,[(self.job,self.path)],[body],budget,1)
        call = AsyncMock(return_value=SimpleNamespace(model_dump=lambda **kwargs:raw))
        client = AsyncMock()
        client.__aenter__.return_value = SimpleNamespace(responses=SimpleNamespace(create=call))
        published = self.out/"published"
        published.mkdir()
        with patch("openai.AsyncOpenAI",return_value=client), patch.dict("os.environ",OPENAI_API_KEY="mock"), \
             patch.object(rb,"PUBLISHED",published):
            with self.assertRaisesRegex(RuntimeError,"budget"):
                asyncio.run(run(.00001))
            call.assert_not_called()
            asyncio.run(run(1))
            call.assert_awaited_once()
            self.assertEqual(rb.stage(self.out,self.job)[0],"review")
            self.assertFalse(rb.live(self.job["source"]).exists())
            draft = self.path/"draft.hy"
            draft.write_text(self.draft.replace("oona-bell","wrong-person"))
            self.assertEqual(rb.stage(self.out,self.job)[0],"check")
            rb.check_batch([(self.job,self.path)])
            self.assertEqual(rb.stage(self.out,self.job),("repair",self.path.parent/"1"))
            draft.write_text(self.draft)
            rb.check_batch([(self.job,self.path)])
            manifest = {"jobs":[self.job],"worlds":{s:rb.b.digest((rb.b.WORLDS/rb.b.filename(s)).read_text())
                                                    for s in rb.PILOTS[:2]}}
            rb.publish(self.out,manifest,[self.job["source"]])
            self.assertEqual(rb.live(self.job["source"]).read_text(), self.draft)
            self.assertEqual(rb.stage(self.out,self.job)[0],"live")
