# Standalone roleplay samples

Six transcripts from the Lean CLI. Each spoken saying here was written for the simulator. The JSON form also records the role ID, line provenance, selection cues, reply condition, and expression. Run the commands from `storyrules/` after `lake build`.

## Gryffindor and Feynman

```sh
lake env lean --run Main.lean dialogue standalone Gryffindor Feynman
```

```text
Roleplay
Gryffindor: I'll go first. That ought to settle something. :muscle:
Richard Feynman: Which part would going first settle? :thinking:
Gryffindor: Whether I'm brave enough to take my own advice. Everyone else can watch. :wink:
Richard Feynman: Fair enough. You made a prediction about yourself. That's one you actually can test. :grin:
```

## Same speakers, a loose board

```sh
lake env lean --run Main.lean dialogue standalone Gryffindor Feynman --context 'Their footbridge has a loose board.'
```

```text
Roleplay
Gryffindor: I'll cross first. If a board complains, everyone else stays here. :muscle:
Richard Feynman: Do we own anything as heavy as a volunteer and less likely to mind falling? :thinking:
Gryffindor: My pack can have the honor. I'll go second. :wink:
Richard Feynman: I'll watch the boards. What would make us call the crossing off? :eyes:
```

## Slytherin and Hufflepuff

```sh
lake env lean --run Main.lean dialogue standalone Slytherin Hufflepuff --context 'Who gets credit for the prize?'
```

```text
Roleplay
Slytherin: Let them have the cup. I'd take a vote on who awards the next one. :smirk:
Hufflepuff: One vote each, including the people who washed up? :thinking:
Slytherin: Certainly. I had better introduce myself in the kitchen. :wink:
Hufflepuff: Good. You can start by drying. :grin:
```

## Ariadne and Penelope

```sh
lake env lean --run Main.lean dialogue standalone Ariadne Penelope --context 'The labyrinth gate is open.'
```

```text
Roleplay
Ariadne: Here. Hold one end of this while we have the luxury of knowing where we are. :eyes:
Penelope: A thread that leads out again? At last, someone who appreciates undoing a day's work. :wink:
Ariadne: How many nights can you buy with one length of thread? :thinking:
Penelope: One more than they counted on. :smile:
```

## Maker and Learner

```sh
lake env lean --run Main.lean dialogue standalone Maker Learner --context 'The cart wheel wobbles.'
```

```text
Roleplay
Maker: Give it a turn. The wobble will point to the bit that wants attention. :eyes:
Learner: It comes back to the same spot. Shall I mark it before we take anything apart? :thinking:
Maker: Chalk first. It's easier to rub out a mark than uncut a piece of wood. :thumbsup:
Learner: My favorite adjustment so far. Pass the chalk. :grin:
```

## Amelia Earhart and Charles Darwin

```sh
lake env lean --run Main.lean dialogue standalone 'Amelia Earhart' 'Charles Darwin' --seed 1
```

```text
Roleplay
Amelia Earhart: Where will the next report come from? That's my opening question. What's yours? :thinking:
Charles Darwin: Does the same variation survive somewhere else? :thinking:
Amelia Earhart: My rule of thumb? The line on the map won't make the trip for us.
Charles Darwin: Mine? A small difference deserves a page in the notebook.
```
