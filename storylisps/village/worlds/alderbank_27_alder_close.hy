"An unexpected roll outside Morgan's home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "alderbank-27-alder-close")
      street (v.fact "alder-close")
      lane (v.fact "wren-lane")
      morgan (v.fact "morgan-dill")
      ada (v.fact "ada-firth")
      stand "roll-scene-stand"
      board "roll-scene-board"
      button "roll-scene-button"
      patch "roll-scene-patch"
      tray "roll-scene-tray"
      frame "roll-scene-frame")

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get morgan.fields "pronouns") "they")
             (= (get ada.fields "pronouns") "she")))
(assert (= (morgan.one "home") home.id))
(assert (in lane.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("alderbank-27-alder-close" "alder-close" "wren-lane"
                     "morgan-dill" "ada-firth"))

(defn board-place [w]
  (at-item w board))

(defn button-place [w]
  (at-item w button))

(defn prediction [w]
  (if (in "predict" w.story)
    "You predicted that the button would stay on the board when released."
    "You haven't made a prediction about the button yet."))

(defn roll-result [w]
  (cond
    (in "roll-test" w.story)
      "When you released the button, it rolled off the board onto the clear patch."
    (in "predict" w.story)
      "You predicted that the button would stay, but you haven't released it yet."
    True
      "Morgan has stopped the button with a finger. It hasn't been released for a test."))

(defn bend-result [w]
  (if (in "trace" w.story)
    "Morgan felt one corner give under a finger; the board isn't flat all the way across."
    "Morgan hasn't yet followed the corner with you."))

(defn chosen-place [w]
  (cond
    (in "flat-place" w.story) "The board is on the tray."
    (in "upright-place" w.story) "The board is in the upright frame."
    (in "choose-flat" w.story) "You chose the tray; the board hasn't been moved there yet."
    (in "choose-upright" w.story) "You chose the frame; the board hasn't been moved there yet."
    (in "options" w.story) "The tray and the frame are both waiting for a choice."
    True "No place has been chosen for the board yet."))

(defn next-move [w]
  (cond
    (in "flat-end" w.story) "The board and button remain together on the tray."
    (in "upright-end" w.story) "The board remains in the frame and the button is on the tray."
    (in "flat-button" w.story) "The button is on the board on the tray."
    (in "upright-button" w.story) "The button is on the tray and the board is in the frame."
    (in "flat-place" w.story) "The board is on the tray; the button is still on the patch."
    (in "upright-place" w.story) "The board is in the frame; the button is still on the patch."
    (in "roll-test" w.story) "The button rolled onto the patch."
    True "The button is on the board."))

(setv story-type
 (connected-story
  "Morgan and the Rolling Button"
  street.id
  "A wooden button starts to roll across a board outside 27 Alder Close. Morgan catches it with one finger just before it reaches the edge. The board has moved back and forth on its little stand, although Morgan thought it was flat. Ada, passing on Alder Close, stops short. ‘I'd like the path clear,’ she says. Morgan looks at the button. ‘I'd like to know why it moved.’"
  "Make a prediction, test the board, and help Morgan and Ada give it a useful place."
  {"flat-end" #("board-on-tray" "The board rests flat on the tray, with the button on top.")
   "upright-end" #("board-in-frame" "The board stands in the frame, and the button rests on the tray.")}
  #(
   (Beat "predict" "predict-stay" morgan.id
    "You tell Morgan that you think the button will stay on the board when it is released. They keep a finger on it and give you a quick smile. ‘I thought so too. I set this board out here when I want to check a surface in daylight.’ Ada bends to see the edge. ‘Then let's find out before anyone moves the stand.’"
    "You predicted that the button would stay."
    :pattern "predict the button will stay with ?thing")

   (Beat "routine" "hear-routine" morgan.id
    "Morgan tells you how they usually set a small wooden piece on the stand, then sight along its edge. ‘I saw the near edge sitting down and thought the whole board was flat,’ they say. Their finger still holds the button. Ada points at the far corner, but from here the shadow is too narrow to tell what is under it."
    "Morgan explained the edge they saw and kept the button still."
    :after #("predict") :pattern "hear the routine from ?thing")

   (Beat "roll-test" "release-button" button
    "You put a finger against the button while Morgan takes theirs away. Then you lift your finger. The button rolls across the board, slips over the edge and lands on a clear patch of paving with a little click. ‘Oh,’ says Morgan. ‘I was wrong about it staying.’ Ada watches the button settle; nobody has moved the board yet."
    "The released button rolled from the board onto the patch."
    :after #("routine") :reveal #(#(button patch))
    :pattern "release ?thing for the test")

   (Beat "trace" "trace-corner" board
    "You press the corner Ada noticed, then let it rise. Morgan puts a fingertip beside yours and feels a small give. They sight along the edge again, this time from the other side. ‘That near edge was down, but this corner wasn't,’ they say. The board has a bend. The button is no longer needed to show where it led."
    "You and Morgan found a bend at the corner."
    :after #("roll-test") :pattern "trace the corner of ?thing")

   (Beat "options" "compare-places" ada.id
    "Ada brings your attention to two places already beside the stand. A shallow tray has room for the board to lie down; a wooden frame can hold it upright. ‘The tray lets Morgan keep working at the surface,’ she says. ‘The frame would leave the tray clear for the button.’ Morgan wants to see the bend again, whichever place you choose."
    "Ada compared the tray and the upright frame."
    :after #("trace") :pattern "compare the places with ?thing")

   (Beat "choose-flat" "choose-tray" ada.id
    "You choose the tray. Ada nods toward its broad bottom. ‘That gives you room to work across it,’ she says. Morgan wants the bent corner near the outside edge, where a finger can reach it. The choice has not moved anything: the board is still on the stand and the button is still on the paving. You can make the move yourself."
    "You chose the tray without moving the board."
    :after #("options") :group "board-place"
    :pattern "choose the tray with ?thing")

   (Beat "flat-place" "slide-to-tray" board
    "You lift the board clear of the stand and set it on the tray, with the bent corner toward the outside. Wood taps wood. Morgan steadies the tray while you let go, then removes their hands. Ada can pass the stand without brushing the board. The button remains on the patch; it has not followed the board to its new place."
    "You moved the board from the stand to the tray."
    :after #("choose-flat") :reveal #(#(board tray))
    :pattern "settle ?thing on the tray")

   (Beat "flat-button" "return-to-board" button
    "You pick up the button from the paving and set it on the board, away from the bent corner. Morgan watches it closely. It stays where you set it for this moment. ‘Now I can see both the button and the corner,’ they say. Ada leans in without reaching across the stand, then steps back to give you room."
    "You moved the button from the patch onto the board."
    :after #("flat-place") :reveal #(#(button board))
    :pattern "return ?thing to the board")

   (Beat "flat-test" "press-flat-corner" board
    "At Morgan's request, you press the corner lightly and release it. The button turns a little but stays on the board. ‘That's different from the first release,’ Morgan says. They sight along the wood without claiming that the bend has gone. Ada likes being able to see the small button against the board rather than having it underfoot."
    "You tested the corner with the board on the tray."
    :after #("flat-button") :pattern "press the corner of ?thing on the tray")

   (Beat "flat-end" "finish-tray" morgan.id
    "Morgan brings their eye level with the board and points to the small line of shade under the corner. ‘I can work from here,’ they say. The button stays on the board, and the board stays on the tray. Ada passes on the clear side of the stand. ‘I still think the other place was good,’ she says, ‘but this one lets you see it.’"
    "The board remains on the tray with the button on it."
    :after #("flat-test") :pattern "finish the tray arrangement with ?thing")

   (Beat "choose-upright" "choose-frame" ada.id
    "You choose the frame. Ada smiles. ‘I'd like the broad tray clear, and the board won't lie across it,’ she says. Morgan wants the bent corner at the top so they can sight down the edge. Nothing has moved with the choice: the board is on the stand and the button is on the paving. The frame is ready beside them."
    "You chose the frame without moving the board."
    :after #("options") :group "board-place"
    :pattern "choose the frame with ?thing")

   (Beat "upright-place" "stand-in-frame" board
    "You lift the board off the stand, turn it upright and settle its lower edge in the frame. Morgan keeps the frame steady while you let go. The bent corner is at the top, where they can sight down the edge. Ada steps past on the clear side. The button is still on the patch; the tray beside the frame is empty."
    "You moved the board from the stand into the frame."
    :after #("choose-upright") :reveal #(#(board frame))
    :pattern "stand ?thing in the frame")

   (Beat "upright-button" "set-on-tray" button
    "You pick up the button and set it on the tray beside the upright board. It makes a small wooden tap and stays there. Ada points out that she can see it from the path now. Morgan looks from the button to the board's upper corner. ‘Good. I don't have to balance it on an edge while I look.’"
    "You moved the button from the patch onto the tray."
    :after #("upright-place") :reveal #(#(button tray))
    :pattern "set ?thing on the tray")

   (Beat "upright-test" "sight-upright-edge" board
    "You sight down the upright edge with Morgan. Against the straight side of the frame, the small bend is easier to see. Morgan touches the upper corner, then takes their hand away. The board remains in the frame. ‘I was looking along the wrong edge before,’ they say. Ada can reach the button on the tray without touching the board."
    "You and Morgan looked at the bend against the frame."
    :after #("upright-button") :pattern "sight the edge of ?thing in the frame")

   (Beat "upright-end" "finish-frame" ada.id
    "Ada passes the stand and stops beside the tray. ‘There's room for the button, and room for me,’ she says. Morgan gives the upright board another long look. They can see the bent corner above the frame. The button stays on the tray, separate from the board. Morgan smiles at Ada. ‘You may have your clear path after all.’"
    "The board remains in the frame and the button on the tray."
    :after #("upright-test") :pattern "finish the frame arrangement with ?thing")

   (Beat "ada-space" "ask-space" ada.id
    "Ada indicates the strip of paving she wants to keep clear. ‘I come this way with things in my hands,’ she says. ‘I don't want to have to watch my feet the whole time.’ She isn't asking Morgan to abandon the board. She would like a place for it that leaves a person enough room to pass without brushing it."
    "Ada explained why she wants a clear way past."
    :pattern "ask ?thing about passing")

   (Beat "morgan-wood" "ask-wood" morgan.id
    "Morgan turns a hand palm up. ‘A board can look straight from one side and still have a corner that gives,’ they say. Their voice is low, and they wait while you look at the wood. ‘I like to use the light before I decide what to do with it. A quick look from one end isn't always enough for me.’"
    "Morgan described why they look at wood from more than one side."
    :pattern "ask ?thing about the wood")

   (Beat "ada-witness" "hear-witness" ada.id
    "Ada taps the paving with the toe of her boot. ‘I saw the button come off the edge and land here,’ she says. ‘I didn't see the far corner until you pressed it.’ She laughs at herself. ‘I was watching where I might put my feet, not watching the board.’ Her account is of the earlier roll, not another test."
    "Ada described what she saw during the earlier roll."
    :after #("roll-test") :pattern "hear what ?thing saw")

   (Beat "morgan-surprise" "ask-surprise" morgan.id
    "Morgan admits that the roll surprised them. ‘I saw one edge lying down, and I let that stand for the whole board.’ They make a little line in the air with a finger. ‘I didn't see the button's path until it moved.’ They don't ask for the button to be rolled again; the first result was plain enough."
    "Morgan explained their earlier mistake."
    :after #("roll-test") :pattern "ask ?thing about the surprise")

   (Beat "ada-tray" "ask-tray" ada.id
    "Ada runs a finger along the tray's rim. ‘It's shallow enough that Morgan can reach across it,’ she says. ‘A little thing can sit inside rather than out on the paving.’ She gives the tray a gentle tap. ‘It isn't a promise that a round thing will never roll. It is a place where we can see one.’"
    "Ada described the shallow tray."
    :pattern "ask ?thing about the tray")

   (Beat "morgan-frame" "ask-frame" morgan.id
    "Morgan points out the two sides of the wooden frame. ‘An upright board can rest between them, with an edge to sight along,’ they say. They tilt their head as if looking down an imaginary board. ‘That would leave the broad tray available for something small. I would have to take the board out again to work across its face.’"
    "Morgan described what the frame would make easy and what it would not."
    :pattern "ask ?thing about the frame")

   (Beat "feel-corner" "feel-bend" board
    "You put a fingertip on the corner Morgan identified. The wood gives a little under the pressure. Morgan holds a hand beside it so you can see the edge, then lets you take your finger away. ‘That's the part I missed,’ they say. You have not made it straight; the small bend can still be seen and felt."
    "You felt the corner without straightening it."
    :after #("trace") :pattern "feel the bend in ?thing")
  )
  :rooms [street.id lane.id home.id]
  :closed [home.id]
  :cast {morgan.id street.id ada.id street.id}
  :props {stand street.id board stand button board patch street.id
          tray street.id frame street.id}
  :local
   {stand (Entity "feature" "the little stand" #("stand")
           "A small wooden stand beside the public path.")
    board (Entity "feature" "the board" #("board")
           "A small wooden board with a corner that gives a little.")
    button (Entity "feature" "the wooden button" #("button")
            "A round wooden button, small enough to roll across the board.")
    patch (Entity "feature" "the clear patch" #("patch")
           "A clear patch of paving beside the stand.")
    tray (Entity "feature" "the shallow tray" #("tray")
          "A broad wooden tray with a shallow rim.")
    frame (Entity "feature" "the upright frame" #("frame")
           "A wooden frame with room to hold the board upright.")}
  :fixtures [stand board button patch tray frame]
  :open-holders {stand "on" board "on" patch "on" tray "on" frame "in"}
  :aliases {morgan.id #("morgan") ada.id #("ada")}
  :answers {"where is the board" board-place
            "where is the button" button-place
            "what did i predict" prediction
            "what happened to the button" roll-result
            "what did morgan notice" bend-result
            "which place did we choose" chosen-place
            "what is in place now" next-move}
  :village v))

(setv common
 #("predict the button will stay with morgan"
   "what did i predict"
   "where is the board"
   "where is the button"
   "hear the routine from morgan"
   "what happened to the button"
   "release button for the test"
   "where is the board"
   "where is the button"
   "what happened to the button"
   "trace the corner of board"
   "what did morgan notice"
   "compare the places with ada"
   "which place did we choose"))

(setv flat-route
 #("choose the tray with ada"
   "which place did we choose"
   "where is the board"
   "where is the button"
   "settle board on the tray"
   "where is the board"
   "where is the button"
   "which place did we choose"
   "return button to the board"
   "where is the board"
   "where is the button"
   "what is in place now"
   "press the corner of board on the tray"
   "finish the tray arrangement with morgan"))

(setv upright-route
 #("choose the frame with ada"
   "which place did we choose"
   "where is the board"
   "where is the button"
   "stand board in the frame"
   "where is the board"
   "where is the button"
   "which place did we choose"
   "set button on the tray"
   "where is the board"
   "where is the button"
   "what is in place now"
   "sight the edge of board in the frame"
   "finish the frame arrangement with ada"))

(setv walkthroughs
 {"flat-end" (+ common flat-route)
  "upright-end" (+ common upright-route)})

(setv optional-common
 (+ common
    #("ask ada about passing"
      "ask morgan about the wood"
      "hear what ada saw"
      "ask morgan about the surprise"
      "ask ada about the tray"
      "ask morgan about the frame"
      "feel the bend in board")))

(setv optional-walkthroughs
 {"flat-end" (+ optional-common flat-route)
  "upright-end" (+ optional-common upright-route)})
