"""Summarize Terra's API usage, initial repairs and local publication evidence."""
from collections import Counter
import json
from statistics import median
from .production import OUT, b, LIMIT


def metrics():
    attempts = list(OUT.glob("*/*/attempt-*.json"))
    logs = [b.read(p) for p in attempts]
    completed = [r for r in logs if r["status"] == "completed"]
    results = dict(status=dict(Counter(r["status"] for r in logs)),
                   spent=round(sum(r["reserved_usd"] for r in completed),6),
                   committed=round(sum(r["reserved_usd"] for r in logs),6),limit=LIMIT)
    phases = {}
    for name, pattern in (("initial","0"),("repair","[12]"),("wording","edit*")):
        usage = [b.read(p)["usage"] for p in OUT.glob(f"*/{pattern}/response.json")]
        cache = [u["input_tokens_details"].get("cached_tokens",0) for u in usage]
        checks = [b.read(p)["passed"] for p in OUT.glob(f"*/{pattern}/check.json")]
        sizes = [p.stat().st_size for p in OUT.glob(f"*/{pattern}/draft.hy")]
        phases[name] = dict(responses=len(usage),cached_calls=sum(bool(v) for v in cache),
            cached_tokens=sum(cache),input_tokens=sum(u["input_tokens"] for u in usage),
            output_tokens=sum(u["output_tokens"] for u in usage),
            spend=round(sum(b.cost(u) for u in usage),6),drafts=len(sizes),checked=len(checks),
            passed=sum(checks),median_bytes=median(sizes) if sizes else 0,
            within_target=sum(15000 <= n <= 25000 for n in sizes))
    results.update(phases)
    size = (b.WORLDS/"index.hy").read_text().count("(StoryEntry ")
    word_list = b.SAMPLES/f"published/vocabulary-{size}.txt"
    results["published"] = size
    results["words"] = len(word_list.read_text().splitlines()) if word_list.exists() else None
    releases = [b.read(p) for p in (OUT/"releases").glob("*/release.json") if int(p.parent.name)<=size]
    results["replays"] = {k:sum(r[k] for r in releases) for k in
                          ("routes","tours","distinct","matching_retellings","stories_visited")}
    results["manual"] = [p.parent.parent.name for p in OUT.glob("*/2/check.json")
                         if not b.read(p)["passed"] and not (b.WORLDS/b.filename(p.parent.parent.name)).exists()]
    return results


if __name__ == "__main__":
    result = metrics()
    b.save(OUT/"progress.json",result)
    print(json.dumps(result))
