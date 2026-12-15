"""Check ordinary drop and travel during Ari's temporary invitation."""

import argparse
import json
from pathlib import Path

from replay import read_world
from storylisps.adventures.runtime import AdventureSession
from storylisps.village.connected import instance


def replay(source):
    story = read_world(source, "storylisps.village.worlds.birchfield_ari_hat_invitation")
    route = story.walkthroughs["cloth-end"]

    def at_stage(command):
        session = AdventureSession(instance(story.story_type))
        for step in route[: route.index(command) + 1]:
            session.turn(step)
        return session

    with_hat = at_stage("hold the hat for ari")
    holder_before = with_hat.world.positions[story.hat.id]
    drop_hat = with_hat.turn("drop rain hat")
    holder_after = with_hat.world.positions[story.hat.id]
    after_drop = with_hat.turn("unfold the cloth with noel")

    leaving = at_stage("hold the hat for ari")
    location_before = leaving.world.location
    exit_reply = leaving.turn("go to orchard bank")

    with_cloth = at_stage("hold the cloth open with noel")
    drop_cloth = with_cloth.turn("drop soft cloth")
    return {
        "hat_holder_before_drop": holder_before,
        "drop_hat": drop_hat,
        "hat_holder_after_drop": holder_after,
        "next_dialogue": after_drop,
        "room_before_leaving_with_hat": location_before,
        "leave_with_hat": exit_reply,
        "room_after_leaving_with_hat": leaving.world.location,
        "drop_cloth": drop_cloth,
        "cloth_holder_after_drop": with_cloth.world.positions[story.cloth],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay(args.source), ensure_ascii=False, indent=2))
