"An apple card, a red clip, and two ways to give a hand."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "red-sill-grocer-kit-price-holder")
      grocer (v.fact "red-sill-grocer")
      road (v.fact "acorn-row")
      joining-road (v.fact "red-sill")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      lise (v.fact "lise-clay")
      card "apple-sill-card"
      board "apple-sill-board"
      patch "apple-sill-patch"
      block "apple-sill-block"
      groove "apple-sill-groove")

(assert (= (holder.one "owner") grocer.id))
(assert (= (holder.attribute "base") "steel"))
(assert (holder.allowed? "shift" moss.id))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in joining-road.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("red-sill-grocer-kit-price-holder"
                     "red-sill-grocer" "acorn-row" "moss-dan"
                     "rin-dan" "lise-clay" "red-sill"))

(defn card-place [w]
  (at-item w card))

(defn holder-place [w]
  (at-item w holder.id))

(defn block-place [w]
  (at-item w block))

(defn test-result [w]
  (cond
    (.get w.story "edge-test")
      "Rin thought the card would stand on its edge. Moss tried it; it fell onto the patch."
    (.get w.story "prediction")
      "Rin thinks the card will stand on its edge. Nobody has tried it yet."
    True
      "Nobody has made a prediction about the card yet."))

(defn plan-state [w]
  (cond
    (.get w.story "choose-support")
      "The plan is to use the wooden block as a support."
    (.get w.story "choose-turns")
      "The plan is to take turns holding the card."
    (.get w.story "compare")
      "Moss and Lise have described two plans, but neither has been chosen."
    True
      "No plan has been chosen."))

(defn card-support [w]
  (cond
    (.get w.story "handoff")
      "Moss is holding the card; the clip is on it."
    (.get w.story "stand-card")
      (if (.get w.story "clip-support")
        "The card is on the wooden block, with the clip on the card."
        "The card is on the wooden block. Moss has not clipped it yet.")
    (.get w.story "lift-card")
      (if (.get w.story "clip-turns")
        "The card is on the board, with the clip on it."
        "The card is on the board.")
    (.get w.story "edge-test")
      "The card is on the patch where it fell."
    True
      "The card is on the low board."))

