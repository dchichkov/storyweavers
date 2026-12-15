"""Replay an archived prompt-comparison story against a supplied Hy source."""

import argparse
import json
from pathlib import Path
import runpy

from replay import read_world


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", help="Case slug in predraft-results.json.")
    parser.add_argument("source", type=Path)
    args = parser.parse_args()
    directory = Path(__file__).resolve().parent
    case = json.loads((directory / "predraft-results.json").read_text())["cases"][args.case]
    module = "storylisps.village.worlds." + args.case.replace("-", "_")
    read_world(args.source, module)
    runpy.run_path(str(directory / case["replay"]), run_name="__main__")
