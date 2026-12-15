"A covered pin and a card with two places to rest."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pin (v.fact "basin-sports-hut-gate-deck-gate-pin")
      hut (v.fact "basin-sports-hut")
      deck (v.fact "basin-sports-hut-gate-deck")
      street (v.fact "mirror-turn")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      gita (v.fact "gita-sen")
      counter "pin-view-counter"
      card "pin-view-card"
      stone "pin-view-stone"
      tray "pin-view-tray")

(assert (= (pin.one "owner") hut.id))
(assert (= (pin.one "kept-at") deck.id))
(assert (pin.allowed? "shift" celia.id))
(assert (and (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")
             (= (get gita.fields "pronouns") "she")))
(assert (and (= (get deck.fields "setting") "outside")
             (= (deck.attribute "access") "public")
             (= (street.attribute "access") "open")
             (= (pin.attribute "base") "steel")))

(setv entry-room street.id
      anchor-facts #("basin-sports-hut-gate-deck-gate-pin"
                     "basin-sports-hut" "basin-sports-hut-gate-deck"
                     "mirror-turn" "celia-cruz" "bea-cruz" "gita-sen"))

(defn card-place [w]
  (setv place (.get w.positions card))
  (cond
    (= place counter) "The card is on the counter, partly over the pin."
    (= place stone) "The card is face down on the flat stone. Its arrow is hidden."
    (= place tray) "The card is face up on the tray. Its arrow can be read."
    True (at-item w card)))

(defn pin-view [w]
  (if (= (.get w.positions card) counter)
    "The card covers most of the pin. A little brown end shows, but you can't inspect the whole shape."
    "The card is clear of the pin. The whole small, brown, oval pin is visible on the counter."))

(defn pin-place [w]
  (if (= (.get w.positions card) counter)
    "The pin is on the counter, partly covered by the card. Celia brought it out from its shelf."
    (at-item w pin.id)))

(defn bea-guess [w]
  (cond
    (or (in "stone-look" w.story) (in "tray-look" w.story))
      "Bea first guessed that the pin was round. Once the card was moved, she saw its oval shape."
    (in "notice" w.story)
      "Bea guessed that the pin was round from the little part she could see. She hasn't seen the whole shape yet."
    True
      "Bea is looking at the little part of the pin that shows beneath the card. She hasn't told you her guess."))

(defn card-plan [w]
  (cond
    (in "stone-move" w.story) "You moved the card face down onto the stone."
    (in "tray-move" w.story) "You moved the card face up onto the tray."
    (in "stone-choice" w.story) "You chose the stone. The card is still on the counter."
    (in "tray-choice" w.story) "You chose the tray. The card is still on the counter."
    (in "plans" w.story) "The stone and the tray are both possible places for the card. You haven't chosen."
    True "No place for the card has been chosen."))

(defn permission-state [w]
  (if (in "permission" w.story)
    "Celia agreed that you could move the card. She is looking after the hut's pin herself."
    "Celia hasn't yet agreed to your moving the card."))

