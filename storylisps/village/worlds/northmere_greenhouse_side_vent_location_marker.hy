"Bea's Waiting Stone"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "northmere-greenhouse-side-vent-location-marker")
      greenhouse (v.fact "northmere-greenhouse")
      vent (v.fact "northmere-greenhouse-side-vent")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      mat "waiting-stone-mat"
      box "waiting-stone-box"
      tray "waiting-stone-tray"
      cover "waiting-stone-cover"
      slip "waiting-stone-slip"
      blue "waiting-stone-blue"
      green "waiting-stone-green"
      red "waiting-stone-red"
      rest "waiting-stone-rest"
      shelf "waiting-stone-shelf")

(assert (and (= (marker.one "owner") greenhouse.id)
             (= (marker.attribute "base") "wood")
             (marker.allowed? "shift" pavel.id)))
(assert (and (= (marker.one "kept-at") vent.id)
             (= (get marker.fields "slot") "shelf")))
(assert (and (= (get greenhouse.fields "access") "staff")
             (= (get vent.fields "access") "staff")))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")
             (in pavel.id (bea.targets "parent"))))

(setv entry-room lane.id
      anchor-facts #("northmere-greenhouse-side-vent-location-marker"
                     "northmere-greenhouse" "northmere-greenhouse-side-vent"
                     "northmere-lane" "mirror-turn" "pavel-cruz" "bea-cruz"))

(defn marker-place [w]
  (at-item w marker.id))

(defn board-state [w]
  (cond
    (in "fresh-start" w.story)
      "The red stone is on the mat. The blue and green stones are in the box."
    (in "fresh-clear" w.story)
      "The blue stone is in the box with the green and red stones. The mat is clear."
    (in "waiting-play" w.story)
      "The green stone is on the mat. The blue and red stones are in the box."
    True
      "The blue stone is on the mat. The green and red stones are in the box."))

(defn turn-state [w]
  (cond
    (in "fresh-start" w.story)
      "Pavel chose a fresh round, and Bea opened it with red."
    (in "waiting-play" w.story)
      "Bea took the waiting turn with green."
    (in "fresh-choice" w.story)
      "Pavel chose a fresh round. Bea has not opened it yet."
    (in "waiting-choice" w.story)
      "Pavel chose to give Bea her waiting turn. She has not played it yet."
    (in "trace-turn" w.story)
      "Pavel played blue last. Bea's turn was interrupted."
    (in "read-slip" w.story)
      "The slip ends with Pavel playing blue. Bea has not yet worked out what comes next."
    (in "wrong-guess" w.story)
      "Pavel guessed it was his turn; Bea is not sure he is right."
    True
      "Pavel and Bea have not yet settled whose turn was interrupted."))

(defn slip-state [w]
  (cond
    (in "cover-slip" w.story)
      "The turn slip is under the cover on the tray. It cannot be read from outside."
    (in "lift-cover" w.story)
      "The turn slip is uncovered on the tray. Its writing can be read now."
    True
      "The turn slip is under the cover on the tray. It cannot be read from outside."))

(defn marker-plan [w]
  (cond
    (or (in "waiting-return" w.story) (in "fresh-return" w.story))
      "Pavel has returned the marker to the Side Vent shelf."
    (in "fresh-shift" w.story)
      "Pavel has moved the marker from the mat to the small rest. He still plans to return it."
    (in "waiting-lift" w.story)
      "Pavel has lifted the marker from the mat and holds it. He still plans to return it."
    (in "wrong-guess" w.story)
      "Pavel put the marker on the mat for his guess. He still plans to return it."
    True
      "Pavel holds the marker and plans to return it to the Side Vent shelf."))

