"""Compare inspecting Ava's cover with checking the paper inside it."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession
from storylisps.village.connected import instance


def replay(source):
    story = read_world(source, "storylisps.village.worlds.fernwick_ava_hat_rain")
    game = AdventureSession(instance(story.story_type))
    route = story.walkthroughs["handoff-end"]
    notice = "notice the rain with ava"
    check = "check the paper with ava"
    question = "what did the rain reach"
    for command in route[: route.index(notice)]:
        assert "There's something to discover" not in game.turn(command)
    before = game.world
    before_answer = game.turn(question)
    premature = game.turn(check)
    assert game.world is before and game.turn(question) == before_answer
    game.turn(notice)
    wet_stage = {
        "rain_answer": game.turn(question),
        "cover_inspection": game.turn("look at paper cover"),
        "bag_holder": game.world.positions[story.bag.id],
        "wet_mark_holder": game.world.positions[story.wet],
    }
    game.turn(check)
    return {
        "opening": game.world.episode.opening,
        "before_rain": before_answer,
        "premature_check": premature,
        "cover_checked_only": wet_stage,
        "paper_checked": game.turn(question),
        "bag_after_paper_check": game.world.positions[story.bag.id],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay(args.source), ensure_ascii=False, indent=2))
