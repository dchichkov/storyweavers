"An unexpected welcome on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "tess-lark-rain-hat")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      edna (v.fact "edna-marsh")
      home (v.fact "birchfield-29-birch-walk")
      walk (v.fact "birch-walk")
      rise (v.fact "kite-rise"))

(assert (and (= (hat.one "owner") tess.id)
             (hat.allowed? "shift" tess.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "loan") "ask")))
(assert (= (get home.fields "access") "family"))
(assert (and (in rise.id (walk.targets "joins"))
             (= (walk.attribute "access") "open")))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")
             (= (get edna.fields "pronouns") "she")))

(setv entry-room walk.id
      anchor-facts #("tess-lark-rain-hat" "tess-lark" "noel-kim"
                     "edna-marsh" "birchfield-29-birch-walk"
                     "birch-walk" "kite-rise")
      sheet "rain-welcome-sheet"
      tray "rain-welcome-tray"
      verge "rain-welcome-verge"
      path "rain-welcome-path"
      stand "rain-welcome-stand")

(defn sheet-place [w]
  (at-item w sheet))

(defn hat-place [w]
  (at-item w hat.id))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
      "The sheet has been moved off the paved path. It isn't lying across the way."
    (in "catch-sheet" w.story)
      "Noel spread the sheet across the paved path. It is still there."
    True
      "The folded sheet is on the tray. The paved path is clear."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Noel remembered promising Tess that he would leave her hat for her to handle. Tess can decide what to do with it."
    "Noel hasn't yet told you about his promise to Tess."))

(defn arrival-state [w]
  (if (in "late-arrival" w.story)
    "Tess has arrived on Birch Walk. She came later than Noel expected, but before the welcome was ready."
    "Tess hasn't arrived for the welcome yet."))

(defn welcome-state [w]
  (cond
    (in "stand-end" w.story)
      "The welcome is standing where Tess can read it, with her hat on the tray."
    (in "fold-end" w.story)
      "The welcome is folded on the tray, and Tess is holding her hat."
    (in "raise-sheet" w.story)
      "The welcome sheet is on the stand. The welcome hasn't been given yet."
    (in "fold-sheet" w.story)
      "The welcome sheet is folded on the tray. The welcome hasn't been given yet."
    (in "choose-stand" w.story)
      "Edna chose the stand, but the sheet hasn't been raised yet."
    (in "choose-fold" w.story)
      "Tess chose the folded welcome, but the sheet hasn't been folded yet."
    (in "compare-welcome" w.story)
      "The stand and the tray are both possible. Nobody has chosen between them yet."
    True
      "Noel and Edna haven't settled how to give Tess the welcome."))

