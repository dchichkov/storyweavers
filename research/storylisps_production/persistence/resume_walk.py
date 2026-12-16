"""Check default sampling and checkpoint recovery across separate CLI processes."""
import json
from pathlib import Path
import subprocess
import tempfile


def run(size, worlds, *options):
    args = ["hy", "-m", "storylisps.village.edition", "--seed", "27",
            "--sample", str(size), "--jsonl", *options]
    for name in worlds:
        args.extend(["--world", name])
    data = subprocess.check_output(args, text=True)
    rows = [json.loads(line) for line in data.splitlines()]
    assert len(rows) == size
    return rows


def check(path, worlds, sizes):
    original = run(sum(sizes), worlds)
    resumed = []
    for size in sizes:
        resumed.extend(run(size, worlds, "--state", str(path)))
    for row, other in zip(original, resumed, strict=True):
        assert row == other, (row["sample"], row["world"],
                              [k for k in row if row[k] != other[k]])
    state = json.loads(path.read_text())
    assert len(state["settings"]["stories"]) == (len(worlds) or 1728)
    return dict(stories=len(state["settings"]["stories"]), chunks=sizes,
                identical_chapters=len(resumed), circuits=resumed[-1]["circuit"],
                remembered_visits=sum(bool(x["prior"]) for x in resumed),
                changes=[event for x in resumed for event in x["changes"]])


if __name__ == "__main__":
    route = ["kingfisher-tara-crow-toy-boat", "birchfield-iona-bell-cloth-bag",
             "birchfield-oona-bell-water-bottle", "birchfield-oona-bell-cloth-bag",
             "kingfisher-tara-story-turn"]
    with tempfile.TemporaryDirectory() as tmp:
        sample = check(Path(tmp)/"sample.json", route, [1, 4, 3, 4])
        assert sample["remembered_visits"] == 7
        fresh = run(7, route, "--fresh")
        assert fresh[-1]["circuit"] == 2 and all("prior" not in r for r in fresh)
        full = check(Path(tmp)/"full.json", [], [5, 7])
    print(json.dumps(dict(subset=sample, full_selection=full, fresh_chapters=len(fresh)), indent=2))
