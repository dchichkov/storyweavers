"Alda's satchel and the last minute."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv
  v (Village)
  satchel (v.fact "alda-daw-satchel")
  alda (v.fact "alda-daw")
  em (v.fact "em-daw")
  ivo (v.fact "ivo-daw")
  nell (v.fact "nell-reed")
  home (v.fact "dovecote-23-church-spinney")
  street (v.fact "church-spinney")
  patch "last-minute-wet-patch"
  tray "last-minute-flat-tray"
  card "last-minute-drawing-card"
  sample "last-minute-cloth-sample"
  clock "last-minute-small-clock")

(assert (and (= (satchel.one "owner") alda.id)
             (satchel.allowed? "lend" alda.id)
             (satchel.allowed? "shift" alda.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "blue")
             (= (satchel.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (get alda.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (= (get nell.fields "pronouns") "she")))
(assert (and (in ivo.id (alda.targets "sibling"))
             (in nell.id (em.targets "neighbor"))
             (in home.id (satchel.targets "kept-at"))))

(setv
  entry-room street.id
  anchor-facts #("alda-daw-satchel" "alda-daw" "em-daw" "ivo-daw"
                 "nell-reed" "dovecote-23-church-spinney" "church-spinney"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (at-item w card))

(defn sample-place [w]
  (at-item w sample))

(defn clock-state [w]
  (cond
    (in "notice-time" w.story)
    "Ivo saw that the hand was much nearer the mark than Em had thought. Nell plans to leave at the mark."
    (in "try-both" w.story)
    "Em has set the two errands out together, but nobody has checked the hand closely yet."
    (in "hear-deadline" w.story)
    "Nell plans to leave when the hand reaches the mark. Em thinks there is time for both errands."
    True
    "Nell has a small clock, but she has not yet explained when she must leave."))

(defn choice-state [w]
  (cond
    (in "flower-end" w.story)
    "Nell has the sample. Ivo's drawing waits on the tray, and Alda has lent her satchel to Ivo."
    (in "drawing-end" w.story)
    "Nell has seen the drawing. Em has the sample, and Alda has lent her satchel to Em."
    (in "show-drawing" w.story)
    "Nell has seen Ivo's drawing; the cloth sample still needs to wait."
    (in "give-sample" w.story)
    "Nell has the cloth sample; Ivo's drawing still needs to wait."
    (in "choose-flowers" w.story)
    "Alda gave a nod to flowers first. The choice itself did not move either thing."
    (in "choose-drawing" w.story)
    "Alda gave a nod to the drawing first. The choice itself did not move either thing."
    (in "weigh-errands" w.story)
    "There is time for one errand with Nell now. Alda has not yet given a nod to either plan."
    True
    "The two errands have not yet been set against the time on Nell's clock."))

(defn fall-state [w]
  (cond
    (in "try-both" w.story)
    "Ivo saw the card fall onto the wet patch. It was lifted and handed to him; he later set it on the tray."
    (in "return-card" w.story)
    "Ivo saw the card fall onto the wet patch. You lifted it and handed it back to him."
    (in "lift-card" w.story)
    "Ivo saw the card fall onto the wet patch. You lifted it; you are holding it now."
    True
    "Ivo saw the card fall onto the wet patch. It is still there."))

(setv story-type
  (connected-story
    "Alda and the Last Minute"
    street.id
    "A card slips from Ivo's hand and lands with a soft tap on a wet patch of Church Spinney. Alda reaches out from beside Em, her small blue satchel in her hand. Nell is here too, with a flat tray and a little clock. Ivo wants Nell to see his drawing; Em has a cloth sample for her. Nell looks at the clock, then at the wet card."
    "Help the family decide which errand Nell can do now, and what can wait."
    {"flower-end" #("flowers-first" "Nell takes the cloth sample with her. The drawing waits on the tray, and Ivo holds Alda's satchel.")
     "drawing-end" #("drawing-first" "Nell has seen the drawing. Em holds the waiting sample and Alda's satchel.")}
    #(
      (Beat "point-puddle" "point-puddle" ivo.id
        "You point to the dark patch under the card. Ivo crouches, then stops short of putting his sleeve in the water. ‘Oh! I thought that bit was dry.’ The corner of his drawing has gone darker, but the marks are still visible. Alda watches his hand. Em holds the cloth sample up against their coat, away from the wet paving."
        "Ivo noticed the wet edge of his drawing."
        :pattern "show ?thing the wet patch")

      (Beat "lift-card" "lift-card" ivo.id
        "At Ivo's nod, you lift the card by its dry edge. A bead of water stays behind on the paving. He leans close without taking it from you. ‘That's the flower I drew,’ he says, pointing to a crooked stem. ‘Nell will know what it is. I wanted to show her before she goes.’ Alda makes a small sound and points too."
        "The visitor lifted Ivo's card from the wet patch."
        :after #("point-puddle")
        :reveal #(#(card "pack"))
        :pattern "lift the card with ?thing")

      (Beat "return-card" "return-card" ivo.id
        "You offer the card back by its dry edge. Ivo takes it carefully between finger and thumb and holds it up for Alda. She touches the air near the flower but not the paper. ‘It's a good one,’ he tells her. The damp corner bends a little under its own weight. He keeps that corner clear of his sleeve."
        "Ivo took his drawing back."
        :after #("lift-card") :carry #(card)
        :reveal #(#(card ivo.id))
        :pattern "offer the card to ?thing")

      (Beat "hear-deadline" "hear-deadline" nell.id
        "Nell sets her small clock beside the tray. ‘I must go when the hand reaches this mark,’ she says, touching the rim. ‘I hoped to choose paper for these flowers before I leave.’ Em has a small cloth sample whose colour will help her choose. Ivo holds his drawing where Nell can see him, but she has not looked at it closely yet."
        "Nell explained when she must leave."
        :after #("return-card")
        :pattern "hear the time from ?thing")

      (Beat "try-both" "try-both" em.id
        "‘We can do both,’ Em says in a bright voice. They set the cloth sample on Nell's flat tray, and Ivo lays his drawing beside it, with the wet corner clear. Nell bends to see the colour and the flower at once. The card slides against the cloth. ‘One at a time,’ she says, holding the tray steady. Em glances at the clock but does not yet read it closely."
        "Em and Ivo set the sample and card on the tray."
        :after #("hear-deadline")
        :reveal #(#(sample tray) #(card tray))
        :pattern "try both errands with ?thing")

      (Beat "notice-time" "notice-time" ivo.id
        "Ivo points past the tray. ‘Em, that's not the long way round. Look!’ The clock hand is already close to Nell's mark. Em had read the space on the wrong side of it. They bend nearer, then give a surprised laugh. ‘You're right. I was counting time we don't have.’ Nell can give one thing her attention before she has to leave."
        "Ivo corrected Em's reading of the time."
        :after #("try-both")
        :pattern "check the clock with ?thing")

      (Beat "weigh-errands" "weigh-errands" alda.id
        "You crouch beside Alda so she can see the tray. Nell points to the cloth, then Ivo points to his drawing. ‘Flowers,’ says Alda softly. Then she points at Ivo's flower as well. Em smiles. ‘Both are flowers, aren't they?’ You can suggest the cloth first or the drawing first. Alda keeps her hand on her satchel while she looks between them."
        "Alda looked at both things before the choice."
        :after #("notice-time")
        :pattern "compare the flowers with ?thing")

      (Beat "choose-flowers" "choose-flowers" alda.id
        "You point to the cloth and suggest that Nell choose her paper first. Alda looks at Em, then nods. Ivo's mouth goes small, but he keeps his finger away from the wet corner. ‘You can see my flower later,’ he tells Nell. The cloth and the card are still side by side on the tray. Alda has not handed her satchel to anyone."
        "Alda gave a nod to the cloth errand first."
        :after #("weigh-errands") :group "errand-choice"
        :pattern "suggest flowers first to ?thing")

      (Beat "lift-sample" "lift-sample" em.id
        "Em holds the tray steady while you lift the cloth sample. It is a small square, soft at the edge, and its colour looks different in the open air than it did against Em's coat. Ivo moves his hand back so the drawing stays flat. Nell holds out her hand, but waits for you to bring the sample to her."
        "The visitor lifted the cloth sample from the tray."
        :after #("choose-flowers")
        :reveal #(#(sample "pack"))
        :pattern "lift the sample with ?thing")

      (Beat "give-sample" "give-sample" nell.id
        "You place the sample in Nell's hand. She holds it up to the light, turning it once between her fingers. ‘The pale paper, not the bright one,’ she says. ‘That will let this colour show.’ She folds the square and keeps it in her hand. Ivo watches her choice. His drawing remains on the tray, with its damp corner still raised."
        "Nell received the sample and chose the pale paper."
        :after #("lift-sample") :carry #(sample)
        :reveal #(#(sample nell.id))
        :pattern "give the sample to ?thing")

      (Beat "wait-drawing" "wait-drawing" ivo.id
        "Ivo squints at the drawing. ‘I wanted her to see the leaves too.’ Nell leans toward him, then glances at the clock. ‘I won't give it a proper look in this minute. Will you show me when I come back?’ He agrees, though he gives the clock a hard look. The card stays on the tray, where the air can reach its damp corner."
        "Ivo agreed to show Nell his drawing later."
        :after #("give-sample")
        :pattern "arrange the later drawing with ?thing")

      (Beat "flower-end" "flower-end" alda.id
        "Alda raises her satchel toward Ivo. ‘Bag,’ she says. Em asks, ‘May Ivo hold it while your hands are busy?’ She pushes the handle into his hand and lets go. Ivo holds the little blue bag beside the tray, not over the damp card. ‘I'll wait here with it,’ he says. Nell curls her fingers round the sample and starts toward the bend."
        "Alda lent her satchel to Ivo."
        :after #("wait-drawing")
        :reveal #(#(satchel.id ivo.id))
        :pattern "lend the satchel to ivo with ?thing")

      (Beat "choose-drawing" "choose-drawing" alda.id
        "You point to Ivo's drawing and suggest that Nell see it first. Alda looks at her brother and nods. Nell smiles at him; Em touches the edge of the cloth sample. ‘The paper choice can wait until I can bring this to you,’ they say. Neither thing has moved from the tray. Alda still has her satchel in her own hand."
        "Alda gave a nod to the drawing errand first."
        :after #("weigh-errands") :group "errand-choice"
        :pattern "suggest drawing first to ?thing")

      (Beat "lift-drawing" "lift-drawing" ivo.id
        "Ivo holds the tray while you pick up the card by its dry edge. The damp corner has begun to flatten. ‘Turn it this way,’ he says, and points to the top. He has drawn a flower with a very long stem and two small leaves. He stands beside you as you hold it out, waiting for Nell to look properly."
        "The visitor lifted the drawing from the tray."
        :after #("choose-drawing")
        :reveal #(#(card "pack"))
        :pattern "lift the drawing with ?thing")

      (Beat "show-drawing" "show-drawing" nell.id
        "You pass the card to Nell. She takes the dry edge and studies the flower instead of merely giving it a quick glance. ‘Those leaves are reaching for the light,’ she says quietly. Ivo grins. ‘I made one bigger because it was nearer.’ Nell follows the long stem with a finger in the air. The cloth sample is still on the tray."
        "Nell received and looked closely at Ivo's drawing."
        :after #("lift-drawing") :carry #(card)
        :reveal #(#(card nell.id))
        :pattern "show the drawing to ?thing")

      (Beat "return-sample" "return-sample" em.id
        "You lift the cloth sample from the tray and give it to Em. They fold the square once and hold it against their coat. ‘I'll bring it to you later,’ they tell Nell. ‘You don't have to choose paper without it.’ Nell nods, still holding the drawing by its dry edge. Ivo asks whether she can keep it until she comes back."
        "Em took the cloth sample to bring to Nell later."
        :after #("show-drawing")
        :reveal #(#(sample em.id))
        :pattern "return the sample to ?thing")

      (Beat "drawing-end" "drawing-end" alda.id
        "Alda lifts her satchel toward Em. ‘Bag,’ she says, and waits. ‘May I hold it?’ Em asks. She puts the handle into their free hand and lets go. Em keeps the cloth sample in the other hand, not inside the satchel. Nell starts toward the bend with Ivo's drawing, and he calls after her, ‘The bigger leaf is my favorite!’"
        "Alda lent her satchel to Em."
        :after #("return-sample")
        :reveal #(#(satchel.id em.id))
        :pattern "lend the satchel to em with ?thing")

      (Beat "fall-detail" "fall-detail" ivo.id
        "‘I was trying to keep the picture facing up,’ Ivo says. ‘Then my finger slipped off the corner.’ He shows you the finger and makes it slip again in the air. ‘I didn't see the wet patch until it was down.’ He is careful to talk about the fall he saw, rather than guess what the paper looks like at this moment."
        "Ivo described how the card fell."
        :after #("point-puddle")
        :pattern "ask ?thing about the fall")

      (Beat "colour-detail" "colour-detail" nell.id
        "Nell pinches the air to show the size of the cloth square. ‘I wanted the sample with me when I chose the paper,’ she says. ‘A colour can look quite different beside another one.’ She describes the pale paper she had in mind and a brighter sheet she might have used. ‘I didn't want to guess from memory.’"
        "Nell explained why the cloth colour mattered."
        :after #("hear-deadline")
        :pattern "ask ?thing about the colour")

      (Beat "time-detail" "time-detail" em.id
        "Em draws a short arc in the air with one finger. ‘I counted the space on that side of the mark, and I thought it was all time left.’ They turn the finger the other way and shake their head. ‘Ivo saw the hand was much closer than I did.’ Their bright laugh returns. ‘I'm glad he said so.’"
        "Em explained the mistake about the clock."
        :after #("notice-time")
        :pattern "ask ?thing about the clock mistake")

      (Beat "bag-detail" "bag-detail" alda.id
        "Alda pats the air when you mention her bag, then gives you a quick smile. ‘Blue,’ she says. Em tells you that the little satchel is hers. Its cloth is plain and its handle fits a hand. Alda likes to carry it, and Em asks her before someone else holds it. Ivo says he likes the round edge."
        "Alda and Em spoke about her satchel."
        :after #("weigh-errands")
        :pattern "ask ?thing about her bag")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {alda.id street.id em.id street.id ivo.id street.id nell.id street.id}
    :props {satchel.id alda.id patch street.id tray street.id card patch
            sample em.id clock street.id}
    :local {
      patch (Entity "feature" "the wet patch" #("wet patch" "patch")
              "A dark wet patch on the paving.")
      tray (Entity "feature" "Nell's flat tray" #("flat tray" "tray")
             "A flat tray Nell has set beside her on the paving.")
      card (Entity "item" "Ivo's drawing card" #("drawing card" "card" "drawing")
             "A card with Ivo's flower drawn on it and a damp corner.")
      sample (Entity "item" "the cloth sample" #("cloth sample" "sample")
               "A small square of soft cloth.")
      clock (Entity "feature" "Nell's small clock" #("small clock" "clock")
              "A small clock with a mark on its rim.")}
    :details {
      satchel.id "A small, plain blue cloth satchel with a firm handle and a round edge."
      alda.id "Alda has a quick smile and a low voice."
      em.id "Em has a bright voice and a quick smile."
      ivo.id "Ivo has a bright voice and watches the drawing closely."
      nell.id "Nell speaks quietly and looks carefully at colours."
      street.id "The paved street bends past the houses. A little water lies on the paving."
      home.id "The Daw family home stands beside Church Spinney."}
    :aliases {alda.id #("alda") em.id #("em") ivo.id #("ivo") nell.id #("nell")
              satchel.id #("satchel" "alda satchel")}
    :fixtures [satchel.id patch tray card sample clock]
    :open-holders {patch "on" tray "on"}
    :answers {
      "where is aldas satchel" satchel-place
      "where is the card" card-place
      "where is the sample" sample-place
      "what does the clock show" clock-state
      "which errand can wait" choice-state
      "what happened to the card" fall-state}
    :village v))

(setv common
  #("show ivo the wet patch"
    "where is the card"
    "lift the card with ivo"
    "where is the card"
    "offer the card to ivo"
    "where is the card"
    "hear the time from nell"
    "where is the sample"
    "try both errands with em"
    "where is the sample"
    "where is the card"
    "check the clock with ivo"
    "compare the flowers with alda"
    "which errand can wait"))

(setv flower-route
  #("suggest flowers first to alda"
    "which errand can wait"
    "where is the sample"
    "lift the sample with em"
    "where is the sample"
    "give the sample to nell"
    "where is the sample"
    "arrange the later drawing with ivo"
    "where is aldas satchel"
    "lend the satchel to ivo with alda"))

(setv drawing-route
  #("suggest drawing first to alda"
    "which errand can wait"
    "where is the card"
    "lift the drawing with ivo"
    "where is the card"
    "show the drawing to nell"
    "where is the card"
    "where is the sample"
    "return the sample to em"
    "where is the sample"
    "where is aldas satchel"
    "lend the satchel to em with alda"))

(setv walkthroughs
  {"flower-end" (+ common flower-route)
   "drawing-end" (+ common drawing-route)})

(setv longer-common
  (+ common #("ask ivo about the fall"
              "ask nell about the colour"
              "ask em about the clock mistake"
              "ask alda about her bag"
              "what happened to the card"
              "what does the clock show")))

(setv optional-walkthroughs
  {"flower-end" (+ longer-common flower-route)
   "drawing-end" (+ longer-common drawing-route)})
