"Ciro records an actual change and chooses which face to leave ready."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) book (v.fact "ciro-lane-notebook") ciro (v.one book.id "owner") home (v.one book.id "kept-at") road (v.one home.id "street") avenue (v.fact "east-avenue") enzo (v.fact "enzo-lane") reem (v.fact "reem-moss") table "ciro-flip-table" tray "ciro-flip-tray" cover "ciro-flip-book-cover" page "ciro-flip-notebook-page" first "ciro-flip-first-entry" second "ciro-flip-second-entry" card "ciro-flip-two-sided-card" red "ciro-flip-red-face" blue "ciro-flip-blue-face" display "ciro-flip-display-place" choice-mark "ciro-flip-choice-mark" note "ciro-flip-plan")
(assert (= (get home.fields "access") "family"))
(assert (= (book.one "owner") ciro.id))
(assert (book.allowed? "shift" ciro.id))
(assert (in ciro.id (enzo.targets "child")))
(assert (in reem.id (enzo.targets "neighbor")))
(assert (in avenue.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("ciro-lane-notebook" "ciro-lane" "enzo-lane" "reem-moss" "eastgate-23-market-walk" "market-walk" "east-avenue"))
(defn book-place [w] (at-item w book.id))
(defn current-face [w] (cond (in "restore-red" w.story) "The card shows red now; Ciro turned it back after the two recorded observations." (in "flip-blue" w.story) "The card shows blue now; Ciro turned it over after the first observation." (in "set-card" w.story) "The card shows red now; Ciro has not turned it over yet." True "Ciro has not yet set out the two-sided card."))
(defn entries [w] (cond (in "write-after" w.story) "Ciro recorded red before the turn and blue after it; these are observations in order, not a claim that blue is still showing." (in "write-before" w.story) "Ciro recorded red before turning the card; the after entry has not yet been written." True "Ciro has not yet recorded either observation."))
(defn decision [w] (cond (in "choose-current" w.story) "Ciro chose to leave blue showing for Enzo to see the current face." (in "choose-start" w.story) "Ciro chose to turn the card back to red so Reem can rehearse the starting position." (in "plans" w.story) "Ciro is choosing whether to leave blue showing or turn the card back to red." True "Ciro has not yet chosen which face to leave ready."))
(defn outcome [w] (cond (in "keep-blue" w.story) "Ciro left blue showing beside the after entry; Enzo can see the current face." (in "restore-red" w.story) "Ciro turned the card back to red beside the before entry; Reem can rehearse the start." (in "choose-current" w.story) "Ciro chose to keep blue, but has not yet set the card beside the after entry." (in "choose-start" w.story) "Ciro chose to restore red, but the card still shows blue and has not yet been moved beside the before entry." True "Ciro has not yet made the final setup."))
(setv story-type (connected-story "Ciro's Two Sides" road.id
 "Ciro wants to record what happens when a two-sided card is turned. He writes the first visible face in his notebook, turns the card, and records the second. Enzo wants the current face left ready to see; Reem wants to rehearse the starting face. Ciro chooses which setup to leave, without changing the history in his notebook."
 "Observe and record both faces in order, then make the setup Ciro chooses."
 {"current-end" #("blue-current-ready" "Ciro leaves the current blue face beside the after entry.") "start-end" #("red-start-ready" "Ciro turns back to red beside the before entry.")}
 #((Beat "ask-ciro" "ask-ciro" ciro.id
 "On Market Walk, Ciro holds his own closed notebook and a separate two-sided card. 'I want to remember which face I saw before and after a turn,' he says. 'If I turn it back later, I don't want to change what happened first.' His family home is private and he has not lent the notebook."
 "Ciro wants to record two observations in order." :pattern "ask ?thing about the notebook")
 (Beat "ask-enzo" "ask-enzo" enzo.id
 "Enzo, Ciro's father, says he would like the present face left visible when they finish. 'Then I can see how it is set now,' he says. Ciro agrees that the present face and the earlier record can be different things."
 "Enzo wants the present face easy to see." :after #("ask-ciro") :pattern "ask ?thing about the present face")
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem, Enzo's neighbor, says she would like to practice from the starting face later. 'If it is left as it began, I can try the turn myself,' she says. Ciro says he will decide after the two observations. Reem agrees not to change his card or notebook for him."
 "Reem wants a chance to rehearse the starting face." :after #("ask-enzo") :pattern "ask ?thing about the starting face")
 (Beat "set-out" "set-out" ciro.id
 "Ciro sets a small table on Market Walk, clear of the path. He puts his closed notebook and the separate card on a tray. Its cover is closed and its selected page is not visible. The card lies with no face shown yet; Ciro will set it for the first check."
 "Ciro set out his closed notebook and card." :after #("ask-reem") :reveal #(#(table road.id) #(tray table) #(book.id tray) #(cover book.id) #(page book.id) #(card tray) #(display table)) :pattern "set out the notebook and card with ?thing")
 (Beat "open-book" "open-book" ciro.id
 "Ciro opens his notebook cover onto the tray. He shows one selected page with two blank spaces, one for before and one for after. The other pages remain closed together. Enzo and Reem may see this page, but Ciro has not lent the notebook."
 "Ciro opened a selected page with two blank spaces." :after #("set-out") :reveal #(#(cover tray)) :pattern "open the record page with ?thing")
 (Beat "set-card" "set-card" ciro.id
 "Ciro places the two-sided card on the display place with its red face up. The visible face is red; the opposite face is underneath and not visible. Enzo and Reem watch before Ciro writes. The notebook page still has two blank spaces."
 "Ciro set the card with red visible for the first observation." :after #("open-book") :reveal #(#(card display) #(red card)) :pattern "set the card for the first look with ?thing")
 (Beat "check-before" "check-before" reem.id
 "Reem points to the red face now visible on the card. Enzo says he sees red too. Ciro asks them to remember that this is the face before the turn; neither person claims to see the hidden underside. He has not written the first entry yet."
 "Reem and Enzo checked the visible red face before the turn." :after #("set-card") :pattern "check the first face with ?thing")
 (Beat "write-before" "write-before" ciro.id
 "Ciro writes RED BEFORE in the first space on his selected page. Reem reads the words and agrees they match what was visible before the turn. The second space is still blank, and the card still shows red."
 "Ciro recorded red before the turn." :after #("check-before") :reveal #(#(first page)) :pattern "record the first face with ?thing")
 (Beat "flip-blue" "flip-blue" ciro.id
 "Ciro turns his card over on the same display place. The red face goes underneath and the blue face is now visible. Enzo and Reem can inspect the changed face before Ciro writes the second entry. The first entry remains RED BEFORE."
 "Ciro turned the card so blue is visible." :after #("write-before") :reveal #(#(red None) #(blue card)) :pattern "turn the card over with ?thing")
 (Beat "check-after" "check-after" enzo.id
 "Enzo points to the blue face now showing. Reem agrees she can see blue. Ciro says the earlier red was not lost from the record just because the card turned. The second notebook space is still blank; he has not yet recorded blue."
 "Enzo and Reem checked the visible blue face after the turn." :after #("flip-blue") :pattern "check the second face with ?thing")
 (Beat "write-after" "write-after" ciro.id
 "Ciro writes BLUE AFTER in the second space. He reads both entries in order: red before, blue after. Reem points out that these words describe the two checks, while the card itself tells them which face is showing now. Ciro keeps the notebook open at this page."
 "Ciro recorded blue after the turn." :after #("check-after") :reveal #(#(second page)) :pattern "record the second face with ?thing")
 (Beat "plans" "plans" ciro.id
 "Ciro compares the two requests. He can leave the current blue face up beside the after entry for Enzo. Or he can turn the card back to red beside the before entry so Reem can rehearse the start. Either way the two notebook entries stay as written. Enzo and Reem agree that Ciro should choose."
 "Ciro compared leaving blue with turning back to the red start." :after #("write-after") :pattern "discuss the two plans with ?thing")
 (Beat "choose-current" "choose-current" ciro.id
 "Ciro chooses to leave blue showing for Enzo. Reem agrees she can rehearse the starting face another time. The card is still at its display place and has not yet been set beside the after entry. The two notebook observations remain unchanged."
 "Ciro chose the current blue setup." :after #("plans") :group "choice" :pattern "choose the current blue setup with ?thing")
 (Beat "keep-blue" "keep-blue" ciro.id
 "Ciro places the card, still blue side up, beside the after entry in the notebook. Enzo checks the visible blue face and reads BLUE AFTER. Ciro leaves RED BEFORE in place as a record of the first look; he has not claimed red is showing now."
 "Ciro placed the blue card beside the after entry." :after #("choose-current") :reveal #(#(card second) #(choice-mark second)) :pattern "set the current face beside after with ?thing")
 (Beat "current-end" "current-end" enzo.id
 "Enzo thanks Ciro for leaving the current face easy to see. The card shows blue beside the after entry, and the earlier red entry remains in the open notebook. Reem says she can ask for the starting setup another time. Ciro retains his notebook and card."
 "The current blue face is ready beside the after record." :after #("keep-blue") :reveal #(#(note table)) :pattern "finish with the current face with ?thing")
 (Beat "choose-start" "choose-start" ciro.id
 "Ciro chooses to turn the card back to red for Reem's practice. Enzo agrees that he can check the present face after the change. The card still shows blue and is at its display place; choosing has not turned or moved it yet."
 "Ciro chose to restore the starting red face." :after #("plans") :group "choice" :pattern "choose the starting red setup with ?thing")
 (Beat "restore-red" "restore-red" ciro.id
 "Ciro turns his card back to red and places it beside the before entry in the notebook. Reem checks the red face for her later practice. Ciro keeps BLUE AFTER as a true record of the earlier turn; he does not change it simply because red is showing now."
 "Ciro restored red beside the before entry." :after #("choose-start") :reveal #(#(blue None) #(red card) #(card first) #(choice-mark first)) :pattern "restore the starting face with ?thing")
 (Beat "start-end" "start-end" reem.id
 "Reem thanks Ciro for making the starting face ready. The card shows red beside the before entry, and BLUE AFTER still records what they saw during the earlier check. Enzo agrees that the current face can differ from the recorded after face. Ciro retains his notebook and card."
 "The red starting face is ready beside the before record." :after #("restore-red") :reveal #(#(note table)) :pattern "finish with the starting face with ?thing")
 (Beat "detail-owner" "detail-owner" ciro.id "Ciro says the notebook is his and he has not lent it. He chose one page to show. Enzo and Reem may read that page while he offers it, but the visitor may not take the notebook." "Ciro explained control of his notebook." :after #("open-book") :pattern "ask ?thing who uses the notebook")
 (Beat "detail-before" "detail-before" reem.id "Reem says she saw red before Ciro turned the card. That observation stays true even if the card now shows another face." "Reem recalled the first observation." :after #("write-before") :pattern "ask ?thing about the first look")
 (Beat "detail-after" "detail-after" enzo.id "Enzo says he saw blue after Ciro turned the card. A later turn back would change the current face, not what he saw at that earlier moment." "Enzo recalled the second observation." :after #("write-after") :pattern "ask ?thing about the second look")
 (Beat "detail-face" "detail-face" ciro.id "Ciro says the card can show only the face that is up. The notebook can record what was up at another time; the two are not the same kind of answer." "Ciro explained the current face and record." :after #("write-after") :pattern "ask ?thing about the current face")
 (Beat "detail-choice" "detail-choice" ciro.id "Ciro says leaving blue would serve Enzo's present-face check, while turning back to red would prepare Reem's starting practice. Neither choice changes the two earlier observations." "Ciro compared the plans." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-privacy" "detail-privacy" enzo.id "Enzo says Ciro opened one selected page for the group. That offer does not let anyone take the notebook or read pages Ciro did not offer." "Enzo explained the selected page." :after #("open-book") :pattern "ask ?thing about the selected page")
 ) :rooms [road.id avenue.id home.id] :closed [home.id] :cast {ciro.id road.id enzo.id road.id reem.id road.id} :props {book.id ciro.id table None tray None cover None page None first None second None card None red None blue None display None choice-mark None note None}
 :local {table (Entity "feature" "the outside record table" #("table") "A small table clear of the path.") tray (Entity "feature" "the record tray" #("tray") "A tray for Ciro's notebook and cover.") cover (Entity "feature" "the notebook cover" #("cover") "The cover of Ciro's notebook.") page (Entity "feature" "the selected record page" #("page") "Ciro's selected page for two observations.") first (Entity "feature" "the before entry" #("before entry") "Ciro wrote RED BEFORE for the first visible face.") second (Entity "feature" "the after entry" #("after entry") "Ciro wrote BLUE AFTER for the second visible face.") card (Entity "feature" "the two-sided card" #("two sided card" "card") "Ciro's card with a face on each side.") red (Entity "feature" "the red face" #("red face") "The red face is visible on the card.") blue (Entity "feature" "the blue face" #("blue face") "The blue face is visible on the card.") display (Entity "feature" "the first display place" #("display place") "The place for the initial face checks.") choice-mark (Entity "feature" "the setup mark" #("setup mark") "A mark beside the chosen setup.") note (Entity "feature" "the setup note" #("setup note") "A note of Ciro's chosen setup.")}
 :fixtures [book.id table tray cover page first second card red blue display choice-mark note] :open-holders {table "on" tray "on" book.id "in" page "on" first "on" second "on" card "on" display "on"} :holder-covers {book.id cover} :aliases {ciro.id #("ciro") enzo.id #("enzo") reem.id #("reem") book.id #("notebook" "book")}
 :answers {"where is ciros notebook" book-place "which face is showing" current-face "what did ciro record" entries "what did ciro choose" decision "what is the final setup" outcome "where is the two sided card" (fn [w] (at-item w card))} :village v))
(defclass CiroNotebookFlip [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Ciro says the notebook is his and he has not lent it. " (book-place self))))
   (= beat.id "detail-face") (.play-beat (super) (beat._replace :reply (+ (current-face self) " " (entries self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (outcome self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item book.id) (+ "Ciro's own notebook. " (book-place self) " " (entries self)) (= item card) (+ "Ciro's two-sided card. " (current-face self)) (= item note) (+ (decision self) " " (outcome self)) True (.description (super) item))))
(setv story-type CiroNotebookFlip)
(setv walkthroughs {"current-end" #("ask ciro about the notebook" "ask enzo about the present face" "ask reem about the starting face" "set out the notebook and card with ciro" "open the record page with ciro" "set the card for the first look with ciro" "check the first face with reem" "record the first face with ciro" "turn the card over with ciro" "check the second face with enzo" "record the second face with ciro" "discuss the two plans with ciro" "choose the current blue setup with ciro" "set the current face beside after with ciro" "finish with the current face with enzo") "start-end" #("ask ciro about the notebook" "ask enzo about the present face" "ask reem about the starting face" "set out the notebook and card with ciro" "open the record page with ciro" "set the card for the first look with ciro" "check the first face with reem" "record the first face with ciro" "turn the card over with ciro" "check the second face with enzo" "record the second face with ciro" "discuss the two plans with ciro" "choose the starting red setup with ciro" "restore the starting face with ciro" "finish with the starting face with reem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
