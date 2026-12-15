"An outdoor test beside Wren Weigh House."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "wren-weigh-house-scales-room-location-marker")
      house (v.fact "wren-weigh-house")
      scales (v.fact "wren-weigh-house-scales-room")
      street (v.fact "alder-close")
      lane (v.fact "wren-lane")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill")
      board "wren-edge-board"
      tray "wren-edge-tray"
      slip "wren-edge-slip"
      card "wren-edge-card"
      stone "wren-edge-stone")

(assert (= (marker.one "owner") house.id))
(assert (and (= (marker.one "kept-at") scales.id)
             (= (get marker.fields "slot") "shelf")
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "shift" ada.id)
             (marker.allowed? "lend" ada.id)))
(assert (and (= (get house.fields "access") "staff")
             (= (get scales.fields "access") "staff")))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")
             (in morgan.id (ada.targets "neighbor"))
             (in lane.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("wren-weigh-house-scales-room-location-marker"
                     "wren-weigh-house"
                     "wren-weigh-house-scales-room"
                     "alder-close"
                     "wren-lane"
                     "ada-firth"
                     "morgan-dill"))

(defn pieces [w]
  (+ (at-item w slip) " " (at-item w card) " "
     (at-item w marker.id) " " (at-item w stone)))

(defn prediction [w]
  (cond
    (in "compare" w.story)
      "You predicted that a puff would move the dry card. It did; the damp slip stayed in place under the next puff."
    (in "blow" w.story)
      "You predicted that a puff would move the dry card. It moved off the board."
    (in "predict" w.story)
      "You predicted that a puff would move the dry card. It has not been tested yet."
    True "You have not made a prediction about the dry card yet."))

(defn wet-result [w]
  (cond
    (in "compare" w.story)
      "In this test the damp slip stayed on the wet patch when you blew across it. The dry card had moved under a similar puff. That does not tell you what every gust would do."
    (in "wet-test" w.story)
      "The damp slip is on the wet patch, but the second puff has not been tried."
    (in "steady" w.story)
      "The slip left a wet streak on the board. You have not yet tested whether it will stay on the patch under a puff."
    True "The slip has a damp corner. You have not lifted it to see what is under it."))

(defn marker-plan [w]
  (cond
    (in "tray-end" w.story)
      "The marker is on the tray, with the slip under one edge."
    (in "place-slip" w.story)
      "The marker is on the tray, with the slip under one edge."
    (in "place-marker" w.story)
      "The marker is on the tray. The slip has not yet been moved there."
    (in "lend-marker" w.story)
      "Ada lent the marker to Morgan, who holds it."
    (in "choose-hand" w.story)
      "Ada chose to lend the marker to Morgan, but she has not passed it over yet."
    (in "choose-tray" w.story)
      "Ada chose the tray, but she has not put the marker on it yet."
    (in "fetch-marker" w.story)
      "Ada has brought the marker outside and holds it."
    True "The marker is kept on the Scales Room shelf. Ada has not brought it outside."))

(defn stone-plan [w]
  (if (in "weight-slip" w.story)
    "The small stone is on the slip on the board."
    "The small stone is beside the board on Alder Close."))

