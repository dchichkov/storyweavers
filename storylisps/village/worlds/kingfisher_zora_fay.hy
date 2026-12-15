(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      vik (v.fact "vik-crow")
      road (v.fact "dock-end")
      home (v.fact "kingfisher-27-dock-end")
      stall (v.fact "dock-tea-stall")
      shed (v.fact "leat-road-lifeguard-shed"))

(assert (and (= (get zora.fields "pronouns") "she")
             (= (get zora.fields "role") "driver")
             (= (get eli.fields "pronouns") "he")
             (= (get vik.fields "pronouns") "he")))
(assert (and (in eli.id (zora.targets "child"))
             (in zora.id (eli.targets "parent"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "kingfisher-way" (road.targets "joins"))))
(assert (and (stall.allowed? "manage" vik.id)
             (shed.allowed? "manage" zora.id)))

(setv entry-room road.id
      anchor-facts #("zora-fay" "eli-fay" "vik-crow" "dock-end"
                     "kingfisher-27-dock-end" "dock-tea-stall"
                     "leat-road-lifeguard-shed")
      tray "zf-deadline-tray"
      curb "zf-deadline-curb"
      board "zf-deadline-board"
      note "zf-deadline-note"
      drawing "zf-deadline-drawing"
      pencil "zf-deadline-pencil")

(defn note-place [w] (at-item w note))
(defn drawing-place [w] (at-item w drawing))

(defn waiting-plan [w]
  (cond
    (in "note-end" w.story)
      "Eli's drawing must wait for Zora's return. Vik has the note."
    (in "drawing-end" w.story)
      "Vik's note must wait for Zora's return. Zora has the drawing."
    (in "choose-note" w.story)
      "The note comes first. The drawing will have to wait; choosing has not moved it."
    (in "choose-drawing" w.story)
      "The drawing comes first. The note will have to wait; choosing has not moved it."
    (in "weigh-time" w.story)
      "There is time to finish one errand before Zora leaves. The choice is still open."
    True "No one has decided which errand can wait."))

(defn ink-state [w]
  (cond
    (in "read-note" w.story)
      (+ "Eli's hand smeared part of the note, but Zora read the date and the number aloud. "
         (note-place w))
    (in "blot-note" w.story)
      (+ "Eli tried to blot the wet note and smeared the writing. "
         (note-place w))
    (in "steady-tray" w.story)
      (+ "The note slipped onto the damp curb. "
         (note-place w))
    True "The note is on the tray. Its writing has not been smudged."))

(defn eli-memory [w]
  (cond
    (in "blot-note" w.story)
      "Eli tried to dry the note with his hand. He saw the ink move and told the others."
    (in "steady-tray" w.story)
      "Eli saw the note slip. He has not tried to blot it."
    True "Eli is holding the edge of the tray while Zora tries to steady it."))

(defn departure-state [w]
  (if (or (in "note-end" w.story) (in "drawing-end" w.story))
      "Zora has left in the van."
      "Zora has not left yet."))

(defn board-state [w]
  (if (= (.get w.positions drawing) board)
      "Eli's drawing is on the board."
      "The board is not holding Eli's drawing."))

