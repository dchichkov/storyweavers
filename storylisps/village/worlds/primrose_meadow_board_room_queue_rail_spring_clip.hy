"Farah's quiet clip and Sacha's turn to move."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      clip (v.fact "meadow-board-room-queue-rail-spring-clip")
      hall (v.fact "meadow-board-room")
      rail (v.fact "meadow-board-room-queue-rail")
      road (v.fact "low-meadow")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel"))

(assert (= (clip.attribute "base") "steel"))
(assert (and (= (clip.one "owner") hall.id)
             (= (clip.one "kept-at") rail.id)))
(assert (and (clip.allowed? "shift" farah.id)
             (clip.allowed? "lend" farah.id)))
(assert (and (= (road.attribute "access") "open")
             (in "primrose-road" (road.targets "joins"))))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("meadow-board-room-queue-rail-spring-clip"
                     "meadow-board-room" "meadow-board-room-queue-rail"
                     "low-meadow" "farah-bakr" "tariq-bakr" "sacha-noel")
      card "clip-round-card"
      ground "clip-round-pavement"
      board "clip-round-board"
      tray "clip-round-tray"
      pocket "clip-round-pocket")

(defn card-place [w] (at-item w card))
(defn clip-place [w] (at-item w clip.id))

(defn listener [w]
  (cond
    (in "swap" w.story)
      "Tariq is the listener now. Sacha is moving the card; Farah is watching."
    (in "listen" w.story)
      "Sacha is listening with their back turned. Tariq and Farah can see the card."
    True
      "Sacha has not yet taken the listening turn."))

(defn prediction [w]
  (cond
    (in "press" w.story)
      "You predicted a click. Farah pressed the clip onto the card; there was a rustle, but no click."
    (in "predict" w.story)
      "You predicted that the clip would click. It has not yet been pressed onto the card."
    True
      "You have not yet made a prediction about the clip."))

(defn sacha-heard [w]
  (cond
    (in "hear" w.story)
      "On the first turn, Sacha heard the card rustle but heard no click."
    (in "press" w.story)
      "Farah has pressed the clip. Sacha has not yet said what they heard."
    True
      "Sacha has not yet reported a sound from the clip test."))

(defn chosen-place [w]
  (cond
    (in "tray-end" w.story)
      "The card and clip are on the tray."
    (in "pocket-end" w.story)
      "The card is in the pocket; Farah returned the clip to the Queue Rail."
    (in "clip-tray" w.story)
      "The card and clip are on the tray, ready for Tariq's answer."
    (in "card-tray" w.story)
      "The card is on the tray. Farah is still holding the clip."
    (in "free-card" w.story)
      "Farah has lifted the clip. The card is still on the board."
    (in "pocket-card" w.story)
      "The card is in the pocket; the clip is back at the Queue Rail."
    (in "return-clip" w.story)
      "The clip is back at the Queue Rail. The card is still on the board."
    (in "choose-tray" w.story)
      "You chose the tray. The card and clip are still on the board."
    (in "choose-pocket" w.story)
      "You chose the pocket. The card and clip are still on the board."
    True
      "You have not chosen the tray or the pocket."))

