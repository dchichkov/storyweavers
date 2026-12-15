"A chalk line on School Brae that the players disagree about."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tom (v.fact "tom-gill")
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      street (v.fact "school-brae")
      home (v.fact "fernwick-25-school-brae")
      stripe "turnline-stripe"
      stone "turnline-stone"
      crescent "turnline-crescent"
      board "turnline-board"
      token "turnline-token"
      tom-place "turnline-tom-place"
      lake-place "turnline-lake-place")

(assert (and (= (get tom.fields "pronouns") "he")
             (= (get tom.fields "age") 12)))
(assert (= (get lake.fields "pronouns") "they"))
(assert (= (get sam.fields "pronouns") "they"))
(assert (= (lake.one "parent") sam.id))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("tom-gill" "lake-flint" "sam-flint" "school-brae" "fernwick-25-school-brae"))

(defn line-rule [w]
  (cond
    (in "revise-edge" w.story)
      "A stone touching the line now counts. Tom and Lake agreed to change the old rule for this game."
    True
      "Under the old rule, a stone touching the line doesn't count. Tom and Lake haven't changed it yet."))

(defn score-state [w]
  (cond
    (in "award-near" w.story)
      "With the line counted, the nearest stone wins the tie, and Lake wins two to two."
    (in "award-first" w.story)
      "With the line counted, the first clean throw wins the tie, and Tom wins two to two."
    (in "revise-edge" w.story)
      "Counting Lake's line stone makes the score two to two. The tie still needs a way to be settled."
    True
      "Under the old line rule, Tom has two and Lake has one. Tom would win."))

(defn choice-state [w]
  (cond
    (in "choose-near" w.story)
      "Tom and Lake chose the nearest stone that counts to break the tie."
    (in "choose-first" w.story)
      "Tom and Lake chose the first clean throw that counts to break the tie."
    True
      "They haven't chosen a way to break a tie."))

(defn clue-state [w]
  (cond
    (in "rub-line" w.story)
      (if (in "read-crescent" w.story)
        "You saw a thin chalk crescent beside the stone. Tom rubbed it away; the stone is still there."
        "Tom rubbed away the thin chalk crescent before you looked at it. The stone is still there.")
    (in "stop-call" w.story)
      "A thin chalk crescent is visible beside the stone, on the line."
    True
      "You haven't looked closely at the line yet."))

(defn stone-place [w] (at-item w stone))
(defn token-place [w] (at-item w token))

(defn winner-state [w]
  (cond
    (in "award-near" w.story)
      "Lake wins this game. The winner token is on Lake's patch."
    (in "award-first" w.story)
      "Tom wins this game. The winner token is on Tom's patch."
    (in "revise-edge" w.story)
      "The new line rule makes a tie; nobody has received the winner token yet."
    True
      "Tom called himself the winner under the old rule. The token is still on the board."))

