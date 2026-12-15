"A borrowed marker and a piece of wood on Red Sill."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "acorn-woodshop-sanding-stool-location-marker")
      shop (v.fact "acorn-woodshop")
      stool (v.fact "acorn-woodshop-sanding-stool")
      road (v.fact "red-sill")
      mina (v.fact "mina-soto")
      lise (v.fact "lise-clay")
      tray "stool-loan-tray"
      patch "stool-loan-patch"
      board "stool-loan-board"
      shelf "stool-loan-shelf"
      paper "stool-loan-paper"
      note "stool-loan-note"
      reminder "stool-loan-reminder"
      strip "stool-loan-strip"
      offcut "stool-loan-offcut"
      sandpaper "stool-loan-sandpaper")

(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") stool.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "form") "tag")
             (= (marker.attribute "mark") "none")))
(assert (and (marker.allowed? "lend" mina.id)
             (marker.allowed? "shift" mina.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get stool.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get lise.fields "pronouns") "she")
             (in lise.id (shop.targets "workers"))
             (= (shop.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("acorn-woodshop-sanding-stool-location-marker"
                     "acorn-woodshop" "acorn-woodshop-sanding-stool"
                     "red-sill" "mina-soto" "lise-clay"))

(defn marker-place [w] (at-item w marker.id))
(defn paper-place [w] (at-item w paper))
(defn strip-place [w] (at-item w strip))
(defn offcut-place [w] (at-item w offcut))
(defn loan-state [w]
  (cond
    (in "return-marker" w.story)
      "Mina has returned the marker to the shelf at the Sanding Stool."
    (in "shift-marker" w.story)
      "Mina agreed to a longer loan. Lise moved the marker to the drying board beside the strip."
    (in "choose-extension" w.story)
      "Mina agreed to a longer loan. The marker has not yet been moved from the tray."
    (in "choose-return" w.story)
      "Mina will take the marker back. She has not moved it yet."
    (in "discover-date" w.story)
      "Mina has found her mistake and is willing to let Lise keep the marker a little longer."
    True
      "Mina lent the marker to Lise and expects it back now."))

(defn work-state [w]
  (cond
    (in "return-rub" w.story)
      "Lise has tried another rub. The offcut marks the strip on the tray; the work is not finished."
    (in "extension-rub" w.story)
      "Lise has tried another rub. The marker is beside the strip on the drying board; the work is not finished."
    (in "place-offcut" w.story)
      "The offcut is beside the strip on the tray. Lise has not tried the next rub yet."
    (in "shift-marker" w.story)
      "The marker and strip are on the drying board. Lise has not tried the next rub yet."
    True
      "Lise's strip is on the tray. She still has sanding to do."))

(defn date-state [w]
  (if (in "discover-date" w.story)
    "Mina read her note again: her appointment is tomorrow, not today. That is why she can wait."
    "Mina thinks she has an appointment today and wants to return the marker before she goes."))

(defn paper-state [w]
  (if (in "scatter" w.story)
    "Lise tried to weight the paper with the marker. The paper slipped away onto the clear patch."
    "Lise has put the paper over the marker on the tray."))

(setv story-type
 (connected-story
  "Mina's Marker and the Moving Paper" road.id
  "A sheet lifts at one corner on Red Sill. Lise has tucked it under the woodshop's small location marker, but the wind is getting underneath. Her sanding is not finished. Mina, who lent her the marker, holds out a hand: she thought it was due back now. Lise looks from the rising paper to Mina. ‘Oh. I didn't think it would move.’"
  "Help Mina and Lise settle the loan, then give Lise a way to find her work."
  {"return-end" #("marker-returned" "The marker is back at the Sanding Stool. Lise has a different way to find her strip.")
   "extension-end" #("loan-extended" "The marker remains outside by Lise's work for the agreed extra time.")}
  #(
    (Beat "scatter" "steady-paper" lise.id
     "You reach for the rising corner, but Lise gets there first and presses the middle. That lifts the other end. The sheet slips from under the oval marker and skates onto a clear patch by your boots. ‘I weighted the wrong part,’ she says. The marker stays on the tray, and the strip of wood beside it doesn't move. Mina catches the paper's last flutter with her foot."
     "Lise's attempt sent the sheet onto the patch."
     :reveal #(#(paper patch)) :pattern "steady the paper with ?thing")

    (Beat "read-paper" "read-paper" paper
     "You lift the edge enough to read the sheet without moving it from the patch. A few pencil lines show a long strip, with a circle beside one end. Lise leans over. ‘That's the end I still need to sand. The marker was beside it so I could find it again when I put the paper down.’ Mina looks at the plain oval tag on the tray."
     "The paper shows which end of Lise's strip needs work."
     :after #("scatter") :pattern "read the lines on ?thing")

    (Beat "test-paper" "test-paper" lise.id
     "You ask Lise to try the paper as a marker from where it lies. She points at the circle, then looks back at the tray. From here the pencil lines are clear, but the sheet is not beside the strip, and another puff lifts its edge. ‘I could fetch it each time,’ she says, ‘but it won't stay where I need it.’ She lets the edge settle again."
     "The loose paper does not stay beside the work."
     :after #("read-paper") :pattern "test the paper with ?thing")

    (Beat "mina-due" "hear-due" mina.id
     "Mina speaks quietly, but she keeps her hand out. ‘I did lend it to you, Lise. I said I'd put it back before I went to my appointment, and I think that's today.’ She wants the woodshop's marker on its high shelf at the Sanding Stool before she goes. Lise nods, although her fingers remain on the rough end of the strip."
     "Mina expects to return the marker before her appointment."
     :after #("test-paper") :pattern "hear the time from ?thing")

    (Beat "lise-work" "hear-work" lise.id
     "Lise turns the strip just enough to show you a pale rough edge. ‘I haven't finished here. I brought two bits out together, and they look much alike once I set them down.’ She points to the short offcut on the patch. The plain marker tells her which piece is the work. ‘I don't need to write on it. I only need it beside the right one.’"
     "Lise needs to distinguish her unfinished strip from the offcut."
     :after #("mina-due") :pattern "hear the work from ?thing")

    (Beat "discover-date" "check-date" mina.id
     "You ask Mina to check the appointment before she leaves. She takes a folded note from her pocket, opens it on the tray and reads it twice. ‘Tomorrow,’ she says. ‘I saw the day and thought it was this one.’ Her hand drops; then she gives Lise a quick smile. ‘I can wait until you've had another turn at the sanding, if we agree when it comes back.’"
     "Mina found that her appointment is tomorrow and offered more time."
     :after #("lise-work") :reveal #(#(note tray))
     :pattern "check the date with ?thing")

    (Beat "choose-return" "choose-return" mina.id
     "You suggest returning the marker now and finding another way to mark the strip. Mina looks at Lise rather than picking up the tag. Lise runs a finger along the short offcut. ‘That could do. It's a different shape from the long strip, and it's heavy enough to stay here.’ Mina agrees to take the marker in. For the moment, everything stays where it is."
     "Mina and Lise chose to return the marker and use the offcut."
     :after #("discover-date") :group "loan-choice"
     :pattern "offer the return to ?thing")

    (Beat "return-marker" "return-marker" mina.id
     "Mina lifts the marker from the tray. Its cream face is plain, and the rounded wooden edge catches the soft light. She takes it into the woodshop, returns it to the high shelf at the Sanding Stool, and comes back outside. Lise waits by the tray. ‘It looks bare without that little oval,’ she says, eyeing the strip and the offcut."
     "Mina returned the marker to its shelf."
     :after #("choose-return") :reveal #(#(marker.id shelf))
     :pattern "return the marker with ?thing")

    (Beat "place-offcut" "place-offcut" offcut
     "You pick up the short offcut from the patch and set it beside the unfinished strip on the tray. Lise checks the pencil circle on the sheet, then points to the matching end of the strip. ‘There. The short one points to the end I want.’ The offcut rests flat; even when the paper lifts again, the wood stays where you placed it."
     "The offcut now marks the unfinished strip on the tray."
     :after #("return-marker") :reveal #(#(offcut tray))
     :pattern "set the short end beside ?thing")

    (Beat "return-rub" "rub-with-offcut" lise.id
     "Lise folds the sandpaper and gives the rough end a few short rubs. A dry sound comes from the edge, and a little pale dust gathers on the tray. She stops, sets her hand beside the offcut and finds the same end again. ‘That works for this turn,’ she says. She still wants to smooth the edge more, but she needn't borrow the marker to find it."
     "Lise tested the offcut arrangement with a few rubs."
     :after #("place-offcut") :pattern "try the short marker with ?thing")

    (Beat "return-end" "finish-return" lise.id
     "Lise turns the sandpaper over and smiles at the short offcut. ‘I nearly sent that one back inside with the scraps. Good thing it stayed.’ Mina brushes a little dust from her sleeve. The offcut remains beside the long strip, and Lise bends to her work again. She has more sanding to do, but the little oval is already back on its shelf."
     "Lise continues with the offcut beside her strip."
     :after #("return-rub") :pattern "leave the offcut with ?thing")

    (Beat "choose-extension" "choose-extension" mina.id
     "You ask Mina whether Lise can keep the marker through another turn at the sanding. ‘Yes,’ Mina says, ‘now that I know I don't have to go today. Bring it back to the shelf when you're done out here.’ Lise agrees, and asks to move the work to the drying board. Neither woman moves the marker yet; Mina waits for Lise to make room."
     "Mina agreed to extend the loan until the outside work is done."
     :after #("discover-date") :group "loan-choice"
     :pattern "request more time from ?thing")

    (Beat "shift-marker" "shift-marker" lise.id
     "Lise clears a space on the drying board. With Mina's agreement, she moves the long strip from the tray to the board, then sets the actual oval marker beside its rough end. She leaves the short offcut on the patch. ‘Now the bit I'm working on has its own place,’ she says. You can see the plain tag and the strip together."
     "Lise moved the strip and borrowed marker to the drying board."
     :after #("choose-extension")
     :reveal #(#(strip board) #(marker.id board))
     :pattern "move the work with ?thing")

    (Beat "write-reminder" "write-reminder" mina.id
     "You ask Mina to make the return time easy to remember. She writes a short reminder on a fresh piece of paper and leaves it on the tray: the marker goes back after Lise finishes outside. ‘Not tomorrow's appointment, then,’ she says, tapping the words. Lise laughs. The reminder stays on the tray rather than covering the marker on the drying board."
     "Mina left a reminder of the agreed return on the tray."
     :after #("shift-marker") :reveal #(#(reminder tray))
     :pattern "write the return time with ?thing")

    (Beat "extension-rub" "rub-with-marker" lise.id
     "Lise folds the sandpaper around the rough edge and tries a few short strokes. The board gives a low scrape beneath the strip. She stops and checks the oval beside it. ‘Still the right end,’ she says. She wants another turn before the edge is smooth, so the marker stays where it is. Mina reads the reminder once more and nods."
     "Lise tested the marked arrangement; her sanding is not finished."
     :after #("write-reminder") :pattern "try the oval marker with ?thing")

    (Beat "extension-end" "finish-extension" lise.id
     "Lise brushes the pale dust away from the edge with her sleeve. ‘I'll finish this bit, then take the marker in,’ she says. Mina has time to wait and lets her get on with it. The long strip and the cream oval remain together on the drying board; the short offcut is still on the patch. Lise begins to fold the sandpaper for another pass."
     "Lise keeps the marker beside her unfinished work for the agreed time."
     :after #("extension-rub") :pattern "leave the borrowed marker with ?thing")

    (Beat "paper-memory" "recall-paper" lise.id
     "Lise points toward the patch and grins at the memory of the sheet taking off. ‘I thought the marker would hold the whole thing. I didn't notice how much paper was sticking out.’ She presses her hands flat in the air to show you what she tried. ‘Then I pushed the middle, and the far end went up. That was a fine piece of work.’"
     "Lise described the mistake that let the paper slip."
     :after #("scatter") :pattern "recall the flying sheet with ?thing")

    (Beat "shelf-detail" "hear-shelf" mina.id
     "Mina holds a hand above her head. ‘The Sanding Stool's shelf is high. That's where the marker is kept, rather than out here with the sanding.’ She makes an oval with her fingers. ‘The tag is small, plain and easy to hold. I lent it to Lise because she asked; it belongs to the woodshop, not to me.’"
     "Mina described the marker and its usual shelf."
     :after #("mina-due") :pattern "hear about the shelf from ?thing")

    (Beat "wood-detail" "hear-wood" lise.id
     "Lise shows you with her hands how the long strip and short offcut came outside together. ‘I was looking at the ends, not the lengths,’ she says. ‘When I set them down I wanted something beside the one that still felt rough.’ She rubs a thumb against a fingertip. ‘A few strokes can change the feel, so I don't want to guess which end I was doing.’"
     "Lise explained why she wanted a visible guide."
     :after #("lise-work") :pattern "hear about the wood from ?thing")

    (Beat "date-memory" "recall-date" mina.id
     "Mina smiles at her own mistake. ‘I was so sure of that appointment that I held out my hand before I checked the note.’ She folds her fingers over her palm. ‘When you asked me to read it, there was tomorrow, as plain as could be. That gave us time to talk about the loan instead of rushing off with the tag.’"
     "Mina recalled why she changed her mind about the time."
     :after #("discover-date") :pattern "recall the date with ?thing")

    (Beat "edge-detail" "hear-edge" lise.id
     "Lise holds her thumb and finger a little way apart. ‘It's the edge that bothers me. The flat face already feels smooth, but this end catches when I run a finger along it.’ She makes a short sanding motion. ‘I want to stop and feel it between turns, not rub away without looking. That's why I need to find the same end again.’"
     "Lise described the rough edge she is working on."
     :after #("lise-work") :pattern "hear about the edge from ?thing")
   )
  :rooms [road.id shop.id stool.id]
  :closed [shop.id stool.id]
  :cast {mina.id road.id lise.id road.id}
  :props {marker.id tray
          tray road.id patch road.id board road.id shelf stool.id
          paper tray note mina.id reminder None
          strip tray offcut patch sandpaper road.id}
  :local {
    tray (Entity "feature" "the work tray" #("tray")
           "A low tray outside the woodshop, with room for small pieces of wood.")
    patch (Entity "feature" "the clear patch" #("patch")
            "A clear patch beside the paved way.")
    board (Entity "feature" "the drying board" #("board")
            "A flat board outside, with room for a strip and a small tag.")
    shelf (Entity "feature" "the high shelf" #("shelf")
            "The high shelf at the Sanding Stool.")
    paper (Entity "feature" "the drawing sheet" #("sheet" "paper")
            "Pencil lines show a long strip, with a circle beside one end.")
    note (Entity "feature" "Mina's appointment note" #("appointment note" "date note")
           "A folded note with the day of Mina's appointment written on it.")
    reminder (Entity "feature" "the return reminder" #("reminder")
               "A short reminder to return the marker after the outside work.")
    strip (Entity "feature" "the long strip" #("strip")
            "A long piece of wood with an edge Lise wants to smooth.")
    offcut (Entity "feature" "the short offcut" #("offcut")
             "A short piece of wood, easy to tell from the long strip by its shape.")
    sandpaper (Entity "feature" "the sandpaper" #("sandpaper")
                "A small sheet of sandpaper for Lise's work.")}
  :fixtures [marker.id tray patch board shelf paper note reminder strip offcut sandpaper]
  :open-holders {tray "on" patch "on" board "on" shelf "on"}
  :holder-covers {tray paper}
  :aliases {mina.id #("mina") lise.id #("lise") marker.id #("marker" "oval marker")}
  :answers {"where is the marker" marker-place
            "where is the paper" paper-place
            "where is the strip" strip-place
            "where is the offcut" offcut-place
            "what is the loan" loan-state
            "what is lise doing" work-state
            "when is minas appointment" date-state
            "what happened to the paper" paper-state}
  :village v))

(setv common
 #("steady the paper with lise"
   "read the lines on sheet"
   "test the paper with lise"
   "hear the time from mina"
   "hear the work from lise"
   "check the date with mina"))

(setv walkthroughs
 {"return-end"
  (+ common #("offer the return to mina"
              "return the marker with mina"
              "set the short end beside offcut"
              "try the short marker with lise"
              "leave the offcut with lise"))
  "extension-end"
  (+ common #("request more time from mina"
              "move the work with lise"
              "write the return time with mina"
              "try the oval marker with lise"
              "leave the borrowed marker with lise"))})

(setv optional-walkthroughs
 {"return-end"
  (+ common #("recall the flying sheet with lise"
              "hear about the shelf from mina"
              "hear about the wood from lise"
              "recall the date with mina"
              "hear about the edge from lise"
              "offer the return to mina"
              "return the marker with mina"
              "set the short end beside offcut"
              "try the short marker with lise"
              "leave the offcut with lise"))})
