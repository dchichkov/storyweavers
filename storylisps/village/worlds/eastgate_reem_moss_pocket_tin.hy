"An empty cake and a game with a missing middle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "reem-moss-pocket-tin")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      ned (v.fact "ned-lloyd")
      home (v.fact "eastgate-21-east-avenue")
      road (v.fact "east-avenue")
      tray "cake-game-tray"
      patch "cake-game-patch"
      line "cake-game-line"
      counter "cake-game-counter"
      paper "cake-game-paper")

(assert (= (tin.one "owner") reem.id))
(assert (tin.allowed? "shift" reem.id))
(assert (= (tin.attribute "base") "tin"))
(assert (in ned.id (reem.targets "neighbor")))
(assert (= (home.one "street") road.id))

(setv entry-room road.id
      anchor-facts #("reem-moss-pocket-tin" "reem-moss" "faris-moss"
                     "ned-lloyd" "eastgate-21-east-avenue" "east-avenue"))

(defn tin-place [w] (at-item w tin.id))
(defn counter-place [w] (at-item w counter))
(defn paper-place [w] (at-item w paper))

(defn game-plan [w]
  (cond
    (in "old-end" w.story)
      "Ned played the remembered middle: the counter went around the tin and back to the tray."
    (in "old-counter" w.story)
      "Ned has taken the counter around the tin and back to the tray."
    (in "old-paper" w.story)
      "The picture brought back a middle for Ned. The counter has not yet made its round."
    (in "old-choice" w.story)
      "Ned wants to try remembering the old middle. Nobody has moved the counter for that choice yet."
    (in "new-end" w.story)
      "They played a new middle: the paper became the place to call from, and the counter went into the tin."
    (in "new-counter" w.story)
      "The counter has gone into the tin for the new game."
    (in "new-paper" w.story)
      "The paper is at the line for the new game. The counter has not yet gone into the tin."
    (in "new-choice" w.story)
      "Ned wants a new middle. Nobody has moved the paper for that choice yet."
    (in "plans" w.story)
      "Ned can try to remember the old middle or make a new one."
    (in "mistake" w.story)
      "Faris tried a middle, but Ned found that it did not lead into the ending he remembered."
    True
      "Ned remembers a beginning and an ending, but not the middle."))

(defn cake-story [w]
  (if (in "open-tin" w.story)
    "Faris offered Ned a cake in the tin. Reem opened it and showed them his paper cake."
    "Faris has offered Ned a cake in Reem's tin. Reem has not opened it yet."))

