"A bottle and two sides on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "salma-saab-water-bottle")
      salma (v.fact "salma-saab")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      bag "side-call-bag"
      tray "side-call-tray"
      card "side-call-card")

(assert (= (bottle.one "owner") salma.id))
(assert (and (= (bottle.attribute "base") "steel")
             (bottle.allowed? "shift" salma.id)))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("salma-saab-water-bottle" "salma-saab" "beni-saab"
                     "fia-saab" "kingfisher-21-kingfisher-way"
                     "kingfisher-way" "leat-road"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn card-place [w]
  (at-item w card))

(defn word-state [w]
  (cond
    (in "compare" w.story)
      "The card showed a side of the bag and a side of the tray. Both fit the words, but the words alone didn't say which one."
    (in "tray-reading" w.story)
      "Fia has shown the side of the bag and the side of the tray. They still need to compare the two readings."
    (in "bag-reading" w.story)
      "Fia has shown the side of the bag. The side of the tray is another possible reading."
    True
      "Salma said to put the bottle on the side. She hasn't yet said which side she means."))

(defn choice-state [w]
  (cond
    (in "bag-move" w.story)
      "The visitor chose the bag side, and Salma placed her bottle on the bag."
    (in "tray-move" w.story)
      "The visitor chose the tray side, and Salma placed her bottle on the tray."
    (in "bag-choice" w.story)
      "The visitor chose the bag side. Salma hasn't moved the bottle for that choice yet."
    (in "tray-choice" w.story)
      "The visitor chose the tray side. Salma hasn't moved the bottle for that choice yet."
    True
      "The visitor hasn't chosen a side for the bottle."))

