"A card, a ring, and two ways to hear Reem."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "reem-moss-key-ring")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      enzo (v.fact "enzo-lane")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      card "moss-words-card"
      tray "moss-words-tray"
      lower "moss-words-lower-patch"
      clear "moss-words-clear-patch")

(assert (= (ring.one "owner") reem.id))
(assert (and (= (ring.attribute "base") "steel")
             (ring.allowed? "shift" reem.id)))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (= (get enzo.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (ring.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in enzo.id (reem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("reem-moss-key-ring" "reem-moss" "faris-moss"
                     "enzo-lane" "eastgate-21-east-avenue" "east-avenue"))

(defn ring-place [w] (at-item w ring.id))
(defn card-place [w] (at-item w card))

(defn test-state [w]
  (cond
    (in "compare-lower" w.story)
      "They tried the card under the tray and also under the ring on top of the tray. The words allowed both readings."
    (in "test-upper" w.story)
      "They have tried the card under the tray, and then under the ring on top of it. They have not yet compared the two positions."
    (in "catch-card" w.story)
      "The first try put the card under the tray. The wind moved it, and Enzo caught it."
    (in "test-lower" w.story)
      "Faris has tried the card under the tray. They have not yet tried the other reading."
    True "They have not yet tried either reading."))

(defn choice-state [w]
  (cond
    (in "choose-upper" w.story)
      "Reem chose the words for keeping the card visible on top of the tray."
    (in "choose-lower" w.story)
      "Reem chose the words for keeping the card sheltered under the tray."
    (in "weigh-words" w.story)
      "Reem wants a clearer instruction. She has not yet chosen which position to use."
    True "Reem has not yet chosen a new instruction."))

(defn wind-state [w]
  (cond
    (in "catch-card" w.story)
      "The wind caught the card during the first lower try. Enzo caught it before it went farther."
    (in "test-lower" w.story)
      "The card is under the tray for the first try. Nobody has caught it yet."
    True "The card has not yet been under the tray."))

(defn first-words [w]
  "Reem said, ‘Put the card under the ring on the tray.’ Faris heard the whole sentence.")

(setv story-type
  (connected-story
    "Reem's Card Under the Ring"
    street.id
    "‘Put the card under the ring on the tray,’ Reem says. Faris reaches down, then stops. The tray is upside down on the pavement, and her small steel key ring is in her hand. ‘Under which one?’ he asks. Enzo, passing his neighbors on East Avenue, stops too. A breeze lifts one corner of the card."
    "Help the three neighbors test both readings, then give Reem a clearer instruction for the place she chooses."
    {"upper-end" #("card-on-tray" "The card rests on the tray with Reem's ring on it.")
     "lower-end" #("card-under-tray" "The card rests under the tray, with Reem's ring on top.")}
    #(
      (Beat "hear-faris" "hear-faris" faris.id
        "Faris holds his hands above the card. ‘I heard all the words,’ he says, ‘but I don't know where my hands should stop.’ He points first at the top of the tray and then at the narrow space beneath its rim. Reem looks at both places. Enzo bends down beside them, careful not to touch the card."
        "Faris noticed two places the words might mean."
        :pattern "hear the words with ?thing")

      (Beat "set-ring" "set-ring" reem.id
        "Reem opens her left hand. The small ring is steel, dull in the soft light. ‘It's mine,’ she says. ‘I'll move it for our test.’ She sets it on the flat top of the upside down tray. Faris watches the ring settle. The card is still on the clear patch beside the tray, with its blue lines facing up."
        "Reem placed her ring on the tray."
        :after #("hear-faris")
        :reveal #(#(ring.id tray))
        :pattern "set out the ring with ?thing")

      (Beat "test-lower" "test-lower" faris.id
        "‘The ring is on the tray,’ Faris says. ‘So the card goes under both of them?’ You slide the card beneath the tray, leaving a corner showing. The ring stays on top. Faris smiles at having found a place for every word, but Reem leans down to look. She can see the corner, not the blue lines."
        "The first reading put the card under the tray."
        :after #("set-ring")
        :reveal #(#(card lower))
        :pattern "try the lower reading with ?thing")

      (Beat "catch-card" "catch-card" enzo.id
        "A gust slips under the rim and sends the card across the pavement. ‘Oh!’ Faris says. Enzo catches it against his boot before it reaches the curb. You pick it up and lay it on the clear patch again. The blue lines are still there. ‘I thought the tray would hold it,’ Faris says. Enzo answers, ‘So did I.’"
        "Wind moved the card; Enzo stopped it and the visitor returned it."
        :after #("test-lower")
        :reveal #(#(card clear))
        :pattern "catch the card with ?thing")

      (Beat "test-upper" "test-upper" reem.id
        "‘Now the other way,’ Reem says. You lay the card on top of the tray. She lifts her ring and sets it on the card. The ring covers a little of one blue line, but most of the card can be read. Faris puts his face close, then sits back. ‘That is under the ring too,’ he says."
        "The other reading put the card on the tray and the ring on the card."
        :after #("catch-card")
        :reveal #(#(card tray) #(ring.id card))
        :pattern "try the upper reading with ?thing")

      (Beat "compare-lower" "compare-lower" faris.id
        "Faris asks to see the first position once more. Reem lifts her ring while you slide the card beneath the tray, and she sets the ring back on top. Faris holds the card's corner this time. ‘It can mean this, or the other one,’ he says. Enzo nods. From above, the ring is in the same place either way."
        "They compared the lower position with the upper one."
        :after #("test-upper")
        :reveal #(#(card lower) #(ring.id tray))
        :pattern "compare the places with ?thing")

      (Beat "weigh-words" "weigh-words" reem.id
        "Reem crouches beside Faris. ‘I want words that tell you which place I mean,’ she says. Enzo likes the top because the card can be read. Faris likes the shelter underneath, though he keeps a finger on the corner after the gust. Reem considers both. She has not chosen a place yet, and nothing moves while she thinks."
        "Reem considered a clear instruction for either position."
        :after #("compare-lower")
        :pattern "weigh the words with ?thing")

      (Beat "choose-upper" "choose-upper" reem.id
        "‘Let's keep the writing where we can see it,’ Reem says. You offer a new sentence: ‘Put the card on the tray, then put the ring on the card.’ She repeats it slowly and smiles. Faris keeps his finger on the corner for now. The choice has not moved the card or the ring; both are still where the last test left them."
        "Reem chose a clear instruction for the upper position."
        :after #("weigh-words") :group "card-place-choice"
        :pattern "choose the visible place with ?thing")

      (Beat "place-upper" "place-upper" faris.id
        "Faris lets go of the corner. You pull the card out and lay it flat on the tray. Reem takes her ring from the tray and puts it on the card, just as the new sentence says. One blue line runs beneath the ring, but both ends show. ‘On, then on,’ Faris says, tapping the air above the two things."
        "The visitor placed the card on the tray; Reem placed her ring on it."
        :after #("choose-upper")
        :reveal #(#(card tray) #(ring.id card))
        :pattern "place the card above with ?thing")

      (Beat "read-upper" "read-upper" enzo.id
        "Enzo leans close enough to follow the blue lines without lifting anything. ‘I can see what is on it from here,’ he says. Reem shifts her head to see past the ring; she leaves it where it is. Faris tries the new sentence once, speaking each small word clearly. Enzo points to the tray, then the card, as Faris speaks."
        "Enzo read the exposed card and Faris tried the new words."
        :after #("place-upper")
        :pattern "read the exposed card with ?thing")

      (Beat "upper-end" "upper-end" faris.id
        "Faris says the new sentence again without looking at his hands. Reem asks him where the ring goes, and he points to the card rather than the pavement. The card stays on the tray, and her ring stays on the card. Faris looks at the tiny piece of writing beneath it. ‘The ring has found a word to sit on,’ he says quietly."
        "The visible card and ring remained in the upper position."
        :after #("read-upper")
        :pattern "finish the visible reading with ?thing")

      (Beat "choose-lower" "choose-lower" reem.id
        "Reem watches the corner under Faris's finger. ‘Let's try shelter, if we can keep hold of the edge,’ she says. You offer: ‘Slide the card under the tray; leave a corner out. Put the ring on top of the tray.’ Reem repeats the words. The card and ring have not moved while she made her choice."
        "Reem chose a clear instruction for the sheltered position."
        :after #("weigh-words") :group "card-place-choice"
        :pattern "choose the sheltered place with ?thing")

      (Beat "lift-lower" "lift-lower" reem.id
        "‘Let's start with both things clear,’ Reem says. She lifts her ring into her hand. Faris releases the corner, and you draw the card out from under the tray and return it to the clear patch. A little grit has caught at one edge; Faris brushes it away. The tray stays where it is, empty on top."
        "Reem lifted her ring; the visitor returned the card to the clear patch."
        :after #("choose-lower")
        :reveal #(#(ring.id reem.id) #(card clear))
        :pattern "clear the two things with ?thing")

      (Beat "place-lower" "place-lower" faris.id
        "You slide the card under the tray again, with a corner out as Reem's new words say. Faris holds that corner down with one finger. Reem puts her ring on top of the tray, not on the card. The breeze moves Faris's sleeve. He keeps his finger still and looks up at Reem for the next words."
        "The visitor sheltered the card; Reem placed her ring on the tray."
        :after #("lift-lower")
        :reveal #(#(card lower) #(ring.id tray))
        :pattern "shelter the card with ?thing")

      (Beat "lower-end" "lower-end" faris.id
        "Reem says the new instruction, and Faris points under the tray for the card and above it for the ring. His finger stays on the exposed corner. Enzo gives the rim a close look without moving it. The writing is hidden for now, but the card has not gone anywhere. Faris says quietly, ‘My finger has a very small job.’"
        "The sheltered card and ring remained in their chosen positions."
        :after #("place-lower")
        :pattern "finish the sheltered reading with ?thing")

      (Beat "ring-owner" "ring-owner" reem.id
        "Reem turns her hand palm up. ‘The ring is mine. I brought it out with me, and I'll be the one to shift it.’ Her voice is soft, but Faris hears her and keeps his hands by the card. Enzo says he can help by watching the tray. Reem thanks him; she hasn't asked either of them to take her ring."
        "Reem explained that she will shift her own ring."
        :after #("hear-faris")
        :pattern "ask ?thing about her ring")

      (Beat "first-hearing" "first-hearing" faris.id
        "Faris repeats what he heard at the start: ‘Put the card under the ring on the tray.’ He says he did not miss the word ‘tray’. It was deciding what should go under what that made him stop. Reem listens without giving him another sentence. ‘I can hear all the words now,’ she says, ‘and I see why you asked.’"
        "Faris repeated the original instruction."
        :after #("hear-faris")
        :pattern "ask ?thing what he heard")

      (Beat "wind-memory" "wind-memory" enzo.id
        "Enzo shows Faris where his boot stopped the card during the gust. ‘It came out fast,’ he says. Faris puts his own boot beside the spot and finds it much smaller. ‘I thought the tray would hold the card,’ he says again. Enzo answers, ‘It might have, without that breeze. We saw what happened this time.’"
        "Enzo recalled catching the card in the gust."
        :after #("catch-card")
        :pattern "ask ?thing about the gust")

      (Beat "two-readings" "two-readings" faris.id
        "Faris holds one hand flat and the other above it. ‘Under the ring can be on the tray,’ he says. Then he moves his lower hand down. ‘Or under the tray the ring is on.’ He grins at Enzo, who follows the little movements with his eyes. Neither of them touches the real card or the ring."
        "Faris showed both readings with his hands."
        :after #("compare-lower")
        :pattern "ask ?thing to show both readings")

      (Beat "blue-lines" "blue-lines" reem.id
        "Reem says the blue lines on the card are for looking at, not a message that needs to be sent anywhere. She made them to give Faris something easy to see during their test. ‘If the ring covers part, we can still see the ends,’ she says. Faris traces a line in the air, without touching the card."
        "Reem explained the blue lines on the card."
        :after #("test-upper")
        :pattern "ask ?thing about the blue lines")

      (Beat "tray-edge" "tray-edge" enzo.id
        "Enzo points toward the rim without touching it. ‘A corner can show even when most of the card is under there,’ he says. ‘On top, the writing is easier to see, but the ring may cover a little of it.’ Faris says he likes having two places to point to. Enzo smiles. ‘That makes the sentence worth fixing.’"
        "Enzo compared the tray's two sides."
        :after #("compare-lower")
        :pattern "ask ?thing about the tray edge")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {reem.id street.id faris.id street.id enzo.id street.id}
    :props {ring.id reem.id card clear tray lower lower street.id clear street.id}
    :local {card (Entity "feature" "the blue line card" #("card")
                    "A small card with two blue lines.")
            tray (Entity "feature" "the upside down tray" #("tray")
                    "An upside down tray with a flat top and a low rim.")
            lower (Entity "feature" "the patch under the tray" #("lower patch")
                     "A patch of pavement beneath the tray; its edge can be seen.")
            clear (Entity "feature" "the clear patch" #("clear patch")
                     "A clear patch of pavement beside the tray.")}
    :fixtures [ring.id card tray lower clear]
    :open-holders {tray "on" card "on" lower "on" clear "on"}
    :aliases {reem.id #("reem") faris.id #("faris") enzo.id #("enzo")
              ring.id #("ring" "key ring")}
    :answers {"where is the ring" ring-place
              "where is the card" card-place
              "what did faris hear" first-words
              "which readings have they tried" test-state
              "what has reem chosen" choice-state
              "what happened in the wind" wind-state}
    :village v))

(setv common
  #("hear the words with faris"
    "where is the ring"
    "set out the ring with reem"
    "where is the ring"
    "try the lower reading with faris"
    "catch the card with enzo"
    "try the upper reading with reem"
    "compare the places with faris"
    "weigh the words with reem"))

(setv walkthroughs
  {"upper-end"
    (+ common #("choose the visible place with reem"
                "place the card above with faris"
                "read the exposed card with enzo"
                "finish the visible reading with faris"))
   "lower-end"
    (+ common #("choose the sheltered place with reem"
                "clear the two things with reem"
                "shelter the card with faris"
                "finish the sheltered reading with faris"))})

(setv optional-walkthroughs
  {"upper-end"
    (+ common #("ask reem about her ring"
                "ask faris what he heard"
                "ask enzo about the gust"
                "ask faris to show both readings"
                "ask reem about the blue lines"
                "ask enzo about the tray edge"
                "choose the visible place with reem"
                "place the card above with faris"
                "where is the card"
                "read the exposed card with enzo"
                "finish the visible reading with faris"))})
