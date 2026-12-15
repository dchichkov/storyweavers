"An answer lost beside Aled's spoon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spoon (v.fact "northmere-pond-food-spoon")
      aled (v.fact "aled-pond")
      orla (v.fact "orla-finn")
      luka (v.fact "luka-pond")
      fish (v.fact "northmere-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      tray "spoon-call-tray"
      card "spoon-call-card"
      cloth "spoon-call-cloth"
      patch "spoon-call-patch")

(assert (and (= (spoon.one "owner") aled.id)
             (= (spoon.one "used-with") fish.id)
             (spoon.allowed? "shift" aled.id)))
(assert (and (= (spoon.attribute "base") "wood")
             (= (spoon.attribute "store") "shelf")))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get orla.fields "pronouns") "she")
             (= (get luka.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in aled.id (orla.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("northmere-pond-food-spoon" "aled-pond" "orla-finn"
                     "luka-pond" "northmere-pond" "northmere-27-basin-edge"
                     "basin-edge"))

(defn spoon-place [w] (at-item w spoon.id))
(defn card-place [w] (at-item w card))
(defn cloth-place [w] (at-item w cloth))

(defn aled-plan [w]
  (cond
    (in "choose-cloth" w.story)
      "Aled chose the cloth. He wants the spoon to rest there, not on the tray."
    (in "choose-tray" w.story)
      "Aled chose to use the dry end of the tray, away from the wet ring."
    (in "show-card" w.story)
      "Aled no longer thinks the whole tray is dry. He is thinking about the dry end or Orla's cloth."
    (in "tell-aled" w.story)
      "Aled heard Orla's warning, but wants to see whether the tray is damp."
    (in "ask-aled" w.story)
      "Aled wants to rest the spoon on the tray before taking it home."
    True "Aled has not yet explained where he wants to rest the spoon."))

(defn orla-words [w]
  (cond
    (in "tell-aled" w.story)
      "You carried Orla's warning to Aled: the ring on the tray may be wet. She offered her cloth."
    (in "hear-orla" w.story)
      "Orla said the ring may be wet and offered her cloth. Aled has not yet heard that from you."
    (in "catch-call" w.story)
      "Luka heard part of Orla's call, but is not sure what she said."
    True "Orla's call has been covered by the noise; you have not yet asked what she said."))

(defn card-test [w]
  (if (in "press-card" w.story)
    "The card picked up a damp ring from the tray. That test did not show that every part of the tray was wet."
    "The card has not yet been pressed against the ring."))

(setv story-type
 (connected-story
  "The Word Under the Rattle"
  street.id
  "A metal rattle rolls along Basin Edge just as Orla calls to Aled. Luka catches one word and reaches toward a shallow tray. Aled has Pond's small food spoon in his hand; he had meant to rest it on the tray for a moment before taking it home. Orla is still calling, but the sound between them makes her words hard to hear."
  "Find out what Orla said, get a useful answer to Aled, and help him decide where to rest Pond's spoon."
  {"tray-end" #("spoon-on-tray"
                 "The spoon rests at the dry end of the tray, with the damp card at the other end.")
   "cloth-end" #("spoon-on-cloth"
                  "The spoon rests on Orla's cloth beside the tray.")}
  #(
   (Beat "catch-call" "catch-call" luka.id
    "A cart rattles past, its loose metal clattering against the side. Luka stops with his hand above the tray. ‘Did she say try it?’ he asks. ‘I thought Dad could put the spoon there.’ Across the street Orla shakes her head and calls again, but the last clatter takes her words. Aled keeps the spoon in his own hand."
    "Luka heard only part of Orla's call."
    :pattern "catch the call with ?thing")

   (Beat "ask-aled" "ask-aled" aled.id
    "Aled opens his hand just enough to show the little cream spoon. ‘It's Pond's food spoon. I wiped it, and I was going to rest it on that tray while I speak to Orla.’ He looks toward her. ‘I thought she said it was dry.’ Luka's hand is still above the tray, not touching the spoon."
    "Aled explained his plan for Pond's spoon."
    :after #("catch-call") :pattern "ask ?thing what he needs")

   (Beat "hear-orla" "hear-orla" orla.id
    "You move close enough to hear Orla without the rattle between you. ‘I said the ring is wet, not that the tray is dry,’ she says. She points to a faint circle near one end. ‘A little water ran there. I've a clean cloth if Aled wants it.’ She holds the folded cloth up so you can see it."
    "Orla warned about the ring and offered a cloth."
    :after #("ask-aled") :pattern "ask ?thing what she said")

   (Beat "tell-aled" "tell-aled" aled.id
    "You carry Orla's words back to Aled: the ring may be wet, and she has a clean cloth. He looks at the tray, then at the spoon. ‘I can see the ring, but I thought it had dried. Could we try the card against it?’ Luka holds out a small card from beside the tray, ready for you to use."
    "Aled heard the warning and asked for a test."
    :after #("hear-orla") :pattern "carry her words to ?thing")

   (Beat "press-card" "press-card" tray
    "You press the card against the faint ring and lift one edge. A darker circle shows on the card. Luka leans close, then pulls back his finger. ‘Oh. I was going to say put it there.’ You leave the card on the tray where Aled can see the mark. The spoon is still in Aled's hand."
    "The card picked up damp from the ring."
    :after #("tell-aled") :reveal #(#(card tray))
    :pattern "press the card on ?thing")

   (Beat "show-card" "show-card" aled.id
    "You point out the darker circle. Aled bends to see it and gives a short laugh. ‘I was wrong about the whole tray. Thank you for trying it before I set the spoon down.’ He looks at Orla's cloth, then at the far end of the tray. ‘We could use the cloth, or see whether that end is dry.’"
    "Aled changed his mind about the tray being completely dry."
    :after #("press-card") :pattern "show the damp card to ?thing")

   (Beat "choose-tray" "choose-tray" aled.id
    "‘Let's try the other end of the tray,’ you say. Aled nods, though he keeps the spoon in his hand. ‘Only if that end is dry,’ he says. Orla points out the end away from the card. Luka offers to feel it with a fingertip. No one has put the spoon down yet."
    "Aled chose to try the far end of the tray."
    :after #("show-card") :group "rest-choice"
    :pattern "choose the tray with ?thing")

   (Beat "feel-tray" "feel-tray" luka.id
    "Luka touches the far end of the tray, well away from the dark ring on the card. He rubs his fingertip and tries the edge as well. ‘This end feels dry,’ he says. Orla looks along the tray and shows him the space he tested. Aled waits with the spoon while Luka takes his hand away."
    "Luka felt the far end of the tray and found it dry."
    :after #("choose-tray") :pattern "test the far end with ?thing")

   (Beat "rest-tray" "rest-tray" aled.id
    "At your request, Aled lowers Pond's spoon onto the end Luka tested. Its pale oval face rests clear of the card and its damp ring. ‘There,’ Aled says, opening his fingers. Luka bends to see the gray trim without reaching for it. Orla keeps her cloth folded; Aled did not need to use it for this choice."
    "Aled placed Pond's spoon on the dry end of the tray."
    :after #("feel-tray") :reveal #(#(spoon.id tray))
    :pattern "rest the spoon on the tray with ?thing")

   (Beat "tray-end" "finish-tray" aled.id
    "Aled points to the space between the spoon and the card. ‘That end will do for this little stop.’ Luka grins at the two circles, one dark on the card and one pale in the wood of the spoon. Orla says she can hear them now the cart has gone. Aled stays beside the tray, ready to take his spoon home."
    "The spoon remains on the dry end of the tray."
    :after #("rest-tray") :pattern "finish the tray stop with ?thing")

   (Beat "choose-cloth" "choose-cloth" aled.id
    "‘I'd use Orla's cloth,’ you say. Aled turns to her. ‘Would you mind?’ Orla smiles and holds it out, still folded. ‘Not at all. There's a dry patch beside the tray where I can spread it.’ Aled agrees to wait for her. He keeps the spoon in his hand; the choice alone has not moved it."
    "Aled chose Orla's cloth as the resting place for the spoon."
    :after #("show-card") :group "rest-choice"
    :pattern "choose the cloth with ?thing")

   (Beat "spread-cloth" "spread-cloth" orla.id
    "You show Orla the clear patch beside the tray. She unfolds her cloth there, smoothing its corners with both hands. The cloth lies apart from the tray and the damp card. ‘A little room for the handle as well,’ she says. Luka watches the corners settle. Aled still holds Pond's spoon while she takes her hands away."
    "Orla spread her cloth on the clear patch."
    :after #("choose-cloth") :reveal #(#(cloth patch))
    :pattern "spread the cloth with ?thing")

   (Beat "rest-cloth" "rest-cloth" aled.id
    "Aled lowers the spoon onto Orla's open cloth. Its cream face is visible against the fabric, and the handle lies inside the edge. ‘I can see it there,’ Luka says. Aled lifts his hand away. Orla leaves the tray and its damp card where they are; neither needs to be moved to make room for the spoon."
    "Aled placed Pond's spoon on Orla's cloth."
    :after #("spread-cloth") :reveal #(#(spoon.id cloth))
    :pattern "rest the spoon on the cloth with ?thing")

   (Beat "cloth-end" "finish-cloth" orla.id
    "Orla touches one corner of the cloth, not the spoon. ‘I'll leave it open until you're ready,’ she tells Aled. Luka points to the gray trim and asks if the spoon is always kept for Pond. ‘Yes,’ Aled says. The three of them can speak in ordinary voices now, and the spoon stays where Aled placed it."
    "The spoon remains visible on the open cloth."
    :after #("rest-cloth") :pattern "finish the cloth stop with ?thing")

   (Beat "luka-heard" "recall-call" luka.id
    "Luka pulls a face at the sound he remembers. ‘I heard “try” and thought Orla wanted us to try the tray. I didn't hear the word wet at all.’ He makes the clatter of the cart with his tongue, then stops and laughs. ‘It was loud enough to make a small word disappear.’ He is careful to describe what he heard then."
    "Luka recalled mistaking part of Orla's call."
    :after #("catch-call") :pattern "ask ?thing what he heard")

   (Beat "spoon-story" "describe-spoon" aled.id
    "‘It's wood,’ Aled says. ‘Small enough for Pond's food, and the edge is round.’ He traces an oval in the air with his finger rather than touching the spoon. ‘I keep it at home on the shelf. I brought it out after wiping it, and I mean to take it back.’ His quiet voice is easy to miss when a cart passes."
    "Aled described Pond's wooden food spoon."
    :after #("ask-aled") :pattern "ask ?thing about the spoon")

   (Beat "orla-ring" "explain-ring" orla.id
    "Orla points toward the end of the tray where she saw the water run. ‘I set it down there for a moment, then saw the ring. I called because Aled was looking at the other side of the street.’ She raises her voice for the last few words, then laughs. ‘That didn't help much with the cart between us.’"
    "Orla explained why she called about the ring."
    :after #("hear-orla") :pattern "ask ?thing about the ring")

   (Beat "luka-pause" "recall-reach" luka.id
    "‘I nearly reached in,’ Luka says, holding his hand above his knee to show you. ‘I thought I knew what she'd said.’ He lets his hand fall. ‘Dad still had the spoon, though. I didn't take it.’ He looks toward Aled, who gives him a quick smile. Luka seems pleased to have stopped and asked."
    "Luka recalled stopping before touching the spoon."
    :after #("catch-call") :pattern "ask ?thing about his hand")

   (Beat "orla-cloth" "describe-cloth" orla.id
    "‘I brought the cloth out clean,’ Orla says. ‘It's large enough for the spoon and its handle, if Aled wants to use it.’ She holds her hands apart to show its width. ‘I don't mind waiting while he decides.’ Her voice is soft, but there is no rattle between you now, and each word comes through."
    "Orla described the cloth she offered."
    :after #("hear-orla") :pattern "ask ?thing about her cloth")

   (Beat "card-mark" "study-mark" luka.id
    "Luka points to the dark circle on the card. ‘That bit came from the ring. It doesn't tell us about the other end, does it?’ He turns his fingertip over, looking for a mark of his own, and finds none. ‘I thought a tray was either wet or dry. I didn't think about one little part.’"
    "Luka noticed that the card tested only the ring."
    :after #("press-card") :pattern "study the card with ?thing")

   (Beat "fish-story" "describe-fish" aled.id
    "‘Pond is a fish,’ Aled says. ‘It has a long tail, and it moves slowly through water.’ Luka moves one hand through the air in a slow line, then turns it at the end. Aled smiles. ‘The spoon is for its food. Pond is at home; I brought the spoon out, not the fish.’"
    "Aled described Pond and its food spoon."
    :after #("ask-aled") :pattern "ask ?thing about pond")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {aled.id street.id orla.id street.id luka.id street.id}
  :props {spoon.id aled.id tray street.id card street.id cloth orla.id patch street.id}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                      "A shallow tray with a faint ring near one end.")
          card (Entity "feature" "the small card" #("card")
                      "A small pale card.")
          cloth (Entity "feature" "Orla's cloth" #("cloth")
                       "A clean cloth with room for a small spoon.")
          patch (Entity "feature" "the clear patch" #("patch")
                       "A clear patch beside the tray.")}
  :fixtures [spoon.id tray card cloth patch]
  :open-holders {tray "on" patch "on" cloth "on"}
  :aliases {aled.id #("aled") orla.id #("orla") luka.id #("luka")
            spoon.id #("spoon" "food spoon")}
  :details {street.id "The paved street rises past the front of 27 Basin Edge. A shallow tray stands beside the path."
            home.id "The Pond home stands off Basin Edge."}
  :answers {"where is the spoon" spoon-place
            "where is the card" card-place
            "where is the cloth" cloth-place
            "what does aled plan" aled-plan
            "what did orla say" orla-words
            "what did the card show" card-test}
  :village v))

(setv common #("catch the call with luka"
               "ask aled what he needs"
               "ask orla what she said"
               "carry her words to aled"
               "press the card on tray"
               "show the damp card to aled"))

(setv walkthroughs
 {"tray-end" (+ common #("choose the tray with aled"
                         "test the far end with luka"
                         "rest the spoon on the tray with aled"
                         "finish the tray stop with aled"))
  "cloth-end" (+ common #("choose the cloth with aled"
                          "spread the cloth with orla"
                          "rest the spoon on the cloth with aled"
                          "finish the cloth stop with orla"))})

(setv optional-walkthroughs
 {"tray-end" (+ common #("ask luka what he heard"
                         "ask aled about the spoon"
                         "ask orla about the ring"
                         "ask luka about his hand"
                         "ask orla about her cloth"
                         "study the card with luka"
                         "ask aled about pond"
                         "choose the tray with aled"
                         "test the far end with luka"
                         "rest the spoon on the tray with aled"
                         "finish the tray stop with aled"))
  "cloth-end" (+ common #("ask luka what he heard"
                          "ask aled about the spoon"
                          "ask orla about the ring"
                          "ask luka about his hand"
                          "ask orla about her cloth"
                          "study the card with luka"
                          "ask aled about pond"
                          "choose the cloth with aled"
                          "spread the cloth with orla"
                          "rest the spoon on the cloth with aled"
                          "finish the cloth stop with orla"))})
