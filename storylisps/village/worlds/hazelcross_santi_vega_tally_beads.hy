"An ending for Santi and Ruth's last turn in question."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      beads (v.fact "santi-vega-tally-beads")
      santi (v.fact "santi-vega")
      ruth (v.fact "ruth-lang")
      lena (v.fact "lena-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      start-pad "tally-game-start-pad"
      line "tally-game-line"
      inside "tally-game-inside"
      outside "tally-game-outside"
      marker "tally-game-marker"
      tray "tally-game-tray"
      santi-mat "tally-game-santi-mat"
      ruth-mat "tally-game-ruth-mat")

(assert (and (= (get santi.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")))
(assert (and (= (get beads.fields "count") 8)
             (= (beads.attribute "base") "wood")))
(assert (and (= (beads.one "owner") santi.id)
             (beads.allowed? "shift" santi.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("santi-vega-tally-beads" "santi-vega" "ruth-lang"
                     "lena-vega" "hazelcross-21-hazel-crescent"
                     "hazel-crescent"))

(defn bead-place [w]
  (at-item w beads.id))

(defn marker-place [w]
  (at-item w marker))

(defn game-rule [w]
  (cond
    (in "choose-retry" w.story)
    "For this game, Santi may repeat the turn in question. If the scores are level, Ruth and Santi take turns until one scores."
    (in "choose-still" w.story)
    "For this game, a marker must come to rest entirely inside. The turn in question gets no repeat."
    (in "compare-rules" w.story)
    "The old rule says a touch of the line loses the turn. The players are thinking about a repeat or a still marker inside."
    True
    "The old rule says a touch of the line loses the turn. Both players have one last turn in the round."))

(defn game-score [w]
  (cond
    (in "santi-point" w.story) "Santi has four points and Ruth has three."
    (in "retry-turn" w.story) "Santi and Ruth have three points each."
    True "Santi has two points and Ruth has three. His turn in question has not been settled."))

(defn game-result [w]
  (cond
    (in "santi-point" w.story) "Santi has won, four to three."
    (in "settle-still" w.story) "Ruth has won, three to two."
    (in "retry-turn" w.story) "The score is level. There is no winner yet."
    (in "choose-retry" w.story) "The turn in question will be repeated. There is no winner yet."
    (in "choose-still" w.story) "The players chose the still-marker rule, but have not settled the turn yet."
    True "There is no agreed winner yet."))

(defn disputed-turn [w]
  (cond
    (in "settle-still" w.story)
    "The players agreed that Santi's marker came to rest across the line, not entirely inside. The turn brought no point."
    (in "retry-turn" w.story)
    "Santi's first marker touched the line. On the repeat it came to rest inside and brought him a point."
    (in "show-slip" w.story)
    "The players showed how Santi's marker went inside and slipped back across the line. The marker now shows that earlier position."
    (in "notice-turn" w.story)
    "Santi says his marker went inside; Ruth says it touched the line when it stopped."
    True
    "The players have not yet explained the turn in question to you."))

(setv story-type
 (connected-story
  "Santi's Marker on the Line"
  street.id
  "A cream bead clicks against another in Santi's hand. ‘I got it!’ he says. Ruth points at a chalk line on the pavement. ‘But it stopped there.’ A small flat marker lies back on the start pad. Their last round has stopped with it: Santi has two points, Ruth has three, and they cannot agree about his last turn."
  "Help Santi and Ruth agree on a rule for the turn in question, then play the game to an ending."
  {"retry-end" #("santi-wins" "Santi keeps his beads on his mat for the moment. His marker rests inside the line.")
   "still-end" #("ruth-wins" "Santi leaves his beads on Ruth's mat for the moment. The marker rests outside the line.")}
  #(
    (Beat "notice-turn" "notice-turn" santi.id
      "Santi points at the chalk, then at the little marker. ‘It went in,’ he says. Ruth nods, but taps the line. ‘Then it slid back. It was on the line when it stopped.’ Lena crouches beside them. They have each had the same number of turns except for Santi's last one, which is in question. Under their old rule, touching the line loses a turn, so Ruth would win."
      "Santi and Ruth explained the last turn in question."
      :pattern "hear the last turn from ?thing")

    (Beat "first-idea" "first-idea" ruth.id
      "You suggest counting the marker because it touched the inside. Ruth shakes her head. ‘Mine went inside and slid out on an earlier turn. We didn't count it.’ Santi frowns at the chalk. Lena asks Ruth to show you where she saw the marker stop, rather than asking either child to give up the game. Ruth takes the marker from the start pad."
      "Ruth did not agree to counting a touch inside."
      :after #("notice-turn")
      :pattern "offer the touch idea to ?thing")

    (Beat "show-slip" "show-slip" ruth.id
      "Ruth slides the marker over the chalk and into the space, then draws it back until an edge rests across the line. ‘Here. It stopped here,’ she says. The stone gives a small scrape. Santi watches closely. ‘In first,’ he says. ‘Yes,’ Ruth answers, ‘but it didn't stay in.’ This is a demonstration of the earlier turn, not another point."
      "Ruth demonstrated where the marker from the turn in question stopped."
      :after #("first-idea")
      :reveal #(#(marker line))
      :pattern "show the slip with ?thing")

    (Beat "set-beads" "set-beads" santi.id
      "Santi opens his hand. The little wooden beads are cream with gray trim, and there are eight on his string. ‘Mine,’ he says, then lays them on the low tray beside the game. He wants to use them to count, not give them away. Lena leaves the string where he placed it, within his reach, and asks the children to count their points."
      "Santi placed his own tally beads on the tray."
      :after #("show-slip")
      :reveal #(#(beads.id tray))
      :pattern "invite ?thing to set out the beads")

    (Beat "count-points" "count-points" ruth.id
      "Ruth counts three beads for her three points, then starts at one again and counts two for Santi. She doesn't take the string. ‘We need to finish his turn,’ she says. Santi touches two fingers to the tray and says, ‘Two.’ Lena asks him if he wants the marker back at the start. He wants a decision first; it stays across the line."
      "Ruth counted three for herself and two for Santi."
      :after #("set-beads")
      :pattern "count the points with ?thing")

    (Beat "compare-rules" "compare-rules" lena.id
      "Lena holds a finger over the line. ‘You can change the rule if you both want to. You could give Santi one repeat, then play on if you tie. Or you could count only a marker that stops entirely inside, with no repeat for this turn.’ Ruth likes knowing where a turn ends. Santi likes another try. Both listen when you ask them to choose."
      "Lena offered two different rules for this game."
      :after #("count-points")
      :pattern "weigh the two rules with ?thing")

    (Beat "choose-retry" "choose-retry" santi.id
      "You suggest one repeat for the turn in question. Santi smiles. ‘Again!’ Ruth looks at the line, then agrees. ‘Just that turn. If we're level after it, we take turns until somebody scores.’ Lena checks that Santi agrees too. He does. The marker is still across the line; choosing the repeat has not yet made the throw or changed the score."
      "The players chose one repeat for the turn in question."
      :after #("compare-rules") :group "tally-game-rule"
      :pattern "choose a repeat with ?thing")

    (Beat "retry-turn" "retry-turn" santi.id
      "Santi takes the marker back to the start pad and gives it a short push. It slides over the line and stops entirely inside. He claps his hands once. Ruth counts his third point against the beads, then counts her own three again. ‘Level,’ she says. The two children have agreed to continue; the marker stays inside until the next turn."
      "Santi repeated the turn and tied the game."
      :after #("choose-retry")
      :reveal #(#(marker inside))
      :pattern "play the repeat with ?thing")

    (Beat "ruth-miss" "ruth-miss" ruth.id
      "Ruth takes the marker to the start and pushes it. It crosses the inside space, runs over the far chalk, and comes to rest outside. She makes a face, then laughs. ‘Too hard. No point.’ Santi leans forward, ready for his turn. Ruth counts the beads once more without moving the string from the tray: three points each."
      "Ruth missed her extra turn; the score stayed level."
      :after #("retry-turn")
      :reveal #(#(marker outside))
      :pattern "watch the extra turn from ?thing")

    (Beat "santi-point" "santi-point" santi.id
      "Santi draws the marker back to the start. ‘Little push,’ he tells himself. It passes the chalk and stops inside. Ruth checks its edge, then counts four beads for Santi and three for herself. ‘You win,’ she says, her voice full of surprise. Santi lifts both hands. His repeat tied the game; this later turn is the one that gives him the point that wins the game."
      "Santi got the extra point and won four to three."
      :after #("ruth-miss")
      :reveal #(#(marker inside))
      :pattern "play the extra turn with ?thing")

    (Beat "retry-end" "retry-end" santi.id
      "Santi lifts his bead string from the tray and sets it on his own little mat beside the chalk. The marker stays inside. ‘Again later,’ he says to Ruth. She points at the far line. ‘I'll push more softly next time.’ Lena smiles and gives them room to look at the last landing together. Santi's beads remain his; he has not lent them."
      "Santi placed his beads on his mat after he won."
      :after #("santi-point")
      :reveal #(#(beads.id santi-mat))
      :pattern "finish the repeat game with ?thing")

    (Beat "choose-still" "choose-still" ruth.id
      "You suggest that a point should need the marker to stop entirely inside, without a repeat of the turn in question. Ruth traces the inside edge with one finger. ‘Then we can see when it's finished.’ Santi looks at the marker and agrees. Lena asks him once more; he nods. The marker remains across the line while they decide what that means."
      "The players chose the still-marker rule without a repeat."
      :after #("compare-rules") :group "tally-game-rule"
      :pattern "choose the still rule with ?thing")

    (Beat "settle-still" "settle-still" ruth.id
      "Ruth points to the place where the marker stopped on Santi's earlier turn. ‘Part of it was on the line, not all inside.’ Santi studies Ruth's demonstration and nods. There is no point for that turn. Ruth has three to Santi's two and wins the round. Ruth slides the marker clear of the chalk, leaving it outside rather than starting another turn."
      "The turn in question brought no point; Ruth won three to two."
      :after #("choose-still")
      :reveal #(#(marker outside))
      :pattern "settle the still landing with ?thing")

    (Beat "share-mat" "share-mat" santi.id
      "Santi picks up his beads from the tray. ‘Ruth's mat,’ he says. He places the string there so they can count the three that won the game beside her place. Ruth keeps her hands in her lap while he does it. Lena counts with Santi, touching the mat beside each bead rather than taking the string. The marker remains outside the chalk."
      "Santi placed his beads on Ruth's mat for the count."
      :after #("settle-still")
      :reveal #(#(beads.id ruth-mat))
      :pattern "count beside ruth with ?thing")

    (Beat "still-end" "still-end" ruth.id
      "Ruth counts the three again and grins at Santi. ‘Your beads make a good count,’ she says. ‘Mine,’ he answers, and points to the string. ‘Yours,’ Ruth agrees. They leave it on her mat for now, with the marker outside the line. Santi asks for another game. Ruth turns the start pad toward him, ready to hear what he wants to play."
      "Ruth finished the game with three points; Santi kept ownership of the beads."
      :after #("share-mat")
      :pattern "finish the still game with ?thing")

    (Beat "santi-wish" "santi-wish" santi.id
      "Santi presses his hands together and then opens them. ‘I like in,’ he says. He points to the space beyond the chalk, not to the line itself. Lena asks whether he likes making the marker go there. ‘Yes. Again!’ His bright voice carries across the pavement. He is interested in another push, though that is not the same as choosing a rule for him."
      "Santi described what he likes about the game."
      :after #("notice-turn")
      :pattern "hear the favorite part from ?thing")

    (Beat "ruth-wish" "ruth-wish" ruth.id
      "Ruth rubs a chalk mark from one fingertip. ‘I want to know when my turn is finished,’ she says. ‘If it moves again, I don't know which bit we're counting.’ She remembers her earlier marker sliding out, and wants that turn treated in the same way as Santi's. She is still willing to hear a different rule if they both agree to it."
      "Ruth explained why the end of a turn matters to her."
      :after #("first-idea")
      :pattern "hear the worry from ?thing")

    (Beat "lena-count" "lena-count" lena.id
      "Lena watches Santi's hands as he counts on his fingers. ‘We can start at one for each player,’ she says. ‘We don't need to take the beads apart.’ She asks Ruth to count at a pace Santi can follow. Ruth says the numbers softly, and Santi joins in for two. The string belongs to him whether it is being used or not."
      "Lena suggested counting each player's points separately."
      :after #("set-beads")
      :pattern "hear the counting idea from ?thing")

    (Beat "marker-story" "marker-story" ruth.id
      "Ruth holds her hand above the little flat marker without shifting it. ‘I thought a harder push would stop it in the middle,’ she says. ‘It went farther than I thought.’ She means an earlier turn, not a promise about the next one. The chalk has a narrow inside edge; the children can see where that edge meets the pavement."
      "Ruth described an earlier hard push."
      :after #("show-slip")
      :pattern "hear about the push from ?thing")

    (Beat "bead-story" "bead-story" santi.id
      "Santi holds up eight fingers with Lena's help, then looks toward his bead string. ‘Count,’ he says. Lena says he brought his beads out for the game and can decide where to leave them. Santi is pleased to count with Ruth, but he has not offered the string as a prize. Ruth says the winner can have a clap instead."
      "Santi and Lena described using his beads to count."
      :after #("set-beads")
      :pattern "hear about the beads from ?thing")

    (Beat "next-game" "next-game" lena.id
      "Lena asks what the children might do another time if the marker stops across the chalk. Ruth suggests deciding before the first turn. Santi says, ‘Inside!’ and points toward the playing space. Lena smiles. ‘You can make a new agreement together.’ She doesn't move the marker or the beads, and neither child starts another game while you are listening."
      "Lena and the children discussed a possible next game."
      :after #("compare-rules")
      :pattern "discuss another game with ?thing")
    )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {santi.id street.id ruth.id street.id lena.id street.id}
  :props {beads.id santi.id
          start-pad street.id line street.id inside street.id outside street.id
          marker start-pad tray street.id santi-mat street.id ruth-mat street.id}
  :local {start-pad (Entity "feature" "the start pad" #("start pad")
                     "A small pad beside the chalk game.")
          line (Entity "feature" "the chalk line" #("line" "chalk line")
                 "A chalk line marks the edge of the playing space.")
          inside (Entity "feature" "the inside space" #("inside" "inside space")
                   "The pavement inside the chalk line.")
          outside (Entity "feature" "the outside space" #("outside" "outside space")
                    "The pavement beyond the chalk line.")
          marker (Entity "feature" "the flat marker" #("marker" "flat marker")
                   "A small flat stone for the game.")
          tray (Entity "feature" "the low tray" #("tray" "low tray")
                 "A low tray beside the chalk game.")
          santi-mat (Entity "feature" "Santi's mat" #("santi mat")
                      "A little mat beside Santi's place.")
          ruth-mat (Entity "feature" "Ruth's mat" #("ruth mat")
                     "A little mat beside Ruth's place.")}
  :fixtures [beads.id start-pad line inside outside marker tray santi-mat ruth-mat]
  :open-holders {start-pad "on" line "on" inside "on" outside "on"
                 tray "on" santi-mat "on" ruth-mat "on"}
  :aliases {santi.id #("santi") ruth.id #("ruth") lena.id #("lena")
            beads.id #("beads" "tally beads")}
  :answers {"where are santis beads" bead-place
            "where is the marker" marker-place
            "what is the rule" game-rule
            "what is the score" game-score
            "who has won" game-result
            "what happened on the disputed turn" disputed-turn}
  :village v))

(setv common
 #("hear the last turn from santi"
   "what happened on the disputed turn"
   "offer the touch idea to ruth"
   "where is the marker"
   "show the slip with ruth"
   "where is the marker"
   "where are santis beads"
   "invite santi to set out the beads"
   "where are santis beads"
   "count the points with ruth"
   "what is the score"
   "weigh the two rules with lena"
   "what is the rule"))

(setv walkthroughs
 {"retry-end"
  (+ common
     #("choose a repeat with santi"
       "what is the rule"
       "where is the marker"
       "play the repeat with santi"
       "where is the marker"
       "what is the score"
       "where is the marker"
       "watch the extra turn from ruth"
       "where is the marker"
       "where is the marker"
       "play the extra turn with santi"
       "where is the marker"
       "who has won"
       "where are santis beads"
       "finish the repeat game with santi"))
  "still-end"
  (+ common
     #("choose the still rule with ruth"
       "what is the rule"
       "where is the marker"
       "settle the still landing with ruth"
       "where is the marker"
       "who has won"
       "where are santis beads"
       "count beside ruth with santi"
       "where are santis beads"
       "finish the still game with ruth"))})

(setv optional-walkthroughs
 {"retry-end"
  (+ #("hear the last turn from santi"
       "hear the favorite part from santi"
       "offer the touch idea to ruth"
       "hear the worry from ruth"
       "where is the marker"
       "show the slip with ruth"
       "where is the marker"
       "hear about the push from ruth"
       "where are santis beads"
       "invite santi to set out the beads"
       "where are santis beads"
       "hear the counting idea from lena"
       "hear about the beads from santi"
       "count the points with ruth"
       "weigh the two rules with lena"
       "discuss another game with lena")
     #("choose a repeat with santi"
       "where is the marker"
       "play the repeat with santi"
       "where is the marker"
       "watch the extra turn from ruth"
       "where is the marker"
       "play the extra turn with santi"
       "where is the marker"
       "where are santis beads"
       "finish the repeat game with santi"))
  "still-end"
  (+ #("hear the last turn from santi"
       "hear the favorite part from santi"
       "offer the touch idea to ruth"
       "hear the worry from ruth"
       "where is the marker"
       "show the slip with ruth"
       "where is the marker"
       "hear about the push from ruth"
       "where are santis beads"
       "invite santi to set out the beads"
       "where are santis beads"
       "hear the counting idea from lena"
       "hear about the beads from santi"
       "count the points with ruth"
       "weigh the two rules with lena"
       "discuss another game with lena")
     #("choose the still rule with ruth"
       "where is the marker"
       "settle the still landing with ruth"
       "where is the marker"
       "where are santis beads"
       "count beside ruth with santi"
       "where are santis beads"
       "finish the still game with ruth"))})
