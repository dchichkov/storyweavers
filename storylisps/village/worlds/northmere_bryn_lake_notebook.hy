"An almost silent tap on Mirror Turn."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "bryn-lake-notebook")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-23-mirror-turn")
      road (v.fact "mirror-turn")
      stand "lake-cue-stand"
      tray "lake-cue-tray"
      board "lake-cue-board"
      cloth "lake-cue-cloth"
      card "lake-cue-card"
      slip "lake-cue-slip")

(assert (= (notebook.one "owner") bryn.id))
(assert (and (notebook.allowed? "shift" bryn.id)
             (notebook.allowed? "lend" bryn.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (in "northmere-lane" (road.targets "joins"))
             (in pavel.id (bryn.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("bryn-lake-notebook" "bryn-lake" "nell-lake"
                     "pavel-cruz" "northmere-23-mirror-turn" "mirror-turn"))

(defn chosen-cue [w]
  (cond
    (in "choose-sight" w.story) "Nell chose the yellow card as the cue."
    (in "choose-sound" w.story) "Nell chose another try with the sound."
    True "Nell has not chosen a new cue."))

(defn tested-cue [w]
  (cond
    (in "try-sight" w.story) "Nell saw the raised card and began her drawing."
    (in "try-sound" w.story) "Nell heard the two taps and began her drawing."
    (in "raise-card" w.story) "The card is raised, but Nell has not tried the cue yet."
    (in "move-cloth" w.story) "The cloth has been moved, but Nell has not tried the sound yet."
    (in "missed-tap" w.story) "Nell missed Pavel's first two taps."
    True "Pavel has not tried the two taps yet."))

(defn notebook-state [w]
  (cond
    (in "sight-end" w.story) "Bryn recorded the card cue in their notebook. The notebook is on the tray."
    (in "sound-end" w.story) "Bryn recorded the two-tap cue in their notebook. The notebook is on the tray."
    (in "bring-notebook" w.story) "Bryn brought their notebook outside and placed it on the tray. They have not recorded a cue yet."
    True "Bryn has not brought their notebook outside."))

(defn slip-state [w]
  (cond
    (in "fold-slip" w.story) "Nell folded the slip and has it. Its marks are no longer visible."
    (in "missed-tap" w.story) "The slip is open on the board. Its marks are visible for the moment."
    True "Nell's slip has not been seen."))

(defn first-sound [w]
  (if (in "missed-tap" w.story)
    "Pavel's first taps sounded dull. Nell said she did not hear them."
    "Pavel has not made his first taps."))

(setv story-type
  (connected-story
    "The Tap Under the Cloth" road.id
    "Nell is waiting with a pencil on Mirror Turn. Pavel taps a wooden board with one finger, but the sound is so small that she goes on waiting. ‘Where did it go?’ she asks. Bryn looks from Nell to the board. Pavel lifts his finger for another try, then stops when Nell holds up her hand."
    "Help Nell find a cue for the start of her drawing, then ask Bryn to record it."
    {"sight-end" #("card-cue" "The yellow card stays raised on the board, and Nell keeps drawing.")
     "sound-end" #("two-tap-cue" "The cloth stays on the tray, and Nell keeps drawing after the two clear taps.")}
    #((Beat "greet-bryn" "greet-bryn" bryn.id
        "Bryn gives Nell time to finish her question. ‘We tap twice when it's time to start our drawing,’ they explain. ‘She likes to know just when we're beginning.’ Nell presses her pencil against a sheet and waits without making a mark. Pavel holds the board against his side, looking at the finger he used to tap."
        "Bryn explained the drawing cue."
        :pattern "greet ?thing at the bend")
      (Beat "ask-nell" "ask-nell" nell.id
        "‘I like the little sound,’ Nell says. She makes two taps on her knee and smiles, then puts her pencil back over the paper. ‘I want to start with you, not before you.’ Bryn says they can wait for her. Pavel looks for a place to set the board where everyone can reach it."
        "Nell wants a cue for starting together."
        :after #("greet-bryn")
        :pattern "ask ?thing about the sound")
      (Beat "set-board" "set-board" pavel.id
        "Pavel lays a soft cloth on the low stand, then sets the wooden board on the cloth. ‘There. It won't slide about,’ he says. Bryn puts the tray beside it. Nell leans forward, pencil ready. Pavel tests the edge with his thumb; the board stays still, and he looks pleased with his work."
        "Pavel placed the board on a cloth-covered stand."
        :after #("ask-nell")
        :reveal #(#(cloth stand) #(board stand))
        :pattern "invite ?thing to set the board")
      (Beat "missed-tap" "missed-tap" pavel.id
        "Pavel taps twice. The cloth makes the sound dull, and Nell keeps waiting. As she lifts a folded slip from her pocket, a breeze opens it and carries it onto the board. She reaches for it, but Bryn asks her to wait a moment. The little slip lies open while Pavel listens to the quiet board."
        "Pavel's taps were too dull for Nell to hear."
        :after #("set-board")
        :reveal #(#(slip board))
        :pattern "invite ?thing to tap twice")
      (Beat "study-slip" "study-slip" slip
        "Two short pencil strokes are on the slip, one beside the other. Nell sees you looking and gives a small laugh. ‘I made two for the taps,’ she says. The breeze lifts one corner. She puts a finger near it, ready to fold it away, while the marks are still clear against the pale paper."
        "The slip showed two short pencil strokes."
        :after #("missed-tap")
        :pattern "study ?thing closely")
      (Beat "fold-slip" "fold-slip" nell.id
        "Nell folds the slip along its old crease and puts it in her pocket. ‘It keeps flying,’ she says. Pavel admits that he thought the cloth would help because the board would stay still. Now he taps his own sleeve and hears almost nothing. Bryn waits while he tries the same finger against his boot."
        "Nell put the folded slip away; Pavel noticed the effect of the cloth."
        :after #("missed-tap")
        :reveal #(#(slip nell.id))
        :pattern "ask ?thing to fold the slip")
      (Beat "ask-missed" "ask-missed" nell.id
        "‘I saw my paper move,’ Nell says, ‘but I didn't hear the taps.’ She holds her pencil up for Bryn to see. ‘I was still waiting.’ Bryn nods. Pavel stops tapping his boot and asks whether a louder tap would do. Nell looks at the yellow card on the tray as well."
        "Nell said she missed the taps."
        :after #("fold-slip")
        :pattern "ask ?thing what she missed")
      (Beat "bring-notebook" "bring-notebook" bryn.id
        "Bryn goes home and returns with their green notebook, a light paper book with gray trim. They set it on the tray beside the yellow card. ‘I'll write down the cue Nell wants to try,’ they say. ‘Then I won't have to guess next time we draw.’ Nell makes room on her sheet for the first line."
        "Bryn brought their notebook and placed it on the tray."
        :after #("ask-missed")
        :reveal #(#(notebook.id tray))
        :pattern "ask ?thing to bring the notebook")
      (Beat "compare-cues" "compare-cues" bryn.id
        "Bryn holds the yellow card up, then lowers it again without placing it on the board. ‘We could raise this where Nell can see it. Or we could move the cloth and try the taps again.’ Pavel likes the sound. Nell likes both ideas, but wants to choose which one they try for her drawing now."
        "Bryn offered a visible card or another sound test."
        :after #("bring-notebook")
        :pattern "compare the cues with ?thing")
      (Beat "pavel-thought" "pavel-thought" pavel.id
        "‘I was so pleased the board stayed still that I didn't listen to it,’ Pavel says. ‘When I put the cloth under it, I thought I was helping.’ He rubs his thumb against his finger. ‘Nell was waiting for two sounds, not for a board that looked ready. I should have asked what she heard.’"
        "Pavel described his earlier mistake."
        :after #("missed-tap")
        :pattern "ask ?thing about his mistake")
      (Beat "choose-sight" "choose-sight" nell.id
        "Nell points to the yellow card. ‘That one. I can look for it.’ Pavel asks if he should tap as well, and she shakes her head. ‘Just the yellow, please.’ Bryn agrees to wait until she is looking. The card is still on the tray; Nell has chosen it, but nobody has raised it yet."
        "Nell chose the card; it has not been raised."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the card with ?thing")
      (Beat "raise-card" "raise-card" card
        "You lift the yellow card from the tray and set it upright in the small slot at the back of the board. Its bright face shows above the wood. Nell turns her head toward it, and Bryn covers their own sheet with one hand. ‘Don't start yet,’ Nell says. She wants one proper try."
        "The yellow card is upright on the board."
        :after #("choose-sight")
        :reveal #(#(card board))
        :pattern "raise ?thing for the cue")
      (Beat "try-sight" "try-sight" nell.id
        "Bryn asks Nell to look away, then points toward the card. She turns back and sees the yellow above the board. ‘Now!’ she says, drawing a long line. Bryn begins a line on their own sheet. Pavel watches both pencils move. ‘I thought we needed a sound,’ he says. ‘That was easy to see.’"
        "Nell saw the card and started drawing."
        :after #("raise-card")
        :pattern "try the card cue with ?thing")
      (Beat "sight-end" "sight-end" bryn.id
        "Bryn writes the card cue in their notebook and leaves it open on the tray. Nell adds a short line across her first one. ‘It's a boat,’ she says. Pavel looks at the card above the board and then at her paper. ‘I can see that too,’ he says, and Nell gives him the pencil for a turn."
        "Bryn recorded the card cue."
        :after #("try-sight")
        :pattern "record the card cue with ?thing")
      (Beat "choose-sound" "choose-sound" nell.id
        "Nell taps her knee twice. ‘I want the sound again.’ Pavel grins, but she holds up one finger. ‘Not the little quiet one.’ Bryn suggests moving the cloth before they try. Nell agrees, and Pavel keeps his hands at his sides. The board and cloth have not moved while they have been talking."
        "Nell chose another try with the two taps."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the taps with ?thing")
      (Beat "move-cloth" "move-cloth" cloth
        "You lift the board just enough to draw the cloth out from underneath, then settle the wood back on the stand. The cloth goes onto the tray beside Bryn's notebook. Pavel presses the board with his palm. It stays in place. Nell closes her eyes, then opens one to see whether everyone is ready."
        "The cloth is on the tray, away from the board."
        :after #("choose-sound")
        :reveal #(#(cloth tray))
        :pattern "move ?thing from under the board")
      (Beat "try-sound" "try-sound" nell.id
        "Nell closes her eyes again. Pavel taps the uncovered board twice: tap, tap. Her pencil comes down on the paper. ‘I heard it!’ she says, opening her eyes to see the line she has made. Bryn starts their own drawing. Pavel listens to the board once more, then lets Nell have the next turn tapping."
        "Nell heard the taps and started drawing."
        :after #("move-cloth")
        :pattern "try the tap cue with ?thing")
      (Beat "sound-end" "sound-end" bryn.id
        "Bryn writes the two-tap cue in their notebook and leaves it open on the tray. Nell gives the board two careful taps for Pavel. He starts a line, and she adds a round shape beside it. ‘That's the sun,’ she says. Bryn turns their page so she can see the much smaller sun they drew."
        "Bryn recorded the two-tap cue."
        :after #("try-sound")
        :pattern "record the tap cue with ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {bryn.id road.id nell.id road.id pavel.id road.id}
    :props {notebook.id home.id
            stand road.id tray road.id board pavel.id
            cloth tray card tray slip None}
    :local {stand (Entity "feature" "the low stand" #("stand")
                    "A low stand beside the path has room for the wooden board.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray stands beside the low stand.")
            board (Entity "feature" "the wooden board" #("board")
                    "A wooden board has a small slot at the back.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A soft cloth is large enough to fit under the board.")
            card (Entity "feature" "the yellow card" #("card")
                   "A yellow card fits in the slot on the board.")
            slip (Entity "feature" "the pencil slip" #("slip")
                   "Two short pencil strokes sit side by side on the pale slip.")}
    :fixtures [notebook.id stand tray board cloth card slip]
    :open-holders {stand "on" tray "on" board "on"}
    :aliases {bryn.id #("bryn") nell.id #("nell") pavel.id #("pavel")
              notebook.id #("notebook")}
    :answers {"where is bryns notebook" (fn [w] (at-item w notebook.id))
              "where is the yellow card" (fn [w] (at-item w card))
              "where is the cloth" (fn [w] (at-item w cloth))
              "what happened to the slip" slip-state
              "what cue did nell choose" chosen-cue
              "what happened at the test" tested-cue
              "what did bryn record" notebook-state
              "what happened to the first taps" first-sound}
    :village v))

(setv common
  #("greet bryn at the bend"
    "ask nell about the sound"
    "invite pavel to set the board"
    "invite pavel to tap twice"))

(setv after-slip
  #("ask nell to fold the slip"
    "ask nell what she missed"
    "ask bryn to bring the notebook"
    "compare the cues with bryn"))

(setv sight-route
  #("choose the card with nell"
    "raise card for the cue"
    "try the card cue with nell"
    "record the card cue with bryn"))

(setv sound-route
  #("choose the taps with nell"
    "move cloth from under the board"
    "try the tap cue with nell"
    "record the tap cue with bryn"))

(setv walkthroughs
  {"sight-end" (+ common after-slip sight-route)
   "sound-end" (+ common after-slip sound-route)})

(setv optional-walkthroughs
  {"sight-end" (+ common
                  #("study slip closely"
                    "ask pavel about his mistake")
                  after-slip sight-route)
   "sound-end" (+ common
                  #("study slip closely")
                  after-slip
                  #("choose the taps with nell"
                    "move cloth from under the board"
                    "ask pavel about his mistake"
                    "try the tap cue with nell"
                    "record the tap cue with bryn"))})
