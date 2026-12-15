"""Ask Hal the same optional questions before the choice and just before each scene closes."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession
from storylisps.village.connected import instance


MODULE = "storylisps.village.worlds.fernwick_register_three_turns"
QUESTIONS = (
    "ask hal about the existing count",
    "ask hal about clearing",
    "ask hal about the later counters",
    "look at practice page",
)


def replay(source):
    story = read_world(source, MODULE)
    results = {}
    for ending, route in story.walkthroughs.items():
        start = route.index("ask hal about the two records") + 1
        by_phase = {}
        for phase, commands in (("before choice", route[:start]), ("after the new arrangement", route[:-1])):
            session = AdventureSession(instance(story.story_type))
            for command in commands:
                session.turn(command)
            by_phase[phase] = {question: session.turn(question) for question in QUESTIONS}
            if phase == "after the new arrangement":
                session.turn(route[-1])
                assert session.world.ending == session.world.episode.outcomes[ending][0]
        results[ending] = by_phase
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay(args.source), ensure_ascii=False, indent=2))
