"A borrowed bag and a handful of cards on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "suri-noel-cloth-bag")
      suri (v.fact "suri-noel")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      mat "primrose-bag-card-mat"
      tray "primrose-bag-card-tray"
      cards "primrose-bag-picture-cards")

(assert (and (= (bag.one "owner") suri.id)
             (bag.allowed? "lend" suri.id)
             (bag.allowed? "shift" suri.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "loan") "ask")
             (= (get bag.fields "use") "shop")))
(assert (and (= (get suri.fields "pronouns") "she")
             (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "low-meadow" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("suri-noel-cloth-bag" "suri-noel" "sacha-noel"
                     "arno-noel" "primrose-21-primrose-road" "primrose-road"))

(defn bag-place [w]
  (at-item w bag.id))

(defn card-place [w]
  (setv place (.get w.positions cards)
        bag-place (.get w.positions bag.id))
  (+ (at-item w cards)
     (if (and (= place bag.id)
              (in bag-place #(sacha.id suri.id)))
       " The cards are out of sight while the bag is held."
       "")))

(defn request-state [w]
  (if (in "hear-request" w.story)
    "Suri asked for her bag for a shop trip. She wanted it back before Arno had finished with the cards."
    "Suri has called for her bag, but you haven't heard what she wants it for yet."))

(defn mistake-state [w]
  (if (in "spill-cards" w.story)
    "Sacha thought the cards would stay together when they tipped the bag. The cards slipped onto the mat instead."
    "Sacha hasn't tipped the bag yet."))

(defn plan-state [w]
  (cond
    (in "loan-end" w.story)
      "Suri agreed to more time. Sacha has the bag for the cards until the agreed time."
    (in "gather-bag" w.story)
      "Suri agreed to more time, and Sacha has picked up the packed bag."
    (in "slide-cards" w.story)
      "Suri agreed to more time. The cards are in the bag on the tray."
    (in "rest-bag" w.story)
      "Suri agreed to more time. Sacha has set the bag on the tray for the cards."
    (in "choose-loan" w.story)
      "Suri agreed to more time, but the bag and cards haven't been moved for that plan yet."
    (in "return-end" w.story)
      "Suri has her bag back. Arno can use the tray to finish sorting the cards."
    (in "spread-cards" w.story)
      "Suri has her bag back, and the cards are spread on the tray."
    (in "return-bag" w.story)
      "Suri has her bag back. The cards are still on the mat."
    (in "choose-return" w.story)
      "Suri chose to have the bag back. Sacha hasn't handed it over yet."
    (in "compare-plans" w.story)
      "Suri can take the bag now, or agree to lend it a little longer. She hasn't chosen."
    True "No plan has been chosen."))

(defn card-view [w]
  (setv place (.get w.positions cards))
  (cond
    (= place mat) "Arno can see the cards on the mat."
    (= place tray) "Arno can see the cards spread on the tray."
    (and (= place bag.id) (= (.get w.positions bag.id) tray))
      "The bag is open on the tray; Arno can see the cards inside."
    (= place bag.id) "The cards are inside the held bag, out of Arno's sight."
    True "Arno can't see the cards from here."))

(setv story-type
  (connected-story
    "Suri's Bag Before the Cards"
    road.id
    "Suri calls, ‘My bag, please!’ Sacha is holding her gray cloth bag on Primrose Road, with Arno's picture cards inside. Arno has not finished sorting them. A mat and a shallow tray lie beside him on the paving. Sacha looks at Suri, then at the bag; they had expected a little more time."
    "Help Suri decide whether to have her bag back now or lend it for a little longer, then make the chosen plan work."
    {"return-end" #("bag-returned" "Suri has her bag. The cards remain spread on the tray for Arno.")
     "loan-end" #("loan-continued" "Sacha has the bag for the agreed extra time, with the cards inside.")}
    #((Beat "hear-request" "hear-request" suri.id
       "Suri points at the bag. ‘I want it for the shop. Soon, please.’ She had lent it to Sacha for Arno's cards, and now she wants it back before the sorting is done. Arno holds up both hands. ‘I'm not ready!’ Suri looks at him, then repeats, more quietly, ‘It's my bag.’"
       "Suri asked for her bag for a shop trip." :pattern "hear the request from ?thing")
      (Beat "spill-cards" "spill-cards" sacha.id
       "You ask Sacha to check the cards. ‘I'll find the green one first,’ they say, tipping the bag toward the light. They expect the cards to stay together, but the edges slide apart and the whole handful slips onto the mat. Arno catches one corner with his palm. ‘That wasn't the green one,’ he says."
       "Sacha tipped the bag and the cards fell onto the mat."
       :after #("hear-request") :reveal #(#(cards mat))
       :pattern "check the cards with ?thing")
      (Beat "steady-cards" "steady-cards" arno.id
       "You help Arno press the loose corners flat on the mat. A little breeze lifts one edge and lets it fall again. He keeps his palm there and counts under his breath. ‘They're all here. I was putting the pictures in order, not just counting them.’ The tray beside him is empty and wide enough for the cards."
       "Arno kept the fallen cards together and counted them."
       :after #("spill-cards") :pattern "steady the cards with ?thing")
      (Beat "ask-loan" "ask-loan" sacha.id
       "‘Suri said I could use her bag for the cards,’ Sacha explains. ‘I thought we'd have it until Arno was done. I didn't ask when she needed it.’ They glance at Suri. ‘I'm sorry. I should have asked.’ Suri nods once. ‘Shop first,’ she says. Sacha waits for her to say more."
       "Sacha admitted they had not asked when Suri needed the bag."
       :after #("hear-request") :pattern "ask ?thing about the loan")
      (Beat "compare-plans" "compare-plans" arno.id
       "Arno points to the tray. ‘If Suri takes the bag, I can spread the cards here. You can see all the pictures at once, but someone will have to carry the tray.’ Sacha suggests asking Suri for a little more time instead. ‘Then the cards can go in the bag, but we won't see them while I carry it.’ Suri listens to both."
       "Arno and Sacha offered Suri two ways forward."
       :after #("steady-cards" "ask-loan") :pattern "compare the plans with ?thing")

      (Beat "choose-return" "choose-return" suri.id
       "‘Bag now,’ Suri says. ‘The tray can have the pictures.’ Arno starts to object, then looks at the tray again. Sacha says they can carry it after he has sorted the cards. Suri holds out her hand, but Sacha still has the bag. She waits for them to give it back rather than pulling it away."
       "Suri chose to have her bag returned."
       :after #("compare-plans") :group "bag-decision"
       :pattern "choose the return with ?thing")
      (Beat "return-bag" "return-bag" sacha.id
       "You ask Sacha to give the bag back. They bring the handles together and place them in Suri's waiting hand. She curls her fingers around them and gives the bag a small swing. ‘Mine for the shop,’ she says. The cards remain on the mat, and Arno keeps his palm on their corners."
       "Sacha returned the bag to Suri."
       :after #("choose-return") :reveal #(#(bag.id suri.id))
       :pattern "return the bag with ?thing")
      (Beat "spread-cards" "spread-cards" cards
       "You lift the cards from the mat and spread them on the shallow tray. Arno catches a card that begins to slide and lays it beside the others. Now the pictures can all be seen at once: a boat, a tree, a bright ball and a dog. ‘Oh,’ he says. ‘I can see which one goes first.’"
       "The cards moved from the mat to the tray."
       :after #("return-bag") :reveal #(#(cards tray))
       :pattern "spread ?thing on the tray")
      (Beat "sort-tray" "sort-tray" arno.id
       "Arno moves his finger from picture to picture. ‘The dog finds the ball, then it goes in the boat.’ He changes the order of two cards and smiles. ‘I kept looking for the green one in the bag. I needed the dog first.’ Sacha leans down to see without touching his careful row."
       "Arno used the visible pictures to put his cards in order."
       :after #("spread-cards") :pattern "sort the pictures with ?thing")
      (Beat "return-end" "return-end" suri.id
       "Suri holds the bag against her side. ‘Ready for the shop,’ she says, and gives Arno a look at his row. He turns the tray so she can see the dog and the ball. Sacha offers to carry the tray when he is ready. For now it stays on the paving, with the pictures spread out."
       "Suri kept her bag while the sorted cards stayed on the tray."
       :after #("sort-tray") :pattern "finish the return with ?thing")

      (Beat "choose-loan" "choose-loan" suri.id
       "Suri considers the cards and then holds up one hand. ‘A little longer. Then shop.’ Sacha asks, ‘Until Arno has put them in order, and then straight back to you?’ She nods. Arno says, ‘I'll be quick, but I want to get it right.’ Sacha still holds the bag; the cards are still on the mat."
       "Suri agreed to lend the bag until Arno finishes sorting."
       :after #("compare-plans") :group "bag-decision"
       :pattern "request more time from ?thing")
      (Beat "rest-bag" "rest-bag" sacha.id
       "You ask Sacha to set the bag on the tray. They lower it by the handles and open its mouth toward Arno. The gray cloth folds softly against the tray's edge. ‘There,’ they say. ‘We can put the cards back without tipping it.’ Arno lifts his palm from the mat, ready to help."
       "Sacha set the bag open on the tray."
       :after #("choose-loan") :reveal #(#(bag.id tray))
       :pattern "rest the bag on the tray with ?thing")
      (Beat "slide-cards" "slide-cards" cards
       "You gather the cards by their edges and slide them into the open bag. Arno guides the last corner past the cloth. ‘They're together again,’ he says. He cannot see every picture at once this way, so he will have to take them out to finish the order. Suri watches the cards settle inside her bag."
       "The cards moved from the mat into the bag on the tray."
       :after #("rest-bag") :reveal #(#(cards bag.id))
       :pattern "slide ?thing into the bag")
      (Beat "gather-bag" "gather-bag" sacha.id
       "Sacha lifts the bag by both handles. The cloth closes around the cards, hiding their pictures. ‘I'll keep them together until Arno is ready to lay them out again,’ they say. Arno taps the empty tray. ‘I still need that dog before the ball.’ Suri watches Sacha hold the bag; she has not taken it back yet."
       "Sacha picked up the bag with the cards inside."
       :after #("slide-cards") :reveal #(#(bag.id sacha.id))
       :pattern "gather the bag with ?thing")
      (Beat "loan-end" "loan-end" suri.id
       "‘Then back to me,’ Suri tells Sacha. ‘Then shop.’ They agree, and Arno repeats, ‘After I sort them.’ Sacha keeps hold of the bag for the extra time Suri allowed. The tray is clear now. Arno looks at it and plans where to lay the cards when Sacha opens the bag again."
       "Sacha kept the bag for the time Suri allowed."
       :after #("gather-bag") :pattern "finish the loan with ?thing")

      (Beat "ask-spill" "ask-spill" arno.id
       "‘I saw the corners go first,’ Arno says. He shows you with two fingers how the cards slid apart when Sacha tipped the bag. ‘I thought they were going to land on the paving. The mat caught them.’ He is pleased that he counted the whole handful, though the pictures still need their order."
       "Arno described seeing the cards fall."
       :after #("spill-cards") :pattern "ask ?thing what fell")
      (Beat "ask-shop" "ask-shop" suri.id
       "‘I want my bag for the shop,’ Suri says. She spreads her hands as though holding its handles. ‘I can carry it.’ She remembers lending it to Sacha for Arno's cards, but that did not make it Sacha's bag. She gives Arno a quick smile and asks him to show her the pictures when he is ready."
       "Suri explained why she wanted her bag."
       :after #("hear-request") :pattern "ask ?thing about the shop")
      (Beat "ask-pictures" "ask-pictures" sacha.id
       "Sacha says Arno made the picture cards and wanted to put them in an order that told a little story. ‘I offered to carry them together while he thought about it. I didn't mean to decide the order for him.’ They point toward Arno. ‘He knows which picture belongs where, once he can find it.’"
       "Sacha explained what Arno wanted to do with the cards."
       :after #("spill-cards") :pattern "ask ?thing about the pictures")
      (Beat "ask-tray" "ask-tray" arno.id
       "Arno measures the tray with his hands. ‘Four pictures fit if they don't sit on top of each other.’ He likes being able to see a whole row. He also likes having the cards together in the bag when they need to be carried. ‘I can't have both at once,’ he says, then makes room for you beside him."
       "Arno explained what he liked about the tray and the bag."
       :after #("compare-plans") :pattern "ask ?thing about the tray")
      (Beat "feel-seam" "feel-seam" bag.id
       "With the bag resting on the tray, you run a finger along its rounded seam. The gray cloth feels light and dry. Sacha holds one handle out of your way. ‘Suri's bag is just right for her hand,’ they say. The open mouth makes it easy to reach inside without tipping the bag again."
       "You felt the seam of the bag while it rested on the tray."
       :after #("rest-bag") :pattern "feel the seam of ?thing")
      (Beat "trace-row" "trace-row" cards
       "You follow the pictures across the tray with one finger, without lifting a card. Arno points to the boat. ‘That one goes after the ball. The dog takes the ball aboard.’ He likes seeing the little story spread out, even though the tray will take two hands to carry when it is time to move."
       "You followed Arno's pictures while they were on the tray."
       :after #("spread-cards") :pattern "trace the row of ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {suri.id road.id sacha.id road.id arno.id road.id}
    :props {bag.id sacha.id mat road.id tray road.id cards bag.id}
    :local {mat (Entity "feature" "the card mat" #("mat")
                  "A small mat on the paving, with room for a handful of cards.")
            tray (Entity "feature" "the card tray" #("tray")
                   "A shallow tray, wide enough for four cards side by side.")
            cards (Entity "feature" "the picture cards" #("cards" "picture cards")
                    "Arno's four picture cards show a boat, a tree, a ball and a dog.")}
    :fixtures [bag.id mat tray cards]
    :open-holders {mat "on" tray "on" bag.id "in"}
    :aliases {suri.id #("suri") sacha.id #("sacha") arno.id #("arno")
              bag.id #("bag" "cloth bag")}
    :answers {"where is suris bag" bag-place
              "where are the cards" card-place
              "what did suri ask" request-state
              "what did sacha assume" mistake-state
              "what is the plan" plan-state
              "what can arno see" card-view}
    :village v))

(setv positions #("where is suris bag" "where are the cards")
      common (+ #("hear the request from suri")
                positions
                #("check the cards with sacha")
                positions
                #("steady the cards with arno"
                  "ask sacha about the loan"
                  "compare the plans with arno"))
      return-path (+ #("choose the return with suri")
                     positions
                     #("return the bag with sacha")
                     positions
                     #("spread picture cards on the tray")
                     positions
                     #("sort the pictures with arno"
                       "finish the return with suri"))
      loan-path (+ #("request more time from suri")
                   positions
                   #("rest the bag on the tray with sacha")
                   positions
                   #("slide picture cards into the bag")
                   positions
                   #("gather the bag with sacha")
                   positions
                   #("finish the loan with suri")))

(setv walkthroughs
  {"return-end" (+ common return-path)
   "loan-end" (+ common loan-path)})

(setv optional-walkthroughs
  {"return-end"
   (+ #("hear the request from suri"
        "ask suri about the shop")
      positions
      #("check the cards with sacha")
      positions
      #("ask arno what fell"
        "ask sacha about the pictures"
        "steady the cards with arno"
        "ask sacha about the loan"
        "compare the plans with arno"
        "ask arno about the tray"
        "choose the return with suri")
      positions
      #("return the bag with sacha")
      positions
      #("spread picture cards on the tray")
      positions
      #("trace the row of picture cards"
        "sort the pictures with arno"
        "finish the return with suri"))
   "loan-end"
   (+ #("hear the request from suri"
        "ask suri about the shop")
      positions
      #("check the cards with sacha")
      positions
      #("ask arno what fell"
        "steady the cards with arno"
        "ask sacha about the loan"
        "ask sacha about the pictures"
        "compare the plans with arno"
        "ask arno about the tray"
        "request more time from suri")
      positions
      #("rest the bag on the tray with sacha")
      positions
      #("feel the seam of cloth bag"
        "slide picture cards into the bag")
      positions
      #("gather the bag with sacha")
      positions
      #("finish the loan with suri"))})