(setv story-type
  (connected-story
    "Ada and the Sticking Corner"
    street.id
    "A paper corner jumps on a slanted board outside Wren Weigh House, but the rest of the slip stays where it is. Ada reaches for it and stops. ‘I thought the wind sent it across!’ Morgan bends nearer, their glasses catching the light. The board has a wet patch. Ada wants to show the Scales Room marker outside, with her paper directions beside it, but she wants to know what moved the paper first."
    "Test the paper, then help Ada make a place for the marker and directions."
    {"tray-end" #("marker-on-tray" "The blue marker and the paper remain together on the tray.")
     "hand-end" #("marker-in-hand" "Morgan holds the marker while the stone keeps the paper on the board.")}

    #((Beat "call" "call-over" ada.id
        "‘There! Did you see that?’ Ada points at the lifted corner. The slip had moved across the board a little before it stopped. She had set out the board to show where the Scales Room marker belongs, and a little water from her cup landed on one side. Morgan says softly, ‘Maybe the wind moved it. Maybe the water stopped it.’"
        "Ada and Morgan noticed the paper move, then stop."
        :pattern "call ?thing over")

      (Beat "steady" "steady-slip" ada.id
        "At Ada's invitation, you lift the slip by its dry end and set it on the tray. A dark streak is left on the board. The corner that stuck to it feels damp. ‘I was so sure it was all wind,’ Ada says. Morgan tilts their head. ‘We saw it move. We didn't see what made it stop.’"
        "The slip was lifted from the wet board to the tray."
        :after #("call")
        :reveal #(#(slip tray))
        :pattern "steady the slip with ?thing")

      (Beat "observe" "trace-streak" morgan.id
        "Morgan follows the streak with one finger, stopping short of the water. ‘The board slopes this way. The wet patch is at the lower edge.’ They point to a dry area farther up. Ada looks from one place to the other. ‘A slope, water and air, all at once. No wonder I picked the first answer that came to me.’"
        "Morgan noticed the slope and the wet patch."
        :after #("steady")
        :pattern "trace the streak with ?thing")

      (Beat "set-card" "set-card" ada.id
        "Ada offers a small dry card from the tray. You set it on the dry part of the board, with its long edge across the slope. It stays there for the moment. ‘That's our first try,’ Ada says. ‘Use your breath for the wind. I want to see what happens before we bring out the wooden marker.’"
        "The dry card was placed on the dry part of the board."
        :after #("observe")
        :reveal #(#(card board))
        :pattern "set the card with ?thing")

      (Beat "predict" "predict-puff" ada.id
        "You predict that a puff will move the dry card. Ada grins. ‘I think so too. Give it one short puff from the side, not a great big breath.’ Morgan crouches where they can see the edge without touching the board. The card stays on the dry patch while everyone gets ready to watch it."
        "You predicted that a puff would move the dry card."
        :after #("set-card")
        :pattern "predict a puff with ?thing")

      (Beat "blow" "blow-card" ada.id
        "You blow across the dry card. It slides, lifts at one end and lands on Alder Close beside the board. Ada gives a quick laugh. ‘Well, that part was right!’ Morgan picks out the dry place where it had rested. ‘Now let's try the damp corner on the wet patch. Use about the same puff, from the same side.’"
        "A puff moved the dry card off the board."
        :after #("predict")
        :reveal #(#(card street.id))
        :pattern "blow the card with ?thing")

      (Beat "wet-test" "set-damp-slip" ada.id
        "You lift the slip from the tray and lay its damp corner on the wet patch. Ada holds the board still while you set the paper in much the same direction as the card. The rest of the slip lies over the slope. ‘It isn't the same piece of paper,’ Morgan says, ‘but we can still see what this one does.’"
        "The damp slip was placed on the wet patch."
        :after #("blow")
        :reveal #(#(slip board))
        :pattern "set the damp slip with ?thing")

      (Beat "compare" "compare-puff" morgan.id
        "You give the slip a short puff from the same side. Its free edge lifts, but the damp corner stays against the board and the slip settles back. Morgan smiles. ‘This time the wet patch held it.’ Ada touches the dry card on the ground. ‘I put the blame on the wind for the whole thing. It moved one, but it didn't move the other.’"
        "The damp slip stayed on the wet patch under the second puff."
        :after #("wet-test")
        :pattern "compare the puff with ?thing")

      (Beat "fetch-marker" "fetch-marker" ada.id
        "Ada goes into Wren Weigh House and returns with the Scales Room marker from its shelf. She holds the blue wooden oval by its round edge. Its face is plain. ‘I want people to see which marker I mean while I give them these directions,’ she says. Morgan gives her room beside the board. The visitor remains outside."
        "Ada brought the marker out and holds it."
        :after #("compare")
        :reveal #(#(marker.id ada.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "discuss" "weigh-places" morgan.id
        "Morgan points to the dry tray. ‘The marker could rest there, with the slip under an edge. Or I could hold it while the slip stays on the board under that stone.’ Ada considers both. ‘I want the directions to be easy to read, and I don't want to leave the marker on the wet patch.’ Neither has moved it yet."
        "Morgan offered a tray and a hand as two places for the marker."
        :after #("fetch-marker")
        :pattern "weigh the places with ?thing")

      (Beat "choose-tray" "choose-tray" ada.id
        "‘Let's use the tray,’ Ada says when you point it out. ‘Then I can point to the marker and the directions together.’ Morgan checks that the tray has room for both. The marker is still in Ada's hand and the slip is still on the wet board; choosing the tray has not moved either one."
        "Ada chose the tray without moving the marker."
        :after #("discuss") :group "marker-place"
        :pattern "choose the tray with ?thing")

      (Beat "place-marker" "place-marker" ada.id
        "Ada lowers the marker onto the dry tray, plain face up. Its blue surface looks soft beside the bright wet streak on the board. She lets go and steps back so you can see it. Morgan keeps their hands at their sides. The paper is still on the board; there is space on the tray for its dry end."
        "Ada placed the marker on the tray."
        :after #("choose-tray")
        :reveal #(#(marker.id tray))
        :pattern "settle the marker with ?thing")

      (Beat "place-slip" "place-slip" ada.id
        "You lift the slip from the board. Ada raises one edge of the marker just enough for you to slide the dry end of the paper beneath it, then lowers the marker again. Most of the writing is clear. The damp corner lies beyond the tray's edge, away from the marker. Morgan reads the first line without touching either piece."
        "The slip was moved to the tray under an edge of the marker."
        :after #("place-marker")
        :reveal #(#(slip tray))
        :pattern "slide the slip with ?thing")

      (Beat "tray-end" "finish-tray" morgan.id
        "Morgan reads the directions aloud in their low voice. Ada points to the plain blue oval as they come to the words ‘Scales Room marker.’ ‘That's the one,’ she says. The paper gives a little rustle but stays under the marker. Ada leaves both on the tray for the moment, where she can show them together."
        "The marker and directions are displayed together on the tray."
        :after #("place-slip")
        :pattern "read the tray with ?thing")

      (Beat "choose-hand" "choose-hand" ada.id
        "Ada turns to Morgan. ‘Would you hold it for me? Then the paper can stay where it is.’ Morgan nods and opens a hand, but Ada has not passed the marker over yet. The slip remains on the board. Morgan points to the little stone beside it. ‘That could hold the dry end down while I hold the marker.’"
        "Ada chose to lend the marker to Morgan, but still holds it."
        :after #("discuss") :group "marker-place"
        :pattern "choose the hand with ?thing")

      (Beat "lend-marker" "lend-marker" ada.id
        "Ada places the wooden oval in Morgan's open hand. ‘Just while we show the directions, please.’ Morgan closes their fingers around the round edge and holds the marker up for Ada to see. The blue face is plain; they turn it toward the street. The slip is still on the board, and the stone has not been moved."
        "Ada lent the marker to Morgan, who holds it."
        :after #("choose-hand")
        :reveal #(#(marker.id morgan.id))
        :pattern "lend the marker with ?thing")

      (Beat "weight-slip" "weight-slip" morgan.id
        "You pick up the little stone beside the board and set it on the dry end of the slip. The writing remains visible. Morgan keeps the marker in one hand and points with the other. ‘There. I can show the oval without covering the words.’ Ada gives the board a small tap; the slip stays beneath the stone."
        "The stone was moved onto the slip."
        :after #("lend-marker")
        :reveal #(#(stone slip))
        :pattern "weight the slip with ?thing")

      (Beat "hand-end" "finish-hand" ada.id
        "Ada reads the directions and Morgan holds up the blue oval at the words ‘Scales Room marker.’ A little breeze lifts the free edge of the paper against the stone. ‘I like having my hands free to point,’ Ada says. Morgan smiles, still holding the marker, while the slip remains on the board beneath its small weight."
        "Morgan holds the marker and the stone holds the slip."
        :after #("weight-slip")
        :pattern "read the board with ?thing")

      (Beat "board-detail" "ask-board" morgan.id
        "Morgan shows you where the dry card can be set without touching the wet patch. ‘The board is not level,’ they say. ‘If something slides, that may matter too.’ They remember the streak left when you lifted the slip, but they do not claim to have seen exactly how the paper first came to rest there."
        "Morgan distinguished the observed streak from the earlier movement."
        :after #("observe")
        :pattern "ask ?thing about the board")

      (Beat "marker-detail" "ask-marker" ada.id
        "‘The face was plain when I brought it out,’ Ada says. ‘The blue oval itself is the marker; my paper gives the directions.’ She traces an oval in the air rather than writing on the wood. ‘It belongs to the weigh house. I can shift it and lend it, so I brought it out for this little showing.’"
        "Ada explained the plain marker and her paper directions."
        :after #("fetch-marker")
        :pattern "ask ?thing about the marker")

      (Beat "test-detail" "ask-tests" morgan.id
        "‘The card moved when you blew; the slip stayed where its damp corner met the wet patch,’ Morgan says. They rub a thumb against a finger. ‘Those were two pieces of paper, not one piece tried twice. Still, watching both helped us see why Ada's first answer wasn't the whole answer.’ They leave the present arrangement untouched."
        "Morgan compared the two observed tests."
        :after #("compare")
        :pattern "ask ?thing about the tests"))

    :rooms [street.id lane.id house.id scales.id]
    :closed [house.id scales.id]
    :cast {ada.id street.id morgan.id street.id}
    :props {marker.id scales.id
            board street.id
            tray street.id
            slip board
            card tray
            stone street.id}
    :local {board (Entity "feature" "the slanting board" #("board")
                    "A small board with a dry area and a wet patch near its lower edge.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A shallow tray with room for a marker and a slip.")
            slip (Entity "feature" "the direction slip" #("slip" "paper")
                   "A paper slip with directions and a damp corner.")
            card (Entity "feature" "the test card" #("card")
                   "A small card used for the dry test.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small smooth stone, heavy enough to hold a paper edge.")}
    :fixtures [marker.id board tray slip card stone]
    :open-holders {board "on" tray "on" slip "on"}
    :aliases {ada.id #("ada") morgan.id #("morgan")
              marker.id #("marker" "scales marker")}
    :details {marker.id "A blue oval wooden marker with a plain face and a round edge."
              street.id "Alder Close is a paved public street. The board and tray stand outside Wren Weigh House."
              lane.id "Wren Lane joins Alder Close."
              house.id "Wren Weigh House stands on Alder Close."
              scales.id "The Scales Room is inside Wren Weigh House."}
    :answers {"where are the pieces" pieces
              "what did we predict" prediction
              "what did the wet edge show" wet-result
              "what is adas marker plan" marker-plan
              "where is the marker" (fn [w] (at-item w marker.id))
              "where is the slip" (fn [w] (at-item w slip))
              "what happened to the stone" stone-plan}
    :village v))