(setv story-type
  (connected-story
    "Rin's Card Takes a Fall"
    road.id
    "A card flips off a low board outside Red Sill Grocer and lands against Moss's boot. Moss catches it before the breeze can carry it away. ‘Apples,’ Rin reads, and points to the price. Moss sets the card back on the board. They have the shop's small red price holder in one hand; Lise is standing nearby with a short wooden block."
    "Help Moss and Rin find a way to show the apple card."
    {"turns-end" #("card-in-hand" "Moss holds the card while Rin can read its face.")
     "support-end" #("card-on-support" "The card stands on the block outside the shop.")}

    #((Beat "prediction" "predict-edge" rin.id
       "Rin squints at the card and makes a small line in the air with one finger. ‘I think it'll stand on that thin edge,’ they say. ‘Then everyone can see the apples.’ Moss looks at the wide face and the narrow edge. ‘It might, if I let go slowly. Shall we find out?’ Lise keeps her wooden block in her hand."
       "Rin predicted that the card would stand on its edge."
       :pattern "ask ?thing to predict the edge")

      (Beat "edge-test" "test-edge" moss.id
       "Moss stands the card on its edge and takes their fingers away. For a breath it stays. Then the breeze turns it, and the card slides off the board onto a clear patch of pavement. ‘Oh!’ says Rin. Moss picks up neither the card nor the clip. ‘I thought that would last longer,’ they admit, looking down at the fallen card."
       "Moss tried the edge; the card fell onto the patch."
       :after #("prediction")
       :reveal #(#(card patch))
       :pattern "test the card with ?thing")

      (Beat "clip-talk" "discuss-clip" moss.id
       "Moss turns the little red holder in their fingers. Its rounded edge catches the soft light. ‘The clip can grip the card,’ they say, ‘but it isn't a broad foot for the card to stand on. I can shift it for the shop. First let's get the card where we can reach both sides.’ Rin watches the card on the pavement."
       "Moss explained what the shop's clip can do."
       :after #("edge-test")
       :pattern "discuss the clip with ?thing")

      (Beat "lift-card" "lift-card" moss.id
       "You lift the card from the patch and lay it face up on the low board. A little grit falls from one corner. Moss brushes it away with a fingertip, leaving the apple price easy to read. ‘Thank you,’ they say. ‘Now we can work without chasing it along the pavement.’ The red clip is still in their hand."
       "The visitor moved the card from the patch to the board."
       :after #("clip-talk")
       :reveal #(#(card board))
       :pattern "lift the card with ?thing")

      (Beat "compare" "compare-plans" lise.id
       "Lise holds up the short block. ‘We can use this as a foot,’ she says. ‘The card could lean against it while Moss clips the card.’ Moss has another idea: you could hold the card steady while they attach the clip, then they could hold it for Rin. Rin looks from the block to Moss. ‘Which one will we try?’"
       "Lise and Moss offered a support or taking turns."
       :after #("lift-card")
       :pattern "compare the plans with ?thing")

      (Beat "choose-turns" "choose-turns" moss.id
       "You choose to take turns. Moss nods. ‘You hold the card against the board while I use the clip. Then I'll hold it up, and you can have your hands back.’ Rin comes a little nearer to see. Lise keeps the block where it is. The card remains face up on the board; no one has clipped it yet."
       "The visitor chose taking turns; the card has not moved."
       :after #("compare") :group "card-plan"
       :pattern "choose turns with ?thing")

      (Beat "brace-card" "brace-card" moss.id
       "You press one corner of the card against the board and hold the other edge steady. Moss brings the clip close, then pauses so your fingers have room. ‘There,’ they say, ‘I can reach it now.’ Rin bends to see the price without putting a hand over the writing. The card stays on the board under your hand."
       "The visitor braced the card for Moss."
       :after #("choose-turns")
       :pattern "brace the card for ?thing")

      (Beat "clip-turns" "clip-turns" moss.id
       "Moss opens the red clip and sets it on the edge of the card while you keep the card still. The clip closes with a small click. ‘That grip is firm,’ Moss says, giving it a gentle touch. You keep your hand on the card until Moss has a free hand to take it. The block remains beside the work."
       "Moss clipped the card while the visitor held it steady."
       :after #("brace-card")
       :reveal #(#(holder.id card))
       :pattern "ask ?thing to clip the held card")

      (Beat "handoff" "handoff-card" moss.id
       "Moss slides a hand under the card. You let go when they have it, and they lift it from the board. The red clip stays on the edge. Rin can see the apple price when Moss turns the face toward them. ‘My turn now,’ Moss says with a smile. The board is clear except for Lise's block and the small groove."
       "The visitor handed the clipped card to Moss."
       :after #("clip-turns")
       :reveal #(#(card moss.id))
       :pattern "hand the card to ?thing")

      (Beat "turns-end" "finish-turns" rin.id
       "Rin reads the price aloud, carefully, then grins at Moss. ‘I can see it!’ Moss holds the card at a comfortable height and keeps its face toward the path. Lise picks out a bit of grit from the groove with her finger. ‘Hands can do the job,’ she says. ‘The block can wait for another try.’"
       "Moss holds the clipped card for Rin to read."
       :after #("handoff")
       :pattern "read the held price with ?thing")

      (Beat "choose-support" "choose-support" lise.id
       "You choose Lise's block. She sets a finger beside the little groove in the board. ‘We can fit the block here and lean the card against it,’ she says. Moss likes having both hands free for the clip. Rin says they want to see whether the card stays up this time. Nothing has been moved for the new plan yet."
       "The visitor chose the block; the card has not moved."
       :after #("compare") :group "card-plan"
       :pattern "choose the block with ?thing")

      (Beat "fit-block" "fit-block" lise.id
       "Lise turns the block so its broad end faces down. You set it in the groove, and she presses its sides to see whether it rocks. It stays in place. ‘That gives us a wider foot than the card's edge,’ she says. Rin taps the board beside it, then draws their hand back. The card is still lying face up."
       "The visitor fitted the block into the groove."
       :after #("choose-support")
       :reveal #(#(block groove))
       :pattern "fit the block with ?thing")

      (Beat "stand-card" "stand-card" lise.id
       "You lift the card and lean it against the block. Lise holds the block for a moment while you find the angle. When she lets go, the card stays up, its apple price facing the path. Rin watches the top edge. ‘It's still there!’ they say. Moss brings the clip near but has not yet put it on."
       "The visitor set the card against the block."
       :after #("fit-block")
       :reveal #(#(card block))
       :pattern "stand the card with ?thing")

      (Beat "clip-support" "clip-support" moss.id
       "You hold the card lightly against the block while Moss opens the red clip. They attach it to the card's edge, then take their hand away. The card gives a little movement but stays against its wooden support. ‘Now let go slowly,’ Moss says. You do, and Rin watches until both your hands are clear."
       "Moss clipped the card on its wooden support."
       :after #("stand-card")
       :reveal #(#(holder.id card))
       :pattern "ask ?thing to clip the standing card")

      (Beat "support-end" "finish-support" rin.id
       "Rin reads the apple price, then looks around the side of the card. The block is still in the groove, and the card is still leaning against it. ‘It didn't fall that time,’ they say. Lise smiles. ‘The block has a broad foot.’ Moss stands beside Rin without holding the card; the little red clip stays on its edge."
       "The clipped card remains on the block."
       :after #("clip-support")
       :pattern "read the standing price with ?thing")

      (Beat "rin-sound" "ask-rin-sound" rin.id
       "‘I heard it go tap,’ Rin says, touching one finger to the board. ‘Then it went down.’ They make the little sound again with a fingernail. ‘I thought the thin bit would be enough.’ Moss laughs softly, not at Rin but at the tiny tap. Rin listens to it once more and gives the board a much louder knock."
       "Rin described the sound of the card falling."
       :after #("edge-test")
       :pattern "ask ?thing about the sound")

      (Beat "moss-holder" "ask-moss-holder" moss.id
       "Moss describes the rounded edge of the holder and its firm grip. ‘It's the grocer's,’ they say. ‘It has a place on a hook at the shop. I can shift it when the shop needs it.’ They rub a thumb against the smooth red face. Rin calls it a little red mouth, and Moss agrees that it does open rather like one."
       "Moss described the shop's clip and its usual hook."
       :after #("clip-talk")
       :pattern "ask ?thing about the red holder")

      (Beat "lise-block" "ask-lise-block" lise.id
       "Lise describes how she chose the short block. ‘The broad end can sit down, and the long side gives the card something to lean against.’ She holds her hands at an angle to show what she means. ‘A narrow edge can balance for a moment. A broad foot gives it more room to stay.’ Rin copies the angle with two fingers."
       "Lise explained the broad end of the block."
       :after #("compare")
       :pattern "ask ?thing about the broad foot")

      (Beat "rin-apples" "ask-rin-apples" rin.id
       "Rin tells you they like apples cut into small pieces. ‘Not too small,’ they add, holding a finger and thumb apart. ‘I want to see the red bit.’ Moss says they like the sound an apple makes when they bite it. Rin makes a very loud sound like an apple being crushed, and Lise looks around as if an apple has turned up."
       "Rin described how they like apples."
       :after #("edge-test")
       :pattern "ask ?thing about apples")

      (Beat "moss-mistake" "ask-moss-mistake" moss.id
       "‘I let go because it looked steady,’ Moss says. ‘For that little moment it was. Then the breeze turned it.’ They hold a hand upright, then tip it sideways to show what happened. ‘Rin's prediction and my try gave us something to see. I wouldn't know how long it would stand from looking at the edge alone.’"
       "Moss described what they learned from the first try."
       :after #("edge-test")
       :pattern "ask ?thing about the first try")

      (Beat "lise-hands" "ask-lise-hands" lise.id
       "Lise opens both hands. ‘One hand can steady a thing while the other works, but sometimes a second person makes the angle easier to see.’ She puts her palms together and then apart. ‘A block can help too, if it has a good place to sit.’ Rin tries the same gesture, then hides both hands behind their back."
       "Lise described two ways to free a working hand."
       :after #("compare")
       :pattern "ask ?thing about working hands"))

    :rooms [road.id joining-road.id]
    :cast {moss.id road.id rin.id road.id lise.id road.id}
    :props {holder.id moss.id card board board road.id patch road.id
            block board groove board}
    :local {card (Entity "feature" "the apple card" #("card" "apple card")
                   "A card with an apple price written on its face.")
            board (Entity "feature" "the low board" #("board" "low board")
                    "A low board outside the grocer, with a small groove.")
            patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                    "A clear patch of pavement beside the board.")
            block (Entity "feature" "the wooden block" #("block" "wooden block")
                    "A short wooden block with a broad end.")
            groove (Entity "feature" "the small groove" #("groove" "small groove")
                     "A small groove in the low board.")}
    :fixtures [holder.id card board patch block groove]
    :open-holders {board "on" patch "on" groove "in" block "on" card "on"}
    :aliases {moss.id #("moss") rin.id #("rin") lise.id #("lise")
              holder.id #("price holder" "red clip" "clip")}
    :answers {"where is the card" card-place
              "where is the price holder" holder-place
              "where is the block" block-place
              "what happened to the test" test-result
              "what is the plan" plan-state
              "what is holding the card" card-support}
    :village v))

(setv common
  #("ask rin to predict the edge"
    "what happened to the test"
    "test the card with moss"
    "what happened to the test"
    "where is the card"
    "discuss the clip with moss"
    "lift the card with moss"
    "compare the plans with lise"))

(setv turns-route
  #("choose turns with moss"
    "what is the plan"
    "brace the card for moss"
    "ask moss to clip the held card"
    "where is the price holder"
    "hand the card to moss"
    "where is the card"
    "what is holding the card"
    "read the held price with rin"))

(setv support-route
  #("choose the block with lise"
    "what is the plan"
    "fit the block with lise"
    "where is the block"
    "stand the card with lise"
    "ask moss to clip the standing card"
    "where is the card"
    "what is holding the card"
    "read the standing price with rin"))

(setv walkthroughs
  {"turns-end" (+ common turns-route)
   "support-end" (+ common support-route)})

(setv optional-walkthroughs
  {"support-end"
   (+ common
      #("ask rin about the sound"
        "ask moss about the red holder"
        "ask lise about the broad foot"
        "ask rin about apples"
        "ask moss about the first try"
        "ask lise about working hands")
      support-route)})
