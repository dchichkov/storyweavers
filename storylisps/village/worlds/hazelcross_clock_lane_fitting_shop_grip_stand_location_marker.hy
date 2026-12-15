"Rimmer's choice changes a practice waiting place on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "clock-lane-fitting-shop-grip-stand-location-marker")
      shop (v.fact "clock-lane-fitting-shop")
      stand (v.fact "clock-lane-fitting-shop-grip-stand")
      lane (v.fact "clock-lane")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega")
      rimmer "hazelcross-rimmer"
      shelf "grip-try-high-shelf"
      sheet "grip-try-paper"
      cloth "grip-try-cloth"
      wedge "grip-try-wedge"
      tray "grip-try-tray"
      board "grip-try-board")

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") stand.id)))
(assert (and (marker.allowed? "shift" rosa.id)
             (marker.allowed? "lend" rosa.id)))
(assert (and (= (get (get stand.slots "shelf") "access") "keeper")
             (= (get (get stand.slots "shelf") "height") "high")
             (= (get shop.fields "access") "public")))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (in rimmer (rosa.targets "pets"))
             (= (shop.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("clock-lane-fitting-shop-grip-stand-location-marker"
                     "clock-lane-fitting-shop"
                     "clock-lane-fitting-shop-grip-stand"
                     "clock-lane"
                     "rosa-dale"
                     "femi-blake"
                     "inez-vega"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) shelf)
    "The Grip Stand location marker is on its high shelf inside the shop. Rosa has not brought it out."
    (at-item w marker.id)))

(defn rimmer-place [w]
  (at-item w rimmer))

(defn paper-state [w]
  (setv occupants
    (cond
      (= (.get w.positions rimmer) sheet) "Rimmer is sitting on the paper."
      (= (.get w.positions marker.id) sheet) "The green marker is on the paper; Rimmer is on the cloth."
      True "Rimmer is no longer on the paper, and the marker is not on it."))
  (+ occupants " "
     (if (= (.get w.positions wedge) sheet)
       "The wooden wedge is on one edge."
       "Femi still has the wooden wedge.")))

(defn next-try [w]
  (cond
    (in "board-sight" w.story)
      "Inez has tried the view of the raised marker. The paper is still under Rimmer."
    (in "raise-marker" w.story)
      "The marker is on the raised board; Inez has not tried that view yet."
    (in "prepare-board" w.story)
      "The raised board is ready, but the marker is still on the tray."
    (in "choose-board" w.story)
      "Inez chose a raised board. Nothing was moved by that choice."
    (in "place-paper" w.story)
      "The marker is on the paper. Rimmer is on the cloth."
    (in "lend-marker" w.story)
      "Rosa lent you the marker. It has not been placed on the paper."
    (in "invite-rimmer" w.story)
      "Rimmer has moved to the cloth. The marker is still on the tray."
    (in "choose-paper" w.story)
      "Inez chose the paper. Rimmer has not moved from it yet."
    (in "compare-places" w.story)
      "Inez can choose the raised board or ask Rosa to invite Rimmer onto the cloth."
    (in "try-view" w.story)
      "The first view did not work. Inez has not chosen a new arrangement."
    True
      "The new waiting place has not yet been tried from the lane."))

(defn first-choice [w]
  (if (in "try-view" w.story)
    "Femi saw Rimmer settle on the paper instead of the cloth. When he tried the view, Rimmer hid the low tray from him."
    "Femi expected Rimmer to settle on the cloth. Instead, Rimmer chose the paper; the view from the lane has not been tried yet."))

(defn wedge-place [w]
  (at-item w wedge))

