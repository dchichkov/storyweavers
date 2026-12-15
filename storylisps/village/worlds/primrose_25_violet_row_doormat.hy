"Two endings wait beside a quiet mat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-25-violet-row-doormat")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row")
      dian (v.fact "dian-webb")
      ella (v.fact "ella-webb")
      zo (v.fact "zo-webb"))

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "kept-at") home.id)
             (not (mat.allowed? "shift" dian.id))))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= #((get dian.fields "pronouns")
             (get ella.fields "pronouns")
             (get zo.fields "pronouns"))
           #("she" "she" "they")))

(setv entry-room street.id
      anchor-facts #("primrose-25-violet-row-doormat"
                     "primrose-25-violet-row"
                     "violet-row"
                     "dian-webb"
                     "ella-webb"
                     "zo-webb")
      sheet "violet-tale-sheet"
      tray "violet-tale-tray"
      stone "violet-tale-stone"
      wave "violet-tale-wave-board"
      door "violet-tale-door-board"
      stand "violet-tale-stand"
      saucer "violet-tale-saucer")

(defn sheet-place [w]
  (at-item w sheet))

(defn stone-place [w]
  (at-item w stone))

(defn chosen-ending [w]
  (cond
    (in "wave-vote" w.story)
      "The stone is on the wave board. Zo's ending was chosen."
    (in "door-vote" w.story)
      "The stone is on the door board. Ella's ending was chosen."
    True
      "Neither ending has been chosen. The boards are waiting for the stone."))

(defn drawing-state [w]
  (cond
    (in "wet-sheet" w.story)
      "The water made the ink run. Zo's drawing on the back is not clear."
    True
      "Zo drew a little map on the back of the sheet. It has not been soaked."))

(defn dian-mistake [w]
  (cond
    (in "settle" w.story)
      "Dian thought Ella's pointing was the choice of the audience. Zo stopped her, and the stone became the way to choose."
    (in "mistake" w.story)
      "Dian took Ella's pointing for a choice, although the visitor had not chosen."
    True
      "Dian has not yet taken anyone's pointing for a choice."))

(defn mat-answer [w]
  "The coir mat is kept at 25 Violet Row. Its plain face gave the family an idea for a story; it stays at home.")

