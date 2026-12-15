"""Run a player-facing probe against a saved or current Hy module.

Use the Python environment that runs Hy. The source path may be outside the repository.
"""

import argparse
import hashlib
import importlib.util
import json
import sys
from importlib.machinery import SourceFileLoader
from pathlib import Path
from unittest.mock import patch

import hy

from storylisps.village import edition
from storylisps.village.edition_audit import audit, checked_turn
from storylisps.village.worlds.index import StoryEntry


def read_world(path, package_name):
    loader = SourceFileLoader(package_name, str(path))
    spec = importlib.util.spec_from_file_location(package_name, path, loader=loader)
    module = importlib.util.module_from_spec(spec)
    sys.modules[package_name] = module
    loader.exec_module(module)
    return module


CASES = {
    "mika": ("coppermead-mika-reading", "mika-north"),
    "screen": ("coppermead-screen-signal", "copper-notice-room-folding-screen"),
    "token": ("eastgate-token-two-names", "market-box-office-token-slot"),
}


def replay(case, path, word_list=None):
    slug, primary = CASES[case]
    module = read_world(path, "storylisps.village.worlds.prompt_replay")
    entry = StoryEntry(module.story_type.title, module.entry_room, primary)
    original_story_module = edition.story_module

    def story_module(name):
        return module if name == slug else original_story_module(name)

    with patch.dict(edition.entries, {slug: entry}), patch.object(
        edition, "story_module", story_module
    ):
        edition.linked_story_type.cache_clear()
        try:
            game = edition.village_journey(slug)
            probe = {"mika": mika, "screen": screen, "token": token}[case]
            result = {
                "source_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                **probe(game, module),
            }
            if word_list:
                report = audit(24, 27, slugs=[slug], prior_words=word_list)
                result["normal_audit"] = {"samples": report["samples"], **report["worlds"][slug]}
            return result
        finally:
            edition.linked_story_type.cache_clear()


def record(game, commands, items):
    return {
        "replies": {command: game.turn(command) for command in commands},
        "positions": {item: game.world().positions[item] for item in items},
    }


def reject(game, command, expected=None):
    before = game.world()
    reply = game.turn(command)
    assert game.world() is before, (command, reply)
    if expected:
        assert expected in reply, (command, reply)
    return {"command": command, "reply": reply, "unchanged": True}


def mika(game, module):
    commands = module.walkthroughs["ren-end"]
    choose_at = commands.index("choose ren to read with mika")
    for command in commands[:choose_at]:
        checked_turn(game, command)

    questions = ("Who read the whole page?", "Where is Ren?", "Where is the story copy?")
    props = (module.ren.id, module.copy)
    details = "Ask Ren about the seats."

    findings = {
        "before_choice": record(game, questions, props),
        "early_attempt": reject(game, "Read the copy with Ren.", "something to discover"),
    }
    for label, command in zip(
        ("after_choice", "after_gift", "after_reading"), commands[choose_at:-1], strict=True
    ):
        reply = checked_turn(game, command)
        findings[label] = {"command": command, "reply": reply, **record(game, questions, props)}
    findings["late_conversation"] = {
        "command": details,
        "reply": checked_turn(game, details),
    }
    findings["finished"] = {
        "command": commands[-1],
        "reply": checked_turn(game, commands[-1]),
        **record(game, questions, props),
    }
    assert game.world().ending == module.story_type.episodes["story"].outcomes["ren-end"][0]
    assert findings["after_choice"]["positions"] == {
        module.ren.id: module.far_seat,
        module.copy: module.table,
    }
    assert findings["after_reading"]["positions"][module.copy] == module.ren.id
    assert findings["finished"]["positions"][module.copy] == module.mika.id
    return findings


def screen(game, module):
    for command in (*module.common, "choose the spoken cue with Selma", "call the next move with June"):
        checked_turn(game, command)
    questions = ("Look.", "Look at the move card.", "Look at the card arrow.", "Visibility?", "Move?")
    props = (module.card, module.panel, module.arrow, module.secret)
    reveal = "Open the screen after the cue with Ula."
    before = record(game, questions, props)
    early = reject(game, reveal)
    checked_turn(game, "Follow the spoken cue with Selma.")
    just_before_reveal = record(game, questions, props)
    reply = checked_turn(game, reveal)
    after = record(game, questions, props)
    late = checked_turn(game, "Ask Selma about the hidden view.")
    checked_turn(game, "Finish the called game with June.")
    assert game.world().ending == module.story_type.episodes["story"].outcomes["finish-call"][0]
    assert before["positions"][module.card] == module.hidden_place
    assert after["positions"] == {
        module.card: module.shown_place, module.panel: module.open_place,
        module.arrow: module.left, module.secret: module.card,
    }
    assert "June's card arrow" in after["replies"]["Look."]
    return {
        "before_move": before, "early_attempt": early, "before_reveal": just_before_reveal,
        "reveal": {"command": reveal, "reply": reply}, "after_reveal": after,
        "late_conversation": late,
    }


def token(game, module):
    props = (module.one, module.two, module.card_one, module.card_two)
    questions = ("Which names match the tokens?", "Look at one card", "Look at two card",
                 "Look at minas tray", "Look at binas tray")
    results = {}
    change = "correct both name cards with jem"
    for command in module.walkthroughs["finish-correct"]:
        if command == change:
            results["before_correction"] = record(game, questions, props)
            results["early_attempt"] = reject(
                game, "Call the first turn for Mina with Jem.", "First correct both name cards"
            )
        if command == "finish the corrected cards with salim":
            results["late_conversation"] = checked_turn(game, "Ask Bina about the difference.")
            results["first_turn"] = game.turn("Who answered the first turn?")
        checked_turn(game, command)
        if command == change:
            results["after_correction"] = record(game, questions, props)
    assert game.world().ending == module.story_type.episodes["story"].outcomes["finish-correct"][0]
    assert results["after_correction"]["positions"] == results["before_correction"]["positions"]
    assert "The corrected card says one: Mina." == results["after_correction"]["replies"]["Look at one card"]
    assert "Bina's second turn is still to come" in results["first_turn"]
    results["final_positions"] = {item: game.world().positions[item] for item in props}
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", choices=CASES)
    parser.add_argument("source", type=Path)
    parser.add_argument("--against", type=Path, help="Also run the 24-sample draft audit.")
    arguments = parser.parse_args()
    print(json.dumps(
        replay(arguments.case, arguments.source, arguments.against), indent=2, ensure_ascii=False
    ))
