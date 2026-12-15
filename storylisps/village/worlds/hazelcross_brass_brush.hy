"An interrupted game and a brush laid in the wrong place."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "hazelcross-brass-brush")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      home (v.fact "hazelcross-23-clock-lane")
      brass (v.fact "hazelcross-brass")
      lane (v.fact "clock-lane"))

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.one "owner") huw.id)
             (brush.allowed? "shift" huw.id)))
(assert (= (brush.one "used-with") brass.id))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("hazelcross-brass-brush" "huw-lang" "ruth-lang"
                     "hazelcross-23-clock-lane" "hazelcross-brass" "clock-lane")
      sheet "brush-turn-sheet"
      counter "brush-turn-counter"
      star "brush-turn-star"
      start "brush-turn-start"
      tray "brush-turn-tray"
      arrow "brush-turn-arrow")

(defn brush-place [w]
  (at-item w brush.id))

(defn counter-place [w]
  (if (= (.get w.positions brush.id) sheet)
    "The brush lies across the sheet. You can't see the counter under it."
    (at-item w counter)))

(defn interrupted-turn [w]
  (cond
    (in "remember-hand" w.story)
      "Huw remembers reaching for the star when the game stopped. His move was interrupted; he hadn't moved the counter."
    (in "trace-fold" w.story)
      "The fold shows where the sheet was closed, but it doesn't settle whose turn stopped there."
    (in "challenge" w.story)
      "Ruth says Huw hadn't finished his move. Huw isn't sure yet."
    True
      "Huw thinks Ruth moved before the game stopped. Ruth says she didn't."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Huw promised that, after an interruption, Ruth could decide how the game continued. He hasn't claimed that choice for himself."
    "Huw and Ruth haven't yet told you about a promise for an interrupted game."))

(defn game-plan [w]
  (cond
    (in "move-start" w.story)
      "Ruth moved the counter to the start. Huw's interrupted move will begin there."
    (in "move-star" w.story)
      "Huw moved the counter to the star, finishing the move he had begun."
    (in "choose-start" w.story)
      "Ruth chose to begin the interrupted move again from the start. The counter hasn't moved for that choice yet."
    (in "choose-star" w.story)
      "Ruth chose to let Huw finish his interrupted move. The counter hasn't moved for that choice yet."
    (in "compare" w.story)
      "Ruth can let Huw finish at the star, or move the counter back to the start herself."
    True
      "No way to resume has been chosen yet."))

(defn arrow-place [w]
  (if (in "draw-arrow" w.story)
    (at-item w arrow)
    "There isn't an arrow on the sheet yet."))

