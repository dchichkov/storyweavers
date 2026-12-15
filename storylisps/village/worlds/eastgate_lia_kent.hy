"A paper bridge gives Lia and Mel a surprising reason to disagree."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      road (v.fact "milk-row")
      home (v.fact "eastgate-25-milk-row")
      shed (v.fact "market-repair-shed"))

(assert (and (= (get lia.fields "pronouns") "she")
             (= (get lia.fields "role") "nurse")))
(assert (and (= (get mel.fields "pronouns") "they")
             (in lia.id (mel.targets "parent"))))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get enzo.fields "role") "engineer")
             (in lia.id (enzo.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in "market-walk" (road.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (shed.allowed? "manage" enzo.id)))

(setv entry-room road.id
      anchor-facts #("lia-kent" "mel-kent" "enzo-lane" "milk-row"
                     "eastgate-25-milk-row" "market-repair-shed")
      tray "kent-bridge-tray"
      frame "kent-bridge-frame"
      strip "kent-bridge-strip"
      first-block "kent-bridge-first-block"
      second-block "kent-bridge-second-block"
      arrow "kent-bridge-arrow")

(defn strip-place [w]
  (+ (at-item w strip)
     (cond
       (in "fold-deep" w.story) " It has a deep fold along each side."
       (in "fold-shallow" w.story) " It has a shallow fold along each side."
       True " It is a flat strip.")))

(defn first-place [w] (at-item w first-block))
(defn second-place [w] (at-item w second-block))
(defn arrow-place [w] (at-item w arrow))

(defn prediction [w]
  (if (in "predict-fall" w.story)
    "You predicted that adding the second block would bring the bridge down. Mel thought it would stay up."
    "You and Mel have not yet made your predictions."))

(defn first-test [w]
  (if (in "second-fall" w.story)
    "In the first test the strip slipped off one rail, and both blocks fell onto the tray. Enzo saw the end slip."
    "The second block has not yet been added in the first test."))

(defn chosen-test [w]
  (cond
    (in "choose-deep" w.story)
      (if (in "fold-deep" w.story)
        "You chose the deep folds, and the strip has been folded."
        "You chose deep folds; the strip has not been folded yet.")
    (in "choose-shallow" w.story)
      (if (in "fold-shallow" w.story)
        "You chose the shallow folds, and the strip has been folded."
        "You chose shallow folds; the strip has not been folded yet.")
    True "Neither fold has been chosen."))

(defn release-state [w]
  (cond
    (in "shallow-end" w.story)
      "The shallow bridge dipped before the second block slid onto the tray. The first block remains on the strip."
    (in "deep-end" w.story)
      "Both blocks remain on the deep bridge after release. It showed little dip."
    (in "shallow-second" w.story)
      "The second block is on the shallow bridge, but you are still holding it. The release has not been tested."
    (in "deep-second" w.story)
      "The second block is on the deep bridge, but you are still holding it. The release has not been tested."
    True "Neither folded bridge has had its second block released."))

