"Ren's welcome takes a turn on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-29-copper-way")
      road (v.fact "copper-way")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      ula (v.fact "ula-dunn")
      next-road (v.fact "nettle-end")
      paving "welcome-scene-paving"
      box "welcome-scene-box"
      board "welcome-scene-board"
      sheet "welcome-scene-sheet"
      clip "welcome-scene-clip")

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") road.id)
             (in ren.id (home.targets "residents"))))
(assert (and (= (get ren.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")
             (= (get ula.fields "pronouns") "she")))
(assert (= (road.attribute "access") "open"))
(assert (in next-road.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("coppermead-29-copper-way" "copper-way" "ren-tan"
                     "mika-north" "ula-dunn" "nettle-end"))

(defn sheet-place [w] (at-item w sheet))

(defn clip-place [w] (at-item w clip))

(defn prediction [w]
  (cond
    (in "arrival" w.story)
      "You guessed Ren would read the words from the bend. He saw a corner of paper, but no words."
    (in "prediction" w.story)
      "You guessed Ren would read the words from the bend. He hasn't arrived to test that yet."
    True
      "You haven't made a guess about what Ren will see."))

(defn writing [w]
  (cond
    (in "hand-over" w.story)
      "Ren opened the folded sheet in his hands and read the welcome."
    (in "fold-sheet" w.story)
      "The writing is inside the fold."
    (in "mount-sheet" w.story)
      "The welcome faces out on the board."
    (in "turn-sheet" w.story)
      "Ula opened the sheet, but the writing faces the box."
    True
      "The sheet is folded, with the writing inside."))

(defn ren-state [w]
  (cond
    (in "arrival" w.story)
      "Ren came from the bend. He saw paper, but couldn't read the words from there."
    (in "prediction" w.story)
      "Ren is expected, but he hasn't come into view at the bend yet."
    True
      "Mika and Ula are waiting for Ren."))

(defn choice-state [w]
  (cond
    (in "hand-over" w.story)
      "Ren has the folded sheet and has opened it to read."
    (in "fold-sheet" w.story)
      "The sheet is folded on the box, ready for Ren."
    (in "choose-hand" w.story)
      "You chose to give Ren the sheet. It is still on the box."
    (in "clip-sheet" w.story)
      "The sheet is on the board, held by the clip."
    (in "mount-sheet" w.story)
      "The sheet is on the board, but the clip is still on the box."
    (in "choose-board" w.story)
      "You chose the board. The sheet is still on the box."
    True
      "No place for the welcome has been chosen yet."))

(defn path-state [w]
  (if (in "catch" w.story)
    "The sheet was lifted from the paving. The box and board stand beside the hedge."
    "The sheet is on the paving; the box and board stand beside the hedge."))

(setv story-type
  (connected-story
    "The Welcome Facing the Box"
    road.id
    "A folded sheet slides across the paving on Copper Way. Mika reaches for it, misses, and Ula catches one corner with her boot. ‘Not there!’ she says. A small box and a board stand by the hedge, clear of the path. Mika has a surprise for Ren, who lives at 29 Copper Way. He is late, and the paper won't stay still."
    "Help Mika and Ula make their welcome for Ren, then decide where the sheet will go."
    {"board-end" #("welcome-on-board"
                   "The welcome stays on the board by the hedge, where Ren and others can read it.")
     "hand-end" #("welcome-in-hand"
                  "Ren holds the welcome himself; the board stays empty.")}
    #((Beat "catch" "catch-welcome" mika.id
       "You catch the loose edge before it can slide farther. Mika lifts the sheet with you and lays it on the small box by the hedge. Ula takes her boot off the paving and lets out a breath. ‘Good hands,’ she says. The sheet is still folded, and its writing is hidden inside. The middle of the path is clear again."
       "You and Mika moved the folded sheet from the paving to the box."
       :reveal #(#(sheet box))
       :pattern "catch the sheet with ?thing")

      (Beat "plan" "hear-welcome-plan" mika.id
       "Mika touches the fold with one finger. ‘It's for Ren. I wanted him to come round the bend and see a welcome before he sees us.’ They smile, then glance down the road. Ula has brought the box and board outside for the surprise. Ren is later than Mika expected, and the sheet has already had a journey of its own."
       "Mika wanted Ren to see a surprise welcome."
       :after #("catch")
       :pattern "hear the plan from ?thing")

      (Beat "turn-sheet" "turn-welcome-sheet" ula.id
       "Ula opens the sheet and lays it flat on the box. ‘There. He'll see it from the bend.’ Mika leans over, then stops. The words face the box, not the road. Ula has been looking at the clean back of the paper. She gives a short laugh. ‘I was so pleased with my plan that I didn't look at the words.’"
       "Ula opened the sheet with the writing facing the box."
       :after #("plan")
       :pattern "turn the paper with ?thing")

      (Beat "prediction" "predict-welcome-words" mika.id
       "You tell Mika that Ren will be able to read the words from the bend. Mika looks along the road, then at the pale back of the sheet. ‘Let's find out what he actually sees,’ they say. Ula keeps her hand near the paper without turning it again. The folded edge lifts in the air and settles with a soft tap."
       "You predicted that Ren would read the words from the bend."
       :after #("turn-sheet")
       :pattern "predict the words with ?thing")

      (Beat "arrival" "watch-welcome-bend" ula.id
       "Boots sound on the paving. Ren comes round the bend, later than Mika expected but before the sheet is ready. ‘I could see a corner of paper,’ he says, ‘but I couldn't read it. What are you hiding?’ Ula turns red and laughs. The surprise has changed: Ren knows something is waiting, but not what the welcome says."
       "Ren arrived and reported that he could not read the words."
       :after #("prediction")
       :reveal #(#(ren.id road.id))
       :pattern "watch the bend with ?thing")

      (Beat "arrival-talk" "hear-ren-arrival" ren.id
       "Ren comes closer, his quick smile giving Mika time to speak. ‘I thought you were trying to catch a letter that was getting away,’ he says softly. Mika tells him it is a welcome for him, and he looks pleased. He hasn't read it yet. He would like to see their words, whether they leave the sheet outside or give it to him."
       "Ren learned that the sheet is a welcome and wants to read it."
       :after #("arrival")
       :pattern "hear the arrival from ?thing")

      (Beat "compare" "weigh-welcome-places" mika.id
       "Mika points to the board by the hedge. ‘We could turn the writing out and clip it there. Ren and anyone passing could read it.’ They touch the box instead. ‘Or we could fold it and give it to Ren to keep.’ Ula holds up the little clip. Ren waits beside them, curious, while you decide between the two places."
       "Mika offered the board or Ren's hand as places for the welcome."
       :after #("arrival-talk")
       :pattern "weigh the places with ?thing")

      (Beat "choose-board" "choose-welcome-board" mika.id
       "You choose the board. Mika nods and looks at its broad, bare face. ‘Then the words can face the road, not the box,’ they say. Ula sets the clip back down on the box until it is needed. Nobody has moved the sheet yet. Ren steps to one side so there is room to work beside the hedge."
       "You chose to display the welcome; the sheet remains on the box."
       :after #("compare") :group "welcome-place"
       :pattern "choose the board with ?thing")

      (Beat "mount-sheet" "mount-welcome-sheet" mika.id
       "You and Mika lift the sheet from the box and set it on the board, writing outward this time. ‘Welcome, Ren!’ the large letters say. Beneath them are smaller words from Mika and Ula. Ren reads the top line and smiles. The paper rests on the board, but its upper edge lifts a little; the clip is still on the box."
       "You and Mika moved the sheet to the board with its writing outward."
       :after #("choose-board")
       :reveal #(#(sheet board))
       :pattern "mount the welcome with ?thing")

      (Beat "clip-sheet" "clip-welcome-sheet" ula.id
       "Ula takes the clip from the box and fastens the upper edge of the sheet to the board. She lets go slowly. The paper lifts at the bottom but stays in place. ‘Now I can see which side is which,’ she says. Mika laughs, and Ren bends to read the smaller words without anyone standing in the middle of the path."
       "Ula moved the clip to the board and secured the sheet."
       :after #("mount-sheet")
       :reveal #(#(clip board))
       :pattern "fasten the welcome with ?thing")

      (Beat "board-end" "finish-board-welcome" ren.id
       "Ren reads the last line, then looks at Mika and Ula. ‘You waited out here for me?’ His voice is soft, but his smile is wide. Mika points to the board. ‘We thought you might see it from the bend.’ Ren looks back along the road. ‘I can see it now,’ he says, and makes room for a passerby."
       "Ren read the welcome displayed on the board."
       :after #("clip-sheet")
       :pattern "finish the board welcome with ?thing")

      (Beat "choose-hand" "choose-welcome-hand" mika.id
       "You choose to give the sheet to Ren. Mika smiles. ‘He can keep our words close, then.’ Ren holds out a hand, but waits while they work. Ula leaves the clip on the box; it won't be needed for this. The sheet has not moved yet, and its writing is still face down against the box."
       "You chose to give Ren the sheet; it remains on the box."
       :after #("compare") :group "welcome-place"
       :pattern "choose the hand with ?thing")

      (Beat "fold-sheet" "fold-welcome-sheet" mika.id
       "You turn the sheet over with Mika. For a moment the large words ‘Welcome, Ren!’ show between your hands. Then you fold the paper so the writing is inside and leave it on the box. Ren has seen the shape of the letters, but not the smaller words. ‘That looks like a letter after all,’ he says."
       "You and Mika folded the sheet on the box."
       :after #("choose-hand")
       :pattern "fold the welcome with ?thing")

      (Beat "hand-over" "hand-over-welcome" ren.id
       "You lift the folded sheet from the box and place it in Ren's waiting hand. He opens it toward himself and reads, his finger following the smaller lines. The board stays bare by the hedge, and the clip stays on the box. ‘Oh,’ Ren says, very quietly. Then he looks up at Mika and Ula with a quick smile."
       "You gave Ren the sheet, and he opened it to read."
       :after #("fold-sheet")
       :reveal #(#(sheet ren.id))
       :pattern "offer the welcome to ?thing")

      (Beat "hand-end" "finish-hand-welcome" ren.id
       "Ren folds the sheet again and holds it against his coat. ‘I want to keep this,’ he says. Mika's shoulders drop, and Ula gives the empty board a gentle tap. Ren thanks them both, then thanks you for catching the paper. He moves beside the hedge with them, leaving the paving open for a passerby."
       "Ren kept the folded welcome in his hand."
       :after #("hand-over")
       :pattern "finish the hand welcome with ?thing")

      (Beat "ula-idea" "hear-ula-idea" ula.id
       "Ula rubs a floury thumb against her coat. ‘Mika had the words. I said we needed something big enough for Ren to see.’ She gives the board a tap. ‘I brought this, and a box to set things on. I didn't expect the paper to make a run for the road before we had even opened it.’"
       "Ula described bringing the board and box."
       :after #("catch")
       :pattern "hear the idea from ?thing")

      (Beat "mika-words" "hear-mika-words" mika.id
       "Mika looks down, then speaks in a small, clear voice. ‘Ren is our neighbour. I wanted the words to be from both of us, not just a big name on a sheet.’ Ula says she picked the letters that were bigger than the rest, and Mika says they wrote the smaller ones. They smile at each other. Neither will say every word aloud yet."
       "Mika explained who made the welcome."
       :after #("plan")
       :pattern "hear the words from ?thing")

      (Beat "ula-mistake" "hear-ula-mistake" ula.id
       "Ula shakes her head at herself. ‘I opened it, saw a nice flat piece of paper, and thought that was enough. I didn't see the writing because I'd put it underneath.’ She makes a small turning motion with her hand. ‘Mika looked at my face and knew something was wrong before I did.’"
       "Ula described how she put the writing face down."
       :after #("turn-sheet")
       :pattern "hear the mistake from ?thing")

      (Beat "bend-memory" "hear-bend-memory" ren.id
       "Ren points back toward the bend. ‘I saw Ula's boot move, and a bit of pale paper near the hedge. I couldn't see any words from there.’ He gives Ula a sideways look. ‘I did wonder if I ought to help catch it.’ Ula says that, for once, the paper had already had enough help from her."
       "Ren described what he saw from the bend."
       :after #("arrival")
       :pattern "hear the bend story from ?thing")

      (Beat "ren-hope" "hear-ren-hope" ren.id
       "Ren looks from Mika to Ula. ‘When I saw you both here, I hoped nothing had gone wrong at the house.’ He smiles at their faces. ‘Then Mika said welcome, and I stopped worrying about that. You didn't have to make anything for me, but I am glad you did.’ Ula answers, ‘We wanted to.’"
       "Ren explained what he thought on arriving."
       :after #("arrival-talk")
       :pattern "hear the hope from ?thing")

      (Beat "path-memory" "hear-path-memory" ula.id
       "Ula points to the paving where the paper first landed. ‘I put my boot on it because I thought it would blow farther. That stopped the sheet, but it also put me right in the way.’ She nods toward the hedge. ‘The box and board were already over there. Catching the sheet gave us room to work beside them.’"
       "Ula recalled stopping the sheet on the path."
       :after #("catch")
       :pattern "hear the path story from ?thing"))
    :rooms [road.id next-road.id home.id]
    :closed [home.id]
    :cast {mika.id road.id ula.id road.id ren.id home.id}
    :props {paving road.id box road.id board road.id sheet paving clip box}
    :local {paving (Entity "feature" "the paving" #("paving")
                     "The paved public path runs along Copper Way.")
            box (Entity "feature" "the small box" #("box")
                  "A small box stands beside the hedge.")
            board (Entity "feature" "the welcome board" #("board")
                    "A broad board stands beside the hedge.")
            sheet (Entity "feature" "the welcome sheet" #("sheet" "paper")
                    "A sheet of paper for Ren's welcome.")
            clip (Entity "feature" "the small clip" #("clip")
                   "A small clip for holding paper.")}
    :fixtures [paving box board sheet clip]
    :open-holders {paving "on" box "on" board "on"}
    :aliases {mika.id #("mika") ula.id #("ula") ren.id #("ren")}
    :answers {"where is the sheet" sheet-place
              "where is the clip" clip-place
              "what was the prediction" prediction
              "where is the writing" writing
              "where is ren" ren-state
              "what was chosen" choice-state
              "what happened on the path" path-state}
    :village v))

