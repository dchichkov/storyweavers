"A loose sheet and a red notebook on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "blythe-pope-notebook")
      blythe (v.fact "blythe-pope")
      abel (v.fact "abel-nunn")
      home (v.fact "primrose-31-low-meadow")
      potting-house (v.fact "primrose-potting-house")
      road (v.fact "low-meadow")
      board "blythe-sheet-board"
      sheet "blythe-sheet-list"
      card "blythe-sheet-card")

(assert (and (= (notebook.one "owner") blythe.id)
             (notebook.allowed? "lend" blythe.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (get notebook.fields "state") "ready")))
(assert (and (= (get blythe.fields "pronouns") "she")
             (= (get abel.fields "pronouns") "he")
             (in abel.id (blythe.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (get potting-house.fields "access") "staff")))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("blythe-pope-notebook" "blythe-pope" "abel-nunn"
                     "primrose-31-low-meadow" "primrose-potting-house" "low-meadow"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn card-place [w]
  (+ (at-item w card)
     (if (in "fold-card" w.story)
       " It has a folded foot."
       " It is still flat.")))

(defn sheet-reading [w]
  (cond
    (in "brace-card" w.story)
      "The folded card holds an edge of the sheet; both rows can be read."
    (= (.get w.positions card) sheet)
      "The flat card covers the last row of the sheet."
    True
      "The card is not covering the rows of the sheet."))

(defn notebook-writing [w]
  (cond
    (in "support-copy" w.story)
      "Blythe crossed out the wrong row and copied both rows while you held the notebook."
    (in "trade-sheet" w.story)
      "Blythe crossed out the wrong row and copied both rows while you and Abel took turns with the sheet."
    (in "first-row" w.story)
      "Blythe crossed out the wrong row and copied the first row. The second still needs copying."
    (in "compare-rows" w.story)
      "Abel found a row in the wrong order. Blythe has not yet crossed it out."
    (in "show-line" w.story)
      "Blythe has shown the line she was writing; it has not yet been compared with the sheet."
    True
      "Blythe has not yet shown you the line she was writing."))

(defn chosen-plan [w]
  (cond
    (in "support-choice" w.story)
      "Blythe chose a folded card to hold the sheet. That choice alone did not move it."
    (in "turn-choice" w.story)
      "Blythe chose to have you and Abel take turns holding the sheet. That choice alone did not move it."
    (in "weigh-options" w.story)
      "Blythe has heard both ideas but has not chosen one."
    True
      "Blythe has not yet considered the two ideas together."))

(setv story-type
  (connected-story
    "Blythe and the Folded Foot"
    road.id
    "A sheet slides across the paving on Low Meadow. Blythe Pope catches at it with one hand, but her red notebook closes over the other. ‘Oh, not the list!’ she says. Abel Nunn has set a small board and a card on the pavement beside her. The sheet is still in reach, and a breeze is lifting one corner."
    "Help Blythe copy the two rows, then see where her notebook goes."
    {"turn-end" #("notebook-with-abel" "Abel holds Blythe's notebook, ready to read the copied rows to her.")
     "support-end" #("notebook-with-blythe" "Blythe has her notebook back; the folded card still holds the sheet.")}
    #(
      (Beat "catch-sheet" "catch-sheet" sheet
        "You catch the sheet before the breeze can carry it farther and lay it on Abel's board. Its two rows are written in large, uneven letters: a little list of flowers for Blythe's walk. Blythe lets out a breath. ‘I was trying to copy that into my notebook,’ she says. Abel puts a hand near the board, but leaves the sheet to you."
        "The visitor caught the sheet and laid it on the board."
        :reveal #(#(sheet board))
        :pattern "catch ?thing on the board")

      (Beat "show-line" "show-line" blythe.id
        "Blythe opens her small red notebook and turns it toward you, keeping it in her own hands. Her wire glasses slip down her nose. ‘I got as far as this line,’ she says. ‘I thought I could hold the sheet and write at the same time, but the paper had other ideas.’ The first row in the notebook looks nearly like the one on the sheet."
        "Blythe showed the line she was copying."
        :after #("catch-sheet")
        :pattern "ask ?thing to show the line")

      (Beat "compare-rows" "compare-rows" abel.id
        "Abel bends to compare the two rows. ‘Wait. Rose comes before mint on the sheet.’ Blythe looks again and gives a short laugh. She put them the other way around when the corner lifted. ‘That'll send me looking in the wrong order,’ she says. She wants to cross the line out and copy both rows, but first the sheet needs to stay where it can be read."
        "Abel found the reversed names before Blythe corrected them."
        :after #("show-line")
        :pattern "compare the rows with ?thing")

      (Beat "slide-card" "slide-card" card
        "You slide the flat card from the board onto the sheet. For a moment the paper stops moving, and Abel nods. Then the card settles across the last row. Blythe leans to one side and then the other. ‘That's done half the job,’ she says. ‘I can't see what comes after the rose.’ The card is holding the sheet, but it is hiding words too."
        "The flat card held the sheet while covering its last row."
        :after #("compare-rows")
        :reveal #(#(card sheet))
        :pattern "slide ?thing across the sheet")

      (Beat "spot-cover" "spot-cover" abel.id
        "Abel crouches beside the board. ‘I thought a flat card would be enough,’ he says quietly. He points to the edge where the last row disappears. Blythe asks him to read it anyway; he can only make out the first name. He looks at the card again. ‘I was wrong. We need the weight in a smaller place, or we need another hand.’"
        "Abel discovered that the flat card hid the last row."
        :after #("slide-card")
        :pattern "ask ?thing to find the last row")

      (Beat "lift-card" "lift-card" card
        "You lift the card off the sheet and set it beside the paper on the board. The last row comes into view: rose, mint, then a small drawing of a leaf. The corner of the sheet rises again. Abel catches the edge before it folds over. ‘There it is,’ Blythe says. She keeps the notebook open, ready for the correction but not writing yet."
        "The card is beside the sheet and the last row is visible."
        :after #("spot-cover")
        :reveal #(#(card board))
        :pattern "lift ?thing beside the sheet")

      (Beat "weigh-options" "weigh-options" blythe.id
        "Blythe looks from your hands to Abel's card. ‘We could take turns with the sheet,’ she says. ‘One of you holds it while the other reads to me.’ Abel turns the card over. He thinks a fold could make a narrow foot to hold just the edge instead. Blythe likes both ideas. The sheet and card remain on the board while she waits for your suggestion."
        "Blythe considered taking turns or folding a support."
        :after #("lift-card")
        :pattern "weigh the ideas with ?thing")

      (Beat "turn-choice" "turn-choice" blythe.id
        "‘Let's take turns,’ you suggest. Blythe smiles at Abel. ‘You have a quiet voice, so come close enough for me to hear.’ Abel agrees to read first, then to hold the sheet while you read the rest. Blythe keeps the notebook in her hands. Nobody picks up the sheet yet; she wants you ready before Abel lets its corner go."
        "Blythe chose the taking-turns plan."
        :after #("weigh-options") :group "sheet-plan"
        :pattern "choose turns with ?thing")

      (Beat "steady-sheet" "steady-sheet" sheet
        "You lift the sheet from the board and hold its edges between your hands. The paper gives a little snap in the breeze but stays open. Abel moves close enough to read without reaching across you. Blythe opens the notebook against her palm and finds the line with the names in the wrong order. She waits for Abel's first word."
        "The visitor holds the sheet open."
        :after #("turn-choice")
        :reveal #(#(sheet "pack"))
        :pattern "steady ?thing by hand")

      (Beat "first-row" "first-row" abel.id
        "Abel reads the first row slowly. Blythe crosses out the line with the wrong order and writes the names again, this time as he says them. Her pencil makes a soft sound on the paper. ‘One row,’ she says, lifting its point. ‘I'll leave a little space before the next.’ You still hold the sheet, and Abel has not taken it yet."
        "Blythe corrected the first row as Abel read it."
        :after #("steady-sheet") :carry #(sheet)
        :pattern "read the first row with ?thing")

      (Beat "trade-sheet" "trade-sheet" abel.id
        "You pass the sheet into Abel's hands. He holds it open, and you read the last row to Blythe: rose, mint, and the little leaf. She writes the names and draws a leaf of her own in the space beside them. ‘Mine looks more like a boat,’ she says. Abel tips the sheet toward her, and she laughs at the two drawings."
        "Abel took the sheet while the visitor read the last row."
        :after #("first-row") :carry #(sheet)
        :reveal #(#(sheet abel.id))
        :pattern "trade the sheet with ?thing")

      (Beat "return-sheet" "return-sheet" abel.id
        "Abel lays the sheet back on the board with the card beside it. He keeps a finger on the corner until Blythe says she has finished writing. She lifts her pencil and reads the copied names to herself. The little leaf is still there too, although she turns the notebook so you can see why she called it a boat."
        "Abel returned the sheet to the board."
        :after #("trade-sheet")
        :reveal #(#(sheet board))
        :pattern "settle the sheet with ?thing")

      (Beat "turn-end" "turn-end" blythe.id
        "Blythe closes the notebook partway and offers it to Abel. ‘Will you read it back to me as we walk? I want to hear whether my boat has turned into a leaf.’ Abel accepts her notebook in both hands and holds it ready. The sheet remains on the board, with the flat card beside it. Blythe takes her pencil and comes alongside him."
        "Blythe handed her notebook to Abel for reading."
        :after #("return-sheet")
        :reveal #(#(notebook.id abel.id))
        :pattern "offer the notebook to abel with ?thing")

      (Beat "support-choice" "support-choice" blythe.id
        "‘Let's make the support,’ you suggest. Abel holds up his hands, showing a narrow space between his fingers. ‘A foot this wide might leave the row clear.’ Blythe wants to try it, but she asks you to fold the card before anyone puts it back on the sheet. The card is still flat beside the paper; agreeing on the idea has not moved either one."
        "Blythe chose to try a folded card support."
        :after #("weigh-options") :group "sheet-plan"
        :pattern "choose a support with ?thing")

      (Beat "fold-card" "fold-card" card
        "You fold a short edge of the card under and press the crease against the board. It makes a little foot, with the rest of the card standing above it. Abel tests the fold with a fingertip. ‘That edge is narrow enough to leave room for the words,’ he says. The card is still beside the sheet; the new foot has not been set on it yet."
        "The visitor folded a narrow foot in the card."
        :after #("support-choice")
        :pattern "fold ?thing into a foot")

      (Beat "lend-notebook" "lend-notebook" blythe.id
        "Blythe offers you her notebook. ‘Please hold it open for me while I write. I'll take it back when we're done.’ You accept the small red book, and she keeps her pencil. With the notebook held between you, she can reach its page without having to keep the cover from closing as well. Abel waits by the board with the folded card."
        "Blythe lent the notebook to the visitor to hold."
        :after #("fold-card")
        :reveal #(#(notebook.id "pack"))
        :pattern "ask ?thing to lend the notebook")

      (Beat "brace-card" "brace-card" card
        "You set the folded foot on the edge of the sheet. The raised part leans against the paper without covering the last row. Abel takes his finger away, and the corner stays down. ‘Now I can read it,’ he says. Blythe looks over your arm and sees both rows. She brings her pencil to the notebook, which you are still holding open for her."
        "The folded card holds the sheet without hiding the last row."
        :after #("lend-notebook") :carry #(notebook.id)
        :reveal #(#(card sheet))
        :pattern "brace the sheet with ?thing")

      (Beat "support-copy" "support-copy" blythe.id
        "Abel reads from the sheet while you hold the notebook open. Blythe crosses out her reversed line and copies both rows beneath it. At the end she adds a little leaf, then stops to compare it with the one on the sheet. ‘Mine looks like a boat,’ she says. The folded foot stays at the paper's edge, and Abel can see every name."
        "Blythe corrected and copied both rows with the support in place."
        :after #("brace-card") :carry #(notebook.id)
        :pattern "copy both rows with ?thing")

      (Beat "support-end" "support-end" blythe.id
        "You give the notebook back to Blythe. She takes it, looks once more at her little boat of a leaf, and tucks her pencil between its pages. Abel leaves the folded card holding the sheet on the board. ‘I want to try that fold again sometime,’ he says. Blythe smiles. ‘First let me get my flowers in the right order.’"
        "The visitor returned the notebook to Blythe."
        :after #("support-copy") :carry #(notebook.id)
        :reveal #(#(notebook.id blythe.id))
        :pattern "return the notebook to ?thing")

      (Beat "notebook-talk" "notebook-talk" blythe.id
        "Blythe taps the air with her pencil. ‘The notebook is mine. I brought it out because I wanted a record I could carry on my walk.’ She likes a small book that fits in her hand, though its cover has a way of closing when she wants both hands for something else. ‘You may ask to hold it,’ she adds, ‘and I'll tell you if I'm ready.’"
        "Blythe explained why she brought her notebook."
        :pattern "ask ?thing about the record")

      (Beat "abel-talk" "abel-talk" abel.id
        "Abel turns his hands palm up. ‘At the watchmaker's, a small thing can be hard to see if a hand is in the way,’ he says. ‘I like to leave a clear view before I start.’ He looks at the sheet and smiles. ‘This is much bigger than the things I usually work with. It can still find a way to hide a word.’"
        "Abel described his wish for a clear view."
        :pattern "ask ?thing about small work")

      (Beat "flower-talk" "flower-talk" blythe.id
        "Blythe says the flower list is for a walk she wants to take. ‘I wrote the names large on that sheet so I could read them easily, and now I want them in the notebook as well.’ She draws a small leaf in the air with her pencil. ‘A list can have a picture, can't it? Abel says my leaves have very broad bottoms.’"
        "Blythe explained the flower list and its drawing."
        :pattern "ask ?thing about the flowers")
    )
    :rooms [road.id home.id potting-house.id]
    :closed [home.id potting-house.id]
    :cast {blythe.id road.id abel.id road.id}
    :props {notebook.id blythe.id board road.id sheet road.id card board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board that Abel set on the pavement.")
            sheet (Entity "feature" "the flower sheet" #("sheet")
                    "A sheet with two rows of flower names and a little drawing.")
            card (Entity "feature" "the plain card" #("card")
                   "A piece of plain card from Abel's board.")}
    :details {notebook.id "Blythe's small red notebook has a plain cover and round edges."
              blythe.id "Blythe has white curls, wire glasses and a warm voice."
              abel.id "Abel is tall and speaks quietly."
              road.id "Low Meadow is a paved public street with a hedge along the verge."}
    :aliases {blythe.id #("blythe") abel.id #("abel") notebook.id #("notebook")}
    :fixtures [board sheet card]
    :open-holders {board "on" sheet "on"}
    :answers {"where is blythes notebook" notebook-place
              "where is the sheet" sheet-place
              "where is the card" card-place
              "can the last row be read" sheet-reading
              "what is in the notebook" notebook-writing
              "which plan did blythe choose" chosen-plan}
    :village v))

(setv common
  #("ask blythe about the record"
    "where is the sheet"
    "catch sheet on the board"
    "where is the sheet"
    "ask blythe to show the line"
    "compare the rows with abel"
    "can the last row be read"
    "slide card across the sheet"
    "can the last row be read"
    "ask abel to find the last row"
    "lift card beside the sheet"
    "can the last row be read"
    "weigh the ideas with blythe"))

(setv walkthroughs
  {"turn-end"
   (+ common
      #("choose turns with blythe"
        "where is the sheet"
        "steady sheet by hand"
        "where is the sheet"
        "read the first row with abel"
        "where is the sheet"
        "trade the sheet with abel"
        "where is the sheet"
        "settle the sheet with abel"
        "where is the sheet"
        "where is blythes notebook"
        "offer the notebook to abel with blythe"))
   "support-end"
   (+ common
      #("choose a support with blythe"
        "where is the card"
        "fold card into a foot"
        "where is the card"
        "where is blythes notebook"
        "ask blythe to lend the notebook"
        "where is blythes notebook"
        "can the last row be read"
        "brace the sheet with card"
        "can the last row be read"
        "copy both rows with blythe"
        "where is blythes notebook"
        "return the notebook to blythe"))})

(setv optional-walkthroughs
  {"turn-end"
   (+ common
      #("ask abel about small work"
        "choose turns with blythe"
        "steady sheet by hand"
        "read the first row with abel"
        "trade the sheet with abel"
        "settle the sheet with abel"
        "ask blythe about the flowers"
        "offer the notebook to abel with blythe"))
   "support-end"
   (+ common
      #("ask blythe about the flowers"
        "choose a support with blythe"
        "fold card into a foot"
        "ask blythe to lend the notebook"
        "brace the sheet with card"
        "copy both rows with blythe"
        "ask abel about small work"
        "return the notebook to blythe"))})
