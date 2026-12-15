"Two hands and a folded strip outside Rose Bend Milk Kiosk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "rose-bend-milk-kiosk-milk-board-notice-card")
      kiosk (v.fact "rose-bend-milk-kiosk")
      board (v.fact "rose-bend-milk-kiosk-milk-board")
      road (v.fact "rose-bend")
      tari (v.fact "tari-day")
      farah (v.fact "farah-bakr")
      pavement "milk-frame-pavement"
      ledge "milk-frame-ledge"
      shelf "milk-frame-shelf"
      frame "milk-frame-display"
      strip "milk-frame-strip"
      cloth "milk-frame-cloth")

(assert (= (card.one "owner") kiosk.id))
(assert (and (card.allowed? "shift" tari.id)
             (= (card.attribute "base") "card")
             (= (card.attribute "shape") "oval")))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (= (road.attribute "access") "open"))
(assert (and (= (board.one "building") kiosk.id)
             (in farah.id (kiosk.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("rose-bend-milk-kiosk-milk-board-notice-card"
                     "rose-bend-milk-kiosk"
                     "rose-bend-milk-kiosk-milk-board"
                     "rose-bend"
                     "tari-day"
                     "farah-bakr"))

(defn card-place [w]
  (at-item w card.id))

(defn frame-place [w]
  (at-item w frame))

(defn frame-history [w]
  (cond
    (in "rest-frame" w.story)
    "Farah laid the frame flat on the ledge. The card is in it."
    (in "trade-hold" w.story)
    "Farah took the frame from you, with the card in it."
    (in "turn-card" w.story)
    "You are holding the frame, and Tari placed the card in it."
    (in "hold-frame" w.story)
    "You are holding the empty frame for Tari."
    (in "brace-card" w.story)
    "Tari placed the card in the frame on the folded strip."
    (in "fit-frame" w.story)
    "The frame is resting on the folded strip; the card is not in it yet."
    (in "raise-frame" w.story)
    "You raised the frame again after it fell."
    (in "test-frame" w.story)
    "Tari tried the frame by itself and it fell onto the pavement."
    (in "lift-frame" w.story)
    "You lifted the frame onto the ledge."
    True
    "The frame has slipped onto the pavement."))

(defn strip-state [w]
  (if (in "fold-strip" w.story)
    "The strip is folded on the ledge. Its crease means Farah cannot use that edge as a straightedge now."
    "Farah has the straight paper strip. It has not been folded for the frame."))

(defn plan-state [w]
  (cond
    (in "turn-end" w.story)
    "You and Farah took turns holding the frame. It now lies flat on the ledge."
    (in "brace-end" w.story)
    "The folded strip supports the frame at an angle on the ledge."
    (in "choose-turns" w.story)
    "You chose to take turns holding the frame."
    (in "choose-brace" w.story)
    "You chose to make a support from Farah's strip."
    (in "compare-plans" w.story)
    "The two plans are to take turns holding the frame or fold the strip into a support."
    True
    "Farah wants to see the card in the frame, but a plan has not been chosen."))

(defn cloth-place [w]
  (at-item w cloth))

(setv story-type
 (connected-story
  "Farah's Folded Strip"
  road.id
  "A light wooden frame clatters onto the pavement outside Rose Bend Milk Kiosk. Tari has tried to stand it on the low ledge with one hand, and his other hand is still in the air. Farah catches a straight strip of paper before it follows the frame. ‘I wanted to see our notice card in that,’ she says, ‘not see the frame run away.’"
  "Help Farah and Tari show the card in the frame, either by taking turns or by making a support."
  {"turn-end" #("turns" "The card rests in the flat frame while Farah and Tari consider the view.")
   "brace-end" #("support" "The card stands in the frame on its folded paper support.")}
  #((Beat "lift-frame" "lift-frame" tari.id
      "You lift the light frame from the pavement and set it on the ledge. Tari catches the far side before it can slide. The wood is warm where the sun reaches it, and the open middle shows a patch of green trim. ‘That's better,’ he says. Farah keeps her paper strip straight between her fingers and looks at the empty frame."
      "You lifted the frame onto the ledge."
      :reveal #(#(frame ledge))
      :pattern "lift the frame with ?thing")

    (Beat "test-frame" "test-frame" farah.id
      "Farah asks for a view from the street. Tari lets go, thinking the back edge will hold the frame up. It stands for a breath, then tips and clatters onto the pavement again. ‘Oh,’ he says, reaching too late. Farah does not laugh at him. ‘The edge looked wider from here. We need another hand or something under it.’"
      "Tari's first test sent the frame back to the pavement."
      :after #("lift-frame")
      :reveal #(#(frame pavement))
      :pattern "test the frame with ?thing")

    (Beat "raise-frame" "raise-frame" tari.id
      "This time you lift the frame together and lay it flat on the ledge. Tari runs a finger along the wooden edge; the fall has left no break that he can see. ‘I thought it would stand by itself,’ he says. ‘It won't.’ Farah turns the paper strip over in her hands, looking from it to the frame."
      "You and Tari returned the frame to the ledge."
      :after #("test-frame")
      :reveal #(#(frame ledge))
      :pattern "raise the frame with ?thing")

    (Beat "fetch-card" "fetch-card" tari.id
      "Tari goes inside to the Milk Board and brings its notice card out from the high shelf. He is allowed to shift it. He sets the actual card on the ledge beside the frame, not inside it. The cream card is light, with a rounded oval edge. Farah bends to see it. ‘I want to know how much of it the frame will show.’"
      "Tari brought the card from the Milk Board shelf."
      :after #("raise-frame")
      :reveal #(#(card.id ledge))
      :pattern "ask ?thing to bring the card")

    (Beat "compare-plans" "compare-plans" farah.id
      "Farah points to the frame, then to her paper strip. ‘One of us could hold the frame while Tari sets in the card. We could take turns if our arms tire.’ Tari suggests folding the strip under the frame instead. Farah pauses: she also uses its straight edge for drawing lines. Neither plan has moved the card or the frame."
      "Farah and Tari offered two ways to hold the frame."
      :after #("fetch-card")
      :pattern "compare the plans with ?thing")

    (Beat "choose-turns" "choose-turns" tari.id
      "‘Let's take turns,’ you say. Tari nods and leaves the card where it is. Farah keeps her strip straight; she can still use its edge for a line. You will hold the frame first, then pass it to her. ‘I'll put the card in once you've got a grip,’ Tari says. For now everything remains on the ledge."
      "You chose to take turns; nothing moved yet."
      :after #("compare-plans")
      :group "frame-plan"
      :pattern "choose turns with ?thing")

    (Beat "hold-frame" "hold-frame" tari.id
      "You pick up the empty frame and hold it at an angle, with your fingers clear of the opening. Tari watches the lower edge. ‘A little higher on that side. There!’ The light comes through the middle without getting in his eyes. Farah holds out a hand, ready to take her turn after Tari has set the card in place."
      "You hold the empty frame."
      :after #("choose-turns")
      :reveal #(#(frame "pack"))
      :pattern "hold the frame with ?thing")

    (Beat "turn-card" "turn-card" tari.id
      "Tari lifts the card from the ledge and slips it into the frame while you keep the wood steady. The oval leaves a little space at each end. Farah steps back to look. ‘I can see the whole face,’ she says. Tari takes his hand away slowly. The card stays in the frame you are holding."
      "Tari placed the card in the frame you hold."
      :after #("hold-frame")
      :reveal #(#(card.id frame))
      :pattern "slide the card with ?thing")

    (Beat "trade-hold" "trade-hold" farah.id
      "Your arms are beginning to feel the weight of holding still, though the frame is light. Farah grips both sides before you let go. She takes the frame and card together and holds them in front of her. ‘My turn. You have a look now.’ From the street you can see the card's cream face against the dark wood."
      "Farah took the frame and card from you."
      :after #("turn-card")
      :reveal #(#(frame farah.id))
      :pattern "trade the hold with ?thing")

    (Beat "rest-frame" "rest-frame" farah.id
      "Farah lowers the frame and lays it flat on the ledge, with the card still inside. ‘I can hold it up again when we need another look,’ she says. Tari studies the open space around the oval. Nobody has folded the paper strip. You can see both the frame and the card on the ledge rather than needing another pair of hands to hold them."
      "Farah laid the frame and card flat on the ledge."
      :after #("trade-hold")
      :reveal #(#(frame ledge))
      :pattern "rest the frame with ?thing")

    (Beat "turn-end" "turn-end" tari.id
      "Tari leans over the flat frame, then looks up at Farah. ‘The card fits, and we didn't need to bend your strip.’ Farah smiles. ‘We did need three turns of our heads and two pairs of hands.’ She leaves the frame flat for now. The card is visible in it, and she can lift the frame again when she wants a street view."
      "The card remains in the flat frame."
      :after #("rest-frame")
      :pattern "finish the turns with ?thing")

    (Beat "choose-brace" "choose-brace" farah.id
      "‘Let's make a support,’ you say. Farah looks once more at the straight edge of her strip, then offers it to you. ‘Try it. I want to see whether the frame can stand without either of us holding it.’ The strip is still in her hand, and the frame and card are still separate on the ledge. Nothing has been folded yet."
      "You chose to make a support; nothing moved yet."
      :after #("compare-plans")
      :group "frame-plan"
      :pattern "choose a support with ?thing")

    (Beat "fold-strip" "fold-strip" farah.id
      "Farah passes you the strip. You fold it into a low triangle and set it on the ledge, with the fold facing the frame. It holds its shape when you let go. Then Farah tries to sight along the old straight edge and stops. ‘That crease won't come out flat,’ she says. She had not expected to lose her straightedge so quickly."
      "You folded the strip, leaving a crease in its straight edge."
      :after #("choose-brace")
      :reveal #(#(strip ledge))
      :pattern "fold the strip with ?thing")

    (Beat "fit-frame" "fit-frame" tari.id
      "You and Tari set the empty frame against the folded strip. The paper takes its weight, and the frame stays at an angle when both of you take your hands away. Tari crouches to see the contact between wood and paper. ‘That little fold is doing the work I thought the edge would do,’ he says. The card is still beside the frame."
      "The folded strip supports the empty frame."
      :after #("fold-strip")
      :reveal #(#(frame strip))
      :pattern "fit the frame with ?thing")

    (Beat "brace-card" "brace-card" tari.id
      "Tari lifts the card from the ledge and slips it into the supported frame. The strip presses down a little, then holds. The cream oval shows against the wood, with space at either end. Farah moves to the street side and looks through the opening. ‘I can see the whole face,’ she says. Neither of you is holding the frame."
      "Tari placed the card in the supported frame."
      :after #("fit-frame")
      :reveal #(#(card.id frame))
      :pattern "set the card with ?thing")

    (Beat "test-brace" "test-brace" farah.id
      "Farah gently taps the ledge beside the strip. The frame moves a little and settles back; the paper does not slide. She tries a view from each side, then marks the angle with her fingers in the air. ‘I like being able to step away and look,’ she says. Tari agrees, but turns the creased end of the strip toward her."
      "Farah tested the supported frame and saw the crease."
      :after #("brace-card")
      :pattern "tap the ledge with ?thing")

    (Beat "brace-end" "brace-end" farah.id
      "Farah leaves the card in the frame, standing on its folded strip. She has the view she wanted without holding the wood, but the strip will not serve as her straightedge again. ‘I'll find another edge for my lines,’ she says. Tari smiles at the small paper triangle. ‘And I'll look twice before I trust a narrow wooden edge.’"
      "The card remains in the supported frame; the strip is creased."
      :after #("test-brace")
      :pattern "finish the support with ?thing")

    (Beat "ask-mistake" "ask-mistake" tari.id
      "Tari points to the place where the frame fell earlier. ‘I saw the wide face of the wood and thought the bottom was just as wide. It wasn't.’ He holds his thumb and finger close together to show what he means. ‘When I let go, the frame had almost nothing to stand on. The sound told me before I saw it fall.’"
      "Tari explained what he had mistaken for a wide base."
      :after #("test-frame")
      :pattern "ask ?thing about his mistake")

    (Beat "ask-shape" "ask-shape" farah.id
      "Farah describes the notice card she asked Tari to bring. ‘Cream, with a round edge and a plain face. The oval is the part I want to see against the frame.’ She makes the shape in the air with one finger. ‘There is no mark on it now. I don't want the wood to cover the face if there is something to read later.’"
      "Farah explained why she wants to see the card in the frame."
      :after #("fetch-card")
      :pattern "ask ?thing about the shape")

    (Beat "wipe-corner" "wipe-corner" farah.id
      "Farah finds a small cloth in her pocket and gives it to you. You wipe the far corner of the ledge, away from the place used for the frame. A little dust comes away on the cloth. Farah leaves it on that clear corner. ‘That's where I can set my hand,’ she says, testing the wood with a fingertip."
      "You wiped a separate corner of the ledge."
      :after #("raise-frame")
      :reveal #(#(cloth ledge))
      :pattern "wipe the corner with ?thing")

    (Beat "ask-edge" "ask-edge" tari.id
      "Tari holds a finger straight against the ledge. ‘A straight edge is useful when you want to draw a line. A fold is useful when you want paper to stand up.’ He bends his finger and grins at the bad shape it makes. ‘One piece can do either job, but a crease can make the first job harder afterward.’"
      "Tari described the two uses of a paper edge."
      :after #("compare-plans")
      :pattern "ask ?thing about the edge"))
  :rooms [road.id kiosk.id board.id]
  :cast {tari.id road.id farah.id road.id}
  :props {card.id shelf
          pavement road.id
          ledge road.id
          shelf board.id
          frame pavement
          strip farah.id
          cloth None}
  :local {pavement (Entity "feature" "the pavement" #("pavement")
                      "The paved ground beside the kiosk.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low ledge outside the kiosk, with room for the frame.")
          shelf (Entity "feature" "the high shelf" #("shelf")
                  "The high shelf at the Milk Board.")
          frame (Entity "feature" "the wooden frame" #("frame")
                  "A light wooden frame with an open middle.")
          strip (Entity "feature" "Farah's paper strip" #("strip" "paper strip")
                  "A strip of paper Farah uses for its edge.")
          cloth (Entity "feature" "the small cloth" #("cloth")
                  "A small cloth for wiping.")}
  :details {card.id "A light cream card with a rounded oval edge and a plain face."
            road.id "The paved street bends past the green trim of the milk kiosk."
            board.id "The Milk Board is inside the kiosk. Its high shelf is for the keeper."}
  :aliases {tari.id #("tari") farah.id #("farah") card.id #("card" "notice card")}
  :fixtures [card.id pavement ledge shelf frame strip cloth]
  :open-holders {pavement "on" ledge "on" shelf "on" frame "in" strip "on"}
  :answers {"where is the milk board notice card" card-place
            "where is the frame" frame-place
            "what happened to the frame" frame-history
            "what became of the strip" strip-state
            "what is the plan" plan-state
            "where is the cloth" cloth-place}
  :village v))

(setv common #("lift the frame with tari"
               "test the frame with farah"
               "raise the frame with tari"
               "ask tari to bring the card"
               "compare the plans with farah")
      turns #("choose turns with tari"
              "hold the frame with tari"
              "slide the card with tari"
              "trade the hold with farah"
              "rest the frame with farah"
              "finish the turns with tari")
      support #("choose a support with farah"
                "fold the strip with farah"
                "fit the frame with tari"
                "set the card with tari"
                "tap the ledge with farah"
                "finish the support with farah")
      extras #("ask tari about his mistake"
               "ask farah about the shape"
               "wipe the corner with farah"
               "ask tari about the edge")
      walkthroughs {"turn-end" (+ common turns)
                    "brace-end" (+ common support)}
      optional-walkthroughs {"turn-end" (+ common extras turns)
                             "brace-end" (+ common extras support)})
