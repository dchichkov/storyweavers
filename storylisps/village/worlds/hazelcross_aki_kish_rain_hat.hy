"An almost public call and a folded piece of paper on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "aki-kish-rain-hat")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      crate "hat-call-crate"
      tray "hat-call-tray"
      patch "hat-call-patch"
      paper "hat-call-paper")

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.one "owner") aki.id)))
(assert (and (hat.allowed? "lend" aki.id)
             (hat.allowed? "shift" aki.id)))
(assert (and (= (get home.fields "access") "family")
             (= (hat.one "kept-at") home.id)))
(assert (and (= (get aki.fields "pronouns") "they")
             (= (get hana.fields "pronouns") "she")
             (= (get pio.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("aki-kish-rain-hat" "aki-kish" "hana-kish" "pio-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(defn hat-place [w]
  (at-item w hat.id))

(defn paper-place [w]
  (setv place (.get w.positions paper))
  (cond
    (is place None) "You haven't seen the folded paper yet."
    (and (= place tray) (= (.get w.positions hat.id) tray))
      "The folded paper is on the tray, covered by Aki's rain hat."
    True (at-item w paper)))

(defn private-detail [w]
  (if (in "trust" w.story)
    "Aki told you quietly that the folded paper is a picture for Pio. They want him to see it later, not hear about it in the street."
    "Aki hasn't yet told you what they want to keep from Pio."))

(defn prediction [w]
  (cond
    (in "tip" w.story)
      "You predicted that the paper would stay in the hat. Hana tipped the hat and the paper slipped out."
    (in "predict" w.story)
      "You predicted that the paper would stay in the hat when Hana tipped it. She hasn't tried yet."
    True "You haven't made a prediction about the paper."))

(defn pio-news [w]
  (cond
    (or (in "carry-end" w.story) (in "tell-pio" w.story))
      "Pio has been asked to wait. No one has told him what is on the folded paper."
    True
      "Pio hasn't been asked to wait yet. No one has told him what is on the folded paper."))

(defn hana-move [w]
  (cond
    (in "cover" w.story)
      "Hana put the hat over the folded paper on the tray."
    (in "slide" w.story)
      "Hana slid the folded paper onto the tray. The hat is still on the crate."
    (in "tip" w.story)
      "Hana tipped the hat; the folded paper slipped onto the paving."
    (in "set-cap" w.story)
      "Hana set the hat on the crate. The folded paper is inside it."
    (in "loan" w.story)
      "Aki lent Hana the hat. Hana is holding it."
    True "Hana hasn't handled the hat during this stop."))

(setv story-type
  (connected-story
    "Aki's Hat and the Almost Shout"
    street.id
    "‘Pio! Aki has—’ Hana stops as Aki catches her sleeve. Pio is farther along Long Paddock, looking back. Aki has brought their rain hat outside and holds it close. Beside you are a low crate and an empty tray. Aki speaks so softly that you have to lean near: ‘Please don't let her shout it.’"
    "Help Aki keep a surprise quiet and decide what to do with the folded paper."
    {"carry-end" #("paper-in-hand" "Pio waits while Aki keeps the folded picture and their hat with them.")
     "cover-end" #("paper-under-hat" "Pio waits while the folded picture stays under Aki's hat on the tray.")}
    #(
      (Beat "listen" "catch-words" aki.id
        "Aki lets go of Hana's sleeve. ‘I know you were helping,’ they say, ‘but Pio can hear from there.’ Hana's mouth is still open from the start of her call. Pio raises a hand, asking without words if he should come over. Aki gives a small shake of the head and turns to you. ‘Could you stay a moment?’"
        "Aki stopped the call and asked the visitor to stay."
        :pattern "listen close to ?thing")

      (Beat "trust" "hear-secret" aki.id
        "You lean close. Aki whispers that they have made a picture for Pio and folded it into their rain hat. They want to give it to him later, when the picture is ready. ‘Hana knows I have something in the hat, but not what it is. Please don't call it out.’ Their quick smile comes back as you nod."
        "Aki privately told the visitor about the picture."
        :after #("listen") :pattern "hear the quiet plan from ?thing")

      (Beat "loan" "lend-cap" aki.id
        "Aki asks Hana to hold the hat while they clear a place for it. ‘You may take it for a moment,’ they say. ‘There's folded paper inside. Please don't open it.’ Hana takes the light nylon cap in both hands, with the paper still inside. ‘I can do that,’ she says. ‘I can even do it without shouting.’"
        "Aki lent Hana the hat with the folded paper inside."
        :after #("trust") :reveal #(#(hat.id hana.id) #(paper hat.id))
        :pattern "ask ?thing to lend the hat")

      (Beat "set-cap" "rest-cap" hana.id
        "At your suggestion, Hana rests the hat open side up on the low crate. The folded paper shows inside the plain tan cap, but no picture can be seen. The crate gives Hana room to free her hands. A breeze lifts one corner of the paper, and she catches the corner with a finger before it rises any farther."
        "Hana set the hat on the crate with the paper inside."
        :after #("loan") :reveal #(#(hat.id crate))
        :pattern "ask ?thing to rest the hat")

      (Beat "predict" "guess-paper" hana.id
        "Hana points to the folded edge. ‘I think it's caught under the hat's edge. If I tip the hat a little, will it stay?’ You predict that the fold will stay inside. Aki watches from your side of the crate. Hana holds the cap lightly and waits; she has not tipped it yet. The paper is still where you saw it."
        "The visitor predicted that the paper would stay in the hat."
        :after #("set-cap") :pattern "predict the fold with ?thing")

      (Beat "tip" "test-fold" hana.id
        "Hana tips the hat. The paper slips free at once and lands on the paving beside the crate. ‘Oh. It wasn't caught at all,’ she says. She sets the hat back on the crate, open side up. Aki catches their breath, then sees that the paper is still folded. Pio is looking at the street, not at its contents."
        "Hana tipped the hat and the folded paper fell onto the paving."
        :after #("predict") :reveal #(#(paper patch) #(hat.id crate))
        :pattern "test the fold with ?thing")

      (Beat "compare" "weigh-plans" aki.id
        "Aki crouches beside the paper without picking it up. ‘I could hold it and the hat myself,’ they say. ‘Or Hana could slide it onto that tray and cover it with my hat. I could come back for it before I give Pio the picture.’ Hana likes the tray: ‘No more tipping.’ Aki looks to you to choose which to try."
        "Aki offered a hand plan and a covered tray plan."
        :after #("tip") :pattern "weigh the two plans with ?thing")

      (Beat "choose-carry" "select-hands" aki.id
        "‘I'll keep both with me,’ Aki says after hearing your choice. ‘Hana, could you make the fold small enough for my hand first? Please don't open it.’ Hana kneels by the paving. She has not touched the paper yet, and the hat remains on the crate. Pio takes a slow step toward you, then waits for another sign."
        "Aki chose to carry the paper and hat; neither has moved yet."
        :after #("compare") :group "paper-plan"
        :pattern "choose the hand plan with ?thing")

      (Beat "fold" "fold-edge" hana.id
        "Hana presses the loose edge of the folded paper flat with two fingers. She folds only the blank edge inward, taking care not to open the sheet. ‘There. It's small enough for a hand, and I still haven't seen it.’ She leaves it on the paving for Aki to pick up. The breeze moves her hair but not the paper."
        "Hana folded the loose edge without opening the paper."
        :after #("choose-carry") :pattern "ask ?thing to fold the edge")

      (Beat "recover-paper" "recover-fold" aki.id
        "You point out the edge Hana has folded. Aki lifts the paper from the paving and holds it against their coat. The fold stays shut. ‘That feels better,’ they say, looking toward Pio and then back at you. The hat is still on the crate, and Hana keeps her hands away from the paper while Aki finds a comfortable grip."
        "Aki picked up and now holds the folded paper."
        :after #("fold") :reveal #(#(paper aki.id))
        :pattern "help ?thing recover the fold")

      (Beat "recover-hat" "recover-cap" aki.id
        "Aki takes their hat from the crate with their free hand. They do not put the paper back inside; they hold it against their coat, with the hat beside it. ‘I can carry both like this,’ they say. Hana tests the empty crate with a tap and grins. ‘And that is enough testing for me.’ Aki smiles at her."
        "Aki picked up and now holds their hat as well."
        :after #("recover-paper") :reveal #(#(hat.id aki.id))
        :pattern "help ?thing recover the hat")

      (Beat "carry-end" "request-wait" pio.id
        "You walk a few steps toward Pio and ask him to wait for Aki. ‘Of course,’ he says, keeping his voice low to match yours. He looks toward Aki, who is holding the hat and the folded paper close. ‘I'll be here.’ Hana gives him a wave that says no more than that. Aki has time to finish their surprise."
        "Pio agreed to wait while Aki keeps the paper and hat."
        :after #("recover-hat") :pattern "ask ?thing to wait for aki")

      (Beat "choose-cover" "select-tray" hana.id
        "Hana nods at your choice. ‘The tray, then. I'll slide the fold across, and Aki's hat can cover it.’ Aki agrees, but asks her not to open the paper. Hana points to the clear tray beside the crate. For now the paper remains on the paving and the hat remains on the crate; choosing the tray has moved neither."
        "Aki and Hana chose the covered tray; nothing has moved yet."
        :after #("compare") :group "paper-plan"
        :pattern "choose the tray plan with ?thing")

      (Beat "slide" "slide-fold" hana.id
        "Hana puts the tray close to the paving. With one finger against the folded edge, she slides the paper onto the middle of the tray. It stays shut. ‘I thought it was caught before,’ she says. ‘This time I can see the whole edge.’ The hat is still on the crate, and the paper is not covered yet."
        "Hana slid the folded paper from the paving onto the tray."
        :after #("choose-cover") :reveal #(#(paper tray))
        :pattern "ask ?thing to slide the fold")

      (Beat "cover" "cover-fold" hana.id
        "Aki says Hana may shift the hat again. Hana lifts it from the crate, turns it over, and sets it across the folded paper on the tray. The plain tan top is all you can see of the hat and paper together. ‘No tipping this time,’ she says. Aki presses the edge down lightly, then takes their hand away."
        "Hana covered the folded paper on the tray with Aki's hat."
        :after #("slide") :reveal #(#(hat.id tray))
        :pattern "ask ?thing to cover the fold")

      (Beat "tell-pio" "quiet-request" pio.id
        "You go close enough to Pio to speak without calling across the paving. ‘Would you wait for Aki?’ He glances toward the tray, then back at you. ‘Of course. Do they need me now?’ You say not yet. He nods and stays where he is. The hat remains on the tray, with the folded paper beneath it."
        "The visitor quietly asked Pio to wait."
        :after #("cover") :pattern "give ?thing the quiet request")

      (Beat "cover-end" "settle-surprise" aki.id
        "Aki checks that they can lift the hat later without catching the paper's edge. They leave both where they are for now. Pio is waiting, and Hana has found a place beside the tray. ‘I'll finish the picture before I give it to him,’ Aki says softly. Hana closes her lips with a finger and makes Aki laugh."
        "The covered picture stays on the tray while Pio waits."
        :after #("tell-pio") :pattern "settle the surprise with ?thing")

      (Beat "about-hat" "learn-cap" aki.id
        "Aki describes the hat in a low voice: tan nylon, a gray edge, and no name on the outside. ‘It was on the hook at home before I brought it out. It's mine, and I asked Hana to help with it today.’ They touch the brim in the air as they speak, showing its round shape without claiming to be holding it now."
        "Aki described their hat and how it came outside."
        :after #("trust") :pattern "ask ?thing about the rain hat")

      (Beat "about-fall" "recall-slip" hana.id
        "Hana points to the place where the paper landed. ‘I saw an edge under the brim and thought it was caught. I didn't check the other side.’ She rubs a finger against her thumb. ‘That was a very small tip for a slip that quick.’ She says what she saw then, not where the paper might be now."
        "Hana explained her mistaken guess about the fold."
        :after #("tip") :pattern "ask ?thing about the slip")

      (Beat "about-wait" "hear-pio" pio.id
        "Pio lowers his hand and speaks when you come near. ‘I don't mind waiting. I only need to know whether Aki wants me to come over.’ He looks down the street, giving the others a little time. ‘Hana started to say something, but she stopped before I could make it out. I hope I didn't miss a call for help.’"
        "Pio explained what he heard and what he needs to know."
        :after #("listen") :pattern "ask ?thing what he heard")

      (Beat "about-plans" "compare-cover" aki.id
        "Aki points first to their coat, then to the tray. ‘In my hand I can take the picture with me. Under the hat I can leave it here while I get ready, but I'll have to come back for it.’ They look at Hana. ‘Either way, please let Pio know he can wait. He doesn't need to hear about the picture yet.’"
        "Aki explained the difference between the two plans."
        :after #("compare") :pattern "ask ?thing about the two plans")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {aki.id street.id hana.id street.id pio.id street.id}
    :props {hat.id aki.id paper None crate street.id tray street.id patch street.id}
    :local {paper (Entity "feature" "the folded paper" #("paper" "fold")
                    "A piece of paper folded with the picture inside.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low crate beside the public path.")
            tray (Entity "feature" "the empty tray" #("tray")
                    "A flat tray beside the crate.")
            patch (Entity "feature" "the paving patch" #("patch")
                    "A clear patch of paving beside the crate.")}
    :details {street.id "Long Paddock has a paved path and a low curb. The crate and tray are beside the path."
              home.id "The family home stands beside Long Paddock."
              aki.id "Aki speaks softly and watches the people nearby."
              hana.id "Hana has a quick voice and quick hands."
              pio.id "Pio is a little farther along the pavement."
              hat.id "A small, plain tan nylon rain hat with gray trim."}
    :aliases {aki.id #("aki") hana.id #("hana") pio.id #("pio")
              hat.id #("hat" "rain hat" "cap")}
    :fixtures [hat.id paper crate tray patch]
    :open-holders {hat.id "in" crate "on" tray "on" patch "on"}
    :holder-covers {tray hat.id}
    :answers {"where is the hat" hat-place
              "where is the paper" paper-place
              "what is aki keeping private" private-detail
              "what did i predict" prediction
              "what does pio know" pio-news
              "what has hana done" hana-move}
    :village v))

(setv common
  #("listen close to aki"
    "where is the hat"
    "where is the paper"
    "hear the quiet plan from aki"
    "ask aki to lend the hat"
    "where is the hat"
    "where is the paper"
    "ask hana to rest the hat"
    "where is the hat"
    "where is the paper"
    "predict the fold with hana"
    "what did i predict"
    "test the fold with hana"
    "where is the hat"
    "where is the paper"
    "what did i predict"
    "weigh the two plans with aki"))

(setv carry-route
  #("choose the hand plan with aki"
    "where is the paper"
    "ask hana to fold the edge"
    "help aki recover the fold"
    "where is the paper"
    "where is the hat"
    "help aki recover the hat"
    "where is the hat"
    "what does pio know"
    "ask pio to wait for aki"))

(setv cover-route
  #("choose the tray plan with hana"
    "where is the paper"
    "ask hana to slide the fold"
    "where is the paper"
    "where is the hat"
    "ask hana to cover the fold"
    "where is the hat"
    "where is the paper"
    "give pio the quiet request"
    "what does pio know"
    "settle the surprise with aki"))

(setv walkthroughs
  {"carry-end" (+ common carry-route)
   "cover-end" (+ common cover-route)})

(setv optional-common
  (+ common
     #("ask aki about the rain hat"
       "ask hana about the slip"
       "ask pio what he heard"
       "ask aki about the two plans"
       "what is aki keeping private"
       "what has hana done")))

(setv optional-walkthroughs
  {"carry-end" (+ optional-common carry-route)
   "cover-end" (+ optional-common cover-route)})
