"Knot chooses a place to watch a quiet visitor."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) knot (v.fact "northmere-knot") bryn (v.fact "bryn-lake") nell (v.fact "nell-lake") home (v.fact "northmere-23-mirror-turn") road (v.one home.id "street") brush (v.fact "northmere-knot-brush")
 pen "knot-watch-pen" box "knot-watch-box" shelf "knot-watch-shelf" screen "knot-watch-screen" mat "knot-watch-mat" cloth "knot-watch-cloth" open-note "knot-watch-open-note" screen-note "knot-watch-screen-note" test-note "knot-watch-test-note" hook "knot-watch-brush-hook")
(assert (= "cat" (get knot.fields "species")))
(assert (= bryn.id (knot.one "owner")))
(assert (= home.id (knot.one "home")))
(assert (= bryn.id (brush.one "owner")))
(assert (= home.id (brush.one "kept-at")))
(assert (brush.allowed? "shift" bryn.id))
(assert (not (brush.allowed? "take" nell.id)))
(assert (= "family" (get home.fields "access")))
(assert (in nell.id (home.targets "residents")))
(defn position-answer [w] (cond (= (.get w.positions knot.id) box) "Knot is in the open resting box inside Bryn's closed pen." (= (.get w.positions knot.id) shelf) "Knot is on the low watching shelf inside Bryn's closed pen." (= (.get w.positions knot.id) mat) "Knot is on the mat inside Bryn's closed pen." True "Knot is at home before Bryn brings it to the pen."))
(defn observation-answer [w] (cond (in "watch-choice" w.story) "Knot left the mat, went onto the low shelf, and watched Nell from there." (in "offer-space" w.story) "The shelf and box are available; the group has not yet watched Knot choose." True "The group has not yet offered the two watching places."))
(defn plan-answer [w] (cond (in "finish-open" w.story) "Knot watches from the open low shelf while Nell stays at the agreed quiet place." (in "finish-screen" w.story) "Knot watches from the low shelf with a partial screen beside it; Nell remains visible through the open side." (in "choose-open" w.story) "Bryn chose the open shelf; the final observation remains." (in "choose-screen" w.story) "Bryn chose the partial screen; the final observation remains." True "Bryn has not yet chosen the watching arrangement."))
(setv story-type (connected-story "Knot's Watching Place" road.id
 "Bryn planned to brush Knot before Nell's quiet visit, but the cat is watching the visitor instead. Bryn brings Knot to a secured pen outside their family home. Nell asks where she should sit; Bryn offers the cat a choice of places and watches what it actually does before deciding whether a partial screen would help."
 "Prepare the safe pen, watch Knot choose a place, and agree how Nell can visit without making the cat move."
 {"finish-open" #("finish-open" "Knot watches from the open shelf while Nell sits quietly.") "finish-screen" #("finish-screen" "Knot watches from the shelf beside a partial screen.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
 "Bryn says Knot is their cat and they had brought its brush out for a short grooming time. When Nell arrives, Knot looks toward her instead of settling beside the brush. ‘I can wait on grooming,’ Bryn says. ‘Let us see where Knot wants to watch first.’ They will keep the cat in a secured pen for the outside visit, with a box and a low shelf available."
 "Bryn postpones brushing and will watch Knot choose a place." :pattern "ask ?thing about knot")
 (Beat "ask-nell" "ask-nell" nell.id
 "Nell says she wants to see Knot but does not need to hold it. She can sit quietly outside the pen and describe where the cat goes. Bryn asks her not to reach through the pen or call Knot over. Nell agrees and asks whether she can move back if the cat seems to want more space. Bryn says yes; the cat's response will guide the visit."
 "Nell agrees to watch quietly without reaching into the pen." :after #("ask-bryn") :pattern "ask ?thing about visiting")
 (Beat "check-home" "check-home" bryn.id
 (+ "Bryn and Nell live at " (get home.fields "address") ", a family home. Knot's own brush belongs to Bryn and is kept on a hook there. Bryn may move it, but Nell cannot take it. They bring the brush to a separate place outside while leaving the home closed to the visitor. The brush will not be used unless Bryn decides Knot is ready.")
 "The family home stays closed; Bryn keeps Knot's brush nearby for later." :after #("ask-nell") :pattern "ask ?thing about the home" :reveal #(#(brush.id bryn.id)))
 (Beat "prepare-pen" "prepare-pen" bryn.id
 "Bryn sets a covered, closed play pen on the front path away from the walking route and checks the fastenings. Inside are a mat, an open resting box, and a low stable shelf. The box and shelf both have clear approaches. Nell checks she can sit outside without blocking the family door. Bryn puts the brush on a separate hook beside the pen; it is not placed inside with Knot."
 "The secured pen offers a mat, resting box and low shelf, with a clear path outside." :after #("check-home") :pattern "prepare the pen with ?thing" :reveal #(#(pen road.id) #(box pen) #(shelf pen) #(mat pen) #(hook road.id) #(brush.id hook)))
 (Beat "bring-knot" "bring-knot" bryn.id
 "Bryn brings Knot from the family home in a closed carrier. With the play pen secured, they open the carrier inside and let the cat step onto the mat. Knot looks around and then toward Nell, who remains seated outside the pen. Bryn does not put the cat onto either the box or the shelf. The family door is closed and the visitor remains outside."
 "Knot stands on the mat inside the secured pen." :after #("prepare-pen") :pattern "bring knot with ?thing" :reveal #(#(knot.id mat)))
 (Beat "check-places" "check-places" nell.id
 "Nell looks at the two places without reaching into the pen. The open box gives Knot a place to rest out of direct view; the low shelf gives a clear view of Nell from above the mat. Both are stable and accessible from the mat. Bryn says the cat may choose either or stay on the mat. Nell agrees that nobody will lift Knot to make the result fit their plan."
 "The box and low shelf are available; Knot can choose where to go." :after #("bring-knot") :pattern "check the watching places with ?thing")
 (Beat "offer-space" "offer-space" bryn.id
 "Bryn moves back from the pen, leaving the box and shelf approaches open. Nell sits at the agreed quiet place and keeps her hands outside. Knot remains on the mat for a moment. Bryn asks the group to wait and watch instead of calling or carrying the cat to either place. The brush stays on its outside hook."
 "Bryn offers the available places without moving Knot." :after #("check-places") :pattern "offer the places with ?thing" :reveal #(#(test-note road.id)))
 (Beat "watch-choice" "watch-choice" nell.id
 "Nell watches quietly. Knot leaves the mat, climbs onto the low shelf, and looks toward her. It does not enter the open box during this short observation. Nell tells Bryn what she saw: mat, shelf, then a look toward her. Bryn thanks her for describing the movement without claiming the cat will always choose the shelf. The brush remains unused."
 "Knot chose the low shelf and looked toward Nell." :after #("offer-space") :pattern "watch knot choose with ?thing" :reveal #(#(knot.id shelf)))
 (Beat "discuss-view" "discuss-view" bryn.id
 "Bryn considers what they saw. Knot is watching from the low shelf, and Nell is comfortable at her quiet place. They can leave the view open, or put a partial screen beside one end of the shelf so the cat has a covered side while retaining a clear view and a route down. Nell asks whether the screen is a test rather than proof of what Knot prefers. Bryn agrees to check the actual placement first."
 "Bryn can keep the shelf open or add a partial screen after checking it." :after #("watch-choice") :pattern "discuss the view with ?thing")
 (Beat "test-screen" "test-screen" bryn.id
 "Bryn places a small screen beside one end of the shelf without touching Knot. Nell can still see the cat through the open side, and Bryn checks that the shelf approach and the route down remain clear. Knot stays on the shelf during the brief test. Bryn lifts the screen away again so both arrangements remain available. The test shows what happened this time, not a lasting preference."
 "The partial screen left an open view and clear route; Knot stayed on the shelf during the test." :after #("discuss-view") :pattern "test the partial screen with ?thing" :reveal #(#(screen road.id)))
 (Beat "compare-plans" "compare-plans" nell.id
 "Nell compares the two arrangements. With no screen she can see the whole shelf; with the tested partial screen Knot has a covered side and can still see her through the open side. In both plans Nell stays at her quiet place, the box remains open, and Bryn will stop the visit if Knot wants to leave. Bryn says brushing can wait until another time."
 "Both plans leave Knot a way down, an open box and a quiet visitor." :after #("test-screen") :pattern "compare the view plans with ?thing")
 (Beat "choose-open" "choose-open" bryn.id
 "Bryn chooses to leave the low shelf open for this visit. The screen remains outside the pen. Nell stays at her quiet place, and Knot remains on the shelf with a clear route to the mat and box. Bryn puts an OPEN VIEW note beside the pen and leaves the brush on its hook. The group will check the actual cat once more before finishing."
 "The shelf is open and Knot remains there for a final check." :after #("compare-plans") :group "choice" :pattern "choose the open shelf with ?thing" :reveal #(#(screen road.id) #(open-note road.id)))
 (Beat "finish-open" "finish-open" nell.id
 "Nell watches from her quiet place. Knot stays on the open low shelf and looks toward her; the mat and resting box remain available. Bryn confirms that the brush was not used and stays on its outside hook for now. Nell says she enjoyed seeing where Knot chose to sit. Bryn will carry the cat and brush home later; they have not yet done so."
 "Knot watches from the open shelf and the unused brush stays outside with Bryn." :after #("choose-open") :group "ending" :pattern "finish the open visit with ?thing")
 (Beat "choose-screen" "choose-screen" bryn.id
 "Bryn chooses the tested partial screen and puts it beside the shelf without touching Knot. The open side still faces Nell, and the shelf approach and route down remain clear. Knot stays on the shelf. Bryn puts a PARTIAL SCREEN note beside the pen and leaves the brush on its hook. Nell stays at her quiet place for the final observation."
 "The screen is beside Knot's shelf, with the view and exit open." :after #("compare-plans") :group "choice" :pattern "choose the partial screen with ?thing" :reveal #(#(screen shelf) #(screen-note road.id)))
 (Beat "finish-screen" "finish-screen" nell.id
 "Nell watches through the open side. Knot stays on the low shelf beside the partial screen and looks toward her; the mat and resting box remain available. Bryn confirms that the brush was not used and stays on its outside hook for now. Nell says the view is different, but they have only observed this short visit. Bryn will carry Knot and the brush home later, not yet."
 "Knot watches from the shelf beside the tested partial screen; the brush remains unused." :after #("choose-screen") :group "ending" :pattern "finish the screened visit with ?thing")
 (Beat "ask-brush" "ask-brush" bryn.id
 "Bryn shows Knot's brush and explains that it belongs to them. They can move or lend it, while Nell may not take it. The brush was brought out for grooming, but Knot is watching Nell now, so Bryn chooses to leave it on the separate hook and wait. Bringing a brush nearby does not mean the cat must accept brushing at that moment."
 "Bryn owns the brush and has postponed grooming for this visit." :after #("prepare-pen") :pattern "ask ?thing about the brush")
 (Beat "ask-box" "ask-box" nell.id
 "Nell points to the open resting box. It gives Knot a place to move out of direct view, and its entrance is clear from the mat. Bryn says they will not close the cat in it or lift Knot into it for a better picture. The shelf is another available place. Nell can report which place the cat uses during this visit without guessing where it will go tomorrow."
 "The resting box stays open and is available as a choice." :after #("check-places") :pattern "ask ?thing about the box")
 (Beat "ask-shelf" "ask-shelf" bryn.id
 "Bryn checks the low shelf is stable and easy for Knot to climb onto and leave. It faces Nell's quiet place but does not require the cat to approach her hand. Nell asks whether a cat on the shelf has agreed to be touched. Bryn says no; they will watch rather than reach in. The open box and mat offer other places if Knot moves away."
 "The stable low shelf gives a view without requiring contact." :after #("check-places") :pattern "ask ?thing about the shelf")
 (Beat "ask-observation" "ask-observation" nell.id
 "Nell repeats the first observation: Knot moved from the mat to the low shelf and looked toward her. The cat did not use the box during that short interval. She says that is what happened then, not a promise that Knot will choose the same place later. Bryn agrees to leave the box available and to watch for a change rather than bring the brush into the pen."
 "Nell reports the actual mat-to-shelf movement without predicting a later choice." :after #("watch-choice") :pattern "ask ?thing about the movement")
 (Beat "ask-screen" "ask-screen" bryn.id
 "Bryn points to the separate small screen used for the test. It can stand beside one end of the shelf without closing the open side or blocking the way down. Nell says the cat stayed on the shelf during that brief trial; neither person can know from that alone which arrangement Knot prefers. Bryn will leave the cat free to move under either plan."
 "The tested screen gives a covered side while leaving the view and route open." :after #("test-screen") :pattern "ask ?thing about the screen")
 (Beat "ask-stop" "ask-stop" nell.id
 "Nell says she can move farther away or end the visit if Bryn sees Knot trying to leave or hide. Bryn agrees that the open box is available and that no one will pull Knot out for another look. They will return the brush and cat to the family home later, after the visit, using the closed carrier. For now both can see the cat without touching it."
 "Nell agrees to give Knot more space or stop if needed." :after #("compare-plans") :pattern "ask ?thing about stopping")
 ) :rooms [road.id home.id] :closed [home.id] :cast {bryn.id road.id nell.id road.id} :props {knot.id home.id brush.id home.id pen None box None shelf None screen None mat None cloth None open-note None screen-note None test-note None hook None}
 :local {pen (Entity "feature" "secured cat pen" #("pen") "Bryn's closed pen with a mat, low shelf and open resting box.") box (Entity "feature" "open resting box" #("box") "A place inside the pen where Knot can rest out of direct view.") shelf (Entity "feature" "low watching shelf" #("shelf") "A stable low shelf inside the pen with a clear route down.") screen (Entity "feature" "partial shelf screen" #("screen") "A small screen that can cover one side while leaving a view and route open.") mat (Entity "feature" "pen mat" #("mat") "The mat where Knot first steps out of the carrier.") cloth (Entity "item" "visitor cloth" #("cloth") "A separate cloth for the visitor's quiet place.") open-note (Entity "item" "open view note" #("open note") "OPEN VIEW: Knot has the shelf, mat and box available.") screen-note (Entity "item" "partial screen note" #("screen note") "PARTIAL SCREEN: the view and route down stay open.") hook (Entity "feature" "outside brush hook" #("brush hook") "Bryn's separate hook beside the secured pen for Knot's unused brush.") test-note (Entity "item" "watching test note" #("test note") "The group will observe where Knot goes without moving it.")}
 :fixtures [brush.id pen box shelf screen mat cloth open-note screen-note test-note hook] :open-holders {pen "in" box "in" shelf "on" screen "on" mat "on" hook "on"} :aliases {bryn.id #("bryn") nell.id #("nell") knot.id #("knot") brush.id #("brush")} :answers {"where is knot" position-answer "observation" observation-answer "plan" plan-answer "where is the brush" (fn [w] (at-item w brush.id)) "where is the screen" (fn [w] (at-item w screen))} :village v))
(setv entry-room road.id anchor-facts #("northmere-knot" "northmere-knot-brush" "northmere-23-mirror-turn" "bryn-lake" "nell-lake" "mirror-turn"))
(setv walkthroughs {"finish-open" #("ask bryn about knot" "ask nell about visiting" "ask bryn about the home" "prepare the pen with bryn" "bring knot with bryn" "check the watching places with nell" "offer the places with bryn" "watch knot choose with nell" "discuss the view with bryn" "test the partial screen with bryn" "compare the view plans with nell" "choose the open shelf with bryn" "finish the open visit with nell") "finish-screen" #("ask bryn about knot" "ask nell about visiting" "ask bryn about the home" "prepare the pen with bryn" "bring knot with bryn" "check the watching places with nell" "offer the places with bryn" "watch knot choose with nell" "discuss the view with bryn" "test the partial screen with bryn" "compare the view plans with nell" "choose the partial screen with bryn" "finish the screened visit with nell")})
(setv optional-walkthroughs {"finish-screen" #("ask bryn about knot" "ask nell about visiting" "ask bryn about the home" "prepare the pen with bryn" "ask bryn about the brush" "bring knot with bryn" "check the watching places with nell" "ask nell about the box" "ask bryn about the shelf" "offer the places with bryn" "watch knot choose with nell" "ask nell about the movement" "discuss the view with bryn" "test the partial screen with bryn" "ask bryn about the screen" "compare the view plans with nell" "ask nell about stopping" "choose the partial screen with bryn" "finish the screened visit with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
