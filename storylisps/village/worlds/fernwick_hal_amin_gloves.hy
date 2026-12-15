"Hal and Lena test a wet edge on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "hal-amin-gloves")
      hal (v.fact "hal-amin")
      lena (v.fact "lena-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      board "wet-edge-board"
      paper "wet-edge-paper"
      cloth "wet-edge-cloth"
      streak "wet-edge-streak"
      card "wet-edge-card"
      tray "wet-edge-tray"
      stand "wet-edge-stand")

(assert (and (= (get hal.fields "pronouns") "he")
             (= (get lena.fields "pronouns") "she")))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "green")))
(assert (and (= (gloves.one "owner") hal.id)
             (gloves.allowed? "shift" hal.id)
             (gloves.allowed? "lend" hal.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("hal-amin-gloves" "hal-amin" "lena-amin"
                     "fernwick-21-fern-road" "fern-road"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn streak-state [w]
  (cond
    (= (.get w.positions streak) board)
    "A narrow wet streak is visible on the paper. It is there to inspect now."
    (in "lift-cloth" w.story)
    "Lena wiped the narrow wet streak away when she lifted the cloth. You cannot inspect it now."
    True
    "There is no narrow wet streak to inspect yet."))

(defn test-state [w]
  (cond
    (in "compare" w.story)
    "The wet cloth left a streak; the dry card did not. The air was still moving during both tries."
    (in "control" w.story)
    "The wet cloth left a streak. Hal has pressed a dry card on the board, and no new streak became visible."
    (in "lift-cloth" w.story)
    "The cloth left a wet streak, which Lena wiped away. They have not tried the dry card yet."
    (in "try-corner" w.story)
    "The cloth touched the paper and a narrow wet streak became visible. They have not tried a dry card yet."
    True
    "Hal and Lena have not yet tested what made the edge dark."))

(defn plan-state [w]
  (cond
    (in "hang-gloves" w.story)
    "Hal chose the stand and hung his gloves over its rail."
    (in "rest-gloves" w.story)
    "Hal chose the tray and laid his gloves on it."
    (in "choose-stand" w.story)
    "Hal chose the stand. He has not hung his gloves there yet."
    (in "choose-tray" w.story)
    "Hal chose the tray. He has not laid his gloves there yet."
    (in "compare" w.story)
    "Hal is thinking about the dry tray and the stand. His gloves are still with him."
    True
    "Hal has not chosen a place for his gloves."))

(defn card-state [w]
  (if (in "control" w.story)
    "Hal pressed the dry card against the board. It is still on the board."
    "Hal has a dry card, but has not used it for a test."))

(setv story-type
  (connected-story
    "Hal's Gloves and the Vanishing Streak"
    road.id
    "A gust lifts the edge of Lena's paper on Fern Road. Hal reaches to steady it, then stops: a dark edge has become visible beside the fold. His green gloves are in his hand, ready for the cool walk ahead. Lena holds a cloth and looks from the paper to the sky. ‘Was that the wind?’ Hal asks. ‘Let's find out,’ says Lena."
    "Help Hal and Lena test the dark edge, then find a place for Hal's gloves."
    {"tray-end" #("gloves-on-tray"
                  "The gloves rest on the dry tray while the cloth hangs on the stand.")
     "stand-end" #("gloves-on-stand"
                   "The gloves hang on the stand while Lena keeps the cloth.")}

    #((Beat "hail-hal" "hail-hal" hal.id
       "Hal catches the paper before the corner can fold over. ‘I thought a gust did that,’ he says softly, pointing to the dark edge. ‘But I didn't see the edge before it moved.’ He keeps his green gloves in one hand. Lena has set a small board on the public path for her paper, and she wants to finish a drawing before they walk on."
       "Hal noticed the dark edge but did not see its cause."
       :pattern "ask ?thing about the dark edge")

      (Beat "hear-lena" "hear-lena" lena.id
       "‘The paper was flat a moment ago,’ Lena says. She wants a clean place to draw a small green tree, with room for a trunk at the bottom. The cloth in her hand has been used to wipe the board. ‘I thought it was dry enough. I could touch the corner again and see.’ Hal holds the board steady and asks you to watch the edge."
       "Lena suggested trying the cloth against the paper."
       :after #("hail-hal")
       :pattern "hear the idea from ?thing")

      (Beat "try-corner" "try-corner" lena.id
       "You point to a pale corner. Lena presses the folded cloth there. A narrow dark streak appears where its edge touches the paper. ‘Oh,’ she says. ‘I thought the cloth was dry.’ The wind lifts the other side of the paper, but that side has no new streak. Hal keeps his gloves clear as Lena leaves the cloth on the board for you to see."
       "The damp cloth touched the paper and left a visible streak."
       :after #("hear-lena")
       :reveal #(#(cloth board) #(streak board))
       :pattern "try the corner with ?thing")

      (Beat "trace-streak" "trace-streak" streak
       "You follow the dark line with a finger beside it, not through it. It begins exactly at the folded edge of the cloth and stops where the cloth stops. A little water shines there for a moment. Lena leans close. ‘That's the shape I made,’ she says. Hal looks at the other edge of the paper, which is still lifting in the breeze without making a matching line."
       "The visible streak matched the edge of Lena's cloth."
       :after #("try-corner")
       :pattern "trace ?thing with care")

      (Beat "lift-cloth" "lift-cloth" lena.id
       "Lena lifts the cloth and wipes the little streak with a dry fold of it. The shine is gone before you can look again. She holds the cloth away from Hal's gloves. ‘I was too quick to call it dry,’ she says, then points to the other side of the board. ‘Could we try something we know is dry, while the air is still moving?’"
       "Lena lifted the cloth and wiped away the brief streak."
       :after #("trace-streak")
       :reveal #(#(cloth lena.id) #(streak None))
       :pattern "lift the cloth with ?thing")

      (Beat "control" "make-control" hal.id
       "Hal takes a dry card from his pocket and presses its straight edge against the board and the paper. The card stays pale. The paper flutters again, but no new dark line appears along the card. He leaves it on the board so you can see the edge. ‘Same breeze, different thing touching the paper,’ he says. Lena nods, watching the corner."
       "The dry card made no new streak while the breeze continued."
       :after #("lift-cloth")
       :reveal #(#(card board))
       :pattern "test the dry card with ?thing")

      (Beat "compare" "compare-edges" lena.id
       "You ask Lena to compare the two edges. ‘The wet cloth made a line. The dry card didn't,’ she says. ‘The wind moved the paper both times.’ Hal smiles. ‘I thought the gust was to blame before I had much to go on.’ He wants his wool gloves ready for the walk, but not against the cloth. Lena points out a dry tray and a small standing rail nearby."
       "The wet cloth, rather than the breeze alone, explained the tested streak."
       :after #("control")
       :pattern "compare the edges with ?thing")

      (Beat "choose-tray" "choose-tray" hal.id
       "You suggest the dry tray. Hal turns it so its broad side faces him and considers the space. ‘I can lay the pair flat there while Lena draws,’ he says. ‘I'll still be able to see them.’ Lena likes having the board to herself. Hal agrees to use the tray, but keeps the gloves in his hand until he can set them down properly."
       "Hal chose the tray; he still holds the gloves."
       :after #("compare") :group "glove-place"
       :pattern "choose the tray with ?thing")

      (Beat "rest-gloves" "rest-gloves" hal.id
       "Hal opens his hand and lays the green gloves side by side on the dry tray. Their plain wool faces are visible, and neither glove touches Lena's cloth. ‘There,’ he says. Lena draws a small tree in the air with her finger, then stops herself from reaching for the paper until the cloth has a place of its own. Hal leaves the gloves on the tray."
       "Hal laid his gloves on the tray."
       :after #("choose-tray")
       :reveal #(#(gloves.id tray))
       :pattern "rest the gloves with ?thing")

      (Beat "hang-cloth" "hang-cloth" lena.id
       "Lena carries the cloth to the little standing rail and hangs it over the top. It stays there, clear of the tray. She gives the rail a small push and watches it settle. ‘Now I can use both hands for my drawing,’ she says. Hal points to the clear space beside her paper, and she puts a finger there to mark where her tree will go."
       "Lena hung the cloth on the stand."
       :after #("rest-gloves")
       :reveal #(#(cloth stand))
       :pattern "hang the cloth with ?thing")

      (Beat "tray-end" "finish-tray" hal.id
       "Lena begins her tree with a long line and gives it a second, shorter branch. Hal watches the tray while she works. A small breath of air lifts the paper again, and this time she holds its corner with her free hand. ‘A tree can have a crooked branch,’ she says. Hal laughs and leaves his gloves where he can see them."
       "Hal's gloves remain on the tray while Lena draws."
       :after #("hang-cloth")
       :pattern "leave the tray ready with ?thing")

      (Beat "choose-stand" "choose-stand" hal.id
       "You suggest the little standing rail instead. Hal measures the top with his hand. ‘The pair can hang there while Lena draws,’ he says. Lena likes that the tray will remain clear for her paper if she needs more space. Hal agrees to use the stand. He has not moved his gloves yet, and Lena still has the cloth in her hand."
       "Hal chose the stand; he still holds the gloves."
       :after #("compare") :group "glove-place"
       :pattern "choose the stand with ?thing")

      (Beat "hang-gloves" "hang-gloves" hal.id
       "Hal folds the green gloves over the top rail of the stand, one beside the other. They hang clear of the board and the cloth. Lena bends to see the fingers from below. ‘They look like two little hands waving,’ she says. Hal gives one glove a gentle touch; it stays on the rail. Lena keeps the damp cloth with her."
       "Hal hung his gloves on the stand."
       :after #("choose-stand")
       :reveal #(#(gloves.id stand))
       :pattern "hang the gloves with ?thing")

      (Beat "check-stand" "check-stand" lena.id
       "Lena walks around the stand and checks that she has room to draw without brushing it. The gloves hang still when she passes. She sets her elbow beside the paper and makes a long line in the air. ‘My tree can go here,’ she says. Hal watches her try the space, then moves the empty tray a little nearer without touching the gloves."
       "Lena checked her drawing space beside the stand."
       :after #("hang-gloves")
       :pattern "check the drawing space with ?thing")

      (Beat "stand-end" "finish-stand" hal.id
       "Lena starts her tree with a long trunk and adds a short branch. Hal watches from the other side of the stand. The paper lifts in the breeze, and she holds its corner with her free hand. ‘It's waving too,’ she says. Hal smiles at the gloves on the rail. He leaves them there while Lena adds a second branch."
       "Hal's gloves remain on the stand while Lena draws."
       :after #("check-stand")
       :pattern "leave the stand ready with ?thing")

      (Beat "wool-talk" "discuss-wool" hal.id
       "‘They're wool,’ Hal says when you ask about the green pair. ‘I brought them from the hook at home because my hands get cold on the walk.’ He turns his palm up. ‘I can move them myself. If you want to borrow them another time, ask me first.’ Lena says the green would be a good colour for the top of her tree."
       "Hal described his wool gloves and asked to be consulted about a loan."
       :after #("hail-hal")
       :pattern "ask ?thing about the wool")

      (Beat "tree-talk" "discuss-tree" lena.id
       "‘The trunk needs to fit under the branches,’ Lena says. She holds her hands apart to show you the size she has in mind. ‘Not a tiny tree. A tree you could stand under, if it were real.’ Hal asks whether it will have apples. ‘Maybe one,’ she says, ‘if I can make it look like an apple and not a red glove.’"
       "Lena described the tree she wants to draw."
       :after #("hear-lena")
       :pattern "ask ?thing about the tree")

      (Beat "wind-talk" "discuss-wind" hal.id
       "Hal looks up at the moving corner. ‘I saw it lift and thought the gust had something to do with the dark edge,’ he says. ‘I hadn't seen the cloth touch it then.’ He points out that a moving edge and a wet edge can happen at the same time. Lena gives the corner a light tap and lets it settle again."
       "Hal explained why he first thought the gust was the cause."
       :after #("hail-hal")
       :pattern "ask ?thing about the gust")

      (Beat "mistake-talk" "discuss-mistake" lena.id
       "‘I used the cloth on the board and thought it was dry enough for the paper,’ Lena says. ‘When I tried the corner, it made that narrow line.’ She holds two fingers a little way apart to show its width. Hal says he saw the shine when you ran your finger beside it. Lena smiles. ‘Next time I'll check the cloth before I put it near my drawing.’"
       "Lena described her mistaken guess about the cloth."
       :after #("trace-streak")
       :pattern "ask ?thing about her mistake")

      (Beat "card-touch" "feel-card" card
       "You touch the card away from the paper. Its surface feels dry, and its straight edge is easy to see against the board. Hal says he pressed that edge down during the second try. Lena puts her finger beside yours and compares its width with the space between her fingers. The card stays on the board when you take your hands away."
       "You felt the dry card used in the second try."
       :after #("control")
       :pattern "feel ?thing beside the paper")

      (Beat "stand-talk" "discuss-stand" hal.id
       "Hal shows you the small standing rail. ‘It has room across the top for a pair of gloves, or for Lena's cloth,’ he says. ‘The tray has a flat surface instead.’ He does not move either thing as he speaks. Lena says she can work beside the stand as long as she has space for her elbow. Hal asks her to show him if she needs more."
       "Hal described the stand and the tray."
       :after #("compare")
       :pattern "ask ?thing about the stand")

      (Beat "paper-talk" "discuss-paper" lena.id
       "Lena points to the wide part of her paper, away from the corner they tested. ‘There's room here for the tree,’ she says. ‘The line was over by the fold, not in the middle.’ She remembers how the wet shine looked before she wiped it. Hal offers to hold the paper if another gust comes; Lena says she wants to try holding it herself first."
       "Lena described the space left for her tree."
       :after #("lift-cloth")
       :pattern "ask ?thing about the paper"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {hal.id road.id lena.id road.id}
    :props {gloves.id hal.id
            board road.id
            paper board
            cloth lena.id
            streak None
            card hal.id
            tray road.id
            stand road.id}
    :local {board (Entity "feature" "the work board" #("board")
                    "A small board supports Lena's paper.")
            paper (Entity "feature" "Lena's paper" #("paper")
                    "A sheet of paper with a fold near one corner.")
            cloth (Entity "feature" "the folded cloth" #("cloth")
                    "A cloth Lena used to wipe the board.")
            streak (Entity "feature" "the wet streak" #("streak")
                    "A narrow line that shines beside the folded edge of the cloth.")
            card (Entity "feature" "the dry card" #("card")
                   "A pale card with a straight edge.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A flat, dry tray beside the board.")
            stand (Entity "feature" "the standing rail" #("stand" "rail")
                    "A small standing rail with room across its top.")}
    :details {gloves.id "Hal's green wool gloves are a plain pair."}
    :aliases {hal.id #("hal")
              lena.id #("lena")
              gloves.id #("gloves")}
    :fixtures [gloves.id board paper cloth streak card tray stand]
    :open-holders {board "on" tray "on" stand "on"}
    :answers {"where are hals gloves" gloves-place
              "where is the cloth" cloth-place
              "what happened to the streak" streak-state
              "what did the test show" test-state
              "what is hal planning" plan-state
              "what happened to the card" card-state}
    :village v))

(setv q "where are hals gloves"
      common #("ask hal about the dark edge"
               "hear the idea from lena"
               "where are hals gloves"
               "try the corner with lena"
               "where are hals gloves"
               "trace streak with care"
               "where are hals gloves"
               "lift the cloth with lena"
               "where are hals gloves"
               "test the dry card with hal"
               "where are hals gloves"
               "compare the edges with lena"))

(setv walkthroughs
  {"tray-end"
   (+ common
      #("choose the tray with hal"
        "where are hals gloves"
        "rest the gloves with hal"
        "where are hals gloves"
        "hang the cloth with lena"
        "where are hals gloves"
        "leave the tray ready with hal"))
   "stand-end"
   (+ common
      #("choose the stand with hal"
        "where are hals gloves"
        "hang the gloves with hal"
        "where are hals gloves"
        "check the drawing space with lena"
        "leave the stand ready with hal"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask hal about the wool"
        "ask lena about the tree"
        "ask hal about the gust"
        "ask lena about her mistake"
        "feel card beside the paper"
        "ask hal about the stand"
        "ask lena about the paper"
        "what happened to the streak"
        "what did the test show"
        "choose the tray with hal"
        "what is hal planning"
        "rest the gloves with hal"
        "where are hals gloves"
        "hang the cloth with lena"
        "where is the cloth"
        "leave the tray ready with hal"))
   "stand-end"
   (+ common
      #("ask hal about the wool"
        "ask lena about the tree"
        "ask hal about the gust"
        "ask lena about her mistake"
        "feel card beside the paper"
        "ask hal about the stand"
        "ask lena about the paper"
        "what happened to the card"
        "what did the test show"
        "choose the stand with hal"
        "what is hal planning"
        "hang the gloves with hal"
        "where are hals gloves"
        "check the drawing space with lena"
        "where is the cloth"
        "leave the stand ready with hal"))})