(setv story-type
  (connected-story
    "Bea's Brown Circle"
    street.id
    "‘It's a brown circle!’ Bea says. On Mirror Turn, a card is lying across a small pin on the Gate Deck counter. Only a little brown end shows. Celia has brought the hut's pin out from its high shelf; Gita is waiting to read the arrow on the card. A flat stone and a shallow tray are close by. Celia looks at Bea's circle, then at the card. ‘Is it?’ she asks."
    "Help the three of them change the view, check the pin, and find a place for the card."
    {"stone-end" #("card-on-stone"
                   "The card remains face down on the stone, and the pin is visible on the counter.")
     "tray-end" #("card-on-tray"
                  "The card remains face up on the tray, and the pin is visible on the counter.")}
    #(
      (Beat "notice" "notice-circle" bea.id
        "Bea bends until her glasses catch the soft light. ‘There, by the edge. That's a circle, isn't it?’ The brown end is small against the pale card. She draws a round shape in the air with one finger. Celia doesn't answer at once. Gita leans to one side, but the card is still in the way."
        "Bea guessed from the part she could see."
        :pattern "notice the circle with ?thing")
      (Beat "permission" "ask-card" celia.id
        "Celia rests a hand beside the counter. ‘I brought the pin out to check it before I put it back. You may move the card, if you find a place for it. I'll look after the pin.’ Her voice is quiet, but Bea hears. ‘Good,’ Bea says. ‘I want to see if my circle has a longer side.’"
        "Celia agreed to the visitor moving the card."
        :after #("notice") :pattern "ask ?thing about moving the card")
      (Beat "trace" "trace-outline" bea.id
        "You follow Bea's finger along the little brown edge without touching the pin. The card stops the line before it can go far. ‘I made the rest up,’ Bea admits. ‘I thought it would come round again.’ She tries a longer shape in the air, then shakes her head. Neither of you can check it from this view."
        "Bea recognized that part of her outline was a guess."
        :after #("permission") :pattern "trace the edge with ?thing")
      (Beat "arrow" "hear-arrow" gita.id
        "Gita points to the card. ‘There's a blue arrow on the other side. I want to read it before I go on.’ She smiles at Bea. ‘I'd rather not have to turn it over on the ground.’ The flat stone is clear, and so is the shallow tray. Gita waits while you compare their surfaces."
        "Gita wants to read the arrow on the card."
        :after #("trace") :pattern "hear the arrow plan from ?thing")
      (Beat "view" "try-low-view" bea.id
        "At Bea's suggestion you crouch beside her and look along the counter. From low down the brown end seems wider, but the card still cuts the rest off. Bea stands again. ‘That didn't give us the other end,’ she says. Celia watches the card, ready to help if it catches on the pin, but it hasn't moved."
        "A lower view did not reveal the pin."
        :after #("arrow") :pattern "try a low view with ?thing")
      (Beat "plans" "weigh-places" celia.id
        "Celia considers the two places. ‘The stone will hold the card flat, but the arrow will be underneath if you lay it face down. On the tray you can leave the arrow up.’ Bea wants a clear view of the pin either way. Gita would like to read the arrow now. The card is still over the pin; Celia leaves the choice to you."
        "Celia described two places for the card."
        :after #("view") :pattern "weigh the places with ?thing")

      (Beat "stone-choice" "choose-stone" celia.id
        "You choose the flat stone. Celia nods and points to a clear patch on it. Gita lifts an eyebrow. ‘Then I'll read my arrow later,’ she says. Bea keeps her eyes on the covered pin. Nobody has moved the card yet; there is still a little brown end at its edge, and no more of the pin can be inspected."
        "The visitor chose the stone; the card has not moved."
        :after #("plans") :group "card-place-choice"
        :pattern "choose the stone with ?thing")
      (Beat "stone-move" "slide-stone" bea.id
        "You lift the card clear and lay it face down on the flat stone. Its blue arrow is against the stone. On the counter, the pin is no longer covered. Bea's finger stops in the air. ‘Oh! It goes on a bit,’ she says. Celia looks closely at the pin but leaves it where it is."
        "The visitor moved the card face down to the stone."
        :after #("stone-choice") :reveal #(#(card stone))
        :pattern "slide the card to the stone with ?thing")
      (Beat "stone-look" "check-stone-view" bea.id
        "You and Bea look straight down at the uncovered pin. Its brown shape is oval, not the circle she drew in the air. Bea moves to the side for another look. ‘That end was the short way round,’ she says. ‘I thought it was the whole thing.’ Celia smiles. The pin stays on the counter."
        "Bea saw the whole oval pin and corrected her guess."
        :after #("stone-move") :pattern "check the clear pin with ?thing")
      (Beat "stone-arrow" "consider-hidden-arrow" gita.id
        "Gita looks at the back of the card on the stone. ‘I know the arrow is on the other face, but I can't read it from here.’ She does not turn the card. She traces an arrow in the air instead, first one way and then the other. ‘That tells me nothing at all,’ she says, and Bea laughs."
        "Gita found that the arrow cannot be read face down."
        :after #("stone-look") :pattern "consider the hidden arrow with ?thing")
      (Beat "stone-end" "finish-stone" celia.id
        "Celia checks that the pin is still on the counter, clear of the card. ‘I'll put it back on its shelf after this,’ she says. Gita can turn the card when she wants its arrow; for now it stays face down on the stone. Bea draws an oval in the air. Gita says softly, ‘My arrow is having a rest.’"
        "The card remains on the stone and the pin remains visible."
        :after #("stone-arrow") :pattern "finish by the stone with ?thing")

      (Beat "tray-choice" "choose-tray" gita.id
        "You choose the shallow tray. ‘Arrow up, please,’ Gita says, with a quick smile. Celia agrees that the tray has room for the card, and Bea waits to see what is beneath it. Nothing has moved yet. The card still covers most of the pin, and the blue arrow is still on the face against the counter."
        "The visitor chose the tray; the card has not moved."
        :after #("plans") :group "card-place-choice"
        :pattern "choose the tray with ?thing")
      (Beat "tray-move" "slide-tray" gita.id
        "You lift the card from the counter, turn it, and lay it face up on the tray. The blue arrow shows at once. So does the whole pin, still on the counter where Celia left it. Bea leans forward. ‘That's longer than my circle!’ she says. Gita waits for her turn to look at the card."
        "The visitor moved the card face up to the tray."
        :after #("tray-choice") :reveal #(#(card tray))
        :pattern "slide the card to the tray with ?thing")
      (Beat "tray-look" "check-tray-view" bea.id
        "Bea looks down at the pin, then moves to the side of the counter. The whole brown shape is oval. ‘I only saw one end,’ she says. She makes her first circle in the air again, then stretches it into an oval. Celia follows the change with her eyes. The pin has not been shifted."
        "Bea saw the whole oval pin and corrected her guess."
        :after #("tray-move") :pattern "check the uncovered shape with ?thing")
      (Beat "tray-arrow" "read-tray-arrow" gita.id
        "Gita reads the blue arrow on the face of the card. She points the same way with her finger, then moves around the tray to check that she has not turned herself about. ‘That's the way I wanted,’ she says. She leaves the card face up. Bea looks from the long arrow to the shorter oval pin."
        "Gita read the arrow while the card lay on the tray."
        :after #("tray-look") :pattern "read the blue arrow with ?thing")
      (Beat "tray-end" "finish-tray" celia.id
        "Celia looks once more at the pin on the counter. ‘I'll put it back on its shelf after this,’ she says. The card stays face up on the tray, where Gita can still see the arrow. Bea makes an oval with both hands. Gita watches the arrow and says softly, ‘One of us knows which way to go, anyway.’"
        "The card remains on the tray and the pin remains visible."
        :after #("tray-arrow") :pattern "finish beside the tray with ?thing")

      (Beat "shelf-talk" "hear-shelf" celia.id
        "Celia points toward the hut. ‘The pin is kept on a high shelf at the Gate Deck. I brought it out to check it.’ She rubs her thumb against her finger as if feeling its small, smooth shape. ‘It's the hut's pin, and I can shift it. I didn't need to bring the shelf out too.’ Bea looks less worried."
        "Celia explained where the hut keeps the pin."
        :after #("permission") :pattern "hear the shelf story from ?thing")
      (Beat "guess-talk" "hear-guess" bea.id
        "‘I saw a little brown end and called it a circle,’ Bea says. She closes one eye and holds a finger near her glasses. ‘If I hide the rest of my finger, its end looks different too.’ She lowers her hand. ‘That doesn't change what shape my finger is. It only changes what I can see.’"
        "Bea described how she made her first guess."
        :after #("notice") :pattern "hear the first guess from ?thing")
      (Beat "arrow-talk" "hear-card" gita.id
        "Gita describes the card without turning it. ‘The blue arrow is on one face. The other face is plain. I know which face I want to read.’ She holds out her palm, turns it over, and smiles. ‘A hand has two sides too, but mine hasn't got an arrow. That would save me some time.’"
        "Gita described the two faces of the card."
        :after #("arrow") :pattern "hear about the card from ?thing")
      (Beat "pin-talk" "hear-pin" celia.id
        "Celia says the little pin is steel, with a brown look and a plain face. ‘It is for fastening things,’ she says. ‘Today I only wanted to check it and put it back.’ She glances at Bea. ‘You don't have to shift the pin to find out more about its shape. The card is another matter.’"
        "Celia described the pin and her reason for checking it."
        :after #("permission") :pattern "hear about the pin from ?thing")
      (Beat "angle-talk" "hear-angle" bea.id
        "Bea puts two fingers in front of one eye, then parts them. ‘A gap can show you a bit, but it can hide the bit you need,’ she says. She looks up at you. ‘I like getting close to things. I didn't think about the card making the shape look short.’ Celia gives her a quick smile."
        "Bea thought about the narrow view she had earlier."
        :after #("view") :pattern "hear about the gap from ?thing")
      )
    :rooms [street.id]
    :cast {celia.id street.id bea.id street.id gita.id street.id}
    :props {pin.id counter card counter counter street.id stone street.id tray street.id}
    :local {counter (Entity "feature" "the Gate Deck counter" #("counter")
                            "The public counter outside the hut has room for the small pin.")
            card (Entity "feature" "the arrow card" #("card")
                         "A small card has a blue arrow on one face and a plain back.")
            stone (Entity "feature" "the flat stone" #("stone")
                          "A flat stone beside the counter has room for the card.")
            tray (Entity "feature" "the shallow tray" #("tray")
                         "A shallow tray beside the counter has room for the card.")}
    :details {pin.id "A small steel pin with a brown look and an oval shape. Its face and back are plain."
              celia.id "Celia has gray hair woven together and speaks softly."
              bea.id "Bea has black hair woven together and wears wire glasses."
              gita.id "Gita has silver hair and a quick smile."
              street.id "Mirror Turn is paved. The open Gate Deck is outside the Basin Sports Hut."}
    :aliases {celia.id #("celia") bea.id #("bea") gita.id #("gita")
              pin.id #("pin" "gate pin")}
    :fixtures [pin.id counter card stone tray]
    :open-holders {counter "on" stone "on" tray "on"}
    :holder-covers {counter card}
    :answers {"where is the pin" pin-place
              "where is the card" card-place
              "what can be seen of the pin" pin-view
              "what did bea guess" bea-guess
              "what is the card plan" card-plan
              "what did celia agree" permission-state}
    :village v))

(setv common
  #("notice the circle with bea"
    "ask celia about moving the card"
    "trace the edge with bea"
    "hear the arrow plan from gita"
    "try a low view with bea"
    "weigh the places with celia"))

(setv walkthroughs
  {"stone-end"
   (+ common #("choose the stone with celia"
               "what can be seen of the pin"
               "slide the card to the stone with bea"
               "what can be seen of the pin"
               "check the clear pin with bea"
               "consider the hidden arrow with gita"
               "finish by the stone with celia"))
   "tray-end"
   (+ common #("choose the tray with gita"
               "what can be seen of the pin"
               "slide the card to the tray with gita"
               "what can be seen of the pin"
               "check the uncovered shape with bea"
               "read the blue arrow with gita"
               "finish beside the tray with celia"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("hear the shelf story from celia"
               "hear the first guess from bea"
               "hear about the card from gita"
               "hear about the pin from celia"
               "choose the tray with gita"
               "what can be seen of the pin"
               "slide the card to the tray with gita"
               "what can be seen of the pin"
               "hear about the gap from bea"
               "check the uncovered shape with bea"
               "read the blue arrow with gita"
               "finish beside the tray with celia"))})