(setv story-type
  (connected-story
    "The Brush Across the Turn"
    lane.id
    "‘You already moved!’ Huw says. ‘I didn't!’ says Ruth. A folded game sheet rests on a low tray on Clock Lane, and Huw's red brush is in his hand. He has brought it out from home to wipe it before putting it away. Ruth catches his sleeve as he reaches toward the game. Something about the turn they stopped has gone wrong."
    "Find out whose move was interrupted, then help Ruth decide how the game will resume."
    {"star-end" #("finished-at-star" "The counter stays on the star. Huw can see where his interrupted move ended.")
     "start-end" #("returned-to-start" "The counter stays at the start, beside Ruth's new arrow. Huw can begin his move again there.")}
    #(
      (Beat "set-brush" "steady-brush" huw.id
        "Huw stops reaching for the counter and lays the brush across the game sheet. ‘There. Now I can see.’ But the broad red back covers the middle of the sheet, and the counter vanishes beneath it. Ruth looks at the brush, then at him. ‘Can you see it?’ Huw bends closer. ‘No,’ he admits. ‘That was a bad place for it.’"
        "Huw put the brush across the sheet and covered the counter."
        :reveal #(#(brush.id sheet))
        :pattern "steady ?thing and the brush")

      (Beat "challenge" "hear-objection" ruth.id
        "Ruth puts her finger beside the covered sheet, not on the brush. ‘You said I'd moved, but I was waiting for you. Your hand was right here when we stopped.’ Her voice is soft, though she doesn't take her finger away. Huw looks at the spot. ‘I remember a hand,’ he says. ‘I thought it was yours.’"
        "Ruth said Huw was still moving when the game stopped."
        :after #("set-brush")
        :pattern "hear ?thing object")

      (Beat "lift-brush" "lift-brush" huw.id
        "Huw lifts his brush from the sheet. Its wooden back is red and its edge is round; the counter is still on the paper where the brush covered it. ‘I brought this out to wipe it,’ he says. ‘I didn't mean to make the game disappear.’ Ruth lets out a short laugh. ‘It was only hiding, Dad. But I want to see it.’"
        "Huw lifted his brush, exposing the counter."
        :after #("challenge")
        :reveal #(#(brush.id huw.id))
        :pattern "ask ?thing to lift the brush")

      (Beat "trace-fold" "trace-fold" sheet
        "You follow the fold with a finger. It runs beside the counter, not through the star. The paper has a small crease where it was shut with the counter still at its earlier place. Ruth leans close. ‘We folded it when the bell rang,’ she says. Huw looks from the crease to the star. The fold alone can't tell you which hand was reaching."
        "The fold shows that the counter was left at its earlier place."
        :after #("lift-brush")
        :pattern "trace the fold on ?thing")

      (Beat "remember-hand" "remember-hand" huw.id
        "Huw puts his hand beside the crease without touching the counter. His right finger points toward the star. ‘Oh. I was going to move it there when the bell rang. We folded the sheet before I did.’ He looks at Ruth. ‘You were waiting for me. I was so sure you'd finished.’ Ruth nods. ‘Your finger was nearly on the star.’"
        "Huw remembered that his own move to the star was interrupted."
        :after #("trace-fold")
        :pattern "ask ?thing about his hand")

      (Beat "remember-promise" "remember-promise" ruth.id
        "Ruth taps her own knee. ‘You promised I could choose how we start again if we had to stop. I remembered that part.’ Huw gives a quick smile. ‘I did. I thought you might want to begin again, and I said you could choose.’ He takes his hand away from the counter. The choice is hers, even though the interrupted turn was his."
        "Huw remembered his promise to let Ruth choose how play continues."
        :after #("remember-hand")
        :pattern "ask ?thing about the promise")

      (Beat "compare" "compare-plans" ruth.id
        "Ruth studies the little star and the start mark. ‘He could finish the move he was making,’ she says. ‘Or I could move the counter back to the start, and he could begin that move again.’ Huw wants to reach the star, but he waits for her answer. Ruth asks you to offer her the one you think would be more fun."
        "Ruth described two ways to resume and invited your suggestion."
        :after #("remember-promise")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-star" "offer-star" ruth.id
        "You suggest letting Huw finish at the star. Ruth looks along the fold once more. ‘Yes. He was nearly there, and I want to see what happens next.’ Huw's finger lifts, then waits. Ruth points out that choosing isn't the same as moving: the counter is still beside the crease. She wants to show him the star before he acts."
        "Ruth chose to let Huw finish; the counter has not moved."
        :after #("compare")
        :group "resume-choice"
        :pattern "offer the star to ?thing")

      (Beat "point-star" "point-star" ruth.id
        "Ruth puts her finger beside the star, leaving the counter alone. ‘This one, not the little spot by the fold. That's only where the paper got damp.’ Huw had been looking at the spot. He bends close and sees the five points of the star. ‘I nearly chose a water mark,’ he says. Ruth grins and lifts her finger."
        "Ruth showed Huw the star rather than the damp spot."
        :after #("choose-star")
        :pattern "ask ?thing to point to the star")

      (Beat "move-star" "move-star" huw.id
        "Huw slides the counter along the paper and onto the star. The sheet rustles under his hand. He takes his finger away so Ruth can see the counter there. ‘That's where I meant to go before the bell,’ he says. Ruth pats the paper lightly beside the fold. The earlier place is clear, and the damp spot is still only a spot."
        "Huw finished his interrupted move by sliding the counter onto the star."
        :after #("point-star")
        :reveal #(#(counter star))
        :pattern "ask ?thing to move to the star")

      (Beat "read-star" "read-star" ruth.id
        "Ruth reads the small words beside the star: ‘Wait for the other player.’ She makes a face. ‘So now you have to wait for me anyway.’ Huw laughs. He had wanted his move finished, and now it is, but he doesn't reach for the counter again. Ruth thinks about her next turn while the paper lifts a little in the breeze."
        "Ruth read the star and began thinking about her next turn."
        :after #("move-star")
        :pattern "read the star with ?thing")

      (Beat "star-end" "finish-star" ruth.id
        "Ruth holds down the edge of the sheet with one palm. ‘Don't fold it yet. I know where I want to go next, but I want to look first.’ Huw agrees, and the counter remains on the star. He has finished the move the bell interrupted. Ruth takes her time over the next one, with the little damp spot safely out of the game."
        "The counter remains on the star while Ruth considers her turn."
        :after #("read-star")
        :pattern "finish at the star with ?thing")

      (Beat "choose-start" "offer-start" ruth.id
        "You suggest beginning Huw's interrupted move again from the start. Ruth considers the long way across the sheet. ‘Yes. I like watching it travel. I'll move it back, and then he can start.’ Huw looks a little disappointed at the extra distance, but he nods. Ruth's choice has not moved the counter yet; she asks for a clear place at the start first."
        "Ruth chose a fresh start; the counter has not moved."
        :after #("compare")
        :group "resume-choice"
        :pattern "offer the start to ?thing")

      (Beat "clear-start" "clear-start" ruth.id
        "Ruth brushes a loose crumb away from the start mark with her sleeve. It rolls off the sheet and lands beside the tray. ‘I thought that was part of the drawing,’ Huw says. ‘No, that was part of my biscuit,’ Ruth replies. She points to the now clear mark. The counter is still beside the fold, waiting for her hand."
        "Ruth cleared a crumb from the start mark."
        :after #("choose-start")
        :pattern "ask ?thing to clear the start")

      (Beat "move-start" "move-start" ruth.id
        "Ruth slides the counter back across the sheet and settles it on the start mark. Huw watches her hand instead of reaching in. ‘A longer trip,’ he says. ‘A better trip,’ Ruth answers. She takes her finger away; the counter stays at the start. The crease and the star are both clear, and Huw has not begun the new move yet."
        "Ruth moved the counter from beside the fold to the start."
        :after #("clear-start")
        :reveal #(#(counter start))
        :pattern "ask ?thing to move to the start")

      (Beat "draw-arrow" "draw-arrow" ruth.id
        "Ruth finds a bit of chalk beside the sheet and draws a small arrow on the paper, pointing from the start toward the star. ‘For when the bell rings again,’ she says. Huw follows the arrow with his eyes. It doesn't move the counter or tell him how far he must go; it only shows which way the game runs."
        "Ruth drew an arrow from the start toward the star."
        :after #("move-start")
        :reveal #(#(arrow sheet))
        :pattern "draw the arrow with ?thing")

      (Beat "start-end" "finish-start" huw.id
        "Huw puts a finger beside the start, just where Ruth has left the counter. ‘All right. I'll begin from here when we're ready.’ Ruth checks that her arrow is pointing the right way, then smiles at him. The counter stays at the start for now. The star is still a little way across the sheet, and the next move belongs to Huw."
        "The counter remains at the start for Huw's new move."
        :after #("draw-arrow")
        :pattern "finish at the start with ?thing")

      (Beat "rest-brush" "rest-brush" huw.id
        "You point out the clear side of the low tray. Huw sets his brush there, away from the game sheet. The red back rests in view, with its round edge beside the paper. ‘I'll wipe it and put it back on its hook later,’ he says. Ruth checks that the tray doesn't tilt when he lets go. The sheet stays flat."
        "Huw placed his brush on the clear side of the tray."
        :after #("lift-brush")
        :reveal #(#(brush.id tray))
        :pattern "ask ?thing to rest the brush")

      (Beat "brush-story" "brush-story" huw.id
        "‘It's Brass's brush,’ Huw says. ‘Mine, really, but Brass is the one I use it for.’ He smiles at the red wood. He brought it out to wipe before returning it to its hook at home. ‘I should have found a place for it before we started the game.’ Ruth says the brush has managed to join in without knowing the rules."
        "Huw explained why he brought Brass's brush outside."
        :pattern "ask ?thing about the brush")

      (Beat "promise-story" "promise-story" ruth.id
        "‘Last time we stopped, Dad wanted to finish straight away,’ Ruth says. ‘I wanted to see the whole move again. So he promised I could choose next time.’ Huw remembers the little argument too. ‘I was in a hurry then,’ he says. Ruth presses the fold flat with one finger. She likes being able to take a moment before answering."
        "Ruth explained why she remembered Huw's promise."
        :after #("remember-promise")
        :pattern "ask ?thing why she remembers")

      (Beat "fold-story" "fold-story" ruth.id
        "Ruth shows you the crease again. ‘I folded the sheet when the bell rang. Dad kept his hand up while I did it, because he thought he could remember where he'd been going.’ Huw gives a low laugh. ‘I remembered the bell better than my hand.’ The crease still marks where the sheet was shut, even after it has been opened."
        "Ruth recalled folding the sheet while Huw held his hand up."
        :after #("trace-fold")
        :pattern "ask ?thing about the fold")
     )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {huw.id lane.id ruth.id lane.id}
    :props {brush.id huw.id
            sheet lane.id
            counter sheet
            star sheet
            start sheet
            tray lane.id
            arrow None}
    :local {sheet (Entity "feature" "game sheet" #("sheet" "game")
                    "A folded sheet with a start mark and a star drawn on it.")
            counter (Entity "item" "counter" #()
                      "A small counter for the game.")
            star (Entity "feature" "star mark" #("star")
                   "A little star with words beside it.")
            start (Entity "feature" "start mark" #("start")
                    "The mark at the beginning of the game.")
            tray (Entity "feature" "low tray" #("tray")
                   "A low tray with room beside the game sheet.")
            arrow (Entity "feature" "chalk arrow" #("arrow")
                    "A small chalk arrow pointing toward the star.")}
    :fixtures [brush.id sheet counter star start tray arrow]
    :open-holders {sheet "on" star "on" start "on" tray "on"}
    :holder-covers {sheet brush.id}
    :aliases {huw.id #("huw") ruth.id #("ruth") brush.id #("brush")}
    :answers {"where is brass brush" brush-place
              "where is the counter" counter-place
              "whose turn was interrupted" interrupted-turn
              "what was the promise" promise-state
              "how will the game resume" game-plan
              "where is the arrow" arrow-place}
    :village v))

(setv common
  #("ask huw about the brush"
    "where is brass brush"
    "where is the counter"
    "steady huw and the brush"
    "where is brass brush"
    "where is the counter"
    "hear ruth object"
    "where is brass brush"
    "where is the counter"
    "ask huw to lift the brush"
    "where is brass brush"
    "where is the counter"
    "trace the fold on game sheet"
    "ask huw about his hand"
    "whose turn was interrupted"
    "ask ruth about the promise"
    "what was the promise"
    "weigh the choices with ruth"
    "how will the game resume"))

(setv star-route
  #("offer the star to ruth"
    "how will the game resume"
    "ask ruth to point to the star"
    "where is the counter"
    "ask huw to move to the star"
    "where is the counter"
    "how will the game resume"
    "read the star with ruth"
    "finish at the star with ruth"))

(setv start-route
  #("offer the start to ruth"
    "how will the game resume"
    "ask ruth to clear the start"
    "where is the counter"
    "ask ruth to move to the start"
    "where is the counter"
    "how will the game resume"
    "where is the arrow"
    "draw the arrow with ruth"
    "where is the arrow"
    "finish at the start with huw"))

(setv walkthroughs
  {"star-end" (+ common star-route)
   "start-end" (+ common start-route)})

(setv optional-walkthroughs
  {"star-end" (+ common
                 #("ask ruth why she remembers"
                   "ask ruth about the fold"
                   "where is brass brush"
                   "ask huw to rest the brush"
                   "where is brass brush")
                 star-route)
   "start-end" (+ common
                  #("ask ruth about the fold"
                    "ask ruth why she remembers"
                    "where is brass brush"
                    "ask huw to rest the brush"
                    "where is brass brush")
                  start-route)})