(setv story-type
  (connected-story
    "Lia and the Bridge That Gives"
    road.id
    "A wooden block is hanging in the air. It rests on a strip of paper stretched between two little rails on a tray, and the paper dips beneath it. Mel gives the tray a gentle tap; the block stays up. ‘Paper did that?’ Lia asks. Enzo has another block ready. On the paved edge of Milk Row, there is room to find out what happens next."
    "Predict the first fall, then choose and test a fold in the same strip."
    {"deep-end" #("deep-bridge" "The deep bridge holds both blocks on the tray.")
     "shallow-end" #("shallow-bridge" "The shallow bridge gives a visible warning, and the second block ends on the tray.")}
    #(
      (Beat "talk-lia" "hear-lia" lia.id
        "Lia bends until her blue eyes are level with the paper. ‘I thought it would fall as soon as Mel let go,’ she says softly. As a nurse she is used to taking time before deciding what a small change means. Here she wants to know whether the dip is a warning or just the shape of a bridge doing its work."
        "Lia wants to know what the dip means."
        :pattern "ask ?thing about the bend")

      (Beat "predict-fall" "predict-fall" mel.id
        "You tell Mel you think the second block will bring the bridge down. Mel presses their lips together, then says, ‘I think it will stay. The first one looks settled.’ Enzo, Lia's neighbor, agrees with Mel, though he keeps a hand beside the tray. Nobody adds the second block yet. You can see the first one through the gap between the rails."
        "You predicted a fall; Mel and Enzo predicted that the bridge would stay up."
        :after #("talk-lia")
        :pattern "predict a fall with ?thing")

      (Beat "check-one" "check-one" enzo.id
        "Enzo touches the tray, not the block. The first block stays where it is as the paper moves and settles. ‘There,’ he says in a lively voice. ‘A little movement doesn't mean it has failed.’ He is an engineer at the repair shed, and he likes a test he can see. He asks you to add the other block near the middle, beside the first."
        "Enzo checked the tray and invited you to add the second block."
        :after #("predict-fall")
        :pattern "check the first block with ?thing")

      (Beat "second-fall" "balance-second" second-block
        "You lower the second block beside the first. For an instant both stand on the paper. Then one end of the strip slips off its rail. The paper drops with a soft snap, and the blocks clack onto the tray. Mel jumps, then laughs. Enzo opens his hand too late to catch anything. The strip and both blocks lie on the tray."
        "The strip slipped off a rail and both blocks fell onto the tray."
        :after #("check-one")
        :reveal #(#(strip tray) #(first-block tray) #(second-block tray))
        :pattern "balance ?thing on the bridge")

      (Beat "diagnosis" "question-slip" enzo.id
        "‘Too much weight,’ Enzo says at once. Then he points to the smooth end of the strip. ‘Wait. I saw that end slide off the rail. I didn't see the paper tear.’ He turns the strip over without moving it from the tray. There is no tear to find. His quick answer may be part of the story, but it isn't the whole thing."
        "Enzo corrected his first explanation after noticing the slipping end."
        :after #("second-fall")
        :pattern "ask ?thing about the slip")

      (Beat "reset" "reset-bridge" lia.id
        "At your suggestion, Lia lays the flat strip across the rails again and returns the first block to its middle. She leaves the second block on the tray. ‘We know it held one like this,’ she says. Mel checks that both ends reach the rails. Enzo holds the tray still while Lia lets go; the paper dips as it did before."
        "Lia reset the flat bridge with the first block on it."
        :after #("diagnosis")
        :reveal #(#(strip frame) #(first-block strip) #(second-block tray))
        :pattern "reset the bridge with ?thing")

      (Beat "options" "compare-folds" mel.id
        "Mel points along the two long sides of the strip. ‘What if we fold them up? Deep sides might make it stiff. Little sides might still bend.’ Lia wants a bridge that shows its change before a block moves. Enzo wants one that holds both blocks. You can choose a deep or a shallow fold; the strip stays flat until someone actually folds it."
        "Mel offered two folds with different things to watch for."
        :after #("reset")
        :pattern "compare the folds with ?thing")

      (Beat "choose-deep" "choose-deep" lia.id
        "You choose the deep folds. Lia smiles at Enzo. ‘You may get your stiff bridge. Let's see what it tells us before we call it better.’ Mel points out where the sides could rise without touching the blocks. The strip is still flat, and the first block is still on it. Choosing the fold has not changed either one."
        "You chose deep folds without moving the bridge."
        :after #("options") :group "fold-choice"
        :pattern "choose deep folds with ?thing")

      (Beat "fold-deep" "fold-deep" strip
        "You lift the first block onto the tray, then fold both long sides of the strip well up. Mel holds the tray while you settle the ends of the new paper channel on the rails. The middle is clear. Enzo peers along the deep sides. ‘That looks much firmer,’ he says. Lia asks him to save his answer until the blocks are back."
        "You made a deep channel and left the first block on the tray."
        :after #("choose-deep")
        :reveal #(#(first-block tray) #(strip frame))
        :pattern "fold ?thing into a deep channel")

      (Beat "deep-first" "load-deep-first" first-block
        "You set the first block in the middle of the deep channel. Its weight presses the paper down a little, but the ends remain on the rails. Mel moves their face close to one end, then steps back so you have room for the other block. ‘I can hardly see a dip now,’ they say. Lia watches the edge against the rail."
        "The first block is on the deep bridge."
        :after #("fold-deep")
        :reveal #(#(first-block strip))
        :pattern "set ?thing in the deep channel")

      (Beat "deep-second" "load-deep-second" second-block
        "You set the second block beside the first in the deep channel, keeping a finger against it. The paper moves so little that Mel puts a fingertip beside the rail to compare the levels. Enzo starts to say something, then waits. Lia watches your finger as well as the strip. The block is in place, but you have not released it."
        "Both blocks are on the deep bridge; you still hold the second."
        :after #("deep-first")
        :reveal #(#(second-block strip))
        :pattern "settle ?thing in the deep channel")

      (Beat "deep-end" "release-deep" lia.id
        "You take your finger away. Both blocks stay on the deep bridge, and the ends stay on their rails. Enzo grins. ‘Two!’ Lia smiles too, but keeps looking at the paper. ‘It hardly dipped. That's good for holding these, but I didn't get much warning to watch.’ Mel taps the tray gently; the blocks remain where they are."
        "The deep bridge held both blocks with little visible dip."
        :after #("deep-second")
        :pattern "release the deep bridge with ?thing")

      (Beat "choose-shallow" "choose-shallow" mel.id
        "You choose the shallow folds. Mel makes two small upward gestures with their hands. ‘Not as high as Enzo's,’ they say. Lia wants to see whether a little give can be useful, even if it means less support. The first block remains on the flat strip while you talk. Neither side has been folded yet."
        "You chose shallow folds without moving the bridge."
        :after #("options") :group "fold-choice"
        :pattern "choose shallow folds with ?thing")

      (Beat "fold-shallow" "fold-shallow" strip
        "You lift the first block onto the tray and turn up a narrow edge along each side of the paper. Mel steadies the tray as you put the strip back across the rails. The shallow sides stand up, though the middle still bends easily under your finger. Enzo looks doubtful. Lia asks him to watch the middle as well as the ends."
        "You made a shallow channel and left the first block on the tray."
        :after #("choose-shallow")
        :reveal #(#(first-block tray) #(strip frame))
        :pattern "fold ?thing into a shallow channel")

      (Beat "shallow-first" "load-shallow-first" first-block
        "You set the first block in the middle of the shallow channel. The paper dips, but its ends stay on the rails. Mel holds a finger beside the frame to show where the middle was before the block went on. ‘Now I can see it,’ they say. Lia asks you to leave that finger there while you add the second block."
        "The first block is on the shallow bridge, which visibly dips."
        :after #("fold-shallow")
        :reveal #(#(first-block strip))
        :pattern "set ?thing in the shallow channel")

      (Beat "shallow-second" "load-shallow-second" second-block
        "You place the second block beside the first and keep a finger against it. The middle dips farther below Mel's finger. One side of the block begins to tip toward the low part of the strip, though the strip itself still reaches both rails. ‘That's a lot more bend,’ Mel says. Lia asks you to let go when you are ready."
        "Both blocks are on the shallow bridge; you still hold the second."
        :after #("shallow-first")
        :reveal #(#(second-block strip))
        :pattern "settle ?thing in the shallow channel")

      (Beat "shallow-end" "release-shallow" mel.id
        "You lift your finger. The second block slides down the sloping paper and drops onto the tray; the first stays on the strip. ‘It lost,’ Enzo begins. Then he looks at Mel's finger, still marking the old level. ‘But we could see it giving before the block moved.’ Lia nods. The dip gave them a warning the deep fold might not give."
        "The shallow bridge showed a dip before the second block slid onto the tray."
        :after #("shallow-second")
        :reveal #(#(second-block tray))
        :pattern "release the shallow bridge with ?thing")

      (Beat "lia-aim" "ask-aim" lia.id
        "‘I like to know when something is changing,’ Lia says. She holds two fingers a little way apart. ‘If I can see a difference, I can stop and look again. A thing that stays still can be useful too, of course.’ She doesn't ask the bridge to stand for anything else. She just wants a clear view of this small test."
        "Lia explained why a visible change interested her."
        :after #("talk-lia")
        :pattern "ask ?thing what she wants to see")

      (Beat "mark-slip" "mark-slip" mel.id
        "Mel cuts a little arrow from a spare piece of paper and lays it on the tray, pointing toward the rail where the strip slipped in the first test. ‘That was this end,’ they say. The arrow records what they saw then; it doesn't hold the strip or show where either block is now. Its point is easy to see beside the frame."
        "Mel marked the rail where the strip slipped in the first test."
        :after #("diagnosis")
        :reveal #(#(arrow tray))
        :pattern "mark the slipping rail with ?thing")

      (Beat "enzo-memory" "hear-memory" enzo.id
        "Enzo holds his hands apart at the width of the frame. ‘I was watching the blocks when the end slipped. I thought the weight alone had done it.’ He gives a short laugh. ‘I was too quick with that answer. Mel saw the end move too.’ He means the first test, not a promise about how a folded strip will behave."
        "Enzo described what he saw in the first test."
        :after #("diagnosis")
        :pattern "ask ?thing what he noticed")

      (Beat "mel-purpose" "hear-purpose" mel.id
        "Mel draws a deep curve in the air, then a much shallower one. ‘They use the same strip and the same two blocks,’ they say. ‘I want to see what the sides change.’ They point to the rails as well. ‘We'll still need the ends to stay on those.’ Their quiet voice grows more certain as they describe the two shapes."
        "Mel explained what the two folds can compare."
        :after #("options")
        :pattern "ask ?thing why the folds differ")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lia.id road.id mel.id road.id enzo.id road.id}
    :props {tray road.id frame tray strip frame
            first-block strip second-block tray arrow None}
    :local {
      tray (Entity "feature" "test tray" #("tray")
        "A tray catches the blocks if they fall. It stands on a clear patch beside the path.")
      frame (Entity "feature" "bridge frame" #("frame" "rails")
        "Two small rails stand across the tray, with a gap between them.")
      strip (Entity "feature" "paper strip" #("strip" "paper")
        "The same strip of paper is used for each test.")
      first-block (Entity "feature" "first block" #("first")
        "A small wooden block with a flat bottom.")
      second-block (Entity "feature" "second block" #("second")
        "A small wooden block, like the first one.")
      arrow (Entity "feature" "paper arrow" #("arrow")
        "A small paper arrow marks the rail seen in the first test.")
    }
    :fixtures [tray frame strip first-block second-block arrow]
    :open-holders {tray "on" frame "on" strip "on"}
    :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")}
    :answers {"where is the strip" strip-place
              "where is the first block" first-place
              "where is the second block" second-place
              "where is the arrow" arrow-place
              "what did mel predict" prediction
              "what happened in the first test" first-test
              "which test was chosen" chosen-test
              "what happened on release" release-state}
    :village v))

