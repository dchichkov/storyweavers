"Mo and Fia's Line"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "mo-aster-chalk-box")
      mo (v.fact "mo-aster")
      fia (v.fact "fia-saab")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road"))

(assert (and (= (get mo.fields "pronouns") "they")
             (= (get fia.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")))
(assert (and (< (get mo.fields "age") (get fia.fields "age"))
             (< (get mo.fields "age") (get liv.fields "age"))))
(assert (and (= (box.attribute "base") "card")
             (= (box.one "owner") mo.id)
             (box.allowed? "lend" mo.id)
             (box.allowed? "shift" mo.id)))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))
(assert (and (= (box.one "kept-at") home.id)
             (= (get box.fields "use") "draw")))

(setv entry-room road.id
      anchor-facts #("mo-aster-chalk-box" "mo-aster" "fia-saab" "liv-aster"
                     "kingfisher-23-leat-road" "leat-road")
      edge "chalk-turn-edge"
      middle "chalk-turn-middle"
      out "chalk-turn-out"
      first "chalk-turn-first"
      board "chalk-turn-board"
      ledge "chalk-turn-ledge"
      blue "chalk-turn-blue-marker"
      white "chalk-turn-white-marker"
      one "chalk-turn-one-mark"
      cross "chalk-turn-cross"
      ring "chalk-turn-ring")

(defn box-place [w]
  (at-item w box.id))

(defn marker-place [w]
  (at-item w blue))

(defn edge-rule [w]
  (cond
    (in "choose-new" w.story)
      "The chosen rule counts a marker on the chalk edge as in. The children agreed to use it for the turns they have just played."
    (in "choose-old" w.story)
      "The chosen rule counts a marker on the chalk edge as out. The children agreed to use it for the turns they have just played."
    True
      "The old rule counts the edge as out. Liv's call is in question, and no one has chosen whether to keep that rule for these turns."))

(defn winner [w]
  (cond
    (in "new-point" w.story)
      "Fia and Mo each have one point under the new rule. Fia's hop that counted for a point came first, so Fia wins."
    (in "old-shift" w.story)
      "Mo has one point and Fia has none under the old rule. Mo wins."
    (in "choose-new" w.story)
      "The new rule has been chosen, but its point has not yet been marked."
    (in "choose-old" w.story)
      "The old rule has been chosen, but the marker in question has not yet been moved to the out patch."
    True
      "Liv called Mo the winner, but the children have not settled which edge rule to use."))

(defn board-state [w]
  (cond
    (in "new-point" w.story)
      "One chalk stroke shows Mo's point. A chalk ring shows Fia's point under the new rule."
    (in "old-shift" w.story)
      "One chalk stroke shows Mo's point. A chalk cross shows that Fia's edge landing is out under the old rule."
    (in "draw-score" w.story)
      "One chalk stroke shows Mo's point. Fia's edge landing has not been marked as in or out."
    True
      "The small score board has no score marks yet."))

(defn mo-saw [w]
  (if (in "mo-correct" w.story)
    "Mo said that Fia's marker landed on the chalk, not beyond it. Mo saw that landing earlier; the marker may have been moved since."
    "Mo has not yet told Liv what they saw at the landing."))

(setv story-type
  (connected-story
    "Mo and Fia's Line"
    road.id
    "‘Mo wins!’ Liv calls. ‘No, wait,’ says Mo, pointing at the chalk. Fia's blue marker sits across the edge of a square on the paving of Leat Road. Mo's white marker is inside another square. The game has stopped with both children looking at Liv. Mo holds their small blue chalk box, ready to draw again."
    "Settle the edge in question and help the children count the turns they have already played."
    {"old-end" #("mo-wins" "Mo has the win under the old edge rule. Fia's blue marker rests on the out patch, and Mo has their box.")
     "new-end" #("fia-wins" "Fia has the win under the new edge rule. Her blue marker rests on the first square, and the chalk box is on the ledge.")}
    #(
      (Beat "hear-call" "hear-call" liv.id
        "Liv lifts a hand before Fia can answer. ‘I called that too fast. I thought the blue marker had gone past the line.’ Her voice is warm, but Fia folds her arms. ‘It didn't go past. I watched it land.’ Mo looks down at the chalk and then up at Liv. The three of them leave the markers where they are."
        "Liv admits that her first call rested on what she thought she saw."
        :pattern "ask ?thing why mo won")

      (Beat "show-landing" "show-landing" fia.id
        "Fia points to the blue marker without touching it. A thin white line runs under one side; the other side is on the square. ‘My foot stayed back here,’ she says, setting a boot beside the chalk. ‘I didn't hit it with my foot after it landed.’ She wants the point, and she wants the others to see exactly why she is asking."
        "Fia identifies the edge landing without moving her marker."
        :after #("hear-call")
        :pattern "ask ?thing about the landing")

      (Beat "mo-correct" "mo-correct" mo.id
        "Mo takes a breath. ‘Liv, you said it went past. It was on the line. I saw it come down.’ Their voice is quiet, but Liv bends to see. ‘You're right about where it landed,’ she says. Fia's arms come apart. Mo smiles quickly, then adds, ‘That doesn't tell us if the line is in.’"
        "Mo corrects Liv's account of the landing."
        :after #("show-landing")
        :pattern "ask ?thing what they saw")

      (Beat "trace-edge" "trace-edge" edge
        "You trace the bare chalk beside the marker with a finger, stopping short of the blue piece. The line is broad enough for the marker to sit partly on it. Liv follows your finger. ‘I can see the difference now,’ she says. ‘The old rule said the line was out. We never asked whether everyone wanted that rule.’"
        "The visitor shows why on the line is different from past it."
        :after #("mo-correct")
        :pattern "trace ?thing with a finger")

      (Beat "settle-order" "settle-order" fia.id
        "‘I had my hop first,’ Fia says. ‘Then Mo had a hop. We each had one turn.’ Mo nods: their white marker landed inside, after Fia's blue one landed on the edge. Liv remembers the other part of the game: if the points are equal, the first hop to count for a point wins. Fia asks that the same tie rule stay for either edge rule."
        "The children establish the order and keep the tie rule that the first hop to count for a point wins."
        :after #("trace-edge")
        :pattern "ask ?thing which hop came first")

      (Beat "lend-box" "lend-box" mo.id
        "Mo opens their hand around the small blue box. ‘You can borrow it to draw the score,’ they say. The card box feels light and has a firm, rounded edge. Mo passes it to you, then points to the little board beside the game. ‘Please keep the chalk together. I want my box back when we're done with it.’"
        "Mo lends their chalk box to the visitor."
        :after #("settle-order")
        :reveal #(#(box.id "pack"))
        :pattern "ask ?thing to lend the box")

      (Beat "draw-score" "draw-score" board
        "You take a piece of chalk from the borrowed box and make one short stroke on the board for Mo's point. The chalk gives a dry little scrape. You return the piece to the box. Fia's side stays blank for now. Liv says, ‘Let's choose the edge rule before we mark that side. Both of you had the same chance to speak.’"
        "The visitor marks Mo's point that no one questions."
        :after #("lend-box")
        :carry #(box.id)
        :reveal #(#(one board))
        :pattern "draw the scores on ?thing")

      (Beat "choose-old" "choose-old" liv.id
        "You choose to keep the old rule for these turns: a marker on the line is out. Fia presses her lips together, then nods. ‘I don't like losing that point, but I did know the old rule.’ Mo agrees too. Liv points to the out patch; nobody has moved the blue marker or marked Fia's score yet."
        "The old edge rule is chosen for the two completed turns."
        :after #("draw-score")
        :group "edge-choice"
        :pattern "keep the old edge with ?thing")

      (Beat "old-shift" "old-shift" blue
        "You lift the blue marker from the chalk edge and set it on the out patch. Then you draw a cross on Fia's side of the board and return the chalk to the box. The pale line is clear again. Mo's single stroke stands alone as a point. Fia watches the marker settle and gives a small sigh."
        "The visitor moves Fia's marker out and records the old-rule result."
        :after #("choose-old")
        :carry #(box.id)
        :reveal #(#(blue out) #(cross board))
        :pattern "shift ?thing to the out patch")

      (Beat "old-reply" "old-reply" fia.id
        "Fia taps the paving beside the out patch. ‘Next game, can we say the line is in before we start?’ she asks. ‘Then I can aim for it without wondering.’ Mo says yes. Liv smiles at Fia, but leaves the cross as it is. This game was counted with the old rule; the next game can begin with a different one."
        "Fia accepts this count and proposes a different edge for the next game."
        :after #("old-shift")
        :pattern "hear the next idea from ?thing")

      (Beat "return-box" "return-box" mo.id
        "You close the chalk box and hand it back to Mo. They take it in both hands and press the edges together. ‘Thanks. I want to keep it with me,’ they say. Liv holds the board steady while Mo looks at the single stroke and Fia's cross. Fia has already started to choose a place for the next game."
        "The visitor returns the borrowed box to Mo."
        :after #("old-reply")
        :carry #(box.id)
        :reveal #(#(box.id mo.id))
        :pattern "return the box to ?thing")

      (Beat "old-end" "old-end" liv.id
        "Liv gives Mo a little bow. ‘One point to you. The old line rule gives Fia none.’ Mo gives a bow back, holding the box close. ‘Fia got the first hop, though,’ they say. Fia grins. ‘And next time the line is in.’ Liv steps aside so the children can see the clear edge and the blue marker on the out patch."
        "Mo wins the completed game under the old rule."
        :after #("return-box")
        :pattern "finish the old count with ?thing")

      (Beat "choose-new" "choose-new" liv.id
        "You choose a new rule for these turns: a marker on the line counts as in. Mo looks at Fia, then nods. ‘Even for the hop we already saw,’ they say. Fia agrees, and Liv asks them both to keep the tie rule that the first hop to count for a point wins too. They do. The blue marker remains on the line while the new point waits to be drawn."
        "The new edge rule is chosen for the two completed turns."
        :after #("draw-score")
        :group "edge-choice"
        :pattern "change the edge with ?thing")

      (Beat "new-point" "new-point" board
        "You take the chalk from the box and draw a ring on Fia's side of the board. One stroke for Mo, one ring for Fia: both markers now count. You put the chalk back. ‘Mine came first,’ Fia says, looking at Mo rather than reaching for the marker. Mo checks the two marks and nods. Liv lets out a surprised laugh."
        "The visitor records Fia's point under the new rule."
        :after #("choose-new")
        :carry #(box.id)
        :reveal #(#(ring board))
        :pattern "draw the new point on ?thing")

      (Beat "new-shift" "new-shift" blue
        "At Fia's invitation, you lift her blue marker from the edge and set it on the first square, the place for the marker that wins. A little chalk dust stays on your fingers. ‘It was on the line when it landed,’ Mo says, pointing to the now clear edge. ‘And Fia's hop came before mine.’ Fia gives them a quick smile."
        "The visitor moves Fia's marker to the square for the marker that wins."
        :after #("new-point")
        :reveal #(#(blue first))
        :pattern "shift ?thing to the first square")

      (Beat "rest-box" "rest-box" box.id
        "Mo points to the low ledge beside the board. ‘You can leave my box there while we see the score,’ they say. You set the closed blue box on it. Fia makes room beside the ledge without touching the box. The ring and the stroke are still visible on the board, and Mo can reach their box when they want it."
        "With Mo's agreement, the visitor places the box on the ledge."
        :after #("new-shift")
        :carry #(box.id)
        :reveal #(#(box.id ledge))
        :pattern "rest ?thing on the ledge")

      (Beat "new-end" "new-end" fia.id
        "Fia steps up to the first square. ‘I thought I'd lost when Liv called it,’ she says. ‘Now the line gives me a point, and my hop was first.’ Mo points to the ring on the board. ‘I like that we can see why.’ Liv gives Fia a little bow. Fia gives Mo a bow, then points to the chalk box on the ledge."
        "Fia wins the completed game under the new rule."
        :after #("rest-box")
        :pattern "finish the new count with ?thing")

      (Beat "first-call" "first-call" liv.id
        "Liv rubs a little chalk dust from her thumb. ‘I saw the blue marker near the edge and called before I looked closely,’ she says. ‘Mo noticed what I missed.’ She gives Mo a warm smile. ‘I was ready to tell everyone the game was over. I'm glad you stopped me, even though I was the one making the call.’"
        "Liv explains her mistaken first call."
        :after #("mo-correct")
        :pattern "ask ?thing about the first call")

      (Beat "tie-story" "tie-story" fia.id
        "Fia draws two shapes in the air with a finger. ‘If we both get a point, the first hop to count for a point wins. That was part of our game before either of us had a hop.’ She gives Mo a sideways look. ‘I like being first when it helps me. Mo likes the rule too, even when it doesn't help them.’ Mo nods."
        "Fia explains the agreed tie rule."
        :after #("settle-order")
        :pattern "ask ?thing about a tie")

      (Beat "box-story" "box-story" mo.id
        "Mo says the little blue box is theirs. ‘I keep it on a shelf at home. The chalk is for drawing, and I like the box because I can hold it without it slipping.’ They show you the shape with their hands. ‘If you want to use it, ask me first.’ They glance toward the board and then at Fia."
        "Mo describes their chalk box and how they like to use it."
        :pattern "ask ?thing about the chalk box")

      (Beat "edge-story" "edge-story" fia.id
        "‘I saw the blue marker come down on the chalk,’ Fia says. ‘I didn't see it land outside and then roll back.’ She holds her hands a little way apart to show the width of the edge. ‘Mo saw it too. Liv was looking from farther back.’ Fia is careful to talk about the landing, not where the marker might be now."
        "Fia describes her view of the earlier landing."
        :after #("mo-correct")
        :pattern "ask ?thing what she saw")

      (Beat "next-game" "next-game" liv.id
        "Liv points to a clear place beyond the chalk game. ‘There's room for another square there. The children can decide its edge rule before the next hop.’ Mo traces a square in the air, and Fia adds a little circle at one corner. Liv laughs. ‘You two are already making the next game while this one is still in my head.’"
        "Liv sees room for the children to make another game."
        :after #("settle-order")
        :pattern "ask ?thing about another game")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mo.id road.id fia.id road.id liv.id road.id}
    :props {box.id mo.id
            edge road.id middle road.id out road.id first road.id
            board road.id ledge road.id
            blue edge white middle
            one None cross None ring None}
    :local
      {edge (Entity "feature" "chalk edge" #("edge" "line")
              "A broad chalk edge around one square of the game.")
       middle (Entity "feature" "middle square" #("middle")
                "A square inside the chalk game.")
       out (Entity "feature" "out patch" #("patch")
             "A clear patch beside the chalk game for an out marker.")
       first (Entity "feature" "first square" #("winning square")
               "A small chalk square for the marker that wins.")
       board (Entity "feature" "score board" #("board")
               "A small flat board beside the chalk game, with a side for each child.")
       ledge (Entity "feature" "low ledge" #("ledge")
               "A low ledge beside the score board.")
       blue (Entity "feature" "blue marker" #("blue")
              "Fia's blue game marker, small enough to sit across the chalk edge.")
       white (Entity "feature" "white marker" #("white")
               "Mo's white game marker.")
       one (Entity "feature" "single stroke" #("stroke")
             "A short chalk stroke for Mo's point.")
       cross (Entity "feature" "chalk cross" #("cross")
               "A chalk cross for an out landing.")
       ring (Entity "feature" "chalk ring" #("ring")
              "A chalk ring for Fia's point.")}
    :fixtures [edge middle out first board ledge blue white one cross ring]
    :open-holders {edge "on" middle "on" out "on" first "on"
                   board "on" ledge "on"}
    :aliases {mo.id #("mo") fia.id #("fia") liv.id #("liv")
              box.id #("chalk box" "box")}
    :answers {"where is the chalk box" box-place
              "where is fias marker" marker-place
              "which edge rule is in force" edge-rule
              "who is winning" winner
              "what is on the score board" board-state
              "what did mo see" mo-saw}
    :village v))

(setv common
  #("ask liv why mo won"
    "ask fia about the landing"
    "ask mo what they saw"
    "what did mo see"
    "trace chalk edge with a finger"
    "ask fia which hop came first"
    "where is the chalk box"
    "where is fias marker"
    "ask mo to lend the box"
    "where is the chalk box"
    "draw the scores on score board"
    "what is on the score board"))

(setv walkthroughs
  {"old-end"
    (+ common
      #("keep the old edge with liv"
        "which edge rule is in force"
        "where is fias marker"
        "shift blue marker to the out patch"
        "where is fias marker"
        "what is on the score board"
        "who is winning"
        "hear the next idea from fia"
        "where is the chalk box"
        "return the box to mo"
        "where is the chalk box"
        "finish the old count with liv"))
   "new-end"
    (+ common
      #("change the edge with liv"
        "which edge rule is in force"
        "what is on the score board"
        "draw the new point on score board"
        "what is on the score board"
        "who is winning"
        "where is fias marker"
        "shift blue marker to the first square"
        "where is fias marker"
        "where is the chalk box"
        "rest chalk box on the ledge"
        "where is the chalk box"
        "finish the new count with fia"))})

(setv optional-walkthroughs
  {"new-end"
    (+ common
      #("ask liv about the first call"
        "ask fia about a tie"
        "ask mo about the chalk box"
        "ask fia what she saw"
        "ask liv about another game"
        "change the edge with liv"
        "which edge rule is in force"
        "draw the new point on score board"
        "where is fias marker"
        "shift blue marker to the first square"
        "where is fias marker"
        "where is the chalk box"
        "rest chalk box on the ledge"
        "where is the chalk box"
        "what did mo see"
        "finish the new count with fia"))})
