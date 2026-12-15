"Selma's hat and a game with a throw in question on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "selma-kaur-rain-hat")
      selma (v.fact "selma-kaur")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way"))

(assert (and (= (hat.one "owner") selma.id)
             (= (hat.one "kept-at") home.id)
             (hat.allowed? "shift" selma.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (get hat.fields "slot") "hook")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get selma.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")
             (in nila.id (mira.targets "sibling"))))

(setv entry-room street.id
      anchor-facts #("selma-kaur-rain-hat" "selma-kaur" "mira-kaur"
                     "nila-kaur" "coppermead-21-copper-way" "copper-way")
      stone "hat-game-stone"
      edge "hat-game-edge"
      center "hat-game-center"
      near "hat-game-near"
      winning "hat-game-winning-square"
      ledge "hat-game-ledge"
      board "hat-game-board"
      card "hat-game-card"
      puddle "hat-game-puddle")

(defn visible-state [w]
  (+ (at-item w stone) " "
     (at-item w hat.id) " "
     (if (= (.get w.positions hat.id) board)
       "The score card is under the hat on the board."
       (at-item w card))))

(defn rule-state [w]
  (cond
    (in "choose-retry" w.story)
      "The chosen rule gives a throw with its center outside the line a second throw."
    (in "choose-edge" w.story)
      "The chosen rule counts a stone that touches the line."
    (in "compare" w.story)
      "Both players will accept either the touching rule or the center and second throw rule. Neither has been chosen yet."
    True
      "The old rule counts a stone that touches the line. The players have not agreed to change it."))

(defn score-state [w]
  (cond
    (in "retry-win" w.story)
      "Nila has three points and Mira has two. Nila won the game."
    (in "edge-win" w.story)
      "Mira has three points and Nila has two. Mira won the game."
    (in "retry-miss" w.story)
      "The score is two each. Mira missed her next throw, and Nila is next."
    (in "retry-point" w.story)
      "The score is two each. Mira has the next throw."
    (in "edge-point" w.story)
      "The score is two each. Mira has the next throw."
    True
      "Mira has two points and Nila has one. The throw in question has not been counted."))

(defn dispute-state [w]
  (cond
    (in "trace" w.story)
      "The stone touched the line, but its center was outside. That is what the players saw before it was moved."
    (in "claim" w.story)
      "Nila claimed the game, but the score on the card showed she could not win with that throw."
    (in "pause" w.story)
      "Mira stopped the game before either player moved the stone in question."
    True
      "The stone has stopped against the line. The players disagree about the throw."))

(defn card-state [w]
  (cond
    (= (.get w.positions card) puddle)
      "The score card is in the puddle. The last marks have washed away."
    (= (.get w.positions hat.id) board)
      "The score card is under Selma's hat on the board."
    True (at-item w card)))

