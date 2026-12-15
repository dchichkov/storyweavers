"An edge ball and Lena's gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "lena-vega-gloves")
      lena (v.fact "lena-vega")
      santi (v.fact "santi-vega")
      ruth (v.fact "ruth-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent"))

(assert (= (gloves.one "owner") lena.id))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "loan") "ask")
             (gloves.allowed? "shift" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in santi.id (lena.targets "child"))))

(setv entry-room street.id
      anchor-facts #("lena-vega-gloves" "lena-vega" "santi-vega"
                     "ruth-lang" "hazelcross-21-hazel-crescent" "hazel-crescent")
      edge "edge-game-line"
      court "edge-game-court"
      start "edge-game-start"
      miss "edge-game-miss"
      board "edge-game-board"
      santi-space "edge-game-santi-space"
      ruth-space "edge-game-ruth-space"
      ball "edge-game-ball"
      point "edge-game-point-counter"
      winner "edge-game-winner-counter"
      arrow "edge-game-arrow"
      card "edge-game-rule-card")

(defn ball-place [w] (at-item w ball))
(defn glove-place [w] (at-item w gloves.id))
(defn point-place [w] (at-item w point))
(defn winner-place [w] (at-item w winner))

(defn rule-state [w]
  (cond
    (in "choose-in" w.story)
      "The chosen rule counts a ball touching the line as in. The turn in question will count under it."
    (in "choose-again" w.story)
      "The chosen rule gives a player another throw when the ball touches the line. The turn in question will be played again."
    (in "offer-rules" w.story)
      "The old rule says the line is out. Lena has offered line in or another throw, but no new rule has been chosen."
    (in "first-idea" w.story)
      "You suggested counting the line as in. Ruth did not agree; the old rule still says out."
    True
      "The old rule says a ball on the line is out. No new rule has been chosen."))

(defn score-state [w]
  (cond
    (in "santi-hit" w.story)
      "Ruth has one point and Santi has two. The extra round gave Santi his second point."
    (in "point-in" w.story)
      "Ruth and Santi have one point each. They need the extra round."
    (in "retry-miss" w.story)
      "Ruth has one point and Santi has none. His new throw missed."
    True
      "Ruth has one point and Santi has none so far. The throw in question has not been counted as a point."))

(defn dispute-state [w]
  (cond
    (in "retry-miss" w.story)
      "The throw in question was played again. Santi's new throw missed."
    (in "reset-retry" w.story)
      "The throw in question is to be played again; the ball is at the start."
    (in "choose-again" w.story)
      "The children chose another throw. The ball has not yet been set at the start."
    (in "point-in" w.story)
      "The throw in question counted as Santi's point under the new rule."
    (in "choose-in" w.story)
      "The children chose to count the line as in, but the point has not yet been marked."
    (in "restore-ball" w.story)
      "Ruth returned the ball to the line after the test. The gloves mark where the ball in question had been."
    (in "test-roll" w.story)
      "Ruth rolled the ball for a test. The gloves still mark the earlier position."
    (in "mark-place" w.story)
      "Lena put her gloves beside the ball to mark its position. The throw in question is undecided."
    True
      "The ball from Santi's throw in question touches the line. Under the old rule that would be out."))

(defn result-state [w]
  (cond
    (in "in-end" w.story)
      "Santi won after the line counted in and the extra round was played."
    (in "retry-end" w.story)
      "Ruth won after Santi took another throw and missed."
    (in "ruth-miss" w.story)
      "Santi has the higher score after Ruth's extra throw. The winner has not yet been marked."
    (in "retry-miss" w.story)
      "Ruth has the higher score after Santi's new throw. The winner has not yet been marked."
    True
      "The game has no agreed winner yet."))

