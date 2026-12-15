"Ray and Tom find a better way to count a round on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "ray-soto-pocket-tin")
      ray (v.fact "ray-soto")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive")
      ray-pronoun (get ray.fields "pronouns")
      tom-pronoun (get tom.fields "pronouns")
      home-access (get home.fields "access")
      road-access (road.attribute "access")
      board "tin-round-board"
      mat "tin-round-mat"
      end "tin-round-bare-end"
      blue "tin-round-blue-counter"
      red "tin-round-red-counter")

(assert (= (tin.one "owner") ray.id))
(assert (tin.allowed? "shift" ray.id))
(assert (= (tin.attribute "base") "tin"))
(assert (and (= home-access "family") (= road-access "open")
             (= (home.one "street") road.id)))
(assert (and (= ray-pronoun "he") (= tom-pronoun "he")
             (in ray.id (tom.targets "child"))))

(setv entry-room road.id
      anchor-facts #("ray-soto-pocket-tin" "ray-soto" "tom-soto"
                     "maplefold-21-maple-drive" "maple-drive"))

(defn tin-place [w]
  (at-item w tin.id))

(defn blue-place [w]
  (at-item w blue))

(defn red-place [w]
  (at-item w red))

(defn rule-state [w]
  (cond
    (in "choose-mat" w.story)
      "The final round counts counters resting on the mat. A counter on the bare end does not count."
    (in "choose-touch" w.story)
      "The final round counts each counter that reaches the tin once, no matter how many sounds it makes."
    (in "settle-terms" w.story)
      "Ray and Tom have agreed to play either the mat rule or the touch rule. They have not chosen one yet."
    (in "change-mind" w.story)
      "Tom no longer wants to count every sound as a separate counter. The final rule is not settled."
    True
      "Tom counted each sound in the earlier round. Ray says that was not the same as counting counters."))

(defn score-state [w]
  (cond
    (in "mat-red" w.story)
      "In the final round, blue rests on the mat and red rests on the bare end. Under the mat rule, Ray has one and Tom has none."
    (in "mat-blue" w.story)
      "Ray's blue counter rests on the mat. Tom has not made his final slide yet."
    (in "touch-red" w.story)
      "In the final round, both counters reached the tin. Under the touch rule, Ray has one and Tom has one."
    (in "touch-blue" w.story)
      "Ray's blue counter reached the tin. Tom has not made his final slide yet."
    (or (in "choose-mat" w.story) (in "choose-touch" w.story))
      "The final rule is chosen, but neither player has made a final slide."
    True
      "In the earlier round Tom counted two sounds for Ray's blue counter and one for his red counter. Ray questions what those numbers count."))

(defn tom-state [w]
  (cond
    (in "change-mind" w.story)
      "Tom saw one blue counter make two sounds. He changed his mind about treating each sound as a separate counter."
    (in "test-blue" w.story)
      "Tom has heard one blue counter make two sounds in the test. He has not yet said what he makes of it."
    (in "hear-count" w.story)
      "Tom thought the sounds would be an easy way to count. Ray has asked him to test that thought."
    True
      "Tom has called the earlier score, but he has not yet explained his count."))

