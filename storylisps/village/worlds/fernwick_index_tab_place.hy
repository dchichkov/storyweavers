"Miles tests whether an index tab should travel with a tray or mark its place."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) drawer (v.fact "cress-print-room-type-drawer") room (v.one drawer.id "building") road (v.one room.id "street") tab (v.fact "cress-print-room-type-drawer-index-tab") miles (v.one room.id "stewards") ewan (v.fact "ewan-knox") beth (v.fact "beth-knox") table "index-place-table" board "index-place-board" first "index-place-first" second "index-place-second" side "index-place-side" tray "index-place-tray" other "index-place-other-tray" tray-slot "index-place-tray-slot" fixed-slot "index-place-fixed-slot" first-piece "index-place-first-piece" second-piece "index-place-second-piece" card "index-place-paper-card" note-a "index-place-moving-note" note-b "index-place-waiting-note")
(assert (= "staff" (get room.fields "access")))
(assert (= "staff" (get drawer.fields "access")))
(assert (room.allowed? "manage" miles.id))
(assert (= room.id (tab.one "owner")))
(assert (= drawer.id (tab.one "kept-at")))
(assert (tab.allowed? "take" miles.id))
(assert (tab.allowed? "shift" miles.id))
(assert (not (tab.allowed? "take" ewan.id)))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (ewan.targets "parent")))
(defn tab-answer [w]
 (cond (= (.get w.positions tab.id) drawer.id) "The room's original index tab is at the Type Drawer." (= (.get w.positions tab.id) table) "The original tab is on the outside table under Miles's care." (= (.get w.positions tab.id) tray-slot) "The original tab is in the slot on the moving tray." (= (.get w.positions tab.id) fixed-slot) "The original tab is in the fixed slot beside the first place." True "Miles has not set the tab out for this work."))
(defn check-answer [w]
 (cond (in "test-fixed" w.story) "During the fixed-slot trial, the tab stayed beside the first place when the tray moved. The separate card marked the tray." (in "clear-moving" w.story) "In the moving-tab trial, the tab went with the tray to the side; the first place was left without that tab." (in "test-moving" w.story) "The tab is on the first tray at the side; it traveled with that tray." (in "put-moving" w.story) "The tab is in the tray slot, but the tray has not yet been moved for the trial." (in "check-slots" w.story) "Miles checked that the same tab fits both the tray slot and the fixed slot." True "The two slots have not both been checked with the original tab."))
(defn plan-answer [w]
 (cond (in "finish-tray" w.story) "The original tab is on the first tray at the side; the other tray remains in the second place and the first place is open." (in "finish-place" w.story) "The original tab marks the empty first place; the separate card is on the first tray at the side." (in "move-chosen-tray" w.story) "The tab and first tray have moved to the side; the final note remains." (in "move-chosen-place" w.story) "The first tray and its separate card have moved to the side; the original tab remains at the first place." (in "choose-tray" w.story) "Miles chose the traveling tab; the final arrangement has not yet been made." (in "choose-place" w.story) "Miles chose the fixed-place tab; the final arrangement has not yet been made." True "Miles has not chosen which job the original tab will do."))
