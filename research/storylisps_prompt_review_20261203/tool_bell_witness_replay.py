"""Compare what happened on Birch Walk with Tess's reply back at Kite Rise."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession
from storylisps.village.connected import instance


def replay(source):
    story = read_world(source, "storylisps.village.worlds.birchfield_tool_bell_note")
    results = {}
    for ending, route in story.walkthroughs.items():
        session = AdventureSession(instance(story.story_type))
        for command in route[:-1]:
            earlier = session.world
            session.turn(command)
            assert session.world is not earlier, command
        assert session.world.positions[story.message] == story.noel.id
        favor = session.turn("ask edna whether she agreed")
        signal = session.turn("ask noel what the bell means")
        if ending == "finish-carry":
            session.turn("go to kite rise")
        result = {
            "message_holder": session.world.positions[story.message],
            "receiver_location": session.world.positions[story.noel.id],
            "tess_location": session.world.positions[story.tess.id],
            "edna_reply": favor,
            "bell_reply": signal,
            "tess_reply": session.turn("ask tess where the note is"),
            "plan_card": session.turn("look at plan card"),
        }
        if ending == "finish-carry":
            session.turn("go to birch walk")
        session.turn(route[-1])
        assert session.world.ending == ending
        results[ending] = result
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay(args.source), ensure_ascii=False, indent=2))