(setv story-type
  (connected-story
    "Two Taps from Ray's Tin"
    road.id
    "‘Two to one!’ Tom calls. Ray holds up one blue counter. ‘But I only had one!’ His cream pocket tin gives a little clink in his other hand. On Maple Drive, the two have been sliding counters at the tin, and their final round is still to come. Tom counted sounds; Ray thought they were counting counters. Both want you to help them settle it."
    "Help Ray and Tom find a rule, then play their final round."
    {"mat-end" #("mat-round" "The blue counter stays on the mat and the red counter stays on the bare end.")
     "touch-end" #("touch-round" "Both counters stay on the lid of Ray's tin.")}
    #(
      (Beat "hear-count" "hear-count" tom.id
        "Tom points at the two counters on the little board. ‘Blue went clink clink, and red went clink. Two to one.’ Ray shakes his head. In the earlier round his blue counter hit the tin, turned, and hit it again. Tom had expected each sound to mean another counter. ‘Can we make it happen again?’ Ray asks you. Tom folds his arms, but nods."
        "Tom's count treated two sounds as two counters."
        :pattern "hear the count from ?thing")

      (Beat "set-tin" "set-tin" ray.id
        "Ray opens his hand to show you his cream tin. Its oval lid is plain and its edge is round. ‘I brought it from my shelf for the game,’ he says. He sets it on the board, between the mat and the bare end. ‘You can slide it where we agree to play, but I want it back afterward.’ Tom steadies the board with one finger."
        "Ray set his tin on the board and offered to let you slide it for the game."
        :after #("hear-count")
        :reveal #(#(tin.id board))
        :pattern "ask ?thing to set out the tin")

      (Beat "test-blue" "test-blue" blue
        "With Ray's nod, you slide the blue counter against the tin and give it a second little tap. Clink, clink. You lift the counter onto the lid so that both players can see it. Tom starts to hold up two fingers, then stops. Ray holds up one. The light catches the single blue counter; there isn't a second one on the lid."
        "One blue counter made two sounds and came to rest on the tin."
        :after #("set-tin")
        :reveal #(#(blue tin.id))
        :pattern "tap ?thing twice")

      (Beat "reset-blue" "reset-blue" blue
        "Ray asks you to bring the blue counter back to the board. You slide it off the lid and set it beside the red counter. The tin gives one more small sound, and Tom grins. ‘I'm not counting that one,’ he says. Ray grins back, though he keeps a finger beside the blue counter as if to make quite sure there is only one."
        "The blue counter returned to the board for the final round."
        :after #("test-blue")
        :reveal #(#(blue board))
        :pattern "reset ?thing for the round")

      (Beat "change-mind" "change-mind" tom.id
        "‘All right,’ says Tom. ‘I thought a sound meant a counter. I heard two, but I saw your hand move only one.’ He straightens the two fingers he nearly used for the score and holds up one instead. Ray's shoulders drop. Tom still likes a game with a clear number at the end; he just doesn't want that number to come from the wrong thing."
        "Tom changed his mind after seeing one counter make two sounds."
        :after #("test-blue" "reset-blue")
        :pattern "ask ?thing what he learned")

      (Beat "offer-rules" "offer-rules" ray.id
        "Ray points first to the mat and then to the tin. ‘We could count where a counter stops. One point if it stays on the mat.’ He considers the tin. ‘Or count one point when a counter reaches it, even if it taps twice.’ Tom asks whether both players would use the same rule. ‘Of course,’ Ray says. ‘And only one counter each.’"
        "Ray offered a landing rule and a rule for reaching the tin."
        :after #("change-mind")
        :pattern "ask ?thing for two rules")

      (Beat "settle-terms" "settle-terms" tom.id
        "Tom runs a finger along the board. ‘One slide each, then. No extra point for an extra sound.’ Ray agrees. For the landing game they want the tin on the mat; for the touching game they want it at the bare end. Tom asks you to choose which game they will play and slide the tin into place afterward. Neither counter has moved for the final round yet."
        "Both players agreed on one slide each and offered the visitor the choice of rule."
        :after #("offer-rules")
        :pattern "settle the terms with ?thing")

      (Beat "choose-mat" "choose-mat" ray.id
        "‘The mat game,’ you say. Ray presses his palm flat beside it, measuring the space with his eyes. ‘A counter has to stay on the mat to count. Even a lovely loud clink won't help if it rolls off.’ Tom laughs and agrees to go second. The tin is still in the middle of the board; Ray asks you to slide it onto the mat."
        "The players chose to count counters resting on the mat."
        :after #("settle-terms") :group "final-rule"
        :pattern "agree with ?thing on the mat rule")

      (Beat "mat-tin" "mat-tin" tin.id
        "You slide the tin onto the mat, leaving room in front of its rounded edge. The mat catches a little at its base, so you ease it along rather than lift it away. Ray watches closely, then says, ‘That's good. Leave the lid shut.’ Tom points to the bare end of the board. A counter resting there will be outside the mat."
        "The visitor slid Ray's tin onto the mat."
        :after #("choose-mat")
        :reveal #(#(tin.id mat))
        :pattern "slide ?thing onto the mat")

      (Beat "mat-blue" "mat-blue" ray.id
        "Ray crouches and gives the blue counter a careful push. It slides across the board, touches the tin with one small clink, and stops on the mat. He keeps his hands back so you and Tom can see the space around it. ‘One counter on the mat,’ Tom says. Ray smiles, but waits for Tom's turn before calling the round."
        "Ray's blue counter came to rest on the mat."
        :after #("mat-tin")
        :reveal #(#(blue mat))
        :pattern "start the mat slide with ?thing")

      (Beat "mat-red" "mat-red" tom.id
        "Tom sends the red counter toward the mat. It turns at the edge, brushes past the tin, and comes to rest on the bare end instead. ‘I heard that!’ he says, then catches himself. Ray points to the red counter, not the tin. Tom leans closer. ‘Bare board. So mine doesn't count.’ He leaves it there, and the blue counter stays on the mat."
        "Tom's red counter stopped on the bare end, outside the mat."
        :after #("mat-blue")
        :reveal #(#(red end))
        :pattern "send the mat counter with ?thing")

      (Beat "mat-end" "mat-end" ray.id
        "Ray checks both resting places before he speaks. ‘One on the mat for me, none for you.’ Tom gives him a little bow. ‘A very quiet win, as it happens.’ Ray laughs and points out that his counter did clink. Neither sound changed the score. For now he leaves his tin on the mat, with the blue counter beside it and the red one on the bare end."
        "Ray won the mat round by one counter."
        :after #("mat-red")
        :pattern "finish the mat round with ?thing")

      (Beat "choose-touch" "choose-touch" ray.id
        "‘The tin game,’ you say. Ray taps the board beside the bare end. ‘One point when a counter reaches the tin. Two sounds from that counter are still just one point.’ Tom agrees and says he will go second. The tin is still in the middle of the board. Ray asks you to slide it to the bare end before either player takes a turn."
        "The players chose to count each counter that reaches the tin once."
        :after #("settle-terms") :group "final-rule"
        :pattern "agree with ?thing on the touch rule")

      (Beat "touch-tin" "touch-tin" tin.id
        "You slide Ray's tin to the bare end of the board. Its rounded edge faces the two counters, and the plain lid gives the players a place to set each counter after it reaches the target. Ray watches until you let go. ‘There,’ he says. Tom gives the board a gentle press with his palm; the tin stays where you put it."
        "The visitor slid Ray's tin to the bare end of the board."
        :after #("choose-touch")
        :reveal #(#(tin.id end))
        :pattern "slide ?thing to the bare end")

      (Beat "touch-blue" "touch-blue" ray.id
        "Ray pushes the blue counter down the board. It reaches the tin with a bright clink, turns, and gives a second, softer tap. Tom opens his mouth, then holds up one finger. ‘One counter reached it.’ Ray sets blue on the lid to show that its turn is done. He looks at you with a quick smile while Tom gets ready to slide red."
        "Ray's blue counter reached the tin and was set on its lid."
        :after #("touch-tin")
        :reveal #(#(blue tin.id))
        :pattern "start the tin slide with ?thing")

      (Beat "touch-red" "touch-red" tom.id
        "Tom gives the red counter a push. It travels a little slower than Ray's, but its edge touches the tin with a soft tick. ‘That's enough,’ Ray says. Tom sets red on the lid beside blue. There is room for both. He holds up one finger for his counter and one for Ray's, keeping his hands apart so no one takes the two fingers for two sounds."
        "Tom's red counter reached the tin and was set beside blue."
        :after #("touch-blue")
        :reveal #(#(red tin.id))
        :pattern "send the tin counter with ?thing")

      (Beat "touch-end" "touch-end" tom.id
        "Tom looks at the pair of counters on the lid. ‘One each. A tie.’ Ray gives the tin a careful little bow, and Tom returns it. ‘Next time,’ Ray says, ‘you can listen for the clink. Just let me see the counters too.’ Tom laughs. The tin remains at the bare end, with red and blue resting together on its plain lid."
        "Ray and Tom tied the round under the touch rule."
        :after #("touch-red")
        :pattern "finish the tin round with ?thing")

      (Beat "ray-wish" "ray-wish" ray.id
        "Ray turns the blue counter over between a finger and thumb. ‘I don't mind losing,’ he says. ‘I mind when I can't tell what I did to get a point.’ In the earlier round he thought he had made one good slide, not two. He wants the final number to tell him something he can see, so that he can try again another day."
        "Ray wanted the score to show something he could see."
        :after #("hear-count")
        :pattern "ask ?thing why the count matters")

      (Beat "tom-sounds" "tom-sounds" tom.id
        "‘At first I liked counting sounds,’ Tom says. ‘I could listen while I watched the counters move. I thought it would be quicker than peering at each one.’ He gives a short laugh. ‘Quick isn't much use if I count one counter twice.’ He remembers the earlier sounds clearly; he does not claim that each clink came from a different counter."
        "Tom explained why he first counted sounds."
        :after #("hear-count")
        :pattern "ask ?thing why he counted sounds")

      (Beat "ray-tin" "ray-tin" ray.id
        "Ray says he keeps the tin on a shelf at home when he isn't using it. He brought it outside because its lid makes a good clear sound when a counter reaches it. He likes its plain cream face too. ‘I can see both counters against it,’ he says. The tin is his, and he wants it back after the game."
        "Ray explained why he brought his own tin."
        :after #("set-tin")
        :pattern "ask ?thing about his tin")

      (Beat "tom-measure" "tom-measure" tom.id
        "Tom spreads his hands a little way apart. ‘At work I measure cloth. If I want its length, I don't count the times the end moves while I hold it.’ He smiles at Ray. ‘That sounds obvious when I say it like that.’ Ray says a counter is not a piece of cloth. ‘True,’ Tom replies, ‘but it can still fool me.’"
        "Tom compared the count with measuring cloth."
        :after #("change-mind")
        :pattern "ask ?thing about measuring")

      (Beat "ray-difference" "ray-difference" ray.id
        "Ray traces a line in the air above the board. ‘For the mat game, look where the counter stops. For the tin game, look to see if it reaches the tin.’ He makes a little turn with his finger. A counter might touch the tin and then stop off the mat, he explains, so the same slide need not count for the same point in both games."
        "Ray explained how the two proposed rules can count a slide differently."
        :after #("settle-terms")
        :pattern "ask ?thing how the rules differ")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ray.id road.id tom.id road.id}
    :props {tin.id ray.id
            board road.id
            mat board
            end board
            blue board
            red board}
    :local {board (Entity "feature" "the game board" #("board")
                    "A small board has a mat at one end and a bare space at the other.")
            mat (Entity "feature" "the mat" #("mat")
                  "A small mat rests on the game board.")
            end (Entity "feature" "the bare end" #("bare end")
                  "The bare end is the part of the board beyond the mat.")
            blue (Entity "feature" "the blue counter" #("blue counter" "blue")
                   "A single blue counter belongs to this game.")
            red (Entity "feature" "the red counter" #("red counter" "red")
                  "A single red counter belongs to this game.")}
    :fixtures [tin.id board mat end blue red]
    :open-holders {board "on" mat "on" end "on" tin.id "on"}
    :aliases {ray.id #("ray") tom.id #("tom") tin.id #("tin" "pocket tin")}
    :answers {"where is rays pocket tin" tin-place
              "where is the blue counter" blue-place
              "where is the red counter" red-place
              "what is the final rule" rule-state
              "what is the score" score-state
              "what did tom learn" tom-state}
    :village v))

(setv common
  #("hear the count from tom"
    "where is rays pocket tin"
    "ask ray to set out the tin"
    "where is rays pocket tin"
    "where is the blue counter"
    "tap blue counter twice"
    "where is the blue counter"
    "where is the blue counter"
    "reset blue counter for the round"
    "where is the blue counter"
    "ask tom what he learned"
    "ask ray for two rules"
    "settle the terms with tom"))

