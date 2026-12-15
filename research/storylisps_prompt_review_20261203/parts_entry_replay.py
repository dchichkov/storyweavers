"""Replay single-visit entry at Brook Cycle Shed through ordinary commands."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession


def probe(source):
    module = read_world(source, "storylisps.village.worlds.parts_entry_replay")
    game = AdventureSession(module.story_type())
    walk = "go to brook cycle shed"
    early_room = game.world.location
    early = game.turn(walk)
    early_blocked = game.world.location == early_room

    game = AdventureSession(module.story_type())
    for command in module.walkthroughs["kind-end"]:
        game.turn(command)
    assert "kind-end" in game.world.story
    game.turn(walk)
    assert game.world.location == module.shed.id
    within = game.turn("go to parts counter")
    assert game.world.location == module.counter.id
    game.turn(walk)
    game.turn("go to brook turn")
    assert game.world.location == module.road.id
    held = dict(game.world.positions)
    repeat = game.turn(walk)
    assert game.world.positions == held
    return {
        "before_invitation": early,
        "entry_without_invitation_blocked": early_blocked,
        "return_within_staff_area": within,
        "return_from_public_street": repeat,
        "entry_after_leaving_blocked": game.world.location == module.road.id,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    print(json.dumps(probe(parser.parse_args().source), indent=2))
