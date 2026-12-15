"Tom's rain hat gives a listening game a nearly silent start."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "tom-gill-rain-hat")
      tom (v.fact "tom-gill")
      mara (v.fact "mara-gill")
      sam (v.fact "sam-flint")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      board "hat-round-board"
      near "hat-round-near-square"
      far "hat-round-far-square"
      marker "hat-round-marker"
      block "hat-round-block"
      mat "hat-round-mat")

(assert (= (hat.one "owner") tom.id))
(assert (and (hat.allowed? "shift" tom.id)
             (= (hat.attribute "base") "nylon")))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in sam.id (mara.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("tom-gill-rain-hat" "tom-gill" "mara-gill"
                     "sam-flint" "fernwick-25-school-brae" "school-brae"))

(defn hat-place [w]
  (at-item w hat.id))

(defn marker-place [w]
  (at-item w marker))

(defn listener [w]
  (cond
    (or (.get w.story "wear-end") (.get w.story "mat-end"))
      "The round is over. Sam was the caller and Tom was the listener for its second half."
    (.get w.story "change-roles")
      "Sam is the caller now. Tom is listening with his face turned away."
    True
      "Sam is the listener. They have turned away from the squares, so they can hear the action but cannot see it."))

(defn first-mistake [w]
  (cond
    (.get w.story "reset-marker")
      "Sam first moved the marker to the board, not the far square. The visitor returned it to the near square afterward."
    (.get w.story "silent-try")
      "Sam moved the marker to the board, not the far square. The silent hat gave them no clue which way to move."
    True
      "Sam has not yet tried the silent turn."))

(defn hat-plan [w]
  (cond
    (.get w.story "wear-hat")
      "Tom chose to wear his hat and put it on."
    (.get w.story "place-hat")
      "Tom chose the dry mat and placed his hat on it."
    (.get w.story "choose-wear")
      "Tom chose to wear his hat, but has not moved it yet."
    (.get w.story "choose-mat")
      "Tom chose the dry mat, but has not moved his hat yet."
    True
      "Tom has not chosen where his hat will finish."))

(defn signal [w]
  (cond
    (.get w.story "change-roles")
      "For the second half Sam calls the square aloud, and Tom listens."
    (.get w.story "agree-taps")
      "Two taps on the block mean the far square. Sam is listening for them."
    (.get w.story "silent-try")
      "The silent tip of the hat did not tell Sam where to move the marker."
    True
      "Tom has not yet tested his silent signal."))

