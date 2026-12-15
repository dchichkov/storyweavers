"The Guide to the Towel Peg"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "maple-first-aid-room-towel-peg-location-marker") peg (v.one marker.id "kept-at") room (v.one marker.id "owner") road (v.one peg.id "street") sami (v.one room.id "stewards") tao (v.fact "tao-park") lise (v.fact "lise-clay") board "towel-guide-board" guide "towel-guide-sheet" pencil "towel-guide-pencil" outline "towel-guide-outline" label "towel-guide-label" display "towel-guide-display" note "towel-guide-note")
(assert (= "public" (get room.fields "access"))) (assert (= "public" (get peg.fields "access"))) (assert (= room.id (peg.one "building"))) (assert (room.allowed? "manage" sami.id)) (assert (marker.allowed? "shift" sami.id)) (assert (not (marker.allowed? "take" tao.id))) (assert (= #(peg.id "shelf") (v.initial-placement marker.id)))
(setv checked-guide-text "Tao's outline of the room marker and the words TOWEL PEG. Lise checked both at the peg and lent the guide for one visit.")
(defn marker-answer [w] (cond (= (.get w.positions marker.id) board) "Sami set the room marker on the guide board for the tracing." (= (.get w.positions marker.id) peg.id) (if (in "return-marker" w.story) "Sami returned the room marker to its keeper shelf at the Towel Peg." "The room marker is at its keeper shelf at the Towel Peg.") True "The room marker has not been set out."))
(defn guide-content [w] (cond (in "check-place" w.story) "Tao's guide has the outline and TOWEL PEG label; Lise checked them against the marker at that peg." (in "label" w.story) "Tao's guide has the outline and TOWEL PEG label; Lise has not checked the place yet." (in "trace" w.story) "Tao's guide has the drawn outline, but no place name yet." (in "visit" w.story) "Tao's guide is blank." True "Tao has not set out the guide."))
(defn tao-guide-answer [w] (if (and (in "walk-peg" w.story) (not (in "back-room" w.story))) "Lise took the labeled guide to check the peg; Tao has not yet heard her result." (guide-content w)))
(defn guide-holder [w] (cond (= (.get w.positions guide) board) "Tao's guide is on the guide board." (= (.get w.positions guide) lise.id) "Lise holds Tao's guide." (= (.get w.positions guide) "pack") "You have Tao's guide on loan from Lise." (= (.get w.positions guide) tao.id) "Tao holds his returned guide." (= (.get w.positions guide) display) "Tao's guide is on the public display place in the room." (in "lend-on-road" w.story) "Lise lent out the guide for a visit to the peg." True "Tao has not set out the guide."))
(defn checked-answer [w] (cond (in "check-place" w.story) "Lise checked the guide against the marker at the actual Towel Peg." (in "walk-peg" w.story) "Lise reached the Towel Peg with the guide but has not yet checked the marker." True "Lise has not checked the marker at the peg yet."))
(defn permission-answer [w] (cond (in "choose-carry" w.story) "Tao offered his checked guide to Lise and she accepted; nobody may take the room marker." (in "choose-display" w.story) "Tao chose a public room display and Lise agreed to return his guide; nobody may take the room marker." True "Tao has not chosen where his guide goes; nobody may take the room marker."))
(setv base (connected-story "The Guide to the Towel Peg" road.id
 "Tao makes a guide to the public Towel Peg by tracing the room's actual location marker and naming its place. Sami returns the marker, and Lise carries the guide to check it at the peg. Tao then chooses whether Lise carries the checked guide outside or it stays on display inside."
 "Trace and return the room marker, check the guide at its actual place, and agree where the guide goes."
 {"finish-carry" #("finish-carry" "Lise carries Tao's checked guide out to Maple Drive.") "finish-display" #("finish-display" "Tao leaves the checked guide on the public room display.")}
 #(
 (Beat "ask-sami" "ask-sami" sami.id
  "Sami manages the public Maple First Aid Room. The wooden location marker belongs to the room and is kept on the high keeper shelf at the public Towel Peg. He can shift it, but the visitor may not take it. Tao wants to make a small guide for finding that place, and Sami offers to show the actual marker."
  "Sami manages the public Maple First Aid Room." :pattern "ask ?thing about the towel marker")
 (Beat "ask-tao" "ask-tao" tao.id
  "Tao wants a visitor to recognize the Towel Peg without mistaking a picture for the place itself. He proposes tracing the outline of the room marker on a separate sheet and naming the peg. He says the guide belongs to him until he decides whether someone may carry it or it may stay on display."
  "Tao wants a visitor to recognize the Towel Peg without mistaking a picture for the place itself." :pattern "ask ?thing about the guide" :after #("ask-sami"))
 (Beat "ask-lise" "ask-lise" lise.id
  "Lise has come to the public room and offers to try Tao’s guide. She will compare the drawing with the marker at the actual Towel Peg, rather than assume that a similar shape anywhere proves the location. She can take the guide outside afterward or leave it for the next visitor, if Tao agrees."
  "Lise has come to the public room and offers to try Tao’s guide." :pattern "ask ?thing about finding the peg" :after #("ask-tao"))
 (Beat "visit" "visit" sami.id
  "Sami brings Tao and Lise into the public Maple First Aid Room. He sets out a guide board, a blank separate guide sheet and a pencil. The room marker remains at the Towel Peg until Sami shifts it. The visitor is welcome in the public room; the visit does not require staff supplies."
  "Sami brings Tao and Lise into the public Maple First Aid Room." :pattern "visit the guide table with ?thing" :after #("ask-lise") :reveal #(#(sami.id room.id) #(tao.id room.id) #(lise.id room.id) #(board room.id) #(guide board) #(pencil board) #(display room.id) #(note board)))
 (Beat "discuss-marker" "discuss-marker" sami.id
  "Sami says the wooden tag identifies the Towel Peg as a place in this room. He will bring it to the guide board for Tao to trace and return it before Lise checks the actual peg. He is not giving the marker away. Tao says the outline alone must not be treated as proof that any similar tag marks this peg."
  "Sami says the wooden tag identifies the Towel Peg as a place in this room." :pattern "discuss the marker with ?thing" :after #("visit"))
 (Beat "bring-marker" "bring-marker" sami.id
  "Sami goes to the Towel Peg, lifts the actual room marker from its keeper shelf and brings it to the guide board. The marker is now on the board beside Tao’s still-blank guide. The peg has no replacement marker. Sami remains responsible for the room marker."
  "Sami goes to the Towel Peg, lifts the actual room marker from its keeper shelf and brings it to the guide board." :pattern "bring the marker to the board with ?thing" :after #("discuss-marker") :reveal #(#(marker.id board)))
 (Beat "trace" "trace" tao.id
  "Tao traces around the actual marker onto his separate guide sheet. The outline is now on the sheet; it has no place name yet. Sami keeps the room marker on the board so Tao can compare it before he writes. Lise has not yet used the guide at the Towel Peg."
  "Tao traces around the actual marker onto his separate guide sheet." :pattern "trace the marker outline with ?thing" :after #("bring-marker") :reveal #(#(outline guide)))
 (Beat "compare" "compare" lise.id
  "Lise places the separate guide beside the marker and checks that the outline follows its shape. She says this is a match to the marker in front of her, not proof about every tag with a similar shape. Tao agrees to add the name of the actual place before she tries the guide."
  "Lise places the separate guide beside the marker and checks that the outline follows its shape." :pattern "compare the outline with ?thing" :after #("trace"))
 (Beat "label" "label" tao.id
  "Tao writes TOWEL PEG beside the outline on his actual guide sheet. The name and outline are separate marks on that sheet. Sami’s marker remains on the board until he carries it back. Lise has not yet checked that the marker is at the peg."
  "Tao writes TOWEL PEG beside the outline on his actual guide sheet." :pattern "label the towel peg guide with ?thing" :after #("compare") :reveal #(#(label guide)))
 (Beat "return-marker" "return-marker" sami.id
  "Sami carries the actual location marker back to its high keeper shelf at the Towel Peg, then returns to the guide board. Tao’s guide remains on the board. The visitor has not taken the room marker; Lise can now try the guide against the real place."
  "Sami carries the actual location marker back to its high keeper shelf at the Towel Peg, then returns to the guide board." :pattern "return the room marker with ?thing" :after #("label") :reveal #(#(marker.id peg.id)))
 (Beat "give-trial" "give-trial" tao.id
  "Tao gives Lise the actual guide for this check, and she accepts it. The sheet has the outline and TOWEL PEG label. Sami’s marker is back at the peg. Lise will walk there herself; holding the guide is not yet a check of the place."
  "Tao gives Lise the actual guide for this check, and she accepts it." :pattern "give the guide to lise for the check with ?thing" :after #("return-marker") :reveal #(#(guide lise.id)))
 (Beat "walk-peg" "walk-peg" lise.id
  "Lise carries Tao’s guide from the public room to the actual Towel Peg. Sami and Tao remain at the guide board in the room. The room marker is at its shelf, and Lise has not yet compared it with the guide at this place."
  "Lise carries Tao’s guide from the public room to the actual Towel Peg." :pattern "walk to the towel peg with ?thing" :after #("give-trial") :reveal #(#(lise.id peg.id)))
 (Beat "check-place" "check-place" lise.id
  "At the Towel Peg, Lise compares the guide’s outline and name with the actual room marker at this place. The shape matches the marker she saw on the board, and the guide names this peg. She reports only that check: a matching outline elsewhere would not by itself establish the same place."
  "At the Towel Peg, Lise compares the guide’s outline and name with the actual room marker at this place." :pattern "check the marker at the peg with ?thing" :after #("walk-peg"))
 (Beat "back-room" "back-room" lise.id
  "Lise carries Tao’s guide back to the public room and tells Sami and Tao she checked the marker at the Towel Peg. She still holds the guide. The marker remains on its keeper shelf at the peg. The group can now decide where the guide itself will go."
  "Lise carries Tao’s guide back to the public room and tells Sami and Tao she checked the marker at the Towel Peg." :pattern "return to the guide board with ?thing" :after #("check-place") :reveal #(#(lise.id room.id)))
 (Beat "discuss" "discuss" tao.id
  "Tao asks Lise whether she would like to carry his checked guide out to Maple Drive or return it for the public display place inside the room. Lise says either would help her explain the peg to another visitor. Tao says he may choose where his own guide goes; neither choice gives anyone the room marker."
  "Tao asks Lise whether she would like to carry his checked guide out to Maple Drive or return it for the public display place inside the room." :pattern "discuss the guide handoff with ?thing" :after #("back-room"))
 (Beat "choose-carry" "choose-carry" tao.id
  "Tao chooses to let Lise keep and carry his checked guide. Lise accepts the offer and continues holding the actual sheet. The marker remains at the Towel Peg. Lise has not yet left the room, and no later visitor has received the guide."
  "Tao chooses to let Lise keep and carry his checked guide." :pattern "offer the guide to lise with ?thing" :after #("discuss") :group "choice")
 (Beat "walk-out" "walk-out" lise.id
  "Lise walks from the public room to Maple Drive carrying Tao’s guide. Sami and Tao remain in the room; the actual room marker stays at the Towel Peg. The guide has not been handed to a later visitor."
  "Lise walks from the public room to Maple Drive carrying Tao’s guide." :pattern "carry the guide to maple drive with ?thing" :after #("choose-carry") :reveal #(#(lise.id road.id)))
 (Beat "lend-on-road" "lend-on-road" lise.id
  "Lise looks back at the public room from Maple Drive. ‘Would you take the guide in to Sami and see whether a visitor can find the peg from the room?’ she asks. ‘Bring it back to me here.’ She hands you the checked sheet with Tao's outline and the place name. The room marker stays at the peg."
  "Lise lent the checked guide for one visit to the peg." :pattern "ask ?thing to lend the checked guide" :after #("walk-out") :reveal #(#(guide "pack")))
 (Beat "finish-carry" "finish-carry" lise.id
  "Lise holds Tao’s checked guide on Maple Drive under his offer. The actual room marker remains at the Towel Peg. Sami and Tao are still inside the room; no later delivery has occurred."
  "Lise holds Tao’s checked guide on Maple Drive under his offer." :pattern "finish carrying the guide with ?thing" :after #("walk-out") :group "ending")
 (Beat "return-road-loan" "return-road-loan" lise.id
  "Lise takes back Tao's checked guide on Maple Drive. She looks at the same outline and name and thanks you for bringing it back."
  "Lise accepted the original checked guide back." :pattern "return the checked guide to ?thing" :after #("finish-carry" "lend-on-road") :carry #(guide) :reveal #(#(guide lise.id)))
 (Beat "choose-display" "choose-display" tao.id
  "Tao chooses to leave his checked guide on the public display place in the room. Lise agrees to give it back for that display. She still holds the sheet until the actual handoff; the marker remains at the Towel Peg."
  "Tao chooses to leave his checked guide on the public display place in the room." :pattern "choose the public guide display with ?thing" :after #("discuss") :group "choice")
 (Beat "return-guide" "return-guide" lise.id
  "Lise gives the actual checked guide back to Tao, and Tao accepts it. The guide has not yet been set on the display place. Sami’s room marker remains at the Towel Peg, and no one has taken it."
  "Lise gives the actual checked guide back to Tao, and Tao accepts it." :pattern "return the guide to tao with ?thing" :after #("choose-display") :reveal #(#(guide tao.id)))
 (Beat "set-display" "set-display" tao.id
  "Tao puts his actual checked guide on the separate public display place in the room. Its outline and TOWEL PEG label stay on the sheet. Lise and Sami can see the displayed guide; the actual marker remains at the peg."
  "Tao puts his actual checked guide on the separate public display place in the room." :pattern "set the guide on display with ?thing" :after #("return-guide") :reveal #(#(guide display)))
 (Beat "finish-display" "finish-display" lise.id
  "Tao’s checked guide remains on the public display place in the room. Lise has returned it, and Sami’s room marker remains at the Towel Peg. The guide can be read by a later visitor, but no later use is claimed."
  "Tao’s checked guide remains on the public display place in the room." :pattern "finish the public guide display with ?thing" :after #("set-display") :group "ending")
 (Beat "ask-marker" "ask-marker" sami.id
  "Sami says the room marker is at the Towel Peg."
  "Sami says the room marker is at the Towel Peg.." :pattern "ask ?thing where the room marker is" :after #("visit"))
 (Beat "ask-guide" "ask-guide" tao.id
  "Tao says the guide is blank."
  "Tao says the guide is blank.." :pattern "ask ?thing what the guide shows" :after #("visit"))
 (Beat "ask-holder" "ask-holder" lise.id
  "Lise says the guide is on the board."
  "Lise says the guide is on the board.." :pattern "ask ?thing where the guide is" :after #("visit"))
 (Beat "ask-checked" "ask-checked" lise.id
  "Lise has not checked the marker at the peg yet."
  "Lise has not checked the marker at the peg yet.." :pattern "ask ?thing whether she found the peg" :after #("visit"))
 (Beat "ask-allowed" "ask-allowed" sami.id
  "Sami says Tao has not chosen where the guide goes."
  "Sami says Tao has not chosen where the guide goes.." :pattern "ask ?thing what was agreed" :after #("discuss"))
 ) :rooms [road.id room.id peg.id] :cast {sami.id road.id tao.id road.id lise.id road.id} :props {marker.id peg.id board None guide None pencil None outline None label None display None note None}
 :local {board (Entity "feature" "the guide work board" #("guide board" "board") "A board in the public room for Tao's guide.") guide (Entity "item" "Tao's towel peg guide" #("towel guide" "guide") "Tao's separate guide sheet.") pencil (Entity "feature" "the guide pencil" #("guide pencil" "pencil") "A pencil for Tao's guide.") outline (Entity "feature" "the drawn marker outline" #("marker outline" "outline") "Tao's outline of the room marker.") label (Entity "feature" "the towel peg label" #("peg label" "label") "The TOWEL PEG name on Tao's guide.") display (Entity "feature" "the public guide display" #("guide display" "display") "A separate display place in the public room.") note (Entity "feature" "the guide plan card" #("plan card") "A separate card beside the guide board.")}
 :fixtures [marker.id board guide pencil outline label display note] :open-holders {board "on" guide "on" display "on"} :aliases {sami.id #("sami") tao.id #("tao") lise.id #("lise") marker.id #("room marker" "location marker" "marker")} :answers {"where is the room marker" marker-answer "what does the towel guide show" guide-content "where is taos guide" guide-holder "did lise check the peg" checked-answer "what did tao agree" permission-answer} :village v))
(defclass TowelGuide [base]
 (setv linked-epilogues #{"return-road-loan"})
 (defn beat-blocker [self beat] (or (when (and (= beat.id "walk-peg") (not (in "give-trial" self.story))) "Tao has not given Lise the guide for the check.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (setv reply (cond (= beat.id "ask-marker") (marker-answer self)
                    (= beat.id "ask-guide") (tao-guide-answer self)
                    (= beat.id "ask-holder") (guide-holder self)
                    (= beat.id "ask-checked") (checked-answer self)
                    (= beat.id "ask-allowed") (permission-answer self)
                    (and (= beat.id "finish-carry") (in "lend-on-road" self.story)) "Lise waits on Maple Drive for you to bring Tao's guide back. The room marker stays at the peg."
                    True beat.reply))
  (.play-beat (super) (beat._replace :reply reply)))
 (defn description [self item] (cond (= item marker.id) (marker-answer self) (= item guide) (+ (guide-holder self) " " (guide-content self)) True (.description (super) item))))
(setv story-type TowelGuide entry-room road.id anchor-facts #("maple-first-aid-room-towel-peg-location-marker" "maple-first-aid-room-towel-peg" "maple-first-aid-room" "maple-drive" "sami-park" "tao-park" "lise-clay") walkthroughs {"finish-carry" #("ask sami about the towel marker" "ask tao about the guide" "ask lise about finding the peg" "visit the guide table with sami" "go to maple first aid room" "discuss the marker with sami" "bring the marker to the board with sami" "trace the marker outline with tao" "compare the outline with lise" "label the towel peg guide with tao" "return the room marker with sami" "give the guide to lise for the check with tao" "walk to the towel peg with lise" "go to towel peg" "check the marker at the peg with lise" "return to the guide board with lise" "go to maple first aid room" "discuss the guide handoff with tao" "offer the guide to lise with tao" "carry the guide to maple drive with lise" "go to maple drive" "finish carrying the guide with lise") "finish-display" #("ask sami about the towel marker" "ask tao about the guide" "ask lise about finding the peg" "visit the guide table with sami" "go to maple first aid room" "discuss the marker with sami" "bring the marker to the board with sami" "trace the marker outline with tao" "compare the outline with lise" "label the towel peg guide with tao" "return the room marker with sami" "give the guide to lise for the check with tao" "walk to the towel peg with lise" "go to towel peg" "check the marker at the peg with lise" "return to the guide board with lise" "go to maple first aid room" "discuss the guide handoff with tao" "choose the public guide display with tao" "return the guide to tao with lise" "set the guide on display with tao" "finish the public guide display with lise")})
(setv optional-walkthroughs {"finish-display" #("ask sami about the towel marker" "ask tao about the guide" "ask lise about finding the peg" "visit the guide table with sami" "go to maple first aid room" "ask sami where the room marker is" "ask tao what the guide shows" "ask lise where the guide is" "ask lise whether she found the peg" "discuss the marker with sami" "bring the marker to the board with sami" "trace the marker outline with tao" "compare the outline with lise" "label the towel peg guide with tao" "return the room marker with sami" "give the guide to lise for the check with tao" "walk to the towel peg with lise" "go to towel peg" "check the marker at the peg with lise" "return to the guide board with lise" "go to maple first aid room" "discuss the guide handoff with tao" "ask sami what was agreed" "choose the public guide display with tao" "return the guide to tao with lise" "set the guide on display with tao" "finish the public guide display with lise")})
(setv carry-walkthrough (get walkthroughs "finish-carry")
      (get optional-walkthroughs "finish-carry") (+ (cut carry-walkthrough None -1) #("ask lise to lend the checked guide" (get carry-walkthrough -1))))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
