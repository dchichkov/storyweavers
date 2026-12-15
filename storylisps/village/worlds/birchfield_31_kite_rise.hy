"Edna and the Wind Shop on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "birchfield-31-kite-rise")
      road (v.fact "kite-rise")
      edna (v.fact "edna-marsh")
      tess (v.fact "tess-lark")
      loan (v.fact "birch-tool-loan"))

(assert (= (get home.fields "access") "family"))
(assert (in edna.id (home.targets "residents")))
(assert (= (road.attribute "access") "open"))
(assert (= (get tess.fields "role") "tailor"))
(assert (loan.allowed? "manage" tess.id))

(setv entry-room road.id
      anchor-facts #("birchfield-31-kite-rise" "kite-rise" "edna-marsh"
                     "tess-lark" "birch-tool-loan")
      captain "wind-shop-captain"
      parcel "wind-shop-parcel"
      mat "wind-shop-mat"
      crate "wind-shop-crate"
      wedge "wind-shop-wedge"
      boat "wind-shop-boat"
      sign "wind-shop-sign")

(defn parcel-place [w] (at-item w parcel))
(defn wedge-place [w] (at-item w wedge))
(defn boat-place [w] (at-item w boat))
(defn sign-place [w] (at-item w sign))

(defn shop-plan [w]
  (cond
    (in "counter-end" w.story) "The counter shop is open. The parcel and sign are on the crate."
    (in "counter-sign" w.story) "The sign and parcel are on the crate; the counter shop is nearly ready."
    (in "counter-parcel" w.story) "The parcel is on the crate. The sign is still with the captain."
    (in "counter-wedge" w.story) "The wedge is on the crate, but the parcel is still on the mat."
    (in "choose-counter" w.story) "The captain chose the counter shop. Nothing has moved for that choice yet."
    (in "boat-end" w.story) "The traveling shop is open. The parcel and sign are in the boat."
    (in "boat-sign" w.story) "The sign and parcel are in the boat; the traveling shop is nearly ready."
    (in "boat-parcel" w.story) "The parcel is in the boat. The sign is still with the captain."
    (in "boat-open" w.story) "The boat is open on the street, but the parcel is still on the mat."
    (in "choose-boat" w.story) "The captain chose the traveling shop. Nothing has moved for that choice yet."
    (in "invite" w.story) "The captain has offered a counter shop or a traveling shop. The choice is still yours."
    True "The captain is making a shop, but has not yet offered you the choice."))

(defn high-edge [w]
  (cond
    (in "test-edge" w.story) "You tried the parcel on the high edge. It slipped, and you caught it on the mat."
    (in "suggest-high" w.story) "You suggested the high edge. The captain did not agree; you have not tested it yet."
    True "Nobody has suggested the high edge yet."))

(defn edna-saw [w]
  (cond
    (in "test-edge" w.story) "Edna saw the parcel slip from the high edge onto the mat. That was before the shop was set up."
    (in "suggest-high" w.story) "Edna heard the suggestion. The parcel has not yet been tried on the edge."
    True "Edna is beside the street and has seen the parcel on the paving."))

