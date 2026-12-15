"Ravi's hat and Button's next try on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ravi-kaur-rain-hat")
      ravi (v.fact "ravi-kaur")
      mira (v.fact "mira-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      button "ravi-hat-button"
      sheet "ravi-hat-sheet"
      cloth "ravi-hat-cloth"
      mat "ravi-hat-mat"
      crate "ravi-hat-crate"
      head "ravi-hat-head")

(assert (and (= (hat.one "owner") ravi.id)
             (in "coppermead-button" (ravi.targets "pets"))))
(assert (hat.allowed? "shift" ravi.id))
(assert (= (hat.attribute "base") "nylon"))
(assert (= #((get ravi.fields "pronouns") (get mira.fields "pronouns")) #("he" "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ravi-kaur-rain-hat" "ravi-kaur" "mira-kaur"
                     "coppermead-21-copper-way" "copper-way"))

(defn hat-place [w]
  (if (= (.get w.positions hat.id) head)
    "Ravi is wearing his rain hat."
    (at-item w hat.id)))

(defn sheet-place [w] (at-item w sheet))
(defn button-place [w] (at-item w button))

(defn prediction [w]
  (cond
    (.get w.story "first-result")
      "You predicted that Button would follow the sheet. On the first try, Button went to the hat instead and pushed it off the cloth."
    (.get w.story "predict-sheet")
      "You predicted that Button would follow the sheet. The first try hasn't happened yet."
    True
      "You haven't made a prediction yet."))

(defn next-plan [w]
  (cond
    (.get w.story "wear-try")
      "For the next try Ravi wore his hat, and Button went to the sheet on the cloth."
    (.get w.story "crate-try")
      "For the next try Ravi put his hat on the crate, and Button pushed the sheet off the cloth."
    (.get w.story "wear-hat")
      "Ravi is wearing his hat for the next try; Button hasn't tried again yet."
    (.get w.story "crate-hat")
      "Ravi has put his hat on the crate for the next try; Button hasn't tried again yet."
    (.get w.story "choose-wear")
      "Ravi has agreed to wear the hat for the next try, but he hasn't put it on yet."
    (.get w.story "choose-crate")
      "Ravi has agreed to use the crate for the next try, but the hat isn't on it yet."
    (.get w.story "compare")
      "Ravi and Mira have two ideas for the next try. Neither has been chosen yet."
    (.get w.story "first-result")
      "The first try is over. Ravi and Mira haven't settled on the next one."
    True
      "The first try hasn't happened yet."))

(defn first-choice [w]
  (cond
    (.get w.story "first-result")
      "Button left the sheet alone on the first try and pushed the hat from the cloth onto the pavement."
    (.get w.story "offer-sheet")
      "The sheet is on the mat. Button hasn't made the first choice yet."
    True
      "Button hasn't made the first choice yet."))

