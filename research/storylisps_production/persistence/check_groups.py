"""Replay the twelve frozen selections using the revised rules and verify each payoff."""
import argparse
import json
import subprocess
import time
from mixed_walk import HERE, c, main


def check(watch):
    folder = c.b.SAMPLES/"mixed"
    groups = []
    used = set()
    plan = {j["target"]: j for j in c.plan()}
    engine = c.b.digest("".join(f.read_text() for d in [c.b.HERE, c.b.HERE.parent/"adventures"]
                                for f in sorted(d.glob("*.hy"))))
    for i in range(1, 13):
        name = "trial-heard" if i == 1 else f"wave-{i:02d}"
        source = HERE/(name+".json")
        while watch and not source.exists():
            time.sleep(30)
        selection = c.b.read(source)["selection"]
        targets = set(selection["targets"])
        assert len(targets) == 144 and not targets.intersection(used)
        used.update(targets)
        content = [c.live(plan[t]).read_text() for t in sorted(targets)
                   if plan[t]["stage"] != "built-in"]
        key = c.b.digest(engine + c.b.compact(selection) + c.b.compact(content))
        run = f"check-{i:02d}-{key[:10]}"
        path = folder/(run+".json")
        if not path.exists():
            main(run, name, save_to=folder)
        stats = c.b.read(path)["results"]
        trace = json.loads(subprocess.check_output(
            ["hy", str(HERE/"trace_walk.hy"), str(folder/run/"enabled.jsonl.gz")], text=True))
        assert stats["enabled"]["distinct_payoff_targets"] == trace["distinct_targets"]
        trace.pop("first_examples")
        groups.append(dict(selection=source.name, run_sha256=key,
                           results=stats, trace=trace))
        print(i, trace["distinct_targets"], "destinations verified", flush=True)
    assert used == set(plan)
    c.b.save(HERE/"groups.json", groups)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--watch", action="store_true")
    check(parser.parse_args().watch)
