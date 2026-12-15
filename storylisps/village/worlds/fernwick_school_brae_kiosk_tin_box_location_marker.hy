"An interrupted game beside the Tin Box."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "school-brae-kiosk-tin-box-location-marker")
      kiosk (v.fact "school-brae-kiosk")
      tin-box (v.fact "school-brae-kiosk-tin-box")
      lane (v.fact "cress-lane")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      joan (v.fact "joan-fox")
      board "brae-clack-board"
      blue-start "brae-clack-blue-start"
      blue-middle "brae-clack-blue-middle"
      red-start "brae-clack-red-start"
      red-high "brae-clack-red-high"
      red-low "brae-clack-red-low"
      blue "brae-clack-blue-counter"
      red "brae-clack-red-counter"
      shelf "brae-clack-keeper-shelf"
      tray "brae-clack-tray")

(assert (= (marker.attribute "base") "wood"))
(assert (= (marker.one "owner") kiosk.id))
(assert (= (marker.one "kept-at") tin-box.id))
(assert (marker.allowed? "shift" ava.id))
(assert (and (= (lane.attribute "access") "open")
             (= (tin-box.one "street") lane.id)
             (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")
             (< (get ava.fields "age") (get beth.fields "age"))
             (< (get ava.fields "age") (get joan.fields "age"))))

(setv entry-room lane.id
      anchor-facts #("school-brae-kiosk-tin-box-location-marker"
                     "school-brae-kiosk"
                     "school-brae-kiosk-tin-box"
                     "cress-lane"
                     "ava-watt"
                     "beth-knox"
                     "joan-fox"))

(defn marker-place [w]
  (at-item w marker.id))

(defn blue-place [w]
  (at-item w blue))

(defn red-place [w]
  (at-item w red))

(defn interrupted-turn [w]
  (if (in "ava-remembers" w.story)
    "Ava saw Beth lift the red counter and set it back when Ava called. Beth's turn was interrupted before she moved it."
    "The click and the interruption have not yet been worked out."))

(defn click-answer [w]
  (if (in "ava-remembers" w.story)
    "Ava saw the Tin Box marker tip against its shelf. Joan heard that click and took it for Beth's counter."
    "Joan heard a click, but its source has not yet been worked out."))

(defn beth-choice [w]
  (cond
    (in "choose-return" w.story)
      "Beth chose to have the blue counter returned before she moves red."
    (in "choose-leave" w.story)
      "Beth chose to leave the blue counter where Joan moved it and use the lower red square."
    True "Beth has not chosen how to resume."))

