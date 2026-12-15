"Kit and Mei Give the Line a Second Chance."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "alderbank-soot-hay-bowl")
      nora (v.fact "nora-vale")
      soot (v.fact "alderbank-soot")
      kit (v.fact "kit-vale")
      mei (v.fact "mei-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close"))

(assert (and (= (bowl.one "owner") nora.id)
             (= (bowl.one "kept-at") home.id)
             (= (bowl.one "used-with") soot.id)))
(assert (and (= (bowl.attribute "base") "clay")
             (= (bowl.attribute "shape") "oval")
             (bowl.allowed? "shift" nora.id)))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get mei.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")
             (in close.id (lane.targets "joins"))))
(assert (and (in kit.id (nora.targets "child"))
             (in mei.id (nora.targets "child"))
             (= (soot.one "owner") nora.id)))

(setv entry-room lane.id
      anchor-facts #("alderbank-soot-hay-bowl" "nora-vale" "alderbank-soot"
                     "kit-vale" "mei-vale" "four-wren-lane"
                     "wren-lane" "alder-close")
      cloth "oval-game-cloth"
      line "oval-game-line"
      start "oval-game-start"
      marker "oval-game-marker"
      case "oval-game-case"
      red "oval-game-red-card"
      blue "oval-game-blue-card"
      stand "oval-game-drawing-stand"
      red-spot "oval-game-red-spot"
      blue-spot "oval-game-blue-spot"
      oval "oval-game-oval")

(defn bowl-place [w]
  (at-item w bowl.id))

(defn marker-place [w]
  (at-item w marker))

(defn old-turn [w]
  (cond
    (in "mei-turn" w.story)
    "Kit says his toe crossed first. Mei says they hadn't agreed whether a toe or a whole foot counted."
    (in "kit-turn" w.story)
    "Kit says his toe crossed first. Mei hasn't explained her side yet."
    True
    "Kit has claimed the turn, but you haven't heard how he counted it."))

(defn line-test [w]
  (cond
    (in "line-test" w.story)
    "Mei tried to show where a whole foot would go. Her sleeve caught the marker and moved it onto the line."
    (in "oval" w.story)
    "The oval is ready beside the line. Mei hasn't tried her example yet."
    True
    "Mei hasn't tried an example at the line."))

(defn game-rule [w]
  (cond
    (in "choose-draw" w.story)
    "The new turn is drawing: one point for a closed oval and one for an oval longer than it is wide."
    (in "choose-sort" w.story)
    "The new turn is sorting: one point for each card placed at the spot of the same color."
    (in "offer-games" w.story)
    "Kit and Mei have offered drawing or sorting. The visitor hasn't chosen between them."
    True
    "The new turn hasn't been agreed yet."))

(defn game-score [w]
  (cond
    (in "draw-mei" w.story) "Drawing: Kit has two points and Mei has one. Kit wins."
    (in "draw-kit" w.story) "Drawing: Kit has two points. Mei hasn't drawn her turn yet."
    (in "sort-mei" w.story) "Sorting: Kit has one point and Mei has two. Mei wins."
    (in "sort-kit" w.story) "Sorting: Kit has one point. Mei hasn't sorted her turn yet."
    True "Neither child has a point in the new turn yet."))

(defn cards-place [w]
  (+ (at-item w red) " " (at-item w blue)))

