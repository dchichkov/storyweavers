"An outdoor sound game on Hazel Crescent."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lena (v.fact "lena-vega")
      inez (v.fact "inez-vega")
      santi (v.fact "santi-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      street (v.fact "hazel-crescent")
      tin "vega-sound-tin"
      stone "vega-sound-stone"
      tray "vega-sound-tray"
      board "vega-sound-board"
      screen "vega-sound-screen")

(assert (= (get lena.fields "pronouns") "she"))
(assert (= (get santi.fields "pronouns") "he"))
(assert (and (= (get inez.fields "pronouns") "she")
             (in santi.id (lena.targets "child"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get bindery.fields "access") "staff")
             (bindery.allowed? "manage" lena.id)
             (= (street.attribute "access") "open")
             (in home.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("lena-vega" "inez-vega" "santi-vega"
                     "hazelcross-21-hazel-crescent"
                     "clock-lane-bookbindery" "hazel-crescent"))

(defn tin-place [w] (at-item w tin))
(defn stone-place [w] (at-item w stone))

(defn listener [w]
  (cond
    (.get w.story "switch-places")
      "Lena is the listener for the second part of the round. Inez is making the sound."
    (.get w.story "try-screen")
      "Inez is the listener for the first part of the round. Santi is making the sound."
    True "Inez wants to listen, but she hasn't taken her place behind the screen yet."))

(defn prediction [w]
  (if (.get w.story "predict-rattle")
    "You predicted that Santi's tin would rattle."
    "You haven't made a prediction about Santi's tin yet."))

(defn first-sound [w]
  (cond
    (.get w.story "first-test")
      "Inez heard the tin move, but she didn't hear the stone rattle. Santi had set the stone beside the tin."
    (.get w.story "set-stone")
      "Santi has set the stone beside the tin, but he hasn't made it shake yet."
    True "Santi hasn't set the stone for the first sound yet."))

(defn second-plan [w]
  (cond
    (.get w.story "tap-sound")
      "Inez tapped the tin on the board. Lena heard one sharp tap."
    (.get w.story "rattle-sound")
      "Inez shook the tin with the stone inside. Lena heard a rattle."
    (.get w.story "slide-tin")
      "Inez has moved the tin to the board. She hasn't tapped it yet."
    (.get w.story "load-stone")
      "Inez has set the stone inside the tin. She hasn't made it shake yet."
    (.get w.story "choose-tap")
      "You chose a tap. The tin hasn't been moved to the board yet."
    (.get w.story "choose-rattle")
      "You chose a rattle. The stone hasn't been put in the tin yet."
    (.get w.story "offer-sounds")
      "Inez has offered a rattle or a tap; you haven't chosen one."
    True "The second sound hasn't been offered yet."))

(setv story-type
  (connected-story
    "The Tin Behind the Screen"
    street.id
    "A little tin rolls off a tray and lands with a flat clack on Hazel Crescent. Santi reaches after it, then stops and looks at you. Lena has brought a tray, a board and a small screen outside for a sound game with Inez and Santi. The tin is on the paving; Santi has a smooth stone in his hand."
    "Help the family play a round in which one listener can hear the sound but cannot see how it is made."
    {"rattle-end" #("stone-in-tin"
                    "The stone remains in the tin on the tray. Lena knows what made the rattle.")
     "tap-end" #("tin-on-board"
                "The tin remains on the board, with the stone on the tray. Lena knows what made the tap.")}
    #((Beat "fallen-tin" "fallen-tin" lena.id
        "Lena catches the edge of the tray before it can follow the tin. ‘That was a start I didn't plan,’ she says, with a quick smile. Santi holds up a stone and asks for a game with a sound in it. Inez wants a turn as listener. Lena points to the screen and asks if you can help them begin."
        "Lena invited you to help with the sound game."
        :pattern "ask ?thing about the fallen tin")

      (Beat "rescue-tin" "rescue-tin" tin
        "You lift the little tin from the paving and set it back on the tray. Its open top faces up. Santi gives the tray a careful look, as if the tin might make another run for it. ‘You came back,’ he tells it. Lena steadies the tray with one hand and leaves space beside the tin for Santi's stone."
        "You returned the tin to the tray."
        :after #("fallen-tin") :reveal #(#(tin tray))
        :pattern "rescue ?thing from the ground")

      (Beat "try-screen" "try-screen" lena.id
        "Lena sets the screen between Inez and the tray. Inez sits on the far side, where she can hear the others but cannot see their hands, the tin or the stone. You stay on Santi's side. ‘Don't tell me what you do yet,’ Inez says softly. A breeze moves the edge of the screen, but it stays up."
        "Inez took the listening side of the screen."
        :after #("rescue-tin") :pattern "try the screen with ?thing")

      (Beat "predict-rattle" "predict-rattle" santi.id
        "Santi holds the stone over the tray and gives it a little shake in his fist. You predict a rattle when he shakes the tin: you think the stone will go inside it. ‘A big one?’ he asks. ‘Let's hear,’ says Inez from behind the screen. Santi watches the open top and prepares to set the stone down."
        "You predicted that the tin would rattle."
        :after #("try-screen") :pattern "predict a rattle to ?thing")

      (Beat "set-stone" "set-stone" santi.id
        "Santi opens his hand over the tray. The stone slips past the rim and lands beside the tin with a small click. He is looking at Inez's side of the screen and thinks it went in. You can see the stone on the tray. ‘It's in!’ he calls. Inez hears his words, not where the stone actually landed."
        "Santi set the stone beside the tin by mistake."
        :after #("predict-rattle") :reveal #(#(stone tray))
        :pattern "set the stone with ?thing")

      (Beat "first-test" "first-test" santi.id
        "Santi lifts the tin, shakes it twice and returns it to the tray. There is a soft sound as his hand moves, but no stone rattles inside. Inez waits. ‘I heard you move something,’ she says, ‘but I didn't hear a rattle.’ Santi looks into the empty tin. Your prediction has been tested, and the sound was not the one you expected."
        "The first shake made no stone rattle."
        :after #("set-stone") :pattern "test the tin with ?thing")

      (Beat "compare-first" "compare-first" inez.id
        "Inez comes around the screen and sees the stone beside the tin. Santi points from the stone to the rim. ‘It missed,’ he says. He had thought it was inside, and now he can see why the shake sounded different. Inez gives him a moment to look, then asks if he would like someone else to make the next sound."
        "Inez and Santi found the reason for the quiet shake."
        :after #("first-test") :pattern "compare the first sound with ?thing")

      (Beat "switch-places" "switch-places" lena.id
        "Halfway through the round, Lena and Inez change places. Lena sits behind the screen as the listener; she can hear the tray side but cannot see it. Inez comes to the tin with Santi and you. ‘Now I have to keep my guesses to myself for a moment,’ Lena says. Santi puts a finger to his lips and grins."
        "Lena became the listener and Inez joined the people making sounds."
        :after #("compare-first") :pattern "switch places with ?thing")

      (Beat "offer-sounds" "offer-sounds" inez.id
        "Inez points first to the stone and then to the board. ‘We could put the stone in the tin and shake it. Or we could move the tin to the board and tap it.’ Santi likes both ideas and cannot choose. Inez asks you to choose one for this part of the round. Neither the tin nor the stone moves while you decide."
        "Inez offered two different sounds."
        :after #("switch-places") :pattern "hear the choices from ?thing")

      (Beat "choose-rattle" "choose-rattle" inez.id
        "You choose the rattle. Inez nods toward the open tin. ‘This time we'll see the stone go in before we shake,’ she says. Santi holds his hands close to his chest so he can watch. Lena, still on the other side of the screen, hears the voices but has not yet heard the sound you chose. The stone remains on the tray."
        "You chose a rattle; the stone is still on the tray."
        :after #("offer-sounds") :group "sound-choice"
        :pattern "choose a rattle with ?thing")

      (Beat "load-stone" "load-stone" inez.id
        "At your signal, Inez picks up the smooth stone and lowers it into the open tin. It clicks against the bottom and stays there. Santi leans close enough to see it, then steps back to give Inez room. ‘There!’ he says, much more softly than before. The tin is still on the tray; Inez has not made it shake yet."
        "Inez put the stone inside the tin."
        :after #("choose-rattle") :reveal #(#(stone tin))
        :pattern "load the stone with ?thing")

      (Beat "rattle-sound" "rattle-sound" inez.id
        "Inez lifts the tin just above the tray and shakes it twice. The stone makes a bright rattle against the sides. She returns the tin to the tray with the stone still inside. Behind the screen, Lena laughs. ‘That has something in it. A stone?’ Santi wants to answer at once, but Inez lets Lena finish her guess first."
        "Inez shook the stone in the tin; Lena heard a rattle."
        :after #("load-stone") :pattern "shake the tin with ?thing")

      (Beat "rattle-end" "rattle-end" lena.id
        "Lena comes around the screen and looks into the tin. ‘A stone, just as I thought.’ Santi shows her the space on the tray where it had landed before. Inez leaves the stone in the tin, and Santi asks if he can make that sound again after a rest. Lena smiles and offers him the next turn."
        "Lena saw the stone that made the rattle."
        :after #("rattle-sound") :pattern "finish the rattle round with ?thing")

      (Beat "choose-tap" "choose-tap" inez.id
        "You choose a tap. Inez touches the board with one finger, then points to the tin. ‘We can set it here and tap the side,’ she says. Santi asks if the stone gets a turn too. ‘It had one already,’ Inez answers, and he watches her hand. For now the tin and stone both remain on the tray."
        "You chose a tap; the tin is still on the tray."
        :after #("offer-sounds") :group "sound-choice"
        :pattern "choose a tap with ?thing")

      (Beat "slide-tin" "slide-tin" inez.id
        "Inez lifts the empty tin from the tray and sets it on the board. The stone stays where Santi left it, beside the space the tin used to occupy. Santi touches the tray and then the board, checking the two places. Inez holds a finger near the side of the tin, but waits for your signal before making the tap."
        "Inez moved the tin from the tray to the board."
        :after #("choose-tap") :reveal #(#(tin board))
        :pattern "shift the tin with ?thing")

      (Beat "tap-sound" "tap-sound" inez.id
        "At your signal, Inez taps the side of the tin once. The board gives the sharp little sound a flat wooden answer. Lena listens from behind the screen. ‘One tap on the tin,’ she guesses. Santi repeats the word ‘tap’ in a bright whisper. Inez leaves the tin on the board and keeps the stone on the tray."
        "Inez tapped the tin on the board; Lena heard one tap."
        :after #("slide-tin") :pattern "tap the tin with ?thing")

      (Beat "tap-end" "tap-end" lena.id
        "Lena comes around the screen and sees the tin on the board. ‘I could hear the tap, but not where you'd set it,’ she says. Santi points to the stone on the tray. Inez lets him tap the board with a finger; it makes a much softer sound. The tin stays on the board while they listen to the difference."
        "Lena saw the tin on the board after the tap."
        :after #("tap-sound") :pattern "finish the tap round with ?thing")

      (Beat "stone-story" "stone-story" santi.id
        "Santi holds his finger and thumb apart to show how far he thinks the stone missed the tin. ‘I said in, but it was out,’ he says. He tries the words again, louder this time. Lena thanks him for telling her what happened in the first part of the round. Santi seems pleased that the words for the small difference are so short."
        "Santi described his first mistake."
        :after #("first-test") :pattern "ask ?thing about the stone")

      (Beat "screen-story" "screen-story" lena.id
        "Lena runs a hand along the edge of the screen. ‘It's small, but it gives one person a place to listen without watching our hands.’ Santi peeps around an edge, then returns to the tray side. Inez says she likes having a chance to guess before anyone tells her the answer. A breeze moves the edge, but the screen stays up."
        "Lena explained the listening side of the screen."
        :pattern "ask ?thing about the screen")

      (Beat "quiet-story" "quiet-story" inez.id
        "‘At first I heard a little movement, not the rattle I expected,’ Inez says. She remembers waiting for another shake before speaking. ‘I didn't know where the stone was until I came around and saw it beside the tin.’ Santi makes a small shaking motion with his hand. Inez smiles at him without claiming she saw that first move."
        "Inez described what she heard in the first test."
        :after #("compare-first") :pattern "ask ?thing about the quiet shake")

      (Beat "tray-story" "tray-story" santi.id
        "Santi points to the two places on the tray where the stone and tin had been during the first shake. ‘Stone here. Tin here,’ he says. He remembers looking into the tin afterward and finding it empty. Lena asks him to show her the space between his fingers again. He makes it wider, then small, and laughs at his own changing measure."
        "Santi showed where the stone and tin were in the first test."
        :after #("first-test") :pattern "ask ?thing about the first tray"))
    :rooms [street.id home.id bindery.id]
    :closed [home.id bindery.id]
    :cast {lena.id street.id inez.id street.id santi.id street.id}
    :props {tin street.id stone santi.id tray street.id board street.id screen street.id}
    :local {tin (Entity "feature" "the little tin" #("tin")
                  "A little tin with an open top.")
            stone (Entity "feature" "the smooth stone" #("stone")
                    "A small smooth stone for the sound game.")
            tray (Entity "feature" "the game tray" #("tray")
                   "A shallow tray with room for the tin and stone.")
            board (Entity "feature" "the wooden board" #("board")
                    "A flat wooden board beside the tray.")
            screen (Entity "feature" "the small screen" #("screen")
                     "A small standing screen with room behind it for a listener.")}
    :fixtures [tin stone tray board screen]
    :open-holders {tray "on" tin "in" board "on"}
    :aliases {lena.id #("lena") inez.id #("inez") santi.id #("santi")}
    :answers {"where is the tin" tin-place
              "where is the stone" stone-place
              "who is listening" listener
              "what did i predict" prediction
              "what happened in the first test" first-sound
              "what is the second sound" second-plan}
    :village v))

(setv common #("ask lena about the fallen tin"
               "where is the tin"
               "where is the stone"
               "rescue tin from the ground"
               "where is the tin"
               "where is the stone"
               "who is listening"
               "try the screen with lena"
               "who is listening"
               "predict a rattle to santi"
               "what did i predict"
               "where is the tin"
               "where is the stone"
               "what happened in the first test"
               "set the stone with santi"
               "where is the tin"
               "where is the stone"
               "what happened in the first test"
               "test the tin with santi"
               "what happened in the first test"
               "compare the first sound with inez"
               "who is listening"
               "switch places with lena"
               "who is listening"
               "hear the choices from inez"
               "what is the second sound")
      rattle-route #("where is the tin"
                     "where is the stone"
                     "choose a rattle with inez"
                     "what is the second sound"
                     "where is the tin"
                     "where is the stone"
                     "load the stone with inez"
                     "where is the tin"
                     "where is the stone"
                     "what is the second sound"
                     "shake the tin with inez"
                     "what is the second sound")
      tap-route #("where is the tin"
                  "where is the stone"
                  "choose a tap with inez"
                  "what is the second sound"
                  "where is the tin"
                  "where is the stone"
                  "shift the tin with inez"
                  "where is the tin"
                  "where is the stone"
                  "what is the second sound"
                  "tap the tin with inez"
                  "what is the second sound"))

(setv walkthroughs
  {"rattle-end" (+ common rattle-route #("finish the rattle round with lena"))
   "tap-end" (+ common tap-route #("finish the tap round with lena"))}
  optional-walkthroughs
  {"rattle-end" (+ common rattle-route
                   #("ask santi about the stone"
                     "ask lena about the screen"
                     "ask inez about the quiet shake"
                     "ask santi about the first tray"
                     "where is the tin"
                     "where is the stone"
                     "finish the rattle round with lena"))
   "tap-end" (+ common tap-route
                #("ask santi about the stone"
                  "ask lena about the screen"
                  "ask inez about the quiet shake"
                  "ask santi about the first tray"
                  "where is the tin"
                  "where is the stone"
                  "finish the tap round with lena"))})
