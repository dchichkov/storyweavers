"An oval on a card gives Tess and her neighbors two ways to see a ring."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "tess-lark-key-ring")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      edna (v.fact "edna-marsh")
      home (v.fact "birchfield-29-birch-walk")
      walk (v.fact "birch-walk")
      rise (v.fact "kite-rise"))

(assert (and (= (ring.one "owner") tess.id)
             (ring.allowed? "shift" tess.id)
             (ring.allowed? "lend" tess.id)))
(assert (and (= (ring.attribute "base") "steel")
             (= (ring.attribute "hue") "blue")
             (= (ring.attribute "mark") "none")))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")
             (= (get edna.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") walk.id)))
(assert (and (= (walk.attribute "access") "open")
             (in rise.id (walk.targets "joins"))))

(setv entry-room walk.id
      anchor-facts #("tess-lark-key-ring" "tess-lark" "noel-kim"
                     "edna-marsh" "birchfield-29-birch-walk"
                     "birch-walk" "kite-rise")
      card "lark-oval-card"
      front "lark-front-stand"
      side "lark-side-stand"
      tray "lark-street-tray"
      peg "lark-street-peg")

(defn card-place [w] (at-item w card))
(defn ring-place [w] (at-item w ring.id))

(defn joke-state [w]
  (cond
    (in "edge-view" w.story)
      "The blue oval is paint on the card. Its thin edge gave the joke away."
    (in "front-view" w.story)
      "From the front, the blue oval looks like a ring caught at the card's notch. You haven't checked its edge yet."
    (in "noel-prop" w.story)
      "Noel has invited you to look at the blue shape from the front. He hasn't explained it."
    True
      "Noel says Tess's ring is caught on his card. Tess hasn't checked his claim."))

(defn choice-state [w]
  (cond
    (in "tray-finish" w.story)
      "Tess's ring is lying on the tray for the moment."
    (in "peg-finish" w.story)
      "Tess's ring is hanging on the little street peg for the moment."
    (in "tray-place" w.story)
      "Tess has laid her ring on the tray."
    (in "peg-place" w.story)
      "Tess has hung her ring on the little street peg."
    (in "tray-choice" w.story)
      "Tess has agreed to use the tray. Her ring hasn't been moved there yet."
    (in "peg-choice" w.story)
      "Tess has agreed to use the street peg. Her ring hasn't been moved there yet."
    (in "offer" w.story)
      "Tess has offered a short look with the ring either on the tray or on the street peg."
    True
      "Tess hasn't offered a place for the ring yet."))

(defn tess-find [w]
  (if (in "pocket-check" w.story)
    "Tess found her own plain blue steel ring in her pocket. What Noel showed was not that ring."
    "Tess hasn't checked her pocket during the joke."))

(defn edge-state [w]
  (cond
    (in "edge-view" w.story)
      "From the side you saw a flat card and a narrow blue line. The oval is painted, not a ring."
    (in "swing-card" w.story)
      "The card is on the side stand now. Its edge is ready to check."
    (in "front-view" w.story)
      "The front view made the oval look as if it stood away from the card. You haven't changed the card's position yet."
    True
      "You haven't checked either view of the card yet."))

(defn comparison-state [w]
  (cond
    (in "tray-test" w.story)
      "The real ring lay flat on the tray when you compared it with Noel's painted oval."
    (in "peg-test" w.story)
      "The real ring hung from the street peg when you compared it with Noel's painted oval."
    (in "pocket-check" w.story)
      "Tess showed you the real ring in her hand, then kept it with her. You haven't compared it on a support."
    True
      "You haven't seen Tess's ring during the joke yet."))

(setv p1 #("bluff")
      p2 (+ p1 #("noel-prop"))
      p3 (+ p2 #("front-view"))
      p4 (+ p3 #("swing-card"))
      p5 (+ p4 #("edge-view"))
      p6 (+ p5 #("pocket-check"))
      p7 (+ p6 #("edna-wish"))
      p8 (+ p7 #("offer")))

(setv story-type
  (connected-story
    "Tess and the Painted Oval"
    walk.id
    "‘Your ring is stuck to my card!’ Noel calls. Tess stops beside him on Birch Walk, a hand at her deep pocket. A blue oval seems to hang at a notch in his card. Edna leans closer. ‘Don't pull it,’ she says. Noel's quick smile makes Tess narrow her eyes. Two small stands, a tray and a little street peg are beside them, near the joining of Kite Rise."
    "Find out what Noel has done, then help Tess choose where to show her own ring."
    {"tray-finish" #("ring-on-tray" "The blue steel ring rests flat on the street tray, where Tess can pick it up.")
     "peg-finish" #("ring-on-peg" "The blue steel ring hangs from the little street peg, where Tess can lift it off.")}
    #(
      (Beat "bluff" "catch-bluff" tess.id
        "Tess looks from Noel to the oval. ‘That would be a fine trick,’ she says in her low voice, though her hand stays at her pocket. ‘I brought my ring out with me. I don't remember giving it to you.’ Noel holds up both hands and smiles. Edna asks you to find out what is on the card before anyone tries to pull it free."
        "Tess questions Noel's claim."
        :pattern "catch the joke with ?thing")
      (Beat "noel-prop" "hear-prop" noel.id
        "Noel sets the card on the front stand. ‘I only said it looked stuck,’ he says, a little too quickly. The notch at the top frames a blue oval. In the soft light it seems to stand just in front of the card. ‘Have a proper look from here,’ he adds. He does not touch Tess's pocket or claim to have opened it."
        "Noel invites a front view without explaining the oval."
        :after p1 :pattern "hear the card story from ?thing")
      (Beat "front-view" "study-front" card
        "From the front, the blue oval seems to pass through the notch and hang clear of the card. Its edge is dark enough to look like a shadow. Tess bends her head. ‘I thought I had put it away,’ she says. Noel presses his lips together. Edna points toward the second stand, a little to one side. ‘Would that change the look?’"
        "The front view makes the painted oval look like a hanging ring."
        :after p2 :pattern "study the front of ?thing")
      (Beat "swing-card" "swing-card" card
        "You lift the card from the front stand and set it on the side stand, turning it so its thin edge faces the first place. The card gives a dry little tap against the wood. Noel steps back to let you work. The front stand is empty now; the card is still upright, but the blue shape is no longer presented face on."
        "The visitor moved the card from the front stand to the side stand."
        :after p3 :reveal #(#(card side))
        :pattern "swing ?thing to the side")
      (Beat "edge-view" "check-edge" card
        "At the edge, the blue oval becomes a narrow line on the flat card. You move your head a little and see the paint spread out again. Nothing hangs from the notch. Noel lets out the laugh he has been holding. ‘I drew the dark edge to fool you,’ he admits. Tess gives him a long look, then begins to smile."
        "The side view reveals the oval as paint."
        :after p4 :pattern "check the edge of ?thing")
      (Beat "pocket-check" "invite-pocket" tess.id
        "Tess reaches into her pocket and opens her hand just long enough for you to see her real ring: plain, dull blue steel, rounded and whole. Then she closes her fingers around it. ‘I nearly told you to get it off that card,’ she says to Noel. ‘Next time I'll check my pocket first.’ Noel's smile turns a little awkward."
        "Tess found her own ring and keeps it in her hand."
        :after p5 :pattern "invite ?thing to check her pocket")
      (Beat "edna-wish" "hear-edna" edna.id
        "Edna laughs softly. ‘I thought the painted one was real too. I'd like to see what the real one looks like from both places, while I still can't trust my eyes.’ She points to the tray and the little peg. Tess turns the ring in her closed hand. Noel offers to keep the card where it is for the comparison."
        "Edna wants to compare the real ring with the painted shape."
        :after p6 :pattern "hear the wish from ?thing")
      (Beat "offer" "offer-places" tess.id
        "Tess considers the two supports. ‘I'll put my ring down for a moment, if you'd like to compare them,’ she says. ‘Flat on the tray, or hanging on that little peg?’ She keeps it in her hand while you decide. The tray gives a broad view of the oval; the peg would let it hang clear. Neither is her hook at home."
        "Tess offered two temporary places for her ring."
        :after p7 :pattern "weigh the places with ?thing")

      (Beat "tray-choice" "choose-tray" tess.id
        "You suggest the tray. Tess nods. ‘Flat, then. I can see the whole shape without it turning.’ Edna likes the broad view; Noel says the painted oval may look less good beside the real thing. Tess has not put the ring down yet. She waits for you to clear the view of the tray before she opens her hand."
        "Tess chose the tray; the ring is still in her hand."
        :after p8 :group "ring-rest" :pattern "choose the tray with ?thing")
      (Beat "tray-place" "place-tray" tess.id
        "You make room beside the tray, and Tess opens her hand. She lays her own ring flat on its surface. The blue steel is dull in the soft light, and the whole oval can be seen against the pale tray. Noel bends down, then moves his head until the card is in view too. Tess leaves the ring where she put it."
        "Tess moved her ring from her hand onto the tray."
        :after (+ p8 #("tray-choice")) :reveal #(#(ring.id tray))
        :pattern "set the ring on the tray with ?thing")
      (Beat "tray-test" "compare-tray" edna.id
        "You crouch with Edna at the tray. The real ring has an opening all the way through; on the card, blue paint lies on the surface around a patch of plain card. Edna moves her head and the steel edge changes its look, while the painted edge stays on the card. ‘There,’ she says. ‘Now my eyes agree with my fingers.’"
        "Edna compared the ring on the tray with the painted oval."
        :after (+ p8 #("tray-choice" "tray-place"))
        :pattern "compare the tray view with ?thing")
      (Beat "tray-finish" "finish-tray" tess.id
        "Tess leans beside Edna and looks at the two oval shapes. ‘Yours is very good from the front, Noel. Mine is better at being a ring.’ Noel gives a bow over the card, and Edna laughs. Tess leaves her ring flat on the tray for the moment, close enough to pick up when she is ready to go. The card remains on the side stand."
        "The real ring remains on the tray for the moment."
        :after (+ p8 #("tray-choice" "tray-place" "tray-test"))
        :pattern "finish the tray view with ?thing")

      (Beat "peg-choice" "choose-peg" tess.id
        "You suggest the little street peg. Tess holds her hand beside it without opening her fingers. ‘Hanging, then. We can see whether the edge can still fool us when it turns.’ Noel glances at the painted oval and grins. Edna moves to give Tess room. The ring has not been hung yet; Tess is still deciding how to catch it on the peg."
        "Tess chose the street peg; the ring is still in her hand."
        :after p8 :group "ring-rest" :pattern "choose the peg with ?thing")
      (Beat "peg-place" "place-peg" tess.id
        "Tess opens her hand and slips her ring over the little street peg. It hangs clear and turns once before settling, a blue oval with the pale street showing through it. Noel watches without touching it. ‘Mine never did that,’ he says. Tess keeps her hand nearby until the ring is still, then steps back to let Edna see."
        "Tess moved her ring from her hand onto the street peg."
        :after (+ p8 #("peg-choice")) :reveal #(#(ring.id peg))
        :pattern "hang the ring on the peg with ?thing")
      (Beat "peg-test" "compare-peg" edna.id
        "You stand beside Edna and change your angle on the hanging ring. Its opening narrows as you move, then widens again. The paint on the card has no opening at all; the pale middle is part of the card. ‘I can see why I thought it was real,’ Edna says. ‘But that little turn gives Tess's ring away.’ Noel makes the card bow to her."
        "Edna compared the ring on the peg with the painted oval."
        :after (+ p8 #("peg-choice" "peg-place"))
        :pattern "compare the peg view with ?thing")
      (Beat "peg-finish" "finish-peg" tess.id
        "Tess looks through the hanging ring toward Noel. ‘A very small window,’ she says. ‘Just large enough to see a man who owes me a better joke.’ Noel laughs and offers her the card; she shakes her head. Her ring stays on the street peg for the moment, ready for her to lift off. The painted card remains on the side stand."
        "The real ring remains on the street peg for the moment."
        :after (+ p8 #("peg-choice" "peg-place" "peg-test"))
        :pattern "finish the peg view with ?thing")

      (Beat "noel-motive" "ask-motive" noel.id
        "Noel admits that he made the card to see if he could draw an edge that looked real. ‘I meant Tess to laugh at once. When she reached for her pocket, I saw I'd made her wonder if she'd lost the ring.’ He rubs the back of his neck. ‘I should have let her in on it sooner.’ Tess says she did enjoy finding him out."
        "Noel admits his joke made Tess wonder about her ring."
        :after p6 :pattern "ask ?thing why he made the card")
      (Beat "tess-ring" "ask-ring" tess.id
        "‘It's mine,’ Tess says. ‘I use it to unlock, and I usually keep it on the hook at home.’ She smiles at Noel. ‘A painted one wouldn't be much help there.’ She has brought the real ring outside herself. She is happy to show it, but she hasn't offered it for anyone else to take or carry away."
        "Tess explains whose ring it is and where she usually keeps it."
        :after p6 :pattern "ask ?thing about her ring")
      (Beat "edna-memory" "hear-memory" edna.id
        "Edna describes the first view carefully. ‘Earlier, from the front stand, I saw a blue oval at the notch. I thought it was a ring, but I didn't see it move or hear it touch the card.’ She smiles at her own words. ‘I had a good look and still filled in the rest myself. The side view gave me something different.’"
        "Edna separates what she saw earlier from what she guessed."
        :after p5 :pattern "hear what ?thing saw earlier")
      (Beat "noel-paint" "ask-paint" noel.id
        "Noel points to the dark line he painted along one side of the oval. ‘That was the bit I worked on. I wanted it to look as if the blue stood away from the card.’ He says he used the notch to draw the eye to the shape. ‘From the edge, though, there's no place for my little shadow to hide.’"
        "Noel explains the dark painted edge."
        :after p5 :pattern "ask ?thing about the painted edge")
      (Beat "stand-spacing" "pace-junction" rise.id
        "From Kite Rise, the two stands are easy to tell apart. Their legs no longer line up as they did from the first place on Birch Walk. A few steps make the gap between them seem wider. Edna's quiet laugh reaches you from the other street. The paved way back to the card is open, and Noel has left the stands where they are."
        "The visitor checked the stands from the joining street."
        :after p5 :pattern "pace the junction at ?thing")
      (Beat "edna-edges" "ask-edges" edna.id
        "Edna holds up a finger and turns it slowly. ‘A real edge can change when I move. Paint can give me a good picture of one, but it's still on the surface.’ She is pleased with the card as well as the ring. ‘Don't rub it out, Noel. I'd like another look when my eyes have had a rest.’"
        "Edna describes why changing the view helped her."
        :after p5 :pattern "ask ?thing about edges")
    )
    :rooms [walk.id rise.id home.id]
    :closed [home.id]
    :cast {tess.id walk.id noel.id walk.id edna.id walk.id}
    :props {ring.id tess.id
            card front
            front walk.id
            side walk.id
            tray walk.id
            peg walk.id}
    :local {
      card (Entity "feature" "the oval card" #("card")
        "A thin card with a notch and a blue oval on one face.")
      front (Entity "feature" "the front stand" #("front stand")
        "A small wooden support, set to hold the card facing the first viewing place.")
      side (Entity "feature" "the side stand" #("side stand")
        "A second wooden support, set a little to one side of the first.")
      tray (Entity "feature" "the street tray" #("tray")
        "A pale tray with room for Tess's ring to lie flat.")
      peg (Entity "feature" "the street peg" #("peg")
        "A little peg on a support beside the tray, with room to hang a ring.")}
    :fixtures [ring.id card front side tray peg]
    :open-holders {front "on" side "on" tray "on" peg "on"}
    :aliases {tess.id #("tess") noel.id #("noel") edna.id #("edna")
              ring.id #("ring" "key ring")}
    :answers {
      "where is the card" card-place
      "where is the ring" ring-place
      "what is the blue oval" joke-state
      "what did tess find" tess-find
      "what changed at the edge" edge-state
      "what did they choose" choice-state
      "what did edna compare" comparison-state}
    :village v))

(setv common
  #("catch the joke with tess"
    "hear the card story from noel"
    "study the front of card"
    "where is the card"
    "swing card to the side"
    "where is the card"
    "check the edge of card"
    "where is the ring"
    "invite tess to check her pocket"
    "where is the ring"
    "hear the wish from edna"
    "weigh the places with tess"))

(setv walkthroughs
  {"tray-finish"
    (+ common #("where is the ring"
                "choose the tray with tess"
                "where is the ring"
                "set the ring on the tray with tess"
                "where is the ring"
                "compare the tray view with edna"
                "finish the tray view with tess"))
   "peg-finish"
    (+ common #("where is the ring"
                "choose the peg with tess"
                "where is the ring"
                "hang the ring on the peg with tess"
                "where is the ring"
                "compare the peg view with edna"
                "finish the peg view with tess"))})

(setv optional-walkthroughs
  {"tray-finish"
    (+ common #("ask noel why he made the card"
                "ask tess about her ring"
                "hear what edna saw earlier"
                "ask noel about the painted edge"
                "ask edna about edges"
                "go to kite rise"
                "pace the junction at kite rise"
                "go to birch walk"
                "choose the tray with tess"
                "set the ring on the tray with tess"
                "compare the tray view with edna"
                "finish the tray view with tess"))
   "peg-finish"
    (+ common #("ask noel why he made the card"
                "ask tess about her ring"
                "hear what edna saw earlier"
                "ask noel about the painted edge"
                "ask edna about edges"
                "go to kite rise"
                "pace the junction at kite rise"
                "go to birch walk"
                "choose the peg with tess"
                "hang the ring on the peg with tess"
                "compare the peg view with edna"
                "finish the peg view with tess"))})
