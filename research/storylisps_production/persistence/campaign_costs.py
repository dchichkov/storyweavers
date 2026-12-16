"""Summarize the local Flex ledger without publishing requests, IDs or responses."""
from collections import Counter, defaultdict
from pathlib import Path
import json

from storylisps.village import connection_campaign as campaign

c = campaign.c
b = c.b


def dialogue_samples():
    """Use request order, independent of when the editor happened to finish."""
    versions = defaultdict(list)
    for j in c.plan():
        if j["kind"] != "witness" or j["stage"] == "built-in":
            continue
        folder = c.OUT/j["target"]/"0"
        prompt = b.read(folder/"request.json")["body"]["input"][0]["content"]
        prompt = json.dumps(prompt)
        label = ("exchange" if "Vary conversation length" in prompt else
                 "discourage_questions" if "last reading" in prompt else "earlier")
        lines = [r["words"] for r in b.read(folder/"check.json")["replays"]]
        started = b.read(folder/"attempt-000.json")["started"]
        versions[label].append((started, j["target"], lines))
    samples = {}
    for label, jobs in versions.items():
        rows = sorted(jobs)[-80:] if label == "earlier" else sorted(jobs)[:80]
        lines = [line for _, _, words in rows for line in words]
        samples[label] = dict(targets=[t for _, t, _ in rows], lines=len(lines),
                              with_questions=sum("?" in s for s in lines),
                              final_questions=sum(s.endswith(("?", "?’")) for s in lines))
    return samples


def summarize():
    stages = defaultdict(Counter)
    total = Counter()
    attempts = Counter()
    reserved = 0
    kinds = {j["target"]: j["kind"] for j in c.plan()}
    for root, pilot in ((c.m.OUT, "owner"), (c.rb.OUT, "gift"), (c.OUT, None)):
        for file in root.rglob("attempt-*.json"):
            attempt = b.read(file)
            status = attempt["status"]
            attempts[status] += 1
            if status not in {"completed", "incomplete", "flex_unavailable"}:
                reserved += attempt["reserved_usd"]
        for file in sorted(root.rglob("response.json")):
            raw = b.read(file)
            parts = file.relative_to(root).parts
            if pilot:
                label = "pilot/" + pilot
            elif parts[0] == "editor":
                label = "editor/" + kinds[parts[1]]
            else:
                label = "author/" + kinds[parts[0]]
            assert raw["service_tier"] == "flex" and raw["model"].startswith(b.MODEL)
            usage = raw["usage"]
            details = usage["input_tokens_details"]
            cached = details["cached_tokens"]
            written = details.get("cache_write_tokens", usage["input_tokens"] - cached)
            row = dict(responses=1, incomplete=int(raw["status"] != "completed"),
                       prefix_hits=int(cached > 0), input_tokens=usage["input_tokens"],
                       cached_tokens=cached, cache_write_tokens=written,
                       output_tokens=usage["output_tokens"], usd=b.cost(usage))
            stages[label].update(row)
            total.update(row)
    for row in [total, *stages.values()]:
        row["usd"] = round(row["usd"], 9)
    decisions = Counter(b.read(path)["decision"] for path in
                        campaign.editor.ROOT.glob("*/verdict.json"))
    return dict(model=b.MODEL, tier="flex", rates_per_million=b.RATES,
                cap_usd=c.CAP, total=total, by_stage=dict(sorted(stages.items())),
                editor_decisions=decisions, attempts=attempts,
                unresolved_reservations_usd=round(reserved, 9),
                including_reservations_usd=round(total["usd"] + reserved, 9))


if __name__ == "__main__":
    report = campaign.report()
    costs = summarize()
    assert report["live"] == 1728 and report["responses"] == costs["total"]["responses"]
    assert costs["attempts"].get("pending", 0) == 0
    assert abs(report["committed_usd"] - costs["including_reservations_usd"]) < 1e-6
    assert costs["including_reservations_usd"] <= c.CAP
    costs["dialogue_samples"] = dialogue_samples()
    b.save(Path(__file__).with_name("campaign-costs.json"), costs)
    print(costs["total"])
