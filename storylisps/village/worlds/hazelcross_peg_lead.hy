"Ruth's Paper in the Wind"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "hazelcross-peg-lead")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      peg (v.fact "hazelcross-peg")
      home (v.fact "hazelcross-23-clock-lane")
      road (v.fact "clock-lane")
      patch "paper-wind-patch"
      crate "paper-wind-crate"
      board "paper-wind-board"
      paper "paper-wind-paper")

(assert (= (lead.attribute "base") "nylon"))
(assert (and (= (lead.one "owner") huw.id)
             (lead.allowed? "shift" huw.id)))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (get peg.fields "pronouns") "it")))
(assert (and (in huw.id (ruth.targets "parent"))
             (= (peg.one "owner") huw.id)))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in "hazel-crescent" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("hazelcross-peg-lead" "huw-lang" "ruth-lang"
                     "hazelcross-peg" "hazelcross-23-clock-lane" "clock-lane"))

(defn paper-place [w]
  (at-item w paper))

(defn board-place [w]
  (at-item w board))

(defn lead-place [w]
  (at-item w lead.id))

(defn ruth-attempt [w]
  (cond
    (in "try-edge" w.story)
      "Ruth tried to draw the paper to her by one corner. The corner bent, but the paper stayed on the patch."
    (in "catch-corner" w.story)
      "Ruth tried to catch the paper as it slipped. It reached the patch before she could hold it."
    True
      "Ruth has not yet tried to catch the moving paper."))

(defn promise-state [w]
  (cond
    (in "share-choice" w.story)
      "Huw promised not to lift Ruth's paper unless she asked. She has now asked the visitor to lift it."
    (in "solo-choice" w.story)
      "Huw promised not to lift Ruth's paper unless she asked. Ruth chose to move it herself."
    (in "remember-promise" w.story)
      "Huw promised not to lift Ruth's paper unless she asked. She has not asked him to lift it."
    True
      "Huw has not yet spoken about his promise."))

(defn play-plan [w]
  (cond
    (in "solo-end" w.story)
      "Ruth's folded paper is on the board. She can play beside it."
    (in "share-end" w.story)
      "Ruth's folded paper is on the crate. She can play beside it."
    (in "fold-board" w.story)
      "Ruth has folded the paper on the board."
    (in "fold-crate" w.story)
      "Ruth has folded the paper on the crate."
    (in "solo-choice" w.story)
      "Ruth chose to move the paper to the board herself."
    (in "share-choice" w.story)
      "Ruth chose to ask the visitor to lift the paper to the crate."
    (in "find-plans" w.story)
      "Ruth is considering the board and the crate. She has not chosen either plan."
    True
      "Ruth wants to make a paper arch for her game. She has not chosen how to recover the paper."))

