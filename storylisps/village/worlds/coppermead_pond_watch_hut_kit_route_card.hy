"June's route card and the too-wide gift."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "pond-watch-hut-kit-route-card")
      hut (v.fact "pond-watch-hut")
      road (v.fact "bell-green")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      selma (v.fact "selma-kaur"))

(assert (and (= (card.one "owner") hut.id)
             (= (card.one "kept-at") hut.id)
             (= (card.attribute "base") "card")
             (= (card.attribute "face") "plain")))
(assert (and (card.allowed? "shift" june.id)
             (card.allowed? "lend" june.id)))
(assert (and (= (road.attribute "access") "open")
             (in "pond-walk" (road.targets "joins"))))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")
             (in june.id (lew.targets "parent"))))
(assert (and (= (get hut.fields "access") "public")
             (in june.id (hut.targets "stewards"))))

(setv entry-room road.id
      anchor-facts #("pond-watch-hut-kit-route-card" "pond-watch-hut"
                     "bell-green" "june-cope" "lew-cope" "selma-kaur")
      panel "gift-route-panel"
      floor "gift-route-ground"
      cart "gift-route-cart"
      bench "gift-route-bench"
      trestle "gift-route-trestle"
      rack "gift-route-rack"
      hook "gift-route-hook")

(defn panel-place [w] (at-item w panel))
(defn card-place [w] (at-item w card.id))
(defn selma-place [w] (at-item w selma.id))

(defn cart-state [w]
  (cond
    (in "cart-test" w.story)
      "The panel slipped off the cart during the test and landed on the ground."
    (in "cart-load" w.story)
      "The panel is balanced across the cart, ready for a short test."
    True
      "The cart has not carried the panel."))

(defn travel-state [w]
  (cond
    (in "carry-inside" w.story)
      "Lew and the visitor carried the panel to the hut; Selma was waiting there."
    (in "selma-out" w.story)
      "Selma came out of the hut to Bell Green. The panel did not travel to her."
    (in "choose-hut" w.story)
      "Lew chose to bring the panel into the hut. It has not gone there yet."
    (in "choose-street" w.story)
      "Lew chose to invite Selma out. She has not come out yet."
    True
      "No one has chosen who will travel to the gift."))

(defn card-plan [w]
  (cond
    (in "aim-card" w.story)
      "June used the edge of the plain card to point out the short route. It is a guide, not a marked map."
    (in "fetch-card" w.story)
      "June brought the route card out from its hook. Its faces are plain."
    True
      "The route card is kept at the hut. June has not brought it out."))