(setv story-type
  (connected-story
    "Selma's Hat and the Line"
    street.id
    "A small stone taps a chalk line on Copper Way. ‘I won!’ Nila cries. Mira puts out a hand before Nila can lift the stone. ‘Wait. That's not what the card says.’ Selma stands beside them with her gray rain hat in her hand. A wet breeze comes down the street, and the score card flutters on a low board."
    "Help Mira and Nila settle the throw in question and finish their game."
    {"edge-end" #("mira-wins" "Mira wins under the touching rule, and Selma's hat covers the score card.")
     "retry-end" #("nila-wins" "Nila wins under the second throw rule, but the score card is wet and its last marks are gone.")}
    #(
      (Beat "pause" "signal-pause" mira.id
        "Mira holds her hand above the stone without touching it. ‘Please stop there,’ she says. Nila's boot is already coming forward, but she plants it beside the chalk instead. Selma catches the moving score card by one corner. The stone rests with one edge on the white line, and all three wait for you to see it."
        "Mira stopped play before the stone in question was moved."
        :pattern "signal ?thing to pause")

      (Beat "claim" "press-claim" nila.id
        "‘Three to two. I won,’ Nila says, reaching for the stone again. You ask her to count the marks before she picks it up. She does, then draws back her hand. ‘Oh. I had one, not two.’ Even if this throw counts, she only has two. Mira lets out a breath, but she still wants to settle the line."
        "Nila's early claim failed when she checked the score."
        :after #("pause")
        :pattern "press ?thing for the point")

      (Beat "trace" "trace-line" mira.id
        "You crouch beside Mira and trace the chalk with a finger, stopping short of the stone. A narrow white mark runs under its edge; most of the stone is outside. ‘It touched,’ Mira says. Nila points at the middle. ‘But that's not in.’ They leave it exactly where it stopped so Selma can see the same thing."
        "The stone touched the line while its center remained outside."
        :after #("claim")
        :pattern "trace the disputed line with ?thing")

      (Beat "shelf-hat" "shelf-hat" selma.id
        "Selma sets her rain hat on the low ledge beside the game. Its gray nylon looks dull in the soft light. ‘I brought it out in case the rain came back,’ she says, rubbing a finger over the round edge. With both hands free she can hold the board steady while the players show you their marks."
        "Selma set her own hat on the ledge."
        :after #("trace")
        :reveal #(#(hat.id ledge))
        :pattern "ask ?thing to set her hat aside")

      (Beat "count" "count-marks" nila.id
        "Nila points to the score card on the board. Two short marks stand beside Mira's name and one beside hers. ‘I counted my last miss as a point,’ she admits. Mira does not laugh; she taps her own two marks and says she nearly did the same thing earlier. The stone in question has not been counted."
        "The score before the throw in question is Mira two, Nila one."
        :after #("shelf-hat")
        :pattern "count the marks with ?thing")

      (Beat "compare" "compare-rules" mira.id
        "‘We said touching counts,’ Mira says. ‘Then it's two each, and I throw next.’ Nila studies the line. ‘Or the middle has to be in. If it's on the edge like this, I get a second throw.’ Mira wants the first rule, Nila the second. Both agree that you may choose which rule settles this game, including the throw in question."
        "The players offered two rules and gave the visitor the choice."
        :after #("count")
        :pattern "compare the rules with ?thing")

      (Beat "choose-edge" "choose-touching" mira.id
        "You choose the touching rule. Mira nods, though she keeps her hands at her sides. ‘Then Nila gets this point, and I get the next throw.’ Nila looks once more at the stone and agrees. The choice itself has not moved it or changed the marks on the card; Nila will settle her point first."
        "The visitor chose the touching rule."
        :after #("compare") :group "hat-game-rule"
        :pattern "choose the touching rule with ?thing")

      (Beat "edge-point" "settle-touching" nila.id
        "Nila adds a short mark beside her name. Then she lifts the stone from the chalk edge and sets it on the clear patch where Mira can reach it. ‘Two each,’ she says. A little chalk stays on her fingertip. Mira rolls her shoulders and takes her place; her next throw can win the game."
        "Nila counted the throw in question and moved the stone to the clear patch."
        :after #("choose-edge")
        :reveal #(#(stone near))
        :pattern "settle the touching point with ?thing")

      (Beat "edge-win" "play-touching" mira.id
        "Mira sends the stone across the pavement with a quick flick. It slides into the square for a win and stops well inside. Nila kneels to check, then gives the board a tap. ‘That's three for you.’ Mira grins at the stone instead of picking it up. Selma reaches for the score card as the first drops strike the pavement."
        "Mira got the point that won the game under the touching rule."
        :after #("edge-point")
        :reveal #(#(stone winning))
        :pattern "play the next throw with ?thing")

      (Beat "cover-card" "cover-card" selma.id
        "A drop lands beside Mira's last mark. Selma takes her hat from the ledge and lays it over the card on the board, round edge down. The light nylon settles across the paper. ‘My head can wait a moment,’ she says. Mira holds the board while Selma presses the hat flat enough to keep the card from blowing away."
        "Selma covered the score card with her rain hat."
        :after #("edge-win")
        :reveal #(#(hat.id board))
        :pattern "ask ?thing to cover the card")

      (Beat "edge-end" "finish-touching" mira.id
        "Mira offers Nila her hand, covered in chalk. Nila takes it, then points at the stone in the square for a win. ‘Next time I want the middle rule from the start.’ Mira smiles. ‘Then say it before I throw.’ Selma keeps a hand near her hat as another drop falls. The card is covered, and the stone remains in the square for a win."
        "Mira won; the card remains under Selma's hat."
        :after #("cover-card")
        :pattern "finish the touching game with ?thing")

      (Beat "choose-retry" "choose-retry" nila.id
        "You choose the center and second throw rule. Nila's first smile disappears when she looks at the stone: the throw in question will not count. Then she nods. ‘I get another chance, though.’ Mira agrees to the change and points to the clear patch. Nobody has moved the stone yet, and the card still shows two to one."
        "The visitor chose the center and second throw rule."
        :after #("compare") :group "hat-game-rule"
        :pattern "choose the retry rule with ?thing")

      (Beat "retry-point" "play-retry" nila.id
        "Nila picks up the stone in question, returns to the throwing place and tries again. This time it slides into the center of the chalk square. ‘Middle and all,’ Mira says, leaning down to check. Nila adds her second mark to the card. The stone stays in the center while Mira takes her place for the next throw."
        "Nila's second throw counted, making the score two each."
        :after #("choose-retry")
        :reveal #(#(stone center))
        :pattern "play the retry with ?thing")

      (Beat "retry-miss" "play-miss" mira.id
        "Mira retrieves the stone and flicks it toward the square. It stops on the clear patch before the chalk. She looks hard at it, then gives a short laugh. ‘I was trying too hard not to touch the line.’ No mark goes on the card. Nila has the next throw, with the score still two each."
        "Mira missed after Nila's second throw."
        :after #("retry-point")
        :reveal #(#(stone near))
        :pattern "play the following throw with ?thing")

      (Beat "retry-win" "play-winner" nila.id
        "Nila takes the stone from the clear patch and sends it sliding. It crosses the line and stops inside the square for a win. Mira crouches beside it. ‘Three to two,’ she says, and draws Nila's third mark on the card. Nila lifts both hands above her head. Selma laughs, but then a cold drop lands on her cheek."
        "Nila got the point that won the game under the second throw rule."
        :after #("retry-miss")
        :reveal #(#(stone winning))
        :pattern "play the last throw with ?thing")

      (Beat "wet-card" "meet-gust" selma.id
        "Selma reaches for her hat as rain begins. She puts it on, but a gust lifts the uncovered score card from the board and carries it into the puddle. By the time Mira reaches it, water has made the last marks a blur. ‘Oh, I should have caught that first,’ Selma says. The stone is still in the square for a win."
        "The score card blew into the puddle and its last marks became a blur."
        :after #("retry-win")
        :reveal #(#(hat.id selma.id) #(card puddle))
        :pattern "meet the gust with ?thing")

      (Beat "retry-end" "finish-retry" nila.id
        "Nila looks at the wet card without lifting it. ‘You both saw my last throw, didn't you?’ Mira nods. ‘I saw it in the square. You won.’ Selma touches the brim of her hat and gives Nila a small smile. The win stands on what they saw; the card in the puddle cannot show the last marks now."
        "Nila won, although the wet card no longer shows the last marks."
        :after #("wet-card")
        :pattern "finish the retry game with ?thing")

      (Beat "hat-story" "hear-hat" selma.id
        "‘It's my rain hat,’ Selma says. ‘I keep it on the hook at home, but I brought it out with me today.’ She pinches the air to show its small round edge. ‘It's light enough that I sometimes forget I'm holding it.’ She smiles at Nila. ‘You once thought it was too small to fit my head.’"
        "Selma described her rain hat and where she keeps it."
        :after #("shelf-hat")
        :pattern "hear the hat story from ?thing")

      (Beat "edge-memory" "hear-edge" nila.id
        "Nila holds her finger just above the chalk. ‘Before we moved the stone, its edge was there and its middle was outside. I could see both things.’ She had wanted the throw to finish the game, but the card made her count again. ‘I don't mind being wrong about a number,’ she adds. ‘I mind not getting another turn.’"
        "Nila described what she saw at the line in question."
        :after #("trace")
        :pattern "hear the edge memory from ?thing")

      (Beat "claim-memory" "hear-count" mira.id
        "Mira rubs a little chalk from her thumb. ‘When Nila said she'd won, I thought she was counting that miss. I wanted her to wait before she picked up the stone.’ She pauses. ‘I nearly counted one of my own misses too. The marks helped us see the number; they couldn't tell us which line rule to use.’"
        "Mira explained why she asked Nila to wait."
        :after #("count")
        :pattern "hear the counting story from ?thing")

      (Beat "weather-talk" "hear-weather" selma.id
        "Selma looks up at the pale sky. ‘A little rain can come a long way on this street,’ she says. ‘The card is lighter than it looks.’ Nila asks whether the gray hat can fly too. Selma gives her a quick smile. ‘It might, if I leave it where the wind can get under that round edge.’"
        "Selma noticed the wind and the light card."
        :after #("compare")
        :pattern "hear the weather thought from ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {selma.id street.id mira.id street.id nila.id street.id}
    :props {hat.id selma.id
            stone edge edge street.id center street.id near street.id
            winning street.id ledge street.id board street.id
            card board puddle street.id}
    :local
      {stone (Entity "feature" "the small stone" #("stone")
               "A small smooth stone used for the game.")
       edge (Entity "feature" "the chalk edge" #("edge" "line")
              "A white chalk line around the game square.")
       center (Entity "feature" "the center square" #("center")
                "The middle of the chalk square on the pavement.")
       near (Entity "feature" "the clear patch" #("patch")
              "A clear patch of pavement beside the chalk.")
       winning (Entity "feature" "the winning square" #("winning square")
                 "A chalk square with room for the small stone.")
       ledge (Entity "feature" "the low ledge" #("ledge")
               "A low ledge beside the game.")
       board (Entity "feature" "the low board" #("board")
               "A low board used to support the score card.")
       card (Entity "feature" "the score card" #("card")
              "A small card for the players' chalk marks.")
       puddle (Entity "feature" "the puddle" #("puddle")
                "A shallow puddle beside the pavement.")}
    :fixtures [hat.id stone edge center near winning ledge board card puddle]
    :open-holders {edge "on" center "on" near "on" winning "on"
                   ledge "on" board "on" puddle "in"}
    :holder-covers {board hat.id}
    :aliases {selma.id #("selma") mira.id #("mira") nila.id #("nila")
              hat.id #("rain hat")}
    :answers {"where are the game things" visible-state
              "where is selmas rain hat" (fn [w] (at-item w hat.id))
              "where is the stone" (fn [w] (at-item w stone))
              "where is the score card" card-state
              "what is the score" score-state
              "what is the rule" rule-state
              "what happened at the line" dispute-state}
    :village v))

(setv common
  #("signal mira to pause"
    "where are the game things"
    "press nila for the point"
    "trace the disputed line with mira"
    "where are the game things"
    "ask selma to set her hat aside"
    "where are the game things"
    "count the marks with nila"
    "compare the rules with mira"
    "where are the game things"))

(setv touching-route
  #("choose the touching rule with mira"
    "where are the game things"
    "settle the touching point with nila"
    "where are the game things"
    "play the next throw with mira"
    "where are the game things"
    "ask selma to cover the card"
    "where are the game things"))

(setv retry-route
  #("choose the retry rule with nila"
    "where are the game things"
    "play the retry with nila"
    "where are the game things"
    "play the following throw with mira"
    "where are the game things"
    "play the last throw with nila"
    "where are the game things"
    "meet the gust with selma"
    "where are the game things"))

(setv walkthroughs
  {"edge-end" (+ common touching-route #("finish the touching game with mira"))
   "retry-end" (+ common retry-route #("finish the retry game with nila"))})

(setv optional-walkthroughs
  {"edge-end"
    (+ common
       #("hear the hat story from selma"
         "hear the edge memory from nila"
         "hear the counting story from mira"
         "hear the weather thought from selma")
       touching-route
       #("finish the touching game with mira"))
   "retry-end"
    (+ common retry-route
       #("hear the hat story from selma"
         "hear the edge memory from nila"
         "hear the counting story from mira"
         "hear the weather thought from selma"
         "finish the retry game with nila"))})
