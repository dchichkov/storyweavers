"A plain card and a paper arrow at the junction."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "paddock-lodge-kit-route-card")
      lodge (v.fact "paddock-lodge")
      road (v.fact "long-paddock")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      mat "route-turn-mat"
      cross-end "route-turn-cross-end"
      clock-end "route-turn-clock-end"
      arrow "route-turn-arrow"
      tray "route-turn-tray"
      board "route-turn-board")

(assert (= (card.one "owner") lodge.id))
(assert (= (card.attribute "base") "card"))
(assert (card.allowed? "shift" pio.id))
(assert (= (get aki.fields "pronouns") "they"))
(assert (and (in "clock-lane" (road.targets "joins"))
             (in "cross-piece" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("paddock-lodge-kit-route-card" "paddock-lodge"
                     "long-paddock" "pio-kish" "aki-kish"))

(defn card-place [w]
  (at-item w card.id))

(defn arrow-place [w]
  (at-item w arrow))

(defn arrow-direction [w]
  (cond
    (= (.get w.positions arrow) cross-end)
      "The paper arrow points toward Cross Piece."
    (= (.get w.positions arrow) clock-end)
      "The paper arrow points toward Clock Lane."
    (= (.get w.positions arrow) tray)
      "The paper arrow is on the tray, set aside from the route."
    True "The paper arrow is not in its earlier place."))

(defn card-plan [w]
  (cond
    (in "slide-card" w.story)
      "Pio moved the card onto the board for the spoken route."
    (in "turn-arrow" w.story)
      "Pio left the card on the mat while Aki moved the arrow."
    (in "choose-card" w.story)
      "Pio chose the spoken route; the card has not been moved for it yet."
    (in "choose-arrow" w.story)
      "Aki chose to turn the arrow; it has not been moved yet."
    (in "steady-mat" w.story)
      "Pio put the card on the mat. He has not chosen a route display yet."
    True "Pio is holding the card while Aki tries the route."))

(defn mistake [w]
  (if (in "compare-arrow" w.story)
    "Aki first called the turn Clock Lane. Together you found that the arrow was pointing toward Cross Piece."
    "Aki has called the turn Clock Lane, but you have not compared it with the two streets yet."))

(setv story-type
  (connected-story
    "The Arrow and the Plain Card"
    road.id
    "Pio is lowering the Paddock Lodge route card toward a mat on Long Paddock. Beside him, Aki points at a paper arrow. ‘Clock Lane,’ they say. Pio stops with the card still in his hand. The arrow seems to point the other way. He asks you to help before they show the route to anyone else."
    "Help Aki and Pio check the turn, then make a route display they can use."
    {"arrow-end" #("arrow-route" "The arrow remains at the Clock Lane end, with the route card on the mat.")
     "card-end" #("spoken-route" "The paper arrow remains on the tray, and the route card rests on the board.")}

    #((Beat "ask-attempt" "ask-attempt" aki.id
       "Aki keeps a finger close to the paper arrow without touching it. ‘I want to show the turn without talking all the way through it,’ they say softly. ‘I put the point toward Clock Lane.’ Pio holds the brown card above the mat. ‘I want to be sure before I put this down,’ he says."
       "Aki described the intended turn."
       :pattern "ask ?thing about the attempt")

      (Beat "steady-mat" "steady-mat" pio.id
       "You hold the edge of the mat still while Pio lowers the card onto it. The card makes a soft sound against the cloth. He lets go and steps back; the paper arrow is still at the other end of the little display. ‘There,’ he says. ‘Now we can compare without my hand in the way.’"
       "Pio placed the route card on the mat."
       :after #("ask-attempt")
       :reveal #(#(card.id mat))
       :pattern "steady the mat with ?thing")

      (Beat "compare-arrow" "compare-arrow" aki.id
       "You follow the arrow with your finger, then point along the two streets joining Long Paddock. Aki looks again. ‘Oh. That's Cross Piece, not Clock Lane.’ They had stood on the other side of the mat when they set it out. Pio looks from the arrow to the street and nods. The arrow hasn't moved yet."
       "Aki discovered that the arrow points toward Cross Piece."
       :after #("steady-mat")
       :pattern "compare the arrow with ?thing")

      (Beat "weigh-choices" "weigh-choices" pio.id
       "Pio crouches beside the mat. ‘We could turn the paper arrow toward Clock Lane and leave the card here,’ he says. ‘Or set the arrow aside and use the card while we say each part of the route.’ Aki likes the arrow: ‘You can see the turn at once.’ Pio likes a route he can explain aloud."
       "Pio and Aki offered two ways to show the route."
       :after #("compare-arrow")
       :pattern "weigh the choices with ?thing")

      (Beat "ask-shift" "ask-shift" pio.id
       "Pio touches the edge of the mat, not the card. ‘The card belongs to Paddock Lodge,’ he says. ‘I can shift it for our demonstration. Leave that to me.’ Aki offers to move the paper arrow if it's needed. You can choose which display to try; neither person has moved either piece for that choice yet."
       "Pio agreed to shift the Lodge card himself."
       :after #("weigh-choices")
       :pattern "ask ?thing about shifting the card")

      (Beat "choose-arrow" "choose-arrow" aki.id
       "‘Let's make the turn visible,’ Aki says when you choose the arrow. They point to the clear end of the mat nearest Clock Lane. Pio is willing to leave the route card where it is while they try. Aki puts a hand beside the paper, but waits for you to check the direction with them."
       "Aki chose the arrow display."
       :after #("ask-shift") :group "route-choice"
       :pattern "choose the arrow with ?thing")

      (Beat "turn-arrow" "turn-arrow" aki.id
       "You point toward Clock Lane. Aki lifts the paper arrow from the Cross Piece end and sets it at the Clock Lane end, with its point facing that street. The paper makes a faint scrape. ‘That way,’ they say, looking along it rather than at the card. The brown card remains on the mat."
       "Aki moved the arrow to point toward Clock Lane."
       :after #("choose-arrow")
       :reveal #(#(arrow clock-end))
       :pattern "turn the arrow with ?thing")

      (Beat "test-arrow" "test-arrow" pio.id
       "Pio stands where someone approaching along Long Paddock might stand. He follows the paper point with his eyes and names Clock Lane. Aki grins. ‘Now come from the other side,’ they say. He changes his place and checks again, while you watch that the arrow stays where Aki put it. It still points toward Clock Lane."
       "Pio checked the arrow from two places."
       :after #("turn-arrow")
       :pattern "test the arrow with ?thing")

      (Beat "arrow-end" "arrow-end" aki.id
       "Aki leaves the arrow at the Clock Lane end. ‘I can show the turn first, then tell someone about the Lodge,’ they say. Pio leaves the route card on the mat beside the display for now. The two pieces can be seen separately: the paper points, while the plain card stays where he set it."
       "Aki left the corrected arrow in place."
       :after #("test-arrow")
       :pattern "finish the arrow route with ?thing")

      (Beat "choose-card" "choose-card" pio.id
       "You choose Pio's spoken route. He smiles at Aki. ‘The arrow was a good idea. This time let's see if we can show the route without asking the paper to point.’ Aki agrees to set it aside. For the moment the arrow still points toward Cross Piece, and the route card is still on the mat."
       "Pio chose the spoken route."
       :after #("ask-shift") :group "route-choice"
       :pattern "choose the spoken route with ?thing")

      (Beat "clear-arrow" "clear-arrow" aki.id
       "Aki picks up the paper arrow and lays it on the little tray, away from both ends of the mat. ‘It can wait there,’ they say. The wrong point no longer sits beside the route card. Pio keeps his hands clear while Aki finishes, then indicates the board where he wants to place the card."
       "Aki set the arrow aside on the tray."
       :after #("choose-card")
       :reveal #(#(arrow tray))
       :pattern "clear the arrow with ?thing")

      (Beat "slide-card" "slide-card" pio.id
       "You hold the board steady. Pio lifts the card from the mat and places it flat on the board. Its plain brown face gives no written direction; he intends to use its position while he speaks. ‘First the Lodge, then Long Paddock, then the turn,’ he says. Aki watches his hand and waits to try."
       "Pio moved the card from the mat to the board."
       :after #("clear-arrow")
       :reveal #(#(card.id board))
       :pattern "place the card with ?thing")

      (Beat "trace-route" "trace-route" aki.id
       "Aki points beside the card without moving it. ‘From Paddock Lodge, along Long Paddock, and turn into Clock Lane.’ Pio asks them to say the street name once more at the turn. They do, then look up from the board toward the real street. ‘I like the arrow better,’ they admit, ‘but I can follow this.’"
       "Aki tried the spoken route using the card."
       :after #("slide-card")
       :pattern "trace the route with ?thing")

      (Beat "card-end" "card-end" pio.id
       "Pio leaves the card flat on the board, ready for another spoken demonstration. The paper arrow stays on the tray instead of pointing beside it. Aki says they may try the arrow again another time, after checking which street it faces. Pio taps the board beside the card. ‘For now, let's try it with words.’"
       "Pio left the card on the board for the spoken route."
       :after #("trace-route")
       :pattern "finish the spoken route with ?thing")

      (Beat "ask-card" "ask-card" pio.id
       "Pio describes the card in his warm voice: brown, oval, with gray trim and a plain face and back. ‘It's a guide,’ he says, ‘but today we need to add the street names ourselves.’ He runs a finger along the board beside him, not over the card, and asks you to name the turn aloud."
       "Pio described the route card."
       :after #("compare-arrow")
       :pattern "ask ?thing about the card")

      (Beat "ask-turn" "ask-turn" aki.id
       "‘Clock Lane and Cross Piece both join Long Paddock,’ Aki says. They point along one street and then the other. ‘I want someone to be able to tell which one I mean, even if they're standing on the other side from me.’ Their voice is soft, but they make the two street names quite clear."
       "Aki explained what they want the display to show."
       :after #("compare-arrow")
       :pattern "ask ?thing about the turn")

      (Beat "ask-mistake" "ask-mistake" aki.id
       "Aki smiles at the memory of the first try. ‘I looked at the mat from the other side and called the point Clock Lane. When we followed the point toward the street, it was Cross Piece.’ They hold up a finger and turn around it. ‘I should have looked along it before saying the name.’"
       "Aki recalled how they found the mistake."
       :after #("compare-arrow")
       :pattern "ask ?thing about the first try"))

    :rooms [road.id "clock-lane" "cross-piece"]
    :cast {pio.id road.id aki.id road.id}
    :props {card.id pio.id
            mat road.id cross-end road.id clock-end road.id
            arrow cross-end tray road.id board road.id}
    :local {mat (Entity "feature" "the route mat" #("mat")
                  "A small cloth mat on the paving.")
            cross-end (Entity "feature" "the Cross Piece end" #("cross end")
                        "A clear place at the Cross Piece side of the mat.")
            clock-end (Entity "feature" "the Clock Lane end" #("clock end")
                        "A clear place at the Clock Lane side of the mat.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A small paper arrow with a pointed end.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A shallow tray beside the mat.")
            board (Entity "feature" "the route board" #("board")
                    "A flat board beside the mat, with room for the card.")}
    :details {card.id "The brown oval card has gray trim, a round edge, and a plain face and back."}
    :aliases {pio.id #("pio") aki.id #("aki") card.id #("route card" "card")}
    :fixtures [card.id mat cross-end clock-end arrow tray board]
    :open-holders {mat "on" cross-end "on" clock-end "on" tray "on" board "on"}
    :answers {"where is the route card" card-place
              "where is the paper arrow" arrow-place
              "which way does the arrow point" arrow-direction
              "what is the card plan" card-plan
              "what did aki notice" mistake}
    :village v))

(setv common
  #("ask aki about the attempt"
    "where is the route card"
    "where is the paper arrow"
    "steady the mat with pio"
    "where is the route card"
    "where is the paper arrow"
    "compare the arrow with aki"
    "weigh the choices with pio"
    "ask pio about shifting the card"))

(setv walkthroughs
  {"arrow-end"
    (+ common
       #("choose the arrow with aki"
         "where is the route card"
         "where is the paper arrow"
         "turn the arrow with aki"
         "where is the route card"
         "where is the paper arrow"
         "test the arrow with pio"
         "finish the arrow route with aki"))
   "card-end"
    (+ common
       #("choose the spoken route with pio"
         "where is the route card"
         "where is the paper arrow"
         "clear the arrow with aki"
         "where is the route card"
         "where is the paper arrow"
         "place the card with pio"
         "where is the route card"
         "where is the paper arrow"
         "trace the route with aki"
         "finish the spoken route with pio"))})

(setv optional-walkthroughs
  {"arrow-end"
    (+ common
       #("ask pio about the card"
         "ask aki about the turn"
         "go to clock lane"
         "go to long paddock"
         "choose the arrow with aki"
         "turn the arrow with aki"
         "ask aki about the first try"
         "test the arrow with pio"
         "finish the arrow route with aki"))
   "card-end"
    (+ common
       #("ask aki about the turn"
         "go to cross piece"
         "go to long paddock"
         "choose the spoken route with pio"
         "clear the arrow with aki"
         "place the card with pio"
         "ask pio about the card"
         "ask aki about the first try"
         "trace the route with aki"
         "finish the spoken route with pio"))})
