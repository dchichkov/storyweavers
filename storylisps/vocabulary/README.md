# Storylisps vocabulary

[Version 1](v1.tsv) freezes the 4,176 word forms observed in 3,030 offline playthroughs at seed 27. Use it as a reference when comparing samples. Worlds and Luna can still introduce new words during play.

The list counts openings and world replies, including spoken dialogue and answers. It folds case, treats curly and straight apostrophes alike, and keeps forms such as `sail` and `sails` separate. Alphabetic runs may contain internal apostrophes. Hyphens split words. Player commands are excluded.

The TSV gives the total count and counts from each of three sets of runs. Words are ordered by descending total frequency, with ties ordered alphabetically.

| Set of runs | Runs | Examples |
|---|---:|---|
| Linked neighborhood | 1,000 | `boat`, `skiff`, `chart`, `receipt` |
| Standalone Puddles, Pirates, and Library | 300 | `willow`, `treasure`, `sails` |
| All 173 standalone village stories | 1,730 | `thimble`, `shuttle`, `straightedge`, `radishes` |

## A 4,000-word subset

The 4,000 most frequent forms cover 99.985% of the 2,375,974 word occurrences used to build v1. The cut drops 176 uncommon forms, including `ashore`, `straightedge`, and `radishes`. The cutoff falls within a tie at four occurrences.

Another 3,030 runs at seed 28 tested both lists on the same set of stories.

| List | Word occurrences covered | Distinct forms missed |
|---|---:|---:|
| Full v1 | 99.9975% | 43 |
| Top 4,000 | 99.9785% | 177 |

Both lists covered all 537 words in the fresh linked runs. New forms in the wider sample included `paperwork`, `tallied`, and `workshop's`. Keep v1 for general sampling comparisons. Use the top 4,000 when an experiment needs that exact budget. An 8,000-word list would make sense once new worlds or dialogue produce enough words to measure what the larger list buys.

```sh
awk -F '\t' 'NR > 1 && NR <= 4001 {print $1}' storylisps/vocabulary/v1.tsv
```
