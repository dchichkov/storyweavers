"Two ways to settle a line on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "wren-weigh-house-mill-court-location-marker")
      house (v.fact "wren-weigh-house")
      court (v.fact "wren-weigh-house-mill-court")
      street (v.fact "alder-close")
      ada (v.fact "ada-firth")
      jules (v.fact "jules-penn")
      morgan (v.fact "morgan-dill")
      square "court-game-square"
      tray "court-game-tray"
      crack "court-game-crack"
      blue-middle "court-game-blue-middle"
      blue-edge "court-game-blue-edge"
      red-first "court-game-red-first"
      red-second "court-game-red-second")

(assert (= (marker.one "owner") house.id))
(assert (and (marker.allowed? "shift" ada.id)
             (= (marker.attribute "loan") "ask")))
(assert (= (marker.attribute "base") "wood"))
(assert (and (= (get court.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get jules.fields "pronouns") "he")
             (= (get morgan.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("wren-weigh-house-mill-court-location-marker"
                     "wren-weigh-house" "wren-weigh-house-mill-court"
                     "alder-close" "ada-firth" "jules-penn" "morgan-dill"))

(defn marker-place [w] (at-item w marker.id))
(defn blue-place [w] (at-item w blue-edge))
(defn red-place [w] (at-item w red-second))

(defn rule-state [w]
  (cond
    (in "choose-inside" w.story)
    "The players chose to count only counters fully inside. Morgan's two red counters counted where they came to rest; Jules's middle blue counter counted, but his edge counter did not."
    (in "choose-touching" w.story)
    "The players chose to count counters that touch the square. If the scores are equal, the last throw wins."
    True
    "The players agreed to score counters at the square, but did not settle whether the line counts or how to break an equal score."))

(defn score-state [w]
  (cond
    (in "count-inside" w.story)
    "At the end of the throws Morgan had two fully inside and Jules had one. The edge counter did not count. They counted from where the counters had come to rest, before the red counter fell."
    (in "count-touching" w.story)
    "Both players have two counters touching the square. Jules was the last to throw, so the chosen rule gives him the game."
    (in "compare-scores" w.story)
    "Morgan has two fully inside. Jules has one fully inside and one across the line. The players have not yet counted under a chosen rule."
    True
    "The throws are over, but the players have not yet compared a score under a chosen rule."))

(defn winner-state [w]
  (cond
    (in "inside-end" w.story) "Morgan won under the inside rule."
    (in "touching-end" w.story) "Jules won under the touching rule."
    (in "count-inside" w.story) "The inside count gives Morgan the game, though Morgan has not yet called it."
    (in "count-touching" w.story) "The touching count gives Jules the game, though Jules has not yet called it."
    True "No one has called an agreed winner. Jules called the game his before the players settled the line."))

(defn counter-story [w]
  (if (in "slide-edge" w.story)
    (+ "The visitor's sleeve sent the red second counter into the crack after the throws. "
       (at-item w red-second))
    (+ "The red second counter has not fallen into the crack. "
       (at-item w red-second))))

(setv story-type
  (connected-story
    "The Blue Counter on the Line"
    street.id
    "A blue counter skips across the chalk line on Alder Close and stops with half its round face inside the square. ‘Mine!’ says Jules. Morgan's hand is already in the air. ‘Wait. Does the line count?’ Ada looks from one neighbor to the other. Two red counters and another blue one lie inside the square; nobody has touched them since the throws ended."
    "Help the players settle the line they disagree about and play out the rule they choose."
    {"touching-end" #("jules-wins" "Jules wins this game. The Mill Court marker remains on the chalk square.")
     "inside-end" #("morgan-wins" "Morgan wins this game. A red counter remains visible in the crack.")}
    #(
      (Beat "hear-ada" "hear-ada" ada.id
        "Ada puts a hand up before Jules can gather the counters. ‘Let's leave them where they stopped.’ Her bright voice carries over the quiet street. The game was to throw two counters each at the chalk square. They agreed to score at the square, but nobody said what happened when a counter rested across its line. Jules lowers his hand. Morgan lets out a breath."
        "Ada stopped the players from gathering the counters."
        :pattern "hear the call from ?thing")

      (Beat "trace-square" "trace-square" morgan.id
        "Morgan crouches beside the chalk without touching it. ‘Both red ones are inside,’ they say in a low voice. ‘The blue one near the middle is inside too. That other blue one is on both sides of the line.’ You follow the line with a finger held above the pavement. The blue edge counter covers a little chalk, with bare pavement showing beyond it."
        "Morgan identified the positions of the four counters."
        :after #("hear-ada")
        :pattern "trace the square with ?thing")

      (Beat "replay-throw" "replay-throw" jules.id
        "Jules shows you the little turn of his wrist, keeping his hands well away from the counters. ‘Morgan was first to throw both red ones. I did not throw the blue ones until after that, and the one on the line was last.’ He smiles, then stops. ‘I called it mine because I thought the line counted and the last throw won a tie. We hadn't actually said either thing.’"
        "Jules admitted that his claim was based on two rules that hadn't been spoken."
        :after #("trace-square")
        :pattern "replay the throw with ?thing")

      (Beat "test-edge" "test-edge" morgan.id
        "Morgan asks you to sight along the chalk from the side. You lower your head and see the blue edge counter crossing it. ‘I'm not saying Jules moved it,’ they say. ‘I'm saying we can both see why we want different answers.’ The counter stays where it landed. Ada finds a clear patch for a small tray, away from the chalk and the players' feet."
        "The visitor saw that the counter they disagree about crosses the line."
        :after #("replay-throw")
        :pattern "sight along the line with ?thing")

      (Beat "bring-marker" "bring-marker" ada.id
        "Ada goes into Wren Weigh House and comes back with the Mill Court location marker. She has permission to shift it, and has brought it out herself. Its small red wooden face is plain, with a round edge. She lays it on the tray. ‘We can use it to point out the line for this game. I'll keep it here with me afterward.’"
        "Ada brought the marker out and laid it on the tray."
        :after #("test-edge")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to bring the marker")

      (Beat "set-test" "set-test" jules.id
        "Jules points from the tray toward the chalk. ‘We could say touching the square counts, and the last throw wins if we're equal.’ He points to the blue edge counter, then folds his hands behind him. ‘Or only the ones all the way in could count. We have to choose before we gather anything.’ Ada nods. Morgan looks carefully at the two red counters."
        "Jules offered two ways to count the finished throws."
        :after #("bring-marker")
        :pattern "set out the choices with ?thing")

      (Beat "compare-scores" "compare-scores" morgan.id
        "Morgan counts without moving a counter. ‘Two red fully inside. One blue fully inside, one across the line. If touching counts, that's two each, and Jules was last to throw. If only fully inside counts, it's two red to one blue.’ Jules studies the edge counter again. ‘So it really does change the winner,’ he says. Ada waits for you to help them choose."
        "Morgan compared the results of the two proposed rules."
        :after #("set-test")
        :pattern "compare the counts with ?thing")

      (Beat "choose-touching" "choose-touching" ada.id
        "You suggest counting every counter that touches the square, with the last throw deciding who wins if the score is equal. Ada repeats the words slowly; Jules and Morgan both agree to use them for this game. Morgan taps a boot against the pavement. ‘All right. The bit over the line counts too.’ Nobody picks up a counter or moves the marker while they decide."
        "The players chose the touching rule and a last-throw tie."
        :after #("compare-scores") :group "court-game-rule"
        :pattern "choose the touching rule with ?thing")

      (Beat "mark-touching" "mark-touching" ada.id
        "Ada lifts the red marker from the tray and places it on the chalk square, beside the line but clear of every counter. ‘There. We can point to the edge without putting a finger on a throw.’ The plain wooden face catches the soft light. The blue edge counter is still across the chalk; Ada's marker has not pushed it either way."
        "Ada placed the location marker on the square beside the line."
        :after #("choose-touching")
        :reveal #(#(marker.id square))
        :pattern "mark the edge with ?thing")

      (Beat "count-touching" "count-touching" jules.id
        "Jules counts the red counters first, his voice soft. ‘One, two.’ Then he counts the blue middle counter and the blue edge counter. ‘Two each. Mine was the last throw.’ Morgan follows each point of his finger and agrees. Jules grins at the marker beside the line. Neither he nor Morgan moves a counter; they can still see what made the score equal."
        "The touching count gave Jules the game on the last throw."
        :after #("mark-touching")
        :pattern "count the touching counters with ?thing")

      (Beat "touching-end" "touching-end" jules.id
        "‘I'll take that win,’ says Jules, with a quick smile at Morgan. ‘And next time I'll ask about the line before I throw.’ Morgan laughs. ‘Next time I might aim for the middle.’ Ada stays beside the square with her marker in view. The four counters are still where they landed, including the blue one across the line."
        "Jules called his win under the touching rule."
        :after #("count-touching")
        :pattern "call the touching game with ?thing")

      (Beat "choose-inside" "choose-inside" ada.id
        "You suggest counting only counters fully inside the chalk. Ada asks whether that means the blue one across the line is out, and both players say yes. ‘Then the two red ones beat my one blue,’ Jules says. Morgan wants to count them once more before calling the game. The counters and the marker remain where they are while the players agree."
        "The players chose to count only counters fully inside."
        :after #("compare-scores") :group "court-game-rule"
        :pattern "choose the inside rule with ?thing")

      (Beat "slide-edge" "slide-edge" blue-edge
        "Ada lifts the marker from the tray and holds it. You slide the blue edge counter onto the clear tray to show that it does not count. As you reach, your sleeve brushes the red second counter. It skips off the chalk and drops into a narrow crack beside the square. ‘Oh!’ Morgan crouches. The red counter is visible, but their fingers can't reach it."
        "The visitor set the blue edge counter aside and knocked a red counter into the crack."
        :after #("choose-inside")
        :reveal #(#(marker.id ada.id) #(blue-edge tray) #(red-second crack))
        :pattern "slide ?thing aside")

      (Beat "count-inside" "count-inside" morgan.id
        "Morgan keeps their hands above the crack. ‘The red one was fully inside when it landed. We all saw it before it fell.’ Ada and Jules agree. Morgan counts the two red positions and the blue middle counter as they were at the end of the throws. ‘Two to one.’ Jules looks at the blue counter on the tray. ‘That's your game.’"
        "The witnessed inside count gave Morgan the game."
        :after #("slide-edge")
        :pattern "count the inside counters with ?thing")

      (Beat "inside-end" "inside-end" morgan.id
        "‘I won, then,’ Morgan says, though they are still looking into the crack. Jules kneels beside them. ‘I know a thin piece of card might reach it. I'll bring one another time.’ The red counter gleams below the pavement; they leave it where it is for now. Ada holds the marker, and the blue edge counter rests on the tray."
        "Morgan called the win; the red counter remains in the crack."
        :after #("count-inside")
        :pattern "call the inside game with ?thing")

      (Beat "jules-throw" "jules-throw" jules.id
        "‘I tried to give the last one a little turn,’ Jules says. He holds a finger and thumb close together to show how little. ‘I wanted it near the middle, not on the line.’ He smiles at the memory of his own call. ‘I was so pleased it hadn't gone right past that I didn't wait to hear what anyone else thought.’"
        "Jules described the aim of his last throw."
        :after #("replay-throw")
        :pattern "ask ?thing about his aim")

      (Beat "morgan-chalk" "morgan-chalk" morgan.id
        "Morgan rubs a little chalk dust from one thumb. ‘I made the square before we started. It looked wide enough then.’ Their voice is low, but there is a smile in it. ‘Before any of the counters were shifted, both red ones were fully inside. I remember being glad of that when the second one stopped short of the edge.’"
        "Morgan described making the square and remembered the red throws."
        :after #("trace-square")
        :pattern "ask ?thing about the chalk")

      (Beat "ada-marker" "ada-marker" ada.id
        "Ada says the marker belongs to Wren Weigh House and is kept for Mill Court. ‘It's normally on a high shelf. I can shift it, so I brought it out myself when you asked.’ She makes an oval with her fingers. ‘It's a useful pointer with that round edge. We don't need to write on its plain face to play this game.’"
        "Ada explained why she could bring out the marker."
        :after #("bring-marker")
        :pattern "ask ?thing about the marker")

      (Beat "jules-again" "jules-again" jules.id
        "Jules says he likes a game short enough to fit between other things. ‘Two throws each is just right for me. Four would give me twice as many chances to miss.’ He pretends to turn another counter between his fingers. ‘We'd need all four counters for another game like this one. And we'd say what the line means before the first throw.’"
        "Jules described what he would want for another game."
        :after #("set-test")
        :pattern "ask ?thing about another game")

      (Beat "morgan-winning" "morgan-winning" morgan.id
        "‘I do want to win,’ Morgan says, looking at you over their glasses. ‘But I don't want Jules to think I changed the count after seeing his throw.’ They point to the chalk from a little way off. ‘That's why I wanted us to say what we were counting while we could still remember where everything landed.’ Their smile is quick and a little shy."
        "Morgan explained why the agreed count matters to them."
        :after #("compare-scores")
        :pattern "ask ?thing about winning")

      (Beat "ada-game" "ada-game" ada.id
        "Ada remembers the start of the game. ‘I thought we could settle it with a quick count and get on with our afternoon. Then that blue counter stopped right there.’ She holds a hand flat over the pavement to show the line she saw. ‘I'm glad you asked us to look closely. I wouldn't have noticed how much of it was outside.’"
        "Ada recalled seeing the throw they disagree about come to rest."
        :after #("test-edge")
        :pattern "ask ?thing about the game")
      )
    :rooms [street.id house.id court.id]
    :closed [house.id court.id]
    :cast {ada.id street.id jules.id street.id morgan.id street.id}
    :props {marker.id house.id
            square street.id tray street.id crack street.id
            blue-middle square blue-edge square
            red-first square red-second square}
    :local {square (Entity "feature" "chalk square" #("square")
                     "A square marked in chalk on the paved street.")
            tray (Entity "feature" "low tray" #("tray")
                   "A small tray set beside the chalk square.")
            crack (Entity "feature" "narrow crack" #("crack")
                    "A narrow crack in the pavement beside the square.")
            blue-middle (Entity "feature" "blue middle counter" #("middle counter")
                          "A small round blue counter.")
            blue-edge (Entity "feature" "blue edge counter" #("edge counter")
                        "A small round blue counter.")
            red-first (Entity "feature" "red first counter" #("first red counter")
                        "A small round red counter.")
            red-second (Entity "feature" "red second counter" #("second red counter")
                         "A small round red counter.")}
    :fixtures [marker.id square tray crack blue-middle blue-edge red-first red-second]
    :open-holders {square "on" tray "on" crack "in"}
    :aliases {ada.id #("ada") jules.id #("jules") morgan.id #("morgan")
              marker.id #("marker" "location marker")}
    :answers {"where is the marker" marker-place
              "where is the blue edge counter" blue-place
              "where is the red second counter" red-place
              "what happened to the red counter" counter-story
              "what rule is in use" rule-state
              "what is the score" score-state
              "who won the game" winner-state}
    :village v))

(setv common
  #("hear the call from ada"
    "trace the square with morgan"
    "replay the throw with jules"
    "sight along the line with morgan"
    "where is the marker"
    "ask ada to bring the marker"
    "where is the marker"
    "set out the choices with jules"
    "compare the counts with morgan"))

(setv touching
  #("what rule is in use"
    "choose the touching rule with ada"
    "what rule is in use"
    "where is the marker"
    "mark the edge with ada"
    "where is the marker"
    "count the touching counters with jules"
    "call the touching game with jules"))

(setv inside
  #("what rule is in use"
    "choose the inside rule with ada"
    "what rule is in use"
    "where is the marker"
    "where is the blue edge counter"
    "where is the red second counter"
    "slide blue edge counter aside"
    "where is the marker"
    "where is the blue edge counter"
    "where is the red second counter"
    "count the inside counters with morgan"
    "call the inside game with morgan"))

(setv walkthroughs
  {"touching-end" (+ common touching)
   "inside-end" (+ common inside)})

(setv optional-talk
  #("ask jules about his aim"
    "ask morgan about the chalk"
    "ask ada about the marker"
    "ask jules about another game"
    "ask morgan about winning"
    "ask ada about the game"))

(setv optional-walkthroughs
  {"touching-end" (+ common optional-talk touching)
   "inside-end" (+ common optional-talk inside)})
