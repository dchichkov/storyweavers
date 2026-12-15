"Jo's gloves and the flying label."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "jo-reed-gloves")
      jo (v.fact "jo-reed")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      tray "reed-label-tray"
      patch "reed-label-patch"
      label "reed-label-card"
      sheet "reed-label-sheet"
      slot "reed-label-slot"
      stems "reed-label-stems"
      ribbon "reed-label-ribbon"
      rest "reed-label-rest")

(assert (and (= (gloves.one "owner") jo.id)
             (gloves.allowed? "lend" jo.id)
             (gloves.allowed? "shift" jo.id)))
(assert (= (gloves.attribute "base") "wool"))
(assert (= (get jo.fields "pronouns") "they"))
(assert (= (get nell.fields "pronouns") "she"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("jo-reed-gloves" "jo-reed" "nell-reed"
                     "dovecote-21-dove-street" "dove-street"))

(defn glove-place [w] (at-item w gloves.id))
(defn label-place [w] (at-item w label))
(defn sheet-place [w] (at-item w sheet))
(defn stem-place [w] (at-item w stems))
(defn ribbon-place [w] (at-item w ribbon))

(defn loan-state [w]
  (cond
    (in "give-back" w.story)
      "Jo has their gloves back. Nell is working without them."
    (in "extend-loan" w.story)
      "Jo agreed that Nell can keep the gloves until they meet at the hall porch."
    (in "choose-extension" w.story)
      "Jo is willing to hear a new time, but hasn't agreed to one yet."
    (in "choose-return" w.story)
      "Jo and Nell have agreed to give the gloves back, but Nell hasn't handed them over yet."
    True
      "Jo lent Nell the gloves for this job and asked for them back now."))

(defn label-history [w]
  (cond
    (in "lift-label" w.story)
      "The label fell when Nell tried to hold it. You lifted it back onto the tray."
    (in "brace-tray" w.story)
      "The label fell when Nell tried to hold it. It hasn't been lifted back yet."
    True
      "The label is lifting at one corner; it hasn't fallen yet."))

(defn display-state [w]
  (cond
    (in "stand-label" w.story)
      "The label is on the folded sheet, standing in the slot."
    (in "tie-label" w.story)
      "The label and ribbon are around the stems."
    (in "fold-sheet" w.story)
      "The sheet is folded in the slot, but the label isn't on it yet."
    True
      "Neither display has been made yet."))

(setv story-type
 (connected-story
  "Jo's Gloves and the Flying Label"
  street.id
  "A paper label lifts off Nell's tray on Dove Street. She catches at it with a gray wool glove, but the other corner rises too. Jo arrives with their hands deep in their pockets. ‘Could I have my gloves back now? I need them for the walk.’ Jo lent them to Nell earlier, and Nell's flower display isn't ready yet. The tray rocks between them."
  "Help Jo and Nell settle the loan and make a display that will stay together."
  {"return-end" #("folded-display"
                   "Jo keeps the gloves. The label stands on the folded paper beside Nell's stems.")
   "loan-end" #("tied-display"
                 "Nell keeps the gloves for the agreed time. The label is tied around the stems on the low rest.")}
  #((Beat "brace-tray" "brace-tray" nell.id
     "You steady the tray before it tips. Nell presses the lifting corner with a gloved finger, thinking the paper will stay beneath it. Instead, the other end flips up and the label sails onto the paving. ‘Oh! I held the wrong end,’ she says. Jo bends to see where it landed. The stems and the larger sheet are still on the tray."
     "Nell's attempt sent the label onto the paving."
     :reveal #(#(label patch))
     :pattern "steady the tray with ?thing")

    (Beat "lift-label" "lift-label" nell.id
     "You lift the label by its dry edge and set it back on the tray. It has a small crease, but the writing is still clear. Nell gives a quiet laugh. ‘I thought a firm finger would do it. I didn't see the air getting under the other side.’ Jo keeps a hand beside the tray while you settle the paper."
     "You recovered the label and put it on the tray."
     :after #("brace-tray")
     :reveal #(#(label tray))
     :pattern "recover the label with ?thing")

    (Beat "read-label" "read-label" jo.id
     "You and Jo read the label together: ‘Flowers for the hall. Welcome.’ There is a blank strip below the words. ‘I left room to tie it on,’ Nell says, ‘but I also brought a sheet in case I wanted the words to stand up.’ Jo reads it a second time, then taps the blank strip rather than the writing."
     "Jo noticed the blank strip below the welcome."
     :after #("lift-label")
     :pattern "read the welcome with ?thing")

    (Beat "hear-deadline" "hear-deadline" jo.id
     "Jo pulls their hands from their pockets for a moment. ‘My fingers are cold already. I lent Nell the gloves while she got this ready, and I thought she'd be done by now.’ They look at the tray, then at Nell. ‘I do want the flowers to look good. I just don't want to stand here not knowing when I can have them.’"
     "Jo explained why the return time matters."
     :after #("read-label")
     :pattern "hear the return time from ?thing")

    (Beat "hear-task" "hear-task" nell.id
     "Nell points to the stems and the loose sheet. ‘I want people coming to the hall to see the welcome, not just a bunch of stems. My hands were cold, so Jo lent me the gloves while I worked.’ She turns one wool hand over. ‘I can hold things, but these aren't very good for picking at a little strip of paper.’"
     "Nell wants the welcome visible with the flowers."
     :after #("hear-deadline")
     :pattern "hear the flower plan from ?thing")

    (Beat "test-paper" "test-paper" nell.id
     "You hold the sheet by its edges while Nell tests a fold. It makes a broad little wall, but it opens again when she lets go. Jo points to the narrow slot at the edge of the tray. ‘That might hold the fold closed.’ Nell smiles. ‘Or we could use the blank strip and tie the label to the stems instead.’"
     "The fold needs the tray slot to stay upright."
     :after #("hear-task")
     :pattern "test the paper fold with ?thing")

    (Beat "make-plans" "make-plans" jo.id
     "Jo looks from the gloves to the tray. ‘You could give them back now, and we could make that paper wall together. Or you could ask me for a little more time, Nell.’ Nell nods. ‘If you agree, I can hold the stems while our visitor ties the label on.’ Neither plan has been chosen, and neither the gloves nor the label moves."
     "Jo offered an immediate return or a new loan time."
     :after #("test-paper")
     :pattern "weigh the two plans with ?thing")

    (Beat "choose-return" "choose-return" jo.id
     "You suggest giving Jo the gloves now and using the folded sheet for the welcome. Jo's shoulders come down. ‘Yes, please. I can help hold the paper while you set it in the slot.’ Nell agrees and starts to pull one glove loose. She has not handed either glove over yet, and the label remains on the tray."
     "Jo and Nell chose an immediate return and a paper display."
     :after #("make-plans") :group "loan-choice"
     :pattern "choose the paper plan with ?thing")

    (Beat "give-back" "give-back" nell.id
     "Nell pulls off both gloves and hands the pair to Jo. Jo slips their hands inside, presses their fingers together and smiles. ‘That's better.’ Nell rubs her bare hands once, then holds them out to help with the sheet. The gloves are with Jo now; the label is still loose on the tray, waiting for its paper wall."
     "Nell returned the actual pair of gloves to Jo."
     :after #("choose-return")
     :reveal #(#(gloves.id jo.id))
     :pattern "return the gloves through ?thing")

    (Beat "fold-sheet" "fold-sheet" nell.id
     "You fold the sheet along the line you tested. Nell holds one side while you press the bottom into the narrow slot on the tray. When you let go, the two sides stay up. ‘A little paper tent,’ Jo says. Nell gives the tray a gentle tap; the fold moves but stays in the slot. The label remains beside it."
     "You folded the sheet and set it in the tray slot."
     :after #("give-back")
     :reveal #(#(sheet slot))
     :pattern "fold the sheet with ?thing")

    (Beat "stand-label" "stand-label" jo.id
     "Jo holds the folded sheet still with both gloved hands. You set the label against its front and tuck the blank strip over the top edge. Nell leans down until her eyes are level with the tray. ‘There. I can read it without turning the flowers around.’ Jo lets go carefully. The welcome stays on the sheet."
     "You placed the label on the folded sheet."
     :after #("fold-sheet")
     :reveal #(#(label sheet))
     :pattern "stand the welcome with ?thing")

    (Beat "return-end" "return-end" nell.id
     "Nell turns the tray a little so the welcome faces along the path. The stems lie beside the paper, not tied to it. Jo holds out one warm hand to keep the fold from opening while Nell finds a good grip on the tray. ‘You were right about the slot,’ she tells Jo. ‘I was looking only at my finger.’"
     "The folded display is ready and Jo has the gloves."
     :after #("stand-label")
     :pattern "finish the paper display with ?thing")

    (Beat "choose-extension" "choose-extension" nell.id
     "You suggest asking Jo for a little more time with the gloves, so Nell can hold the stems while you tie the label. Nell turns to Jo. ‘Would that work for you?’ Jo doesn't answer at once. They look toward the hall, then back at their cold hands. No new return time has been agreed, and Nell still has the gloves."
     "Nell will ask Jo to extend the loan."
     :after #("make-plans") :group "loan-choice"
     :pattern "suggest more time to ?thing")

    (Beat "extend-loan" "extend-loan" jo.id
     "Jo thinks for a moment. ‘All right. Keep them until we meet at the hall porch, then please give them back to me there. I'll walk with my hands in my pockets.’ Nell agrees to that time. She keeps the gloves on and closes her hands around the stems. Jo watches while you find the end of the ribbon."
     "Jo let the loan continue until they meet at the hall porch."
     :after #("choose-extension")
     :pattern "settle the new time with ?thing")

    (Beat "tie-label" "tie-label" nell.id
     "Nell holds the stems still in her wool gloves while you pass the ribbon through the blank strip of the label. You bring the ends around the stems and tie them together. The words face outward. ‘I couldn't have picked up that end in these,’ Nell says. Jo bends to read the welcome and gives the ribbon a small, pleased tap."
     "You tied the label and ribbon around the stems."
     :after #("extend-loan")
     :reveal #(#(label stems) #(ribbon stems))
     :pattern "tie the welcome with ?thing")

    (Beat "rest-stems" "rest-stems" nell.id
     "You lift the tied bunch while Nell clears the low rest beside the tray. Together you set the stems there, with the label facing the path. The sheet stays flat on the tray. Jo looks from the rest to the hall and says, ‘I can see the words from here.’ Nell lets go; the ribbon and label stay with the stems."
     "You moved the tied stems to the low rest."
     :after #("tie-label")
     :reveal #(#(stems rest))
     :pattern "settle the stems with ?thing")

    (Beat "loan-end" "loan-end" jo.id
     "Jo tucks their hands back into their pockets. ‘I'll see you at the porch, Nell.’ She lifts one gloved hand in answer and looks down at the stems on the rest. The tied welcome faces the path; the unused sheet lies flat on the tray. Jo starts toward the hall, and Nell makes ready to follow with the flowers."
     "The tied display is ready and the new return time stands."
     :after #("rest-stems")
     :pattern "finish the tied display with ?thing")

    (Beat "ask-lending" "ask-lending" jo.id
     "‘I said Nell could use them while she got the flowers ready,’ Jo says. ‘I didn't think about how long that might take.’ They give a quick smile. ‘Next time I might ask what she has left to do before I say when I need them.’ Jo looks at the tray and lets Nell answer for her own work."
     "Jo described the earlier loan."
     :after #("make-plans")
     :pattern "ask ?thing about the first loan")

    (Beat "ask-writing" "ask-writing" nell.id
     "Nell says she wrote the welcome before Jo arrived with the gloves. ‘The letters are big because I want someone walking past to see them. The blank strip isn't a missing word; I left it there so a ribbon could go through.’ She points to the space below the writing, without moving the label or the flowers."
     "Nell explained the writing and the blank strip."
     :after #("make-plans")
     :pattern "ask ?thing about the writing")

    (Beat "ask-fall" "ask-fall" jo.id
     "‘I saw the far corner lift first,’ Jo says. ‘Nell was looking at the corner under her finger. Then the whole label went down onto the paving.’ They show the direction with one hand. ‘You got hold of the dry edge when you brought it back. I didn't notice the crease until it was on the tray again.’"
     "Jo described the fall and getting back up that they saw earlier."
     :after #("lift-label")
     :pattern "ask ?thing about the fall")

    (Beat "ask-fold" "ask-fold" nell.id
     "Nell makes a small angle with her hands. ‘When we tested the sheet, the fold stood only while we held it. Jo noticed the slot at the edge of the tray. That gave me an idea for a standing welcome.’ She glances toward Jo. ‘I had been thinking about tying the label, not about making a wall behind it.’"
     "Nell described what the paper test showed."
     :after #("test-paper")
     :pattern "ask ?thing about the fold"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {jo.id street.id nell.id street.id}
  :props {gloves.id nell.id
          tray street.id patch street.id
          label tray sheet tray slot tray
          stems tray ribbon tray rest street.id}
  :local {tray (Entity "feature" "the flower tray" #("tray")
                 "A small tray with a narrow slot at one edge.")
          patch (Entity "feature" "the paving patch" #("patch")
                  "A dry patch of paving beside the tray.")
          label (Entity "feature" "the welcome label" #("label")
                  "A paper label with large writing and a blank strip.")
          sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                  "A larger sheet of plain paper.")
          slot (Entity "feature" "the tray slot" #("slot")
                 "A narrow slot at the edge of the flower tray.")
          stems (Entity "feature" "the flower stems" #("stems" "flowers")
                  "A small bunch of flower stems.")
          ribbon (Entity "feature" "the short ribbon" #("ribbon")
                   "A short ribbon with two loose ends.")
          rest (Entity "feature" "the low rest" #("rest")
                 "A low rest beside the flower tray.")}
  :fixtures [gloves.id tray patch label sheet slot stems ribbon rest]
  :open-holders {tray "on" patch "on" slot "in" sheet "on"
                 stems "on" rest "on"}
  :aliases {jo.id #("jo") nell.id #("nell") gloves.id #("gloves")}
  :answers {"where are jos gloves" glove-place
            "where is the welcome label" label-place
            "where is the paper sheet" sheet-place
            "where are the flower stems" stem-place
            "where is the ribbon" ribbon-place
            "what is the loan agreement" loan-state
            "what happened to the label" label-history
            "how is the welcome displayed" display-state}
  :village v))

