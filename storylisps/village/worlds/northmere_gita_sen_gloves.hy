"Rain, red gloves, and a drawing on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "gita-sen-gloves")
      gita (v.fact "gita-sen")
      kim (v.fact "kim-ross")
      home (v.fact "northmere-31-mirror-turn")
      locker (v.fact "basin-edge-locker")
      street (v.fact "mirror-turn")
      lane (v.fact "northmere-lane"))

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") gita.id)
             (gloves.allowed? "shift" gita.id)
             (gloves.allowed? "lend" gita.id)))
(assert (and (= (get gita.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")
             (in kim.id (gita.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get locker.fields "access") "staff")
             (in kim.id (locker.targets "stewards"))))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("gita-sen-gloves" "gita-sen" "kim-ross"
                     "northmere-31-mirror-turn" "basin-edge-locker"
                     "mirror-turn" "northmere-lane")
      awning "rain-turn-awning"
      hook "rain-turn-hook"
      bench "rain-turn-bench"
      shelf "rain-turn-shelf"
      patch "rain-turn-patch"
      box "rain-turn-box"
      tray "rain-turn-tray"
      board "rain-turn-board"
      cover "rain-turn-cover"
      tracing "rain-turn-tracing")

(defn gloves-place [w]
  (at-item w gloves.id))

(defn tracing-place [w]
  (at-item w tracing))

(defn box-place [w]
  (at-item w box))

(defn tray-place [w]
  (at-item w tray))

(defn board-place [w]
  (at-item w board))

(defn tracing-condition [w]
  (cond
    (in "cover-board" w.story)
    "One corner got wet on the bench. The tracing is flat under the clear cover; Kim can see the fine line in the daylight."
    (in "shelf-line" w.story)
    "One corner got wet on the bench. The tracing is on the shelf, with an edge curved up; the fine line is hard to see in the shade."
    (in "shelf-paper" w.story)
    "One corner got wet on the bench. The tracing is on the narrow shelf, with an edge curved up."
    (in "board-paper" w.story)
    "One corner got wet on the bench. The tracing is flat on the board, but the cover is not over it yet."
    (in "spot-drip" w.story)
    "One corner got wet on the bench. Kim has not said the drawing is no good."
    (in "bench-paper" w.story)
    "Kim has set the tracing on the bench, but nobody has checked the corner yet."
    True
    "Kim has the tracing. Its fine line has not been checked in this rain."))

(defn choice-state [w]
  (cond
    (in "choose-shelf" w.story)
    "Gita and Kim chose the shelf. The choice itself did not move the tracing."
    (in "choose-board" w.story)
    "Gita and Kim chose the board outside. The choice itself did not move the tracing."
    (in "compare-places" w.story)
    "They have compared the shelf and the board, but have not chosen either."
    True
    "They have not compared the two places yet."))

(defn shelter-state [w]
  (if (in "clear-bench" w.story)
    "Gita and Kim stepped under the awning after the box was moved. The bench is there too."
    "Gita and Kim are outside the awning. The box is still on the bench."))

(setv story-type
  (connected-story
    "The Red Gloves and the Rain Line"
    street.id
    "A sheet of tracing paper snaps against Kim's coat as rain comes across Mirror Turn. Kim catches one edge; Gita catches the other. Under a small canvas awning beside the public way, a box takes up the space where two people might sit. Gita's red gloves hang on a hook there. A bench, a narrow shelf, and a board offer different places for Kim's drawing, which needs careful handling."
    "Make room for Gita and Kim, then help them protect the tracing in a place they choose."
    {"shelf-end" #("tracing-on-shelf" "The tracing stays on the sheltered shelf, and Gita and Kim have room under the awning.")
     "board-end" #("tracing-under-cover" "The tracing stays flat under its clear cover outside, where daylight shows the fine line.")}
    #(
      (Beat "steady-paper" "steady-paper" kim.id
        "Kim has both hands on the tracing now, but the paper still flaps. You steady the loose edge while they bring it against their coat. ‘There's a line here I need to see,’ they say, almost too quietly for the rain. Gita points to the awning. ‘We can wait there if we make a little room.’ The paper remains in Kim's hands."
        "You steadied the tracing while Kim held it."
        :pattern "steady the tracing with ?thing")

      (Beat "lend-gloves" "lend-gloves" gita.id
        "Gita looks at Kim's bare hands. ‘Mine are on the hook. Would you like them?’ Kim nods, and she takes her red wool gloves down and lends them the pair. Kim pulls them on, then holds the tracing again. ‘Warm already,’ they say. Gita smiles. ‘Good. You can give them back when we're out of this rain.’"
        "Gita lent her gloves to Kim."
        :after #("steady-paper")
        :reveal #(#(gloves.id kim.id))
        :pattern "lend the gloves with ?thing")

      (Beat "clear-bench" "clear-bench" gita.id
        "At Gita's suggestion, you lift the closed wooden box off the bench and set it on the patch outside the awning. Its flat lid keeps the rain off what is inside. Gita and Kim step under the canvas and sit down together, Kim keeping the tracing against their coat. ‘That's better,’ Gita says, making room for Kim's elbow."
        "You moved the box outside; Gita and Kim took shelter."
        :after #("lend-gloves")
        :reveal #(#(box patch) #(gita.id awning) #(kim.id awning))
        :pattern "clear the bench with ?thing")

      (Beat "bench-paper" "bench-paper" kim.id
        "Kim wants to free a hand to tuck the tracing inside their coat. They set it beside them on the bench, where the wood looks dry. A drop slips from the edge of the canvas and lands near the paper. Kim has been watching the coat rather than the drop. ‘Just a moment,’ they say, opening the coat wider."
        "Kim set the tracing on the bench."
        :after #("clear-bench")
        :reveal #(#(tracing bench))
        :pattern "make space in the coat with ?thing")

      (Beat "spot-drip" "spot-drip" gita.id
        "You point out the dark corner. Gita leans over without touching it. Another drop lands on the bench just beyond the tracing. Kim sees the wet mark and makes a face. ‘I thought that side was dry. I was looking at the seat, not the edge of the canvas.’ The rest of the paper still looks pale."
        "You and Gita noticed the wet corner and the drip."
        :after #("bench-paper")
        :pattern "point out the drip to ?thing")

      (Beat "test-line" "test-line" kim.id
        "You turn the dry edge of the tracing a little toward the light. Kim bends close. A fine curved line runs near the damp corner, but it has not washed away. ‘There it is,’ they say. ‘Please don't rub it.’ They had thought the whole drawing might be lost. Now they want a place where they can see the line without pressing it."
        "Kim saw that the fine line was still there."
        :after #("spot-drip")
        :pattern "show the fine line to ?thing")

      (Beat "compare-places" "compare-places" gita.id
        "Gita points to the narrow shelf under the inner edge of the canvas. A tin tray is on it. ‘Dry, but not very bright.’ Kim points outside to a flat board and a clear cover leaning against the awning. ‘More light, if we cover the paper. The board would have to go out in the rain.’ Neither touches the tracing yet."
        "Gita and Kim compared the shelf and the covered board."
        :after #("test-line")
        :pattern "compare the two places with ?thing")

      (Beat "choose-shelf" "choose-shelf" gita.id
        "‘The shelf, please,’ Gita says after you suggest it. Kim studies the narrow space and agrees. The paper may have to curve at one edge, and the shade may make the fine line hard to see, but they want it out of the rain. The tray is still on the shelf, and the tracing is still on the bench."
        "They chose the shelf without moving the tracing."
        :after #("compare-places") :group "paper-place"
        :pattern "choose the dry shelf with ?thing")

      (Beat "shift-tray" "shift-tray" gita.id
        "You lift the tin tray from the shelf and set it on the closed box outside. Rain taps the tray, making Gita glance up. ‘That sounds much worse than it is,’ she says. The tray has no paper in it, and its metal can get wet. The shelf is clear now; Kim keeps an eye on the tracing on the bench."
        "You moved the empty tin tray onto the box."
        :after #("choose-shelf")
        :reveal #(#(tray box))
        :pattern "shift the tray with ?thing")

      (Beat "shelf-paper" "shelf-paper" kim.id
        "Kim supports the dry edge while you lift the tracing onto the shelf. It is wider than the shelf, so one edge curves gently up the wall. The damp corner is not against the wall, and no part hangs over the drip. Kim takes their hands away slowly. ‘It can rest there,’ they say. The line is in the shade."
        "You and Kim moved the tracing onto the shelf."
        :after #("shift-tray")
        :reveal #(#(tracing shelf))
        :pattern "lift the tracing to the shelf with ?thing")

      (Beat "shelf-line" "shelf-line" kim.id
        "Kim leans toward the shelf and turns their head from side to side. ‘I can just see it, but not well enough to follow it.’ Gita offers to hold the tracing up, then stops when Kim points to the curved edge. Kim would rather leave it alone until the rain stops. The paper is dry from new drops, though the corner remains damp."
        "Kim found the line hard to see on the shaded shelf."
        :after #("shelf-paper")
        :pattern "study the shaded line with ?thing")

      (Beat "shelf-end" "shelf-end" gita.id
        "Gita shifts along the bench so Kim can sit back. Outside, the tin tray gives another bright little tap. ‘We'll have to wait for the light,’ Kim says. ‘But the drawing isn't getting any more wet there.’ Gita holds out an elbow for them to lean on. Kim accepts, keeping the borrowed gloves on their hands."
        "The tracing rests on the shelf while Gita and Kim shelter."
        :after #("shelf-line")
        :pattern "wait beside the shelf with ?thing")

      (Beat "choose-board" "choose-board" kim.id
        "Kim looks from the rain to the board. ‘It sounds like the wrong way round, putting it outside. But the cover is clear, and I'd have room to see the whole line.’ Gita agrees to try it. They have not moved the board, cover, or tracing. The tracing remains on the bench while you make a place for it."
        "They chose the covered board without moving the tracing."
        :after #("compare-places") :group "paper-place"
        :pattern "choose the covered board with ?thing")

      (Beat "move-board" "move-board" gita.id
        "You take the flat board from where it leans against the awning and set it on the patch outside, beside the box. Rain marks its bare surface. Gita points out the clear cover but keeps the tracing where it is for now. ‘I wouldn't have chosen the wet place first,’ she says. ‘Let's see what the cover does.’"
        "You moved the board outside; the tracing stayed on the bench."
        :after #("choose-board")
        :reveal #(#(board patch))
        :pattern "set the board outside with ?thing")

      (Beat "board-paper" "board-paper" kim.id
        "Kim wipes the board with a dry part of their coat. You carry the tracing by its dry edges and lay it flat there while Kim holds the clear cover ready. Rain is still falling, so neither of you pauses to study the line. The paper has left the dripping bench; it is on the board but not yet under the cover."
        "You laid the tracing flat on the board."
        :after #("move-board")
        :reveal #(#(tracing board))
        :pattern "set the tracing on the board with ?thing")

      (Beat "cover-board" "cover-board" kim.id
        "Together you lower the clear cover over the tracing. It rests on the board around the paper rather than pressing the drawing. Drops gather on top, but the sheet remains visible through it. Kim crouches beside the patch and follows the fine curve with one gloved finger on the cover. ‘There! I couldn't see that from the bench.’"
        "You and Kim covered the tracing and saw the line."
        :after #("board-paper")
        :reveal #(#(cover board))
        :pattern "cover the tracing with ?thing")

      (Beat "board-end" "board-end" gita.id
        "Gita looks through the cover from the edge of the awning. The line is clear even with rain on the cover, and the whole sheet lies flat. Kim comes back under the canvas beside her. ‘I thought the board outside was a bad idea,’ Gita says. ‘I'm glad we tried it.’ Kim lifts a red hand in a small wave."
        "The covered tracing stays flat outside while Gita and Kim shelter."
        :after #("cover-board")
        :pattern "view the covered drawing with ?thing")

      (Beat "glove-story" "glove-story" gita.id
        "‘I brought the gloves out with me,’ Gita says. ‘I hung them up when I stopped here, because I wanted my hands free.’ She smiles at Kim. ‘They were made for keeping hands warm, not for holding a place on a hook all afternoon.’ Kim rubs their palms together inside the wool and gives her a nod of thanks."
        "Gita explained why she brought her gloves."
        :after #("lend-gloves")
        :pattern "ask ?thing about the red wool")

      (Beat "drip-story" "drip-story" gita.id
        "Gita points to the canvas edge. ‘I saw the drop only when you did. The bench looked dry from where I was sitting.’ She glances at Kim. ‘I'm sorry I didn't notice sooner.’ Kim shakes their head. ‘I set it there. We both know where that drop falls now.’ Rain ticks on the path beyond the awning."
        "Gita described noticing the drip."
        :after #("spot-drip")
        :pattern "ask ?thing about the canvas edge")

      (Beat "line-story" "line-story" kim.id
        "Kim holds up a finger and draws a curve in the air. ‘The fine line is the bit I was trying to follow. I made this tracing so I could see that curve away from the original.’ They lower their hand. ‘When the corner went dark, I thought the line had gone with it. You showed me it was still there.’"
        "Kim explained why the fine line matters."
        :after #("test-line")
        :pattern "ask ?thing about the curve")

      (Beat "space-story" "space-story" gita.id
        "Gita rests her hand on the bench. ‘Before you moved the box, I could see a place for one of us, but not the two of us together. I didn't want Kim standing in the rain with that paper while I sat down.’ She looks toward Kim. ‘The two places we spoke about for the drawing each ask something different of us.’"
        "Gita explained why making room mattered to her."
        :after #("compare-places")
        :pattern "ask ?thing about the room")
      )
    :rooms [street.id lane.id home.id locker.id]
    :closed [home.id locker.id]
    :cast {gita.id street.id kim.id street.id}
    :props {gloves.id hook
            awning street.id
            hook awning
            bench awning
            shelf awning
            patch street.id
            box bench
            tray shelf
            board awning
            cover awning
            tracing kim.id}
    :local
    {awning (Entity "feature" "the canvas awning" #("awning")
              "A small canvas awning stands beside the public way.")
     hook (Entity "feature" "the awning hook" #("hook")
            "A hook hangs under the canvas.")
     bench (Entity "feature" "the bench" #("bench")
             "A bench stands beneath the canvas.")
     shelf (Entity "feature" "the narrow shelf" #("shelf")
             "A narrow shelf sits under the inner edge of the canvas.")
     patch (Entity "feature" "the outside patch" #("patch")
             "A flat patch of paving lies just outside the awning.")
     box (Entity "feature" "the wooden box" #("box")
           "A wooden box has a flat, closed lid.")
     tray (Entity "feature" "the tin tray" #("tray")
            "A shallow, empty tin tray can stand a little rain.")
     board (Entity "feature" "the flat board" #("board")
             "A board is broad enough for the tracing to lie flat.")
     cover (Entity "feature" "the clear cover" #("cover")
             "A clear cover can rest on the edges of the board, above a sheet of paper.")
     tracing (Entity "feature" "the tracing" #("tracing" "drawing" "paper")
               "A sheet of tracing paper that needs careful handling has a fine curved line.")}
    :fixtures [gloves.id awning hook bench shelf patch box tray board cover tracing]
    :open-holders {awning "in" hook "on" bench "on" shelf "on"
                   patch "on" box "on" board "on"}
    :aliases {gita.id #("gita") kim.id #("kim") gloves.id #("gloves")}
    :answers {"where are gitas gloves" gloves-place
              "where is the tracing" tracing-place
              "where is the box" box-place
              "where is the tray" tray-place
              "where is the board" board-place
              "what happened to the tracing" tracing-condition
              "what did they choose" choice-state
              "who is under the awning" shelter-state}
    :village v))

(setv common
  #("steady the tracing with kim"
    "where are gitas gloves"
    "lend the gloves with gita"
    "where are gitas gloves"
    "where is the box"
    "who is under the awning"
    "clear the bench with gita"
    "where is the box"
    "who is under the awning"
    "where is the tracing"
    "make space in the coat with kim"
    "where is the tracing"
    "what happened to the tracing"
    "point out the drip to gita"
    "what happened to the tracing"
    "show the fine line to kim"
    "compare the two places with gita"
    "what did they choose"))

(setv walkthroughs
  {"shelf-end"
   (+ common
      #("choose the dry shelf with gita"
        "what did they choose"
        "where is the tray"
        "shift the tray with gita"
        "where is the tray"
        "where is the tracing"
        "lift the tracing to the shelf with kim"
        "where is the tracing"
        "what happened to the tracing"
        "study the shaded line with kim"
        "what happened to the tracing"
        "wait beside the shelf with gita"))
   "board-end"
   (+ common
      #("choose the covered board with kim"
        "what did they choose"
        "where is the board"
        "set the board outside with gita"
        "where is the board"
        "where is the tracing"
        "set the tracing on the board with kim"
        "where is the tracing"
        "what happened to the tracing"
        "cover the tracing with kim"
        "where is the tracing"
        "what happened to the tracing"
        "view the covered drawing with gita"))})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask gita about the red wool"
        "ask gita about the canvas edge"
        "ask kim about the curve"
        "choose the covered board with kim"
        "what did they choose"
        "where is the board"
        "set the board outside with gita"
        "where is the board"
        "where is the tracing"
        "set the tracing on the board with kim"
        "where is the tracing"
        "cover the tracing with kim"
        "what happened to the tracing"
        "ask gita about the room"
        "view the covered drawing with gita"))})
