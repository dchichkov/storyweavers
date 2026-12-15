"Will's stripes turn a corner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "will-day-cloth-bag")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road (v.fact "primrose-road")
      will-pronoun (get will.fields "pronouns")
      tari-pronoun (get tari.fields "pronouns")
      dian-pronoun (get dian.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      stand "stripe-show-stand"
      tray "stripe-show-tray"
      sheet "stripe-show-sheet"
      stripes "stripe-show-stripes"
      back "stripe-show-back"
      corner "stripe-show-corner"
      crease "stripe-show-crease"
      tab "stripe-show-tab")

(assert (= (bag.one "owner") will.id))
(assert (and (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" will.id)))
(assert (and (= will-pronoun "he") (= tari-pronoun "he")
             (= dian-pronoun "she")))
(assert (and (= home-access "family") (= street-access "open")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("will-day-cloth-bag" "will-day" "tari-day"
                     "dian-webb" "primrose-27-rose-bend"
                     "rose-bend" "primrose-road"))

(defn bag-place [w]
  (at-item w bag.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-face [w]
  (cond
    (in "lift-fold" w.story)
      "A striped corner and a crease show on the folded sheet. The rest of the stripes are inside the fold."
    (in "fold-paper" w.story)
      "The plain back shows. The stripes are inside the fold."
    (and (in "turn-paper" w.story) (not (in "restore-paper" w.story)))
      "The plain back faces up. The stripes are underneath."
    True
      "The striped face of the sheet is up."))

(defn show-plan [w]
  (cond
    (in "flat-end" w.story)
      "The flat sheet is on the tray, and Will's bag is on the stand."
    (in "fold-end" w.story)
      "The folded sheet is on the tray with a striped corner showing. Will has his bag."
    (in "flat-test" w.story)
      "The sheet and bag are in place for the flat show; Will has tried the view."
    (in "flat-sheet" w.story)
      "The sheet is on the tray and the bag is on the stand. The view has not been tried yet."
    (in "bag-to-stand" w.story)
      "Will has set his bag on the stand. The sheet has not yet been moved to the tray."
    (in "flat-choice" w.story)
      "The flat show has been chosen, but neither object has moved for it yet."
    (in "lift-fold" w.story)
      "A striped corner is visible beside the crease. Will still has his bag."
    (in "fold-paper" w.story)
      "The sheet is folded on the tray, with its stripes hidden. Will still has his bag."
    (in "fold-sheet" w.story)
      "The sheet is on the tray, still open. The fold has not been made."
    (in "fold-choice" w.story)
      "The folded show has been chosen, but the sheet has not moved for it yet."
    (in "propose" w.story)
      "Will and Tari have two ideas, but neither has been chosen."
    True
      "There is no show plan yet."))

(defn paper-change [w]
  (cond
    (in "lift-fold" w.story)
      "The fold left a crease. A corner has been lifted, but the sheet is still folded."
    (in "fold-paper" w.story)
      "The sheet has been folded. The fold has pressed a crease into it, though the crease is not yet in view."
    (in "restore-paper" w.story)
      "The sheet was turned over and then turned back. It has not been folded."
    (in "turn-paper" w.story)
      "Tari turned the sheet over. Its stripes went underneath."
    True
      "The sheet has not been turned or folded."))

(defn witness [w]
  (cond
    (in "restore-paper" w.story)
      "Earlier, Dian saw Tari turn the sheet and saw its plain back come up. The sheet was turned back afterward."
    (in "turn-paper" w.story)
      "Dian saw Tari turn the sheet and saw its plain back come up."
    True
      "Dian has not seen the sheet turned."))

(defn tab-place [w]
  (at-item w tab))

(setv story-type
 (connected-story
  "Will's Stripes Turn a Corner"
  street.id
  "A striped sheet lifts in a breeze on Rose Bend. Will catches it just before it reaches the curb and sets it on a low stand. He has his brown cloth bag in his other hand. Tari brings a tray, and Dian stops to see what the painter is making. Will wants a little show of stripes and plain cloth; Tari wants it to fit in a small space."
  "Help Will and Tari make a little show from the sheet and Will's bag."
  {"flat-end" #("flat-show" "The open stripes and the plain bag make a show across the stand and tray.")
   "fold-end" #("folded-show" "A striped corner shows from the fold, and the crease remains in the paper.")}
  #(
   (Beat "spot" "spot-stripes" will.id
    "You point to the broad blue stripes on the sheet. Will holds down an edge with a finger. ‘I painted those for a little show,’ he says. ‘My bag is plain, so I thought the two could stand together.’ Tari sets his tray beside the stand. Dian leans in from the pavement and counts the stripes without touching the paper."
    "Will showed the striped face and explained his idea."
    :pattern "spot the stripes with ?thing")

   (Beat "turn-paper" "turn-paper" tari.id
    "Tari wants to see whether the sheet will fit on his tray. He turns it over to check the size from the other side. The stripes disappear, and a plain white face looks up at everyone. ‘Oh,’ he says. ‘I thought the blue went right through.’ Will catches the edge before the breeze can turn it again."
    "Tari turned the sheet; its striped face went underneath."
    :after #("spot") :reveal #(#(stripes None) #(back sheet))
    :pattern "turn the sheet with ?thing")

   (Beat "search" "search-stripes" dian.id
    "You and Dian try to find a stripe on the face now showing. She bends close, then shakes her head. ‘Not a bit of blue on this side.’ The attempt fails: neither of you turns the sheet, and the pattern stays out of sight. Tari gives a short laugh. ‘I made the show smaller than I meant to.’"
    "Dian could not find a stripe on the back turned upward."
    :after #("turn-paper") :pattern "search for the stripes with ?thing")

   (Beat "compare" "compare-bag" will.id
    "Will lifts his bag beside the white paper. Its brown cloth is plain on the face he shows you, with gray trim at the edge. He turns the bag in his own hands; the back is plain too. ‘No hidden stripes here,’ he says. Dian smiles. ‘Then the paper is the one playing a trick on us.’"
    "Will showed that both sides of his bag are plain."
    :after #("search") :pattern "compare the bag with ?thing")

   (Beat "puzzle" "puzzle-turn" tari.id
    "Tari puts his hands behind his back and studies the sheet. ‘I turned it, not the stripes,’ he says. ‘They must be on the other face.’ He had expected both sides to be blue and white; now he can see why that was wrong. Will asks you to help turn the sheet back without pushing it over the edge."
    "Tari understood where the stripes went."
    :after #("compare") :pattern "puzzle over the turn with ?thing")

   (Beat "restore-paper" "restore-paper" will.id
    "You hold one edge of the sheet while Will holds the other. Together you turn it over. Blue stripes come into view again, all the way across the paper. Tari taps the empty tray. ‘That would fit if we folded it,’ he says. Will looks from the open sheet to his bag and does not answer at once."
    "The striped face is up again."
    :after #("puzzle") :reveal #(#(back None) #(stripes sheet))
    :pattern "turn the sheet back with ?thing")

   (Beat "propose" "weigh-show" tari.id
    "Tari sets out two ideas. The bag could go on the stand and the open sheet on the tray, so both can be seen at once. Or the sheet could be folded on the tray, with a striped corner lifted like a little surprise. Will likes the broad stripes; Tari likes the smaller show. They leave the choice to you."
    "The two shows are possible, and neither has been chosen."
    :after #("restore-paper") :pattern "weigh the show with ?thing")

   (Beat "flat-choice" "choose-flat" will.id
    "‘Let's show the whole pattern,’ you say. Will grins. ‘Good. People can see what the turn hid.’ Tari measures the tray with his hands and nods; the sheet can lie across it, with an edge over the side. Will still holds his bag, and the sheet is still on the stand. Nothing has been moved for the show yet."
    "The open show was chosen."
    :after #("propose") :group "show-choice"
    :pattern "choose the open show with ?thing")

   (Beat "bag-to-stand" "seat-bag" will.id
    "Will lowers his own bag onto the open part of the stand. The soft brown cloth settles with its gray trim showing. He takes his hand away, and you can now see the bag without his arm in front of it. ‘There,’ he says. ‘No blue at all.’ The striped sheet remains beside it for the moment."
    "Will set his bag on the stand."
    :after #("flat-choice") :reveal #(#(bag.id stand))
    :pattern "set the bag with ?thing")

   (Beat "flat-sheet" "slide-open-sheet" will.id
    "You and Will lift the open sheet by its edges and slide it onto Tari's tray. One edge rests over the side, just as Tari guessed, but the blue stripes stay visible. Will does not touch his bag again. Dian steps back to give you room, then looks from the brown cloth to the blue and white paper."
    "The open striped sheet moved to the tray."
    :after #("bag-to-stand") :reveal #(#(sheet tray))
    :pattern "slide the open sheet with ?thing")

   (Beat "flat-test" "test-open-view" dian.id
    "Dian walks a few steps away and looks back. ‘I can see the stripes from here,’ she says, ‘and the bag looks quiet beside them.’ You try her place and find the same view. Tari moves to the side and laughs. ‘It takes more room than my idea, but I don't have to lift anything to find the blue.’"
    "Dian and the visitor tried the view of the open show."
    :after #("flat-sheet") :pattern "test the open view with ?thing")

   (Beat "flat-end" "finish-open-show" will.id
    "Will leaves the sheet open on the tray and his bag on the stand. He stands beside the little show rather than holding either piece. ‘The stripes don't need to cover everything,’ he says. Tari points out the plain brown cloth to Dian, who had first been watching the blue. A breeze lifts one corner; Will steadies it with a finger."
    "The open show is in place."
    :after #("flat-test") :pattern "finish the open show with ?thing")

   (Beat "fold-choice" "choose-fold" tari.id
    "‘Let's make the small show,’ you say. Tari smiles and holds his hands a little way apart. ‘A plain face first, then a bit of blue.’ Will agrees to try it, though he wants the stripes to be found again. He still holds his bag, and the sheet is still open on the stand. The choice has not folded it."
    "The folded show was chosen."
    :after #("propose") :group "show-choice"
    :pattern "choose the folded show with ?thing")

   (Beat "fold-sheet" "carry-sheet" tari.id
    "You take the edges of the open sheet and carry it the short distance to Tari's tray. He holds the tray steady while you lay the paper down, stripes up. Will keeps his bag in his own hands and watches the edge of the sheet. Tari shows you where he thinks the fold should go, without making it yet."
    "The open sheet moved to the tray."
    :after #("fold-choice") :reveal #(#(sheet tray))
    :pattern "carry the sheet with ?thing")

   (Beat "fold-paper" "fold-paper" tari.id
    "You fold the sheet along the line Tari points out. Its plain back comes on top, and the blue disappears inside. Tari presses the fold to make the paper stay small. It gives a sharp little crackle. Will's face tightens. ‘That's my drawing paper,’ he says. Tari lifts his hand; he had not meant to press it quite so hard."
    "The sheet was folded, hiding the stripes and pressing a crease."
    :after #("fold-sheet") :reveal #(#(stripes None) #(back sheet))
    :pattern "fold the sheet with ?thing")

   (Beat "lift-fold" "lift-corner" will.id
    "You lift a corner of the fold for Will. A little blue stripe appears, but so does a hard crease across the paper. Tari touches the tray instead of the sheet. ‘I didn't think about that,’ he says. Will runs a finger beside the line. The corner can show the pattern, but the paper won't lie as smooth as before."
    "A striped corner and the cost of the fold are visible."
    :after #("fold-paper") :reveal #(#(corner sheet) #(crease sheet))
    :pattern "lift the folded corner with ?thing")

   (Beat "fold-end" "finish-fold-show" tari.id
    "Tari leaves the corner lifted on the tray. Dian sees white first, then the blue under the fold, and gives a small surprised laugh. Will keeps his bag in his hands beside the tray. ‘I like the surprise,’ he says, ‘though I'll see that crease when I open it.’ Tari nods. ‘Next time I'll ask before I press.’"
    "The folded show remains on the tray."
    :after #("lift-fold") :pattern "finish the folded show with ?thing")

   (Beat "bag-story" "hear-bag" will.id
    "Will tells you that the bag is the one he uses for the shop. ‘It doesn't need a picture to do its work,’ he says. ‘That's why I like it beside the paper.’ He describes the gray trim with a quick line of his finger in the air. The blue belongs to the sheet, not to his brown cloth bag."
    "Will explained why he chose his plain bag."
    :after #("compare") :pattern "hear the bag idea from ?thing")

   (Beat "fold-talk" "hear-fold" tari.id
    "Tari makes a fold in the air with both hands. ‘A little space can make people come closer,’ he says. ‘But paper remembers where you press it.’ He pauses and adds, ‘I ought to have thought of that before asking for a fold.’ His hands open again, and he asks what sort of surprise you would like to see."
    "Tari considered what a fold does to paper."
    :after #("puzzle") :pattern "hear the fold idea from ?thing")

   (Beat "witness-talk" "hear-witness" dian.id
    "Dian points to the place where she stood when Tari turned the sheet. ‘I saw the blue face go down,’ she says. ‘For a moment I thought the pattern had gone altogether.’ She smiles at her own mistake. ‘I could see the white back, but I couldn't see through it. That's all I knew from there.’"
    "Dian described what she saw at the earlier turn."
    :after #("turn-paper") :pattern "hear what happened from ?thing")

   (Beat "mark-edge" "mark-show-edge" tari.id
    "Tari takes a small blue tab from his pocket. You set it on the far edge of the stand, where Dian can see it from the pavement. ‘That can show where the little show begins,’ Tari says. He moves his hand away and leaves the tab there. It is only a marker; it does not hold the sheet or the bag."
    "The visitor placed Tari's blue tab on the stand."
    :after #("propose") :reveal #(#(tab stand))
    :pattern "mark the show edge with ?thing")
  )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {will.id street.id tari.id street.id dian.id street.id}
  :props {bag.id will.id stand street.id tray street.id sheet stand
          stripes sheet back None corner None crease None tab tari.id}
  :local
  {stand (Entity "feature" "the low stand" #("stand")
           "A low stand beside the public path, with a broad top.")
   tray (Entity "feature" "Tari's tray" #("tray")
          "A shallow tray beside the stand.")
   sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
           "A sheet of drawing paper with two different faces.")
   stripes (Entity "feature" "the striped face" #("stripes")
             "Broad blue stripes cross the white paper.")
   back (Entity "feature" "the plain back" #("back")
          "This face of the paper is plain white.")
   corner (Entity "feature" "the striped corner" #("corner")
            "A little blue stripe shows at the lifted corner.")
   crease (Entity "feature" "the paper crease" #("crease")
            "A hard line crosses the paper at the fold.")
   tab (Entity "feature" "the blue tab" #("tab")
          "A small blue tab for marking an edge.")}
  :details
  {bag.id "A brown cloth bag of middle size with gray trim. Its face and back are plain."
   will.id "Will Day, a painter with a bright voice."
   tari.id "Tari Day, a baker with an easy way about him."
   dian.id "Dian Webb, who speaks quietly and watches closely."
   street.id "The paved path follows Rose Bend past the Day home."
   road.id "Primrose Road meets Rose Bend."}
  :aliases {will.id #("will") tari.id #("tari") dian.id #("dian")
            bag.id #("bag")}
  :fixtures [bag.id stand tray sheet stripes back corner crease tab]
  :open-holders {stand "on" tray "on" sheet "on"}
  :answers
  {"where is wills bag" bag-place
   "where is the sheet" sheet-place
   "what can i see on the sheet" sheet-face
   "what is the show plan" show-plan
   "what happened to the paper" paper-change
   "what did dian see" witness
   "where is the blue tab" tab-place}
  :village v))

(setv common
  #("spot the stripes with will"
    "turn the sheet with tari"
    "search for the stripes with dian"
    "compare the bag with will"
    "puzzle over the turn with tari"
    "turn the sheet back with will"
    "weigh the show with tari"))

(setv walkthroughs
 {"flat-end"
    (+ common #("choose the open show with will"
                "set the bag with will"
                "slide the open sheet with will"
                "test the open view with dian"
                "finish the open show with will"))
  "fold-end"
    (+ common #("choose the folded show with tari"
                "carry the sheet with tari"
                "fold the sheet with tari"
                "lift the folded corner with will"
                "finish the folded show with tari"))})

(setv optional-walkthroughs
 {"flat-end"
   (+ #("spot the stripes with will day"
        "go to primrose road"
        "go to rose bend"
        "turn the sheet with tari day"
        "hear what happened from dian webb"
        "search for the stripes with dian"
        "compare the bag with will"
        "hear the bag idea from will"
        "puzzle over the turn with tari"
        "hear the fold idea from tari"
        "turn the sheet back with will"
        "weigh the show with tari"
        "mark the show edge with tari")
      #("choose the open show with will"
        "set the bag with will"
        "slide the open sheet with will"
        "test the open view with dian"
        "finish the open show with will"))
  "fold-end"
   (+ common #("mark the show edge with tari"
               "choose the folded show with tari"
               "carry the sheet with tari"
               "fold the sheet with tari"
               "hear the bag idea from will"
               "hear the fold idea from tari"
               "hear what happened from dian"
               "lift the folded corner with will"
               "finish the folded show with tari"))})
