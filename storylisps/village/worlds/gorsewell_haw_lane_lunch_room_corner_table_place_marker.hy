"Usha's green tile and a reply across Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "haw-lane-lunch-room-corner-table-place-marker")
      lunch (v.fact "haw-lane-lunch-room")
      corner (v.fact "haw-lane-lunch-room-corner-table")
      street (v.fact "well-steps")
      usha (v.fact "usha-patel")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      shelf "tile-reply-keeper-shelf"
      counter "tile-reply-public-counter"
      gutter "tile-reply-gutter"
      ledge "tile-reply-ledge"
      tray "tile-reply-tray"
      card "tile-reply-signal-card")

(assert (and (= (marker.one "owner") lunch.id)
             (= (marker.one "kept-at") corner.id)))
(assert (and (= (marker.attribute "base") "clay")
             (= (marker.attribute "form") "tile")
             (marker.allowed? "shift" usha.id)
             (marker.allowed? "lend" usha.id)
             (not (marker.allowed? "take" usha.id))))
(assert (and (= (get corner.fields "setting") "inside")
             (= (get corner.fields "access") "public")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (in "haw-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("haw-lane-lunch-room-corner-table-place-marker"
                     "usha-patel" "meera-patel" "kiran-patel"
                     "haw-lane-lunch-room" "haw-lane-lunch-room-corner-table"
                     "well-steps"))

(defn marker-place [w]
  (at-item w marker.id))

(defn card-place [w]
  (at-item w card))

(defn promise-answer [w]
  (cond
    (in "lend-tile" w.story)
      "Meera promised not to move the marker or ask someone else to move it without Usha's yes. Usha has now lent it to you."
    (in "paper-end" w.story)
      "Meera promised not to move the marker or ask someone else to move it without Usha's yes. Usha moved it herself after the reply."
    (in "remember-promise" w.story)
      "Meera promised not to move the marker or ask someone else to move it without Usha's yes. No loan has been made."
    True
      "Meera has not yet told you what she promised Usha."))

(defn choice-answer [w]
  (cond
    (in "tile-choice" w.story)
      "Meera chose the green tile as the signal that she wants the Corner Table marked."
    (in "paper-choice" w.story)
      "Meera chose a folded card as the signal to leave the marker inside and move it to the public counter."
    (in "compare-signals" w.story)
      "Meera can choose the green tile or a folded card. Neither choice has been made yet."
    True
      "Meera has not yet settled on a signal."))

(defn signal-answer [w]
  (cond
    (in "tile-seen" w.story)
      "Kiran saw the green tile on the tray and understood that Meera wants the table marked. Ask where the marker is to find its position now."
    (in "paper-seen" w.story)
      "Kiran saw the folded card on the tray and understood that Meera wants the marker on the inside counter. Ask where the card is to find its position now."
    (in "show-tile" w.story)
      "The green tile was placed on the tray. Kiran has not yet said what they made of it."
    (in "raise-card" w.story)
      "The folded card was placed on the tray. Kiran has not yet said what they made of it."
    True
      "Kiran has not yet read either signal."))

(defn noise-answer [w]
  (cond
    (in "relay-wait" w.story)
      "The noise of the cart made Meera's first reply impossible to hear. You carried her clear wait to Usha afterward."
    (in "remember-promise" w.story)
      "The noise of the cart made Meera's first reply impossible to hear. She wants Usha to hear wait before anything is moved."
    (in "flag-meera" w.story)
      "The noise of the cart made Meera's first reply impossible to hear. Her card fell while she waved."
    True
      "A cart is rattling along Well Steps, and Usha is waiting for Meera's reply."))

(setv story-type
  (connected-story
    "Usha's Green Tile"
    street.id
    "A cart rattles over Well Steps just as Usha calls to Meera from the other side of the road. Meera calls back, but her words go under the clatter. Kiran is beside Usha, watching for an answer. Meera has a card in her hand, and the green Corner Table place marker is still inside the lunch room. Usha lifts a hand: she is about to act on what she thinks she heard."
    "Get a clear reply across the road and help Meera make a signal that Usha and Kiran can use."
    {"tile-end" #("green-tile-outside"
                   "The green tile is on the outside tray for this signal. Usha has lent it, and Meera's wish for the Corner Table has been heard.")
     "paper-end" #("folded-card-outside"
                    "The folded card is on the outside tray. Usha has moved the green marker to the public counter inside.")}
    #((Beat "hear-usha" "hear-usha" usha.id
       "You walk close enough to hear Usha over the cart. ‘I thought Meera said yes,’ she says, with one hand raised toward the lunch room. ‘I was going to bring the green marker out. She wanted to tell me how she means to use the Corner Table today.’ Kiran shakes their head. ‘I heard a sound. I couldn't make out a word.’ Usha waits."
       "Usha nearly made a move based on a reply she could not hear."
       :pattern "listen to ?thing across the road")

      (Beat "flag-meera" "flag-meera" meera.id
       "You wave to Meera. She waves back so quickly that the card slips between her fingers and slides into the dry gutter. ‘Oh, no. That was my good side,’ she says, looking at its new crease. The cart rolls on, still rattling. Meera starts to call again, then sees Usha's raised hand and catches her breath. ‘Please tell her to wait!’"
       "Meera's card fell into the gutter."
       :after #("hear-usha")
       :reveal #(#(card gutter))
       :pattern "flag down ?thing")

      (Beat "remember-promise" "remember-promise" meera.id
       "Meera points at the lunch room window. ‘I promised Usha I wouldn't move the marker, or get someone else to move it, unless she said yes. I thought she was asking me to fetch it. I shouted wait, not yes.’ She presses her hands together. ‘I do want to tell her about the table. I just haven't chosen how yet.’"
       "Meera remembered her promise and the word she called."
       :after #("flag-meera")
       :pattern "ask ?thing about the promise")

      (Beat "relay-wait" "relay-wait" usha.id
       "You cross to Usha and give her the whole reply: ‘Meera said wait. She hasn't chosen yet.’ Usha lowers her hand and laughs once, softly. ‘I was wrong about that yes. Thank you for coming close enough to tell me.’ Kiran looks across at Meera and makes a wide, flat hand for wait. Meera returns the sign."
       "Usha heard Meera's wait and stopped before moving the marker."
       :after #("hear-usha" "remember-promise")
       :pattern "relay wait to ?thing")

      (Beat "lift-card" "lift-card" meera.id
       "You lift the card from the dry gutter and set it on the low ledge beside Meera. A little grit runs off its edge. Meera brushes the rest away with a fingertip. ‘It has one crease now,’ she says. ‘That doesn't stop it being a card.’ She holds it flat against the ledge for a moment, then lets go."
       "You moved the card from the gutter to the ledge."
       :after #("relay-wait")
       :reveal #(#(card ledge))
       :pattern "rescue the card with ?thing")

      (Beat "compare-signals" "compare-signals" kiran.id
       "Kiran comes close enough to join the talk. ‘We could use the tray where both sides can see it,’ they say. ‘Green tile means Meera wants the table marked. A folded card means leave the marker inside, but put it on the public counter where she can see it.’ Meera likes having two clear answers. Usha says she can lend the tile if Meera chooses it."
       "Kiran proposed two different visible replies."
       :after #("lift-card")
       :pattern "compare the signals with ?thing")

      (Beat "tile-choice" "tile-choice" meera.id
       "Meera looks from the card to the lunch room window. ‘The tile, please. I want the Corner Table marked for me today, and I want Kiran to see the answer from there.’ She points at the empty tray, not at the keeper's shelf. ‘Will you ask Usha to lend it?’ Nothing has been lifted or placed by this choice."
       "Meera chose to ask for the tile signal."
       :after #("compare-signals") :group "signal-choice"
       :pattern "choose the tile with ?thing")

      (Beat "lend-tile" "lend-tile" usha.id
       "Usha hears the request and says yes. She goes into the lunch room, gets the green clay marker from its high shelf, and returns with it in her hand. ‘I'm lending it to you for the signal,’ she says. She places the cool tile with round edges in your hand. Its plain face has no mark to read; its color will do the talking."
       "Usha lent you the actual Corner Table marker."
       :after #("tile-choice")
       :reveal #(#(marker.id "pack"))
       :pattern "ask ?thing to lend the marker")

      (Beat "show-tile" "show-tile" meera.id
       "At Meera's nod, you set the green tile on the outside tray. The plain face catches soft light; against the tray it is easy to pick out. Meera steps back and holds up an open hand toward Kiran. ‘The green one. That means I want the Corner Table marked.’ Her voice is lost under a last clatter, but the tile stays in view."
       "You placed the borrowed marker on the tray."
       :after #("lend-tile") :carry #(marker.id)
       :reveal #(#(marker.id tray))
       :pattern "show the green tile with ?thing")

      (Beat "tile-seen" "tile-seen" kiran.id
       "Kiran gives Meera a quick nod. ‘Green on the tray: you want the Corner Table marked.’ They say it back to Usha too, close enough for her to hear. Usha smiles. ‘That's the answer I needed, not the one I guessed.’ Kiran had seen the tile on the tray; they do not claim that they heard Meera through the cart."
       "Kiran read the green signal and told Usha."
       :after #("show-tile")
       :pattern "read the green signal with ?thing")

      (Beat "tile-end" "tile-end" usha.id
       "With the marker in your hand again, you ask Usha where she wants it for the moment. ‘On the tray, please. We can see it there while Meera gets ready.’ You set the green tile back down. Meera gives Kiran a wide smile across the road. Usha remains outside with them; there is no need to call over the traffic now."
       "The borrowed tile was left on the outside tray."
       :after #("tile-seen") :carry #(marker.id)
       :reveal #(#(marker.id tray))
       :pattern "settle the green signal with ?thing")

      (Beat "paper-choice" "paper-choice" meera.id
       "Meera touches the crease in her card. ‘Let's use this. I'd rather leave the marker inside, but I'd like it on the public counter where I can see it when I come in.’ Kiran agrees that a folded card will mean that whole request. Usha says she will move the marker herself if the signal is clear. For now, the card stays on the ledge."
       "Meera chose the folded-card signal."
       :after #("compare-signals") :group "signal-choice"
       :pattern "choose the card with ?thing")

      (Beat "fold-card" "fold-card" meera.id
       "You lift the card from the ledge and hand it to Meera. She folds it along the new crease, presses the edge, and turns it over in her hands. ‘I thought I'd made a mess of it,’ she says. ‘It has made a useful fold instead.’ The folded card is still in her hand; it is not yet the signal on the tray."
       "Meera folded the card and holds it."
       :after #("paper-choice")
       :reveal #(#(card meera.id))
       :pattern "fold the card with ?thing")

      (Beat "raise-card" "raise-card" meera.id
       "Meera sets the folded card upright on the outside tray. The crease holds it open like a little roof. She lets go carefully; it stays up. ‘Folded card,’ she calls, though she knows Kiran may not hear. Across the road, Kiran leans forward to see. The green marker is still inside; Meera has not touched it or sent you to fetch it."
       "Meera placed the folded card on the tray."
       :after #("fold-card")
       :reveal #(#(card tray))
       :pattern "raise the folded card with ?thing")

      (Beat "paper-seen" "paper-seen" kiran.id
       "Kiran lifts a thumb. ‘Folded card: leave the marker inside and put it on the public counter.’ They repeat the request to Usha, who can hear them without a shout. ‘I can do that,’ she says. Meera gives a small bow from across the road. Kiran gives a bow back, then nearly loses their balance and laughs at their own careful feet."
       "Kiran read the folded signal and told Usha."
       :after #("raise-card")
       :pattern "read the folded signal with ?thing")

      (Beat "paper-end" "paper-end" usha.id
       "Usha goes into the lunch room and moves the green marker from the high keeper's shelf to the public counter at the Corner Table. She comes outside again and points through the window. ‘There. You can come in and see it when you're ready.’ Meera looks toward the glass. Kiran keeps an eye on the folded card on the tray."
       "Usha moved the marker to the inside public counter."
       :after #("paper-seen")
       :reveal #(#(marker.id counter))
       :pattern "settle the inside marker with ?thing")

      (Beat "cart-detail" "cart-detail" kiran.id
       "Kiran puts a hand by their ear and gives a fine copy of the clatter of the cart. ‘I heard Meera call, but the wheels made the middle of the word disappear. I was going to guess, and Usha nearly did.’ They shake their head at their own copy. ‘I like a sign I can ask about afterward better than a guess I can't hear.’"
       "Kiran described what they heard during the passage of the cart."
       :after #("flag-meera")
       :pattern "ask ?thing about the cart")

      (Beat "shelf-detail" "shelf-detail" usha.id
       "Usha points toward the lunch room. ‘The marker is kept at the Corner Table. Its shelf is high, and that's a keeper's shelf. The counter there is public, though, so I can move it to the counter if that's what Meera wants.’ She makes the two heights with her hands: one above her head, the other about at her middle."
       "Usha described the keeper's shelf and public counter."
       :after #("hear-usha")
       :pattern "ask ?thing about the shelf")

      (Beat "card-detail" "card-detail" meera.id
       "‘I brought the card for a note about the table,’ Meera says. ‘I hadn't written on it yet. I was holding it when I waved, which wasn't my best idea.’ She shows you the shape of the quick wave that let it slip. ‘Kiran is good at seeing a small thing from far away. I hope they won't have to read my writing today.’"
       "Meera explained why she brought the blank card."
       :after #("flag-meera")
       :pattern "ask ?thing about the card")

      (Beat "tile-detail" "tile-detail" usha.id
       "Usha makes an oval in the air with her finger. ‘The marker is green clay with gray trim. Both sides are plain, so don't waste time trying to read one. It's light, and the edge is round.’ She smiles at Kiran. ‘I like that it makes a clear patch of color. I don't need a long word on it to find it.’"
       "Usha described the shape and color of the marker."
       :after #("hear-usha")
       :pattern "ask ?thing about the tile")

      (Beat "sign-detail" "sign-detail" kiran.id
       "Kiran holds one hand flat, then bends it at the middle. ‘Green tile means the table is to be marked. Folded card means the marker stays inside and Usha moves it to the public counter. Those are different answers, so I'll say back whichever one I see.’ They give a big smile. ‘If I can't see it, I'll come closer instead of making one up.’"
       "Kiran explained how they would read either signal."
       :after #("compare-signals")
       :pattern "ask ?thing about the signs"))
    :rooms [street.id lunch.id corner.id]
    :cast {usha.id street.id meera.id street.id kiran.id street.id}
    :props {marker.id shelf
            shelf corner.id
            counter corner.id
            gutter street.id
            ledge street.id
            tray street.id
            card meera.id}
    :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                         "A high shelf at the Corner Table, for the keeper.")
            counter (Entity "feature" "public counter" #("counter")
                           "The public counter at the Corner Table.")
            gutter (Entity "feature" "dry gutter" #("gutter")
                          "A dry gutter beside the paved walk.")
            ledge (Entity "feature" "low ledge" #("ledge")
                         "A low ledge beside the walk, with room for a card.")
            tray (Entity "feature" "signal tray" #("tray")
                        "A tray outside, visible from both sides of the road.")
            card (Entity "feature" "signal card" #("card")
                        "A small plain card, brought by Meera.")}
    :fixtures [shelf counter gutter ledge tray card]
    :open-holders {counter "on" gutter "in" ledge "on" tray "on"}
    :aliases {usha.id #("usha") meera.id #("meera") kiran.id #("kiran")
              marker.id #("marker" "green tile")}
    :answers {"where is the corner table place marker" marker-place
              "where is the signal card" card-place
              "what did meera promise" promise-answer
              "which signal did meera choose" choice-answer
              "what did kiran see" signal-answer
              "what happened in the noise" noise-answer}
    :village v))

