"Lou shows the pump house gauge for an outline check without inventing a reading."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) gauge (v.fact "gorse-pump-house-kit-gauge") house (v.fact "gorse-pump-house") road (v.one house.id "street") fore (v.fact "gorse-pump-house-gravel-forecourt") lou (v.fact "lou-hart") dev (v.fact "dev-patel") meera (v.fact "meera-patel"))
(assert (= (gauge.one "owner") house.id))
(assert (= (gauge.one "kept-at") house.id))
(assert (gauge.allowed? "take" lou.id))
(assert (gauge.allowed? "shift" lou.id))
(assert (not (gauge.allowed? "take" dev.id)))
(assert (house.allowed? "manage" lou.id))
(assert (= (get house.fields "access") "staff"))
(assert (= (get fore.fields "access") "public"))
(assert (in dev.id (meera.targets "parent")))
(setv entry-room road.id anchor-facts #("gorse-pump-house-kit-gauge" "gorse-pump-house" "gorse-pump-house-gravel-forecourt" "gorse-way" "lou-hart" "dev-patel" "meera-patel"))
(setv table "gauge-outline-table" tray "gauge-outline-tray" cover "gauge-outline-cover" rest "gauge-outline-cover-rest" paper "gauge-outline-paper" mark "gauge-outline-mark" hook "gauge-outline-hook" stand "gauge-outline-card-stand")
(defn gauge-answer [w] (at-item w gauge.id))
(defn view-answer [w] (cond (in "return-after-trace" w.story) "Lou returned the gauge to its staff hook. Dev remembers seeing its round blue face, but cannot see it here now." (in "return-after-talk" w.story) "Lou returned the gauge to its staff hook. Dev remembers seeing its round blue face, but cannot see it here now." (in "uncover" w.story) "The gauge is uncovered in the public tray; Dev can see its round blue face." (in "bring" w.story) "The gauge is under the cover on the public table; its face has not yet been shown." True "Lou has not yet brought the gauge outside."))
(defn plan-answer [w] (cond (in "return-after-trace" w.story) "Meera has the drawn card; Lou returned the gauge to its staff hook." (in "return-after-talk" w.story) "Meera has the blank card after the spoken description; Lou returned the gauge to its staff hook." (in "trace" w.story) "Meera drawn the round outline on her card; Lou has not returned the gauge yet." (in "describe" w.story) "Dev described the round outline aloud; Lou has not returned the gauge yet." (in "choose-trace" w.story) "Meera chose to trace; her card is still blank and the gauge remains in the tray." (in "choose-talk" w.story) "Meera chose a spoken description; Dev has not repeated his description for this plan yet." True "Meera has not yet chosen how to keep the shape in mind."))
(defn memory-answer [w] (if (in "seen" w.story) "Dev saw the small round blue dial when Lou uncovered it. That observation does not state a gauge reading." "Dev has not yet reported seeing the gauge face."))
(setv story-type (connected-story "The Shape Lou Can Show" road.id
 "Meera wants to remember the shape of the pump house gauge for a drawing. Lou looks after the staff Gorse Pump House and offers to show the actual gauge at the public Gravel Forecourt. Dev can describe what he sees, and Meera can choose either a drawn outline or a spoken description. The group does not invent a gauge reading or take the gauge away."
 "Let Lou show the gauge, hear what Dev observed, and carry out Meera's choice."
 {"finish-trace" #("outline-on-card" "Meera has a drawn outline and the gauge is back at its staff hook.") "finish-talk" #("shape-spoken" "Meera heard Dev describe the shape and the gauge is back at its staff hook.")}
 #((Beat "ask" "ask-shape" lou.id
 "On Gorse Way, Meera tells Lou she wants to draw a small round object for a picture. She has heard there is a gauge at the Pump House, but does not want to guess what it looks like. Dev says he can help describe its shape if Lou is willing to show it. Lou manages the staff Pump House and offers to bring its gauge to the public forecourt for a supervised look."
 "Lou offered a supervised look at the actual gauge." :pattern "ask ?thing about the gauge shape")
 (Beat "bring" "bring-gauge" lou.id
 "Lou goes into the staff Pump House and brings the actual house gauge outside. They set it in a tray on a public table at the Gravel Forecourt, under an solid cover. Meera puts her own blank card nearby. Lou says the gauge belongs to the house and remains under their care; the visitors may look when it is shown but may not simply take it."
 "The covered gauge and Meera's blank card are at the public table." :after #("ask") :pattern "bring the gauge with ?thing" :reveal #(#(table road.id) #(tray table) #(cover table) #(gauge.id cover) #(rest table) #(paper meera.id) #(stand table)))
 (Beat "ask-cover" "ask-cover" meera.id
 "Meera looks at the cover but cannot see the gauge beneath it. ‘Please let me see it before I decide whether to draw,’ she says. Lou agrees and asks Dev to describe only what he actually sees, not a number or a measurement. Dev says he will wait until the cover is moved. The blank card remains with Meera."
 "Meera asked to see the covered gauge before deciding." :after #("bring") :pattern "ask ?thing to show the gauge")
 (Beat "uncover" "uncover-gauge" lou.id
 "Lou lifts the cover and sets it at its separate rest. The actual small gauge is now visible in the tray: its dial face is blue and round. Meera and Dev can inspect it before making a drawing. Lou does not claim a value or ask anyone to use the gauge. The gauge remains house equipment under Lou's care."
 "Lou showed the actual gauge in the public tray." :after #("ask-cover") :pattern "show the gauge with ?thing" :reveal #(#(cover rest) #(gauge.id tray)))
 (Beat "seen" "hear-dev" dev.id
 "Dev looks at the uncovered gauge in the tray. ‘The face I can see is round and blue,’ he says. Meera asks whether he is telling her a reading. ‘No,’ Dev says. ‘I am describing the shape and color I can see. I have not measured anything here.’ Lou thanks him for keeping those claims separate."
 "Dev reported the round blue face without claiming a reading." :after #("uncover") :pattern "ask ?thing what he sees")
 (Beat "offer" "offer-ways" lou.id
 "Lou offers two ways to help Meera remember the shape. They can hold the actual gauge steady while Meera traces its outer edge on her own card, if she wants a visible outline. Or Dev can describe the shape aloud while her card stays blank. Lou will return the gauge to the staff house in either case. Meera asks to decide after looking at it."
 "Meera may choose an outline or a spoken description." :after #("seen") :pattern "ask ?thing about the shape plans")
 (Beat "choose-trace" "choose-trace" meera.id
 "Meera chooses to trace the outline. ‘I would like a shape on my card that I can look at later,’ she says. Lou agrees to hold the house gauge during this one check. The gauge is still in the tray and Meera's card is still blank; the agreement has not drawn anything or moved the gauge yet."
 "Meera chose a trace; the gauge and blank card have not yet moved." :after #("offer") :group "plan" :pattern "choose the drawn shape with ?thing")
 (Beat "trace" "trace-shape" meera.id
 "Lou steadies the actual gauge against Meera's card at the public table while Meera draws around its outside edge. They put the gauge back in its tray and leave the card at the stand so Dev can check the mark. A round outline is now visible on the card. Lou says the outline copies the outside shape for a picture; it is not a record of a gauge reading."
 "Meera drew an outline on her card; the gauge is back in the tray." :after #("choose-trace") :pattern "trace the gauge shape with ?thing" :reveal #(#(paper stand) #(mark paper) #(gauge.id tray)))
 (Beat "check-trace" "check-trace" dev.id
 "Dev looks at the visible outline on Meera's card and the round face of the gauge in the tray. He says the drawn line follows the round outside shape they used. Meera says that is enough for her picture. Neither person calls it a measured value or claims it tells them anything about the Pump House's work."
 "Dev checked the drawn outline against the visible gauge." :after #("trace") :pattern "check the drawn shape with ?thing")
 (Beat "return-after-trace" "return-trace" lou.id
 "Lou carries the actual gauge back into the staff Pump House and returns it to its hook. Meera takes her separate drawn card from the stand. Lou comes outside again, and Dev says he remembers seeing the gauge's round blue face while it was uncovered; it is no longer visible at the public table."
 "The gauge is back at the staff hook and Meera has the drawn card." :after #("check-trace") :pattern "return the gauge after tracing with ?thing" :reveal #(#(gauge.id hook) #(paper meera.id)))
 (Beat "finish-trace" "finish-trace" meera.id
 "Meera holds up her card and points to its round outline. Dev says it reminds him of the outline they checked while the actual gauge was in the tray. Lou has returned the house gauge to its staff hook. Meera has a shape for her picture, not a gauge reading."
 "The drawn outline remains with Meera and the house keeps its gauge." :after #("return-after-trace") :pattern "finish the drawn shape with ?thing")
 (Beat "choose-talk" "choose-talk" meera.id
 "Meera chooses a spoken description. ‘I want to try drawing it from memory later, not trace it now,’ she says. Dev agrees to describe the shape once more. Her card is still blank and the gauge remains visible in the tray; Dev has not yet repeated his earlier description for this plan, and Lou has not returned the gauge."
 "Meera chose to listen; the gauge remains in the tray and the card is blank." :after #("offer") :group "plan" :pattern "choose the spoken shape with ?thing")
 (Beat "describe" "describe-shape" dev.id
 "Dev points to the uncovered face in the tray. ‘It is a small round blue dial,’ he says. Meera repeats the shape and color, and tells him she will draw from memory later. She leaves her card blank. Lou listens without treating their description as a measurement or a reading of the gauge."
 "Dev described the visible shape and Meera repeated it." :after #("choose-talk") :pattern "describe the gauge shape with ?thing")
 (Beat "return-after-talk" "return-talk" lou.id
 "Lou carries the actual gauge back into the staff Pump House and returns it to its hook. Meera keeps her separate blank card. Lou comes outside again. Dev remembers the round blue face he saw in the tray but cannot see the gauge at the public table now. The group has not made a trace."
 "The gauge is back at the staff hook; Meera's card remains blank." :after #("describe") :pattern "return the gauge after talking with ?thing" :reveal #(#(gauge.id hook)))
 (Beat "finish-talk" "finish-talk" meera.id
 "Meera says ‘small, round and blue’ from memory and keeps her blank card for later. Dev confirms that describes the face he saw while Lou had shown it. Lou has the actual gauge back at the staff hook. No one has copied an gauge reading or taken house equipment away."
 "Meera remembers the shape without a trace, and the gauge is back inside." :after #("return-after-talk") :pattern "finish the spoken shape with ?thing")
 (Beat "detail-house" "detail-house" lou.id
 "Lou manages the staff Gorse Pump House. Its gauge belongs to the house and is normally kept there. Lou may take or shift it, but Dev, Meera and a visitor cannot simply carry it away. Lou brought it outside for a supervised look and returns it themselves. The public forecourt is available without inviting anyone through the staff door."
 "Lou explained the staff boundary and the gauge." :after #("bring") :pattern "ask ?thing about the pump house")
 (Beat "detail-seen" "detail-seen" dev.id
 "Dev remembers seeing a small round blue face after Lou lifted the cover. He did not report a number, a unit or a reading. If Lou has returned the gauge, his description is a memory of what he saw at the table, not a claim that he can still see through the staff door. Meera can use that limited observation in her picture."
 "Dev described what he actually saw." :after #("seen") :pattern "ask ?thing about seeing the gauge")
 (Beat "detail-cover" "detail-cover" lou.id
 "Lou says the solid cover kept the actual gauge out of view until they lifted it. Dev waited rather than describing its face through the cover. Once the gauge was visible in the tray, both visitors could look without handling it. Lou remains responsible for the gauge throughout the check and its return."
 "Lou described the cover and the supervised reveal." :after #("uncover") :pattern "ask ?thing about the cover")
 (Beat "detail-card" "detail-card" meera.id
 "Meera says the card is her own separate paper. It begins blank. She may choose a drawn outline during the check, or leave it blank and draw from memory later. A choice to trace does not itself make a line; she and Lou must still carry out the action. The paper is not the gauge and does not become house equipment."
 "Meera described her separate card." :after #("offer") :pattern "ask ?thing about the drawing card")
 (Beat "detail-choice" "detail-choice" meera.id
 "Meera compares the plans. A drawn outline gives her a visible line made with Lou holding the actual gauge. A spoken description leaves her card blank and asks her to remember the round blue face. In both plans Lou keeps and returns the house gauge. Meera wanted to look before choosing how much help she needed."
 "Meera compared tracing and listening." :after #("offer") :pattern "ask ?thing about the two shape plans")
 (Beat "detail-trace" "detail-trace" lou.id
 "Lou says tracing would use the outside edge for a picture, with Lou holding the gauge steady. It would not produce an gauge reading or prove a measurement. Meera's card is separate from the house gauge. Lou would keep the gauge at the table only for the supervised action, then return it to its staff hook."
 "Lou described the limited tracing action." :after #("offer") :pattern "ask ?thing about tracing")
 (Beat "detail-description" "detail-description" dev.id
 "Dev says he can describe the color and shape he saw without saying what the gauge measures. He waited for Lou to lift the cover before looking. A remembered description can remain true after the gauge goes back inside, but he should not claim the face is currently visible at the public table once it has been returned."
 "Dev described the limit of his observation." :after #("seen") :pattern "ask ?thing about describing the shape")
 (Beat "detail-tray" "detail-tray" lou.id
 "Lou points to the public tray on the forecourt table. It holds the actual gauge during the supervised look, keeping it separate from Meera's drawing card. The cover has its own rest so it can be moved without being mistaken for the gauge. Neither the tray nor the public table changes who owns the gauge."
 "Lou described the public tray." :after #("bring") :pattern "ask ?thing about the public tray")
 (Beat "detail-picture" "detail-picture" meera.id
 "Meera says she wants a round object for a picture. She does not need a value from the gauge and does not want to take it home. A drawn shape would give her a line to look at; a spoken shape would leave her to draw from memory. She can choose after seeing the object and hearing what Dev observed."
 "Meera described her picture." :after #("seen") :pattern "ask ?thing about the picture")
 (Beat "detail-place" "detail-place" dev.id
 "Dev says the Gravel Forecourt is a public place outside the staff Pump House. Lou can bring equipment out under their own care while the visitors stay outside. A view of an object there does not give a visitor permission to enter the staff house or take its equipment. Dev can still tell Meera what he observed after Lou returns the gauge."
 "Dev described the public and staff places." :after #("bring") :pattern "ask ?thing about the forecourt")
 ) :rooms [road.id house.id] :closed [house.id] :cast {lou.id road.id dev.id road.id meera.id road.id}
 :props {gauge.id house.id hook house.id table None tray None cover None rest None paper None mark None stand None}
 :local {hook (Entity "feature" "the staff gauge hook" #("gauge hook" "hook") "The hook for the gauge inside the staff Pump House.") table (Entity "feature" "the public gauge table" #("gauge table" "table") "A table at the public Gravel Forecourt.") tray (Entity "feature" "the gauge tray" #("gauge tray" "tray") "An open tray for Lou's supervised look.") cover (Entity "feature" "the gauge cover" #("gauge cover" "cover") "An solid cover for the gauge.") rest (Entity "feature" "the cover rest" #("cover rest") "A separate place for the cover.") paper (Entity "feature" "Meera's drawing card" #("drawing card" "card") "Meera's separate drawing card.") mark (Entity "feature" "the practice outline" #("practice outline" "outline") "A round outline on Meera's card.") stand (Entity "feature" "the card stand" #("card stand" "stand") "A place for Meera's card during the check.")}
 :fixtures [gauge.id hook table tray cover rest paper mark stand] :open-holders {table "on" tray "in" rest "on" paper "on" stand "on"} :aliases {gauge.id #("house gauge" "gauge") lou.id #("lou") dev.id #("dev") meera.id #("meera")}
 :answers {"where is the house gauge" gauge-answer "what can dev see" view-answer "what did meera choose" plan-answer "what did dev see" memory-answer "where is the drawing card" (fn [w] (at-item w paper))} :village v))
(defclass GaugeOutline [story-type]
 (defn here? [self id] (if (and (= id gauge.id) (= (.get self.positions gauge.id) cover)) False (.here? (super) id)))
 (defn description [self id] (cond (and (= id paper) (in "trace" self.story)) "Meera's card has a round outline." (and (= id paper) (in "bring" self.story)) "Meera's card is blank." True (.description (super) id))))
(setv story-type GaugeOutline)
(setv common #("ask lou about the gauge shape" "bring the gauge with lou" "ask meera to show the gauge" "show the gauge with lou" "ask dev what he sees" "ask lou about the shape plans"))
(setv walkthroughs {"finish-trace" (+ common #("choose the drawn shape with meera" "trace the gauge shape with meera" "check the drawn shape with dev" "return the gauge after tracing with lou" "finish the drawn shape with meera")) "finish-talk" (+ common #("choose the spoken shape with meera" "describe the gauge shape with dev" "return the gauge after talking with lou" "finish the spoken shape with meera"))})
(setv optional-walkthroughs {"finish-trace" (+ common #("ask lou about the pump house" "ask dev about seeing the gauge" "ask lou about the cover" "ask meera about the drawing card" "ask meera about the two shape plans" "ask lou about tracing" "ask dev about describing the shape" "ask lou about the public tray" "ask meera about the picture" "ask dev about the forecourt" "choose the drawn shape with meera" "trace the gauge shape with meera" "check the drawn shape with dev" "return the gauge after tracing with lou" "finish the drawn shape with meera"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
