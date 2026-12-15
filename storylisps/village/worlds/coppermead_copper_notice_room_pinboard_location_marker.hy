"Ula's marker and a game on Bell Green that players disagree about."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "copper-notice-room-pinboard-location-marker")
      notice (v.fact "copper-notice-room")
      pinboard (v.fact "copper-notice-room-pinboard")
      bell (v.fact "bell-green")
      copper (v.fact "copper-way")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur"))

(assert (and (= (marker.one "owner") notice.id)
             (= (marker.one "kept-at") pinboard.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "hue") "red")
             (marker.allowed? "shift" ula.id)
             (marker.allowed? "lend" ula.id)))
(assert (and (= (notice.one "street") bell.id)
             (= (pinboard.one "building") notice.id)
             (= (get (get pinboard.slots "shelf") "access") "keeper")))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (bell.attribute "access") "open")
             (in copper.id (bell.targets "joins"))))

(setv entry-room bell.id
      anchor-facts #("copper-notice-room-pinboard-location-marker"
                     "copper-notice-room" "copper-notice-room-pinboard"
                     "bell-green" "ula-dunn" "ren-tan" "selma-kaur")
      stone "edge-game-blue-stone"
      stripe "edge-game-stripe"
      square "edge-game-square"
      far "edge-game-far-paving"
      card "edge-game-start-card"
      dot "edge-game-ren-dot")

(defn marker-place [w]
  (at-item w marker.id))

(defn stone-place [w]
  (at-item w stone))

(defn ruling [w]
  (cond
    (in "tilt-stone" w.story)
      "Ula first called the stone clear of the stripe. Chalk underneath showed that it had touched. Her first call would have given Ren the game."
    (in "ula-call" w.story)
      "Ula called the stone clear of the stripe and outside. Selma says it touched; the underside has not yet been checked."
    (in "hear-ren" w.story)
      "Ren says Selma's last throw is out. Ula has not yet explained her call."
    True
      "Ren and Selma disagree over Selma's last throw. Ula has not yet explained her call."))

(defn chosen-rule [w]
  (cond
    (in "choose-stripe" w.story)
      "They agreed that a stone touching the stripe counts in for this game."
    (in "choose-replay" w.story)
      "They agreed to replay this edge throw, which was in question, then count a clear landing."
    (in "compare-rules" w.story)
      "The stripe rule and the replay are both on offer; neither has been chosen."
    True
      "No new rule has been chosen."))

(defn score [w]
  (cond
    (in "stripe-end" w.story)
      "Selma won the tie throw and holds the blue stone."
    (in "selma-throw" w.story)
      "Selma's tie throw landed nearer the center than Ren's. She has won, but the stone is still on the square."
    (in "replay-end" w.story)
      "Selma's replay missed. Ren won and holds the blue stone."
    (in "replay-score" w.story)
      "Selma's replay missed, so Ren has won. The stone is still on the far paving."
    (in "replay-throw" w.story)
      "Selma's replay is on the far paving. They have not yet counted that landing."
    (in "award-point" w.story)
      "The stripe counted in: one point each. The tie throws are still to be settled."
    (in "choose-stripe" w.story)
      "The stripe rule has been chosen, but Selma's point has not yet been counted."
    True
      "Ren has one point and Selma has none so far. Her last throw, which they disagree about, has not been counted."))

(defn marker-work [w]
  (cond
    (or (in "stripe-end" w.story) (in "replay-end" w.story))
      "Ula has picked up the marker and plans to return it to the pinboard shelf."
    (in "mark-start" w.story)
      "Ula set the red marker on the start card. It marks the place for the throws, not the score."
    True
      "Ula has the pinboard marker. She brought it out briefly to show the visitor and has not set it down."))

