"Two starting places for Ott and Jemal."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "gorsewell-laundry-peg-basket-location-marker")
      laundry (v.fact "gorsewell-laundry")
      peg-place (v.fact "gorsewell-laundry-peg-basket")
      road (v.fact "gorse-way")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      jemal (v.fact "jemal-kade"))

(assert (and (= (marker.one "owner") laundry.id)
             (= (marker.one "kept-at") peg-place.id)
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "lend" eva.id)
             (marker.allowed? "shift" eva.id)))
(assert (= (get (get peg-place.slots "shelf") "access") "keeper"))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")
             (= (get jemal.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (in eva.id (ott.targets "parent"))
             (= (laundry.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("gorsewell-laundry-peg-basket-location-marker"
                     "gorsewell-laundry"
                     "gorsewell-laundry-peg-basket"
                     "gorse-way"
                     "eva-piper"
                     "ott-piper"
                     "jemal-kade")
      basket "turn-game-basket"
      ground "turn-game-ground"
      corner "turn-game-corner"
      start "turn-game-start"
      near "turn-game-near"
      far "turn-game-far"
      ott-counter "turn-game-ott-counter"
      jemal-counter "turn-game-jemal-counter"
      ribbon "turn-game-ribbon")

(defn marker-place [w]
  (at-item w marker.id))

(defn basket-place [w]
  (at-item w basket))

(defn ott-place [w]
  (at-item w ott-counter))

(defn jemal-place [w]
  (at-item w jemal-counter))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn first-turn [w]
  (cond
    (in "try-gap" w.story)
      "Ott tried the direct gap and found the basket in his way. Jemal's first call still doesn't settle that turn."
    (in "retrace" w.story)
      "Jemal called himself the winner, but he couldn't see Ott at the basket. They haven't agreed about that turn."
    (in "catch-basket" w.story)
      "The game basket stopped at the corner. Nobody has settled the first turn."
    True
      "Jemal has called a win, and Ott has called wait. The game basket is tipping."))

(defn game-rule [w]
  (cond
    (in "near-choice" w.story)
      "For the new game Ott starts on the near side of the basket. Each player counts steps to the marker; the lower count wins."
    (in "far-choice" w.story)
      "For the new game both start at the same line and go around the basket. Each counts steps to the marker; the lower count wins."
    (in "settle-game" w.story)
      "They will play again by counting steps, but they haven't chosen the starting rule."
    True
      "The first game was a race to touch the basket. The next game's rule isn't settled."))

(defn game-result [w]
  (cond
    (in "near-end" w.story)
      "Ott won the new game, one step to Jemal's three."
    (in "far-end" w.story)
      "Jemal won the new game, two steps to Ott's four."
    (in "near-jemal" w.story)
      "Both counts are in: Ott has one and Jemal has three. They haven't handed over the ribbon yet."
    (in "far-jemal" w.story)
      "Both counts are in: Ott has four and Jemal has two. They haven't handed over the ribbon yet."
    (in "near-ott" w.story)
      "Ott has counted one step. Jemal hasn't taken his turn under this rule."
    (in "far-ott" w.story)
      "Ott has counted four steps. Jemal hasn't taken his turn under this rule."
    True
      "The new game hasn't produced a winner."))

(defn marker-agreement [w]
  (cond
    (in "near-place" w.story)
      "Eva agreed to let them use the marker for this game and set it on the near pad. She plans to take it back afterward."
    (in "far-place" w.story)
      "Eva agreed to let them use the marker for this game and set it on the far pad. She plans to take it back afterward."
    (in "settle-game" w.story)
      "Eva agreed to let them use the marker for a short game. She still has it and will set it out herself."
    True
      "Eva hasn't agreed to use the marker in the game yet."))

(setv story-type
  (connected-story
    "Ott and Jemal's Tipping Basket"
    road.id
    "‘I won!’ Jemal calls. ‘Wait!’ says Ott. Between them an empty game basket tips at the edge of Gorse Way, and a blue ribbon slips from its handle. Eva has come from the laundry with the small wooden Peg Basket location marker in her hand. She stops beside the two players. Ott points at the basket; Jemal looks back at the place where the race began."
    "Catch the basket, find out why they disagree about the turn, and help Ott and Jemal play a new game."
    {"near-end" #("ott-wins" "Ott keeps the blue ribbon for now. The wooden marker remains on the near pad.")
     "far-end" #("jemal-wins" "Jemal keeps the blue ribbon for now. The wooden marker remains on the far pad.")}
    #(
      (Beat "catch-basket" "catch-basket" ott.id
        "Ott reaches for the tipping basket, but the handle is already past his hand. You catch its rim and guide it across the paving. It comes to rest on its side at the corner, with its open mouth facing the start. The ribbon stays on the ground. ‘It wasn't there when we began,’ Ott says, looking at the space the basket now blocks."
        "The visitor stopped the game basket at the corner."
        :reveal #(#(basket corner))
        :pattern "catch the basket with ?thing")

      (Beat "retrace" "retrace" jemal.id
        "Jemal points back along the paving. ‘We ran to touch the basket. I touched it first, so I called it.’ He makes a bright little bow, then stops when Ott doesn't smile. The basket had tipped as they came toward it. Jemal admits that its rim hid Ott's hand from him at the end. He heard Ott call, but didn't see the touch."
        "Jemal's view of Ott's last touch was blocked."
        :after #("catch-basket")
        :pattern "retrace the first turn with ?thing")

      (Beat "try-gap" "try-gap" ott.id
        "Ott tries to show you the short way he meant to take. He steps toward the gap at the corner, stops at the basket, and reaches across its rim. His fingers don't reach the place he points to. ‘I thought I could get through there,’ he says. He backs up without moving the basket. The little gap looked wider from the start."
        "Ott tried the direct gap and could not reach through it."
        :after #("retrace")
        :pattern "try the gap with ?thing")

      (Beat "route-test" "route-test" jemal.id
        "Jemal walks around the open end and counts aloud: ‘One, two.’ From Ott's side, the way around takes four small steps. Jemal had guessed that both ways were the same. He tries Ott's side himself, then looks surprised. ‘Oh. I was counting from where I stood.’ Ott watches his boots go around the rim and nods at the fourth step."
        "Jemal found that the basket makes the two routes different."
        :after #("try-gap")
        :pattern "test the basket route with ?thing")

      (Beat "marker-talk" "marker-talk" eva.id
        "Eva opens her hand just enough for you to see a small tan oval with a gray edge. ‘This marks the Peg Basket place at the laundry,’ she says. The wood is smooth and plain. She brought it from the high shelf and means to return it there. Ott asks if it could be a new target. Eva turns the oval over, thinking."
        "Eva showed the laundry's wooden location marker."
        :after #("route-test")
        :pattern "ask ?thing about the wooden marker")

      (Beat "mark-start" "mark-start" ott.id
        "Ott finds two small counters and gives one to you. You set both at the start line, one for each player, so everyone can follow the turns. Ott puts the blue ribbon beside them. ‘Not on the basket,’ he says. ‘It fell off before we knew who had it.’ Jemal straightens the end of the ribbon with a fingertip and leaves it there."
        "The counters and ribbon are at the start."
        :after #("marker-talk")
        :reveal #(#(ott-counter start) #(jemal-counter start) #(ribbon start))
        :pattern "mark the start with ?thing")

      (Beat "settle-game" "settle-game" eva.id
        "Eva offers the marker for one short game. She will set it out herself and take it back to the laundry afterward. ‘Count steps rather than racing at once,’ she suggests. Ott wants a start on his side of the basket. Jemal wants them both to go around it from the line. They agree that you can choose which game to play."
        "Eva agreed to let them use the marker; the players offered two rules."
        :after #("mark-start")
        :pattern "settle the new game with ?thing")

      (Beat "shelf-story" "shelf-story" eva.id
        "Eva describes reaching up to the keeper's shelf earlier. ‘I brought the marker down because I wanted to see its edge in the light. It's plain on both faces, so I know it by the gray trim.’ She smiles at Ott. ‘A small thing can do its job without a picture.’ The high shelf belongs to the Peg Basket place inside the laundry."
        "Eva described where she found the marker."
        :after #("marker-talk")
        :pattern "ask ?thing about the high shelf")

      (Beat "ott-memory" "ott-memory" ott.id
        "Ott holds his hand out flat. ‘I saw Jemal's sleeve, then the basket came between us. I reached, but I don't know if my hand got there first.’ He looks at Jemal over his glasses. ‘I wanted him to ask me before he took the ribbon.’ He can tell you what he saw then; he doesn't claim he saw through the basket."
        "Ott described what he could see during the first turn."
        :after #("retrace")
        :pattern "ask ?thing what he saw")

      (Beat "jemal-count" "jemal-count" jemal.id
        "Jemal takes a small step, then a larger one, and looks down at the difference. ‘We should each use our own ordinary steps,’ he says. ‘No stretching for a win.’ Ott tries a step beside his and laughs at how far Jemal's boot goes. Jemal laughs too. The counts will belong to the new game, not change what either of them saw earlier."
        "Jemal explained how they will count their ordinary steps."
        :after #("route-test")
        :pattern "ask ?thing about counting steps")

      (Beat "basket-shape" "basket-shape" basket
        "You trace the basket's rim with one finger. Its open end leaves a way around, but the broad side stands across the short line Ott tried. A little grit catches at the edge of the weave. Ott points out the handle that the ribbon slipped from. Jemal can see over one side from where he stands; that doesn't tell him where Ott's hand was earlier."
        "The basket's broad side blocks the short line."
        :after #("catch-basket")
        :pattern "trace the rim of ?thing")

      (Beat "near-choice" "near-choice" ott.id
        "You choose Ott's idea. For this game he may start on the near side of the basket, while Jemal starts at his own place. They will count their ordinary steps to the marker, and the lower count wins. Jemal agrees, although he gives Ott a long look first. Eva still holds the marker; choosing the rule has not moved it."
        "They chose separate starts, including Ott's near-side start."
        :after #("settle-game")
        :group "starting-rule"
        :pattern "choose the near start with ?thing")

      (Beat "near-place" "near-place" eva.id
        "You point to the near pad beyond the basket. Eva walks over and lays the wooden marker flat on it, gray trim against the pale surface. She takes her hand away. ‘There. You can both see it from your starts.’ The marker is not a prize; she will collect it after the game. The blue ribbon remains beside the counters at the line."
        "Eva set the actual marker on the near pad."
        :after #("near-choice")
        :reveal #(#(marker.id near))
        :pattern "set the near target with ?thing")

      (Beat "near-ott" "near-ott" ott.id
        "Ott takes his place on the near side. ‘One,’ he says softly, stepping to the pad and touching the wood. You move his counter from the start to the near pad to show that his turn is done. He looks back at Jemal rather than reaching for the ribbon. ‘You might do it in one too,’ he says. Jemal sets his feet at his own start."
        "Ott reached the near marker in one step."
        :after #("near-place")
        :reveal #(#(ott-counter near))
        :pattern "count the near turn for ?thing")

      (Beat "near-jemal" "near-jemal" jemal.id
        "Jemal takes three ordinary steps to the near pad, counting each one in his bright voice. You move his counter beside Ott's. He looks at the two counters and gives a small bow again, this time toward Ott. ‘One is less than three. I thought I might manage two, but I didn't.’ Ott's hand hovers over the ribbon at the start."
        "Jemal reached the near marker in three steps."
        :after #("near-ott")
        :reveal #(#(jemal-counter near))
        :pattern "count the near turn beside ?thing")

      (Beat "near-end" "near-end" ott.id
        "You bring the blue ribbon from the start and offer it to Ott. He takes it in both hands, then shows Jemal the end that came loose from the basket. ‘I'll hold it until the next game,’ he says. Jemal nods. Eva stands beside the near pad, ready to collect the marker when they have finished looking at their counters."
        "Ott won the near-start game and took the ribbon."
        :after #("near-jemal")
        :reveal #(#(ribbon ott.id))
        :pattern "award the near game to ?thing")

      (Beat "far-choice" "far-choice" ott.id
        "You choose Jemal's idea. Both players will start at the same line and go around the open end of the basket. Each will count ordinary steps to the marker; the lower count wins. Ott presses his lips together, then agrees to try it. Eva still holds the marker in her hand. Nobody has moved it merely by choosing the rule."
        "They chose a shared start and a route around the basket."
        :after #("settle-game")
        :group "starting-rule"
        :pattern "choose the shared start with ?thing")

      (Beat "far-place" "far-place" eva.id
        "You point out the far pad, past the open end of the basket. Eva carries the wooden marker there and lays it flat. The tan wood shows against the pad, with its gray trim at the edge. She steps back toward the players. ‘Touch the marker, not the basket,’ she says. The ribbon and both counters are still at the start line."
        "Eva set the actual marker on the far pad."
        :after #("far-choice")
        :reveal #(#(marker.id far))
        :pattern "set the far target with ?thing")

      (Beat "far-ott" "far-ott" ott.id
        "Ott starts at the line and follows the open end of the basket. ‘One, two, three, four.’ He touches the marker with his fourth step. You move his counter to the far pad, and he comes back around the basket to watch Jemal. ‘I can't make my steps as long as yours,’ he says. Jemal looks down at his own boots."
        "Ott reached the far marker in four steps."
        :after #("far-place")
        :reveal #(#(ott-counter far))
        :pattern "count the far turn for ?thing")

      (Beat "far-jemal" "far-jemal" jemal.id
        "Jemal starts at the same line and goes around the open end. ‘One, two.’ He reaches the marker and keeps his feet there while you move his counter beside Ott's. For a moment he opens his mouth to call out, then looks at Ott first. Ott counts the two steps back on his fingers. ‘Two is less than four,’ he says."
        "Jemal reached the far marker in two steps."
        :after #("far-ott")
        :reveal #(#(jemal-counter far))
        :pattern "count the far turn beside ?thing")

      (Beat "far-end" "far-end" jemal.id
        "You bring the blue ribbon from the start and offer it to Jemal. He accepts it without tying it back on the basket. ‘Next time you can choose the start,’ he tells Ott. Ott asks to hold the other end for a moment, and Jemal lets him. Eva waits beside the far pad, where the marker lies between the two counters."
        "Jemal won the shared-start game and took the ribbon."
        :after #("far-jemal")
        :reveal #(#(ribbon jemal.id))
        :pattern "award the far game to ?thing")
    )
    :rooms [road.id]
    :cast {eva.id road.id ott.id road.id jemal.id road.id}
    :props {marker.id eva.id
            basket ground
            ground road.id
            corner road.id
            start road.id
            near road.id
            far road.id
            ott-counter None
            jemal-counter None
            ribbon ground}
    :local {
      basket (Entity "feature" "game basket" #("basket")
        "An empty basket used for the game, separate from the Peg Basket place at the laundry.")
      ground (Entity "feature" "clear paving" #("paving")
        "A clear patch of paving beside the game.")
      corner (Entity "feature" "game corner" #("corner")
        "The corner beside the short line from the start.")
      start (Entity "feature" "start line" #("line")
        "The line from which the players can begin.")
      near (Entity "feature" "near pad" #("near target")
        "A pale pad on the near side of the game.")
      far (Entity "feature" "far pad" #("far target")
        "A pale pad past the open end of the basket.")
      ott-counter (Entity "feature" "Ott counter" #("ott counter")
        "A small counter for following Ott's turn.")
      jemal-counter (Entity "feature" "Jemal counter" #("jemal counter")
        "A small counter for following Jemal's turn.")
      ribbon (Entity "feature" "blue ribbon" #("ribbon")
        "A blue ribbon for the winner to hold until the next game.")}
    :details {road.id "The paved way runs past the laundry. There is room beside the game to stand and watch."
              marker.id "A small, plain wooden oval with gray trim. It marks the Peg Basket place."
              eva.id "Eva speaks in a low voice and has a quick smile."
              ott.id "Ott wears wire glasses and speaks softly."
              jemal.id "Jemal has a bright voice and an easy smile."}
    :aliases {eva.id #("eva")
              ott.id #("ott")
              jemal.id #("jemal")
              marker.id #("marker" "wooden marker")}
    :fixtures [marker.id basket ground corner start near far ott-counter jemal-counter ribbon]
    :open-holders {ground "on" corner "on" start "on" near "on" far "on"}
    :answers {"where is the marker" marker-place
              "where is the game basket" basket-place
              "where is the ott counter" ott-place
              "where is the jemal counter" jemal-place
              "where is the ribbon" ribbon-place
              "what happened in the first turn" first-turn
              "what is the new rule" game-rule
              "who won the new game" game-result
              "what did eva agree" marker-agreement}
    :village v))

(setv common
  #("catch the basket with ott"
    "where is the game basket"
    "retrace the first turn with jemal"
    "try the gap with ott"
    "test the basket route with jemal"
    "ask eva about the wooden marker"
    "mark the start with ott"
    "settle the new game with eva"
    "where is the marker"))

(setv near-route
  #("choose the near start with ott"
    "where is the marker"
    "set the near target with eva"
    "where is the marker"
    "count the near turn for ott"
    "where is the marker"
    "count the near turn beside jemal"
    "where is the marker"
    "award the near game to ott"))

(setv far-route
  #("choose the shared start with ott"
    "where is the marker"
    "set the far target with eva"
    "where is the marker"
    "count the far turn for ott"
    "where is the marker"
    "count the far turn beside jemal"
    "where is the marker"
    "award the far game to jemal"))

(setv walkthroughs
  {"near-end" (+ common near-route)
   "far-end" (+ common far-route)})

(setv optional-walkthroughs
  {"near-end"
    (+ common
       #("ask eva about the high shelf"
         "ask ott piper what he saw"
         "ask jemal about counting steps"
         "trace the rim of game basket")
       near-route)
   "far-end"
    (+ common
       #("ask jemal kade about counting steps")
       far-route)})
