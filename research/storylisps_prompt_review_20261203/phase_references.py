"""Find literal story phase references without a matching Beat in the same Hy file."""

import json
import sys
from pathlib import Path

import hy
from hy.models import Expression, Sequence, String, Symbol


def expressions(form):
    if isinstance(form, Expression):
        yield form
    if isinstance(form, Sequence):
        for child in form:
            yield from expressions(child)


def story_attribute(form):
    return (
        isinstance(form, Expression)
        and len(form) == 3
        and form[0] == Symbol(".")
        and form[-1] == Symbol("story")
    )


def phase_arguments(node):
    if len(node) != 3:
        return
    operation, first, second = node
    if operation in (Symbol("in"), Symbol("not-in")) and story_attribute(second):
        yield first
    if operation == Symbol("get") and story_attribute(first):
        yield second


def unresolved(path):
    forms = hy.read_many(path.read_text(), filename=str(path))
    nodes = [node for form in forms for node in expressions(form)]
    beat_ids = {
        str(node[1])
        for node in nodes
        if len(node) >= 2 and node[0] == Symbol("Beat") and isinstance(node[1], String)
    }
    return [
        {"phase": str(phase), "line": phase.start_line}
        for node in nodes
        for phase in phase_arguments(node)
        if isinstance(phase, String) and str(phase) not in beat_ids
    ]


if __name__ == "__main__":
    results = {argument: unresolved(Path(argument)) for argument in sys.argv[1:]}
    print(json.dumps(results, indent=2))