(setv story-type
  (connected-story
    "The Cake That Went Around"
    road.id
    "‘Cake for Ned!’ Faris says, offering a bow instead of a plate. Reem holds her oval pocket tin, and Ned looks at it over his glasses. A paper counter waits on a little tray beside them. Ned has come out to play a game, but he cannot remember what happens between the first turn and the last."
    "Find a middle for Ned's game and play it."
    {"old-end" #("remembered-middle" "The counter rests on the tray after its round of the tin.")
     "new-end" #("new-middle" "The counter rests inside the open tin, and the paper marks the line.")}
    #(
      (Beat "cake" "hear-cake" faris.id
        "Faris presses his lips together, trying not to laugh. ‘It's a very small cake,’ he says. Ned leans nearer, and Faris gives a little bow. Reem's quick smile gives the joke away before her boy can. ‘I let him put something in my tin,’ she says. ‘I didn't promise anyone a good tea.’"
        "Faris offered Ned a joke cake with Reem's agreement."
        :pattern "ask ?thing about the cake")

      (Beat "open-tin" "open-cake" reem.id
        "At your invitation Reem opens her tin and sets it on the tray. Inside is Faris's folded paper cake, with a red top drawn on it. She lifts the paper out beside the tin. Ned laughs so suddenly that Faris laughs too. ‘I was going to ask for a bigger piece,’ Ned says."
        "Reem opened her tin and set the paper cake beside it."
        :after #("cake")
        :reveal #(#(tin.id tray) #(paper tray))
        :pattern "invite ?thing to open the tin")

      (Beat "beginning" "hear-beginning" ned.id
        "Ned taps the tray beside the red counter. ‘The counter starts here. At the end, someone calls cake. That's all I've got.’ Faris says he remembers playing it with Ned, but not what came in between. Reem watches them both. ‘We have time to find out, or to make something up,’ she says."
        "Ned recalled the beginning and ending but not the middle."
        :after #("open-tin")
        :pattern "ask ?thing about the game")

      (Beat "mistake" "try-guess" faris.id
        "Faris has a bright idea. ‘The counter goes away, and then we call cake!’ At your suggestion he slides it from the tray onto the clear patch. Ned tries the ending, then stops. ‘I remember the counter coming back first. I don't know how.’ Faris looks at the counter and admits he guessed."
        "Faris guessed and moved the counter; Ned found the guess incomplete."
        :after #("beginning")
        :reveal #(#(counter patch))
        :pattern "try the guess with ?thing")

      (Beat "notice" "hear-trouble" ned.id
        "Ned bends toward the patch, his glasses slipping down his nose. ‘I could call cake now,’ he says, ‘but that wouldn't make the counter come back.’ He gives Faris a small smile. ‘Your guess did show us what was missing.’ Faris stops reaching for the counter and lets Ned think."
        "Ned noticed that the guess left the counter away from the tray."
        :after #("mistake")
        :pattern "ask ?thing what went wrong")

      (Beat "plans" "compare-middles" reem.id
        "Reem points to the folded paper. ‘Faris drew on both sides. Perhaps the other side will help Ned remember.’ Faris has another idea: use the paper as a place to call from and send the counter into the tin. Ned likes both. He asks you which middle he should try first; the counter stays where it is."
        "Reem and Faris offered a remembered middle or a new one."
        :after #("notice")
        :pattern "compare the ideas with ?thing")

      (Beat "old-choice" "choose-memory" ned.id
        "You suggest looking for the old middle. Ned nods, pleased to have a little more time with it. ‘Let's see Faris's other picture,’ he says. Faris holds his hands behind his back, waiting for Reem to decide what to do with the paper. The choice itself leaves the paper and counter where they are."
        "Ned chose to try remembering without moving the pieces yet."
        :after #("plans") :group "middle-choice"
        :pattern "choose the old game with ?thing")

      (Beat "old-paper" "turn-picture" reem.id
        "Reem turns Faris's paper over and sets it on the patch beside the counter. On the back is a red circle around a small oval. Faris says he drew the tin after playing with Ned. Ned's face lights up. ‘Around the tin! Then back to the tray. I remember the long way now.’"
        "The picture brought back Ned's middle."
        :after #("old-choice")
        :reveal #(#(paper patch))
        :pattern "ask ?thing to turn the paper")

      (Beat "old-counter" "make-round" ned.id
        "You point out a way around the tin. Ned takes the counter from the patch, slides it in a slow circle around Reem's open tin, and brings it back to the tray. Faris follows it with one finger in the air. ‘That's the part I drew,’ he says. The paper stays on the patch."
        "Ned took the counter around the tin and returned it to the tray."
        :after #("old-paper")
        :reveal #(#(counter tray))
        :pattern "guide the counter with ?thing")

      (Beat "old-end" "call-old-cake" faris.id
        "Faris waits until the counter is back, then calls, ‘Cake!’ Ned answers with an even deeper bow than Faris gave him. Reem laughs and holds out an empty hand for her piece. The counter remains on the tray beside her open tin; Faris's picture remains on the patch where Ned can see it."
        "They finished the remembered game with the counter on the tray."
        :after #("old-counter")
        :pattern "call the old ending with ?thing")

      (Beat "new-choice" "choose-new" ned.id
        "You suggest making a new middle. Ned grins at Faris. ‘Then I can't get it wrong if I forget.’ Faris says they can make the paper the place to call from, and Reem agrees that her open tin can receive the counter. For now, the paper and counter stay exactly where they are."
        "Ned chose a new middle without moving the pieces yet."
        :after #("plans") :group "middle-choice"
        :pattern "choose a new game with ?thing")

      (Beat "new-paper" "place-cake-line" faris.id
        "Faris carries his paper from the tray to a pale line in the paving. He opens the fold enough to show the red cake and leaves it there. ‘This is where I call from,’ he says. Ned tries the place with one foot beside the paper. Reem keeps her tin open on the tray."
        "Faris set his paper cake at the calling line."
        :after #("new-choice")
        :reveal #(#(paper line))
        :pattern "mark the calling place with ?thing")

      (Beat "new-counter" "send-counter" reem.id
        "Reem invites you to point the way from the patch to her tin. She takes the counter and slides it over the tray and into the open tin. It makes a soft sound against the metal. Faris looks down at his paper by the line. ‘Now I can call,’ he says, waiting for Ned."
        "Reem placed the counter inside her open tin."
        :after #("new-paper")
        :reveal #(#(counter tin.id))
        :pattern "send the counter with ?thing")

      (Beat "new-end" "call-new-cake" ned.id
        "Ned nods to Faris, who calls, ‘Cake!’ from beside the paper. Ned answers, ‘In the tin!’ and lifts his hands as if showing a room full of people. Reem gives them both a bow. The counter remains visible in her open tin, while Faris's paper cake stays at the line."
        "They finished the new game with the counter in the tin."
        :after #("new-counter")
        :pattern "call the new ending with ?thing")

      (Beat "joke-detail" "hear-joke" faris.id
        "Faris says he folded the paper so that the red cake would be a surprise. ‘I asked Mum before I put it in her tin,’ he says. ‘I nearly began to laugh when Ned looked at it.’ Ned says he was ready to be taken in, particularly if there had been a real cake afterward."
        "Faris explained how he prepared the joke."
        :after #("open-tin")
        :pattern "ask ?thing about the joke")

      (Beat "tin-detail" "hear-tin" reem.id
        "Reem describes the tin she brought out from her shelf: oval, light, and plain, with a firm edge to hold. ‘I use it to keep things,’ she says. ‘Today Faris had a use for it too.’ He thanks her for lending it to his joke, and she gives him a quick smile."
        "Reem explained why her tin was part of the joke."
        :after #("open-tin")
        :pattern "ask ?thing about her tin")

      (Beat "guess-detail" "hear-guess" ned.id
        "Ned tells Faris that the first guess gave him something to test against the ending he remembered. ‘I could see that calling cake didn't bring the counter back,’ he says. Faris makes a face. ‘It was a very good call, though.’ Ned agrees that the call itself was loud enough for both of them."
        "Ned described what he learned from Faris's guess."
        :after #("mistake")
        :pattern "ask ?thing about the guess")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {reem.id road.id faris.id road.id ned.id road.id}
    :props {tin.id reem.id tray road.id patch road.id line road.id
            counter tray paper None}
    :local {tray (Entity "feature" "the little tray" #("tray")
                   "A little tray with room for the tin and a paper counter.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the tray.")
            line (Entity "feature" "the pale line" #("line")
                   "A pale line in the paving.")
            counter (Entity "feature" "the red counter" #("counter")
                      "A small red paper counter.")
            paper (Entity "feature" "Faris's paper cake" #("paper cake" "paper")
                    "Faris drew a red cake on one side of this folded paper.")}
    :fixtures [tin.id tray patch line counter paper]
    :open-holders {tray "on" patch "on" line "on" tin.id "in"}
    :aliases {reem.id #("reem") faris.id #("faris") ned.id #("ned")
              tin.id #("tin" "pocket tin")}
    :answers {"where is reems tin" tin-place
              "where is the counter" counter-place
              "where is the paper cake" paper-place
              "what is the game plan" game-plan
              "what was the cake joke" cake-story}
    :village v))

(setv common
  #("ask faris about the cake"
    "where is reems tin"
    "invite reem to open the tin"
    "where is reems tin"
    "where is the paper cake"
    "ask ned about the game"
    "try the guess with faris"
    "where is the counter"
    "ask ned what went wrong"
    "compare the ideas with reem"))

(setv walkthroughs
  {"old-end"
   (+ common
      #("choose the old game with ned"
        "what is the game plan"
        "ask reem to turn the paper"
        "where is the paper cake"
        "guide the counter with ned"
        "where is the counter"
        "call the old ending with faris"))
   "new-end"
   (+ common
      #("choose a new game with ned"
        "what is the game plan"
        "mark the calling place with faris"
        "where is the paper cake"
        "send the counter with reem"
        "where is the counter"
        "call the new ending with ned"))})

(setv optional-walkthroughs
  {"old-end"
   (+ common
      #("ask faris about the joke"
        "choose the old game with ned"
        "ask reem to turn the paper"
        "guide the counter with ned"
        "ask reem about her tin"
        "ask ned about the guess"
        "call the old ending with faris"))
   "new-end"
   (+ common
      #("ask reem about her tin"
        "choose a new game with ned"
        "mark the calling place with faris"
        "send the counter with reem"
        "ask faris about the joke"
        "ask ned about the guess"
        "call the new ending with ned"))})
