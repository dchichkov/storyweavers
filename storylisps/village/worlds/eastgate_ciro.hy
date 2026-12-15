"Ciro changes the rules of a paper path game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) ciro (village.fact "ciro-lane") book (village.fact "ciro-lane-puzzle-book")
      enzo (village.fact "enzo-lane") faris (village.fact "faris-moss") reem (village.fact "reem-moss")
      home (village.one ciro.id "home") street (village.one home.id "street")
      board "ciro-path-board" pieces "ciro-path-pieces" card "ciro-path-card" token "ciro-path-token")
(assert (= (book.one "owner") ciro.id))
(assert (book.allowed? "lend" ciro.id))
(assert (not (book.allowed? "take" faris.id)))
(assert (in enzo.id (ciro.targets "parent")))
(assert (in reem.id (faris.targets "parent")))
(assert (in reem.id (enzo.targets "neighbor")))
(setv entry-room street.id anchor-facts #("ciro-lane" "ciro-lane-puzzle-book" "enzo-lane" "faris-moss" "reem-moss" "eastgate-23-market-walk" "market-walk"))
(defn outcome [w]
 (cond (in "shared-finished" w.story) "Ciro and Faris made one path together, taking turns placing pieces. Their path stays on the board."
       (in "guess-finished" w.story) "Ciro kept the last turn; Faris asked for a clue and placed it. The answer card is with Faris."
       True "The players have not yet completed their chosen path game."))
(defn rule [w]
 (cond (in "shared-choice" w.story) "The players alternate pieces and agree before changing the shared path."
       (in "guess-choice" w.story) "Ciro hides the last turn and Faris may ask for one clue before guessing."
       True "The players are choosing how the path game will work."))
(setv story-type
 (connected-story "The Turn Ciro Kept" street.id
  "Ciro is showing Faris a path puzzle outside on Market Walk. His puzzle book gave him an idea for three loose paper pieces; the book stays with him. Faris wants to make a path too. They can take turns building one route, or Ciro can hide the last turn for Faris to guess. Enzo and Reem are nearby."
  "Try the pieces, agree on a rule, and give Faris a real turn with the path."
  {"shared-finished" #("shared-path" "Ciro and Faris made a path together.") "guess-finished" #("hidden-turn" "Faris guessed the last turn after asking for a clue.")}
  #((Beat "heard" "ask-puzzle" ciro.id
      "Ciro sets a board outside his home. ‘My puzzle book gave me the idea, but these three pieces are my own paper copies.’ He keeps the book in his bag. Faris points to the bent piece. ‘May I put that one down?’ Ciro says yes for the practice and asks him to return it to the board. Enzo moves a chair so the public path stays clear."
      "Ciro owns the puzzle book and offered his separate paper pieces for practice." :pattern "ask ?thing about the puzzle")
    (Beat "test-piece" "test-piece" faris.id
      "Faris puts the bent piece after the straight piece. The lines do not meet because one piece faces away. He turns it and the ends join. Ciro starts to point, then waits. ‘I can see it now,’ Faris says. Reem asks them to leave room to change a piece without moving the whole board."
      "Faris turned a piece so its line met the first piece." :after #("heard") :pattern "test a piece with ?thing")
    (Beat "test-rule" "test-rule" ciro.id
      "Ciro asks Faris before moving the piece he placed. Faris says yes and watches Ciro turn it back. The path no longer joins, so Faris asks to restore it. Ciro agrees. ‘A turn is more fun if I know you won't move my piece while I'm looking,’ Faris says. Enzo suggests making that part of either game."
      "Ciro and Faris agreed to ask before changing a placed piece." :after #("test-piece") :pattern "test the rule with ?thing")
    (Beat "ask-book-detail" "ask-book-detail" ciro.id
      "Ciro says the puzzle book belongs to him and stays in his bag. He made the three paper pieces separately so Faris can try them without taking pages from the book. Faris asks if he may look at the book later. Ciro says to ask again then; today he is offering the copies for this game."
      "Ciro kept his book and offered separate paper pieces." :after #("test-rule") :pattern "ask ?thing about his book")
    (Beat "ask-piece-detail" "ask-piece-detail" faris.id
      "Faris points at the two ends of the lines. “They did not touch until I turned the piece.” Ciro asks if the outside edges must match too. Faris says the rule only asks the lines to join. They leave the paper where it is and trace the joined line without pressing down on it."
      "Faris found that the lines, rather than every paper edge, must meet." :after #("test-rule") :pattern "ask ?thing what he noticed")
    (Beat "ask-turn-detail" "ask-turn-detail" faris.id
      "Faris says he wants a chance to choose, not just follow directions. In the shared game he could choose the first and last pieces. In the guessing game he could choose the final placement after a clue, although Ciro would choose the hidden answer. Both sound fair to him if the rules are clear before they begin."
      "Faris wants a real choice under either set of rules." :after #("test-rule") :pattern "ask ?thing about his turn")
    (Beat "ask-hidden-detail" "ask-hidden-detail" ciro.id
      "Ciro can draw the chosen last turn on a separate card and fold it closed. He will not change it after Faris guesses. Reem offers to hold the card without opening it. Faris asks if the answer must be revealed even if he stops; Ciro says they can end without a guess if Faris prefers."
      "Ciro will keep a hidden answer fixed and allow Faris to stop." :after #("test-rule") :pattern "ask ?thing about the hidden answer")
    (Beat "ask-clue-detail" "ask-clue-detail" ciro.id
      "Ciro practices a clue that says where two lines should meet without saying which direction the final piece turns. Faris tries it on the practice pieces and finds the join himself. Enzo asks Ciro not to point while giving the clue. Ciro puts his hands in his lap and repeats the words."
      "A clue can help Faris find the join without revealing the answer." :after #("test-rule") :pattern "ask ?thing about a clue")
    (Beat "ask-space-detail" "ask-space-detail" enzo.id
      "Enzo checks that the board and chairs leave the public pavement clear. He moves a bag under the table so a neighbor can pass. Faris can reach the pieces from his seat without leaning into the path. Ciro keeps his own book in his bag rather than setting it under a passing foot."
      "Enzo cleared the pavement and kept the game reachable." :after #("test-rule") :pattern "ask ?thing about the path")
    (Beat "ask-order-detail" "ask-order-detail" reem.id
      "Reem suggests saying whose turn comes next before touching a piece. Faris asks if a player can change their mind while holding one. Ciro says yes, until it is placed; afterward the other player should ask before changing it. Reem writes “ask first” on scrap paper, not on Ciro’s book."
      "The players will ask before changing a placed piece." :after #("test-rule") :pattern "ask ?thing about taking turns")
    (Beat "ask-gap-detail" "ask-gap-detail" faris.id
      "Faris leaves a little space between two drawn lines and traces from the start. His finger reaches the gap. “I cannot follow it yet,” he says. Ciro asks permission to show him a way to close it. Faris prefers to try first and moves the piece himself. Ciro waits and then confirms the lines meet."
      "Faris tested a gap and closed it himself." :after #("test-rule") :pattern "ask ?thing about a gap")
    (Beat "ask-stop-detail" "ask-stop-detail" faris.id
      "Faris asks if he must finish a guess after asking for a clue. Ciro says no: either player may stop the round. Reem can keep the folded answer until they decide whether to reveal it. Enzo says a game can end without a finished path and still have given both players a turn."
      "A player may stop without completing a guess." :after #("test-rule") :pattern "ask ?thing about stopping")
    (Beat "ask-mistake-detail" "ask-mistake-detail" ciro.id
      "Ciro says a wrong placement can be lifted and tried again. Faris asks whether the answer card should be opened immediately. Ciro says he will wait until Faris asks or makes his final guess. Reem agrees to keep it folded; a first try is not automatically the final answer."
      "A first placement can be revised before the answer is revealed." :after #("test-rule") :pattern "ask ?thing about a wrong turn")
    (Beat "ask-time-detail" "ask-time-detail" reem.id
      "Reem has a few minutes before her next task and can watch one full round. Enzo can stay with the board while she holds a card. Faris asks to play both versions. Reem says they can choose one now and plan the other later, rather than hurry through both and lose the turns they just agreed."
      "There is time for one unhurried round now." :after #("test-rule") :pattern "ask ?thing about the visit")
    (Beat "ask-drawing-detail" "ask-drawing-detail" ciro.id
      "Ciro drew broad lines on loose paper after looking at a puzzle in his own book. The paper pieces are not a copy of a page he needs to tear out. Faris can turn a piece on the board and return it afterward. Ciro will keep both the book and the pieces when the game ends."
      "Ciro made separate paper pieces and keeps his book intact." :after #("test-rule") :pattern "ask ?thing how the pieces were made")
    (Beat "ask-meaning-detail" "ask-meaning-detail" enzo.id
      "Enzo follows the drawn line with a finger. The pieces form a path for this paper game; they are not directions to a real street or a promise that a route is there. Faris suggests using a toy later, but for this round he only needs to place and trace the paper pieces. Enzo agrees to keep the real pavement clear."
      "The paper path is a game, not a checked street route." :after #("test-rule") :pattern "ask ?thing what makes a path")
    (Beat "ask-choice-detail" "ask-choice-detail" faris.id
      "Faris says a shared path lets him choose more pieces but removes the surprise. A hidden turn gives him a puzzle but lets Ciro decide one answer in advance. He wants the clue option so the hidden game is not merely a guess in the dark. Ciro agrees to whichever version Faris chooses for this round."
      "Faris understands the trade between shared choices and a surprise." :after #("test-rule") :pattern "ask ?thing what each game gives up")
    (Beat "choice" "ask-choice" faris.id
      "Faris can alternate pieces with Ciro to build one path, or let Ciro hide the last turn and try to guess it. In the shared game Faris helps choose the whole path but knows the answer. In the guessing game he gets a surprise but cannot choose the hidden turn. He may ask for one clue if he wants it."
      "Faris can choose shared building or a hidden-turn guess." :after #("test-rule") :pattern "ask ?thing which game he wants")
    (Beat "shared-choice" "choose-shared" faris.id
      "Faris chooses to build together. He places the first piece and Ciro asks before adding the second. They check that the lines meet, then Faris takes the last piece. Reem writes their turn order on a small card so both can see whose choice comes next. There is no secret answer in this version."
      "The players chose alternating turns and a shared path." :after #("choice") :group "game" :reveal #(#(card board)) :pattern "choose the shared path with ?thing")
    (Beat "shared-check" "check-path" ciro.id
      "Ciro asks whether Faris wants the last piece to turn or go straight. Faris sets it down as a turn, then checks that its line reaches the second piece. Ciro sees a small gap and asks permission before touching it. Faris adjusts it himself. Both can now follow the line from the start to the end."
      "Faris adjusted the final piece and both checked a continuous path." :after #("shared-choice") :pattern "check the shared path with ?thing")
    (Beat "shared-finished" "finish-shared" faris.id
      "Faris traces the complete path with a finger. Ciro names each player's turn, and Reem checks the card: Faris placed the first and last, Ciro placed the middle. Ciro keeps his puzzle book in his bag. The shared path remains on the board for a visitor to follow."
      "Faris and Ciro completed one shared path and kept the book with Ciro." :after #("shared-check") :reveal #(#(pieces board) #(card reem.id)) :pattern "finish the shared path with ?thing")
    (Beat "guess-choice" "choose-guess" faris.id
      "Faris chooses the guessing game. Ciro places two pieces and folds a card over his chosen last turn. Reem holds the card without opening it. Faris will decide where to put his guess, and may request one clue. Ciro promises not to move the pieces while Faris thinks."
      "Faris chose a hidden last turn and may request a clue." :after #("choice") :group "game" :reveal #(#(card reem.id) #(token board)) :pattern "choose the hidden turn with ?thing")
    (Beat "guess-clue" "ask-clue" ciro.id
      "Faris asks for his clue. Ciro says, ‘The line must meet the second piece before it turns.’ He does not point at the answer. Faris turns the last paper piece until its line joins, then chooses a direction. Reem keeps the card closed while he places the answer token."
      "Ciro gave a clue about joining lines without revealing the turn." :after #("guess-choice") :pattern "ask ?thing for the path clue")
    (Beat "guess-finished" "reveal-turn" reem.id
      "Reem opens the card. The last piece turns the same way Faris chose. Faris traces the joined line and keeps the answer card as a reminder. Ciro says he enjoyed making the hidden choice; Faris says the clue helped without taking the turn away from him. Ciro keeps his puzzle book."
      "Faris guessed the hidden turn after a clue and kept the answer card." :after #("guess-clue") :reveal #(#(card faris.id) #(token faris.id) #(pieces board)) :pattern "reveal the hidden turn with ?thing"))
  :rooms [street.id] :cast {ciro.id street.id faris.id street.id enzo.id street.id reem.id street.id}
  :props {book.id ciro.id board street.id pieces board card None token None}
  :local {board (Entity "feature" "the path board" #("board") "A clear board for three paper pieces.") pieces (Entity "feature" "the path pieces" #("pieces") "Three paper pieces with lines that can join.") card (Entity "item" "the path card" #("card") "A turn order or a hidden answer.") token (Entity "item" "the answer token" #("token") "A marker for the guessed turn.")}
  :fixtures [book.id board pieces card token] :open-holders {board "on"} :aliases {ciro.id #("ciro") faris.id #("faris") enzo.id #("enzo") reem.id #("reem")}
  :answers {"how did the path game end" outcome "what rule did they choose" rule "where is the path card" (fn [w] (at-item w card)) "where are the path pieces" (fn [w] (at-item w pieces True))} :village village))
(setv walkthroughs {"shared-finished" #("ask ciro about the puzzle" "test a piece with faris" "test the rule with ciro" "ask faris which game he wants" "choose the shared path with faris" "check the shared path with ciro" "finish the shared path with faris")
 "guess-finished" #("ask ciro about the puzzle" "test a piece with faris" "test the rule with ciro" "ask faris which game he wants" "choose the hidden turn with faris" "ask ciro for the path clue" "reveal the hidden turn with reem")})
(setv optional-walkthroughs {"guess-finished" #("ask ciro about the puzzle" "test a piece with faris" "test the rule with ciro" "ask ciro about his book" "ask faris what he noticed" "ask faris about his turn" "ask ciro about the hidden answer" "ask ciro about a clue" "ask enzo about the path" "ask reem about taking turns" "ask faris about a gap" "ask faris about stopping" "ask ciro about a wrong turn" "ask reem about the visit" "ask ciro how the pieces were made" "ask enzo what makes a path" "ask faris what each game gives up" "ask faris which game he wants" "choose the hidden turn with faris" "ask ciro for the path clue" "reveal the hidden turn with reem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
