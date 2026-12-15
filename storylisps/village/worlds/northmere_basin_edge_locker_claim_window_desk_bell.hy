"An outside signal for a neighbor with both hands full."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bell (v.fact "basin-edge-locker-claim-window-desk-bell")
      locker (v.fact "basin-edge-locker")
      window (v.fact "basin-edge-locker-claim-window")
      road (v.fact "mirror-turn")
      kim (v.fact "kim-ross")
      gita (v.fact "gita-sen"))

(assert (and (= (bell.one "owner") locker.id)
             (= (bell.one "kept-at") window.id)))
(assert (and (bell.allowed? "shift" kim.id)
             (bell.allowed? "lend" kim.id)))
(assert (= (bell.attribute "base") "brass"))
(assert (and (= (road.attribute "access") "open")
             (= (get locker.fields "access") "staff")
             (= (get window.fields "access") "staff")))
(assert (and (= (get kim.fields "pronouns") "they")
             (= (get gita.fields "pronouns") "she")
             (in gita.id (kim.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("basin-edge-locker-claim-window-desk-bell"
                     "basin-edge-locker" "basin-edge-locker-claim-window"
                     "mirror-turn" "kim-ross" "gita-sen")
      card "wind-signal-ready-card"
      table "wind-signal-low-table"
      pad "wind-signal-soft-pad"
      crate "wind-signal-wooden-crate"
      stand "wind-signal-card-stand"
      box "wind-signal-card-box")

(defn bell-place [w] (at-item w bell.id))
(defn card-place [w] (at-item w card))

(defn card-history [w]
  (if (in "catch-card" w.story)
    "The visitor caught Gita's card after it fell. It is no longer on the paving."
    "Gita's card fell onto the paving and has not yet been caught."))

(defn first-test [w]
  (if (in "soft-test" w.story)
    "The first ring was soft on the pad. Kim heard it from close by, but not from their place farther along the street."
    "The bell has not yet been tested on the pad."))

(defn signal-state [w]
  (cond
    (in "sound-test" w.story)
      "Gita tested a ring with her elbow. The bell is on the wooden crate."
    (in "sound-move" w.story)
      "The bell is on the wooden crate, but Gita has not tested her elbow signal."
    (in "sound-choice" w.story)
      "Gita chose a sound signal. The bell is still on the soft pad."
    (in "visual-weight" w.story)
      "The bell holds the ready card on the stand, facing Kim's working place."
    (in "visual-card" w.story)
      "The ready card is on the stand, but the bell has not been placed on it."
    (in "visual-choice" w.story)
      "Gita chose a visible signal. The card is still on the table."
    True "Gita has not chosen a signal."))

(defn loan-state [w]
  (if (in "bring-bell" w.story)
    "Kim brought the bell outside and lent it for the signal. They agreed to a ring or to using it as a weight."
    (if (in "ask-bell" w.story)
      "Kim offered to bring the bell outside and lend it for a signal; they have not brought it yet."
      "Kim has not yet offered the bell.")))

(setv story-type
  (connected-story
    "The Bell Against the Wind" road.id
    "A card slides across Mirror Turn. Gita catches her box against her coat, but both hands are full and the card is already near the curb. A few steps away, Kim is measuring a board. Gita wants to tell them when she is ready without having to set her open box down."
    "Catch the card and help Gita make a signal Kim can notice."
    {"sound-end" #("elbow-bell" "Kim hears Gita's signal from the working place.")
     "visual-end" #("weighted-card" "Kim sees Gita's signal from the working place.")}
    #(
      (Beat "ask-gita" "hear-gita" gita.id
        "Gita holds the open box close as another card lifts at its edge. ‘That one says READY,’ she says. ‘Kim is helping me sort these, but I need both hands for the box until I can set it down. I don't want to shout across the street every time I'm ready.’ She looks toward the card by the curb."
        "Gita needs a way to get Kim's attention."
        :pattern "ask ?thing what fell")

      (Beat "catch-card" "catch-card" card
        "You catch the card before it reaches the curb and lay it on the low table beside Gita. The word READY is written in broad dark letters. She lets out a breath and keeps the box level. ‘Thank you. I thought the table would stop the wind, but the card wasn't on it yet.’"
        "The visitor moved the card from the paving to the table."
        :after #("ask-gita") :reveal #(#(card table))
        :pattern "catch ?thing before it blows")

      (Beat "ask-bell" "discuss-bell" kim.id
        "Kim looks up from the board. ‘There's a small desk bell on the Claim Window shelf,’ they say. ‘I can bring it out and lend it for this. It rings, and its brass base has enough weight to hold a card.’ Gita smiles. ‘Either way, I'd rather Kim came when I was ready, not when they guessed.’"
        "Kim offered the bell for a signal."
        :after #("catch-card")
        :pattern "ask ?thing about a signal")

      (Beat "bring-bell" "bring-bell" kim.id
        "Kim goes inside and returns with the small gray bell, setting it on the soft pad on the table. Its brass base makes a dull sound against the cloth. ‘Try it here first,’ they say. ‘You may ring it, or use it to hold the card. I'll go back to my board and listen.’"
        "Kim brought the bell outside and lent it for the signal."
        :after #("ask-bell") :reveal #(#(bell.id pad))
        :pattern "ask ?thing to bring the bell")

      (Beat "soft-test" "test-soft-bell" bell.id
        "You press the bell. Close to the table, the ring is clear but short. Kim walks a few steps back to the board; when you press it again, they keep measuring. Gita calls their name. ‘I heard the first one,’ Kim says, returning, ‘but not that one. The soft pad may be taking the sound.’"
        "The first bell test was too soft at Kim's working place."
        :after #("bring-bell")
        :pattern "test ?thing on the pad")

      (Beat "discuss" "compare-signals" gita.id
        "Gita studies the crate and the little card stand. ‘We could try the bell on wood. I can touch it with my elbow while I hold the box. Or the card could face Kim, with the bell holding it against the stand.’ Kim looks at their board. ‘I'll listen for one, or look up for the other.’"
        "Gita compared a sound signal with a visible card."
        :after #("soft-test")
        :pattern "compare the signals with ?thing")

      (Beat "sound-choice" "choose-sound" gita.id
        "‘Let's try the sound,’ Gita says. ‘If Kim is looking down, a card won't help until they look up.’ She turns her elbow toward the crate to show how she might reach it. The bell remains on the pad. Kim puts their ruler against the board again and waits for you to move the bell."
        "Gita chose the sound signal; the bell has not moved."
        :after #("discuss") :group "signal-choice"
        :pattern "choose the sound with ?thing")

      (Beat "sound-move" "move-bell-to-crate" bell.id
        "You lift the bell from the soft pad and set it on the wooden crate. Its base meets the wood with a small clack. The crate is beside Gita at elbow height, and the ready card remains on the table. Kim takes a few steps back to the board, leaving Gita room to try."
        "The visitor moved the bell from the pad to the crate."
        :after #("sound-choice") :reveal #(#(bell.id crate))
        :pattern "set ?thing on the crate")

      (Beat "sound-test" "test-elbow-signal" gita.id
        "Gita holds the box steady against her coat and gently presses the bell with her elbow. This time the ring carries along the paving. Kim turns at once, with a pencil still in their hand. ‘That one reached me,’ they say. Gita grins. ‘And the cards stayed in the box. I didn't think my elbow would be much use today.’"
        "Gita tested the bell on wood; Kim heard it."
        :after #("sound-move")
        :pattern "try the elbow signal with ?thing")

      (Beat "sound-end" "finish-sound" kim.id
        "Kim sets the pencil beside the board and comes to Gita. She tips the box toward them, keeping a hand at each side. ‘Now I'm ready,’ she says. The bell stays on the crate for another signal. Kim takes a card from the box and reads its first line, while Gita keeps the rest from sliding."
        "Kim came at the bell and began helping Gita."
        :after #("sound-test")
        :pattern "begin sorting after the ring with ?thing")

      (Beat "visual-choice" "choose-visual" gita.id
        "Gita glances at the board where Kim is working. ‘Let's make something they can see. I don't want to keep ringing while they measure.’ Kim agrees to look up toward her between marks. The card is still on the table and the bell is still on the pad; choosing a sign has not put either one on the stand."
        "Gita chose a visible signal; the objects have not moved."
        :after #("discuss") :group "signal-choice"
        :pattern "choose the sign with ?thing")

      (Beat "visual-card" "place-ready-card" card
        "You lift the ready card from the table and set it on the tilted stand, facing Kim's board. The letters are easy to read from there, but a breeze lifts one corner. Gita watches without loosening her hold on the box. ‘It needs a little weight,’ she says. Kim leaves their ruler on the board and looks over."
        "The visitor placed the card on the stand."
        :after #("visual-choice") :reveal #(#(card stand))
        :pattern "face ?thing toward the board")

      (Beat "visual-weight" "weight-ready-card" bell.id
        "You move the bell from the pad and set its brass base on the lower edge of the card. READY remains visible above it. The corner lifts and settles in the breeze, but the card stays on the stand. ‘That's a new job for a bell,’ Kim says. Gita laughs. ‘A quiet one, too.’"
        "The visitor used the bell to hold the card on the stand."
        :after #("visual-card") :reveal #(#(bell.id card))
        :pattern "weight the card with ?thing")

      (Beat "visual-end" "finish-visual" kim.id
        "Kim returns to the board, makes one mark, and looks up. The word on the stand is clear. They put down the pencil and come to Gita, who tips the box toward them without setting it on the paving. The bell remains on the card. Kim takes the first card from the box and begins to read."
        "Kim saw the card and began helping Gita."
        :after #("visual-weight")
        :pattern "begin sorting after the sign with ?thing")

      (Beat "witness" "hear-card-story" gita.id
        "‘I saw the card slide out when I turned the box,’ Gita says. ‘I thought I could catch it against my coat, but that only tipped the box farther. That's why I held still and asked you to catch it.’ She smiles at the open box. ‘The rest stayed where they were, anyway.’"
        "Gita described how the card fell."
        :after #("catch-card")
        :pattern "ask ?thing how the card fell")

      (Beat "bell-detail" "hear-bell-detail" kim.id
        "Kim describes the bell they brought from the shelf. ‘It's light enough to lift in one hand, but the base is brass. The sound changes when the base rests on something soft.’ They tap their pencil against their palm. ‘I expected the first ring to carry farther. Now I know what we heard from each place.’"
        "Kim described the bell and the first test."
        :after #("soft-test")
        :pattern "ask ?thing about the bell base")

      (Beat "preference" "hear-gita-preference" gita.id
        "‘I like having a choice,’ Gita says. ‘A sound can reach Kim while they're looking down. A card gives them something to see when they look up. I need to keep these cards together, so I can't wave the box about to get attention.’ She shifts her grip, then settles the box against her coat again."
        "Gita explained why both signals could help."
        :after #("discuss")
        :pattern "ask ?thing about the two signals")

      (Beat "angle-check" "check-card-angle" gita.id
        "You stand beside Kim's board and look back at the stand. Gita asks you to read the word without moving closer. ‘Ready,’ you say. She nods toward the bell at the card's lower edge. ‘The letters are clear above it. I was afraid the bell would cover them.’ Kim checks the view too, then returns to the board."
        "The visitor checked that the weighted word is visible."
        :after #("visual-weight")
        :pattern "check the sign angle with ?thing")
    )
    :rooms [road.id locker.id window.id]
    :closed [locker.id window.id]
    :cast {kim.id road.id gita.id road.id}
    :props {bell.id window.id
            card road.id table road.id pad table
            crate road.id stand road.id box gita.id}
    :local {card (Entity "feature" "the ready card" #("card" "ready card")
                         "A card with READY in broad dark letters.")
            table (Entity "feature" "the low table" #("table")
                          "A low table beside the street.")
            pad (Entity "feature" "the soft pad" #("pad")
                        "A soft cloth pad on the table.")
            crate (Entity "feature" "the wooden crate" #("crate")
                          "A wooden crate beside Gita, at elbow height.")
            stand (Entity "feature" "the card stand" #("stand")
                          "A little tilted stand facing the working place.")
            box (Entity "feature" "Gita's card box" #("box" "card box")
                        "An open box of cards.")}
    :fixtures [bell.id card table pad crate stand box]
    :open-holders {table "on" pad "on" crate "on" stand "on" card "on"}
    :aliases {kim.id #("kim") gita.id #("gita") bell.id #("bell" "desk bell")}
    :answers {"where is the bell" bell-place
              "where is the ready card" card-place
              "what happened to the card" card-history
              "what did the first test show" first-test
              "what is gitas signal" signal-state
              "what did kim agree" loan-state}
    :village v))

(setv common
  #("ask gita what fell"
    "where is the ready card"
    "what happened to the card"
    "what did kim agree"
    "catch card before it blows"
    "where is the ready card"
    "what happened to the card"
    "ask kim about a signal"
    "what did kim agree"
    "ask kim to bring the bell"
    "where is the bell"
    "what did kim agree"
    "test bell on the pad"
    "what did the first test show"
    "compare the signals with gita"
    "what is gitas signal"))

(setv sound-route
  #("choose the sound with gita"
    "what is gitas signal"
    "where is the bell"
    "set bell on the crate"
    "where is the bell"
    "what is gitas signal"
    "try the elbow signal with gita"
    "what is gitas signal"
    "what did the first test show"
    "begin sorting after the ring with kim"))

(setv visual-route
  #("choose the sign with gita"
    "what is gitas signal"
    "where is the ready card"
    "face card toward the board"
    "where is the ready card"
    "what is gitas signal"
    "weight the card with bell"
    "where is the bell"
    "what is gitas signal"
    "what did the first test show"
    "begin sorting after the sign with kim"))

(setv walkthroughs
  {"sound-end" (+ common sound-route)
   "visual-end" (+ common visual-route)})

(setv optional-walkthroughs
  {"sound-end"
    (+ common
       #("ask gita how the card fell"
         "ask kim about the bell base"
         "ask gita about the two signals")
       sound-route)
   "visual-end"
    (+ common
       #("ask gita how the card fell"
         "ask kim about the bell base"
         "ask gita about the two signals"
         "choose the sign with gita"
         "face card toward the board"
         "weight the card with bell"
         "check the sign angle with gita"
         "where is the bell"
         "where is the ready card"
         "what is gitas signal"
         "begin sorting after the sign with kim"))})