(setv story-type
 (connected-story
  "Ruth's Paper in the Wind"
  road.id
  "A sheet of paper snaps against a low crate on Clock Lane. Ruth reaches for it, but a breeze has lifted one corner almost out of her hand. Peg stands beside Huw, who has the dog's brown lead. A flat board lies nearby. Ruth wants to make a paper arch for a game she can play herself, and she doesn't want anyone to take over."
  "Help Ruth find a way to recover her paper and make her arch."
  {"solo-end" #("ruth-at-board" "Ruth has her paper arch on the board.")
   "share-end" #("ruth-at-crate" "Ruth has her paper arch on the crate.")}
  #(
   (Beat "catch-corner" "catch-corner" ruth.id
    "‘The corner, Ruth!’ you call. She reaches across the crate with her left hand, but the sheet slips over the edge before her fingers close. It lands on a clear patch of paving beside the crate, with one corner bent up. Peg's ears lift at the soft slap. Ruth draws her hand back and looks down at the paper."
    "Ruth tried to catch the sheet; it slipped onto the patch."
    :reveal #(#(paper patch))
    :pattern "call out to ?thing about the corner")

   (Beat "try-edge" "try-edge" ruth.id
    "Ruth crouches and tries to pull the sheet toward her by its raised corner. The edge curls in her fingers, but the rest stays against the paving. She lets go before it tears. ‘I thought that would bring it all,’ she says, rubbing the bent corner flat as far as she can reach. The sheet is still on the patch."
    "Ruth's first pull bent the corner but did not move the sheet."
    :after #("catch-corner")
    :pattern "try the paper edge with ?thing")

   (Beat "remember-promise" "remember-promise" huw.id
    "Huw bends as if to pick up the sheet, then stops. ‘I promised I'd ask before lifting your paper,’ he says. Ruth nods. ‘And I'd like to choose who touches it. I want to make the arch myself.’ Huw straightens. ‘I nearly forgot.’ He keeps Peg's lead in his own hand while Ruth considers the bent edge."
    "Huw remembered his promise and left the paper for Ruth to direct."
    :after #("try-edge")
    :pattern "remind ?thing about the paper")

   (Beat "find-plans" "find-plans" ruth.id
    "Ruth looks from the flat board to the crate. ‘I could slide it onto the board, if the board were close enough,’ she says. ‘Or you could lift it back onto the crate for me. Then I'd do the folds.’ She looks at you rather than at Huw. ‘Don't lift it yet. I haven't picked one.’"
    "Ruth named two ways to recover the sheet without choosing yet."
    :after #("remember-promise")
    :pattern "weigh the plans with ?thing")

   (Beat "nudge-board" "nudge-board" board
    "At Ruth's request, you nudge the flat board across the paving until one edge rests on the clear patch, near the paper. It makes a low scrape. The sheet doesn't move. Ruth crouches to look along the board's edge, then stands again. ‘That gives me a way to slide it,’ she says. ‘The crate is still there too.’"
    "The visitor moved the board close to the paper."
    :after #("find-plans")
    :reveal #(#(board patch))
    :pattern "nudge ?thing beside the paper")

   (Beat "solo-choice" "solo-choice" ruth.id
    "Ruth puts her hands behind her back for a moment, thinking. ‘The board,’ she says at last. ‘I want to try moving it myself. Please leave the paper where it is while I get my fingers under the edge.’ Huw gives her room to crouch. The paper remains on the paving; choosing the board has not moved it."
    "Ruth chose to move the sheet to the board herself."
    :after #("nudge-board") :group "paper-plan"
    :pattern "choose the board with ?thing")

   (Beat "slide-board" "slide-board" ruth.id
    "Ruth works her fingers under the broad edge this time, not just the bent corner. She lifts it a little and slides the sheet onto the board. The paper catches once; she stops, flattens the edge and tries again. Then the whole sheet rests on the board. ‘I needed more fingers,’ she says, with a quick smile."
    "Ruth moved the paper from the patch onto the board."
    :after #("solo-choice")
    :reveal #(#(paper board))
    :pattern "slide the sheet with ?thing")

   (Beat "fold-board" "fold-board" ruth.id
    "Ruth presses a fold along each side of the sheet. The board gives her a flat place to work, though she has to hold the paper with one hand when the breeze returns. She bends the middle up into an arch. It leans, and she adjusts one fold until it stands. ‘That's the gate,’ she says."
    "Ruth folded the sheet into a standing arch on the board."
    :after #("slide-board")
    :pattern "make the board arch with ?thing")

   (Beat "turn-crate" "turn-crate" crate
    "Ruth points to the crate. ‘Could you bring that a little closer? I want a side for my game.’ You move it onto the clear patch beside the board, without touching her arch. The crate gives a short scrape and stops. Ruth peers through the paper gate toward it. ‘There. That's the other side of the road.’"
    "The visitor moved the crate beside Ruth's board."
    :after #("fold-board")
    :reveal #(#(crate patch))
    :pattern "bring ?thing beside the board")

   (Beat "solo-end" "solo-end" ruth.id
    "Ruth places two fingers on the board and walks them through the arch. ‘One goes this way, and the other has to wait,’ she says. She tries the second finger, then laughs when it bumps the fold. Huw watches without reaching in. Peg turns its head at Ruth's laugh, and Ruth begins the little journey again."
    "Ruth began her game with the arch on the board."
    :after #("turn-crate")
    :pattern "begin the board game with ?thing")

   (Beat "share-choice" "share-choice" ruth.id
    "Ruth studies the bent corner, then points to the crate. ‘Would you lift the sheet onto that for me? I'll make the folds myself.’ Huw waits while she asks you directly. You agree, but neither of you has touched the paper yet. Ruth puts her hand on the crate and shows you the clear place she wants to use."
    "Ruth asked the visitor to lift the sheet onto the crate."
    :after #("nudge-board") :group "paper-plan"
    :pattern "choose the crate with ?thing")

   (Beat "lift-crate" "lift-crate" paper
    "You lift the sheet by its broad edge and set it on the crate where Ruth pointed. The bent corner lifts in the breeze, so you smooth it once before taking your hand away. Ruth watches the whole move. ‘I can reach that,’ she says. The clear patch is empty of paper, and the board is still beside it."
    "The visitor lifted Ruth's paper from the patch to the crate."
    :after #("share-choice")
    :reveal #(#(paper crate))
    :pattern "lift ?thing onto the crate")

   (Beat "fold-crate" "fold-crate" ruth.id
    "Ruth folds both sides of the sheet against the top of the crate. She pushes the middle up, but the first arch falls flat. ‘Not that way,’ she says. She makes the side folds a little wider and tries again. This time the middle stays up. She takes her hands away slowly, watching to see if it will stand."
    "Ruth folded the sheet into a standing arch on the crate."
    :after #("lift-crate")
    :pattern "make the crate arch with ?thing")

   (Beat "shift-board" "shift-board" board
    "Ruth wants a second place for her game, farther from the arch. You move the board off the patch and set it on the paving beside the crate. The board lands with a flat knock. Ruth checks that she can reach both surfaces without stretching across the paper. ‘Now they can go from one place to the other,’ she says."
    "The visitor moved the board off the patch for Ruth's game."
    :after #("fold-crate")
    :reveal #(#(board road.id))
    :pattern "set ?thing beside the crate")

   (Beat "share-end" "share-end" ruth.id
    "Ruth walks two fingers through her paper arch, then reaches across to the board. ‘This one went all the way,’ she says. ‘The other one has to catch up.’ She tries again, making a small sound for each step. Huw smiles at the game, and Ruth points to the board. ‘You can watch from that side,’ she tells you."
    "Ruth began her game with the arch on the crate."
    :after #("shift-board")
    :pattern "begin the crate game with ?thing")

   (Beat "watch-peg" "watch-peg" peg.id
    "Peg stands near Huw, its long tail low and its ears turned toward the rustling paper. It takes an interest in the sound, then looks up at him. Huw keeps the brown lead in his hand. ‘It likes a game of chase,’ he says quietly. Ruth glances at Peg and smiles, but keeps her attention on her own game."
    "Peg noticed the paper's sound and looked toward Huw."
    :pattern "watch ?thing by the lane")

   (Beat "lead-talk" "lead-talk" huw.id
    "Huw lets you see the brown strap in his hand. ‘Peg's lead is mine,’ he says. ‘I brought it from the hook at home. It's light, but I've a good grip on it.’ He runs a thumb over the plain nylon. Peg looks up at his voice. Huw doesn't offer the lead to anyone, and keeps it with him."
    "Huw described the lead he owns and holds."
    :after #("remember-promise")
    :pattern "ask ?thing about pegs lead")

   (Beat "game-talk" "game-talk" ruth.id
    "‘It's a road with a gate,’ Ruth explains. She holds up two fingers to show you the people in her game. ‘One can be late, and the other can wait. Or they can both be late, and then they can laugh.’ She curls her fingers into her palm. ‘I can make up the rest as I go.’"
    "Ruth described the little people in her game."
    :after #("find-plans")
    :pattern "ask ?thing about the game")

   (Beat "corner-talk" "corner-talk" ruth.id
    "Ruth holds up her left hand and bends one finger. ‘I only pulled here, at the corner,’ she says. ‘The rest didn't come with it.’ She opens her hand wide. ‘Next time I'd get more fingers under the edge.’ She doesn't claim that a wide grip will always work; she is thinking about the sheet she just tried to move."
    "Ruth explained what she learned from the bent corner."
    :after #("try-edge")
    :pattern "ask ?thing about her fingers")

   (Beat "promise-talk" "promise-talk" huw.id
    "Huw gives a little cough. ‘I saw the paper fall and nearly reached straight down,’ he says. ‘Then I remembered what I'd told Ruth.’ He looks at her. ‘I can ask instead of guessing.’ Ruth says, ‘And I can ask you if I want your help.’ Huw smiles, but doesn't reach for the paper during the conversation."
    "Huw recalled nearly lifting the paper before remembering his promise."
    :after #("remember-promise")
    :pattern "ask ?thing what he remembered")

   (Beat "fold-talk" "fold-talk" ruth.id
    "Ruth shows you a fold in the air, pressing the side of one hand with the other. ‘A bit here, and a bit on the other side. Then the middle can stand up.’ She makes the shape wider. ‘If it falls, I can change the folds.’ She looks pleased with that part of the game: it can be tried again."
    "Ruth showed how she intended to make the paper stand."
    :after #("find-plans")
    :pattern "ask ?thing how an arch stands")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {huw.id road.id ruth.id road.id peg.id road.id}
  :props {lead.id huw.id
          patch road.id
          crate road.id
          board road.id
          paper crate}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch of paving beside the crate.")
          crate (Entity "feature" "the low crate" #("crate")
                   "A low crate with a flat top.")
          board (Entity "feature" "the flat board" #("board")
                   "A small flat board with a smooth upper side.")
          paper (Entity "feature" "the sheet" #("paper" "sheet")
                   "A sheet of paper with room for two folds.")}
  :fixtures [lead.id patch crate board paper]
  :open-holders {patch "on" crate "on" board "on"}
  :aliases {huw.id #("huw") ruth.id #("ruth") peg.id #("peg")
            lead.id #("lead")}
  :answers {"where is the paper" paper-place
            "where is the board" board-place
            "where is pegs lead" lead-place
            "what did ruth try" ruth-attempt
            "what did huw promise" promise-state
            "what is ruths plan" play-plan}
  :village v))

(setv common
 #("watch peg by the lane"
   "where is the paper"
   "what did ruth try"
   "call out to ruth about the corner"
   "where is the paper"
   "what did ruth try"
   "try the paper edge with ruth"
   "what did ruth try"
   "remind huw about the paper"
   "what did huw promise"
   "weigh the plans with ruth"
   "what is ruths plan"
   "where is the board"
   "nudge board beside the paper"
   "where is the board"))

