"Rain at the Low Eaves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      office (v.fact "market-box-office")
      walk (v.fact "market-walk")
      avenue (v.fact "east-avenue")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray"))

(assert (= (get office.fields "access") "staff"))
(assert (and (= (office.attribute "eaves") "low")
             (= (walk.attribute "access") "open")))
(assert (office.allowed? "manage" jem.id))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")))
(assert (in avenue.id (walk.targets "joins")))

(setv entry-room walk.id
      anchor-facts #("market-box-office" "market-walk" "east-avenue" "jem-nash" "bina-gray")
      patch "eaves-rain-sheltered-patch"
      verge "eaves-rain-verge"
      curb "eaves-rain-curb"
      board "eaves-rain-board"
      tray "eaves-rain-tray"
      frame "eaves-rain-frame"
      crate "eaves-rain-crate"
      picture "eaves-rain-picture"
      cloth "eaves-rain-cloth"
      stand "eaves-rain-stand")

(defn crate-place [w] (at-item w crate))
(defn picture-place [w] (at-item w picture))
(defn cloth-place [w] (at-item w cloth))

(defn people-place [w]
  (if (and (= (.get w.positions jem.id) patch)
           (= (.get w.positions bina.id) patch))
    "Jem and Bina are together on the sheltered patch."
    "Jem and Bina have not yet stepped together onto the sheltered patch."))

(defn choice-state [w]
  (cond
    (in "choose-cover" w.story) "Bina chose to leave the picture on its board and use the cloth above it."
    (in "choose-tray" w.story) "Bina chose to move the picture onto the tray."
    True "Bina hasn't chosen between the tray and the cloth."))

(defn mistake-state [w]
  (cond
    (in "curb-crate" w.story) "Jem slid the crate under the eaves and saw that it blocked the way; they later moved it to the curb."
    (in "avenue-crate" w.story) "Jem slid the crate under the eaves and saw that it blocked the way; they later took it to East Avenue."
    (in "jem-shifts" w.story) "Jem slid the crate under the eaves, then saw that it blocked the way to the picture."
    True "Jem hasn't moved the crate under the eaves."))

