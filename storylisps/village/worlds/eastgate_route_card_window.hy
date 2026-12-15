"A keeper's green card helps two people read a practice route one step at a time."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) card (v.fact "gravel-bus-shelter-route-board-notice-card") board (v.fact "gravel-bus-shelter-route-board") shelter (v.one board.id "building") road (v.one board.id "street") bina (v.fact "bina-gray") reem (v.fact "reem-moss") lia (v.fact "lia-kent") avenue (v.fact "east-avenue"))
(assert (= (card.one "owner") shelter.id))
(assert (= (card.one "kept-at") board.id))
(assert (card.allowed? "shift" bina.id))
(assert (not (card.allowed? "take" reem.id)))
(assert (shelter.allowed? "manage" bina.id))
(assert (= (get shelter.fields "access") "public"))
(assert (= (get board.fields "access") "public"))
(assert (in avenue.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("gravel-bus-shelter-route-board-notice-card" "gravel-bus-shelter-route-board" "gravel-bus-shelter" "gravel-cross" "east-avenue" "bina-gray" "reem-moss" "lia-kent"))
(setv shelf "route-window-keeper-shelf" counter "route-window-counter" sheet "route-window-practice-sheet" cover "route-window-cover" hidden "route-window-hidden-step" first "route-window-first-step" strip "route-window-copy-strip" tray "route-window-copy-tray" spot "route-window-card-spot" marker "route-window-point-marker")
(defn view-answer [w] (cond (in "hear-next" w.story) "Lia named East Avenue after Bina showed the second step." (in "show-next" w.story) "The practice sheet shows Gravel Cross followed by East Avenue; Lia has not yet said the next road." (in "show-first" w.story) "The practice sheet shows Gravel Cross first; the next road is covered." True "Bina has not set up the practice route."))
(defn plan-answer [w] (cond (in "give-copy" w.story) "Reem has the two-road strip, and Bina has returned the notice card to the keeper shelf." (in "set-voice" w.story) "Lia has the pointing marker at the practice sheet; Bina left the notice card at the counter for this practice." (in "write-copy" w.story) "Reem wrote the strip and left it in the copy tray; the notice card is still at the counter." (in "choose-copy" w.story) "Reem chose a written strip; it is still blank, and the notice card is at the counter." (in "choose-speak" w.story) "Reem chose to hear the two roads; the pointing marker has not yet been placed." True "Reem has not yet chosen how to keep the two steps."))
(defn route-answer [w] (cond (in "hear-next" w.story) "Lia named East Avenue after Bina showed it; Reem heard the two practice steps." (in "show-next" w.story) "The second step is visible, but Lia has not named it yet." (in "show-first" w.story) "Lia has seen Gravel Cross first; the second step remains covered." True "The two-step practice has not yet been shown."))
(setv story-type (connected-story "One Road at a Time" road.id
 "At Gravel Bus Shelter, Reem wants to remember a short walking connection without mistaking the Route Board's bus arrows for walking directions. Bina offers a separate practice sheet and the shelter's green notice card to show one step at a time. After Lia has read the second step, Reem can ask for a written strip or a spoken rehearsal."
 "Show the two-step practice route, hear Lia read it, and carry out Reem's choice."
 {"finish-copy" #("route-on-strip" "Reem has the written two-road strip and the notice card is back at its keeper shelf.") "finish-speak" #("route-spoken" "Lia and Reem rehearse the two steps beside the practice sheet.")}
 #((Beat "ask" "ask-route" bina.id
 "On Gravel Cross, Reem asks how to remember the direct walking connection to East Avenue. Lia points toward the public shelter's Route Board. Bina looks after the shelter and says its bus arrows alone do not establish a walking route. ‘These two streets really do join,’ she says, ‘but let's make a separate practice sheet so we do not turn a bus notice into a walking promise.’"
 "Bina offered a separate practice for the actual street connection." :pattern "ask ?thing about the walking connection")
 (Beat "visit" "visit-board" bina.id
 "Bina brings Reem and Lia into the public shelter and over to its public Route Board. The board has a high keeper shelf and a public counter. The shelter's small green notice card belongs on the board; Bina may shift it, but neither Reem nor a visitor may take it. Bina sets a separate practice sheet, blank strip and small pointing marker at the public counter."
 "The group reached the public board and its separate practice materials." :after #("ask") :pattern "visit the route board with ?thing" :reveal #(#(bina.id board.id) #(reem.id board.id) #(lia.id board.id) #(shelf board.id) #(card.id shelf) #(counter board.id) #(sheet counter) #(strip counter) #(tray counter) #(spot sheet) #(marker counter)))
 (Beat "show-first" "show-first" bina.id
 "Bina moves the actual green notice card from the keeper shelf to the public counter. She lays it over the second part of the separate practice sheet, leaving GRAVEL CROSS visible first. The notice card is being used as a movable cover, not as a new bus notice. Reem asks Lia to read what is visible before anyone shows her the next road."
 "The first practice step is visible and the next remains covered." :after #("visit") :pattern "show the first road with ?thing" :reveal #(#(card.id spot) #(hidden card.id) #(first sheet)))
 (Beat "hear-first" "hear-first" lia.id
 "Lia reads ‘Gravel Cross’ from the visible first part of the practice sheet. She says she does not yet know the next road from this covered sheet. Reem agrees not to ask her to guess. Bina points out that the sheet is a practice for a checked street join, not a current bus timetable."
 "Lia read the first step without guessing the hidden second step." :after #("show-first") :pattern "read the first road with ?thing")
 (Beat "show-next" "show-next" bina.id
 "Bina slides the green notice card to the clear place on the counter and uncovers the second part of the same practice sheet. EAST AVENUE is now visible after GRAVEL CROSS. Lia has not named the second road yet. Bina leaves the sheet and the actual card in place so Reem can check what changed before Lia reads."
 "The second practice step is visible, ready for Lia to read." :after #("hear-first") :pattern "show the next road with ?thing" :reveal #(#(card.id counter) #(hidden sheet)))
 (Beat "hear-next" "hear-next" lia.id
 "Lia reads ‘East Avenue’ after the first road. Reem repeats ‘Gravel Cross, then East Avenue.’ Bina confirms that these streets join directly, while noting that this practice does not establish a bus time or promise a bus will take the same path. Reem asks to decide how she wants to remember the two steps."
 "Lia read the second road and Reem repeated the two steps." :after #("show-next") :pattern "read the next road with ?thing")
 (Beat "offer" "offer-ways" bina.id
 "Bina offers the separate blank strip for Reem to write the two street names, or the pointing marker for Lia to rehearse them aloud with her beside the sheet. ‘The green card still belongs to the shelter,’ Bina says. ‘I can return it to the keeper shelf, or keep it at the counter for this practice; neither choice gives it away.’ Reem wants a moment to choose."
 "Bina offered a written strip or spoken rehearsal." :after #("hear-next") :pattern "ask ?thing about remembering the roads")
 (Beat "choose-copy" "choose-copy" reem.id
 "Reem chooses the written strip. ‘I would like to carry my own two names, so I can check them without remembering every word,’ she says. Lia agrees to read the strip after Reem writes it. The strip remains blank for now, and the green notice card is still on the counter; choosing a copy has not yet written one or returned the card."
 "Reem chose a written strip; the actions remain to be done." :after #("offer") :group "plan" :pattern "choose the written strip with ?thing")
 (Beat "write-copy" "write-copy" reem.id
 "Reem writes GRAVEL CROSS, THEN EAST AVENUE on her separate strip. Lia reads both names against the practice sheet, in the same order. Reem has not been given the strip yet: she leaves it in the copy tray while Bina returns the shelter's notice card. The note is a memory of these street names, not a bus ticket or timetable."
 "Reem wrote and Lia checked the separate strip." :after #("choose-copy") :pattern "write the two roads with ?thing" :reveal #(#(strip tray)))
 (Beat "give-copy" "give-copy" bina.id
 "Bina moves the actual green notice card from the public counter back to its high keeper shelf. Lia hands Reem her checked strip. Reem can carry that separate paper, while the shelter retains its own card. The sheet still shows both steps at the public counter; the card has not been lent to a visitor."
 "The notice card is back on the keeper shelf and Reem has the checked strip." :after #("write-copy") :pattern "finish the written strip with ?thing" :reveal #(#(card.id shelf) #(strip reem.id)))
 (Beat "finish-copy" "finish-copy" reem.id
 "Reem reads her strip once more: Gravel Cross, then East Avenue. Lia says it records the checked walking connection they tried together, not a bus schedule. Bina keeps the green notice card at the shelter's keeper shelf. Reem thanks them for letting her choose a reminder she can carry."
 "Reem keeps the checked strip and the shelter keeps its notice card." :after #("give-copy") :pattern "close the written practice with ?thing")
 (Beat "choose-speak" "choose-speak" reem.id
 "Reem chooses the spoken rehearsal. ‘I can say it back while I see the sheet, and Lia can tell me if I change the order,’ she says. Lia agrees. The pointing marker still rests on the counter, and Bina has not moved it to the sheet. The notice card remains at the counter while they set up."
 "Reem chose to rehearse aloud; the pointing marker has not yet moved." :after #("offer") :group "plan" :pattern "choose the spoken practice with ?thing")
 (Beat "set-voice" "set-voice" bina.id
 "Bina puts the small pointing marker beside the first step on the separate practice sheet. She leaves the shelter's green notice card at the counter for this supervised practice. Lia points to Gravel Cross and then East Avenue as Reem says them. The blank strip remains unused; the notice card does not become a bus timetable or a gift."
 "The pointing marker is at the sheet for the spoken practice." :after #("choose-speak") :pattern "set the spoken practice with ?thing" :reveal #(#(marker first) #(card.id counter)))
 (Beat "finish-speak" "finish-speak" lia.id
 "Lia points again to each practice step and Reem says ‘Gravel Cross, then East Avenue.’ Bina confirms the two streets join. Reem says she prefers a spoken rehearsal today. The marker remains beside the first step and the green notice card stays at the counter under Bina's care; the separate strip remains blank."
 "Reem and Lia rehearsed the two checked street names." :after #("set-voice") :pattern "close the spoken practice with ?thing")
 (Beat "detail-boundary" "detail-boundary" bina.id
 "Bina manages the public shelter. Everyone may come to the public Route Board and read there, while its high shelf is for the keeper. The green notice card belongs to the shelter and Bina may shift it for this practice. The visitor is not offered the card to take. A public counter gives the group a place to work without inviting anyone onto the keeper shelf."
 "Bina explained the public counter and keeper shelf." :after #("visit") :pattern "ask ?thing about the board shelf")
 (Beat "detail-join" "detail-join" bina.id
 "Bina says Gravel Cross and East Avenue join directly. That supports the two names on the separate walking practice. The Route Board's bus arrows do not by themselves prove a walking route, and this little sheet does not give a bus departure time. She asks the group to keep the checked street join and the bus information as separate claims."
 "Bina described the checked street join." :after #("visit") :pattern "ask ?thing about the street join")
 (Beat "detail-first" "detail-first" lia.id
 "Lia remembers reading Gravel Cross while the next part of the sheet was covered. She did not need to guess the name underneath. Bina later uncovered East Avenue, and Lia read it before Reem repeated both names. Seeing a first step and then a second is different from claiming she knew the covered word at the start."
 "Lia described the order in which she saw the roads." :after #("hear-next") :pattern "ask ?thing about reading the steps")
 (Beat "detail-card" "detail-card" bina.id
 "Bina says the small green notice card is owned by the shelter and normally belongs at the Route Board. She shifted it herself to cover part of the separate practice sheet, then moved it aside. It did not change the actual join between the streets. She remains responsible for the card whether it is at the public counter for the practice or back at its keeper shelf."
 "Bina described the green card and its limited job." :after #("show-next") :pattern "ask ?thing about the green card")
 (Beat "detail-choice" "detail-choice" reem.id
 "Reem says the written strip would give her something separate to carry after Lia checks it. The spoken practice lets her say the two names while Lia points to the sheet. She would not need to take the shelter's green card for either plan. Bina says Reem can decide which kind of reminder she wants, and the writing or pointing is a separate action."
 "Reem compared a written reminder and spoken rehearsal." :after #("offer") :pattern "ask ?thing about the two ways")
 (Beat "detail-sheet" "detail-sheet" lia.id
 "Lia points out that the practice sheet is separate from the Route Board's bus information. It shows Gravel Cross and East Avenue in order for this walking exercise. The green card temporarily covered the second part, so she could read the first without seeing the next. The group can inspect the same sheet again without claiming the cover changed the road."
 "Lia described the separate practice sheet." :after #("hear-next") :pattern "ask ?thing about the practice sheet")
 (Beat "detail-strip" "detail-strip" reem.id
 "Reem says a separate strip can hold the two names if she chooses to write them, and Lia can compare it with the sheet before she carries it. It is not the shelter's notice card. If she prefers the spoken route, the strip can stay blank on the counter. Neither a blank strip nor an agreement to write it is the same as a finished copy."
 "Reem described the separate strip." :after #("offer") :pattern "ask ?thing about the separate strip")
 (Beat "detail-marker" "detail-marker" lia.id
 "Lia says the small pointing marker is for keeping their place on the practice sheet during a spoken rehearsal. It does not mark a bus stop or reserve a place in a queue. She can point to each name as Reem speaks. Reem can ask to hear the order again, and the two can compare it with the visible sheet."
 "Lia described the pointing marker." :after #("offer") :pattern "ask ?thing about the pointing marker")
 (Beat "detail-cover" "detail-cover" bina.id
 "Bina used the green card to hide the second practice step until Lia had read the first. That made a real difference between what was visible at the two checks. The card did not change the words underneath or tell anyone what time a bus would come. She moved it aside herself before Lia read the second step."
 "Bina described the reading check." :after #("hear-next") :pattern "ask ?thing about the cover test")
 (Beat "detail-recall" "detail-recall" reem.id
 "Reem says she wanted to practise the order, not claim that she had already walked it today. Gravel Cross and East Avenue join, and that is the limit of this exercise. A copied strip and a spoken rehearsal are both ways to remember the same checked connection. Neither gives a time for a bus or says where Reem must go next."
 "Reem described what she wanted to remember." :after #("hear-next") :pattern "ask ?thing about remembering")
 ) :rooms [road.id shelter.id board.id] :cast {bina.id road.id reem.id road.id lia.id road.id}
 :props {card.id board.id shelf None counter None sheet None cover None hidden None first None strip None tray None spot None marker None}
 :local {shelf (Entity "feature" "the keeper shelf" #("keeper shelf" "shelf") "The high keeper shelf at the Route Board.") counter (Entity "feature" "the public route counter" #("route counter" "counter") "The public counter at the Route Board.") sheet (Entity "feature" "the practice route sheet" #("practice sheet" "sheet") "A separate sheet for the walking exercise.") cover (Entity "feature" "the covered place" #("covered place") "The part of the practice sheet covered at first.") hidden (Entity "feature" "the next practice step" #("next step") "EAST AVENUE, the second practice step.") first (Entity "feature" "the first practice step" #("first step") "GRAVEL CROSS, the first practice step.") strip (Entity "feature" "the separate strip" #("separate strip" "strip") "A separate strip for a possible written reminder.") tray (Entity "feature" "the copy tray" #("copy tray" "tray") "A tray for the checked strip before Reem takes it.") spot (Entity "feature" "the covering place" #("covering place") "The place where Bina sets the card over the second step.") marker (Entity "feature" "the pointing marker" #("pointing marker") "A small marker for the spoken rehearsal.")}
 :fixtures [card.id shelf counter sheet cover hidden first strip tray spot marker] :open-holders {shelf "on" counter "on" sheet "on" first "on" tray "in" spot "on"} :aliases {card.id #("notice card" "green card") bina.id #("bina") reem.id #("reem") lia.id #("lia")}
 :answers {"what can lia see" view-answer "what did lia read" route-answer "what did reem choose" plan-answer "where is the notice card" (fn [w] (at-item w card.id)) "where is the separate strip" (fn [w] (at-item w strip))} :village v))
(defclass RouteWindow [story-type]
 (defn here? [self id] (if (and (= id hidden) (= (.get self.positions hidden) card.id)) False (.here? (super) id)))
 (defn description [self id] (cond (and (= id strip) (not (in "write-copy" self.story))) "The separate strip is blank." (and (= id strip) (in "write-copy" self.story)) "GRAVEL CROSS, THEN EAST AVENUE." True (.description (super) id))))
(setv story-type RouteWindow)
(setv common #("ask bina about the walking connection" "visit the route board with bina" "go to gravel bus shelter" "go to route board" "show the first road with bina" "read the first road with lia" "show the next road with bina" "read the next road with lia" "ask bina about remembering the roads"))
(setv walkthroughs {"finish-copy" (+ common #("choose the written strip with reem" "write the two roads with reem" "finish the written strip with bina" "close the written practice with reem")) "finish-speak" (+ common #("choose the spoken practice with reem" "set the spoken practice with bina" "close the spoken practice with lia"))})
(setv optional-walkthroughs {"finish-copy" (+ common #("ask bina about the board shelf" "ask bina about the street join" "ask lia about reading the steps" "ask bina about the green card" "ask reem about the two ways" "ask lia about the practice sheet" "ask reem about the separate strip" "ask lia about the pointing marker" "ask bina about the cover test" "ask reem about remembering" "choose the written strip with reem" "write the two roads with reem" "finish the written strip with bina" "close the written practice with reem"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
