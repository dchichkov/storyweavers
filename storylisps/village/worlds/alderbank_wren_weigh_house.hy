"A wrong arrow at Wren Weigh House."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      house (v.fact "wren-weigh-house")
      street (v.fact "alder-close")
      lane (v.fact "wren-lane")
      step (v.fact "wren-weigh-house-sack-step")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill"))

(assert (= (get house.fields "access") "staff"))
(assert (and (= (house.one "stewards") ada.id)
             (house.allowed? "manage" ada.id)))
(assert (and (in lane.id (street.targets "joins"))
             (in street.id (lane.targets "joins"))))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")))
(assert (and (= (get step.fields "access") "public")
             (= (get step.fields "setting") "outside")
             (= (step.one "building") house.id)))

(setv entry-room street.id
      anchor-facts #("wren-weigh-house" "alder-close" "wren-lane"
                     "wren-weigh-house-sack-step" "ada-firth" "morgan-dill")
      sheet "wren-turn-sheet"
      stand "wren-turn-stand"
      square "wren-turn-square"
      notch "wren-turn-notch")

(defn sheet-place [w]
  (at-item w sheet))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Ada remembered her promise to ask Morgan before anyone draws on their sheet. Morgan agreed to lend it for a plan, not to have it changed without asking."
    "Ada promised to ask Morgan before anyone draws on their sheet. She has not yet brought up that promise today."))

(defn arrow-state [w]
  (cond
    (in "test-turn" w.story)
    "The first arrow points toward the Weigh House door. From Wren Lane you saw that Alder Close is the street turn; the arrow does not show it."
    (in "point-error" w.story)
    "The first arrow points toward the Weigh House door. Morgan has not checked the turn from Wren Lane yet."
    True
    "Morgan's arrow runs from the street line toward the Weigh House door. Nobody has checked the turn yet."))

(defn plan-state [w]
  (cond
    (in "choose-map" w.story)
    "Ada chose a map with a new street line. The choice itself did not move the sheet."
    (in "choose-game" w.story)
    "Ada chose a folded turn game. The choice itself did not move the sheet."
    True
    "Ada has not chosen a map or a game."))

(defn sheet-work [w]
  (cond
    (in "fold-game" w.story)
    "You folded the sheet into a turn game. The first arrow is still part of the drawing."
    (in "draw-map" w.story)
    "You added a street line to the sheet. Morgan's first arrow is still there beside it."
    True
    "The sheet has Morgan's first arrow. You have not added a street line or folded a game."))

(defn notch-state [w]
  (cond
    (in "test-notch" w.story)
    "You turned Morgan's little cutout and saw how the same point can face two ways."
    (in "show-notch" w.story)
    "Morgan set a little cutout on the stand. You have not turned it yet."
    True
    "Morgan has not shown you the little cutout."))