(setv story-type
  (connected-story
    "Tess and the Windblown Welcome"
    walk.id
    "A folded sheet jumps off a tray and hits Noel Kim's boots. Across it, in large blue letters, are the words WELCOME HOME, TESS. Noel catches one corner before the breeze can take it farther. He has been waiting for Edna Marsh and for Tess Lark, who is late coming back from Birch Tool Loan. The paved path is clear for now, but the sheet is moving again."
    "Help Noel and Edna give Tess a welcome without leaving the sheet across the public path."
    {"stand-end" #("standing-welcome"
                    "The blue words face the street from the low stand.")
     "fold-end" #("folded-welcome"
                   "The blue words are folded inside the sheet on the tray.")}
    #(
      (Beat "catch-sheet" "catch-sheet" noel.id
        "You catch the other corner. Noel pulls his side flat across the paving, thinking the breeze will have less to lift. For a moment he is pleased: the blue words are easy to read. Then a passerby stops and steps around the sheet onto the grass. Noel looks down. ‘Oh. Flat isn't the same as out of the way, is it?’"
        "Noel spread the sheet across the path and saw someone go around it."
        :reveal #(#(sheet path))
        :pattern "catch the sheet with ?thing")

      (Beat "remember-promise" "remember-promise" noel.id
        "Noel keeps a hand near the sheet but doesn't reach for the house. ‘I thought of putting Tess's hat beside the welcome,’ he says quietly. ‘Then I remembered what I promised her: I'd leave her hat for her to handle. It stays on its hook at home unless she moves it.’ He gives you a quick smile. ‘We'll have to wait for Tess herself.’"
        "Noel remembered his promise to leave Tess's hat for her to handle."
        :after #("catch-sheet")
        :pattern "ask ?thing about his promise")

      (Beat "send-word" "send-word" noel.id
        "‘Edna was coming from Kite Rise,’ Noel says. ‘Would you tell her what I've done? I think she'll know what to make of it.’ He stays beside the sheet, holding its corner so it doesn't blow farther. ‘I wanted Tess to see the words at once. I didn't mean anyone to have to walk around them.’ He points toward the joining street."
        "Noel asked the visitor to find Edna on Kite Rise."
        :after #("remember-promise")
        :pattern "carry the news for ?thing")

      (Beat "invite-edna" "invite-edna" edna.id
        "Edna listens with her head tilted. ‘He put it where feet go? That does sound like Noel trying to make a good thing bigger.’ Her eyes grow bright. ‘Come on. We can make it smaller again.’ She starts toward Birch Walk at a careful pace, ready to see the sheet for herself. You can follow her along the joining road."
        "Edna went to Birch Walk after hearing about Noel's sheet."
        :after #("send-word")
        :reveal #(#(edna.id walk.id))
        :pattern "invite ?thing to birch walk")

      (Beat "clear-path" "clear-path" noel.id
        "You and Noel lift the sheet by its corners. Edna guides you toward the grass beside the path, and together you lay it on the verge. The blue letters are a little crooked now, but the paving is clear. Noel lets out a breath. ‘I was so busy looking at the words that I didn't see the way under them.’ Edna pats his arm."
        "The visitor and Noel moved the sheet from the path to the verge."
        :after #("invite-edna")
        :reveal #(#(sheet verge))
        :pattern "clear the path with ?thing")

      (Beat "late-arrival" "late-arrival" noel.id
        "Boots sound on the paving before Noel can lift the sheet again. Tess comes along Birch Walk with her brown rain hat in her hand. ‘I was held up at Birch Tool Loan,’ she says. ‘Is that blue writing for me?’ Noel's surprise is no longer a secret. He laughs at himself, and Edna waves Tess over to the clear side of the path."
        "Tess arrived before the welcome was ready, carrying her own hat."
        :after #("clear-path")
        :reveal #(#(tess.id walk.id) #(hat.id tess.id))
        :pattern "greet the late arrival with ?thing")

      (Beat "compare-welcome" "compare-welcome" edna.id
        "Edna looks from the sheet to Tess. ‘We could raise it on the low stand here on the grass, if you want the words up. Or we could fold it on the tray and give it to you close up.’ Tess turns her hat in her hands. ‘I like both ideas. Let me hear which one you want to make.’ Nothing moves while they consider."
        "Edna offered a standing welcome or a folded one."
        :after #("late-arrival")
        :pattern "weigh the welcome with ?thing")

      (Beat "choose-stand" "choose-stand" edna.id
        "‘Let's see the big letters,’ Edna says when you suggest the stand. ‘I made them big enough for a surprise, and I don't want to miss them myself.’ Tess smiles. Noel points to the low stand on the grass, away from the paved path. The sheet is still on the verge; choosing the stand hasn't raised it."
        "Edna chose the stand; the sheet remains on the verge."
        :after #("compare-welcome")
        :group "welcome-choice"
        :pattern "choose the standing welcome with ?thing")

      (Beat "raise-sheet" "raise-sheet" noel.id
        "You take one edge and Noel takes the other. Together you lift the sheet onto the low stand, spreading the blue words so Tess can read them. The stand stays on the grass, and the paving beside it remains clear. A breeze lifts one corner; Edna tucks it back over the edge. Noel steps away to see the whole welcome."
        "The visitor and Noel raised the sheet on the stand."
        :after #("choose-stand")
        :reveal #(#(sheet stand))
        :pattern "raise the sheet with ?thing")

      (Beat "tray-hat" "tray-hat" tess.id
        "Tess reads the blue words, then looks down at the hat in her hand. ‘I'll put this here while I look,’ she says. She sets her own hat on the tray, with its round edge resting flat. Noel doesn't touch it. The brown nylon lies beside the stand, and the gray trim catches a little light as Tess turns back to the letters."
        "Tess placed her hat on the tray herself."
        :after #("raise-sheet")
        :reveal #(#(hat.id tray))
        :pattern "offer the tray to ?thing")

      (Beat "stand-end" "stand-end" tess.id
        "‘Welcome home, Tess,’ you say, pointing to the blue letters. Tess reads them aloud in her low voice, with Edna joining in on the last word. Noel gives a small bow and nearly laughs before he is upright again. Tess grins at all three of you. Her hat stays on the tray while she looks once more at the standing sheet."
        "Tess received the standing welcome; her hat remains on the tray."
        :after #("tray-hat")
        :pattern "give the standing welcome to ?thing")

      (Beat "choose-fold" "choose-fold" tess.id
        "Tess studies the sheet on the grass. ‘Could we make it small enough to read together?’ she asks. ‘I'd like to see Edna's letters close up.’ Edna nods at the tray, and Noel makes room beside it. The sheet has not moved yet; Tess has chosen a folded welcome, not asked anyone to touch her hat."
        "Tess chose the folded welcome; the sheet remains on the verge."
        :after #("compare-welcome")
        :group "welcome-choice"
        :pattern "choose the folded welcome with ?thing")

      (Beat "fold-sheet" "fold-sheet" edna.id
        "You hold one end while Edna brings the other across. The blue letters disappear inside a broad fold, then you both lift the sheet onto the tray. Edna smooths the top with her palm. ‘There. The words are still there, just waiting for us to open them.’ Noel looks at the clear paving and comes around to stand beside Tess."
        "The visitor and Edna folded the sheet onto the tray."
        :after #("choose-fold")
        :reveal #(#(sheet tray))
        :pattern "fold the sheet with ?thing")

      (Beat "hold-hat" "hold-hat" tess.id
        "Tess keeps her hat in one hand and uses the other to lift a corner of the folded sheet. ‘I can manage both,’ she says, looking at the blue line inside. Edna gently lowers the corner again. ‘Not yet! You have to hear it first.’ Tess lets her, though her quick smile shows that she has already guessed the words."
        "Tess kept hold of her hat while she caught a glimpse of the folded letters."
        :after #("fold-sheet")
        :pattern "show the folded corner to ?thing")

      (Beat "fold-end" "fold-end" tess.id
        "You say, ‘Welcome home, Tess.’ Edna repeats it in her quiet voice, and Noel adds a long, happy ‘Home!’ Tess laughs, still holding her hat. She lifts the fold with Edna and reads the blue words close up. When they let the corner fall again, the sheet remains on the tray, ready for Tess to open whenever she wants."
        "Tess received the folded welcome and still holds her hat."
        :after #("hold-hat")
        :pattern "give the folded welcome to ?thing")

      (Beat "noel-witness" "noel-witness" noel.id
        "‘I saw someone stop when I spread the sheet,’ Noel says. ‘They went around it on the grass. I thought I was making the writing easier to see, but I had put it where they wanted to walk.’ He rubs his hand over his sleeve. ‘It took that one step around to show me what I'd missed.’ He is talking about the moment he spread it."
        "Noel described the passerby he saw when the sheet was across the path."
        :after #("catch-sheet")
        :pattern "ask ?thing what he saw")

      (Beat "edna-letters" "edna-letters" edna.id
        "‘The letters are mine,’ Edna says. ‘I made the blue ones wide because I wanted Tess to see them without having to search for each word.’ She holds her fingers apart to show their size. ‘Noel found the sheet and did the folding. We were going to call out together, but I see you've had quite a bit to do already.’"
        "Edna explained how she made the blue letters."
        :after #("invite-edna")
        :pattern "ask ?thing about the letters")

      (Beat "tess-hat" "tess-hat" tess.id
        "Tess tells you her hat is brown nylon with gray trim. ‘It's light, and I can wipe it if it gets damp. I keep it on the hook at home when I'm not using it.’ She remembers Noel's promise with a quick smile. ‘He asked before making plans for it once. I told him I'd rather handle it myself, and he said he would leave it to me.’"
        "Tess described her hat and recalled Noel's promise."
        :after #("late-arrival")
        :pattern "ask ?thing about her hat")

      (Beat "tess-delay" "tess-delay" tess.id
        "‘I stopped at Birch Tool Loan, and it took longer than I thought,’ Tess says. ‘I kept thinking I'd be back in another minute.’ Her low voice turns warm. ‘I didn't know anyone was waiting with blue letters.’ She is a tailor, and she knows the tool loan well. Today, though, she is glad to stop and look at what her neighbors made."
        "Tess explained why she arrived later than Noel expected."
        :after #("late-arrival")
        :pattern "ask ?thing about her delay")

      (Beat "edna-stand" "edna-stand" edna.id
        "Edna points to the low stand on the grass. ‘It's only for the sheet to rest on. Nobody needs to hold it in the middle of the path.’ She bends a little to show how the sheet could hang over the edge. ‘Or the tray will do if Tess wants to see the writing close up. I made the letters for her, after all.’"
        "Edna described the stand and the tray as places for the welcome."
        :after #("invite-edna")
        :pattern "ask ?thing about the stand")

      (Beat "noel-breeze" "noel-breeze" noel.id
        "‘The breeze caught me out,’ Noel says. ‘I set the folded sheet on the tray and turned to look for Edna. Next thing I knew, it was at my boots.’ He makes a little jumping motion with his hand. ‘I was sure I could keep it still by spreading it flat. I know better about that bit now.’ He laughs at his own hand."
        "Noel recalled how the breeze lifted the folded sheet."
        :after #("catch-sheet")
        :pattern "ask ?thing about the breeze")
      )
    :rooms [walk.id rise.id home.id]
    :closed [home.id]
    :cast {noel.id walk.id edna.id rise.id tess.id home.id}
    :props {hat.id home.id
            sheet tray
            tray verge
            verge walk.id
            path walk.id
            stand verge}
    :local {sheet (Entity "feature" "the welcome sheet" #("sheet")
                    "A broad sheet with WELCOME HOME, TESS in blue letters.")
            tray (Entity "feature" "the welcome tray" #("tray")
                   "A tray resting on the grass beside the path.")
            verge (Entity "feature" "the grass verge" #("verge" "grass")
                    "A grassy place beside the paved path.")
            path (Entity "feature" "the paved path" #("path" "paving")
                   "The public paved way along Birch Walk.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand on the grass, with room for the sheet.")}
    :fixtures [hat.id sheet tray verge path stand]
    :open-holders {tray "on" verge "on" path "on" stand "on"}
    :aliases {tess.id #("tess") noel.id #("noel") edna.id #("edna")
              hat.id #("hat" "rain hat")}
    :answers {"where is the welcome sheet" sheet-place
              "where is tess hat" hat-place
              "is the path clear" path-state
              "what did noel promise" promise-state
              "has tess arrived" arrival-state
              "what is happening to the welcome" welcome-state}
    :village v))

