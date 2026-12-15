"A chalk edge and a pair of warm gloves."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "lise-clay-gloves")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row"))

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "trim") "gray")
             (= (gloves.attribute "loan") "ask")))
(assert (and (= (gloves.one "owner") lise.id)
             (gloves.allowed? "shift" lise.id)
             (gloves.allowed? "lend" lise.id)))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")
             (= (get rin.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (gloves.one "kept-at") home.id)))
(assert (and (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("lise-clay-gloves" "lise-clay" "sid-clay"
                     "rin-dan" "maplefold-25-acorn-row" "acorn-row")
      edge "chalk-turn-edge"
      sid-spot "chalk-turn-sid-spot"
      rin-spot "chalk-turn-rin-spot"
      launch "chalk-turn-launch"
      ledge "chalk-turn-ledge"
      counter "chalk-turn-counter"
      line "chalk-turn-line")

(defn counter-place [w] (at-item w counter))
(defn glove-place [w] (at-item w gloves.id))

(defn rule-state [w]
  (cond
    (in "choose-award" w.story)
      "For this game, a counter on the edge gives a point to the other player."
    (in "choose-replay" w.story)
      "For this game, a counter on the edge scores nothing and that throw is played again."
    (in "weigh-rules" w.story)
      "The old rule counts a touch. Lise has offered two changes, but neither has been chosen."
    True
      "The players started with a touch counting as a point. They have not changed that rule yet."))

(defn score-state [w]
  (cond
    (in "count-award" w.story)
      "Rin has two points and Sid has one. The edge point went to Rin."
    (in "check-replay" w.story)
      "Sid has two points and Rin has one. Sid's replay landed inside."
    (in "throw-replay" w.story)
      "Each player had one point before the replay. Sid's new throw is inside, waiting for Rin to check it."
    (in "reset-counter" w.story)
      "Each player has one point. The edge throw has been set aside for a replay."
    (in "move-award" w.story)
      "The counter is at Rin's score spot. Rin has not counted the point given to them aloud yet."
    (in "choose-award" w.story)
      "Each player had one point before the edge throw. The new rule gives that edge point to Rin."
    (in "choose-replay" w.story)
      "Each player had one point before the edge throw. The edge scores nothing under the chosen rule."
    True
      "Each player had one point before Sid's edge throw. Under the old touch rule, Sid would have two."))

(defn winner-state [w]
  (cond
    (in "count-award" w.story) "Rin wins this game, two to one."
    (in "check-replay" w.story) "Sid wins this game, two to one."
    (in "choose-award" w.story) "The edge point will give Rin the win, once it has been counted."
    (in "choose-replay" w.story) "The replay has not been checked yet."
    True "Under the old touch rule Sid would win. The players have not settled this game yet."))

(defn sight-state [w]
  (if (in "trace-edge" w.story)
    "Sid first thought the whole counter was inside. The chalk line showed him that part was outside."
    "Sid says the counter is inside. Rin says it is on the edge; the players have not drawn around it yet."))

(defn next-game [w]
  (if (in "agree-next" w.story)
    "The player who loses this game gets to choose the next game and have its first turn."
    "The players have not agreed who chooses the next game."))

(setv story-type
  (connected-story
    "Sid's Counter on the Chalk"
    road.id
    "A wooden counter lands on the pavement with a clack and stops across a chalk line. ‘Mine!’ says Sid. ‘Not all of it,’ says Rin. Lise stands beside them in her cream wool gloves, looking from the counter to the two players. They have brought a playground game outside on Acorn Row; now one small throw may decide it."
    "Help the players settle the edge throw and play out a changed rule."
    {"award-end" #("rin-wins" "Rin has the game. Sid gets to choose what they play next.")
     "replay-end" #("sid-wins" "Sid has the game. Rin gets to choose what they play next.")}
    #(
      (Beat "hear-sid" "hear-sid" sid.id
        "Sid points at the counter without moving it. ‘We said a touch counts. I've got one point already, and Rin has one. That makes this my second.’ His voice is quiet, but he keeps his finger near the chalk. ‘I thought it was all inside, anyway. Look from here and you can hardly see the line under it.’"
        "Sid claimed the edge throw under the old touch rule."
        :pattern "hear the throw from ?thing")

      (Beat "hear-rin" "hear-rin" rin.id
        "Rin crouches on the other side. ‘I have one too. If his goes on the line and still counts, I don't get another turn.’ They press a finger against the pavement, beside the counter rather than on it. ‘I want to know where the edge really is. Then can we make a rule we both like?’"
        "Rin asked to see the edge and consider the rule again."
        :after #("hear-sid") :pattern "hear the edge from ?thing")

      (Beat "trace-edge" "trace-edge" lise.id
        "You draw a thin chalk line beside the counter while Lise holds the chalk steady at the far end. A little blue wood lies beyond the old ring. Sid moves his head and sees it. ‘Oh. I thought the whole thing was in.’ Rin smiles, then their smile disappears. ‘But we did say a touch counted,’ they admit."
        "The visitor drew along the edge; Sid saw that part of the counter was outside."
        :after #("hear-rin") :reveal #(#(line edge))
        :pattern "trace the line with ?thing")

      (Beat "set-gloves" "set-gloves" lise.id
        "Lise rubs her gloved hands together. ‘These kept my fingers warm on the walk. I need a bare hand for the chalk now.’ She pulls off her cream wool gloves and lays the pair on the low ledge beside her. The gray trim catches the light. She keeps the chalk; the gloves are hers, not a prize in the game."
        "Lise placed her gloves on the ledge."
        :after #("trace-edge") :reveal #(#(gloves.id ledge))
        :pattern "ask ?thing to set her gloves aside")

      (Beat "weigh-rules" "weigh-rules" lise.id
        "Lise draws two small marks well away from the counter. ‘We could give an edge point to the other player,’ she says. ‘Or an edge could score nothing, with the throw played again.’ Sid considers the marks. Rin taps the second, then looks at the first. Neither has picked one yet, and the counter stays across the line."
        "Lise offered an edge point or a replay."
        :after #("set-gloves") :pattern "weigh the rules with ?thing")

      (Beat "agree-next" "agree-next" rin.id
        "‘I don't want to stop playing after this,’ Rin says. Sid nods. You suggest that whoever loses chooses the next game and gets its first turn. ‘Even if it's my game?’ Sid asks. ‘Even then,’ says Rin. Lise leaves the two chalk marks where they are. The players are ready to choose how to settle this throw."
        "The player who loses gets the choice and first turn of the next game."
        :after #("weigh-rules") :pattern "settle the next game with ?thing")

      (Beat "choose-award" "choose-award" rin.id
        "You point to Lise's first mark. Rin reads it aloud: ‘Edge point to the other player.’ Sid looks at the counter, then at Rin. ‘That means you get this point, not me. All right. I want to see it counted where it goes.’ Rin agrees. The counter is still on the edge; nobody has moved it yet."
        "The players chose to give an edge point to the other player."
        :after #("agree-next") :group "edge-rule"
        :pattern "choose the edge award with ?thing")

      (Beat "move-award" "move-award" rin.id
        "At Rin's invitation, you lift the actual blue counter from the chalk edge and set it on Rin's score spot. A pale gap appears where it covered the line. Rin watches your hand all the way across. Sid bends to see the uncovered chalk. ‘That bit really was outside,’ he says. Rin has not counted the point aloud yet."
        "The visitor moved the counter from the edge to Rin's score spot."
        :after #("choose-award") :reveal #(#(counter rin-spot))
        :pattern "move the award with ?thing")

      (Beat "count-award" "count-award" rin.id
        "Rin points once at their first chalk mark and once at the counter. ‘Two for me. One for Sid.’ They look up as if expecting him to start an argument. He shakes his head. ‘I would have won with the old rule. This time I don't.’ Lise smiles at the clear space where the counter covered the line."
        "Rin counted the point and won two to one."
        :after #("move-award") :pattern "count the award with ?thing")

      (Beat "award-end" "award-end" sid.id
        "Sid presses his lips together, then points to an open patch of pavement. ‘I choose hopscotch next. And I get the first turn.’ Rin laughs. ‘I'll draw the squares!’ The blue counter remains at Rin's score spot while Sid marks the first square with a shoe. Losing has given him a real choice, and he uses it at once."
        "Sid chose hopscotch and the first turn after Rin's win."
        :after #("count-award") :pattern "start the next choice with ?thing")

      (Beat "choose-replay" "choose-replay" sid.id
        "You point to Lise's second mark. ‘No point for the edge, and the same throw again,’ Sid reads. Rin nods. ‘I can see if the next one is really in.’ Sid agrees to the change even though the old rule would give him the game now. The counter remains across the line until someone moves it."
        "The players chose to replay an edge throw."
        :after #("agree-next") :group "edge-rule"
        :pattern "choose the replay with ?thing")

      (Beat "reset-counter" "reset-counter" sid.id
        "You lift the blue counter off the chalk edge and set it at the starting mark. The uncovered line runs across the place where it lay. ‘One each,’ Sid says. He holds his hand back until Rin has seen the starting mark too. Lise gives them room; the next throw has not happened yet."
        "The visitor moved the counter to the starting mark for Sid's replay."
        :after #("choose-replay") :reveal #(#(counter launch))
        :pattern "reset the counter with ?thing")

      (Beat "throw-replay" "throw-replay" sid.id
        "Sid picks up the counter and sends it sliding over the pavement. It turns once and lands inside his score spot with a dry clack. He starts to raise both hands, then stops. ‘Rin, you look first.’ Rin comes around to his side of the chalk. Lise watches without calling the point for either player."
        "Sid replayed the throw and landed the counter inside his score spot."
        :after #("reset-counter") :reveal #(#(counter sid-spot))
        :pattern "watch the replay with ?thing")

      (Beat "check-replay" "check-replay" rin.id
        "Rin crouches close, then moves to the other side of the counter. A little pavement shows between the blue wood and every part of the chalk ring. ‘Inside,’ they say. ‘That's two for you and one for me.’ Sid lets his hands go up at last. Rin reaches toward the chalk, already thinking about another game."
        "Rin checked the replay; Sid won two to one."
        :after #("throw-replay") :pattern "check the replay with ?thing")

      (Beat "replay-end" "replay-end" rin.id
        "‘I choose hopscotch,’ Rin says. ‘And I go first.’ Sid offers them the chalk and points to a clear patch. The blue counter stays inside his score spot, where Rin checked it. Rin draws the first square with a long, careful side. They have lost this game, but the next one begins with their choice and their turn."
        "Rin chose hopscotch and the first turn after Sid's win."
        :after #("check-replay") :pattern "start the next choice beside ?thing")

      (Beat "ask-first-score" "ask-first-score" rin.id
        "Rin holds up one finger for each player. ‘Before that edge throw, Sid had one and I had one. Mine was right inside. His first one was too.’ They spread their fingers apart. ‘Those aren't the ones we were having an argument about.’ Lise nods; the earlier points stay the same whichever new rule the players use."
        "Rin described the two earlier clean points."
        :after #("hear-rin") :pattern "ask ?thing about the first points")

      (Beat "ask-sight" "ask-sight" sid.id
        "Sid squints along the pavement again. ‘From where I stood, the blue covered the chalk. I thought that meant all of it was inside.’ He gives a short laugh. ‘It only meant I couldn't see under it. When you drew beside it, I could see the bit on the other side.’ He doesn't claim the old rule was different."
        "Sid explained his mistake about the counter's edge."
        :after #("trace-edge") :pattern "ask ?thing what he first saw")

      (Beat "ask-wool" "ask-wool" lise.id
        "Lise points toward her gloves. ‘Wool, with gray trim. They keep my hands warm when I'm out, and I like having my fingers free for chalk.’ She rubs a pale mark from her thumb. ‘I brought them from home for the walk. They aren't part of the score, even if they are beside the game.’"
        "Lise described her wool gloves and why she brought them."
        :after #("set-gloves") :pattern "ask ?thing about her gloves")

      (Beat "ask-old-rule" "ask-old-rule" sid.id
        "‘We did say a touch counted,’ Sid tells you. ‘Rin remembered that too. I wasn't making up the rule; I was wrong about where the whole counter was.’ He taps his own boot against the pavement. ‘Changing the rule now only works if we both agree to use it for this throw.’"
        "Sid separated his mistake from the old touch rule."
        :after #("weigh-rules") :pattern "ask ?thing about the old rule")

      (Beat "ask-next" "ask-next" rin.id
        "Rin puts a hand on each knee. ‘Choosing the next game is good. Getting the first turn is good too.’ They look at Sid. ‘If you lose, you can choose one I don't know yet. If I lose, you have to play mine.’ Sid grins. The promise is for the next game, not an extra point in this one."
        "Rin explained what the next game's first choice means."
        :after #("agree-next") :pattern "ask ?thing about the next choice")

      (Beat "ask-line" "ask-line" lise.id
        "Lise follows the fresh thin line with a finger, stopping short of the chalk. ‘That showed us where the old ring ran beside the counter. It didn't decide which rule to use.’ She brushes chalk from her bare hand. ‘You can see a small mark better from more than one side. Sid and Rin both came around for a look.’"
        "Lise explained what the tracing showed."
        :after #("trace-edge") :pattern "ask ?thing about the chalk line")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lise.id road.id sid.id road.id rin.id road.id}
    :props {gloves.id lise.id
            edge road.id sid-spot road.id rin-spot road.id
            launch road.id ledge road.id counter edge line None}
    :local
      {edge (Entity "feature" "the chalk edge" #("edge")
                    "The edge of the chalk ring crosses the paved playing area.")
       sid-spot (Entity "feature" "Sid's score spot" #("sid spot")
                        "A chalk score spot for Sid, with room for the counter.")
       rin-spot (Entity "feature" "Rin's score spot" #("rin spot")
                        "A chalk score spot for Rin, with room for the counter.")
       launch (Entity "feature" "the starting mark" #("starting mark")
                      "A chalk mark where a player can start a throw.")
       ledge (Entity "feature" "the low ledge" #("ledge")
                     "A low ledge beside the paved playing area.")
       counter (Entity "feature" "the blue counter" #("counter")
                       "A flat wooden counter with a blue face.")
       line (Entity "feature" "the thin chalk line" #("thin line")
                    "A thin line drawn beside the old chalk edge.")}
    :details
      {gloves.id "Lise's cream wool gloves have gray trim. They are a small, light pair."
       lise.id "Lise speaks in a low voice and has a quick smile."
       sid.id "Sid speaks quietly and watches the chalk closely."
       rin.id "Rin has a quick smile and likes to see the edge from both sides."
       road.id "Paved Acorn Row bends past the houses. Chalk marks lie on a clear patch beside the path."}
    :aliases {lise.id #("lise") sid.id #("sid") rin.id #("rin")
              gloves.id #("gloves")}
    :fixtures [gloves.id edge sid-spot rin-spot launch ledge counter line]
    :open-holders {edge "on" sid-spot "on" rin-spot "on"
                   launch "on" ledge "on"}
    :answers {"where is the counter" counter-place
              "where are lises gloves" glove-place
              "what is the rule" rule-state
              "what is the score" score-state
              "who wins" winner-state
              "what did sid see" sight-state
              "who chooses the next game" next-game}
    :village v))

(setv common
  #("hear the throw from sid"
    "hear the edge from rin"
    "what did sid see"
    "trace the line with lise"
    "what did sid see"
    "where are lises gloves"
    "set aside"
    ))

(setv common
  #("hear the throw from sid"
    "hear the edge from rin"
    "what did sid see"
    "trace the line with lise"
    "what did sid see"
    "where are lises gloves"
    "ask lise to set her gloves aside"
    "where are lises gloves"
    "weigh the rules with lise"
    "settle the next game with rin"
    "where is the counter"))

(setv award-route
  #("choose the edge award with rin"
    "where is the counter"
    "what is the rule"
    "move the award with rin"
    "where is the counter"
    "count the award with rin"
    "who wins"
    "start the next choice with sid"))

(setv replay-route
  #("choose the replay with sid"
    "where is the counter"
    "what is the rule"
    "reset the counter with sid"
    "where is the counter"
    "watch the replay with sid"
    "where is the counter"
    "check the replay with rin"
    "who wins"
    "start the next choice beside rin"))

(setv walkthroughs
  {"award-end" (+ common award-route)
   "replay-end" (+ common replay-route)})

(setv optional-walkthroughs
  {"award-end"
   (+ common
      #("ask rin about the first points"
        "ask sid what he first saw"
        "ask lise about her gloves"
        "ask sid about the old rule"
        "ask rin about the next choice"
        "ask lise about the chalk line"
        "what is the score"
        "who chooses the next game")
      award-route)
   "replay-end"
   (+ common
      #("ask lise about her gloves"
        "ask sid about the old rule"
        "ask rin about the first points"
        "ask lise about the chalk line")
      replay-route)})
