"Two Quiet Ways on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ami-dan-gloves")
      ami (v.fact "ami-dan")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      card "quiet-sill-card"
      tray "quiet-sill-tray"
      cloth "quiet-sill-cloth")

(assert (= (gloves.one "owner") ami.id))
(assert (and (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" ami.id)))
(assert (and (= (get ami.fields "pronouns") "she")
             (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "acorn-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ami-dan-gloves" "ami-dan" "moss-dan" "rin-dan"
                     "maplefold-23-red-sill" "red-sill"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn card-place [w]
  (at-item w card))

(defn call-state [w]
  (cond
    (in "signal-moss" w.story)
      "Rin's first call stopped at one word. The card brought Moss over without another call."
    (in "whisper-moss" w.story)
      "Rin's first call stopped at one word. You asked Moss to come over in a quiet voice."
    (in "try-call" w.story)
      "Rin called out ‘Wet!’ Moss heard that word and thought it might be rain."
    (in "catch-call" w.story)
      "Rin stopped before saying what Ami needed."
    True
      "Rin is about to call to Moss."))

(defn moss-state [w]
  (cond
    (in "dry-cuff" w.story)
      "Moss heard Ami explain about her cuff when they came close."
    (in "signal-moss" w.story)
      "Moss came over at the card signal. Ami showed them her wet cuff."
    (in "whisper-moss" w.story)
      "Moss heard your request to come over. Ami has not explained her cuff yet."
    (in "try-call" w.story)
      "Moss heard ‘Wet!’ and guessed rain. They have not heard about Ami's cuff."
    True
      "Moss has not heard about Ami's cuff."))

(defn cuff-state [w]
  (cond
    (in "dry-cuff" w.story)
      "Ami tapped her cuff with the cloth Moss offered."
    (in "signal-moss" w.story)
      "Ami showed Moss her wet cuff and is letting it air."
    (in "hear-ami" w.story)
      "Ami's cuff is wet. She wants Moss to know, but not the whole street."
    True
      "Ami has not told you about her cuff."))

(defn plan-state [w]
  (cond
    (in "choose-voice" w.story)
      "Ami chose a quiet request to Moss. The choice did not move her gloves."
    (in "choose-card" w.story)
      "Ami chose a card signal to Moss. The choice did not move her gloves."
    (in "offer-choice" w.story)
      "Ami can choose a quiet request or a card signal."
    True
      "Ami has not chosen how to call Moss over."))

(setv story-type
  (connected-story
    "Ami's One Word on Red Sill"
    street.id
    "‘Ami needs—’ Rin calls, and Ami catches their sleeve. A small card slips between their fingers. Moss is a little way along Red Sill, near the front path to 23 Red Sill. Ami looks at you, then at Rin. She has something to tell Moss, but she doesn't want it called along the street."
    "Help Ami choose how to bring Moss close, then let her decide what to do with her gloves."
    {"warm-end" #("gloves-in-hand" "Ami has her gloves, and Moss stays beside her.")
     "air-end" #("gloves-on-tray" "Ami's gloves are on the tray while her cuff dries in the air.")}
    #(
      (Beat "catch-call" "catch-call" rin.id
        "You touch Rin's arm before they finish the call. ‘Oh!’ They close their mouth and look at Ami. The card is still in their hand, though one corner has bent. Moss turns at the sound of Ami's name but is too far away to hear a quiet voice. Ami gives Rin a quick look, then keeps hold of their sleeve."
        "Rin stopped the first call before giving a detail."
        :pattern "catch the call with ?thing")

      (Beat "hear-ami" "hear-ami" ami.id
        "Ami points to the dark edge of her cuff. A little water from her own bottle went down her sleeve, she says, and now her hand feels cold. ‘Moss,’ she says, very quietly. She wants her parent to know, but not everyone on the street. Rin leans close to hear her. Ami's gloves are at home, on their hook."
        "Ami told you about her wet cuff and wanted Moss nearby."
        :after #("catch-call")
        :pattern "listen close to ?thing")

      (Beat "try-call" "try-call" rin.id
        "Rin takes a breath and calls, ‘Wet!’ Ami shakes her head. Moss looks up at the sky. ‘Rain?’ they call back. No rain is falling. Rin opens their hand in surprise and the card drops onto the pavement. ‘That wasn't what I meant,’ they say. Ami watches the card, then looks toward Moss, who is still by the path."
        "Rin's one word led Moss to guess rain; the card fell."
        :after #("hear-ami")
        :reveal #(#(card street.id))
        :pattern "test the call with ?thing")

      (Beat "work-words" "work-words" rin.id
        "Rin crouches beside the card but leaves it where it fell. ‘I wanted Moss to come quickly,’ they say. ‘I could have said too much.’ You try a short request together: just ask Moss to come here. Rin also points to the card. Its plain face could be a signal if Moss looks up. Neither idea needs Ami's wet sleeve in a call."
        "Rin found two ways to bring Moss close."
        :after #("try-call")
        :pattern "work out the words with ?thing")

      (Beat "offer-choice" "offer-choice" ami.id
        "You offer Ami the two ideas. A quiet voice can ask Moss to come close; then Ami can say more herself. Or you and Rin can make a card signal for Moss to see. Ami touches her damp cuff with one finger and considers both. The gloves remain at home while she decides. Rin waits, with their hands on their knees."
        "Ami can choose a quiet request or a card signal."
        :after #("work-words")
        :pattern "offer the choice to ?thing")

      (Beat "choose-voice" "choose-voice" ami.id
        "‘Quiet,’ Ami says. She points toward Moss, then puts a finger near her lips. You agree to ask them to come over without saying why. Rin nods and keeps the card on the pavement. Ami has chosen a way to reach Moss, not a place for her gloves. She pulls her damp cuff away from her wrist and waits."
        "Ami chose the quiet request."
        :after #("offer-choice") :group "message-choice"
        :pattern "choose the quiet voice with ?thing")

      (Beat "whisper-moss" "whisper-moss" moss.id
        "You go close enough to Moss to speak without calling. ‘Ami wants you, please.’ Moss glances at the clear sky again, then at you. ‘Not rain?’ You shake your head and repeat only that Ami wants them. They come over to Ami and crouch beside her. Rin looks glad not to have to find a louder word. Ami holds out her arm."
        "Moss came close after a quiet request."
        :after #("choose-voice")
        :pattern "speak softly to ?thing")

      (Beat "dry-cuff" "dry-cuff" ami.id
        "Ami tells Moss about the water in a small voice. ‘Oh,’ they say, ‘that's what Rin meant.’ Moss takes a dry cloth from their pocket and offers it to her. Ami accepts and taps the edge of her cuff with it, pressing with her cold hand. Rin watches a dark patch spread on the cloth. Ami gives a quick smile and asks to get her gloves."
        "Ami told Moss and tapped her cuff with the offered cloth."
        :after #("whisper-moss")
        :reveal #(#(cloth ami.id))
        :pattern "dry the cuff with ?thing")

      (Beat "fetch-warm" "fetch-warm" ami.id
        "Moss goes with Ami along the front path. You and Rin stay on the street. After a little while Ami comes back with her own small gray wool gloves; she has taken them from their hook herself. She slips her hands into them beside Moss. ‘Warm,’ she says, opening and closing her fingers. The damp cloth is still with her."
        "Ami brought her gloves from home and put them on."
        :after #("dry-cuff")
        :reveal #(#(gloves.id ami.id))
        :pattern "ask ?thing to bring her gloves")

      (Beat "warm-end" "warm-finish" ami.id
        "Ami holds out her gloved hands for Rin to see. Rin closes their own hands tight and Ami copies them. Moss smiles at the two pairs of closed hands. ‘Next time I can come when you ask,’ they say. Rin answers in a very small voice, ‘Moss, come here,’ and Ami laughs. Her gloves stay on her hands."
        "Ami kept her gloves on after drying her cuff."
        :after #("fetch-warm")
        :pattern "settle the warm hands with ?thing")

      (Beat "choose-card" "choose-card" ami.id
        "Ami points at the card and then at Moss. ‘Show,’ she says. Rin's face grows brighter. They can make a signal without calling out the reason for it. You agree to help, and Ami waits beside Rin. The card is still on the pavement and her gloves are still at home. Choosing the signal has not brought either thing to her."
        "Ami chose the card signal."
        :after #("offer-choice") :group "message-choice"
        :pattern "choose the card signal with ?thing")

      (Beat "fold-card" "fold-card" rin.id
        "You lift the card from the pavement and fold it in half with Rin. They press the crease hard with a thumb. ‘Up high means come here,’ they say. Ami watches you hold the folded card above your head; its plain face catches the light. Rin tries the same gesture beside you. Moss is looking down the street, not at the card yet."
        "You and Rin folded the card and made a signal."
        :after #("choose-card")
        :reveal #(#(card "pack"))
        :pattern "fold the card with ?thing")

      (Beat "signal-moss" "signal-moss" moss.id
        "You hold up the folded card. Rin gives a small wave beside it, and Moss comes over to see what you want. You set the card on the little tray by the path. Ami shows Moss her cuff instead of calling about it. ‘Oh, water,’ they say softly. Ami holds the sleeve out in the air and says she wants her gloves ready."
        "Moss saw the signal and Ami's cuff; the card is on the tray."
        :after #("fold-card") :carry #(card)
        :reveal #(#(card tray))
        :pattern "show the signal to ?thing")

      (Beat "fetch-air" "fetch-air" ami.id
        "Moss accompanies Ami along the front path while you and Rin wait outside. Ami returns with her own gray wool gloves, which she has taken from the hook herself. She lays them on the tray beside the folded card. ‘Not yet,’ she says, holding her cuff out to air. Moss stays close, and Rin gives the gloves room on the tray."
        "Ami brought her gloves and placed them on the tray."
        :after #("signal-moss")
        :reveal #(#(gloves.id tray))
        :pattern "ask ?thing to set out her gloves")

      (Beat "air-end" "air-finish" rin.id
        "Rin looks from the card to the gloves. ‘That worked without a shout,’ they say. Ami lifts one bare hand and makes the little wave Rin used. Moss waves back, then waits while she holds her sleeve in the air. The gray gloves remain on the tray beside the folded card, ready for Ami when she wants to put them on."
        "Ami left her gloves on the tray while her cuff dried in the air."
        :after #("fetch-air")
        :pattern "finish the quiet signal with ?thing")

      (Beat "rin-call-detail" "remember-call" rin.id
        "Rin makes a face. ‘I thought one word would be enough. Then Moss looked at the sky!’ They demonstrate the look, chin up and eyes wide, and Ami smiles. Rin says they wanted Moss to come quickly, not to make Ami feel watched. They tap their own lips once. ‘A short word can still be the wrong one.’"
        "Rin remembered why the single word went wrong."
        :after #("try-call")
        :pattern "ask ?thing about the call")

      (Beat "moss-rain-detail" "remember-rain" moss.id
        "Moss smiles at their own guess. ‘I heard wet and looked for rain. I didn't know what Rin meant.’ They point at a dry patch of pavement. ‘There was nothing there to tell me.’ They lift a hand toward the clear sky. ‘I was ready to look for a raincoat. That wouldn't have answered the question, would it?’"
        "Moss recalled guessing rain from Rin's word."
        :after #("try-call")
        :pattern "ask ?thing about the rain")

      (Beat "ami-wool-detail" "describe-wool" ami.id
        "Ami rubs finger and thumb together to show the feel of the gloves she knows. ‘Soft,’ she says. Moss adds that the pair is gray wool, small enough for Ami's hands. Ami holds up both hands and spreads her fingers, then closes them again. She likes the warmth; she does not need to explain the wet cuff to anyone else."
        "Ami described the feel of her wool gloves."
        :after #("hear-ami")
        :pattern "ask ?thing about the wool")

      (Beat "rin-card-detail" "describe-signal" rin.id
        "Rin holds one hand flat and folds the other over it. ‘Like this,’ they say. ‘The plain side is easy to see.’ They raise their hands above their head to show the signal they imagined. Ami tries a little wave beside them. Rin says the signal only means come closer; it doesn't say anything about why Ami wants Moss."
        "Rin explained the shape and meaning of the card signal."
        :after #("work-words")
        :pattern "ask ?thing about the signal")

      (Beat "moss-hook-detail" "describe-hook" moss.id
        "Moss points along the front path toward home. ‘Ami has a hook for her gloves there,’ they say. ‘She knows where to find them.’ The hook is inside, and Moss speaks of it rather than asking you to follow. Ami nods at the mention of her gloves. Rin says a hook is better than having to search every pocket for a pair."
        "Moss described the gloves' hook at home."
        :after #("hear-ami")
        :pattern "ask ?thing about the hook")

      (Beat "ami-sleeve-detail" "remember-sleeve" ami.id
        "Ami shows you the edge of her sleeve and makes a little tipping motion with her hand. ‘Water,’ she says. She points toward Moss when you ask who she wanted to tell. Rin says Ami caught their sleeve before the first call was finished. Ami nods. The two children share a quick look, and Rin lets Ami finish her own explanation."
        "Ami showed how the water reached her sleeve."
        :after #("hear-ami")
        :pattern "ask ?thing about the sleeve")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ami.id street.id moss.id street.id rin.id street.id}
    :props {gloves.id home.id card rin.id tray street.id cloth moss.id}
    :local {card (Entity "feature" "the small card" #("card")
                         "A small card with a plain face.")
            tray (Entity "feature" "the little tray" #("tray")
                         "A little tray beside the front path, with room on top.")
            cloth (Entity "feature" "the small cloth" #("cloth")
                          "A small cloth Moss brought in their pocket.")}
    :fixtures [gloves.id card tray cloth]
    :open-holders {tray "on"}
    :aliases {ami.id #("ami") moss.id #("moss") rin.id #("rin")
              gloves.id #("gloves")}
    :answers {"where are amis gloves" gloves-place
              "where is the card" card-place
              "what did rin call" call-state
              "what did moss hear" moss-state
              "what happened to the cuff" cuff-state
              "what did ami choose" plan-state}
    :village v))

(setv common
  #("catch the call with rin"
    "where is the card"
    "where are amis gloves"
    "listen close to ami"
    "what happened to the cuff"
    "test the call with rin"
    "where is the card"
    "what did moss hear"
    "work out the words with rin"
    "offer the choice to ami"))

(setv voice-route
  #("choose the quiet voice with ami"
    "what did ami choose"
    "where are amis gloves"
    "speak softly to moss"
    "what did moss hear"
    "what happened to the cuff"
    "dry the cuff with ami"
    "what happened to the cuff"
    "where are amis gloves"
    "ask ami to bring her gloves"
    "where are amis gloves"
    "settle the warm hands with ami"))

(setv card-route
  #("choose the card signal with ami"
    "what did ami choose"
    "where is the card"
    "where are amis gloves"
    "fold the card with rin"
    "where is the card"
    "show the signal to moss"
    "where is the card"
    "what did moss hear"
    "where are amis gloves"
    "ask ami to set out her gloves"
    "where are amis gloves"
    "finish the quiet signal with rin"))

(setv walkthroughs
  {"warm-end" (+ common voice-route)
   "air-end" (+ common card-route)})

(setv optional-walkthroughs
  {"warm-end"
    (+ common
       #("ask rin dan about the call"
         "ask moss dan about the rain"
         "ask ami dan about the wool"
         "ask rin dan about the signal"
         "ask moss dan about the hook"
         "ask ami dan about the sleeve")
       voice-route)
   "air-end"
    (+ common
       #("ask rin about the call"
         "ask moss about the rain"
         "ask ami about the wool"
         "ask rin about the signal"
         "ask moss about the hook"
         "ask ami about the sleeve")
       card-route)})
