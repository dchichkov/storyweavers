"""Verify the connector census and a full continuous walk from the repo root.

PYTHONPATH=. .venv/bin/python research/storylisps_production/relay_pilot.py
"""
from collections import Counter
import json
from pathlib import Path
import subprocess
from storylisps.village import relay_batch as r


def main():
    root = r.b.SAMPLES/"relay-test"
    root.mkdir(parents=True,exist_ok=True)
    worlds = r.b.read(r.REFERENCE/"audit-1728.json")["worlds"]
    with (root/"cards.jsonl").open("w") as f:
        subprocess.run(["hy","-m","storylisps.village.relay_check"],check=True,stdout=f,
                       text=True,input="".join(json.dumps(k)+"\n" for k in worlds))
    with (root/"long.jsonl").open("w") as f:
        subprocess.run(["hy","-m","storylisps.village.edition","--sample","1729","--seed","27","--jsonl"],
                       check=True,stdout=f)
    report(root)


def report(root):
    worlds = r.b.read(r.REFERENCE/"audit-1728.json")["worlds"]
    cards = list(map(json.loads, (root/"cards.jsonl").open()))
    assert [c["title"] for c in cards] == [w["title"] for w in worlds.values()]
    seen, kinds, last, memories = set(), Counter(), None, 0
    for n,line in enumerate((root/"long.jsonl").open(),1):
        row = json.loads(line)
        assert row["sample"] == n and row["seed"] == 27 and row["ending"]
        if n == len(worlds)+1:
            assert row["circuit"] == 2 and row["connection"] == "start"
            continue
        assert row["world"] not in seen and row["circuit"] == 1
        seen.add(row["world"])
        kinds[row["connection"]] += 1
        answers = [t["reply"] for t in row["turns"] if t["command"].startswith("What solved the problem")]
        if last:
            assert answers[0] == last
            memories += 1
        last = answers[-1]
    assert seen == worlds.keys() and n == len(worlds)+1
    queue = r.jobs()
    pilots = r.replay([dict(j,text=r.live(j["source"]).read_text()) for j in queue[:5]])
    assert all(len(v["replays"])==2 for v in pilots)
    words = set((r.REFERENCE/"vocabulary-1728.txt").read_text().splitlines())
    added = set.union(*(r.vocabulary(r.live(s).read_text()) for s in r.PILOTS[:5]))-words
    result = dict(seed=27, first_circuit=len(seen), next_circuit_at=n, transitions=dict(kinds),
                  memories_checked=memories, assignments=len(queue),
                  cross_district=sum(j["source"].split("-")[0]!=j["target"].split("-")[0] for j in queue),
                  ordinary_endings=sum(len(c["endings"]) for c in cards),
                  no_common_entrance_actor=sum(not c["present_at_entrance_after_any_ending"] for c in cards),
                  no_final_actor=[c["title"] for c in cards if not any(e["people"] for e in c["endings"].values())],
                  pilot_added_words=sorted(added), pilots=pilots)
    Path(__file__).with_name("relay-pilot.json").write_text(json.dumps(result,indent=2)+"\n")
    print({k:v for k,v in result.items() if k!="pilots"})


if __name__=="__main__":
    main()
