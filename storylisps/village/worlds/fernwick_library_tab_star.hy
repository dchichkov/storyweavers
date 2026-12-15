"A reader's tall picture covers the library tab, and its owner refuses a fold."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) drawer (v.fact "cress-steps-library-label-drawer") library (v.one drawer.id "building") road (v.one library.id "street") tab (v.fact "cress-steps-library-label-drawer-index-tab") sam (v.one library.id "stewards") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") table "library-star-table" front "library-star-drawer-front" rest "library-star-ivy-rest" display "library-star-display" card "library-star-ivy-card" star "library-star-original-star" slip "library-star-short-slip" copy "library-star-copy" pen "library-star-pencil" note-a "library-star-copy-note" note-b "library-star-display-note")
(assert (= "public" (get library.fields "access")))
(assert (= "public" (get drawer.fields "access")))
(assert (library.allowed? "manage" sam.id))
(assert (in hal.id (library.targets "workers")))
(assert (in hal.id (ivy.targets "parent")))
(assert (= library.id (tab.one "owner")))
(assert (= drawer.id (tab.one "kept-at")))
(assert (= #(drawer.id "shelf") (v.initial-placement tab.id)))
(assert (tab.allowed? "shift" sam.id))
(assert (tab.allowed? "lend" sam.id))
(assert (not (tab.allowed? "take" ivy.id)))
(defn tab-answer [w]
 (cond (= (.get w.positions card) front) "The library tab stays at the drawer, but Ivy's tall card covers it from this view." (= (.get w.positions tab.id) drawer.id) "The library tab is visible at its Label Drawer." True "The tab is not in the expected drawer position."))
(defn card-answer [w]
 (cond (= (.get w.positions card) front) "Ivy's tall picture card is upright in front of the tab; it remains unfolded." (= (.get w.positions card) rest) "Ivy's unfolded picture card is at her separate rest place." (= (.get w.positions card) display) "Ivy's unfolded picture card is on the flat display for this visit." True "Ivy has not yet set her picture card out for the check."))
(defn permission-answer [w]
 (cond (in "choose-copy" w.story) "Ivy said no to folding her card and allowed Hal to copy only its star onto a separate short slip." (in "choose-display" w.story) "Ivy said no to folding or copying her card and offered the unfolded original for a display during this visit." (in "refuse-fold" w.story) "Ivy said no to folding her card; neither copying nor a display has yet been agreed." True "Ivy has not yet decided whether her picture can be copied or displayed."))
(defn plan-answer [w]
 (cond (in "finish-copy" w.story) "Ivy's original stays unfolded at her rest place; the short slip carries the copied star at the drawer and the library tab is visible." (in "finish-display" w.story) "Ivy's original stays unfolded on the flat display for this visit; the short slip remains blank and the library tab is visible." (in "place-copy" w.story) "The short slip with the copied star is at the drawer and the tab is visible; the final note remains." (in "copy-star" w.story) "Hal copied only the star onto the short slip; the slip has not yet been placed at the drawer." (in "set-display" w.story) "Ivy's original is unfolded on the flat display and the tab is visible; the final note remains." (in "remove-for-copy" w.story) "Ivy removed her original to her rest place; Hal has not yet copied the star." (in "choose-copy" w.story) "Ivy allowed a star copy; the original remains in front of the tab until she moves it." (in "choose-display" w.story) "Ivy offered her original for this visit; it remains in front of the tab until she moves it." True "Ivy has not yet chosen how to share the picture."))
(setv base (connected-story "Ivy Says No to the Fold" road.id
 "At Cress Steps Library, Ivy wants to show her own tall picture card. The card can cover the library's small index tab when placed at the Label Drawer. Ivy decides whether anyone may fold, copy or display her picture, and Sam keeps the original tab at its public drawer."
 "Check what the tall card covers, hear Ivy's answer to a proposed fold, and carry out a different plan with her permission."
 {"finish-copy" #("finish-copy" "A short slip carries the star Ivy allowed while her original stays with her.") "finish-display" #("finish-display" "Ivy lends her unfolded original for a flat display during this visit.")}
 #(
 (Beat "ask-sam" "ask-sam" sam.id
 "Sam manages the public Cress Steps Library on Cress Lane. ‘The Label Drawer has a small cream index tab that helps people find the labels,’ they say. ‘It belongs to the library and stays at the drawer.’ Hal works here, and his child Ivy has brought a picture card she would like to show. Sam asks to see how it sits before anyone changes either item."
 "Sam shows the library tab and Ivy's separate picture card." :pattern "ask ?thing about the drawer")
 (Beat "ask-ivy" "ask-ivy" ivy.id
 "Ivy shows the outside of her tall picture card. She made a star near the top and wants other people to see it. ‘It's mine,’ she says. ‘Please ask before folding it or making another picture from it.’ Hal agrees that making the card available to look at is not the same as giving permission to change or copy it. Ivy keeps the card for now."
 "Ivy owns the tall picture and asks before folding or copying." :after #("ask-sam") :pattern "ask ?thing about the picture")
 (Beat "ask-hal" "ask-hal" hal.id
 "Hal says he can help Ivy set the card down and look at the drawer with Sam. He does not want a visitor to lose the library's own index tab behind a tall card. ‘Let's try the actual card without changing it,’ he suggests. Ivy agrees to a brief placement for the check, and can take her card back."
 "Ivy agrees to an unfolded placement for one check." :after #("ask-ivy") :pattern "ask ?thing about the check")
 (Beat "visit" "visit" sam.id
 "Sam brings Hal and Ivy through the public library to the public Label Drawer. The actual cream index tab remains at its drawer place. Ivy sets her tall card at a separate personal rest beside the work table. A flat display and a blank short slip are also available. Nobody has copied the star or placed the tall card in front of the tab yet."
 "The library tab, Ivy's card and separate work materials are at the drawer." :after #("ask-hal") :pattern "visit the label drawer with ?thing" :reveal #(#(sam.id drawer.id) #(hal.id drawer.id) #(ivy.id drawer.id) #(table drawer.id) #(front drawer.id) #(rest drawer.id) #(display drawer.id) #(tab.id drawer.id) #(card rest) #(star card) #(slip table) #(pen table)))
 (Beat "inspect-tab" "inspect-tab" sam.id
 "Sam points to the actual cream library tab at the Label Drawer. It is a plain card, not a copy of Ivy's drawing. Sam may shift or lend the library tab, but Ivy and the visitor may not take it. ‘We'll leave it here,’ Sam says. Hal confirms that the blank short slip is a separate piece and has no star on it yet."
 "The original tab is at its drawer and the separate short slip is blank." :after #("visit") :pattern "inspect the library tab with ?thing")
 (Beat "inspect-picture" "inspect-picture" ivy.id
 "Ivy points to the star near the top of her tall card. The star is part of her picture, and the card is flat and unfolded. She lets Hal look from beside the table. Sam says the top portion may cover the smaller tab if the tall card stands in front of it. That is a question for the actual placement, not a result yet."
 "The star is near the top of Ivy's unfolded tall card." :after #("inspect-tab") :pattern "inspect the picture card with ?thing")
 (Beat "place-tall" "place-tall" ivy.id
 "Ivy agrees to the check and places her own tall card upright at the drawer front without folding it. The top of her card now covers the cream index tab from the group's view. Sam leaves the actual tab at its drawer place; the tab has not been taken or moved. Ivy leaves her card in position so the group can inspect the covered view."
 "The tall card covers the tab while remaining unfolded." :after #("inspect-picture") :pattern "place the tall card with ?thing" :reveal #(#(card front)))
 (Beat "check-covered" "check-covered" hal.id
 "Hal looks toward the drawer from beside Ivy. ‘I can see your picture, but not the cream tab behind it,’ he says. Sam checks from the same view and agrees the tab is covered, not missing. Ivy sees that the card blocks the tab and says she wants both the library and her picture to be easy to understand. Nobody has folded or copied her card."
 "Hal and Sam observed the covered tab without moving it." :after #("place-tall") :pattern "check the covered tab with ?thing")
 (Beat "propose-fold" "propose-fold" sam.id
 "Sam points to the upper part of the tall card and asks whether Ivy would allow it to be folded down. ‘That might show the tab,’ they say, ‘but the star is close to the fold.’ Ivy asks them to wait while she looks. The card remains upright and unfolded; Sam does not press a crease into it while she decides."
 "Sam asks before any fold and leaves the actual card unchanged." :after #("check-covered") :pattern "ask ?thing about folding")
 (Beat "refuse-fold" "refuse-fold" ivy.id
 "Ivy looks at the star near the proposed fold and says, ‘No, please don't fold my picture.’ Hal stops with his hands away from the card. Sam accepts her answer: the tall card stays upright and unfolded, and the index tab is still covered for now. A shorter shape would help the view, but nobody has permission to change Ivy's original."
 "Ivy said no to the fold and the card remains unfolded." :after #("propose-fold") :pattern "try the fold with ?thing")
 (Beat "ask-alternatives" "ask-alternatives" hal.id
 "Hal offers a blank short slip and points to the separate flat display. If Ivy wants, he could copy just the star onto the short slip while she keeps her original. Or she could lend her unfolded original for a display during this visit, with no copy. Ivy says she wants to decide between those different choices about permission. The covered tab and tall card remain in place for now."
 "Hal offers a limited star copy or a temporary flat display." :after #("refuse-fold") :pattern "ask ?thing about the other plans")
 (Beat "inspect-short" "inspect-short" sam.id
 "Ivy lifts her own tall card from the drawer front and keeps it unfolded at her rest place. Sam puts the separate blank short slip at the drawer while Ivy watches. The cream tab is visible again; nothing has been drawn on the slip. They leave the actual card and slip in their positions for the group to inspect."
 "Ivy removed her card and Sam placed the blank short slip for a check." :after #("ask-alternatives") :pattern "set the short slip for a check with ?thing" :reveal #(#(card rest) #(slip drawer.id)))
 (Beat "check-short" "check-short" ivy.id
 "Ivy looks at the actual short slip at the drawer. The cream library tab remains visible above it. ‘That gives me a smaller place for the star,’ she says, ‘but I haven't agreed to a copy yet.’ Sam agrees that the height of the blank slip has been checked, not that any drawing has been made."
 "The actual short slip leaves the tab visible; it is still blank." :after #("inspect-short") :pattern "check the short slip with ?thing")
 (Beat "restore-covered" "restore-covered" ivy.id
 "Sam returns the blank slip to the table. Ivy chooses to set her unfolded tall card upright at the drawer front again while she thinks about the two plans. The card covers the cream tab once more; neither item is changed. Ivy can lift her own card when she chooses a plan."
 "The blank slip is back on the table and Ivy's tall card covers the tab again." :after #("check-short") :pattern "restore the tall card with ?thing" :reveal #(#(slip table) #(card front)))
 (Beat "discuss" "discuss" ivy.id
 "Ivy looks again at the unfolded star card. ‘I could let Hal copy the star only, and keep my full picture with me,’ she says. ‘Or I could lend the original to the flat display while we are here, without a copy.’ Sam says either choice can leave the library tab visible, but the two choices about permission are different. Ivy asks everyone to wait for her answer."
 "Ivy will choose between copying only the star and a temporary original display." :after #("restore-covered") :pattern "discuss the picture choice with ?thing")
 (Beat "choose-copy" "choose-copy" ivy.id
 "Ivy chooses the short slip. ‘Hal may copy this star onto that slip for the drawer, but please don't copy the rest of my card,’ she says. Hal repeats the limit and agrees. Ivy has not yet moved her original, and Hal has not drawn the star. The tall card still covers the library tab at this moment."
 "Ivy allowed only a star copy; the original has not yet moved." :after #("discuss") :group "choice" :pattern "allow the star copy with ?thing")
 (Beat "remove-for-copy" "remove-for-copy" ivy.id
 "Ivy lifts her own tall card from the drawer front and puts it unfolded at her personal rest place. The cream library tab is now visible again at its unchanged drawer place. Hal keeps the short slip blank until he is ready to draw. Sam asks Ivy to point to the star once more so Hal copies only what she allowed."
 "Ivy removed the original and the unchanged library tab is visible." :after #("choose-copy") :pattern "move the picture to your rest with ?thing" :reveal #(#(card rest)))
 (Beat "copy-star" "copy-star" hal.id
 "Ivy points to the star. Hal draws a separate star on the short slip using the pencil; he does not copy any other part of her picture. Ivy checks the new mark and says that is the small copy she allowed. Her original stays unfolded at her rest, and the library tab remains visible. The short slip stays on the table for inspection before placement."
 "Hal made the allowed star copy on the separate short slip." :after #("remove-for-copy") :pattern "copy only the star with ?thing" :reveal #(#(copy slip)))
 (Beat "place-copy" "place-copy" sam.id
 "Sam sets the short slip with Hal's star at the Label Drawer. The slip is low enough that the library's cream index tab remains visible. Ivy keeps her tall original unfolded at her separate rest place. Hal asks whether the copy should stand for the whole picture; Ivy says no, it is only the star she allowed him to copy."
 "The short star slip is at the drawer and the library tab remains visible." :after #("copy-star") :pattern "place the star slip with ?thing" :reveal #(#(slip drawer.id)))
 (Beat "finish-copy" "finish-copy" hal.id
 "Hal writes STAR ONLY; ORIGINAL STAYS WITH IVY on a note at the work table. Ivy reads it and says the words describe her permission. The separate short slip and its star remain at the drawer with the original library tab visible; Ivy's tall picture stays unfolded at her rest. Nothing else from her picture has been copied."
 "The allowed star copy and Ivy's original remain separate." :after #("place-copy") :pattern "finish the star copy with ?thing" :reveal #(#(note-a table)))
 (Beat "choose-display" "choose-display" ivy.id
 "Ivy chooses to lend her unfolded original for the flat display during this visit. ‘Please show the whole card, but don't make a copy,’ she says. Sam accepts that limit and says Ivy can take her card back when she wants. The tall original remains in front of the tab until Ivy moves it herself; the short slip is still blank."
 "Ivy allowed a temporary original display and no copy." :after #("discuss") :group "choice" :pattern "offer the original display with ?thing")
 (Beat "set-display" "set-display" ivy.id
 "Ivy lifts her own card from the drawer front and lays it unfolded on the separate flat display. The cream library tab is visible again at its unchanged drawer place. The full card and its star remain together on the display for this visit. Hal leaves the short slip blank and puts no copy on it. Ivy can take her original back whenever she chooses."
 "Ivy placed the unchanged original on the flat display." :after #("choose-display") :pattern "place the original display with ?thing" :reveal #(#(card display)))
 (Beat "finish-display" "finish-display" sam.id
 "Sam writes ORIGINAL ON DISPLAY FOR THIS VISIT; NO COPY on a note beside Ivy's card. Ivy reads it and agrees. Her original stays unfolded on the flat display under the agreed loan, the short slip remains blank on the table, and the actual cream index tab is visible at the Label Drawer."
 "Ivy's original is displayed temporarily and no copy is made." :after #("set-display") :pattern "finish the original display with ?thing" :reveal #(#(note-b display)))
 (Beat "ask-refusal-late" "ask-refusal-late" ivy.id
 "Ivy recalls saying no when Sam suggested folding the tall card. The star was near the proposed fold, and Hal stopped without making a crease. ‘I wanted you to ask rather than do it,’ she says. Her refusal was about changing her original card, not an instruction about the library's own tab."
 "Ivy recalls refusing the fold of her own card." :after #("refuse-fold") :pattern "ask ?thing about saying no to the fold")
 (Beat "ask-tab-late" "ask-tab-late" sam.id
 "Sam says the cream index tab belongs to the library and is kept at the public Label Drawer. Sam may shift or lend it, but has not offered it to Ivy or the visitor. The tall picture and the short practice slip are separate from the library tab. Sam chose to keep the original tab at the drawer."
 "Sam describes the library tab ownership and their choice to keep it at the drawer." :after #("discuss") :pattern "ask ?thing about tab ownership")
 (Beat "ask-first-late" "ask-first-late" hal.id
 "Hal recalls seeing Ivy's tall card cover the tab at the drawer front. Ivy then moved the card herself so the group could check a separate short slip; the tab was visible above that blank slip. ‘The check did not make a copy,’ he says. The group still needed Ivy's answer before drawing or showing her picture."
 "Hal recalls the covered tab and the later blank-slip check." :after #("discuss") :pattern "ask ?thing about the first check")
 ) :rooms [road.id library.id drawer.id] :cast {sam.id road.id hal.id road.id ivy.id road.id}
 :props {tab.id drawer.id table None front None rest None display None card None star None slip None copy None pen None note-a None note-b None}
 :local {table (Entity "feature" "drawer work table" #("work table" "table") "A table beside the public Label Drawer.") front (Entity "feature" "drawer front place" #("front place") "The place where the tall card can cover the library tab.") rest (Entity "feature" "Ivy's picture rest" #("picture rest" "rest place") "A separate place where Ivy keeps her own tall card.") display (Entity "feature" "flat picture display" #("flat display" "display") "A flat display for Ivy's original only if she agrees.") card (Entity "feature" "Ivy's tall picture card" #("picture card" "tall card") "Ivy's own tall card remains unfolded.") star (Entity "item" "star on Ivy's picture" #("original star" "star") "The star Ivy drew near the top of her picture.") slip (Entity "feature" "short library slip" #("short slip" "slip") "A separate short slip supplied by the library.") copy (Entity "item" "star on the short slip" #("star copy" "copied star") "Hal's separate copy of the one star Ivy allowed.") pen (Entity "item" "drawing pencil" #("pencil") "The pencil Hal can use if Ivy permits a star copy.") note-a (Entity "item" "star copy note" #("copy note") "STAR ONLY; ORIGINAL STAYS WITH IVY.") note-b (Entity "item" "original display note" #("display note") "ORIGINAL ON DISPLAY FOR THIS VISIT; NO COPY.")}
 :fixtures [tab.id table front rest display card star slip copy pen note-a note-b] :open-holders {table "on" front "on" rest "on" display "on" card "on" slip "on"} :aliases {sam.id #("sam") hal.id #("hal") ivy.id #("ivy") tab.id #("tab" "index tab")} :answers {"tab" tab-answer "card" card-answer "permission" permission-answer "plan" plan-answer "where is the tab" (fn [w] (at-item w tab.id))} :village v))
(defclass LibraryStar [base]
 (defn here? [self id]
  (if (and (= id tab.id) (= (.get self.positions card) front)) False (.here? (super) id))))
(setv story-type LibraryStar entry-room road.id anchor-facts #("cress-steps-library-label-drawer-index-tab" "cress-steps-library-label-drawer" "cress-steps-library" "cress-lane" "sam-flint" "hal-amin" "ivy-amin"))
(setv common #("ask sam about the drawer" "ask ivy about the picture" "ask hal about the check" "visit the label drawer with sam" "go to cress steps library" "go to label drawer" "inspect the library tab with sam" "inspect the picture card with ivy" "place the tall card with ivy" "check the covered tab with hal" "ask sam about folding" "try the fold with ivy" "ask hal about the other plans" "set the short slip for a check with sam" "check the short slip with ivy" "restore the tall card with ivy" "discuss the picture choice with ivy"))
(setv walkthroughs {"finish-copy" (+ common #("allow the star copy with ivy" "move the picture to your rest with ivy" "copy only the star with hal" "place the star slip with sam" "finish the star copy with hal")) "finish-display" (+ common #("offer the original display with ivy" "place the original display with ivy" "finish the original display with sam"))})
(setv optional-walkthroughs {"finish-copy" (+ common #("ask ivy about saying no to the fold" "ask sam about tab ownership" "ask hal about the first check" "allow the star copy with ivy" "move the picture to your rest with ivy" "copy only the star with hal" "place the star slip with sam" "finish the star copy with hal"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