(setv story-type
  (connected-story
    "Bea's Waiting Stone" lane.id
    "A cream oval lands beside a blue stone. ‘My turn,’ Pavel says. Bea catches his hand before he can play. ‘You said that before the bell, too.’ The two stand on Northmere Lane with a little stone game between them. Pavel has brought the Side Vent marker outside from the greenhouse and means to return it. A covered slip may help them find the turn they lost."
    "Find whose turn was interrupted, then let Pavel decide how the game will resume."
    {"waiting-end" #("waiting-turn" "Bea's green stone remains on the mat.")
     "fresh-start" #("fresh-round" "Bea's red stone opens a fresh round.")}

    #((Beat "wrong-guess" "guess-turn" pavel.id
       "Pavel taps the blue stone with a finger. ‘I think Bea put that one down. So I'm next.’ He sets the cream marker at his side of the mat. Bea's mouth opens, then shuts. The wood makes a soft sound against the cloth. Pavel reaches toward the box of stones, but waits for you to say what you think."
       "Pavel guessed it was his turn and set the marker on the mat."
       :reveal #(#(marker.id mat))
       :pattern "guess the turn with ?thing")

      (Beat "challenge-guess" "challenge-guess" bea.id
       "‘Hang on,’ Bea says. ‘I remember your blue stone. I was going to play, and then we heard the bell.’ Pavel looks at the marker by his knee. ‘I was so sure.’ Bea doesn't move the stones. She points instead to a small tray with a folded cover. ‘We wrote the turns down. The end should tell us.’"
       "Bea questioned Pavel's guess and remembered a bell."
       :after #("wrong-guess")
       :pattern "challenge the guess with ?thing")

      (Beat "lift-cover" "lift-cover" pavel.id
       "Pavel lifts the folded cover from the tray and holds it against his coat. A narrow slip lies underneath, its pencil lines close together. ‘The wind was lifting the paper before,’ he says. ‘Read it now, please, then I'll cover it again.’ Bea leans close without touching the writing. The slip is open to view for this short chance."
       "Pavel uncovered the turn slip."
       :after #("challenge-guess")
       :reveal #(#(cover pavel.id))
       :pattern "lift the cover with ?thing")

      (Beat "read-slip" "read-slip" slip
       "The slip says: ‘Pavel blue. Bea green. Pavel blue.’ There is a little space after the last line. A soft breeze lifts one corner, and Pavel catches it with the edge of the cover. Bea reads the last line aloud, with a finger in the air above it. The blue stone on the mat matches the last color written."
       "The slip records Pavel playing blue last."
       :after #("lift-cover")
       :pattern "read ?thing")

      (Beat "cover-slip" "cover-slip" pavel.id
       "Pavel folds the cover back over the slip. The pencil lines disappear, and the corner stops moving. ‘I nearly let it go that time,’ he says. Bea smiles. ‘You nearly let your turn go twice, too.’ He laughs and keeps his hand on the cover until it lies flat. The stones and the marker have not moved."
       "Pavel covered the slip again."
       :after #("read-slip")
       :reveal #(#(cover tray))
       :pattern "cover the slip with ?thing")

      (Beat "trace-turn" "trace-turn" bea.id
       "Bea points from the covered tray to the blue stone. ‘You played that. Then the bell rang before I could choose mine.’ She touches the empty space by her side of the mat. ‘So it was my turn that stopped.’ Pavel follows her finger and nods. Neither of them needs to move a stone to see where the play stopped."
       "Bea worked out that the interrupted turn was hers."
       :after #("cover-slip")
       :pattern "trace the turn with ?thing")

      (Beat "admit-mistake" "admit-mistake" pavel.id
       "Pavel rubs his thumb along the round edge of the marker. ‘I had the last blue in my head and gave it to you. If I'd played from that guess, I'd have taken your turn.’ Bea says, ‘And I'd have told you.’ His quick smile comes back. He leaves the marker where his mistake put it, waiting for a decision."
       "Pavel recognized that his guess would have taken Bea's turn."
       :after #("trace-turn")
       :pattern "admit the mistake with ?thing")

      (Beat "offer-resume" "offer-resume" pavel.id
       "Bea pushes the box a little closer to the mat without moving any stone. ‘You choose how we start again,’ she tells Pavel. ‘I know the turn was mine, but I don't mind a fresh round.’ Pavel considers the blue stone. He can leave its last move in place for Bea to follow, or clear it and ask her to open a new round."
       "Bea offered Pavel the decision between the waiting turn and a fresh round."
       :after #("admit-mistake")
       :pattern "offer the next move to ?thing")

      (Beat "waiting-choice" "choose-waiting" pavel.id
       "Pavel looks at Bea. ‘Let's keep the turn that was waiting. You had a color in mind before the bell, didn't you?’ ‘Green,’ she says, and reaches for the box, then stops. Pavel's marker is still beside the blue stone. His choice has not moved either object; he reaches for the marker first."
       "Pavel chose to resume Bea's interrupted turn."
       :after #("offer-resume") :group "resume-choice"
       :pattern "choose the waiting turn with ?thing")

      (Beat "waiting-lift" "lift-marker" pavel.id
       "Pavel lifts the oval marker off the mat and holds it in his palm. The blue stone is left alone on the cloth. ‘There. No more turn for me until you've had yours.’ Bea tips the box toward herself. Pavel keeps the marker in his own hand, ready to take it back to the greenhouse after she plays."
       "Pavel lifted the marker from the mat and holds it."
       :after #("waiting-choice")
       :reveal #(#(marker.id pavel.id))
       :pattern "lift the marker with ?thing")

      (Beat "waiting-play" "play-green" bea.id
       "Bea picks up the blue stone and returns it to the box. In its place she sets the green stone on the mat, right where the last color goes. ‘That's the one I wanted,’ she says. She gives it a small turn with her fingertip. Pavel watches without reaching for another stone. The red stone stays in the box."
       "Bea replaced the blue stone with green for her waiting turn."
       :after #("waiting-lift")
       :reveal #(#(blue box) #(green mat))
       :pattern "play the green stone with ?thing")

      (Beat "waiting-return" "return-waiting" pavel.id
       "Pavel closes his hand around the marker. ‘I'll be a moment.’ He takes it into the greenhouse and puts it back on the high Side Vent shelf, then comes outside again. Bea keeps a finger beside the green stone while she waits. When he returns, she lifts her finger and asks whether he can remember whose turn comes next."
       "Pavel returned the marker to its Side Vent shelf."
       :after #("waiting-play")
       :reveal #(#(marker.id shelf))
       :pattern "return the vent marker with ?thing")

      (Beat "waiting-end" "finish-waiting" bea.id
       "‘Mine,’ Pavel says, and holds his hands up before he touches anything. Bea laughs. ‘Good. You can have blue again if you want.’ The green stone stays on the mat while they look in the box together. Pavel doesn't need the wooden marker to tell him where the game is now. Bea gives him room beside her."
       "Bea's waiting turn stands, with green on the mat."
       :after #("waiting-return")
       :pattern "finish the waiting turn with ?thing")

      (Beat "fresh-choice" "choose-fresh" pavel.id
       "Pavel takes a breath. ‘Let's have a fresh round. You can open it, Bea, since I nearly took your turn.’ She considers this, then nods. ‘I want red for the first one.’ The blue stone and the marker both remain on the mat for now. Pavel points to a small clear rest beside it, ready to move the marker there."
       "Pavel chose a fresh round for Bea to open."
       :after #("offer-resume") :group "resume-choice"
       :pattern "choose a fresh round with ?thing")

      (Beat "fresh-shift" "shift-marker" pavel.id
       "Pavel lifts the marker and sets it on the small rest beside the game. Its plain cream face catches the soft light. ‘I'll take it back in a moment,’ he says. Without the oval beside it, the blue stone looks very small. Bea cups her hand around the box, ready to clear the last move from the mat."
       "Pavel moved the marker from the mat to the rest."
       :after #("fresh-choice")
       :reveal #(#(marker.id rest))
       :pattern "shift the marker aside with ?thing")

      (Beat "fresh-clear" "clear-blue" bea.id
       "Bea lifts the blue stone from the mat and drops it into the box with the other two. The stones click together. ‘Now there's no last color,’ she says. Pavel runs a finger over the empty cloth and pulls his hand away. Bea keeps the lid of the box open; she hasn't placed her red stone yet."
       "Bea cleared the blue stone into the box."
       :after #("fresh-shift")
       :reveal #(#(blue box))
       :pattern "clear the blue stone with ?thing")

      (Beat "fresh-return" "return-fresh" pavel.id
       "Pavel picks up the marker from the rest. He takes it into the greenhouse and puts it back on the high Side Vent shelf. When he comes outside, Bea is still by the empty mat, looking into the box. ‘I haven't started without you,’ she says. He sits beside the game and lets her reach for the first stone."
       "Pavel returned the marker to its Side Vent shelf."
       :after #("fresh-clear")
       :reveal #(#(marker.id shelf))
       :pattern "return the shelf marker with ?thing")

      (Beat "fresh-start" "start-fresh" bea.id
       "Bea takes the red stone from the box and sets it in the middle of the empty mat. ‘New game,’ she says. Pavel looks at it for a moment, then reaches toward the box and pauses. ‘My turn now?’ Bea grins. ‘Yes, Dad. That one was mine.’ The blue and green stones remain together in the box."
       "Bea opened the fresh round with red."
       :after #("fresh-return")
       :reveal #(#(red mat))
       :pattern "start the fresh round with ?thing")

      (Beat "game-detail" "ask-game" bea.id
       "Bea holds her hands above the mat to show you. ‘We take turns choosing a color. The last stone goes back in the box when the next one comes out, so there's only one on the mat. We say the color as we play it.’ She likes seeing whether Pavel can remember the order without reading their little slip."
       "Bea explained the stone game."
       :after #("wrong-guess")
       :pattern "ask ?thing about the stone game")

      (Beat "marker-detail" "ask-marker" pavel.id
       "‘That oval belongs to the greenhouse,’ Pavel says. ‘I brought it out from the Side Vent shelf. It's a location marker, not a game stone.’ He gives a small, shy smile. ‘I thought it might help show whose side was next. That only works if I remember the turn before I set it down.’ The wood has a plain face and back."
       "Pavel explained why he brought the marker outside."
       :after #("wrong-guess")
       :pattern "ask ?thing about the oval")

      (Beat "bell-detail" "ask-bell" bea.id
       "‘The bell made me look up,’ Bea says. ‘I had my hand by the box, but I hadn't taken a stone. Then we both looked down again and Dad said it was his turn.’ She gives Pavel a sideways look. ‘I didn't want to call him wrong just because I wanted green. I wanted to know.’"
       "Bea described what she remembered about the interruption."
       :after #("challenge-guess")
       :pattern "ask ?thing about the bell")

      (Beat "writing-detail" "ask-writing" pavel.id
       "Pavel says he saw the last line while the slip was uncovered: his name and blue. ‘I wrote the colors, but I still mixed up who played one. Seeing the line next to the blue stone helped.’ He smiles at Bea. ‘You were right to stop my hand. I was ready to play before I had checked.’"
       "Pavel described what he saw on the slip."
       :after #("read-slip")
       :pattern "ask ?thing about the writing"))

    :rooms [lane.id turn.id greenhouse.id vent.id]
    :closed [greenhouse.id vent.id]
    :cast {pavel.id lane.id bea.id lane.id}
    :props {marker.id pavel.id
            mat lane.id box lane.id tray lane.id rest lane.id
            cover tray slip tray blue mat green box red box
            shelf vent.id}
    :local
      {mat (Entity "feature" "the game mat" #("mat")
             "A small cloth mat has room for one game stone.")
       box (Entity "feature" "the stone box" #("box")
             "An open box holds the stones not on the mat.")
       tray (Entity "feature" "the slip tray" #("tray")
              "A shallow tray holds the turn slip and its cover.")
       cover (Entity "feature" "the folded cover" #("cover")
               "A folded cover keeps the turn slip from lifting in the breeze.")
       slip (Entity "feature" "the turn slip" #("slip")
              "The pencil lines read: Pavel blue. Bea green. Pavel blue.")
       blue (Entity "feature" "the blue stone" #("blue stone")
              "A small blue game stone.")
       green (Entity "feature" "the green stone" #("green stone")
               "A small green game stone.")
       red (Entity "feature" "the red stone" #("red stone")
             "A small red game stone.")
       rest (Entity "feature" "the small rest" #("rest")
              "A clear, flat rest beside the game.")
       shelf (Entity "feature" "the Side Vent shelf" #("vent shelf")
               "The high shelf where the Side Vent marker is kept.")}
    :details {marker.id
              "A light, cream wooden oval with round edges. Its face and back are plain."}
    :aliases {pavel.id #("pavel") bea.id #("bea")
              marker.id #("marker" "vent marker")}
    :fixtures [marker.id mat box tray cover slip blue green red rest shelf]
    :open-holders {mat "on" box "in" tray "on" rest "on" shelf "on"}
    :holder-covers {tray cover}
    :answers {"where is the marker" marker-place
              "what is on the mat" board-state
              "whose turn was interrupted" turn-state
              "can i read the slip" slip-state
              "what is pavel doing with the marker" marker-plan}
    :village v))

