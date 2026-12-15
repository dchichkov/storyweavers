"Two Little Things on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "primrose-potting-house-sand-tray-sorting-scoop")
      house (v.fact "primrose-potting-house")
      sand (v.fact "primrose-potting-house-sand-tray")
      street (v.fact "low-meadow")
      road (v.fact "violet-row")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      board "little-sort-board"
      seed "little-sort-seed"
      stone "little-sort-stone"
      blue "little-sort-blue-tray"
      brown "little-sort-brown-tray"
      packet "little-sort-packet")

(assert (and (= (scoop.one "owner") house.id)
             (= (scoop.one "kept-at") sand.id)))
(assert (and (scoop.allowed? "lend" abel.id)
             (scoop.allowed? "shift" abel.id)
             (= (scoop.attribute "base") "wood")))
(assert (and (= (get house.fields "access") "staff")
             (= (get sand.fields "access") "staff")
             (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")
             (< (get tari.fields "age") (get abel.fields "age"))
             (< (get tari.fields "age") (get blythe.fields "age"))))

(setv entry-room street.id
      anchor-facts #("primrose-potting-house-sand-tray-sorting-scoop"
                     "primrose-potting-house"
                     "primrose-potting-house-sand-tray"
                     "low-meadow"
                     "abel-nunn"
                     "tari-day"
                     "blythe-pope"))

(defn seed-place [w] (at-item w seed))
(defn stone-place [w] (at-item w stone))
(defn scoop-place [w] (at-item w scoop.id))

(defn reading-state [w]
  (cond
    (.get w.story "compare-readings")
    "The pebble and the seed both fit Blythe's first words. She meant the seed; Tari's reading made that clear."
    (.get w.story "other-reading")
    "Tari has shown the other reading. Both little things have now been tried in the blue tray."
    (.get w.story "first-reading")
    "Blythe's first reading put the pebble in the blue tray. Tari has not yet shown the other reading."
    (.get w.story "instruction")
    "Blythe has said to put the little one in the blue tray. There is more than one little thing."
    True
    "Blythe has not yet given her instruction."))

(defn choice-state [w]
  (+ (cond
       (.get w.story "choose-tray")
       "Blythe chose the blue tray for the seed and the brown tray for the pebble. "
       (.get w.story "choose-packet")
       "Tari and Blythe chose the packet for the seed and the blue tray for the pebble. "
       True
       "No place has yet been chosen for keeping the seed. ")
     (at-item w seed) " " (at-item w stone)))

(defn correction-state [w]
  (cond
    (.get w.story "other-reading")
    "Tari showed that the seed could be the little one too. Blythe could compare that with the pebble she had moved."
    (.get w.story "correction")
    "Tari has pointed out another possible reading, but has not yet shown it."
    (.get w.story "first-reading")
    "Blythe has tried the pebble. Tari has not yet offered his correction."
    True
    "Tari has not yet corrected Blythe."))

