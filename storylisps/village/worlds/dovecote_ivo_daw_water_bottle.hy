"A flower, a bottle, and a little room under the awning."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "ivo-daw-water-bottle")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      dry-space "ivo-awning-dry-space"
      dry-edge "ivo-awning-dry-edge"
      stool "ivo-awning-stool"
      crate "ivo-awning-crate"
      tray "ivo-awning-tray"
      flower "ivo-awning-flower"
      paper "ivo-awning-paper")

(assert (and (= (bottle.one "owner") ivo.id)
             (= (bottle.one "kept-at") home.id)
             (bottle.allowed? "lend" ivo.id)
             (bottle.allowed? "shift" ivo.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "loan") "ask")
             (= (get bottle.fields "portable") True)))
(assert (and (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in ivo.id (em.targets "child"))
             (in nell.id (em.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("ivo-daw-water-bottle" "ivo-daw" "em-daw" "nell-reed"
                     "dovecote-23-church-spinney" "church-spinney"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn tray-place [w]
  (at-item w tray))

(defn flower-place [w]
  (if (= (.get w.positions tray) nell.id)
    "Nell holds the tray. The flower is on the paper, out of ordinary view while she holds it."
    (at-item w flower)))

(defn shelter-state [w]
  (cond
    (and (= (.get w.positions em.id) dry-space)
         (= (.get w.positions nell.id) dry-space))
      "Em and Nell are together in the dry space under the awning. Ivo is nearby on Church Spinney."
    (or (in "draw-stool" w.story) (in "ease-stool" w.story))
      "The stool is out of the way, but Em and Nell have not yet moved into the dry space."
    True
      "Em and Nell have not yet moved together into the dry space. The stool is in the way."))

(defn flower-history [w]
  (cond
    (in "rescue-flower" w.story)
      "Em's pull sent the flower onto the paving. You lifted it back onto Nell's paper."
    (in "stool-mistake" w.story)
      "Em pulled the stool, and the flower slid onto the paving. It has not yet been lifted back."
    True
      "The flower has not fallen. It rests on Nell's paper on the tray."))

(defn loan-state [w]
  (cond
    (in "lend-nell" w.story)
      (+ "Ivo lent his bottle to Nell. " (at-item w bottle.id))
    (in "lend-visitor" w.story)
      (+ "Ivo lent his bottle to you. " (at-item w bottle.id))
    (in "ask-loan" w.story)
      "Ivo agreed to lend his bottle once there is room. He still has it."
    True
      "Ivo has not yet agreed to lend his bottle."))

(defn stool-place [w]
  (at-item w stool))

(setv story-type
  (connected-story
    "Ivo's Bottle Under the Awning"
    street.id
    "A sharp patter hits the paving on Church Spinney. Rain has arrived all at once. Em and their neighbour Nell are beside a small awning, but a stool and Nell's flower tray fill the dry space. Ivo has brought his green bottle from home and stands close by. A pale flower lies on paper on the tray; the wind is already lifting one corner."
    "Make room under the awning and help Ivo lend his bottle."
    {"lend-nell" #("bottle-with-nell" "Nell holds Ivo's bottle beside the dry tray.")
     "lend-visitor" #("bottle-with-visitor" "You carry Ivo's bottle while Nell holds the tray.")}
    #(
      (Beat "steady-awning" "steady-awning" em.id
        "You catch the edge of the awning before it can flap against Nell's tray. Rain taps the cloth above your hand. Em looks from the little dry space to Nell and gives a quick, worried smile. ‘There's room for both of us, if we can get that stool out,’ they say. Ivo watches the flower instead of the rain."
        "You held the awning while Em considered the space."
        :pattern "steady the awning with ?thing")

      (Beat "stool-mistake" "stool-mistake" em.id
        "Em reaches for the stool and gives it a quick pull. The tray tips. The pale flower slides off its square of paper and lands on the wet paving. ‘Oh, I thought the tray would stay level,’ they say. Nell catches the tray before it falls too. Ivo points at the flower, his mouth open; nobody has lifted it yet."
        "Em's pull sent the flower from the tray to the paving."
        :after #("steady-awning")
        :reveal #(#(flower street.id))
        :pattern "watch ?thing shift the stool")

      (Beat "rescue-flower" "rescue-flower" flower
        "You lift the flower by its stem and set it back on the paper. A drop shines on one pale edge. Nell bends close without touching it. ‘It hasn't come apart,’ she says quietly. ‘Thank you. I'd rather not have it on the ground again.’ Em holds the tray level this time, and Ivo lets out the breath he was holding."
        "You returned the fallen flower to the paper on the tray."
        :after #("stool-mistake")
        :reveal #(#(flower paper))
        :pattern "lift ?thing back onto the paper")

      (Beat "hear-nell" "hear-nell" nell.id
        "Nell brushes a drop from the edge of the tray. ‘I was carrying this flower to show someone,’ she says. ‘Each petal is thin. I don't want a hand or a bottle rolling across them.’ She would like to stay dry with Em, but she also wants the flower where she can attend to it. The rain makes a soft hiss beyond the awning."
        "Nell wants the flower kept clear while she shelters."
        :after #("rescue-flower")
        :pattern "hear ?thing about the flower")

      (Beat "measure-space" "measure-space" em.id
        "Em stands beside the stool and stretches an arm across the opening. ‘Nell and I can stand here together,’ they say, ‘but not with this in the middle.’ You hold the awning up while they look at the dry edge beside the crate. There is enough room there for the stool, once the tray is no longer on it."
        "Em found room for two if the stool is shifted."
        :after #("hear-nell")
        :pattern "measure the opening with ?thing")

      (Beat "consider-tray" "consider-tray" nell.id
        "Nell points to the crate at the dry edge, then opens one hand. ‘The tray could rest there, or I could hold it. Either way, please move it before the stool.’ On the crate the flower would remain in view. In her hands it would be close to her, though she would have one less hand free. She leaves the decision to you."
        "Nell offered the crate or her hands for the tray."
        :after #("measure-space")
        :pattern "consider the tray with ?thing")

      (Beat "ask-loan" "ask-loan" ivo.id
        "Ivo turns his small green bottle in his hand. ‘It's mine,’ he says. ‘I brought it from home.’ He wants to help, and he agrees that you may ask him to lend it once Em and Nell have room. He looks at the flower and adds, ‘Not on a petal, though.’ The bottle stays in his hand for now."
        "Ivo agreed to lend his bottle after the shelter is clear."
        :after #("consider-tray")
        :pattern "ask ?thing about lending his bottle")

      (Beat "choose-crate" "choose-crate" nell.id
        "You suggest the crate for the tray. Nell looks at its broad top and nods. ‘That will leave my hands free,’ she says. ‘I can still see the flower from here.’ Em waits beside the stool, remembering the first pull. The tray remains where it is while you make the choice; no one has shifted it yet."
        "You chose the crate; the tray has not moved."
        :after #("ask-loan")
        :group "tray-choice"
        :pattern "choose the crate with ?thing")

      (Beat "slide-tray" "slide-tray" tray
        "You lift the tray just clear of the stool and slide it onto the crate. The paper stays flat, and the flower stays on it. Nell follows the pale edge with her eyes until the tray rests. ‘There,’ she says. The stool is now empty, though it still stands in the dry space. Rain taps the awning over the crate's near edge."
        "You moved the tray and flower onto the crate."
        :after #("choose-crate")
        :reveal #(#(tray crate))
        :pattern "slide ?thing onto the crate")

      (Beat "draw-stool" "draw-stool" stool
        "With the tray clear, you draw the stool out beside the crate. Its legs scrape softly over the paving. Em moves a boot out of its way and looks up into the space it leaves. ‘That's better,’ they say. Nell can see the flower on its paper from here; neither the flower nor the tray has to move with the stool."
        "You moved the empty stool to the dry edge."
        :after #("slide-tray")
        :reveal #(#(stool dry-edge))
        :pattern "draw ?thing out beside the crate")

      (Beat "welcome-crate" "welcome-crate" em.id
        "You welcome Em and Nell into the space under the awning. They stand side by side, with the stool out at the edge. Nell can turn her head and see her flower on the crate. Em shakes rain from one sleeve and laughs. ‘I made that more lively than I meant to.’ Ivo comes close enough to offer his bottle."
        "Em and Nell moved into the space made by shifting the stool."
        :after #("draw-stool")
        :reveal #(#(em.id dry-space) #(nell.id dry-space))
        :pattern "welcome ?thing under the awning")

      (Beat "lend-nell" "lend-nell" ivo.id
        "You ask Ivo whether Nell may hold his bottle while he settles under the edge of the awning. ‘Yes,’ he says, and places it in her free hand. Nell takes the small steel bottle, keeping it well away from the flower. ‘I'll give it back when you ask,’ she says. Ivo grins at the dry patch they have made together."
        "Ivo lent his bottle to Nell."
        :after #("welcome-crate")
        :reveal #(#(bottle.id nell.id))
        :pattern "ask ?thing to lend the bottle to nell")

      (Beat "choose-hands" "choose-hands" nell.id
        "You suggest that Nell hold the tray. She studies the flower, then cups her hands as if trying its weight. ‘I can keep it close,’ she says. ‘You'll have to move the stool for us, though.’ Em lets go of the stool and waits. The tray is still on it; choosing Nell's hands has not moved anything yet."
        "You chose Nell's hands; the tray has not moved."
        :after #("ask-loan")
        :group "tray-choice"
        :pattern "choose to let ?thing hold the tray")

      (Beat "offer-tray" "offer-tray" tray
        "You lift the tray from the stool and offer it to Nell. She takes it with both hands, keeping the paper and flower level. The tray is close against her, and the flower is no longer in ordinary view while she holds it. ‘I've got it,’ she says. The empty stool remains in the middle of the dry space."
        "You transferred the tray, with the flower on it, to Nell."
        :after #("choose-hands")
        :reveal #(#(tray nell.id))
        :pattern "offer ?thing to nell")

      (Beat "ease-stool" "ease-stool" stool
        "You ease the empty stool out beside the crate. Its feet catch for a moment on the paving, then come clear. Nell holds the tray close and doesn't have to turn with the stool. Em watches your hands. ‘I should have moved the tray first,’ they say. The open patch under the awning is now wide enough for both of them."
        "You moved the empty stool while Nell held the tray."
        :after #("offer-tray")
        :reveal #(#(stool dry-edge))
        :pattern "ease ?thing out beside the crate")

      (Beat "beckon-hands" "beckon-hands" em.id
        "You wave for Em and Nell to come beneath the awning. Em steps in first, then makes room for Nell and the tray she carries. Nell keeps the flower level as she joins them. ‘That's much better,’ she says, with rain ticking just beyond her shoulder. Ivo looks at his bottle and then at Nell's full hands."
        "Em and Nell moved into the space; Nell still holds the tray."
        :after #("ease-stool")
        :reveal #(#(em.id dry-space) #(nell.id dry-space))
        :pattern "beckon ?thing beneath the awning")

      (Beat "lend-visitor" "lend-visitor" ivo.id
        "You ask Ivo if you may hold his bottle while Nell has the tray. ‘Yes, please,’ he says, and places the small green bottle in your hand. Its steel base feels cool. Nell keeps both hands under the tray, and Em holds the awning edge clear of her. Ivo asks you to give the bottle back when he wants it."
        "Ivo lent his bottle to the visitor."
        :after #("beckon-hands")
        :reveal #(#(bottle.id "pack"))
        :pattern "ask ?thing to lend you the bottle")

      (Beat "flower-detail" "flower-detail" nell.id
        "Nell describes the flower in her quiet voice. ‘The pale parts mark easily, and the stem is thin. I put paper under it so it wouldn't catch on the tray.’ She remembers seeing it slide onto the paving, and her fingers close for a moment. ‘You lifted it by the stem. That gave me a chance to see it was still together.’"
        "Nell explained why the flower needed a light touch."
        :after #("rescue-flower")
        :pattern "ask ?thing why the flower needs paper")

      (Beat "rain-detail" "rain-detail" em.id
        "Em listens to the rain for a moment. ‘I heard the first drops and pulled too quickly,’ they say. ‘I was looking at the stool, not the tray.’ They give a small smile. ‘Next time I want to see what's resting on something before I shift it.’ A drop slips from the awning and makes a dark spot on the paving."
        "Em described the mistake that sent the flower down."
        :after #("stool-mistake")
        :pattern "ask ?thing about the quick pull")

      (Beat "bottle-detail" "bottle-detail" ivo.id
        "Ivo traces the oval shape of his bottle in the air with one finger. ‘It's green, and the bottom is steel,’ he says. ‘I like the way it fits my hand.’ He brought it out from home himself. He wants to know who has it when he needs it again, so he likes being asked before anyone borrows it."
        "Ivo described his bottle and how he wants it borrowed."
        :pattern "ask ?thing about his green bottle")

      (Beat "edge-detail" "edge-detail" nell.id
        "Nell points out the near edge of the crate. The awning reaches over it, though rain hits the paving beyond. ‘It's broad enough for my tray,’ she says, ‘and I can hold the tray instead if we need the top for something else.’ She runs a finger along the air above the edge, showing where she would keep the paper clear."
        "Nell described the dry edge and the crate."
        :after #("consider-tray")
        :pattern "ask ?thing about the dry edge")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ivo.id street.id em.id street.id nell.id street.id}
    :props {bottle.id ivo.id
            dry-space street.id dry-edge street.id
            stool dry-space crate dry-edge
            tray stool paper tray flower paper}
    :local {dry-space (Entity "feature" "the dry space" #("dry space" "awning")
                         "A small space under an awning on the public street.")
            dry-edge (Entity "feature" "the dry edge" #("dry edge")
                        "The edge of the space under the awning.")
            stool (Entity "feature" "the stool" #("stool")
                    "A low stool with four wooden legs.")
            crate (Entity "feature" "the crate" #("crate")
                    "A broad wooden crate at the edge of the awning.")
            tray (Entity "feature" "Nell's tray" #("tray")
                   "A small flat tray with room for a square of paper.")
            flower (Entity "feature" "the pale flower" #("flower")
                     "A thin stem with a pale flower.")
            paper (Entity "feature" "the square paper" #("paper")
                    "A square of paper for Nell's flower.")}
    :fixtures [bottle.id dry-space dry-edge stool crate tray flower paper]
    :open-holders {dry-space "in" dry-edge "on" stool "on"
                   crate "on" tray "on" paper "on"}
    :aliases {ivo.id #("ivo") em.id #("em") nell.id #("nell") bottle.id #("bottle")}
    :details {street.id "The paved street bends past the houses. Rain taps a small awning beside the way."
              home.id "A family home on Church Spinney."
              bottle.id "Ivo's small green bottle has a dull surface, a steel base and a firm grip."}
    :answers {"where is ivos bottle" bottle-place
              "where is the tray" tray-place
              "where is the flower" flower-place
              "who has shelter" shelter-state
              "what happened to the flower" flower-history
              "what did ivo agree" loan-state
              "where is the stool" stool-place}
    :village v))

(setv common
  #("steady the awning with em"
    "watch em shift the stool"
    "lift flower back onto the paper"
    "hear nell about the flower"
    "measure the opening with em"
    "consider the tray with nell"
    "ask ivo about lending his bottle"))

(setv crate-route
  #("choose the crate with nell"
    "slide tray onto the crate"
    "draw stool out beside the crate"
    "welcome em under the awning"
    "ask ivo to lend the bottle to nell"))

(setv hands-route
  #("choose to let nell hold the tray"
    "offer tray to nell"
    "ease stool out beside the crate"
    "beckon em beneath the awning"
    "ask ivo to lend you the bottle"))

(setv walkthroughs
  {"lend-nell" (+ common crate-route)
   "lend-visitor" (+ common hands-route)})

(setv optional-common
  #("steady the awning with em"
    "ask ivo about his green bottle"
    "watch em shift the stool"
    "ask em about the quick pull"
    "lift flower back onto the paper"
    "ask nell why the flower needs paper"
    "hear nell about the flower"
    "measure the opening with em"
    "consider the tray with nell"
    "ask nell about the dry edge"
    "ask ivo about lending his bottle"))

(setv optional-walkthroughs
  {"lend-nell" (+ optional-common crate-route)
   "lend-visitor" (+ optional-common hands-route)})
