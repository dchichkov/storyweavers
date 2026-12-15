"Chickpea and the Extra Tap."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      chickpea (v.fact "hazelcross-chickpea")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      home (v.fact "hazelcross-29-hazel-crescent")
      store (v.fact "hazel-stage-store")
      street (v.fact "hazel-crescent"))

(assert (= (chickpea.one "owner") femi.id))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (store.allowed? "manage" femi.id))
(assert (and (= (get home.fields "access") "family")
             (= (get store.fields "access") "staff")))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("hazelcross-chickpea" "femi-blake" "deniz-lowe"
                     "oded-lowe" "hazelcross-29-hazel-crescent"
                     "hazel-stage-store" "hazel-crescent")
      tray "chickpea-tap-tray"
      tin "chickpea-tap-tin"
      screen "chickpea-tap-screen"
      center "chickpea-tap-center"
      left "chickpea-tap-left"
      right "chickpea-tap-right"
      tile "chickpea-tap-tile"
      card "chickpea-tap-card")

(defn tile-place [w]
  (at-item w tile))

(defn card-place [w]
  (at-item w card))

(defn card-face [w]
  (cond
    (in "read-card" w.story)
      "You read one and saw a small black tail on the card."
    (= (.get w.positions card) tray)
      "The card is face up on the tray. It says one, beside a small black tail."
    (is (.get w.positions card) None)
      "The card has not shown up yet."
    True
      "Femi has the card, and its face is out of sight."))

(defn listener [w]
  (if (in "swap" w.story)
    "Femi is the listener for the second part of the round; Oded is the caller."
    "Oded is the listener for the first part of the round."))

(defn first-sound [w]
  (cond
    (in "first-guess" w.story)
      "Oded heard a tap and the rattle of the tin. He counted two sounds and guessed right, but Femi's tap had meant left."
    (in "quiet-tin" w.story)
      "Oded heard a tap and a rattle before Femi closed the tin. He has not given his guess yet."
    True
      "A tap and a rattle have just sounded. Oded has not given his guess yet."))

(defn next-sound [w]
  (cond
    (in "call-left" w.story)
      "Oded gave one tap for the left mark."
    (in "call-right" w.story)
      "Oded gave two taps for the right mark."
    (in "choose-left" w.story)
      "Oded has agreed to call left with one tap, but has not called it yet."
    (in "choose-right" w.story)
      "Oded has agreed to call right with two taps, but has not called it yet."
    (in "swap" w.story)
      "Oded has not chosen his next call yet."
    True
      "The next call has not been chosen."))