(setv story-type
 (connected-story
  "The Note at the Curb"
  road.id
  "A tray tips at the edge of Dock End. Zora has one hand on it and is trying to keep two sheets from sliding away. Eli holds the other edge; Vik reaches toward them from the tea stall. The van Zora is to drive is due at the bend any moment. A damp mark shines on the curb below."
  "Help Zora, Eli and Vik decide which of two errands to finish before the van leaves."
  {"note-end" #("note-before-van" "Vik has the note. Eli's drawing is still on the tray.")
   "drawing-end" #("drawing-before-van" "Zora has Eli's drawing. The note is still at the curb.")}
  #(
   (Beat "steady-tray" "steady-tray" zora.id
    "You catch the near edge of the tray. Zora gets her hand under the other side, but the top sheet slides across the rim before either of you can stop it. It lands on the damp curb with a soft thump. Eli's drawing stays on the tray. ‘Oh, that's the note for Vik,’ Zora says. A line of wet slowly moves into one corner."
    "The note slipped from the tray onto the damp curb."
    :reveal #(#(note curb))
    :pattern "steady the tray with ?thing")

   (Beat "blot-note" "blot-note" eli.id
    "Eli kneels before anyone can fetch a cloth. ‘I can dry it,’ he says, and presses his palm onto the wet corner. When he lifts it, blue ink crosses the numbers. His face falls. ‘I made it worse.’ Vik bends down beside him, not touching the sheet. Zora tells Eli to leave it there while they see what can still be read."
    "Eli's attempt to blot the note smudged the ink."
    :after #("steady-tray")
    :pattern "watch the wet corner with ?thing")

   (Beat "read-note" "read-note" zora.id
    "Zora crouches beside Vik and reads what she can. ‘Two sacks of tea, tomorrow,’ she says softly. Vik follows the marks with a finger held above the paper. The date is still there, though one number has a blue tail. ‘That's the order I was waiting for,’ he says. He wants the note, but he wants Zora to confirm it before she goes."
    "Zora read the order and Vik recognized it."
    :after #("blot-note")
    :pattern "read the wet note with ?thing")

   (Beat "weigh-time" "weigh-time" zora.id
    "A van sounds a warning beyond the bend. Zora looks up. Vik needs the note lifted and its wet writing confirmed before she leaves. Eli needs his drawing flattened and folded small enough for her to carry into the van. ‘I can stay for one,’ she says. ‘Please choose with me. The other will wait until I come back.’ Neither sheet moves."
    "There is time for one errand before Zora leaves."
    :after #("read-note")
    :pattern "weigh the two errands with ?thing")

   (Beat "margin" "ask-margin" vik.id
    "Vik holds his hands apart to show you the width of the note. ‘I wrote the order down once already, but I want Zora's copy beside mine. That way I can see which day she meant.’ He gives a small smile. ‘My writing isn't always as clear as I think it is. Hers was clear before the water got to it.’"
    "Vik explained why Zora's copy matters to him."
    :after #("blot-note")
    :pattern "ask ?thing about the order")

   (Beat "colours" "ask-colours" eli.id
    "‘It's the van,’ Eli says, spreading his hands to show its shape. ‘The big blue bit is the side, and the yellow bit is the light. I made the wheels green because I had the green pencil first.’ He grins at the thought of Zora seeing it by her seat. Then he makes a tiny circle in the air for a wheel."
    "Eli described the van in his drawing."
    :pattern "ask ?thing about the colours")

   (Beat "route" "ask-route" zora.id
    "Zora's gray hair is woven into a strand that rests against the collar of her light coat. ‘I'm driving today,’ she says. ‘There are a few stops, and I won't be back until later.’ She makes a small turning motion with her hand. ‘Eli wanted me to have his picture with me. Vik asked me to bring the note out when I came past the stall.’"
    "Zora described the two errands and her drive."
    :pattern "ask ?thing about the drive")

   (Beat "corner-test" "test-corner" vik.id
    "Vik points to a pale corner of the paper, away from the writing. ‘See how the water spread there? It may dry, but rubbing it won't make the numbers clearer.’ He tips his hand to show how he would lift a wet sheet by its edge. He keeps his fingers off it for now, leaving you room to decide what to do."
    "Vik showed a way to lift the wet sheet without rubbing the writing."
    :after #("blot-note")
    :pattern "study the wet edge with ?thing")

   (Beat "pencil-rest" "rest-pencil" eli.id
    "Eli takes a short pencil from his pocket. He rolls it between his fingers, then offers it to you. You set it across the wooden board so it cannot roll onto the paving. ‘I used that for the little door,’ he says. The pencil has a blunt blue end and a bright mark along one side where his fingers have rubbed it."
    "Eli offered his pencil and you rested it on the board."
    :after #("steady-tray")
    :reveal #(#(pencil board))
    :pattern "rest the pencil with ?thing")

   (Beat "palm-memory" "ask-palm" eli.id
    "Eli turns his hand over and studies the blue mark on his palm. ‘I thought it would drink the water like a cloth,’ he says. ‘Then the writing came with it.’ He rubs his thumb against the mark, leaving a lighter blue line. Vik says he saw the ink move too. Eli nods, glad that he told them at once."
    "Eli explained what he saw when he touched the wet ink."
    :after #("blot-note")
    :pattern "ask ?thing about his hand")

   (Beat "drying" "ask-drying" vik.id
    "‘A damp sheet can dry,’ Vik says, ‘but I can't guess a date from a blue patch.’ He has a low, even voice. ‘Zora knows what she wrote. If she confirms it while she's here, I can keep the note with my order. If that has to wait, I'll ask her when she gets back rather than make up a number.’"
    "Vik explained why he wants Zora to confirm the wet writing."
    :after #("read-note")
    :pattern "ask ?thing about the ink")

   (Beat "time" "ask-time" zora.id
    "Zora listens toward the bend. ‘I can't hold the van here while I do both things,’ she says. ‘Vik can ask me about his order when I come back. Eli can give me his drawing then, too, but it won't be with me on this drive.’ She gives Eli a quick smile. ‘I do want to see it, even if it waits.’"
    "Zora explained what a wait would mean for each errand."
    :after #("read-note")
    :pattern "ask ?thing about waiting")

   (Beat "horn" "hear-horn" vik.id
    "Vik turns his head toward the road. ‘That was the van, not the stall bell,’ he says. The sound has grown faint, but a low engine can still be heard beyond the turn. He shifts his feet clear of the tray and the board. ‘I'll stay right here for the moment. Tell me which job you and Zora have time to finish.’"
    "Vik recognized the warning from the van and made room."
    :after #("weigh-time")
    :pattern "listen for the van with ?thing")

   (Beat "choose-note" "choose-note" zora.id
    "‘Let's do Vik's note first,’ you tell Zora. Eli looks down, then nods. ‘Will you look at my van when you come back?’ he asks. ‘Yes,’ she says, and gives his shoulder a gentle squeeze. Vik comes closer, ready to hear the order once more. The wet note is still at the curb; the drawing is still on the tray."
    "The note was chosen first; neither sheet moved."
    :after #("weigh-time")
    :group "first-errand"
    :pattern "choose the note with ?thing")

   (Beat "lift-note" "lift-note" vik.id
    "You take the wet note by its dry edge and lift it onto the tray beside Eli's drawing. The paper bends, but the blue number does not spread any farther. Vik leans close without putting his hand on it. ‘Two sacks, tomorrow,’ he says. Zora checks the date and nods. Eli holds the tray level, watching the wet corner."
    "You lifted the note from the curb onto the tray."
    :after #("choose-note")
    :reveal #(#(note tray))
    :pattern "lift the note with ?thing")

   (Beat "pass-note" "pass-note" vik.id
    "You pass the note from the tray to Vik, keeping your fingers at the dry edge. He holds it carefully and reads the date back to Zora. ‘That's right,’ she says. He smiles and keeps the sheet in his hand, away from his coat. Eli's drawing remains on the tray. At the bend, the engine grows louder and the van comes into view."
    "Vik received the note and Zora confirmed its date."
    :after #("lift-note")
    :reveal #(#(note vik.id))
    :pattern "pass the note to ?thing")

   (Beat "note-end" "finish-note" eli.id
    "The van stops. Eli lifts one hand to wave, leaving his drawing on the tray. ‘I'll show you the green wheels later,’ he calls. Zora waves back and climbs into the van. Vik holds the wet note by its edge while the engine carries her away. Eli looks at the blue pencil mark on his hand, then gives you a small, quick smile."
    "Zora left; Vik has the note and Eli's drawing waits."
    :after #("pass-note")
    :reveal #(#(zora.id None))
    :pattern "wave after the note with ?thing")

   (Beat "choose-drawing" "choose-drawing" zora.id
    "‘Let's get Eli's drawing ready for the van,’ you say. Eli's face lights up, then he glances at Vik. ‘What about the note?’ Vik tells him he can wait and ask Zora about the date when she returns. Zora agrees. The note remains at the curb, and the drawing remains on the tray. There is still a little work to do."
    "The drawing was chosen first; neither sheet moved."
    :after #("weigh-time")
    :group "first-errand"
    :pattern "choose the drawing with ?thing")

   (Beat "flatten-drawing" "flatten-drawing" eli.id
    "You lift Eli's drawing from the tray and spread it on the wooden board. Its curled edges rise at once. Eli holds one down while you smooth the other, working around the big blue van. ‘Don't fold the light away,’ he says. Together you make a fold beside the yellow mark, so that it will still show when Zora opens it."
    "You and Eli moved the drawing to the board and folded it."
    :after #("choose-drawing")
    :reveal #(#(drawing board))
    :pattern "fold the drawing with ?thing")

   (Beat "hand-drawing" "hand-drawing" zora.id
    "You lift the folded drawing from the board and hand it to Zora. She opens it just enough to see the yellow light and the green wheels. ‘Those are fine wheels,’ she says. Eli laughs. She folds the paper again and holds it ready for the van. Vik stays by the curb; the note has not been lifted or confirmed."
    "Zora received Eli's folded drawing."
    :after #("flatten-drawing")
    :reveal #(#(drawing zora.id))
    :pattern "hand the drawing to ?thing")

   (Beat "drawing-end" "finish-drawing" eli.id
    "The van stops at the bend. Zora waves the folded drawing once, then climbs in with it. Eli waves until the van moves away. Vik looks toward the damp note at the curb. ‘I'll keep an eye on it and ask her about the date later,’ he says. Eli offers him the board, and Vik thanks him; neither has moved the note yet."
    "Zora left with the drawing; Vik's note waits at the curb."
    :after #("hand-drawing")
    :reveal #(#(zora.id None))
    :pattern "wave after the drawing with ?thing")
  )
  :rooms [road.id home.id stall.id]
  :closed [home.id]
  :cast {zora.id road.id eli.id road.id vik.id road.id}
  :props {tray road.id curb road.id board road.id note tray drawing tray pencil None}
  :local {tray (Entity "feature" "the tray" #("tray")
                 "A shallow tray with a low rim.")
          curb (Entity "feature" "the damp curb" #("curb")
                 "A low curb with a damp patch beside the paving.")
          board (Entity "feature" "the wooden board" #("board")
                  "A flat wooden board, large enough for a sheet of paper.")
          note (Entity "feature" "the order note" #("note" "order note")
                 "Zora's paper note for Vik has blue writing on it.")
          drawing (Entity "feature" "the van drawing" #("drawing" "van drawing")
                    "Eli's drawing shows a blue van with a yellow light and green wheels.")
          pencil (Entity "feature" "the short pencil" #("pencil" "short pencil")
                   "A short pencil with a blunt blue end.")}
  :fixtures [tray curb board note drawing pencil]
  :open-holders {tray "on" curb "on" board "on"}
  :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik")}
  :answers {"where is the note" note-place
            "where is the drawing" drawing-place
            "what can wait" waiting-plan
            "what happened to the note" ink-state
            "what did eli do" eli-memory
            "has zora left" departure-state
            "what is on the board" board-state}
  :village v))

