"An argument about a chalk edge on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "enzo-lane-water-bottle")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      faris (v.fact "faris-moss")
      home (v.fact "eastgate-23-market-walk")
      road (v.fact "market-walk")
      avenue (v.fact "east-avenue"))

(assert (and (= (bottle.one "owner") enzo.id)
             (bottle.allowed? "shift" enzo.id)))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get faris.fields "pronouns") "he")))
(assert (and (in enzo.id (ciro.targets "parent"))
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in avenue.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("enzo-lane-water-bottle" "enzo-lane" "ciro-lane"
                     "faris-moss" "eastgate-23-market-walk"
                     "market-walk" "east-avenue")
      board "chalk-turn-board"
      mat "chalk-turn-mat"
      strip "chalk-turn-strip"
      arrow "chalk-turn-arrow"
      ciro-counter "chalk-turn-ciro-counter"
      faris-counter "chalk-turn-faris-counter"
      ciro-side "chalk-turn-ciro-side"
      faris-side "chalk-turn-faris-side"
      chalk-card "chalk-turn-chalk-card"
      clear-card "chalk-turn-clear-card"
      star "chalk-turn-star")

(defn bottle-place [w]
  (at-item w bottle.id))

(defn strip-place [w]
  (at-item w strip))

(defn arrow-place [w]
  (at-item w arrow))

(defn star-place [w]
  (at-item w star))

(defn rule-state [w]
  (cond
    (in "set-chalk" w.story)
      "The chalk rule is in place: a counter touching the chalk can count."
    (in "set-clear" w.story)
      "The clear rule is in place: a counter must be clear of the chalk to count."
    (in "choose-chalk" w.story)
      "Ciro chose to try the chalk rule, but the old rule is still in place."
    (in "choose-clear" w.story)
      "Faris chose to keep the clear rule, but nobody has set out its card yet."
    (in "change-mind" w.story)
      "Enzo is willing to change the old rule, but the players haven't chosen."
    True
      "The old rule says a counter touching the chalk does not count."))

(defn turn-state [w]
  (cond
    (in "score-chalk" w.story)
      "Under the chalk rule, Ciro's counter counts and is nearer the center. Ciro wins this turn."
    (in "score-clear" w.story)
      "Under the clear rule, Ciro's counter doesn't count. Faris wins this turn."
    (in "compare" w.story)
      "Ciro's counter touches the chalk and is nearer the center. Faris's counter is clear of the chalk."
    True
      "The two counters are on the board. The players haven't finished comparing them."))

(defn enzo-state [w]
  (cond
    (in "change-mind" w.story)
      "Enzo saw that the chalk edge was uneven. He is willing to count a counter on the chalk."
    (in "compare" w.story)
      "Enzo has seen the uneven chalk and the two counters, but hasn't said whether he would change the rule."
    (in "slide-strip" w.story)
      "Enzo has seen the edge that was under the strip. He hasn't compared both counters yet."
    True
      "Enzo wants the old rule kept. He hasn't seen the whole edge under the strip yet."))

(setv story-type
 (connected-story
  "Enzo's Bottle and the Chalk Edge"
  road.id
  "Clack! A counter hits the chalk edge of a small game board on the paved side of Market Walk. Ciro calls it a win. Faris says it doesn't count. Enzo, holding his brown bottle, looks from one to the other. A narrow strip covers part of the chalk. The game has stopped with both counters still on the board."
  "Find out what happened at the chalk edge, then help the players settle this turn."
  {"chalk-end" #("chalk-winner" "The yellow star stays on Ciro's side of the board.")
   "clear-end" #("clear-winner" "The yellow star stays on Faris's side of the board.")}
  #((Beat "call-turn" "hear-call" ciro.id
     "Ciro points at the blue counter. ‘It's nearer the center. I won.’ Faris's red counter is farther along the board, but clearly inside the chalk. Enzo says the old rule is that a counter touching the chalk is out. Ciro looks down at the blue counter again. ‘Then why did we draw the line so thick?’"
     "Ciro argued about whether his counter counts."
     :pattern "hear ?thing call the turn")

    (Beat "faris-throw" "hear-throw" faris.id
     "Faris keeps his hands behind his back. ‘Mine stopped inside. Ciro's is on the line. That's what we said before we started.’ He looks at the blue counter, then at Ciro. ‘I didn't say mine was nearer. I said yours was out.’ He wants the score for the turn to be as they first agreed, not for the turn to be played again."
     "Faris explained why he wants the old rule."
     :after #("call-turn") :pattern "ask ?thing about his throw")

    (Beat "draw-arrow" "draw-arrow" ciro.id
     "You draw a small chalk arrow on the board, pointing to its center. Ciro crouches beside you. From the arrow, the blue counter is nearer than the red one; both players can see the difference. The arrow doesn't decide whether a counter on the edge counts. Faris nods at it anyway. ‘That part is right,’ he says."
     "The visitor marked the center without moving either counter."
     :after #("faris-throw") :reveal #(#(arrow board))
     :pattern "draw the arrow with ?thing")

    (Beat "test-shadow" "test-shadow" enzo.id
     "Enzo lowers his bottle onto the board and leans over it. ‘There. The dark bit is the edge, isn't it?’ The shadow of the bottle falls across the strip and the chalk. Ciro tries to follow Enzo's finger, but the shadow makes the pale chalk harder to see. ‘I can't tell where you're pointing,’ he says."
     "Enzo set his bottle on the board and made a shadow."
     :after #("draw-arrow") :reveal #(#(bottle.id board))
     :pattern "test the shadow with ?thing")

    (Beat "clear-shadow" "clear-shadow" enzo.id
     "Enzo lifts the bottle himself and sets it on the mat beside the board. The shadow moves away. ‘Oh. I've made that worse, haven't I?’ he says, with a quick smile. The pale chalk shows again, although the narrow strip still covers part of it. Faris bends closer without touching either counter."
     "Enzo moved his bottle from the board to the mat."
     :after #("test-shadow") :reveal #(#(bottle.id mat))
     :pattern "clear the shadow with ?thing")

    (Beat "slide-strip" "slide-strip" ciro.id
     "At Ciro's nod, you slide the narrow strip off the board and onto the mat. Under it, the chalk line is wide in one place and thin in another. A small pale patch runs out from its edge. ‘I thought that was a straight edge,’ Enzo says. Ciro points to the patch, keeping his finger clear of the counters."
     "The visitor moved the strip and uncovered uneven chalk."
     :after #("clear-shadow") :reveal #(#(strip mat))
     :pattern "slide the strip with ?thing")

    (Beat "compare" "compare-counters" faris.id
     "You and Faris look along the uncovered chalk. The blue counter touches the broad part of the line; the red counter is clear of it. The blue one is nearer the center arrow. Faris follows the thin part of the chalk with his eye. ‘It isn't the same width all the way round,’ he says."
     "The players compared the counters with the uncovered line."
     :after #("slide-strip") :pattern "compare the counters with ?thing")

    (Beat "change-mind" "change-mind" enzo.id
     "Enzo studies the pale patch. ‘I wanted a clear rule, but I thought we'd drawn a clear line. We didn't.’ He offers a change: for this turn, a counter touching chalk may count. Faris can still ask to keep the first rule. Ciro can ask for the change. Enzo waits for you to help them choose."
     "The uneven chalk made Enzo willing to change the rule."
     :after #("compare") :pattern "ask ?thing what he thinks")

    (Beat "choose-chalk" "choose-chalk" ciro.id
     "Ciro asks to count the chalk as part of the game. ‘I aimed for the middle, not the line,’ he says. Faris looks at his own counter and gives a small nod. ‘All right. This time.’ Enzo reaches for a card, but hasn't set it out yet. Neither counter moves while they decide."
     "The players chose the chalk rule for this turn."
     :after #("change-mind") :group "turn-rule"
     :pattern "choose to count chalk with ?thing")

    (Beat "set-chalk" "set-chalk" enzo.id
     "Enzo brings out a card marked with a broad chalk stroke and sets it on the board. ‘On the chalk counts,’ he says. Ciro runs a finger beside the card, not across it. Faris asks whether they still use the center arrow. ‘Yes,’ says Enzo. The two counters remain where their throws stopped."
     "Enzo placed the chalk rule card on the board."
     :after #("choose-chalk") :reveal #(#(chalk-card board))
     :pattern "set the chalk rule with ?thing")

    (Beat "score-chalk" "score-chalk" faris.id
     "Faris looks from the card to the arrow. ‘Blue counts, and blue is nearer.’ He takes a yellow star from beside him and sets it on Ciro's side of the board. Ciro's face lights up. The blue counter hasn't moved: the new rule, not another throw, has changed which counter wins."
     "Faris placed the star on Ciro's side under the chalk rule."
     :after #("set-chalk") :reveal #(#(star ciro-side))
     :pattern "score the chalk turn with ?thing")

    (Beat "chalk-end" "finish-chalk" ciro.id
     "Ciro gives Faris a quick smile. ‘Your throw was good. I thought you'd won when Enzo first spoke.’ Faris taps the board beside the red counter. ‘Next time I want a turn after you, not before.’ Enzo laughs and leaves the bottle on the mat while the two look at the yellow star."
     "Ciro won the turn under the changed rule."
     :after #("score-chalk") :pattern "finish the chalk game with ?thing")

    (Beat "choose-clear" "choose-clear" faris.id
     "Faris asks to keep the rule they used for the throws. ‘I knew I had to stay off the chalk. I tried for that.’ Ciro looks at the broad patch, then nods. ‘All right. But let's draw a thinner line next time.’ Enzo reaches for a card; no counter moves as they decide."
     "The players chose to keep the clear rule for this turn."
     :after #("change-mind") :group "turn-rule"
     :pattern "choose to stay clear with ?thing")

    (Beat "set-clear" "set-clear" enzo.id
     "Enzo brings out a card marked with a clear space beside a chalk stroke and sets it on the board. ‘Clear of the chalk counts,’ he says. Faris follows the edge with his eye. Ciro checks the center arrow once more, then sits back on his heels. Both counters stay where they stopped."
     "Enzo placed the clear rule card on the board."
     :after #("choose-clear") :reveal #(#(clear-card board))
     :pattern "set the clear rule with ?thing")

    (Beat "score-clear" "score-clear" ciro.id
     "Ciro looks at the card, then at the broad patch of chalk under his counter. ‘Blue is out. Red wins.’ He takes a yellow star from beside him and sets it on Faris's side of the board. Faris lets out a breath and grins. Neither player needs to move a counter to see the result."
     "Ciro placed the star on Faris's side under the clear rule."
     :after #("set-clear") :reveal #(#(star faris-side))
     :pattern "score the clear turn with ?thing")

    (Beat "clear-end" "finish-clear" faris.id
     "Faris points at the thin part of the line. ‘Can I help draw the next one?’ Ciro gives him the chalk. ‘Yes, and I'll help make it the same width.’ Enzo smiles at the yellow star on Faris's side. His bottle stays on the mat while the players look for a clear space to begin again."
     "Faris won the turn under the original rule."
     :after #("score-clear") :pattern "finish the clear game with ?thing")

    (Beat "bottle-detail" "discuss-bottle" enzo.id
     "Enzo turns his hand palm up. ‘It's my bottle. The base is steel, and the brown part is easy for me to grip.’ He smiles at the game. ‘I brought it out with me. I can move it if we need more room.’ He doesn't offer it as a counter, and nobody needs to drink from it for the game."
     "Enzo described his own bottle."
     :pattern "ask ?thing about his bottle")

    (Beat "aim-detail" "discuss-aim" ciro.id
     "Ciro holds one hand flat over the board, then pulls it back. ‘I was trying for the center, but I pushed the blue counter too far across. I saw it stop by the chalk.’ He speaks quietly, without claiming that Faris saw the same thing. ‘I wanted to see if being nearest was enough.’"
     "Ciro described his aim and what he saw."
     :after #("call-turn") :pattern "ask ?thing about his aim")

    (Beat "throw-detail" "discuss-push" faris.id
     "Faris shows you his throwing hand. ‘I gave the red one a little push, not a big one.’ He makes the motion again in the air. ‘I wanted it inside. It went farther from the center than I meant.’ He glances at Ciro. ‘I can say that without saying his throw was bad.’"
     "Faris described the push he gave his counter."
     :after #("faris-throw") :pattern "ask ?thing about the push")

    (Beat "edge-detail" "discuss-edge" enzo.id
     "Enzo points to the place the strip had covered. ‘I saw a dark edge first and thought it was straight. When the strip came away, I could see the pale patch beside it.’ He rubs his thumb against his finger. ‘I was looking at the strip, not all the chalk. That was my mistake.’"
     "Enzo described what the strip had hidden from him."
     :after #("slide-strip") :pattern "ask ?thing about the hidden edge")

    (Beat "center-detail" "discuss-center" ciro.id
     "Ciro points toward the chalk arrow. ‘The center is what we aimed for. We weren't trying to touch the edge.’ He spreads his hands to show the two different distances. ‘Faris got his counter clear of the chalk. Mine stopped nearer the arrow. Both things happened, even if only one counter can win.’"
     "Ciro distinguished distance from the edge rule."
     :after #("compare") :pattern "ask ?thing about the center"))
  :rooms [road.id avenue.id home.id]
  :closed [home.id]
  :cast {enzo.id road.id ciro.id road.id faris.id road.id}
  :props {bottle.id enzo.id
          board road.id mat road.id strip board arrow None
          ciro-counter board faris-counter board
          ciro-side board faris-side board
          chalk-card None clear-card None star None}
  :local
   {board (Entity "feature" "the game board" #("board")
           "A small board with a chalk edge and a center.")
    mat (Entity "feature" "the game mat" #("mat")
         "A mat beside the board, with room for the strip and the bottle.")
    strip (Entity "feature" "the narrow strip" #("strip")
           "A narrow strip that was lying across part of the chalk.")
    arrow (Entity "feature" "the chalk arrow" #("arrow")
           "A small chalk arrow pointing toward the center.")
    ciro-counter (Entity "feature" "the blue counter" #("blue counter" "blue")
                  "Ciro's blue counter is nearer the center and touches the chalk.")
    faris-counter (Entity "feature" "the red counter" #("red counter" "red")
                   "Faris's red counter is clear of the chalk.")
    ciro-side (Entity "feature" "the blue side" #("blue side")
               "The side of the board for Ciro's result.")
    faris-side (Entity "feature" "the red side" #("red side")
                "The side of the board for Faris's result.")
    chalk-card (Entity "feature" "the chalk rule card" #("chalk card")
                "A card marked with a broad chalk stroke: on the chalk counts.")
    clear-card (Entity "feature" "the clear rule card" #("clear card")
                "A card showing a clear space beside a chalk stroke.")
    star (Entity "feature" "the yellow star" #("star")
          "A small yellow star for the winner of the turn.")}
  :details {road.id "The paved side of Market Walk has room for a small game board. East Avenue joins the street."
            avenue.id "East Avenue joins Market Walk."
            bottle.id "A small brown bottle with gray trim and a steel base."}
  :aliases {enzo.id #("enzo") ciro.id #("ciro") faris.id #("faris")
            bottle.id #("bottle")}
  :fixtures [bottle.id board mat strip arrow ciro-counter faris-counter
             ciro-side faris-side chalk-card clear-card star]
  :open-holders {board "on" mat "on" ciro-side "on" faris-side "on"}
  :answers {"where is enzos bottle" bottle-place
            "where is the strip" strip-place
            "where is the arrow" arrow-place
            "where is the star" star-place
            "what is the rule" rule-state
            "who wins the turn" turn-state
            "what does enzo think" enzo-state}
  :village v))

(setv common
 #("hear ciro call the turn"
   "ask faris about his throw"
   "draw the arrow with ciro"
   "test the shadow with enzo"
   "clear the shadow with enzo"
   "slide the strip with ciro"
   "compare the counters with faris"
   "ask enzo what he thinks"))

(setv walkthroughs
 {"chalk-end" (+ common
   #("choose to count chalk with ciro"
     "set the chalk rule with enzo"
     "score the chalk turn with faris"
     "finish the chalk game with ciro"))
  "clear-end" (+ common
   #("choose to stay clear with faris"
     "set the clear rule with enzo"
     "score the clear turn with ciro"
     "finish the clear game with faris"))})

(setv optional-walkthroughs
 {"chalk-end" (+ common
   #("ask enzo about his bottle"
     "ask ciro about his aim"
     "ask faris about the push"
     "ask enzo about the hidden edge"
     "ask ciro about the center"
     "choose to count chalk with ciro"
     "set the chalk rule with enzo"
     "score the chalk turn with faris"
     "finish the chalk game with ciro"))
  "clear-end" (+ common
   #("ask enzo about his bottle"
     "ask ciro about his aim"
     "ask faris about the push"
     "ask enzo about the hidden edge"
     "ask ciro about the center"
     "choose to stay clear with faris"
     "set the clear rule with enzo"
     "score the clear turn with ciro"
     "finish the clear game with faris"))})
