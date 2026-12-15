"An arrow gives Ivy's shop two possible places."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "ivy-amin-cloth-bag")
      ivy (v.fact "ivy-amin")
      lena (v.fact "lena-amin")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      mat "ivy-arrow-mat"
      counter "ivy-arrow-counter"
      tray "ivy-arrow-tray"
      card "ivy-arrow-card")

(assert (= (bag.one "owner") ivy.id))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "use") "shop")
             (bag.allowed? "shift" ivy.id)
             (bag.allowed? "lend" ivy.id)))
(assert (and (= (get ivy.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))))

(setv entry-room road.id
      anchor-facts #("ivy-amin-cloth-bag" "ivy-amin" "lena-amin"
                     "hal-amin" "fernwick-21-fern-road" "fern-road"))

(defn bag-place [w] (at-item w bag.id))
(defn card-place [w] (at-item w card))

(defn card-memory [w]
  (cond
    (in "read-card" w.story)
      "You saw a blue arrow pointing to a little boat. A brown dot was beside a shop."
    (in "show-card" w.story)
      "The card is open now. You can read it before Lena folds it."
    True
      "You haven't seen what is on Lena's card yet."))

(defn lena-guess [w]
  (cond
    (in "read-card" w.story)
      "Lena first took the brown dot for the destination. The arrow points to the boat instead."
    (in "show-card" w.story)
      "Lena thinks the brown dot is the destination. The open card can be checked."
    True
      "Lena hasn't shown you her guess yet."))

(defn shop-plan [w]
  (cond
    (in "boat-move" w.story)
      "Ivy's bag is on the boat tray. In the game, her shop is going on a journey."
    (in "shop-move" w.story)
      "Ivy's bag is on the shop counter. In the game, her shop is staying on the road."
    (in "choose-boat" w.story)
      "You chose the journey. Ivy hasn't moved the bag to the boat tray yet."
    (in "choose-shop" w.story)
      "You chose the shop on the road. Ivy hasn't moved the bag to the counter yet."
    (in "consider" w.story)
      "Ivy is waiting for you to choose between the counter and the boat tray."
    True
      "Ivy wants her bag to be a shop. She hasn't asked you to choose its place yet."))

(defn bag-consent [w]
  (if (in "open-shop" w.story)
    "Ivy offered to move her own bag for the game. She hasn't lent it to you."
    "Ivy has her own bag. She hasn't lent it to you."))