(setv story-type
  (connected-story
    "The Hat That Said Nothing"
    street.id
    "A brown cap starts to slide across a board on School Brae. Tom catches its edge before it falls. ‘That was my signal,’ he says. Sam, facing away from the board, laughs: ‘It was a very quiet one.’ Mara steadies the board while Tom sets his rain hat back on it. Two paper squares and a wooden marker wait nearby. Tom wants Sam to find the right square by sound alone."
    "Help the players finish their listening round, then let Tom decide where his hat should go."
    {"wear-end" #("hat-on-tom" "Tom says very softly, ‘My hat is better at being quiet than I am.’")
     "mat-end" #("hat-on-mat" "Tom says very softly, ‘My hat is in the lead at sitting still.’")}
    #(
      (Beat "silent-try" "try-silent-turn" sam.id
        "Tom silently tips his hat toward the far square. Sam keeps their face turned away, listening hard. ‘I heard a boot,’ they say, and slide the marker from the near square onto the board. The hair above Tom's eyes rises. The board is not the far square. Sam turns back and sees the mistake; the marker stays where they put it, beside the hat."
        "Sam's silent turn failed; the marker is on the board."
        :reveal #(#(marker board))
        :pattern "try the silent turn with ?thing")

      (Beat "find-mistake" "find-missing-sound" tom.id
        "Tom points from the board to the far square. ‘I thought the hat would tell you,’ he says. He tips its edge again without moving it from the board. The light nylon makes no sound. Sam listens this time while watching, then shakes their head. ‘I guessed the boot was your clue. It was Mara's boot, wasn't it?’ Mara lifts one foot and grins."
        "Tom discovered why the silent signal failed."
        :after #("silent-try")
        :pattern "find the missing sound with ?thing")

      (Beat "reset-marker" "return-marker" marker
        "You slide the wooden marker off the board and back onto the near square. It makes a small scrape against the paper. Tom keeps his hand beside his hat so the marker cannot push it away. ‘That's where this half started,’ he says. Sam turns away again, leaving the far square behind them. This time they ask for a sound they can actually hear."
        "The visitor returned the marker to the near square."
        :after #("find-mistake")
        :reveal #(#(marker near))
        :pattern "slide ?thing back to the near square")

      (Beat "agree-taps" "agree-on-taps" mara.id
        "Mara picks up the small block only long enough to tap it against the board, then leaves it in its place. ‘Two taps for the far square,’ she says. ‘One tap can mean stop.’ Tom repeats both sounds, slowly. Sam nods without turning around. ‘Give me a moment between them. I don't want to count your fingers as well.’ Mara offers you the first turn at tapping."
        "Mara and the players agreed on two taps for the far square."
        :after #("reset-marker")
        :pattern "settle the tapping clue with ?thing")

      (Beat "tap-far" "tap-far-clue" block
        "You tap the block twice against the board: knock, knock. Sam holds still through the gap, then reaches back and slides the marker from the near square to the far square. Tom watches the edge cross the paper. ‘That one worked,’ he says. Sam turns to check and gives the board a little bow. The hat has stayed exactly where Tom left it."
        "Sam followed two taps and moved the marker to the far square."
        :after #("agree-taps")
        :reveal #(#(marker far))
        :pattern "tap ?thing twice for the far square")

      (Beat "change-roles" "change-the-caller" sam.id
        "‘Half a round each,’ Sam says. They turn toward the board and offer Tom their place as listener. Tom steps around, faces away from the squares, and keeps his hands by his sides until he hears the clue. Sam is the caller now, not the listener. Mara stands where she can see both squares and asks you to watch the marker with her."
        "Sam became the caller and Tom became the listener."
        :after #("tap-far")
        :pattern "change the caller with ?thing")

      (Beat "hear-call" "hear-near-call" tom.id
        "Sam says, ‘Near square,’ in a clear, warm voice. Tom listens, then reaches back and moves the marker from the far square to the near one. He turns to check only after letting go. ‘I nearly waited for two taps,’ he admits. Sam taps their own forehead. ‘I nearly gave them. Calling is harder when you're used to listening.’ Mara laughs."
        "Tom followed Sam's call and moved the marker to the near square."
        :after #("change-roles")
        :reveal #(#(marker near))
        :pattern "hear the near call with ?thing")

      (Beat "consider-hat" "consider-hat-place" mara.id
        "A little breeze lifts the edge of the paper. Mara presses it flat and looks at Tom's hat on the board. ‘Will you wear it, or shall we make room for it on the dry mat?’ she asks. Tom wants another sound in the game, but he also wants his hat where he can find it afterward. Sam waits for him to decide; nobody moves the hat."
        "Mara offered Tom two places for his hat."
        :after #("hear-call")
        :pattern "consider the hat places with ?thing")

      (Beat "choose-wear" "choose-to-wear" tom.id
        "Tom touches his bare head. ‘I'll wear it. Then the board can be the noisy part, and I won't have to come back for my hat.’ Sam likes the idea of keeping the board clear for a final tap. Mara points out that the choice is Tom's. His hat is still on the board; he has not reached across to pick it up yet."
        "Tom chose to wear the hat, without moving it yet."
        :after #("consider-hat")
        :group "hat-place-choice"
        :pattern "choose to wear the hat with ?thing")

      (Beat "wear-hat" "wear-the-hat" tom.id
        "Tom lifts his own hat from the board and settles it on his head, with the round edge forward. The brown cap is light, and its gray trim sits just above his eyes. He gives his head a careful shake; the hat stays on. Sam taps the now clear board with one finger. The marker remains on the near square."
        "Tom moved his hat from the board onto his head."
        :after #("choose-wear")
        :reveal #(#(hat.id tom.id))
        :pattern "ask ?thing to wear his hat")

      (Beat "wear-tap" "test-the-clear-board" mara.id
        "Mara asks you for one tap on the clear board. The sound is sharper than the little scrape of the marker. Tom, listening again with his face away, keeps his hands still for the stop signal. ‘Good,’ Mara says. ‘One sound, no move.’ Sam looks pleased, though they hold up a finger to remind Mara that they still have a call to make."
        "Tom heard the stop tap and left the marker in place."
        :after #("wear-hat")
        :pattern "test the clear board with ?thing")

      (Beat "wear-call" "call-with-the-hat-on" sam.id
        "Sam calls, ‘Near square, stay there.’ Tom listens and keeps his hand off the marker. After a moment he turns and finds it still on the near square. ‘That was a call with no moving,’ he says. ‘I can do that one.’ Sam laughs and gives him a small bow. The board is clear, and the cap is on Tom's head."
        "Sam called for the marker to stay; Tom left it on the near square."
        :after #("wear-tap")
        :pattern "hear the staying call from ?thing")

      (Beat "wear-end" "finish-wearing" tom.id
        "Tom turns back to the others and touches the edge of his cap. He likes having it ready on his head; he can walk away without collecting it from the board. Sam gives the clear board one last gentle tap, and Mara holds the paper square until the sound has gone. Tom looks at the marker, then at Sam, with a quick smile."
        "The round ended with Tom wearing his hat."
        :after #("wear-call")
        :pattern "finish the wearing round with ?thing")

      (Beat "choose-mat" "choose-the-mat" tom.id
        "Tom looks at the dry mat beside the board. ‘There, please. I want to hear the board without my hat on my head, and I can still see where I've left it.’ Sam makes room beside the mat. Mara waits while Tom decides exactly where to set the cap. It remains on the board for now; choosing the mat has not moved it."
        "Tom chose the dry mat, without moving his hat yet."
        :after #("consider-hat")
        :group "hat-place-choice"
        :pattern "choose the dry mat with ?thing")

      (Beat "place-hat" "place-hat-on-mat" tom.id
        "Tom lifts his own hat from the board and lays it on the dry mat, with its round edge toward him. The brown nylon lies flat; the gray trim makes a narrow line against the mat. ‘I can find it there,’ he says. Sam touches the clear board and looks toward the far square. The marker is still on the near square."
        "Tom moved his hat from the board onto the dry mat."
        :after #("choose-mat")
        :reveal #(#(hat.id mat))
        :pattern "ask ?thing to set his hat on the mat")

      (Beat "send-marker" "send-marker-far" marker
        "Sam calls, ‘Far square,’ while Tom faces away. At Sam's request, you slide the marker across to the far square, making the wood scrape softly. Tom listens to the whole sound and points toward it without turning. When he looks, the marker is where he pointed. ‘I could follow that,’ he says. Sam asks whether the scrape was enough of a clue on its own."
        "The visitor moved the marker to the far square for Tom to hear."
        :after #("place-hat")
        :reveal #(#(marker far))
        :pattern "slide ?thing across to the far square")

      (Beat "mat-call" "compare-the-scrape" sam.id
        "Sam rubs a finger along the edge of the board without moving the marker. The soft sound is like the scrape Tom just heard. ‘That could have come from either side,’ Tom says. Sam agrees; next time they would call the square as well. Mara likes that Tom could point to the sound, but she does not pretend the scrape gave him every answer."
        "Tom and Sam compared a scrape with a spoken clue."
        :after #("send-marker")
        :pattern "compare the scrape with ?thing")

      (Beat "mat-end" "finish-at-the-mat" tom.id
        "Tom stands beside the dry mat and looks down at his hat. He wants to leave it there for a little while, so the board is free and the cap is easy to see. The marker rests on the far square. Sam stops rubbing the board, and Mara lets the paper go. In the quiet, Tom looks from the cap to the others."
        "The round ended with Tom's hat on the dry mat."
        :after #("mat-call")
        :pattern "finish the mat round with ?thing")

      (Beat "remember-boot" "remember-the-boot" sam.id
        "Sam remembers the first turn. ‘I heard a boot and made a guess. I didn't know it was Mara's until Tom asked.’ They make a soft boot sound with their mouth, then shake their head at their own attempt. ‘That one might have been a small duck.’ The guess belonged to the earlier turn, before Sam had a clear clue."
        "Sam recalled the sound that led to their first guess."
        :after #("find-mistake")
        :pattern "remember the boot sound with ?thing")

      (Beat "hat-detail" "talk-about-nylon" tom.id
        "Tom says he likes his rain hat because it is light and easy to wear. He runs a finger through the air to show its round edge. ‘It's nylon, and it doesn't make much noise when I tip it. I know that now.’ The cap belongs to him; he brought it out for the game. He smiles at Sam rather than trying another silent signal."
        "Tom described his light nylon hat and its quiet edge."
        :after #("find-mistake")
        :pattern "talk about the nylon hat with ?thing")

      (Beat "remember-switch" "remember-changing-roles" mara.id
        "Mara says she liked the moment Sam became the caller. ‘Sam was waiting for a sound at first. Then they had to give Tom one instead.’ She makes a tiny pause between the words near and square, as Sam did. ‘I could see both ends of it from here.’ She is talking about the earlier change, not asking anyone to change places again."
        "Mara recalled the change from listener to caller."
        :after #("change-roles")
        :pattern "remember the role change with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id mara.id street.id sam.id street.id}
    :props {hat.id board
            board street.id
            near street.id
            far street.id
            marker near
            block street.id
            mat street.id}
    :local {
      board (Entity "feature" "the wooden board" #("board")
        "A low wooden board makes a clear sound when tapped.")
      near (Entity "feature" "the near square" #("near square")
        "A paper square on the paved street, close to the board.")
      far (Entity "feature" "the far square" #("far square")
        "A paper square a short reach from the near square.")
      marker (Entity "feature" "the wooden marker" #("marker")
        "A small wooden marker for the listening round.")
      block (Entity "feature" "the tapping block" #("block")
        "A small block of wood for making a clear tapping sound.")
      mat (Entity "feature" "the dry mat" #("mat")
        "A dry mat beside the board, with room for Tom's hat.")}
    :fixtures [hat.id board near far marker block mat]
    :open-holders {board "on" near "on" far "on" mat "on"}
    :aliases {tom.id #("tom") mara.id #("mara") sam.id #("sam")
              hat.id #("rain hat" "hat")}
    :answers {
      "where is toms rain hat" hat-place
      "where is the marker" marker-place
      "who is listening" listener
      "what was the first mistake" first-mistake
      "what is toms plan for the hat" hat-plan
      "what is the signal" signal}
    :village v))

(setv common-start
  #("try the silent turn with sam"
    "where is the marker"
    "what was the first mistake"
    "find the missing sound with tom"))

(setv common-rest
  #("where is the marker"
    "slide marker back to the near square"
    "where is the marker"
    "settle the tapping clue with mara"
    "what is the signal"
    "where is the marker"
    "tap block twice for the far square"
    "where is the marker"
    "who is listening"
    "change the caller with sam"
    "who is listening"
    "what is the signal"
    "where is the marker"
    "hear the near call with tom"
    "where is the marker"
    "consider the hat places with mara"
    "where is toms rain hat"
    "what is toms plan for the hat"))

(setv common (+ common-start common-rest))

(setv wear-route
  #("choose to wear the hat with tom"
    "what is toms plan for the hat"
    "where is toms rain hat"
    "ask tom to wear his hat"
    "where is toms rain hat"
    "what is toms plan for the hat"
    "test the clear board with mara"
    "hear the staying call from sam"
    "finish the wearing round with tom"))

(setv mat-route
  #("choose the dry mat with tom"
    "what is toms plan for the hat"
    "where is toms rain hat"
    "ask tom to set his hat on the mat"
    "where is toms rain hat"
    "what is toms plan for the hat"
    "where is the marker"
    "slide marker across to the far square"
    "where is the marker"
    "compare the scrape with sam"
    "finish the mat round with tom"))

(setv walkthroughs
  {"wear-end" (+ common wear-route)
   "mat-end" (+ common mat-route)})

(setv optional-walkthroughs
  {"wear-end" (+ common-start
                 #("remember the boot sound with sam"
                   "talk about the nylon hat with tom")
                 common-rest
                 #("remember the role change with mara")
                 wear-route)
   "mat-end" (+ common-start
                #("remember the boot sound with sam"
                  "talk about the nylon hat with tom")
                common-rest
                #("remember the role change with mara")
                mat-route)})
