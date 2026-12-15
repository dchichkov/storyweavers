"Salim and Mina deal with a broken clip on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "salim-dari-pocket-tin")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      bed (v.fact "bed-three")
      road (v.fact "miller-row")
      cloth "dari-clip-work-cloth"
      board "dari-clip-flat-board"
      clip "dari-clip-wooden-clip"
      tongue "dari-clip-loose-tongue"
      card "dari-clip-small-card"
      sheet "dari-clip-paper-sheet"
      wedge "dari-clip-paper-wedge")

(assert (and (= (tin.attribute "base") "tin")
             (= (tin.one "owner") salim.id)))
(assert (tin.allowed? "shift" salim.id))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (in salim.id (mina.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get bed.fields "setting") "outside")
             (= (bed.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("salim-dari-pocket-tin" "salim-dari" "mina-dari"
                     "six-alder-close" "alder-close" "bed-three" "miller-row"))

(defn pieces-place [w]
  (+ (at-item w clip) " " (at-item w tongue)))

(defn tin-place [w]
  (at-item w tin.id))

(defn card-place [w]
  (at-item w card))

(defn clip-state [w]
  (cond
    (in "fit-tongue" w.story)
      "The tongue is fitted into the clip with a paper wedge. The clip has been tested with the card."
    (in "snap" w.story)
      "The wooden clip came apart. Its loose tongue has not been fitted back."
    True
      "Salim is trying to ease the wooden clip over the edge of his tin."))

(defn plan-state [w]
  (cond
    (in "clip-end" w.story)
      "Mina's card is held by the mended clip on the board."
    (in "fasten-card" w.story)
      "The mended clip holds Mina's card on the board."
    (in "fit-tongue" w.story)
      "The tongue is fitted back. The card has not yet been fastened."
    (in "choose-fix" w.story)
      "Salim chose to mend the clip now. The choice alone did not move its pieces."
    (in "evidence-end" w.story)
      "The separated pieces remain on Mina's marked sheet."
    (in "mark-sheet" w.story)
      "Mina marked the sheet beside the separated pieces."
    (in "separate-pieces" w.story)
      "The two pieces are apart on the sheet; Mina has not marked it yet."
    (in "choose-keep" w.story)
      "Salim chose to keep the pieces apart. The choice alone did not move them."
    True
      "Salim has not chosen whether to mend the clip or keep the pieces apart."))

(defn seen-state [w]
  (if (in "snap" w.story)
    "Mina saw Salim press the clip against the tin; then its tongue came loose. That is what she saw earlier."
    "Mina is watching Salim try to ease the clip over the tin."))

(defn sheet-state [w]
  (cond
    (in "mark-sheet" w.story)
      "Mina's sheet has marks beside the two pieces."
    (in "prepare-sheet" w.story)
      "Mina opened a sheet on the board, but has not marked it."
    True
      "Mina has not opened a sheet on the board."))

(setv story-type
  (connected-story
    "Mina's Card and the Loose Tongue"
    street.id
    "A small wooden tongue jumps under Salim's thumb. He is halfway through easing a clip over the edge of his blue pocket tin, while Mina holds a card against it. ‘Wait,’ she says, but the clip gives a sharp little click. A work cloth and a flat board lie on the paving. Salim has brought his tin out from home; he wants Mina's card to stay with it without marking the tin."
    "Help Salim and Mina decide what to do with the clip and carry out their choice."
    {"clip-end" #("card-held" "The card stays on the board in the mended clip.")
     "evidence-end" #("pieces-kept" "The separated pieces stay on Mina's marked sheet.")}

    #((Beat "snap" "ease-clip" salim.id
        "You ask Salim to ease his thumb away. He tries, but the wooden tongue slips out before he can catch it. The clip, tongue and card fall onto the cloth with three small taps. ‘I pushed at the wrong end,’ he says. Mina kneels beside them. The tin is still in Salim's hand; the card has not been fastened to it."
        "The attempt failed; the clip came apart on the cloth."
        :reveal #(#(clip cloth) #(tongue cloth) #(card cloth))
        :pattern "ease the clip with ?thing")

      (Beat "move-card" "slide-card" mina.id
        "Mina points to the card. ‘Can we get that out of the way first? I don't want a foot on it.’ Together you slide it from the cloth onto the flat board. Her drawing of the tin is still visible. Salim keeps his hand back from the two wooden pieces, though his thumb makes a little movement toward them."
        "The card moved to the board."
        :after #("snap") :reveal #(#(card board))
        :pattern "slide the card with ?thing")

      (Beat "set-tin" "settle-tin" salim.id
        "Salim sets his oval tin on the cloth, clear of the broken clip. Its dull blue face catches a little light. ‘There. I can use both hands now,’ he says. He turns his empty palms up and smiles at Mina, who gives him a quick smile back. The tin remains closed; the clip has left it intact."
        "Salim placed his tin on the cloth."
        :after #("move-card") :reveal #(#(tin.id cloth))
        :pattern "settle the tin with ?thing")

      (Beat "notice" "notice-end" mina.id
        "Mina bends close to the tongue without touching it. ‘That end is thinner,’ she says. You can see a pale place where it came away from the clip. Salim had thought both ends were the same when he pressed it. He bends down beside her and looks again. ‘Oh. I did have it the wrong way round.’"
        "Mina noticed the thinner end and Salim saw his mistake."
        :after #("set-tin")
        :pattern "notice the thin end with ?thing")

      (Beat "test" "compare-ends" salim.id
        "At your suggestion Salim turns the loose tongue on the cloth, leaving it beside the clip. The thin end lines up with a narrow opening. He does not push it in. Mina puts a finger near the other end and says, ‘That's where you pressed.’ Salim nods. Now they have a better idea of what came apart."
        "Salim compared the tongue with the opening without joining them."
        :after #("notice")
        :pattern "compare the ends with ?thing")

      (Beat "discuss" "weigh-choice" mina.id
        "Mina wants to keep the pieces as they fell long enough to show the thin end. ‘If we mend it, will we still see why it slipped?’ Salim wants a clip that can hold her card. He thinks a paper wedge might help, but agrees that the pieces could be kept apart instead. He asks you which they should try."
        "Mina and Salim considered mending or keeping the pieces apart."
        :after #("test")
        :pattern "weigh the choice with ?thing")

      (Beat "choose-fix" "choose-mending" salim.id
        "You suggest mending the clip now. Salim rubs his thumb against his palm. ‘All right. I'll fit the thin end, not force the thick one.’ Mina asks whether her card can go on the board instead of the tin. He likes that idea. Nobody moves the clip or its tongue yet; they are still separate on the cloth."
        "Salim chose to mend the clip; its pieces remain apart."
        :after #("discuss") :group "clip-choice"
        :pattern "choose mending with ?thing")

      (Beat "brace-board" "brace-board" mina.id
        "You hold the board steady while Mina clears a space beside her drawing. The board rocks once on the paving and then lies flat under your hand. ‘I can hold this end,’ she says, pressing it with two fingers. Salim picks out the narrow opening with his eye. The clip and tongue remain on the cloth for the moment."
        "Mina and the visitor steadied the board."
        :after #("choose-fix")
        :pattern "brace the board with ?thing")

      (Beat "fit-tongue" "fit-tongue" salim.id
        "Salim moves the clip onto the board. You hold it while he slides the thin end of the tongue into its opening. He folds a little paper wedge from his pocket and fits that in beside it. The tongue stays in place when he lets go. ‘No hard push this time,’ he says. Mina watches his thumb lift away."
        "The tongue and paper wedge are fitted into the clip on the board."
        :after #("brace-board")
        :reveal #(#(clip board) #(tongue clip) #(wedge clip))
        :pattern "fit the tongue with ?thing")

      (Beat "fasten-card" "fasten-card" mina.id
        "Mina lifts her card and you help her ease one edge into the mended clip. The card stands against the board instead of the tin. She lets go, then taps the board lightly. The card stays where it is. Salim looks pleased, but Mina checks the thin end once more before she takes her fingers away."
        "The mended clip holds Mina's card on the board."
        :after #("fit-tongue") :reveal #(#(card clip))
        :pattern "fasten the card with ?thing")

      (Beat "clip-end" "finish-mending" salim.id
        "Salim gives the board a small turn so Mina can see her drawing. The clip holds through that turn. ‘It'll do for the card here,’ he says, ‘and I'll remember which end goes in.’ Mina grins at the blue tin beside the board. She did not get to keep the pieces apart, but she can see her card standing up."
        "The mended clip holds the card."
        :after #("fasten-card")
        :pattern "finish the mending with ?thing")

      (Beat "choose-keep" "choose-evidence" salim.id
        "You suggest keeping the pieces apart for now. Salim looks at the clip, then at Mina. ‘I can mend it another time. Let's keep what we can see.’ Mina smiles and offers a sheet of paper from her pocket. She has not opened it yet. The clip and tongue remain where they are on the cloth."
        "Salim chose to keep the pieces apart; neither has moved."
        :after #("discuss") :group "clip-choice"
        :pattern "choose the evidence with ?thing")

      (Beat "prepare-sheet" "open-sheet" mina.id
        "Mina unfolds the sheet from her pocket and lays it on the board beside her card. A crease runs across the middle. You smooth the ends while she holds the board steady. ‘We can leave a space between them,’ she says. The clip and tongue are still on the cloth; the sheet is ready for them."
        "Mina opened a sheet on the board."
        :after #("choose-keep") :reveal #(#(sheet board))
        :pattern "open the sheet with ?thing")

      (Beat "separate-pieces" "separate-pieces" salim.id
        "Salim lifts the clip and sets it at one end of Mina's sheet. You move the loose tongue to the other end, with its thin tip pointing toward the clip. Neither piece covers the other. Mina leans over the board. ‘Now I can see both ends,’ she says. Salim leaves the tin on the cloth beside them."
        "The separated clip and tongue are visible on the sheet."
        :after #("prepare-sheet")
        :reveal #(#(clip sheet) #(tongue sheet))
        :pattern "separate the pieces with ?thing")

      (Beat "mark-sheet" "mark-sheet" mina.id
        "Mina takes a pencil from her pocket and draws a small arrow beside the thin end. Next to the clip she draws another arrow toward its opening. You hold the paper flat while she writes ‘thin end’ in careful letters. Salim reads the words aloud. The pieces stay apart, and the marks do not touch either one."
        "Mina marked the sheet beside the separated pieces."
        :after #("separate-pieces")
        :pattern "mark the sheet with ?thing")

      (Beat "evidence-end" "finish-evidence" mina.id
        "Mina points from one arrow to the other. ‘That's how it goes, but we can still see it apart.’ Salim nods and leaves the pieces on her sheet. Her card lies beside it, not held by the clip. The blue tin is on the cloth. For now, Mina has the view she wanted and Salim has a way to remember the fit."
        "The separated pieces remain visible on Mina's marked sheet."
        :after #("mark-sheet")
        :pattern "finish the evidence with ?thing")

      (Beat "ask-drawing" "ask-drawing" mina.id
        "Mina tells you about the drawing she made before coming outside. It shows Salim's tin as a blue oval, with a much larger oval around it. ‘That's the air,’ she says quietly. Salim laughs, then stops when she looks at him. ‘I like the air,’ he says. Mina says she wanted her drawing to stay near his tin."
        "Mina explained the drawing she made earlier."
        :after #("snap")
        :pattern "ask ?thing about her drawing")

      (Beat "ask-pressure" "ask-pressure" salim.id
        "Salim shows you the movement he made earlier, using his empty hands. ‘I thought I could push the clip over the tin with this thumb. I didn't see the thin end was turned away from me.’ He spreads his fingers. ‘Mina said wait, and I was already pressing.’ His warm voice goes quiet for a moment."
        "Salim described the pressure he used before the clip came apart."
        :after #("snap")
        :pattern "ask ?thing about his thumb")

      (Beat "ask-tin" "ask-tin" salim.id
        "Salim says the small tin is his. He brought it from its shelf at home because Mina wanted to keep her drawing near it. ‘I like the plain blue face,’ he says. ‘That's why I tried a clip instead of making a mark on it.’ He does not offer the tin to you; the story is about the clip."
        "Salim explained why he brought his tin outside."
        :after #("snap")
        :pattern "ask ?thing about the blue tin")

      (Beat "ask-garden" "ask-garden" mina.id
        "Mina tells you she likes the outside garden bed on Alder Close. ‘The soil is low enough for me to see,’ she says. She makes a small rectangle in the air with her hands, then rounds its corners. ‘The tin is a different shape. I drew that first.’ Salim says her drawing made him look more closely at it."
        "Mina compared the garden bed with the shape she drew."
        :after #("snap")
        :pattern "ask ?thing about the garden")

      (Beat "ask-comparison" "ask-comparison" salim.id
        "Salim describes the comparison he made on the cloth. ‘The thin end lined up with the opening. The thick end didn't.’ He holds his fingers a short distance apart to show the difference. ‘That doesn't tell us everything about the clip, but it tells me where I went wrong when I pressed.’ Mina says she saw the pale place too."
        "Salim recalled comparing the ends."
        :after #("test")
        :pattern "ask ?thing about the comparison"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {salim.id street.id mina.id street.id}
    :props {tin.id salim.id
            clip salim.id
            card mina.id
            tongue None
            cloth street.id
            board street.id
            sheet None
            wedge None}
    :local {cloth (Entity "feature" "work cloth" #("cloth")
                    "A cloth spread on the paving.")
            board (Entity "feature" "flat board" #("board")
                    "A small flat board resting on the paving.")
            clip (Entity "feature" "wooden clip" #("clip")
                   "A small wooden clip with a narrow opening.")
            tongue (Entity "feature" "loose tongue" #("tongue")
                     "A small wooden tongue with one thin end.")
            card (Entity "feature" "small card" #("card")
                   "Mina drew a blue oval on this card.")
            sheet (Entity "feature" "paper sheet" #("sheet")
                    "A sheet of paper with a crease across it.")
            wedge (Entity "feature" "paper wedge" #("wedge")
                    "A little folded wedge of paper.")}
    :fixtures [tin.id cloth board clip tongue card sheet wedge]
    :open-holders {cloth "on" board "on" sheet "on" clip "in"}
    :aliases {salim.id #("salim") mina.id #("mina") tin.id #("tin")}
    :answers {"where are the pieces" pieces-place
              "where is the tin" tin-place
              "where is the card" card-place
              "what happened to the clip" clip-state
              "what is the plan" plan-state
              "what did mina see" seen-state
              "what is on the sheet" sheet-state}
    :village v))

(setv common
  #("ease the clip with salim"
    "where are the pieces"
    "slide the card with mina"
    "where are the pieces"
    "settle the tin with salim"
    "where are the pieces"
    "notice the thin end with mina"
    "where are the pieces"
    "compare the ends with salim"
    "where are the pieces"
    "weigh the choice with mina"
    "where are the pieces"))

(setv fix-route
  #("choose mending with salim"
    "where are the pieces"
    "brace the board with mina"
    "where are the pieces"
    "fit the tongue with salim"
    "where are the pieces"
    "fasten the card with mina"
    "where are the pieces"
    "finish the mending with salim"))

(setv keep-route
  #("choose the evidence with salim"
    "where are the pieces"
    "open the sheet with mina"
    "where are the pieces"
    "separate the pieces with salim"
    "where are the pieces"
    "mark the sheet with mina"
    "where are the pieces"
    "finish the evidence with mina"))

(setv walkthroughs
  {"clip-end" (+ common fix-route)
   "evidence-end" (+ common keep-route)})

(setv optional-walkthroughs
  {"evidence-end"
    (+ common
       #("ask mina about her drawing"
         "ask salim about his thumb"
         "ask salim about the blue tin"
         "ask mina about the garden"
         "ask salim about the comparison"
         "what did mina see"
         "what happened to the clip")
       keep-route)})
