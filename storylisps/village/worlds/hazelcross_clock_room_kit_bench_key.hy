"A borrowed bench key and a sheet in the wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "hazelcross-clock-room-kit-bench-key")
      clock (v.fact "hazelcross-clock-room")
      lane (v.fact "clock-lane")
      huw (v.fact "huw-lang")
      inez (v.fact "inez-vega")
      sheet "hck-sheet"
      board "hck-board"
      high "hck-high-support"
      low "hck-low-rest"
      tray "hck-tray")

(assert (= (key.one "owner") clock.id))
(assert (and (key.allowed? "take" huw.id)
             (key.allowed? "lend" huw.id)
             (key.allowed? "shift" huw.id)))
(assert (= (key.attribute "base") "steel"))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (= (get clock.fields "access") "staff")
             (in inez.id (huw.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("hazelcross-clock-room-kit-bench-key"
                     "hazelcross-clock-room"
                     "clock-lane"
                     "huw-lang"
                     "inez-vega"))

(defn key-place [w] (at-item w key.id))
(defn sheet-place [w] (at-item w sheet))
(defn board-place [w] (at-item w board))

(defn test-result [w]
  (cond
    (in "flat-test" w.story)
      "The later test kept the sheet under the key at the middle of the flat board."
    (in "edge-test" w.story)
      "In the first test the sheet slipped away from the key at its edge."
    (in "predict" w.story)
      "You predicted that the key at the edge would hold the sheet. That test has not happened yet."
    True
      "No prediction or test of the key and sheet has happened yet."))

(defn plan-state [w]
  (cond
    (in "high-return" w.story)
      "The board is raised, its hinge is tight, and Huw has the key."
    (in "high-sheet" w.story)
      "The sheet is on the raised board; the key is still outside."
    (in "high-tighten" w.story)
      "The raised board has been secured; the sheet is not yet on it."
    (in "high-lift" w.story)
      "The board has been raised, but its hinge has not yet been made tight."
    (in "high-choice" w.story)
      "Inez chose the raised board. The choice alone did not lift it."
    (in "flat-end" w.story)
      "Inez is using the flat board with the key at the middle of the sheet."
    (in "flat-test" w.story)
      "The sheet stayed under the key in the test on the flat board."
    (in "flat-center" w.story)
      "The key is at the middle of the sheet on the flat board."
    (in "flat-sheet" w.story)
      "The sheet is on the flat board, but the key has not been moved to its middle."
    (in "flat-choice" w.story)
      "Inez chose the flat board. The choice alone did not move the sheet or key."
    True
      "Inez has not chosen how to use the board after the first test."))

(defn scene-status [w]
  (+ (sheet-place w) " " (board-place w) " " (key-place w) " "
     (test-result w) " " (plan-state w)))

(setv story-type
 (connected-story
  "Inez and the Key in the Wind"
  lane.id
  "A sheet slides quickly halfway off Inez Vega's folding board on Clock Lane. She catches one corner, but the other lifts in the breeze. Huw Lang is beside her, watching the board tip. Inez wants to sort her papers outside, where there is light. The sheet needs a hand now, before either neighbor can make a plan."
  "Help Inez keep her sheet in place, and find out what Huw's bench key can do."
  {"high-return" #("raised-board" "Inez has a raised board for her sheet; Huw has the key back.")
   "flat-end" #("flat-board" "Inez has a flat board with the key holding the sheet at its middle.")}
  #((Beat "catch-sheet" "catch-sheet" inez.id
     "You catch the lifting corner. Inez keeps hold of the other one, and together you move the sheet onto the tray beside the board. It settles with a little thump. ‘Thank you. I wanted the light, not a race down the lane,’ she says. Huw gives a quick smile and puts a hand near the board without moving it."
     "You and Inez saved the sheet on the tray."
     :reveal #(#(sheet tray))
     :pattern "catch the sheet with ?thing")

    (Beat "hear-inez" "hear-inez" inez.id
     "Inez taps the empty board. ‘I can read my list when it's up, and sort the papers when it's flat. I brought only this sheet to try it.’ The hinge has a small slot, and the board has a raised support as well as a low rest. Huw looks at the slot, but Inez reaches it first."
     "Inez explained why she wants the folding board."
     :after #("catch-sheet")
     :pattern "hear the board plan from ?thing")

    (Beat "hinge-mistake" "hinge-mistake" inez.id
     "Inez presses the hinge with her thumb, thinking the board will settle more firmly onto its raised support. Instead it slips off and folds down onto the low rest with a clack. She pulls her hand back. ‘Well, that wasn't up,’ she says. The sheet stays on the tray. Huw bends to see the hinge, then looks at Inez."
     "Inez's attempt let the board fall onto its low rest."
     :after #("hear-inez")
     :reveal #(#(board low))
     :pattern "try the hinge with ?thing")

    (Beat "predict" "predict" inez.id
     "Huw says a light steel bench key might serve as a weight as well as a tool. Inez points to the edge of the sheet. You predict that the key there will hold the sheet on the low board, even in this breeze. ‘Let's find out,’ she says. Nothing has been moved for the test yet, and Huw hasn't brought the key out."
     "You predicted that the key at the edge would hold the sheet."
     :after #("hinge-mistake")
     :pattern "predict the edge will hold with ?thing")

    (Beat "fetch-key" "fetch-key" huw.id
     "Huw says the bench key belongs to the Clock Room, and he can bring it out for this. He goes inside while you and Inez wait on the lane. When he comes back, the red, oval key is in his hand. ‘It's for adjusting,’ he says, ‘but let's see whether it can also keep a sheet still.’ He has not lent it yet."
     "Huw brought the Clock Room key outside."
     :after #("predict")
     :reveal #(#(key.id huw.id))
     :pattern "ask ?thing to fetch the bench key")

    (Beat "lend-key" "lend-key" huw.id
     "Huw agrees to lend the key for the work beside him. He sets it on the tray, where you and Inez can reach it. Its dull red surface catches little light; the steel feels cool when you touch the round edge. ‘Try it here first,’ he says. He stays by the tray, interested in the result rather than offering an answer."
     "Huw lent the key for use beside him and set it on the tray."
     :after #("fetch-key")
     :reveal #(#(key.id tray))
     :pattern "ask ?thing to lend the bench key")

    (Beat "test-sheet" "test-sheet" inez.id
     "You and Inez lift the sheet from the tray and spread it on the low board. She holds one corner while you smooth the other. The board is nearly flat, though its edge still points a little toward the tray. ‘I'll let go when the key is ready,’ she says. Huw watches your hands and keeps his own clear."
     "You and Inez spread the sheet on the low board."
     :after #("lend-key")
     :reveal #(#(sheet board))
     :pattern "spread the test sheet with ?thing")

    (Beat "test-edge" "test-edge" key.id
     "You lift the bench key from the tray and set it across the edge of the sheet. It lies there, red against the pale paper. Inez eases her hand away a little at a time. The sheet is still for a breath. ‘That looks promising,’ she says, but a corner has already begun to lift."
     "You set the key on the edge of the sheet."
     :after #("test-sheet")
     :reveal #(#(key.id sheet))
     :pattern "weight the edge with ?thing")

    (Beat "edge-test" "edge-test" inez.id
     "A breeze lifts the far corner. The sheet slides from under the light key and off the low board, coming to rest on the tray. The key drops onto the board with a small click. Your prediction was wrong: at the edge, the key didn't hold this sheet. Inez laughs once. ‘Good. Now we know before I add the others.’"
     "The sheet slipped out from under the key at its edge."
     :after #("test-edge")
     :reveal #(#(sheet tray) #(key.id board))
     :pattern "watch the edge test with ?thing")

    (Beat "compare-plans" "compare-plans" inez.id
     "Inez looks from the flat board to its raised support. ‘I still want to read the list standing up. Could the key tighten the hinge?’ Huw thinks it can. He also suggests trying the key at the middle of the sheet with the board flat. ‘Less of the sheet can lift at once,’ he says. Inez asks which way you would help her try."
     "Inez and Huw offered a raised board or a flat board."
     :after #("edge-test")
     :pattern "compare the board plans with ?thing")

    (Beat "high-choice" "high-choice" inez.id
     "You point to the raised support. Inez chooses to have the board up, so she can read her list without bending over it. Huw nods toward the hinge slot. ‘Lift it first, then turn the key. I can keep the support steady.’ The board is still on its low rest, with the key on it; the sheet remains on the tray."
     "Inez chose the raised board; nothing moved yet."
     :after #("compare-plans") :group "board-choice"
     :pattern "choose the raised board with ?thing")

    (Beat "high-lift" "high-lift" board
     "You lift the folding board from its low rest and settle it onto the raised support. Huw steadies the support while you work. The key moves up on the board, though it gives a little rattle. Inez keeps the sheet on the tray and watches the hinge. The board is raised, but it can still slip until the hinge is made tight."
     "You raised the board with Huw holding its support steady."
     :after #("high-choice")
     :reveal #(#(board high))
     :pattern "raise the folding ?thing")

    (Beat "high-tighten" "high-tighten" key.id
     "You take the key from the board and fit it into the hinge slot. Huw holds the support while you turn. The hinge draws firm; when you ease your hand away, the board stays raised. You set the key on the tray. Inez presses the board lightly and smiles. ‘That's the bit I meant to do with my thumb.’"
     "You made the raised board's hinge tight with the key."
     :after #("high-lift")
     :reveal #(#(key.id tray))
     :pattern "tighten the hinge with ?thing")

    (Beat "high-sheet" "high-sheet" inez.id
     "You and Inez lift the sheet onto the raised board. She catches its top edge under the board's small lip and lets the rest hang straight. The board stays up while she reads the first line. ‘I can see it from here,’ she says, stepping back. Huw watches the hinge; the key remains on the tray beside him."
     "Inez placed her sheet on the raised board with its hinge made tight."
     :after #("high-tighten")
     :reveal #(#(sheet board))
     :pattern "set the reading sheet with ?thing")

    (Beat "high-return" "high-return" huw.id
     "Huw takes the bench key from the tray and holds it in his hand. ‘I'll put this back inside,’ he says. Inez reads another line from her sheet, then gives the board a pleased tap. It stays on the raised support. Huw looks at the hinge once more and grins. ‘A better turn than either of us could give it by hand.’"
     "Huw took back the key while Inez used the raised board."
     :after #("high-sheet")
     :reveal #(#(key.id huw.id))
     :pattern "return the bench key to ?thing")

    (Beat "flat-choice" "flat-choice" inez.id
     "You point to the low rest. Inez chooses to keep the board flat and try the key at the middle of the sheet. ‘I can sort my papers here first,’ she says. ‘Reading can wait a little.’ Huw agrees to leave the key with her for this test. The sheet is still on the tray, and the key is still on the board."
     "Inez chose the flat board; nothing moved yet."
     :after #("compare-plans") :group "board-choice"
     :pattern "choose the flat board with ?thing")

    (Beat "flat-sheet" "flat-sheet" inez.id
     "You lift the sheet from the tray and lay it on the low board again. Inez holds the near edge this time, leaving the middle clear. The key is beside the paper on the board, not yet on top of it. Huw watches a corner curl upward and says, ‘Let's give the middle a turn before the wind does.’"
     "You laid the sheet on the flat board for a second test."
     :after #("flat-choice")
     :reveal #(#(sheet board))
     :pattern "lay the flat sheet with ?thing")

    (Beat "flat-center" "flat-center" key.id
     "You slide the bench key from the bare board to the middle of the sheet. Inez lets go of the near edge, keeping her hand close but not touching. Both ends of the paper can lift a little, yet the key rests over more of the sheet than it did at the edge. ‘Now watch,’ Huw says softly."
     "You moved the key to the middle of the sheet."
     :after #("flat-sheet")
     :reveal #(#(key.id sheet))
     :pattern "weight the middle with ?thing")

    (Beat "flat-test" "flat-test" inez.id
     "The breeze comes again. One end of the sheet lifts and settles; the middle stays under the key. Inez waits another moment, then smiles at Huw. ‘That will do for sorting here.’ The first test lost the sheet, but this one leaves it on the flat board. The key is still on the sheet, ready for her to work around."
     "The key held the middle of the sheet in the second test."
     :after #("flat-center")
     :pattern "watch the middle test with ?thing")

    (Beat "flat-end" "flat-end" inez.id
     "Inez draws the tray close and begins to sort beside the sheet, leaving the key at its middle. ‘I thought I needed the board up straight away,’ she says. ‘This gives me a place to start.’ Huw stays with her and says he'll take the key back when she has finished outside. The board remains on its low rest."
     "Inez began sorting with the key holding the sheet flat."
     :after #("flat-test")
     :pattern "begin the flat sorting with ?thing")

    (Beat "key-detail" "key-detail" huw.id
     "Huw turns his hand as if fitting the key into the hinge again. ‘The Clock Room keeps it for adjusting,’ he says. ‘It's steel, with a round edge, and it fits my hand well. I thought of a weight because it was close at hand, not because I knew what the wind would do.’ He gives Inez a small, rather shy smile."
     "Huw explained why he thought of the key."
     :after #("fetch-key")
     :pattern "hear the key idea from ?thing")

    (Beat "wind-detail" "wind-detail" inez.id
     "Inez points to the tray. ‘I saw the far corner lift first in that first test. Then the sheet slid out, and the key clicked onto the board.’ She shakes her head at her own earlier attempt on the hinge. ‘I was sure a push would help. I didn't know the board would come down like that.’"
     "Inez described the first test and her mistaken push."
     :after #("edge-test")
     :pattern "hear the wind story from ?thing"))
  :rooms [lane.id clock.id]
  :closed [clock.id]
  :cast {huw.id lane.id inez.id lane.id}
  :props {key.id clock.id sheet board board high
          high lane.id low lane.id tray lane.id}
  :local {sheet (Entity "feature" "the list sheet" #("sheet" "list")
                 "A pale sheet with Inez's list on it.")
          board (Entity "feature" "the folding board" #("board")
                 "A folding board with a hinge slot and a small lip.")
          high (Entity "feature" "the raised support" #("support")
                "A support for the board when it is raised.")
          low (Entity "feature" "the low rest" #("rest")
               "A low rest for the board when it is flat.")
          tray (Entity "feature" "the paper tray" #("tray")
                "A shallow tray beside the board.")}
  :fixtures [key.id sheet board high low tray]
  :open-holders {sheet "on" board "on" high "on" low "on" tray "on"}
  :aliases {huw.id #("huw") inez.id #("inez") key.id #("bench key")}
  :answers {"where is the bench key" key-place
            "where is the sheet" sheet-place
            "where is the board" board-place
            "what did the test show" test-result
            "what is the plan" plan-state
            "what is happening now" scene-status}
  :village v))

(setv q "what is happening now"
      common #("catch the sheet with inez"
               "what is happening now"
               "hear the board plan from inez"
               "what is happening now"
               "try the hinge with inez"
               "what is happening now"
               "predict the edge will hold with inez"
               "what is happening now"
               "ask huw to fetch the bench key"
               "what is happening now"
               "ask huw to lend the bench key"
               "what is happening now"
               "spread the test sheet with inez"
               "what is happening now"
               "weight the edge with bench key"
               "what is happening now"
               "watch the edge test with inez"
               "what is happening now"
               "compare the board plans with inez"
               "what is happening now"))

(setv walkthroughs
 {"high-return"
  (+ common #("choose the raised board with inez"
              "what is happening now"
              "raise the folding board"
              "what is happening now"
              "tighten the hinge with bench key"
              "what is happening now"
              "set the reading sheet with inez"
              "what is happening now"
              "return the bench key to huw"
              "what is happening now"))
  "flat-end"
  (+ common #("choose the flat board with inez"
              "what is happening now"
              "lay the flat sheet with inez"
              "what is happening now"
              "weight the middle with bench key"
              "what is happening now"
              "watch the middle test with inez"
              "what is happening now"
              "begin the flat sorting with inez"
              "what is happening now"))})

(setv optional-walkthroughs
 {"high-return"
  (+ common #("hear the wind story from inez"
              "choose the raised board with inez"
              "raise the folding board"
              "tighten the hinge with bench key"
              "set the reading sheet with inez"
              "hear the key idea from huw"
              "what is happening now"
              "return the bench key to huw"))
  "flat-end"
  (+ common #("hear the key idea from huw"
              "choose the flat board with inez"
              "lay the flat sheet with inez"
              "weight the middle with bench key"
              "watch the middle test with inez"
              "hear the wind story from inez"
              "what is happening now"
              "begin the flat sorting with inez"))})
