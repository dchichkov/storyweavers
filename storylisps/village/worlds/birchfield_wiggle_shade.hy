"Mae chooses how to make a shaded feeding option available to Wiggle."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) wiggle (v.fact "birchfield-wiggle") bowl (v.fact "birchfield-wiggle-hay-bowl") mae (v.fact "mae-cole") erin (v.fact "erin-cole") home (v.one wiggle.id "home") road (v.one home.id "street") hutch "wiggle-shade-hutch" mat "wiggle-shade-feeding-mat" corner "wiggle-shade-corner" lamp "wiggle-shade-window-light" hay "wiggle-shade-hay" path "wiggle-shade-path" board "wiggle-shade-board" screen "wiggle-shade-screen" base "wiggle-shade-screen-base" stand "wiggle-shade-screen-stand" note "wiggle-shade-light-note" cloth "wiggle-shade-cloth" route-note "wiggle-shade-route-note" screen-note "wiggle-shade-screen-note" move-note "wiggle-shade-move-note")
(assert (= "guinea" (get wiggle.fields "species")))
(assert (= mae.id (wiggle.one "owner")))
(assert (= home.id (wiggle.one "home")))
(assert (= mae.id (bowl.one "owner")))
(assert (= home.id (bowl.one "kept-at")))
(assert (bowl.allowed? "shift" mae.id))
(assert (not (bowl.allowed? "take" erin.id)))
(assert (= "family" (get home.fields "access")))
(assert (in erin.id (mae.targets "child")))
(defn wiggle-answer [w] (if (= (.get w.positions wiggle.id) hutch) "Wiggle is resting in its open hutch. The visit does not require it to approach or eat." "Wiggle is inside the family home before the visit."))
(defn bowl-answer [w] (cond (= (.get w.positions bowl.id) corner) "Mae moved Wiggle's hay bowl to the checked shaded corner. The hay remains in it and the route is open." (= (.get w.positions bowl.id) mat) "Wiggle's hay bowl and its hay are on the feeding mat. Mae has not moved the bowl to the shaded corner." True "Wiggle's bowl is at the family home before Mae sets the room."))
(defn light-answer [w] (cond (in "test-screen" w.story) "The tested screen shades the feeding mat during the short check; Wiggle has not been asked to move." (in "test-light" w.story) "The feeding mat was in a direct patch of light; the separate corner stayed shaded during this check." True "Mae and Erin have not yet compared the two places in this light."))
(defn work-answer [w] (cond (in "finish-screen" w.story) "Mae checked the footing of the screen; Erin wrote a later light-check note. The bowl remains on its feeding mat." (in "finish-move" w.story) "Mae moved the bowl to the checked shaded corner; Erin left a note at the original mat saying where it is." (in "test-screen" w.story) "The screen shades the mat; Mae still needs to check its footing and Erin's note remains." (in "set-screen" w.story) "Mae set the screen beside the mat; the shade and footing checks remain." (in "move-bowl" w.story) "Mae moved the bowl and hay to the checked corner; Erin's note at the original mat remains." (in "choose-screen" w.story) "Mae chose to shade the existing mat; the screen is still on its board." (in "choose-move" w.story) "Mae chose to move the bowl to the checked corner; it is still on the mat." True "Mae has not yet chosen a care arrangement."))
(setv story-base (connected-story "A Shaded Place for Wiggle" road.id
 "Wiggle is resting in its open hutch while its owner Mae notices a patch of direct light on the feeding mat. Mae and her child Erin check a separate shaded place and an ordinary screen before deciding how to keep a shaded feeding option available. Mae can set and check the screen or move Wiggle's own hay bowl to the checked corner. Neither plan depends on Wiggle approaching or eating."
 "Compare the light and the clear route, then help Mae carry out her chosen care arrangement."
 {"finish-screen" #("finish-screen" "Mae checks a screen that shades the original feeding mat.") "finish-move" #("finish-move" "Mae moves the bowl and hay to the checked shaded corner.")}
 #(
 (Beat "ask-mae" "ask-mae" mae.id
 "Mae lives with her child Erin at 23 Kite Rise and owns Wiggle, a guinea pig. Wiggle is resting in its open hutch. Mae has noticed sunlight at the place where its hay bowl normally sits. ‘I want a shaded option available while the light is here,’ she says. ‘That does not mean Wiggle has to come out, or that I can promise what it will choose.’"
 "Mae wants a shaded feeding option without making Wiggle move." :pattern "ask ?thing about wiggle")
 (Beat "ask-erin" "ask-erin" erin.id
 "Erin says she can see a darker corner nearby but does not know whether the route to it is clear. She also has a small screen that might shade the usual mat if it stands safely. ‘We could check both before deciding,’ she says. Mae agrees. She will make the care decision and handle her own bowl; Erin can check the places and write a reminder."
 "Erin proposes checking the corner and a screen before Mae chooses." :after #("ask-mae") :pattern "ask ?thing about the shade")
 (Beat "invite" "invite" mae.id
 "Mae invites the visitor into her family home for this one visit with her and Erin. The invitation ends when the visitor leaves. Wiggle's hay bowl belongs to Mae, is kept at this home, and is used for Wiggle; Mae may shift or lend it, while Erin may not take it on her own. The visitor may watch and help with the separate notes, but Mae remains responsible for the bowl and the animal."
 "Mae permits one visit and retains responsibility for Wiggle's bowl." :after #("ask-erin") :pattern "ask ?thing for a visit" :reveal #(#(mae.id home.id) #(erin.id home.id)))
 (Beat "set-room" "set-room" mae.id
 "Mae shows the room. Wiggle is resting in its open hutch; its hay is in its own bowl on the feeding mat. A window casts a bright patch toward the mat. A separate corner is farther from that patch. Erin's small screen rests flat on a nearby board, with its own wide base beside it. Mae leaves the hutch open and does not reach inside."
 "Wiggle rests in the open hutch while the bowl remains on the feeding mat." :after #("invite") :pattern "inspect the room with ?thing" :reveal #(#(hutch home.id) #(wiggle.id hutch) #(mat home.id) #(bowl.id mat) #(hay bowl.id) #(corner home.id) #(lamp home.id) #(path home.id) #(cloth path) #(board home.id) #(screen board) #(base board) #(stand home.id)))
 (Beat "check-wiggle" "check-wiggle" erin.id
 "Erin watches from outside the hutch without putting a hand inside. Wiggle remains resting there during this short look. Mae points out that the hutch is open and the hay bowl is available. She will not use the hay to pull Wiggle out for the visitor. ‘We can set up a choice and leave it a choice,’ she says. Erin agrees not to call a still animal a promise about the next minute."
 "Wiggle remains in its open hutch during the short check." :after #("set-room") :pattern "watch wiggle quietly with ?thing")
 (Beat "test-light" "test-light" erin.id
 "Erin places her hand above the feeding mat and then above the separate corner, without touching Wiggle or the hay. She sees a clear patch of window light on the mat; the corner is shaded at this moment. Mae writes MAT: LIGHT; CORNER: SHADE on a note. She adds that sunlight can move, so a later check will still matter. They have not changed the bowl or the screen."
 "The mat is in the present light patch and the separate corner is shaded." :after #("check-wiggle") :pattern "compare the light with ?thing" :reveal #(#(note board)))
 (Beat "test-route" "test-route" mae.id
 "Mae and Erin look along the open floor between the hutch, the usual mat and the shaded corner. A loose clean cloth lies beside the way; Mae moves it onto the board so it cannot cover the route. Erin writes ROUTE CLEAR on a separate note. The bowl stays on its mat for now, and Wiggle remains free to stay in its hutch."
 "The checked route to the shaded corner is clear." :after #("test-light") :pattern "check the corner route with ?thing" :reveal #(#(cloth board) #(route-note board)))
 (Beat "check-screen" "check-screen" erin.id
 "Erin places the separate wide base on the empty stand away from the feeding path and fits the small screen to it for a practice check. Mae taps the base gently: the screen stays upright for that short check. They leave both pieces standing on the test stand so the visitor can inspect the actual position. This checks the base and screen together, not whether the screen will shade the actual mat when placed there."
 "The screen and wide base stood together in a separate short test." :after #("test-route") :pattern "check the screen base with ?thing" :reveal #(#(base stand) #(screen base)))
 (Beat "clear-screen-test" "clear-screen-test" erin.id
 "Erin separates the screen from its base and returns both pieces flat to the board. The practice stand is clear again, and the bowl remains on its mat. Mae says they can now choose a care arrangement without leaving the screen in a test position. The actual shade at the mat still has not been checked with the screen."
 "The practice screen and base have been returned to the board." :after #("check-screen") :pattern "clear the screen test with ?thing" :reveal #(#(screen board) #(base board)))
 (Beat "discuss" "discuss" mae.id
 "Mae compares the two choices with Erin. She can put the tested screen and base beside the mat, check that it shades the actual bowl place, and check the footing there. Or she can move her own bowl with its hay to the checked shaded corner, then leave a note at the usual mat. The first keeps the bowl in its old place; the second changes where Mae must look for it. Neither requires Wiggle to come out."
 "Mae can shade the existing mat or move the bowl to the checked corner." :after #("clear-screen-test") :pattern "discuss the care choice with ?thing")
 (Beat "choose-screen" "choose-screen" mae.id
 "Mae chooses to shade the existing feeding mat. The hay bowl remains where it is, and the screen and base are still on the board. Erin asks whether they are finished. ‘Not until we have checked it in the actual place,’ Mae says. The next job is to set the base where it cannot block the open route and then see what the light does."
 "Mae chose the screen; it has not yet been placed." :after #("discuss") :group "choice" :pattern "choose the screen with ?thing")
 (Beat "set-screen" "set-screen" mae.id
 "Mae sets the wide base beside the feeding mat, away from the path to the hutch, and fits the screen upright into it. The bowl and hay remain on the mat. Erin points out that they have placed the pieces but have not yet checked whether the actual mat is shaded. Wiggle is still in the open hutch, free to stay or come and inspect the work."
 "The screen is beside the mat, awaiting the light check." :after #("choose-screen") :pattern "set the screen beside the mat with ?thing" :reveal #(#(base stand) #(screen base)))
 (Beat "test-screen" "test-screen" erin.id
 "Erin looks at the feeding mat from the clear route. The screen blocks the direct patch of window light from the bowl place during this short check. Mae leaves the screen and base in position so the result can be checked. Erin says this is today's observed shade, not a promise that the sun will stay there. Mae still needs to check the footing at the actual place."
 "The screen shades the mat in the present light; its footing remains to be checked." :after #("set-screen") :pattern "check the mat shade with ?thing")
 (Beat "finish-screen" "finish-screen" mae.id
 "Mae gently checks the base where it stands beside the mat; it remains upright and clear of the hutch route. Erin writes CHECK THE LIGHT LATER on a separate note and sets it on the board. The actual bowl and hay stay on the feeding mat, shaded by the screen during this visit. Wiggle remains in its open hutch. Mae has made an option available, without asking for an animal response."
 "The checked screen shades the original mat and a later light-check note is on the board." :after #("test-screen") :group "ending" :pattern "finish the screen check with ?thing" :reveal #(#(screen-note board)))
 (Beat "choose-move" "choose-move" mae.id
 "Mae chooses to move her own hay bowl to the checked shaded corner. Erin asks whether she can carry it; Mae says she will do that herself, and Erin can write where it went. The bowl remains on the original mat until Mae moves it. The screen and base stay on their board, and the hutch stays open."
 "Mae chose the shaded corner; the bowl is still on the mat." :after #("discuss") :group "choice" :pattern "choose the shaded corner with ?thing")
 (Beat "move-bowl" "move-bowl" mae.id
 "Mae carries Wiggle's actual bowl, with its hay still inside, from the original mat to the checked shaded corner. She checks that it sits flat and that the route from the open hutch remains clear. Erin can see the empty original mat and the bowl in its new place. Wiggle stays where it is; Mae does not ask it to follow the bowl. The reminder has not yet been written."
 "The bowl and hay are at the checked corner; the old mat is empty." :after #("choose-move") :pattern "move the hay bowl with ?thing" :reveal #(#(bowl.id corner)))
 (Beat "finish-move" "finish-move" erin.id
 "Erin writes BOWL IN SHADED CORNER on a separate note and places it at the original mat, where Mae will see it when she next checks the usual place. Mae reads the note and checks the bowl sits flat in the corner with its hay. The screen remains flat on its board. Wiggle remains in the open hutch and may choose what to do later."
 "The bowl is in the corner and a note at the old mat records its new place." :after #("move-bowl") :group "ending" :pattern "finish the bowl reminder with ?thing" :reveal #(#(move-note mat)))
 (Beat "ask-bowl" "ask-bowl" erin.id
 "Erin identifies Wiggle's hay bowl as Mae's, kept at the family home and used with Wiggle. Mae can move or lend it; Erin cannot take it without Mae's agreement. A shade screen is a separate object, and putting a note down does not itself move the bowl or the hay."
 "Mae owns and controls the hay bowl." :after #("set-room") :pattern "ask ?thing about the bowl")
 (Beat "ask-light" "ask-light" erin.id
 "Erin recalls their first light check: the usual feeding mat was in a patch of direct light and the separate corner was shaded at that moment. The light may change later. Their initial note describes what they saw then; a screen or a later bowl move does not change what they saw."
 "The first light note records the earlier check." :after #("test-light") :pattern "ask ?thing about the first light check")
 (Beat "ask-choice" "ask-choice" mae.id
 "Mae explains that the two plans require different work from her. The screen plan keeps the bowl on the mat and needs a shade and footing check; the corner plan requires her to carry the bowl and leave a reminder at the old place. Both leave the hutch open. Neither plan depends on Wiggle eating or moving while the visitor is present."
 "The selected care arrangement determines Mae's next task." :after #("discuss") :pattern "ask ?thing about the two plans")
 ) :rooms [road.id home.id] :cast {mae.id road.id erin.id road.id} :props {wiggle.id home.id bowl.id home.id hutch None mat None corner None lamp None hay None path None cloth None board None screen None base None stand None note None route-note None screen-note None move-note None}
 :local {hutch (Entity "feature" "Wiggle's open hutch" #("open hutch" "hutch") "Wiggle's resting hutch remains open.") mat (Entity "feature" "usual feeding mat" #("feeding mat" "mat") "The usual place for Wiggle's hay bowl.") corner (Entity "feature" "shaded feeding corner" #("shaded corner" "corner") "The separately checked shaded place for the hay bowl.") lamp (Entity "feature" "window light patch" #("light patch") "The window light; the first note records where it fell during that check.") path (Entity "feature" "open feeding route" #("feeding route" "route") "The checked clear route from the hutch toward the two feeding places.") cloth (Entity "item" "loose clean cloth" #("clean cloth") "The separate cloth Mae moves clear of the feeding route.") hay (Entity "item" "Wiggle's hay" #("hay") "Hay available inside Wiggle's own bowl.") board (Entity "feature" "shade work board" #("work board" "board") "A separate board for the screen pieces and notes.") screen (Entity "feature" "small shade screen" #("shade screen" "screen") "A small separate screen for a possible shade arrangement.") base (Entity "feature" "wide screen base" #("screen base" "base") "The wide separate base which supports the shade screen.") stand (Entity "feature" "place beside the mat" #("screen place") "The place beside the feeding mat, clear of the route.") note (Entity "item" "first light note" #("light note") "MAT: LIGHT; CORNER: SHADE at the first check.") route-note (Entity "item" "feeding route note" #("route note") "ROUTE CLEAR after Mae and Erin checked it.") screen-note (Entity "item" "later light check note" #("later note") "CHECK THE LIGHT LATER.") move-note (Entity "item" "bowl location reminder" #("bowl reminder" "reminder") "BOWL IN SHADED CORNER.")}
 :fixtures [wiggle.id bowl.id hutch mat corner lamp hay path cloth board screen base stand note route-note screen-note move-note] :open-holders {hutch "in" path "on" mat "on" corner "on" bowl.id "in" board "on" base "on" stand "on"} :aliases {mae.id #("mae") erin.id #("erin") wiggle.id #("wiggle") bowl.id #("hay bowl")} :answers {"wiggle" wiggle-answer "bowl" bowl-answer "light" light-answer "work" work-answer "where is the bowl" (fn [w] (at-item w bowl.id))} :village v))
(defclass WiggleShade [story-base]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Mae before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "The visit ended when you left. Ask Mae for a new invitation another day.")))
  (.before-travel (super) room)))
(setv story-type WiggleShade entry-room road.id anchor-facts #("birchfield-wiggle" "birchfield-wiggle-hay-bowl" "birchfield-23-kite-rise" "kite-rise" "mae-cole" "erin-cole"))
(setv common #("ask mae about wiggle" "ask erin about the shade" "ask mae for a visit" "go to 23 kite rise" "inspect the room with mae" "watch wiggle quietly with erin" "compare the light with erin" "check the corner route with mae" "check the screen base with erin" "clear the screen test with erin" "discuss the care choice with mae"))
(setv walkthroughs {"finish-screen" (+ common #("choose the screen with mae" "set the screen beside the mat with mae" "check the mat shade with erin" "finish the screen check with mae")) "finish-move" (+ common #("choose the shaded corner with mae" "move the hay bowl with mae" "finish the bowl reminder with erin"))})
(setv optional-walkthroughs {"finish-screen" (+ common #("ask erin about the bowl" "ask erin about the first light check" "ask mae about the two plans" "choose the screen with mae" "set the screen beside the mat with mae" "check the mat shade with erin" "finish the screen check with mae"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