(setv story-type
  (connected-story
    "Rain at the Low Eaves"
    walk.id
    "A drop hits Bina's painted picture. She catches the next one on her sleeve. Under the low eaves of the Market Box Office, a board holds the picture, still wet; beside the wall is a little tray. Jem has a crate nearby. Both of them need a place out of the rain, and neither wants the rain to spoil the picture."
    "Make room for Jem and Bina outside while protecting Bina's wet picture."
    {"tray-end" #("picture-on-tray" "The picture rests on the tray, and Jem and Bina share the sheltered patch.")
     "cover-end" #("picture-under-cloth" "The picture remains on its board under a cloth, and Jem and Bina share the sheltered patch.")}
    #(
      (Beat "bina-rain" "hear-rain" bina.id
        "Bina holds her sleeve over the edge of the picture. ‘The blue is still wet,’ she says quietly. ‘I set it on that board to dry, and now look at the sky.’ A drop taps the paving. She wants the picture out of the rain, but she wants room for Jem beside her, too."
        "Bina wants to protect her wet picture and share shelter."
        :pattern "ask ?thing about the rain")
      (Beat "jem-shifts" "shift-too-soon" jem.id
        "‘I can make room,’ Jem says. They slide their crate from the verge into the sheltered patch. Its wooden edge scrapes the paving. Then Jem stops. The crate stands across the narrow way to Bina's board, and there isn't room for both people beside it. ‘Oh. I made that worse,’ they say."
        "Jem's first move blocked the way to the board."
        :after #("bina-rain")
        :reveal #(#(crate patch))
        :pattern "ask ?thing to make space")
      (Beat "bina-sees" "notice-edge" bina.id
        "Bina leans to one side. ‘I thought I could reach it. I can see the blue edge, but I can't get to the board without going past the crate.’ Another drop darkens the paving. She doesn't lift the picture across the wooden corner. ‘The paint will mark anything it touches. Let's move the crate first.’"
        "Bina tested the approach and found it blocked."
        :after #("bina-rain" "jem-shifts")
        :pattern "ask ?thing what she can see")
      (Beat "compare" "weigh-plans" jem.id
        "Jem points to the curb. ‘The crate could stay there while Bina moves her picture onto the tray.’ Bina points the other way. ‘Or Jem could take it as far as East Avenue. My dry cloth is on a stand there. We could hang it over the frame and leave the picture on its board.’"
        "Jem and Bina offered two ways to make room."
        :after #("bina-rain" "jem-shifts" "bina-sees")
        :pattern "discuss the two plans with ?thing")

      (Beat "choose-tray" "choose-tray" bina.id
        "Bina looks at the tray and nods. ‘I'd rather move the picture once and see it while it dries.’ She asks Jem to leave the crate by the curb. Jem puts a hand on its edge, ready to shift it, but waits for you to help them find a clear way around it."
        "Bina chose the tray; the crate and picture have not moved."
        :after #("compare") :group "shelter-choice"
        :pattern "choose the tray with ?thing")
      (Beat "curb-crate" "clear-to-curb" jem.id
        "You point out the clear side of the crate. Jem turns it, then slides it onto the curb, away from the little board. It lands with a low wooden knock. The way under the eaves is open again. Bina can approach the picture without reaching over the crate or brushing its painted edge."
        "Jem moved the crate to the curb."
        :after #("compare" "choose-tray")
        :reveal #(#(crate curb))
        :pattern "guide ?thing toward the curb")
      (Beat "tray-picture" "settle-on-tray" bina.id
        "Bina lifts the picture by its dry corners and lays it on the tray. The wet blue faces up, clear of the wood. Jem steps onto the sheltered patch beside her, and Bina joins them. Rain ticks against the paving just beyond their shoes. ‘That's better,’ she says. ‘I can still see it.’"
        "Bina moved the picture to the tray; both people found shelter."
        :after #("choose-tray" "curb-crate")
        :reveal #(#(picture tray) #(bina.id patch) #(jem.id patch))
        :pattern "help ?thing settle the picture")
      (Beat "tray-end" "finish-tray" jem.id
        "Jem looks from the tray to the crate at the curb. ‘I was so busy finding a dry place for the box that I blocked yours,’ they say. Bina smiles. ‘Now I can watch the blue dry, and you can stay here with me.’ The rain makes a soft sound along the edge of the roof."
        "The picture is on the tray while both people shelter."
        :after #("choose-tray" "curb-crate" "tray-picture")
        :pattern "finish the tray plan with ?thing")

      (Beat "choose-cover" "choose-cover" bina.id
        "Bina studies the board. ‘I'd like to leave the picture where it is. The corners are dry, but I don't want to lift it again if I don't have to.’ She asks Jem to take the crate to East Avenue and asks you to bring her folded cloth from the stand there. Nothing has moved yet."
        "Bina chose the cloth; the crate and picture have not moved."
        :after #("compare") :group "shelter-choice"
        :pattern "choose the cloth with ?thing")
      (Beat "avenue-crate" "carry-crate-away" jem.id
        "You show Jem the way around the board. They lift the crate, carry it to East Avenue and set it beside Bina's stand, then come back. The sheltered patch is clear. ‘The cloth is still folded on the stand,’ Jem says. ‘I left it there for you. Bina wants it above the paint, not on it.’"
        "Jem moved the crate to East Avenue and returned."
        :after #("compare" "choose-cover")
        :reveal #(#(crate avenue.id))
        :pattern "guide ?thing to carry the crate")
      (Beat "fetch-cloth" "fetch-cover" cloth
        "At the stand on East Avenue, you lift Bina's folded cloth. Its inside is dry. Jem's crate stands nearby, away from the box office and the narrow approach to the board. The rain sounds louder on the paving here. You hold the cloth by its folded edge as you turn back toward Market Walk."
        "The visitor picked up Bina's cloth on East Avenue."
        :after #("choose-cover" "avenue-crate")
        :reveal #(#(cloth "pack"))
        :pattern "gather ?thing for the picture")
      (Beat "hang-cloth" "hang-cover" bina.id
        "You bring Bina the cloth. She helps you spread it across the frame above the board, leaving air between the cloth and the wet picture. Jem steps onto the sheltered patch, and Bina joins them. The picture stays where it was; the cloth catches the drops above it. Bina bends to see the blue edge."
        "The cloth is on the frame; the picture remains on its board."
        :after #("choose-cover" "avenue-crate" "fetch-cloth")
        :carry #(cloth)
        :reveal #(#(cloth frame) #(bina.id patch) #(jem.id patch))
        :pattern "help ?thing hang the cloth")
      (Beat "cover-end" "finish-cover" bina.id
        "Bina peers under the cloth without touching the paint. ‘There it is. I can leave it flat a little longer.’ Jem listens to the rain on the cloth and smiles. ‘And my crate has gone for a walk.’ They stand together under the low eaves, with the board in front of them."
        "The picture stays on its board beneath the cloth."
        :after #("choose-cover" "avenue-crate" "fetch-cloth" "hang-cloth")
        :pattern "finish the cloth plan with ?thing")

      (Beat "paint-story" "hear-paint-story" bina.id
        "‘I was trying to make the blue lighter at the edge,’ Bina says. ‘I added water and it ran farther than I meant it to.’ She laughs softly. ‘I liked the line it made, so I left it alone.’ She remembers setting the picture flat rather than holding it by the wet edge."
        "Bina explained how the blue line came into view."
        :after #("compare")
        :pattern "ask ?thing about the blue")
      (Beat "crate-story" "hear-crate-story" jem.id
        "Jem runs a hand along their sleeve. ‘I thought the crate would fit under the eaves without taking much room. I didn't look at the way to the board first.’ Their voice is low, but they smile at their own mistake. ‘A box can be small and still be in the wrong place.’"
        "Jem recalled why they put the crate under the eaves."
        :after #("compare")
        :pattern "ask ?thing about the crate")
      (Beat "tray-story" "hear-tray-story" bina.id
        "Bina describes the tray with a small turn of her hand. ‘It's wide enough for the picture to lie flat, with its corners clear. I brought it out with the board because I wasn't sure which one I'd need.’ She likes being able to see the paint as it dries, though moving it takes care."
        "Bina explained why she brought the tray."
        :after #("compare")
        :pattern "ask ?thing about the tray")
      (Beat "cloth-story" "hear-cloth-story" jem.id
        "Jem remembers Bina leaving the folded cloth on the stand at East Avenue. ‘She showed me the dry inside,’ they say. ‘The frame is high enough to hold it above the picture.’ They make a little roof with their hands. ‘She didn't want the cloth laid straight onto that lovely wet blue.’"
        "Jem recalled the cloth and the space above the paint."
        :after #("compare")
        :pattern "ask ?thing about the cloth")
      (Beat "frame-story" "hear-frame-story" bina.id
        "Bina points to the light frame. ‘I brought that for a cover, but I left the cloth at the stand when I came to show Jem the blue.’ She holds her hands apart to show the space beneath it. ‘A roof can keep the rain off without touching what's underneath. That's what I had in mind.’"
        "Bina explained her idea for the frame."
        :after #("compare")
        :pattern "ask ?thing about the frame")
      )
    :rooms [walk.id avenue.id office.id]
    :closed [office.id]
    :cast {jem.id walk.id bina.id walk.id}
    :props {patch walk.id verge walk.id curb walk.id board patch tray patch frame patch
            crate verge picture board cloth stand stand avenue.id}
    :local {
      patch (Entity "feature" "the sheltered patch" #("sheltered patch" "patch")
                    "A small patch beneath the low eaves, with room for two when the way is clear.")
      verge (Entity "feature" "the verge" #("verge")
                    "The edge of the walk, a little way from the eaves.")
      curb (Entity "feature" "the curb" #("curb")
                   "A clear place at the edge of Market Walk.")
      board (Entity "feature" "the board" #("board")
                    "Bina's flat board rests under the eaves.")
      tray (Entity "feature" "the small tray" #("tray")
                   "A small tray wide enough for Bina's picture.")
      frame (Entity "feature" "the light frame" #("frame")
                    "A light frame stands above the board, with space beneath it.")
      crate (Entity "feature" "the wooden crate" #("crate")
                    "Jem's wooden crate has a broad edge and a flat bottom.")
      picture (Entity "feature" "the painted picture" #("picture")
                      "Bina's picture has a blue edge that is still wet.")
      cloth (Entity "item" "the folded cloth" #("cloth" "cover")
                    "Bina's cloth has a dry inside.")
      stand (Entity "feature" "the little stand" #("stand")
                    "A little stand on East Avenue, a short walk from the box office.")}
    :fixtures [patch verge curb board tray frame crate picture cloth stand]
    :open-holders {patch "on" verge "on" curb "on" board "on" tray "on" frame "on" stand "on"}
    :aliases {jem.id #("jem") bina.id #("bina")}
    :answers {"what is the position of the crate" crate-place
              "what is the position of the picture" picture-place
              "what is the position of the cloth" cloth-place
              "where are jem and bina" people-place
              "what did bina choose" choice-state
              "what did jem try" mistake-state}
    :village v))

(setv q-crate "what is the position of the crate"
      q-picture "what is the position of the picture"
      q-cloth "what is the position of the cloth"
      q-people "where are jem and bina"
      q-choice "what did bina choose"
      q-mistake "what did jem try"
      common #("ask bina about the rain"
               q-crate q-mistake
               "ask jem to make space"
               q-crate q-mistake
               "ask bina what she can see"
               "discuss the two plans with jem"
               q-choice)
      tray-route #(q-crate q-picture q-people
                   "choose the tray with bina"
                   q-choice q-crate q-picture
                   "guide jem toward the curb"
                   q-crate q-picture q-people
                   "help bina settle the picture"
                   q-picture q-people
                   "finish the tray plan with jem")
      cover-route #(q-crate q-picture q-people
                    "choose the cloth with bina"
                    q-choice q-crate q-picture
                    "guide jem to carry the crate"
                    q-crate
                    "go to east avenue"
                    q-cloth
                    "gather cloth for the picture"
                    q-cloth
                    "go to market walk"
                    q-picture q-people q-cloth
                    "help bina hang the cloth"
                    q-cloth q-picture q-people
                    "finish the cloth plan with bina")
      extra #("ask bina about the blue"
              "ask jem about the crate"
              "ask bina about the tray"
              "ask jem about the cloth"
              "ask bina about the frame")
      walkthroughs {"tray-end" (+ common tray-route)
                    "cover-end" (+ common cover-route)}
      optional-walkthroughs {"tray-end" (+ common extra tray-route)
                             "cover-end" (+ common extra cover-route)})