(setv story-type
  (connected-story
    "Morgan's Arrow Takes a Turn"
    street.id
    "Morgan holds up a drawing outside Wren Weigh House. An arrow that should show the way from Wren Lane points straight at the shut wooden door. Ada stops short. ‘That isn't the turn!’ A little stand waits beside them on Alder Close. Morgan looks from the paper to the door, then gives the arrow a doubtful tap."
    "Find where the arrow went wrong, then help Ada and Morgan make a map or a turn game."
    {"map-end" #("street-map" "The new line gives the drawing a way to show the street turn.")
     "game-end" #("turn-game" "The fold gives the drawing a different role as a turn game.")}
    #(
      (Beat "point-error" "point-error" morgan.id
        "You point to the arrow. Morgan follows it with a finger, then looks up at the wide window and the wooden door. ‘Oh. I drew the line after I turned the paper around,’ they say softly. ‘I thought it would lead to Alder Close.’ Ada gives a short laugh. ‘At present it leads into the house.’ Morgan keeps the sheet in their hand."
        "Morgan noticed that the arrow points at the door."
        :pattern "point the arrow out to ?thing")

      (Beat "follow-line" "follow-line" ada.id
        "Ada follows the pencil line in the air, starting at the name Wren Lane. Her finger stops at the door. ‘Someone could come looking for the street and find a shut door instead,’ she says. She wants a clear map that can stand outside. Morgan likes the little arrow, even with its mistake. ‘It has a very good point,’ they say."
        "Ada followed the mistaken line and wanted a clear map."
        :after #("point-error")
        :pattern "follow the line with ?thing")

      (Beat "recall-promise" "recall-promise" morgan.id
        "Ada reaches toward the paper, then stops. ‘I promised I'd ask you before anyone draws on your sheet, Morgan.’ Morgan nods. ‘Thank you. I want to see what went wrong before we add anything.’ They ask you to keep Ada's promise too. You agree to ask before changing the sheet; Morgan keeps hold of it while you find the turn."
        "Ada remembered to ask Morgan before the sheet is changed."
        :after #("point-error")
        :pattern "recall the promise with ?thing")

      (Beat "test-turn" "test-turn" lane.id
        "From Wren Lane you look back toward Alder Close. The turn is into the street, not through the Weigh House door. You hold out an arm along the way you came, then turn it toward the house. The two directions are not the same. A breeze moves a few leaves along the curb. Now you have something to show Morgan, not just a guess."
        "You checked the street turn from Wren Lane."
        :after #("follow-line" "recall-promise")
        :pattern "test the turn at ?thing")

      (Beat "find-step" "find-step" ada.id
        "Back on Alder Close, you show Ada the direction with your arm. She stands by the public Sack Step outside the Weigh House and looks toward Wren Lane. ‘Yes, the street runs that way,’ she says. The stone is dry beneath her boots. Morgan listens from beside the stand. The door is another direction altogether, though the arrow points neatly at it."
        "Ada saw the street direction from outside the Weigh House."
        :after #("test-turn")
        :pattern "show the turn to ?thing")

      (Beat "choose-map" "choose-map" ada.id
        "‘Let's make it a map,’ Ada says when you suggest a new street line. She wants someone at the stand to see the turn without having to guess. Morgan agrees that you may add the line if they lend you the sheet. They do not hand it over yet. Ada points to the empty top of the stand, where the finished drawing could rest."
        "Ada chose a map; Morgan still has the sheet."
        :after #("find-step") :group "drawing-choice"
        :pattern "choose a street map with ?thing")

      (Beat "lend-map" "lend-map" morgan.id
        "You ask for the sheet and tell Morgan where you mean to draw. They turn it once, so the names face you, and hand it over. ‘Keep the first arrow,’ they say. ‘I'd like to see the difference.’ Ada holds the stand steady with one hand while you take the paper. The new street line has not been drawn yet."
        "Morgan lent you the sheet for the map."
        :after #("choose-map") :reveal #(#(sheet "pack"))
        :pattern "borrow the map sheet from ?thing")

      (Beat "draw-map" "draw-map" sheet
        "With Morgan's agreement, you add a line from Wren Lane toward Alder Close. You leave the first arrow visible beside it. Morgan leans close enough to compare the two marks. ‘There,’ they say. ‘The first one ends at the door. Yours keeps going along the street.’ Ada smiles at the space between the lines. The paper is still in your hands."
        "You added the street line and kept the first arrow."
        :after #("lend-map") :carry #(sheet)
        :pattern "draw a street line on ?thing")

      (Beat "place-map" "place-map" ada.id
        "You set the sheet on the little stand, with both lines facing up. Ada lets go of the edge when it lies flat. The first arrow still points toward the door; the new line shows the turn into Alder Close. A corner lifts in the breeze, then settles. Morgan steps back a pace to see whether the marks can be read together."
        "You placed the marked sheet on the stand."
        :after #("draw-map") :carry #(sheet)
        :reveal #(#(sheet stand))
        :pattern "set the map on the stand with ?thing")

      (Beat "try-map" "try-map" ada.id
        "Ada tries the drawing from the Wren Lane end, moving a finger along the new line. At the turn she lifts her eyes toward the street instead of the door. ‘I can follow that,’ she says. Morgan points out the first arrow beside it. ‘And I can see just where I went wrong.’ Ada asks them to leave both marks on the paper."
        "Ada followed the new line and compared it with the first arrow."
        :after #("place-map")
        :pattern "try the street line with ?thing")

      (Beat "map-end" "finish-map" morgan.id
        "Morgan gives the two lines one last look. ‘I was ready to rub the first one out,’ they say. ‘I'm glad we checked it from the other street.’ Ada grins. ‘Now the wrong turn has company.’ Morgan thanks you for asking before drawing. The stand has given them a place to show what the two directions mean."
        "Morgan accepted the two-line street map."
        :after #("try-map")
        :pattern "finish the street map with ?thing")

      (Beat "choose-game" "choose-game" ada.id
        "You suggest folding the sheet into a turn game instead of making a map. Ada considers the wrong arrow and laughs again. ‘A player could choose a direction before opening the fold.’ Morgan likes that the mistake would stay in the game. They agree to lend the sheet for a fold. They have not handed it over, and nothing has been folded yet."
        "Ada chose a turn game; Morgan still has the sheet."
        :after #("find-step") :group "drawing-choice"
        :pattern "choose a turn game with ?thing")

      (Beat "lend-game" "lend-game" morgan.id
        "You ask Morgan for the sheet and show them where you want the fold. They hand it to you with the arrow facing up. ‘Please don't cut it,’ they say. ‘I want the whole drawing to open again.’ Ada clears a little space beside the stand for the game. You have the paper now, but its fold is still only an idea."
        "Morgan lent you the sheet for a fold."
        :after #("choose-game") :reveal #(#(sheet "pack"))
        :pattern "borrow the game sheet from ?thing")

      (Beat "fold-game" "fold-game" sheet
        "You fold the sheet so the point of the arrow can be hidden, then opened. Morgan presses the crease with a fingertip while you hold the other end. ‘Choose a turn before you see it,’ they say. Ada tries to guess which way the point faces. The paper opens without a tear, and the first arrow is still part of it."
        "You folded the sheet into a turn game."
        :after #("lend-game") :carry #(sheet)
        :pattern "fold a turn in ?thing")

      (Beat "place-game" "place-game" ada.id
        "You set the folded sheet inside the small chalk square beside the stand. Ada crouches by the square and leaves room for Morgan to see. A corner of the fold points toward Wren Lane; the arrow inside is hidden. Morgan puts a finger near the crease but waits for Ada to choose. The top of the stand is free for other things."
        "You placed the folded sheet in the chalk square."
        :after #("fold-game") :carry #(sheet)
        :reveal #(#(sheet square))
        :pattern "set the game in the square with ?thing")

      (Beat "try-game" "try-game" ada.id
        "Ada chooses the street rather than the door. Morgan opens the fold and shows her the old arrow. ‘That one would have sent me the other way,’ she says. Morgan closes the fold again and asks what she noticed before choosing. ‘The turn I checked from Wren Lane,’ Ada says. They both smile at the small, fixed pencil point."
        "Ada chose a direction and Morgan opened the fold."
        :after #("place-game")
        :pattern "play the first turn with ?thing")

      (Beat "game-end" "finish-game" morgan.id
        "Morgan offers Ada another turn. ‘You know where the point is now,’ they say, ‘so perhaps you can make the next fold.’ Ada holds out a hand and waits for their answer. ‘Yes,’ Morgan says, and shows her the crease they would use. The drawing has become a game they can open and change together, not a direction to the door."
        "Morgan invited Ada to make another turn in the game."
        :after #("try-game")
        :pattern "finish the turn game with ?thing")

      (Beat "door-story" "ask-door" ada.id
        "Ada looks at the wooden door and then toward the street. ‘I know this house,’ she says. ‘I help look after it. But a person following a drawing might not know what they were meant to find.’ She traces two short directions in the air, one toward the door and one along Alder Close. ‘Those are different even if they're close together.’"
        "Ada explained why the two directions matter."
        :after #("point-error")
        :pattern "ask ?thing about the door")

      (Beat "show-notch" "show-notch" morgan.id
        "Morgan finds a small arrow cutout in their pocket and sets it on the stand. One end has a notch and the other comes to a point. ‘I made this to help me see which way a mark faces,’ they say. They turn their head sideways and smile. ‘It would have helped if I'd used it before I drew that line.’"
        "Morgan set an arrow cutout on the stand."
        :after #("point-error")
        :reveal #(#(notch stand))
        :pattern "ask ?thing to show the cutout")

      (Beat "test-notch" "test-notch" notch
        "You turn the cutout on the stand. Its point faces the door; another turn sends it toward the street. Ada watches the end with the notch as well as the point. ‘I nearly followed the wrong end,’ she admits. Morgan taps the notch. ‘That is why I made the ends different.’ You leave the little cutout on the stand for them to use."
        "You turned the cutout and compared its two ends."
        :after #("show-notch")
        :pattern "turn the point of ?thing")

      (Beat "arrow-story" "ask-arrow" morgan.id
        "Morgan remembers turning the paper to make room for the name Wren Lane. ‘Then I drew the arrow as if I hadn't turned it,’ they say. Their voice is quiet, but their finger makes a quick circle in the air. ‘I was so pleased with the point that I didn't follow the line.’ Ada says she understands; she nearly followed the point herself."
        "Morgan explained how the first arrow went wrong."
        :after #("point-error")
        :pattern "ask ?thing how the arrow happened")
      )
    :rooms [street.id lane.id house.id]
    :closed [house.id]
    :cast {ada.id street.id morgan.id street.id}
    :props {sheet morgan.id stand street.id square street.id notch None}
    :local {sheet (Entity "item" "route sheet" #("sheet" "paper")
                    "A sheet of paper with street names and a pencil arrow.")
            stand (Entity "feature" "little stand" #("stand")
                    "A small stand with a flat top beside the street.")
            square (Entity "feature" "chalk square" #("square")
                    "A small chalk square on the pavement beside the stand.")
            notch (Entity "feature" "arrow cutout" #("cutout")
                    "A little arrow with a point at one end and a notch at the other.")}
    :fixtures [stand square notch]
    :open-holders {stand "on" square "in"}
    :aliases {ada.id #("ada") morgan.id #("morgan")
              street.id #("alder close") lane.id #("wren lane")}
    :details {street.id "Alder Close is paved. Wren Weigh House stands beside the street, with a public Sack Step outside."
              lane.id "Wren Lane meets Alder Close. From the turn you can see the way back along the street."
              house.id "Wren Weigh House has a wooden door and a wide window."}
    :answers {"where is the route sheet" sheet-place
              "what did ada promise" promise-state
              "where does the arrow point" arrow-state
              "what is the plan" plan-state
              "what is on the sheet" sheet-work
              "what happened to the cutout" notch-state}
    :village v))

(setv common
  #("point the arrow out to morgan"
    "where is the route sheet"
    "follow the line with ada"
    "recall the promise with morgan"
    "what did ada promise"
    "go to wren lane"
    "test the turn at wren lane"
    "where does the arrow point"
    "go to alder close"
    "show the turn to ada"))