(setv mat-route
  #("agree with ray on the mat rule"
    "where is rays pocket tin"
    "slide tin onto the mat"
    "where is rays pocket tin"
    "where is the blue counter"
    "start the mat slide with ray"
    "where is the blue counter"
    "where is the red counter"
    "send the mat counter with tom"
    "where is the red counter"
    "finish the mat round with ray"))

(setv touch-route
  #("agree with ray on the touch rule"
    "where is rays pocket tin"
    "slide tin to the bare end"
    "where is rays pocket tin"
    "where is the blue counter"
    "start the tin slide with ray"
    "where is the blue counter"
    "where is the red counter"
    "send the tin counter with tom"
    "where is the red counter"
    "finish the tin round with tom"))

(setv walkthroughs
  {"mat-end" (+ common mat-route)
   "touch-end" (+ common touch-route)})

(setv long-common
  #("hear the count from tom"
    "ask ray why the count matters"
    "ask tom why he counted sounds"
    "where is rays pocket tin"
    "ask ray to set out the tin"
    "where is rays pocket tin"
    "ask ray about his tin"
    "where is the blue counter"
    "tap blue counter twice"
    "where is the blue counter"
    "what did tom learn"
    "where is the blue counter"
    "reset blue counter for the round"
    "where is the blue counter"
    "ask tom what he learned"
    "ask tom about measuring"
    "ask ray for two rules"
    "settle the terms with tom"
    "ask ray how the rules differ"
    "what is the final rule"))

(setv optional-walkthroughs
  {"mat-end" (+ long-common mat-route)
   "touch-end" (+ long-common touch-route)})
