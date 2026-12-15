"Ula and Ren make room under a narrow shelter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ula-dunn-pencil")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      home (v.fact "coppermead-31-bell-green")
      notice (v.fact "copper-notice-room")
      street (v.fact "bell-green")
      awning "ula-rain-awning"
      floor "ula-rain-floor"
      ledge "ula-rain-ledge"
      curb "ula-rain-curb"
      gravel "ula-rain-gravel"
      raised "ula-rain-raised-edge"
      flap "ula-rain-flap"
      crate "ula-rain-crate"
      tray "ula-rain-tray"
      sheet "ula-rain-sheet")

(assert (and (= (pencil.one "owner") ula.id)
             (pencil.allowed? "lend" ula.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (in ren.id (ula.targets "neighbor"))
             (in "copper-way" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ula-dunn-pencil" "ula-dunn" "ren-tan"
                     "coppermead-31-bell-green" "copper-notice-room" "bell-green"))

(defn sheet-place [w] (at-item w sheet))
(defn crate-place [w] (at-item w crate))
(defn pencil-place [w] (at-item w pencil.id))

(defn idea-state [w]
  (cond
    (in "crate-slip" w.story)
      "Ren tried the stack. The crate slipped before it reached the tray; the sheet stayed on the tray."
    (in "ula-objects" w.story)
      "Ula has said the crate could leave the sheet crushed. Ren still wants to test the stack."
    (in "stack-idea" w.story)
      "You suggested stacking the crate over the tray. Ula has not answered yet."
    True
      "No one has suggested a way to make room yet."))

(defn plan-state [w]
  (cond
    (in "tray-sheet" w.story)
      "The sheet is on the tray, and the tray is on the ledge. The crate is on the gravel."
    (in "tray-ledge" w.story)
      "The tray is on the ledge. The sheet is still beside it."
    (in "crate-gravel" w.story)
      "The crate is on the gravel. The tray is still on the shelter floor."
    (in "choose-tray" w.story)
      "You chose the tray plan. Nothing has moved because of that choice."
    (in "crate-sheet" w.story)
      "The sheet is on the upright crate. The empty tray is at the curb."
    (in "tray-curb" w.story)
      "The empty tray is at the curb. The sheet is still on the ledge."
    (in "crate-inside" w.story)
      "The crate is on the shelter floor. The tray is still there too."
    (in "choose-crate" w.story)
      "You chose the upright crate plan. Nothing has moved because of that choice."
    True
      "No plan for the space has been chosen."))

(defn mark-state [w]
  (cond
    (in "mark-sheet" w.story)
      "You marked the sheet at Ula's request and returned her pencil to her."
    (in "borrow-pencil" w.story)
      "Ula agreed to lend you her pencil for a mark. You have not made the mark yet."
    True
      "The sheet has no new mark, and Ula has not lent her pencil."))

(defn flap-state [w]
  (if (in "raise-flap" w.story)
    "The flap is tied up at the raised edge."
    "The flap hangs from the awning."))

(defn shelter-state [w]
  (cond
    (in "tray-sheet" w.story)
      "The floor is clear of the crate and tray, so Ula and Ren can stand under the awning."
    (in "crate-sheet" w.story)
      "The tray is outside, and the upright crate leaves a standing place on each side."
    (in "crate-slip" w.story)
      "The crate slipped outside, but the tray is still in the standing space."
    True
      "The crate and tray share the narrow space under the awning."))

(setv story-type
  (connected-story
    "Ula's Sheet in the Sudden Rain"
    street.id
    "Rain taps the paving on Bell Green. Ula Dunn and her neighbor Ren Tan hurry toward a small awning outside the Copper Notice Room, but a crate and a tray take up the standing space. A thin sheet lies on the tray. Ula has brought her own pencil from home; she wants to keep the sheet readable. Ren wants both of them out of the rain."
    "Make room for Ula and Ren while keeping the sheet under the awning."
    {"tray-end" #("sheet-on-tray" "Ula and Ren stand under the awning, with the sheet on its tray above them.")
     "crate-end" #("sheet-on-crate" "Ula and Ren stand on either side of the upright crate, with the sheet on top.")}
    #(
      (Beat "stack-idea" "suggest-stack" ren.id
        "You point at the crate and suggest stacking it over the tray. Ren looks at the narrow awning and nods. ‘Then we'd have the floor,’ he says. He is already reaching for the crate, but Ula puts out a hand. The thin sheet on the tray has a folded edge that lifts in the wet air. Nothing has been moved yet."
        "You suggested stacking the crate over the tray."
        :pattern "suggest stacking to ?thing")

      (Beat "ula-objects" "hear-objection" ula.id
        "‘Not on the sheet,’ Ula says. Her low voice is easy to hear under the patter of rain. ‘The edge will crease, and I still need to read it.’ Ren says he could set the crate across the tray without touching the paper. Ula looks at the small gap and asks him to show her before anyone gets under it."
        "Ula was against putting the crate on the sheet."
        :after #("stack-idea")
        :pattern "hear the objection from ?thing")

      (Beat "crate-slip" "test-stack" ren.id
        "Ren lifts the crate and tries to balance an edge across the tray. The wood tips in his hands. He catches it before it reaches the paper, but the crate slips out to the curb with a hard clack. A splash reaches his boot. ‘That gap was smaller than I thought,’ he says. The sheet remains on the tray."
        "Ren's test sent the crate to the curb."
        :after #("ula-objects")
        :reveal #(#(crate curb))
        :pattern "test the stack with ?thing")

      (Beat "rescue-sheet" "lift-sheet" ula.id
        "You lift the sheet by its folded edge while Ula holds the tray steady. The paper is light enough to shake in your hands. Together you set it on the dry ledge under the awning, clear of the tray. ‘There,’ Ula says. ‘I can still read it.’ Rain runs along the curb beside Ren's crate; the ledge stays dry."
        "You and Ula moved the sheet from the tray to the ledge."
        :after #("crate-slip")
        :reveal #(#(sheet ledge))
        :pattern "lift the sheet with ?thing")

      (Beat "weigh-space" "compare-space" ren.id
        "Ren stands beside the tray and measures the space with a boot. ‘The crate can go on the gravel, and the tray can go up on the ledge,’ he says. ‘Or we can stand the crate upright under here and use its top. The empty tray can go outside.’ Ula likes being able to see the paper in either place."
        "Ren proposed two ways to clear a standing space."
        :after #("rescue-sheet")
        :pattern "compare the space with ?thing")

      (Beat "borrow-pencil" "request-pencil" ula.id
        "Ula points to the corner of the sheet. ‘Please mark that fold for me. I want to find it again when I read the rest.’ She takes her small wooden pencil from her pocket and lends it to you. Its gray trim feels cool against your fingers. ‘A little mark will do,’ she says. The paper stays on the ledge."
        "Ula lent you her pencil for a small mark."
        :after #("weigh-space")
        :reveal #(#(pencil.id "pack"))
        :pattern "request the pencil from ?thing")

      (Beat "mark-sheet" "mark-fold" ula.id
        "You make a small mark beside the fold, then hand the pencil back to Ula. She turns it in her fingers and looks at the mark. ‘Good. I won't have to open the whole sheet in this weather.’ Ren moves his wet boot away from the tray. The sheet remains on the ledge while you decide what to move next."
        "You marked the fold and returned the pencil to Ula."
        :after #("borrow-pencil")
        :carry #(pencil.id)
        :reveal #(#(pencil.id ula.id))
        :pattern "mark the fold with ?thing")

      (Beat "choose-tray" "choose-tray-plan" ren.id
        "You choose Ren's first plan: the crate can go onto the gravel, and the tray can go up on the ledge. ‘That gives us the whole floor,’ Ren says. Ula points out a clear part of the ledge beside her sheet. The choice does not move anything; Ren waits for you to help with the crate."
        "You chose to clear the floor and use the tray."
        :after #("mark-sheet")
        :group "shelter-plan"
        :pattern "choose the tray plan with ?thing")

      (Beat "crate-gravel" "shift-crate-out" ren.id
        "You and Ren lift the crate from the curb and carry it a little way onto the gravel. Its bottom lands flat with a scrape. Rain can reach it there, but no paper is in it. Ren pulls his hands away and looks back under the awning. The tray still takes up floor space; the sheet is still on the ledge."
        "You and Ren moved the crate from the curb to the gravel."
        :after #("choose-tray")
        :reveal #(#(crate gravel))
        :pattern "shift the crate outside with ?thing")

      (Beat "tray-ledge" "raise-tray" ula.id
        "Ula takes one end of the empty tray and you take the other. You lift it onto the ledge beside the sheet, leaving room for the paper to lie flat. The floor beneath the awning is clear now. Ren steps in out of the rain, then moves aside for Ula. She keeps an eye on the loose edge of the sheet."
        "You and Ula moved the tray from the floor to the ledge."
        :after #("crate-gravel")
        :reveal #(#(tray ledge))
        :pattern "raise the tray with ?thing")

      (Beat "tray-sheet" "lay-sheet-tray" ula.id
        "You slide the sheet onto the tray while Ula holds the tray still. The folded corner and your little mark remain visible. The tray gives the paper a flat place above the wet paving, and neither end hangs over the edge. Ula steps back under the awning with Ren. ‘I can read it there,’ she says, with a quick smile."
        "You moved the sheet onto the tray on the ledge."
        :after #("tray-ledge")
        :reveal #(#(sheet tray))
        :pattern "lay the sheet on the tray with ?thing")

      (Beat "tray-end" "settle-tray" ren.id
        "Ren shakes rain from his sleeve outside the awning before joining Ula. There is room for both of them on the clear floor. He looks at the crate on the gravel and laughs softly. ‘It didn't make a good roof, but it can get wet.’ Ula checks that her pencil is in her hand and turns her attention to the marked fold."
        "Ula and Ren have the clear floor; the sheet rests on the tray."
        :after #("tray-sheet")
        :pattern "settle under the awning with ?thing")

      (Beat "choose-crate" "choose-crate-plan" ren.id
        "You choose the upright crate. Ren holds his hands apart to show its narrow side. ‘One of us can stand on each side, and the sheet can go on top,’ he says. Ula wants the empty tray outside rather than under anyone's boots. For now the crate remains at the curb, the tray on the floor, and the sheet on the ledge."
        "You chose to use the upright crate."
        :after #("mark-sheet")
        :group "shelter-plan"
        :pattern "choose the crate plan with ?thing")

      (Beat "crate-inside" "stand-crate" ren.id
        "You and Ren lift the crate from the curb and set it upright on its narrow end under the awning. Ren steadies it until it stops rocking. There is a small standing place on each side, although the tray still occupies one of them. Ula tests the top with her fingertips. It is flat enough for the sheet, once the tray is out."
        "You and Ren stood the crate upright on the shelter floor."
        :after #("choose-crate")
        :reveal #(#(crate floor))
        :pattern "stand the crate with ?thing")

      (Beat "tray-curb" "clear-tray" ula.id
        "You carry the empty tray out to the curb with Ula. A drop lands in it with a bright little sound. ‘It can be wiped,’ she says. ‘The paper can't be made the same again if it gets wet.’ Back under the awning, Ren has space beside the upright crate. The sheet remains on the ledge for one more move."
        "You and Ula moved the empty tray to the curb."
        :after #("crate-inside")
        :reveal #(#(tray curb))
        :pattern "clear the tray with ?thing")

      (Beat "crate-sheet" "lay-sheet-crate" ula.id
        "Ula steadies the upright crate while you lift the sheet from the ledge and lay it on top. The marked fold faces her. Ren stands on the other side, leaving the paper clear. A little rain sounds in the empty tray at the curb, but the awning covers the crate. Ula presses the sheet flat with one finger, then lets go."
        "You moved the sheet onto the upright crate."
        :after #("tray-curb")
        :reveal #(#(sheet crate))
        :pattern "lay the sheet on the crate with ?thing")

      (Beat "crate-end" "settle-crate" ren.id
        "Ren takes the standing place on one side of the crate and Ula takes the other. ‘This is better than my stack,’ he says. He can see the mark on the sheet without leaning over it. Ula smiles and keeps her pencil ready in her hand. Outside, rain gathers in the empty tray, and the curb shines."
        "Ula and Ren stand beside the crate; the sheet rests on top."
        :after #("crate-sheet")
        :pattern "settle beside the crate with ?thing")

      (Beat "remember-slip" "recall-slip" ren.id
        "Ren rubs his wet boot against the paving. ‘I thought I had room to set one edge down before the other,’ he says. ‘Then the crate tipped, and I had to catch it instead.’ He is quiet for a moment. ‘I'm glad Ula stopped me before the paper was underneath.’ He is talking about the earlier test, not another attempt."
        "Ren described what happened during the stack test."
        :after #("crate-slip")
        :pattern "recall the slip with ?thing")

      (Beat "fold-story" "ask-fold" ula.id
        "Ula tells you why the folded edge matters. The sheet has a list she wants to read, and the fold divides the part she has read from the rest. ‘I was going to open it when I had a dry place,’ she says. ‘Then the rain came.’ She remembers you lifting the light paper by that edge after Ren's test."
        "Ula explained the fold and recalled lifting the sheet."
        :after #("rescue-sheet")
        :pattern "ask ?thing about the fold")

      (Beat "pencil-story" "ask-pencil-mark" ula.id
        "‘That pencil lives on my desk at home,’ Ula says. ‘I brought it because I thought I might need to write.’ She says the small mark beside the fold will help her find her place without opening the whole sheet at once. She saw you hand the pencil back after making it. She gives a quick smile at the thought of the rain."
        "Ula explained why she brought her pencil and wanted the mark."
        :after #("mark-sheet")
        :pattern "ask ?thing about the small mark")

      (Beat "raise-flap" "tie-flap" ula.id
        "A loose flap at the awning edge taps Ula's shoulder. You lift it while she ties it up at the raised edge. More light reaches the ledge, and the flap no longer brushes anyone standing beneath it. Ula gives the tie a gentle tug. ‘That will stay for our wait,’ she says. A line of drops falls outside the shelter."
        "You and Ula tied the awning flap up."
        :after #("rescue-sheet")
        :reveal #(#(flap raised))
        :pattern "tie the flap with ?thing")
      )
    :rooms [street.id home.id notice.id]
    :closed [home.id]
    :cast {ula.id street.id ren.id street.id}
    :props {pencil.id ula.id
            awning street.id floor street.id ledge street.id curb street.id
            gravel street.id raised street.id flap awning
            crate floor tray floor sheet tray}
    :local {
      awning (Entity "feature" "the small awning" #("awning")
               "A small awning gives a narrow patch of shelter beside the public street.")
      floor (Entity "feature" "the shelter floor" #("shelter floor")
              "Paving beneath the awning has room for two people when it is clear.")
      ledge (Entity "feature" "the dry ledge" #("ledge")
              "A flat ledge beneath the awning is wide enough for a tray.")
      curb (Entity "feature" "the wet curb" #("curb")
             "Rain reaches the curb just outside the awning.")
      gravel (Entity "feature" "the gravel patch" #("gravel")
               "A gravel patch lies outside the shelter.")
      raised (Entity "feature" "the raised edge" #("raised edge")
               "A tie at the raised edge can hold the awning flap.")
      flap (Entity "feature" "the awning flap" #("flap")
             "A loose flap hangs at the edge of the awning.")
      crate (Entity "feature" "the wooden crate" #("crate")
              "A wooden crate has a flat top and a narrow end.")
      tray (Entity "feature" "the flat tray" #("tray")
             "A flat tray is wide enough for the thin sheet.")
      sheet (Entity "feature" "the thin sheet" #("sheet" "paper")
              "A thin sheet has a folded edge and writing on it.")}
    :details {pencil.id "Ula's small wooden pencil has gray trim and a round edge."}
    :aliases {ula.id #("ula") ren.id #("ren") pencil.id #("pencil")}
    :fixtures [awning floor ledge curb gravel raised flap crate tray sheet]
    :open-holders {awning "on" floor "on" ledge "on" curb "on"
                   gravel "on" raised "on" crate "on" tray "on"}
    :answers {
      "where is the sheet" sheet-place
      "where is the crate" crate-place
      "where is ulas pencil" pencil-place
      "what happened to the stack" idea-state
      "what is the plan" plan-state
      "what happened to the mark" mark-state
      "where is the flap" flap-state
      "is there room under the awning" shelter-state}
    :village v))

(setv common #("suggest stacking to ren"
               "hear the objection from ula"
               "test the stack with ren"
               "lift the sheet with ula"
               "compare the space with ren"
               "request the pencil from ula"
               "mark the fold with ula"))

(setv tray-route #("choose the tray plan with ren"
                   "shift the crate outside with ren"
                   "raise the tray with ula"
                   "lay the sheet on the tray with ula"
                   "settle under the awning with ren")
      crate-route #("choose the crate plan with ren"
                    "stand the crate with ren"
                    "clear the tray with ula"
                    "lay the sheet on the crate with ula"
                    "settle beside the crate with ren"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "crate-end" (+ common crate-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("recall the slip with ren"
        "ask ula about the fold"
        "ask ula about the small mark"
        "tie the flap with ula")
      tray-route)})