(setv story-type
 (connected-story
  "The Oval at the Finish"
  lane.id
  "Crack! Chalk breaks under Kit's boot on Wren Lane. ‘I got there first!’ he says. Mei points at the line. ‘That wasn't the finish I meant.’ Nora stands nearby with Soot's small green hay bowl in her hand, on her way home. A marker and two colored cards lie beside the children's game. Neither child wants to give up the turn."
  "Help Kit and Mei agree on a new way to settle their turn, then play it."
  {"draw-end" #("kit-wins-drawing" "Kit's drawing wins the new turn. The marker stands with the drawings.")
   "sort-end" #("mei-wins-sorting" "Mei's sorting wins the new turn. The marker stands beside the blue card.")}
  #(
   (Beat "hear-nora" "hear-nora" nora.id
    "Nora raises a hand before either child can speak over the other. ‘One at a time, please. I can wait a little.’ Her voice is low, but Kit stops rubbing chalk from his boot. Mei folds her arms and looks at the marker. Nora has Soot's bowl with her; she was taking it home after wiping it."
    "Nora made room for both children to speak."
    :pattern "hear ?thing call")

   (Beat "kit-turn" "tell-kit-turn" kit.id
    "Kit points to the white line. ‘My toe went over before Mei's. I thought first over the line won, so I said it was my turn.’ His voice gets quieter at the end. There is a short chalk mark beyond the line where his boot stopped. He wants his quick start to count, not to be brushed aside with laughs."
    "Kit described why he claimed the turn."
    :after #("hear-nora") :pattern "hear the turn from ?thing")

   (Beat "mei-turn" "hear-mei-turn" mei.id
    "‘I thought the whole foot had to cross,’ Mei says. ‘I went slower to get mine over. Then Kit stopped at his toe.’ She presses her lips together, then points out that nobody actually said which part of a foot counted. Kit opens his mouth, closes it, and looks at the line again. He hadn't said it either."
    "Mei explained the uncertain finish."
    :after #("kit-turn") :pattern "hear the finish from ?thing")

   (Beat "bowl-rest" "rest-bowl" nora.id
    "Nora spreads her dry cloth on the low game stand and sets Soot's bowl on it herself. The clay gives a soft tap. ‘I don't want chalk in his hay,’ she says, then smiles. ‘Well, in its hay. Soot can wait for me at home a little longer.’ The green oval bowl is now visible on the cloth, clear of the children's cards."
    "Nora moved Soot's bowl from her hand onto her cloth."
    :after #("mei-turn") :reveal #(#(bowl.id cloth))
    :pattern "set the bowl clear with ?thing")

   (Beat "oval" "trace-oval" kit.id
    "Kit studies the bowl without touching it. ‘It's longer this way,’ he says, moving a finger through the air. At your suggestion he draws an oval in chalk beside the old line. It closes, though one side is a little flat. Mei crouches to look. The bowl stays on Nora's cloth; the chalk doesn't go near it."
    "Kit drew a closed oval by the old line."
    :after #("bowl-rest") :reveal #(#(oval lane.id))
    :pattern "trace an oval with ?thing")

   (Beat "line-test" "try-finish" mei.id
    "Mei steps beside the line to show what she meant by a whole foot. Her sleeve catches the little marker, and it slides onto the chalk with a gritty scrape. ‘Oh! I meant to show you, not move that.’ Kit starts to object, then sees how close her sleeve came. The marker is on the line now, not at the starting patch."
    "Mei accidentally moved the marker onto the line."
    :after #("oval") :reveal #(#(marker line))
    :pattern "try the finish with ?thing")

   (Beat "offer-games" "offer-games" nora.id
    "Nora looks from the marker to the oval. ‘We can't find a rule nobody said. Can we make a new turn instead?’ Kit suggests drawing an oval: a point for closing it, another for making it longer than it is wide. Mei offers sorting the two colored cards, a point for each matching spot. Both agree that you may choose which turn they play."
    "The children offered two different new turns."
    :after #("line-test") :pattern "find a new turn with ?thing")

   (Beat "choose-draw" "choose-drawing" kit.id
    "You choose the drawing turn. Kit grins and holds his chalk ready; Mei asks him to leave room for her card too. A closed oval is worth one point, and an oval longer than it is wide is worth another. They will each draw once. The cards and marker have not moved just because the rule has changed."
    "The drawing rule was chosen."
    :after #("offer-games") :group "oval-game-choice"
    :pattern "choose drawing with ?thing")

   (Beat "draw-prepare" "prepare-drawing" kit.id
    "You lift the red card from the open case and lay it on the little drawing stand. Kit steadies one corner with a finger while you set it down. There is room beside it for the blue card later. Nora keeps her bowl on its separate cloth, away from the chalk. Kit turns the chalk to find a sound edge."
    "The red card moved from the case to the drawing stand."
    :after #("choose-draw") :reveal #(#(red stand))
    :pattern "set the drawing card with ?thing")

   (Beat "draw-kit" "draw-kit-oval" kit.id
    "Kit draws slowly. The chalk makes a dry hiss, then the two ends meet. He turns the red card so everyone can see: the oval is closed, and it is plainly longer across than from top to bottom. ‘Two?’ he asks. Mei counts the two parts of the rule on her fingers. ‘Two,’ she says."
    "Kit drew a closed, long oval and won two points."
    :after #("draw-prepare") :pattern "watch the oval from ?thing")

   (Beat "draw-mei" "draw-mei-oval" mei.id
    "Mei takes the blue card from the case and puts it beside Kit's. Her chalk line meets neatly, but the shape is almost round; it is no longer across than from top to bottom. She gets one point for closing it. ‘I was trying to be too neat,’ she says. Kit leans close, then gives her room to see both cards."
    "Mei moved the blue card to the stand and won one point."
    :after #("draw-kit") :reveal #(#(blue stand))
    :pattern "watch the drawing from ?thing")

   (Beat "draw-end" "finish-drawing" kit.id
    "Kit wins the new turn, two points to one. You move the marker from the old line to the drawing stand, beside the two cards. Kit looks pleased but doesn't sweep Mei's card away. ‘Next time I'll say where the finish is,’ he says. Mei taps her round shape. ‘And I'll make mine longer.’ Nora laughs softly."
    "Kit won drawing; the marker moved to the drawing stand."
    :after #("draw-mei") :reveal #(#(marker stand))
    :pattern "finish the drawing turn with ?thing")

   (Beat "choose-sort" "choose-sorting" mei.id
    "You choose the sorting turn. Mei smiles at the two colored spots, and Kit looks from one card to the other. Each child will place both cards and get one point for every card on the spot of the same color. Kit will go first. Choosing the rule hasn't moved either card or the marker."
    "The sorting rule was chosen."
    :after #("offer-games") :group "oval-game-choice"
    :pattern "choose sorting with ?thing")

   (Beat "sort-prepare" "prepare-sorting" mei.id
    "You lift both cards from the open case and lay them side by side on the starting patch. The red and blue spots are a short reach away. Mei turns the cards so their colors face up, then draws her hand back for Kit's turn. The marker remains on the old line, where her sleeve sent it."
    "The two cards moved from the case to the starting patch."
    :after #("choose-sort") :reveal #(#(red start) #(blue start))
    :pattern "set the sorting cards with ?thing")

   (Beat "sort-kit" "sort-kit-cards" kit.id
    "Kit moves the red card onto the red spot. Then, going quickly, he lays the blue card there too. ‘Done!’ He sees the blue against the red and blinks. Mei points to the other spot; Kit counts his score again. One card matches. ‘I was still racing,’ he says, and gives her space for her turn."
    "Kit put both cards on red and won one point."
    :after #("sort-prepare") :reveal #(#(red red-spot) #(blue red-spot))
    :pattern "watch the sorting from ?thing")

   (Beat "sort-mei" "sort-mei-cards" mei.id
    "Mei leaves the red card at the red spot and moves the blue card to the blue spot. She checks each color with a finger before lifting her hands. Two matches, two points. Kit looks at the cards and counts with her. ‘You didn't hurry,’ he says. ‘Not this time,’ Mei replies, with a quick smile."
    "Mei moved the blue card and won two points."
    :after #("sort-kit") :reveal #(#(blue blue-spot))
    :pattern "watch the matches from ?thing")

   (Beat "sort-end" "finish-sorting" mei.id
    "Mei wins the new turn, two points to one. You move the marker from the old line to the blue spot beside her matched card. Kit gives the marker a little tap without moving it. ‘I saw the colors. I just put the second one in the wrong place.’ Mei offers him the first turn in another game."
    "Mei won sorting; the marker moved to the blue spot."
    :after #("sort-mei") :reveal #(#(marker blue-spot))
    :pattern "finish the sorting turn with ?thing")

   (Beat "kit-foot" "ask-kit-foot" kit.id
    "Kit holds up his boot and points to its toe. ‘That bit went over. I stopped as soon as I thought I'd won.’ He says he didn't look at Mei's foot at the time; he was watching the line in front of him. He sets his boot down again, careful not to rub out the chalk."
    "Kit described what he saw on his own turn."
    :after #("kit-turn") :pattern "ask ?thing about his foot")

   (Beat "mei-line" "ask-mei-line" mei.id
    "Mei says she remembers lifting her foot for a longer step. ‘I heard Kit call out before I put it down. I didn't see exactly where his boot was.’ She doesn't say his toe stayed behind the line. What bothered her was finding out, after they started, that they had been thinking of different finishes."
    "Mei described what she heard on the turn they disagree about."
    :after #("mei-turn") :pattern "ask ?thing what she heard")

   (Beat "soot-food" "ask-soot-food" nora.id
    "‘Soot eats hay,’ Nora says. ‘The bowl is its, and I look after it.’ She tells you that the green clay is light enough for her to carry in one hand. She had wiped the bowl before bringing it along. ‘I would rather keep the chalk on the cards than find it in the hay later.’"
    "Nora explained why she keeps the bowl clear of chalk."
    :after #("bowl-rest") :pattern "ask ?thing about soot")

   (Beat "card-colors" "ask-card-colors" mei.id
    "Mei points out that one card is red and one is blue, and that the two spots have the same colors. ‘For drawing, the color is just a way to tell our cards apart,’ she says. ‘For sorting, matching the color is the point.’ Kit says he likes being able to see the result without counting footsteps."
    "Mei explained how the cards work in both games."
    :after #("offer-games") :pattern "ask ?thing about the colors")
  )
  :rooms [lane.id close.id home.id]
  :closed [home.id]
  :cast {nora.id lane.id kit.id lane.id mei.id lane.id}
  :props {bowl.id nora.id
          cloth lane.id line lane.id start lane.id marker start
          case lane.id red case blue case stand lane.id
          red-spot lane.id blue-spot lane.id oval None}
  :local
  {cloth (Entity "feature" "Nora's dry cloth" #("dry cloth" "cloth")
           "A dry cloth on a low stand, separate from the children's cards.")
   line (Entity "feature" "the chalk line" #("line")
          "A white chalk line with a short boot mark beyond it.")
   start (Entity "feature" "the starting patch" #("starting patch" "patch")
           "A clear patch beside the chalk line.")
   marker (Entity "feature" "the turn marker" #("marker")
            "A small, smooth marker for the children's turn.")
   case (Entity "feature" "the open card case" #("card case" "case")
          "An open case for the two colored cards.")
   red (Entity "feature" "the red card" #("red card")
         "A red card with room for a chalk drawing.")
   blue (Entity "feature" "the blue card" #("blue card")
          "A blue card with room for a chalk drawing.")
   stand (Entity "feature" "the drawing stand" #("drawing stand")
           "A low stand with room for two cards and a marker.")
   red-spot (Entity "feature" "the red spot" #("red spot")
              "A red spot beside the starting patch.")
   blue-spot (Entity "feature" "the blue spot" #("blue spot")
               "A blue spot beside the starting patch.")
   oval (Entity "feature" "the chalk oval" #("chalk oval" "oval")
          "A chalk oval beside the old line, closed with one slightly flat side.")}
  :fixtures [bowl.id cloth line start marker case red blue stand red-spot blue-spot oval]
  :open-holders {cloth "on" line "on" start "on" case "in"
                 stand "on" red-spot "on" blue-spot "on"}
  :aliases {nora.id #("nora") kit.id #("kit") mei.id #("mei")
            bowl.id #("hay bowl" "bowl")}
  :answers {"where is soots bowl" bowl-place
            "where is the marker" marker-place
            "what happened at the old finish" old-turn
            "what happened to the marker" line-test
            "what is the new rule" game-rule
            "who has scored" game-score
            "where are the cards" cards-place}
  :village v))

(setv common
 #("hear nora call"
   "hear the turn from kit"
   "hear the finish from mei"
   "set the bowl clear with nora"
   "trace an oval with kit"
   "try the finish with mei"
   "find a new turn with nora"))

(setv walkthroughs
 {"draw-end"
  (+ common #("choose drawing with kit"
              "set the drawing card with kit"
              "watch the oval from kit"
              "watch the drawing from mei"
              "finish the drawing turn with kit"))
  "sort-end"
  (+ common #("choose sorting with mei"
              "set the sorting cards with mei"
              "watch the sorting from kit"
              "watch the matches from mei"
              "finish the sorting turn with mei"))})

(setv optional-walkthroughs
 {"draw-end"
  (+ common #("ask kit about his foot"
              "ask mei what she heard"
              "ask nora about soot"
              "ask mei about the colors"
              "go to alder close"
              "go to wren lane"
              "choose drawing with kit"
              "set the drawing card with kit"
              "watch the oval from kit"
              "watch the drawing from mei"
              "finish the drawing turn with kit"))
  "sort-end"
  (+ common #("ask nora about soot"
              "ask mei about the colors"
              "choose sorting with mei"
              "set the sorting cards with mei"
              "watch the sorting from kit"
              "ask kit about his foot"
              "ask mei what she heard"
              "watch the matches from mei"
              "finish the sorting turn with mei"))})