(setv story-type
  (connected-story
    "Tom and Lake's Chalk Crescent"
    street.id
    "‘I won!’ Tom calls. Lake's stone has stopped on the chalk line, and Lake says it should count. On the paved edge of School Brae, two small chalk patches and a board mark their game. Sam watches with a warm smile that is beginning to fade. Tom reaches toward the line; something pale shows beside the stone."
    "Help Tom and Lake settle the turn they disagree about, change the line rule, and finish their game."
    {"near-end" #("lake-wins" "Lake's winner token stays on their patch as the chalk game ends.")
     "first-end" #("tom-wins" "Tom's winner token stays on his patch as the chalk game ends.")}
    #(
      (Beat "stop-call" "stop-call" tom.id
        "You ask Tom to stop before he touches the line. He holds his hand in the air. Beside Lake's stone is a thin crescent of loose chalk, almost the same colour as the pavement. ‘I thought the stone was out,’ he says softly. Lake bends close. Sam stays back, leaving you all room to see the mark."
        "Tom paused and the chalk crescent became visible."
        :reveal #(#(crescent stripe))
        :pattern "stop ?thing at the line")

      (Beat "read-crescent" "read-crescent" crescent
        "You follow the little crescent without touching it. One end runs under the edge of Lake's stone; the other lies on the chalk line. It looks as if the stone pressed loose chalk aside when it came to rest. It cannot tell you what rule the players meant to use, but it is a useful look at this particular landing."
        "You looked at the short chalk crescent."
        :after #("stop-call")
        :pattern "trace the crescent beside ?thing")

      (Beat "rub-line" "rub-line" tom.id
        "Tom tries to clear a bit from the stone with his thumb. His sleeve catches the loose chalk, and the crescent vanishes in a white smear. ‘Oh. I wanted to make it easier to see,’ he says. Lake gives a sharp little sigh. The stone itself has not moved; its edge still rests on the line."
        "Tom accidentally rubbed away the crescent; the stone remained on the line."
        :after #("stop-call")
        :reveal #(#(crescent None))
        :pattern "clear the speck with ?thing")

      (Beat "lake-turn" "lake-turn" lake.id
        "Lake points with one finger. ‘That was my last stone. It touched the line, but it didn't roll away.’ Their voice is warm again, though they keep their finger well above the chalk. Tom says he saw it stop too. Sam asks them both to leave the stone where it is while they work out what the touch means."
        "Lake described the landing they disagree about."
        :after #("rub-line")
        :pattern "hear the last throw from ?thing")

      (Beat "test-edge" "test-edge" stone
        "You crouch until your eyes are level with the pavement. The stone lies across the inner edge of the white line: some is inside the playing area, some is on the chalk. Lake leans down beside you. ‘There! Both places,’ they say. Tom looks too, then nods. The stone stays exactly where it landed."
        "You checked the position of the stone without moving it."
        :after #("lake-turn")
        :pattern "check the edge of ?thing")

      (Beat "old-score" "old-score" tom.id
        "Tom counts on his fingers. His two stones were clear inside; Lake had one clear inside before this throw. ‘We said touching the line was out,’ he says. ‘So I get two and Lake gets one.’ Lake agrees that those were the words, but says the line stone looks more in than out. Sam waits for Tom to answer."
        "The old rule would give Tom two points and Lake one."
        :after #("test-edge")
        :pattern "count the old score with ?thing")

      (Beat "revise-edge" "revise-edge" lake.id
        "You suggest counting a stone that touches the line. Lake grins. Tom looks at the stone once more, then says, ‘All right, let's change it for this game.’ Lake agrees. Their last stone now scores one, making two each. Tom doesn't move the winner token: a tie still needs an answer before either player can claim it."
        "Both players changed the line rule; the score is now tied."
        :after #("old-score")
        :pattern "offer the line change to ?thing")

      (Beat "tie-talk" "tie-talk" sam.id
        "Sam draws two shapes in the air. ‘You could let the nearest stone that counts win a tie. Or the first clean throw that counts could win it.’ Lake's line stone is nearest the middle. Tom made the first clean throw. Tom wants the game to end today; Lake wants a way to choose that both of them can explain."
        "Sam offered two different ways to settle the tie."
        :after #("revise-edge")
        :pattern "weigh the tie with ?thing")

      (Beat "choose-near" "choose-near" lake.id
        "You suggest the nearest stone that counts. Lake likes it at once. Tom looks from the middle to Lake's stone, then agrees: the line stone is the nearest, and it counts under the rule they just changed. ‘That's a close one,’ he says. Neither player moves the winner token yet; they have only chosen how to settle the tie."
        "The players chose the nearest stone that counts as their tie rule."
        :after #("tie-talk") :group "tie-choice"
        :pattern "choose nearest with ?thing")

      (Beat "award-near" "award-near" token
        "You lift the little winner token from the board and set it on Lake's chalk patch. Lake gives a surprised laugh. ‘Mine was on the line!’ Tom points at the middle and agrees that Lake's stone is the nearest that counts. The token sits inside Lake's patch, where both players can see it. The stone remains on the line."
        "You moved the winner token to Lake's patch."
        :after #("choose-near")
        :reveal #(#(token lake-place))
        :pattern "set the winner token on lake with ?thing")

      (Beat "near-reaction" "near-reaction" tom.id
        "Tom studies the token on Lake's patch. ‘The old rule made me the winner,’ he says. ‘Counting the line made us even, and the nearest stone gave it to Lake.’ He sounds a little sorry to lose, but he offers Lake a quick smile. Lake asks if they can use that line rule when they play again."
        "Tom recognized how the changed rule and tie choice gave Lake the win."
        :after #("award-near")
        :pattern "hear tom accept the result from ?thing")

      (Beat "near-end" "near-end" lake.id
        "Lake taps the pavement beside their patch, not the token. ‘Next time I'll try to land right in the middle,’ they say. Tom laughs and says he will too. Sam steps back to give the players room. The little token stays on Lake's patch, and the stone that started the argument stays on the white line."
        "Lake finished with the winner token on their patch."
        :after #("near-reaction")
        :pattern "finish the nearest game with ?thing")

      (Beat "choose-first" "choose-first" tom.id
        "You suggest the first clean throw that counts. Tom remembers his first stone landing clear inside. Lake remembers it too, and agrees that it came before their own clear throw. ‘Then Tom gets the tie,’ they say. The winner token is still on the board; choosing the tie rule has not moved it."
        "The players chose the first clean throw that counts as their tie rule."
        :after #("tie-talk") :group "tie-choice"
        :pattern "choose first throw with ?thing")

      (Beat "award-first" "award-first" token
        "You lift the little winner token from the board and set it on Tom's chalk patch. He looks pleased, then points to Lake's stone. ‘It counts now, though. We were tied before the first throw settled it.’ Lake nods. The token sits inside Tom's patch, and the stone remains where it stopped on the line."
        "You moved the winner token to Tom's patch."
        :after #("choose-first")
        :reveal #(#(token tom-place))
        :pattern "set the winner token on tom with ?thing")

      (Beat "first-reaction" "first-reaction" lake.id
        "Lake looks at Tom's patch, then at their own stone. ‘I wanted that win,’ they say. ‘But I like my line stone counting.’ Tom offers them a quick smile. Sam asks whether Lake remembers who made the first clean throw. ‘Tom did,’ Lake says. ‘I saw it land before I had my turn.’"
        "Lake accepted the first-throw result while keeping the changed line rule."
        :after #("award-first")
        :pattern "hear lake accept the result from ?thing")

      (Beat "first-end" "first-end" tom.id
        "Tom leaves the token on his patch and holds up two fingers. ‘Two each before the tie,’ he says. Lake holds up two as well, then points toward the middle of the game. ‘Next time I'll get closer than you on the first throw.’ Sam laughs. The stone stays on the white line."
        "Tom finished with the winner token on his patch."
        :after #("first-reaction")
        :pattern "finish the first throw game with ?thing")

      (Beat "sam-saw" "sam-saw" sam.id
        "Sam says, ‘I saw Lake's stone come to rest, but I was standing too far back to see the small edge clearly.’ They point to the place where they stood for the throw, then lower their hand. ‘I heard Tom call the old score. I didn't see enough from there to settle the line by myself.’"
        "Sam described what they saw during the throw."
        :after #("stop-call")
        :pattern "ask ?thing what they saw")

      (Beat "first-memory" "first-memory" tom.id
        "Tom holds one hand low over the pavement. ‘My first stone landed clear inside, before Lake made their throw,’ he says. ‘I was so pleased that I nearly forgot to give it back for the next turn.’ Lake laughs at that. The memory concerns the first throw, not the stone that stopped on the line."
        "Tom recalled his first clean throw."
        :after #("lake-turn")
        :pattern "ask ?thing about his first throw")

      (Beat "lake-memory" "lake-memory" lake.id
        "Lake shows you the small gap between finger and thumb that they used to hold their stone. ‘I meant to send it farther in,’ they say. ‘It stopped sooner than I wanted.’ They do not claim that their wish to send it farther in made it land there. Tom says he saw the stone come to rest."
        "Lake recalled what they intended for their last throw."
        :after #("lake-turn")
        :pattern "ask ?thing about their last throw")

      (Beat "sam-middle" "sam-middle" sam.id
        "Sam points toward the middle of the chalk playing area. ‘Lake's line stone is the nearest of the stones that count,’ they say. ‘Tom's first clear stone came earlier. Those are different things to notice.’ They fold their arms and let the players look for themselves. A way to settle a tie can use either fact."
        "Sam distinguished the nearest stone from the first clean throw."
        :after #("tie-talk")
        :pattern "ask ?thing about the middle")

      (Beat "lake-next" "lake-next" lake.id
        "Lake says they would like another game, but not until this one has an ending. ‘I want to know which line rule we're using before I throw again,’ they add. Tom says he would like to play again too. Sam smiles at them both; nobody starts a new game or moves a stone."
        "Lake explained what they want before another game."
        :after #("revise-edge")
        :pattern "ask ?thing about another game")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id lake.id street.id sam.id street.id}
    :props {stripe street.id
            stone stripe
            crescent None
            board street.id
            token board
            tom-place street.id
            lake-place street.id}
    :local {
      stripe (Entity "feature" "the chalk line" #("line" "stripe")
        "A white chalk line marks the edge of the playing area.")
      stone (Entity "feature" "Lake's stone" #("stone" "line stone")
        "A small stone rests partly on the chalk line.")
      crescent (Entity "feature" "the chalk crescent" #("crescent")
        "A thin crescent of loose chalk runs beside the stone.")
      board (Entity "feature" "the score board" #("board")
        "A small board has a place for the winner token.")
      token (Entity "feature" "the winner token" #("token")
        "A small token marks the winner of this game.")
      tom-place (Entity "feature" "Tom's patch" #("tom patch")
        "A chalk patch for Tom's winner token.")
      lake-place (Entity "feature" "Lake's patch" #("lake patch")
        "A chalk patch for Lake's winner token.")}
    :fixtures [stripe stone crescent board token tom-place lake-place]
    :open-holders {stripe "on" board "on" tom-place "on" lake-place "on"}
    :aliases {tom.id #("tom") lake.id #("lake") sam.id #("sam")}
    :answers {
      "what is the line rule" line-rule
      "what is the score" score-state
      "how will the tie be settled" choice-state
      "what happened to the crescent" clue-state
      "where is the stone" stone-place
      "where is the winner token" token-place
      "who won the game" winner-state}
    :village v))

(setv common
  #("stop tom at the line"
    "clear the speck with tom"
    "hear the last throw from lake"
    "check the edge of stone"
    "count the old score with tom"
    "offer the line change to lake"
    "weigh the tie with sam"))

(setv walkthroughs
  {"near-end"
    (+ common #("choose nearest with lake"
                "set the winner token on lake with token"
                "hear tom accept the result from tom"
                "finish the nearest game with lake"))
   "first-end"
    (+ common #("choose first throw with tom"
                "set the winner token on tom with token"
                "hear lake accept the result from lake"
                "finish the first throw game with tom"))})

(setv optional-common
  #("stop tom at the line"
    "trace the crescent beside crescent"
    "ask sam what they saw"
    "clear the speck with tom"
    "hear the last throw from lake"
    "ask tom about his first throw"
    "ask lake about their last throw"
    "check the edge of stone"
    "count the old score with tom"
    "offer the line change to lake"
    "ask lake about another game"
    "weigh the tie with sam"
    "ask sam about the middle"))

(setv optional-walkthroughs
  {"near-end"
    (+ optional-common #("choose nearest with lake"
                         "set the winner token on lake with token"
                         "hear tom accept the result from tom"
                         "finish the nearest game with lake"))
   "first-end"
    (+ optional-common #("choose first throw with tom"
                         "set the winner token on tom with token"
                         "hear lake accept the result from lake"
                         "finish the first throw game with tom"))})
