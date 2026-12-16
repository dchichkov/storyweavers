"""Independent Terra Flex editing pass. Only validated prose fields can change."""
import argparse
import fcntl
import json
import re

from . import connection_batch as c
from . import connection_release as release

b, m, rb = c.b, c.m, c.rb
ROOT = c.OUT/"editor"
BRIEF = rb.HERE/"connection_editor.txt"


def request(j,p):
    checked = b.read(p/"check.json")
    original = (p/"draft.hy").read_text()
    if not checked["passed"] or checked["sha256"] != b.digest(original):
        raise ValueError("Use a replayed draft")
    base = (rb.REFERENCE/"vocabulary-1728.txt").read_text().split()
    context = checked["replays"]
    directions = ""
    if j["kind"] == "gift":
        fields = dict(re.findall(r':(item|detail|offer|use|result|question|before|after)\s+"([^"]+)"',original))
        if len(fields)!=8:
            raise ValueError("Unrecognized gift prose")
        job = b.read(p/"request.json")
        raw = json.loads(job["body"]["input"][1]["content"])
        context = dict(draft=original,source=raw["source_state"],target=raw["target_state"])
        directions = """
This is a portable gift. The visitor has returned to the PUBLIC ENTRANCE at the source.
Only the people in present_at_entrance_after_any_ending may speak in the offer. Check it
works after EVERY source ending. Follow the target via key precisely. Use only people
at that ending and show actual transfer of custody to the indicated person. For entrance
leave the object there. Preserve the question and answer distinction, and the exact
meaning of any changes to item names in ALL fields. Rewrite new words listed as forbidden
in every affected field. Use familiar words from the list to describe novel mechanisms.
Don't reuse 'you accept' or 'you take out'. Reject inconsistent ownership and leaked
knowledge. Both scenes can be 45–85 words. No double quotes in replacements.
"""
    elif j["kind"] in c.cb.KINDS:
        fields = {r["source_goal"]+"."+k:r[k] for r in context for k in ("action","pending","words","result")}
        directions = """
This is a persistent consequence. Review action at the previous ending, pending answer,
words at the later choice, then result answer. Each action and payoff should be
20–50 words, and each answer 8–20 words. In place rules, omit all narration of travel,
solitude, quiet, empty streets or who else is there. Never use the phrase "public
entrance". A specific street name or "outside" does the job. For
a report the telling happens at the middle story after ANY of its outcomes. BOTH the
pending answer and the result must identify the teller and listener by their names.
Check that the news was safe to share. For a promise the earlier commitment must be explicitly
accepted and visibly kept at the choice. A place mark is made by the visitor and
can be seen on arrival in the other story. Keep the assigned material. Do not write names
or somebody else's business on a public mark. Nobody watches the visitor leave it.
On arrival people may know its shape, never its history or author by just seeing it.
No unauthorized new knowledge, new locations, or new tools in the later decision.
Do not advance past that choice in result. Eliminate words listed as forbidden if possible.
"""
    else:
        fields = {r["source_goal"]:r["words"] for r in context}
    payload = dict(job=j, fields=fields, context=context,
                   forbidden=sorted(release.forms(" ".join(fields.values()))-set(base)))
    for side in ("source","target","via"):
        if not j[side]:
            continue
        payload[side+"_hy"] = (b.WORLDS/b.filename(j[side])).read_text()
    if j["kind"]=="place":
        old = b.read(p/"request.json")
        original_approach = json.loads(old["body"]["input"][1]["content"])["approach"]
        if "Make both versions" not in original_approach:
            index = [row["target"] for row in c.ordered("place") if row["stage"]!="built-in"][1:].index(j["target"])
            payload["material"] = c.cb.MARKS[index % 10]
            directions += """
The first draft used chalk in all ten stories. Substitute the supplied material in
all fields where practical, keeping the actual geometry and the reason it matters.
Use the name of the actual street in place of 'the public entrance'. Open with
a distinctive detail, never 'Back at the public entrance alone'. Verify that
the payoff is a scene and the result a short historical answer.
"""
    common = BRIEF.read_text()+directions+"\nPreferred words\n"+" ".join(base)
    body = b.cached_request(dict(model=b.MODEL,service_tier="flex",store=False,
                            reasoning={"effort":"medium"},max_output_tokens=3200,
                            text={"format":{"type":"json_object"}}),
                            common,payload,"village-editor-v1")
    return dict(body=body,sha256=checked["sha256"],fields=fields)


def revise(source,fields,reply):
    edits = reply["edits"]
    decision = reply["decision"]
    if (decision not in ("keep","hold","revise") or not isinstance(edits,list)
            or (decision=="revise") != bool(edits) or not isinstance(reply["reason"],str)
            or not reply["reason"].strip()):
        raise ValueError("Invalid editorial response")
    changes = {}
    for e in edits:
        key,text = e["key"],e["text"]
        if (key not in fields or key in changes or not isinstance(text,str) or
            not text.isprintable() or not 1 <= len(text.split()) <= 110 or '"' in text or '\\' in text):
            raise ValueError("Invalid editor field")
        old = json.dumps(fields[key],ensure_ascii=False)
        replacement = json.dumps(text,ensure_ascii=False)
        if source.count(old)!=1:
            # Gifts can use the same sentence for the result and answer.
            match = re.search(r":"+re.escape(key)+r"\s+"+re.escape(old),source)
            if not match or source.count(match[0])!=1:
                raise ValueError("Ambiguous prose substitution")
            replacement = match[0][:-len(old)] + replacement
            old = match[0]
        changes[old] = replacement
    if not changes:
        return source
    return re.sub("|".join(map(re.escape,changes)),lambda x:changes[x[0]],source)


