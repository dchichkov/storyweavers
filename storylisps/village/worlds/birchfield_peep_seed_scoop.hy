"An answer gets past a noisy cart on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "birchfield-peep-seed-scoop")
      noel (v.fact "noel-kim")
      anwar (v.fact "anwar-hess")
      peep (v.fact "birchfield-peep")
      home (v.fact "birchfield-27-orchard-bank")
      road (v.fact "orchard-bank")
      tray "peep-road-tray"
      bag "peep-road-bag"
      patch "peep-road-patch"
      card "peep-road-card"
      cart "peep-road-cart")

(assert (and (= (scoop.one "owner") noel.id)
             (= (scoop.one "used-with") peep.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (get scoop.fields "slot") "shelf")
             (scoop.allowed? "shift" noel.id)))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get anwar.fields "pronouns") "he")
             (= (get peep.fields "pronouns") "it")))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in anwar.id (noel.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("birchfield-peep-seed-scoop" "noel-kim"
                     "birchfield-peep" "birchfield-27-orchard-bank"
                     "anwar-hess" "orchard-bank"))

(defn scoop-place [w] (at-item w scoop.id))
(defn card-place [w] (at-item w card))

(defn heard-state [w]
  (cond
    (in "show-card" w.story)
      "Noel first heard something like stay. The card showed him that Anwar had written tray or bag."
    (in "listen" w.story)
      "Noel heard something like stay, but the cart covered the rest."
    True
      "Noel has not yet told you what he heard across the road."))

(defn reply-state [w]
  (cond
    (in "carry-reply" w.story)
      "You carried Noel's reply to Anwar: please wait while Noel chooses."
    (in "show-card" w.story)
      "Noel has asked you to tell Anwar to wait, but you have not carried that reply yet."
    True
      "No reply has been carried to Anwar."))

(defn choice-state [w]
  (cond
    (in "tray-finish" w.story)
      "Noel chose the tray. The scoop and card were placed there."
    (in "bag-finish" w.story)
      "Noel chose the bag. The scoop and card were placed inside it."
    (in "tray-place" w.story)
      "Noel chose the tray and set the scoop on it."
    (in "bag-place" w.story)
      "Noel chose the bag and tucked the scoop inside."
    (in "tray-choice" w.story)
      "Noel chose the tray, but that choice did not move the scoop."
    (in "bag-choice" w.story)
      "Noel chose the bag, but that choice did not move the scoop."
    True
      "Noel has not chosen either place."))

(defn card-story [w]
  (cond
    (in "read-card" w.story)
      (+ "The card says tray or bag. A gust lifted it from the tray. "
         (card-place w))
    (in "listen" w.story)
      (+ "The card is lifting at one corner; you have not read it yet. "
         (card-place w))
    True
      (+ "Anwar's card is face up, but you have not read it yet. "
         (card-place w))))