(setv story-type
  (connected-story
    "Chickpea and the Extra Tap"
    street.id
    "Tap, rattle! Chickpea takes a slow step toward a little tin on a tray in Hazel Crescent. Behind a low screen, Oded calls, 'Was that two?' He can hear the game but cannot see its marks. Femi reaches for the tin; Deniz holds up a hand. The first round has only just begun, and nobody has answered Oded yet."
    "Settle the surprise, change the caller and listener, and help the new caller make a clear sound for a real move."
    {"left-end" #("left-mark" "The wooden tile stays on the left mark as Femi turns to see it.")
     "right-end" #("right-mark" "The wooden tile stays on the right mark as Femi turns to see it.")}
    #(
      (Beat "quiet-tin" "quiet-tin" femi.id
        "You catch the tray's edge before it tips. Femi closes the little tin and takes it into his hand. Chickpea stops beside his boot, its tan front bright against the black feathers on its back. 'That rattle was mine,' he says. 'I only meant to give one tap.' Oded is still behind the screen, waiting for someone to answer his question."
        "Femi closed and picked up the rattling tin."
        :reveal #(#(tin femi.id))
        :pattern "quiet the tin with ?thing")

      (Beat "first-guess" "first-guess" oded.id
        "You tell Oded he can make his guess. 'Two sounds, so right!' he says from behind the screen. Deniz looks at Femi, who gives a small, unhappy laugh. His single tap meant left; the tin made the other sound. Oded comes around the edge just far enough to see the tile still at the middle mark. 'Oh. I counted the wrong thing.'"
        "Oded thought the rattle was a second tap."
        :after #("quiet-tin")
        :pattern "invite a guess from ?thing")

      (Beat "sort-sounds" "sort-sounds" deniz.id
        "Deniz points at the two marks. 'One tap means left. Two mean right. The tile starts in the middle, and we move it only after the caller chooses.' They tap the tray once with a finger, then twice, with a little space between. Oded tries both sounds on his knee. 'I can tell those apart,' he says, 'if the tin isn't singing too.'"
        "Deniz explained the two calls and the starting mark."
        :after #("first-guess")
        :pattern "sort the sounds with ?thing")

      (Beat "repeat-tap" "repeat-tap" femi.id
        "Femi keeps the closed tin in one hand and taps the tray once with the other. The sound is short and dry, nothing like the loose rattle of the tin. 'That's the sound I meant before,' he says. Oded repeats it on his knee, then gives two taps and grins at the difference. This is a trial sound; the wooden tile remains in the middle."
        "Femi repeated the first sound without moving the tile."
        :after #("sort-sounds")
        :pattern "repeat the first tap with ?thing")

      (Beat "show-card" "show-card" deniz.id
        "Deniz takes a small card from a pocket and lays it face up on the tray. 'Here's the first clue, just for a moment. Femi drew it for this game.' The card is near enough to read. Oded is looking at the marks now, not listening behind the screen. Femi holds out his free hand for the card; he wants to keep it for another round."
        "Deniz showed the first clue on the tray."
        :after #("repeat-tap")
        :reveal #(#(card tray))
        :pattern "show the card with ?thing")

      (Beat "read-card" "read-card" card
        "The card says 'one' in Femi's careful writing. Beside it is a small black tail, with a tan line at its base. Oded leans over your shoulder. 'Chickpea's tail!' he says, and looks toward the hen. It scratches once at the paving edge. The card is still on the tray, but Femi's hand is waiting beside it."
        "You read the card while its face was visible."
        :after #("show-card")
        :pattern "read ?thing before it goes")

      (Beat "swap" "swap" oded.id
        "Oded takes his place at the marks. 'I want to call this half,' he says. Femi accepts the card from the tray and slips it into his pocket; its face is no longer visible. He turns his back to the marks beside the screen, with the closed tin in his hand. Now he can hear Oded but cannot see where you move the tile."
        "Oded became the caller and Femi became the listener."
        :after #("show-card")
        :reveal #(#(card femi.id))
        :pattern "change places with ?thing")

      (Beat "set-round" "set-round" deniz.id
        "Deniz checks the middle mark with a fingertip. The tile is already there, so they leave it alone. 'Oded chooses a side, you move the tile, and then he taps,' they say. 'Femi can answer before he turns around.' Oded presses his lips together to keep from calling too soon. Femi waits with his back to the marks and the tin quiet."
        "Deniz set the order for the second half of the round."
        :after #("swap")
        :pattern "set the round with ?thing")

      (Beat "hear-space" "hear-space" femi.id
        "Femi holds the tin close to his coat. 'I can hear you from here,' he says, without turning toward the marks. 'The first rattle was louder than I expected. A tap on its own is a smaller sound, but it carries.' He asks Oded not to whisper the answer along with the taps. Oded makes a very large, silent nod."
        "Femi described the sounds from the listening place."
        :after #("swap")
        :pattern "ask ?thing about hearing here")

      (Beat "choose-left" "choose-left" oded.id
        "Oded points to the left mark and looks at you instead of calling out. 'Let's do one tap,' he whispers. He wants Femi to have a clean chance after the first confusion. The tile is still at the middle mark; pointing has not moved it. Deniz watches Femi's back, holds one finger to their lips and smiles at Oded's face as he thinks hard."
        "Oded chose the left call; the tile is still in the middle."
        :after #("set-round")
        :group "side-choice"
        :pattern "plan the left call with ?thing")

      (Beat "move-left" "move-left" tile
        "You slide the wooden tile from the middle onto the left mark. Its edge makes a soft scrape on the paving. Oded bends to see that it is inside the mark, then straightens without touching it. Femi does not turn. Chickpea gives a quiet cluck near his boot, and Oded waits for that sound to end before he lifts his hand."
        "You moved the tile onto the left mark."
        :after #("choose-left")
        :reveal #(#(tile left))
        :pattern "slide ?thing to the left")

      (Beat "call-left" "call-left" oded.id
        "Oded gives the tray one firm tap. He keeps his other hand over his mouth, though Deniz has not asked him to. Femi tilts his head. The tin stays closed in his hand, and the tile stays on the left mark. There is a little pause in which even Oded holds still; then Femi raises one finger to show he has heard."
        "Oded gave one tap after the tile moved left."
        :after #("move-left")
        :pattern "signal the left side with ?thing")

      (Beat "left-end" "left-end" femi.id
        "'One,' Femi says. 'Left.' At your invitation he turns around and finds the tile on the left mark. Oded lets out the breath he was holding and gives the tray a light, happy tap. Femi laughs. 'That one doesn't count for the game.' Chickpea watches the moving hands, then takes another slow step beside him."
        "Femi heard one tap and found the tile at the left mark."
        :after #("call-left")
        :pattern "hear the left answer from ?thing")

      (Beat "choose-right" "choose-right" oded.id
        "Oded points to the right mark. 'Two taps this time,' he whispers to you. He wants to see whether Femi can hear the small space between them. The tile remains at the middle mark while he plans; nobody has touched it yet. Deniz raises two fingers where Oded can see, then closes their hand so Femi cannot learn the answer by turning."
        "Oded chose the right call; the tile is still in the middle."
        :after #("set-round")
        :group "side-choice"
        :pattern "plan the right call with ?thing")

      (Beat "move-right" "move-right" tile
        "You slide the wooden tile across to the right mark. It catches for a moment on a line between the paving stones, then comes free with a small scrape. Oded checks its edge against the mark. Femi keeps his back turned, and Deniz waits with their hands at their sides. Oded holds his finger over the tray, ready for two separate taps."
        "You moved the tile onto the right mark."
        :after #("choose-right")
        :reveal #(#(tile right))
        :pattern "slide ?thing to the right")

      (Beat "call-right" "call-right" oded.id
        "Oded taps the tray, waits a little, and taps again. Femi's head moves at the first sound, but he does not answer until after the second. Oded looks at you with his finger still raised. The tile is on the right mark, and Femi has not looked at it. The closed tin makes no sound in his hand this time."
        "Oded gave two taps after the tile moved right."
        :after #("move-right")
        :pattern "signal the right side with ?thing")

      (Beat "right-end" "right-end" femi.id
        "'Two,' Femi says. 'Right, if I heard the space between them.' You invite him to turn, and he sees the tile at the right mark. Oded taps his own knee twice, quick this time, to show how nearly he rushed. 'I waited,' he says. Deniz smiles. 'I heard you wait.' Femi gives Oded a small bow from beside the screen."
        "Femi heard two taps and found the tile at the right mark."
        :after #("call-right")
        :pattern "hear the right answer from ?thing")

      (Beat "hen-detail" "hen-detail" femi.id
        "'Chickpea is mine,' Femi says. 'It heard the tin and came to see what I had.' He keeps his voice warm and low. 'That doesn't mean it was playing our game. It likes grain, and a rattle can get its attention.' He glances toward the hen before he speaks again. 'I brought the tin closed; I don't want grain all over the street.'"
        "Femi described Chickpea's interest in the tin."
        :after #("quiet-tin")
        :pattern "ask ?thing about chickpea")

      (Beat "paint-detail" "paint-detail" deniz.id
        "Deniz points out the two small painted marks. 'I made the left one round and the right one square,' they say. 'Oded asked for shapes as well as sides.' The paint is dry, with a pale edge where their brush lifted. 'That helps anyone looking at the marks. A listener needs the taps instead.' They brush a bit of dust from their sleeve."
        "Deniz described the painted marks and their shapes."
        :after #("sort-sounds")
        :pattern "ask ?thing about the marks")

      (Beat "guess-detail" "guess-detail" oded.id
        "'I heard the tap and then the rattle,' Oded says. 'I thought both were taps, so I said right.' He makes two little sounds with his tongue, then shakes his head. 'The tin sounded different. I was in a hurry to answer.' He smiles at Femi. 'Next time I'll listen to what makes the sound, not just count every noise.'"
        "Oded recalled why his first guess was wrong."
        :after #("first-guess")
        :pattern "ask ?thing about his guess")

      (Beat "card-detail" "card-detail" femi.id
        "Femi rubs a finger along the edge of his pocket. 'I drew the little card for the first call,' he says. 'I wanted a clue that belonged to Chickpea, not just a number on its own.' His pencil line had gone a little crooked, he admits. 'Oded said the tail was better that way. I think he was being kind.'"
        "Femi recalled drawing the first clue."
        :after #("swap")
        :pattern "ask ?thing about drawing")

      (Beat "trial-detail" "trial-detail" deniz.id
        "Deniz holds up one finger, then two. 'Femi tried the single sound again after the tin was closed,' they say. 'That was a trial, not another move.' They turn a hand palm up. 'The listener can ask for a sound again. The caller can also wait until the street is quiet enough to be heard.' Oded considers this, then nods."
        "Deniz distinguished the trial sound from a move."
        :after #("repeat-tap")
        :pattern "ask ?thing about the trial")
    )
    :rooms [street.id home.id store.id]
    :closed [home.id store.id]
    :cast {femi.id street.id deniz.id street.id oded.id street.id
           chickpea.id street.id}
    :props {tray street.id tin tray screen street.id
            center street.id left street.id right street.id
            tile center card None}
    :local {
      tray (Entity "feature" "the little tray" #("tray")
             "A low tray gives a finger a clear tapping sound.")
      tin (Entity "feature" "the little tin" #("tin")
            "A small tin with a close lid.")
      screen (Entity "feature" "the low screen" #("screen")
               "A low screen stands beside the game marks.")
      center (Entity "feature" "the middle mark" #("middle mark" "middle")
               "A small mark between the two painted shapes.")
      left (Entity "feature" "the left mark" #("left mark")
             "A small painted round mark on the paving.")
      right (Entity "feature" "the right mark" #("right mark")
              "A small painted square mark on the paving.")
      tile (Entity "feature" "the wooden tile" #("tile")
             "A small, smooth wooden tile with a pale edge.")
      card (Entity "feature" "the signal card" #("card")
             "The card says one, beside a small black tail with a tan line at its base.")
    }
    :fixtures [tray tin screen center left right tile card]
    :open-holders {tray "on" center "on" left "on" right "on"}
    :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded")
              chickpea.id #("chickpea")}
    :details {
      street.id "The paving curves past the houses and the stage store. A small game is set up beside the public path."
      chickpea.id "Chickpea is a small hen with a tan front, black back and long tail."
      femi.id "Femi has a quick smile and speaks in a warm voice."
      deniz.id "Deniz watches the marks with paint on their sleeve."
      oded.id "Oded is ready to listen and quick to ask a question."
    }
    :answers {
      "where is the tile" tile-place
      "where is the card" card-place
      "what is on the card" card-face
      "who is listening" listener
      "what did oded hear" first-sound
      "what is the next signal" next-sound
      "where is chickpea" (fn [w] (at-item w chickpea.id))
    }
    :village v))

