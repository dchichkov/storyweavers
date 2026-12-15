"A clock-room count can be read without moving the keys."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) room (v.fact "hazelcross-clock-room") road (v.one room.id "street") shelf (v.fact "hazelcross-clock-room-key-shelf") slip (v.fact "hazelcross-clock-room-key-shelf-stock-slip") huw (v.fact "huw-lang") pio (v.fact "pio-kish") rosa (v.fact "rosa-dale")
 board "clock-key-board" row "clock-key-row" eight "clock-key-eight" last "clock-key-last" label "clock-key-label" top "clock-key-top" side "clock-key-side" top-note "clock-key-top-note" side-note "clock-key-side-note" count-note "clock-key-count-note")
(assert (= "staff" (get room.fields "access")))
(assert (= "staff" (get shelf.fields "access")))
(assert (room.allowed? "manage" huw.id))
(assert (= room.id (slip.one "owner")))
(assert (= shelf.id (slip.one "kept-at")))
(assert (= 9 (get slip.fields "count")))
(assert (slip.allowed? "shift" huw.id))
(assert (not (slip.allowed? "take" pio.id)))
(defn count-answer [w] (cond (in "check-nine" w.story) "Huw checked eight keys in the row and one separately marked key: nine items, matching the staff stock slip." (in "ask-slip" w.story) "The staff stock slip records nine items; Huw has not yet checked that count against the row." True "Huw has not yet read or checked the staff stock slip."))
(defn label-answer [w] (cond (in "finish-top" w.story) "The count label is above the row on the board; Pio read it without moving the keys." (in "finish-side" w.story) "The count label is beside the row on the board; Pio read it without moving the keys." (in "choose-top" w.story) "Huw placed the label above the row; Pio's final reading remains." (in "choose-side" w.story) "Huw placed the label beside the row; Pio's final reading remains." True "Huw has not yet chosen a final place for the count label."))
(defn test-answer [w] (cond (in "test-side" w.story) "Pio read the same count label at both the top and side places without touching the keys." (in "test-top" w.story) "Pio read the label at the top place; the side place has not yet been tested." True "Pio has not yet tested either proposed label place."))
(setv story-type (connected-story "Nine Where They Belong" road.id
 "Huw is checking the Key Shelf in the staff Clock Room. Its stock slip records nine items, but a count label on a separate demonstration board is partly hidden by a row of keys. Huw asks Pio and Rosa to help make the checked count readable without opening the staff room or asking anyone to move a key."
 "Compare the actual count with the stock slip, test two label positions, and leave one that Pio can read."
 {"finish-top" #("finish-top" "The count label is above the row and Pio can read it.") "finish-side" #("finish-side" "The count label is beside the row and Pio can read it.")}
 #(
 (Beat "ask-huw" "ask-huw" huw.id
 (+ "Huw manages the Clock Room at " (get room.fields "address") ". The Key Shelf is inside the staff room, and he will check it himself. ‘The stock slip has a count, but the label on my separate demonstration board is hidden by the row,’ he says. He can bring that board outside to the public side so Pio can try reading it without entering the staff room.")
 "Huw will check the staff shelf and bring a separate board outside." :pattern "ask ?thing about the keys")
 (Beat "ask-pio" "ask-pio" pio.id
 "Pio says he wants to read the count while the row stays where it is. ‘If I have to shift a key before I can see the number, I might not put it back in the same place,’ he says. Rosa offers to watch the row while Huw moves only the label. They agree that this is a reading check, not permission to take or use the keys."
 "Pio will read the label without moving a key; Rosa will watch the row." :after #("ask-huw") :pattern "ask ?thing about the label")
 (Beat "ask-slip" "ask-slip" huw.id
 "Huw goes inside and reads the staff stock slip: nine items. The slip belongs to the Clock Room and stays at the Key Shelf. Huw may move it for work; Pio may not take it. Huw comes back outside and tells Pio the number, but says the record still needs checking against the actual row. A written nine is not itself proof that nine items are there."
 "The staff stock slip says nine; the row has not yet been checked." :after #("ask-pio") :pattern "ask ?thing about the stock slip")
 (Beat "bring-board" "bring-board" huw.id
 "Huw brings a separate demonstration board to the public side. It holds a row of eight keys and one separately marked key, with a small count label partly hidden behind the row. He places the board on a table clear of the staff door. Pio and Rosa stay outside; the real stock slip remains on the staff shelf. Huw asks them to look before anyone moves the label."
 "A separate board holds the row and partly hidden label outside the staff room." :after #("ask-slip") :pattern "bring the count board with ?thing" :reveal #(#(board road.id) #(row board) #(eight row) #(last row) #(label row)))
 (Beat "check-nine" "check-nine" huw.id
 "Huw points to the eight keys in the row and the one separately marked key, counting each once while Rosa follows from the side. Pio repeats eight and one: nine items. Huw confirms that matches the number he read on the staff stock slip. The keys remain in their places. Rosa asks whether the count identifies what any particular key opens; Huw says it does not."
 "Eight keys and one marked key make nine, matching the staff slip." :after #("bring-board") :pattern "check the nine items with ?thing" :reveal #(#(count-note board)))
 (Beat "check-hidden" "check-hidden" pio.id
 "Pio looks at the label from his standing place without reaching into the row. The keys hide part of the written number, so he cannot read the whole label from there. He says so rather than guessing the part he cannot see. Huw offers to move the separate label above or beside the row. Rosa confirms the keys should remain where Huw counted them during both tests."
 "The label is partly hidden from Pio's place while the keys remain in the row." :after #("check-nine") :pattern "check the hidden label with ?thing")
 (Beat "prepare-places" "prepare-places" rosa.id
 "Rosa points to two clear places on the board: a top place above the row and a side place beside it. Neither covers a key or reaches into the walking route. Huw says he can place the same count label at each without shifting the row. Pio agrees to stand in the same place and read the number at each position, so the tests compare the label positions rather than his memory."
 "The top and side places are clear and can be tested with the same label." :after #("check-hidden") :pattern "prepare the label places with ?thing" :reveal #(#(top board) #(side board)))
 (Beat "test-top" "test-top" huw.id
 "Huw moves the actual count label from behind the row to the top place. Pio reads NINE from his standing place without touching the board or the keys. Rosa checks that both the eight-key group and the marked key remain in the row. Huw asks Pio to remember what he saw, not to assume the side place will also work before trying it."
 "Pio reads the actual label at the top place without moving the keys." :after #("prepare-places") :pattern "test the top place with ?thing" :reveal #(#(label top)))
 (Beat "test-side" "test-side" huw.id
 "Huw moves the same label to the side place. Pio reads NINE again from the same standing place. Rosa checks the row and marked key are still where they were counted. Pio says both places work for him here; he is not claiming a reader at every other angle would have the same view. The label remains at the side place while they discuss the choice."
 "Pio reads the actual label at the side place; the keys stay in the row." :after #("test-top") :pattern "test the side place with ?thing" :reveal #(#(label side)))
 (Beat "discuss-choice" "discuss-choice" pio.id
 "Pio compares the two actual tests: the top label was clear above the row, and the side label was clear beside it. Rosa prefers that the label not cover the separately marked key. Huw says both tested positions leave that key visible. They can choose either for this board, then Pio will read the final label once more while Rosa checks the row."
 "Both tested places make the count readable without covering the marked key." :after #("test-side") :pattern "discuss the label with ?thing")
 (Beat "choose-top" "choose-top" huw.id
 "Huw chooses the top place and returns the count label above the row. Rosa checks the eight-key group and the marked key are still in the same row. Huw writes a separate note saying TOP, COUNT NINE and puts it on the board. The stock slip remains inside the staff shelf. Pio is ready to read the actual label once more from his place."
 "The count label is at the top place, with the row unchanged." :after #("discuss-choice") :group "choice" :pattern "choose the top label with ?thing" :reveal #(#(label top) #(top-note board)))
 (Beat "finish-top" "finish-top" pio.id
 "Pio reads NINE from the actual top label without touching a key. Rosa confirms the eight-key group and marked key are still in their row. Huw compares the count with the number he read on the staff slip and leaves the label above the row. The board and note show the checked arrangement; the staff room and its slip remain closed to visitors."
 "Pio reads the top label and the row still contains the checked nine items." :after #("choose-top") :group "ending" :pattern "finish the top label with ?thing")
 (Beat "choose-side" "choose-side" huw.id
 "Huw chooses the side place and leaves the count label beside the row. Rosa checks the eight-key group and the marked key are still in the same row. Huw writes a separate note saying SIDE, COUNT NINE and puts it on the board. The stock slip remains inside the staff shelf. Pio is ready to read the actual label once more from his place."
 "The count label is at the side place, with the row unchanged." :after #("discuss-choice") :group "choice" :pattern "choose the side label with ?thing" :reveal #(#(label side) #(side-note board)))
 (Beat "finish-side" "finish-side" pio.id
 "Pio reads NINE from the actual side label without touching a key. Rosa confirms the eight-key group and marked key are still in their row. Huw compares the count with the number he read on the staff slip and leaves the label beside the row. The board and note show the checked arrangement; the staff room and its slip remain closed to visitors."
 "Pio reads the side label and the row still contains the checked nine items." :after #("choose-side") :group "ending" :pattern "finish the side label with ?thing")
 (Beat "ask-access" "ask-access" huw.id
 "Huw explains that the Clock Room and Key Shelf are staff spaces. His agreement to show a separate board on the public side does not let a visitor enter either room or take the stock slip. Pio can ask questions and read the board outside. Rosa says a clear demonstration does not need to turn staff access into a loan. Huw keeps the staff door closed between his own checks."
 "The demonstration is outside; the staff room and stock slip remain under Huw's care." :after #("ask-huw") :pattern "ask ?thing about access")
 (Beat "ask-count" "ask-count" rosa.id
 "Rosa describes the count Huw checked: eight in the row and one separately marked key, making nine. The checked number matches what Huw read from the stock slip. She says the result is a count of the items on this board, not a claim about what a particular key opens or permission to take one. The keys stay in the row while Huw moves only the label."
 "Rosa reports the checked nine without assigning a use to an individual key." :after #("check-nine") :pattern "ask ?thing about the count")
 (Beat "ask-view" "ask-view" pio.id
 "Pio describes his reading place beside the board. From there the row partly covered the first label position, so he asked Huw to move the label instead of reaching through the keys. He uses that same place for the top and side tests. A clear result is about this reader and this board; another viewing place would need its own check."
 "Pio uses the same reading place for both label tests." :after #("check-hidden") :pattern "ask ?thing about the view")
 (Beat "ask-places" "ask-places" rosa.id
 "Rosa points to the two places above and beside the row. Both leave the separately marked key visible and do not reach beyond the board into the walking route. Huw is the person moving the label; Pio is the reader. Rosa will watch the row while they work, so a successful reading will not depend on quietly moving a key out of the way."
 "The proposed places leave the marked key and walking route clear." :after #("prepare-places") :pattern "ask ?thing about the places")
 (Beat "ask-top" "ask-top" pio.id
 "Pio reports the top-place test: he read NINE with the label above the row. That observation remains true even if Huw later puts the label somewhere else. Pio does not claim he can read every label from every direction. Rosa says the top test did not require shifting a key, and Huw can compare the two tests without moving a key."
 "Pio read the label at the top place during that test." :after #("test-top") :pattern "ask ?thing about the top test")
 (Beat "ask-side" "ask-side" rosa.id
 "Rosa reports the side-place test: Pio read NINE with the label beside the row, and she saw the keys stay where Huw counted them. This describes that test even if Huw later selects the top position. The visible count says how many items were checked; it does not give a visitor permission to take one or tell them which lock it fits."
 "The side test gave a readable count without moving the keys." :after #("test-side") :pattern "ask ?thing about the side test")
 (Beat "ask-choice" "ask-choice" huw.id
 "Huw says the final note should name whichever label place he chooses and the nine-item count that was checked. The note will sit on the separate board, not replace or change the staff stock slip. Pio will read the label again after the choice, and Rosa will check the row. Both the top and side tests left the marked key visible."
 "The final note will record the selected place and checked count." :after #("discuss-choice") :pattern "ask ?thing about the final note")
 ) :rooms [road.id room.id shelf.id] :closed [room.id shelf.id] :cast {huw.id road.id pio.id road.id rosa.id road.id} :props {slip.id shelf.id board None row None eight None last None label None top None side None top-note None side-note None count-note None}
 :local {board (Entity "feature" "key count board" #("board") "A separate board Huw can bring outside to demonstrate the count.") row (Entity "feature" "key row" #("row") "A row containing eight keys and one separately marked key.") eight (Entity "feature" "eight key group" #("eight keys") "Eight keys kept together in the row for the count.") last (Entity "item" "marked key" #("marked key") "One separately marked key in the row; the count does not say what it opens.") label (Entity "item" "count label" #("label") "A separate label reading NINE, movable by Huw to a checked place.") top (Entity "feature" "top label place" #("top place") "A place above the row tested by Pio.") side (Entity "feature" "side label place" #("side place") "A place beside the row tested by Pio.") top-note (Entity "item" "top arrangement note" #("top note") "TOP, COUNT NINE; Pio read the label without moving a key.") side-note (Entity "item" "side arrangement note" #("side note") "SIDE, COUNT NINE; Pio read the label without moving a key.") count-note (Entity "item" "checked count note" #("count note") "Eight keys and one marked key: nine items, matching Huw's reading of the slip.")}
 :fixtures [slip.id board row eight last label top side top-note side-note count-note] :open-holders {board "on" row "on" top "on" side "on"} :aliases {huw.id #("huw") pio.id #("pio") rosa.id #("rosa") slip.id #("stock slip")} :answers {"count" count-answer "label" label-answer "tests" test-answer "where is the label" (fn [w] (at-item w label)) "where is the marked key" (fn [w] (at-item w last)) "where is the stock slip" (fn [w] (at-item w slip.id))} :village v))
(setv entry-room road.id anchor-facts #("hazelcross-clock-room" "hazelcross-clock-room-key-shelf" "hazelcross-clock-room-key-shelf-stock-slip" "huw-lang" "pio-kish" "rosa-dale" "clock-lane"))
(setv walkthroughs {"finish-top" #("ask huw about the keys" "ask pio about the label" "ask huw about the stock slip" "bring the count board with huw" "check the nine items with huw" "check the hidden label with pio" "prepare the label places with rosa" "test the top place with huw" "test the side place with huw" "discuss the label with pio" "choose the top label with huw" "finish the top label with pio") "finish-side" #("ask huw about the keys" "ask pio about the label" "ask huw about the stock slip" "bring the count board with huw" "check the nine items with huw" "check the hidden label with pio" "prepare the label places with rosa" "test the top place with huw" "test the side place with huw" "discuss the label with pio" "choose the side label with huw" "finish the side label with pio")})
(setv optional-walkthroughs {"finish-side" #("ask huw about the keys" "ask huw about access" "ask pio about the label" "ask huw about the stock slip" "bring the count board with huw" "check the nine items with huw" "ask rosa about the count" "check the hidden label with pio" "ask pio about the view" "prepare the label places with rosa" "ask rosa about the places" "test the top place with huw" "ask pio about the top test" "test the side place with huw" "ask rosa about the side test" "discuss the label with pio" "ask huw about the final note" "choose the side label with huw" "finish the side label with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
