"An old line, a falling brush, and two ways to tell Faris."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "eastgate-frog-brush")
      reem (v.fact "reem-moss")
      enzo (v.fact "enzo-lane")
      faris (v.fact "faris-moss")
      frog (v.fact "eastgate-frog")
      home (v.fact "eastgate-21-east-avenue")
      road (v.fact "east-avenue"))

(assert (and (= (brush.one "owner") reem.id)
             (= (brush.one "used-with") frog.id)
             (brush.allowed? "shift" reem.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "form") "comb")
             (= (brush.attribute "hue") "green")))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get enzo.fields "pronouns") "he")
             (= (get faris.fields "pronouns") "he")))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in enzo.id (reem.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("eastgate-frog-brush" "reem-moss" "enzo-lane"
                     "faris-moss" "eastgate-frog"
                     "eastgate-21-east-avenue" "east-avenue")
      card "frog-memory-card"
      ledge "frog-memory-ledge"
      board "frog-memory-board"
      patch "frog-memory-patch"
      hook "frog-memory-hook"
      tray "frog-memory-tray"
      old-strip "frog-memory-old-strip"
      test-strip "frog-memory-test-strip")

(defn card-place [w]
  (at-item w card))

(defn brush-place [w]
  (at-item w brush.id))

(defn prediction [w]
  (cond
    (in "release-brush" w.story)
    "You predicted that the brush would roll. In this test it slid flat instead."
    (in "predict-roll" w.story)
    "You predicted that the brush would roll. The test has not happened yet."
    True
    "You haven't made a prediction about the brush yet."))

(defn test-result [w]
  (cond
    (in "release-brush" w.story)
    "The brush slid flat down the board onto the patch. That shows what happened in this test, not what happened on the earlier afternoon."
    (in "set-brush" w.story)
    "The brush is on the sloping board. Reem hasn't released it yet."
    True
    "The brush hasn't been tested on the board."))

(defn faris-part [w]
  (cond
    (in "mark-end" w.story)
    "Faris has heard about the old line and circle. He knows each is the other's friend, and they remember what happened differently."
    (in "test-end" w.story)
    "Faris has heard the prediction and seen the result of today's test. He knows it doesn't settle the earlier afternoon."
    (in "choose-mark" w.story)
    "You chose to tell Faris about the old marks. He hasn't yet heard the finished account."
    (in "choose-test" w.story)
    "You chose to tell Faris about today's test. He hasn't yet heard the finished account."
    True
    "You haven't chosen which part to tell Faris."))

(defn strip-place [w]
  (cond
    (in "write-mark" w.story) (at-item w old-strip)
    (in "write-test" w.story) (at-item w test-strip)
    True "Faris hasn't made a strip for the account yet."))

