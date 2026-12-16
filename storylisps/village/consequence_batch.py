"""Prepare and verify the additional connection types. Only the shared sender spends."""
import json
import re
import subprocess
from . import relay_batch as rb

b = rb.b
KINDS = ("promise","place","report")


def replay(jobs):
    proc = subprocess.run(["hy","-m","storylisps.village.consequence_check"],cwd=b.ROOT,check=True,
                          input="".join(b.compact(j)+"\n" for j in jobs),capture_output=True,text=True)
    rows = [json.loads(line) for line in proc.stdout.splitlines()]
    if len(rows)!=len(jobs):
        raise ValueError("Incomplete consequence replay")
    return rows


def header(j):
    keys = {"place":["detail"],"promise":["actor"],"report":["actor","via","receiver"]}[j["kind"]]
    return "("+j["kind"]+" "+" ".join(json.dumps(j[k]) for k in ["source","target",*keys])


MARKS = (
    "an arrangement of fallen leaves", "a pattern of small stones", "a pair of folded paper shapes",
    "a picture pressed into soft earth", "a pattern made with a spare length of coloured thread",
    "a short row of upright and flat wooden pieces", "a tiny model made of dry sticks",
    "a chalk mark", "a trail of dots made with water", "two ribbons tied together",
)


def bodies(todo):
    from .connection_batch import menu, DIRECTIONS
    cards = replay([j for j,p in todo])
    common = (rb.HERE/"consequence_brief.txt").read_text()+"\nVocabulary\n"+" ".join(
        (rb.REFERENCE/"vocabulary-1728.txt").read_text().split())
    for i,((j,p),card) in enumerate(zip(todo,cards,strict=True)):
        payload = dict(j,header=header(j),approach=DIRECTIONS[i],**menu(card))
        if j["kind"] == "place":
            payload["approach"] = ("Make both versions use "+MARKS[i]+
                ". No chalk unless specifically requested. Keep it simple, safe and out of the way. "
                "Use the actual street name. Do not narrate returning alone to a public entrance.")
        payload["choices_by_target_key"] = {k:dict([next(iter(opts.items()))])
                                            for k,opts in payload["choices_by_target_key"].items()}
        for side in ("source","via","target"):
            if j[side]:
                payload[side+"_hy"] = (b.WORLDS/b.filename(j[side])).read_text()
        yield b.cached_request(dict(model=b.MODEL,service_tier="flex",store=False,
                           reasoning={"effort":"medium"},max_output_tokens=4200),
                           common,payload,"village-consequences-v1")


def expand(text,menu):
    def named(match):
        fields = dict(re.findall(r':(action|pending|payoff|result)\s+("[^"\n]+")',match[2]))
        if len(fields)!=4:
            return match[0]
        return match[1]+" "+" ".join(fields[k] for k in ("action","pending","payoff","result"))+")"
    text = re.sub(r'(\(after\s+"[a-z0-9-]+"\s+"[a-z0-9-]+")((?:\s+:[a-z]+\s+"[^"\n]+"){4}\s*\))',named,text)
    def branch(match):
        key=match[2]
        if key in menu and len(menu[key]) == 1:
            return match[1] + " " + json.dumps(next(iter(menu[key]))) + match[3]
        ends = [end for end, choices in menu.items() if key in choices]
        if key not in menu and len(ends)==1:
            start = match[1][:match.start(2)-match.start()-1]
            return start + json.dumps(ends[0]) + " " + json.dumps(key) + match[3]
        return match[0]
    return re.sub(r'(\(after\s+"[a-z0-9-]+"\s+"([a-z0-9-]+)")((?:\s+"[^"\n]+"){4}\s*\))',branch,text)


def check(todo):
    submissions = []
    for j,p in todo:
        draft = p/"draft.hy"
        menu = json.loads(b.read(p/"request.json")["body"]["input"][1]["content"])["choices_by_target_key"]
        original = draft.read_text()
        text = expand(original,menu)
        if original!=text:
            draft.write_text(text)
        submissions.append(dict(j,text=text))
    for job,(_,p),result in zip(submissions,todo,replay(submissions),strict=True):
        if any(len(r["words"].split()) < 16 or len(r["result"].split()) > 30
               or len(r["action"].split()) < 14 for r in result.get("replays",[])):
            result["error"] = "Check action, payoff and short answer fields for a transposition"
        b.save(p/"check.json",dict(sha256=b.digest(job["text"]),passed="error" not in result,**result))
        print(job["target"],result.get("error","replayed"),flush=True)
