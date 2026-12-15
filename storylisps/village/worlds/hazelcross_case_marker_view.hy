"A real case marker helps Pio find one side of a separate practice model."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) marker (v.fact "hazelcross-clock-room-pendulum-case-location-marker") case (v.fact "hazelcross-clock-room-pendulum-case") room (v.one case.id "building") road (v.one room.id "street") huw (v.fact "huw-lang") ruth (v.fact "ruth-lang") pio (v.fact "pio-kish"))
(assert (= (marker.one "owner") room.id))
(assert (= (marker.one "kept-at") case.id))
(assert (marker.allowed? "take" huw.id))
(assert (marker.allowed? "shift" huw.id))
(assert (not (marker.allowed? "take" pio.id)))
(assert (room.allowed? "manage" huw.id))
(assert (= (get room.fields "access") "staff"))
(assert (= (get case.fields "access") "staff"))
(assert (in ruth.id (huw.targets "child")))
(assert (in pio.id (huw.targets "neighbor")))
(setv entry-room road.id anchor-facts #("hazelcross-clock-room-pendulum-case-location-marker" "hazelcross-clock-room-pendulum-case" "hazelcross-clock-room" "clock-lane" "huw-lang" "ruth-lang" "pio-kish"))
(setv table "case-view-table" model "case-view-model" first "case-view-first-position" turned "case-view-turned-position" panel "case-view-panel" blocking "case-view-blocking-position" aside "case-view-aside-position" tagplace "case-view-tag-place" strip "case-view-guide-strip" tray "case-view-tray" note "case-view-note")
(defn marker-answer [w] (at-item w marker.id))
(defn view-answer [w] (cond (in "place-guide-panel" w.story) "The panel is aside, so Pio can see the blue marker and has placed the guide strip beside it." (in "place-guide-turn" w.story) "The model is turned, so Pio can see the blue marker and has placed the guide strip beside it." (in "move-panel" w.story) "The panel is aside and the blue marker is visible; Pio has not yet placed the guide strip." (in "turn-model" w.story) "The model is turned and the blue marker is visible; Pio has not yet placed the guide strip." (in "block" w.story) "The panel blocks the marker from Pio's view; he has not placed the guide strip." (in "fit-marker" w.story) "The blue marker is on the practice model before the panel is placed." True "Huw has not yet fitted the marker to the practice model."))
(defn plan-answer [w] (cond (in "place-guide-panel" w.story) "Pio chose the panel move and placed the strip after seeing the marker." (in "place-guide-turn" w.story) "Pio chose to turn the model and placed the strip after seeing the marker." (in "move-panel" w.story) "Pio chose to move the panel; the marker is visible and the strip is not yet placed." (in "turn-model" w.story) "Pio chose to turn the model; the marker is visible and the strip is not yet placed." (in "choose-panel" w.story) "Pio chose to move the panel; it still blocks the marker until Ruth moves it." (in "choose-turn" w.story) "Pio chose to turn the model; it remains at its first position until Huw turns it." True "Pio has not yet chosen how to see the marker."))
(defn memory-answer [w] (cond (in "block" w.story) "Ruth saw the blue marker on the model before the panel blocked the view; she can remember that earlier look." (in "fit-marker" w.story) "Ruth can see the blue marker on the model before the panel is placed." True "Ruth has not yet seen the marker on the practice model."))
(setv story-type (connected-story "The Side Behind the Panel" road.id
 "Huw manages the staff Clock Room and its Pendulum Case. Pio wants to place a guide strip beside one side of a separate practice model, but a small panel can block his view of the blue case marker. Huw brings the actual marker outside for a supervised check. Pio can move the panel aside or ask Huw to turn the model before placing the strip."
 "Set up and block the marker, choose how to see it, then place the guide strip."
 {"finish-panel" #("panel-aside" "The panel is aside and the guide strip is beside the marker on the original model position.") "finish-turn" #("model-turned" "The model is turned and the guide strip is beside the marker while the panel stays in place.")}
 #((Beat "ask" "ask-view" huw.id
 "On Clock Lane, Pio says he wants to put a guide strip beside one side of a small practice model. Ruth asks how he will recognize the side if a panel stands in front of it. Huw, Ruth's father, manages the staff Clock Room. He offers the room's blue Pendulum Case location marker for a supervised check outside; no one needs to enter the staff room."
 "Huw offered a public practice with the room's marker." :pattern "ask ?thing about the model side")
 (Beat "prepare" "prepare-model" huw.id
 "Huw goes into the staff Clock Room and brings out the actual blue wooden Pendulum Case marker. He sets it on a public table beside a separate practice model, a small panel and Pio's blank guide strip. The real case stays inside. Huw may take and shift the room's marker; Pio, Ruth and the visitor cannot take it away."
 "The actual marker and separate model are at the public table." :after #("ask") :pattern "prepare the case model with ?thing" :reveal #(#(table road.id) #(first table) #(turned table) #(blocking table) #(aside table) #(model first) #(panel aside) #(marker.id table) #(tagplace model) #(tray table) #(strip tray)))
 (Beat "fit-marker" "fit-marker" huw.id
 "Huw puts the actual blue marker at one side of the separate model. Ruth looks from the public table and sees the tag there. Pio can see it too, but has not yet placed his guide strip. Huw says the model and marker are for a view check; they do not show the motion of the real pendulum inside the staff room."
 "The blue marker is on the model before the view is blocked." :after #("prepare") :pattern "fit the case marker with ?thing" :reveal #(#(marker.id tagplace)))
 (Beat "block" "block-view" ruth.id
 "Ruth sets the small panel at the blocking place in front of the model. From Pio's place, the blue marker disappears behind it. Ruth remembers seeing the tag before she moved the panel, but cannot see it through the panel now. Pio leaves his guide strip in the tray. The model itself has not moved."
 "The panel blocks the marker from view while the model stays in place." :after #("fit-marker") :pattern "block the model side with ?thing" :reveal #(#(panel blocking)))
 (Beat "check-view" "check-view" pio.id
 "Pio looks from his place and says he cannot see the blue marker. He does not put the strip on a guessed side. Ruth says she remembers where she saw the marker, but that is an earlier observation, not a view through the panel. Huw offers to make the marker visible before Pio acts."
 "Pio checked that the panel blocks the marker." :after #("block") :pattern "check the blocked side with ?thing")
 (Beat "offer" "offer-views" huw.id
 "Huw offers two ways to give Pio a view. Ruth can move the small panel aside while the model stays at its first place. Or Huw can turn the model to a separate turned place while the panel stays put. Pio can then look for the actual blue marker before placing his strip. The real case and clock remain inside the staff room."
 "Pio can choose a panel move or a model turn." :after #("check-view") :pattern "ask ?thing about seeing the side")
 (Beat "choose-panel" "choose-panel" pio.id
 "Pio chooses to move the panel. ‘Then the model can stay where it is,’ he says. Ruth agrees to move the panel aside. It still blocks the marker for the moment; the strip remains in its tray. Choosing this plan has not yet changed a holder or given Pio a view."
 "Pio chose the panel move; the panel still blocks the marker." :after #("offer") :group "plan" :pattern "choose the panel move with ?thing")
 (Beat "move-panel" "move-panel" ruth.id
 "Ruth moves the actual panel from the blocking place to its separate aside place. The model stays at its first position. Pio can now see the blue marker on the model's side, but he has not yet moved the guide strip. Ruth says this new view agrees with where she saw the tag before the panel went up."
 "The panel is aside and the actual blue marker is visible." :after #("choose-panel") :pattern "move the panel aside with ?thing" :reveal #(#(panel aside)))
 (Beat "place-guide-panel" "place-guide-panel" pio.id
 "Pio moves his separate guide strip from the tray to the model beside the visible blue marker. He checks the marker and strip together while the model remains at its first position and the panel stays aside. The strip marks this practice side, not a claim about the current position of the real clock."
 "Pio placed the strip beside the visible marker with the panel aside." :after #("move-panel") :pattern "place the strip after the panel with ?thing" :reveal #(#(strip model)))
 (Beat "finish-panel" "finish-panel" huw.id
 "Huw sees Pio's guide strip beside the blue marker on the model. The panel remains aside, and the model remains at its first place. Ruth says the tag was always on that side, although the panel stopped Pio from seeing it. Huw keeps the room's marker under supervision and will return it to the staff case after the practice."
 "The guide strip is beside the marker and the panel is aside." :after #("place-guide-panel") :pattern "finish the panel view with ?thing")
 (Beat "choose-turn" "choose-turn" pio.id
 "Pio chooses to turn the model. ‘Leave the panel there; I want to see what moving the model changes,’ he says. Huw agrees to turn the separate model, not the real pendulum. The model still occupies its first place and the panel still blocks the marker. Pio has not yet placed the strip."
 "Pio chose the model turn; neither model nor panel has moved yet." :after #("offer") :group "plan" :pattern "choose the model turn with ?thing")
 (Beat "turn-model" "turn-model" huw.id
 "Huw turns the separate model into its marked turned position. The actual marker remains on that model and now faces Pio beyond the edge of the panel. Ruth leaves the panel at its blocking place. Pio can see the blue tag but has not yet taken the guide strip from its tray. The real case and clock have not moved."
 "The turned model shows the marker while the panel stays in place." :after #("choose-turn") :pattern "turn the case model with ?thing" :reveal #(#(model turned)))
 (Beat "place-guide-turn" "place-guide-turn" pio.id
 "Pio takes his separate guide strip from the tray and places it beside the visible blue marker on the turned model. He checks that the panel is still at its blocking place and that Huw turned the practice model rather than the real clock. The strip records this side of this model; it is not a timing result."
 "Pio placed the strip beside the visible marker on the turned model." :after #("turn-model") :pattern "place the strip after the turn with ?thing" :reveal #(#(strip model)))
 (Beat "finish-turn" "finish-turn" huw.id
 "Huw sees Pio's strip beside the marker on the turned practice model. Ruth's panel is still at its blocking place. Pio says changing the model position gave him a view he did not have before; it did not change the real pendulum. Huw keeps the room's actual marker under supervision and will return it to the staff case after the practice."
 "The strip is beside the marker on the turned model." :after #("place-guide-turn") :pattern "finish the turned view with ?thing")
 (Beat "detail-room" "detail-room" huw.id
 "Huw manages the staff Hazelcross Clock Room and its staff Pendulum Case. The blue wooden marker belongs to the room and normally stays at that case. Huw may take and shift it; Pio, Ruth and a visitor cannot simply take it. The group works outside on Clock Lane, without entering the staff room or moving its real case."
 "Huw described the staff room and its marker." :after #("prepare") :pattern "ask ?thing about the staff case")
 (Beat "detail-memory" "detail-memory" ruth.id
 "Ruth says she saw the blue marker on the separate model before she put up the panel. While the panel blocked it, she could remember that earlier view but could not see through the panel. After a position change, Pio can look again. Remembering where the tag was is not the same as seeing it through the panel."
 "Ruth described her earlier view." :after #("block") :pattern "ask ?thing what she remembers")
 (Beat "detail-panel" "detail-panel" ruth.id
 "Ruth says the small panel is separate from the real Pendulum Case. At the blocking place it prevents Pio from seeing the blue tag on the model. Moving the panel aside can reveal the tag without moving the model. Turning the model can also change Pio's view while leaving the panel at its place. Neither action moves the real clock."
 "Ruth described the job of the panel." :after #("block") :pattern "ask ?thing about the view panel")
 (Beat "detail-model" "detail-model" huw.id
 "Huw says the practice model is a separate object on the public table. It can stand in a first position or be turned to a marked position. The room's blue marker may be moved to it for this supervised check. A change in the model's orientation says nothing about whether the real pendulum is moving, stopped or at a particular place."
 "Huw described the separate model." :after #("prepare") :pattern "ask ?thing about the practice model")
 (Beat "detail-choice" "detail-choice" pio.id
 "Pio compares the plans. Moving the panel makes the blue marker visible without moving the model. Turning the model leaves the panel in place but changes the model's position. He wants to see the actual marker before placing his guide strip. A choice alone does not move the panel or model; the chosen action is separate."
 "Pio compared the two ways to change the view." :after #("offer") :pattern "ask ?thing about the two views")
 (Beat "detail-strip" "detail-strip" pio.id
 "Pio says the guide strip is his separate practice object. He wants to put it beside the marked side after he can see the blue tag. He will not put it down based only on a guess from the blocked view. The strip is not the room's case marker, and placing it does not change the real pendulum."
 "Pio described the guide strip." :after #("check-view") :pattern "ask ?thing about the guide strip")
 (Beat "detail-tag" "detail-tag" huw.id
 "Huw says the blue wooden tag is the Clock Room's Pendulum Case location marker. He brought that actual marker outside and fitted it to the separate model for the check. He remains responsible for it while it is outside. The visitors may look at the practice table but cannot take the room's tag away."
 "Huw described the actual marker." :after #("fit-marker") :pattern "ask ?thing about the blue marker")
 (Beat "detail-block" "detail-block" pio.id
 "Pio says he checked the view with the panel at the blocking place. He could not see the marker then, even though Ruth remembered seeing it before. He wants a fresh view before placing his own strip. He does not treat an obstructed look as proof that the marker had gone or moved."
 "Pio described the blocked view." :after #("check-view") :pattern "ask ?thing about the blocked view")
 (Beat "detail-boundary" "detail-boundary" ruth.id
 "Ruth says the real case is inside the staff Clock Room, while the model is on Clock Lane. Huw brought the marker out for the supervised practice. Pio and the visitor can help at the public table without opening the staff door. Ruth says being Huw's child does not turn the practice model into the real pendulum."
 "Ruth described the public and staff places." :after #("prepare") :pattern "ask ?thing about the clock room boundary")
 (Beat "detail-order" "detail-order" huw.id
 "Huw says the useful order is to check the blocked view, make the chosen position change, see the marker, and only then place the strip. A spoken choice does not itself move a panel or turn a model. The group can inspect the positions between those actions. The check concerns a view of one marker, not a reading from the real clock."
 "Huw described the order of the check." :after #("offer") :pattern "ask ?thing about the view order")
 ) :rooms [road.id room.id] :closed [room.id] :cast {huw.id road.id ruth.id road.id pio.id road.id}
 :props {case.id room.id marker.id case.id table None model None first None turned None panel None blocking None aside None tagplace None strip None tray None note None}
 :local {case.id (Entity "feature" "the staff Pendulum Case" #("pendulum case" "case") "The staff case inside the Clock Room.") table (Entity "feature" "the public model table" #("model table" "table") "A public table on Clock Lane.") model (Entity "feature" "the practice case model" #("practice model" "model") "A separate small model for the view check.") first (Entity "feature" "the first model position" #("first position") "The model's first place on the table.") turned (Entity "feature" "the turned model position" #("turned position") "A second place showing the model turned.") panel (Entity "feature" "the view panel" #("view panel" "panel") "A separate panel that can block the model side.") blocking (Entity "feature" "the blocking panel place" #("blocking place") "The panel place that blocks Pio's view.") aside (Entity "feature" "the aside panel place" #("aside place") "The place for the panel when moved aside.") tagplace (Entity "feature" "the model marker place" #("marker place") "The marked side of the practice model.") strip (Entity "feature" "Pio's guide strip" #("guide strip" "strip") "Pio's separate guide strip for the practice.") tray (Entity "feature" "the guide tray" #("guide tray" "tray") "The tray holding Pio's guide strip before placement.") note (Entity "feature" "the view note" #("view note") "A note about the view check.")}
 :fixtures [case.id marker.id table model first turned panel blocking aside tagplace strip tray note] :open-holders {table "on" model "on" first "on" turned "on" blocking "on" aside "on" tagplace "on" tray "in"} :aliases {marker.id #("case marker" "blue marker") huw.id #("huw") ruth.id #("ruth") pio.id #("pio")}
 :answers {"where is the case marker" marker-answer "what can pio see" view-answer "what did pio choose" plan-answer "what does ruth remember" memory-answer "where is the practice model" (fn [w] (at-item w model)) "where is the view panel" (fn [w] (at-item w panel))} :village v))
(defclass CaseMarkerView [story-type]
 (defn here? [self id] (if (and (in id [marker.id tagplace]) (= (.get self.positions marker.id) tagplace) (= (.get self.positions panel) blocking) (= (.get self.positions model) first)) False (.here? (super) id)))
 (defn description [self id] (if (= id marker.id) "The blue wooden Pendulum Case location marker belongs to the Clock Room." (.description (super) id))))
(setv story-type CaseMarkerView)
(setv common #("ask huw about the model side" "prepare the case model with huw" "fit the case marker with huw" "block the model side with ruth" "check the blocked side with pio" "ask huw about seeing the side"))
(setv walkthroughs {"finish-panel" (+ common #("choose the panel move with pio" "move the panel aside with ruth" "place the strip after the panel with pio" "finish the panel view with huw")) "finish-turn" (+ common #("choose the model turn with pio" "turn the case model with huw" "place the strip after the turn with pio" "finish the turned view with huw"))})
(setv optional-walkthroughs {"finish-panel" (+ common #("ask huw about the staff case" "ask ruth what she remembers" "ask ruth about the view panel" "ask huw about the practice model" "ask pio about the two views" "ask pio about the guide strip" "ask huw about the blue marker" "ask pio about the blocked view" "ask ruth about the clock room boundary" "ask huw about the view order" "choose the panel move with pio" "move the panel aside with ruth" "place the strip after the panel with pio" "finish the panel view with huw"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