(setv story-type
  (connected-story
    "Frog's Brush and the Long Line"
    road.id
    "A card slides across East Avenue and catches against Faris's boot. ‘That's the line!’ he cries. Reem has Frog's small green brush in her hand; Enzo reaches for the card, then stops. He and Reem were talking about an afternoon when the brush moved, but they remember it differently. Faris wants a story he can picture."
    "Help Faris hear one useful part of the story."
    {"mark-end" #("old-line" "Faris keeps the old marks in view while he thinks about the two memories.")
     "test-end" #("new-test" "Faris can see the brush beside the words about today's test.")}

    #((Beat "steady-card" "steady-card" faris.id
       "You catch the card before the breeze takes it past Faris's boot. He points to a low ledge beside the path. You set the card there, face up, and he holds one corner until it lies still. A long pencil line and a small circle show on the paper. ‘Don't cover them,’ he says. ‘I want to see.’"
       "The card is face up on the ledge."
       :reveal #(#(card ledge))
       :pattern "steady the card with ?thing")

      (Beat "enzo-memory" "enzo-memory" enzo.id
       "Enzo leans toward the card. ‘I remember the brush rolling that afternoon,’ he says. ‘It went over and over, and I drew the circle for its turn.’ He makes a circle in the air with one finger. Reem opens her mouth, then waits. Enzo gives her a quick smile. ‘You can tell yours too. I know it isn't the same.’"
       "Enzo remembers the brush rolling."
       :after #("steady-card")
       :pattern "hear the first memory from ?thing")

      (Beat "reem-memory" "reem-memory" reem.id
       "‘I remember it sliding flat,’ Reem says softly. She holds Frog's brush in her palm and moves her other hand in a straight line. ‘I thought the long mark was the way it went.’ Enzo looks down at the card. He doesn't cross out the circle. Faris follows Reem's hand with his eyes, then tries Enzo's turning motion."
       "Reem remembers the brush sliding flat."
       :after #("enzo-memory")
       :pattern "hear the other memory from ?thing")

      (Beat "read-marks" "read-marks" card
       "You follow the pencil line without touching it. It is long and a little uneven; the circle sits near one end. There are no words saying which mark came first or what either mark meant. Enzo says he made the card on that afternoon, but he can't now remember drawing each stroke. Faris puts his finger beside the circle, not over it."
       "The old card has a line and a circle, but no explanation."
       :after #("reem-memory")
       :pattern "read the old marks on ?thing")

      (Beat "bring-brush" "bring-brush" reem.id
       "Reem opens her hand so Faris can see the brush. Its wood is green, with gray trim and a round edge; both faces are plain. ‘This is Frog's brush,’ she says. ‘I brought it out when Enzo asked about that afternoon.’ She keeps hold of it. Faris looks from the oval shape to the circle on the card."
       "Reem showed Frog's brush while keeping it in her hand."
       :after #("read-marks")
       :pattern "ask ?thing to show frogs brush")

      (Beat "plan-test" "plan-test" enzo.id
       "Enzo points to a short board resting at a slant beside the path. ‘We could try the brush on that. Not to see the old afternoon again. Just to see what it does now.’ Reem looks at the clear patch below the board and agrees to move her brush herself. Faris wants a turn at guessing before anyone starts."
       "Enzo proposed a new test on the sloping board."
       :after #("bring-brush")
       :pattern "plan a brush test with ?thing")

      (Beat "predict-roll" "predict-roll" faris.id
       "You tell Faris, ‘I think it will roll.’ He turns his hand over twice and grins. Enzo says he would have guessed that too, looking at the round edge. Reem holds the brush still for another moment. Faris points to the clear patch below the board, ready to watch where the brush goes rather than chase it."
       "The visitor predicted that the brush would roll."
       :after #("plan-test")
       :pattern "predict a roll for ?thing")

      (Beat "set-brush" "set-brush" reem.id
       "Reem sets Frog's brush flat near the top of the sloping board. She keeps a finger against it, so it has not started down. The plain green face is upward. ‘I could stand it on its edge,’ she says, ‘but then we'd be trying a different start.’ Faris crouches beside the board and asks her to let this one go."
       "Reem placed the brush flat on the board and held it still."
       :after #("predict-roll")
       :reveal #(#(brush.id board))
       :pattern "ask ?thing to set the brush")

      (Beat "release-brush" "release-brush" reem.id
       "Reem lifts her finger. The brush slides flat down the board and lands on the clear patch with a small wooden tap. It doesn't roll. ‘Oh!’ says Faris, turning his hand flat against his knee. Enzo had expected a roll too; he bends to see where the brush stopped. Reem leaves it on the patch for everyone to see."
       "The brush slid flat from the board to the patch."
       :after #("set-brush")
       :reveal #(#(brush.id patch))
       :pattern "ask ?thing to release the brush")

      (Beat "notice-result" "notice-result" enzo.id
       "‘I was wrong about that try,’ Enzo says. He holds his hands flat, then turns one over. ‘I thought the round edge would make it roll, but Reem started it on its face.’ He looks at the old card again. ‘I still remember a roll that afternoon. This doesn't prove it happened, and it doesn't prove Reem's memory either.’"
       "Enzo changed his prediction for this test, not his account of the past."
       :after #("release-brush")
       :pattern "compare the result with ?thing")

      (Beat "offer-parts" "offer-parts" faris.id
       "Faris wants to tell someone else about the brush later. ‘There are too many bits in my head,’ he says. ‘Can we start with one?’ He points first to the old card, then to the brush on the patch. You can help him keep either the old marks or today's test in view. The other part will still be there to ask about."
       "Faris asked the visitor to choose a part to tell him."
       :after #("notice-result")
       :pattern "choose a story part with ?thing")

      (Beat "choose-mark" "choose-mark" faris.id
       "You choose the old marks. Faris traces a long line in the air and then makes a small circle. ‘That one first,’ he says, looking at the card. Enzo and Reem wait while he finds room beside it on the ledge. The brush remains on the patch; choosing the marks hasn't moved it or explained what happened that afternoon."
       "The visitor chose the old marks for Faris."
       :after #("offer-parts")
       :group "story-part"
       :pattern "choose the old marks for ?thing")

      (Beat "write-mark" "write-mark" faris.id
       "Faris takes a little strip of paper from his pocket. With Enzo's pencil, he makes one long line and one circle, leaving a space between them. You help him set the strip on the old card without covering its marks. ‘Mine is the new one,’ he says. ‘The card is the old one.’ Both pieces remain visible on the ledge."
       "Faris made a new strip showing the old card's two marks."
       :after #("choose-mark")
       :reveal #(#(old-strip card))
       :pattern "trace the old shapes with ?thing")

      (Beat "hang-brush" "hang-brush" reem.id
       "Reem lifts the brush from the patch and hangs it on a small hook beside the ledge. The green wood shows against the wall, and the patch below the board is clear. ‘I'll take it home when we're done,’ she says. Faris can look at the brush and his line and circle without either covering the old card."
       "Reem moved Frog's brush from the patch to the hook."
       :after #("write-mark")
       :reveal #(#(brush.id hook))
       :pattern "ask ?thing to hang the brush")

      (Beat "mark-end" "mark-end" faris.id
       "You show Faris the old card and his new strip. ‘Enzo remembers a roll; Reem remembers a slide. The card has a line and a circle, but no words to say what they meant.’ Faris looks at each mark in turn. ‘I can tell that bit,’ he says. He leaves the strip on the card and points to the brush on its hook."
       "Faris heard about the marks and the different memories."
       :after #("hang-brush")
       :pattern "tell the old marks to ?thing")

      (Beat "choose-test" "choose-test" faris.id
       "You choose today's test. Faris presses his palm flat against his knee, as he did when the brush slid. ‘That bit first,’ he says. Enzo offers him a pencil for a short note. Reem waits beside the patch. The brush is still where it landed; the choice is about what Faris will hear, not a move of the brush."
       "The visitor chose today's test for Faris."
       :after #("offer-parts")
       :group "story-part"
       :pattern "choose the new test for ?thing")

      (Beat "write-test" "write-test" faris.id
       "Faris takes a little strip of paper from his pocket. With Enzo's pencil and your help, he writes ‘roll?’ and then ‘slid’ beside it. He puts the strip on the old card, clear of its pencil marks. ‘The question was before,’ he says, touching the first word. ‘The other word was after.’ The old line and circle remain visible."
       "Faris made a strip for the prediction and test result."
       :after #("choose-test")
       :reveal #(#(test-strip card))
       :pattern "write the test words with ?thing")

      (Beat "tray-brush" "tray-brush" reem.id
       "Reem lifts Frog's brush from the patch and sets it flat on a small tray beside the ledge. Its plain green face is up, as it was at the start of the test. ‘I'll take it home when we're done,’ she says. Faris can see the brush beside his words, while the patch below the board is clear again."
       "Reem moved Frog's brush from the patch to the tray."
       :after #("write-test")
       :reveal #(#(brush.id tray))
       :pattern "ask ?thing to tray the brush")

      (Beat "test-end" "test-end" faris.id
       "You point to Faris's strip. ‘I thought the brush would roll. Reem let it go flat, and it slid down the board.’ Faris looks at the brush on the tray, then at the old marks. ‘That was today,’ he says. ‘Not the other afternoon.’ Enzo nods. Faris leaves his strip where he can see both words."
       "Faris heard the prediction and the result of today's test."
       :after #("tray-brush")
       :pattern "tell the new test to ?thing")

      (Beat "circle-detail" "circle-detail" enzo.id
       "Enzo looks at the circle he drew. ‘I thought it meant a turn when I saw it today. But I can't remember making that particular mark. I might have drawn the brush itself.’ He holds a finger above the paper, then lowers his hand. ‘Please don't rub it out. I like having the question there, even if I can't answer it.’"
       "Enzo considered another possible meaning for the circle."
       :after #("read-marks")
       :pattern "ask ?thing about the circle")

      (Beat "brush-detail" "brush-detail" reem.id
       "Reem says the brush belongs to her and is used for Frog. ‘It's a small comb, really. The wood has a firm grip, and the edges are round.’ She remembers showing its plain faces to Faris. ‘There isn't a mark on either face to tell us which way it moved that afternoon. I looked for one when I brought it out.’"
       "Reem described Frog's brush and what she looked for earlier."
       :after #("bring-brush")
       :pattern "ask ?thing about the brush faces")

      (Beat "faris-detail" "faris-detail" faris.id
       "Faris makes a circle with one hand and a line with the other. ‘A line can be a road,’ he says, ‘or the way something went.’ He holds his hands apart so you can see both shapes. ‘A circle can be a brush, or a turn.’ He likes that the same small card gives him more than one picture."
       "Faris found more than one picture in the old marks."
       :after #("read-marks")
       :pattern "ask ?thing about the shapes"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {reem.id road.id enzo.id road.id faris.id road.id}
    :props {brush.id reem.id
            card road.id ledge road.id board road.id patch road.id
            hook road.id tray road.id old-strip None test-strip None}
    :local {card (Entity "feature" "the old card" #("card")
                         "A card with a long pencil line and a small circle.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                          "A low ledge beside the public path.")
            board (Entity "feature" "the sloping board" #("board")
                          "A short board resting at a slant above a clear patch.")
            patch (Entity "feature" "the clear patch" #("patch")
                          "A clear patch below the end of the board.")
            hook (Entity "feature" "the small hook" #("hook")
                         "A small hook beside the ledge.")
            tray (Entity "feature" "the small tray" #("tray")
                         "A small tray beside the ledge.")
            old-strip (Entity "feature" "the shape strip" #("shape strip")
                              "Faris's new strip has a line and a circle.")
            test-strip (Entity "feature" "the test strip" #("test strip")
                               "Faris's strip has a question about a roll and a word about a slide.")}
    :fixtures [brush.id card ledge board patch hook tray old-strip test-strip]
    :open-holders {ledge "on" board "on" patch "on" hook "on"
                   tray "on" card "on"}
    :aliases {reem.id #("reem") enzo.id #("enzo") faris.id #("faris")
              brush.id #("brush" "frogs brush")}
    :answers {"where is the card" card-place
              "where is frogs brush" brush-place
              "what did i predict" prediction
              "what happened in the test" test-result
              "what will faris hear" faris-part
              "where is faris strip" strip-place}
    :village v))

(setv opening-commands
  #("steady the card with faris"
    "hear the first memory from enzo"
    "hear the other memory from reem"
    "read the old marks on card"))

(setv test-commands
  #("ask reem to show frogs brush"
    "plan a brush test with enzo"
    "predict a roll for faris"
    "ask reem to set the brush"
    "ask reem to release the brush"
    "compare the result with enzo"
    "choose a story part with faris"))

(setv common (+ opening-commands test-commands))

(setv walkthroughs
  {"mark-end"
   (+ common #("choose the old marks for faris"
               "trace the old shapes with faris"
               "ask reem to hang the brush"
               "tell the old marks to faris"))
   "test-end"
   (+ common #("choose the new test for faris"
               "write the test words with faris"
               "ask reem to tray the brush"
               "tell the new test to faris"))})

(setv optional-walkthroughs
  {"mark-end"
   (+ opening-commands
      #("ask enzo about the circle"
        "ask faris about the shapes"
        "ask reem to show frogs brush"
        "ask reem about the brush faces"
        "plan a brush test with enzo"
        "predict a roll for faris"
        "ask reem to set the brush"
        "ask reem to release the brush"
        "compare the result with enzo"
        "choose a story part with faris"
        "choose the old marks for faris"
        "trace the old shapes with faris"
        "ask reem to hang the brush"
        "tell the old marks to faris"))
   "test-end"
   (+ opening-commands
      #("ask enzo about the circle"
        "ask faris about the shapes"
        "ask reem to show frogs brush"
        "ask reem about the brush faces"
        "plan a brush test with enzo"
        "predict a roll for faris"
        "ask reem to set the brush"
        "ask reem to release the brush"
        "compare the result with enzo"
        "choose a story part with faris"
        "choose the new test for faris"
        "write the test words with faris"
        "ask reem to tray the brush"
        "tell the new test to faris"))})