(setv base (connected-story "The Tab and the Empty Place" road.id
 "Miles manages the staff Cress Print Room. He brings its own plain index tab outside with two practice trays and a board. When one tray moves, should the tab point to that tray or stay behind to mark the place? Beth and Ewan can test both uses before Miles chooses."
 "Test the original tab in each slot, move the same tray, and help Miles choose which thing the tab should mark."
 {"finish-tray" #("finish-tray" "The original tab travels with the tray to the side.") "finish-place" #("finish-place" "The original tab marks the empty first place.")}
 #(
 (Beat "ask-miles" "ask-miles" miles.id
 "Miles manages the Cress Print Room on Fern Road. A plain small tab belongs to the room and normally stays at the staff Type Drawer. ‘I want to find a tray quickly when it is moved, but I also want to know where it belongs when the place is empty,’ he says. He proposes a practice outside where everyone can watch the same tray and tab move."
 "Miles wants to compare marking a tray with marking its empty place." :pattern "ask ?thing about the tab")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says a tab must point to the place where it was first seen. Beth asks what happens if the object beside it moves. ‘Then it still points to the place,’ he says, ‘doesn't it?’ Miles says that depends on where they put the tab. He asks Ewan to watch the real tab, not just remember which tray started on the left."
 "Ewan expects the tab to keep pointing to its first place." :after #("ask-miles") :pattern "ask ?thing about the place")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth offers two separate practice trays and a board with two places. Each tray has a different loose practice piece so the group can tell them apart without treating the pieces as type. One tray can be moved to a side place. ‘I can try to find the moved tray, or I can try to find the empty place,’ Beth says. ‘Those may not be the same job.’"
 "Beth offers two different trays and will test two different ways to look." :after #("ask-ewan") :pattern "ask ?thing about the trays")
 (Beat "ask-access" "ask-access" miles.id
 "Miles explains that the print room and its Type Drawer are for staff. The index tab belongs to the room. He may take, shift or lend it; Ewan may not take it. Miles will bring the actual tab out himself for this practice and will stay responsible for it. The visitor and family do not need to enter the staff room."
 "Miles will bring the actual room tab outside under his care." :after #("ask-beth") :pattern "ask ?thing about the drawer")
 (Beat "bring" "bring" miles.id
 "Miles goes to the staff drawer and brings its actual small tan card tab outside. Beth sets her board and two trays on the separate table, clear of the walking path. The first practice piece stays in the first tray and the second piece stays in the other tray. The tab lies on the table for inspection; it has not been placed in either slot yet."
 "The original tab and both practice trays are outside on the table." :after #("ask-access") :pattern "bring the tab outside with ?thing" :reveal #(#(table road.id) #(board table) #(first board) #(second board) #(side table) #(tray first) #(other second) #(first-piece tray) #(second-piece other) #(tray-slot tray) #(fixed-slot first) #(card table) #(tab.id table)))
 (Beat "inspect-tab" "inspect-tab" beth.id
 "Beth looks at both plain faces of the actual room tab. It has no written tray name or arrow. ‘Then the place we put it will have to carry the meaning,’ she says. Ewan agrees that he cannot read a destination from this blank card. Miles keeps it on the table while they inspect the two possible slots."
 "The original tab has plain faces and no written destination." :after #("bring") :pattern "inspect the original tab with ?thing")
 (Beat "inspect-slots" "inspect-slots" ewan.id
 "Ewan points first to a slot on the first tray, then to a separate fixed slot beside its place on the board. ‘They are close together now,’ he says. Beth points out that one is part of the tray while the other stays with the board. Miles says they should fit the actual tab to each slot before relying on either one."
 "One slot moves with the tray and the other belongs to the board." :after #("inspect-tab") :pattern "inspect both slots with ?thing")
 (Beat "fit-tray" "fit-tray" miles.id
 "Miles places the actual tab in the tray slot. It stands there while the first tray remains at its starting place. Beth can inspect the tab on that tray and the empty fixed slot beside it. Ewan says this does not yet show where the tab will be after the tray moves. Miles agrees to leave the trial and the movement as separate steps."
 "The original tab stands in the first tray slot." :after #("inspect-slots") :pattern "fit the tab to the tray with ?thing" :reveal #(#(tab.id tray-slot)))
 (Beat "fit-fixed" "fit-fixed" miles.id
 "Miles lifts the same tab out of the tray slot and fits it into the fixed slot on the board. It stands beside the first place. The tray itself has not moved. Beth sees the tray slot is now empty; the original card, not a copy, is in the fixed slot. They can look at this position before returning it to the table."
 "The same tab stands in the fixed slot beside the first place." :after #("fit-tray") :pattern "fit the tab to the fixed slot with ?thing" :reveal #(#(tab.id fixed-slot)))
 (Beat "check-slots" "check-slots" beth.id
 "Beth checks that the tab stood in each of the two actual slots. She does not claim it would fit every drawer or tray. Miles lifts the tab from the fixed slot and sets it on the table. Ewan points to the two now-empty slots and agrees that a fit check is different from a movement check. Both trays remain in their starting places."
 "Both slots fit the original tab; the tab is back on the table." :after #("fit-fixed") :pattern "finish the slot checks with ?thing" :reveal #(#(tab.id table)))
 (Beat "put-moving" "put-moving" miles.id
 "Miles returns the tab to the first tray's own slot. Ewan checks that the first practice piece is still in that tray and that the other tray and piece remain in the second place. Beth stands where she can see both the board and side place. ‘I'll follow the tab when you move it,’ she says. The first tray has not yet left its place."
 "The tab is in the moving tray slot before the movement." :after #("check-slots") :pattern "set the moving tab with ?thing" :reveal #(#(tab.id tray-slot)))
 (Beat "test-moving" "test-moving" miles.id
 "Miles moves the first tray to the side place, carrying its first practice piece and the tab in its slot. The first place on the board is now empty; the other tray and its own piece have not moved. Beth points to the tab on the tray at the side. Ewan says, ‘It came away with the tray. It does not point to the empty place now.’"
 "The tab traveled to the side with the first tray." :after #("put-moving") :pattern "move the marked tray with ?thing" :reveal #(#(tray side)))
 (Beat "clear-moving" "clear-moving" beth.id
 "Beth points to the actual empty first place and then to the tab on the actual tray at the side. The tab helps her find that tray, but it is no longer beside the empty place. Miles brings the tray back to the first place, removes the tab from its slot, and returns the tab to the table. The two practice pieces stay in their own trays."
 "The traveling tab found the tray; the first place did not have that tab." :after #("test-moving") :pattern "clear the moving trial with ?thing" :reveal #(#(tray first) #(tab.id table)))
 (Beat "put-fixed" "put-fixed" miles.id
 "Miles puts the original tab into the fixed slot beside the first place. Beth puts a separate blank card on the first tray to make that tray easy to follow during this trial. The card does not replace or copy the original tab. Ewan checks that the tab is on the board, the card is on the tray, and both trays are still in their starting places."
 "The original tab is fixed beside the first place and the card is on the first tray." :after #("clear-moving") :pattern "set the fixed tab with ?thing" :reveal #(#(tab.id fixed-slot) #(card tray)))
 (Beat "test-fixed" "test-fixed" miles.id
 "Miles moves the same first tray to the side again, with its own practice piece and Beth's separate card. The original tab stays in the fixed slot on the board, beside the now-empty first place. Ewan follows the card to the tray and points to the tab at the empty place. ‘The tab did stay when its slot stayed,’ he says. Beth agrees that both marks have different jobs."
 "The original tab stayed at the empty place while the card traveled with the tray." :after #("put-fixed") :pattern "move the tray from the fixed tab with ?thing" :reveal #(#(tray side)))
 (Beat "compare" "compare" beth.id
 "Beth checks the actual board, tab, card, and moved tray. In the first trial, the original tab traveled and showed her the tray; in the second, it stayed and showed her the empty place. Neither result says what is printed on a type face. Ewan changes his first idea: ‘The tab tells me where it is placed, so I need to know which job we gave it.’ Miles agrees."
 "Beth compared the two movements and Ewan revised his first idea." :after #("test-fixed") :pattern "compare the two tab jobs with ?thing")
 (Beat "restore" "restore" miles.id
 "Miles returns the first tray and its practice piece to the first place. He lifts the original tab from the fixed slot and returns it to the table. Beth lifts her separate card from the tray and sets it beside the tab. The second tray has stayed in the second place throughout. The group can inspect this common starting state before Miles chooses the finished arrangement."
 "Both trials are cleared, and Miles can choose a job for the tab." :after #("compare") :pattern "clear the fixed trial with ?thing" :reveal #(#(tray first) #(tab.id table) #(card table)))
 (Beat "choose-tray" "choose-tray" miles.id
 "Miles chooses to use the original tab to identify the moving tray. Beth says she wants to take that tray to the side for a little more practice. Miles agrees to keep the real tab with it while they stay outside together. The original tab and the separate card remain on the table until he places them; the tray remains in the first place."
 "Miles chose a traveling tab but has not yet set the final position." :after #("restore") :group "choice" :pattern "choose the traveling tab with ?thing")
 (Beat "move-chosen-tray" "move-chosen-tray" miles.id
 "Miles puts the actual room tab in the first tray's slot and moves that tray to the side with its own practice piece. The fixed first place is left empty, and Beth's separate card stays on the table. Beth finds the tray by following the tab. Ewan can inspect the original tab and both trays before a note is written."
 "The tab is at the side on the first tray; its first place is empty." :after #("choose-tray") :pattern "set the traveling finish with ?thing" :reveal #(#(tab.id tray-slot) #(tray side)))
 (Beat "finish-tray" "finish-tray" beth.id
 "Beth writes TAB TRAVELS WITH THE FIRST TRAY on a note beside the board. Miles reads it and agrees that the tab identifies the tray here, while the empty place does not have that tab. The first tray, its piece, and the actual tab remain together at the side; the second tray and its piece remain at the board. Miles will return the room tab to its drawer after this outside practice."
 "The original tab remains on the tray during the outside practice." :after #("move-chosen-tray") :pattern "finish the traveling tab plan with ?thing" :reveal #(#(note-a table)))
 (Beat "choose-place" "choose-place" miles.id
 "Miles chooses to use the original tab to mark the empty first place. Beth says her separate card can travel on the first tray so she can still find it at the side. Miles accepts that arrangement for this outside practice. The tab and card remain on the table until he places them; both trays are still in their starting places."
 "Miles chose the fixed tab but has not yet set the final position." :after #("restore") :group "choice" :pattern "choose the fixed tab with ?thing")
 (Beat "move-chosen-place" "move-chosen-place" miles.id
 "Miles puts the room's actual tab in the fixed slot beside the first place. Beth puts her separate card on the first tray. Miles moves that tray and its practice piece to the side. The original tab stays by the empty place while the card moves with the tray. Ewan can inspect both marks and their holders before a note is written."
 "The original tab marks the empty first place; the card travels on the tray." :after #("choose-place") :pattern "set the fixed finish with ?thing" :reveal #(#(tab.id fixed-slot) #(card tray) #(tray side)))
 (Beat "finish-place" "finish-place" beth.id
 "Beth writes TAB MARKS THE EMPTY FIRST PLACE on a note beside the board. Miles reads it and agrees that the card, not the original tab, now travels with the tray. The original tab stays at the fixed slot while the first tray and its piece remain at the side. The second tray and its piece remain in the second place. Miles will return the room tab to its drawer after this outside practice."
 "The original tab remains at the empty place during the outside practice." :after #("move-chosen-place") :pattern "finish the fixed tab plan with ?thing" :reveal #(#(note-b table)))
 (Beat "ask-owner-late" "ask-owner-late" miles.id
 "Miles says the small tab belongs to the print room and normally stays at its staff Type Drawer. He brought this original tab outside himself and remains responsible for returning it. He can lend or shift it, but has not offered it to the visitor. Beth's practice card is a separate object and is not the room tab."
 "Miles retains responsibility for the original tab." :after #("bring") :pattern "ask ?thing about the tab owner")
 (Beat "ask-first-late" "ask-first-late" ewan.id
 "Ewan remembers that he first expected the tab to point to its starting place. He saw the original tab travel when it was in the tray slot, and stay when it was in the fixed slot. ‘I changed my mind after watching the actual tray move,’ he says. The tab itself has no written direction."
 "Ewan recalls changing his first idea after the two movements." :after #("compare") :pattern "ask ?thing about the first idea")
 (Beat "ask-pieces-late" "ask-pieces-late" beth.id
 "Beth says the first practice piece has stayed in the first tray and the second has stayed in the other tray. The trays were moved to test where the markers went; no one exchanged the practice pieces or treated them as type. Beth can follow the distinct first tray whether it is on the board or at the side."
 "Beth distinguishes the two trays and their own pieces." :after #("compare") :pattern "ask ?thing about the practice pieces")
 ) :rooms [road.id room.id drawer.id] :cast {miles.id road.id beth.id road.id ewan.id road.id}
 :props {tab.id drawer.id table None board None first None second None side None tray None other None tray-slot None fixed-slot None first-piece None second-piece None card None note-a None note-b None}
 :local {table (Entity "feature" "outside work table" #("table" "work table") "The work table on Fern Road.") board (Entity "feature" "practice place board" #("board" "place board") "Beth's board has a first place and a second place.") first (Entity "feature" "first board place" #("first place") "The first tray starts here; a fixed slot is beside it.") second (Entity "feature" "second board place" #("second place") "The other tray stays here.") side (Entity "feature" "side work place" #("side place") "A separate place on the table for the moved tray.") tray (Entity "feature" "first practice tray" #("first tray" "moving tray") "The first tray has its own slot and its own practice piece.") other (Entity "feature" "second practice tray" #("second tray" "other tray") "The other tray keeps its own separate practice piece.") tray-slot (Entity "feature" "first tray slot" #("tray slot") "A slot on the first tray; it moves with that tray.") fixed-slot (Entity "feature" "fixed board slot" #("fixed slot") "A slot beside the first place; it stays with the board.") first-piece (Entity "item" "first practice piece" #("first piece") "The piece that belongs to the first practice tray.") second-piece (Entity "item" "second practice piece" #("second piece") "The piece that belongs to the second practice tray.") card (Entity "item" "Beth's separate practice card" #("practice card" "card") "A separate blank card Beth can use to mark the moving tray.") note-a (Entity "item" "traveling tab note" #("traveling note") "TAB TRAVELS WITH THE FIRST TRAY.") note-b (Entity "item" "fixed tab note" #("fixed note") "TAB MARKS THE EMPTY FIRST PLACE.")}
 :fixtures [tab.id table board first second side tray other tray-slot fixed-slot first-piece second-piece card note-a note-b] :open-holders {table "on" board "on" first "on" second "on" side "on" tray "on" other "on" tray-slot "in" fixed-slot "in"} :aliases {miles.id #("miles") beth.id #("beth") ewan.id #("ewan") tab.id #("index tab" "tab")} :answers {"tab" tab-answer "check" check-answer "plan" plan-answer "where is the tab" (fn [w] (at-item w tab.id))} :village v))
(defclass IndexPlace [base]
 (defn before-travel [self target]
  (when (in target #(room.id drawer.id)) (raise (RuleError "The print room and drawer are for staff. Miles is working outside.")))
  (.before-travel (super) target)))
(setv story-type IndexPlace entry-room road.id anchor-facts #("cress-print-room-type-drawer-index-tab" "cress-print-room-type-drawer" "cress-print-room" "fern-road" "miles-knox" "beth-knox" "ewan-knox"))
(setv common #("ask miles about the tab" "ask ewan about the place" "ask beth about the trays" "ask miles about the drawer" "bring the tab outside with miles" "inspect the original tab with beth" "inspect both slots with ewan" "fit the tab to the tray with miles" "fit the tab to the fixed slot with miles" "finish the slot checks with beth" "set the moving tab with miles" "move the marked tray with miles" "clear the moving trial with beth" "set the fixed tab with miles" "move the tray from the fixed tab with miles" "compare the two tab jobs with beth" "clear the fixed trial with miles"))
(setv walkthroughs {"finish-tray" (+ common #("choose the traveling tab with miles" "set the traveling finish with miles" "finish the traveling tab plan with beth")) "finish-place" (+ common #("choose the fixed tab with miles" "set the fixed finish with miles" "finish the fixed tab plan with beth"))})
(setv optional-walkthroughs {"finish-tray" (+ common #("ask miles about the tab owner" "ask ewan about the first idea" "ask beth about the practice pieces" "choose the traveling tab with miles" "set the traveling finish with miles" "finish the traveling tab plan with beth"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