(setv story-type
  (connected-story
    "The Gift Too Wide for Lew"
    road.id
    "A great rolled sheet of brown paper knocks against Lew's boots on Bell Green. He pulls it away with a smile. Under it is a painted wooden panel, nearly as wide as he is tall. ‘A card for Selma,’ he says. ‘I thought she'd like a small one.’ June laughs; then Lew tries to get his arms around the gift. Selma is waiting in the Pond Watch Hut, and the panel is much too big for his planned walk."
    "Try Lew's arrangement, then find a way for Selma to see her gift."
    {"hut-end" #("gift-in-hut" "The painted panel rests on the rack inside the hut, where Selma can see it.")
     "street-end" #("gift-on-street" "The painted panel stands on the street trestle, with Selma beside it.")}
    #(
      (Beat "joke" "hear-joke" lew.id
        "Lew pulls the last of the paper clear. The painting shows reeds, a broad blue patch and one small brown bird. ‘I made the card big so Selma wouldn't need her glasses,’ he says, very softly. June gives him a look. ‘She doesn't wear them.’ Lew's smile gets wider. He wants to give Selma the panel himself, without giving away the surprise by asking her to come out yet."
        "Lew showed the gift and explained his joke."
        :pattern "hear the joke from ?thing")

      (Beat "lift-test" "test-lift" panel
        "You help Lew try to lift the panel from the clear ground. He gets his hands around one end, but the other reaches too far past you. The painted face swings toward the paving. ‘Down, down,’ June says, and you both lower it to the same patch. Nothing has been carried away. Lew looks at his hands. ‘I thought two arms would be enough.’"
        "The first lift failed; the panel remains on the ground."
        :after #("joke") :pattern "test the weight of ?thing")

      (Beat "route-talk" "route-talk" june.id
        "June crouches by the long edge. ‘We could try the little cart,’ she says. Her voice is quiet, but she holds her hands wide enough to show the trouble: the panel is wider than the cart. Lew wants to try it anyway. June agrees to a short test on the paving, before anyone sets off. She asks you to help balance the panel rather than push from one end."
        "June proposed a short cart test."
        :after #("lift-test") :pattern "ask ?thing about the route")

      (Beat "cart-load" "cart-load" panel
        "You and Lew lift the panel together and lay it across the little cart. Its ends stick out on both sides, but for a moment it stays level. Lew takes his hands away, one at a time. ‘There,’ he says. June puts a finger near the edge without holding it. The ground is clear now; the panel really is on the cart."
        "The panel was placed across the cart."
        :after #("route-talk") :reveal #(#(panel cart))
        :pattern "balance ?thing on the cart")

      (Beat "cart-test" "cart-test" lew.id
        "Lew rolls the cart a short way over the paving. One wheel meets a low join. The long panel tilts, slides off and lands flat on the clear ground with a wooden clack. The paint is still facing up. ‘I didn't allow for that,’ Lew says. June helps him check the edge; a little dust has caught there, but the wood has not split."
        "The cart test failed and the panel fell to the ground."
        :after #("cart-load") :reveal #(#(panel floor))
        :pattern "test the cart with ?thing")

      (Beat "fetch-card" "fetch-card" june.id
        "June goes to the hut and comes back with its small blue route card. She has brought it from the hook and lays it on the bench. ‘This helps me show the way,’ she says. Lew bends over it, then turns his head. Both faces are plain, and there are no marks to read. June smiles at his confused look. ‘I didn't say it was a map.’"
        "June shifted the hut's route card from its hook to the bench."
        :after #("cart-test") :reveal #(#(card.id bench))
        :pattern "request the route card from ?thing")

      (Beat "aim-card" "aim-card" june.id
        "June turns the card on the bench until its long edge points toward the hut. ‘That way is short,’ she says. She points the other way with her finger. ‘Your first plan takes the gift much farther.’ The card is still on the bench. Lew follows her hand with his eyes. He had been thinking about the weight of the gift, not the length of the trip."
        "June used the plain card's edge to show the short route."
        :after #("fetch-card") :pattern "aim the route card with ?thing")

      (Beat "call" "call-selma" june.id
        "June calls toward the hut, ‘Selma, have you got a moment?’ A warm voice answers from inside: ‘I have several, if Lew hasn't made me a card I need a cart to read.’ Lew puts a hand over his face. June laughs. Selma has heard them, but stays in the hut. She knows there is a surprise; she hasn't seen the painted panel yet."
        "Selma answered from inside without seeing the panel."
        :after #("aim-card") :pattern "call selma with ?thing")

      (Beat "plans" "compare-plans" lew.id
        "Lew looks from the fallen panel to the hut. ‘We could carry it just inside, together,’ he says. ‘Or Selma could come out, and we could stand it on the trestle here.’ He likes the thought of giving it to her himself, but he no longer wants the cart to make the long trip. June waits for you to help him choose. The panel stays on the ground."
        "Lew offered a short carry or an invitation to Selma."
        :after #("call") :pattern "compare the plans with ?thing")

      (Beat "choose-hut" "choose-hut" lew.id
        "You suggest taking the panel just inside. Lew nods. ‘She can stay where she is, and I can still give it to her.’ June points out the rack just inside the hut. It has room for the long panel. Lew goes to one end and asks you to take the other. Neither of you has lifted it yet; the choice alone has not moved the gift."
        "Lew chose the short carry into the hut."
        :after #("plans") :group "gift-route-choice"
        :pattern "choose the hut with ?thing")

      (Beat "carry-inside" "carry-inside" panel
        "You and Lew lift the panel by its ends and carry it through the hut's front door. The short distance lets you keep it level. Together you set it on the rack just inside, painted face outward. Lew stays there with Selma while you step back onto Bell Green. There is no panel on the ground outside now. From the hut comes Selma's surprised little laugh."
        "The panel and Lew went into the hut; the panel rests on the rack."
        :after #("choose-hut") :reveal #(#(panel rack) #(lew.id hut.id))
        :pattern "carry ?thing into the hut")

      (Beat "hut-show" "hut-show" selma.id
        "Selma stands close to the rack and looks at the little brown bird. ‘It has your hair,’ she tells Lew. He looks at the bird, then at his own reflection in the window, and laughs. You show her the blue patch and the reeds at the edge. She follows your finger. ‘I like that you've left room for the water,’ she says. Lew looks pleased."
        "Selma saw the painting inside the hut."
        :after #("carry-inside") :pattern "show the painting to ?thing")

      (Beat "hut-end" "hut-finish" selma.id
        "Selma rests a hand on the rack, not on the fresh paint. ‘I'd like to sit here and look at it a little longer,’ she says. Lew moves beside her so she has the whole view. Outside, June is still near the bench and the route card. Lew had wanted to walk the gift a long way; instead, the gift has made a short journey to Selma."
        "Selma stayed in the hut with the panel on its rack."
        :after #("hut-show") :pattern "settle the gift with ?thing")

      (Beat "choose-street" "choose-street" lew.id
        "You suggest asking Selma to come to the gift. Lew's first answer is a doubtful ‘But I wanted to bring it to her.’ Then he looks at the cart and its narrow top. ‘I can still be here when she sees it.’ He chooses the street trestle and asks June to invite Selma. The panel is still flat on the ground; nobody has raised it yet."
        "Lew chose to invite Selma outside."
        :after #("plans") :group "gift-route-choice"
        :pattern "choose the street with ?thing")

      (Beat "selma-out" "invite-selma" june.id
        "June calls into the hut again. ‘Will you come out to us? The surprise doesn't travel very well.’ Selma comes through the front door and joins you on Bell Green. She stops beside June, looking down at the panel from its unpainted edge. ‘A very large card,’ she says. Lew offers her his arm for the last step, and she takes it with a smile."
        "Selma traveled from the hut to Bell Green."
        :after #("choose-street") :reveal #(#(selma.id road.id))
        :pattern "invite selma out with ?thing")

      (Beat "raise-panel" "raise-panel" panel
        "You and Lew take an end each. At June's word you lift the panel and set its lower edge on the street trestle, turning the painted face toward Selma. Lew keeps his hands on it until it rests against the support. Then he steps aside. Selma can see the whole blue patch now, and the ground where the panel fell is clear."
        "The panel was raised from the ground onto the street trestle."
        :after #("selma-out") :reveal #(#(panel trestle))
        :pattern "raise ?thing onto the trestle")

      (Beat "street-show" "street-show" lew.id
        "Lew points out the little brown bird. ‘That bit was going to be a duck,’ he admits. Selma studies it, her head on one side. ‘Then it changed its mind,’ she says. ‘I like a bird that knows what it wants.’ Lew laughs and shows her the reeds. June stands back so the light falls across the blue paint instead of her shadow."
        "Lew showed Selma the painting on the trestle."
        :after #("raise-panel") :pattern "show the painting with ?thing")

      (Beat "street-end" "street-finish" selma.id
        "Selma stays beside the trestle, looking at the bird. ‘I'm glad I came out,’ she says. ‘I can see it without anyone having to carry it all the way to me.’ Lew stands next to her, and June moves the loose paper away from their feet. The panel remains on the trestle; the little cart stands empty after its short and noisy test."
        "Selma saw her gift outside, where it remains on the trestle."
        :after #("street-show") :pattern "settle the gift outside with ?thing")

      (Beat "joke-detail" "joke-detail" lew.id
        "‘I did mean it to be a surprise,’ Lew says, when you ask about the card joke. ‘I just didn't think the paper would make it look quite so big.’ He holds his hands apart, then farther apart, and gives up. He wanted Selma to laugh before she saw the painting. ‘She can laugh afterward too,’ he adds, with a quick smile."
        "Lew explained the joke he planned for Selma."
        :after #("lift-test") :pattern "ask ?thing about the joke")

      (Beat "card-detail" "card-detail" june.id
        "June says she brought the route card out herself from the hut's hook. ‘It's small enough to turn with one finger. I can point with an edge and talk at the same time.’ She likes a guide she can hold without covering the view. She doesn't claim there are words or arrows on it. ‘The way still needs someone to explain it,’ she says."
        "June explained how she uses the plain route card."
        :after #("fetch-card") :pattern "ask ?thing about the card")

      (Beat "selma-detail" "selma-detail" selma.id
        "Selma smiles when you ask what she likes in a painting. ‘Give me room to look,’ she says. ‘I like the little things, but I don't want them all in a pile.’ She has heard Lew and June talking about a surprise, and she knows it is large. ‘He once gave me a very small drawing,’ she adds. ‘I had to hold it right up to the light.’"
        "Selma described what she likes to see in a painting."
        :after #("call") :pattern "ask ?thing about paintings")
    )
    :rooms [road.id hut.id]
    :cast {june.id road.id lew.id road.id selma.id hut.id}
    :props {card.id hook panel floor floor road.id cart road.id
            bench road.id trestle road.id rack hut.id hook hut.id}
    :local {
      panel (Entity "feature" "the painted panel" #("panel" "gift")
                    "A wide wooden panel painted with reeds, blue water and a little brown bird.")
      floor (Entity "feature" "the clear ground" #("ground" "patch")
                    "A clear patch of paving on Bell Green.")
      cart (Entity "feature" "the little cart" #("cart")
                   "A little cart with a narrow top and small wheels.")
      bench (Entity "feature" "the street bench" #("bench")
                    "A small bench brought out beside the path.")
      trestle (Entity "feature" "the street trestle" #("trestle")
                      "A broad support for a panel on Bell Green.")
      rack (Entity "feature" "the hut rack" #("rack")
                   "A broad rack just inside the front of the hut.")
      hook (Entity "feature" "the route card hook" #("hook")
                   "The hook where the hut keeps its route card.")}
    :fixtures [card.id panel floor cart bench trestle rack hook]
    :open-holders {floor "on" cart "on" bench "on" trestle "on"
                   rack "on" hook "on"}
    :aliases {june.id #("june") lew.id #("lew") selma.id #("selma")
              card.id #("route card" "card")}
    :answers {"where is the panel" panel-place
              "where is the route card" card-place
              "where is selma" selma-place
              "what happened to the cart" cart-state
              "who travels" travel-state
              "what did june say about the card" card-plan}
    :village v))

(setv common
  #("hear the joke from lew"
    "where is the panel"
    "test the weight of panel"
    "where is the panel"
    "ask june about the route"
    "where is the panel"
    "balance panel on the cart"
    "where is the panel"
    "what happened to the cart"
    "test the cart with lew"
    "where is the panel"
    "what happened to the cart"
    "where is the route card"
    "request the route card from june"
    "where is the route card"
    "aim the route card with june"
    "call selma with june"
    "compare the plans with lew"))

(setv hut-route
  #("who travels"
    "choose the hut with lew"
    "who travels"
    "where is the panel"
    "carry panel into the hut"
    "where is the panel"
    "who travels"
    "go to pond watch hut"
    "show the painting to selma"
    "settle the gift with selma"))

(setv street-route
  #("who travels"
    "choose the street with lew"
    "who travels"
    "where is selma"
    "invite selma out with june"
    "where is selma"
    "where is the panel"
    "raise panel onto the trestle"
    "where is the panel"
    "show the painting with lew"
    "settle the gift outside with selma"))

(setv walkthroughs
  {"hut-end" (+ common hut-route)
   "street-end" (+ common street-route)})

(setv optional-walkthroughs
  {"street-end"
   (+ common
      #("ask lew about the joke"
        "ask june about the card"
        "what did june say about the card"
        "go to pond watch hut"
        "ask selma about paintings"
        "go to bell green")
      street-route)})
