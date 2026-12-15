"An early welcome for Inez on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "hazelcross-clock-room-timing-stool-location-marker")
      clock-room (v.fact "hazelcross-clock-room")
      stool (v.fact "hazelcross-clock-room-timing-stool")
      lane (v.fact "clock-lane")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      inez (v.fact "inez-vega")
      path "welcome-lane-path"
      board "welcome-low-board"
      stand "welcome-paper-stand"
      bend "welcome-far-bend"
      sheet "welcome-large-sheet"
      strip "welcome-test-strip"
      tray "welcome-small-tray")

(assert (and (= (marker.attribute "base") "wood")
             (= (get marker.fields "slot") "shelf")
             (= (marker.attribute "face") "plain")))
(assert (and (= (marker.one "owner") clock-room.id)
             (= (marker.one "kept-at") stool.id)))
(assert (and (marker.allowed? "shift" huw.id)
             (marker.allowed? "take" huw.id)))
(assert (and (= (get clock-room.fields "access") "staff")
             (= (get stool.fields "access") "staff")
             (= (lane.attribute "access") "open")))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (in huw.id (ruth.targets "parent"))
             (in inez.id (huw.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("hazelcross-clock-room-timing-stool-location-marker"
                     "hazelcross-clock-room"
                     "hazelcross-clock-room-timing-stool"
                     "clock-lane" "huw-lang" "ruth-lang" "inez-vega"))

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn strip-place [w]
  (at-item w strip))

(defn path-state [w]
  (if (in "rescue-sheet" w.story)
    "The sheet was lifted off the path. The path is clear of it now."
    "The welcome sheet is on the public path, where the wind carried it."))

(defn arrival-state [w]
  (cond
    (in "greet-inez" w.story)
      "Inez has arrived and heard that the welcome is for her."
    (in "late-arrival" w.story)
      "Inez has come round the bend. She has not yet heard the welcome."
    True
      "Inez has not come round the bend yet."))

(defn welcome-state [w]
  (cond
    (in "fold-for-inez" w.story)
      "Inez holds the folded welcome. It is smaller, and she can read it again later."
    (in "raise-welcome" w.story)
      "The welcome stands at the edge of the lane, where it can be read."
    (in "choose-fold" w.story)
      "Inez has agreed to a folded welcome, but the sheet has not been folded yet."
    (in "choose-stand" w.story)
      "Inez has agreed to a standing welcome, but the sheet has not been raised yet."
    (in "late-arrival" w.story)
      "Inez has arrived before the welcome was ready. The sheet is still on the low board."
    (in "rescue-sheet" w.story)
      "Ruth wants to welcome Inez. The sheet is on the low board."
    True
      "Ruth wants to welcome Inez, but the sheet has blown onto the path."))

(defn marker-work [w]
  (cond
    (or (in "return-standing" w.story) (in "return-folded" w.story))
      "Huw has returned the marker to the Timing Stool shelf."
    (or (in "lift-standing" w.story) (in "lift-folded" w.story))
      "Huw has lifted the marker off the sheet and is holding it."
    (in "weight-sheet" w.story)
      "Huw set the marker on the sheet to hold it on the low board."
    (in "fetch-marker" w.story)
      "Huw fetched the marker and is holding it; he has not set it on the sheet yet."
    True
      "Huw has not fetched the marker from its shelf."))

