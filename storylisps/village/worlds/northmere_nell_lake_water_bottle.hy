"A welcome on Mirror Turn, with room for Nell's own bottle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "nell-lake-water-bottle")
      nell (v.fact "nell-lake")
      home (v.fact "northmere-23-mirror-turn")
      bryn (v.fact "bryn-lake")
      pavel (v.fact "pavel-cruz")
      street (v.fact "mirror-turn"))

(assert (= (bottle.one "owner") nell.id))
(assert (and (bottle.allowed? "shift" nell.id)
             (bottle.allowed? "lend" nell.id)
             (= (bottle.attribute "base") "steel")))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")
             (= (get pavel.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (in nell.id (bryn.targets "child"))
             (in pavel.id (bryn.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("nell-lake-water-bottle" "nell-lake"
                     "northmere-23-mirror-turn" "bryn-lake"
                     "pavel-cruz" "mirror-turn")
      path "welcome-local-path"
      tray "welcome-local-tray"
      cloth "welcome-local-cloth"
      sign "welcome-local-sign"
      card "welcome-local-card")

(defn bottle-place [w] (at-item w bottle.id))
(defn sign-place [w] (at-item w sign))

(defn path-state [w]
  (if (in "clear-sign" w.story)
    "The sign was moved off the walk onto the tray. The walk has been left clear."
    "The fallen sign is on the walk."))

(defn promise-state [w]
  (if (in "plan-welcome" w.story)
    "Bryn remembers promising Nell not to shift her bottle without her asking. Nell can decide what happens to it."
    "Bryn has not yet mentioned a promise about Nell's bottle."))

(defn welcome-state [w]
  (cond
    (in "welcome-nell" w.story)
      "Nell has seen the welcome. She arrived after the sign was moved off the walk."
    (in "arrival" w.story)
      "Nell has arrived, but she has not yet been shown the welcome."
    (in "prepare-card" w.story)
      "The welcome is ready on the tray; Nell has not arrived yet."
    True "The welcome is not ready yet."))

(defn bottle-plan [w]
  (cond
    (in "set-tray" w.story)
      (+ "Nell lent the bottle for the visitor to set on the tray. " (bottle-place w))
    (in "place-cloth" w.story)
      (+ "Nell chose to set the bottle on the cloth herself. " (bottle-place w))
    (in "receive-bottle" w.story)
      (+ "Nell handed the bottle to the visitor. " (bottle-place w))
    (in "choose-lend" w.story)
      "Nell agreed to lend the bottle for the tray, but has not handed it over yet."
    (in "choose-cloth" w.story)
      "Nell chose to use the cloth herself, but has not put the bottle there yet."
    (in "welcome-nell" w.story)
      "Nell is deciding whether to lend the bottle or place it herself."
    True "Nell has not yet been asked about a place for the bottle."))

(setv story-type
 (connected-story
  "Nell and the Fallen Welcome"
  street.id
  "A broad paper sign falls across the paved walk on Mirror Turn. Pavel catches at one corner and misses. Bryn stands by a small tray at the gravel edge, trying not to laugh and looking worried at the same time. The sign is meant to be a surprise for Nell, who is still at home. Someone coming along the walk would have to step around it."
  "Clear the walk, welcome Nell, and help her decide where her bottle will wait."
  {"tray-end" #("bottle-on-tray"
                "The welcome and Nell's bottle share the tray at the edge. The walk stays open.")
   "cloth-end" #("bottle-on-cloth"
                 "Nell's bottle stands on the cloth at the edge, apart from the welcome tray. The walk stays open.")}
  #((Beat "ask-sign" "ask-sign" pavel.id
     "Pavel holds up his empty hands. ‘I thought the paper would stay where I laid it. Then the breeze got under it.’ He wants Nell to see a big welcome, but the fallen sign stretches across the walk. Bryn points to a tray on the gravel edge. ‘Could we use that instead?’ Pavel looks from the paper to you and nods."
     "Pavel saw the sign fall and suggested using the edge."
     :pattern "ask ?thing about the sign")

    (Beat "clear-sign" "clear-sign" pavel.id
     "You lift the broad sign by its dry corners while Pavel steadies the tray. The paper makes a crisp sound as you lay it flat on the tray at the gravel edge. A narrow strip still curls up, but nothing lies across the walk. ‘That was quicker than chasing it,’ Pavel says. Bryn steps along the clear paving to test the space."
     "The visitor moved the fallen sign from the walk onto the tray."
     :after #("ask-sign") :reveal #(#(sign tray))
     :pattern "clear the sign with ?thing")

    (Beat "test-walk" "test-walk" bryn.id
     "Bryn walks past the tray, turns, and walks back without stepping off the paving. Pavel tries too, taking a longer stride. ‘There's room for me,’ he says. Bryn smiles. ‘And the sign can stay down here instead of making a gate across the way.’ They leave the tray at the edge and wave for you to come closer to see the paper."
     "Bryn and Pavel tried the clear walk."
     :after #("clear-sign")
     :pattern "test the walk with ?thing")

    (Beat "plan-welcome" "plan-welcome" bryn.id
     "The sign says WELCOME in large, uneven letters. Bryn wants Nell to see it before anyone calls out. ‘She likes to look first,’ they say. Then they remember something else: ‘I promised not to shift her bottle unless she asks. Even for a surprise.’ Pavel had thought the bottle might hold down a corner. He pulls his hand back and considers the tray instead."
     "Bryn remembered their promise about Nell's bottle."
     :after #("test-walk")
     :pattern "plan the welcome with ?thing")

    (Beat "prepare-card" "prepare-card" pavel.id
     "Pavel finds a small card among his things and gives it to you. You write NELL in big letters, then set the card on the tray beside the sign. Pavel presses the curling corner under the card. ‘There. No bottle needed.’ Bryn looks toward the house. Nell was expected by now, and the three of you wait for a moment in the soft air."
     "The visitor wrote a card and placed it on the tray."
     :after #("plan-welcome") :reveal #(#(card tray))
     :pattern "make a name card with ?thing")

    (Beat "arrival" "arrival" bryn.id
     "Bryn calls Nell from outside. A little later she comes along the front path, holding her gray bottle. ‘I was looking for it,’ she says. ‘It was on the shelf.’ She has arrived later than Bryn expected, and the bottle came with her. Bryn starts to reach out, remembers the promise, and lets their hand fall. Nell looks at you, then at the tray."
     "Nell arrived with her bottle after looking for it."
     :after #("prepare-card")
     :reveal #(#(nell.id street.id) #(bottle.id nell.id))
     :pattern "call nell with ?thing")

    (Beat "welcome-nell" "welcome-nell" nell.id
     "You turn the card so Nell can read her name. She bends close to the sign, then gives a quick smile. ‘It's for me!’ Pavel grins. Nell holds up her bottle. ‘I want it near me while I look.’ It is empty, and she doesn't ask for a drink. Bryn points out the tray and a clean cloth at the edge; Nell can choose."
     "Nell saw the welcome and wants her bottle nearby."
     :after #("arrival")
     :pattern "show the welcome to ?thing")

    (Beat "choose-lend" "choose-lend" nell.id
     "You ask Nell whether she would lend you her bottle so you can set it beside the welcome. She thinks, then says, ‘Yes, on the tray, please. You can hold it first.’ Bryn waits rather than reaching for it. Nell still has the bottle in her own hand; agreeing to lend it has not put it on the tray."
     "Nell agreed to lend the bottle for the tray."
     :after #("welcome-nell") :group "bottle-place-choice"
     :pattern "ask ?thing to lend the bottle")

    (Beat "receive-bottle" "receive-bottle" nell.id
     "Nell puts the small bottle into your hand. Its gray surface feels cool, and the round steel base rests against your palm. ‘Beside my name,’ she says, pointing at the card. Bryn watches Nell's face and smiles when she lets go. Pavel steadies the tray with one finger so it will not tip as you bring the bottle over."
     "Nell handed the lent bottle to the visitor."
     :after #("choose-lend") :reveal #(#(bottle.id "pack"))
     :pattern "receive the bottle from ?thing")

    (Beat "set-tray" "set-tray" tray
     "You set Nell's bottle upright on the tray, beside her name card. The sign stays flat under the card, and the steel base of the bottle gives a small tap against the tray. Nell leans down to see her name and the bottle together. Pavel moves his finger away; the tray remains steady on the gravel, clear of the paving."
     "The visitor placed Nell's lent bottle on the tray."
     :after #("receive-bottle") :carry #(bottle.id)
     :reveal #(#(bottle.id tray))
     :pattern "set the bottle beside ?thing")

    (Beat "read-with-pavel" "read-with-pavel" pavel.id
     "Pavel reads the letters of WELCOME slowly, leaving a space for Nell to say her name. She says it in a low voice, then a little louder. ‘Again,’ Pavel says, and she laughs before they begin. Bryn stands beside them, looking from the sign to Nell rather than calling the next word for her."
     "Pavel and Nell read the welcome together."
     :after #("set-tray")
     :pattern "read the welcome with ?thing")

    (Beat "tray-end" "tray-end" nell.id
     "Nell points to the card. ‘That one is mine too, because it says my name.’ Bryn asks if she would like to keep looking, and she nods. Pavel settles beside the gravel edge without sitting on the walk. Nell stays by the tray, with her bottle upright beside the card and the broad sign open for her to read again."
     "Nell stays to read with her bottle on the tray."
     :after #("read-with-pavel")
     :pattern "finish by the tray with ?thing")

    (Beat "choose-cloth" "choose-cloth" nell.id
     "You ask Nell whether she would rather set her bottle on the cloth herself. She looks at the tray, then at the cloth. ‘Here,’ she says, pointing to the cloth. ‘I can do it.’ Bryn keeps their hands at their sides. Nell has made a choice, but she still holds the bottle; the cloth is empty for now."
     "Nell chose to put her own bottle on the cloth."
     :after #("welcome-nell") :group "bottle-place-choice"
     :pattern "offer the cloth to ?thing")

    (Beat "place-cloth" "place-cloth" nell.id
     "Nell crouches at the gravel edge and sets her bottle upright on the cloth. She takes her hand away, watches it for a moment, and gives it a small turn so the plain gray side faces her. The bottle stays on the cloth. ‘Now I can see both,’ she says, looking from it to the name card on the tray."
     "Nell placed her bottle on the cloth herself."
     :after #("choose-cloth") :reveal #(#(bottle.id cloth))
     :pattern "invite ?thing to place the bottle")

    (Beat "offer-sign" "offer-sign" pavel.id
     "Pavel kneels near the tray and points to the first letter without touching it. ‘Can you find this one again?’ Nell looks at the card, then at the sign. She puts one finger by the matching letter. Pavel had meant to read the whole word to her, but he stops and lets her search for the next one herself."
     "Pavel let Nell find a letter on the sign."
     :after #("place-cloth")
     :pattern "find a letter with ?thing")

    (Beat "read-with-nell" "read-with-nell" nell.id
     "Nell finds another letter she knows and says its name. The paper rustles when Pavel lifts one corner just enough for her to see it better, then lays it flat again. ‘That one is in my name,’ she says. Bryn bends beside her, and Nell points from the sign to her card without moving either one."
     "Nell found letters on the sign and card."
     :after #("offer-sign")
     :pattern "follow the letters with ?thing")

    (Beat "cloth-end" "cloth-end" bryn.id
     "Bryn asks Nell which letter she wants to find next. She chooses one and points, still in a crouch by the welcome. Her bottle stands on its cloth, separate from the tray. ‘I can reach it when I want it,’ she says. Bryn smiles at you, and Pavel makes room for Nell to look as long as she likes."
     "Nell keeps looking with her bottle on the cloth."
     :after #("read-with-nell")
     :pattern "finish by the cloth with ?thing")

    (Beat "why-paper" "why-paper" pavel.id
     "‘I wanted the letters big enough to see from a long way off,’ Pavel says. ‘I didn't think about the breeze getting underneath.’ He spreads his hands to show how broad the paper is, then gives a little laugh. ‘I was so busy thinking about Nell's face that I didn't look at where my feet were.’"
     "Pavel explained why he used a broad sign."
     :after #("ask-sign")
     :pattern "ask ?thing why the sign is broad")

    (Beat "about-promise" "about-promise" bryn.id
     "Bryn remembers Nell asking them to let her decide about her bottle. ‘I said I would wait for her to ask before I shifted it. It was easy to remember when she was right there. I nearly forgot while we were making the surprise.’ They smile a little. ‘I'm glad I remembered in time.’"
     "Bryn described the promise they remembered."
     :after #("plan-welcome")
     :pattern "ask ?thing about the promise")

    (Beat "about-bottle" "about-bottle" nell.id
     "Nell says she looked on the shelf at home for her bottle before coming out. ‘I didn't want to leave it,’ she says. She shows you with her hands how small it is. Bryn listens without answering for her. Nell adds that there was no water in it when she brought it outside, and turns back to the welcome."
     "Nell explained why she arrived with her bottle."
     :after #("welcome-nell")
     :pattern "ask ?thing about finding the bottle")

    (Beat "about-surprise" "about-surprise" nell.id
     "‘I saw my name first,’ Nell says. She draws the first letter in the air with one finger. ‘Then I saw all the big letters.’ Pavel asks whether she knew there would be a welcome. Nell shakes her head. ‘I thought you were waiting for me. I didn't know about the sign.’ Her quick smile returns."
     "Nell described what she saw when she arrived."
     :after #("welcome-nell")
     :pattern "ask ?thing what surprised her"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {bryn.id street.id pavel.id street.id nell.id home.id}
  :props {bottle.id home.id path street.id tray street.id cloth street.id
          sign path card None}
  :local {path (Entity "feature" "the paved walk" #("walk")
                 "The public walk runs along Mirror Turn.")
          tray (Entity "feature" "the welcome tray" #("tray")
                 "A broad tray rests at the gravel edge.")
          cloth (Entity "feature" "the clean cloth" #("cloth")
                  "A clean cloth lies at the gravel edge.")
          sign (Entity "feature" "the welcome sign" #("sign")
                 "Broad paper has the word WELCOME in uneven letters.")
          card (Entity "feature" "the name card" #("card")
                 "A small card has Nell's name.")}
  :details {bottle.id "A small, dull gray bottle with a round steel base."}
  :aliases {nell.id #("nell") bryn.id #("bryn") pavel.id #("pavel")
            bottle.id #("bottle" "nells bottle")}
  :fixtures [bottle.id path tray cloth sign card]
  :open-holders {path "on" tray "on" cloth "on"}
  :answers {"where is nells bottle" bottle-place
            "where is the sign" sign-place
            "is the walk clear" path-state
            "what did bryn promise" promise-state
            "what happened to the welcome" welcome-state
            "what is nells bottle plan" bottle-plan}
  :village v))

(setv common
 #("ask pavel about the sign"
   "where is the sign"
   "clear the sign with pavel"
   "where is the sign"
   "test the walk with bryn"
   "plan the welcome with bryn"
   "make a name card with pavel"
   "where is nells bottle"
   "call nell with bryn"
   "where is nells bottle"
   "show the welcome to nell"))

(setv tray-route
 #("what is nells bottle plan"
   "ask nell to lend the bottle"
   "what is nells bottle plan"
   "receive the bottle from nell"
   "where is nells bottle"
   "set the bottle beside the welcome tray"
   "where is nells bottle"
   "read the welcome with pavel"
   "finish by the tray with nell"))

(setv cloth-route
 #("what is nells bottle plan"
   "offer the cloth to nell"
   "what is nells bottle plan"
   "invite nell to place the bottle"
   "where is nells bottle"
   "find a letter with pavel"
   "follow the letters with nell"
   "finish by the cloth with bryn"))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "cloth-end" (+ common cloth-route)})

(setv optional-walkthroughs
 {"tray-end"
   (+ common
      #("ask pavel why the sign is broad"
        "ask bryn about the promise"
        "ask nell about finding the bottle"
        "ask nell what surprised her")
      tray-route)
  "cloth-end"
   (+ common
      #("ask pavel why the sign is broad"
        "ask bryn about the promise"
        "ask nell about finding the bottle"
        "ask nell what surprised her")
      cloth-route)})