(setv story-type
  (connected-story
    "Ivy's Shop and the Blue Arrow"
    road.id
    "A card flies out of Lena's hand and catches against her sleeve. ‘The shop is going the wrong way!’ she cries. Ivy holds a small brown cloth bag close and says, ‘My shop doesn't have legs.’ Hal sets a low mat, a counter and a shallow tray beside them on Fern Road. Ivy wants you to play, but first she wants her shop to have a place."
    "Help Ivy make a place for her shop, then decide whether it stays by the road or travels by boat."
    {"shop-end" #("shop-by-road" "Ivy's shop is open on the little counter.")
     "boat-end" #("shop-afloat" "Ivy's shop is aboard the little boat tray.")}
    #(
      (Beat "catch-shop" "catch-shop" ivy.id
        "Ivy presses the bag against her coat and gives you a quick, bright smile. ‘You're the customer. No, you're the one who knows where the shop goes.’ Lena catches the card before it falls and holds it close. Hal says there is room for a game beside the path. Ivy points at the mat but keeps the bag in her arms."
        "Ivy gave the visitor a part in her game."
        :pattern "catch the shop with ?thing")

      (Beat "make-room" "make-room" hal.id
        "Hal moves his boot aside so the little mat has a clear edge. ‘A counter for a shop, a tray for a boat,’ he says softly. Lena likes the boat best; Ivy likes the word shop. Hal doesn't choose between them. He asks Ivy where she would like to start, and she points again at the mat."
        "Hal made room for Ivy to start her game."
        :after #("catch-shop") :pattern "make room with ?thing")

      (Beat "open-shop" "open-shop" ivy.id
        "At your invitation Ivy carries her bag the short distance to the mat and sets it down. The brown cloth makes a soft sound against the mat. ‘There,’ she says. ‘It's a shop waiting to open.’ She offers to move it again when you have chosen a place. She keeps the choice of lending her bag to herself."
        "Ivy moved her bag from her arms to the mat."
        :after #("make-room") :reveal #(#(bag.id mat))
        :pattern "start the shop with ?thing")

      (Beat "show-card" "show-card" lena.id
        "Lena opens her card on the little counter. ‘The brown dot means the shop must stay here,’ she says. Then she turns the card round and stops. A blue arrow and two tiny drawings face you. ‘Oh. I may have read that the wrong way up.’ Ivy leans close, and Hal holds his breath for a moment."
        "Lena showed the card and questioned her first guess."
        :after #("open-shop") :reveal #(#(card counter))
        :pattern "show the directions with ?thing")

      (Beat "read-card" "read-card" card
        "The blue arrow points to a little boat. A brown dot sits beside a separate drawing of a shop. Lena traces the arrow in the air, without covering the card. ‘I thought the dot was where we had to go,’ she says. ‘It's the shop, not the end of the arrow.’ Ivy says, ‘A shop can go in a boat!’"
        "The visitor saw the arrow point to the boat."
        :after #("show-card") :pattern "read ?thing")

      (Beat "fold-card" "fold-card" lena.id
        "Lena folds the card small and keeps it in her hand. ‘I wanted the shop to travel,’ she says, ‘but I shouldn't have said the dot told us to stay.’ Hal smiles at her. Ivy is interested in both drawings now. The card is no longer open on the counter; the decision is not written for you."
        "Lena folded and held her card after the visitor read it."
        :after #("read-card") :reveal #(#(card lena.id))
        :pattern "fold the directions with ?thing")

      (Beat "consider" "consider" ivy.id
        "Ivy looks from the counter to the tray. ‘The customer can come to my shop here,’ she says. ‘Or my shop can go to the customer in a boat.’ Lena asks for the boat, while Hal says a shop on the road would be easy to find. Ivy gives you the choice. Her bag remains on the mat for now."
        "Ivy gave the visitor two places to choose from."
        :after #("fold-card") :pattern "weigh the places with ?thing")

      (Beat "ivy-goods" "ivy-goods" ivy.id
        "‘What does your shop sell?’ you ask. Ivy holds out an empty hand. ‘Warm buns. But only pretend ones, so you don't have to eat them.’ She counts one, then another, with a finger against her palm. ‘And a very small bell for a very big boat.’ She laughs at the size of the bell she has made with her hands."
        "Ivy named the pretend things in her shop."
        :after #("open-shop") :pattern "ask ?thing about the pretend goods")

      (Beat "hal-customer" "hal-customer" hal.id
        "Hal makes his voice deep. ‘I'd like a bun, please.’ Ivy says the bun costs one song. He hums two notes, both rather low, and she says that is enough for two buns. ‘A fair price,’ he says, and puts the pretend food carefully in his pocket. Lena asks whether a boat can pay in songs too."
        "Hal became a customer in Ivy's game."
        :after #("open-shop") :pattern "offer a song to ?thing")

      (Beat "lena-arrow" "lena-arrow" lena.id
        "Lena remembers the card as it lay open. ‘The point was next to the boat, and the dot was next to the shop. I looked at the dot first and made a whole story from it.’ She raises her shoulders a little. ‘The boat is still my favorite, even if the card doesn't get to choose for us.’"
        "Lena explained her earlier mistake and her wish."
        :after #("fold-card") :pattern "ask ?thing about her arrow")

      (Beat "counter-sound" "counter-sound" hal.id
        "Hal taps a finger against the little counter: tap, tap. ‘That can be the shop bell if Ivy wants one,’ he says. Ivy answers with a much louder ‘Clink!’ Lena laughs and tries a very small clink of her own. The three sounds are different enough that Ivy says she could tell her customers apart with her eyes shut."
        "Hal and the children found a sound for the shop."
        :after #("open-shop") :pattern "sound the bell with ?thing")

      (Beat "boat-sound" "boat-sound" lena.id
        "Lena cups her hands around her mouth and makes a low boat sound. Ivy makes a higher one, then a still higher one, until Hal covers one ear and grins. ‘That's a very little boat with a very big voice,’ he says. Lena agrees that a quiet boat might be able to hear its customers better."
        "Lena gave the pretend boat a sound."
        :after #("open-shop") :pattern "sound the boat with ?thing")

      (Beat "ivy-bag" "ivy-bag" ivy.id
        "Ivy shows you how she likes to hold the bag by its firm grip. ‘It's mine,’ she says, ‘and I can move it for our game.’ She rubs a thumb against the gray trim. ‘The shop is brown outside. Inside it can be any color.’ She has a different color ready each time you ask."
        "Ivy described her bag and her part in moving it."
        :after #("catch-shop") :pattern "ask ?thing about her bag")

      (Beat "hal-places" "hal-places" hal.id
        "Hal points out the two little places Ivy has made into parts of the game. ‘The counter can be a shop on the road. The tray can be a boat with a shop aboard.’ He lowers his hand. ‘A drawing gave Lena an idea, but Ivy asked you to choose. I'm interested to see what you'll do.’"
        "Hal described the two possible places without choosing."
        :after #("consider") :pattern "compare the places with ?thing")

      (Beat "choose-shop" "choose-shop" ivy.id
        "You choose the shop on the road. Ivy nods, then calls, ‘Customers this way!’ Lena looks at the boat tray and gives it a little wave. ‘Maybe another day,’ she says. Hal asks Ivy whether she is ready to move her shop. She says yes, but waits for your signal; the bag is still on the mat."
        "The visitor chose the counter; the bag has not moved."
        :after #("consider") :group "shop-place"
        :pattern "choose the roadside shop with ?thing")

      (Beat "shop-move" "shop-move" ivy.id
        "You give Ivy the signal. She takes hold of her bag and lifts it from the mat to the little counter. The gray trim rests along the edge. ‘Open!’ she calls. Lena comes round to the customer side and puts a pretend coin down. Ivy picks it up between two fingers and puts it in an imaginary till."
        "Ivy moved her bag from the mat to the counter."
        :after #("choose-shop") :reveal #(#(bag.id counter))
        :pattern "guide the shop to the counter with ?thing")

      (Beat "shop-sale" "shop-sale" lena.id
        "Lena asks for a bun that tastes of apples. Ivy says she has just the one, warm from her pretend oven. Lena takes it in both hands and blows on it. ‘That's a good shop,’ she says, taking a careful bite of air. Ivy tells her the next customer can have a bell, but only if they sing."
        "Lena bought a pretend bun at the shop beside the road."
        :after #("shop-move") :pattern "buy an apple bun from ?thing")

      (Beat "shop-end" "shop-end" ivy.id
        "Hal sings a short, crooked song and Ivy gives him a bell no bigger than his thumb. He rings it with a tiny movement. Ivy keeps her bag on the counter while another customer comes to mind. ‘You can come back for more buns,’ she tells you. Lena is already deciding what kind to ask for next."
        "Ivy kept the shop bag on the counter for her customers."
        :after #("shop-sale") :pattern "ring for a customer with ?thing")

      (Beat "choose-boat" "choose-boat" ivy.id
        "You choose the boat. Lena makes a low boat sound, and Ivy answers, ‘All aboard, buns and bells!’ Hal asks where the customers will stand. ‘At the next place,’ Ivy says at once. She is ready to move her bag, but waits for your signal. It is still on the mat, not yet on the tray."
        "The visitor chose the boat; the bag has not moved."
        :after #("consider") :group "shop-place"
        :pattern "choose the traveling shop with ?thing")

      (Beat "boat-move" "boat-move" ivy.id
        "You give Ivy the signal. She lifts her bag from the mat and sets it in the shallow tray. Its brown sides fill most of the little boat. Lena makes the boat sound again, more quietly this time. Ivy keeps one hand near the tray and calls, ‘The shop sails!’ Hal steps aside for an imaginary wave."
        "Ivy moved her bag from the mat to the boat tray."
        :after #("choose-boat") :reveal #(#(bag.id tray))
        :pattern "guide the shop aboard with ?thing")

      (Beat "boat-arrival" "boat-arrival" hal.id
        "Hal holds up a hand as if he is waiting on a distant shore. ‘One bell, please!’ Ivy says the shop has arrived and offers him an imaginary bell across the edge of the tray. Lena adds a soft splash. Hal takes the bell with great care and asks whether the boat has brought any buns as well."
        "Hal met the traveling shop at an imaginary shore."
        :after #("boat-move") :pattern "meet the boat with ?thing")

      (Beat "boat-end" "boat-end" ivy.id
        "‘Buns for everyone on the shore,’ Ivy says, and passes them out one by one. Lena catches hers with both hands. The bag stays in the tray, ready for the shop's next pretend crossing. Hal rings his tiny bell, and Ivy answers with her loudest boat sound. Lena tries to make a quieter one, but then laughs."
        "Ivy kept the shop bag aboard the boat tray."
        :after #("boat-arrival") :pattern "send the boat onward with ?thing")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ivy.id road.id lena.id road.id hal.id road.id}
    :props {bag.id ivy.id mat road.id counter road.id tray road.id card lena.id}
    :local {
      mat (Entity "feature" "the little mat" #("mat")
            "A little mat beside the path has room for Ivy's bag.")
      counter (Entity "feature" "the shop counter" #("counter")
            "A low counter makes a place for Ivy's pretend shop.")
      tray (Entity "feature" "the boat tray" #("tray" "boat")
            "A shallow tray can be a boat in the game.")
      card (Entity "feature" "the small card" #("card")
            "A blue arrow points to a drawn boat. A brown dot is beside a drawn shop.")}
    :fixtures [bag.id mat counter tray card]
    :open-holders {mat "on" counter "on" tray "in"}
    :aliases {ivy.id #("ivy") lena.id #("lena") hal.id #("hal")
              bag.id #("bag" "cloth bag")}
    :answers {
      "where is ivys bag" bag-place
      "where is the card" card-place
      "what did the card show" card-memory
      "what did lena guess" lena-guess
      "what is ivy planning" shop-plan
      "who can move the bag" bag-consent}
    :village v))

(setv common
  #("catch the shop with ivy"
    "where is ivys bag"
    "where is the card"
    "make room with hal"
    "start the shop with ivy"
    "where is ivys bag"
    "show the directions with lena"
    "where is the card"
    "read small card"
    "what did the card show"
    "fold the directions with lena"
    "where is the card"
    "weigh the places with ivy"
    "what is ivy planning"))

(setv walkthroughs
  {"shop-end"
    (+ common
       #("choose the roadside shop with ivy"
         "where is ivys bag"
         "guide the shop to the counter with ivy"
         "where is ivys bag"
         "buy an apple bun from lena"
         "ring for a customer with ivy"))
   "boat-end"
    (+ common
       #("choose the traveling shop with ivy"
         "where is ivys bag"
         "guide the shop aboard with ivy"
         "where is ivys bag"
         "meet the boat with hal"
         "send the boat onward with ivy"))})

(setv optional-walkthroughs
  {"boat-end"
    (+ common
       #("ask ivy about her bag"
         "ask ivy about the pretend goods"
         "offer a song to hal"
         "sound the bell with hal"
         "sound the boat with lena"
         "compare the places with hal"
         "choose the traveling shop with ivy"
         "where is ivys bag"
         "guide the shop aboard with ivy"
         "where is ivys bag"
         "ask lena about her arrow"
         "what did lena guess"
         "meet the boat with hal"
         "send the boat onward with ivy"))})