(setv story-type
  (connected-story
    "Rimmer and the Waiting Place"
    lane.id
    "Rimmer is sitting on a sheet of paper in the middle of Femi's careful arrangement. The cloth he set out for Rosa's pet is empty. A breeze lifts a corner of the paper, and Femi catches it with his boot. Inez wants a waiting place she can see as she comes along Clock Lane. Rosa has an idea using the shop's green marker, but first the paper needs to stay where it is."
    "Help Inez prepare a waiting place she can find, after Rimmer makes an unexpected choice."
    {"board-end" #("raised-marker" "The green marker remains on the raised board; Rimmer remains on the paper.")
     "paper-end" #("paper-marker" "The green marker remains on the paper; Rimmer remains on the cloth.")}
    #(
      (Beat "brace-paper" "brace-paper" femi.id
        "Femi offers you a little wooden wedge. Together you slide it onto the lifted edge of the paper, well away from Rimmer. The paper stops flapping. ‘I thought the cloth would be the comfortable place,’ he says, with a shy smile. Rimmer stays exactly where the paper has settled, and Femi takes his boot away."
        "The wedge holds the paper's edge."
        :reveal #(#(wedge sheet))
        :pattern "brace the paper with ?thing")

      (Beat "approach" "approach" inez.id
        "Inez walks a few paces along the lane, turns and comes back. ‘That paper is pale as the pavement from here,’ she says. ‘I want to know where to wait before I'm right on top of it.’ She points to the low tray beside the cloth. A small bright thing there might help, she thinks, but she wants to try the view rather than guess."
        "Inez wants a waiting place visible from her approach."
        :after #("brace-paper")
        :pattern "try the approach with ?thing")

      (Beat "bring-marker" "bring-marker" rosa.id
        "‘The Grip Stand has a green marker,’ Rosa says. She goes into the fitting shop and brings it down from the high shelf herself. Outside again, she holds the small wooden oval in her palm. Its face is plain and its edge is round. ‘The shop owns it. I can move it for this try, and I'll see to it afterward.’"
        "Rosa brought the shop's marker from its shelf."
        :after #("approach")
        :reveal #(#(marker.id rosa.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "consider-marker" "consider-marker" inez.id
        "Inez studies the green oval in Rosa's hand. ‘I can see that colour against the paper,’ she says. Femi turns the low tray so its broad side faces the lane, without moving it from its place. Rosa likes the tray because it will keep the marker off the pavement. Inez asks for a real view before anyone calls the arrangement ready."
        "Inez wants to test the green marker against the pale paper."
        :after #("bring-marker")
        :pattern "consider the green oval with ?thing")

      (Beat "set-tray" "set-tray" rosa.id
        "Rosa lowers the marker onto the small tray beside the paper. The dull green face catches the soft light without a shine. She leaves it flat, with the plain face upward. ‘There,’ she says. ‘Now we can find out whether the tray is high enough.’ Rimmer stays on the paper, with the wedge holding its lifted edge."
        "Rosa placed the marker on the low tray."
        :after #("consider-marker")
        :reveal #(#(marker.id tray))
        :pattern "set the marker on the tray with ?thing")

      (Beat "try-view" "try-view" femi.id
        "Femi goes a few paces away and looks back. He bends, straightens and looks again. ‘Oh. I can see Rimmer, but I can't see the marker from here.’ He had left the low tray behind the paper, expecting the cloth to be occupied instead. ‘That was my mistake,’ he says. Inez tries his place and finds the same view."
        "Rimmer hides the low marker from the first approach."
        :after #("set-tray")
        :pattern "test the low view with ?thing")

      (Beat "compare-places" "compare-places" inez.id
        "Inez points first to Femi's small board and then to the paper beneath Rimmer. ‘We could raise the marker on the board and leave Rimmer alone,’ she says. ‘Or Rosa could invite Rimmer onto the cloth, and I could try the marker on the paper.’ Femi can prepare the board; Rosa can lend you the marker for the paper. Inez waits for your suggestion."
        "Inez compared a raised marker with a cleared paper."
        :after #("try-view")
        :pattern "compare the places with ?thing")

      (Beat "choose-board" "choose-board" inez.id
        "‘Let's leave Rimmer where Rimmer is,’ you suggest. Inez nods toward Femi's board. She wants to try the higher view without disturbing the paper. Femi checks that he has room to set the board beside the low tray. Rosa keeps her eyes on the marker; it remains flat on the tray while they agree on the plan."
        "Inez chose the raised board."
        :after #("compare-places")
        :group "waiting-place"
        :pattern "choose the raised board with ?thing")

      (Beat "prepare-board" "prepare-board" femi.id
        "Femi brings out his small raised board, and you help him set it beside the low tray. It stands above the paper without leaning over Rimmer. Femi presses one corner; the board stays level on the pavement. ‘I made this for a small thing, not a whole cat,’ he says, then glances at Rimmer. ‘Good thing nobody asked me to guess again.’"
        "Femi and the visitor set the raised board in place."
        :after #("choose-board")
        :reveal #(#(board lane.id))
        :pattern "set up the board with ?thing")

      (Beat "raise-marker" "raise-marker" rosa.id
        "Rosa lifts the green marker from the tray and places it flat on the raised board. The wood makes a small tap. From the lane side its whole green face can now be seen above the paper. Inez has not yet walked back to test the view. Rimmer remains seated, and the wedge remains against the paper's edge."
        "Rosa moved the marker from the tray to the board."
        :after #("prepare-board")
        :reveal #(#(marker.id board))
        :pattern "raise the marker with ?thing")

      (Beat "board-sight" "board-sight" inez.id
        "Inez walks back to the place where she first looked, then approaches at her own pace. ‘Green, above the paper,’ she says before she reaches the board. She stops beside it without having to bend to find it. Femi asks whether the board is in her way. She takes another step past it and says she has plenty of room."
        "Inez found the raised marker on her approach."
        :after #("raise-marker")
        :pattern "sight the raised marker with ?thing")

      (Beat "board-end" "board-end" rosa.id
        "Rosa leaves the marker on the board for Inez's next try and keeps the empty tray beside it. Femi looks from the pale paper to the green oval, pleased with the different heights. Rimmer has not moved. Rosa watches for a moment and says softly, ‘Rimmer has done a lot of sitting for this job.’"
        "The raised marker is ready for another approach."
        :after #("board-sight")
        :pattern "finish the raised try with ?thing")

      (Beat "choose-paper" "choose-paper" inez.id
        "You suggest trying the marker against the paper. ‘That gives me a larger pale place to look for,’ Inez says. Rosa is willing to invite Rimmer onto the cloth; she won't pull the paper away. The marker is still on the low tray, and Rimmer is still on the paper. Everyone waits until Rosa has made the invitation."
        "Inez chose to try the marker on the paper."
        :after #("compare-places")
        :group "waiting-place"
        :pattern "choose the paper with ?thing")

      (Beat "invite-rimmer" "invite-rimmer" rosa.id
        "Rosa crouches beside the cloth and pats it. ‘Come here, Rimmer.’ For a moment nothing happens. Then Rimmer gets up, crosses the little gap and settles on the cloth instead. The paper rises slightly where the weight has left it, but the wedge keeps its edge in place. ‘That's your place, if you want it,’ Rosa says."
        "Rimmer moved from the paper to the cloth."
        :after #("choose-paper")
        :reveal #(#(rimmer cloth))
        :pattern "invite rimmer with ?thing")

      (Beat "lend-marker" "lend-marker" rosa.id
        "Rosa picks up the marker from the tray and offers it to you. ‘I'll lend it to you for this try,’ she says. The small oval fits comfortably in your hand; its wooden edge is smooth and round. Inez points to a clear part of the paper, away from the wedge. The paper is empty of Rimmer, but the marker isn't on it yet."
        "Rosa lent the marker to the visitor."
        :after #("invite-rimmer")
        :reveal #(#(marker.id "pack"))
        :pattern "borrow the marker from ?thing")

      (Beat "place-paper" "place-paper" rosa.id
        "You lower the marker onto the paper where Inez pointed. Its green face stands out against the pale sheet. Rosa watches the wedge and the paper as you let go; neither shifts. Rimmer stays on the cloth, leaving the new place clear. Inez starts to walk back along the lane for another view, with Femi beside her."
        "The visitor placed the lent marker on the paper."
        :after #("lend-marker")
        :carry #(marker.id)
        :reveal #(#(marker.id sheet))
        :pattern "place the marker on paper with ?thing")

      (Beat "paper-end" "paper-end" inez.id
        "Inez approaches along the lane and points to the green oval before she reaches the paper. ‘I can find that,’ she says. She stops beside the sheet, not on it. Femi asks whether the pale edge helps; she says it does. From the cloth comes a small rustle. Rosa smiles. ‘Rimmer has found the other job,’ she says."
        "Inez found the marker on the cleared paper."
        :after #("place-paper")
        :pattern "finish the paper try with ?thing")

      (Beat "ask-prediction" "ask-prediction" femi.id
        "‘I put the cloth out because it looked softer,’ Femi says. ‘I left the paper for Inez to see, and I thought I'd kept the two jobs separate.’ He smiles at the paper. ‘Rimmer had another idea.’ He is careful to say what he expected, not what Rimmer might choose next time. The wedge came from his own small supply."
        "Femi explained his mistaken idea of what to expect."
        :after #("brace-paper")
        :pattern "ask ?thing about his guess")

      (Beat "ask-marker" "ask-marker" rosa.id
        "Rosa describes the marker as a small green wooden oval with two plain faces. It normally belongs at the Grip Stand in the fitting shop. ‘I brought it out for this try,’ she says. ‘I can take it back when we're done.’ She turns her hand to show the size she means, without claiming that the marker is still in it."
        "Rosa described the marker and where it belongs."
        :after #("bring-marker")
        :pattern "ask ?thing about the oval")

      (Beat "ask-eyes" "ask-eyes" inez.id
        "‘I like to see where I'm going before I get there,’ Inez says. She points along her approach, then toward the waiting place. ‘A colour can help, but I don't want to have to search the ground for it.’ She asks you to stand where she started and notice how the paper and pavement look from that distance."
        "Inez explained what she wants from the approach."
        :after #("approach")
        :pattern "ask ?thing about her view")

      (Beat "ask-board" "ask-board" femi.id
        "Femi holds his hands apart to show the board's width. ‘It only needs room for the marker,’ he says. ‘The raised part would give Inez a different view, but it wouldn't make the paper any easier to see.’ He looks toward the cloth as well. ‘There are two ways to change the arrangement. We don't have to make Rimmer choose for us.’"
        "Femi described what the raised board can do."
        :after #("compare-places")
        :pattern "ask ?thing about the board")

      (Beat "ask-rimmer" "ask-rimmer" rosa.id
        "Rosa laughs quietly. ‘I saw Rimmer choose the paper when Femi had put out the cloth. I didn't ask for that.’ She rests a hand on her knee. ‘I can invite Rimmer somewhere else, but I won't say in advance what Rimmer will do.’ She remembers the first choice without pretending it tells her where Rimmer is now."
        "Rosa described the choice she saw."
        :after #("brace-paper")
        :pattern "ask ?thing about rimmers choice")
      )
    :rooms [lane.id shop.id stand.id]
    :cast {rosa.id lane.id femi.id lane.id inez.id lane.id}
    :props {marker.id shelf
            shelf stand.id
            rimmer sheet
            sheet lane.id
            cloth lane.id
            wedge femi.id
            tray lane.id
            board None}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf")
                    "The high shelf at the Grip Stand is for the keeper.")
            rimmer (Entity "feature" "Rimmer" #("rimmer")
                     "Rosa's pet has a way of choosing a place to settle.")
            sheet (Entity "feature" "the paper" #("paper" "sheet")
                    "A pale sheet for the waiting place.")
            cloth (Entity "feature" "the cloth" #("cloth")
                    "A soft cloth set out beside the paper.")
            wedge (Entity "feature" "the wooden wedge" #("wedge")
                    "A small wooden wedge with a flat side.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A small tray near the paper.")
            board (Entity "feature" "the raised board" #("board")
                    "Femi's small raised board has a level top.")}
    :fixtures [marker.id shelf rimmer sheet cloth wedge tray board]
    :open-holders {sheet "on" cloth "on" tray "on" board "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")
              marker.id #("marker" "green marker" "oval")}
    :answers {"where is the marker" marker-place
              "where is rimmer" rimmer-place
              "what is on the paper" paper-state
              "what is the next try" next-try
              "what did femi expect" first-choice
              "where is the wedge" wedge-place}
    :village v))

