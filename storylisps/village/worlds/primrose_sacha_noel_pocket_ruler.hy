"A turn on Primrose Road that the players disagree about changes with the line the players choose."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "sacha-noel-pocket-ruler")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      suri (v.fact "suri-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road"))

(assert (and (= (ruler.one "owner") sacha.id)
             (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "mark") "none")))
(assert (and (ruler.allowed? "lend" sacha.id)
             (ruler.allowed? "shift" sacha.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get suri.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in arno.id (sacha.targets "child"))
             (in suri.id (sacha.targets "child"))))

(setv entry-room road.id
      anchor-facts #("sacha-noel-pocket-ruler" "sacha-noel" "arno-noel"
                     "suri-noel" "primrose-21-primrose-road" "primrose-road")
      start-line "noel-lines-start"
      target-line "noel-lines-target"
      far-line "noel-lines-far"
      blue-disc "noel-lines-blue-disc"
      red-disc "noel-lines-red-disc"
      tray "noel-lines-tray"
      ribbon "noel-lines-ribbon"
      suri-place "noel-lines-suri-place"
      arno-place "noel-lines-arno-place")

(defn ruler-place [w]
  (at-item w ruler.id))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn disc-places [w]
  (+ (at-item w red-disc) " " (at-item w blue-disc)))

(defn old-result [w]
  (cond
    (in "measure-turn" w.story)
      "Sacha first called Suri the winner by sight. The ruler showed that Arno's blue disc was farther from the start, so Arno won under the old rule."
    (in "hear-dispute" w.story)
      "Sacha called Suri the winner by sight. Arno questions that call; the distances have not yet been compared with the ruler."
    True
      "Sacha has just called Suri the winner by sight. Arno says his blue disc went farther."))

(defn rule-state [w]
  (cond
    (in "choose-target" w.story)
      "The players chose the target line: the disc nearest that line wins this turn."
    (in "choose-far" w.story)
      "The players chose the far line: the disc nearest that line wins this turn."
    (in "offer-lines" w.story)
      "The players have offered two new rules, but no line has been chosen."
    True
      "The old rule gives the turn to the disc farther from the start. The players have not chosen a new rule."))

(defn prediction-state [w]
  (cond
    (in "award-suri" w.story)
      "You predicted Suri would win under the new rule. With the target line chosen, she did."
    (in "award-arno" w.story)
      "You predicted Suri would win under the new rule. With the far line chosen, Arno won instead."
    (in "predict-suri" w.story)
      "You predicted Suri would win under the new rule. The players have not yet given out the ribbon."
    True
      "You have not made a prediction about the new rule."))

(defn line-test [w]
  (cond
    (in "lay-target" w.story)
      "The ruler was laid along the target line. Suri's red disc touches that line; Arno's blue disc is one ruler length beyond it."
    (in "lay-far" w.story)
      "The ruler was laid along the far line. Arno's blue disc touches that line; Suri's red disc is one ruler length short of it."
    (in "measure-turn" w.story)
      "The red disc is one ruler length from the start, at the target line. The blue disc is two ruler lengths from the start, at the far line."
    True
      "The players have not yet compared the discs with Sacha's ruler."))

