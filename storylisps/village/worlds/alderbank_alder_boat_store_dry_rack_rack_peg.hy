"A paper fish and a wooden peg on Wren Lane."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "alder-boat-store-dry-rack-rack-peg")
      rack (v.fact "alder-boat-store-dry-rack")
      store (v.fact "alder-boat-store")
      lane (v.fact "wren-lane")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      tray "penn-fish-tray"
      bowl "penn-fish-bowl"
      lid "penn-fish-lid"
      fish "penn-fish-paper"
      jug "penn-fish-jug"
      water "penn-fish-water"
      stone "penn-fish-stone"
      cloth "penn-fish-cloth")

(assert (= (peg.attribute "base") "wood"))
(assert (and (= (peg.one "owner") store.id)
             (= (peg.one "kept-at") rack.id)))
(assert (and (peg.allowed? "shift" jules.id)
             (peg.allowed? "take" jules.id)))
(assert (and (= (get rack.fields "access") "staff")
             (= (get store.fields "access") "staff")))
(assert (and (= (lane.attribute "access") "open")
             (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")))

(setv entry-room lane.id
      anchor-facts #("alder-boat-store-dry-rack-rack-peg"
                     "alder-boat-store-dry-rack"
                     "alder-boat-store"
                     "wren-lane"
                     "jules-penn"
                     "rafi-penn"))

(defn peg-place [w]
  (at-item w peg.id))

(defn fish-place [w]
  (if (in "uncover-fish" w.story)
    (at-item w fish)
    "The bowl is covered. Rafi says there is a fish inside, but you cannot see it yet."))

(defn water-result [w]
  (cond
    (in "turn-peg" w.story)
      "Jules turned the peg over and set it on the water again. It floated on that side too."
    (in "add-stone" w.story)
      "The peg floated, but the stone rolled off it into the bowl."
    (in "first-float" w.story)
      "Jules set the peg on the water. It floated, although Rafi expected it to sink."
    (in "fill-bowl" w.story)
      "There is water in the bowl, but the peg has not been tested in it yet."
    True
      "The water test has not happened yet."))

(defn plan-state [w]
  (cond
    (in "dry-peg" w.story)
      "Jules has taken the turned peg out of the water and laid it on the cloth."
    (in "turn-peg" w.story)
      "The turned peg is on the water. Jules has not dried it yet."
    (in "clear-stone" w.story)
      "The stone is back on the tray; the peg is still on the water."
    (in "add-stone" w.story)
      "The stone has rolled into the bowl. The peg is still on the water."
    (in "choose-turn" w.story)
      "You chose to test the other side. Jules has not turned the peg yet."
    (in "choose-load" w.story)
      "You chose to try the stone. It has not been placed on the peg yet."
    (in "compare-tests" w.story)
      "You can try a stone on the peg or ask Jules to turn it over."
    True
      "No second test has been chosen."))

(defn joke-state [w]
  (cond
    (in "uncover-fish" w.story)
      "Rafi's fish is cut from paper. He hid it under the lid and called it a swimming peg."
    (in "hear-joke" w.story)
      "Rafi says the swimming peg is under the lid. He is trying not to laugh."
    True
      "Rafi has announced a swimming peg under the lid."))

(defn stone-place [w]
  (at-item w stone))

(setv story-type
  (connected-story
    "Rafi's Swimming Peg"
    lane.id
    "‘The peg is swimming!’ Rafi calls. He stands on Wren Lane beside a covered bowl, with Jules looking over his shoulder. The bowl gives a small paper rustle. Rafi presses his lips together, but his smile gives him away. A tray, a jug, a cloth and a smooth stone are ready beside the bowl. Jules wants to know what his boy has hidden."
    "Find Rafi's joke, predict what the wooden peg will do in water, and choose a way to test the result."
    {"load-end" #("stone-test" "The peg floats in the bowl, and the stone rests on the tray.")
     "turn-end" #("other-side-test" "The peg rests on the cloth after floating on both sides.")}

    #((Beat "hear-joke" "hear-joke" rafi.id
       "Rafi puts one hand over the lid. ‘A swimming peg,’ he says again, in a low voice. ‘It doesn't need a boat.’ Jules bends to listen. There is that rustle once more, and Rafi's shoulders begin to shake. ‘You can find out,’ he tells you, moving his hand away. ‘But Dad has to guess first.’"
       "Rafi invited you to find out about his joke."
       :pattern "ask ?thing about the joke")

      (Beat "try-early" "try-early" jules.id
       "‘Let's float the real peg,’ you suggest. Jules reaches toward the covered bowl, then stops. ‘I can't do it yet. The peg is on the Dry Rack shelf inside the store, not in there.’ Rafi gives a small laugh through his nose. Jules opens his empty hand for you to see. Nothing has been placed in the bowl."
       "An early attempt failed because the real peg was still inside."
       :after #("hear-joke")
       :pattern "try to float the peg with ?thing")

      (Beat "uncover-fish" "uncover-fish" rafi.id
       "You lift the lid from the bowl and set it on the tray. Under it lies a paper fish with a peg drawn across its middle. Rafi makes a little swimming sound. Jules looks at it, then laughs. ‘You said it was a peg, not a picture of one!’ Rafi taps the fish. ‘It's swimming in air.’"
       "You uncovered Rafi's paper fish."
       :after #("try-early")
       :reveal #(#(lid tray))
       :pattern "uncover the bowl with ?thing")

      (Beat "bring-peg" "bring-peg" jules.id
       "Jules smiles at the drawing. ‘Shall we find out what the real one does?’ He goes into the store and returns with the Dry Rack peg, placing it on the tray. It is gray, plain and rounded, with the smell of wood. Rafi holds his hands behind his back and studies it. The paper fish remains in the bowl."
       "Jules brought the store's peg out and set it on the tray."
       :after #("uncover-fish")
       :reveal #(#(peg.id tray))
       :pattern "ask ?thing to bring the peg")

      (Beat "predict-sink" "predict-sink" rafi.id
       "You point at the peg. ‘I think it will sink.’ Rafi nods hard. ‘Me too. It's much heavier than my fish.’ Jules turns the paper fish gently with one finger. ‘That's a guess we can try,’ he says. Rafi looks from the wood to the empty bowl, then moves his face close to the rim."
       "You and Rafi predicted that the peg would sink."
       :after #("bring-peg")
       :pattern "predict the peg will sink with ?thing")

      (Beat "fill-bowl" "fill-bowl" bowl
       "You lift the paper fish out and lay it on the tray, clear of the jug. Then you pour water into the bowl. It makes a bright little sound against the bottom and settles below the rim. Rafi watches the fish stay dry. ‘Now there's real water,’ he says. Jules keeps the peg on the tray for the moment."
       "You moved the fish aside and filled the bowl."
       :after #("predict-sink")
       :reveal #(#(fish tray) #(water bowl))
       :pattern "fill ?thing for the test")

      (Beat "first-float" "first-float" jules.id
       "Jules lowers the peg onto the water and lets go. It dips, rocks once and comes back up. Rafi waits with his mouth open. The peg stays at the surface. ‘But it's heavier than my fish!’ he says. Jules does not push it down or answer at once. He lets Rafi see the water all around its sides."
       "Jules set the peg on the water; it floated."
       :after #("fill-bowl")
       :reveal #(#(peg.id bowl))
       :pattern "ask ?thing to float the peg")

      (Beat "compare-tests" "compare-tests" rafi.id
       "Rafi puts his chin near the rim. ‘Maybe the top is the floating side,’ he says. ‘Or maybe it just needs something heavy.’ You point out the smooth stone and the other side of the peg. Jules offers to turn the peg if you want, or you can try the stone. Neither test has begun."
       "Rafi suggested two ways to test the floating peg."
       :after #("first-float")
       :pattern "compare the tests with ?thing")

      (Beat "choose-load" "choose-load" rafi.id
       "‘Let's try the stone,’ you say. Rafi holds one finger above it without touching. ‘If the stone stays on, will the peg go down?’ Jules says you can set it gently on the middle and watch. For now the stone remains on the tray and the peg remains on the water. Rafi draws his hand back to give you room."
       "You chose the stone test without moving the stone."
       :after #("compare-tests")
       :group "second-test"
       :pattern "choose the stone test with ?thing")

      (Beat "add-stone" "add-stone" stone
       "You lower the smooth stone onto the middle of the floating peg. For a moment it stays there. Then the peg tips, the stone rolls off with a plop, and water rings spread to the rim. The peg rocks back up. Rafi jumps at the sound. The stone is now at the bottom of the bowl, not on the peg."
       "You tried the stone; it rolled off into the bowl."
       :after #("choose-load")
       :reveal #(#(stone bowl))
       :pattern "balance ?thing on the peg")

      (Beat "watch-load" "watch-load" rafi.id
       "Rafi peers through the water. ‘I thought it would ride on top,’ he says. He points at the stone below and the peg above. Jules asks whether the stone stayed on long enough to tell what a steady load would do. Rafi shakes his head. ‘It fell off first. I saw it roll.’"
       "Rafi noticed that the stone rolled off before it could stay as a load."
       :after #("add-stone")
       :pattern "trace the splash with ?thing")

      (Beat "clear-stone" "clear-stone" stone
       "You reach into the bowl and lift the stone out. Drops run over your fingers onto the tray as you set it down beside the paper fish. The peg moves in the ripples but remains at the surface. Rafi watches until the water is still again. ‘The stone went down by itself,’ he says."
       "You returned the wet stone to the tray."
       :after #("watch-load")
       :reveal #(#(stone tray))
       :pattern "rescue ?thing from the water")

      (Beat "load-end" "load-end" jules.id
       "Jules puts the cloth within reach, but leaves the peg floating while Rafi watches it. ‘We can dry it in a moment,’ he says. Rafi touches the wet stone on the tray. ‘I want to try a different stone another day,’ he says. ‘One that won't roll away.’ Jules smiles. ‘Then we'll see what that one does.’"
       "The peg remains afloat after the stone was removed."
       :after #("clear-stone")
       :pattern "finish the stone test with ?thing")

      (Beat "choose-turn" "choose-turn" rafi.id
       "‘Let's try the other side,’ you say. Rafi leans around the bowl as if he can see underneath the peg from the pavement. ‘Maybe that side wants to go down,’ he says. Jules holds his hand near the water, waiting for you to ask him to turn it. The peg has not moved yet."
       "You chose the other-side test without turning the peg."
       :after #("compare-tests")
       :group "second-test"
       :pattern "choose the turning test with ?thing")

      (Beat "turn-peg" "turn-peg" jules.id
       "Jules lifts the peg just clear of the water, rolls it over between his fingers and lowers the other side onto the surface. A drop runs from its rounded end. The peg dips and rises again. Rafi waits, counting softly to five. ‘That side floats too,’ he says, his voice a little disappointed and a little pleased."
       "Jules turned the peg over; it floated on the other side."
       :after #("choose-turn")
       :reveal #(#(peg.id bowl))
       :pattern "ask ?thing to turn the peg")

      (Beat "compare-sides" "compare-sides" rafi.id
       "Rafi points to one end, then the other. ‘I can't see a special floating side,’ he says. He had been sure the peg would sink when it was turned. Jules lets him watch the quiet water a little longer. ‘You changed your mind,’ Jules says. Rafi grins. ‘The peg made me.’"
       "Rafi changed his mind about a special floating side."
       :after #("turn-peg")
       :pattern "compare the sides with ?thing")

      (Beat "dry-peg" "dry-peg" jules.id
       "Jules lifts the peg out and lays it on the cloth. Water leaves a dark mark under the wood. He rolls the cloth gently against the peg while Rafi watches the empty surface of the bowl. ‘It didn't sink either way,’ Rafi says. The stone is still dry on the tray; nobody used it in this test."
       "Jules moved the peg from the bowl to the cloth."
       :after #("compare-sides")
       :reveal #(#(peg.id cloth))
       :pattern "ask ?thing to dry the peg")

      (Beat "turn-end" "turn-end" rafi.id
       "Rafi picks up his paper fish by one dry corner and holds it beside the cloth. ‘This one swims in air. That one swims in water,’ he says. Jules laughs, then points to the wet mark spreading under the peg. Rafi puts the fish back on the tray, well away from the mark."
       "Rafi compared his paper fish with the peg on the cloth."
       :after #("dry-peg")
       :pattern "finish the turning test with ?thing")

      (Beat "ask-shelf" "ask-shelf" jules.id
       "‘The Dry Rack is inside the store,’ Jules says. ‘The peg is kept on its high shelf, ready to hang things. The store owns it, and I can shift it.’ He rubs a thumb and finger together. ‘It feels like wood because it is wood. I'll see it gets back to its shelf when we're finished.’"
       "Jules explained where the store keeps its peg."
       :after #("bring-peg")
       :pattern "ask ?thing about the shelf")

      (Beat "ask-fish" "ask-fish" rafi.id
       "Rafi holds up two fingers to show the size of the fish he drew. ‘I wanted Dad to think there was a real peg in the bowl,’ he says. ‘Then he would open it and find my fish.’ He tries the swimming sound again, much louder. Jules puts a hand over one ear and asks for a quieter fish."
       "Rafi explained how he planned the joke."
       :after #("uncover-fish")
       :pattern "ask ?thing how the joke worked")

      (Beat "ask-guess" "ask-guess" rafi.id
       "‘I thought heavy things went down,’ Rafi says. He spreads his hands to show how sure he was before the peg met the water. ‘The paper is lighter, so I thought it would stay up and the peg wouldn't.’ He looks at his drawing. ‘I didn't actually try the paper in the water.’"
       "Rafi explained his earlier guess without claiming he tested the paper."
       :after #("first-float")
       :pattern "ask ?thing about the guess")

      (Beat "ask-shape" "ask-shape" jules.id
       "Jules traces an oval in the air. ‘The peg is rounded, so the stone might roll. That doesn't tell us everything the wood will do in water.’ Rafi traces a much larger oval with both hands. Jules tries to make a smaller one inside it, and Rafi closes his hands before he can finish."
       "Jules pointed out the peg's rounded shape."
       :after #("first-float")
       :pattern "ask ?thing about the shape"))

    :rooms [lane.id store.id rack.id]
    :closed [store.id rack.id]
    :cast {jules.id lane.id rafi.id lane.id}
    :props {peg.id rack.id
            tray lane.id
            bowl lane.id
            lid bowl
            fish bowl
            jug tray
            water None
            stone tray
            cloth tray}
    :local {tray (Entity "feature" "the tray" #("tray")
                   "A shallow tray beside the bowl.")
            bowl (Entity "feature" "the bowl" #("bowl")
                   "A wide bowl with a smooth rim.")
            lid (Entity "feature" "the lid" #("lid")
                  "A flat lid sized for the bowl.")
            fish (Entity "feature" "the paper fish" #("fish" "paper fish")
                   "A paper fish with a peg drawn across its middle.")
            jug (Entity "feature" "the jug" #("jug")
                  "A small jug for pouring water.")
            water (Entity "feature" "the water" #("water")
                    "Clear water.")
            stone (Entity "feature" "the smooth stone" #("stone" "smooth stone")
                    "A small, smooth, rounded stone.")
            cloth (Entity "feature" "the cloth" #("cloth")
                    "A folded cloth with room for the peg.")}
    :fixtures [peg.id tray bowl lid fish jug water stone cloth]
    :open-holders {tray "on" bowl "in" cloth "on"}
    :holder-covers {bowl lid}
    :aliases {jules.id #("jules")
              rafi.id #("rafi")
              peg.id #("peg" "dry rack peg")}
    :answers {"where is the peg" peg-place
              "where is the paper fish" fish-place
              "what did the water show" water-result
              "what is the plan" plan-state
              "what is the joke" joke-state
              "where is the stone" stone-place}
    :village v))

(setv common
  #("ask rafi about the joke"
    "where is the peg"
    "try to float the peg with jules"
    "where is the peg"
    "uncover the bowl with rafi"
    "where is the peg"
    "ask jules to bring the peg"
    "where is the peg"
    "predict the peg will sink with rafi"
    "where is the peg"
    "fill bowl for the test"
    "where is the peg"
    "ask jules to float the peg"
    "where is the peg"
    "compare the tests with rafi"
    "where is the peg"))

(setv load-route
  #("choose the stone test with rafi"
    "where is the peg"
    "balance stone on the peg"
    "where is the peg"
    "trace the splash with rafi"
    "where is the peg"
    "rescue stone from the water"
    "where is the peg"
    "finish the stone test with jules"
    "where is the peg"))

(setv turn-route
  #("choose the turning test with rafi"
    "where is the peg"
    "ask jules to turn the peg"
    "where is the peg"
    "compare the sides with rafi"
    "where is the peg"
    "ask jules to dry the peg"
    "where is the peg"
    "finish the turning test with rafi"
    "where is the peg"))

(setv walkthroughs
  {"load-end" (+ common load-route)
   "turn-end" (+ common turn-route)})

(setv optional-common
  (+ common
     #("ask jules about the shelf"
       "where is the peg"
       "ask rafi how the joke worked"
       "where is the peg"
       "ask rafi about the guess"
       "where is the peg"
       "ask jules about the shape"
       "where is the peg")))

(setv optional-walkthroughs
  {"load-end" (+ optional-common load-route)
   "turn-end" (+ optional-common turn-route)})
