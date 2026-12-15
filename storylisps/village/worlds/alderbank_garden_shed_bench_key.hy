"A missed word on Alder Close."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "alderbank-garden-shed-bench-key")
      shed (v.fact "alderbank-garden-shed")
      road (v.fact "alder-close")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      window (v.fact "tool-window")
      bed (v.fact "bed-three")
      bench "missed-word-bench"
      patch "missed-word-patch"
      verge "missed-word-verge"
      counter "missed-word-counter"
      card "missed-word-card")

(assert (= (key.one "owner") shed.id))
(assert (and (key.allowed? "shift" salim.id)
             (= (key.attribute "base") "steel")))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")))
(assert (in salim.id (mina.targets "parent")))
(assert (and (= (get window.fields "access") "public")
             (in "wren-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("alderbank-garden-shed-bench-key"
                     "alderbank-garden-shed"
                     "alder-close"
                     "salim-dari"
                     "mina-dari"
                     "tool-window"
                     "bed-three"))

(defn key-place [w]
  (at-item w key.id))

(defn bench-place [w]
  (at-item w bench))

(defn heard-state [w]
  (cond
    (in "correct-word" w.story)
      "Salim first heard left instead of leave. Mina has since told him what she meant."
    (in "miss-word" w.story)
      "Salim heard left, but Mina said leave. He has not heard her correction yet."
    True
      "Mina is trying to tell Salim to leave the bench where it is; he has not answered yet."))

(defn mina-wish [w]
  "Mina wants the loose bench made steady, and she wants Salim to hear her before moving it again.")

(defn plan-state [w]
  (cond
    (in "edge-end" w.story)
      "The bench is at the grass edge, adjusted; Salim has the key."
    (in "window-end" w.story)
      "The bench is on the chalk patch, adjusted; Salim put the key on the window counter."
    (in "move-edge" w.story)
      "The bench is at the grass edge. Salim has not adjusted it yet."
    (in "turn-key" w.story)
      "Salim adjusted the bench on the chalk patch. He still has the key."
    (in "choose-walk" w.story)
      "You chose to walk the message over. The choice itself did not move the bench."
    (in "choose-card" w.story)
      "You chose the card signal. The choice itself did not move the bench or the card."
    True
      "No way of sending the reply has been chosen."))

(setv story-type
  (connected-story
    "The Word Under the Wheels"
    road.id
    "‘Leave it!’ Mina calls. A cart rattles over Alder Close, and Salim puts a hand on the loose garden bench. Mina waves both arms, but the wheels make a great deal of noise. The bench is one Salim brought outside for this small job. He has not yet answered her."
    "Help Mina get a useful reply to Salim, then see what happens to the bench."
    {"window-end" #("bench-on-patch"
                    "The bench stands on the chalk patch. The key is on the public counter while Salim stays nearby.")
     "edge-end" #("bench-at-edge"
                  "The bench stands by the grass edge. Salim keeps the key in his hand.")}
    #((Beat "catch-word" "catch-word" mina.id
        "Mina catches your sleeve. ‘I said leave it, not left!’ she says, though Salim hasn't answered yet. The little bench rocks when she presses one end. She wants him to stop moving it until he knows which way it rocks. Another cart is coming; she asks you to help get her words across."
        "Mina wants Salim to hear her before moving the loose bench."
        :pattern "catch the word from ?thing")
      (Beat "miss-word" "miss-word" salim.id
        "You call to Salim, but the cart rattles between you. He hears ‘left’ and shifts the bench onto a chalk patch at the side of the path. One end rocks more than before. ‘That can't be right,’ he says. Mina puts her hands over her ears as the cart passes, then points at the rocking end."
        "Salim heard leave as left and shifted the bench."
        :after #("catch-word")
        :reveal #(#(bench patch))
        :pattern "call the word to ?thing")
      (Beat "correct-word" "correct-word" mina.id
        "Mina waits for the wheels to pass. ‘Leave it until you can see the loose end,’ she says slowly. You repeat it, and Salim nods. He presses the end and feels it wobble. ‘I moved it the wrong way,’ he says. Mina smiles a little. She still wants the bench steady enough to use."
        "Salim heard Mina's correction and felt the loose end."
        :after #("miss-word")
        :pattern "check the word with ?thing")
      (Beat "fetch-key" "fetch-key" salim.id
        "Salim says the shed has a bench key for the adjustment. He goes to the shed and returns with the small steel key in his hand. Its plain face catches little light. ‘I'll use this myself,’ he says. Mina watches the bench while he checks the fit at the loose end; he hasn't turned the key yet."
        "Salim brought the shed's bench key outside."
        :after #("correct-word")
        :reveal #(#(key.id salim.id))
        :pattern "ask ?thing for the bench key")
      (Beat "compare-plans" "compare-plans" salim.id
        "Another cart is coming. Salim can see Mina, but he may not hear her reply. ‘Ask her whether she wants it here or by the grass,’ he says. Mina has a card with a dark line on it. You could show him the line for the chalk patch, or walk over and tell him she wants the grass edge."
        "Salim offered two ways to get Mina's reply across."
        :after #("fetch-key")
        :pattern "compare the places with ?thing")
      (Beat "sound-detail" "sound-detail" mina.id
        "Mina taps one ear. ‘The wheels were louder than me,’ she says. ‘I saw him move it, but I couldn't get another word to him in time.’ She rubs a little chalk from her finger onto her boot. She says she would rather have a clear reply than shout the same word again and again."
        "Mina described what she saw and heard during the mistake."
        :after #("correct-word")
        :pattern "ask ?thing about the wheels")
      (Beat "key-detail" "key-detail" salim.id
        "Salim describes the key as a light, plain steel tool with a firm grip and a round edge. It belongs to the garden shed, and he is the person using it for this job. ‘A small turn should be enough,’ he says. He shows you the loose end without asking you to handle the key."
        "Salim described the shed's key and the small adjustment."
        :after #("fetch-key")
        :pattern "ask ?thing about the key")
      (Beat "wish-detail" "wish-detail" mina.id
        "‘I like the grass edge,’ Mina says, ‘but the chalk patch is good too if the bench doesn't wobble.’ She runs one finger along the dark line on her card. ‘I can show him this for the patch. Or you can tell him about the grass. I just want him to know which one we mean.’"
        "Mina explained what each reply would mean."
        :after #("compare-plans")
        :pattern "ask ?thing about the two places")
      (Beat "choose-card" "choose-card" mina.id
        "You choose the card signal with Mina. She holds the card ready but doesn't put it down. ‘The line means the chalk patch,’ she says. Salim is waiting with the key, and the bench is still on the patch where he shifted it. You will need to make the line visible to him before he acts."
        "You chose the card signal; nothing moved."
        :after #("compare-plans") :group "reply-choice"
        :pattern "choose the card with ?thing")
      (Beat "show-card" "show-card" mina.id
        "Mina sets her card, line up, on the public counter by the garden tool window. You point Salim toward it and trace the line in the air. He looks from the card to the chalk patch, then raises one hand. ‘Patch?’ he calls. Mina nods, and he nods back. The card stays on the counter."
        "Mina put the card on the counter and Salim understood the patch."
        :after #("choose-card")
        :reveal #(#(card counter))
        :pattern "show the line with ?thing")
      (Beat "turn-key" "turn-key" salim.id
        "Salim kneels at the loose end and makes a small turn with the key. The metal gives a quiet click beneath the last rattle of the cart. He presses down on each end of the bench. It stays level on the chalk patch. Mina tests it too, carefully, and gives him a quick smile."
        "Salim adjusted the bench on the chalk patch."
        :after #("show-card")
        :pattern "steady the patch bench with ?thing")
      (Beat "window-end" "window-end" salim.id
        "Salim lays the key on the public counter beside Mina's card. He stays nearby, while Mina sits on the bench and lets her boots swing. ‘Patch was the line,’ he says. ‘I heard that one with my eyes.’ Mina laughs and holds up one finger, as if drawing the line again in the air."
        "Salim left the key on the counter beside the card."
        :after #("turn-key")
        :reveal #(#(key.id counter))
        :pattern "finish at the window with ?thing")
      (Beat "choose-walk" "choose-walk" mina.id
        "You choose to walk the reply over with Mina. ‘Grass edge,’ she says, and points to the green strip beyond the chalk. She keeps her card in her hand. Salim waits beside the bench with the key. Choosing the walk has not moved the bench; first he needs to hear what you both mean."
        "You chose to walk the reply over; nothing moved."
        :after #("compare-plans") :group "reply-choice"
        :pattern "choose the walk with ?thing")
      (Beat "walk-word" "walk-word" mina.id
        "You and Mina walk the short stretch toward Salim while the cart passes. Close enough to hear, she says, ‘Grass edge, please.’ Salim repeats the words back to her. ‘Not left, not leave: grass edge.’ Mina points to the strip, and he points to the same place. The bench remains on the chalk patch."
        "Mina's grass edge reply reached Salim."
        :after #("choose-walk")
        :pattern "walk the reply with ?thing")
      (Beat "move-edge" "move-edge" salim.id
        "You help Salim lift the little bench from the chalk patch to the grass edge. Mina watches its feet clear the curb. There is a soft scrape as you set it down, and the loose end rocks again. ‘Now I can see it from this side,’ Salim says. He still has the key and hasn't turned it yet."
        "You and Salim moved the bench to the grass edge."
        :after #("walk-word")
        :reveal #(#(bench verge))
        :pattern "lift the bench with ?thing")
      (Beat "edge-end" "edge-end" salim.id
        "Salim turns the key at the loose end and presses down on the bench. It holds steady at the grass edge. Mina sits, then leans to one side to test it. ‘No rocking!’ she says. Salim keeps the key in his hand. You can still see the empty chalk patch where he first put the bench."
        "Salim adjusted the bench at the grass edge and kept the key."
        :after #("move-edge")
        :pattern "steady the edge bench with ?thing"))
    :rooms [road.id shed.id]
    :closed [shed.id]
    :cast {salim.id road.id mina.id road.id}
    :props {key.id shed.id
            bench road.id patch road.id verge road.id
            counter road.id card mina.id}
    :local {bench (Entity "feature" "the garden bench" #("bench")
                   "A small wooden bench with a place for an adjustment at one end.")
            patch (Entity "feature" "the chalk patch" #("patch")
                   "A chalk patch beside the public path.")
            verge (Entity "feature" "the grass edge" #("grass edge" "edge")
                   "A strip of grass beside the curb.")
            counter (Entity "feature" "the window counter" #("counter")
                     "The public counter outside the garden tool window.")
            card (Entity "feature" "Mina's card" #("card")
                  "A small card with one dark line.")}
    :fixtures [key.id bench patch verge counter card]
    :open-holders {patch "on" verge "on" counter "on"}
    :aliases {salim.id #("salim") mina.id #("mina")
              key.id #("bench key" "key")}
    :answers {"where is the bench key" key-place
              "where is the bench" bench-place
              "what did salim hear" heard-state
              "what does mina want" mina-wish
              "what is the plan" plan-state}
    :village v))

(setv common
  #("catch the word from mina"
    "where is the bench"
    "call the word to salim"
    "where is the bench"
    "check the word with mina"
    "where is the bench key"
    "ask salim for the bench key"
    "where is the bench key"
    "compare the places with salim"))

(setv card-route
  #("choose the card with mina"
    "show the line with mina"
    "steady the patch bench with salim"
    "where is the bench key"
    "finish at the window with salim"))

(setv walk-route
  #("choose the walk with mina"
    "walk the reply with mina"
    "where is the bench"
    "lift the bench with salim"
    "where is the bench"
    "steady the edge bench with salim"))

(setv walkthroughs
  {"window-end" (+ common card-route)
   "edge-end" (+ common walk-route)})

(setv optional-walkthroughs
  {"window-end" (+ common
                   #("ask mina about the wheels"
                     "ask salim about the key"
                     "ask mina about the two places")
                   card-route)
   "edge-end" (+ common
                 #("ask mina about the wheels"
                   "ask salim about the key"
                   "ask mina about the two places")
                 walk-route)})
