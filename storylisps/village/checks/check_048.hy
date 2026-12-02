"Colors in the Rain. A cool tile travels from the kiln to the florist."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "autumn-afternoon"
      cool-marker (village.fact "pear-tree-kiln-cooling-table-place-marker")
      porch (village.fact "pear-tree-kiln-dust-porch")
      porch-marker (village.fact "pear-tree-kiln-dust-porch-location-marker")
      key (village.fact "pear-tree-kiln-kit-bench-key")
      shop (village.fact "stone-arch-florist")
      bench (village.fact "stone-arch-florist-stem-bench")
      brush (village.fact "stone-arch-florist-stem-bench-bench-brush")
      pails (village.fact "stone-arch-florist-water-pails")
      pails-marker (village.fact "stone-arch-florist-water-pails-location-marker")
      petals (village.fact "stone-arch-florist-petal-tray")
      kiln (village.one key.id "kept-at")
      cooling (village.one cool-marker.id "kept-at")
      spinney (village.one kiln.id "street")
      pear (village.one shop.id "street")
      hamid (village.one kiln.id "stewards")
      tari (village.one kiln.id "workers")
      em (village.one shop.id "stewards")
      nell (village.one shop.id "workers")
      tile "small-cool-tile"
      wrap "rain-sleeve"
      card "rust-color-card"
      match "dry-petal"
      ledge "dry-sample-ledge"
      holder "petal-card-holder")