(setv story-type
  (connected-story
    "The Click Before Beth's Turn"
    lane.id
    "A wooden click comes from the kiosk. Joan quickly slides a blue counter across a small game board on Cress Lane. Beth puts out a hand. ‘I don't think I had my turn yet.’ Ava comes from the Tin Box, looking from the board to the two players. Joan's counter is in the middle; Beth's red counter is still at its start."
    "Find out what interrupted the game, then help Beth decide how it should resume."
    {"return-end" #("blue-returned" "The blue counter is back at its start, and Beth's red counter is on the upper square.")
     "leave-end" #("blue-left" "Joan's blue counter stays in the middle, and Beth's red counter is on the lower square.")}
    #(
      (Beat "try-click" "try-click" joan.id
        "Joan taps the board with a finger. You tap it too, trying to make the sound tell you whose counter moved. Two little clicks answer, close enough to make Joan smile; then a third comes from the edge of the board. ‘Oh,’ she says. ‘That won't tell us which one I heard.’ Her blue counter stays in the middle while she considers it."
        "The sound of a tap alone did not identify the move."
        :pattern "test the click with ?thing")

      (Beat "ava-remembers" "ava-remembers" ava.id
        "Ava speaks softly, but Joan stops tapping to listen. ‘Beth lifted red. I called to her, and she set it back without moving it. The click came from the Tin Box marker tipping against its shelf.’ Joan opens her mouth, then shuts it. Ava is younger than everyone else here, and she is quite sure what she saw before coming outside."
        "Ava corrected Joan's account of the interruption."
        :after #("try-click")
        :pattern "hear what ?thing saw")

      (Beat "beth-remembers" "beth-remembers" beth.id
        "Beth holds her hand just above the red counter. ‘I was deciding between those two squares when Ava called. I put red back to listen. I didn't finish the move.’ She points first to the upper square and then to the lower one. ‘Joan heard a click and moved blue. I can see why, but I still want my turn.’"
        "Beth described her unfinished move and the two red squares."
        :after #("ava-remembers")
        :pattern "trace the interrupted turn with ?thing")

      (Beat "fetch-marker" "fetch-marker" ava.id
        "Ava goes into the Tin Box and brings out its small location marker. She is allowed to shift it, and keeps it in her own hand. ‘It tipped on the high shelf when I reached beside it,’ she says. ‘I set it upright again before I called to Beth.’ Joan bends closer, but Ava does not hand the marker over."
        "Ava brought the marker from the keeper shelf and holds it."
        :after #("ava-remembers")
        :reveal #(#(marker.id ava.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "display-marker" "display-marker" ava.id
        "Ava sets the marker on a small tray beside the kiosk, where everyone can see it. Its gray oval face is plain; the marker belongs to the Tin Box, not to the game. ‘I'll put it back on the shelf when we're done,’ she says. A breeze lifts Beth's sleeve, but the little piece of wood stays on the tray."
        "Ava placed the Tin Box marker on the tray."
        :after #("fetch-marker")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to show the marker")

      (Beat "compare-clicks" "compare-clicks" beth.id
        "With Ava's agreement, Beth listens while Ava tips the marker lightly against the tray. Beth taps the board once beside it. The two sounds are close, though the tray gives a less sharp note. ‘I can't sort them by sound alone,’ Beth says. ‘But Ava saw what tipped, and I remember putting red back.’ Joan looks at the blue counter, thinking."
        "Beth compared the sounds with Ava's account and her own memory."
        :after #("beth-remembers" "display-marker")
        :pattern "compare the clicks with ?thing")

      (Beat "weigh-turns" "weigh-turns" beth.id
        "Beth studies the board. ‘You could slide blue back, and I could take the upper square as I first meant to. Or blue can stay where Joan put it, and I'll take the lower square.’ Joan says she will accept either. Beth asks you to help with the counters once she has chosen; for now, neither counter moves."
        "Beth considered two ways to resume the game."
        :after #("compare-clicks")
        :pattern "weigh the squares with ?thing")

      (Beat "choose-return" "choose-return" beth.id
        "Beth points to blue's starting square. ‘Let's put it back. I'd like to try the upper square without a blue counter already in the middle.’ Joan nods and takes her hand away from the board. Beth asks you to slide blue for her, then move red where she points. Both counters remain where they are until you do."
        "Beth chose to return blue before moving red."
        :after #("weigh-turns")
        :group "resume-choice"
        :pattern "choose the upper square with ?thing")

      (Beat "return-blue" "return-blue" blue
        "You slide the blue counter back to its starting square. It makes a small scrape, then a click when it meets the raised edge. Joan follows it with one finger but lets you finish. ‘That's where it was,’ she says. The middle square is clear again. Beth's red counter has not moved; her hand waits beside the board."
        "The blue counter returned to its starting square."
        :after #("choose-return")
        :reveal #(#(blue blue-start))
        :pattern "slide ?thing back to the start")

      (Beat "upper-red" "upper-red" red
        "Beth points to the upper square. You slide her red counter there, and she presses it flat with a fingertip. ‘That's the move I was trying to make,’ she says, with a quick smile at Ava. Joan leans across to see the space between the two counters. Blue remains at its start, not in the middle of the board."
        "Beth's red counter moved to the upper square."
        :after #("return-blue")
        :reveal #(#(red red-high))
        :pattern "slide ?thing to the upper square")

      (Beat "return-joan" "return-joan" joan.id
        "Joan studies the open middle square. ‘I was too quick. I thought the click was red coming down, and I moved before I looked.’ She curls her fingers around the edge of the board instead of touching blue. ‘Now I can think about my next move. That upper square gives me something to do.’ Beth laughs and tells her to take her time."
        "Joan recognized her mistake and considered the new board."
        :after #("upper-red")
        :pattern "hear the open middle from ?thing")

      (Beat "return-end" "finish-return" beth.id
        "Beth turns the board a little so Joan can see the upper square from her side. The counters stay on their squares. ‘You can plan now,’ she says. Joan puts one finger beside blue, without moving it, and grins. Ava waits by the tray with the Tin Box marker in view, ready to return it to its shelf after their game."
        "Beth finished her turn with blue returned to its start."
        :after #("return-joan")
        :pattern "finish the upper move with ?thing")

      (Beat "choose-leave" "choose-leave" beth.id
        "Beth looks at blue in the middle, then at her own two squares. ‘Leave Joan's move there. I'll use the lower square and see what happens from that side.’ Joan lifts her hands clear of the board. Beth asks you to move red for her when you are ready. Her choice has not moved either counter yet."
        "Beth chose to leave blue in the middle and use the lower square."
        :after #("weigh-turns")
        :group "resume-choice"
        :pattern "choose the lower square with ?thing")

      (Beat "lower-red" "lower-red" red
        "At Beth's pointing finger, you slide the red counter to the lower square. It comes to rest close to the edge of the board. Beth looks along the row and smiles. ‘I don't often start from this side.’ Joan's blue counter remains in the middle, just where she put it after mistaking the click for the end of Beth's turn."
        "Beth's red counter moved to the lower square."
        :after #("choose-leave")
        :reveal #(#(red red-low))
        :pattern "slide ?thing to the lower square")

      (Beat "lower-view" "lower-view" beth.id
        "Beth crouches to bring her eyes level with the board. From here the red and blue counters sit almost in a line. ‘That's a different game already,’ she says. She points out a narrow space beside blue where her red counter might go on a later turn. She leaves both pieces alone; she wants Joan to see the same line."
        "Beth found a possible later move from the lower square."
        :after #("lower-red")
        :pattern "follow the lower line with ?thing")

      (Beat "leave-joan" "leave-joan" joan.id
        "Joan crouches beside Beth and peers along the line. ‘I see it now. You can come right past me if I'm not careful.’ She laughs at her own surprise. ‘I was so sure I'd heard your counter that I never looked at your hand.’ She keeps blue in the middle, as Beth chose, and starts to consider her next move."
        "Joan saw the line and admitted why she had moved early."
        :after #("lower-view")
        :pattern "show the lower line to ?thing")

      (Beat "leave-end" "finish-leave" beth.id
        "Beth rests her elbow on her knee and waits while Joan studies the board. ‘No hurry,’ she says. Joan points toward a square but stops short of moving blue. Ava stays beside the tray; the gray marker is still visible there, separate from the game. She plans to return it to the Tin Box shelf when the players are done."
        "Beth finished her turn with Joan's early move left in place."
        :after #("leave-joan")
        :pattern "finish the lower move with ?thing")

      (Beat "ask-ava-shelf" "ask-ava-shelf" ava.id
        "‘The marker is small and light,’ Ava says. ‘Its shelf is high. I reached beside it, and it tipped against the wood.’ She holds her fingers a short distance apart to show how little it moved. ‘I called because I wanted Beth to hear what happened. I didn't know Joan would take the click for a game move.’"
        "Ava described the small movement of the marker on the shelf."
        :after #("ava-remembers")
        :pattern "ask ?thing about the shelf")

      (Beat "ask-beth-game" "ask-beth-game" beth.id
        "Beth traces two possible lines in the air without touching a counter. ‘The upper square gives me more room near the middle. From the lower one I have a narrow way past blue.’ She likes seeing how a small change opens a different route. ‘Neither square tells me what I'll do next. Joan gets to make that interesting.’"
        "Beth explained the different routes from the red squares."
        :after #("beth-remembers")
        :pattern "ask ?thing about the red routes")

      (Beat "ask-joan-ear" "ask-joan-ear" joan.id
        "Joan cups a hand beside her ear and gives you a crooked smile. ‘I heard one click. I didn't see Beth's red counter come down, though I thought I had.’ She taps her knee instead of the board. ‘Ava was looking at both of us from the kiosk. I should have asked her before I moved blue.’"
        "Joan separated the click she heard from the move she assumed."
        :after #("ava-remembers")
        :pattern "ask ?thing about the sound")

      (Beat "ask-ava-call" "ask-ava-call" ava.id
        "Ava says she called Beth's name because Beth was near enough to hear her. ‘I wanted to tell someone about the marker. Beth stopped and looked up, and I saw red go back where it had been.’ Ava smiles at Joan. ‘I didn't see what you thought the sound was. I only saw your blue counter move afterward.’"
        "Ava described what she saw and what she could not know."
        :after #("ava-remembers")
        :pattern "ask ?thing about the call")
      )
    :rooms [lane.id kiosk.id tin-box.id]
    :cast {ava.id lane.id beth.id lane.id joan.id lane.id}
    :props {marker.id shelf
            shelf tin-box.id
            tray lane.id
            board lane.id
            blue-start board
            blue-middle board
            red-start board
            red-high board
            red-low board
            blue blue-middle
            red red-start}
    :local {shelf (Entity "feature" "the keeper shelf" #("shelf")
                    "A high shelf in the Tin Box.")
            tray (Entity "feature" "the marker tray" #("tray")
                   "A small tray beside the kiosk.")
            board (Entity "feature" "the game board" #("board")
                    "A small board with colored squares for two counters.")
            blue-start (Entity "feature" "the blue start" #("blue start")
                         "The starting square for the blue counter.")
            blue-middle (Entity "feature" "the blue middle" #("blue middle")
                          "A middle square for the blue counter.")
            red-start (Entity "feature" "the red start" #("red start")
                        "The starting square for the red counter.")
            red-high (Entity "feature" "the upper red square" #("upper square")
                       "The upper of two squares Beth can choose for red.")
            red-low (Entity "feature" "the lower red square" #("lower square")
                      "The lower of two squares Beth can choose for red.")
            blue (Entity "feature" "the blue counter" #("blue counter")
                   "Joan's blue game counter.")
            red (Entity "feature" "the red counter" #("red counter")
                  "Beth's red game counter.")}
    :fixtures [marker.id shelf tray board blue-start blue-middle
               red-start red-high red-low blue red]
    :open-holders {tray "on" board "on"
                   blue-start "on" blue-middle "on"
                   red-start "on" red-high "on" red-low "on"}
    :aliases {ava.id #("ava") beth.id #("beth") joan.id #("joan")
              marker.id #("tin box marker" "marker")}
    :answers {"where is the tin box marker" marker-place
              "where is the blue counter" blue-place
              "where is the red counter" red-place
              "whose turn was interrupted" interrupted-turn
              "what made the click" click-answer
              "what has beth chosen" beth-choice}
    :village v))

(setv common
  #("test the click with joan"
    "whose turn was interrupted"
    "hear what ava saw"
    "whose turn was interrupted"
    "trace the interrupted turn with beth"
    "where is the tin box marker"
    "ask ava to bring the marker"
    "where is the tin box marker"
    "ask ava to show the marker"
    "where is the tin box marker"
    "compare the clicks with beth"
    "weigh the squares with beth"))

(setv return-route
  #("what has beth chosen"
    "choose the upper square with beth"
    "what has beth chosen"
    "where is the blue counter"
    "slide blue counter back to the start"
    "where is the blue counter"
    "where is the red counter"
    "slide red counter to the upper square"
    "where is the red counter"
    "hear the open middle from joan"
    "finish the upper move with beth"))

(setv leave-route
  #("what has beth chosen"
    "choose the lower square with beth"
    "what has beth chosen"
    "where is the red counter"
    "slide red counter to the lower square"
    "where is the red counter"
    "follow the lower line with beth"
    "show the lower line to joan"
    "finish the lower move with beth"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "leave-end" (+ common leave-route)})

(setv optional-walkthroughs
  {"return-end"
    (+ common
       #("ask ava about the shelf"
         "ask beth about the red routes"
         "ask joan about the sound"
         "ask ava about the call")
       return-route)
   "leave-end"
    (+ common
       #("ask ava about the call"
         "ask joan about the sound"
         "ask beth about the red routes"
         "ask ava about the shelf")
       leave-route)})
