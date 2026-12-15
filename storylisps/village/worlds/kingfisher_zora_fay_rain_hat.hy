"Zora's rain hat becomes the subject of a lesson on Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "zora-fay-rain-hat")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end"))

(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") zora.id)
             (hat.allowed? "shift" zora.id)
             (hat.allowed? "take" zora.id)))
(assert (and (= (get home.fields "access") "family")
             (= (hat.one "kept-at") home.id)))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (= (eli.one "home") home.id)
             (in zora.id (eli.targets "parent"))))
(assert (and (= (road.attribute "access") "open")
             (in "kingfisher-way" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("zora-fay-rain-hat" "zora-fay" "eli-fay"
                     "kingfisher-27-dock-end" "dock-end")
      tray "rain-lesson-tray"
      board "rain-lesson-board"
      sheet "rain-lesson-sheet"
      mat "rain-lesson-mat"
      bag "rain-lesson-bag")

(defn hat-place [w]
  (at-item w hat.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn first-try [w]
  (if (in "try-roll" w.story)
    "Zora tried to roll her hat small. It slipped from her hands into the tray. That was her first try, not a description of where the hat is now."
    "Zora wants to try rolling her hat small, but she hasn't tried it here yet."))

(defn lesson-state [w]
  (cond
    (in "understand" w.story)
      "Eli used the sliding sheet to show Zora why a wide, supported edge could work better than a tight roll. She has listened to his lesson."
    (in "notice" w.story)
      "Eli has shown Zora what the sheet did. He wants her to notice the edge as well as the middle."
    (in "slide-sheet" w.story)
      "The sheet slid when you tilted it. Eli can use that try in his lesson."
    (in "hear-eli" w.story)
      "Eli wants to teach Zora to give the hat's round edge room. He is looking for a way to show her."
    True
      "Eli hasn't begun his lesson yet."))

(defn zora-plan [w]
  (cond
    (in "bag-place" w.story)
      "Zora has put her hat in Eli's open cloth bag."
    (in "board-place" w.story)
      "Zora has put her hat on the mat on the board."
    (in "bag-choice" w.story)
      "Zora has chosen the open bag, but she hasn't put her hat in it yet."
    (in "board-choice" w.story)
      "Zora has chosen the board and mat, but she hasn't put her hat there yet."
    (in "understand" w.story)
      "Zora no longer wants a tight roll. She is ready to choose between the board and the open bag."
    (in "try-roll" w.story)
      "Zora tried a tight roll to make the hat small. She hasn't settled on another way yet."
    True
      "Zora wants to make her hat small enough to leave her hands free."))

(defn change-reason [w]
  (cond
    (in "understand" w.story)
      "The hat slipped when Zora rolled it, and the sheet slid on your try. Eli showed her that the unsupported edge mattered, so she changed her mind about a tight roll."
    (in "slide-sheet" w.story)
      "Zora has seen the sheet slide, but Eli hasn't yet brought the lesson together for her."
    (in "try-roll" w.story)
      "The hat slipped on Zora's first try. She hasn't yet seen the sheet test."
    True
      "Zora hasn't tried her roll or seen the sheet test yet."))

(setv story-type
  (connected-story
    "Eli's Lesson in the Rain Hat"
    road.id
    "Zora's blue rain hat is already slipping between her hands. ‘I can roll it small,’ she says, catching one edge and missing the other. Eli stands beside a shallow tray and a low board on Dock End. He has something to say, but waits for her to finish. A breeze lifts his hair. The visitor is just in time to see Zora's first try."
    "Help Eli show Zora what the slipping hat needs, then help them leave it in a place she chooses."
    {"board-end" #("hat-on-mat" "The blue hat stays on the mat while Zora and Eli stand beside the board.")
     "bag-end" #("hat-in-bag" "The blue hat stays in the open cloth bag beside Eli.")}

    #((Beat "try-roll" "try-roll" zora.id
       "‘Small as this,’ Zora says. She curls the blue nylon hat between her palms, but its round edge pops out. The hat slides from her hands and lands in the shallow tray with a soft tap. Her roll has failed; the hat is open again. Eli bends to see it. ‘I thought it might do that,’ he says, very quietly."
       "Zora's first roll failed and the hat fell into the tray."
       :reveal #(#(hat.id tray))
       :pattern "try rolling with ?thing")

      (Beat "hear-eli" "hear-eli" eli.id
       "Eli points, not at the middle of the hat, but at the gray edge. ‘It wants room,’ he says. Zora starts to answer, then lets him go on. He wants to teach her a way to support the edge instead of holding the whole hat in a tight roll. ‘I can show you with paper first,’ he adds. ‘That way you can see it slide.’"
       "Eli offered to teach Zora about the hat's edge."
       :after #("try-roll")
       :pattern "listen to the edge idea from ?thing")

      (Beat "lend-sheet" "lend-sheet" eli.id
       "Eli draws a plain sheet from his satchel and offers it to you. ‘Hold this one,’ he says. ‘I want Mum to watch, not just listen to me.’ The paper is light and a little stiff. Zora steps to one side of the tray so she can see your hands. Eli waits until you have the sheet before telling you what to try."
       "Eli gave the visitor a practice sheet."
       :after #("hear-eli")
       :reveal #(#(sheet "pack"))
       :pattern "borrow a sheet from ?thing")

      (Beat "slide-sheet" "slide-sheet" sheet
       "You hold the sheet above the tray and tilt your hands. It begins to slide; you try curling the sides together, but the middle bends and the sheet slips into the tray. Zora gives a quick laugh. ‘That's just what my hat did.’ Eli points to the loose edge. ‘Yes. Now don't hide that part. That's the part I want you to see.’"
       "The visitor's curled sheet slipped into the tray."
       :after #("lend-sheet") :carry #(sheet)
       :reveal #(#(sheet tray))
       :pattern "tilt ?thing over the tray")

      (Beat "notice" "notice-edge" eli.id
       "Eli holds his hands apart, making a wide oval in the air. ‘When you curl the sides, the middle can still move,’ he says. ‘Give the edge something to rest on, and leave the opening wide.’ Zora copies his hands. Her first oval is too small; Eli makes his wider, and she follows. He smiles when she notices the difference herself."
       "Eli taught Zora to leave the edge wide and supported."
       :after #("hear-eli" "slide-sheet")
       :pattern "follow the hand lesson with ?thing")

      (Beat "why-roll" "ask-why-roll" zora.id
       "‘I wanted my hands free,’ Zora says. She had imagined a tight little roll that she could carry without the edge opening out. ‘I thought small would mean easy.’ She makes a small circle with her fingers, then looks at Eli's wide oval. ‘I didn't think about the middle slipping away while I held the sides. That's what you saw, isn't it?’"
       "Zora explained why she first wanted a tight roll."
       :after #("notice")
       :pattern "ask ?thing why she rolled")

      (Beat "understand" "show-the-slip" zora.id
       "You point out how the sheet slid on your try. Zora looks at Eli's open hands and makes her own oval again, wider this time. ‘All right. I was trying to make it small before I knew how it moved. Let's give it room.’ Eli's voice is low but sure: ‘I can help you find a place for it.’ Zora asks you to help them choose."
       "Zora changed her mind after seeing the sheet test."
       :after #("why-roll")
       :pattern "show the slip to ?thing")

      (Beat "board-choice" "choose-board" zora.id
       "You suggest the low board and a mat. Zora looks at its broad, flat face. ‘I can see the whole edge there,’ she says. Eli likes that she will be able to follow the oval with a finger. Zora chooses the board, but neither of them moves the hat yet. First, Eli wants to make a soft place for it."
       "Zora chose the board; the hat has not been moved by that choice."
       :after #("understand") :group "hat-place-choice"
       :pattern "choose the board with ?thing")

      (Beat "board-ready" "spread-the-mat" eli.id
       "Eli offers you a small mat from his satchel. Together you spread it flat on the board, smoothing one corner that wants to curl. The mat leaves room around it, so the gray edge will not hang over the board. Eli holds his hands wide again. ‘Not a little circle,’ he reminds Zora. She answers, ‘I know. I'm watching the edge.’"
       "The visitor and Eli spread the mat on the board."
       :after #("board-choice")
       :reveal #(#(mat board))
       :pattern "spread the mat with ?thing")

      (Beat "board-place" "settle-on-mat" zora.id
       "Zora reaches into the tray and lifts her own hat by its sides. This time she does not squeeze them together. She lowers the hat onto the mat, leaving its oval edge open. ‘There,’ she says. The blue nylon rests against the mat rather than slipping between her fingers. Eli points to the edge; there is mat under it all the way around."
       "Zora moved her hat from the tray onto the mat."
       :after #("board-ready")
       :reveal #(#(hat.id mat))
       :pattern "settle the hat on the mat with ?thing")

      (Beat "board-lesson" "trace-the-oval" eli.id
       "Eli traces a wide oval in the air above the hat. Zora follows his finger with her eyes, then traces the same line just beside the gray trim. ‘The edge has a place to rest,’ she says. ‘And I can see it.’ Eli nods. ‘You don't have to make it tiny first.’ A breeze moves his sleeve, but the mat stays flat."
       "Eli showed Zora the supported oval on the mat."
       :after #("board-place")
       :pattern "trace the oval with ?thing")

      (Beat "board-end" "leave-on-mat" zora.id
       "Zora leaves the hat on the mat for now. ‘I can see what you meant,’ she tells Eli. He looks pleased, though he tries to keep his face still. She gives him a quick smile. ‘Next time, tell me before I start making a little ball.’ He answers, ‘I did try.’ They both laugh, and the hat stays open on its broad resting place."
       "The hat remains visible on the mat."
       :after #("board-lesson")
       :pattern "leave the hat on the mat with ?thing")

      (Beat "bag-choice" "choose-open-bag" zora.id
       "You suggest Eli's cloth bag instead. He opens his hands to show its width. ‘It can stay open, and the hat can lie inside without a tight roll.’ Zora likes the idea of having a way to carry it later. She chooses the bag, but the hat has not moved. ‘Let's see if there's enough room first,’ she says."
       "Zora chose the bag; the hat has not been moved by that choice."
       :after #("understand") :group "hat-place-choice"
       :pattern "choose the bag with ?thing")

      (Beat "bag-ready" "spread-the-bag" eli.id
       "Eli brings out a cloth bag and gives it to you to spread beside the tray. You open the mouth wide and smooth the bottom on the pavement. Eli puts his hands at either side of the opening. ‘The edge can go here, not all gathered in the middle.’ Zora bends to look and agrees that the bag has room for the oval."
       "The visitor spread Eli's open bag on the pavement."
       :after #("bag-choice")
       :reveal #(#(bag road.id))
       :pattern "spread the bag with ?thing")

      (Beat "bag-place" "settle-in-bag" zora.id
       "Zora lifts her own hat from the tray and lowers it into the open bag. She keeps her hands apart, and the gray edge opens out against the cloth. The hat lies inside rather than being rolled into a lump. ‘That leaves my hands free while it rests,’ she says. Eli points out the open mouth of the bag, where they can still see the hat."
       "Zora moved her hat from the tray into the open bag."
       :after #("bag-ready")
       :reveal #(#(hat.id bag))
       :pattern "settle the hat in the bag with ?thing")

      (Beat "bag-lesson" "follow-the-bag-edge" eli.id
       "Eli shows Zora the space between the bag's open sides. He makes his wide oval again, and she follows it over the opening. ‘If I pull the mouth tight, the edge won't have the same room,’ she says. ‘So leave it open while we look,’ Eli answers. She does, and the blue hat remains visible against the cloth at the bottom."
       "Eli showed Zora how the open bag leaves room for the hat."
       :after #("bag-place")
       :pattern "follow the bag edge with ?thing")

      (Beat "bag-end" "leave-in-bag" zora.id
       "Zora leaves the hat in the open bag for now. ‘You were right about the edge,’ she tells Eli. His smile comes out before he can hide it. ‘I was trying to tell you.’ She laughs. ‘Next time I'll give you a turn sooner.’ Eli keeps the mouth of his bag open beside them, with the blue hat resting inside."
       "The hat remains visible inside the open bag."
       :after #("bag-lesson")
       :pattern "leave the hat in the bag with ?thing")

      (Beat "hook-story" "ask-about-hook" zora.id
       "‘It was on its hook at home before I brought it out,’ Zora says. ‘I took it down myself.’ She rubs a finger and thumb together as if feeling the light nylon again. ‘The gray trim makes the edge easy to see, even when the blue middle folds.’ She looks toward Eli. ‘He noticed the edge before I did.’"
       "Zora described bringing her own hat from its hook."
       :after #("try-roll")
       :pattern "ask ?thing about the hook")

      (Beat "eli-voice" "ask-about-teaching" eli.id
       "Eli pulls at the end of his hair. ‘I was waiting for Mum to stop trying it her way,’ he says. ‘I didn't want to shout over her.’ He likes showing things with his hands, because he can make the shape bigger or smaller while someone watches. ‘You can tell me if my hands aren't clear,’ he adds. ‘Then I'll try again.’"
       "Eli explained how he likes to show a shape."
       :after #("hear-eli")
       :pattern "ask ?thing about teaching")

      (Beat "sheet-memory" "ask-about-slide" eli.id
       "‘Your sheet went down when your hands tilted,’ Eli says. He holds one palm above the other to show the movement he saw earlier. ‘Then the sides curled, but the middle still slipped.’ He spreads his fingers. ‘That gave me a way to show Mum what I meant. The sheet doesn't have to be in the same place now for us to remember the try.’"
       "Eli recalled the visitor's earlier sheet test."
       :after #("slide-sheet")
       :pattern "ask ?thing about the slide")

      (Beat "free-hands" "ask-about-hands" zora.id
       "‘Free hands were the whole idea,’ Zora says. ‘I was thinking of carrying things, not of the hat's shape.’ She makes a tight circle, pauses, and opens her fingers into Eli's oval. ‘He didn't just say my way was wrong. He showed me the part I had missed.’ Eli lowers his head, then asks her to make the oval a little wider."
       "Zora recalled what made her think again about the tight roll."
       :after #("understand")
       :pattern "ask ?thing about free hands"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zora.id road.id eli.id road.id}
    :props {hat.id zora.id tray road.id board road.id
            sheet eli.id mat eli.id bag eli.id}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                    "A shallow tray beside the low board.")
            board (Entity "feature" "the low board" #("board")
                     "A low board with a broad, smooth face.")
            sheet (Entity "item" "the practice sheet" #("practice sheet" "sheet")
                     "A plain sheet of light, slightly stiff paper.")
            mat (Entity "feature" "the small mat" #("mat")
                   "A small soft mat.")
            bag (Entity "feature" "the cloth bag" #("cloth bag" "bag")
                   "Eli's cloth bag has a wide mouth.")}
    :fixtures [hat.id tray board mat bag]
    :open-holders {tray "in" board "on" mat "on" bag "in"}
    :aliases {zora.id #("zora") eli.id #("eli") hat.id #("rain hat" "hat")}
    :answers {"where is zoras rain hat" hat-place
              "where is the practice sheet" sheet-place
              "what did zora try" first-try
              "what is eli teaching" lesson-state
              "what is zoras plan" zora-plan
              "why did zora change her mind" change-reason}
    :village v))

(setv common
  #("try rolling with zora"
    "where is zoras rain hat"
    "what did zora try"
    "listen to the edge idea from eli"
    "borrow a sheet from eli"
    "where is the practice sheet"
    "tilt practice sheet over the tray"
    "where is the practice sheet"
    "follow the hand lesson with eli"
    "ask zora why she rolled"
    "why did zora change her mind"
    "show the slip to zora"
    "why did zora change her mind"))

(setv walkthroughs
  {"board-end"
   (+ common
      #("what is zoras plan"
        "choose the board with zora"
        "what is zoras plan"
        "where is zoras rain hat"
        "spread the mat with eli"
        "where is zoras rain hat"
        "settle the hat on the mat with zora"
        "where is zoras rain hat"
        "what is zoras plan"
        "trace the oval with eli"
        "leave the hat on the mat with zora"))
   "bag-end"
   (+ common
      #("what is zoras plan"
        "choose the bag with zora"
        "what is zoras plan"
        "where is zoras rain hat"
        "spread the bag with eli"
        "where is zoras rain hat"
        "settle the hat in the bag with zora"
        "where is zoras rain hat"
        "what is zoras plan"
        "follow the bag edge with eli"
        "leave the hat in the bag with zora"))})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask zora about the hook"
        "ask eli about teaching"
        "ask eli about the slide"
        "ask zora about free hands"
        "choose the board with zora"
        "spread the mat with eli"
        "settle the hat on the mat with zora"
        "where is zoras rain hat"
        "trace the oval with eli"
        "leave the hat on the mat with zora"))
   "bag-end"
   (+ common
      #("choose the bag with zora"
        "spread the bag with eli"
        "settle the hat in the bag with zora"
        "ask zora about the hook"
        "ask eli about teaching"
        "ask eli about the slide"
        "ask zora about free hands"
        "where is zoras rain hat"
        "follow the bag edge with eli"
        "leave the hat in the bag with zora"))})