(setv story-type
  (connected-story
    "Button and the Cream Cap"
    street.id
    "Button noses the cream cap in Ravi's hand just as Mira holds out a folded sheet. ‘Not that,’ she says with a laugh. Button turns a little but doesn't come to her. Ravi catches the cap against his coat. On the pavement are a cloth, a mat and a low crate. Mira wants to see whether Button will follow her sheet; Ravi wants his rain hat ready to wear."
    "Make a prediction, watch Button's choice, and help Ravi and Mira prepare a different next try."
    {"wear-end" #("hat-worn" "Ravi keeps the cap on while Mira has another look at her sheet.")
     "crate-end" #("hat-on-crate" "The cap remains on the crate while Mira retrieves her sheet.")}
    #(
      (Beat "notice" "notice-button" mira.id
        "Mira holds the folded sheet by one corner. It gives a soft crackle when she moves it. ‘Button came over when I had this before,’ she says. ‘I thought we could try it again out here.’ Ravi looks down at the cap against his coat. ‘I'd like to keep it ready,’ he says quietly. Button's nose is still near Ravi's hand."
        "Mira wants to see whether Button will follow the sheet."
        :pattern "notice the sheet with ?thing")

      (Beat "predict-sheet" "predict-sheet" mira.id
        "You tell Mira you think Button will follow her sheet. Her eyes open wider. ‘Even with the hat there? All right. Let's see.’ Ravi opens his hand enough for Button to see the cream cap, but keeps hold of it. Mira doesn't move the sheet yet. The little folded corner catches the light, and Button looks between her and Ravi."
        "You predicted that Button would follow the sheet."
        :after #("notice")
        :pattern "predict the sheet with ?thing")

      (Beat "set-hat" "set-hat" ravi.id
        "Ravi spreads the cap on the cloth, with its gray trim facing Mira. The nylon makes a faint sound against the cloth. ‘I'll leave it here for this one look,’ he says. He points to the clear pavement beside it. ‘I can pick it up again.’ His hand moves away, and the cap stays where he placed it."
        "Ravi placed his cap on the cloth."
        :after #("predict-sheet")
        :reveal #(#(hat.id cloth))
        :pattern "set the cap with ?thing")

      (Beat "offer-sheet" "offer-sheet" mira.id
        "Mira lets you take the edge of the sheet, and together you slide it onto the mat. You give the corner a little shake. ‘Button, over here!’ Mira says. The paper rustles, but Button doesn't come to the mat. Mira stops shaking it rather than moving closer. The sheet is on the mat, and the cap is still on the cloth."
        "The first offer of the sheet did not bring Button to the mat."
        :after #("set-hat")
        :reveal #(#(sheet mat))
        :pattern "offer the sheet with ?thing")

      (Beat "first-result" "watch-first-choice" mira.id
        "Button turns from the rustling sheet and goes straight to the cap. One push sends it off the cloth and onto the pavement. Mira takes a small, sharp breath. ‘I thought the paper would win!’ Ravi bends but waits a moment, watching Button. Your prediction didn't match this try: the sheet is still on the mat, and the cap has moved."
        "Button chose the cap and pushed it onto the pavement."
        :after #("offer-sheet")
        :reveal #(#(hat.id street.id) #(button street.id))
        :pattern "watch the first choice with ?thing")

      (Beat "nose-detail" "discuss-the-nudge" ravi.id
        "‘It was a push, not a bite,’ Ravi says. He shows you with one finger how the cap slipped across the edge of the cloth. ‘I saw the whole cap move. I didn't see anything go into Button's mouth.’ Mira tries the same movement with her finger in the air. ‘And the sheet didn't move at all then,’ she adds."
        "Ravi described the push he saw on the first try."
        :after #("first-result")
        :pattern "discuss the nudge with ?thing")

      (Beat "recover-hat" "recover-hat" ravi.id
        "Ravi waits until Button has turned toward Mira, then picks the cap up from the pavement himself. He checks the round edge with his thumb and gives the nylon a quick wipe with his sleeve. ‘Still ready,’ he says. Button watches his hand. Mira leaves the sheet where it is for now and asks what they should change."
        "Ravi recovered and wiped his cap."
        :after #("first-result")
        :reveal #(#(hat.id ravi.id))
        :pattern "recover the cap with ?thing")

      (Beat "compare" "compare-next-tries" mira.id
        "Mira points to the low crate. ‘The cap could go up there, and I could put the sheet on the cloth.’ Ravi considers it. ‘Or I could wear the cap. Then it would be with me, and you could still offer the sheet.’ Mira likes both ideas. She asks you to choose which one they should prepare; neither of them moves anything yet."
        "Mira and Ravi offered two ways to prepare another try."
        :after #("recover-hat")
        :pattern "compare the next tries with ?thing")

      (Beat "hat-detail" "ask-hat-detail" ravi.id
        "Ravi describes his cap as small, light and made of nylon. He runs a finger along the gray trim. ‘It's for wearing, not for Button to chase,’ he says, without a cross sound in his voice. He explains that it usually has a hook at home. Out here he can decide where to keep it while Mira sees what Button does with the sheet."
        "Ravi described his cap and its usual hook."
        :after #("recover-hat")
        :pattern "ask ?thing about the cap")

      (Beat "mira-memory" "ask-mira-memory" mira.id
        "‘Before this, Button came toward the sound of my sheet,’ Mira says. ‘That was why I thought it would happen again.’ She folds one hand over the other to show the corner she shook. ‘This time Button went to the cap instead. I didn't know that would happen.’ She smiles at Button, then looks back at you."
        "Mira separated her earlier experience from the first try here."
        :after #("first-result")
        :pattern "ask ?thing what she expected")

      (Beat "care-detail" "ask-cap-care" ravi.id
        "Ravi rubs his thumb and finger together. ‘The pavement felt a little gritty. A wipe was enough for what I could see,’ he says. ‘I'm glad I watched where it went.’ He doesn't say the cap can't get dirty again. Mira asks whether the gray edge is meant to fold up; Ravi shows her its round shape with his hands."
        "Ravi explained why he wiped the cap."
        :after #("recover-hat")
        :pattern "ask ?thing about the wipe")

      (Beat "choose-wear" "choose-wearing" ravi.id
        "You suggest that Ravi wear the cap for the next try. He nods. ‘That keeps it with me. Mira can use the cloth for her sheet.’ Mira turns toward the mat, ready to move the paper when he is ready. Ravi still has the cap in his hand; he hasn't put it on or moved the sheet just by agreeing."
        "Ravi agreed to wear the cap for the next try."
        :after #("compare") :group "next-place"
        :pattern "choose wearing with ?thing")

      (Beat "wear-hat" "wear-hat" ravi.id
        "Ravi lifts the cap onto his head and settles the round edge above his eyes. The gray trim sits straight after a small adjustment. ‘There,’ he says. ‘Now I have my hands free.’ Mira gives him a nod of approval. Button looks up at the movement, then down toward the sheet. Ravi leaves the cap on his head."
        "Ravi put on his cap."
        :after #("choose-wear")
        :reveal #(#(hat.id head))
        :pattern "settle the cap with ?thing")

      (Beat "wear-sheet" "prepare-worn-sheet" mira.id
        "At Mira's invitation you lift the sheet from the mat by its folded edge and lay it on the cloth where the cap was. The paper makes the same soft crackle. Mira crouches beside it without covering it with her hand. ‘I'll wait this time,’ she says. Ravi stands nearby in his cap, and Button can see the sheet."
        "You and Mira moved the sheet from the mat to the cloth."
        :after #("wear-hat")
        :reveal #(#(sheet cloth))
        :pattern "prepare the worn cap try with ?thing")

      (Beat "wear-try" "watch-worn-try" mira.id
        "Mira taps the pavement once beside the cloth. Button comes over and noses the folded corner of the sheet. This time the paper stays on the cloth. ‘There you are,’ Mira says softly. Ravi smiles under the cream cap. Button has gone to the sheet on this try; nobody can tell from that alone what Button will choose another time."
        "Button went to the sheet while Ravi wore the cap."
        :after #("wear-sheet")
        :reveal #(#(button cloth))
        :pattern "watch the worn cap try with ?thing")

      (Beat "wear-end" "finish-worn-try" ravi.id
        "Ravi tips the edge of his cap to Mira. ‘I can keep it here for our walk.’ Mira holds out her hand near the sheet, waiting to see whether Button will move before she takes it. The sheet is still on the cloth. ‘I was wrong the first time,’ she tells you, ‘but I liked finding out.’ Button stays by the paper."
        "Ravi wears the cap; the sheet remains on the cloth."
        :after #("wear-try")
        :pattern "finish the worn cap try with ?thing")

      (Beat "choose-crate" "choose-crate" ravi.id
        "You suggest the low crate for the cap. Ravi looks at its flat top and agrees. ‘I can put it there while Mira uses the cloth.’ Mira points to the cloth and asks to try the sheet there. Ravi still holds the cap, and the sheet is still on the mat. They have a plan, but they haven't moved either thing yet."
        "Ravi agreed to use the crate for the next try."
        :after #("compare") :group "next-place"
        :pattern "choose the crate with ?thing")

      (Beat "crate-hat" "place-cap-crate" ravi.id
        "Ravi carries the cap to the crate and lays it flat on top, with the gray trim toward the street. He presses the edge once to stop it curling over. ‘I can see it from here,’ he says. Mira checks that the cloth is clear. Button watches Ravi's hand, then turns toward the sound as Mira touches the sheet."
        "Ravi placed his cap on the crate."
        :after #("choose-crate")
        :reveal #(#(hat.id crate))
        :pattern "place the cap on the crate with ?thing")

      (Beat "crate-sheet" "prepare-crate-sheet" mira.id
        "Mira asks you to take the folded edge of the sheet. Together you carry it from the mat and place it on the cloth. She leaves one corner raised, so Button can nose it without her holding it. ‘The hat was here before,’ she says. ‘Let's see what happens with paper here instead.’ Ravi stands beside the crate, watching."
        "You and Mira moved the sheet from the mat to the cloth."
        :after #("crate-hat")
        :reveal #(#(sheet cloth))
        :pattern "prepare the crate try with ?thing")

      (Beat "crate-try" "watch-crate-try" mira.id
        "Mira taps beside the cloth. Button comes over, noses the raised corner and sends the sheet sliding onto the pavement. ‘That went farther than I meant!’ she says. Ravi reaches toward the crate, then stops; the cap hasn't moved from its top. Mira laughs and follows the sheet with her eyes. This time Button has moved the paper, not the cap."
        "Button pushed the sheet onto the pavement; the cap stayed on the crate."
        :after #("crate-sheet")
        :reveal #(#(sheet street.id) #(button street.id))
        :pattern "watch the crate try with ?thing")

      (Beat "crate-end" "finish-crate-try" mira.id
        "Mira goes to the sheet and folds its corner back without lifting the whole thing yet. ‘I made that corner easy to move,’ she says. Ravi rests a hand beside his cap on the crate. He can see the gray trim from where he stands. Button is near Mira and the paper; the cap remains where Ravi placed it."
        "The cap remains on the crate and the sheet remains on the pavement."
        :after #("crate-try")
        :pattern "finish the crate try with ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ravi.id street.id mira.id street.id}
    :props {hat.id ravi.id button street.id sheet mira.id
            cloth street.id mat street.id crate street.id head ravi.id}
    :local {
      button (Entity "feature" "Button" #("button")
        "Button is Ravi's pet, with a curious nose.")
      sheet (Entity "feature" "the folded sheet" #("sheet" "paper")
        "A sheet of paper with one corner folded.")
      cloth (Entity "feature" "the cloth" #("cloth")
        "A small cloth spread on the pavement.")
      mat (Entity "feature" "the mat" #("mat")
        "A flat mat beside the cloth.")
      crate (Entity "feature" "the low crate" #("crate")
        "A low crate with a flat top.")
      head (Entity "feature" "Ravi's head" #("head")
        "Ravi can wear his cap here.")}
    :fixtures [hat.id button sheet cloth mat crate head]
    :open-holders {cloth "on" mat "on" crate "on"}
    :aliases {ravi.id #("ravi") mira.id #("mira") hat.id #("cap" "rain hat")}
    :answers {"where is ravis rain hat" hat-place
              "where is the sheet" sheet-place
              "where is button" button-place
              "what did i predict" prediction
              "what did button choose" first-choice
              "what is the next plan" next-plan}
    :village v))

(setv common
  #("notice the sheet with mira"
    "where is ravis rain hat"
    "where is the sheet"
    "predict the sheet with mira"
    "what did i predict"
    "set the cap with ravi"
    "where is ravis rain hat"
    "offer the sheet with mira"
    "where is the sheet"
    "watch the first choice with mira"
    "where is ravis rain hat"
    "what did i predict"
    "what did button choose"
    "recover the cap with ravi"
    "where is ravis rain hat"
    "compare the next tries with mira"))

(setv wear-route
  #("choose wearing with ravi"
    "what is the next plan"
    "where is ravis rain hat"
    "settle the cap with ravi"
    "where is ravis rain hat"
    "where is the sheet"
    "prepare the worn cap try with mira"
    "where is the sheet"
    "where is button"
    "watch the worn cap try with mira"
    "where is button"
    "what is the next plan"
    "finish the worn cap try with ravi"))

(setv crate-route
  #("choose the crate with ravi"
    "what is the next plan"
    "where is ravis rain hat"
    "place the cap on the crate with ravi"
    "where is ravis rain hat"
    "where is the sheet"
    "prepare the crate try with mira"
    "where is the sheet"
    "where is button"
    "watch the crate try with mira"
    "where is the sheet"
    "where is button"
    "what is the next plan"
    "finish the crate try with mira"))

(setv walkthroughs
  {"wear-end" (+ common wear-route)
   "crate-end" (+ common crate-route)})

(setv optional-walkthroughs
  {"wear-end" (+ common
    #("discuss the nudge with ravi"
      "ask mira what she expected"
      "ask ravi about the cap"
      "ask ravi about the wipe")
    wear-route)
   "crate-end" (+ common
    #("ask ravi about the cap"
      "ask mira what she expected"
      "discuss the nudge with ravi"
      "ask ravi about the wipe")
    crate-route)})