(setv story-type
 (connected-story
  "The Ball Beside Lena's Gloves"
  street.id
  "‘It touched!’ Santi points at a small ball on a chalk line. ‘Out,’ says Ruth. ‘In,’ says Santi. On a clear patch of Hazel Crescent, their little playground game has stopped at its last turn. Lena holds her brown wool gloves and looks from one child to the other. Under their old rule, a ball on the line is out, and Ruth has won. Santi isn't ready to leave it there."
  "Help the children test the line, choose a new rule and finish the game."
  {"in-end" #("santi-wins" "The winner counter rests on Santi's space.")
   "retry-end" #("ruth-wins" "The winner counter rests on Ruth's space.")}
  #((Beat "hear-dispute" "hear-dispute" santi.id
     "Santi crouches beside the chalk. ‘I sent it here. Look, a bit is over!’ Ruth points at the part touching white. Before that throw, she had one point and Santi had none. It was his last turn, and their old rule makes the line out. Lena asks them not to move the ball while they show you what they mean."
     "Santi showed the position in question." :pattern "ask ?thing what happened")
    (Beat "first-idea" "first-idea" ruth.id
     "You suggest counting any ball on the line as in. Ruth shakes her head. ‘Then a ball almost all the way out can count. That's not what I thought we were playing.’ Santi says, ‘But some is in!’ Lena looks at the chalk and asks whether they can test Ruth's concern before choosing a rule. Neither child has moved the ball."
     "Ruth did not agree with the first idea." :after #("hear-dispute") :pattern "suggest line in to ?thing")
    (Beat "mark-place" "mark-place" lena.id
     "Lena takes her gloves from her hands and lays the pair beside the ball on the chalk line. The brown wool is soft against the pale mark; the gray trim makes the place easy to see. ‘Mine can mark where it was,’ she says. ‘I'll move them myself when we're done.’ Santi keeps his hands behind his back, watching."
     "Lena placed her gloves beside the ball in question." :after #("first-idea")
     :reveal #(#(gloves.id edge)) :pattern "ask ?thing to mark the place")
    (Beat "test-roll" "test-roll" ruth.id
     "Ruth lifts the ball and sets it just outside the chalk. A gentle push sends it across the white and a little way into the court. ‘That one came from out,’ she says. Santi watches the gloves, still beside the old place. Lena nods. ‘The mark tells us where the first ball was, not which way it came.’"
     "Ruth tested a ball crossing the line." :after #("mark-place")
     :reveal #(#(ball court)) :pattern "test the line with ?thing")
    (Beat "restore-ball" "restore-ball" ruth.id
     "Ruth sets the ball back beside Lena's gloves, touching the chalk. ‘Like that,’ Santi says, and puts one finger near it without pushing. Ruth agrees that it is close to the place they saw. The test ball has not proved the first throw was in or out. It has shown why the children need words for a ball on the line."
     "Ruth returned the ball beside the gloves." :after #("test-roll")
     :reveal #(#(ball edge)) :pattern "restore the ball with ?thing")
    (Beat "offer-rules" "offer-rules" lena.id
     "Lena draws two small spaces on a piece of card for the score. ‘We can count a ball touching the line as in,’ she says, ‘or let the player throw again when it touches. Which shall we use for this turn?’ Ruth likes another throw. Santi likes in. Both agree to try the choice you make, even if it means a different winner."
     "Lena offered two rules for the turn in question." :after #("restore-ball")
     :pattern "weigh the rules with ?thing")
    (Beat "choose-in" "choose-in" ruth.id
     "You choose to count the line as in. Ruth presses her lips together, then nods. ‘All right. Even if most of it is out, touching counts.’ Santi gives a little jump. Lena points out that the point still has to be marked; the choice has not moved the ball. Ruth asks for an extra round if the score comes level."
     "The children chose to count a ball touching the line as in."
     :after #("offer-rules") :group "edge-rule" :pattern "choose line in with ?thing")
    (Beat "point-in" "point-in" board
     "You place the small point counter on Santi's space on the card. His throw in question now counts, making one point each. He leans over the card and counts the two marks aloud. Ruth taps her own space. ‘One more throw each,’ she says. Lena agrees that the higher score after those turns will win; the ball is still beside her gloves."
     "The throw in question counted as Santi's point."
     :after #("choose-in") :reveal #(#(point santi-space))
     :pattern "mark the point on ?thing")
    (Beat "santi-hit" "santi-hit" santi.id
     "Santi carries the ball to the start, plants both boots and makes his throw. It hits the ground and rises once, then settles well inside the chalk. ‘Not on it!’ he calls. Lena laughs and gives him his second point. Ruth still has her extra throw. The gloves remain on the line, and the point counter remains on Santi's space on the card."
     "Santi made a point in the extra round." :after #("point-in")
     :reveal #(#(ball court)) :pattern "invite the extra throw from ?thing")
    (Beat "ruth-miss" "ruth-miss" ruth.id
     "Ruth collects the ball, takes her place and throws with a careful swing of her arm. It lands outside the court, well clear of the line. She watches it stop. ‘No question about that one,’ she says, with a crooked smile. Her score stays at one; Santi has two. He waits for her to come back before reaching for the card."
     "Ruth missed her extra throw." :after #("santi-hit")
     :reveal #(#(ball miss)) :pattern "invite the answering throw from ?thing")
    (Beat "in-end" "in-end" lena.id
     "At your request, Lena sets the winner counter on Santi's space. Santi bends close to see both counters there. Ruth offers him a hand, and he takes it with a smile. ‘Next time I want another turn at the start,’ she says. Lena's gloves are still beside the chalk, ready for her to pick up when the children leave."
     "Santi won under the line in rule and the extra round."
     :after #("ruth-miss") :reveal #(#(winner santi-space))
     :pattern "mark santis win with ?thing")
    (Beat "choose-again" "choose-again" santi.id
     "You choose another throw for a ball touching the line. Santi looks down at his boots. ‘I wanted that one in.’ Ruth says she knows, and offers him the first place at the start. Lena asks if he will try it. He nods, though he doesn't smile yet. The ball remains beside the gloves; choosing has not moved it."
     "The children chose another throw for the turn in question."
     :after #("offer-rules") :group "edge-rule" :pattern "choose another throw with ?thing")
    (Beat "reset-retry" "reset-retry" ruth.id
     "Ruth picks up the ball and carries it to the start. She sets it down and steps back for Santi. The gloves remain on the chalk line, marking the place of the first throw. ‘You can stand right here,’ she says, pointing with her boot. Santi picks a spot beside hers and takes a long breath before reaching down."
     "Ruth set the ball at the start for Santi." :after #("choose-again")
     :reveal #(#(ball start)) :pattern "set the retry with ?thing")
    (Beat "retry-miss" "retry-miss" santi.id
     "Santi takes the ball in both hands and makes his throw. It hits the ground, rises and goes past the chalk, then stops outside. He opens his mouth, then looks closely at the clear space between ball and line. ‘That one missed,’ he says. Ruth keeps her one point; Santi has none. Lena waits beside him while he looks again, and this time he gives a small nod."
     "Santi missed the new throw." :after #("reset-retry")
     :reveal #(#(ball miss)) :pattern "invite the new throw from ?thing")
    (Beat "retry-end" "retry-end" lena.id
     "At your request, Lena sets the winner counter on Ruth's space. Ruth smiles, then picks up the card so Santi can see. ‘You can start the next game,’ she tells him. He points at the empty space beside his name and asks for a new point. ‘In the next game,’ says Lena. Her gloves still lie beside the chalk."
     "Ruth won after the new throw missed."
     :after #("retry-miss") :reveal #(#(winner ruth-space))
     :pattern "mark ruths win with ?thing")
    (Beat "glove-story" "glove-story" lena.id
     "Lena rubs her bare hands together. The gloves were on the hook at home before she brought them out for warmth. ‘They're small, but they make a good mark for this game,’ she says. She chose to set her own pair down; she has not offered them to anyone else. Santi says the gray edges look like a little road."
     "Lena explained why she used her gloves." :after #("mark-place")
     :pattern "ask ?thing about her gloves")
    (Beat "ruth-memory" "ruth-memory" ruth.id
     "Ruth holds her hands apart to show what she saw before anyone moved the ball. ‘There was white under this side, and the other side was over the chalk.’ She can't say which way the ball rolled in its last little move. She had called it out because it touched the line, not because she had seen it come from outside."
     "Ruth described what she saw before the test." :after #("hear-dispute")
     :pattern "ask ?thing what she saw")
    (Beat "draw-arrow" "draw-arrow" santi.id
     "You draw a small chalk arrow beside the start, pointing toward the court. Santi follows it with his finger, then points the other way and laughs. ‘That way is home!’ Ruth says the arrow will help them remember which way to throw. It is well away from the line in question and doesn't move the ball or Lena's gloves."
     "You drew an arrow at the start." :after #("offer-rules")
     :reveal #(#(arrow start)) :pattern "draw an arrow with ?thing")
    (Beat "write-rules" "write-rules" lena.id
     "You write two short lines on a card: ‘touching is in’ and ‘touching means throw again’. Lena sets it beside the score card. ‘Now we can point instead of trying to remember all those words,’ she says. Ruth reads the first line to Santi, and he points to the second. The card records the two ideas, not a new choice."
     "You made a card showing both proposed rules." :after #("offer-rules")
     :reveal #(#(card board)) :pattern "write the choices with ?thing")
    (Beat "santi-wish" "santi-wish" santi.id
     "Santi shows you how he held the ball for his first throw, with both hands close to his chest. ‘I wanted it to go in the middle,’ he says. He had hoped the bit over the line would count. Ruth shows him a smaller swing, and he tries the movement without the ball. His hands stop in the air."
     "Santi described his first throw and his hope." :after #("hear-dispute")
     :pattern "ask ?thing about his throw")
    (Beat "test-memory" "test-memory" ruth.id
     "Ruth traces a short path in the air with one finger. ‘My test came from outside and went over the line. I could see that because I rolled it.’ She looks at Santi. ‘I didn't see your ball do that.’ He nods. Lena says they can choose a rule for the place where a ball stops, without guessing how it got there."
     "Ruth distinguished her test from Santi's earlier throw."
     :after #("test-roll") :pattern "ask ?thing about the test"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {lena.id street.id santi.id street.id ruth.id street.id}
  :props {gloves.id lena.id
          edge street.id court street.id start street.id miss street.id
          board street.id santi-space board ruth-space board
          ball edge point None winner None arrow None card None}
  :local {edge (Entity "feature" "the chalk line" #("line")
                  "A white chalk line at the edge of the little court.")
          court (Entity "feature" "the court" #("court")
                   "A clear patch inside the chalk.")
          start (Entity "feature" "the start" #("start")
                   "A place to stand for a throw.")
          miss (Entity "feature" "the outside patch" #("outside patch")
                  "Paving outside the chalk court.")
          board (Entity "feature" "the score card" #("score card" "card")
                   "A card with a space for each child's score.")
          santi-space (Entity "feature" "Santi's space" #("santi space")
                         "Santi's space on the score card.")
          ruth-space (Entity "feature" "Ruth's space" #("ruth space")
                        "Ruth's space on the score card.")
          ball (Entity "feature" "the small ball" #("ball")
                  "A small ball for the children's throwing game.")
          point (Entity "feature" "the point counter" #("point counter")
                   "A small counter for the point in question.")
          winner (Entity "feature" "the winner counter" #("winner counter")
                    "A counter to mark the winner.")
          arrow (Entity "feature" "the chalk arrow" #("arrow")
                   "A chalk arrow pointing toward the court.")
          card (Entity "feature" "the rule card" #("rule card")
                  "A card showing the two proposed rules.")}
  :fixtures [gloves.id edge court start miss board santi-space ruth-space
             ball point winner arrow card]
  :open-holders {edge "on" court "on" start "on" miss "on"
                 board "on" santi-space "on" ruth-space "on"}
  :aliases {lena.id #("lena") santi.id #("santi") ruth.id #("ruth")
            gloves.id #("gloves")}
  :answers {"where is the ball" ball-place
            "where are lenas gloves" glove-place
            "where is the point counter" point-place
            "where is the winner counter" winner-place
            "what is the rule" rule-state
            "what is the score" score-state
            "what happened to the disputed turn" dispute-state
            "who won" result-state}
  :village v))

(setv common
 #("ask santi what happened"
   "suggest line in to ruth"
   "where are lenas gloves"
   "ask lena to mark the place"
   "where are lenas gloves"
   "where is the ball"
   "test the line with ruth"
   "where is the ball"
   "restore the ball with ruth"
   "where is the ball"
   "weigh the rules with lena"))

(setv walkthroughs
 {"in-end"
  (+ common
   #("choose line in with ruth"
     "where is the point counter"
     "mark the point on score card"
     "where is the point counter"
     "where is the ball"
     "invite the extra throw from santi"
     "where is the ball"
     "invite the answering throw from ruth"
     "where is the ball"
     "mark santis win with lena"))
  "retry-end"
  (+ common
   #("choose another throw with santi"
     "where is the ball"
     "set the retry with ruth"
     "where is the ball"
     "invite the new throw from santi"
     "where is the ball"
     "mark ruths win with lena"))})

(setv optional-walkthroughs
 {"in-end"
  (+ common
   #("ask lena about her gloves"
     "ask ruth what she saw"
     "draw an arrow with santi"
     "write the choices with lena"
     "ask santi about his throw"
     "ask ruth about the test"
     "choose line in with ruth"
     "mark the point on score card"
     "invite the extra throw from santi"
     "invite the answering throw from ruth"
     "mark santis win with lena"))
  "retry-end"
  (+ common
   #("ask lena about her gloves"
     "ask ruth what she saw"
     "draw an arrow with santi"
     "write the choices with lena"
     "ask santi about his throw"
     "ask ruth about the test"
     "choose another throw with santi"
     "set the retry with ruth"
     "invite the new throw from santi"
     "mark ruths win with lena"))})