(setv story-type
  (connected-story
    "Peep's Scoop and the Lost Word"
    road.id
    "A cart gives a sudden bang on Orchard Bank, and Noel nearly drops Peep's seed scoop. Across the road, Anwar has called something about it. Noel has brought the small gray scoop outside from home and holds it in his hand. A tray and an open bag are beside him. Anwar's card lies on the tray, lifting at one corner in the wind from the cart."
    "Help Noel and Anwar get a useful reply past the noise, then leave the scoop where Noel chooses."
    {"tray-finish" #("scoop-on-tray" "The scoop and the card stay on the tray beside Noel.")
     "bag-finish" #("scoop-in-bag" "The scoop and the card stay inside the open bag beside Noel.")}
    #((Beat "listen" "listen-across" noel.id
       "The cart rattles between Noel and Anwar. ‘Did he say stay?’ Noel asks. ‘I thought he wanted me to stay here with the scoop.’ Anwar raises a hand, but another bang covers his next words. The corner of his card taps against the tray. Noel keeps his hand around the scoop and looks toward you, waiting for a better way to hear."
       "Noel heard part of Anwar's call, but not the word clearly."
       :pattern "listen across the road with ?thing")

      (Beat "read-card" "read-road-card" card
       "You lean over the tray. In Anwar's hand the card says, ‘Tray or bag?’ Before you can show Noel, a gust lifts the card clean off the tray. It turns once and lands on a dry patch by the curb. ‘Oh!’ says Noel. He keeps hold of the scoop; the empty tray gives a little rattle as the cart passes."
       "The card showed the two words, then fell onto the dry patch."
       :after #("listen") :reveal #(#(card patch))
       :pattern "read ?thing for the words")

      (Beat "lift-card" "lift-road-card" card
       "You lift the card from the patch and hold it where the wind can't catch it. The words are still clear. Noel bends to see, then waits for you to bring it nearer rather than reaching over the scoop. The cart is still between him and Anwar. Its wheels give a last clatter, and someone on the far side calls out again."
       "You lifted Anwar's card from the patch."
       :after #("read-card") :reveal #(#(card "pack"))
       :pattern "lift ?thing from the ground")

      (Beat "show-card" "show-road-card" noel.id
       "You show Noel the card. He reads it twice, then laughs at himself. ‘Tray, not stay! I was about to stand here until Anwar came back.’ He looks across at his neighbor. ‘Please tell him to wait while I choose. I don't want him reaching for the scoop on a guess.’ You keep the card ready to carry with the reply."
       "Noel understood the written question and asked you to carry a reply."
       :after #("lift-card") :carry #(card)
       :pattern "show the road card to ?thing")

      (Beat "carry-reply" "carry-road-reply" anwar.id
       "You step around the cart and give Anwar the card. ‘Noel says please wait while he chooses,’ you tell him. Anwar lets out a breath. ‘I asked where he wanted it, not whether he wanted to stay! I'm glad you came round. I couldn't hear his answer at all.’ He holds the card and leaves the scoop to Noel."
       "Anwar received Noel's reply and holds the card."
       :after #("show-card") :carry #(card)
       :reveal #(#(card anwar.id))
       :pattern "carry the reply to ?thing")

      (Beat "compare" "compare-road-places" noel.id
       "Noel looks at the two places. ‘The tray lets me see the scoop while I finish here. The bag will keep it with my things until I go home.’ Anwar comes round the cart, still holding his card. ‘Either is fine by me,’ he says. Noel turns to you. ‘Which would you choose? I'll move it myself once I've decided.’"
       "Noel compared the tray and the bag."
       :after #("carry-reply")
       :pattern "compare the places with ?thing")

      (Beat "tray-choice" "offer-tray" noel.id
       "You suggest the tray. Noel looks at its broad, clear surface and nods. ‘Yes. I want to see the scoop while we talk.’ He still holds it; he has not set it down. Anwar stands beside him with the card. ‘I'll keep this out of your way,’ he says, lifting the card a little above the edge of the tray."
       "Noel chose the tray without moving the scoop."
       :after #("compare") :group "scoop-place"
       :pattern "offer the tray to ?thing")

      (Beat "tray-place" "rest-scoop-tray" noel.id
       "Noel lowers the scoop onto the tray, its oval bowl facing up. Tin makes a small, clear sound against the surface. He takes his hand away and the scoop stays where he set it. ‘There,’ he says. ‘I can see the whole thing.’ Anwar keeps the card in his hand, and the open bag remains beside the tray."
       "Noel set his scoop on the tray."
       :after #("tray-choice") :reveal #(#(scoop.id tray))
       :pattern "rest the scoop on the tray with ?thing")

      (Beat "tray-card" "return-card-tray" anwar.id
       "You point to the clear end of the tray. Anwar lays his card there, beside the scoop rather than under it. The two written words face up. ‘Now I can read what I meant to say,’ he says, with a quick smile. Noel turns the tray a little so the card is away from the wind coming around the cart."
       "Anwar placed the card beside the scoop on the tray."
       :after #("tray-place") :reveal #(#(card tray))
       :pattern "return the card to the tray with ?thing")

      (Beat "tray-finish" "finish-by-tray" noel.id
       "Noel looks down at the scoop and the card. ‘That tiny word made a big difference,’ he says. Anwar gives the cart a look and answers, ‘Next time I'll come round it first.’ They have room to talk now. Noel leaves the scoop on the tray while he and Anwar finish their conversation; the card remains beside it."
       "Noel left the scoop visible on the tray."
       :after #("tray-card")
       :pattern "finish beside the tray with ?thing")

      (Beat "bag-choice" "offer-bag" noel.id
       "You suggest the bag. Noel opens its mouth a little wider and nods. ‘Yes. I want the scoop with my things when I go home.’ He still holds the scoop; it has not gone into the bag yet. Anwar watches with the card in his hand. ‘There's room for that as well, if you want it,’ he says."
       "Noel chose the bag without moving the scoop."
       :after #("compare") :group "scoop-place"
       :pattern "offer the bag to ?thing")

      (Beat "bag-place" "tuck-scoop-bag" noel.id
       "Noel lowers the scoop into the open bag and lets it rest at the bottom. The gray bowl is still visible through the wide opening. He takes his hand away. ‘It won't slide off a tray in there,’ he says. Anwar holds the card above the opening, waiting for Noel to say whether he wants that tucked in too."
       "Noel placed his scoop inside the open bag."
       :after #("bag-choice") :reveal #(#(scoop.id bag))
       :pattern "tuck the scoop in the bag with ?thing")

      (Beat "bag-card" "slide-card-bag" anwar.id
       "Noel says he would like the card, so you point out a clear side of the bag. Anwar slides it in beside the scoop, with the words facing the opening. ‘I nearly lost it to the wind once,’ he says. ‘I won't leave it on the edge again.’ The bag stays open, and both the card and scoop can be seen inside."
       "Anwar placed the card beside the scoop inside the bag."
       :after #("bag-place") :reveal #(#(card bag))
       :pattern "slide the card into the bag with ?thing")

      (Beat "bag-finish" "finish-by-bag" noel.id
       "Noel looks into the open bag. ‘I'll take that home with my things when I'm ready,’ he says. Anwar gives the cart a look and answers, ‘Next time I'll come round it first.’ They have room to talk now. Noel leaves the scoop in the bag while he and Anwar finish their conversation; the card remains beside it."
       "Noel left the scoop visible inside the open bag."
       :after #("bag-card")
       :pattern "finish beside the bag with ?thing")

      (Beat "peep-talk" "ask-about-peep" noel.id
       "‘Peep is my finch,’ Noel says. ‘It likes seed, and this is its scoop.’ His face grows softer. ‘I brought the scoop out while I was getting my things together. Peep is at home; I didn't bring it into all this noise.’ He listens to a wheel clack against the road and gives a small shake of his head."
       "Noel spoke about Peep and its scoop."
       :pattern "ask ?thing about peep")

      (Beat "earlier-talk" "ask-earlier-words" anwar.id
       "Anwar holds up a finger. ‘I said tray. I didn't say stay.’ He laughs, but not at Noel. ‘From my side I couldn't hear what he said back, either. That cart made a wall of sound.’ He glances toward Noel. ‘I was going to call again, but you came round with an answer I could actually hear.’"
       "Anwar described what he said and what he could not hear."
       :after #("carry-reply")
       :pattern "ask ?thing about the earlier words")

      (Beat "scoop-talk" "ask-scoop-detail" noel.id
       "Noel makes an oval with his finger. ‘It's small and light, with a round edge. The tin doesn't shine much.’ He smiles. ‘It fits my hand well. I use it to feed Peep, and I like to know where it is when I put my things away.’ He does not reach for it while he speaks."
       "Noel described Peep's small tin scoop."
       :pattern "ask ?thing about the scoop")

      (Beat "road-talk" "ask-road-noise" anwar.id
       "‘The road is usually quiet enough for a hello,’ Anwar says. ‘That cart arrived just as I called, and the sound went straight over my words.’ He moves his head to look around it. ‘A few steps made more difference than shouting. Once you were on this side, I could hear the whole reply.’"
       "Anwar explained why the reply needed to come around the cart."
       :after #("carry-reply")
       :pattern "ask ?thing about the road")

      (Beat "card-talk" "ask-card-words" anwar.id
       "‘I wrote the two places because I thought Noel might want to point,’ Anwar says. ‘Then the cart came along and I tried calling instead.’ He gives you a sideways smile. ‘The card made the question clear after all, though it took a trip to the curb first. I'm glad the writing stayed dry.’"
       "Anwar explained why he wrote the two places."
       :after #("carry-reply")
       :pattern "ask ?thing about the card")

      (Beat "shelf-talk" "ask-shelf-home" noel.id
       "‘The scoop has a shelf at home,’ Noel says. ‘I know where to find it there when Peep needs feeding.’ He looks toward the home along the road. ‘I brought it out with my things today. I'll take it back inside later; for now I'm glad we can settle where it should rest out here.’"
       "Noel described the scoop's shelf at home."
       :pattern "ask ?thing about the shelf")

      (Beat "places-talk" "ask-two-places" anwar.id
       "Anwar holds his hands apart. ‘The tray is open and flat. The bag has sides, but its top is open too.’ He looks at Noel. ‘I offered both because I didn't know which he wanted. It's his scoop.’ A wheel gives another little clack. ‘And this time I waited for an answer I could hear.’"
       "Anwar explained his offer of two places."
       :after #("carry-reply")
       :pattern "ask ?thing about the two places"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {noel.id road.id anwar.id road.id}
    :props {scoop.id noel.id tray road.id bag road.id patch road.id
            card tray cart road.id}
    :local {tray (Entity "feature" "the road tray" #("tray" "road tray")
                   "A broad tray with room for a small scoop and a card.")
            bag (Entity "feature" "the open bag" #("bag" "open bag")
                  "A bag with a wide open top.")
            patch (Entity "feature" "the dry patch" #("patch" "dry patch")
                    "A dry patch beside the curb.")
            card (Entity "feature" "the road card" #("card" "road card")
                   "A small card with writing on one side.")
            cart (Entity "feature" "the noisy cart" #("cart" "noisy cart")
                   "A large cart between the two sides of the road.")}
    :fixtures [scoop.id tray bag patch card cart]
    :open-holders {tray "on" bag "in" patch "on"}
    :aliases {noel.id #("noel") anwar.id #("anwar")
              scoop.id #("scoop" "seed scoop")}
    :answers {"where is peeps seed scoop" scoop-place
              "where is the road card" card-place
              "what did noel hear" heard-state
              "what reply reached anwar" reply-state
              "what has noel chosen" choice-state
              "what happened to the card" card-story}
    :village v))

(setv card-question #("where is the road card")
      scoop-question #("where is peeps seed scoop")
      common
        (+ #("listen across the road with noel")
           card-question
           #("read road card for the words")
           card-question
           #("lift road card from the ground")
           card-question
           #("show the road card to noel kim"
             "carry the reply to anwar hess")
           card-question
           #("compare the places with noel")
           scoop-question)
      tray-route
        (+ #("offer the tray to noel")
           scoop-question
           #("rest the scoop on the tray with noel")
           scoop-question card-question
           #("return the card to the tray with anwar")
           card-question
           #("finish beside the tray with noel"))
      bag-route
        (+ #("offer the bag to noel")
           scoop-question
           #("tuck the scoop in the bag with noel")
           scoop-question card-question
           #("slide the card into the bag with anwar")
           card-question
           #("finish beside the bag with noel"))
      walkthroughs
        {"tray-finish" (+ common tray-route)
         "bag-finish" (+ common bag-route)}
      optional-walkthroughs
        {"tray-finish"
           (+ common
              #("ask noel about peep"
                "ask anwar about the earlier words"
                "ask noel about the scoop"
                "ask anwar about the road"
                "ask anwar about the card"
                "ask noel about the shelf"
                "ask anwar about the two places")
              tray-route)
         "bag-finish"
           (+ common
              #("ask noel about peep"
                "ask anwar about the earlier words"
                "ask noel about the scoop"
                "ask anwar about the road"
                "ask anwar about the card"
                "ask noel about the shelf"
                "ask anwar about the two places")
              bag-route)} )