(assert (in pear.id (spinney.targets "joins")))
(assert (= (porch.one "building") (cooling.one "building") kiln.id))
(assert (= (get porch.fields "access") "public"))
(assert (= (get porch.slots "counter" "cover") "open"))
(assert (= (get cooling.fields "access") "staff"))
(assert (= (get key.fields "use") "adjust"))
(assert (and (key.allowed? "take" hamid.id) (not (key.allowed? "take" tari.id))))
(assert (shop.allowed? "manage" em.id))
(assert (brush.allowed? "shift" em.id))
(for [room [bench pails petals]] (assert (= (room.one "building") shop.id)))
(for [[item room slot] [[cool-marker cooling "shelf"] [porch-marker porch "shelf"]
                        [key kiln "hook"] [brush bench "shelf"] [pails-marker pails "shelf"]]]
  (assert (= (village.initial-placement item.id) #(room.id slot))))

(defn display-answer [world]
  (cond
    (and (= (.get world.positions tile) ledge) (= (.get world.positions match) ledge))
      "Nell has set the cool tile and matching petal together on the dry ledge at the Stem Bench."
    (and (= (.get world.positions card) holder) (= (.get world.positions match) card))
      "The Petal Tray shows a color card with the matching petal tucked into it."
    True "The florist has no finished display yet."))

(defn workshop-answer [world]
  (if (and (= (.get world.positions cool-marker.id) cooling.id)
           (= (.get world.positions key.id) kiln.id))
    "The Cooling Table marker stayed on its shelf and the bench key stayed on the keeper's hook."
    "A kiln tool or marker was moved."))

(defn sample-answer [world]
  (cond
    (= (.get world.positions tile) ledge) "Tari's cool tile is on the dry sample ledge at the Stem Bench."
    (and (= (.get world.positions tile) wrap) (= (.get world.positions wrap) tari.id))
      "Tari has the cool tile back in its rain sleeve."
    True "The cool tile has not settled in a display or gone back to Tari yet."))

(setv ColorsInTheRain
  (connected-story
    "Colors in the Rain" porch.id
    (+ "You're Cora Yu, on the Dust Porch at " (get kiln.fields "address")
       ". Rain is starting to turn the pavement the color of a wet seed. Tari has one cool test tile ready, quiet brown at one edge and rust red where the glaze pooled. "
       "Nell asked whether a flower could match that stripe. From across the room you've heard people say all old red things are the same red. This one changes as you turn it.")
    "Help the florist show the color. Keep the tile away from the water and decide whether the display needs the real sample."
    {"set-tile-and-petal" #("tile-in-the-shop"
                            "A customer bends close enough to see the darker edge and asks Nell whether the flower or the tile came first.")
     "gave-back-dry-tile" #("petal-card-and-return"
                            "Tari puts the sleeve under her arm. The color can stay in the shop even though the tile is home.")}
    #((Beat "borrowed-cool-tile" "ask-for-color-sample" tari.id
        (+ "Tari points past the "
           (porch-marker.attribute "hue" period) " porch marker to the staff door. “The "
           (cool-marker.attribute "hue" period) " marker inside is for the cooling table. Leave those tiles alone. "
           "Hamid has put the bench key back on its hook. This small one has been cold all day.” "
           "She slips the sample into a double-folded sleeve and presses the fold down. "
           "“The counter out here is open to the rain. Keep it wrapped until Nell shows you where the dry end of her bench is.”")
        "Tari lent one cool sample separately from the table still in use."
        :reveal #(#(tile wrap) #(wrap "pack")) :pattern "ask ?thing for the color sample")
      (Beat "kept-clear-of-water" "consult-florist" em.id
        (+ "Em sees the fold in your sleeve as soon as you reach " (get shop.fields "address")
           ". “There's a wet end and a dry end,” they say. “Go past the "
           (pails-marker.attribute "hue" period) " water marker. Nell is working beyond it at the Stem Bench. The Petal Tray is dry as well. "
           "Don't open anything by the pails. I fill them for people who bring their own stems.”")
        "Em explained the wet route and approved using the dry bench and tray."
        :after #("borrowed-cool-tile") :carry #(wrap)
        :pattern "ask ?thing where a sample can stay dry")
      (Beat "saw-the-wet-end" "trace-wet-end" pails-marker.id
        "You stop by the marker and hold the sleeve against your dry side. There is a damp ring under every pail, even the empty one. At the far end of the row the boards look pale again. That is where you turn for the bench."
        "You found the dry approach without opening the sleeve by the Water Pails."
        :after #("kept-clear-of-water") :carry #(wrap)
        :pattern "look for the dry boards by ?thing")
      (Beat "made-a-match" "compare-color-sample" nell.id
        "Nell draws the bench brush across the dry ledge once and returns it to the keeper shelf. Then you loosen the sleeve. She turns the tile until the thin red shows, and finds a dry petal nearly the same shade. “People can have the tile beside it,” she says. “Or we can tuck the petal into a card and send the tile back today. There isn't room to do both without crowding the stems.”"
        "Nell compared one dry petal to Tari's tile and offered a tile display or a color card."
        :after #("saw-the-wet-end") :carry #(wrap)
        :reveal #(#(match "pack")) :pattern "compare the sample with ?thing")
      (Beat "set-tile-and-petal" "set-real-colors" ledge
        "You lift the tile from its sleeve and lay it beside the petal. Nell turns both until the darker edges face the light. “That will do. Leave the sleeve under the tile so I know which one to take home tonight.” The dry ledge still has room at one end for the first stems."
        "The real tile and petal stay together at the Stem Bench."
        :after #("made-a-match") :carry #(wrap match) :group "color-display"
        :reveal #(#(tile ledge) #(match ledge) #(wrap ledge))
        :pattern "set the tile and petal at ?thing")
      (Beat "made-a-petal-card" "choose-color-card" nell.id
        "“Send the tile back while the way is still clear,” you say. Nell folds a card so one corner will hold the petal. On the front you draw the dark edge in pencil. She tucks the petal in and closes the tile sleeve for the walk back."
        "A petal and a pencil shade can show the color without the borrowed tile."
        :after #("made-a-match") :carry #(wrap match) :group "color-display"
        :reveal #(#(card "pack") #(match card))
        :pattern "make a color card with ?thing")
      (Beat "posted-the-card" "clip-the-color-card" holder
        "At the Petal Tray you fold the card upright and clip its foot to the holder. Nobody has to lift the petal to compare their own. From two steps away the pencil edge looks as dark as the tile did under Nell's hand."
        "The color card and its petal are on the dry Petal Tray holder."
        :after #("made-a-petal-card") :carry #(card wrap)
        :reveal #(#(card holder)) :pattern "clip the color card at ?thing")
      (Beat "gave-back-dry-tile" "return-the-color-sample" tari.id
        "Tari meets you by the porch marker. You put the folded sleeve into her hand without setting it on the wet counter. She feels the tile through the cloth and asks what the match was. “A petal with a darker edge,” you say. She thinks a moment. “Next time I might try to get the edge a little wider.”"
        "Tari took back the dry tile while the florist kept the color card."
        :after #("posted-the-card") :carry #(wrap)
        :reveal #(#(wrap tari.id)) :pattern "give the tile sleeve back to ?thing"))
    :rooms [porch.id kiln.id cooling.id spinney.id pear.id shop.id bench.id pails.id petals.id]
    :closed [kiln.id cooling.id]
    :cast {tari.id porch.id em.id shop.id nell.id bench.id}
    :props {cool-marker.id None porch-marker.id None key.id None brush.id None pails-marker.id None
            tile tari.id wrap tari.id ledge bench.id holder petals.id match None card None}
    :local {tile (Entity "item" "Tari's cool test tile" #("tile") "A dark stripe on a plain, cold test tile.")
            wrap (Entity "item" "the folded rain sleeve" #("sleeve") "Two folds protect the sample from the rain.")
            card (Entity "item" "the color card" #("card") "A pencil line runs beside the folded petal pocket.")
            match (Entity "item" "the dry matching petal" #("petal") "Rust red at the center and darker near the edge.")
            ledge (Entity "feature" "the dry sample ledge" #("ledge") "It is far from the pails and has room for two samples.")
            holder (Entity "feature" "the petal card holder" #("holder") "A clip at the dry edge of the sorting tray.")}
    :open-holders {ledge "on" holder "on" card "in"}
    :fixtures [cool-marker.id porch-marker.id key.id brush.id pails-marker.id]
    :aliases {tari.id #("tari") em.id #("em") nell.id #("nell") pails-marker.id #("water marker")}
    :details {porch.id "Rain reaches the porch counter. You can stand beside the public marker."
              spinney.id "The staff door is ahead. The public porch opens to the street."
              pear.id (+ "The florist looks out onto Pear Tree Row from " (get shop.fields "address") ".")
              shop.id "Em stands near the dry entrance. The water pails are farther in."
              pails.id "Damp rings mark the boards, with the keeper's marker above them."
              bench.id "A clean ledge is at the near end. The brush is on its keeper shelf."
              petals.id "The sorting tray has a dry edge where a small card will stand."}
    :answers {"what does the florist display" display-answer
              "where is the cool tile" sample-answer
              "where is the matching petal" (fn [world] (at-item world match))
              "what stayed at the kiln" workshop-answer}
    :village village))

(setv questions
  {"set-tile-and-petal" [["What does the florist display?" "cool tile and matching petal together"]
                         ["Where is the cool tile?" "on the dry sample ledge"]
                         ["Where is the matching petal?" "on the dry sample ledge"]
                         ["What stayed at the kiln?" "bench key stayed on the keeper's hook"]]
   "gave-back-dry-tile" [["What does the florist display?" "Petal Tray shows a color card"]
                         ["Where is the cool tile?" "Tari has the cool tile back"]
                         ["Where is the matching petal?" "in the color card"]
                         ["What stayed at the kiln?" "Cooling Table marker stayed on its shelf"]]})

(when (= __name__ "__main__") (run-story-check ColorsInTheRain questions))
