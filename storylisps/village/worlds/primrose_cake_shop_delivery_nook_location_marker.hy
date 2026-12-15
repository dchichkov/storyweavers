"Two Lines for Arno"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "primrose-cake-shop-delivery-nook-location-marker")
      shop (v.fact "primrose-cake-shop")
      nook (v.fact "primrose-cake-shop-delivery-nook")
      road (v.fact "primrose-road")
      sacha (v.fact "sacha-noel")
      tari (v.fact "tari-day")
      arno (v.fact "arno-noel"))

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") nook.id)))
(assert (and (marker.allowed? "shift" sacha.id)
             (marker.allowed? "lend" sacha.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get tari.fields "pronouns") "he")
             (= (get arno.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (nook.one "building") shop.id)
             (= (shop.one "street") road.id)
             (in tari.id (shop.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("primrose-cake-shop-delivery-nook-location-marker"
                     "primrose-cake-shop" "primrose-cake-shop-delivery-nook"
                     "primrose-road" "sacha-noel" "tari-day" "arno-noel")
      high-shelf "two-lines-high-shelf"
      arno-lane "two-lines-arno-lane"
      tari-lane "two-lines-tari-lane"
      stand "two-lines-stand"
      middle "two-lines-middle"
      winning-lane "two-lines-winning-lane"
      double-card "two-lines-double-card"
      first-card "two-lines-first-card"
      second-card "two-lines-second-card")

(defn marker-place [w]
  (if (= (.get w.positions marker.id) high-shelf)
    "The Delivery Nook location marker is on its high shelf inside the shop."
    (at-item w marker.id)))

(defn double-place [w] (at-item w double-card))

(defn singles-place [w]
  (+ (at-item w first-card) " " (at-item w second-card)))

(defn rule-state [w]
  (cond
    (in "choose-lines" w.story)
      "Both players agreed to count the lines. Two lines each make a tie."
    (in "choose-turns" w.story)
      "Both players agreed to count the cards as turns. Arno has one turn and Tari has two."
    (in "offer-rules" w.story)
      "The players have offered two rules, but haven't chosen one."
    True "The players haven't yet offered a rule for the final round."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Sacha promised Arno not to place the marker for the result until both players agreed on the rule. Sacha can shift it; the promise concerns when they place it."
    "You haven't heard what Sacha promised Arno."))

(defn count-state [w]
  (cond
    (in "recount" w.story)
      "Sacha counted two lines on each side as two turns each. Arno made his two lines in one turn; Tari made his in two."
    (in "slide-card" w.story)
      "Arno's card has been moved to the stand, where its two lines can be counted together."
    (in "challenge" w.story)
      "Tari has been asked to explain the two each score, but the cards haven't been compared yet."
    True "Sacha has called the score two turns each. The players haven't tested that count."))

(setv story-type
  (connected-story
    "Two Lines for Arno"
    road.id
    "‘Two turns each!’ Sacha says. Arno looks hard at his one card, then at Tari's two. A breeze lifts the corner of the paper on the little street table. Tari catches it with a floury finger. The last round of their game is ready, but the count may not mean what Sacha thinks it means."
    "Find out what was counted, agree on a rule for the final round, and see where Sacha places the marker."
    {"line-end" #("lines-tied" "The marker rests between the players' cards.")
     "turn-end" #("turns-counted" "The marker rests beside Tari's two cards.")}
    #((Beat
        "challenge" "challenge-score" tari.id
        "‘Two each?’ you ask. Tari looks from one side of the table to the other. ‘I made one line, then another on my next turn. Arno has two lines too, doesn't he?’ Arno presses his lips together. ‘Yes, but I didn't have two turns.’ Sacha lifts their hand from the table. ‘Show us. I may have counted the wrong thing.’"
        "Tari explained why two lines looked like two turns."
        :pattern "challenge the score with ?thing")

      (Beat
        "slide-card" "slide-card" double-card
        "You slide the double line card from Arno's lane onto the small stand. Both dark strokes travel together on the same piece of paper. Arno taps the space between them. ‘I drew those without stopping. One turn.’ Tari holds up two fingers, then looks down at his two separate cards. ‘Oh. Mine really were two turns.’"
        "The double line card is on the stand."
        :after #("challenge")
        :reveal #(#(double-card stand))
        :pattern "slide ?thing to the stand")

      (Beat
        "recount" "recount-turns" arno.id
        "Arno points first to his card on the stand and then to Tari's two cards. ‘One turn for me. Two for Tari.’ Sacha's quick smile disappears and they frown a little. ‘I saw two marks and called them two turns. Sorry, Arno.’ Tari lets out a breath. ‘I thought you were right. The number looked right from my side.’"
        "The players found that lines and turns were different counts."
        :after #("slide-card")
        :pattern "recount the turns with ?thing")

      (Beat
        "remember-promise" "remember-promise" sacha.id
        "Arno says, ‘You promised we'd both agree before you put the marker down for the result.’ Sacha nods. ‘I did. I can fetch it, but I won't place it until you and Tari accept a rule.’ Tari rubs flour from his thumb. ‘And Sacha is the one who can shift the shop's marker. I won't fetch it myself.’"
        "Sacha remembered the promise to wait for both players' agreement."
        :after #("recount")
        :pattern "recall the promise with ?thing")

      (Beat
        "offer-rules" "offer-rules" tari.id
        "Tari points to a line without touching the paper. ‘We could count the strokes we can see. That would be two each.’ Arno points to the cards. ‘Or count the turns we made. That would be one and two.’ Tari nods. ‘I can play either way, if we say which first.’ Arno agrees to offer you the choice between those two rules."
        "Both players offered lines or turns as the rule."
        :after #("remember-promise")
        :pattern "compare the rules with ?thing")

      (Beat
        "fetch-marker" "fetch-marker" sacha.id
        "Sacha goes into the shop and returns with a small oval tag in their hand. Its brown wood has gray trim, and neither face has a mark. ‘From the high shelf in the Delivery Nook,’ they say. Arno reaches toward it, then stops. Sacha keeps hold of the tag. ‘First tell us which count you want the last round to use.’"
        "Sacha fetched and holds the marker."
        :after #("offer-rules")
        :reveal #(#(marker.id sacha.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat
        "choose-lines" "choose-lines" tari.id
        "‘Count the lines,’ you say. Tari looks at Arno before answering. ‘That makes two each. I'm willing.’ Arno nods. ‘Me too. I want my two lines to count, even if I made them together.’ Sacha keeps the tag in their hand while the players make room for the final count. The cards have not moved yet."
        "Both players chose to count lines."
        :after #("fetch-marker")
        :group "count-choice"
        :pattern "agree to count lines with ?thing")

      (Beat
        "move-double-middle" "move-double-middle" double-card
        "You carry the double line card a short way from the stand and slide it onto the middle of the table. Arno follows the two strokes with a finger held just above the paper. ‘One, two.’ He grins at Tari. The stand is empty now. Tari's two single line cards are still together in his lane."
        "The double line card is in the middle."
        :after #("choose-lines")
        :reveal #(#(double-card middle))
        :pattern "slide ?thing to the middle")

      (Beat
        "move-singles-middle" "move-singles-middle" tari.id
        "Tari picks up his two cards, one in each hand, and sets them beside Arno's card in the middle. ‘One and one. Two.’ He tries to line up all three pieces, but one corner keeps lifting. Arno holds that corner flat until Tari has seen both marks. Then he lets go. The three cards stay together on the table."
        "Tari moved both single line cards to the middle."
        :after #("move-double-middle")
        :reveal #(#(first-card middle) #(second-card middle))
        :pattern "gather the single cards with ?thing")

      (Beat
        "place-middle" "place-middle" sacha.id
        "Sacha waits while Arno and Tari each count the strokes once more. Arno says, ‘Two.’ Tari says, ‘Two.’ Sacha sets the wooden marker in the middle beside the three cards, not on either player's side. ‘A tie by lines,’ they say. The gray edge of the tag lies against a corner of Arno's card, keeping it from lifting in the breeze."
        "Sacha placed the marker in the middle for the tie."
        :after #("move-singles-middle")
        :reveal #(#(marker.id middle))
        :pattern "place the marker in the middle with ?thing")

      (Beat
        "line-end" "finish-lines" arno.id
        "Arno rests his hands on the edge of the table. ‘I like that one,’ he says. ‘Both my lines got a turn to be counted.’ Tari laughs. ‘Next time I'll ask whether a turn and a line are the same thing before I count either.’ Arno looks at the tag between their cards and salutes it carefully."
        "The line count ended in a tie."
        :after #("place-middle")
        :pattern "finish the line round with ?thing")

      (Beat
        "choose-turns" "choose-turns" arno.id
        "‘Count the turns,’ you say. Arno studies his card on the stand. ‘Then I have one, even though there are two lines. All right.’ Tari nods too. ‘And I have two. I'm happy with that rule.’ Sacha keeps the marker in their hand. The choice has settled what to count, but nobody has moved a card for the final round yet."
        "Both players chose to count turns."
        :after #("fetch-marker")
        :group "count-choice"
        :pattern "agree to count turns with ?thing")

      (Beat
        "return-double" "return-double" double-card
        "You slide the double line card back from the stand to Arno's lane. Arno taps the paper once, not once for each stroke. ‘One card for my one turn.’ He watches the two lines travel together and leaves a space beside the card. Tari's cards remain in his lane until he can show his own two turns."
        "The double line card returned to Arno's lane."
        :after #("choose-turns")
        :reveal #(#(double-card arno-lane))
        :pattern "return ?thing to the lane")

      (Beat
        "move-winning-cards" "move-winning-cards" tari.id
        "Tari lifts his first card and lays it on the clear lane for the winner. He places the second next to it, leaving a finger's width between them. ‘One turn, then another.’ Arno counts the two cards aloud and glances at his own single card. ‘You have more turns.’ Tari moves his floury hand away so both cards can be seen."
        "Tari moved his two turn cards to the lane for the winner."
        :after #("return-double")
        :reveal #(#(first-card winning-lane) #(second-card winning-lane))
        :pattern "show the two turns with ?thing")

      (Beat
        "award-marker" "award-marker" sacha.id
        "Sacha looks to Arno and Tari. Both nod at the two cards in the lane for the winner. Sacha places the wooden marker beside them. Arno's double line card stays in his own lane. ‘Two turns to one,’ Sacha says. Tari reaches for the tag, then stops at Sacha's raised finger. He leaves it where they put it."
        "Sacha placed the marker beside Tari's two turn cards."
        :after #("move-winning-cards")
        :reveal #(#(marker.id winning-lane))
        :pattern "award the marker to tari with ?thing")

      (Beat
        "turn-end" "finish-turns" tari.id
        "Tari bends over the two cards in a bow, nearly touching his nose to the table. ‘A fine pair of turns,’ he says. Arno laughs. ‘I'll take two turns next time. Unless we count lines again.’ Sacha smiles at both of them. The marker stays by Tari's cards, and Arno's two strokes remain together on the card in his lane."
        "Tari won the count of turns."
        :after #("award-marker")
        :pattern "finish the turn round with ?thing")

      (Beat
        "ask-marks" "ask-marks" arno.id
        "‘I drew the two lines in one go,’ Arno tells you. ‘I wanted them close enough to look like a little road.’ He holds two fingers apart to show the space he meant. ‘Tari made his first line, then I had my turn, and then he made his other one.’ He smiles. ‘I remember waiting for his second line.’"
        "Arno described how the marks were made."
        :after #("recount")
        :pattern "ask ?thing about the strokes")

      (Beat
        "ask-turns" "ask-turns" tari.id
        "Tari rubs his thumb against his finger and finds a little more flour. ‘I thought a line must mean a turn because that's how I made mine. I didn't watch Arno's hand all the way through his turn.’ He glances at Arno. ‘I saw the two marks afterward. That's not the same as seeing when he made them.’"
        "Tari explained what he saw and what he missed."
        :after #("recount")
        :pattern "ask ?thing about watching")

      (Beat
        "ask-promise" "ask-promise" sacha.id
        "‘Arno asked me earlier not to put the tag down for a result until both players agreed what it meant,’ Sacha says. ‘I said yes.’ They smile at him. ‘Fetching it is different from placing it for the result. I wanted you all to have time to settle the rule, instead of treating my hand on the table as the answer.’"
        "Sacha explained the promise Arno remembered."
        :after #("remember-promise")
        :pattern "ask ?thing about the promise")

      (Beat
        "ask-choice" "ask-choice" tari.id
        "‘I offered both counts because they answer different questions,’ Tari says. ‘How many lines can we see? Or how many turns did we take?’ He holds up one finger, then two. ‘I don't mind which question we use, as long as Arno knows it too. My two cards make it easy to count my turns either way.’"
        "Tari explained why he offered two counts."
        :after #("offer-rules")
        :pattern "ask ?thing about the two counts")

      (Beat
        "ask-paper" "ask-paper" arno.id
        "Arno holds his hands apart as wide as his card. ‘It's one piece, even with two lines on it. I didn't tear it or fold it between turns.’ He puts his hands down and gives you a sideways smile. ‘You can count the lines if you like. Just don't say that looking at two lines proves I had two turns.’"
        "Arno explained why one card carries two lines."
        :after #("recount")
        :pattern "ask ?thing about the paper"))
    :rooms [road.id nook.id]
    :cast {sacha.id road.id tari.id road.id arno.id road.id}
    :props {marker.id high-shelf
            high-shelf nook.id
            arno-lane road.id
            tari-lane road.id
            stand road.id
            middle road.id
            winning-lane road.id
            double-card arno-lane
            first-card tari-lane
            second-card tari-lane}
    :local {high-shelf
              (Entity "feature" "the high shelf" #("high shelf")
                "A high shelf in the Delivery Nook.")
            arno-lane
              (Entity "feature" "Arno lane" #("arno lane")
                "One end of the small table, set aside for Arno's card.")
            tari-lane
              (Entity "feature" "Tari lane" #("tari lane")
                "One end of the small table, set aside for Tari's cards.")
            stand
              (Entity "feature" "the small stand" #("stand" "small stand")
                "A low stand on the table, with room for a card.")
            middle
              (Entity "feature" "the middle of the table" #("middle" "table middle")
                "The clear middle of the small table.")
            winning-lane
              (Entity "feature" "the winning lane" #("winning lane")
                "A clear space at Tari's end of the table.")
            double-card
              (Entity "feature" "double line card" #("double card" "double line card")
                "One piece of paper with two dark lines on it.")
            first-card
              (Entity "feature" "first single line card" #("first card")
                "A piece of paper with one dark line on it.")
            second-card
              (Entity "feature" "second single line card" #("second card")
                "A piece of paper with one dark line on it.")}
    :details {road.id "The paved Primrose Road passes the cake shop. A small game table stands beside the public path."
              nook.id "The Delivery Nook is inside the shop. Its high shelf is above the public counter."
              marker.id "A small oval tag of brown wood with gray trim. Both faces are plain."
              sacha.id "Sacha Noel speaks softly and watches the players."
              tari.id "Tari Day has flour on his fingers and a quick smile."
              arno.id "Arno Noel watches the cards closely."}
    :aliases {sacha.id #("sacha")
              tari.id #("tari")
              arno.id #("arno")
              marker.id #("marker" "delivery nook marker")}
    :fixtures [marker.id high-shelf arno-lane tari-lane stand middle winning-lane
               double-card first-card second-card]
    :open-holders {arno-lane "on" tari-lane "on" stand "on"
                   middle "on" winning-lane "on"}
    :answers {"where is the marker" marker-place
              "where is the double line card" double-place
              "where are the single line cards" singles-place
              "what is the rule" rule-state
              "what did sacha promise" promise-state
              "what happened to the count" count-state}
    :village v))

(setv common
  #("challenge the score with tari"
    "where is the double line card"
    "slide double line card to the stand"
    "where is the double line card"
    "recount the turns with arno"
    "recall the promise with sacha"
    "compare the rules with tari"
    "where is the marker"
    "ask sacha to fetch the marker"
    "where is the marker"))

(setv walkthroughs
  {"line-end"
    (+ common
      #("agree to count lines with tari"
        "where is the double line card"
        "slide double line card to the middle"
        "where is the double line card"
        "where are the single line cards"
        "gather the single cards with tari"
        "where are the single line cards"
        "where is the marker"
        "place the marker in the middle with sacha"
        "where is the marker"
        "finish the line round with arno"))
   "turn-end"
    (+ common
      #("agree to count turns with arno"
        "where is the double line card"
        "return double line card to the lane"
        "where is the double line card"
        "where are the single line cards"
        "show the two turns with tari"
        "where are the single line cards"
        "where is the marker"
        "award the marker to tari with sacha"
        "where is the marker"
        "finish the turn round with tari"))})

(setv optional-walkthroughs
  {"line-end"
    (+ common
      #("ask arno about the strokes"
        "ask tari about watching"
        "ask sacha about the promise"
        "ask tari about the two counts"
        "ask arno about the paper"
        "agree to count lines with tari"
        "where is the double line card"
        "slide double line card to the middle"
        "where is the double line card"
        "where are the single line cards"
        "gather the single cards with tari"
        "where are the single line cards"
        "where is the marker"
        "place the marker in the middle with sacha"
        "where is the marker"
        "finish the line round with arno"))
   "turn-end"
    (+ common
      #("agree to count turns with arno"
        "where is the double line card"
        "return double line card to the lane"
        "where is the double line card"
        "where are the single line cards"
        "show the two turns with tari"
        "where are the single line cards"
        "where is the marker"
        "award the marker to tari with sacha"
        "where is the marker"
        "ask arno about the strokes"
        "ask tari about watching"
        "ask sacha about the promise"
        "ask tari about the two counts"
        "ask arno about the paper"
        "finish the turn round with tari"))})