(setv story-type
  (connected-story
    "Ruth's Welcome in the Wind"
    lane.id
    "A large sheet of paper slides across Clock Lane and comes to rest in the public path. Ruth Lang runs a step after it, then stops. ‘That's for Inez!’ she says. Huw Lang has a low board and a small paper stand at the edge of the lane. A breeze lifts one corner of the sheet. Inez has not come round the bend yet."
    "Help Ruth welcome Inez without leaving the sheet in the public path."
    {"standing-end" #("welcome-standing"
                      "Inez reads the welcome at the edge of the lane. The marker is back inside.")
     "folded-end" #("welcome-folded"
                    "Inez holds a folded welcome she can read again. The marker is back inside.")}

    #((Beat "notice-surprise" "notice-surprise" ruth.id
       "Ruth points at the sheet, then presses her hands against her coat. ‘I wanted Inez to see it all at once,’ she says. The paper gives a dry flutter as someone approaches along the lane. Huw reaches toward Ruth, not the sheet. ‘Wait here. We can ask for help before it goes any farther.’ Ruth looks at you."
       "Ruth asked for help with the sheet."
       :pattern "notice the surprise with ?thing")

      (Beat "rescue-sheet" "rescue-sheet" sheet
       "You lift the sheet out of the path and lay it flat on the low board at the edge. Its corners tap against the wood. Ruth lets out a breath. ‘The big letters are still there!’ Huw puts a hand near one corner without covering the words. The approaching person has room to pass, and the sheet is no longer underfoot."
       "The visitor moved the sheet from the path to the board."
       :after #("notice-surprise")
       :reveal #(#(sheet board))
       :pattern "rescue ?thing from the path")

      (Beat "expect-inez" "expect-inez" ruth.id
       "‘It's for Inez,’ Ruth says. ‘She said hello to me every morning when I had my new satchel. I wanted to say it back in big letters.’ The welcome has a yellow sun and a row of uneven blue letters. Huw smiles at the sun. Ruth wants Inez to get a surprise, but she also wants her to have time to read it."
       "Ruth explained whom she wanted to welcome."
       :after #("rescue-sheet")
       :pattern "ask ?thing who is expected")

      (Beat "fetch-marker" "fetch-marker" huw.id
       "Huw watches the paper lift again. ‘There's a small wooden marker inside the Clock Room. I can shift it for a moment while we get the welcome ready.’ He goes in alone and comes back with the oval marker in his hand. Its brown wood has a plain face and a plain back. ‘No writing on this one,’ he says."
       "Huw fetched the Clock Room marker from its shelf."
       :after #("expect-inez")
       :reveal #(#(marker.id huw.id))
       :pattern "ask ?thing to fetch the marker")

      (Beat "weight-sheet" "weight-sheet" huw.id
       "At your suggestion, Huw sets the marker on a blank corner of the sheet. The paper stops tapping against the board. Ruth bends close to the yellow sun. ‘It looks like a little brown moon,’ she says. ‘A moon that has to go home,’ Huw replies, keeping the letters clear. The marker is resting on the actual welcome, not on the path."
       "Huw used the marker to hold the sheet on the board."
       :after #("fetch-marker")
       :reveal #(#(marker.id sheet))
       :pattern "ask ?thing to weight the sheet")

      (Beat "late-arrival" "late-arrival" ruth.id
       "Ruth peers down the lane. ‘She said after lunch. I thought we had plenty of time!’ Inez comes round the bend sooner than Ruth expected, although she had been delayed on her way. She slows when she sees the three of you and the large paper. Ruth's mouth falls open. The marker holds the sheet flat while Inez approaches along the clear path."
       "Inez arrived before the welcome was ready."
       :after #("weight-sheet")
       :reveal #(#(inez.id lane.id))
       :pattern "watch for inez with ?thing")

      (Beat "greet-inez" "greet-inez" inez.id
       "‘Hello, Inez,’ you say. ‘Ruth made you something.’ Inez comes to the edge and reads the first big blue letter. Ruth hides her face for a moment, then says, ‘I wanted you to see the whole thing at once.’ Inez laughs softly. ‘I can wait for the rest. I like knowing someone wanted to welcome me.’ Huw keeps the board steady."
       "Inez heard that Ruth made her a welcome."
       :after #("late-arrival")
       :pattern "greet ?thing at the edge")

      (Beat "discuss-welcome" "discuss-welcome" inez.id
       "Inez looks from the paper stand to Ruth. ‘If it's up on the stand, I can read it here. If we fold it, I can take it with me and read it again.’ Ruth would like the big letters to show, but she likes the second idea too. Huw points to the clear edge beside the board. Inez asks you to help them choose."
       "Inez offered two ways to enjoy the welcome."
       :after #("greet-inez")
       :pattern "weigh the choices with ?thing")

      (Beat "choose-stand" "choose-stand" inez.id
       "You suggest putting the welcome on the stand at the edge of the lane. ‘Then the sun can be as big as Ruth made it,’ Inez says. Ruth grins and points out the front of the stand. Huw agrees to lift his marker first. For now the sheet is still flat on the board, with the marker holding its corner."
       "Inez agreed to a standing welcome; nothing moved yet."
       :after #("discuss-welcome") :group "welcome-choice"
       :pattern "choose the standing welcome with ?thing")

      (Beat "lift-standing" "lift-standing" huw.id
       "Huw takes the wooden marker off the corner and holds it in his palm. The edge of the paper rises, so you and Ruth each catch a side. ‘Ready when you are,’ Ruth says, her fingers well away from the blue letters. Huw steps back with the marker. The sheet remains on the low board until you move it."
       "Huw lifted the marker and holds it."
       :after #("choose-stand")
       :reveal #(#(marker.id huw.id))
       :pattern "lift the marker from the sheet with ?thing")

      (Beat "raise-welcome" "raise-welcome" ruth.id
       "You and Ruth lift the sheet together and set it on the paper stand. Ruth tucks the bottom edge into its low lip. The yellow sun faces Inez, and the whole row of blue letters is visible. ‘There!’ Ruth says, stepping back beside you. The stand is at the edge, not across the path. The low board is clear of the welcome."
       "The visitor and Ruth raised the sheet on the stand."
       :after #("lift-standing")
       :reveal #(#(sheet stand))
       :pattern "raise the welcome on the stand with ?thing")

      (Beat "return-standing" "return-standing" huw.id
       "Huw glances at the marker in his hand. ‘I said it had to go home.’ He takes it into the Clock Room and returns it to the high shelf at the Timing Stool, then comes outside again. Inez is still reading the welcome on its stand. Ruth asks whether the wooden moon will miss the sun. Huw says it knows where to find the shelf."
       "Huw returned the marker to the Timing Stool shelf."
       :after #("raise-welcome")
       :reveal #(#(marker.id stool.id))
       :pattern "return the marker from the standing welcome with ?thing")

      (Beat "standing-end" "standing-end" inez.id
       "Inez reads the blue letters aloud, slowly enough for Ruth to hear each one. Then she looks at the yellow sun. ‘That's a good welcome,’ she says. Ruth stands beside her rather than in front of the paper. A passerby goes along the lane without moving the stand. Inez stays to read the words once more, and Ruth joins in."
       "Inez read the welcome on the stand."
       :after #("return-standing")
       :pattern "finish the standing welcome with ?thing")

      (Beat "choose-fold" "choose-fold" inez.id
       "You suggest folding the welcome for Inez to take with her. Ruth looks at the big sun, then at Inez. ‘It won't all show at once,’ she says. ‘No,’ Inez agrees, ‘but I can open it whenever I want.’ Ruth nods and finds the middle with her eye. Huw offers to lift the marker. The sheet is still flat on the board."
       "Inez agreed to a folded welcome; nothing moved yet."
       :after #("discuss-welcome") :group "welcome-choice"
       :pattern "choose the folded welcome with ?thing")

      (Beat "lift-folded" "lift-folded" huw.id
       "Huw lifts the marker from the sheet and closes his hand around it. A corner of the paper begins to rise, but Ruth catches it before it can flap over the sun. ‘I'll hold this side,’ she tells you. Huw waits beside the board with the marker. Nobody has folded the welcome or handed it to Inez yet."
       "Huw lifted the marker and holds it."
       :after #("choose-fold")
       :reveal #(#(marker.id huw.id))
       :pattern "free the sheet for folding with ?thing")

      (Beat "fold-for-inez" "fold-for-inez" ruth.id
       "You bring the edges of the sheet together while Ruth holds the corners. The big sun disappears inside the fold, and Ruth gives a little sigh. Inez opens her hands. You pass her the folded welcome, and she turns it carefully so the crease is at the bottom. ‘Now I can carry the sun with me,’ she says. Ruth's smile returns."
       "The visitor folded the sheet and gave it to Inez."
       :after #("lift-folded")
       :reveal #(#(sheet inez.id))
       :pattern "fold the welcome for inez with ?thing")

      (Beat "return-folded" "return-folded" huw.id
       "Huw takes the marker back into the Clock Room. A moment later he comes out again, leaving it on the high shelf at the Timing Stool. Inez keeps the folded paper in both hands. Ruth traces a line in the air where she made the crease. ‘The sun is still there,’ Inez says, and Ruth nods as if she has checked."
       "Huw returned the marker to the Timing Stool shelf."
       :after #("fold-for-inez")
       :reveal #(#(marker.id stool.id))
       :pattern "return the marker after folding with ?thing")

      (Beat "folded-end" "folded-end" inez.id
       "Inez opens one edge just enough to see a yellow arc. ‘There you are,’ she says to the sun. The welcome is too small to show everyone now, but it fits in her hands and can go with her. Ruth asks if Inez will open it again later. ‘I will. I want to see those letters again,’ Inez says."
       "Inez kept the folded welcome to read again."
       :after #("return-folded")
       :pattern "finish the folded welcome with ?thing")

      (Beat "ruth-mistake" "ruth-mistake" ruth.id
       "Ruth tells you what happened before you arrived. She had left the sheet at the edge while she brought the stand over. ‘I thought the board would keep it there, but the board wasn't on top of it.’ The breeze caught the paper and carried it into the path. She draws a little arc in the air to show you how it went."
       "Ruth described the mistake that sent the sheet into the path."
       :after #("rescue-sheet")
       :pattern "ask ?thing what went wrong")

      (Beat "marker-story" "marker-story" huw.id
       "‘The marker belongs to the Clock Room,’ Huw says. ‘It's kept at the Timing Stool, on a high shelf. I can shift it and put it back.’ He describes its plain sides with a small smile. Ruth had thought the wood was another blank piece for writing. Huw caught her pencil before she touched it; the marker has no name or picture on it."
       "Huw explained the marker and kept its plain face unmarked."
       :after #("fetch-marker")
       :pattern "ask ?thing about the plain wood")

      (Beat "test-fold" "test-fold" ruth.id
       "Ruth takes the small test strip from the board and folds it with you. The first crease is crooked. She opens it, turns the strip, and presses a second line with the side of her thumb. ‘That one's better,’ she says. She lays the little folded strip on the tray. The test uses only the strip; it does not move the welcome."
       "Ruth folded the test strip and placed it on the tray."
       :after #("rescue-sheet")
       :reveal #(#(strip tray))
       :pattern "fold the test strip with ?thing")

      (Beat "inez-delay" "inez-delay" inez.id
       "Inez says she stopped to talk with someone on her way and thought she would be later still. ‘Then I came round the bend and saw Ruth trying not to tell me something.’ Ruth laughs. ‘I wasn't very good at that.’ Inez says she likes surprises, but she likes having a little time to read even more. She thanks Ruth for making the letters large."
       "Inez explained her arrival and her wish to read slowly."
       :after #("greet-inez")
       :pattern "ask ?thing about arriving"))
    :rooms [lane.id clock-room.id stool.id]
    :closed [clock-room.id stool.id]
    :cast {huw.id lane.id ruth.id lane.id inez.id bend}
    :props {marker.id stool.id
            path lane.id board lane.id stand lane.id bend lane.id
            sheet path strip board tray lane.id}
    :local
      {path (Entity "feature" "the public path" #("path")
              "The paved public path runs along Clock Lane.")
       board (Entity "feature" "the low board" #("board")
               "A low board stands at the edge of the lane.")
       stand (Entity "feature" "the paper stand" #("stand")
               "A small stand with a lip for a sheet of paper, at the edge of the lane.")
       bend (Entity "feature" "the far bend" #("bend")
              "The far end of the lane is beyond a hedge.")
       sheet (Entity "feature" "the welcome sheet" #("sheet" "welcome")
               "A large paper welcome with blue letters and a yellow sun.")
       strip (Entity "feature" "the test strip" #("strip")
               "A narrow strip of paper for trying a fold.")
       tray (Entity "feature" "the small tray" #("tray")
              "A small tray beside the low board.")}
    :fixtures [marker.id path board stand bend sheet strip tray]
    :open-holders {path "on" board "on" stand "on" sheet "on" tray "on"}
    :aliases {huw.id #("huw") ruth.id #("ruth") inez.id #("inez")
              marker.id #("marker" "timing marker")}
    :answers {"where is timing stool marker" marker-place
              "where is welcome sheet" sheet-place
              "where is test strip" strip-place
              "what happened to the path" path-state
              "has inez arrived" arrival-state
              "what is ruth planning" welcome-state
              "what did huw do with the marker" marker-work}
    :village v))