(setv story-type
  (connected-story
    "The Mat That Would Not End the Story"
    street.id
    "A sheet slides across Violet Row, stopping against Zo's boot. ‘Catch it before it goes again!’ they call. Ella has one hand out, and Dian holds a blue stone. Two little boards wait on the pavement: one shows a wave, the other a door. The family have come outside to tell a story, but its ending is still undecided."
    "Save the sheet, hear both endings, and choose one with the blue stone."
    {"wave-end" #("wave-ending" "Zo's story goes out beyond the door, with the sheet standing in view.")
     "door-end" #("door-ending" "Ella's boat comes home. The damp sheet lies on the tray, and Zo's map, though not clear, can still be seen.")}
    #(
      (Beat "call" "call-to-zo" zo.id
        "Zo plants a boot beside the sheet, not on it. ‘It's got our story on one side and my map on the other. I don't want a boot print in either!’ A breeze lifts one corner. Ella reaches toward it, then waits as Zo asks you to catch the paper. Dian stays by the two boards, the blue stone in her hand."
        "Zo asked the visitor to save the sheet."
        :pattern "call to ?thing about the sheet")

      (Beat "catch" "catch-sheet" zo.id
        "You catch the lifting corner and slide the sheet onto a tray beside Zo. It gives a dry little rasp as it settles. Zo presses one edge for a moment, then lets go. ‘There. The boat hasn't sailed away without us.’ The writing faces up; the map is underneath. Ella smiles at the line at the top and begins it aloud."
        "The visitor moved the sheet from the street to the tray."
        :after #("call")
        :reveal #(#(sheet tray))
        :pattern "catch the sheet with ?thing")

      (Beat "zo-version" "hear-zo-version" zo.id
        "Zo taps the air above the sheet. ‘A paper boat comes to a door. There's a mat, but no arrow on it. The boat thinks that means it can go anywhere.’ They smile. ‘At the end, I want it to turn round and sail out again. There might be a whole sea past the bend, even if it can't see one yet.’"
        "Zo wants the boat to sail out again."
        :after #("catch")
        :pattern "hear the wave idea from ?thing")

      (Beat "ella-version" "hear-ella-version" ella.id
        "‘Or,’ Ella says, drawing the word out, ‘the boat has been out long enough.’ She tells how it comes to a door, sees a plain mat and stops. ‘No arrow tells it to stay. It chooses to come home all by itself.’ She points to the door board. Zo folds their arms, but their smile gives them away: they like that part too."
        "Ella wants the boat to come home."
        :after #("zo-version")
        :pattern "hear the door idea from ?thing")

      (Beat "mistake" "test-dian" dian.id
        "Dian sees Ella point and nods. ‘Door, then.’ Ella takes a breath to begin, but Zo says, ‘Wait! She was showing the board, not choosing it for our visitor.’ Dian's quick smile goes crooked. ‘You're right. I was listening for a turn, and I missed whose turn it was.’ Ella lets her breath out in a soft laugh."
        "Dian thought Ella's pointing was the visitor's choice."
        :after #("ella-version")
        :pattern "test the choice with ?thing")

      (Beat "settle" "settle-with-zo" zo.id
        "Zo looks from one board to the other. ‘The person listening needs a way to choose that we can all see.’ They point at the stone in Dian's hand. Ella likes that better than trying to read a pointing finger. Dian agrees to set the stone out. Neither board has it yet, and Zo asks you not to call the story finished before the choice."
        "Zo proposed a visible choice with the stone."
        :after #("mistake")
        :pattern "settle the choice with ?thing")

      (Beat "offer" "offer-stone" dian.id
        "Dian sets the blue stone on the tray, beside the sheet. It clicks against the wood. ‘Choose the wave for Zo, or the door for Ella,’ she says. ‘Put the stone on the board you want.’ She steps back so you can reach it. Ella watches your hand; Zo watches the stone, as if it might make up its own mind."
        "Dian placed the stone on the tray for the visitor."
        :after #("settle")
        :reveal #(#(stone tray))
        :pattern "ask ?thing to offer the stone")

      (Beat "mat-memory" "ask-mat-memory" dian.id
        "Dian remembers wiping her boots on the mat at home. ‘Green coir, gray trim, and a plain face. No arrow, no word, nothing telling a foot which way to go.’ The mat stays where it belongs; nobody brought it into the street. ‘Zo made that into a question for a boat,’ she says. ‘Ella heard a way home in it.’"
        "Dian recalled the plain coir mat that gave rise to the story."
        :after #("catch")
        :pattern "ask ?thing about the mat")

      (Beat "map-memory" "ask-map-memory" zo.id
        "‘I drew the map before we came out,’ Zo says. ‘The line of curves is water, and the square is the door. I put a tiny boat between them, but it doesn't have a face. It can be going either way.’ They tell you the drawing is on the back of the same sheet as the story, not on a second piece of paper."
        "Zo described the map they drew on the sheet."
        :after #("catch")
        :pattern "ask ?thing about the map")

      (Beat "ella-memory" "ask-ella-memory" ella.id
        "Ella says she liked the quiet at the door in Zo's story. ‘I could hear the boat stop, even though a paper boat doesn't have feet.’ She gives a low laugh. ‘I wanted to know what it would do with that quiet. That's where my ending came from.’ She is pleased Zo gave the boat a choice rather than an arrow."
        "Ella explained where her ending began."
        :after #("ella-version")
        :pattern "ask ?thing about the quiet")

      (Beat "dian-listening" "ask-dian-listening" dian.id
        "‘I'm a driver,’ Dian says. ‘I spend a lot of time noticing where a turn goes. Today I had to notice who was asking for the turn as well.’ She looks at Zo and Ella in turn. ‘Their voices are easy to tell apart. It's harder when I think I know the answer before the person listening has given it.’"
        "Dian spoke about listening for the audience."
        :after #("mistake")
        :pattern "ask ?thing about listening")

      (Beat "wave-vote" "vote-wave" zo.id
        "You set the blue stone on the wave board. It rests just above the painted curl, where everyone can see it. Zo gives a small jump. Ella looks at the door board, then gives Zo a nod. ‘All right. Take us past the bend.’ The sheet is still on the tray; choosing an ending has not moved it."
        "The visitor placed the stone on the wave board."
        :after #("offer")
        :carry #(stone)
        :reveal #(#(stone wave))
        :group "ending-choice"
        :pattern "set the stone on the wave with ?thing")

      (Beat "wave-speak" "speak-wave" zo.id
        "Zo takes a breath. ‘The boat waits at the door. It looks at the plain mat. Then it turns, very slowly, and goes back down the water. It doesn't know what's past the bend. That's why it goes.’ Ella makes a little sound like a wave against a wall. Zo laughs, then asks you to help show the boat's way."
        "Zo told the ending in which the boat sails out."
        :after #("wave-vote")
        :pattern "ask ?thing for the wave ending")

      (Beat "raise-sheet" "raise-story-sheet" zo.id
        "You lift the sheet from the tray and set it against the small stand, with the writing facing the audience. The stand keeps it upright without covering the words. Zo follows the line in the air with one finger. ‘The bend is here. After that, you have to imagine it.’ Dian leans to one side to read the last line."
        "The visitor moved the sheet onto the stand."
        :after #("wave-speak")
        :reveal #(#(sheet stand))
        :pattern "raise the story sheet with ?thing")

      (Beat "trace-wave" "trace-wave-line" dian.id
        "Dian traces a wave in the air, from the door board toward the end of the street. ‘I kept expecting it to turn home,’ she admits. ‘Instead, I want to know what's round that bend.’ Zo says they haven't decided yet. Ella makes the wave sound again, quieter this time, and Dian leaves her finger at the place where the story stops."
        "Dian followed Zo's unfinished route."
        :after #("raise-sheet")
        :pattern "trace the wave with ?thing")

      (Beat "wave-end" "finish-wave" zo.id
        "‘Maybe there's another door,’ Zo says. ‘Or a really big fish.’ Ella offers a fish with a hat; Zo says the hat must be made of paper. The stone stays on the wave board and the sheet stands where the three of you can read it. Dian gives the fish a very small voice, and everyone waits to hear what it says."
        "Zo's ending leaves the boat going out on the water."
        :after #("trace-wave")
        :pattern "finish the wave tale with ?thing")

      (Beat "door-vote" "vote-door" ella.id
        "You set the blue stone on the door board. It rests just below the painted handle. Ella smiles at the little click. Zo looks at the wave board, then says, ‘Can the boat still have a good journey first?’ ‘A very good one,’ Ella promises. The sheet remains on the tray; the stone alone has moved for the choice."
        "The visitor placed the stone on the door board."
        :after #("offer")
        :carry #(stone)
        :reveal #(#(stone door))
        :group "ending-choice"
        :pattern "set the stone on the door with ?thing")

      (Beat "door-speak" "speak-door" ella.id
        "Ella speaks softly. ‘The boat has seen a long line of water and a sky full of clouds. At last it comes to a door. The mat is plain, so the boat must choose for itself. It chooses to stop.’ Zo asks whether it can have water right up to the door. Ella points to the saucer. ‘Let's show it.’"
        "Ella told the ending in which the boat comes home."
        :after #("door-vote")
        :pattern "ask ?thing for the door ending")

      (Beat "wet-sheet" "float-story-sheet" ella.id
        "You lay the sheet on the shallow water in the saucer, as Ella suggests. For a moment the paper floats. Then water slowly spreads across it, and blue ink rises through from underneath. ‘My map!’ Zo cries. Ella reaches for the edge, but the little lines have already run together. She hadn't expected the water to reach the drawing so quickly."
        "The sheet moved to the saucer, and water made Zo's map less clear."
        :after #("door-speak")
        :reveal #(#(sheet saucer))
        :pattern "float the story sheet with ?thing")

      (Beat "lift-sheet" "lift-damp-sheet" zo.id
        "At Zo's request, you lift the damp sheet from the saucer and lay it back on the tray. The back shows through in a soft blue blur. Zo bends close. ‘The door is still there, but my boat's nearly gone.’ Ella says, ‘I'm sorry. I wanted water for the story, and I didn't think about your drawing underneath.’ Zo asks for a little time."
        "The visitor returned the damp sheet to the tray."
        :after #("wet-sheet")
        :reveal #(#(sheet tray))
        :pattern "lift the damp sheet with ?thing")

      (Beat "door-end" "finish-door" ella.id
        "Ella waits while Zo looks at the blue patch. ‘I can draw the boat again,’ they say at last, ‘but I liked the little one.’ Ella nods. She doesn't tell them it was only a drawing. The stone remains on the door board. Beside it, the sheet rests on the tray while the family look for the door in the map, though it is not clear."
        "Ella's ending brings the boat home; Zo's map is not clear."
        :after #("lift-sheet")
        :pattern "finish the door tale with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {dian.id street.id ella.id street.id zo.id street.id}
    :props {mat.id home.id
            sheet street.id
            tray street.id
            stone dian.id
            wave street.id
            door street.id
            stand street.id
            saucer street.id}
    :local {
      sheet (Entity "feature" "the story sheet" #("sheet" "story sheet")
        "A sheet with story writing on one side and Zo's drawing on the other.")
      tray (Entity "feature" "the story tray" #("tray" "story tray")
        "A small wooden tray beside the pavement.")
      stone (Entity "item" "the blue stone" #("stone" "blue stone")
        "A smooth blue stone, small enough to fit on either board.")
      wave (Entity "feature" "the wave board" #("wave board")
        "A little board with a painted wave.")
      door (Entity "feature" "the door board" #("door board")
        "A little board with a painted door.")
      stand (Entity "feature" "the sheet stand" #("stand" "sheet stand")
        "A small stand that can hold a sheet for reading.")
      saucer (Entity "feature" "the water saucer" #("saucer" "water saucer")
        "A shallow saucer with water in it.")}
    :fixtures [mat.id sheet tray wave door stand saucer]
    :open-holders {tray "on" wave "on" door "on" stand "on" saucer "in"}
    :aliases {dian.id #("dian") ella.id #("ella") zo.id #("zo")
              mat.id #("doormat" "mat")}
    :answers {
      "where is the story sheet" sheet-place
      "where is the blue stone" stone-place
      "who can tell the ending" chosen-ending
      "what happened to the drawing" drawing-state
      "what did dian mistake" dian-mistake
      "where is the doormat" mat-answer}
    :village v))

(setv common
  #("call to zo about the sheet"
    "where is the story sheet"
    "catch the sheet with zo"
    "where is the story sheet"
    "hear the wave idea from zo"
    "hear the door idea from ella"
    "test the choice with dian"
    "what did dian mistake"
    "settle the choice with zo"
    "ask dian to offer the stone"
    "where is the blue stone"
    "take blue stone"
    "where is the blue stone"
    "who can tell the ending"))

(setv wave-route
  #("set the stone on the wave with zo"
    "who can tell the ending"
    "where is the blue stone"
    "ask zo for the wave ending"
    "where is the story sheet"
    "raise the story sheet with zo"
    "where is the story sheet"
    "trace the wave with dian"
    "finish the wave tale with zo"))

(setv door-route
  #("set the stone on the door with ella"
    "who can tell the ending"
    "where is the blue stone"
    "ask ella for the door ending"
    "what happened to the drawing"
    "where is the story sheet"
    "float the story sheet with ella"
    "what happened to the drawing"
    "where is the story sheet"
    "lift the damp sheet with zo"
    "where is the story sheet"
    "finish the door tale with ella"))

(setv walkthroughs
  {"wave-end" (+ common wave-route)
   "door-end" (+ common door-route)})

(setv optional-walkthroughs
  {"wave-end" (+ common
                 #("ask dian about the mat"
                   "where is the doormat"
                   "ask zo about the map"
                   "ask ella about the quiet"
                   "ask dian about listening")
                 wave-route)
   "door-end" (+ common
                 #("ask dian about the mat"
                   "ask ella about the quiet"
                   "ask dian about listening")
                 #("set the stone on the door with ella"
                   "ask ella for the door ending"
                   "float the story sheet with ella"
                   "ask zo about the map"
                   "what happened to the drawing"
                   "lift the damp sheet with zo"
                   "finish the door tale with ella"))})
