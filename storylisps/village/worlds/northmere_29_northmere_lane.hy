"Kim and Gita find two ways to give a frame."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "northmere-29-northmere-lane")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      kim (v.fact "kim-ross")
      gita (v.fact "gita-sen")
      frame "gift-frame-wooden-frame"
      trestle "gift-frame-lane-trestle"
      cart "gift-frame-handcart"
      patch "gift-frame-clear-patch"
      stand "gift-frame-turn-stand"
      cloth "gift-frame-cloth-strip")

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") lane.id) (in kim.id (home.targets "residents"))))
(assert (and (= (get kim.fields "pronouns") "they") (= (get gita.fields "pronouns") "she")))
(assert (in gita.id (kim.targets "neighbor")))
(assert (and (= (lane.attribute "access") "open") (in turn.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("northmere-29-northmere-lane" "northmere-lane" "kim-ross" "gita-sen" "mirror-turn"))

(defn frame-place [w]
  (at-item w frame))

(defn cart-place [w]
  (at-item w cart))

(defn cloth-place [w]
  (at-item w cloth))

(defn travelers [w]
  (+ (at-item w kim.id) " " (at-item w gita.id)))

(defn cart-test [w]
  (cond
    (in "tip" w.story)
      "The crosswise frame made the cart tip. You and Kim caught the frame and lowered it onto the clear patch."
    (in "crosswise" w.story)
      "The frame is crosswise on the cart. Kim has not tried to move it yet."
    True
      "Kim has not yet tried the frame on the cart."))

(defn arrangement [w]
  (cond
    (in "lane-gift" w.story)
      "Gita has the frame and the cloth at the lane. Kim is helping her hold the far side."
    (in "turn-gift" w.story)
      "Gita has the frame at Mirror Turn. Kim is helping her hold the far side."
    (in "turn-rest" w.story)
      "The frame is on the stand at Mirror Turn. Gita has not received it yet."
    (in "tie-cloth" w.story)
      "The frame is on the lane trestle, with Gita's cloth around it."
    (in "lengthwise" w.story)
      "The frame is lengthwise on the cart."
    (in "rescue" w.story)
      "The frame is back on the lane trestle."
    (in "tip" w.story)
      "The frame is on the clear patch after the cart tipped."
    (in "crosswise" w.story)
      "The frame is crosswise on the cart."
    True
      "The frame is on the lane trestle, before the cart test."))

(defn chosen-way [w]
  (cond
    (in "choose-cart" w.story)
      "Kim and Gita chose to take the frame by cart to Mirror Turn."
    (in "choose-lane" w.story)
      "Gita chose to fetch her cloth and receive the frame on Northmere Lane."
    (in "compare" w.story)
      "Both ways are open. Neither person has chosen one yet."
    True
      "Kim and Gita have not yet compared the two ways."))

(setv story-type
  (connected-story
    "Kim and Gita's Wide Gift"
    lane.id
    "A wooden frame swings out over the paving, far wider than Kim's arms. Kim catches one end against a trestle. ‘It was meant to be a surprise, Gita, but I can't carry it like this.’ Gita laughs, then sees Kim's face and catches the other end. A small cart waits beside them on Northmere Lane."
    "Help Kim and Gita try an arrangement, then find a way for Gita to receive the gift."
    {"turn-gift" #("frame-at-mirror-turn" "Gita has Kim's frame at Mirror Turn, with Kim holding the far side for her.")
     "lane-gift" #("frame-on-northmere-lane" "Gita has Kim's frame on Northmere Lane, with her cloth around it and Kim holding the far side.")}
    #(
      (Beat "catch" "catch-surprise" kim.id
        "Kim's quick smile returns when you take the near corner. Together you settle the frame on the trestle, its long sides resting on the wood. ‘I made it for Gita,’ they say. ‘I thought I could carry it over to her, but my hands don't reach far enough.’ Gita runs a finger along one smooth edge. ‘I didn't expect anything this big.’"
        "Kim and the visitor settled the gift on the trestle."
        :pattern "catch the surprise with ?thing")
      (Beat "measure" "measure-gift" kim.id
        "You spread your hands across the frame while Kim measures the cart with theirs. The frame is longer than the cart and wider than its bed. ‘Across might work,’ Kim says, holding their arms out. Gita looks at the two wheels. ‘It might,’ she says, ‘if it stays over them.’ Kim grins. ‘Let's find out before I set off.’"
        "Kim compared the frame with the cart."
        :after #("catch") :pattern "measure the frame with ?thing")
      (Beat "crosswise" "try-crosswise" kim.id
        "You take one end and Kim takes the other. At their count, you lift the frame from the trestle and set it crosswise on the cart. Its ends hang out on both sides. Kim presses the middle and the cart holds still. Gita stands clear of a wheel and watches the long ends. ‘That's a lot of frame for a little cart.’"
        "The visitor and Kim set the frame crosswise on the cart."
        :after #("measure") :reveal #(#(frame cart))
        :pattern "set the frame across with ?thing")
      (Beat "tip" "test-crosswise" kim.id
        "You give the cart a short push while Kim keeps a hand near the frame. One wheel meets a small rise in the paving. The long end dips; the cart tips and the frame starts to slide. You and Kim catch it together and lower it onto the clear patch. ‘I was wrong about across,’ Kim says. Gita releases a long breath."
        "The cart tipped and the frame was caught on the patch."
        :after #("crosswise") :reveal #(#(frame patch))
        :pattern "test the cart with ?thing")
      (Beat "rescue" "raise-gift" gita.id
        "Gita takes a corner and asks you to take the other. Kim steadies the trestle while you both lift the frame from the patch. It settles back on the wood with a small knock. A pale mark of dust shows where it touched the paving; Gita brushes it away. ‘No need to hurry,’ she says. ‘I'd like the frame, not a race.’"
        "The visitor and Gita returned the frame to the trestle."
        :after #("tip") :reveal #(#(frame trestle))
        :pattern "raise the frame with ?thing")
      (Beat "compare" "compare-ways" gita.id
        "Gita points along the cart. ‘Could it go that way instead?’ Kim thinks so: the frame would lie lengthwise over both wheels, with less hanging to either side. Gita could go ahead to Mirror Turn while Kim rolls it. Or she could fetch a cloth from home and receive it here, leaving the cart on the lane. She wants you to help them decide."
        "Gita and Kim considered the cart and the lane."
        :after #("rescue") :pattern "compare the ways with ?thing")

      (Beat "choose-cart" "choose-cart-way" kim.id
        "‘Let's try lengthwise and bring it to Mirror Turn,’ you suggest. Kim looks along the cart again, then nods. Gita likes the thought of receiving the frame nearer home and offers to go ahead once it is loaded. Kim has not lifted it yet; the frame remains on the trestle. ‘This time,’ they say, ‘we'll see how it sits first.’"
        "Kim chose the cart route; the frame stayed on the trestle."
        :after #("compare") :group "gift-way"
        :pattern "choose the cart way with ?thing")
      (Beat "lengthwise" "load-lengthwise" kim.id
        "You and Kim lift the frame together and turn it along the length of the cart. The ends still extend beyond the bed, but the sides no longer hang far past the wheels. Kim holds the cart while you settle the wood. A small push makes both wheels turn without the frame sliding. ‘That's better,’ Kim says, keeping a hand on it."
        "The visitor and Kim loaded the frame lengthwise."
        :after #("choose-cart") :reveal #(#(frame cart))
        :pattern "load the frame lengthwise with ?thing")
      (Beat "ahead" "send-ahead" gita.id
        "Gita studies the frame from the side. ‘I'll go ahead and wait by the stand on Mirror Turn. I can help you lift it when you arrive.’ She walks along the lane and around the turn, leaving you and Kim beside the loaded cart. Kim keeps one hand on the frame. ‘I can roll this,’ they say. ‘I couldn't carry it alone.’"
        "Gita went ahead to Mirror Turn."
        :after #("lengthwise") :reveal #(#(gita.id turn.id))
        :pattern "send ?thing ahead to the turn")
      (Beat "roll-away" "roll-to-turn" kim.id
        "Kim takes the cart handle and walks it toward Mirror Turn. You watch the long frame stay lengthwise as the wheels pass the place where the cart tipped before. Kim keeps the pace slow and stops beside Gita and the waiting stand. The cart and frame have gone with them. There is still a clear way to follow along the public street."
        "Kim rolled the cart and frame to Mirror Turn."
        :after #("ahead") :reveal #(#(kim.id turn.id) #(cart turn.id))
        :pattern "roll the cart to the turn with ?thing")
      (Beat "turn-rest" "rest-at-turn" kim.id
        "At Mirror Turn, you hold the cart still while Kim and Gita lift the frame onto the low stand. Gita lets go long enough to see the whole shape. Sunlight catches the smooth wood, and she follows the corner with her eyes. ‘Now I can see what you made,’ she says. Kim rubs a dusty hand on their trouser leg and waits beside her."
        "Kim and Gita moved the frame from the cart to the turn stand."
        :after #("roll-away") :reveal #(#(frame stand))
        :pattern "rest the frame at the turn with ?thing")
      (Beat "turn-gift" "give-at-turn" kim.id
        "Kim lifts one side from the stand and offers the other to Gita. She takes it in both hands. ‘It's mine?’ ‘If you want it,’ Kim says. ‘Very much.’ The weight passes into her hands, with Kim still holding the far side so she need not carry it alone. The empty cart stands beside them; the frame is Gita's gift now."
        "Kim gave the frame to Gita at Mirror Turn."
        :after #("turn-rest") :reveal #(#(frame gita.id))
        :pattern "give the frame at the turn with ?thing")

      (Beat "choose-lane" "choose-lane-way" gita.id
        "‘I'd rather receive it here,’ Gita says when you suggest the lane. ‘I have a long cloth at home. I can fetch it and wrap the wood before we lift it again.’ Kim agrees to stay with the frame. Nothing has moved yet: the frame is still on the trestle and the cart is beside it. Gita turns toward Mirror Turn."
        "Gita chose to fetch cloth and receive the frame on the lane."
        :after #("compare") :group "gift-way"
        :pattern "choose the lane way with ?thing")
      (Beat "go-for-cloth" "send-for-cloth" gita.id
        "Gita walks toward Mirror Turn, leaving Kim and you with the frame. ‘I'll be back with the cloth,’ she calls. Kim sets the cart handle down and looks at the long sides on the trestle. ‘I kept thinking I had to take it to her door,’ they say. ‘She can decide where she wants to receive it, can't she?’"
        "Gita went to Mirror Turn to fetch her cloth."
        :after #("choose-lane") :reveal #(#(gita.id turn.id))
        :pattern "send ?thing for the cloth")
      (Beat "fetch-cloth" "fetch-gita-cloth" gita.id
        "You find Gita back on Mirror Turn with a long strip of soft cloth in her hand. She has fetched it from home. ‘I use this when I want to wrap something without a hard knot,’ she says. She folds it once over her arm, then looks toward the lane. Kim and the frame are still there; the cloth has not been put around the wood."
        "Gita fetched her cloth and holds it."
        :after #("go-for-cloth") :reveal #(#(cloth gita.id))
        :pattern "meet ?thing with the cloth")
      (Beat "return-lane" "return-gita" gita.id
        "Gita takes the cloth back along the public street to Kim. Its loose end moves in the breeze beside her arm. Kim smiles when they see her coming. ‘That looks long enough for two frames,’ they say. ‘One will do,’ Gita answers. She reaches the lane trestle, still holding the cloth, while the frame remains where she left it."
        "Gita returned to the lane with her cloth."
        :after #("fetch-cloth") :reveal #(#(gita.id lane.id))
        :pattern "send ?thing back to the lane")
      (Beat "tie-cloth" "wrap-with-cloth" gita.id
        "You hold one end of Gita's cloth while she passes the other around the frame on the trestle. Together you bring the ends across the wood and tie them in a loose bow. Kim keeps the frame steady. The cloth lies around it rather than in Gita's hand now. ‘Easy to undo,’ she says, pulling one end just enough to show you."
        "The visitor and Gita wrapped the frame with her cloth."
        :after #("return-lane") :reveal #(#(cloth trestle))
        :pattern "wrap the frame with ?thing")
      (Beat "lane-gift" "give-on-lane" kim.id
        "Kim lifts one side of the wrapped frame and offers the other to Gita. She takes it in both hands, cloth and all. ‘It's yours,’ Kim says. Gita smiles down at the bow. ‘Then I can choose when we move it.’ Kim keeps hold of the far side for her. The cart remains empty on Northmere Lane, where the test began."
        "Kim gave Gita the wrapped frame on the lane."
        :after #("tie-cloth") :reveal #(#(frame gita.id) #(cloth gita.id))
        :pattern "give the frame on the lane with ?thing")

      (Beat "wood-story" "hear-wood-story" kim.id
        "Kim turns a hand as if following the curve of a tool. ‘I made the corners slowly. I wanted Gita to be able to touch the wood without finding a sharp place.’ Their voice drops. ‘I nearly didn't ask her to come and see it. A surprise is hard to carry when you won't let anyone know you need a hand.’"
        "Kim described making the gift and asking Gita to see it."
        :after #("catch") :pattern "hear the wood story from ?thing")
      (Beat "gift-wish" "hear-gift-wish" gita.id
        "‘I like a gift I can look at from both sides,’ Gita says. ‘A frame can leave room for whatever I find later. Kim knows I don't always decide at once.’ She smiles. ‘I thought their surprise might fit in a bag. When I first saw the frame, I was glad it didn't. The wood is lovely just as it is.’"
        "Gita explained why she likes the frame."
        :after #("catch") :pattern "hear the gift wish from ?thing")
      (Beat "tip-memory" "recall-the-tip" kim.id
        "‘I saw the long end dip before I felt the cart move,’ Kim says. ‘For a moment I thought I could hold it with one hand. I'm glad you had the other end.’ They show you the space between their hands and shake their head. ‘I measured the width, but I didn't think about what the ends would do when a wheel rose.’"
        "Kim recalled the failed crosswise test."
        :after #("tip") :pattern "recall the cart test with ?thing")
    )
    :rooms [lane.id turn.id home.id]
    :closed [home.id]
    :cast {kim.id lane.id gita.id lane.id}
    :props {frame trestle trestle lane.id cart lane.id patch lane.id
            stand turn.id cloth None}
    :local {
      frame (Entity "feature" "the wooden frame" #("frame" "gift frame")
                    "A large smooth wooden frame with long sides and rounded corners.")
      trestle (Entity "feature" "the lane trestle" #("trestle")
                      "A low wooden support beside the public path.")
      cart (Entity "feature" "the handcart" #("cart")
                   "A small cart with two wheels and a flat bed.")
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the trestle.")
      stand (Entity "feature" "the turn stand" #("stand")
                    "A low wooden stand beside the public street.")
      cloth (Entity "feature" "the cloth strip" #("cloth" "strip")
                    "A long strip of soft cloth belonging to Gita.")}
    :fixtures [frame trestle cart patch stand cloth]
    :open-holders {trestle "on" cart "on" patch "on" stand "on"}
    :aliases {kim.id #("kim") gita.id #("gita")}
    :answers {
      "where is the frame" frame-place
      "where is the cart" cart-place
      "where is the cloth" cloth-place
      "where are kim and gita" travelers
      "what happened in the cart test" cart-test
      "how is the frame arranged" arrangement
      "which way did they choose" chosen-way}
    :village v))

(setv q "where is the frame"
      common #("catch the surprise with kim"
               "measure the frame with kim"
               q "set the frame across with kim" q
               "what happened in the cart test"
               "test the cart with kim" q
               "what happened in the cart test"
               "raise the frame with gita" q
               "compare the ways with gita"
               "which way did they choose")
      cart-route #("choose the cart way with kim"
                   "which way did they choose"
                   q "load the frame lengthwise with kim" q
                   "send gita ahead to the turn"
                   "where are kim and gita"
                   q "roll the cart to the turn with kim" q
                   "go to mirror turn"
                   q "rest the frame at the turn with kim" q
                   "give the frame at the turn with kim" q)
      lane-route #("choose the lane way with gita"
                   "which way did they choose"
                   "send gita for the cloth"
                   "where are kim and gita"
                   "go to mirror turn"
                   "where is the cloth"
                   "meet gita with the cloth"
                   "where is the cloth"
                   "send gita back to the lane"
                   "go to northmere lane"
                   "where is the cloth"
                   q "wrap the frame with gita" q
                   "where is the cloth"
                   "give the frame on the lane with kim" q))

(setv walkthroughs
  {"turn-gift" (+ common cart-route)
   "lane-gift" (+ common lane-route)})

(setv optional-walkthroughs
  {"turn-gift"
    (+ common #("hear the wood story from kim"
                "hear the gift wish from gita"
                "recall the cart test with kim")
       cart-route)
   "lane-gift"
    (+ common #("choose the lane way with gita"
                "hear the wood story from kim"
                "hear the gift wish from gita"
                "send gita for the cloth"
                "go to mirror turn"
                "meet gita with the cloth"
                "send gita back to the lane"
                "go to northmere lane"
                "recall the cart test with kim"
                "where is the cloth"
                q "wrap the frame with gita" q
                "give the frame on the lane with kim" q))})