(setv story-type
  (connected-story
    "The Side Salma Meant" street.id
    "‘Put it on the side!’ Salma calls, and Fia stops with a card in her hand. On Kingfisher Way, a bag with a flat top and a wide tray stand close together. Salma has her small red water bottle. Beni looks from one side to the other. ‘Which side?’ he asks."
    "Try both readings, then give Salma an exact place for her bottle."
    {"bag-end" #("bottle-on-bag" "The bottle stays on the bag, clear of its handle.")
     "tray-end" #("bottle-on-tray" "The bottle stays on the tray, inside its raised edge.")}
    #((Beat "call" "hear-call" salma.id
       "Salma lifts her dull red bottle a little. ‘I want my hands free while I sort these things,’ she says. ‘I thought the side would do.’ Fia holds up a plain card. ‘I can show you what I heard first.’ The bottle stays in Salma's hand; the card is still with Fia."
       "Salma wants a place for her bottle."
       :pattern "ask ?thing about the call")
      (Beat "suggest" "suggest-bag" beni.id
       "You suggest that ‘the side’ must mean the side of the bag. Beni looks at its flat top, then at the tray beside it. ‘I don't think it must,’ he says. ‘The tray has a side too.’ He speaks quietly, but taps the tray's raised edge to make his point. Fia watches his hand."
       "Beni didn't agree with the first reading."
       :after #("call") :pattern "suggest the bag to ?thing")
      (Beat "invite" "invite-test" fia.id
       "Fia grins. ‘Let's use my card, not the bottle. It can show both places.’ Salma agrees and keeps the bottle in her own hand. The bag has a flat top and a handle at one end; the wide tray has room inside its raised edge. Fia asks which reading to show first."
       "Fia offered her card for both readings."
       :after #("suggest") :pattern "invite ?thing to test the words")
      (Beat "bag-reading" "show-bag-side" fia.id
       "Fia lays her card on the side of the bag's flat top, away from its handle. ‘Here is one side,’ she says. The card makes a pale patch against the bag. Beni nods. ‘That was your idea. I can see why you heard it that way.’ Salma keeps hold of her bottle."
       "Fia showed the bag reading with her card."
       :after #("invite") :reveal #(#(card bag))
       :pattern "show the bag reading with ?thing")
      (Beat "tray-reading" "show-tray-side" fia.id
       "Fia lifts the card from the bag and lays it inside the side of the tray. The raised edge holds the card in place when a little breeze comes along the street. ‘And here's the other side,’ she says. Beni smiles. ‘That's the one I heard.’ Salma looks at both empty and occupied places."
       "Fia showed the tray reading with the same card."
       :after #("bag-reading") :reveal #(#(card tray))
       :pattern "show the tray reading with ?thing")
      (Beat "compare" "compare-readings" beni.id
       "Beni points first to the bag and then to the tray. ‘I was sure she meant this one,’ he says, touching the tray. ‘But she didn't actually name it.’ Fia says the card fitted in both places. You can now give Salma a place by name instead of asking her to guess which side you mean."
       "The two readings both fitted the spoken words."
       :after #("tray-reading") :pattern "compare the readings with ?thing")
      (Beat "permission" "ask-owner" salma.id
       "Salma turns the small bottle in her hand. Its steel base catches a soft light. ‘I'll put it down myself,’ she says. ‘The bag top is flat, and the tray has a raised edge. Either will do for this short stop. Tell me which place you want, and say its name.’ Fia waits beside the card."
       "Salma offered to place her own bottle."
       :after #("compare") :pattern "ask ?thing about placing the bottle")
      (Beat "bag-choice" "choose-bag" salma.id
       "You say, ‘Please put the bottle on the bag, away from the handle.’ Salma repeats ‘on the bag’ and looks at the clear part of its top. Beni moves his hand away from the tray. No one moves the bottle yet; Salma is waiting for you to show her the exact spot."
       "The visitor chose the bag, not yet moving the bottle."
       :after #("permission") :group "side-choice"
       :pattern "name the bag for ?thing")
      (Beat "bag-move" "place-bag-side" salma.id
       "You point to the flat part away from the handle. Salma lowers her bottle onto the bag and lets go. Its steel base rests upright; the handle is still clear. Fia bends to see the space between them. ‘That's the bag side,’ she says. Her card remains inside the side of the tray."
       "Salma placed her bottle on the bag."
       :after #("bag-choice") :reveal #(#(bottle.id bag))
       :pattern "indicate the bag spot to ?thing")
      (Beat "bag-check" "check-bag-side" fia.id
       "Fia puts one finger beside the handle without touching the bottle. She can lift the handle a little without it reaching the steel base. ‘I wanted room for my hand,’ she says. Beni looks along the flat top and agrees that he can see the bottle clearly from where he stands."
       "Fia checked the clear handle."
       :after #("bag-move") :pattern "check the handle with ?thing")
      (Beat "bag-end" "finish-bag-side" salma.id
       "Salma looks at the bottle on the bag. ‘That tells me exactly where you wanted it,’ she says. Fia lets the handle rest again and leaves the card on the tray. Beni gives you a quick smile. ‘I heard the other side first. I'm glad we tried it before putting the bottle down.’"
       "The bottle remains on the bag."
       :after #("bag-check") :pattern "settle the bag plan with ?thing")
      (Beat "tray-choice" "choose-tray" salma.id
       "You say, ‘Please put the bottle inside the side of the tray.’ Salma repeats ‘on the tray’ and looks at the space beside Fia's card. Beni lifts a finger as if to point, then lets you choose the spot. The bottle is still in Salma's hand; naming the place hasn't moved it."
       "The visitor chose the tray, not yet moving the bottle."
       :after #("permission") :group "side-choice"
       :pattern "name the tray for ?thing")
      (Beat "tray-move" "place-tray-side" salma.id
       "You point inside the raised edge, beside the card. Salma lowers her bottle onto the tray and lets go. The steel base stands upright with a little space between it and the card. ‘Tray side,’ Fia says, and traces the edge in the air. The flat top of the bag remains clear."
       "Salma placed her bottle on the tray."
       :after #("tray-choice") :reveal #(#(bottle.id tray))
       :pattern "indicate the tray spot to ?thing")
      (Beat "tray-check" "check-tray-side" beni.id
       "Beni bends to see the base of the bottle inside the edge. He points out the clear space beside Fia's card without touching either thing. ‘I wanted a place I could see at a glance,’ he says. Fia checks that the bag top is free and gives its handle a small lift."
       "Beni checked the bottle on the tray."
       :after #("tray-move") :pattern "check the tray edge with ?thing")
      (Beat "tray-end" "finish-tray-side" salma.id
       "Salma looks at the bottle beside the card. ‘That tells me exactly where you wanted it,’ she says. Fia lets the bag handle rest and smiles at Beni. ‘You heard the tray first.’ Beni answers, ‘Yes, but I couldn't know that was what you heard until you showed me.’"
       "The bottle remains on the tray."
       :after #("tray-check") :pattern "settle the tray plan with ?thing")
      (Beat "fia-memory" "recall-first-reading" fia.id
       "Fia holds her hands apart, as if the two places were between them. ‘First I put my card on the bag. Then I put the same card on the tray,’ she says. ‘I liked being able to show both. When I only said side, I kept thinking everyone could see the place in my head.’"
       "Fia recalled the two card moves."
       :after #("tray-reading") :pattern "ask ?thing about her card test")
      (Beat "beni-memory" "recall-disagreement" beni.id
       "Beni rubs his chin. ‘I didn't agree when you said it must be the bag,’ he says. ‘I was thinking of the tray. Fia's card let us look at each reading without guessing from a point or a nod.’ He gives a low laugh. ‘I nearly called my first idea the only one, too.’"
       "Beni recalled why he didn't agree."
       :after #("compare") :pattern "ask ?thing about the disagreement"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {salma.id street.id beni.id street.id fia.id street.id}
    :props {bottle.id salma.id bag street.id tray street.id card fia.id}
    :local {bag (Entity "feature" "Fia's bag" #("bag")
                  "A bag with a flat top and a handle at one end.")
            tray (Entity "feature" "the wide tray" #("tray")
                   "A wide tray with a raised edge.")
            card (Entity "feature" "Fia's card" #("card")
                   "A plain card Fia uses to show a place.")}
    :fixtures [bottle.id bag tray card]
    :open-holders {bag "on" tray "on"}
    :aliases {salma.id #("salma") beni.id #("beni") fia.id #("fia")
              bottle.id #("bottle" "water bottle")}
    :answers {"where is the bottle" bottle-place
              "where is the card" card-place
              "what did the words mean" word-state
              "which place did the visitor choose" choice-state}
    :village v))

(setv common
  #("ask salma about the call"
    "where is the bottle"
    "where is the card"
    "what did the words mean"
    "which place did the visitor choose"
    "suggest the bag to beni"
    "invite fia to test the words"
    "where is the card"
    "show the bag reading with fia"
    "where is the card"
    "show the tray reading with fia"
    "where is the card"
    "compare the readings with beni"
    "what did the words mean"
    "ask salma about placing the bottle"))

(setv bag-route
  #("name the bag for salma"
    "which place did the visitor choose"
    "where is the bottle"
    "indicate the bag spot to salma"
    "where is the bottle"
    "which place did the visitor choose"
    "check the handle with fia"
    "settle the bag plan with salma"))

(setv tray-route
  #("name the tray for salma"
    "which place did the visitor choose"
    "where is the bottle"
    "indicate the tray spot to salma"
    "where is the bottle"
    "which place did the visitor choose"
    "check the tray edge with beni"
    "settle the tray plan with salma"))

(setv walkthroughs
  {"bag-end" (+ common bag-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"bag-end"
   (+ common
      #("go to leat road"
        "go to kingfisher way"
        "name the bag for salma"
        "where is the bottle"
        "indicate the bag spot to salma"
        "where is the bottle"
        "ask fia about her card test"
        "ask beni about the disagreement"
        "check the handle with fia"
        "settle the bag plan with salma"))
   "tray-end"
   (+ common
      #("name the tray for salma"
        "where is the bottle"
        "indicate the tray spot to salma"
        "where is the bottle"
        "ask fia about her card test"
        "ask beni about the disagreement"
        "check the tray edge with beni"
        "settle the tray plan with salma"))})