(setv story-type
  (connected-story
    "Blythe's Two Little Things"
    street.id
    "A paper bag breaks open with a soft snap on Low Meadow. A pale seed and a gray pebble roll onto Blythe's little board, and a breath of air starts the board rocking. Blythe catches one end. Tari reaches for the other; Abel is already looking for a way to separate the two things without losing the seed."
    "Keep the board steady, test Blythe's words, and help the three neighbors settle the seed and pebble."
    {"tray-end" #("seed-in-tray" "The seed rests in the blue tray, with the pebble in the brown one.")
     "packet-end" #("seed-in-packet" "The seed rests in the paper packet, with the pebble in the blue tray.")}
    #(
      (Beat "steady-board" "steady-board" blythe.id
        "You hold the edge of the board while Blythe gets her hand underneath it. The rocking stops with the seed close to the lip. ‘That bag chose a fine time to split,’ she says, with a quick laugh. Tari sets two small trays beside the board. Abel watches the pale seed rather than reaching across everyone at once."
        "You and Blythe steadied the board."
        :pattern "steady the board with ?thing")

      (Beat "instruction" "hear-instruction" blythe.id
        "Blythe peers over her glasses at the two small things. ‘Put the little one in the blue tray,’ she says. Her finger stops between the pale seed and the gray pebble. Abel looks from her finger to the tray. Tari opens his mouth, then waits to see which thing she will choose. Neither thing has moved yet."
        "Blythe gave an instruction with two possible readings."
        :after #("steady-board")
        :pattern "hear the instruction from ?thing")

      (Beat "first-reading" "show-first-reading" blythe.id
        "You ask Blythe to show you what her words might mean. She nudges the pebble into the blue tray with one finger. It lands with a small click. ‘There. That one is little,’ she says. Tari leans closer, looking not at the pebble but at the seed still on the board. Abel gives the tray a confused look."
        "Blythe demonstrated the pebble reading."
        :after #("instruction")
        :reveal #(#(stone blue))
        :pattern "show the first reading with ?thing")

      (Beat "correction" "question-first-reading" tari.id
        "‘But the seed is little too,’ Tari says. His voice is bright, not sharp. ‘Blythe, did you mean to save the pebble for planting?’ She looks at him, then at the blue tray. ‘No! I meant the seed. I moved the wrong thing myself.’ Abel smiles, but keeps his hands still while Tari points out the difference."
        "Tari noticed that Blythe moved the wrong little thing."
        :after #("first-reading")
        :pattern "question the first reading with ?thing")

      (Beat "other-reading" "show-other-reading" tari.id
        "At your invitation, Tari tips the pebble back onto the board and slides the seed into the blue tray. The seed makes almost no sound. ‘That's the other way to hear it,’ he says. Blythe bends close enough to see the pale shape against the blue. ‘Yes, that's what I wanted. I didn't say which little thing, did I?’"
        "Tari demonstrated the seed reading."
        :after #("correction")
        :reveal #(#(stone board) #(seed blue))
        :pattern "show the other reading with ?thing")

      (Beat "compare-readings" "compare-readings" abel.id
        "Abel speaks quietly. ‘Both things answered to little. One was a pebble; the other was the seed Blythe wanted to keep.’ He points to the seed in the blue tray. Blythe tries again: ‘Put the seed in the blue tray.’ Tari nods. The new words name both the thing and the place, so nobody has to guess from her finger."
        "Blythe made the instruction clearer."
        :after #("other-reading")
        :pattern "compare the readings with ?thing")

      (Beat "reset-board" "reset-board" blythe.id
        "Blythe wants to try the clear words with a scoop rather than her finger. You hold the board while she tips the seed back beside the pebble. ‘I can see them both from here,’ she says. The blue tray is empty again. Tari folds the torn bag away from the board, leaving the two little things where everyone can see them."
        "Blythe returned the seed to the board for a fresh try."
        :after #("compare-readings")
        :reveal #(#(seed board))
        :pattern "reset the board with ?thing")

      (Beat "ask-scoop" "ask-about-scoop" abel.id
        "Abel says there is a small sorting scoop kept at the Sand Tray in the potting house. ‘It's wood, with a round edge. I can bring it out and lend it to you,’ he says. Blythe likes the thought of keeping her fingers clear of the tiny seed. Tari asks for a moment to open a paper packet as another possible place for it."
        "Abel offered to bring and lend the sorting scoop."
        :after #("reset-board")
        :pattern "ask ?thing about the scoop")

      (Beat "fetch-scoop" "fetch-scoop" abel.id
        "Abel goes into the potting house and returns to Low Meadow with the sorting scoop in his hand. Its pale wood has a gray trim, and the oval bowl is small beside his palm. He holds it up for Blythe and Tari to see. ‘It's ready to use,’ he says. You stay beside the board, watching the seed and pebble."
        "Abel brought the actual sorting scoop outside."
        :after #("ask-scoop")
        :reveal #(#(scoop.id abel.id))
        :pattern "fetch the scoop with ?thing")

      (Beat "borrow-scoop" "borrow-scoop" abel.id
        "Abel turns the firm grip toward you and lends you the scoop. It is light in your hand. ‘Use the edge to get under the seed,’ he suggests, ‘then let the bowl carry it.’ Blythe holds the board steady this time. Tari keeps the packet open beside the trays, but nobody has decided where the seed will stay."
        "Abel lent you the sorting scoop."
        :after #("fetch-scoop")
        :reveal #(#(scoop.id "pack"))
        :pattern "borrow the scoop from ?thing")

      (Beat "choose-tray" "choose-tray" blythe.id
        "Blythe points to the blue tray. ‘I'd like the seed there, where I can see it. The brown tray can take the pebble.’ Tari agrees that the open tray will make the seed easy to find, though it will remain in the air. You keep the scoop ready. The seed and pebble are still together on the board."
        "Blythe chose the blue tray for the seed."
        :after #("borrow-scoop")
        :group "seed-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "choose-packet" "choose-packet" tari.id
        "Tari holds the paper packet open. ‘The seed could sit in here instead, with paper around it. We can leave the mouth open so Blythe can still see it.’ Blythe likes that idea too. The blue tray can hold the pebble. You keep the scoop ready; choosing the packet has not moved either little thing from the board."
        "Tari and Blythe chose the packet for the seed."
        :after #("borrow-scoop")
        :group "seed-place-choice"
        :pattern "choose the packet with ?thing")

      (Beat "sift-seed" "sift-seed" abel.id
        "You ease the round edge of the scoop under the pale seed. It rolls into the wooden bowl without carrying the gray pebble along. Abel steadies the blue tray while you tip the seed into it. ‘Seed in the blue tray,’ Blythe says, pleased to hear the exact words. The pebble remains alone on the board."
        "You moved the seed into the blue tray with the scoop."
        :after #("choose-tray")
        :carry #(scoop.id)
        :reveal #(#(seed blue))
        :pattern "sift the seed with ?thing")

      (Beat "place-stone" "place-stone" blythe.id
        "Blythe picks up the pebble between finger and thumb and sets it in the brown tray. It clicks again, this time away from the seed. ‘I know which one I want to plant now,’ she says. Tari turns the brown tray so its open side faces her. The board is clear, and the seed is visible in the blue tray."
        "Blythe moved the pebble into the brown tray."
        :after #("sift-seed")
        :reveal #(#(stone brown))
        :pattern "place the stone with ?thing")

      (Beat "return-tray-scoop" "return-tray-scoop" abel.id
        "You offer Abel the scoop by its grip. He takes it and checks the wooden bowl for the seed, although he can see the seed in the blue tray. There is nothing caught on the round edge. ‘A good little tool,’ he says. He keeps it in his hand for now, while Blythe looks over her two trays."
        "You returned the scoop to Abel."
        :after #("place-stone")
        :carry #(scoop.id)
        :reveal #(#(scoop.id abel.id))
        :pattern "return the scoop to ?thing")

      (Beat "tray-end" "finish-tray" blythe.id
        "Blythe brings her face close to the blue tray and smiles. ‘There you are, seed.’ She leaves it in sight and draws the brown tray with its pebble a little farther away. Tari laughs at the careful gap. ‘Now even I can't mix them up.’ Abel holds the scoop while the three of you make room around the board."
        "Blythe left the seed visible in the blue tray."
        :after #("return-tray-scoop")
        :pattern "finish the tray with ?thing")

      (Beat "pack-seed" "pack-seed" tari.id
        "You slide the scoop under the seed and lift it clear of the pebble. Tari holds the paper packet open while you tip the pale seed inside. It settles against the bottom fold. ‘I can still see it,’ Blythe says, looking into the open mouth. The pebble has not moved; it remains on the board by itself."
        "You moved the seed into the paper packet with the scoop."
        :after #("choose-packet")
        :carry #(scoop.id)
        :reveal #(#(seed packet))
        :pattern "pack the seed with ?thing")

      (Beat "park-stone" "park-stone" abel.id
        "Abel slides the blue tray up to the board. You use the scoop to guide the pebble across the edge and into the tray, where it lands with a neat click. ‘That leaves the board clear,’ Abel says. Tari keeps the packet upright. Blythe looks into it again and finds the seed against the paper at the bottom."
        "You moved the pebble into the blue tray."
        :after #("pack-seed")
        :carry #(scoop.id)
        :reveal #(#(stone blue))
        :pattern "park the stone with ?thing")

      (Beat "return-packet-scoop" "return-packet-scoop" tari.id
        "Tari makes room for you to pass the scoop back to Abel. Abel takes the grip and looks into the bowl. The seed is not there; it is in the packet, where Blythe has just seen it. ‘Thank you,’ Abel says. He holds the scoop at his side. Tari keeps one hand on the packet so it stays upright."
        "You returned the scoop to Abel after using the packet."
        :after #("park-stone")
        :carry #(scoop.id)
        :reveal #(#(scoop.id abel.id))
        :pattern "hand the scoop back with ?thing")

      (Beat "packet-end" "finish-packet" tari.id
        "Tari folds the torn bag flat and leaves the seed packet open beside it. Blythe peers in once more. ‘The seed, in the packet,’ she says, and Tari gives her a small bow. The pebble stays in the blue tray. Abel waits with the scoop in his hand while Blythe decides where she will take the packet next."
        "Blythe left the seed in the open paper packet."
        :after #("return-packet-scoop")
        :pattern "finish the packet with ?thing")

      (Beat "tari-detail" "ask-correction-detail" tari.id
        "Tari grins when you ask about his correction. ‘Blythe was so sure that I nearly kept quiet. Then she moved the pebble, and I thought of her trying to plant it.’ He glances at Blythe. ‘She listened when I spoke. The seed was little too, and I wanted her to have a chance to say which one she meant.’"
        "Tari explained why he spoke up."
        :after #("correction")
        :pattern "ask ?thing about the correction")

      (Beat "wood-detail" "ask-wood-detail" abel.id
        "Abel describes the scoop he brought out: a small oval bowl, a round edge, and a firm grip. The wood is light, he says, so a small movement of the hand matters. ‘I use my eyes first. A scoop can't tell a seed from a pebble for me.’ He smiles at Blythe's clear new words."
        "Abel described the wooden scoop."
        :after #("fetch-scoop")
        :pattern "ask ?thing about the wood")
      )
    :rooms [street.id road.id house.id sand.id]
    :closed [house.id sand.id]
    :cast {abel.id street.id tari.id street.id blythe.id street.id}
    :props {scoop.id sand.id
            board street.id
            seed board
            stone board
            blue street.id
            brown street.id
            packet street.id}
    :local {board (Entity "feature" "the little board" #("board")
                          "A small board with a shallow lip.")
            seed (Entity "feature" "the pale seed" #("seed")
                         "A pale seed, small enough to roll on the board.")
            stone (Entity "feature" "the gray pebble" #("pebble" "stone")
                          "A little gray pebble with a rounded side.")
            blue (Entity "feature" "the blue tray" #("blue tray")
                         "A small blue tray, open at the top.")
            brown (Entity "feature" "the brown tray" #("brown tray")
                          "A small brown tray, open at the top.")
            packet (Entity "feature" "the paper packet" #("packet")
                           "A small paper packet with an open mouth.")}
    :fixtures [board seed stone blue brown packet]
    :open-holders {board "on" blue "in" brown "in" packet "in"}
    :aliases {abel.id #("abel")
              tari.id #("tari")
              blythe.id #("blythe")
              scoop.id #("scoop" "sorting scoop")}
    :answers {"where is the seed" seed-place
              "where is the stone" stone-place
              "where is the scoop" scoop-place
              "which reading was better" reading-state
              "what was chosen" choice-state
              "what did tari show" correction-state}
    :village v))

(setv questions #("where is the seed" "where is the stone" "where is the scoop")
      common
      (+ #("steady the board with blythe"
           "hear the instruction from blythe")
         questions
         #("show the first reading with blythe")
         questions
         #("question the first reading with tari"
           "show the other reading with tari")
         questions
         #("compare the readings with abel"
           "reset the board with blythe")
         questions
         #("ask abel about the scoop"
           "fetch the scoop with abel")
         questions
         #("borrow the scoop from abel")
         questions)
      tray-route
      (+ #("choose the tray with blythe")
         questions
         #("sift the seed with abel")
         questions
         #("place the stone with blythe")
         questions
         #("return the scoop to abel")
         questions
         #("finish the tray with blythe"))
      packet-route
      (+ #("choose the packet with tari")
         questions
         #("pack the seed with tari")
         questions
         #("park the stone with abel")
         questions
         #("hand the scoop back with tari")
         questions
         #("finish the packet with tari"))
      walkthroughs
      {"tray-end" (+ common tray-route)
       "packet-end" (+ common packet-route)}
      optional-walkthroughs
      {"tray-end"
       (+ common
          #("ask tari about the correction"
            "ask abel about the wood"
            "go to violet row"
            "go to low meadow"
            "which reading was better"
            "what was chosen")
          tray-route)
       "packet-end"
       (+ common
          #("ask abel about the wood"
            "go to violet row"
            "go to low meadow"
            "ask tari about the correction"
            "what did tari show")
          packet-route)})
