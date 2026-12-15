"""Summarize locally frozen production experiments. Run from repository root with PYTHONPATH=."""
from collections import Counter
from pathlib import Path
from statistics import median
from storylisps.village.production_metrics import metrics
from storylisps.village.production import OUT,b
from storylisps.village.api_wording import trace
from storylisps.village.production_release import PUBLISHED

directory = Path(__file__).resolve().parent
pilot = 0.56214785
result = metrics()
n = result["published"]
catalog = b.context()
entries, facts = catalog["entries"], catalog["facts"]
ids = {row["focus"] for row in entries.values()}
assert n == len(entries) == len(ids) and ids <= facts.keys()
jobs = b.read(OUT/"manifest.json")["jobs"]
published = [j for j in jobs if j["slug"] in entries]
assert n == len(published) + 704
assert all(entries[j["slug"]]["focus"] == j["primary"] for j in published)
summaries = [b.read(p) for p in (OUT/"releases").glob("*/release.json") if int(p.parent.name) <= n]
checksums = {k:v for release in summaries for k,v in release["sha256"].items()}
assert len(checksums) == len(published)
assert sum(r["added"] for r in summaries) == len(published)
sizes = []
changed = []
words = set((PUBLISHED/"vocabulary-704.txt").read_text().splitlines())
raw = set()
copyedits = Counter()
turns = 0
for job in published:
    slug = job["slug"]
    path = b.WORLDS/b.filename(slug)
    sizes.append(path.stat().st_size)
    if b.digest(path.read_text()) != checksums[slug]:
        changed.append(slug)
    home = OUT/slug
    before = next(home/step for step in ("0","1","2") if (home/step/"check.json").exists()
                  and b.read(home/step/"check.json")["passed"])
    raw.update(b.read(before/"check.json")["audit"]["added_words"])
    edit = home/("edit"+before.name)
    if (edit/"changes.json").exists():
        copyedits.update(b.read(edit/"changes.json"))
    if (edit/"replays.json").exists():
        first = trace(b.read(before/"replays.json"))
        assert first == trace(b.read(edit/"replays.json")), slug
        turns += len(first)

def lengths(values):
    return dict(count=len(values),median=median(values),smallest=min(values),largest=max(values),
                under=sum(x<15000 for x in values),in_target=sum(15000<=x<=25000 for x in values),
                over=sum(x>25000 for x in values))
result.update(stories_by_district=dict(sorted(Counter(facts[x]["district"] for x in ids).items())),
              by_kind=dict(Counter(facts[x]["kind"] for x in ids)),
              records_without_story=sorted(facts.keys()-ids),
              production_source=lengths(sizes),post_release_changes=changed,
              entire_edition_source=lengths([(b.WORLDS/b.filename(s)).stat().st_size for s in entries]),
              original_dictionary=len(words),new_forms_before_copyedit=len(raw-words),
              new_forms_published=result["words"]-len(words),copyedit=copyedits,
              unchanged_routes_checked_after_editing=turns,
              pilot_usd=pilot,including_pilot_usd=round(result["spent"]+pilot,6),
              including_uncertain_usd=round(result["committed"]+pilot,6))
if n == 1728:
    assert len(published) == len(jobs) == 1024 and not result["records_without_story"]
    assert set(result["stories_by_district"].values()) == {144}
    assert result["words"] <= 7000 and result["including_uncertain_usd"] <= 50
    assert not result["status"].get("pending")
b.save(directory/f"report-{n}.json",result)
print(n,result["production_source"],changed,result["new_forms_before_copyedit"],result["new_forms_published"])