(setv status #("where is welcome sheet" "where is timing stool marker")
      common
        (+ #("notice the surprise with ruth")
           status
           #("rescue sheet from the path")
           status
           #("ask ruth who is expected"
             "ask huw to fetch the marker")
           status
           #("ask huw to weight the sheet")
           status
           #("watch for inez with ruth"
             "greet inez at the edge"
             "weigh the choices with inez"))
      standing-route
        (+ #("choose the standing welcome with inez")
           status
           #("lift the marker from the sheet with huw")
           status
           #("raise the welcome on the stand with ruth")
           status
           #("return the marker from the standing welcome with huw")
           status
           #("finish the standing welcome with inez"))
      folded-route
        (+ #("choose the folded welcome with inez")
           status
           #("free the sheet for folding with huw")
           status
           #("fold the welcome for inez with ruth")
           status
           #("return the marker after folding with huw")
           status
           #("finish the folded welcome with inez"))
      optional
        #("ask ruth what went wrong"
          "ask huw about the plain wood"
          "where is test strip"
          "fold the test strip with ruth"
          "where is test strip"
          "ask inez about arriving")
      walkthroughs
        {"standing-end" (+ common standing-route)
         "folded-end" (+ common folded-route)}
      optional-walkthroughs
        {"standing-end" (+ common optional standing-route)
         "folded-end" (+ common optional folded-route)})