(setv common #("catch the sheet with noel"
               "ask noel about his promise"
               "carry the news for noel"
               "go to kite rise"
               "invite edna to birch walk"
               "go to birch walk"
               "clear the path with noel"
               "greet the late arrival with noel"
               "weigh the welcome with edna"))

(setv walkthroughs
  {"stand-end" (+ common
     #("choose the standing welcome with edna"
       "raise the sheet with noel"
       "offer the tray to tess"
       "give the standing welcome to tess"))
   "fold-end" (+ common
     #("choose the folded welcome with tess"
       "fold the sheet with edna"
       "show the folded corner to tess"
       "give the folded welcome to tess"))})

(setv optional-walkthroughs
  {"stand-end" (+ common
     #("ask noel what he saw"
       "ask noel about the breeze"
       "ask edna about the letters"
       "ask edna about the stand"
       "ask tess about her delay"
       "choose the standing welcome with edna"
       "raise the sheet with noel"
       "offer the tray to tess"
       "ask tess about her hat"
       "give the standing welcome to tess"))
   "fold-end" (+ common
     #("ask noel about the breeze"
       "ask edna about the stand"
       "ask tess about her delay"
       "choose the folded welcome with tess"
       "fold the sheet with edna"
       "ask edna about the letters"
       "ask noel what he saw"
       "show the folded corner to tess"
       "ask tess about her hat"
       "give the folded welcome to tess"))})