(setv walkthroughs
 {"solo-end"
   (+ common
      #("choose the board with ruth"
        "what is ruths plan"
        "what did huw promise"
        "where is the paper"
        "slide the sheet with ruth"
        "where is the paper"
        "make the board arch with ruth"
        "where is the board"
        "bring crate beside the board"
        "where is the board"
        "begin the board game with ruth"))
  "share-end"
   (+ common
      #("choose the crate with ruth"
        "what is ruths plan"
        "what did huw promise"
        "where is the paper"
        "lift paper onto the crate"
        "where is the paper"
        "make the crate arch with ruth"
        "where is the board"
        "set board beside the crate"
        "where is the board"
        "begin the crate game with ruth"))})

(setv optional-walkthroughs
 {"solo-end"
   (+ common
      #("ask huw about pegs lead"
        "where is pegs lead"
        "ask ruth about the game"
        "ask ruth about her fingers"
        "ask huw what he remembered"
        "ask ruth how an arch stands"
        "choose the board with ruth"
        "where is the paper"
        "slide the sheet with ruth"
        "where is the paper"
        "make the board arch with ruth"
        "bring crate beside the board"
        "what is ruths plan"
        "begin the board game with ruth"))
  "share-end"
   (+ common
      #("ask ruth about her fingers"
        "ask huw what he remembered"
        "ask ruth how an arch stands"
        "choose the crate with ruth"
        "where is the paper"
        "lift paper onto the crate"
        "where is the paper"
        "make the crate arch with ruth"
        "ask huw about pegs lead"
        "ask ruth about the game"
        "set board beside the crate"
        "what is ruths plan"
        "begin the crate game with ruth"))})