(setv walkthroughs
  {"map-end"
   (+ common
      #("choose a street map with ada"
        "where is the route sheet"
        "borrow the map sheet from morgan"
        "where is the route sheet"
        "draw a street line on route sheet"
        "what is on the sheet"
        "where is the route sheet"
        "set the map on the stand with ada"
        "where is the route sheet"
        "try the street line with ada"
        "finish the street map with morgan"))
   "game-end"
   (+ common
      #("choose a turn game with ada"
        "where is the route sheet"
        "borrow the game sheet from morgan"
        "where is the route sheet"
        "fold a turn in route sheet"
        "what is on the sheet"
        "where is the route sheet"
        "set the game in the square with ada"
        "where is the route sheet"
        "play the first turn with ada"
        "finish the turn game with morgan"))})

(setv optional-walkthroughs
  {"game-end"
   (+ common
      #("ask ada about the door"
        "ask morgan how the arrow happened"
        "what happened to the cutout"
        "ask morgan to show the cutout"
        "what happened to the cutout"
        "turn the point of arrow cutout"
        "what happened to the cutout"
        "choose a turn game with ada"
        "what is the plan"
        "where is the route sheet"
        "borrow the game sheet from morgan"
        "where is the route sheet"
        "fold a turn in route sheet"
        "what is on the sheet"
        "set the game in the square with ada"
        "where is the route sheet"
        "play the first turn with ada"
        "finish the turn game with morgan"))})
