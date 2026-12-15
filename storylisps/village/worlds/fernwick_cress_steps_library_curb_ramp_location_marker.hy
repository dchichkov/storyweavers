"Sam and Hal test an arrow that seems to follow a wooden marker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "cress-steps-library-curb-ramp-location-marker")
      library (v.fact "cress-steps-library")
      ramp (v.fact "cress-steps-library-curb-ramp")
      street (v.fact "cress-lane")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      shelf "cress-trial-keeper-shelf"
      tray "cress-trial-tray"
      board "cress-trial-board"
      paper "cress-trial-arrow-sheet"
      ledge "cress-trial-low-ledge"
      card "cress-trial-spare-card")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (and (= (marker.one "owner") library.id)
             (= (marker.one "kept-at") ramp.id)
             (= (get marker.fields "slot") "shelf")))
(assert (and (marker.allowed? "shift" sam.id)
             (marker.allowed? "lend" sam.id)))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")
             (in hal.id (library.targets "workers"))))
(assert (and (= (street.attribute "access") "open")
             (= (get ramp.fields "setting") "inside")
             (= (ramp.one "building") library.id)
             (= (library.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("cress-steps-library-curb-ramp-location-marker"
                     "cress-steps-library" "cress-steps-library-curb-ramp"
                     "cress-lane" "sam-flint" "hal-amin"))

(defn marker-place [w]
  (at-item w marker.id))

(defn paper-place [w]
  (at-item w paper))

(defn prediction [w]
  (cond
    (in "nudge" w.story)
      "You predicted the marker could move without taking the paper with it. Sam thought the paper might slide. When Sam gently pushed the marker, the sheet went with it."
    (in "predict" w.story)
      "You predicted the marker could move without taking the paper with it. Sam thinks the paper might slide."
    True
      "You haven't offered a prediction yet."))

(defn trial-state [w]
  (cond
    (in "slip-sheet" w.story)
      "You drew the sheet out while Sam held the marker still. The sheet went to the tray and the marker went onto the board."
    (in "lift-marker" w.story)
      "Sam lifted the marker to the tray. The arrow sheet stayed on the board."
    (in "choose-slip" w.story)
      "You chose to draw out the sheet while Sam holds the marker. Neither has moved for that test yet."
    (in "choose-lift" w.story)
      "You chose to have Sam lift the marker. Neither has moved for that test yet."
    (in "nudge" w.story)
      "The marker and sheet slid from the tray to the board together. You haven't chosen how to test them separately."
    True
      "The separate test hasn't been chosen."))

(defn arrow-state [w]
  (cond
    (in "slip-sheet" w.story)
      "The arrow is on the sheet you drew onto the tray, not on the marker."
    (in "lift-marker" w.story)
      "The arrow stayed on the sheet on the board when Sam lifted the marker."
    (in "nudge" w.story)
      "Hal saw the arrow move with the marker. The arrow is on the sheet under it; the sheet and marker are now on the board."
    True
      "The arrow is drawn on the loose sheet. It sticks out where Hal can see it."))

(defn sam-plan [w]
  (cond
    (in "slip-sheet" w.story)
      "Sam held the marker while you drew out the sheet, then set it on the board."
    (in "lift-marker" w.story)
      "Sam lifted the marker and set it on the tray."
    (in "set-marker" w.story)
      "Sam set the marker on the sheet. Sam can shift or lend it; it belongs to the library."
    (in "fetch" w.story)
      "Sam brought the marker out and holds it. It belongs to the library."
    True
      "The marker belongs to the library. Sam can shift or lend it."))

(setv story-type
 (connected-story
  "Sam and Hal's Traveling Arrow"
  street.id
  "An arrow slides across a tray on Cress Lane. Hal catches the sheet with one finger before it reaches the edge. ‘I only wanted to show Sam which way to turn it,’ he says. Sam looks at the loose paper, then at you. A low board stands beside the tray, its top level with the tray's top. The Curb Ramp marker is inside the library, on its high shelf. Can you predict what will happen when Sam moves it on the paper?"
  "Make a prediction, watch the marker and sheet move, then test the result in one of two ways."
  {"slip-end" #("sheet-drawn-out"
                 "The marker rests on the board; the arrow sheet is on the tray.")
   "lift-end" #("marker-lifted"
                 "The marker rests on the tray; the arrow sheet is on the board.")}
  #(
   (Beat "predict" "offer-prediction" sam.id
    "You point to the arrow and suggest that the marker can move across the paper without taking the paper along. Sam squints at the tray. ‘I'm not so sure. A light sheet can slide too.’ Hal grins. ‘Then let's find out before I draw anything else.’ Sam offers to bring the library's marker out. The paper stays where Hal caught it."
    "You predicted that the marker would move without the sheet."
    :pattern "offer ?thing a prediction")
   (Beat "fetch" "fetch-marker" sam.id
    "Sam goes inside and returns with the Curb Ramp location marker from its high shelf. They hold the oval in their left hand. The wood is tan, the trim gray, and both broad sides are plain. ‘No arrow on this one,’ Sam says. Hal holds the sheet flat on the tray and leaves the drawn arrow showing at one end."
    "Sam brought the library marker out and holds it."
    :after #("predict") :reveal #(#(marker.id sam.id))
    :pattern "ask ?thing to bring the marker")
   (Beat "set-marker" "settle-marker" sam.id
    "At your suggestion, Sam lowers the marker onto the arrow sheet. It covers the middle of the paper, but the arrow still sticks out. The sheet rests on the tray, close to the board. Hal lets go and watches the paper's edge. ‘I'll keep my hands back,’ he says. Sam places a finger at the round edge of the oval."
    "Sam placed the marker on the arrow sheet."
    :after #("fetch") :reveal #(#(marker.id paper))
    :pattern "settle the marker with ?thing")
   (Beat "nudge" "nudge-marker" sam.id
    "Sam gives the marker a gentle push toward the board. The paper slides with it, across the join from tray to board. The arrow travels too. Hal blinks. ‘I thought the wood had moved over the paper!’ Sam lifts their finger. The marker is still on the sheet, now on the board. Your first idea didn't fit what happened this time."
    "The sheet carried the marker from the tray onto the board."
    :after #("set-marker") :reveal #(#(paper board))
    :pattern "nudge the marker with ?thing")
   (Beat "compare" "compare-tests" hal.id
    "Hal bends to see the edge of the sheet. ‘We could keep the wood still and draw the paper out,’ he says. Sam points to the clear tray. ‘Or I could lift the wood and leave the paper where it is.’ Hal wants to know which thing carries the arrow. Both tests would separate them; neither has happened yet."
    "Hal and Sam offered two ways to separate the marker and sheet."
    :after #("nudge") :pattern "compare the tests with ?thing")

   (Beat "choose-slip" "choose-slip" sam.id
    "You choose the paper test. Sam puts a finger close to the marker but doesn't touch it yet. ‘I'll hold the wood in place while you draw the sheet out,’ they say. Hal sets his hands at his sides so he can watch both edges. The marker remains on the sheet, and the sheet remains on the board."
    "You chose to draw out the sheet; nothing moved yet."
    :after #("compare") :group "separate-choice"
    :pattern "choose the sheet test with ?thing")
   (Beat "slip-sheet" "draw-sheet" sam.id
    "Sam steadies the marker with two fingers. You take the end of the sheet and draw it onto the tray. The arrow comes with your hand, while Sam lowers the marker onto the bare board. Hal follows the arrow with his eyes. ‘There it is. It wasn't on the wood at all.’ The two things now rest apart."
    "You drew the sheet to the tray while Sam kept the marker on the board."
    :after #("choose-slip") :reveal #(#(paper tray) #(marker.id board))
    :pattern "draw the sheet with ?thing")
   (Beat "slip-witness" "trace-arrow" hal.id
    "You trace the arrow in the air above the sheet. Hal leans across the tray, then looks back at the plain oval on the board. ‘I saw them travel together, so I thought the marker had slipped over the paper,’ he says. ‘But the paper went too.’ He sounds pleased rather than cross about being wrong."
    "Hal compared what he first saw with the separated objects."
    :after #("slip-sheet") :pattern "trace the arrow for ?thing")
   (Beat "slip-end" "finish-sheet" sam.id
    "Sam takes their hand away from the marker. It stays on the board; the sheet stays on the tray with its arrow in view. ‘Your hand moved one, mine held the other,’ they say. Hal turns toward the library, still with a smile. ‘Next time I'll watch the edge of the paper as well as the middle.’"
    "The marker remains on the board and the sheet on the tray."
    :after #("slip-witness") :pattern "finish the sheet test with ?thing")

   (Beat "choose-lift" "choose-lift" sam.id
    "You choose the lifting test. Sam opens their hand over the marker without picking it up. ‘I'll move the wood to the tray and leave the sheet alone,’ they say. Hal crouches beside the board so he can watch the arrow's tip. The marker is still on the sheet; the sheet is still on the board."
    "You chose to lift the marker; nothing moved yet."
    :after #("compare") :group "separate-choice"
    :pattern "choose the lift test with ?thing")
   (Beat "lift-marker" "lift-marker" sam.id
    "Sam lifts the wooden oval clear of the sheet and sets it on the tray. The arrow doesn't follow. It stays on the paper on the board, exactly where Hal is watching. ‘Oh!’ he says. He looks at the plain side of the marker, then back at the arrow. Sam leaves a little space between the tray and the sheet."
    "Sam moved the marker to the tray and left the sheet on the board."
    :after #("choose-lift") :reveal #(#(marker.id tray))
    :pattern "lift the marker with ?thing")
   (Beat "lift-witness" "point-arrow" hal.id
    "You point to the arrow's tip on the board. Hal holds a finger beside it without moving the sheet. ‘I saw that tip travel when Sam pushed the oval,’ he says. ‘I missed the sheet traveling under it.’ Sam turns the plain marker in their hand only in a small gesture above the tray, then leaves it where it is."
    "Hal noticed that the arrow stayed with the sheet."
    :after #("lift-marker") :pattern "point out the arrow to ?thing")
   (Beat "lift-end" "finish-lift" sam.id
    "Sam draws their hand back from the tray. The marker stays there, separate from the arrow sheet on the board. Hal looks from one to the other and laughs softly. ‘I was ready to draw a second arrow. This one told us more than I thought.’ Sam nods. ‘It helped that you kept watching its tip.’"
    "The marker remains on the tray and the sheet on the board."
    :after #("lift-witness") :pattern "finish the lift test with ?thing")

   (Beat "library-talk" "hear-library" hal.id
    "Hal taps the edge of the tray. ‘I want a way to show where things belong without drawing on the library's marker,’ he says. ‘The paper arrow was only my idea for a quick test.’ From the lane, you can see the library's wide window. Hal keeps the little experiment outside where all three of you have room to watch."
    "Hal wants to test a direction without marking the library's marker."
    :pattern "hear ?thing on the library")
   (Beat "wood-talk" "hear-wood" sam.id
    "Sam describes the marker: an oval of light wood, with gray trim and a plain side on each face. ‘The round edge is easy to hold,’ they say. ‘That doesn't tell me which way a loose sheet will go under it.’ Sam likes to find out by moving one thing at a time, even if the first try moves two."
    "Sam described the marker and the loose sheet."
    :pattern "hear ?thing on the wood")
   (Beat "arrow-talk" "hear-arrow" hal.id
    "Hal explains why he drew the arrow on a separate sheet. ‘I could point at it while we spoke, and I wouldn't need to mark the wood.’ He makes an arrow in the air with one finger. ‘I wanted to see it move. I didn't think enough about what might carry it.’ His soft voice is almost lost under passing footsteps."
    "Hal explained why the arrow is on a separate sheet."
    :pattern "hear ?thing on the arrow")
   (Beat "shelf-talk" "hear-shelf" sam.id
    "Sam points through the library window. ‘The Curb Ramp is inside. The marker is kept at a high shelf there, not out on the lane.’ They have permission to shift or lend it, and the library owns it. ‘I can bring it out for this,’ Sam says. ‘I'd rather not write on its plain wood just to settle a guess.’"
    "Sam explained where the marker is kept and who may shift it."
    :pattern "hear ?thing on the shelf")
   (Beat "slide-card" "slide-card" card
    "You slide the spare card from the low ledge onto the tray. It makes a dry little sound against the surface. Hal watches its corner pass the join beside the board. ‘That one moved because your hand moved it,’ he says. The card is separate from the arrow sheet; you haven't touched the sheet or the marker by moving it."
    "You moved the spare card from the ledge to the tray."
    :reveal #(#(card tray)) :pattern "slide ?thing onto the tray")
   (Beat "card-talk" "hear-card" hal.id
    "Hal rests a finger beside the spare card on the tray. ‘The edge was easy to follow because nothing covered it,’ he says. He lifts his finger without moving the card. ‘The arrow sheet is larger, and the marker can hide its middle. I'll watch the part that sticks out.’ He gives the card a small nod of approval."
    "Hal noticed that the spare card's edge was easy to follow."
    :after #("slide-card") :pattern "hear ?thing on the card")
   (Beat "first-sight" "recall-first" sam.id
    "Sam shows the direction of the first push with an empty hand. ‘I moved my finger toward the board. The paper came along, and the arrow came with the paper.’ They pause. ‘I expected the sheet might slide, but I didn't know how far. Hal saw the arrow move; it took another look to see what carried it.’"
    "Sam recalled the first push without claiming a later test has happened."
    :after #("nudge") :pattern "recall the first push with ?thing")
   (Beat "edge-talk" "hear-edge" hal.id
    "Hal holds two fingers a little way apart. ‘When things overlap, I can miss an edge,’ he says. ‘The arrow sticking out gives me something to follow, but I have to follow the sheet too.’ He asks you to say when you see a gap between the wood and paper. He wants to catch that moment himself."
    "Hal wants to watch for a gap between marker and paper."
    :after #("nudge") :pattern "hear ?thing on the edge")
   )
  :rooms [street.id library.id ramp.id]
  :cast {sam.id street.id hal.id street.id}
  :props {marker.id shelf
          shelf ramp.id
          tray street.id
          board street.id
          paper tray
          ledge street.id
          card ledge}
  :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                  "A high shelf inside the Curb Ramp. It is for the keeper.")
          tray (Entity "feature" "low tray" #("tray")
                 "A low tray with a flat top, level with the board beside it.")
          board (Entity "feature" "low board" #("board")
                  "A flat board beside the tray, with its top at the same height.")
          paper (Entity "feature" "arrow sheet" #("sheet" "paper")
                  "A loose sheet with an arrow drawn near one end.")
          ledge (Entity "feature" "low ledge" #("ledge")
                  "A low ledge beside the little outdoor test.")
          card (Entity "feature" "spare card" #("card")
                 "A small plain card, separate from the arrow sheet.")}
  :details {street.id "Cress Lane is paved. Outside the library, a low tray and board stand side by side."
            library.id "The library has a wide window and a wooden door."
            ramp.id "The Curb Ramp is a public waiting place inside the library."}
  :aliases {sam.id #("sam") hal.id #("hal") marker.id #("marker" "oval")}
  :fixtures [marker.id shelf tray board paper ledge card]
  :open-holders {tray "on" board "on" paper "on" ledge "on"}
  :answers {"where is the marker" marker-place
            "where is the paper" paper-place
            "what was the prediction" prediction
            "what is the test" trial-state
            "where is the arrow" arrow-state
            "what is sam doing" sam-plan}
  :village v))

(setv common
 #("offer sam a prediction"
   "what was the prediction"
   "where is the marker"
   "ask sam to bring the marker"
   "where is the marker"
   "where is the paper"
   "settle the marker with sam"
   "where is the marker"
   "where is the paper"
   "nudge the marker with sam"
   "where is the marker"
   "where is the paper"
   "what was the prediction"
   "where is the arrow"
   "compare the tests with hal"
   "what is the test"))

(setv walkthroughs
 {"slip-end"
   (+ common
      #("choose the sheet test with sam"
        "what is the test"
        "where is the marker"
        "where is the paper"
        "draw the sheet with sam"
        "where is the marker"
        "where is the paper"
        "where is the arrow"
        "what is the test"
        "trace the arrow for hal"
        "finish the sheet test with sam"))
  "lift-end"
   (+ common
      #("choose the lift test with sam"
        "what is the test"
        "where is the marker"
        "where is the paper"
        "lift the marker with sam"
        "where is the marker"
        "where is the paper"
        "where is the arrow"
        "what is the test"
        "point out the arrow to hal"
        "finish the lift test with sam"))})

(setv optional-walkthroughs
 {"slip-end"
   (+ common
      #("hear hal on the library"
        "hear sam on the wood"
        "hear hal on the arrow"
        "hear sam on the shelf"
        "slide card onto the tray"
        "hear hal on the card"
        "recall the first push with sam"
        "hear hal on the edge"
        "choose the sheet test with sam"
        "what is the test"
        "where is the marker"
        "where is the paper"
        "draw the sheet with sam"
        "where is the marker"
        "where is the paper"
        "what is sam doing"
        "trace the arrow for hal"
        "finish the sheet test with sam"))})
