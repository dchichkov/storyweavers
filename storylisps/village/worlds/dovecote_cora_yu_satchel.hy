"Two Lines for Cora and Ivo."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "cora-yu-satchel")
      cora (v.fact "cora-yu")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      road (v.fact "pear-tree-row")
      patch "scuff-game-patch"
      square "scuff-game-square"
      outside "scuff-game-outside"
      scuff "scuff-game-scuff"
      cora-stone "scuff-game-cora-stone"
      ivo-stone "scuff-game-ivo-stone"
      cora-corner "scuff-game-cora-corner"
      ivo-corner "scuff-game-ivo-corner")

(assert (= (satchel.one "owner") cora.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (satchel.allowed? "shift" cora.id))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (= (get cora.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("cora-yu-satchel" "cora-yu" "ivo-daw" "em-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn scuff-state [w]
  (cond
    (and (in "trace-scuff" w.story) (in "repeat-motion" w.story))
    "Before Ivo rubbed it away, you saw a thin chalk streak across the edge. It did not show where his stone stopped."
    (in "repeat-motion" w.story)
    "Ivo rubbed the scuff away before you inspected it. He says his stone touched the line, but the scuff is no longer there to see."
    (in "trace-scuff" w.story)
    "The thin streak is still visible across the chalk edge. It shows a touch, not where the stone stopped."
    True
    "A chalk scuff is visible at the edge. You have not looked closely at it yet."))

(defn rule-state [w]
  (cond
    (in "choose-line" w.story)
    "For the new round, a stone that touches the line scores, even if it stops outside."
    (in "choose-middle" w.story)
    "For the new round, only stones that stop inside score; the first stone nearer the middle gets one extra point."
    (in "set-terms" w.story)
    "The old rule counted stones that stopped inside. Cora and Ivo are ready to choose a new rule for another round."
    True
    "The old rule counted a stone only if it stopped inside the chalk square. The new rule has not been chosen."))

(defn score-state [w]
  (cond
    (in "line-count" w.story)
    "Under the line rule, Cora has one point and Ivo has two."
    (in "middle-count" w.story)
    "Under the middle rule, Cora has two points and Ivo has one."
    (in "line-ivo" w.story)
    "Both have made two throws. Cora has one inside; Ivo has one inside and one that touched the line. They have not counted the line point yet."
    (in "middle-ivo" w.story)
    "Both have made two throws. Each has one inside point. Cora's first stone was nearer the middle; the extra point has not been counted yet."
    (or (in "line-cora" w.story) (in "middle-cora" w.story))
    "Cora has one inside point in the new round. Ivo has not taken his two turns yet."
    (or (in "choose-line" w.story) (in "choose-middle" w.story))
    "The new round has not been played yet."
    True
    "The children disagree about the earlier round. No new round has been given a score."))

(defn winner-state [w]
  (cond
    (in "line-count" w.story)
    "Ivo wins the new round by two points to one under the line rule."
    (in "middle-count" w.story)
    "Cora wins the new round by two points to one under the middle rule."
    True
    "There is no agreed winner of the new round yet."))

(defn stone-state [w]
  (+ (at-item w cora-stone) " " (at-item w ivo-stone)))

(setv story-type
  (connected-story
    "Two Lines for Cora and Ivo"
    road.id
    "A pebble clicks against the chalk square on Pear Tree Row. ‘That was in!’ Ivo says. ‘It stopped out,’ Cora answers. A thin scuff crosses the chalk, and Ivo's boot is already beside it. Em stands with them on the paved street. Cora has brought her small blue satchel from home; she holds it while the two children have an argument over their game."
    "Find out what the scuff can tell you, then help Cora and Ivo choose and play a new rule."
    {"line-end" #("ivo-wins" "Cora's satchel marks Ivo's corner. The line rule gave him the extra point.")
     "middle-end" #("cora-wins" "Cora's satchel marks her corner. The middle rule gave her the extra point.")}
    #(
      (Beat "notice-dispute" "notice-dispute" ivo.id
        "You point to the chalk before Ivo can step across it. He lifts his boot. ‘See? My stone touched!’ His voice is bright and quick, but Cora shakes her head. ‘We said where it stops.’ Em crouches beside the square, leaving the scuff clear. Ivo holds his pebble tight and looks from the line to Cora."
        "Ivo paused beside the scuff in question."
        :pattern "point out the scuff to ?thing")

      (Beat "settle-satchel" "settle-satchel" cora.id
        "Cora's satchel slides against her arm as she points. She puts it on a clear patch beside the game, away from the chalk. The blue cloth is soft against the paving, its gray trim turned up. ‘It can stay there while we work it out,’ she says. She keeps the strap folded beside it and returns to the square."
        "Cora placed her own satchel beside the game."
        :after #("notice-dispute")
        :reveal #(#(satchel.id patch))
        :pattern "make room for the game with ?thing")

      (Beat "trace-scuff" "trace-scuff" scuff
        "You follow the thin chalk streak with your eyes. It crosses from the outside edge into the square, but it has no clear end where a stone might have rested. Ivo leans close. ‘It did touch,’ he says. Cora nods. ‘I can see that. I still can't see where it stopped.’ Em asks you both to remember the difference."
        "You saw a streak across the edge, not a resting place."
        :after #("notice-dispute")
        :pattern "read the edge of ?thing")

      (Beat "repeat-motion" "repeat-motion" ivo.id
        "Ivo tries to show the angle of his throw with the toe of his boot. He turns too close, and the chalk scuff smears into a pale patch. ‘Oh. I didn't mean to do that.’ He pulls his foot back, but the fine streak has gone. Cora looks down without speaking. Em asks Ivo to show the throw with his pebble instead."
        "Ivo accidentally rubbed away the scuff."
        :after #("settle-satchel")
        :reveal #(#(scuff None))
        :pattern "ask ?thing to show the angle")

      (Beat "compare-accounts" "compare-accounts" cora.id
        "‘I saw it touch and roll on,’ Cora says softly. ‘I thought that counted,’ Ivo replies. Em asks what they said before throwing. Both remember agreeing that a stone had to stop inside. Ivo opens his hand and studies the pebble. ‘Then I was counting the touch by mistake. But I'd like a game where it counts.’"
        "The children remembered the old resting rule and Ivo's mistaken count."
        :after #("repeat-motion")
        :pattern "compare the old turn with ?thing")

      (Beat "edge-test" "edge-test" ivo.id
        "Ivo rolls his pebble toward the square again. It clips the white edge with a small click and comes to rest outside. ‘There!’ he says. Cora follows it with one finger, stopping short of touching it. ‘That one touched, but it isn't in.’ Ivo grins. The test makes the two possible counts easy to see."
        "Ivo's test pebble touched the line and stopped outside."
        :after #("compare-accounts")
        :reveal #(#(ivo-stone outside))
        :pattern "test the edge with ?thing")

      (Beat "set-terms" "set-terms" em.id
        "Em asks each child for a different idea. Ivo wants a line touch to count. Cora wants stones that stop inside to count, with an extra point for the first stone nearer the middle. Each will have two throws. Cora offers to move her satchel to the corner of the winner. Ivo picks up his pebble; both children agree to either rule."
        "The children offered two rules and agreed to play either."
        :after #("edge-test")
        :reveal #(#(ivo-stone ivo.id))
        :pattern "make two rules with ?thing")

      (Beat "choose-line" "choose-line" ivo.id
        "You choose Ivo's line rule for the new round. ‘Even if it rolls out?’ Cora asks. ‘Yes,’ Ivo says, and she nods. A stone stopping inside scores, and a stone that touches the line also scores once. The choice has not moved either pebble or Cora's satchel. Em holds a hand over the square, ready to watch."
        "The children chose to count line touches."
        :after #("set-terms") :group "new-rule"
        :pattern "choose the line rule with ?thing")

      (Beat "line-cora" "line-cora" cora.id
        "Cora crouches and rolls her pebble. Her first throw stops inside, close to the middle. She picks it up for her second; this time it rolls wide without touching the square and stops outside. ‘One for me,’ she says. Em agrees. Cora leaves her pebble where it stopped, and Ivo takes his place."
        "Cora got one inside point under the line rule."
        :after #("choose-line")
        :reveal #(#(cora-stone outside))
        :pattern "start the line round with ?thing")

      (Beat "line-ivo" "line-ivo" ivo.id
        "Ivo's first pebble stops inside, nearer the edge than Cora's first had been. He picks it up and throws again. It clicks against the line and rolls outside, stopping beside Cora's pebble. Ivo points but does not move it. ‘That touched!’ Cora has seen it too. Em holds up two fingers, waiting for the children to count."
        "Ivo sent one stone inside and one onto the line."
        :after #("line-cora")
        :reveal #(#(ivo-stone outside))
        :pattern "finish the line throws with ?thing")

      (Beat "line-count" "line-count" ivo.id
        "‘One inside and one touch,’ Ivo counts. ‘Two for me.’ Cora looks at the pebble outside, then at the white edge it struck. ‘And one for me. You win this round.’ Ivo gives a little jump. Under their old resting rule the same throws would have given one point each; the new touch rule gives him the extra point."
        "Ivo won two to one under the line rule."
        :after #("line-ivo")
        :pattern "count the touches with ?thing")

      (Beat "line-end" "line-end" cora.id
        "Cora lifts her satchel by its firm strap and carries it to Ivo's chalk corner. She sets it down herself, gray trim on top. ‘Your corner gets the marker,’ she says. Ivo makes a bow to the little blue bag, making Em laugh. Both pebbles remain outside the square, where the second throws stopped. Cora's satchel is still hers."
        "Cora moved her satchel to Ivo's corner."
        :after #("line-count")
        :reveal #(#(satchel.id ivo-corner))
        :pattern "mark ivos winning corner with ?thing")

      (Beat "choose-middle" "choose-middle" cora.id
        "You choose Cora's middle rule for the new round. A stone must stop inside to score, and the first stone nearer the middle gives the child who made the throw one extra point. ‘So my line touch won't count,’ Ivo says. ‘Right,’ Cora answers, ‘but your first could be nearer than mine.’ Neither child has made a throw yet, and the satchel stays on its patch."
        "The children chose the inside score and middle extra point."
        :after #("set-terms") :group "new-rule"
        :pattern "choose the middle rule with ?thing")

      (Beat "middle-cora" "middle-cora" cora.id
        "Cora rolls her pebble gently. Her first throw stops inside, close to the middle. She picks it up for the second, but it rolls wide without touching the square and stops outside. ‘One inside,’ Em says. Cora looks pleased with the first throw, though Ivo still has a chance to put his first stone nearer the middle."
        "Cora got one inside point under the middle rule."
        :after #("choose-middle")
        :reveal #(#(cora-stone outside))
        :pattern "start the middle round with ?thing")

      (Beat "middle-ivo" "middle-ivo" ivo.id
        "Ivo rolls his first pebble inside, nearer the edge than Cora's first had stopped. Em points out both places while the children compare them. Ivo picks up the pebble for his second throw. It clicks against the chalk and rolls outside beside Cora's. ‘A touch,’ he says, then catches himself. ‘But not a point this time.’"
        "Ivo sent one stone inside and one outside under the middle rule."
        :after #("middle-cora")
        :reveal #(#(ivo-stone outside))
        :pattern "finish the middle throws with ?thing")

      (Beat "middle-count" "middle-count" cora.id
        "Cora counts one inside point each. Em asks whose first stone was nearer the middle, and Ivo points to Cora. ‘Yours was. That's your extra point.’ Cora smiles. She has two points to his one. The same throws under the old resting rule would have tied; the new middle extra point gives her the win."
        "Cora won two to one under the middle rule."
        :after #("middle-ivo")
        :pattern "count the middle point with ?thing")

      (Beat "middle-end" "middle-end" cora.id
        "Cora lifts her satchel by its strap and sets it in her own chalk corner. ‘I thought I'd have to carry it to yours,’ she tells Ivo. ‘Nearly,’ he says, and points to the middle of the square. Em smiles at the two pebbles outside. Cora leaves the blue satchel in her corner as their marker."
        "Cora moved her satchel to her own corner."
        :after #("middle-count")
        :reveal #(#(satchel.id cora-corner))
        :pattern "mark coras winning corner with ?thing")

      (Beat "satchel-talk" "satchel-talk" cora.id
        "Cora runs a finger along the gray trim of her satchel when you ask about it. ‘It's mine. I brought it out from home,’ she says. The small blue cloth bag is light enough for her to carry by its strap. ‘I like having a real marker for our game. I can move it myself when I want to.’"
        "Cora explained why she brought her satchel."
        :after #("settle-satchel")
        :pattern "ask ?thing about the blue satchel")

      (Beat "old-turn-talk" "old-turn-talk" ivo.id
        "Ivo holds his hands a little apart to show the old throw. ‘I saw it touch the line. I called that a point before I remembered what we'd said.’ He looks at Cora. ‘You said it rolled out. I was too busy calling the point to watch it stop.’ He does not pretend that the lost scuff showed the resting place."
        "Ivo described what he saw during the earlier throw."
        :after #("compare-accounts")
        :pattern "ask ?thing about the first dispute")

      (Beat "rules-talk" "rules-talk" em.id
        "Em draws a small square in the air with one finger. ‘Touching an edge and resting inside are two different things,’ they say. ‘You can make a game with either one. Tell each other which one you mean before the throw.’ Ivo makes a tiny square with his hands too, and Cora puts a finger in its middle."
        "Em explained the difference between touch and rest."
        :after #("compare-accounts")
        :pattern "ask ?thing about the edge")

      (Beat "marker-talk" "marker-talk" cora.id
        "‘The satchel isn't a prize to keep,’ Cora says. ‘It's a marker. I'll carry it to the corner of the winner myself.’ Ivo offers to make a bow when it arrives, and Cora tries not to laugh. Em asks whether the corners are far enough apart to tell them at a glance. Both children point to their own."
        "Cora explained how her satchel can mark the corner of the winner."
        :after #("set-terms")
        :pattern "ask ?thing about the marker"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {cora.id road.id ivo.id road.id em.id road.id}
    :props {satchel.id cora.id
            patch road.id
            square road.id
            outside road.id
            scuff road.id
            cora-stone cora.id
            ivo-stone ivo.id
            cora-corner road.id
            ivo-corner road.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the game.")
            square (Entity "feature" "the chalk square" #("square")
                     "A small white square drawn on the paving.")
            outside (Entity "feature" "the outside patch" #("outside patch")
                      "A patch of paving outside the chalk square.")
            scuff (Entity "feature" "the chalk scuff" #("scuff")
                    "A thin chalk streak crosses the edge. It does not show where a stone stopped.")
            cora-stone (Entity "feature" "Cora's pebble" #("cora pebble")
                         "A small pebble for Cora's throws.")
            ivo-stone (Entity "feature" "Ivo's pebble" #("ivo pebble")
                        "A small pebble for Ivo's throws.")
            cora-corner (Entity "feature" "Cora's corner" #("cora corner")
                          "A chalk corner beside the square, marked for Cora.")
            ivo-corner (Entity "feature" "Ivo's corner" #("ivo corner")
                         "A chalk corner beside the square, marked for Ivo.")}
    :details {satchel.id "Cora's small blue cloth satchel has gray trim and a firm strap."
              road.id "Paving runs along Pear Tree Row. A small chalk game is beside the way."
              cora.id "Cora has a soft voice and a quick smile."
              ivo.id "Ivo speaks in a bright voice and moves quickly."
              em.id "Em watches the game with a quick smile."}
    :aliases {cora.id #("cora") ivo.id #("ivo") em.id #("em")
              satchel.id #("satchel")}
    :fixtures [satchel.id patch square outside scuff cora-stone ivo-stone
               cora-corner ivo-corner]
    :open-holders {patch "on" square "on" outside "on"
                   cora-corner "on" ivo-corner "on"}
    :answers {"where is coras satchel" satchel-place
              "what did the scuff show" scuff-state
              "what is the rule" rule-state
              "what is the score" score-state
              "who won" winner-state
              "where are the pebbles" stone-state}
    :village v))

(setv bag-question #("where is coras satchel")
      common
      (+ #("point out the scuff to ivo"
           "what did the scuff show"
           "read the edge of scuff"
           "what did the scuff show")
         bag-question
         #("make room for the game with cora")
         bag-question
         #("ask ivo to show the angle"
           "what did the scuff show"
           "compare the old turn with cora"
           "where are the pebbles"
           "test the edge with ivo"
           "where are the pebbles"
           "make two rules with em"
           "where are the pebbles"
           "what is the rule")))

(setv walkthroughs
  {"line-end"
   (+ common
      #("choose the line rule with ivo"
        "what is the rule"
        "what is the score"
        "where are the pebbles"
        "start the line round with cora"
        "where are the pebbles"
        "what is the score"
        "finish the line throws with ivo"
        "where are the pebbles"
        "what is the score"
        "count the touches with ivo"
        "who won")
      bag-question
      #("mark ivos winning corner with cora"))
   "middle-end"
   (+ common
      #("choose the middle rule with cora"
        "what is the rule"
        "what is the score"
        "where are the pebbles"
        "start the middle round with cora"
        "where are the pebbles"
        "what is the score"
        "finish the middle throws with ivo"
        "where are the pebbles"
        "what is the score"
        "count the middle point with cora"
        "who won")
      bag-question
      #("mark coras winning corner with cora"))})

(setv optional-walkthroughs
  {"line-end"
   (+ common
      #("ask cora about the blue satchel"
        "ask ivo about the first dispute"
        "ask em about the edge"
        "ask cora about the marker"
        "choose the line rule with ivo"
        "start the line round with cora"
        "finish the line throws with ivo"
        "count the touches with ivo"
        "mark ivos winning corner with cora"))
   "middle-end"
   (+ common
      #("choose the middle rule with cora"
        "start the middle round with cora"
        "finish the middle throws with ivo"
        "count the middle point with cora"
        "ask cora about the blue satchel"
        "ask ivo about the first dispute"
        "ask em about the edge"
        "ask cora about the marker"
        "mark coras winning corner with cora"))})
