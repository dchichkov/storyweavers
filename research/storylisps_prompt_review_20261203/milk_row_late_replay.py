"""Replay Milk Row's optional lines in the playable episode before closing."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession
from storylisps.village.connected import instance


QUESTIONS = (
    "ask lia about milk row",
    "ask ned about the paper",
    "ask bina about being outside",
    "ask lia about the dairy",
    "ask lia about the tray",
    "ask ned about market walk",
    "ask bina about gravel cross",
    "ask ned about sharing",
    "ask lia what the choice changes",
    "ask bina about listening",
)


def replay(source):
    story = read_world(source, "storylisps.village.worlds.eastgate_milk_row_meeting")
    results = {}
    for ending, route in story.walkthroughs.items():
        stages = {"before close": route[:-1]}
        if ending == "outside-end":
            shown = route.index("show the drawing outside with ned") + 1
            stages["on the outdoor tray"] = route[:shown]
        checks = {}
        for stage, commands in stages.items():
            session = AdventureSession(instance(story.story_type))
            for command in commands:
                session.turn(command)
            assert session.world.ending is None
            holder = session.world.positions[story.paper]
            replies = {question: session.turn(question) for question in QUESTIONS}
            assert all("The story is complete" not in reply for reply in replies.values())
            checks[stage] = {"paper_holder": holder, "replies": replies}
            if stage == "before close":
                session.turn(route[-1])
                assert session.world.ending == session.world.episode.outcomes[ending][0]
                assert "The story is complete" in session.turn(QUESTIONS[0])
        results[ending] = checks
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay(args.source), ensure_ascii=False, indent=2))
