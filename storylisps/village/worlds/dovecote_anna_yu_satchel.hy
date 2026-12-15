"A satchel on Pear Tree Row gives two people the same idea."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "anna-yu-satchel")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      em (v.fact "em-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      row (v.fact "pear-tree-row")
      patch "satchel-trace-patch"
      board "satchel-trace-board"
      strip "satchel-trace-strip")

(assert (and (= (satchel.one "owner") anna.id)
             (in anna.id (cora.targets "parent"))))
(assert (satchel.allowed? "shift" anna.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "trim") "gray")))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")))
(assert (and (= (row.attribute "access") "open")
             (= (get home.fields "access") "family")
             (in "stone-arch" (row.targets "joins"))))

(setv entry-room row.id
      anchor-facts #("anna-yu-satchel" "anna-yu" "cora-yu" "em-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row" "stone-arch"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn color-result [w]
  (if (in "test-color" w.story)
    "Tan cloth and gray trim fit what both Anna and Cora said. The color did not settle whose satchel it is."
    "The color has not yet been compared with both accounts."))

(defn chosen-test [w]
  (cond
    (in "seam-choice" w.story)
    "Anna chose to name something inside before opening the satchel."
    (in "time-choice" w.story)
    "Anna chose to work out who set the satchel down."
    True
    "Anna has not chosen a test."))

(defn em-memory [w]
  (if (in "time-memory" w.story)
    "Em remembered a left hand setting the satchel down. They did not see the person's face at that moment."
    (if (in "ask-em" w.story)
      "Em remembers Anna coming out and Cora standing near the satchel. They have not yet worked out who set it down."
      "Em has not yet been asked what they remember.")))

(defn inside-answer [w]
  (cond
    (in "open-satchel" w.story)
    (+ "Anna found a red and yellow woven strip inside. " (at-item w strip))
    (in "predict-inside" w.story)
    "Anna said she expected a red and yellow woven strip inside. Nobody has checked it here yet."
    True
    "Nobody has checked inside the satchel here."))

(defn cora-view [w]
  (cond
    (in "open-satchel" w.story)
    "Cora saw Anna's woven strip and no chalk packet in the satchel. She accepts that this one is Anna's."
    (in "time-memory" w.story)
    "Cora remembers being on the other side when the satchel was set down. She now thinks Anna set it there."
    (in "test-color" w.story)
    "Cora knows the color fits both accounts. She is no longer sure the satchel is hers."
    (in "hear-cora" w.story)
    "Cora thinks the satchel is hers, but has not checked inside."
    True
    "Cora has not yet explained why she reached for the satchel."))