(setv q "where are the pieces"
      opening #("call ada over")
      first-moves #(q
                    "steady the slip with ada" q
                    "trace the streak with morgan"
                    "set the card with ada" q
                    "predict a puff with ada"
                    "blow the card with ada" q
                    "set the damp slip with ada" q
                    "compare the puff with morgan")
      last-common #(q
                    "ask ada to fetch the marker" q
                    "weigh the places with morgan")
      common (+ opening first-moves last-common)
      tray-route #("choose the tray with ada" q
                   "settle the marker with ada" q
                   "slide the slip with ada" q
                   "read the tray with morgan")
      hand-route #("choose the hand with ada" q
                   "lend the marker with ada" q
                   "weight the slip with morgan" q
                   "read the board with ada")
      optional-common
        (+ opening
           #(q
             "steady the slip with ada" q
             "trace the streak with morgan"
             "ask morgan about the board"
             "set the card with ada" q
             "predict a puff with ada"
             "what did we predict"
             "blow the card with ada" q
             "set the damp slip with ada" q
             "compare the puff with morgan"
             "ask morgan about the tests"
             "what did the wet edge show"
             q
             "ask ada to fetch the marker" q
             "ask ada about the marker"
             "weigh the places with morgan")))

(setv walkthroughs {"tray-end" (+ common tray-route)
                   "hand-end" (+ common hand-route)}
      optional-walkthroughs {"tray-end" (+ optional-common tray-route)
                             "hand-end" (+ optional-common hand-route)})
