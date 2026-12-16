"""Release reviewed assignment targets after fresh offline replay and a joint word count."""
import argparse
import fcntl
import json
import subprocess

from . import connection_batch as c

b, m, rb = c.b, c.m, c.rb
AUDIT = m.SAMPLES / "releases"


def words():
    vocabulary = set((rb.REFERENCE/"vocabulary-1728.txt").read_text().splitlines())
    for f in rb.PUBLISHED.glob("*.hy"):
        vocabulary.update(rb.vocabulary(f.read_text()))
    memory_lines = subprocess.check_output(
        ["hy", "-c", '''(import json storylisps.village.memory-rules :as mr storylisps.village.consequences :as effects)
(print (json.dumps (+ (lfor [_ _ branches] (.values (mr.published)) [_ _ line] (.values branches) line)
                      (lfor r (.values (effects.published)) case (.values r.cases)
                            line [case.action case.pending case.payoff case.result] line))))'''],
        cwd=b.ROOT, text=True)
    for line in json.loads(memory_lines):
        vocabulary.update(forms(line))
    return vocabulary


def forms(line):
    return set(rb.WORD.findall(line.lower().replace("’", "'")))


def release(targets, label):
    if not b.SLUG.fullmatch(label):
        raise ValueError("Use a short release name")
    log = AUDIT/(label+".json")
    if log.exists():
        raise ValueError("Already recorded")
    plan = {j["target"]:j for j in c.plan()}
    todo = []
    for target in dict.fromkeys(targets):
        j = plan[target]
        state,p = c.stage(j)
        if state not in ("review","check") or j["kind"] not in (*c.MEMORIES, "gift", *c.cb.KINDS):
            raise ValueError(f"{target} is {state}, expected a reviewed draft")
        if j["stage"] == "review":
            out = rb.OUT if j["kind"] == "gift" else m.OUT
            inputs = b.read(out/"manifest.json")
        else:
            inputs = b.read(p.parent/"0/request.json")
            if inputs["job"] != j:
                raise ValueError("Assignment changed")
        rb.ensure_sources(inputs, [j])
        if j["via"] and inputs["worlds"][j["via"]] != b.digest((b.WORLDS/b.filename(j["via"])).read_text()):
            raise ValueError("Meeting story changed")
        todo.append((j,p))
    if not 1 <= len(todo) <= 10:
        raise ValueError("Release between one and ten targets")
    gifts = [(j,p) for j,p in todo if j["kind"] == "gift"]
    memories = [(j,p) for j,p in todo if j["kind"] in c.MEMORIES]
    effects = [(j,p) for j,p in todo if j["kind"] in c.cb.KINDS]
    if effects:
        c.cb.check(effects)
    if gifts:
        rb.check_batch(gifts)
    if memories:
        c.check_memory(memories)
    before = words()
    after, records = set(before), []
    for j,p in todo:
        text = (p/"draft.hy").read_text()
        check = b.read(p/"check.json")
        if not check["passed"] or check["sha256"] != b.digest(text):
            raise ValueError("Replay failed for "+j["target"])
        if j["kind"] == "gift":
            added = rb.vocabulary(text)
        else:
            added = set.union(*(forms(r[key]) for r in check["replays"]
                                for key in ("action","pending","words","result") if key in r))
        after.update(added)
        records.append(dict(target=j["target"], source=j["source"], kind=j["kind"],
                            branches=len(check["replays"]), sha256=b.digest(text)))
    print(label, len(records), "assignments", len(after), "forms", sorted(after-before),flush=True)
    if len(after) > 6000:
        raise ValueError("Revise vocabulary before publishing")
    for j,p in todo:
        text = (p/"draft.hy").read_text()
        if b.digest(text) != b.read(p/"check.json")["sha256"]:
            raise ValueError("Draft changed during review")
        with c.live(j).open("x") as f:
            f.write(text)
    b.save(log, dict(release=label, assignments=records, vocabulary=len(after), added=sorted(after-before)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("label")
    parser.add_argument("targets", nargs="+")
    args = parser.parse_args()
    c.OUT.mkdir(exist_ok=True, parents=True)
    with (c.OUT/".release.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX | fcntl.LOCK_NB)
        release(args.targets,args.label)