(setv common
  #("guess the turn with pavel"
    "where is the marker"
    "challenge the guess with bea"
    "lift the cover with pavel"
    "can i read the slip"
    "read turn slip"
    "cover the slip with pavel"
    "can i read the slip"
    "trace the turn with bea"
    "whose turn was interrupted"
    "admit the mistake with pavel"
    "offer the next move to pavel"))

(setv walkthroughs
  {"waiting-end"
   (+ common
      #("choose the waiting turn with pavel"
        "what is on the mat"
        "lift the marker with pavel"
        "where is the marker"
        "play the green stone with bea"
        "what is on the mat"
        "return the vent marker with pavel"
        "where is the marker"
        "finish the waiting turn with bea"))
   "fresh-start"
   (+ common
      #("choose a fresh round with pavel"
        "what is on the mat"
        "shift the marker aside with pavel"
        "where is the marker"
        "clear the blue stone with bea"
        "what is on the mat"
        "return the shelf marker with pavel"
        "where is the marker"
        "start the fresh round with bea"))})

(setv optional-common
  #("guess the turn with pavel"
    "ask bea about the stone game"
    "ask pavel about the oval"
    "go to mirror turn"
    "go to northmere lane"
    "challenge the guess with bea"
    "ask bea about the bell"
    "lift the cover with pavel"
    "read turn slip"
    "ask pavel about the writing"
    "cover the slip with pavel"
    "trace the turn with bea"
    "admit the mistake with pavel"
    "offer the next move to pavel"))

(setv optional-walkthroughs
  {"waiting-end"
   (+ optional-common
      #("choose the waiting turn with pavel"
        "lift the marker with pavel"
        "play the green stone with bea"
        "return the vent marker with pavel"
        "finish the waiting turn with bea"))
   "fresh-start"
   (+ optional-common
      #("choose a fresh round with pavel"
        "shift the marker aside with pavel"
        "clear the blue stone with bea"
        "return the shelf marker with pavel"
        "start the fresh round with bea"))})
