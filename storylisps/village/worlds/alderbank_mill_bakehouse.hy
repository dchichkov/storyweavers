"On Miller Row, Mina's paper boat tries to leave before its captain is ready."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bakehouse (v.fact "mill-bakehouse")
      road (v.fact "miller-row")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      mara (v.fact "mara-venn")
      tray "mina-voyage-tray"
      boat "mina-voyage-boat"
      box "mina-voyage-box"
      stone "mina-voyage-stone")

(assert (= (get bakehouse.fields "access") "public"))
(assert (= (bakehouse.attribute "window") "wide"))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (bakehouse.one "street") road.id)
             (in salim.id (bakehouse.targets "stewards"))
             (in mara.id (bakehouse.targets "workers"))
             (in salim.id (mina.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("mill-bakehouse" "miller-row" "mina-dari" "salim-dari" "mara-venn"))

(defn boat-place [w] (at-item w boat))
(defn stone-place [w] (at-item w stone))

(defn prediction [w]
  (cond
    (in "spill" w.story)
      "You predicted a smooth passage. When Mina tipped the tray, the boat slid onto the paving."
    (in "predict" w.story)
      "You predicted that the boat would stay on the tray when Mina tipped it. The test is still to come."
    True
      "You haven't made a prediction about Mina's first test."))

(defn choice [w]
  (cond
    (in "choose-box" w.story)
      "You chose the box for the boat's next stop."
    (in "choose-tray" w.story)
      "You chose the tray for the boat's next stop."
    (in "plan" w.story)
      "Mina has offered a stop in the box or another passage on the tray. You haven't chosen."
    True
      "Mina hasn't offered the two stops yet."))

(defn test-result [w]
  (cond
    (in "box-test" w.story)
      "Salim blew across the box. The boat stayed inside."
    (in "tray-test" w.story)
      "Mina tapped the weighted tray. The boat stayed on it."
    (in "spill" w.story)
      "At the first test the boat slid onto the paving. The next test hasn't happened."
    (in "predict" w.story)
      "The first test hasn't happened yet."
    True
      "There hasn't been a test yet."))

(defn mina-saw [w]
  (if (in "spill" w.story)
    "Mina saw the boat slide off the tipped tray. You can ask where it is now."
    "Mina hasn't seen the boat slide off the tray."))

(setv story-type
  (connected-story
    "Mina's Boat at the Wide Window"
    road.id
    "A paper boat noses toward the edge of a tray outside Mill Bakehouse. Mina catches the tray before the boat falls. ‘This is my sea,’ she says, very quietly. Salim is beside her; Mara has come out of the bakehouse and is watching by its wide window. Mina wants a passenger who will make a prediction before she sends the boat on a journey."
    "Join Mina's journey, test a prediction, and choose where her boat will make its next stop."
    {"box-end" #("boat-in-box" "The paper boat rests inside its box while Mina holds a place for a new passenger.")
     "tray-end" #("boat-on-tray" "The paper boat rests on its weighted tray, ready for another passage.")}

    #((Beat "invite" "offer-hand" mina.id
       "Mina puts one finger beside the boat, without touching it. ‘You can be the passenger,’ she says. ‘But you have to tell me what you think the sea will do.’ Salim smiles. ‘I'm only the wind, then?’ Mina gives him a quick look. ‘Not yet. First we have to get away from the window.’"
       "Mina invited the visitor to be her passenger."
       :pattern "offer ?thing a hand")

      (Beat "predict" "predict-passage" mina.id
       "You predict that the paper boat will stay on the tray when Mina tips it a little. Mina studies the boat's folded bottom. ‘I think so too,’ she says. Salim bends to see the edge, but says nothing yet. Mina puts both hands on the tray and waits for you to say when the journey should begin."
       "The visitor predicted that the boat would stay on the tipped tray."
       :after #("invite") :pattern "predict a smooth passage with ?thing")

      (Beat "spill" "start-voyage" mina.id
       "You give the word. Mina tips the tray, rather more than she meant to. The boat slips over the edge and lands on the paving with a soft tap. ‘Oh! My passenger!’ She sets the tray level again. Salim reaches toward the boat, then stops. Mina wants to see where it has landed before anyone moves it."
       "Mina tipped the tray; the boat slid onto the paving."
       :after #("predict") :reveal #(#(boat road.id))
       :pattern "start the voyage with ?thing")

      (Beat "observe" "study-fold" salim.id
       "Salim crouches beside the boat. ‘The bottom is still folded,’ he says. ‘I thought the edge would stop it, but the paper went right over.’ Mina bends beside him. She touches the paving near the boat, not the boat itself. The tray is level now, and the little box beside it has an open top."
       "Salim noticed that the tray edge did not stop the boat."
       :after #("spill") :pattern "study the fold with ?thing")

      (Beat "counter" "hear-baker" mara.id
       "Mara comes a little closer from the bakehouse window. ‘That was a quick crossing,’ she says, her voice soft. Mina explains that the boat is not bread and that the passenger is still aboard. Mara smiles. ‘Good. I was wondering if I ought to offer a roll.’ She points out the open box and the tray beside it."
       "Mara joined the game from outside the bakehouse."
       :after #("observe") :pattern "tell the voyage to ?thing")

      (Beat "plan" "plan-stop" mina.id
       "Mina looks from the boat on the paving to the box and the tray. ‘The box could be a quiet harbor,’ she says. ‘Or we could make the tray sea flat and try again.’ Salim offers a small stone to weight one corner of the tray. Mina makes you captain for this decision; neither plan moves the boat yet."
       "Mina offered the box or the weighted tray as the next stop."
       :after #("counter") :pattern "plan the next stop with ?thing")

      (Beat "choose-box" "choose-harbor" mina.id
       "You choose the box. Mina puts her hands around its open sides, leaving the boat where it landed. ‘A harbor with high walls,’ she says. Salim wonders aloud whether a little wind will still reach the paper. Mina thinks the boat will stay inside even if it does. She asks you to give her passenger a careful landing."
       "The visitor chose the box; the boat has not moved."
       :after #("plan") :group "next-stop"
       :pattern "choose the harbor with ?thing")

      (Beat "box-place" "land-boat" mina.id
       "You lift the paper boat from the paving and set it inside the open box. Its folded bottom rests on the box floor; its pointed ends are still visible from above. Mina leans over the edge. ‘Passenger, you can get off for a minute,’ she says. Salim keeps his hands away, ready to be the wind when she asks."
       "The visitor placed the boat inside the box."
       :after #("choose-box") :reveal #(#(boat box))
       :pattern "land the boat with ?thing")

      (Beat "box-test" "blow-harbor" salim.id
       "Salim blows across the open top. The paper gives a small rustle, but the boat stays inside. Mina peers over the side to make sure. ‘The wind got in, but it didn't get my passenger out,’ she says. Salim tries a quieter breath and laughs when the boat does not answer. The box stays where it is."
       "Salim's breath moved the paper but did not move the boat out of the box."
       :after #("box-place") :pattern "send a harbor wind with ?thing")

      (Beat "box-story" "name-harbor" mina.id
       "Mina calls the box the Harbor of One Boat. ‘There can be more boats later,’ she says, ‘but this is the first.’ Mara asks whether a baker is allowed to visit. Mina says yes, if the baker brings an imaginary loaf. Mara holds out an empty hand with great care, and Mina accepts the imaginary bread."
       "Mina named the harbor and welcomed Mara into the game."
       :after #("box-test") :pattern "name the harbor with ?thing")

      (Beat "box-end" "rest-harbor" mina.id
       "Mina gives the passenger a place beside the imaginary loaf. The boat remains visible inside the box. ‘We can sail again another day,’ she says, ‘but the harbor can keep it for now.’ Salim looks down at her little ship. ‘I'll remember to ask before I become a storm.’ Mina gives him a quick, firm nod."
       "Mina left the boat in its box for the next game."
       :after #("box-story") :pattern "rest at the harbor with ?thing")

      (Beat "choose-tray" "choose-sea" mina.id
       "You choose another passage on the tray. Mina looks at the corner where the boat went over. ‘A flat sea this time,’ she says. Salim points to the small stone he offered. He thinks its weight will help keep the tray steady. The boat remains on the paving while you decide where to set the stone."
       "The visitor chose the tray; the boat has not moved."
       :after #("plan") :group "next-stop"
       :pattern "choose the flat sea with ?thing")

      (Beat "weight" "weight-corner" salim.id
       "You lift the small stone from the paving and set it on a corner of the level tray. Salim presses the opposite edge lightly; the tray stays in place. ‘That gives it a little weight,’ he says. Mina makes a space for the boat beside the stone. She has not picked the boat up yet."
       "The visitor placed the stone on the tray."
       :after #("choose-tray") :reveal #(#(stone tray))
       :pattern "weight the corner with ?thing")

      (Beat "tray-place" "return-boat" mina.id
       "You lift the paper boat from the paving and set it on the tray, clear of the stone. Mina watches its pointed ends settle. ‘Passenger aboard,’ she says. This time she keeps her hands away from the edges. Salim asks her what she expects if she gives the tray a small tap rather than a tip."
       "The visitor returned the boat to the weighted tray."
       :after #("weight") :reveal #(#(boat tray))
       :pattern "return the boat with ?thing")

      (Beat "tray-test" "tap-sea" mina.id
       "Mina predicts that the boat will stay on the flat tray. She taps an edge with one finger. The stone makes a tiny sound against the tray, and the boat stays where you placed it. ‘That was a wave, not a hill,’ she says. Salim agrees that a tap and a tip are different sorts of journey."
       "Mina tapped the weighted tray; the boat stayed on it."
       :after #("tray-place") :pattern "tap the sea with ?thing")

      (Beat "tray-end" "sail-flat" mina.id
       "Mina points to the other end of the tray. ‘That's the next village. The passenger can see it from here.’ Mara offers the village an imaginary loaf, and Mina puts an imaginary coin beside the stone to pay. The real boat remains on the tray. Salim gives the small sea a bow without touching its edge."
       "Mina left the boat on the weighted tray for its next passage."
       :after #("tray-test") :pattern "sail to town with ?thing")

      (Beat "captain" "ask-captain" mina.id
       "‘Does a passenger get to be captain?’ you ask. Mina considers this. ‘On my boat, yes. The captain has to say what might happen before it happens, though.’ She makes a little circle in the air above the paper. ‘Then we can see if the captain was right. You don't have to know already.’"
       "Mina explained the part the passenger played in her game."
       :after #("invite") :pattern "ask ?thing about the captain")

      (Beat "edge" "ask-edge" salim.id
       "Salim says he had expected the edge of the tray to stop the boat. ‘I work with wood, but I didn't make this tray,’ he says. ‘I was looking at the edge and not at how much Mina tipped it.’ Mina gives him a bright look. ‘The sea surprised you too.’ He admits that it did."
       "Salim explained what he had expected about the edge, though he was mistaken."
       :after #("observe") :pattern "ask ?thing about the edge")

      (Beat "bread" "ask-bread" mara.id
       "Mara glances back at the wide bakehouse window. ‘A paper boat is a new kind of order for me,’ she says. ‘I'd have to ask if the customer wanted it folded or baked.’ Mina says a baked boat would be very good for a hungry passenger. Mara laughs. ‘It might be a short journey, then.’"
       "Mara made a joke about the boat and her work."
       :after #("counter") :pattern "ask ?thing about bread")

      (Beat "witness" "ask-slide" mina.id
       "Mina shows you the direction the boat took when it slipped: across the tray and over the edge. ‘I meant to make a little wave,’ she says, ‘but my hands made a hill.’ She doesn't claim it is still on the paving. ‘I saw it land, though. I heard the little tap as well.’"
       "Mina described the earlier slide and landing."
       :after #("spill") :pattern "ask ?thing about the slide")

      (Beat "paper" "ask-paper" salim.id
       "Salim remembers looking at the folded bottom after the fall. ‘It was still a boat,’ he says. ‘A bit of paper can surprise you. It can hold its shape and still slide faster than you expect.’ Mina asks if wood does that too. ‘Some wood does,’ he says, ‘and some stays where you put it.’"
       "Salim recalled the boat's folded bottom after the fall."
       :after #("observe") :pattern "ask ?thing about the paper")

      (Beat "passenger" "ask-passenger" mara.id
       "Mara says she liked hearing that the visitor was the passenger. ‘It made the fall sound much bigger than a bit of paper on paving,’ she says. Mina puts on a deep voice: ‘All passengers accounted for.’ Salim checks his empty hands and says he has not found anyone left behind. Mina's deep voice becomes a laugh."
       "Mara and Mina played with the idea of an imaginary passenger."
       :after #("plan") :pattern "ask ?thing about the passenger"))

    :rooms [road.id]
    :cast {mina.id road.id salim.id road.id mara.id road.id}
    :props {tray road.id boat tray box road.id stone road.id}
    :local {tray (Entity "feature" "the little tray" #("tray")
                         "A shallow tray with a small edge.")
            boat (Entity "feature" "the paper boat" #("boat")
                         "A small folded paper boat with two pointed ends.")
            box (Entity "feature" "the open box" #("box")
                        "A little box with an open top and a flat bottom.")
            stone (Entity "feature" "the small stone" #("stone")
                          "A small, flat stone.")}
    :fixtures [tray boat box stone]
    :open-holders {tray "on" box "in"}
    :aliases {mina.id #("mina") salim.id #("salim") mara.id #("mara")}
    :answers {"where is the paper boat" boat-place
              "where is the stone" stone-place
              "what was the prediction" prediction
              "what has the captain chosen" choice
              "what happened in the test" test-result
              "what did mina see" mina-saw}
    :village v))

(setv common
  #("offer mina a hand"
    "where is the paper boat"
    "predict a smooth passage with mina"
    "what was the prediction"
    "start the voyage with mina"
    "where is the paper boat"
    "study the fold with salim"
    "tell the voyage to mara"
    "plan the next stop with mina"))

(setv box-route
  #("choose the harbor with mina"
    "where is the paper boat"
    "land the boat with mina"
    "where is the paper boat"
    "send a harbor wind with salim"
    "what happened in the test"
    "name the harbor with mina"
    "rest at the harbor with mina"))

(setv tray-route
  #("choose the flat sea with mina"
    "where is the stone"
    "weight the corner with salim"
    "where is the stone"
    "where is the paper boat"
    "return the boat with mina"
    "where is the paper boat"
    "tap the sea with mina"
    "what happened in the test"
    "sail to town with mina"))

(setv walkthroughs
  {"box-end" (+ common box-route)
   "tray-end" (+ common tray-route)})

(setv optional-commands
  #("ask mina about the captain"
    "ask salim about the edge"
    "ask mara about bread"
    "ask mina about the slide"
    "ask salim about the paper"
    "ask mara about the passenger"
    "what did mina see"
    "what has the captain chosen"))

(setv optional-walkthroughs
  {"box-end" (+ common optional-commands box-route)
   "tray-end" (+ common optional-commands tray-route)})