(setv common
  #("steady the tray with nell"
    "recover the label with nell"
    "read the welcome with jo"
    "hear the return time from jo"
    "hear the flower plan from nell"
    "test the paper fold with nell"
    "weigh the two plans with jo"))

(setv walkthroughs
  {"return-end"
   (+ common #("choose the paper plan with jo"
               "return the gloves through nell"
               "fold the sheet with nell"
               "stand the welcome with jo"
               "finish the paper display with nell"))
   "loan-end"
   (+ common #("suggest more time to nell"
               "settle the new time with jo"
               "tie the welcome with nell"
               "settle the stems with nell"
               "finish the tied display with jo"))})

(setv optional-walkthroughs
  {"return-end"
   (+ common #("ask jo about the first loan"
               "ask nell about the writing"
               "ask jo about the fall"
               "ask nell about the fold"
               "choose the paper plan with jo"
               "return the gloves through nell"
               "fold the sheet with nell"
               "stand the welcome with jo"
               "finish the paper display with nell"))
   "loan-end"
   (+ common #("ask jo about the first loan"
               "ask nell about the writing"
               "ask jo about the fall"
               "ask nell about the fold"
               "suggest more time to nell"
               "settle the new time with jo"
               "tie the welcome with nell"
               "settle the stems with nell"
               "finish the tied display with jo"))})