(setv common
  #("listen to usha across the road"
    "where is the signal card"
    "where is the corner table place marker"
    "flag down meera"
    "where is the signal card"
    "ask meera about the promise"
    "relay wait to usha"
    "where is the signal card"
    "rescue the card with meera"
    "where is the signal card"
    "compare the signals with kiran"
    "where is the corner table place marker"))

(setv walkthroughs
  {"tile-end"
   (+ common
      #("choose the tile with meera"
        "where is the corner table place marker"
        "ask usha to lend the marker"
        "where is the corner table place marker"
        "show the green tile with meera"
        "where is the corner table place marker"
        "read the green signal with kiran"
        "where is the corner table place marker"
        "take corner table place marker"
        "where is the corner table place marker"
        "settle the green signal with usha"
        "where is the corner table place marker"))
   "paper-end"
   (+ common
      #("choose the card with meera"
        "where is the signal card"
        "fold the card with meera"
        "where is the signal card"
        "raise the folded card with meera"
        "where is the signal card"
        "read the folded signal with kiran"
        "where is the corner table place marker"
        "settle the inside marker with usha"
        "where is the corner table place marker"))})

(setv optional-walkthroughs
  {"tile-end"
   (+ #("listen to usha across the road"
        "ask usha about the shelf"
        "ask usha about the tile"
        "flag down meera"
        "ask kiran about the cart"
        "ask meera about the card"
        "ask meera about the promise"
        "relay wait to usha"
        "rescue the card with meera"
        "compare the signals with kiran"
        "ask kiran about the signs")
      #("choose the tile with meera"
        "ask usha to lend the marker"
        "what did meera promise"
        "show the green tile with meera"
        "read the green signal with kiran"
        "what did kiran see"
        "take corner table place marker"
        "settle the green signal with usha"))})
