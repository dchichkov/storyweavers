"Bea's Gloves and the Rain Mat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "bea-cruz-gloves")
      bea (v.fact "bea-cruz")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      porch "glove-rain-porch"
      end "glove-rain-dry-end"
      mat "glove-rain-mat"
      ledge "glove-rain-ledge"
      crate "glove-rain-crate"
      seedling "glove-rain-seedling"
      strip "glove-rain-strip")

(assert (and (= (gloves.one "owner") bea.id)
             (gloves.allowed? "shift" bea.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (= (get bea.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")
             (in bea.id (pavel.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))))
(assert (and (= (gloves.one "kept-at") home.id)
             (= (get gloves.fields "slot") "hook")))

(setv entry-room lane.id
      anchor-facts #("bea-cruz-gloves" "bea-cruz" "pavel-cruz"
                     "northmere-21-northmere-lane" "northmere-lane"
                     "mirror-turn"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn crate-place [w]
  (at-item w crate))

(defn seedling-place [w]
  (+ (at-item w seedling)
     (if (= (.get w.positions seedling) crate)
       (+ " " (at-item w crate))
       "")))

(defn rain-story [w]
  (cond
    (.get w.story "move-seedling")
      "The seedling is on the dry ledge. Pavel's earlier move put the crate in the rain."
    (.get w.story "slide-crate")
      "The seedling is on the crate at the dry end of the porch. It spent a little time in the rain."
    (.get w.story "notice-rain")
      "You saw rain reach the seedling after Pavel moved the crate."
    (.get w.story "pavel-shift")
      "Pavel moved the crate out, but nobody has yet pointed out the rain reaching the seedling."
    True
      "The seedling is on the crate under the porch. The rain has just begun."))

(defn shelter-state [w]
  (cond
    (.get w.story "ledge-end")
      "Bea and Pavel are under the porch. The seedling is on the ledge and the empty crate is beside the mat."
    (.get w.story "crate-shelter")
      "Bea and Pavel are under the porch, with the crate at its dry end."
    (.get w.story "slide-crate")
      "The crate is at the dry end, leaving room for Bea and Pavel under the porch."
    (.get w.story "move-seedling")
      "The seedling is on the ledge. The empty crate is still on the mat outside."
    (.get w.story "pavel-shift")
      "The middle of the porch is clear, but the seedling is out in the rain."
    True
      "The crate takes up the middle of the porch; there is not yet room there for both Bea and Pavel."))

(defn chosen-plan [w]
  (cond
    (.get w.story "choose-crate")
      "Bea chose to bring the crate and seedling to the dry end of the porch."
    (.get w.story "choose-ledge")
      "Bea chose to move the seedling to the ledge and leave the crate outside."
    (.get w.story "compare")
      "Bea has heard both plans but has not chosen one."
    True
      "Bea has not yet compared the two dry places."))

(defn pavel-mistake [w]
  (if (.get w.story "pavel-shift")
    "Pavel shifted the crate onto the mat to clear the porch. He did not notice at first that the mat was beyond the roof."
    "Pavel has not yet moved the crate."))

(setv story-type
  (connected-story
    "Bea's Gloves and the Rain Mat"
    lane.id
    "Two blue gloves wave from a crate under the porch at 21 Northmere Lane. Bea is behind them, making them bow to Pavel. He gives them a very proper bow back. Then rain starts, quick and cold. The crate takes up the middle of the porch, and a small seedling on it has a thin stem. Bea and Pavel both need a dry place. The visitor is on Northmere Lane, just outside."
    "Help Bea and Pavel make room under the porch without leaving the seedling in the rain."
    {"crate-end" #("crate-under-porch"
                   "The crate stands at the dry end of the porch with the seedling still on it. Bea and Pavel have room beside it.")
     "ledge-end" #("seedling-on-ledge"
                   "The seedling stands on the dry ledge. The empty crate is outside, and Bea and Pavel have the porch.")}
    #(
      (Beat "joke" "catch-joke" bea.id
        "Bea makes the gloves bow once more. ‘They wanted to meet you before they got wet,’ she says in a low voice. Pavel tries to bow back without a laugh and nearly loses his balance. Bea lifts her small blue wool gloves off the crate and holds them against her coat. ‘I brought them out from their hook. My hands were cold on the way home.’"
        "Bea lifted her gloves off the crate and holds them."
        :reveal #(#(gloves.id bea.id))
        :pattern "catch the joke with ?thing")

      (Beat "pavel-shift" "shift-for-shelter" pavel.id
        "Pavel looks up at the rain. ‘I'll make room,’ he says. He pulls the crate onto the mat beside the porch, with the seedling still on top. The middle of the porch is clear at once. He steps back, pleased, but a drop falls from the roof beyond the mat and lands beside the little pot. He has not noticed it yet."
        "Pavel moved the crate onto the rain mat."
        :after #("joke")
        :reveal #(#(crate mat))
        :pattern "make room with ?thing")

      (Beat "notice-rain" "point-out-rain" pavel.id
        "You point to the drops on the crate. Pavel bends to see, and one lands on the thin stem of the seedling. ‘Oh. I thought the roof came farther out,’ he says. He puts a hand over the plant for a moment, then draws it back so Bea can see. The porch has room now, but the seedling needs a dry place too."
        "The visitor showed Pavel that rain reached the seedling."
        :after #("pavel-shift")
        :pattern "point out the rain to ?thing")

      (Beat "seedling-wish" "hear-seedling-wish" bea.id
        "Bea crouches at the edge of the mat. ‘It's only little. Please don't hold it by the stem,’ she says. She wants the seedling where it can stand without being knocked, and she wants Pavel to get out of the rain. Pavel looks at the pot instead of reaching for it. ‘You tell us where you'd like it,’ he says."
        "Bea wants the seedling supported and Pavel sheltered."
        :after #("notice-rain")
        :pattern "hear what ?thing wants for the seedling")

      (Beat "test-space" "test-porch-space" pavel.id
        "You stand at the porch edge with Pavel and hold your arms close. There is room in the middle for him and Bea, but the crate would take much of it if returned to its old place. At the dry end it could stand lengthwise instead. Pavel follows your finger. ‘That might work. I was looking at the middle, not the end.’"
        "The visitor showed Pavel the dry end of the porch."
        :after #("notice-rain")
        :pattern "test the porch space with ?thing")

      (Beat "compare" "compare-dry-places" bea.id
        "Bea studies the dry end, then the ledge by the porch. ‘The whole crate could go at the end,’ she says. ‘Or the pot could go on the ledge, and the crate could stay out.’ The ledge has a loose cardboard strip across it. Pavel says the pot needs a clear, flat place. Neither of them moves the crate or the plant yet."
        "Bea compared the dry end with the ledge."
        :after #("seedling-wish" "test-space")
        :pattern "compare dry places with ?thing")

      (Beat "clear-ledge" "clear-cardboard" strip
        "You lift the cardboard strip off the ledge and lay it on the porch, away from the space where Bea and Pavel can stand. The ledge underneath is flat and dry. Bea runs a finger along its edge. ‘Now the pot could sit there without tilting,’ she says. The seedling remains on the crate while she thinks about both places."
        "The visitor cleared the cardboard strip from the ledge."
        :after #("compare")
        :reveal #(#(strip porch))
        :pattern "clear the ledge of ?thing")

      (Beat "choose-crate" "choose-dry-end" bea.id
        "Bea looks from the crate to the long dry end of the porch. ‘Let's keep the pot on the crate and bring both in,’ she says. She likes having the pot away from the ledge edge. Pavel agrees to show you the space, and Bea keeps her gloves in her hand. The crate and seedling have not moved yet."
        "Bea chose the dry end for the crate and seedling."
        :after #("clear-ledge")
        :group "shelter-choice"
        :pattern "choose the dry end with ?thing")

      (Beat "slide-crate" "slide-crate" crate
        "You slide the crate from the rain mat to the dry end of the porch, turning it lengthwise as Pavel points. The seedling stays on top; its pot gives a small rattle but does not tip. Bea watches the thin stem until the crate stops. The middle of the porch is open, and the pot is back under the roof."
        "The visitor moved the crate and seedling to the dry end."
        :after #("choose-crate")
        :reveal #(#(crate end))
        :pattern "slide ?thing to the dry end")

      (Beat "crate-shelter" "invite-crate-shelter" pavel.id
        "You invite Pavel and Bea into the clear middle of the porch. Pavel steps in sideways, and Bea comes beside him, keeping her gloves against her coat. Their wet boots leave two dark marks. The crate stays at the end, with the little pot on top. Pavel looks at the open space and gives Bea a small, surprised smile."
        "Bea and Pavel stepped under the porch beside the crate."
        :after #("slide-crate")
        :reveal #(#(bea.id porch) #(pavel.id porch))
        :pattern "invite ?thing under the porch")

      (Beat "crate-end" "finish-dry-end" bea.id
        "Bea holds out one glove toward Pavel. ‘It says the crate can stay,’ she says. Pavel gives the glove another bow, this time without nearly falling. Rain taps the mat outside while the seedling stands at the dry end. Bea draws the glove back and watches a drop run off the roof. There is room for both of them to wait."
        "Bea and Pavel sheltered beside the crate and seedling."
        :after #("crate-shelter")
        :pattern "finish at the dry end with ?thing")

      (Beat "choose-ledge" "choose-ledge" bea.id
        "Bea looks at the clear ledge. ‘Let's give the pot its own place,’ she says. ‘Then the crate can stay outside and we won't have to squeeze past it.’ Pavel nods, though he wants to move the empty crate clear of the mat afterward. Bea's choice has not moved anything; the pot is still on the crate in the rain."
        "Bea chose the ledge for the seedling."
        :after #("clear-ledge")
        :group "shelter-choice"
        :pattern "choose the ledge with ?thing")

      (Beat "move-seedling" "lift-seedling" seedling
        "You take the little pot by its sides, not by the thin stem, and lift it from the crate to the dry ledge. Bea watches the leaves sway and then settle. ‘That's it,’ she says. The pot stands flat, with space between it and the edge. The crate is empty on the rain mat, and the porch middle is clear."
        "The visitor moved the seedling from the crate to the ledge."
        :after #("choose-ledge")
        :reveal #(#(seedling ledge))
        :pattern "lift ?thing to the ledge")

      (Beat "move-empty-crate" "park-empty-crate" crate
        "You slide the empty crate off the mat to the side of the pavement. Pavel steadies its far end until it stops. Now the mat is clear, and the crate is still outside rather than in the way of the porch. Bea peers at the pot on the ledge. It has not moved while the two of you shifted the crate."
        "The visitor moved the empty crate beside the mat."
        :after #("move-seedling")
        :reveal #(#(crate lane.id))
        :pattern "park ?thing beside the mat")

      (Beat "ledge-end" "finish-ledge-shelter" bea.id
        "You ask Bea and Pavel to step under the porch. They come in together, and Pavel leaves a little space beside the ledge. Bea holds a glove up like a small hand. ‘It says thank you for the new place for the plant.’ Pavel gives the glove a bow. Rain taps the empty mat, and the seedling stands on its own dry ledge."
        "Bea and Pavel sheltered while the seedling stayed on the ledge."
        :after #("move-empty-crate")
        :reveal #(#(bea.id porch) #(pavel.id porch))
        :pattern "finish by the ledge with ?thing")

      (Beat "glove-story" "ask-glove-story" bea.id
        "‘They're mine,’ Bea says, pressing the blue pair together. ‘They're wool, and they keep my hands warm. They were on the hook at home before I brought them out.’ She makes a thumb nod. ‘I didn't ask them if they wanted to be funny. That was my idea.’ She keeps the gloves rather than passing them over."
        "Bea described her gloves and kept hold of them."
        :after #("joke")
        :pattern "ask ?thing about the gloves")

      (Beat "weather-story" "ask-weather-story" pavel.id
        "Pavel looks toward the roof. ‘I was so pleased to see the middle clear that I stopped looking up,’ he says. ‘From where I stood, the mat seemed covered.’ He holds out a finger where a drop can reach it, then brings his hand back. ‘You saw the rain at the pot before I did. Thank you for pointing it out.’"
        "Pavel explained why he had mistaken the mat for a dry place."
        :after #("notice-rain")
        :pattern "ask ?thing about his mistake")

      (Beat "drop-story" "trace-drop-story" bea.id
        "Bea points to the roof edge. ‘The drop I saw went past the edge and landed beside the pot,’ she says. ‘Then another touched the stem.’ She traces its way through the air with one finger, without touching the plant. ‘I thought the mat was under the roof too. It's easier to see when a drop actually falls.’"
        "Bea described the drops she saw earlier."
        :after #("notice-rain")
        :pattern "trace the drop with ?thing")

      (Beat "plant-story" "ask-plant-story" pavel.id
        "‘A small pot can tip more easily than a big one,’ Pavel says. ‘I'd hold the pot, not the stem, if Bea wants it moved.’ He cups his hands in the air to show what he means. ‘I work with plants, but this is Bea's decision. I can help with the crate and let her tell us what she wants.’"
        "Pavel showed how he would support the small pot."
        :after #("seedling-wish")
        :pattern "ask ?thing about the small pot")

      (Beat "post-story" "feel-porch-post" bea.id
        "You touch the porch post where Bea points. One side is cool and damp; the side facing the porch is dry. ‘The rain is coming in at an angle,’ she says. Pavel puts his hand beside yours and feels the difference. Bea pulls her hand back into her sleeve. ‘I like the dry side better,’ she adds, with a quick smile."
        "The visitor and Bea felt the damp and dry sides of the post."
        :after #("test-space")
        :pattern "feel the porch post with ?thing")

      (Beat "bow-story" "ask-bow-story" bea.id
        "Bea tries not to laugh as she remembers Pavel's bow. ‘He looked so proper. I thought the gloves would have to bow all afternoon.’ Pavel says he was only being polite to a pair of visitors. Bea opens her eyes wide. ‘They live here,’ she tells him. ‘You're the one who had to meet them.’ Pavel gives a short laugh."
        "Bea and Pavel remembered how the gloves met Pavel."
        :after #("joke")
        :pattern "ask ?thing about the bow")
    )
    :rooms [lane.id turn.id home.id]
    :closed [home.id]
    :cast {bea.id lane.id pavel.id lane.id}
    :props {gloves.id crate
            porch lane.id
            end lane.id
            mat lane.id
            ledge lane.id
            crate porch
            seedling crate
            strip ledge}
    :local {
      porch (Entity "feature" "the porch" #("porch")
               "The porch at the front of the home has a dry middle and a dry end.")
      end (Entity "feature" "the dry end" #("dry end")
             "The long end of the porch is under the roof.")
      mat (Entity "feature" "the rain mat" #("mat" "rain mat")
             "A mat beside the porch lies beyond the edge of the roof.")
      ledge (Entity "feature" "the dry ledge" #("ledge" "dry ledge")
               "A flat ledge beside the porch is under the roof.")
      crate (Entity "feature" "the small crate" #("crate" "small crate")
               "A small wooden crate has a flat top.")
      seedling (Entity "feature" "the seedling" #("seedling" "small pot")
                  "A little seedling stands in a small pot. Its stem is thin.")
      strip (Entity "feature" "the cardboard strip" #("strip" "cardboard strip")
              "A loose strip of cardboard is light enough to lift.")
    }
    :fixtures [gloves.id porch end mat ledge crate seedling strip]
    :open-holders {porch "on" end "on" mat "on" ledge "on" crate "on"}
    :aliases {bea.id #("bea")
              pavel.id #("pavel")
              gloves.id #("gloves" "bea gloves")
              lane.id #("lane" "northmere lane")
              turn.id #("turn" "mirror turn")}
    :answers {
      "where are beas gloves" glove-place
      "where is the crate" crate-place
      "where is the seedling" seedling-place
      "what happened to the seedling" rain-story
      "how much shelter is there" shelter-state
      "what did bea choose" chosen-plan
      "what did pavel try" pavel-mistake}
    :village v))

(setv common
  #("catch the joke with bea"
    "where is the seedling"
    "make room with pavel"
    "where is the seedling"
    "point out the rain to pavel"
    "hear what bea wants for the seedling"
    "test the porch space with pavel"
    "compare dry places with bea"
    "where is the seedling"
    "clear the ledge of cardboard strip"
    "where is the seedling"))

(setv crate-route
  #("choose the dry end with bea"
    "where is the seedling"
    "slide crate to the dry end"
    "where is the seedling"
    "invite pavel under the porch"
    "how much shelter is there"
    "finish at the dry end with bea"))

(setv ledge-route
  #("choose the ledge with bea"
    "where is the seedling"
    "lift seedling to the ledge"
    "where is the seedling"
    "park crate beside the mat"
    "where is the seedling"
    "finish by the ledge with bea"))

(setv optional
  #("ask bea about the gloves"
    "ask pavel about his mistake"
    "trace the drop with bea"
    "ask pavel about the small pot"
    "feel the porch post with bea"
    "ask bea about the bow"
    "go to mirror turn"
    "go to northmere lane"
    "where is the seedling"))

(setv walkthroughs
  {"crate-end" (+ common crate-route)
   "ledge-end" (+ common ledge-route)})

(setv optional-walkthroughs
  {"crate-end" (+ common optional crate-route)
   "ledge-end" (+ common optional ledge-route)})