(setv story-type
  (connected-story
    "Edna and the Wind Shop"
    road.id
    "A paper parcel darts across the paving and stops against your shoe. A child in a paper hat calls, ‘Don't let the wind shop get away!’ Edna Marsh laughs outside 31 Kite Rise. Her neighbour Tess Lark is beside her, looking at a low wooden crate. The child, who calls themselves Captain Pebble, holds out an empty hand and waits for you to join the game."
    "Help the captain make a wind shop that Edna can visit."
    {"counter-end" #("counter-shop" "The wind shop stays on its low counter, with the parcel and sign in sight.")
     "boat-end" #("travelling-shop" "The wind shop is ready to travel, with the parcel and sign in the little boat.")}

    #((Beat "greet-captain" "greet-captain" captain
       "‘I'm Captain Pebble, and that is my last parcel of wind,’ the child says. ‘It got away before I had a shop.’ The parcel is a small folded piece of paper; it rests on the paving by your shoe. Edna wants to be the first customer. Tess looks at the crate and says a shop will need somewhere for its stock."
       "The captain invited you into the wind shop game."
       :pattern "greet ?thing at the shop")

      (Beat "suggest-high" "suggest-high" captain
       "You suggest using the highest edge of the crate as a fine tall counter. The captain shakes their paper hat. ‘No. Edna has to see what she's buying, and I want to see it too.’ Edna bends a little, then smiles. ‘I like a shop I can look into without guessing.’ Tess studies the edge, which slopes toward the street."
       "The captain did not agree with the high counter idea."
       :after #("greet-captain")
       :pattern "suggest a tall shop to ?thing")

      (Beat "test-edge" "test-edge" tess.id
       "‘Let's see what that edge does,’ Tess says. You lift the parcel and set it on the high edge. It slips at once. You catch it on the little mat beside the crate, where it stays. Tess had thought the edge was flatter than it was. ‘I was wrong about that,’ she says. The captain taps the mat. ‘My wind has landed!’"
       "The high edge failed; the parcel landed on the mat."
       :after #("suggest-high")
       :reveal #(#(parcel mat))
       :pattern "test the high edge with ?thing")

      (Beat "hear-tess" "hear-tess" tess.id
       "Tess runs a finger along the crate's low top, away from the sloping edge. ‘A little stop here would keep the parcel from sliding. There's a wedge we can use.’ She points to a small wooden wedge on the paving. ‘Or Captain Pebble's boat could be the shop. It would hold the parcel in its middle.’ Captain Pebble's eyes open wide at that."
       "Tess found two places for the parcel."
       :after #("test-edge")
       :pattern "hear the two ideas from ?thing")

      (Beat "hear-edna" "hear-edna" edna.id
       "Edna looks from the mat to the crate. ‘I'd like to read the sign as well as buy the wind,’ she says. ‘A counter could stay here while I take my time. A boat could bring the shop to me.’ She gives the captain a small bow. ‘Either way, I hope you have something for a very slow customer.’"
       "Edna asked for a shop whose sign she can read."
       :after #("hear-tess")
       :pattern "hear the customers wish from ?thing")

      (Beat "invite" "invite" captain
       "The captain pulls a small card from a pocket and shows you the words WIND SHOP. ‘You can be my helper. Will we make a counter shop, or a shop that travels in my boat?’ They tuck the card back into their hand. The parcel remains on the mat. ‘You choose this time. I want to make the shop with you.’"
       "The captain gave you the choice of shop."
       :after #("hear-edna")
       :pattern "accept the shop choice from ?thing")

      (Beat "choose-counter" "choose-counter" captain
       "‘Let's make the counter shop,’ you say. The captain considers the crate, then nods. ‘Edna can come to us, and I can stand beside the stock.’ Tess points to the wedge again; it will make a stop on the low top. The captain keeps hold of the sign. The parcel is still on the mat, and the wedge is still on the paving."
       "You chose the counter shop; nothing moved yet."
       :after #("invite") :group "shop-choice"
       :pattern "choose the counter shop with ?thing")

      (Beat "counter-wedge" "counter-wedge" tess.id
       "At Tess's suggestion, you lift the wedge from the paving and set it on the crate's low top, with its broad side toward the parcel's place. Tess presses it with a finger. ‘There. The paper can rest against that, not against the sloping edge.’ The captain leans over to see. The parcel remains on the mat for now."
       "You set the wedge on the crate as a stop."
       :after #("choose-counter")
       :reveal #(#(wedge crate))
       :pattern "set the counter stop with ?thing")

      (Beat "counter-parcel" "counter-parcel" captain
       "The captain points to the space beside the wedge. You pick up the paper parcel from the mat and place it on the crate, with one folded end against the stop. It stays there. ‘The wind is waiting for a customer,’ the captain says in a deep voice. Edna comes closer and can see the little folds from where she stands."
       "You moved the parcel from the mat to the crate."
       :after #("counter-wedge")
       :reveal #(#(parcel crate))
       :pattern "display the parcel with ?thing")

      (Beat "counter-sign" "counter-sign" captain
       "The captain hands you the WIND SHOP card. You set it on the crate beside the parcel, where the letters face Edna. The captain crouches to look from the other side, then turns the card a little toward the street. ‘Now even a very slow customer can find us.’ Edna reads the words aloud, giving each one an important voice."
       "The sign moved from Captain Pebble's hand to the crate."
       :after #("counter-parcel")
       :reveal #(#(sign crate))
       :pattern "show the counter sign with ?thing")

      (Beat "counter-end" "counter-end" edna.id
       "Edna steps up to the crate. ‘I'd like a little wind for my walk, please.’ The captain holds out an empty palm. Edna gives it one careful tap, and the captain makes a soft rushing sound. Tess joins in with a much louder one, and all three laugh. The paper parcel stays against the wedge; Edna can still read the sign beside it."
       "Edna visited the counter shop."
       :after #("counter-sign")
       :pattern "welcome the counter customer with ?thing")

      (Beat "choose-boat" "choose-boat" captain
       "‘Let's make the traveling shop,’ you say. The captain gives a quick bow. ‘Then we can bring it right to Edna!’ They touch the folded cardboard boat in their hand but do not open it yet. Tess offers to make room on the paving. The sign is still in Captain Pebble's hand, and the parcel is still on the mat."
       "You chose the traveling shop; nothing moved yet."
       :after #("invite") :group "shop-choice"
       :pattern "choose the travelling shop with ?thing")

      (Beat "boat-open" "boat-open" captain
       "The captain opens the cardboard boat and passes it to you. You place it on the paving beside the mat, with its pointed ends clear of the crate. Its middle makes a shallow space for the parcel. ‘It doesn't need real water,’ the captain says. ‘We'll carry it across the street of the world.’ Tess makes a low sound like a boat's toot."
       "The boat moved from Captain Pebble's hand to the street."
       :after #("choose-boat")
       :reveal #(#(boat road.id))
       :pattern "open the shop boat with ?thing")

      (Beat "boat-parcel" "boat-parcel" captain
       "You lift the parcel off the mat and lower it into the middle of the boat. The captain holds one end steady until you let go. The folded paper fits between the cardboard sides and stays in sight. ‘One parcel aboard,’ they say. Edna bends to see it, then asks whether this boat has a breeze for sale as well as a wind."
       "You moved the parcel from the mat into the boat."
       :after #("boat-open")
       :reveal #(#(parcel boat))
       :pattern "load the parcel with ?thing")

      (Beat "boat-sign" "boat-sign" captain
       "The captain gives you the WIND SHOP card. You place it in the boat beside the parcel, with the words facing up. There is just enough room for both. Tess reads the card in a low, important voice, as if calling across a harbor. The captain answers, ‘Yes, we're open!’ Edna laughs and looks down at the little shop."
       "The sign moved from Captain Pebble's hand into the boat."
       :after #("boat-parcel")
       :reveal #(#(sign boat))
       :pattern "show the boat sign with ?thing")

      (Beat "boat-end" "boat-end" edna.id
       "Edna crouches beside the boat. ‘A breeze, please, for a short walk.’ The captain gives a gentle puff across their own hand and offers it to her. Edna closes her fingers around the pretend breeze. ‘Just right,’ she says. The boat remains on the paving with its parcel and sign inside, ready for the captain to carry when the shop travels on."
       "Edna visited the traveling shop."
       :after #("boat-sign")
       :pattern "welcome the boat customer with ?thing")

      (Beat "ask-price" "ask-price" captain
       "‘What does wind cost?’ you ask. The captain holds up one finger. ‘One good sound. It can be a whistle, or a laugh, or a very small tap.’ Edna taps her boot on the paving to try it. The captain listens with great care. ‘That one will buy a breeze. A wind takes two taps, because there's more of it.’"
       "The captain named a pretend price for wind."
       :after #("invite")
       :pattern "ask ?thing about the price")

      (Beat "ask-house" "ask-house" edna.id
       "Edna points back toward the cream trim and brick wall of 31 Kite Rise. ‘That's my home. I was glad to come out and find a shop so close.’ She looks at Captain Pebble's paper hat. ‘I don't usually buy wind on my way along the street. I hope this one is better than the kind that takes my hat.’"
       "Edna spoke about finding the shop near her home."
       :after #("invite")
       :pattern "ask ?thing about her home")

      (Beat "ask-tess-work" "ask-tess-work" tess.id
       "Tess says she is a tailor, and that she also helps manage Birch Tool Loan further along Kite Rise. ‘Cloth and tools both like a steady place to rest,’ she says. She glances at the crate. ‘I still managed to mistake that sloping edge for a flat one. It's a good thing Captain Pebble's wind is made of paper, and you caught it.’"
       "Tess spoke about her work and her mistake."
       :after #("invite")
       :pattern "ask ?thing about her work")

      (Beat "ask-fall" "ask-fall" edna.id
       "‘I saw the parcel slide when you tried the high edge,’ Edna says. She shows the short path it took with one finger. ‘You caught it on the mat before it could go further.’ The captain makes a falling sound, then a very small bump. Edna copies the bump with her boot. ‘That's just how it sounded to me.’"
       "Edna described the earlier fall."
       :after #("invite")
       :pattern "ask ?thing about the fall")

      (Beat "ask-sound" "ask-sound" captain
       "You ask the captain what a parcel of wind sounds like. They cup both hands and blow through a narrow gap. A soft rush comes out, followed by a squeak. Tess tries it and makes only the squeak. ‘That's the door of the shop,’ the captain says. Edna gives a small knock on her own palm, and the captain calls, ‘Come in!’"
       "The captain showed you the sound of the pretend wind."
       :after #("invite")
       :pattern "ask ?thing for a wind sound"))

    :rooms [road.id home.id loan.id]
    :closed [home.id loan.id]
    :cast {edna.id road.id tess.id road.id captain road.id}
    :props {parcel road.id mat road.id crate road.id wedge road.id
            boat captain sign captain}
    :local {captain (Entity "person" "Captain Pebble" #("captain" "pebble")
                     "A child in a paper hat, playing at running a wind shop.")
            parcel (Entity "feature" "the paper parcel" #("parcel")
                    "A small piece of paper folded into a parcel of pretend wind.")
            mat (Entity "feature" "the little mat" #("mat")
                 "A little mat on the paving beside the crate.")
            crate (Entity "feature" "the wooden crate" #("crate")
                   "A low wooden crate with a broad top and a sloping high edge.")
            wedge (Entity "feature" "the wooden wedge" #("wedge")
                   "A small wooden wedge with a broad side.")
            boat (Entity "feature" "the cardboard boat" #("boat")
                  "A small cardboard boat that can fold.")
            sign (Entity "feature" "the shop sign" #("sign" "card")
                  "A small card with WIND SHOP written on it.")}
    :fixtures [parcel mat crate wedge boat sign]
    :open-holders {mat "on" crate "on" boat "in"}
    :aliases {edna.id #("edna") tess.id #("tess")}
    :answers {"where is the parcel" parcel-place
              "where is the wedge" wedge-place
              "where is the boat" boat-place
              "where is the sign" sign-place
              "what is the shop plan" shop-plan
              "what happened to the high edge" high-edge
              "what did edna see" edna-saw}
    :village v))