(setv story-type
  (connected-story
    "The Satchel and the Left Hand"
    row.id
    "A tan satchel slides across the paving and comes to rest against the curb. Cora reaches for it. Anna reaches too, then stops. ‘I thought mine was still at home,’ Anna says. Em, their neighbor, has seen part of the morning but not all of it. A small board stands beside the path. The satchel lies between the board and the curb, its gray trim bright against the stone."
    "Help Anna and Cora test their claims, then let Anna decide what to do with the satchel."
    {"seam-end" #("satchel-on-board"
                   "The satchel rests open on the board, with Anna's woven strip beside it.")
     "time-end" #("satchel-in-hand"
                   "Anna holds the satchel; its contents have not been checked outside.")}
    #(
      (Beat "notice-cora" "notice-cora" cora.id
        "‘That's mine!’ Cora says, stopping with her hand above the satchel. Anna's hand is there too. A gust lifts one corner of the gray trim, and both of them draw back. ‘Mine looks like that,’ Anna says. Cora looks from the bag to Anna. Em steps closer, but leaves the satchel where it stopped. Nobody has opened it."
        "Cora and Anna both recognized the satchel."
        :pattern "call ?thing over to the satchel")

      (Beat "hear-cora" "hear-cora" cora.id
        "Cora points at the tan cloth. ‘Mine is this color, and it has gray round the edge. I thought I'd dropped it when I came out.’ She speaks quickly, then checks her pockets as though the answer might be there. ‘I had a little chalk packet in mine. I haven't looked in this one.’ She keeps her hands at her sides."
        "Cora described her satchel and expected a chalk packet."
        :after #("notice-cora")
        :pattern "hear ?thing name the color")

      (Beat "hear-anna" "hear-anna" anna.id
        "Anna crouches beside Cora without touching the bag. ‘Mine is tan too, with gray trim. I thought I'd left it on its hook, but I was carrying several things out.’ She smiles at her mistake and then looks less certain. ‘I can't tell from the color. Cora, did you actually see yours come out with you?’ Cora shakes her head."
        "Anna is unsure whether she left her satchel at home."
        :after #("hear-cora")
        :pattern "hear ?thing describe her satchel")

      (Beat "ask-em" "ask-em" em.id
        "Em folds their arms and thinks. ‘I saw Anna come out, and I saw Cora beside the satchel. I didn't see inside it.’ They give Cora a quick smile. ‘I nearly called it yours just because you were nearest.’ Cora looks down at her boots. Anna asks Em to keep thinking; even a small part of the morning may help."
        "Em saw Anna come out and Cora near the satchel."
        :after #("hear-anna")
        :pattern "ask ?thing what they saw")

      (Beat "test-color" "test-color" cora.id
        "You point out the tan cloth and gray trim, and Cora checks them against what each of them said. ‘So that doesn't tell us,’ she says. She had been ready to pick the satchel up, but now she lets her hand fall. Anna nods. The color fits both accounts; Cora's quick answer has not settled the question after all."
        "The color test failed to distinguish the two accounts."
        :after #("ask-em")
        :pattern "compare the edge with ?thing")

      (Beat "offer-tests" "offer-tests" anna.id
        "Anna taps the board with one finger. ‘I could say what I think is inside before we open it. Then we could put the satchel here and see.’ Em suggests another way: go over who came out when, and who set the bag down. Cora likes both ideas. Anna asks you which one they should try; the satchel remains by the curb."
        "Anna offered an inside test or a test of the order of events that morning."
        :after #("test-color")
        :pattern "weigh the choices with ?thing")

      (Beat "seam-choice" "seam-choice" anna.id
        "‘Let's name what's inside first,’ you say. Anna studies the seam where the gray trim meets the tan cloth. ‘All right. If I remember what I packed, we can check without making the color do all the work.’ Cora agrees to say what she expects as well. Neither of them touches the satchel yet; the board is still clear."
        "Anna chose to predict the contents before looking."
        :after #("offer-tests") :group "satchel-test"
        :pattern "choose the inside test with ?thing")

      (Beat "predict-inside" "predict-inside" anna.id
        "Anna closes her eyes for a moment. ‘A little red and yellow woven strip. I put it in my satchel this morning to show Cora the edge.’ She opens her eyes. Cora says her chalk packet is blue and folded at the top. ‘Those are different things,’ Em says. Both predictions are made before anyone opens the bag."
        "Anna predicted a woven strip; Cora predicted a chalk packet."
        :after #("seam-choice")
        :pattern "name the hidden things with ?thing")

      (Beat "board-satchel" "board-satchel" anna.id
        "Anna lifts the satchel from the paving and sets it on the small board. The cloth gives softly under her hand. She turns the opening toward herself, but does not open it yet. Cora stands on the other side, where she can see. ‘I was so sure about the color,’ she says. Em steadies the board with a fingertip."
        "Anna moved the satchel from the curb onto the board."
        :after #("predict-inside")
        :reveal #(#(satchel.id board))
        :pattern "rest the satchel with ?thing")

      (Beat "open-satchel" "open-satchel" anna.id
        "Anna opens the satchel and takes out a short woven strip. Red and yellow threads meet at a neat edge. She lays it beside the satchel on the board. There is no blue chalk packet inside. Cora leans close. ‘That's the strip you were making!’ she says. Anna nods, pleased that she named it before she looked."
        "Anna found her predicted woven strip, not Cora's chalk packet."
        :after #("board-satchel")
        :reveal #(#(strip board))
        :pattern "open the satchel with ?thing")

      (Beat "seam-end" "seam-end" cora.id
        "Cora follows the red thread with her finger without lifting the strip. ‘I want to see how you made that edge,’ she says. Anna turns the strip so Cora can see the yellow thread pass over and under. The satchel stays open on the board. Em laughs softly. ‘The part we couldn't see was the useful part this time.’"
        "Cora accepted the result and looked at Anna's weaving."
        :after #("open-satchel")
        :pattern "settle the inside test with ?thing")

      (Beat "time-choice" "time-choice" anna.id
        "‘Let's work out who set it down,’ you say. Anna agrees. ‘I would like to know how it got there. I was sure I'd left mine inside.’ Em offers to go over what they saw, and Cora offers the part she remembers. They leave the satchel by the curb while they talk; choosing the order of events has not moved it."
        "Anna chose to test the order of events that morning."
        :after #("offer-tests") :group "satchel-test"
        :pattern "choose the timing test with ?thing")

      (Beat "trace-steps" "trace-steps" cora.id
        "You ask Cora to show where she stood when she heard the door. She points back along the path. ‘I was over there. I heard Anna call, and then something made a soft sound on the paving.’ Anna tries the order aloud: door, call, soft sound. Cora nods. ‘I came over after that. I didn't see who put it down.’"
        "Cora placed herself away from the curb when the satchel was set down."
        :after #("time-choice")
        :pattern "trace the steps with ?thing")

      (Beat "time-memory" "time-memory" em.id
        "Em shuts their eyes. ‘I saw a left hand lower the tan satchel. I couldn't see the person's face, and when Cora stood beside it I thought she'd put it there.’ Anna lifts her left hand. ‘I called to Cora, set my satchel down and went back a step for the board. I remember now.’ Cora lets out a long breath."
        "Em recalled a left hand; Anna remembered setting her satchel down."
        :after #("trace-steps")
        :pattern "recall the hand with ?thing")

      (Beat "hand-satchel" "hand-satchel" anna.id
        "Anna bends and picks up the satchel with her left hand. The place by the curb is bare. ‘I brought it out after all,’ she says, and gives Cora a quick smile. Cora smiles back. Anna keeps the satchel closed against her side. They have worked out who set it down without checking what is inside it."
        "Anna picked up and holds her satchel."
        :after #("time-memory")
        :reveal #(#(satchel.id anna.id))
        :pattern "lift the satchel with ?thing")

      (Beat "time-end" "time-end" em.id
        "Em points to the clear paving. ‘I saw the hand, then made a guess about the person. Those were two different things.’ Cora tries the order once more: Anna called, the satchel went down, and Cora came over. Anna gives the satchel a small swing in her hand. ‘Next time I'll look before I say it's on the hook.’"
        "Em separated what they saw from their first guess."
        :after #("hand-satchel")
        :pattern "settle the timing test with ?thing")

      (Beat "cora-morning" "cora-morning" cora.id
        "‘I wanted my chalk,’ Cora says. ‘I was going to draw on a piece of paper, not on the path.’ She presses her lips together, then grins. ‘I saw a satchel and thought that meant I had brought everything out. That was quick, even for me.’ She says she can look for her own things with Anna later."
        "Cora explained why she was eager to find her chalk."
        :after #("notice-cora")
        :pattern "ask ?thing about the morning")

      (Beat "anna-cloth" "anna-cloth" anna.id
        "Anna pinches her sleeve to show the cloth between finger and thumb. ‘I like an edge that stays neat when you carry something,’ she says. ‘The gray trim and the tan cloth meet at a seam. It takes a little care to see how they join.’ She lets go of her sleeve and gives you a warm smile."
        "Anna showed how she looks at a cloth edge."
        :after #("hear-anna")
        :pattern "ask ?thing about the cloth")

      (Beat "em-sound" "em-sound" em.id
        "Em remembers a soft sound on the paving, not a loud bang. ‘I was looking along the row, and I heard Anna call Cora just before it. The sound made me turn my head.’ They pause. ‘A sound can tell you when to look. It can't tell you what was in a bag, no matter how much you want it to.’"
        "Em described the sound and when they heard it."
        :after #("ask-em")
        :pattern "ask ?thing about the sound")

      (Beat "cora-guess" "cora-guess" cora.id
        "Cora holds up two fingers. ‘Two tan satchels with gray edges. I only thought about one of them.’ She drops one finger and laughs at herself. ‘I didn't mean to take Anna's. I just wanted mine to be here.’ Her voice is quieter when she adds that she is glad they stopped to find out whose bag it was."
        "Cora explained the mistake behind her first claim."
        :after #("test-color")
        :pattern "ask ?thing about the guess")

      (Beat "anna-board" "anna-board" anna.id
        "Anna points out the small board beside the path. ‘I brought it out for the strip I wanted to show Cora. It's wide enough for a little work, though I wouldn't balance a great pile on it.’ She runs a hand along its edge. ‘Sometimes having a clear place to set something makes it easier for everyone to see.’"
        "Anna explained why she brought the board outside."
        :after #("offer-tests")
        :pattern "ask ?thing about the board")
      )
    :rooms [row.id "stone-arch" home.id]
    :closed [home.id]
    :cast {anna.id row.id cora.id row.id em.id row.id}
    :props {satchel.id patch patch row.id board row.id strip None}
    :local {patch (Entity "feature" "the curb patch" #("patch")
                    "A clear patch of paving beside the curb.")
            board (Entity "feature" "the small board" #("board")
                    "A small board with a flat top, set beside the path.")
            strip (Entity "feature" "the woven strip" #("strip")
                    "A short strip of red and yellow weaving.")}
    :details {satchel.id "A small tan cloth satchel with gray trim and plain sides."
              row.id "Pear Tree Row has paving, a low curb and room to stand beside the path."}
    :aliases {anna.id #("anna")
              cora.id #("cora")
              em.id #("em")
              satchel.id #("satchel")}
    :fixtures [satchel.id patch board strip]
    :open-holders {patch "on" board "on"}
    :answers {"where is annas satchel" satchel-place
              "what did the color test show" color-result
              "what has anna chosen" chosen-test
              "what did em see" em-memory
              "what is inside the satchel" inside-answer
              "what does cora think" cora-view}
    :village v))