(setv story-type
  (connected-story
    "Ula's Red Marker and the Blue Stone"
    bell.id
    "A blue stone stops against a chalk stripe on Bell Green. ‘Out!’ says Ren. ‘It touched the line,’ says Selma. Ula has just come from the Notice Room with its red pinboard marker in her hand. She looks from the stone to the two players. Ren has one point; this is Selma's last throw. The winner gets the blue stone to hold until their next game."
    "Help the players settle the throw in question and play out their choice."
    {"stripe-end" #("stripe-win" "Selma closes her hand around the blue stone. Ula has the red marker ready to return to its shelf.")
     "replay-end" #("replay-win" "Ren closes his hand around the blue stone. Ula has the red marker ready to return to its shelf.")}

    #((Beat "hear-ren" "hear-ren" ren.id
       "Ren points at the chalk without touching the stone. ‘One point to me, none to Selma. If that last throw is out, I've won.’ His voice is soft, but he keeps his finger there. ‘We said the stone must land in the square. I thought the stripe was outside it.’ Selma folds her arms and asks who said that before the game began."
       "Ren claimed the throw was out and the game was his."
       :pattern "hear the dispute from ?thing")

      (Beat "hear-selma" "hear-selma" selma.id
       "Selma crouches beside the square. ‘I aimed for the edge. I thought a touch would do.’ She does not pick up the stone. There is chalk on the paving and a pale streak beside it, but from here she cannot see the underside of the stone. ‘I'm not asking Ren to forget his point,’ she says. ‘I want my last throw counted as we actually find it.’"
       "Selma said she intended an edge throw."
       :after #("hear-ren") :pattern "hear the edge from ?thing")

      (Beat "ula-call" "ula-call" ula.id
       "Ula bends over, her red marker still in her hand. ‘I called it out. I thought the stone was clear of the stripe, all the way on the far side.’ Ren smiles, then stops when Selma shakes her head. Ula's first call would give him the game at one point to none. ‘Let's find out what I saw,’ she says."
       "Ula explained the call that would have made Ren the winner."
       :after #("hear-selma") :pattern "hear the first call from ?thing")

      (Beat "mark-start" "mark-start" ula.id
       "Ula sets her red wooden marker on a small card at the start of the game. ‘I brought it out to show you how I mark the pinboard place. It can mark our place to start for a moment too.’ The dull red oval stands out against the pale card. She keeps the shelf marker under her care; the blue stone is still by the stripe."
       "Ula set the pinboard marker on the start card."
       :after #("ula-call") :reveal #(#(marker.id card))
       :pattern "ask ?thing to mark the start")

      (Beat "compare-edge" "compare-edge" selma.id
       "Selma holds her hand above the stripe, leaving the stone where it stopped. The chalk line has a broad, uneven edge, and the stone is round. ‘There,’ she says. ‘You can see why I thought it touched, but you can't see underneath from here.’ Ren kneels on the other side. Ula asks you to turn it into the square so all three can see."
       "Selma showed why the underside matters."
       :after #("mark-start") :pattern "study the chalk edge with ?thing")

      (Beat "tilt-stone" "tilt-stone" stone
       "You tilt the blue stone toward the light and roll it into the square. A thin white mark runs across its underside. Ula catches her breath. ‘I was wrong. It did touch the chalk.’ Ren rubs a finger over the pale mark, then looks at Selma. The stone is now in the square; the mark is evidence of where it touched before you moved it."
       "The underside showed chalk; the stone moved into the square."
       :after #("compare-edge") :reveal #(#(stone square))
       :pattern "tilt ?thing toward the light")

      (Beat "compare-rules" "compare-rules" ula.id
       "‘I counted a clear miss, and it wasn't one,’ Ula says. Ren wants a replay: if players disagree about the landing, the player throws again. Selma wants the stripe to count as part of the square. Ula asks you to choose which rule they will use for this game. If Selma gets the point, the score will be level and they will each make a tie throw."
       "Ula offered the stripe rule or a replay for this game."
       :after #("tilt-stone") :pattern "weigh the two rules with ?thing")

      (Beat "choose-stripe" "choose-stripe" ula.id
       "You choose Selma's rule: a stone touching the chalk stripe counts in. Ula says it aloud, and Ren nods, though he makes a face at the broad line. ‘All right. The edge is part of the square this time.’ Selma smiles at him. The blue stone stays where you rolled it; Ula has not yet added the point in question."
       "The players agreed to the stripe rule; the stone stayed in place."
       :after #("compare-rules") :group "edge-game-rule"
       :pattern "choose the stripe rule with ?thing")

      (Beat "award-point" "award-point" selma.id
       "Selma points to the chalk on the underside of the blue stone. Under the new rule, her last throw counts. Ula counts one point for Selma, matching Ren's one. ‘A tie,’ Selma says, and gives a small bow. Ren laughs. Each will now roll the same stone from Ula's red marker; the landing nearer the center wins."
       "Selma's edge throw counted, making the score one each."
       :after #("choose-stripe") :pattern "count the edge point with ?thing")

      (Beat "ren-throw" "ren-throw" ren.id
       "Ren picks up the blue stone, goes to the red start marker, and rolls. The stone taps the paving and comes to rest on the chalk stripe. ‘In, by our new rule,’ he says. He puts a little chalk dot beside the landing before stepping back. The dot will let them compare his throw with Selma's, even though they share one stone."
       "Ren rolled to the stripe and marked his landing."
       :after #("award-point") :reveal #(#(stone stripe) #(dot stripe))
       :pattern "invite the tie throw from ?thing")

      (Beat "selma-throw" "selma-throw" selma.id
       "Selma picks up the stone from Ren's landing and takes it to the start. She rolls slowly. It crosses the stripe and stops near the center of the square, well inside Ren's chalk dot. Ren steps close, compares the two places and lifts both hands. ‘That's nearer. You win.’ The stone remains on the square for the moment."
       "Selma's tie throw landed nearer the center than Ren's."
       :after #("ren-throw") :reveal #(#(stone square))
       :pattern "invite the last roll from ?thing")

      (Beat "stripe-end" "stripe-end" ula.id
       "Ula picks up the blue stone from the square and passes it to Selma. Selma closes her fingers around it, then offers Ren a smile. ‘Next time you can choose the line.’ Ula lifts the red marker from the start card into her own hand. ‘And this one goes back to the pinboard shelf,’ she says, turning toward the Notice Room."
       "Ula gave the blue stone to Selma and recovered the marker."
       :after #("selma-throw") :reveal #(#(stone selma.id) #(marker.id ula.id))
       :pattern "give the stone to selma with ?thing")

      (Beat "choose-replay" "choose-replay" ula.id
       "You choose Ren's replay rule: when players disagree about a landing on the edge, the player throws it again. Selma studies the stripe, then nods. ‘I still think the edge should count, but I'll try again.’ Ula says the new rule applies to this throw in question. The stone stays in the square; no one has made the replay yet."
       "The players agreed to a replay; the stone stayed in place."
       :after #("compare-rules") :group "edge-game-rule"
       :pattern "choose the replay rule with ?thing")

      (Beat "ready-replay" "ready-replay" selma.id
       "Selma takes the blue stone from the square and walks back to the red start marker. She turns the stone in her palm, feeling for the chalk mark. ‘I'll aim farther in this time.’ Ren moves aside so she can see the square. Ula watches from near the start card; she does not move her marker or call the throw in advance."
       "Selma took the stone to prepare her replay."
       :after #("choose-replay") :reveal #(#(stone selma.id))
       :pattern "ready the replay with ?thing")

      (Beat "replay-throw" "replay-throw" selma.id
       "Selma rolls. The blue stone crosses the square, catches a rough bit of paving, and hops clear over the far stripe. It stops on the paving beyond. ‘Oh, come on,’ she says, then laughs at her own throw. Ren goes to the far side and looks down. Nobody has picked the stone up or counted the landing yet."
       "Selma's replay landed beyond the far stripe."
       :after #("ready-replay") :reveal #(#(stone far))
       :pattern "watch the replay from ?thing")

      (Beat "replay-score" "replay-score" ren.id
       "Ren points to the space between the stone and the chalk. ‘That one's clear. It missed.’ Selma comes around to his side and agrees. Her replay gets no point, so Ren's earlier point wins the game. He does not reach for the stone yet. ‘That was a rough bit of paving,’ he says, and Selma asks to see it before their next game."
       "The replay missed, leaving Ren ahead by one point."
       :after #("replay-throw") :pattern "count the replay with ?thing")

      (Beat "replay-end" "replay-end" ula.id
       "Ula picks up the blue stone from the far paving and passes it to Ren. He holds it out for Selma to see the chalk still on one side, then closes his hand. ‘I'll bring it next time,’ he says. Ula picks up the red marker from the start card. She will return the Notice Room marker to its pinboard shelf."
       "Ula gave the blue stone to Ren and recovered the marker."
       :after #("replay-score") :reveal #(#(stone ren.id) #(marker.id ula.id))
       :pattern "give the stone to ren with ?thing")

      (Beat "marker-story" "marker-story" ula.id
       "‘The marker belongs to the Notice Room,’ Ula says. ‘I use it for the pinboard place. I brought it out for a moment because I wanted to show you its red face.’ She turns her hand as if showing the oval again. ‘The high shelf is where I keep it. The blue stone is the game stone; please don't mix them up.’"
       "Ula explained the usual place and purpose of the red marker."
       :after #("hear-ren") :pattern "ask ?thing about the red marker")

      (Beat "ren-wish" "ren-wish" ren.id
       "Ren smiles at the chalk on his fingertips. ‘I like a game that moves along. If we spend all afternoon in an argument about a line, we'll never get another throw.’ He pauses. ‘But I did say the stone was out before I saw its underside. Selma was right to ask us to look. A quick game can still have a clear rule.’"
       "Ren wanted a quick game but accepted the need to look."
       :after #("tilt-stone") :pattern "ask ?thing about a quick game")

      (Beat "selma-wish" "selma-wish" selma.id
       "‘The edge is hard to aim for,’ Selma says, tracing a curve in the air above the chalk. ‘That's why I like it. If a touch counts, a narrow throw can still get something.’ She glances at Ren. ‘He likes a replay because it gives us another go. I like the first throw to matter, even when it's close.’"
       "Selma explained why she likes an edge throw."
       :after #("compare-rules") :pattern "ask ?thing about aiming")

      (Beat "ula-memory" "ula-memory" ula.id
       "Ula taps her forehead. ‘I saw blue beside white and made a quick call. I couldn't see the chalk underneath until you turned the stone.’ She gives a short laugh. ‘My eyes aren't a ruler. Next time I can say what I can see first, and leave the counting until we've agreed what the line means.’"
       "Ula separated her first view from the mark found underneath."
       :after #("tilt-stone") :pattern "ask ?thing about her first view"))

    :rooms [bell.id copper.id]
    :cast {ula.id bell.id ren.id bell.id selma.id bell.id}
    :props {marker.id ula.id
            stone stripe
            stripe bell.id
            square bell.id
            far bell.id
            card bell.id
            dot None}
    :local {stone (Entity "feature" "the blue stone" #("stone")
                    "A small blue game stone, smooth enough to roll.")
            stripe (Entity "feature" "the chalk stripe" #("stripe")
                     "A broad white stripe at the edge of the game square.")
            square (Entity "feature" "the chalk square" #("square")
                     "A square marked on the paving, with room for a stone near its center.")
            far (Entity "feature" "the far paving" #("far paving")
                  "Paving beyond the far chalk stripe.")
            card (Entity "feature" "the start card" #("start card" "card")
                   "A small card on the paving at the players' starting place.")
            dot (Entity "feature" "the chalk dot" #("dot")
                  "A small chalk dot beside Ren's tie throw.")}
    :fixtures [marker.id stone stripe square far card dot]
    :open-holders {stripe "on" square "on" far "on" card "on"}
    :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")
              marker.id #("marker" "red marker")}
    :answers {"where is the marker" marker-place
              "where is the blue stone" stone-place
              "what did ula first call" ruling
              "what rule did they choose" chosen-rule
              "what is the score" score
              "what is the marker for" marker-work}
    :village v))

(setv common
  #("hear the dispute from ren"
    "hear the edge from selma"
    "hear the first call from ula"
    "where is the marker"
    "ask ula to mark the start"
    "where is the marker"
    "study the chalk edge with selma"
    "where is the blue stone"
    "tilt blue stone toward the light"
    "where is the blue stone"
    "weigh the two rules with ula"))

(setv stripe-route
  #("choose the stripe rule with ula"
    "count the edge point with selma"
    "where is the blue stone"
    "invite the tie throw from ren"
    "where is the blue stone"
    "invite the last roll from selma"
    "where is the blue stone"
    "where is the marker"
    "give the stone to selma with ula"
    "where is the blue stone"
    "where is the marker"))

(setv replay-route
  #("choose the replay rule with ula"
    "where is the blue stone"
    "ready the replay with selma"
    "where is the blue stone"
    "watch the replay from selma"
    "where is the blue stone"
    "count the replay with ren"
    "where is the marker"
    "give the stone to ren with ula"
    "where is the blue stone"
    "where is the marker"))

(setv walkthroughs
  {"stripe-end" (+ common stripe-route)
   "replay-end" (+ common replay-route)})

(setv optional-walkthroughs
  {"stripe-end"
    (+ common
       #("go to copper way"
         "go to bell green"
         "ask ula about the red marker"
         "ask ren about a quick game"
         "ask selma about aiming"
         "ask ula about her first view"
         "what did ula first call"
         "what rule did they choose")
       stripe-route)
   "replay-end"
    (+ common
       #("ask ula about the red marker"
         "ask ren about a quick game"
         "ask selma about aiming"
         "ask ula about her first view"
         "what is the score")
       replay-route)})