(setv common
  #("greet captain at the shop"
    "suggest a tall shop to captain"
    "where is the parcel"
    "test the high edge with tess"
    "where is the parcel"
    "hear the two ideas from tess"
    "hear the customers wish from edna"
    "accept the shop choice from captain"))

(setv counter-route
  #("choose the counter shop with captain"
    "where is the wedge"
    "set the counter stop with tess"
    "where is the wedge"
    "where is the parcel"
    "display the parcel with captain"
    "where is the parcel"
    "where is the sign"
    "show the counter sign with captain"
    "where is the sign"
    "welcome the counter customer with edna"))

(setv boat-route
  #("choose the travelling shop with captain"
    "where is the boat"
    "open the shop boat with captain"
    "where is the boat"
    "where is the parcel"
    "load the parcel with captain"
    "where is the parcel"
    "where is the sign"
    "show the boat sign with captain"
    "where is the sign"
    "welcome the boat customer with edna"))

(setv walkthroughs
  {"counter-end" (+ common counter-route)
   "boat-end" (+ common boat-route)})

(setv optional-walkthroughs
  {"counter-end"
   (+ common #("ask captain about the price"
               "ask edna about her home"
               "ask tess about her work"
               "ask edna about the fall"
               "ask captain for a wind sound")
      counter-route)
   "boat-end"
   (+ common #("ask captain for a wind sound"
               "ask edna about the fall"
               "ask tess about her work"
               "ask edna about her home"
               "ask captain about the price")
      boat-route)})