(setv common
  #("call cora over to the satchel"
    "where is annas satchel"
    "hear cora name the color"
    "hear anna describe her satchel"
    "ask em what they saw"
    "compare the edge with cora"
    "what did the color test show"
    "weigh the choices with anna"))

(setv walkthroughs
  {"seam-end"
   (+ common #("choose the inside test with anna"
               "name the hidden things with anna"
               "where is annas satchel"
               "rest the satchel with anna"
               "where is annas satchel"
               "open the satchel with anna"
               "what is inside the satchel"
               "settle the inside test with cora"))
   "time-end"
   (+ common #("choose the timing test with anna"
               "trace the steps with cora"
               "recall the hand with em"
               "where is annas satchel"
               "lift the satchel with anna"
               "where is annas satchel"
               "what did em see"
               "settle the timing test with em"))})

(setv optional-walkthroughs
  {"seam-end"
   (+ common #("ask cora about the morning"
               "ask anna about the cloth"
               "ask em about the sound"
               "ask cora about the guess"
               "ask anna about the board"
               "choose the inside test with anna"
               "name the hidden things with anna"
               "where is annas satchel"
               "rest the satchel with anna"
               "where is annas satchel"
               "open the satchel with anna"
               "what does cora think"
               "settle the inside test with cora"))
   "time-end"
   (+ common #("ask cora about the morning"
               "ask anna about the cloth"
               "ask em about the sound"
               "ask cora about the guess"
               "ask anna about the board"
               "choose the timing test with anna"
               "trace the steps with cora"
               "recall the hand with em"
               "where is annas satchel"
               "lift the satchel with anna"
               "where is annas satchel"
               "what is inside the satchel"
               "settle the timing test with em"))})