(setv common
  #("quiet the tin with femi"
    "invite a guess from oded"
    "sort the sounds with deniz"
    "repeat the first tap with femi"
    "show the card with deniz"
    "change places with oded"
    "set the round with deniz"))

(setv walkthroughs
  {"left-end"
     (+ common #("plan the left call with oded"
                 "slide tile to the left"
                 "signal the left side with oded"
                 "hear the left answer from femi"))
   "right-end"
     (+ common #("plan the right call with oded"
                 "slide tile to the right"
                 "signal the right side with oded"
                 "hear the right answer from femi"))})

(setv longer-common
  #("quiet the tin with femi"
    "ask femi about chickpea"
    "invite a guess from oded"
    "ask oded about his guess"
    "sort the sounds with deniz"
    "ask deniz about the marks"
    "repeat the first tap with femi"
    "ask deniz about the trial"
    "show the card with deniz"
    "read card before it goes"
    "change places with oded"
    "ask femi about drawing"
    "ask femi about hearing here"
    "set the round with deniz"))

(setv optional-walkthroughs
  {"left-end"
     (+ longer-common #("plan the left call with oded"
                        "slide tile to the left"
                        "signal the left side with oded"
                        "hear the left answer from femi"))
   "right-end"
     (+ longer-common #("plan the right call with oded"
                        "slide tile to the right"
                        "signal the right side with oded"
                        "hear the right answer from femi"))})
