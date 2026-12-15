"An interrupted rehearsal on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ciro-lane-pencil")
      ciro (v.fact "ciro-lane")
      enzo (v.fact "enzo-lane")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-23-market-walk")
      road (v.fact "market-walk")
      tin "lane-rehearsal-tin"
      board "lane-rehearsal-board"
      mat "lane-rehearsal-mat"
      ledge "lane-rehearsal-ledge"
      sheet "lane-rehearsal-sheet")

(assert (and (= (pencil.one "owner") ciro.id)
             (pencil.allowed? "shift" ciro.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))
(assert (and (= (get ciro.fields "pronouns") "he")
             (= (get enzo.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("ciro-lane-pencil" "ciro-lane" "enzo-lane"
                     "reem-moss" "eastgate-23-market-walk" "market-walk"))

(defn tin-place [w] (at-item w tin))
(defn sheet-place [w] (at-item w sheet))
(defn pencil-place [w] (at-item w pencil.id))

(defn sound-state [w]
  (cond
    (.get w.story "soften-tin")
      "The tin is on the mat now. Earlier, its sound on the board covered Ciro's last word."
    (.get w.story "test-metal")
      "Enzo set the tin on the board and tapped it. Reem missed Ciro's last word."
    True
      "The tin fell on the street and interrupted Ciro. Nobody has tested it on the board yet."))

(defn cue-state [w]
  (cond
    (.get w.story "post-sheet")
      "Ciro's marked sheet is on the ledge, where Reem can see its cue."
    (.get w.story "write-mark")
      "Ciro has marked the sheet on the board; it has not been moved to the ledge."
    (.get w.story "learn-beat")
      "Enzo and Ciro have tried a quiet beat as a listening cue."
    (.get w.story "choose-beat")
      "They chose a listening cue, but have not tried the beat yet."
    (.get w.story "choose-sheet")
      "They chose a written cue, but Ciro has not marked the sheet yet."
    True
      "There is no chosen cue yet."))

(defn hearing-state [w]
  (cond
    (.get w.story "try-beat")
      "Reem heard Ciro's last word after the quiet beat."
    (.get w.story "try-sheet")
      "Reem saw the mark and heard Ciro's last word when she waited for it."
    (.get w.story "hear-word")
      "During the loud test, Reem heard the start but missed the last word."
    (.get w.story "test-metal")
      "The loud test has happened; Reem has not yet said what she heard."
    True
      "Reem has not yet listened to the test."))

(setv story-type
  (connected-story
    "Ciro's Last Word and the Falling Tin"
    road.id
    "A tin hits the paving on Market Walk with a sharp clack. Ciro stops in the middle of a line, his green pencil still in his hand. Enzo bends toward the tin; Reem, who has stopped to listen, lifts her head. Ciro wants to finish his rehearsal without losing the little word at the end. The tin has given them an unexpected sound to work with."
    "Help Ciro make a cue that lets Reem hear the end of his line."
    {"sheet-end" #("written-cue" "The marked sheet stays on the ledge for the next listener.")
     "beat-end" #("listening-cue" "The tin stays on the mat, ready for a softer beat.")}

    #((Beat "catch-sound" "catch-sound" ciro.id
       "Ciro lets out a breath. ‘I was nearly at the end. Then that tin went clack, and I forgot where I was.’ He says the last word is ‘home’, a small word he wants people to hear. Reem offers to be his listener. Enzo picks up the tin from the paving and turns it in his hands, looking at the board beside him."
       "Ciro named the word he wants heard."
       :reveal #(#(tin enzo.id))
       :pattern "catch the sound with ?thing")

      (Beat "test-metal" "test-metal" enzo.id
       "‘Let's hear it once more,’ Enzo says. He sets the tin on the wooden board and taps its side just as Ciro reaches the last word. The clack jumps out, bright and hard. Ciro's mouth moves, but Reem's face goes blank. Enzo lifts his hand. ‘Oh. I thought a clear beat would help. That was rather more than clear.’"
       "Enzo's loud test covered Ciro's last word."
       :after #("catch-sound")
       :reveal #(#(tin board))
       :pattern "test the metal with ?thing")

      (Beat "hear-word" "hear-word" reem.id
       "Reem shakes her head. ‘I heard the start. At the end I heard the tin, not the word.’ She touches one ear, then smiles at Ciro. ‘I was listening to you, but my attention went to that clack.’ Ciro says the missing word again, without the tin. This time she hears ‘home’ and repeats it softly."
       "Reem identified what she missed in the loud test."
       :after #("test-metal")
       :pattern "hear the missing word with ?thing")

      (Beat "spread-sheet" "spread-sheet" ciro.id
       "Ciro opens a sheet of paper and lays it on the board beside the tin. He keeps his pencil in his hand. ‘I brought this for a few words if I lost my place,’ he says. The paper lifts at one corner; you smooth it with your palm. Reem can see the blank space, but Ciro has not written a cue on it."
       "Ciro put the sheet on the board."
       :after #("hear-word")
       :reveal #(#(sheet board))
       :pattern "spread the sheet with ?thing")

      (Beat "compare-cues" "compare-cues" reem.id
       "Reem points first to the paper, then to the tin. ‘A mark could tell me when to give that last word my attention. Or we could listen for a softer beat before it.’ Ciro likes the idea of a mark he can make himself. Enzo wants to try the sound again, more gently. Reem asks you which way they should try."
       "Reem offered a written cue or a listening cue."
       :after #("spread-sheet")
       :pattern "compare the cues with ?thing")

      (Beat "choose-sheet" "choose-sheet" ciro.id
       "You suggest the written cue. Ciro's quick smile returns. ‘I can make it big enough to see without filling the whole page.’ Reem agrees to watch for it, then listen to the line rather than keep her eyes on the paper. Enzo holds his hands away from the tin. The sheet is still on the board, and Ciro has not marked it yet."
       "The group chose a written cue."
       :after #("compare-cues") :group "cue-choice"
       :pattern "choose a written cue with ?thing")

      (Beat "write-mark" "write-mark" ciro.id
       "Ciro makes a short green line across the sheet, then adds a small arrow toward its end. His pencil moves easily in his right hand. ‘Not a lot of words,’ he says. ‘Just a way to remember where to listen.’ Reem leans over the board and sees the mark. Ciro keeps his pencil; the paper stays beside the tin."
       "Ciro marked the sheet with his pencil."
       :after #("choose-sheet")
       :pattern "mark the listening place with ?thing")

      (Beat "post-sheet" "post-sheet" ciro.id
       "You lift the marked sheet from the board and set it on the small ledge facing Reem. Ciro presses its corner flat and steps back. The green line is visible from where she stands, though she has to look up from it to see his face. ‘That's good,’ he says. ‘Now you don't have to stand over the board to see it.’"
       "The visitor moved Ciro's marked sheet to the ledge."
       :after #("write-mark")
       :reveal #(#(sheet ledge))
       :pattern "set the cue in view with ?thing")

      (Beat "try-sheet" "try-sheet" reem.id
       "Reem looks at the line and arrow, then turns toward Ciro. He speaks the line again. She lets the first words pass without trying to say them with him, and waits for the little word at the end. ‘Home,’ she says after him. Ciro nods. Enzo leaves the tin alone, and the only sound between their voices is a passing step."
       "Reem used the mark and heard the last word."
       :after #("post-sheet")
       :pattern "follow the written cue with ?thing")

      (Beat "sheet-end" "sheet-end" ciro.id
       "Ciro tries the line once more with a little more breath behind it. Reem watches him rather than the sheet this time and catches the word. ‘I knew where to wait,’ she says. Ciro leaves the marked paper on the ledge for another listener and slips his pencil into his hand again. Enzo gives a quiet clap instead of tapping the tin."
       "Ciro finished with the marked sheet on the ledge."
       :after #("try-sheet")
       :pattern "finish the marked line with ?thing")

      (Beat "choose-beat" "choose-beat" enzo.id
       "You suggest a listening cue. Enzo nods, but does not touch the tin yet. ‘A beat can give the ear a place to wait. It doesn't have to be loud.’ Ciro wants to keep the word in his own voice, not have the tin say it for him. Reem is willing to close her eyes for the next try."
       "The group chose a listening cue."
       :after #("compare-cues") :group "cue-choice"
       :pattern "choose a listening cue with ?thing")

      (Beat "soften-tin" "soften-tin" enzo.id
       "You lift the tin off the board and set it on the folded mat. Enzo taps it lightly with one finger. The mat takes the hard edge off the sound; there is a low, short knock instead of the sharp clack. ‘That's a different sound,’ Reem says. The sheet remains on the board, with space still waiting for a mark."
       "The visitor moved the tin from the board to the mat."
       :after #("choose-beat")
       :reveal #(#(tin mat))
       :pattern "soften the metal with ?thing")

      (Beat "learn-beat" "learn-beat" ciro.id
       "Enzo taps once, waits, and taps again. Ciro tries his line after the second sound but comes in too soon. He laughs at himself. You hold up two fingers, lowering one at each tap. On the next try he waits until your hand is still before he begins. The tin stays on the mat, and Reem listens with her eyes closed."
       "Ciro practiced waiting for the quiet beat."
       :after #("soften-tin")
       :pattern "learn the quiet beat with ?thing")

      (Beat "try-beat" "try-beat" reem.id
       "Enzo taps twice, leaving a little space between the sounds. Ciro waits, then speaks. Reem keeps her eyes closed until he finishes. ‘Home,’ she says, opening them. ‘I heard it that time. The taps told me when to listen, but they didn't come over your word.’ Enzo looks pleased and keeps his finger resting beside the tin."
       "Reem heard the last word after the quiet beat."
       :after #("learn-beat")
       :pattern "listen after the beat with ?thing")

      (Beat "beat-end" "beat-end" ciro.id
       "Ciro asks for one more try. Enzo gives the two soft taps and Ciro waits for the silence after them. His last word reaches Reem without a clack over it. ‘I like that little space,’ Ciro says. The tin stays on the mat for another listener, while the unmarked sheet remains on the board and his pencil remains in his hand."
       "Ciro finished with the tin on the mat."
       :after #("try-beat")
       :pattern "finish the quiet line with ?thing")

      (Beat "voice-detail" "voice-detail" ciro.id
       "Ciro says his voice can get quiet when he is thinking about the next part. ‘I don't want to shout all of it. I want the end to have room.’ He tries the last word on its own, first very softly and then with a little more breath. Reem nods at the second try, though he has not begun the whole line again."
       "Ciro described the voice he wants for the line."
       :after #("catch-sound")
       :pattern "ask ?thing about his voice")

      (Beat "metal-detail" "metal-detail" enzo.id
       "Enzo rubs the side of his finger. ‘I expected the metal to ring, but I didn't think about the board making it sound so big.’ He gives Ciro a look of apology. ‘I was trying to help you keep your place, not take your word away.’ Ciro says he knows. Enzo asks him to say if another test is too much."
       "Enzo explained his mistake with the loud test."
       :after #("test-metal")
       :pattern "ask ?thing about the loud test")

      (Beat "witness-detail" "witness-detail" reem.id
       "‘I saw Ciro's mouth move at the end of the loud test,’ Reem says, ‘but I couldn't tell what he said from that alone.’ She points toward the place where she stood. The sound had reached her clearly; the word had not. ‘That's why I asked him to say it again. I didn't want to guess and tell him I heard it.’"
       "Reem separated what she saw from what she heard."
       :after #("hear-word")
       :pattern "ask ?thing what she missed")

      (Beat "pencil-detail" "pencil-detail" ciro.id
       "Ciro turns the green pencil between his fingers. ‘I brought it from my desk because I thought I might want to write something down.’ The wood has a soft look, and its round edge sits easily in his hand. ‘You can tell me what you think might help. I'll do the writing myself.’ He keeps hold of the pencil."
       "Ciro offered to do his own writing."
       :after #("catch-sound")
       :pattern "ask ?thing about his pencil")

      (Beat "count-detail" "count-detail" enzo.id
       "Enzo counts two spaces on his fingers without touching the tin. ‘A sound and a wait aren't the same thing,’ he says. ‘I rushed them together before.’ He lets one finger fall, pauses, then lowers the other. Ciro watches his hand and tries breathing out after the second finger. Neither of them moves the paper or the tin."
       "Enzo showed a count without moving either prop."
       :after #("compare-cues")
       :pattern "count the spaces with ?thing")

      (Beat "listener-detail" "listener-detail" reem.id
       "Reem says she likes being asked what she actually heard. ‘If I miss a word, I can say so. You don't have to make the whole line louder just for me.’ She glances at Ciro. ‘And if I do hear it, I can tell you that too.’ Ciro gives her a quick smile and says he wants an honest listener."
       "Reem offered to listen and report honestly."
       :after #("compare-cues")
       :pattern "ask ?thing about listening"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ciro.id road.id enzo.id road.id reem.id road.id}
    :props {pencil.id ciro.id
            tin road.id board road.id mat road.id ledge road.id sheet ciro.id}
    :local {tin (Entity "feature" "the metal tin" #("tin")
                  "A small metal tin with a firm side.")
            board (Entity "feature" "the wooden board" #("board")
                    "A flat wooden board beside the public path.")
            mat (Entity "feature" "the folded mat" #("mat")
                  "A folded mat with a soft upper surface.")
            ledge (Entity "feature" "the small ledge" #("ledge")
                    "A low ledge facing the place where Reem stands.")
            sheet (Entity "feature" "Ciro's sheet" #("sheet" "paper")
                    "A sheet of paper with room for a few marks.")}
    :fixtures [pencil.id tin board mat ledge sheet]
    :open-holders {board "on" mat "on" ledge "on"}
    :aliases {ciro.id #("ciro") enzo.id #("enzo") reem.id #("reem")
              pencil.id #("pencil")}
    :answers {"where is the tin" tin-place
              "where is the sheet" sheet-place
              "where is ciros pencil" pencil-place
              "what happened to the sound" sound-state
              "what is the cue" cue-state
              "what did reem hear" hearing-state}
    :village v))

(setv common
  #("catch the sound with ciro"
    "where is the tin"
    "test the metal with enzo"
    "what happened to the sound"
    "hear the missing word with reem"
    "spread the sheet with ciro"
    "where is the sheet"
    "compare the cues with reem"))

(setv written-route
  #("choose a written cue with ciro"
    "what is the cue"
    "mark the listening place with ciro"
    "where is ciros pencil"
    "set the cue in view with ciro"
    "where is the sheet"
    "follow the written cue with reem"
    "what did reem hear"
    "finish the marked line with ciro"))

(setv listening-route
  #("choose a listening cue with enzo"
    "what is the cue"
    "soften the metal with enzo"
    "where is the tin"
    "learn the quiet beat with ciro"
    "listen after the beat with reem"
    "what did reem hear"
    "finish the quiet line with ciro"))

(setv walkthroughs
  {"sheet-end" (+ common written-route)
   "beat-end" (+ common listening-route)})

(setv optional-talk
  #("ask ciro about his voice"
    "ask enzo about the loud test"
    "ask reem what she missed"
    "ask ciro about his pencil"
    "count the spaces with enzo"
    "ask reem about listening"))

(setv optional-walkthroughs
  {"sheet-end" (+ common optional-talk written-route)
   "beat-end" (+ common optional-talk listening-route)})