(setv common
  #("catch the sheet with mika"
    "where is the sheet"
    "hear the plan from mika"
    "where is the writing"
    "turn the paper with ula"
    "where is the writing"
    "predict the words with mika"
    "what was the prediction"
    "watch the bend with ula"
    "what was the prediction"
    "hear the arrival from ren"
    "weigh the places with mika"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("choose the board with mika"
         "what was chosen"
         "where is the sheet"
         "mount the welcome with mika"
         "where is the sheet"
         "where is the clip"
         "fasten the welcome with ula"
         "where is the clip"
         "finish the board welcome with ren"))
   "hand-end"
    (+ common
       #("choose the hand with mika"
         "what was chosen"
         "where is the sheet"
         "fold the welcome with mika"
         "where is the writing"
         "offer the welcome to ren"
         "where is the sheet"
         "finish the hand welcome with ren"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("hear the idea from ula"
         "hear the words from mika"
         "hear the mistake from ula"
         "hear the bend story from ren"
         "hear the hope from ren"
         "hear the path story from ula"
         "go to nettle end"
         "go to copper way"
         "choose the board with mika"
         "mount the welcome with mika"
         "fasten the welcome with ula"
         "where is the writing"
         "finish the board welcome with ren"))
   "hand-end"
    (+ common
       #("choose the hand with mika"
         "fold the welcome with mika"
         "offer the welcome to ren"
         "hear the idea from ula"
         "hear the words from mika"
         "hear the mistake from ula"
         "hear the bend story from ren"
         "hear the hope from ren"
         "hear the path story from ula"
         "what was chosen"
         "finish the hand welcome with ren"))})