(setv story-type
  (connected-story
    "Suri's Red Disc and the Two Lines"
    road.id
    "‘Suri wins!’ Sacha says. ‘No, I do!’ Arno says at once. On the paving of Primrose Road, a red disc and a blue disc rest by two pale lines. Suri reaches for a yellow ribbon, then stops. Sacha has a cream wooden ruler in their hand. They look from one disc to the other, no longer quite so sure of their call."
    "Find out what happened to the turn, predict a winner, and help the players try a new rule."
    {"suri-end" #("target-line-winner"
                   "Suri's ribbon rests at her place. The red disc is still at the target line.")
     "arno-end" #("far-line-winner"
                   "Arno's ribbon rests at his place. the blue disc is still at the far line.")}
    #(
      (Beat "hear-dispute" "hear-dispute" arno.id
        "Arno points from the start line to his blue disc. ‘We said the one that goes farther wins. Mine went past Suri's.’ Suri points at her red disc. ‘Mine!’ Sacha admits they called the turn from where they stood, looking across both discs. They don't want to move either one until everyone has seen what happened."
        "Arno disputed Sacha's call under the old rule."
        :pattern "hear the dispute with ?thing")

      (Beat "borrow-ruler" "borrow-ruler" sacha.id
        "You ask Sacha if you may use their ruler. ‘Yes, for this turn,’ they say, and place the little wooden ruler in your hand. Its cream face is plain, with no numbers or marks. Arno suggests using its whole length, end to end, rather than pretending it has numbered marks. Suri holds up one finger and says, ‘One!’"
        "Sacha lent their ruler to the visitor."
        :after #("hear-dispute")
        :reveal #(#(ruler.id "pack"))
        :pattern "borrow the ruler from ?thing")

      (Beat "measure-turn" "measure-turn" sacha.id
        "You lay the ruler end to end from the start, then lift it back into your hand. Red is one ruler length away, at the target line. Blue is two lengths away, at the far line. ‘I was wrong,’ Sacha says softly. ‘Arno is farther.’ He smiles; Suri's hand closes around the edge of her coat."
        "The ruler showed that Arno won under the old rule."
        :after #("borrow-ruler") :carry #(ruler.id)
        :pattern "measure the turn with ?thing")

      (Beat "hear-suri" "hear-suri" suri.id
        "Suri taps the paving beside the red disc. ‘On the line!’ she says. She doesn't want another throw: she wants the red disc to matter where it stopped. Arno looks at the two pale lines and says, ‘We could play for a line instead of the longest throw.’ Sacha asks him to leave both discs where they are while they talk."
        "Suri wanted the place where her disc stopped to matter."
        :after #("measure-turn")
        :pattern "hear the line idea from ?thing")

      (Beat "predict-suri" "predict-suri" arno.id
        "Arno holds the yellow ribbon up by one end, then sets it back on the tray. ‘Guess who will win if we change the rule,’ he says. You predict Suri. ‘Even if we pick the other line?’ he asks, with a quick smile. You keep your guess. Suri smiles too, although nobody has chosen a line yet."
        "The visitor predicted Suri would win under the new rule."
        :after #("hear-suri")
        :pattern "predict suri to ?thing")

      (Beat "offer-lines" "offer-lines" sacha.id
        "Sacha points to the target line and then the far line. ‘For this turn, we can say the disc nearest the line we choose wins.’ Arno likes the far line; Suri pats the target line. Both agree to let you choose between them for this turn. The discs and ribbon stay where they are while you decide."
        "The players offered two lines for a new nearest-line rule."
        :after #("predict-suri")
        :pattern "consider the two lines with ?thing")

      (Beat "choose-target" "choose-target" suri.id
        "You choose the target line. Suri's hand opens, and she points at the pale strip beside her red disc. ‘That one!’ Arno nods, though he looks at his blue disc first. Sacha asks you to use the ruler to show which disc is nearest. Choosing the line has not moved a disc or the ribbon."
        "The visitor chose the target line for the new rule."
        :after #("offer-lines") :group "line-choice"
        :pattern "choose the target line with ?thing")

      (Beat "lay-target" "lay-target" sacha.id
        "You place Sacha's ruler along the target line. Its rounded edge lies beside Suri's red disc, which touches the line. Arno's blue disc is at the far line, one ruler length beyond. ‘No gap for red,’ Arno says, bending down to see. Suri puts a finger beside the ruler, not on the disc, and looks up at him."
        "The ruler was placed at the target line; red touches it."
        :after #("choose-target") :carry #(ruler.id)
        :reveal #(#(ruler.id target-line))
        :pattern "place the ruler at the target with ?thing")

      (Beat "award-suri" "award-suri" suri.id
        "You slide the yellow ribbon from the tray onto Suri's place beside the game. ‘Red wins!’ she says, and gives Arno a bright smile. He looks once more along the target line. ‘Under that rule, yes. Mine went farther, but yours is nearer.’ Sacha lets Suri point out the touching edge for herself."
        "The ribbon moved to Suri's place under the target-line rule."
        :after #("lay-target")
        :reveal #(#(ribbon suri-place))
        :pattern "slide the ribbon to ?thing")

      (Beat "return-target" "return-target" ruler.id
        "You return the ruler to Sacha. They close their hand around the small wooden rule and thank you for bringing it back. Suri is still looking at the red disc, while Arno traces the space between the lines with one finger. He stops short of the blue disc; both discs remain where their throws left them."
        "Sacha has their ruler back after the target-line test."
        :after #("award-suri")
        :reveal #(#(ruler.id sacha.id))
        :pattern "return ?thing to sacha")

      (Beat "suri-end" "suri-end" suri.id
        "Suri points at the ribbon at her place, then at the red disc. ‘Mine on the line!’ Arno laughs. ‘Next time I want to choose the line before we throw.’ Sacha agrees that they can settle that before another game. For this turn, Suri keeps the ribbon at her place, and your prediction was right."
        "Suri won the turn under the target-line rule."
        :after #("return-target")
        :pattern "finish the target game with ?thing")

      (Beat "choose-far" "choose-far" arno.id
        "You choose the far line. Arno gives a little nod, and Suri looks from the far line to the target line before Sacha points it out again. ‘That one this time,’ they say. Arno asks you to show the distance with the ruler. The choice itself has not moved either disc or the ribbon."
        "The visitor chose the far line for the new rule."
        :after #("offer-lines") :group "line-choice"
        :pattern "choose the far line with ?thing")

      (Beat "lay-far" "lay-far" sacha.id
        "You place Sacha's ruler along the far line. Its rounded edge lies beside Arno's blue disc, which touches the line. Suri's red disc is at the target line, one ruler length short. Arno crouches and points at the blue edge. ‘No gap there.’ Suri puts a finger beside the ruler and follows the line with her eyes."
        "The ruler was placed at the far line; blue touches it."
        :after #("choose-far") :carry #(ruler.id)
        :reveal #(#(ruler.id far-line))
        :pattern "place the ruler at the far line with ?thing")

      (Beat "award-arno" "award-arno" arno.id
        "You slide the yellow ribbon from the tray onto Arno's place beside the game. ‘Blue wins this line,’ he says. Your prediction was Suri, but the chosen line is the one his disc touches. Suri reaches toward the ribbon; Arno leaves it on his place and points out the blue edge beside the far line."
        "The ribbon moved to Arno's place under the far-line rule."
        :after #("lay-far")
        :reveal #(#(ribbon arno-place))
        :pattern "slide the ribbon across to ?thing")

      (Beat "return-far" "return-far" ruler.id
        "You return the ruler to Sacha. They close their hand around the small wooden rule and thank you for bringing it back. Arno is still looking at the blue disc, while Suri traces the space between the lines with one finger. She stops short of the red disc; both discs remain where their throws left them."
        "Sacha has their ruler back after the far-line test."
        :after #("award-arno")
        :reveal #(#(ruler.id sacha.id))
        :pattern "give ?thing back to sacha")

      (Beat "arno-end" "arno-end" arno.id
        "Arno points at the ribbon at his place, then at the blue disc. ‘Mine touches this line.’ Suri pats the target line and says, ‘That one next!’ Sacha smiles. They can choose a line before another game. For this turn, Arno keeps the ribbon at his place, and your prediction of a win for Suri did not come true."
        "Arno won the turn under the far-line rule."
        :after #("return-far")
        :pattern "finish the far game with ?thing")

      (Beat "ask-first-call" "ask-first-call" arno.id
        "‘Sacha said Suri won before we used the ruler,’ Arno tells you. ‘I thought my blue disc was farther, but I didn't want to move it to show them.’ He holds his hands behind his back for a moment. ‘If we'd picked the discs up first, we couldn't have checked where they stopped.’"
        "Arno explained why he wanted the first call checked."
        :after #("hear-dispute")
        :pattern "ask ?thing about the first call")

      (Beat "ask-wood" "ask-wood" sacha.id
        "Sacha tells you the ruler is wood, light enough for a pocket, and plain on both faces. ‘I use the whole length when there aren't marks to read,’ they say. They turn an open hand as though placing one end carefully against another. ‘I can't tell you a number from a scale that isn't there.’"
        "Sacha described their plain wooden ruler."
        :after #("hear-dispute")
        :pattern "ask ?thing about the wooden rule")

      (Beat "ask-ribbon" "ask-ribbon" suri.id
        "‘Yellow!’ Suri says when you ask about the ribbon. She opens her hands wide to show how long she thinks it is, then brings them a little closer. Arno says they use it at the place of the winner, not for measuring the throws. Suri agrees with a nod and points to the pale lines again."
        "Suri showed how much she likes the yellow ribbon."
        :after #("hear-dispute")
        :pattern "ask ?thing about the yellow ribbon")

      (Beat "ask-spacing" "ask-spacing" sacha.id
        "Sacha points out the start, target and far lines in order. The target is one whole ruler length from the start, and the far line is another whole length beyond it. ‘We used the same length twice,’ they say. Arno adds, ‘Not a different ruler each time.’ Suri counts the spaces with her fingers: ‘One, two.’"
        "Sacha described the measured spaces between the lines."
        :after #("measure-turn")
        :pattern "ask ?thing about the line spacing")

      (Beat "ask-next-game" "ask-next-game" arno.id
        "Arno says he likes a game where a long throw can win, but he can see why a line might be fun too. ‘I'd like to know which line before I throw next time,’ he says. Suri holds out her hands as if ready to try again. Sacha says another game can wait until this turn is settled."
        "Arno described what he wants from another game."
        :after #("measure-turn")
        :pattern "ask ?thing about another game")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id suri.id road.id}
    :props {ruler.id sacha.id
            start-line road.id target-line road.id far-line road.id
            blue-disc far-line red-disc target-line
            tray road.id ribbon tray
            suri-place road.id arno-place road.id}
    :local {
      start-line (Entity "feature" "the start line" #("start line")
        "A pale line across a small patch of paving.")
      target-line (Entity "feature" "the target line" #("target line")
        "A pale line one ruler length from the start.")
      far-line (Entity "feature" "the far line" #("far line")
        "A pale line another ruler length beyond the target line.")
      blue-disc (Entity "feature" "the blue disc" #("blue disc")
        "Arno's blue disc has a flat edge.")
      red-disc (Entity "feature" "the red disc" #("red disc")
        "Suri's red disc has a flat edge.")
      tray (Entity "feature" "the game tray" #("tray")
        "A small tray beside the lines.")
      ribbon (Entity "feature" "the yellow ribbon" #("ribbon" "yellow ribbon")
        "A yellow ribbon for the place of the winner.")
      suri-place (Entity "feature" "Suri's place" #("suri place")
        "A clear place beside the game for Suri's ribbon.")
      arno-place (Entity "feature" "Arno's place" #("arno place")
        "A clear place beside the game for Arno's ribbon.")}
    :details {ruler.id "Sacha's light cream wooden ruler has a plain face and rounded edge."}
    :aliases {sacha.id #("sacha") arno.id #("arno") suri.id #("suri")
              ruler.id #("ruler" "wooden ruler")}
    :fixtures [start-line target-line far-line blue-disc red-disc
               tray ribbon suri-place arno-place]
    :open-holders {start-line "on" target-line "on" far-line "on"
                   tray "on" suri-place "on" arno-place "on"}
    :answers {"where is the ruler" ruler-place
              "where is the ribbon" ribbon-place
              "where are the discs" disc-places
              "who won under the old rule" old-result
              "what is the rule" rule-state
              "what did i predict" prediction-state
              "what did the ruler show" line-test}
    :village v))