(setv common
 #("steady the tray with zora"
   "where is the note"
   "where is the drawing"
   "watch the wet corner with eli"
   "what happened to the note"
   "read the wet note with zora"
   "weigh the two errands with zora"))

(setv walkthroughs
 {"note-end"
   (+ common
      #("choose the note with zora"
        "where is the note"
        "lift the note with vik"
        "where is the note"
        "pass the note to vik"
        "where is the note"
        "wave after the note with eli"))
  "drawing-end"
   (+ common
      #("choose the drawing with zora"
        "where is the drawing"
        "fold the drawing with eli"
        "where is the drawing"
        "hand the drawing to zora"
        "where is the drawing"
        "wave after the drawing with eli"))})

(setv optional-walkthroughs
 {"note-end"
   (+ common
      #("ask vik about the order"
        "ask eli about the colours"
        "ask zora about the drive"
        "study the wet edge with vik"
        "rest the pencil with eli"
        "ask eli about his hand"
        "ask vik about the ink"
        "ask zora about waiting"
        "listen for the van with vik"
        "choose the note with zora"
        "what can wait"
        "where is the note"
        "lift the note with vik"
        "where is the note"
        "pass the note to vik"
        "where is the note"
        "wave after the note with eli"))
  "drawing-end"
   (+ common
      #("ask vik about the order"
        "ask eli about the colours"
        "ask zora about the drive"
        "study the wet edge with vik"
        "rest the pencil with eli"
        "ask eli about his hand"
        "ask vik about the ink"
        "ask zora about waiting"
        "listen for the van with vik"
        "choose the drawing with zora"
        "what can wait"
        "where is the drawing"
        "fold the drawing with eli"
        "where is the drawing"
        "hand the drawing to zora"
        "where is the drawing"
        "wave after the drawing with eli"))})
