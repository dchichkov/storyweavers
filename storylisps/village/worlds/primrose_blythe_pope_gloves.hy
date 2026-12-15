"An interrupted call on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "blythe-pope-gloves")
      blythe (v.fact "blythe-pope")
      abel (v.fact "abel-nunn")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-31-low-meadow")
      street (v.fact "low-meadow")
      card "pope-call-card"
      crate "pope-call-crate")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") blythe.id)))
(assert (and (gloves.allowed? "lend" blythe.id)
             (gloves.allowed? "shift" blythe.id)))
(assert (and (= (get blythe.fields "pronouns") "she")
             (= (get sacha.fields "pronouns") "they")
             (= (get abel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (gloves.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in abel.id (blythe.targets "neighbor"))
             (in sacha.id (blythe.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("blythe-pope-gloves" "blythe-pope" "abel-nunn"
                     "sacha-noel" "primrose-31-low-meadow" "low-meadow"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn notice-place [w]
  (at-item w card))

(defn call-state [w]
  (if (in "catch-call" w.story)
    "Abel called out 'Sacha's hands' before you stopped him. He did not call out that they were cold."
    "Abel has the notice and is about to call out. He has not yet said the private detail aloud."))

(defn sacha-wish [w]
  (cond
    (in "give-sacha" w.story)
    "Sacha wanted the offer kept quiet. They accepted the gloves and have them now."
    (in "return-blythe" w.story)
    "Sacha agreed to wait. Blythe has the gloves, and Sacha can ask her later."
    (in "give-abel" w.story)
    "Sacha agreed to wait. Abel has the gloves to return to Blythe."
    (in "choose-wait" w.story)
    "Sacha agreed to wait while the gloves go back to Blythe. They have not moved back yet."
    (in "choose-now" w.story)
    "Sacha agreed to take the gloves now. The choice has not moved them yet."
    (in "hear-sacha" w.story)
    "Sacha's hands are cold. They would welcome the gloves now or wait and ask Blythe later, but do not want the reason called out."
    True
    "Sacha has not yet told you what they want."))

(defn glove-plan [w]
  (cond
    (in "give-sacha" w.story)
    "The gloves have passed to Sacha for a short loan."
    (in "return-blythe" w.story)
    "Abel returned the gloves to Blythe; she will hold them until Sacha asks."
    (in "give-abel" w.story)
    "Abel has the gloves and intends to return them to Blythe."
    (in "choose-wait" w.story)
    "You chose to have Abel return the gloves to Blythe. No handoff has happened yet."
    (in "choose-now" w.story)
    "You chose to offer the gloves to Sacha now. No handoff has happened yet."
    (in "fetch-gloves" w.story)
    "Blythe lent you the gloves for either handoff."
    (in "ask-loan" w.story)
    "Blythe agreed to fetch her gloves and lend them for Sacha."
    True
    "Blythe has not yet agreed to a loan for this visit."))

(defn notice-state [w]
  (if (in "fold-notice" w.story)
    "Abel folded the private words inside the card and placed it on the crate."
    "Abel is holding a card with words he meant to call out."))

(setv story-type
  (connected-story
    "Blythe's Gloves and the Half Call"
    street.id
    "‘Sacha's hands are—’ Abel's voice carries across Low Meadow. Sacha turns sharply toward him, and Blythe looks up. Abel has a card in his hand and more to say. A small crate stands by the paved path. The air feels cool; there is just time to stop the rest of his call."
    "Stop the call, find out what Sacha wants, and help Blythe's gloves reach the right hands."
    {"sacha-end" #("gloves-with-sacha" "Sacha has Blythe's gloves on a short loan.")
     "blythe-end" #("gloves-with-blythe" "Blythe has her gloves back and will hold them for Sacha.")}

    #((Beat "catch-call" "catch-call" abel.id
       "You lift a hand before Abel can finish. He stops with his mouth open and the card shaking slightly between his fingers. ‘I thought a call would get help quickly,’ he says. Sacha has heard the first words, and so has Blythe. Abel looks at Sacha, then lowers his voice. ‘I should have asked what you wanted me to say.’"
       "Abel stopped before calling out that Sacha's hands were cold."
       :pattern "catch ?thing before the call")

      (Beat "hear-sacha" "hear-sacha" sacha.id
       "Sacha draws you a little aside. ‘My hands are cold. I don't want that called across the street.’ They glance at Blythe. ‘You can tell her, though. She offered me her gloves another day, and I could use them now. Or I could wait and ask her later. Please let me choose without a crowd hearing why.’"
       "Sacha allowed the visitor to tell Blythe, but not the street."
       :after #("catch-call") :pattern "listen to ?thing about the cold")

      (Beat "fold-notice" "fold-notice" abel.id
       "You point to the words on Abel's card. He reads them, goes red, and folds the card with the writing inside. ‘I wrote the reason as well as the request,’ he says quietly. He lays it on the crate, folded side up. The card stays there instead of going up where passersby could read it; Abel keeps his hands at his sides."
       "Abel folded the written detail inside and placed the card on the crate."
       :after #("hear-sacha") :reveal #(#(card crate))
       :pattern "fold the notice with ?thing")

      (Beat "ask-loan" "ask-loan" blythe.id
       "You tell Blythe what Sacha allowed you to share. She listens without raising her voice. ‘My gray wool gloves are on my hook at home,’ she says. ‘I'd be glad to lend them to Sacha for a little while. I'll bring them out myself.’ She looks toward Sacha, who nods; neither of them needs Abel to call anything across the road."
       "Blythe agreed to fetch and lend her own gloves."
       :after #("fold-notice") :pattern "ask ?thing to lend the gloves")

      (Beat "fetch-gloves" "fetch-gloves" blythe.id
       "Blythe goes up her front path and returns with the small gray pair. The wool smells a little of wood. ‘Here, you can carry them for me,’ she says, placing both gloves in your hands. ‘Offer them to Sacha now, or let Abel bring them back to me if Sacha would rather wait.’ She waits on the street for your answer."
       "Blythe brought out her gloves and lent them to the visitor."
       :after #("ask-loan") :reveal #(#(gloves.id "pack"))
       :pattern "fetch the gloves with ?thing")

      (Beat "try-wording" "try-wording" abel.id
       "Abel tries a new sentence under his breath: ‘Would someone bring Sacha a warm pair of gloves?’ Sacha shakes their head. ‘That's still more than I want called out.’ Abel stops rubbing his thumb along the edge of the crate. ‘Then I won't call it. I can speak to the person who needs to hear instead.’"
       "Abel tested a request and accepted Sacha's refusal of a public call."
       :after #("fold-notice") :pattern "try the wording with ?thing")

      (Beat "agree-signal" "agree-signal" sacha.id
       "You ask Sacha how they want to show their choice. They hold out one hand, then let it fall. ‘I'll say yes if you offer them now. If we wait, Abel can return them to Blythe and I'll ask her later.’ Blythe is close enough to hear that plan. Abel nods once, without repeating the reason for it."
       "Sacha agreed to either an immediate loan or a later request."
       :after #("fetch-gloves" "try-wording")
       :pattern "agree on a signal with ?thing")

      (Beat "choose-now" "choose-now" sacha.id
       "You offer the immediate loan. Sacha smiles and says, ‘Yes, please. I'd like them now.’ They hold out a hand, palm up, but you still have the gloves. Blythe watches the two of you and gives a small nod. Abel takes a step back from the crate, leaving space for the handoff without calling attention to it."
       "Sacha accepted an immediate loan; the gloves have not moved yet."
       :after #("agree-signal") :group "glove-choice"
       :pattern "offer the loan now to ?thing")

      (Beat "give-sacha" "give-sacha" sacha.id
       "You place the gloves in Sacha's hand held out for them. They close their fingers around the wool and thank Blythe in a low voice. Blythe answers, ‘Bring them back when you're done; there's no hurry this minute.’ Abel sees the pair change hands and lets out a breath. He leaves the folded card where it is, with its writing inside."
       "The visitor handed Blythe's gloves to Sacha."
       :after #("choose-now") :carry #(gloves.id)
       :reveal #(#(gloves.id sacha.id))
       :pattern "pass the gloves to ?thing")

      (Beat "quiet-thanks" "quiet-thanks" sacha.id
       "Sacha turns toward Blythe rather than raising their voice to the street. ‘Thank you for the loan,’ they say. Blythe grins. ‘They're small, but they may fit.’ Sacha holds the pair up to see the round fingertips, then keeps them close. Abel looks away from the card and asks Blythe a quiet question about where she would like to stand."
       "Sacha said thank you to Blythe without making a public call."
       :after #("give-sacha") :pattern "share quiet thanks with ?thing")

      (Beat "sacha-end" "sacha-end" blythe.id
       "Blythe sees Sacha holding the gray pair. ‘That's much better than a call,’ she says softly, and Sacha laughs. Abel lifts one finger as if to add something, then smiles and lets it fall. A few steps sound on the paving beyond the hedge. Sacha keeps the gloves, and Blythe turns to walk beside them."
       "Sacha kept the borrowed gloves."
       :after #("quiet-thanks") :pattern "finish the loan beside ?thing")

      (Beat "choose-wait" "choose-wait" blythe.id
       "You suggest that the gloves wait with Blythe until Sacha asks. Sacha considers, then says, ‘Yes. I can manage for now, and I'll come to you if I want them.’ Blythe agrees and asks Abel to bring the pair back to her. The gloves are still in your hands; Abel holds his hand out but does not take them yet."
       "Sacha agreed to wait; the gloves have not moved yet."
       :after #("agree-signal") :group "glove-choice"
       :pattern "choose to wait with ?thing")

      (Beat "give-abel" "give-abel" abel.id
       "You hand Abel the pair. He cups both gloves together, careful not to let one slip, and carries them the short distance to Blythe. ‘These are yours to hold,’ he says, without adding the reason. He has not given them back yet. Sacha watches his hands and gives you a quick smile at the quiet way he speaks."
       "The visitor handed the gloves to Abel for Blythe."
       :after #("choose-wait") :carry #(gloves.id)
       :reveal #(#(gloves.id abel.id))
       :pattern "relay the gloves to ?thing")

      (Beat "return-blythe" "return-blythe" abel.id
       "At your nod, Abel places the gloves in Blythe's hands. She folds the pair together and holds them against her coat. ‘Just ask me,’ she tells Sacha. ‘I can bring them out again.’ Sacha answers, ‘I will if I need them.’ Abel keeps the card on the crate folded, and the sound of a passing step grows faint along the pavement."
       "Abel returned Blythe's gloves to her."
       :after #("give-abel") :reveal #(#(gloves.id blythe.id))
       :pattern "return the gloves with ?thing")

      (Beat "blythe-end" "blythe-end" sacha.id
       "Sacha touches Blythe's sleeve. ‘I'm glad I could say wait,’ they say. Blythe lifts the wool pair a little and answers, ‘And you can still change your mind later.’ Abel smiles at both of them, then stands back to let them pass. The gloves stay with Blythe; the folded notice stays on the crate."
       "Blythe held the gloves for Sacha to request later."
       :after #("return-blythe") :pattern "finish the wait beside ?thing")

      (Beat "abel-mistake" "abel-mistake" abel.id
       "Abel keeps his voice low. ‘I saw Sacha rubbing their hands and thought a loud request would be kind. I didn't ask first.’ He rubs his own palms together, then stops. ‘When they turned, I saw I'd made them uncomfortable before I'd even finished the sentence. I'm glad you stopped me when you did.’"
       "Abel described the mistake and Sacha's response."
       :after #("hear-sacha") :pattern "ask ?thing about his mistake")

      (Beat "sacha-private" "sacha-private" sacha.id
       "‘Blythe needs to know enough to make an offer,’ Sacha says. ‘Abel doesn't need to tell the whole street why I might want it.’ They speak softly, but there is no shake in their voice. ‘I'm not cross about the gloves. I just want to decide who hears about my hands, and whether I take the pair.’"
       "Sacha distinguished the offer from a public account of the reason."
       :after #("hear-sacha") :pattern "ask ?thing about the private words")

      (Beat "blythe-wool" "blythe-wool" blythe.id
       "Blythe holds up a hand to show the size. ‘They're a small pair, gray and plain, and the wool is warm. They belong to me, so I can say yes to a loan.’ She smiles at Sacha. ‘If the fit isn't right, you can tell me. An offer isn't much good if you have to pretend you like it.’"
       "Blythe described her gloves and her offer."
       :after #("ask-loan") :pattern "ask ?thing about the wool")

      (Beat "card-fold" "card-fold" abel.id
       "Abel points to the folded edge on the crate. ‘The words are inside. I can take the card away later without reading them aloud.’ He leaves it where it is for now. A breeze lifts one corner, but the fold holds. ‘I was so pleased with my quick plan that I didn't think who might hear it,’ he says."
       "Abel noticed that the private writing was folded inside."
       :after #("fold-notice") :pattern "check the fold with ?thing")

      (Beat "sacha-signal" "sacha-signal" sacha.id
       "Sacha shows you the little gesture again: an open hand, followed by a spoken yes. ‘I don't want you guessing from my face,’ they say. ‘And waiting is a real answer too.’ Their voice is soft, but Blythe can hear them from nearby. Abel listens without adding another plan, and Sacha gives him a nod of approval."
       "Sacha explained the signal and the option to wait."
       :after #("agree-signal") :pattern "ask ?thing about the signal")

      (Beat "blythe-hook" "blythe-hook" blythe.id
       "Blythe points along the front path. ‘I keep the gloves on a hook at home, where I can find them. I went in for them myself today.’ She brushes a little dust from her sleeve. ‘It was worth the steps to bring out a pair Sacha might use. I don't need the whole street to know the reason.’"
       "Blythe described fetching the gloves from her hook."
       :after #("fetch-gloves") :pattern "ask ?thing about the hook"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {blythe.id street.id abel.id street.id sacha.id street.id}
    :props {gloves.id home.id card abel.id crate street.id}
    :local {card (Entity "feature" "the notice" #("notice" "card")
                    "A card with a fold across it.")
            crate (Entity "feature" "the small crate" #("crate")
                     "A small crate beside the paved path.")}
    :details {street.id "Low Meadow has a paved walk, a low curb and a hedge. Steps sound along the quiet street."
              home.id "Blythe's home stands by a front path."
              blythe.id "Blythe has white curls, wire glasses and a quick smile."
              abel.id "Abel has brown waves and a quiet voice."
              sacha.id "Sacha has brown waves and speaks softly."
              gloves.id "A small, plain gray pair of wool gloves."}
    :aliases {blythe.id #("blythe")
              abel.id #("abel")
              sacha.id #("sacha")
              gloves.id #("gloves")}
    :fixtures [card crate]
    :open-holders {crate "on"}
    :answers {"where are blythes gloves" glove-place
              "where is the notice" notice-place
              "what did abel say" call-state
              "what does sacha want" sacha-wish
              "what is the plan for the gloves" glove-plan
              "what happened to the notice" notice-state}
    :village v))

(setv common
  #("catch abel before the call"
    "where are blythes gloves"
    "where is the notice"
    "what did abel say"
    "listen to sacha about the cold"
    "what does sacha want"
    "fold the notice with abel"
    "where is the notice"
    "ask blythe to lend the gloves"
    "where are blythes gloves"
    "fetch the gloves with blythe"
    "where are blythes gloves"
    "try the wording with abel"
    "agree on a signal with sacha"))

(setv now-path
  #("offer the loan now to sacha"
    "where are blythes gloves"
    "what is the plan for the gloves"
    "pass the gloves to sacha"
    "where are blythes gloves"
    "what does sacha want"
    "share quiet thanks with sacha"
    "finish the loan beside blythe"))

(setv wait-path
  #("choose to wait with blythe"
    "where are blythes gloves"
    "what is the plan for the gloves"
    "relay the gloves to abel"
    "where are blythes gloves"
    "return the gloves with abel"
    "where are blythes gloves"
    "what does sacha want"
    "finish the wait beside sacha"))

(setv walkthroughs
  {"sacha-end" (+ common now-path)
   "blythe-end" (+ common wait-path)})

(setv extra
  #("ask abel about his mistake"
    "ask sacha about the private words"
    "ask blythe about the wool"
    "check the fold with abel"
    "ask sacha about the signal"
    "ask blythe about the hook"))

(setv optional-walkthroughs
  {"sacha-end" (+ common extra now-path)
   "blythe-end" (+ common extra wait-path)})
