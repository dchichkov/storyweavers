"An unexpected return on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-27-orchard-bank-doormat")
      home (v.fact "birchfield-27-orchard-bank")
      street (v.fact "orchard-bank")
      road (v.fact "birch-walk")
      ari (v.fact "ari-kim")
      anwar (v.fact "anwar-hess")
      noel (v.fact "noel-kim")
      path "welcome-sun-path"
      tray "welcome-sun-tray"
      ribbon "welcome-sun-ribbon"
      card "welcome-sun-card"
      slip "welcome-sun-slip"
      offstage "welcome-sun-turn")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" ari.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in noel.id (ari.targets "parent"))
             (in noel.id (anwar.targets "neighbor"))
             (in road.id (street.targets "joins"))))
(assert (and (= (get ari.fields "pronouns") "they")
             (= (get anwar.fields "pronouns") "he")
             (= (get noel.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("birchfield-27-orchard-bank-doormat"
                     "birchfield-27-orchard-bank" "orchard-bank"
                     "ari-kim" "anwar-hess" "noel-kim" "birch-walk"))

(defn card-place [w] (at-item w card))
(defn ribbon-place [w] (at-item w ribbon))
(defn slip-place [w] (at-item w slip))
(defn mat-place [w] (at-item w mat.id))

(defn path-state [w]
  (if (in "free-path" w.story)
    "The ribbon is off the path. You can ask where the ribbon is now."
    "Ari's ribbon is stretched across part of the path."))

(defn arrival-state [w]
  (if (in "arrival" w.story)
    "Noel has arrived on Orchard Bank. Ari folded the little slip into their hand when they saw him."
    "Noel has not arrived. Ari and Anwar are waiting for him on Orchard Bank."))

(defn welcome-state [w]
  (cond
    (in "tray-ribbon" w.story) "The card and ribbon are on Anwar's tray."
    (in "tray-card" w.story) "The card is on Anwar's tray. Ari still has the ribbon."
    (in "hand-ribbon" w.story) "Noel has the card and the ribbon."
    (in "hand-card" w.story) "Noel has the card. Ari still has the ribbon."
    (in "choose-tray" w.story) "Ari chose the tray. The card is still in their hand."
    (in "choose-hand" w.story) "Ari chose to give Noel the card. It is still in their hand."
    (in "compare" w.story) "Ari can show the card on the tray or give it to Noel. They have not chosen yet."
    True "Ari has a card for Noel, but has not chosen how to show it."))

(setv story-type
  (connected-story
    "A Sun for Noel"
    street.id
    "A yellow ribbon flies out of Ari's hands and lands across the paved path on Orchard Bank. ‘A sun needs a long ray,’ they say. Anwar catches the other end before it blows farther, but someone coming along the path would have to step over it. On his tray at the grassy edge is a little slip with a drawing. Ari is keeping a card for a surprise welcome for Noel, who is late."
    "Help Ari clear the path and find a way to welcome Noel."
    {"tray-end" #("sun-on-tray" "The welcome stays on the tray at the grassy edge.")
     "hand-end" #("sun-in-hand" "Noel takes the welcome with him.")}
    #(
      (Beat "offer" "offer-help" ari.id
        "Ari stands very still, holding their card against their coat. ‘I made a sun for Dad. He's late, so it can be a surprise when he comes.’ Anwar holds one end of the ribbon and looks along the pavement. ‘A fine long ray,’ he says, ‘but not a fine place for it.’ Ari looks down and asks you to help."
        "Ari invited you to help with Noel's welcome."
        :pattern "offer help to ?thing")

      (Beat "free-path" "free-ribbon" ribbon
        "You lift the ribbon from the path and hand it to Ari. The cloth is light and the end that Anwar held comes free without a tug. Ari gathers it against their card. A passerby can use the pavement without stepping over it now. ‘I wanted it long,’ Ari says. ‘I didn't see it was in the way.’"
        "You cleared the ribbon from the path and gave it to Ari."
        :after #("offer") :reveal #(#(ribbon ari.id))
        :pattern "free the path with ?thing")

      (Beat "timing" "ask-timing" anwar.id
        "Anwar looks toward the turn and then at Ari. ‘Noel said he'd come home this afternoon. I don't know what's kept him.’ He taps the edge of his tray. ‘We have time to make a welcome, but perhaps not time to make a big one.’ Ari presses a thumb over the card and says a small sun can be bright too."
        "Anwar does not know why Noel is late."
        :after #("free-path") :pattern "ask ?thing about the time")

      (Beat "rehearse" "try-greeting" ari.id
        "Ari takes a breath. ‘Welcome home, Dad!’ The words come out in a low rush. Anwar smiles and answers in a much deeper voice, ‘Thank you, Ari.’ That makes Ari laugh. They try once more, this time with a pause after welcome. Their card stays against their coat, and Anwar keeps his tray at the grassy edge."
        "Ari tried out their greeting."
        :after #("timing") :pattern "try the greeting with ?thing")

      (Beat "arrival" "watch-arrival" anwar.id
        "Boots sound on the pavement. ‘That's him,’ Anwar says, a little too late. Noel comes into view with a quick smile, and Ari folds the small drawing on the tray into their hand before he can see it. ‘Dad, wait!’ they call. Noel stops beside them, surprised. The card and ribbon are still held close against Ari's coat."
        "Noel arrived; Ari took the little slip into their hand."
        :after #("rehearse") :reveal #(#(noel.id street.id) #(slip ari.id))
        :pattern "watch for noel with ?thing")

      (Beat "greet" "greet-noel" noel.id
        "‘I'm sorry I'm late,’ Noel says. Ari almost gives away the surprise at once, then closes their mouth and points at you. You tell Noel there is a welcome for him, but Ari needs a moment. He puts a hand on his chest. ‘For me? All right. I'll wait here.’ Anwar turns his face away to hide a smile."
        "Noel agreed to wait for Ari's welcome."
        :after #("arrival") :pattern "welcome ?thing to the surprise")

      (Beat "listen" "hear-ari" ari.id
        "Ari holds up the edge of the card, then pulls it back. ‘I want Dad to see the sun. I want him to keep it too.’ They look from Noel's hand to the tray. ‘Can it go there? Or can Dad have it now?’ Anwar says either could work. Ari asks you to help them choose, not to choose without them."
        "Ari wants Noel to see and keep the card."
        :after #("greet") :pattern "hear the choices from ?thing")

      (Beat "compare" "compare-welcome" anwar.id
        "Anwar sets a finger on the edge of his tray. ‘Here, Noel can see the card beside the ribbon for a while. Or Ari can give both to him and he can carry them.’ Noel holds out an empty hand, then lets it fall. ‘Either is lovely,’ he says. Ari studies the tray and the hand without moving the card."
        "Anwar offered the tray or Noel's hand for the welcome."
        :after #("listen") :pattern "compare the welcome with ?thing")

      (Beat "choose-tray" "choose-tray" ari.id
        "Ari points at the tray. ‘There first. Dad can see all of it.’ Noel bends a little to see where they mean. Anwar says the tray can stay at the grassy edge for the welcome; he does not move it onto the path. Ari is still holding both card and ribbon. They look at you, ready for the next part."
        "Ari chose to show the welcome on the tray."
        :after #("compare") :group "welcome-choice"
        :pattern "choose the tray with ?thing")

      (Beat "tray-card" "show-card" ari.id
        "At your suggestion, Ari opens the card and places it on the tray. A yellow sun fills the page, with a little green line beneath it. Noel leans close. ‘That's our bank,’ Ari says, touching the line. Noel's quick smile returns. The card lies open where everyone can see it; the ribbon remains in Ari's hand."
        "Ari placed the open card on the tray."
        :after #("choose-tray") :reveal #(#(card tray))
        :pattern "show the card with ?thing")

      (Beat "tray-ribbon" "frame-sun" ari.id
        "Ari lays the ribbon around the open card, with both ends on the tray. One end curls over the green line, so you point it out and Ari shifts it back. ‘Now it has room,’ they say. Noel can see the whole sun. Anwar keeps the tray at the edge while the pavement beside it stays clear."
        "Ari arranged the ribbon around the card on the tray."
        :after #("tray-card") :reveal #(#(ribbon tray))
        :pattern "frame the sun with ?thing")

      (Beat "tray-end" "finish-tray" noel.id
        "Noel looks from the sun to Ari. ‘You made that for me?’ Ari nods, and he carefully puts his arms around them without closing the card. Anwar offers to leave his tray there a little longer so they can enjoy the picture together. Noel says he would like that. The card and its yellow frame remain in view at the grassy edge."
        "Noel enjoyed the welcome displayed on Anwar's tray."
        :after #("tray-ribbon") :pattern "enjoy the tray with ?thing")

      (Beat "choose-hand" "choose-hand" ari.id
        "Ari looks at Noel's empty hand. ‘I want Dad to have it now.’ Noel holds his hand out again but waits. Anwar moves his own hands away from the tray, giving Ari space to act. The card and ribbon are still against Ari's coat. Ari asks you to tell them when Noel is ready, and he says, ‘Ready.’"
        "Ari chose to give the welcome to Noel."
        :after #("compare") :group "welcome-choice"
        :pattern "choose the hand with ?thing")

      (Beat "hand-card" "give-card" ari.id
        "You give Ari a nod. They open the card just long enough for Noel to see the yellow sun and the green line beneath it, then place it in his hand. ‘That's our bank,’ they say. Noel looks again before bringing the sides together. He holds the card; Ari still has the ribbon against their coat."
        "Ari gave the card to Noel."
        :after #("choose-hand") :reveal #(#(card noel.id))
        :pattern "give the card with ?thing")

      (Beat "hand-ribbon" "give-ribbon" ari.id
        "Ari holds up the yellow ribbon. ‘For the sun too.’ Noel takes it in his free hand, keeping it off the pavement. He loops it loosely around the closed card, then holds both together. Ari watches the ends curl and asks whether he can still open it. Noel lifts one loop and shows them that he can."
        "Noel took the ribbon and holds it with the card."
        :after #("hand-card") :reveal #(#(ribbon noel.id))
        :pattern "give the ribbon with ?thing")

      (Beat "hand-end" "finish-hand" noel.id
        "Noel holds the card and ribbon in one hand and offers the other to Ari. ‘A sun to carry home. Thank you.’ Ari takes his hand and gives it a little swing. Anwar lifts his tray from the grass and smiles at them. Noel keeps the card closed for now, with the yellow ribbon held around it."
        "Noel holds the card and ribbon for his walk home."
        :after #("hand-ribbon") :pattern "enjoy the gift with ?thing")

      (Beat "read-slip" "read-slip" slip
        "The small slip shows a sun with three long lines around it. Under it, in the handwriting of a grownup, are the words ‘Welcome home, Noel.’ Ari leans over your arm. ‘That was the first one. The card has a bigger sun.’ Anwar says he wrote the words Ari asked for. The little drawing is still on his tray, separate from Ari's card."
        "You saw Ari's first sun and Anwar's words."
        :after #("offer") :pattern "read the drawing on ?thing")

      (Beat "mat-talk" "ask-mat" ari.id
        "Ari points toward home. ‘Our mat is brown. Dad wipes his boots on it.’ Anwar says the coir feels rough under his own shoes when he visits. ‘We could have made a sun to put by it,’ Ari says, then looks at the card. ‘But I want Dad to see this one outside.’ The mat stays at home."
        "Ari remembered the brown coir mat at home."
        :after #("offer") :pattern "ask ?thing about the mat")

      (Beat "sun-talk" "ask-sun" ari.id
        "‘Why yellow?’ you ask. Ari looks pleased that you noticed. ‘Because it's a sun. Green is the bank.’ They trace a circle in the air with a finger and make three short lines around it. ‘The first sun was little. This one is big.’ Anwar says Ari spent a long time deciding how long the lines around the sun should be."
        "Ari explained the colours in their sun."
        :after #("offer") :pattern "ask ?thing about the sun")

      (Beat "neighbor-talk" "ask-neighbor" anwar.id
        "Anwar says he was passing when Ari showed him the card. ‘I had the tray with me, so I offered a place for the little drawing. Ari wanted the welcome to be a surprise for Noel.’ He gives a soft laugh. ‘Then the ribbon found the path. I should have watched the loose end as well as the drawing.’"
        "Anwar recalled how he came to help Ari."
        :after #("timing") :pattern "ask ?thing about helping")

      (Beat "late-talk" "ask-delay" noel.id
        "Noel rubs the back of his neck. ‘I stopped to help someone pick up a hat. The wind kept rolling it away from us. I didn't think I'd be quite this late.’ Ari wants to know whether the hat got home. ‘It went back to its owner,’ Noel says. ‘I didn't ask where it was going after that.’"
        "Noel explained why he was late."
        :after #("greet") :pattern "ask ?thing about the delay")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ari.id street.id anwar.id street.id noel.id offstage}
    :props {mat.id home.id path street.id tray street.id ribbon path
            card ari.id slip tray offstage None}
    :local {
      path (Entity "feature" "the path" #("path" "pavement")
        "The paved path on Orchard Bank.")
      tray (Entity "feature" "Anwar's tray" #("tray")
        "Anwar's small tray rests at the grassy edge of the street.")
      ribbon (Entity "feature" "the yellow ribbon" #("ribbon")
        "A long yellow cloth ribbon.")
      card (Entity "feature" "the welcome card" #("card")
        "Ari's card opens to show a yellow sun above a green line.")
      slip (Entity "feature" "the little slip" #("slip" "drawing")
        "A small sun has three long lines around it. Beneath it are the words Welcome home, Noel.")
      offstage (Entity "feature" "the distant turn" #("distant turn")
        "A place beyond the present view.")}
    :fixtures [mat.id path tray ribbon card slip offstage]
    :open-holders {path "on" tray "on"}
    :aliases {ari.id #("ari") anwar.id #("anwar") noel.id #("noel")
              mat.id #("doormat" "mat")}
    :answers {"where is the card" card-place
              "where is the ribbon" ribbon-place
              "where is the slip" slip-place
              "where is the mat" mat-place
              "is the path clear" path-state
              "has noel arrived" arrival-state
              "what is the welcome plan" welcome-state}
    :village v))

(setv common
  #("offer help to ari"
    "where is the ribbon"
    "is the path clear"
    "free the path with ribbon"
    "where is the ribbon"
    "is the path clear"
    "ask anwar about the time"
    "try the greeting with ari"
    "where is the slip"
    "watch for noel with anwar"
    "where is the slip"
    "welcome noel to the surprise"
    "hear the choices from ari"
    "compare the welcome with anwar"))

(setv tray-route
  #("where is the card"
    "what is the welcome plan"
    "choose the tray with ari"
    "where is the card"
    "what is the welcome plan"
    "show the card with ari"
    "where is the card"
    "where is the ribbon"
    "frame the sun with ari"
    "where is the ribbon"
    "enjoy the tray with noel"))

(setv hand-route
  #("where is the card"
    "what is the welcome plan"
    "choose the hand with ari"
    "where is the card"
    "what is the welcome plan"
    "give the card with ari"
    "where is the card"
    "where is the ribbon"
    "give the ribbon with ari"
    "where is the ribbon"
    "enjoy the gift with noel"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-common
  #("offer help to ari kim"
    "read the drawing on slip"
    "ask ari about the mat"
    "ask ari kim about the sun"
    "where is the ribbon"
    "free the path with ribbon"
    "where is the ribbon"
    "ask anwar hess about the time"
    "ask anwar about helping"
    "go to birch walk"
    "go to orchard bank"
    "try the greeting with ari"
    "where is the slip"
    "watch for noel with anwar"
    "where is the slip"
    "welcome noel kim to the surprise"
    "ask noel about the delay"
    "hear the choices from ari"
    "compare the welcome with anwar"))

(setv optional-walkthroughs
  {"tray-end" (+ optional-common tray-route)
   "hand-end" (+ optional-common hand-route)})