(setv common
  #("ask lia about the bend"
    "predict a fall with mel"
    "check the first block with enzo"
    "where is the strip"
    "balance second block on the bridge"
    "where is the strip"
    "ask enzo about the slip"
    "reset the bridge with lia"
    "where is the strip"
    "compare the folds with mel"))

(setv deep-route
  #("choose deep folds with lia"
    "where is the strip"
    "fold paper strip into a deep channel"
    "where is the strip"
    "set first block in the deep channel"
    "where is the strip"
    "settle second block in the deep channel"
    "where is the strip"
    "release the deep bridge with lia"))

(setv shallow-route
  #("choose shallow folds with mel"
    "where is the strip"
    "fold paper strip into a shallow channel"
    "where is the strip"
    "set first block in the shallow channel"
    "where is the strip"
    "settle second block in the shallow channel"
    "where is the strip"
    "release the shallow bridge with mel"))

(setv walkthroughs
  {"deep-end" (+ common deep-route)
   "shallow-end" (+ common shallow-route)})

(setv optional-walkthroughs
  {"shallow-end"
    (+ common
       #("ask lia what she wants to see"
         "ask enzo what he noticed"
         "where is the arrow"
         "mark the slipping rail with mel"
         "where is the arrow"
         "ask mel why the folds differ")
       shallow-route)})
