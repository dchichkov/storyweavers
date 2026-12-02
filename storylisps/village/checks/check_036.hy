"The Folding Screen, a Coppermead story about showing a child's work."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      stock-tag (village.fact "bell-play-shed-chalk-crate-stock-tag")
      peg (village.fact "bell-play-shed-corner-peg")
      peg-marker (village.fact "bell-play-shed-corner-peg-location-marker")
      inventory (village.fact "bell-play-shed-kit-inventory-board")
      hall (village.fact "copper-notice-room")
      screen (village.fact "copper-notice-room-folding-screen")
      screen-marker (village.fact "copper-notice-room-folding-screen-location-marker")
      pinboard (village.fact "copper-notice-room-pinboard")
      pin-marker (village.fact "copper-notice-room-pinboard-location-marker")
      bench (village.fact "copper-notice-room-long-bench")
      shed (village.one inventory.id "owner")
      crate (village.one stock-tag.id "kept-at")
      ren (village.one shed.id "stewards")
      ula (village.one hall.id "stewards")
      safa (village.fact "safa-ames")
      copper (village.one shed.id "street")
      green (village.one hall.id "street")
      slip "shed-setup-slip"
      drawing "two-turn-drawing"
      label "safa-credit-label"
      invitation "screen-invitation"
      panel "low-pinboard-panel")

