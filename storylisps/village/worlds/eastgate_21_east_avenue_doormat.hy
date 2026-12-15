"A paper pattern for Reem's oval."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-21-east-avenue-doormat")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      patch "oval-paving-patch"
      paper "oval-paper-pattern"
      board "oval-drawing-board"
      sketch "oval-boat-sketch"
      card "oval-measure-card"
      chalk "oval-piece-of-chalk"
      stone "oval-small-stone"
      dash "oval-test-dash"
      first-arc "oval-first-arc"
      second-arc "oval-second-arc")

(assert (= (mat.one "owner") home.id))
(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (not (mat.allowed? "shift" reem.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (in reem.id (faris.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("eastgate-21-east-avenue-doormat"
                     "eastgate-21-east-avenue"
                     "east-avenue"
                     "reem-moss"
                     "faris-moss"))

(defn paper-place [w]
  (at-item w paper))

(defn mat-place [w]
  (+ (at-item w mat.id)
     " The mat is not part of the work on the street."))

(defn sketch-state [w]
  (cond
    (in "wedge-board" w.story)
      (+ "The folded boat sketch is under the drawing board. "
         "A little of the boat shows at the edge; the fold crosses the drawing.")
    (in "fold-sketch" w.story)
      (+ "The boat sketch has been folded. The fold crosses the drawing, "
         "and the ink has left a mark on the other side. " (at-item w sketch))
    (in "board-slip" w.story)
      (+ "Faris's boat sketch slipped off the board. It is still flat. "
         (at-item w sketch))
    True
      (+ "Faris's boat sketch is flat. " (at-item w sketch))))

(defn holding-state [w]
  (cond
    (in "secure-turns" w.story)
      "The small stone holds one corner of the pattern on the paving patch."
    (in "wedge-board" w.story)
      "The board's clips hold the paper; the folded sketch supports the board."
    (in "trade-hands" w.story)
      "Reem is holding the paper while you work on the other side."
    (in "catch-paper" w.story)
      "Reem has a hand on the paper on the paving patch."
    True
      "The paper has caught against the kerb, but nobody has a hand on it yet."))

(defn drawing-state [w]
  (cond
    (or (in "trace-supported" w.story) (in "trace-second" w.story))
      "The paper has a test dash and two chalk arcs. The arcs meet to make an oval."
    (in "trace-first" w.story)
      "The paper has a test dash and the first chalk arc. The other arc is not there yet."
    (in "try-alone" w.story)
      "There is a short test dash on the paper, but no oval yet."
    True
      "There are no chalk marks on the paper yet."))

(defn plan-state [w]
  (cond
    (in "choose-support" w.story)
      (if (in "wedge-board" w.story)
        "Faris chose the folded sketch as a support, and the board is resting on it."
        "Faris chose to make a support, but the board is not resting on it yet.")
    (in "choose-turns" w.story)
      (if (in "trade-hands" w.story)
        "You and Reem chose to take turns, and have changed hands."
        "You and Reem chose to take turns; the change of hands has not happened yet.")
    True
      "No one has chosen between taking turns and making a support yet."))

(setv story-type
  (connected-story
    "Reem's Oval and Faris's Boat"
    street.id
    "A broad sheet of paper skips across East Avenue and catches against the kerb. Reem reaches for it; Faris reaches for a board, and his little boat drawing slides toward its edge. Reem wants an oval paper pattern based on the doormat at home. She needs another pair of hands before the paper gets away again."
    "Help Reem make the oval pattern, either by taking turns or by making a support."
    {"turns-end" #("pattern-on-paving"
                   "The pattern stays on the paving, held by the stone. Faris can still see his boat drawing flat.")
     "support-end" #("pattern-on-board"
                     "The pattern stays clipped to the supported board. Part of Faris's folded boat drawing shows beneath it.")}
    #(
      (Beat "catch-paper" "catch-paper" reem.id
        "You catch the paper with Reem before the breeze can take it past the kerb. Together you slide it onto a clear patch of paving, and she presses one corner with her palm. The sheet gives a dry little crackle. ‘It was meant to lie flat,’ she says, with a quick smile. ‘That seemed easier when I was carrying it.’ Faris brings the board closer."
        "Reem and the visitor caught the paper on the paving."
        :reveal #(#(paper patch))
        :pattern "catch the paper with ?thing")

      (Beat "board-slip" "board-slip" faris.id
        "Faris slides the board onto the patch, hoping its weight will keep the paper still. He forgets his boat sketch is on top. The board stops with a clack, but the sketch keeps going and slips onto the paving. ‘Oh!’ He picks up one edge, sees the drawing has no tear, and lets it lie flat again. Reem keeps her hand on the larger sheet."
        "Faris moved the board, and his sketch slipped onto the paving."
        :after #("catch-paper")
        :reveal #(#(board patch) #(sketch patch))
        :pattern "help ?thing bring the board")

      (Beat "show-measure" "show-measure" reem.id
        "Reem brings a small card from her pocket and lays it beside the paper. She has written the length and width she measured at home, and a little oval to remind her of the shape. ‘I want a paper pattern for a piece of cloth,’ she says. ‘The mat stays where it is. I only need its shape, not the mat itself.’ Faris studies the little drawing."
        "Reem put her measurement card beside the paper."
        :after #("board-slip")
        :reveal #(#(card patch))
        :pattern "read the measurements with ?thing")

      (Beat "try-alone" "try-alone" reem.id
        "Reem takes the chalk and tries to hold one corner while reaching across to make a curve. The far edge rises. Her chalk leaves a short dash where she didn't mean to start, and she catches the paper again before it folds. She sets the chalk back on the paving. ‘I need a hand at this end, or something that will do the holding for us.’"
        "Reem's first try left a short dash and showed she needed help."
        :after #("show-measure")
        :reveal #(#(dash paper))
        :pattern "watch the first try with ?thing")

      (Beat "compare-plans" "compare-plans" faris.id
        "Faris points first to Reem's hand, then to the board. ‘You could hold it while she draws, and then change places,’ he says. ‘Or we could clip it to the board. The board rocks here, but I could fold my boat paper to make a support.’ Reem looks at the sketch. ‘It's yours. You get to decide whether to use it.’ Faris waits for your answer."
        "Faris offered a choice between taking turns and using his sketch as a support."
        :after #("try-alone")
        :pattern "compare the two plans with ?thing")

      (Beat "choose-turns" "choose-turns" reem.id
        "You suggest taking turns. Reem nods and keeps her palm on the paper while you get ready to draw the first half. ‘I'll hold this side. When you've made that curve, we can change hands for the other one.’ Faris moves his fingers away from his boat sketch. The board is still on the paving, and no one has made another chalk line yet."
        "Reem and the visitor chose to take turns."
        :after #("compare-plans") :group "oval-plan"
        :pattern "choose turns with ?thing")

      (Beat "trace-first" "trace-first" reem.id
        "Reem holds the paper while you pick up the chalk. Following the card, you draw a long curve from one end of the sheet toward the other. The chalk makes a soft rasp, and a little white dust gathers beside the line. You return the chalk to the paving. Faris bends to see it. ‘Half a boat,’ he says. Reem laughs. ‘A very round boat.’"
        "The visitor drew the first chalk arc."
        :after #("choose-turns")
        :reveal #(#(first-arc paper))
        :pattern "draw the first curve with ?thing")

      (Beat "trade-hands" "trade-hands" reem.id
        "You take hold of the corner Reem has been pressing. She shifts to the other side and places her hand there before you let go. Faris watches the paper instead of the chalk this time. ‘It didn't jump,’ he says. Reem looks along the first curve and leaves enough room for the next one. The boat sketch stays flat beside the board."
        "The visitor and Reem changed which corners they held."
        :after #("trace-first")
        :pattern "change hands with ?thing")

      (Beat "trace-second" "trace-second" faris.id
        "Faris points to the end of the first chalk line. With Reem holding the other side, you pick up the chalk again and draw a second curve back to the beginning. The two lines meet, making an oval around the little test dash. Faris follows it with one finger in the air, not on the chalk. You set the chalk down beside the patch."
        "The visitor drew the second arc, completing the oval."
        :after #("trade-hands")
        :reveal #(#(second-arc paper))
        :pattern "finish the curve with ?thing")

      (Beat "secure-turns" "secure-turns" faris.id
        "Faris offers the small stone from beside the kerb. You place it on a corner of the pattern, clear of the chalk oval. Reem lifts her hand a little, then all the way; the paper stays on the paving. ‘It can hold that corner for a moment,’ Faris says. He moves his boat sketch farther from the board with the tip of one finger, without folding it."
        "The stone now holds a corner of the pattern."
        :after #("trace-second")
        :reveal #(#(stone paper) #(sketch street.id))
        :pattern "weight the corner with ?thing")

      (Beat "turns-end" "turns-end" reem.id
        "Reem crouches beside the oval and compares it with the little drawing on her card. ‘That's the shape I wanted,’ she says. The stone holds the paper while she looks. Faris lifts his flat sketch from the street just enough to show her the boat, then lays it back where it was. ‘Mine didn't need a second half,’ he says. ‘But it nearly sailed away.’"
        "The finished pattern rests on the paving under the stone."
        :after #("secure-turns")
        :pattern "show the paving pattern to ?thing")

      (Beat "choose-support" "choose-support" faris.id
        "You suggest making a support. Faris looks at his boat drawing for a long moment, then nods. ‘I'll use this. The board can go over it, and we can both have our hands free to draw.’ Reem asks him where he wants the fold; he points across the middle of the paper. The sketch is still flat, and the board is still beside it."
        "Faris chose to use his sketch for a support."
        :after #("compare-plans") :group "oval-plan"
        :pattern "choose the support with ?thing")

      (Beat "fold-sketch" "fold-sketch" faris.id
        "Faris moves his sketch to a clear place on the street and folds it into a thick strip with you. When he opens one edge to check, a line of ink has come away onto the other side. The crease runs straight through his boat. ‘I thought the drawing would stay whole,’ he says. Reem waits while he looks, and he decides to use the folded strip anyway."
        "The sketch was folded; the crease crossed the boat and transferred some ink."
        :after #("choose-support")
        :reveal #(#(sketch street.id))
        :pattern "fold the boat sketch with ?thing")

      (Beat "wedge-board" "wedge-board" faris.id
        "You and Faris slide the folded sketch onto the patch and set the rocking edge of the board on it. The board stops wobbling. Reem lifts the large paper onto the board and closes its two little clips over the corners. A bit of the boat drawing shows beneath the board. Faris presses the edge once. ‘It stays,’ he says, his voice pleased despite the fold."
        "The folded sketch supports the board, and the paper is clipped on top."
        :after #("fold-sketch")
        :reveal #(#(sketch patch) #(board sketch) #(paper board))
        :pattern "brace the board with ?thing")

      (Beat "trace-supported" "trace-supported" reem.id
        "With the paper clipped in place, you pick up the chalk and draw the first curve while Reem reads the card. She points to the end of the line, and you bring a second curve back around to meet it. The board stays steady. You return the chalk to the street, leaving an oval around the small test dash. Faris grins at the shape."
        "The visitor drew both arcs on the supported paper."
        :after #("wedge-board")
        :reveal #(#(first-arc paper) #(second-arc paper))
        :pattern "draw the supported oval with ?thing")

      (Beat "inspect-cost" "inspect-cost" faris.id
        "Faris crouches beside the board and looks at the bit of his sketch that sticks out. The fold cuts through the boat, and he can't see the whole drawing while it is under the board. ‘I wanted the boat flat,’ he says. ‘I also wanted the board to stop moving.’ Reem doesn't lift the board. She offers to help him draw another boat later, and he nods."
        "Faris saw the cost of using his drawing and wanted another boat later."
        :after #("trace-supported")
        :pattern "consider the folded boat with ?thing")

      (Beat "support-end" "support-end" reem.id
        "Reem bends over the board and compares the chalk oval with the little drawing on her card. ‘That's the shape I wanted,’ she says. Faris taps the board gently; the folded paper keeps it from rocking. He doesn't pull his sketch out. Reem leaves the pattern clipped where it is while they look at it together, with the white chalk dust still bright on the paper."
        "The finished pattern remains clipped to the supported board."
        :after #("inspect-cost")
        :pattern "show the board pattern to ?thing")

      (Beat "mat-memory" "mat-memory" reem.id
        "Reem points toward the front of her home. ‘The mat is gray and oval, with a plain face. It's coir, and we use it to wipe our shoes.’ She describes the shape she saw there, not something she can see from the paving. ‘I wanted to use that shape for a cloth. I wrote the measurements down so I wouldn't have to bring the mat out.’"
        "Reem described the doormat from memory."
        :pattern "ask ?thing about the mat")

      (Beat "boat-story" "boat-story" faris.id
        "Faris tells you about the boat on his little strip of paper. ‘I drew the round end first, and then the point. It looks fast, even when the paper isn't moving.’ He traces the shape in the air with a finger. ‘A fold through the middle goes across the boat. I like being able to see the whole thing.’ Reem listens with her head on one side."
        "Faris explained why the drawing matters to him."
        :pattern "ask ?thing about the boat")

      (Beat "dash-memory" "dash-memory" reem.id
        "‘That first dash was mine,’ Reem says. ‘I reached too far and the paper lifted. I caught it, but I couldn't hold both ends and draw the curve at the same time.’ She smiles at Faris. ‘I thought I could manage it alone until the paper showed me otherwise.’ Faris says the dash could be a little wave inside the oval."
        "Reem recalled her first attempt and its stray dash."
        :after #("try-alone")
        :pattern "ask ?thing about the dash")

      (Beat "stone-talk" "stone-talk" faris.id
        "Faris points out the small stone beside the kerb. ‘It's smooth on one side. I found it there when we came out.’ He holds his finger above it to show its size. ‘It might hold a corner of paper, but it wouldn't draw a line.’ Reem says she is glad he noticed it. Faris gives the stone a steady look, then smiles."
        "Faris pointed out a small stone near the kerb."
        :pattern "ask ?thing about the stone")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {reem.id street.id faris.id street.id}
    :props {mat.id home.id
            patch street.id
            paper street.id
            board street.id
            sketch board
            card reem.id
            chalk street.id
            stone street.id
            dash None
            first-arc None
            second-arc None}
    :local {patch (Entity "feature" "paving patch" #("patch")
                    "A clear patch of paving beside the kerb.")
            paper (Entity "feature" "paper pattern" #("pattern" "sheet")
                    "A broad sheet of paper for Reem's oval pattern.")
            board (Entity "feature" "drawing board" #("board")
                    "A board with two little clips along its edge.")
            sketch (Entity "feature" "boat sketch" #("sketch")
                     "A strip of paper with Faris's boat drawn on it.")
            card (Entity "feature" "measure card" #("card")
                   "Reem's card has a length, a width and a little oval.")
            chalk (Entity "feature" "piece of chalk" #("chalk")
                    "A short piece of white chalk.")
            stone (Entity "feature" "small stone" #("stone")
                    "A small stone with one smooth side.")
            dash (Entity "feature" "test dash" #("dash")
                   "A short chalk dash on the paper.")
            first-arc (Entity "feature" "first chalk arc" #("first arc")
                        "One long chalk curve.")
            second-arc (Entity "feature" "second chalk arc" #("second arc")
                         "A chalk curve meeting the first one.")}
    :fixtures [mat.id patch paper board sketch card chalk stone dash first-arc second-arc]
    :open-holders {patch "on" board "on" sketch "on" paper "on"}
    :aliases {reem.id #("reem") faris.id #("faris") mat.id #("doormat")}
    :answers {"where is the paper pattern" paper-place
              "where is the doormat" mat-place
              "what happened to the boat sketch" sketch-state
              "what is holding the paper" holding-state
              "what is drawn on the paper" drawing-state
              "which plan did they choose" plan-state}
    :village v))

(setv common
  #("ask reem about the mat"
    "where is the paper pattern"
    "catch the paper with reem"
    "where is the paper pattern"
    "help faris bring the board"
    "where is the paper pattern"
    "read the measurements with reem"
    "where is the paper pattern"
    "watch the first try with reem"
    "where is the paper pattern"
    "compare the two plans with faris"
    "where is the paper pattern"))

(setv walkthroughs
  {"turns-end"
    (+ common
       #("choose turns with reem"
         "where is the paper pattern"
         "draw the first curve with reem"
         "where is the paper pattern"
         "change hands with reem"
         "where is the paper pattern"
         "finish the curve with faris"
         "where is the paper pattern"
         "weight the corner with faris"
         "where is the paper pattern"
         "show the paving pattern to reem"))
   "support-end"
    (+ common
       #("choose the support with faris"
         "where is the paper pattern"
         "fold the boat sketch with faris"
         "where is the paper pattern"
         "brace the board with faris"
         "where is the paper pattern"
         "draw the supported oval with reem"
         "where is the paper pattern"
         "consider the folded boat with faris"
         "where is the paper pattern"
         "show the board pattern to reem"))})

(setv optional-walkthroughs
  {"support-end"
    (+ common
       #("ask faris about the boat"
         "ask faris about the stone"
         "ask reem about the dash"
         "what happened to the boat sketch"
         "choose the support with faris"
         "which plan did they choose"
         "fold the boat sketch with faris"
         "what happened to the boat sketch"
         "brace the board with faris"
         "where is the paper pattern"
         "what is holding the paper"
         "draw the supported oval with reem"
         "what is drawn on the paper"
         "consider the folded boat with faris"
         "show the board pattern to reem"))})