(setv story-type
 (connected-story
  "The Clip That Didn't Click"
  road.id
  "A card slides across the pavement and stops at Tariq's boot. ‘I didn't even touch it!’ he says. A small board, a tray and a card pocket stand nearby, where Farah was making a game with him and Sacha. Sacha has an idea for a listening turn. Farah glances toward the Meadow Board Room: its Queue Rail has a spring clip she can bring out."
  "Try the listening game, predict what the clip will sound like, and help the players change places halfway through the round."
  {"tray-end" #("card-on-tray" "The card stays on the tray under the clip while Tariq turns around.")
   "pocket-end" #("card-in-pocket" "The card stays in the pocket while the clip rests back at the Queue Rail.")}
  #(
   (Beat "notice" "notice-card" tariq.id
    "Tariq bends toward the card, then stops with his hands on his knees. ‘I thought the board would hold it. It was only resting there.’ The card lies on the pavement, its pale corner moving in the air. He wants to play again without losing it. Farah steadies the board with one hand; Sacha watches the corner lift and settle."
    "Tariq noticed that the loose card had fallen."
    :pattern "notice the card with ?thing")

   (Beat "listen" "arrange-listening" sacha.id
    "Sacha turns their back to the board. ‘I'll use my ears for this turn,’ they say. ‘Don't tell me what you do until I've had a guess.’ Tariq likes the idea and offers to move the card. Farah asks you to listen too, but you can still watch. Sacha holds their hands behind them and waits for the first sound."
    "Sacha began the round as the listener."
    :after #("notice") :pattern "arrange a listening turn with ?thing")

   (Beat "bring-clip" "fetch-spring-clip" farah.id
    "Farah says the hall's clip is kept on the high shelf at the Queue Rail. ‘I can shift it for our game,’ she says. She goes inside and comes back with the light steel clip in her hand. Tariq reaches toward it, then lets her keep it. ‘I want to hear that close,’ he says. Sacha tilts their head."
    "Farah brought the clip from the Queue Rail and holds it."
    :after #("listen") :reveal #(#(clip.id farah.id))
    :pattern "ask ?thing to bring the clip")

   (Beat "set-clip" "set-spring-clip" farah.id
    "Farah sets the oval clip on the low board. Its plain face catches very little light. ‘There you are. It has a firm grip, but I can open it with one hand.’ Sacha hears a soft touch against the wood and asks whether that was the card. Tariq nearly answers, then presses his lips together and looks at you."
    "Farah set the clip on the board."
    :after #("bring-clip") :reveal #(#(clip.id board))
    :pattern "ask ?thing to set the clip")

   (Beat "slide-card" "slide-card-board" tariq.id
    "At your sign, Tariq picks the card up from the pavement and slides it onto the board beside the clip. The edge makes a dry little scrape. ‘That was paper,’ Sacha says at once, still facing away. Tariq grins. He had expected the sound to be too small to hear. The card lies flat, with nothing holding it yet."
    "Tariq moved the card from the pavement to the board."
    :after #("set-clip") :reveal #(#(card board))
    :pattern "signal ?thing to slide the card")

   (Beat "predict" "predict-clip-sound" tariq.id
    "You tell Tariq your prediction: the clip will make a click when Farah closes it on the card. ‘That's what I think too,’ he says. Sacha asks for a moment of quiet before the test. Farah rests a finger beside the clip but does not move it. The card and the clip remain next to one another on the board."
    "You predicted a click before the test."
    :after #("slide-card") :pattern "predict a click to ?thing")

   (Beat "press" "press-spring-clip" farah.id
    "Farah opens the clip and eases its jaws over the card. The paper rustles; the clip closes without a click. Tariq blinks and leans close. ‘But it held!’ he says. Farah gives the exposed edge a gentle pull. The card stays under the clip on the board. Behind them, Sacha is quiet, thinking about what the sounds might mean."
    "Farah clipped the card on the board without an audible click."
    :after #("predict") :reveal #(#(clip.id board))
    :pattern "ask ?thing to press the clip")

   (Beat "hear" "hear-sacha-answer" sacha.id
    "‘I heard the card move,’ Sacha says. ‘I didn't hear a click. Did it miss?’ Tariq starts to say yes, then looks at the card and stops. Farah tells Sacha the clip did hold it. Sacha laughs softly. ‘So the quiet part wasn't a miss. I could hear the paper, but I couldn't hear the grip.’"
    "Sacha reported the rustle and learned that the clip held."
    :after #("press") :pattern "hear what ?thing noticed")

   (Beat "swap" "swap-listener" tariq.id
    "Tariq turns his back to the board before Sacha can move. ‘My turn to listen. Don't make it too easy.’ Sacha turns around and takes his place beside the card. Farah stays where she can handle the clip herself. The round is still going: the next move will use the same card, but Tariq will have to judge it by sound."
    "Tariq became the listener and Sacha became the mover."
    :after #("hear") :pattern "change places with ?thing")

   (Beat "plans" "compare-card-places" sacha.id
    "Sacha points first to the shallow tray, then to the open pocket fixed beside it. ‘I can slide the card onto the tray, or fold it into the pocket. They won't sound the same.’ Farah says she can use the clip on the tray or return it to its shelf. Tariq calls over his shoulder, ‘Choose without telling me which!’"
    "Sacha offered a tray move and a pocket move."
    :after #("swap") :pattern "compare the places with ?thing")

   (Beat "choose-tray" "choose-tray-route" sacha.id
    "You quietly point to the tray. Sacha nods and puts a finger to their lips. Farah gets ready to lift the clip so the card can move, but waits for your signal. On the board, the card is still held under the clip. Tariq shifts his feet and listens to the pavement, trying not to turn around."
    "You chose the tray; nothing moved with the choice."
    :after #("plans") :group "card-place"
    :pattern "choose the tray with ?thing")

   (Beat "free-card" "lift-clip-for-tray" farah.id
    "You signal Farah. She opens the clip and lifts it from the card, keeping it in her own hand. The paper gives a brief rustle as it comes free, but stays on the board. Tariq says, ‘Something came apart.’ Sacha looks pleased, though they wait rather than sliding the card before Farah has clear hands."
    "Farah lifted the clip; the card remains on the board."
    :after #("choose-tray") :reveal #(#(clip.id farah.id))
    :pattern "signal ?thing to lift the clip")

   (Beat "card-tray" "slide-card-tray" sacha.id
    "Sacha slides the card from the board onto the tray. Its edge makes a longer scrape across the wood, then touches the raised side with a little tap. Tariq holds up a hand. ‘I heard that end. I think I know where it went.’ Farah keeps the clip in her hand, waiting until Sacha is clear of the tray."
    "Sacha moved the card onto the tray."
    :after #("free-card") :reveal #(#(card tray))
    :pattern "signal ?thing to slide to the tray")

   (Beat "clip-tray" "secure-tray-card" farah.id
    "Farah sets the clip over the card at the edge of the tray. The card stays flat, with a pale corner showing beyond the steel. There is another small rustle but no click. Tariq smiles without turning. ‘That bit again! I know it doesn't mean a miss now.’ Sacha taps the tray once, ready for his answer."
    "Farah clipped the card on the tray."
    :after #("card-tray") :reveal #(#(clip.id tray))
    :pattern "ask ?thing to clip the tray card")

   (Beat "tray-end" "finish-tray-round" tariq.id
    "‘The tray,’ Tariq says. ‘The long scrape ended at its side.’ Sacha asks him to turn around. The card is on the tray with Farah's clip over its edge, just as he guessed. He touches the raised side, then laughs. ‘I thought the clip would give it away. It was the card that told me.’"
    "Tariq identified the tray by the card's sound."
    :after #("clip-tray") :pattern "finish the tray turn with ?thing")

   (Beat "choose-pocket" "choose-pocket-route" sacha.id
    "You quietly point to the pocket. Sacha nods and holds their hand above the board without touching the card. Farah offers to take the clip back before Sacha folds the paper. Tariq leans forward, still facing away. ‘I heard a hand on someone's sleeve,’ he says. Sacha draws their hand back and tries not to laugh."
    "You chose the pocket; nothing moved with the choice."
    :after #("plans") :group "card-place"
    :pattern "choose the pocket with ?thing")

   (Beat "return-clip" "return-spring-clip" farah.id
    "Farah lifts the clip off the card and takes it back inside to the high shelf at the Queue Rail. She returns to the others with empty hands. The card has stayed on the board. ‘A rustle, then steps,’ Tariq says. ‘I can't tell what went away.’ Sacha waits for the sound of Farah's boots to stop."
    "Farah returned the clip to the Queue Rail."
    :after #("choose-pocket") :reveal #(#(clip.id rail.id))
    :pattern "ask ?thing to return the clip")

   (Beat "pocket-card" "fold-card-pocket" sacha.id
    "Sacha folds the card once and slips it into the open pocket. A corner remains above the lip. The fold makes a short, crisp sound, quite different from the long scrape the card made on the board. Tariq raises his head. ‘I heard a fold that time.’ Sacha keeps their hands beside the pocket and waits for his guess."
    "Sacha folded the card into the pocket."
    :after #("return-clip") :reveal #(#(card pocket))
    :pattern "signal ?thing to fold the card")

   (Beat "pocket-sound" "sound-pocket-edge" sacha.id
    "Sacha brushes a finger along the edge of the pocket. It gives a soft rub rather than the tap of the tray. Tariq listens, then asks for that sound once more. Sacha repeats it without moving the card. ‘All right,’ he says. ‘I have a guess, but I want to see if the fold means what I think it means.’"
    "Sacha sounded the pocket edge without moving the card."
    :after #("pocket-card") :pattern "sound the pocket with ?thing")

   (Beat "pocket-end" "finish-pocket-round" tariq.id
    "‘The pocket,’ Tariq says. ‘You folded it, and the edge sounded soft.’ He turns to find the pale corner showing above the pocket. Sacha points toward the hall. ‘Farah put the clip back first.’ Tariq smiles at her. ‘I heard you go, but I didn't know what you carried. I had to wait for the next sound.’"
    "Tariq identified the pocket by the fold and the soft edge."
    :after #("pocket-sound") :pattern "finish the pocket turn with ?thing")

   (Beat "shelf-story" "ask-clip-shelf" farah.id
    "Farah tells you about the usual place for the clip. ‘The Queue Rail has a high shelf. I brought the clip out from there for this game, and I can shift it back when we're done.’ She rubs her thumb and finger together to show how she opens it. ‘The grip is firm, so I don't need to press hard on the card.’"
    "Farah described the shelf and grip of the clip."
    :after #("bring-clip") :pattern "ask ?thing about the clip shelf")

   (Beat "first-sounds" "recall-first-sounds" sacha.id
    "Sacha thinks back to their listening turn. ‘First there was a scrape when the card went onto the board. Later I heard a rustle, and I thought the clip might have missed.’ They smile at the memory. ‘Farah showed us that a sound can tell me something moved, without telling me everything about where it stopped.’"
    "Sacha recalled the sounds from the first turn."
    :after #("hear") :pattern "ask ?thing to recall the sounds")
   )
  :rooms [road.id hall.id rail.id]
  :cast {farah.id road.id tariq.id road.id sacha.id road.id}
  :props {clip.id rail.id
          card ground
          ground road.id
          board road.id
          tray road.id
          pocket road.id}
  :local {card (Entity "feature" "the pale card" #("card")
                 "A pale card with a corner easy to see.")
          ground (Entity "feature" "the pavement patch" #("pavement" "patch")
                   "A clear patch of pavement beside the board.")
          board (Entity "feature" "the low board" #("board")
                  "A low wooden board with space for a card and a clip.")
          tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow wooden tray with a raised side.")
          pocket (Entity "feature" "the open card pocket" #("pocket")
                   "An open pocket fixed beside the tray.")}
  :details {clip.id "A light oval steel clip with a firm grip and a plain face without a shine."
            road.id "The paved street passes the Meadow Board Room. There is room beside the path for a small game."
            hall.id "The public hall has a wooden door and a wide window."
            rail.id "The Queue Rail is inside the hall. Its high shelf is for the keeper."}
  :aliases {farah.id #("farah") tariq.id #("tariq") sacha.id #("sacha")
            clip.id #("clip" "spring clip")}
  :fixtures [clip.id card ground board tray pocket]
  :open-holders {ground "on" board "on" tray "on" pocket "in"}
  :answers {"where is the card" card-place
            "where is the clip" clip-place
            "who is listening" listener
            "what happened to the prediction" prediction
            "what did sacha hear" sacha-heard
            "what place was chosen" chosen-place}
  :village v))

(setv common #("notice the card with tariq"
               "arrange a listening turn with sacha"
               "ask farah to bring the clip"
               "ask farah to set the clip"
               "signal tariq to slide the card"
               "predict a click to tariq"
               "ask farah to press the clip"
               "hear what sacha noticed"
               "change places with tariq"
               "compare the places with sacha"))

(setv tray-route #("choose the tray with sacha"
                   "signal farah to lift the clip"
                   "signal sacha to slide to the tray"
                   "ask farah to clip the tray card"
                   "finish the tray turn with tariq")
      pocket-route #("choose the pocket with sacha"
                     "ask farah to return the clip"
                     "signal sacha to fold the card"
                     "sound the pocket with sacha"
                     "finish the pocket turn with tariq"))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "pocket-end" (+ common pocket-route)})

(setv optional-walkthroughs
 {"tray-end" (+ common
                #("ask farah about the clip shelf"
                  "ask sacha to recall the sounds")
                tray-route)
  "pocket-end" (+ common
                  #("ask farah about the clip shelf"
                    "ask sacha to recall the sounds")
                  pocket-route)})