(setv common
  #("brace the paper with femi"
    "where is the marker"
    "try the approach with inez"
    "ask rosa to bring the marker"
    "where is the marker"
    "consider the green oval with inez"
    "set the marker on the tray with rosa"
    "where is the marker"
    "test the low view with femi"
    "compare the places with inez"))

(setv walkthroughs
  {"board-end"
   (+ common
      #("choose the raised board with inez"
        "set up the board with femi"
        "where is the marker"
        "raise the marker with rosa"
        "where is the marker"
        "sight the raised marker with inez"
        "finish the raised try with rosa"))
   "paper-end"
   (+ common
      #("choose the paper with inez"
        "where is rimmer"
        "invite rimmer with rosa"
        "where is rimmer"
        "where is the marker"
        "borrow the marker from rosa"
        "where is the marker"
        "place the marker on paper with rosa"
        "where is the marker"
        "finish the paper try with inez"))})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask femi about his guess"
        "ask rosa about the oval"
        "ask inez about her view"
        "ask femi about the board"
        "ask rosa about rimmers choice"
        "choose the raised board with inez"
        "set up the board with femi"
        "raise the marker with rosa"
        "sight the raised marker with inez"
        "finish the raised try with rosa"))
   "paper-end"
   (+ common
      #("ask femi about his guess"
        "ask inez about her view"
        "ask femi about the board"
        "choose the paper with inez"
        "invite rimmer with rosa"
        "borrow the marker from rosa"
        "place the marker on paper with rosa"
        "ask rosa about the oval"
        "ask rosa about rimmers choice"
        "what is on the paper"
        "finish the paper try with inez"))})
