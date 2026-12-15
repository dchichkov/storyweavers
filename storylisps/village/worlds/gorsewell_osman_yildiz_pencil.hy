"Osman's Arrow in the Light."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "osman-yildiz-pencil")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-25-haw-lane")
      road (v.fact "haw-lane"))

(assert (and (= (pencil.one "owner") osman.id)
             (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "loan") "ask")
             (pencil.allowed? "lend" osman.id)
             (pencil.allowed? "shift" osman.id)))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get osman.fields "role") "driver")))
(assert (and (= (get sena.fields "pronouns") "she")
             (= (sena.one "parent") osman.id)))
(assert (and (= (get usha.fields "pronouns") "she")
             (in osman.id (usha.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("osman-yildiz-pencil" "osman-yildiz" "sena-yildiz"
                     "usha-patel" "gorsewell-25-haw-lane" "haw-lane")
      sheet "arrow-scene-sheet"
      board "arrow-scene-board"
      patch "arrow-scene-patch"
      tray "arrow-scene-tray"
      stone "arrow-scene-stone"
      mark "arrow-scene-mark")

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn stone-place [w]
  (at-item w stone))

(defn arrow-state [w]
  (cond
    (in "turn-sheet" w.story)
      "The sheet has been turned. The arrow on its face points toward the high side; the shadow seen through the back pointed the other way."
    (in "trace-shadow" w.story)
      "Usha saw an arrow through the back of the sheet and thought it pointed toward the drain. Sena wants to turn the sheet before they use it."
    True
      "The sheet has an arrow, but nobody has yet checked which side they are reading."))

(defn promise-state [w]
  (cond
    (in "lend-pencil" w.story)
      "Osman agreed to lend his pencil to you and placed it in your hand."
    (in "choose-own" w.story)
      "Osman chose to write himself. He has not lent his pencil."
    (in "choose-loan" w.story)
      "Osman agreed to the loan, but he has not yet handed over the pencil."
    (in "hear-promise" w.story)
      "Osman told Sena he would decide before anyone borrowed his pencil. He has not agreed to lend it yet."
    True
      "Sena remembers a promise about the pencil, but Osman has not yet told you what he promised."))

(defn route-state [w]
  (cond
    (in "write-visitor" w.story)
      "You added a pencil mark beside the arrow on the face of the sheet."
    (in "write-osman" w.story)
      "Osman added a pencil mark beside the arrow on the face of the sheet."
    (in "turn-sheet" w.story)
      "The arrow on the face points toward the high side. No one has added the new mark yet."
    True
      "The face of the sheet has not yet been checked for the direction."))

(defn plan-state [w]
  (cond
    (in "loan-end" w.story)
      "You have the pencil on loan; the marked sheet remains on the board."
    (in "own-end" w.story)
      "Osman wrote the mark himself; the sheet is on the tray."
    (in "choose-loan" w.story)
      "Osman chose to lend you the pencil so you can add the mark."
    (in "choose-own" w.story)
      "Osman chose to add the mark himself and use the tray."
    (in "compare-arrows" w.story)
      "Osman can lend you the pencil, or he can write the mark himself."
    True
      "No one has chosen how to add the mark."))

(setv story-type
  (connected-story
    "Osman's Arrow in the Light"
    road.id
    "A gust lifts a sheet from a board on Haw Lane. Sena reaches for it, Usha calls out, and the corner snaps against Osman's boot. The sheet has a direction for a parcel, but the light is coming through the paper. Osman wants the direction clear before he takes the parcel on. Usha wants him to find the right side without another trip."
    "Catch up with the sheet, find the true arrow, and help put a clear mark beside it."
    {"loan-end" #("pencil-on-loan"
                  "The marked sheet stays under the stone. You have Osman's pencil on loan.")
     "own-end" #("pencil-on-board"
                 "The marked sheet stays on the tray. Osman's pencil rests on the board.")}
    #(
      (Beat "catch-sheet" "catch-sheet" sena.id
        "You reach with Sena, but the gust gets there first. The sheet slides off the board and glides across the paving to a gravel patch. A small stone stops one corner. ‘I thought I had it,’ Sena says, holding up an empty hand. Usha takes a quick step after it, then stops when the paper lifts again."
        "The catch failed and the sheet slid onto the gravel patch."
        :reveal #(#(sheet patch))
        :pattern "catch the sheet with ?thing")

      (Beat "rescue-sheet" "rescue-sheet" usha.id
        "You and Usha approach from opposite sides. She holds the near corner while you lift the far one, and together you return the sheet to the board. Usha keeps a hand on it as the breeze drops. ‘There. I only need to see which way it points,’ she says. The stone remains on the gravel."
        "The sheet is back on the board."
        :after #("catch-sheet")
        :reveal #(#(sheet board))
        :pattern "rescue the sheet with ?thing")

      (Beat "trace-shadow" "trace-shadow" sena.id
        "Usha leans over the sheet. Light comes through the thin paper, and an arrow shows on the side facing her. ‘Toward the drain,’ she says. ‘I'll tell Osman to use that side.’ Sena puts a finger beside the line without touching it. ‘Wait. Is this the side you wrote on?’ Usha looks again but cannot tell."
        "Usha read the shadow as an arrow toward the drain."
        :after #("rescue-sheet")
        :pattern "trace the shadow with ?thing")

      (Beat "turn-sheet" "turn-sheet" sena.id
        "You lift the edge while Sena holds the other corner. The sheet turns over, and the arrow on its face points toward the high side, away from the drain. Usha lets out a breath. ‘I read it through the back. I was about to send him the wrong way.’ She presses the sheet flat on the board."
        "Turning the sheet showed that the face points toward the high side."
        :after #("trace-shadow")
        :pattern "turn the sheet with ?thing")

      (Beat "hear-promise" "hear-promise" osman.id
        "Sena says, ‘Dad, remember what you told me about your pencil?’ Osman nods. ‘I promised I'd decide before anyone borrowed it.’ He goes inside his home and returns with the brown pencil from his desk. He holds it up in the soft light. ‘I can lend it, or I can make the mark. First let's be sure what we need.’"
        "Osman recalled his promise and brought his pencil outside."
        :after #("turn-sheet")
        :reveal #(#(pencil.id osman.id))
        :pattern "hear the promise from ?thing")

      (Beat "compare-arrows" "compare-arrows" usha.id
        "Usha points from the true arrow to the high side of the lane. ‘A second mark beside it would help me read it quickly,’ she says. Osman wants the same clear direction for his parcel. You could borrow his pencil and add the mark while the sheet stays on the board, or he could write it and move the sheet onto the tray."
        "The two ways to add the mark are ready."
        :after #("hear-promise")
        :pattern "compare the arrows with ?thing")

      (Beat "choose-loan" "choose-loan" osman.id
        "‘May I borrow it and make the mark?’ you ask. Osman looks at Sena, then nods. ‘Yes. You can keep it for now, and bring it back to me later.’ Sena smiles. ‘That's what you promised, Dad: you'd decide.’ The pencil is still in Osman's hand. The sheet remains flat on the board."
        "Osman agreed to lend the pencil but has not handed it over."
        :after #("compare-arrows")
        :group "pencil-choice"
        :pattern "choose to borrow from ?thing")

      (Beat "lend-pencil" "lend-pencil" osman.id
        "Osman places the pencil in your hand, gray end first. Its wood feels light and smooth. ‘A small mark beside the arrow will do,’ he says. You have his permission to keep the pencil on loan for now. Sena holds the edge of the sheet so it will not lift while you get ready to write."
        "Osman handed you his pencil on loan."
        :after #("choose-loan")
        :reveal #(#(pencil.id "pack"))
        :pattern "receive the pencil from ?thing")

      (Beat "write-visitor" "write-visitor" sena.id
        "Sena holds the sheet steady while you draw a short, dark mark beside the arrow on its face. The point moves toward the high side, just as the arrow does. ‘Now I can see it without lifting the paper,’ Usha says. You lift the pencil away. The new mark stays beside the arrow on the sheet."
        "You added a visible mark beside the true arrow."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :reveal #(#(mark sheet))
        :pattern "write the upper mark with ?thing")

      (Beat "weight-board" "weight-board" usha.id
        "Usha points out the small stone on the gravel. You pick it up and set it on the sheet, clear of both arrow and new mark. The next breath of air lifts an edge but cannot carry the paper off. ‘Good,’ Usha says. ‘I can read that from here.’ Sena takes her hand away from the corner."
        "The stone now holds the marked sheet on the board."
        :after #("write-visitor")
        :reveal #(#(stone sheet))
        :pattern "weight the board sheet with ?thing")

      (Beat "loan-end" "finish-loan" osman.id
        "Osman looks at the mark from the high side of the lane, then gives you a quick smile. ‘That's the direction I need.’ He asks you to bring his pencil back later; for now he is happy for you to keep it on loan. Usha can read the sheet on the board, and the stone holds its corner."
        "You keep the borrowed pencil while the sheet stays on the board."
        :after #("weight-board")
        :carry #(pencil.id)
        :pattern "finish the loan with ?thing")

      (Beat "choose-own" "choose-own" osman.id
        "‘Would you rather write it yourself?’ you ask. Osman turns the pencil between his fingers. ‘Yes. I know how much room I need beside that arrow.’ He points to the shallow tray. ‘Then let's use that; its edge may help keep the sheet from sliding.’ He has not written or moved the sheet yet."
        "Osman chose to write himself and use the tray."
        :after #("compare-arrows")
        :group "pencil-choice"
        :pattern "choose the writing for ?thing")

      (Beat "write-osman" "write-osman" osman.id
        "Osman bends over the board and adds a short pencil mark beside the arrow on the face. He follows the arrow toward the high side, then sets his pencil on the board beside the sheet. ‘There,’ he says quietly. Usha reads the two marks together. ‘That's much clearer than the shadow I saw.’"
        "Osman marked the sheet and set his pencil on the board."
        :after #("choose-own")
        :reveal #(#(mark sheet) #(pencil.id board))
        :pattern "mark the page with ?thing")

      (Beat "shift-tray" "shift-tray" usha.id
        "Usha holds the tray while you lift the sheet by two corners and settle it inside. The new mark moves with the paper and remains visible. One edge of the sheet rests against the side of the tray. ‘I can carry a tray without putting a thumb over the arrow,’ Usha says, though she leaves it where it is for now."
        "You moved the marked sheet from the board to the tray."
        :after #("write-osman")
        :reveal #(#(sheet tray))
        :pattern "shift the sheet with ?thing")

      (Beat "weight-tray" "weight-tray" sena.id
        "Sena points to the stone on the gravel. You set it on the sheet inside the tray, away from the arrow. She gives the tray a gentle push; the paper stays in place. ‘I like that I can still read it,’ she says. Osman's pencil remains on the board, where he set it after writing."
        "The stone now holds the marked sheet in the tray."
        :after #("shift-tray")
        :reveal #(#(stone sheet))
        :pattern "weight the tray sheet with ?thing")

      (Beat "own-end" "finish-own" osman.id
        "Osman reads the arrow once more from beside the tray. ‘High side,’ he says, and Usha answers, ‘High side.’ He leaves his pencil on the board for the moment and reaches for the parcel. Sena grins at the sheet. The tray edge and the small stone keep it in place as a little air moves along the lane."
        "The marked sheet remains in the tray and the pencil on the board."
        :after #("weight-tray")
        :pattern "finish the writing with ?thing")

      (Beat "sena-memory" "recall-promise" sena.id
        "‘I used to ask Dad to lend things for me,’ Sena says. ‘Once I nearly handed his pencil to a friend without asking him. He said he'd rather decide about his own things, and he promised he'd tell me before he lent it.’ She smiles at the memory. ‘I can ask. I can't make the choice for him.’"
        "Sena recalled why Osman makes the lending decision."
        :after #("hear-promise")
        :pattern "recall the promise with ?thing")

      (Beat "usha-light" "discuss-light" usha.id
        "Usha holds her hand up to the light, then turns it over. ‘I saw the line through the back and thought I was seeing the front,’ she says. ‘I was so ready to give a direction that I didn't turn the paper.’ She gives Sena a quick smile. ‘Your question saved me a walk toward the drain.’"
        "Usha described her earlier mistake with the light."
        :after #("turn-sheet")
        :pattern "discuss the light with ?thing")

      (Beat "osman-pencil" "discuss-pencil" osman.id
        "‘It's a plain wooden pencil,’ Osman says. ‘I keep it at my desk when I'm not using it. It feels good in my hand, and I use it to write.’ He rubs his thumb and finger together as if holding it. ‘I'm not asking anyone to guess what I want done with it. You can ask me.’"
        "Osman described his pencil and how he keeps it."
        :after #("hear-promise")
        :pattern "discuss the pencil with ?thing")

      (Beat "usha-tray" "discuss-tray" usha.id
        "Usha taps the edge of the shallow tray. ‘This side is just high enough for a sheet to rest against,’ she says. ‘The board is flatter and gives a good surface for writing. I brought the tray out because I wanted a place for the paper while we looked at it. Either one can stay here for the moment.’"
        "Usha explained why she brought the tray."
        :after #("rescue-sheet")
        :pattern "discuss the tray with ?thing")

      (Beat "sena-question" "recall-question" sena.id
        "Sena looks toward the drain. ‘When Usha read the shadow, I almost went along with her. Then I saw the fold and thought about which side we had up.’ She makes a small turning motion with her hand. ‘I didn't know the answer until we turned it. I'm glad you helped me hold the other corner.’"
        "Sena recalled the question that led to turning the sheet."
        :after #("turn-sheet")
        :pattern "recall the turning with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {osman.id road.id sena.id road.id usha.id road.id}
    :props {pencil.id home.id
            sheet board board road.id patch road.id tray road.id
            stone patch mark None}
    :local {sheet (Entity "feature" "the arrow sheet" #("sheet" "paper")
                    "A thin sheet of paper with a fold and an arrow.")
            board (Entity "feature" "the flat board" #("board")
                    "A flat board beside the lane, with room for a sheet.")
            patch (Entity "feature" "the gravel patch" #("patch" "gravel")
                    "A small patch of gravel beside the paving.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low edge.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone, broad enough to hold a corner of paper.")
            mark (Entity "feature" "the pencil mark" #("mark")
                   "A short pencil mark beside the arrow.")}
    :fixtures [pencil.id sheet board patch tray stone mark]
    :open-holders {board "on" patch "on" tray "in" sheet "on"}
    :aliases {osman.id #("osman")
              sena.id #("sena")
              usha.id #("usha")
              pencil.id #("pencil" "osman pencil")}
    :answers {"where is the sheet" sheet-place
              "where is osmans pencil" pencil-place
              "where is the stone" stone-place
              "which way does the arrow point" arrow-state
              "what was the promise" promise-state
              "what mark is on the sheet" route-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("catch the sheet with sena"
    "where is the sheet"
    "rescue the sheet with usha"
    "where is the sheet"
    "trace the shadow with sena"
    "which way does the arrow point"
    "turn the sheet with sena"
    "which way does the arrow point"
    "where is osmans pencil"
    "hear the promise from osman"
    "where is osmans pencil"
    "what was the promise"
    "compare the arrows with usha"
    "what is the plan"))

(setv walkthroughs
  {"loan-end"
   (+ common
      #("choose to borrow from osman"
        "what was the promise"
        "where is osmans pencil"
        "receive the pencil from osman"
        "where is osmans pencil"
        "what mark is on the sheet"
        "write the upper mark with sena"
        "what mark is on the sheet"
        "where is the stone"
        "weight the board sheet with usha"
        "where is the stone"
        "finish the loan with osman"))
   "own-end"
   (+ common
      #("choose the writing for osman"
        "what was the promise"
        "where is osmans pencil"
        "mark the page with osman"
        "where is osmans pencil"
        "what mark is on the sheet"
        "where is the sheet"
        "shift the sheet with usha"
        "where is the sheet"
        "where is the stone"
        "weight the tray sheet with sena"
        "where is the stone"
        "finish the writing with osman"))})

(setv optional-walkthroughs
  {"loan-end"
   (+ common
      #("recall the promise with sena"
        "discuss the light with usha"
        "discuss the pencil with osman"
        "discuss the tray with usha"
        "recall the turning with sena"
        "choose to borrow from osman"
        "receive the pencil from osman"
        "write the upper mark with sena"
        "weight the board sheet with usha"
        "finish the loan with osman"))
   "own-end"
   (+ common
      #("choose the writing for osman"
        "mark the page with osman"
        "shift the sheet with usha"
        "weight the tray sheet with sena"
        "recall the promise with sena"
        "discuss the light with usha"
        "discuss the pencil with osman"
        "discuss the tray with usha"
        "recall the turning with sena"
        "finish the writing with osman"))})
