"""Compare matched two-circuit JSONL walks, excluding questions and travel from prose."""
from collections import Counter
import gzip
import json
from pathlib import Path
import re

HERE = Path(__file__).parent
DATA = Path('storylisps/.samples/village/continuity')
WORDS = re.compile(r"[^\W\d_]+(?:'[^\W\d_]+)*")
N = 1728


def inspect(mode):
    answers, endings, first_titles = {}, {}, set()
    previous, first_text, seen = None, set(), set()
    words = new_words = familiar = changed = remembered = matches = 0
    events, links = Counter(), Counter()
    objects = local = 0
    with gzip.open(DATA / f'{mode}-final.gz', 'rt') as src:
        for n, line in enumerate(src, 1):
            row = json.loads(line)
            world = row['world']
            assert row['sample'] == n and row['seed'] == 27
            assert row['circuit'] == 1 + (n-1)//N
            if n == N+1:
                assert len(seen) == N
                previous, seen = None, set()
            assert world not in seen
            seen.add(world)
            links[row['connection']] += 1
            events.update(row.get('changes', []))
            replies = [t['reply'] for t in row['turns'] if t['command'].startswith('What solved the problem')]
            if previous:
                assert replies[0] == previous
                matches += 1
            previous = replies[-1]
            if 'return-local-loan' in row['story_events']:
                local += 1
            if row.get('shared_item'):
                assert any(t['command'].startswith('Where did I last see ') and
                           t['reply'].startswith('Visit ') for t in row['turns'])
                objects += 1
            if row.get('familiar'):
                familiar += 1
                assert any(t['command'].startswith('What do I remember about ') and
                           'no earlier' not in t['reply'] for t in row['turns'])
            if n <= N:
                answers[world], endings[world] = previous, row['ending']
                first_titles.add(world)
            else:
                changed += row['ending'] != endings[world]
                if mode == 'persistent':
                    old = next(t['reply'] for t in row['turns'] if t['command'] == 'What happened last time here?')
                    assert old.endswith(answers[world])
                    remembered += 1
            for p in row['story'].split('\n\n'):
                key = ' '.join(p.lower().replace('’', "'").split())
                if n <= N:
                    first_text.add(key)
                else:
                    count = len(WORDS.findall(key))
                    words += count
                    if key not in first_text:
                        new_words += count
    assert n == 2*N and first_titles == seen and len(seen) == N
    return dict(chapters=n, changed_ending_ids=changed, earlier_visits_verified=remembered,
                previous_stop_answers_verified=matches, familiar_entrances=familiar,
                shared_items_recalled=objects, local_returns=local, second_circuit_words=words, words_in_unseen_paragraphs=new_words,
                unseen_percent=round(100*new_words/words, 2), transitions=links, changes=events)


if __name__ == '__main__':
    result = {mode: inspect(mode) for mode in ('fresh', 'persistent')}
    print(json.dumps(result, indent=2))
    (HERE/'comparison.json').write_text(json.dumps(result, indent=2)+'\n')
