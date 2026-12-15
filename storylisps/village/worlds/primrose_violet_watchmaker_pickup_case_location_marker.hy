"A broken clip outside the watchmaker gives Zo a different view."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "violet-watchmaker-pickup-case-location-marker")
      shop (v.fact "violet-watchmaker")
      case-place (v.fact "violet-watchmaker-pickup-case")
      street (v.fact "violet-row")
      dian (v.fact "dian-webb")
      abel (v.fact "abel-nunn")
      zo (v.fact "zo-webb")
      board "clip-watch-board"
      tray "clip-watch-tray"
      clip "clip-watch-clip"
      piece "clip-watch-piece"
      card "clip-watch-card"
      rest "clip-watch-rest"
      sheet "clip-watch-sheet"
      band "clip-watch-band")

(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") case-place.id)
             (marker.allowed? "shift" dian.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "part") "whole")))
(assert (and (= (get shop.fields "access") "staff")
             (= (get case-place.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get abel.fields "pronouns") "he")
             (= (get zo.fields "pronouns") "they")))
(assert (and (< (get zo.fields "age") (get dian.fields "age"))
             (< (get zo.fields "age") (get abel.fields "age"))
             (= (shop.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("violet-watchmaker-pickup-case-location-marker"
                     "violet-watchmaker"
                     "violet-watchmaker-pickup-case"
                     "violet-row"
                     "dian-webb"
                     "abel-nunn"
                     "zo-webb"))

(defn marker-place [w] (at-item w marker.id))
(defn piece-place [w] (at-item w piece))
(defn clip-place [w] (at-item w clip))
(defn sheet-place [w] (at-item w sheet))
(defn card-place [w] (at-item w card))

(defn zo-notice [w]
  (if (in "zo-corrects" w.story)
    "Zo noticed that the pale scratch runs across the edge, not the flat side. They showed Abel where the line meets the mark on the clip."
    "Zo hasn't yet told Abel what they noticed about the loose piece."))

(defn plan-state [w]
  (cond
    (in "choose-repair" w.story)
      "Dian chose to mend the clip for a trial. She did not move the piece merely by choosing."
    (in "choose-evidence" w.story)
      "Dian chose to keep the broken edges available to study. She did not move the piece merely by choosing."
    (in "weigh-options" w.story)
      "Dian has heard both plans but hasn't chosen one."
    True
      "No plan for the broken clip has been chosen."))

(defn clip-state [w]
  (cond
    (in "seat-piece" w.story)
      "The piece has been seated against the clip and held with a paper band. It is a small, temporary mend."
    (in "save-clip" w.story)
      "The clip and loose piece are on the sheet, separate, with their broken edges available to see."
    (in "lift-piece" w.story)
      "The loose piece has been lifted clear of the clip. The clip is still broken."
    (in "try-fit" w.story)
      "Abel tried the piece the wrong way; it would not sit in place. It is still loose on the clip."
    True
      "The clip is broken, and a loose piece rests on it."))

(setv story-type
  (connected-story
    "Zo and the Pale Scratch"
    street.id
    "A sharp crack comes from a little wooden card clip outside Violet Watchmaker. Abel has brought it out on a board, and a loose piece rests on the broken edge. He reaches to press it back. Zo says, ‘Wait. That line doesn't go there.’ Dian stops beside them. The shop's small gray pickup marker is still inside; it isn't the thing that broke."
    "Help Dian decide whether to mend the clip now or keep its broken edges for another look."
    {"repair-end" #("clip-mended" "The clip with a band holds a card outside, and the marker rests beside it.")
     "evidence-end" #("edges-kept" "The clip and its loose piece remain separate on the sheet.")}
    #(
      (Beat "try-fit" "try-fit" abel.id
        "Abel presses the loose piece against the clip with its flat side down. It tips under his finger and won't sit in the gap. ‘That's odd,’ he says. ‘I thought it was a clean break.’ He lets the piece rest where it was instead of forcing it. The card on the board flutters in the breeze; the clip can't hold it yet."
        "Abel tried a fit that did not work."
        :pattern "try the loose piece with ?thing")

      (Beat "zo-corrects" "zo-corrects" zo.id
        "Zo leans close without touching the wood. ‘The pale line is on the edge, Abel, not the flat side. It goes across both bits when you turn this one.’ Abel bends to see. ‘You're right. I was looking at the wrong face.’ Zo smiles, but keeps a finger beside the line rather than over it, so you can see it too."
        "Zo corrected Abel's reading of the scratch."
        :after #("try-fit")
        :pattern "follow the pale line with ?thing")

      (Beat "lift-piece" "lift-piece" dian.id
        "Dian lifts the loose piece from the clip and sets it on the little tray. It makes a dry tick against the wood. Now the broken edge of the clip is clear, and the piece won't tip while they look at it. ‘There,’ she says quietly. ‘We can turn the tray, not rub the two edges together.’ Abel draws his hand back."
        "Dian moved the piece from the clip to the tray."
        :after #("zo-corrects")
        :reveal #(#(piece tray))
        :pattern "lift the loose piece with ?thing")

      (Beat "compare-edges" "compare-edges" zo.id
        "You turn the tray a little at Zo's request. They point from the pale scratch on the piece to its other half on the clip. A tiny rough spot sits just below the line on each edge. ‘Those look like they belong together,’ Zo says. Abel nods. He had been ready to press the smooth faces together and might have rubbed the rough spot away."
        "Zo compared the scratch and rough spots."
        :after #("lift-piece")
        :pattern "compare the broken edges with ?thing")

      (Beat "bring-marker" "bring-marker" dian.id
        "Dian goes inside alone and returns with the small, dull gray wooden marker from the Pickup Case. She is allowed to shift it. She sets it on the board, clear of the broken clip. ‘The marker is whole,’ she says. ‘I brought it so we can see how much room the card and clip need beside it.’ The oval catches little light."
        "Dian brought the whole marker outside and set it on the board."
        :after #("lift-piece")
        :reveal #(#(marker.id board))
        :pattern "bring the pickup marker with ?thing")

      (Beat "find-turn" "find-turn" abel.id
        "Abel turns the tray until the pale line on the loose piece faces the line on the clip. He doesn't join them. ‘That makes a better fit to try,’ he says. Zo points out that the rough spots can still be seen while the pieces are apart. Abel looks from the loose card to those spots. He wants the clip working, but now he pauses."
        "Abel found the likely turn without joining the pieces."
        :after #("compare-edges" "bring-marker")
        :pattern "turn the tray with ?thing")

      (Beat "weigh-options" "weigh-options" zo.id
        "Zo holds the card against the air above the clip. ‘A band could hold the piece while we test this. But then the band would cover the break.’ Abel says he can wait for a closer look instead, if Dian wants the edges left clear. Dian studies the marker beside the card. She asks you to help her choose what matters for today."
        "Zo showed the cost of each plan."
        :after #("find-turn")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-repair" "choose-repair" dian.id
        "‘Let's try the clip now,’ Dian says. ‘The card keeps blowing about, and a paper band can come off later.’ Abel offers a narrow band from his bag. Zo asks him to match the scratch before he wraps it; he agrees. No one has moved the loose piece yet. It remains on the tray while Abel gets his fingers ready."
        "Dian chose a temporary mend."
        :after #("weigh-options")
        :group "clip-plan"
        :pattern "choose the mend with ?thing")

      (Beat "seat-piece" "seat-piece" abel.id
        "At your signal Abel lifts the piece from the tray, turns it as Zo showed him, and seats it against the broken clip. The pale scratch meets across the join. He wraps a narrow paper band around the clip and piece; the band covers the rough spots. ‘Not a lasting repair,’ he says, ‘but it might hold the card for a trial.’"
        "Abel seated the piece and put a band around it."
        :after #("choose-repair")
        :reveal #(#(piece clip) #(band clip))
        :pattern "seat the piece with ?thing")

      (Beat "test-card" "test-card" zo.id
        "Zo slides the card onto the clip with a band. For a moment it leans, and Abel reaches toward it, but the card settles upright. A breeze lifts one corner without carrying it away. Zo steps back to see the card beside the marker. ‘It works for this card,’ they say. Abel grins. The paper band is still around the join."
        "Zo tested the clip with a band with the card."
        :after #("seat-piece")
        :reveal #(#(card clip))
        :pattern "test the card with ?thing")

      (Beat "set-marker" "set-marker" dian.id
        "Dian moves the marker from the board onto a little wooden rest at the side of the card. From the street the gray oval and the card can both be seen. She nudges the rest, not the card, until the two no longer overlap. ‘I can read it from here,’ Zo says. Abel leaves the band alone and checks with his eyes."
        "Dian set the marker on the rest beside the card."
        :after #("test-card")
        :reveal #(#(marker.id rest))
        :pattern "set the marker beside the card with ?thing")

      (Beat "repair-end" "finish-mend" dian.id
        "Dian looks along the board from the street. The card is up, with the gray marker beside it. ‘That will do for this trial,’ she says. Abel offers to take the paper band off when there is time for a proper look at the break. Zo points to the edge of the band. ‘And the scratch is under there,’ they say."
        "The clip with a band holds the card for a trial."
        :after #("set-marker")
        :pattern "finish the clip trial with ?thing")

      (Beat "choose-evidence" "choose-evidence" dian.id
        "Dian looks at the card lifting in the breeze, then at the two rough edges. ‘Let's leave the break clear,’ she says. ‘The card can wait. I'd rather Abel could see what happened before we cover it.’ Abel folds his hands. Zo offers a sheet of plain paper from their bag, but the piece is still on the tray and the clip is still on the board."
        "Dian chose to keep the broken edges clear."
        :after #("weigh-options")
        :group "clip-plan"
        :pattern "choose the clear edges with ?thing")

      (Beat "spread-sheet" "spread-sheet" zo.id
        "Zo takes a sheet of plain paper from their bag and spreads it on the board. Dian holds one corner while Zo smooths the other. There is room for the clip and the loose piece without either one covering the scratch. The paper is pale against the dark board. Abel keeps the clip where it is until you have all seen the space."
        "Zo spread a sheet for the separate pieces."
        :after #("choose-evidence")
        :reveal #(#(sheet board))
        :pattern "spread the paper with ?thing")

      (Beat "save-piece" "save-piece" dian.id
        "Dian lifts the loose piece from the tray and lays it on the sheet with the pale scratch facing up. She leaves space beside it for the clip. ‘Can you still see the rough spot?’ she asks. Zo bends close and says yes. Abel doesn't touch the edge; he follows the line with his eyes instead of a finger."
        "Dian placed the loose piece on the sheet."
        :after #("spread-sheet")
        :reveal #(#(piece sheet))
        :pattern "save the loose piece with ?thing")

      (Beat "save-clip" "save-clip" abel.id
        "Abel lifts the broken clip from the board and sets it on the sheet beside the piece. He turns the broken edge toward the pale line but leaves a gap between them. The card stays flat on the board. ‘I can see both rough spots this way,’ he says. Zo checks from the other side and finds the line again."
        "Abel placed the broken clip beside the loose piece."
        :after #("save-piece")
        :reveal #(#(clip sheet))
        :pattern "save the broken clip with ?thing")

      (Beat "evidence-end" "finish-evidence" dian.id
        "Dian holds the edge of the sheet against a little breeze. The clip and its piece lie apart, and the gray marker remains on the board. Abel looks at the two rough spots once more. ‘I nearly covered those before I saw them,’ he says. Zo points to the gap between the pieces. ‘Now you can look again.’ Dian smiles."
        "The separate broken edges remain visible on the sheet."
        :after #("save-clip")
        :pattern "finish with the clear edges with ?thing")

      (Beat "abel-admits" "admit-mistake" abel.id
        "‘I saw a flat face and thought that was the answer,’ Abel says. ‘Then I tried it and it tipped. Zo saw the line I had missed.’ He holds his hands apart to show the turn he first had in mind. ‘I didn't mean to press hard, but I was in a hurry to make the card stand up again.’"
        "Abel described his mistaken first fit."
        :after #("zo-corrects")
        :pattern "ask ?thing about his first try")

      (Beat "zo-scratch" "describe-scratch" zo.id
        "‘It's a pale line, not a letter,’ Zo says. ‘I saw it when Abel turned the piece in the light. The line on the clip is short, and the one on the piece is short too. When the edges face the right way, they meet.’ They hold two fingers close together to show the gap they mean."
        "Zo described the scratch they saw."
        :after #("compare-edges")
        :pattern "ask ?thing about the pale line")

      (Beat "dian-marker" "explain-marker" dian.id
        "‘The little gray marker belongs to the watchmaker,’ Dian says. ‘It's kept at the Pickup Case, and I can shift it. The wooden clip is a separate thing; the marker didn't break.’ She makes an oval with her finger in the air. ‘I wanted to see the marker beside the card, not guess how much room the two would need.’"
        "Dian explained why she brought the marker."
        :after #("bring-marker")
        :pattern "ask ?thing about the gray marker")

      (Beat "abel-band" "consider-band" abel.id
        "Abel takes a narrow fold of paper from his bag and holds it up. ‘This could go round the clip and keep the little piece in place for a trial. It would also hide the rough spots while it was there.’ He lets you see both sides of the fold. ‘It's only paper. I wouldn't call that a lasting repair.’"
        "Abel explained the use and limit of the paper band."
        :after #("weigh-options")
        :pattern "ask ?thing about the paper band")
      )
    :rooms [street.id shop.id case-place.id]
    :closed [shop.id case-place.id]
    :cast {dian.id street.id abel.id street.id zo.id street.id}
    :props {marker.id case-place.id
            board street.id tray board clip board piece clip card board
            rest board sheet None band None}
    :local {board (Entity "feature" "the wooden board" #("board")
                    "A small wooden board with room for the card and clip.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A shallow wooden tray, small enough to turn on the board.")
            clip (Entity "feature" "the card clip" #("clip")
                   "A little wooden clip for holding a card upright.")
            piece (Entity "feature" "the loose piece" #("piece")
                    "A small piece of wood with a pale scratch along one edge.")
            card (Entity "feature" "the trial card" #("card")
                   "A light card for trying the clip.")
            rest (Entity "feature" "the marker rest" #("rest")
                   "A small wooden rest beside the card's place.")
            sheet (Entity "feature" "the paper sheet" #("sheet")
                    "A plain sheet of paper.")
            band (Entity "feature" "the paper band" #("band")
                   "A narrow fold of paper for holding the clip together.")}
    :fixtures [marker.id board tray clip piece card rest sheet band]
    :open-holders {board "on" tray "on" clip "on" rest "on" sheet "on"}
    :aliases {dian.id #("dian") abel.id #("abel") zo.id #("zo")
              marker.id #("marker" "pickup marker")}
    :answers {"where is the marker" marker-place
              "where is the piece" piece-place
              "where is the clip" clip-place
              "where is the sheet" sheet-place
              "where is the card" card-place
              "what did zo notice" zo-notice
              "what is the plan" plan-state
              "what happened to the clip" clip-state}
    :village v))

(setv common
  #("try the loose piece with abel"
    "where is the piece"
    "follow the pale line with zo"
    "where is the piece"
    "lift the loose piece with dian"
    "where is the piece"
    "compare the broken edges with zo"
    "where is the marker"
    "bring the pickup marker with dian"
    "where is the marker"
    "turn the tray with abel"
    "weigh the two plans with zo"))

(setv repair-route
  #("choose the mend with dian"
    "where is the piece"
    "seat the piece with abel"
    "where is the piece"
    "where is the card"
    "test the card with zo"
    "where is the card"
    "where is the marker"
    "set the marker beside the card with dian"
    "where is the marker"
    "finish the clip trial with dian"))

(setv evidence-route
  #("choose the clear edges with dian"
    "where is the sheet"
    "spread the paper with zo"
    "where is the sheet"
    "where is the piece"
    "save the loose piece with dian"
    "where is the piece"
    "where is the clip"
    "save the broken clip with abel"
    "where is the clip"
    "finish with the clear edges with dian"))

(setv optional-prefix
  (+ common
     #("ask abel about his first try"
       "ask zo about the pale line"
       "ask dian about the gray marker"
       "ask abel about the paper band")))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-walkthroughs
  {"repair-end" (+ optional-prefix repair-route)
   "evidence-end" (+ optional-prefix evidence-route)})