def apply(todo):
    reviewed, changed = [], []
    for j,out in todo:
        p = c.OUT/j["target"]/"0"
        record = b.read(out/"request.json")
        source = (p/"draft.hy").read_text()
        if b.digest(source)!=record["sha256"]:
            raise ValueError("Stale editorial response")
        try:
            reply = json.loads((out/"draft.hy").read_text())
            text = revise(source,record["fields"],reply)
        except (ValueError,KeyError,TypeError) as err:
            reply = dict(decision="hold",reason=str(err),edits=[])
            text = source
        if text != source:
            (out/"original.hy").write_text(source)
            (p/"draft.hy").write_text(text)
            changed.append((j,p))
        reviewed.append((j,p,out,reply))
    if changed:
        kind = changed[0][0]["kind"]
        checker = rb.check_batch if kind=="gift" else c.cb.check if kind in c.cb.KINDS else m.check
        checker(changed)
    for j,p,out,reply in reviewed:
        check = b.read(p/"check.json")
        if not check["passed"]:
            reply = dict(decision="hold",reason="Failed edit: "+check["error"],edits=[])
            (p/"draft.hy").write_text((out/"original.hy").read_text())
            checker([(j,p)])
            check = b.read(p/"check.json")
            if not check["passed"]:
                raise ValueError("Original no longer replays")
        b.save(out/"verdict.json",dict(decision=reply["decision"],reason=reply["reason"],
                sha256=check["sha256"],fields=len(reply["edits"])))
        print(j["target"], reply["decision"], reply["reason"],flush=True)


def batch(kind):
    # A writer can be working on the next ten. Only completed, replayed drafts
    # with no verdict enter editing. Never dispatch two readers of one draft.
    with c.family_lock("editor-"+kind):
        todo, bodies = [], []
        for j in c.ordered(kind):
            out = ROOT/j["target"]
            state,p = c.stage(j)
            if state!="review" or (out/"verdict.json").exists():
                continue
            path = out/"request.json"
            if not path.exists():
                b.save(path,request(j,p))
            record = b.read(path)
            if b.digest((p/"draft.hy").read_text())!=record["sha256"]:
                raise ValueError("Stale draft")
            if record["body"]["model"]!=b.MODEL or record["body"]["service_tier"]!="flex":
                raise ValueError("Must use Terra Flex")
            todo.append((j,out))
            bodies.append(record["body"])
            if len(todo)==10:
                break
        if not todo:
            return False
        c.dispatch(todo,bodies,apply)
        print("cumulative USD",round(c.spent(),6),flush=True)
        return True


def flags(j,p,vocabulary):
    """Hold uncertain edits for a local reader, even if the command replay passed."""
    record = ROOT/j["target"]/"verdict.json"
    if not record.exists():
        return ["unread"]
    verdict = b.read(record)
    check = b.read(p/"check.json")
    if verdict["decision"] not in ("keep","revise") or verdict["sha256"]!=check["sha256"]:
        return ["editor hold or local edit"]
    if j["kind"] == "gift":
        words = rb.vocabulary((p/"draft.hy").read_text())
        return sorted(words-vocabulary)
    seen, issues, words = set(), set(), set()
    actor = (j["receiver"] or j["actor"]).split("-")[0]
    for row in check["replays"]:
        if row["source_goal"] in seen:
            continue
        seen.add(row["source_goal"])
        line = row["words"]
        for key in ("action","pending","words","result"):
            if key in row:
                words.update(release.forms(row[key]))
        if not 15<=len(line.split())<=70:
            issues.add("length")
        if actor and not re.search(r"\b"+re.escape(actor)+r"\b",line,re.I):
            issues.add("check speaker")
        if line.lower().startswith(("you remember","you recall")):
            issues.add("generic opening")
    return sorted(issues | (words-vocabulary))


def release_checked(kind):
    """Use a second lock to serialize changes to the live vocabulary."""
    with (c.OUT/".release.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX)
        vocabulary = release.words()
        approved = []
        for j in c.ordered(kind):
            state,p = c.stage(j)
            if state!="review":
                continue
            issues = flags(j,p,vocabulary)
            if not issues:
                approved.append(j["target"])
            elif issues!=["unread"]:
                print("hold",j["target"],issues,flush=True)
            if len(approved)==10:
                break
        if not approved:
            return 0
        label = kind+"-checked-"+b.digest(" ".join(approved))[:12]
        release.release(approved,label)
        return len(approved)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind",choices=(*c.MEMORIES,"gift",*c.cb.KINDS))
    parser.add_argument("--batches",type=int,choices=range(1,11),default=1)
    parser.add_argument("--release-checked",action="store_true",help="Run offline publication checks only")
    args = parser.parse_args()
    for _ in range(args.batches):
        if not (release_checked(args.kind) if args.release_checked else batch(args.kind)):
            break
