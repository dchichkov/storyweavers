"A present view changes during a check, and the group chooses how much to record."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) window (v.fact "pond-watch-hut-watch-window") hut (v.one window.id "building") road (v.one hut.id "street") bell (v.fact "pond-watch-hut-watch-window-desk-bell") june (v.one hut.id "stewards") lew (v.fact "lew-cope") selma (v.fact "selma-kaur") view "window-moving-view" left "window-moving-left" right "window-moving-right" stick "window-moving-stick" marker "window-moving-fixed-post" table "window-moving-board" first-card "window-moving-first-card" last-card "window-moving-last-card" first-note "window-moving-first-note" last-note "window-moving-last-note" single-note "window-moving-single-note" pair-note "window-moving-pair-note" earlier "window-moving-earlier" later "window-moving-later")
(assert (= "public" (get window.fields "access")))
(assert (= "public" (get hut.fields "access")))
(assert (hut.allowed? "manage" june.id))
(assert (= hut.id (bell.one "owner")))
(assert (= window.id (bell.one "kept-at")))
(assert (bell.allowed? "shift" june.id))
(assert (not (bell.allowed? "take" lew.id)))
(assert (in lew.id (june.targets "child")))
(assert (in selma.id (june.targets "neighbor")))
(defn view-answer [w] (cond (= (.get w.positions stick) right) "The same small stick is now visible to the right of the fixed post through the window." (= (.get w.positions stick) left) "The small stick is visible to the left of the fixed post through the window." True "The group has not yet looked through the Watch Window."))
(defn observations [w] (cond (in "check-again" w.story) "At the first check the stick was left of the post; at the later check the same stick was right of it. The checks do not establish its exact path between those moments." (in "check-first" w.story) "At the first check the stick was left of the post. The later check has not yet been made." True "The group has not yet made a recorded window check."))
(defn record-answer [w] (cond (in "finish-current" w.story) "Lew posted a single card describing the later right-of-post view, explicitly marked as that later check. The earlier check remains on its separate work note." (in "finish-pair" w.story) "Lew posted two separate cards in order: left at the first check and right at the later check." (in "make-pair" w.story) "Both checked view cards have been written, but they have not yet been posted in order." (in "make-current" w.story) "The later-view card has been written, but it has not yet been posted." (in "choose-current" w.story) "Lew chose a single later-view card; it has not yet been written." (in "choose-pair" w.story) "Lew chose to show both checks in order; the cards have not yet been written." True "The group has not yet chosen what to leave for another reader."))
(setv story-type (connected-story "The Stick at the Window" road.id
 "At the public Pond Watch Hut, Lew looks through the Watch Window with June and Selma. A small floating stick is to one side of a fixed post at the first check and the other side at the later check. The group can leave a single card about the later view or post both checks in order. They do not claim to have watched every point of the path of the stick."
 "Check the present view twice, then leave either the later view or both observations in order."
 {"finish-current" #("finish-current" "A single card describes the later view.") "finish-pair" #("finish-pair" "Two separate cards record the checks in order.")}
 #(
 (Beat "ask-june" "ask-june" june.id
 "June manages the public Pond Watch Hut on Bell Green. Her child Lew is at the Watch Window with June's neighbor Selma, who asks what can be seen from there today. ‘Let us choose a fixed point and say when we look,’ June suggests. They can leave a small note for the next visitor, but should not treat a later view as proof of every movement between two looks."
 "June suggests checking a present view against a fixed point." :pattern "ask ?thing about the window view")
 (Beat "ask-lew" "ask-lew" lew.id
 "Lew says he noticed a small stick floating near a post visible through the window. He wants to tell another visitor where it is, but thinks it may move while they prepare a note. ‘If it changes, do I change what I saw first?’ he asks. June says a later observation can be recorded separately without changing an earlier one. They agree to look together."
 "Lew wants to record a present view without losing an earlier observation." :after #("ask-june") :pattern "ask ?thing about the stick")
 (Beat "ask-selma" "ask-selma" selma.id
 "Selma says the post is a useful fixed point in the window view. She asks that the group name left and right from the same window position each time, rather than changing places and confusing the comparison. She offers to read whichever record Lew makes. The window and hut are public; the visitor does not need to touch the water or disturb the stick."
 "Selma asks for a comparison from the same window position." :after #("ask-lew") :pattern "ask ?thing about the fixed point")
 (Beat "visit" "visit" june.id
 "June brings Lew and Selma into the public Watch Window. The window desk bell belongs to the hut and is kept here; June may shift or lend it, while Lew may not take it. The bell stays at its own place, and nobody needs to ring it for this quiet look. June sets a separate note board and two blank cards at the window. A fixed post and a small stick are visible in the pond view."
 "The group is at the public window with a separate note board." :after #("ask-selma") :pattern "visit the watch window with ?thing" :reveal #(#(june.id window.id) #(lew.id window.id) #(selma.id window.id) #(view window.id) #(left view) #(right view) #(marker view) #(stick left) #(table window.id)))
 (Beat "check-point" "check-point" selma.id
 "Selma points out the fixed post from the same window position Lew will use. The small stick is visible on the left side of that post. She asks Lew to name the position rather than a distance he has not measured. Lew says ‘left of the post.’ June agrees that the post is their reference and remains in place for both checks."
 "The fixed post is visible; the stick is now to its left." :after #("visit") :pattern "check the fixed post with ?thing")
 (Beat "check-first" "check-first" lew.id
 "Lew looks through the window and says the small stick is left of the fixed post. Selma sees the same view from beside him. June makes a separate first-check note: STICK LEFT OF POST. They leave the note on the board and the actual stick visible in its current place. Nobody has yet made the later check or claimed what happens next."
 "The first check found the stick left of the post." :after #("check-point") :pattern "make the first window check with ?thing" :reveal #(#(first-note table)))
 (Beat "watch-change" "watch-change" selma.id
 "While June turns to the blank cards, Selma watches the pond view. The same small stick drifts across the visible water and is now on the right of the fixed post. June has not yet made the group's second check. Selma says she saw a change in the present view, but will not guess why the stick moved or promise that it will stay there."
 "The actual stick has moved to the right of the fixed post." :after #("check-first") :pattern "watch the view change with ?thing" :reveal #(#(stick right)))
 (Beat "check-again" "check-again" lew.id
 "Lew looks again from the same window position. The same stick is now right of the fixed post. June adds a separate later-check note: STICK RIGHT OF POST. Selma says she watched it drift while June prepared the cards, but the two written checks alone show two positions, not a measured path. Lew keeps the first note rather than replacing it."
 "The later check found the same stick right of the post." :after #("watch-change") :pattern "make the later window check with ?thing" :reveal #(#(last-note table)))
 (Beat "compare" "compare" june.id
 "June sets the two actual check notes side by side. The first says left; the later says right. Lew points through the window to the actual stick, which is still right of the post during this look. Selma reads the first note as a record of an earlier moment, not a claim about where the stick is now. The group has not yet chosen a public record."
 "The two check notes describe different moments at different times." :after #("check-again") :pattern "compare the two checks with ?thing")
 (Beat "discuss" "discuss" lew.id
 "Lew compares two possible records with June and Selma. He can write one card describing the later check and mark it as a moment, which gives the next reader a short current-view note but leaves out the earlier left position. Or he can write two separate cards and post first and later in order, showing the change without drawing an invented path. Both options remain honest about what was checked."
 "Lew can leave the later view alone or both checks in order." :after #("compare") :pattern "discuss the window record with ?thing")
 (Beat "choose-current" "choose-current" lew.id
 "Lew chooses the single later-view card. He says the next reader may want the latest checked position first, as long as the card does not promise the stick is still there. June agrees. The blank card is not yet written or posted, and the first-check note remains on the board for the group."
 "Lew chose the later-view card, which is not yet written." :after #("discuss") :group "choice" :pattern "choose the later view with ?thing")
 (Beat "make-current" "make-current" lew.id
 "Lew writes LATER CHECK: STICK RIGHT OF POST on a separate card. Selma reads it and points out that the words do not claim a future position. He places the written card on the board for inspection, but has not yet posted it in the reader place. The two original check notes remain separate."
 "The later-view card is written but not yet posted." :after #("choose-current") :pattern "write the later card with ?thing" :reveal #(#(last-card table)))
 (Beat "finish-current" "finish-current" lew.id
 "Lew places the later-view card in the reader place at the window. Selma reads LATER CHECK: STICK RIGHT OF POST. She says she knows what the group saw at that check, not that the stick must still be there when she next looks. The first-check note remains on the work board but is not in the public reader place. The actual stick is still right of the post during this visit."
 "The reader place holds the single later-view card." :after #("make-current") :group "ending" :pattern "post the later card with ?thing" :reveal #(#(later window.id) #(last-card later) #(single-note table)))
 (Beat "choose-pair" "choose-pair" lew.id
 "Lew chooses to show both checks in order. He wants another reader to see that the group observed two different positions rather than a single fixed position. Selma agrees to read the cards after they are posted. The cards have not yet been written, and no line showing the unseen path of the stick will be added."
 "Lew chose two ordered cards, which are not yet written." :after #("discuss") :group "choice" :pattern "choose both checks with ?thing")
 (Beat "make-pair" "make-pair" lew.id
 "Lew writes FIRST CHECK: STICK LEFT OF POST on one card and LATER CHECK: STICK RIGHT OF POST on another. He checks each against the matching original note. The two written cards remain on the board for inspection; their order for the reader has not yet been set. June reminds him that two positions do not give a measured route."
 "Both checked view cards are written but not yet posted in order." :after #("choose-pair") :pattern "write both check cards with ?thing" :reveal #(#(first-card table) #(last-card table)))
 (Beat "finish-pair" "finish-pair" lew.id
 "Lew sets the FIRST card in the left reader place and the LATER card in the right reader place. Selma reads them in that order and says the second is a later observation, not a correction of the first. June leaves both original notes on the work board. The actual stick remains to the right of the fixed post during this visit, and no path has been drawn between the two checks."
 "The reader places hold the two check cards in order." :after #("make-pair") :group "ending" :pattern "post both check cards with ?thing" :reveal #(#(earlier window.id) #(later window.id) #(first-card earlier) #(last-card later) #(pair-note table)))
 (Beat "ask-bell" "ask-bell" lew.id
 "Lew identifies the window desk bell as belonging to the hut and kept at the public Watch Window. June may shift or lend it, but Lew may not take it. The group has not rung it during this quiet view check. Their blank cards and separate note board are not the bell."
 "The hut's window bell stays at its own place." :after #("visit") :pattern "ask ?thing about the window bell")
 (Beat "ask-first" "ask-first" june.id
 "June recalls the first check: Lew and Selma saw the stick left of the fixed post. The first note still says so even if the stick moves later. An earlier check and a later view can differ while both accounts remain true."
 "The first note preserves the earlier left-of-post check." :after #("check-first") :pattern "ask ?thing about the first check")
 (Beat "ask-path" "ask-path" selma.id
 "Selma says she watched the stick drift across the visible view while June turned to the cards. The two written notes record its positions at two checks. They do not measure every point, speed, cause or future movement. A reader can compare the notes without treating a line between them as a complete path."
 "The two position checks do not measure the full path." :after #("check-again") :pattern "ask ?thing about the path")
 ) :rooms [road.id hut.id window.id] :cast {june.id road.id lew.id road.id selma.id road.id} :props {bell.id window.id view None left None right None stick None marker None table None first-card None last-card None first-note None last-note None single-note None pair-note None earlier None later None}
 :local {view (Entity "feature" "pond window view" #("window view") "The present view of the pond through the public window.") left (Entity "feature" "left of the fixed post" #("left place") "The visible water to the left of the fixed post.") right (Entity "feature" "right of the fixed post" #("right place") "The visible water to the right of the fixed post.") stick (Entity "item" "small floating stick" #("floating stick" "stick") "The same small stick visible in the present pond view.") marker (Entity "feature" "fixed pond post" #("fixed post" "post") "The fixed point used for both checks from the window.") table (Entity "feature" "window note board" #("note board" "board") "A separate board holding the check notes and work cards.") first-card (Entity "item" "first check card" #("first card") "FIRST CHECK: STICK LEFT OF POST.") last-card (Entity "item" "later check card" #("later card") "LATER CHECK: STICK RIGHT OF POST.") first-note (Entity "item" "first window check note" #("first note") "STICK LEFT OF POST at the first check.") last-note (Entity "item" "later window check note" #("later note") "STICK RIGHT OF POST at the later check.") single-note (Entity "item" "single card result note" #("single note") "The reader place holds the later check alone.") pair-note (Entity "item" "two card result note" #("pair note") "The reader places show first and later in order.") earlier (Entity "feature" "first reader place" #("first reader place") "The left place for the first checked view.") later (Entity "feature" "later reader place" #("later reader place" "reader place") "The place for the later checked view.")}
 :fixtures [bell.id view left right stick marker table first-card last-card first-note last-note single-note pair-note earlier later] :open-holders {view "on" left "on" right "on" table "on" earlier "on" later "on"} :aliases {june.id #("june") lew.id #("lew") selma.id #("selma") bell.id #("window bell")} :answers {"view" view-answer "observations" observations "record" record-answer "where is the stick" (fn [w] (at-item w stick))} :village v))
(setv entry-room road.id anchor-facts #("pond-watch-hut-watch-window" "pond-watch-hut-watch-window-desk-bell" "pond-watch-hut" "bell-green" "june-cope" "lew-cope" "selma-kaur"))
(setv common #("ask june about the window view" "ask lew about the stick" "ask selma about the fixed point" "visit the watch window with june" "go to pond watch hut" "go to watch window" "check the fixed post with selma" "make the first window check with lew" "watch the view change with selma" "make the later window check with lew" "compare the two checks with june" "discuss the window record with lew"))
(setv walkthroughs {"finish-current" (+ common #("choose the later view with lew" "write the later card with lew" "post the later card with lew")) "finish-pair" (+ common #("choose both checks with lew" "write both check cards with lew" "post both check cards with lew"))})
(setv optional-walkthroughs {"finish-current" (+ common #("ask lew about the window bell" "ask june about the first check" "ask selma about the path" "choose the later view with lew" "write the later card with lew" "post the later card with lew"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