(assert (= (get hall.fields "address") "50 Bell Green"))
(assert (in green.id (copper.targets "joins")))
(assert (shed.allowed? "manage" ren.id))
(assert (hall.allowed? "manage" ula.id))
(for [[holder item owner slot] [[crate stock-tag shed "shelf"] [peg peg-marker shed "shelf"]
                                [shed inventory shed "hook"] [screen screen-marker hall "shelf"]
                                [pinboard pin-marker hall "shelf"]]]
  (assert (= (village.initial-placement item.id) #(holder.id slot)))
  (assert (= (item.one "owner") owner.id)))
(for [room [crate peg]]
  (assert (= (room.one "building") shed.id))
  (assert (= (get room.fields "access") "staff")))
(for [room [bench screen pinboard]]
  (assert (= (room.one "building") hall.id))
  (assert (= (get room.fields "access") "public")))
(assert (= (get inventory.fields "use") "list"))

(defn board-answer [world]
  (cond
    (= (get world.positions drawing) (get world.positions label) panel)
      "Safa's drawing and her first-name label are on the low panel."
    (= (get world.positions drawing) panel) "Safa's drawing is on the low panel."
    (= (get world.positions label) panel) "Safa's first-name label is on the low panel."
    (= (get world.positions invitation) panel)
      "The low panel has an invitation to ask Safa by the folding screen."
    True "The low panel is empty."))

(defn participation-answer [world]
  (cond
    (= (get world.positions drawing) panel)
      (+ "Safa chose to post the drawing. She is at "
         (world.name (get world.positions safa.id)) " and can join in when she wants.")
    (= (get world.positions drawing) safa.id)
      (+ "Safa kept the drawing. She'll show it herself at "
         (world.name (get world.positions safa.id)) " when someone asks.")
    True "Safa hasn't agreed to a way of sharing the drawing yet."))

(defn shed-answer [world]
  (if (all (gfor [item room] [[inventory shed] [stock-tag crate] [peg-marker peg]]
             (= (get world.positions item.id) room.id)))
    "The inventory board, stock tag, and peg marker are still in the shed. Ren gave you a copy of the setup."
    "A shed fixture has moved."))

(setv FoldingScreen
  (connected-story
    "The Folding Screen" copper.id
    (+ "You are Nila Kaur. Safa Ames has drawn a game for the open afternoon at "
       (get hall.fields "address") ". Two players follow a chalk line and change places at the bend. "
       "Her first drawing had two people crashing in the middle. In the new one, a little square shows where to wait. "
       "Ula promised to make room for it, but Safa says the drawing feels different when she imagines strangers looking at it. "
       "You're outside Bell Play Shed. Ren is putting the play things away. You want to see how he makes a sign people can actually follow.")
    "Help Safa decide how to share her game. Make room for a low display or leave an invitation for her own demonstration."
    {"hung-drawing" #("public-game-drawing"
                      "The first visitor stoops to look, then traces the bend in the air with a finger. Safa sees from the bench and whispers the next move to you.")
     "returned-drawing" #("child-led-demonstration"
                           "A visitor reads the invitation and stops just outside the screen. “Now?” they ask. Safa says, “One second,” and finds the side of the drawing she wants to show.") }
    #((Beat "read-shed-setup" "ask-about-shed" ren.id
        (+ "“How does anyone know where to start?” you ask. Ren holds the staff door at the edge with his shoe. "
           "He points first to the inventory board on its hook and then to the "
           (stock-tag.attribute "hue" period) " stock tag on the Chalk Crate shelf. "
           "“The board tells me what we have. The tag tells me which crate I’m looking at. The children need a sign of their own.” "
           "He points farther in, to the " (peg-marker.attribute "hue" period) " marker at " peg.name
           ". “That one does. It leaves the middle clear.” He sketches the three marks on a slip and passes it to you.")
        "Ren explained the different jobs of the inventory board, crate tag, and peg marker, then drew a copy."
        :reveal #(#(slip "pack")) :pattern "ask ?thing about the setup")
      (Beat "asked-ula" "ask-about-display" ula.id
        (+ "Ula listens while you read Ren's slip. The " (screen-marker.attribute "hue" period)
           " marker is up on its keeper shelf. “That marks the screen corner. The turning space below it is for people,” she says. "
           "“Use the low panel over at the pinboard if Safa wants to show the whole drawing. "
           "Or put up an invitation and let her show it herself in this corner. Either way, this bit of floor stays clear.”")
        "Ula offered a low display or a child-led demonstration and kept the turning space clear."
        :after #("read-shed-setup") :carry #(slip) :pattern "ask ?thing about the display")
      (Beat "heard-safa" "ask-about-game" safa.id
        (+ "Safa unfolds her sheet on her knees at " bench.name ". She points to the little square. "
           "“It's for the second person. I drew it too small the first time, and then I did the whole thing again.” "
           "You ask what she wants people to notice. “The waiting square. If it goes up, you can write Safa. Just Safa.” "
           "She puts the drawing in your hands, then holds one corner for a moment longer. "
           "“If I show it, I want them to ask first. I get stuck if someone starts telling it for me.”")
        "Safa agreed to first-name credit, or to show the original in person if visitors ask first."
        :after #("asked-ula") :reveal #(#(drawing "pack")) :pattern "ask ?thing about the game")
      (Beat "checked-corner" "trace-clear-turn" screen-marker.id
        (+ "You look up at the marker and try a half turn by the edge of the screen. "
           "Your elbows stay clear of the screen and the wall. The empty turn is a little like the square Safa drew. "
           "Ula calls after you, “Good. If we put a table here, a person would have to back out, so we'll leave it just as it is.”")
        "You checked that the screen corner and its path remain clear."
        :after #("heard-safa") :carry #(drawing) :pattern "trace the clear turn by ?thing")
      (Beat "made-label" "write-first-name" ula.id
        (+ "“I think the picture can do the showing,” you tell Ula. “Safa says first name only.” "
           "Ula starts to write a heading, then puts her pencil down. “How would Safa introduce it?” "
           "You remember the square. Together you write ‘Wait here for your turn’, with ‘Safa’ underneath. "
           "Ula gives you the label and leaves the middle of the room clear.")
        "Ula wrote the waiting-square label with Safa's agreed first-name credit."
        :after #("checked-corner") :carry #(drawing) :group "sharing-plan"
        :reveal #(#(label "pack")) :pattern "write a first name label with ?thing")
      (Beat "hung-drawing" "post-drawing" pin-marker.id
        (+ "The " (pin-marker.attribute "hue" period) " marker shows which end of " pinboard.name
           " has a panel low enough for children to read. You clip the drawing and label there. "
           "Safa stays on the bench while you step back. “I can see it from here,” she says. "
           "You can too, without anybody needing to stand in the screen corner.")
        "You posted Safa's drawing and first-name label at the low panel."
        :after #("made-label") :carry #(drawing label)
        :reveal #(#(drawing panel) #(label panel)) :pattern "pin the drawing beside ?thing")
      (Beat "made-invitation" "ask-for-talk" safa.id
        (+ "“Would you rather show the waiting square yourself?” you ask. Safa tries the first line on you. "
           "“Stand here so the other person can get round.” She can say it without looking down anymore. "
           "She writes ‘Ask Safa at the screen’ on a small card. “Only put the card up. "
           "I'll bring the drawing when you're ready for me.”")
        "Safa chose to show the drawing herself and made a card asking visitors to talk to her first."
        :after #("checked-corner") :carry #(drawing) :group "sharing-plan"
        :reveal #(#(invitation "pack")) :pattern "ask ?thing to show the game herself")
      (Beat "posted-invitation" "post-invitation" pin-marker.id
        (+ "At the low panel beside the marker, you clip only Safa's invitation. "
           "The drawing stays in your hand. You can already see where a visitor would stop to ask without blocking the turn.")
        "You posted the invitation without putting the drawing on display."
        :after #("made-invitation") :carry #(drawing invitation)
        :reveal #(#(invitation panel)) :pattern "pin the invitation beside ?thing")
      (Beat "returned-drawing" "give-drawing-back" safa.id
        (+ "“The card's up. Ready?” You hand Safa back both sides of the fold at the bench. "
           "She goes as far as the screen corner, holding it with the square facing her. "
           "“I'll turn it round when they come,” she says. “I want to remember what I meant before I show them.”")
        "You returned the original to Safa, who moved to the screen corner to present it when asked."
        :after #("posted-invitation") :carry #(drawing)
        :reveal #(#(drawing safa.id) #(safa.id screen.id))
        :pattern "give the drawing back to ?thing"))
    :rooms [copper.id green.id shed.id crate.id peg.id hall.id screen.id pinboard.id bench.id]
    :closed [shed.id crate.id peg.id]
    :cast {ren.id copper.id ula.id screen.id safa.id bench.id}
    :props {stock-tag.id None peg-marker.id None inventory.id None screen-marker.id None pin-marker.id None
            panel pinboard.id slip None drawing None label None invitation None}
    :local {panel (Entity "feature" "the low panel" #("panel") "A strip of pinboard visitors can read without stretching.")
            slip (Entity "item" "the setup slip" #("slip") "Ren drew three marks to show stock, crate, and waiting place.")
            drawing (Entity "item" "Safa's game drawing" #("drawing") "Two chalk arrows curve away from a small square.")
            label (Entity "item" "the first-name label" #("label") "Wait here for your turn. Safa.")
            invitation (Entity "item" "Safa's invitation" #("invitation") "Ask Safa at the screen.")}
    :fixtures [stock-tag.id peg-marker.id inventory.id screen-marker.id pin-marker.id]
    :open-holders {panel "on"}
    :aliases {ren.id #("ren") ula.id #("ula") safa.id #("safa")
              screen-marker.id #("screen marker") pin-marker.id #("pinboard marker")}
    :details {copper.id "Ren is at the shed door. Through it you can see rows of shapes that would make a mess if they were all left on the floor."
              green.id (+ "At " (get hall.fields "address") ", someone has propped a sign against the notice-room wall.")
              hall.id "Three places branch off the entry. You can see the edge of the screen from here and hear Safa asking whose turn it is."
              screen.id "The screen makes a corner, open on one side, with room to turn without brushing the cloth."
              pinboard.id "The pinboard has a low panel and a marker above it. One clip can hold a drawing or a card."
              bench.id "The long bench has enough room for Safa's knees and the sheet she is trying to fold."
              screen-marker.id "The marker names the Folding Screen corner and leaves the floor below it clear."
              pin-marker.id "The marker labels the low panel. It's meant for notices a shorter visitor can read."}
    :answers {"what is on the board" board-answer
              "where is the drawing" (fn [world] (at-item world drawing))
              "how will safa share the game" participation-answer
              "did any shed fixtures move" shed-answer}
    :village village))

(setv questions
  {"hung-drawing" [["What is on the board?" "her first-name label are on the low panel"]
                  ["Where is the drawing?" "on the low panel"]
                  ["How will Safa share the game?" "She is at Long Bench"]
                  ["Did any shed fixtures move?" "still in the shed"]]
   "returned-drawing" [["What is on the board?" "an invitation to ask Safa"]
                       ["Where is the drawing?" "Safa Ames has Safa's game drawing"]
                       ["How will Safa share the game?" "at Folding Screen when someone asks"]
                       ["Did any shed fixtures move?" "still in the shed"]]})

(when (= __name__ "__main__") (run-story-check FoldingScreen questions))