(setv common
  #("hear the dispute with arno"
    "where is the ruler"
    "borrow the ruler from sacha"
    "where is the ruler"
    "measure the turn with sacha"
    "who won under the old rule"
    "hear the line idea from suri"
    "predict suri to arno"
    "what did i predict"
    "consider the two lines with sacha"
    "what is the rule"))

(setv walkthroughs
  {"suri-end"
    (+ common #("choose the target line with suri"
                "what is the rule"
                "where is the ruler"
                "place the ruler at the target with sacha"
                "where is the ruler"
                "where is the ribbon"
                "slide the ribbon to suri"
                "where is the ribbon"
                "what did i predict"
                "return ruler to sacha"
                "where is the ruler"
                "finish the target game with suri"))
   "arno-end"
    (+ common #("choose the far line with arno"
                "what is the rule"
                "where is the ruler"
                "place the ruler at the far line with sacha"
                "where is the ruler"
                "where is the ribbon"
                "slide the ribbon across to arno"
                "where is the ribbon"
                "what did i predict"
                "give ruler back to sacha"
                "where is the ruler"
                "finish the far game with arno"))})

(setv optional-common
  #("hear the dispute with arno"
    "ask arno about the first call"
    "ask sacha about the wooden rule"
    "ask suri about the yellow ribbon"
    "where is the ruler"
    "borrow the ruler from sacha"
    "where is the ruler"
    "measure the turn with sacha"
    "ask sacha about the line spacing"
    "ask arno about another game"
    "where are the discs"
    "hear the line idea from suri"
    "predict suri to arno"
    "consider the two lines with sacha"))

(setv optional-walkthroughs
  {"suri-end"
    (+ optional-common #("choose the target line with suri"
                         "where is the ruler"
                         "place the ruler at the target with sacha"
                         "where is the ruler"
                         "what did the ruler show"
                         "where is the ribbon"
                         "slide the ribbon to suri"
                         "where is the ribbon"
                         "return ruler to sacha"
                         "what did i predict"
                         "finish the target game with suri"))
   "arno-end"
    (+ optional-common #("choose the far line with arno"
                         "where is the ruler"
                         "place the ruler at the far line with sacha"
                         "where is the ruler"
                         "what did the ruler show"
                         "where is the ribbon"
                         "slide the ribbon across to arno"
                         "where is the ribbon"
                         "give ruler back to sacha"
                         "what did i predict"
                         "finish the far game with arno"))})
