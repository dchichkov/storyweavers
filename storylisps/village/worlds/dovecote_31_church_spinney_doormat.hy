"An interrupted game beside Emmett's doormat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-31-church-spinney-doormat")
      home (v.fact "dovecote-31-church-spinney")
      street (v.fact "church-spinney")
      emmett (v.fact "emmett-reed")
      tari (v.fact "tari-okoro")
      board "spinney-game-board"
      paper "spinney-game-paper-mat"
      counter "spinney-game-counter"
      sun "spinney-game-sun-square"
      shade "spinney-game-shade-square")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "face") "plain")
             (= (get mat.fields "portable") False)))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "dove-street" (street.targets "joins"))))
(assert (and (= (get emmett.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")
             (in tari.id (emmett.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("dovecote-31-church-spinney-doormat"
                     "dovecote-31-church-spinney"
                     "church-spinney"
                     "emmett-reed"
                     "tari-okoro"))

(defn counter-place [w]
  (if (in "uncover" w.story)
    (at-item w counter)
    "The counter is not visible. A paper mat covers the middle of the board."))

(defn paper-place [w]
  (at-item w paper))

(defn turn-state [w]
  (cond
    (in "shade-move" w.story)
      "Tari has started the fresh round by moving the counter to the shade square. Emmett is next."
    (in "sun-move" w.story)
      "Emmett's interrupted turn has been completed at the sun square. Tari is next."
    (in "choose-fresh" w.story)
      "Tari has chosen a fresh round, with herself first. The counter has not been moved for it yet."
    (in "choose-finish" w.story)
      "Tari has chosen to let Emmett finish his interrupted turn. The counter has not been moved yet."
    (in "agree-turn" w.story)
      "Emmett's turn was interrupted before the counter reached a square. Tari has not chosen how to resume."
    (in "tari-memory" w.story)
      "Tari thought Emmett's turn was over, but the two accounts have not yet been put together."
    True
      "The players have not yet worked out whose turn was interrupted."))

(defn joke-state [w]
  (cond
    (in "uncover" w.story)
      "Tari's paper mat has been lifted from the board. It hid the counter underneath."
    (in "tari-memory" w.story)
      "Tari says she covered the board as a joke after she thought Emmett had finished."
    (in "surprise" w.story)
      "Tari admits that the paper mat is her joke, but its underside is still hidden."
    True
      "A paper doormat is now on the board. Tari is trying not to smile."))

(defn choice-state [w]
  (cond
    (in "choose-finish" w.story)
      "Tari chose to let Emmett finish his turn at the sun square."
    (in "choose-fresh" w.story)
      "Tari chose to begin a fresh round, with her first move toward the shade square."
    (in "options" w.story)
      "Tari is thinking about either letting Emmett finish or starting a fresh round."
    True
      "Tari has not yet been asked how she wants to resume."))

(defn mat-state [w]
  (+ "The real doormat stays at 31 Church Spinney. "
     "It is a plain, tan coir mat for wiping shoes; the paper one is Tari's joke."))

(setv story-type
  (connected-story
    "Tari's Paper Doormat"
    street.id
    "A paper doormat is now in the middle of a game on Church Spinney. It says WIPE in large letters. Emmett looks closely at it, then at his empty hand. ‘My counter!’ Tari has both hands behind her back and is trying not to laugh. The real doormat is at Emmett's home; this small paper one is on a board outside."
    "Find the interrupted turn and help Tari decide how the game will resume."
    {"sun-end" #("turn-completed" "The counter stays on the sun square, ready for Tari's next turn.")
     "shade-end" #("fresh-round" "The counter stays on the shade square, ready for Emmett's turn.")}

    #((Beat "surprise" "hear-surprise" tari.id
       "Tari lets out the laugh she has been holding. ‘I made you a doormat for the game. It is much easier to carry than the real one.’ Emmett points at the empty space beside the paper. ‘Very kind. Where is the counter?’ Tari taps the edge of her paper with one finger. ‘I thought you had finished. That matters, doesn't it?’"
       "Tari admits making the paper mat."
       :pattern "ask ?thing about the surprise")

      (Beat "emmett-memory" "hear-interruption" emmett.id
       "Emmett holds his hand over the board without touching it. ‘I was reaching for the sun square. Then Tari said my shoes needed wiping, and I turned to see what she meant.’ He smiles despite himself. ‘When I looked back, there was a doormat in my way. I hadn't put the counter on the sun square.’"
       "Emmett recalls reaching for the sun square."
       :after #("surprise")
       :pattern "ask ?thing what stopped him")

      (Beat "tari-memory" "hear-mistake" tari.id
       "‘I saw your hand come back,’ Tari says. ‘I thought that meant you had put the counter down and finished.’ She had laid her paper over the middle of the board, expecting him to find the joke when her turn began. Emmett shakes his head. ‘My hand came back because you called me.’ Tari looks at the paper."
       "Tari explains why she thought Emmett had finished."
       :after #("emmett-memory")
       :pattern "ask ?thing what she thought")

      (Beat "uncover" "lift-paper" paper
       "You lift the paper doormat by one corner and set it on the paving beside the board. Underneath, the single counter is still in the middle. Tari's smile changes; her mouth opens in a small, surprised circle. Emmett leans closer. The paper makes a dry sound as the breeze lifts its edge, but it stays beside the board."
       "The paper doormat is lifted, revealing the counter."
       :after #("tari-memory")
       :reveal #(#(paper street.id))
       :pattern "lift ?thing from the board")

      (Beat "trace" "trace-reach" emmett.id
       "You ask Emmett to show you the reach again. He holds a finger above the counter and moves it toward the sun square, stopping short. ‘That was where I meant to go. I turned before I got there.’ The counter itself stays in the middle. Tari follows his finger with her eyes and tries the same reach without touching anything."
       "Emmett shows where his interrupted reach was going."
       :after #("uncover")
       :pattern "trace the reach with ?thing")

      (Beat "agree-turn" "reconstruct-turn" tari.id
       "Tari puts her hands on her knees and looks from the counter to Emmett. ‘I saw the hand come back, not the counter arrive. I was wrong.’ Emmett nods. The counter under the paper and his account agree: he was still in the middle of his turn. ‘Then you get to decide what we do now,’ he tells Tari."
       "Tari accepts that Emmett's turn was interrupted."
       :after #("trace")
       :pattern "piece the turn together with ?thing")

      (Beat "options" "hear-options" tari.id
       "‘We could let Emmett finish at the sun square,’ Tari says. ‘Or we could start a fresh round, and I could go first toward the shade square.’ Emmett is willing to do either. He wants to play, not win an argument about a joke. Tari asks what you would suggest, though she will make the choice herself."
       "Tari offers two ways to resume."
       :after #("agree-turn")
       :pattern "discuss the next move with ?thing")

      (Beat "choose-finish" "choose-finish" tari.id
       "You suggest letting Emmett finish. Tari considers the two squares, then nods. ‘Yes. I stopped his hand, so let's give that turn back.’ Emmett holds his finger above the sun square, ready to show you where he meant to put the counter. Tari has made her choice, but the counter is still in the middle of the board."
       "Tari chooses to let Emmett finish."
       :after #("options") :group "resume-choice"
       :pattern "suggest finishing the turn to ?thing")

      (Beat "sun-move" "slide-sun" counter
       "Following Emmett's pointing finger, you slide the counter off the board and onto the sun square. It makes a little scrape against the paper square and comes to rest near the middle. ‘There,’ Emmett says. ‘That's the move I was trying to make.’ Tari watches the counter settle, then draws her hand back to give him room."
       "The counter moves to the sun square."
       :after #("choose-finish")
       :reveal #(#(counter sun))
       :pattern "slide ?thing onto sun")

      (Beat "sun-watch" "watch-finish" emmett.id
       "Emmett bends close to the sun square. ‘It counts,’ he says, with a quick smile. ‘You put it just where I pointed.’ He offers Tari the next turn. She rests a finger beside the counter without moving it. ‘I was going to claim that turn much too soon,’ she says. ‘Now I can have it without taking yours.’"
       "Emmett accepts the completed move and offers Tari her turn."
       :after #("sun-move")
       :pattern "watch the finished turn with ?thing")

      (Beat "sun-end" "end-finish" tari.id
       "Tari lifts her finger again, leaving the counter on the sun square. ‘I'll think about my turn while you have a proper look at my doormat,’ she says. Emmett picks up a corner of the paper and lets it fall. ‘Very useful for the boots of a tiny animal.’ Tari laughs, and the counter remains where you placed it."
       "Tari has the next turn; the counter remains on sun."
       :after #("sun-watch")
       :pattern "leave the next turn with ?thing")

      (Beat "choose-fresh" "choose-fresh" tari.id
       "You suggest a fresh round. Tari thinks for a moment, then points toward the shade square. ‘I'd like that. I'll go first, if Emmett doesn't mind.’ He shakes his head. ‘A new game it is.’ Tari has chosen, but neither of them has touched the counter. It remains in the middle until the first move is made."
       "Tari chooses a fresh round with herself first."
       :after #("options") :group "resume-choice"
       :pattern "suggest a fresh round to ?thing")

      (Beat "shade-move" "roll-shade" counter
       "Tari points to the shade square. You roll the counter gently off the board toward it, and Tari catches it with one finger before it can go past. She sets it on the shade square. ‘My first move,’ she says. Emmett watches the counter settle. The paper mat lies beside the board, no longer hiding anything."
       "The counter moves to the shade square."
       :after #("choose-fresh")
       :reveal #(#(counter shade))
       :pattern "roll ?thing onto shade")

      (Beat "shade-watch" "watch-restart" tari.id
       "Tari takes her finger off the counter and shows Emmett the shade square. ‘I nearly let it roll right past,’ she says. ‘That would have been a fine start.’ Emmett leans down to see that it rests on the square. He grins. ‘I can reach the sun from there. Not until my turn, though.’"
       "Tari completes her first move in the fresh round."
       :after #("shade-move")
       :pattern "watch the fresh round with ?thing")

      (Beat "shade-end" "end-fresh" emmett.id
       "Emmett holds his hand over the board, then folds it behind his back. ‘I'll wait a moment before I reach,’ he says. Tari puts the paper doormat flat with the side of her boot. ‘I'm not hiding it again. Well, not this minute.’ Emmett laughs. The counter stays on the shade square for his turn."
       "Emmett has the next turn; the counter remains on shade."
       :after #("shade-watch")
       :pattern "leave the new turn with ?thing")

      (Beat "real-mat" "hear-real-mat" emmett.id
       "‘Mine is coir,’ Emmett says. ‘Tan, plain on top, and just the thing for wiping my boots.’ He makes an oval with his hands. ‘I saw it at home before I came out. Tari's paper is a good deal smaller, and I don't think it would last one wet boot.’ He looks at her with an almost straight face."
       "Emmett describes his real doormat."
       :pattern "ask ?thing about his doormat")

      (Beat "clay" "hear-clay" tari.id
       "Tari rubs a thumb over her fingers. ‘At the kiln I wipe clay away before it dries where I don't want it. A mat has a different job, but I still notice what a surface is made for.’ She gives Emmett a sideways look. ‘Paper is made for writing WIPE on. I didn't say it was made for boots.’"
       "Tari explains why the paper doormat makes her laugh."
       :pattern "ask ?thing about wiping clay")

      (Beat "counter-story" "hear-counter" emmett.id
       "‘We use one counter for both players,’ Emmett says. ‘On your turn, you move it to a square. It is a small game, so we can talk while we play.’ He opens his hand to show how little room the counter needs. ‘That also makes it easy for Tari to cover it with a very small doormat.’"
       "Emmett explains the shared counter."
       :pattern "ask ?thing about the counter")

      (Beat "paper-story" "hear-paper" tari.id
       "Tari folds her arms, looking pleased and a little shy. ‘I wrote WIPE in big letters, then laid the paper over the counter on the board. I wanted Emmett to see it when he looked back.’ She laughs softly. ‘I thought the surprise would be the doormat. I didn't mean to lose the turn as well.’"
       "Tari describes how she covered the counter."
       :after #("uncover")
       :pattern "ask ?thing how she hid it")

      (Beat "squares" "hear-squares" emmett.id
       "Emmett points out the two paper squares beside the board. ‘Sun on one side, shade on the other. We take turns moving the counter, and we choose where it goes.’ He squints at the shade square. ‘Tari drew that one. She says it looks cool even on a warm day.’ Tari says that is exactly what she meant."
       "Emmett describes the two squares."
       :pattern "ask ?thing about the squares")

      (Beat "game-story" "hear-game" tari.id
       "‘There aren't any numbers to add,’ Tari says. ‘We choose a square and give the other person a turn. Sometimes we talk more than we move.’ She glances at Emmett. ‘He likes to think about a move before his hand gets there. I like to move quickly. Today I was quick enough for both of us.’"
       "Tari describes the pace of their game."
       :pattern "ask ?thing about the game"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {emmett.id street.id
           tari.id street.id}
    :props {mat.id home.id
            board street.id
            paper board
            counter board
            sun street.id
            shade street.id}
    :local {board (Entity "feature" "game board" #("board")
                    "A small board rests on the paving between the players.")
            paper (Entity "feature" "paper mat" #("paper" "paper doormat")
                    "A small piece of paper has the word WIPE in large letters.")
            counter (Entity "feature" "game counter" #("counter")
                      "A single small counter for both players.")
            sun (Entity "feature" "sun square" #("sun")
                  "A paper square with a sun drawn on it.")
            shade (Entity "feature" "shade square" #("shade")
                    "A paper square with a patch of shade drawn on it.")}
    :details {street.id "Church Spinney is paved. The little game is outside, near Emmett's home."
              home.id "Emmett's home stands beside Church Spinney."
              mat.id "A plain, tan coir doormat for wiping shoes."}
    :aliases {emmett.id #("emmett")
              tari.id #("tari")
              mat.id #("real doormat")}
    :fixtures [mat.id board paper counter sun shade]
    :open-holders {board "on" sun "on" shade "on"}
    :holder-covers {board paper}
    :answers {"where is the counter" counter-place
              "where is the paper mat" paper-place
              "whose turn is it" turn-state
              "what was the joke" joke-state
              "what did tari choose" choice-state
              "where is the real doormat" mat-state}
    :village v))

(setv common
  #("ask tari about the surprise"
    "ask emmett what stopped him"
    "ask tari what she thought"
    "where is the counter"
    "lift paper mat from the board"
    "where is the counter"
    "trace the reach with emmett"
    "piece the turn together with tari"
    "discuss the next move with tari"))

(setv sun-route
  #("suggest finishing the turn to tari"
    "where is the counter"
    "slide counter onto sun"
    "where is the counter"
    "watch the finished turn with emmett"
    "leave the next turn with tari"))

(setv shade-route
  #("suggest a fresh round to tari"
    "where is the counter"
    "roll counter onto shade"
    "where is the counter"
    "watch the fresh round with tari"
    "leave the new turn with emmett"))

(setv walkthroughs
  {"sun-end" (+ common sun-route)
   "shade-end" (+ common shade-route)})

(setv optional-common
  #("ask tari about the surprise"
    "ask emmett about his doormat"
    "ask tari about wiping clay"
    "ask emmett about the counter"
    "ask emmett about the squares"
    "ask tari about the game"
    "ask emmett what stopped him"
    "ask tari what she thought"
    "where is the counter"
    "lift paper mat from the board"
    "where is the counter"
    "ask tari how she hid it"
    "trace the reach with emmett"
    "piece the turn together with tari"
    "discuss the next move with tari"))

(setv optional-walkthroughs
  {"sun-end" (+ optional-common sun-route)
   "shade-end" (+ optional-common shade-route)})
