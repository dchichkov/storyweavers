"The Arrow on the Other Sheet"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) cord (v.fact "cress-print-room-drying-cord") room (v.one cord.id "building") street (v.one room.id "street") miles (v.one room.id "stewards") ewan (v.fact "ewan-knox") beth (v.fact "beth-knox") marker (v.fact "cress-print-room-drying-cord-location-marker") original "print-transfer-original" ink "print-transfer-ink" portion "print-transfer-portion" copy "print-transfer-copy" copied "print-transfer-copied-arrow" sample "print-transfer-sample" test-mark "print-transfer-test-mark" tray "print-transfer-tray" note "print-transfer-note")
(assert (= "staff" (get room.fields "access") (get cord.fields "access")))
(assert (room.allowed? "manage" miles.id))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= cord.id (get (v.initial-placement marker.id) 0)))
(assert (marker.allowed? "shift" miles.id))
(defn result-answer [w] (cond (in "finish-dry" w.story) "Miles hung the original right-pointing arrow at the staff Drying Cord to dry; Ewan kept the spare sheet blank." (in "finish-transfer" w.story) "Ewan kept the transferred left-pointing arrow; Miles kept the original, now lighter where ink transferred." True "The group has not chosen what to do with the wet arrow print."))
(defn test-answer [w] (if (in "test-ink" w.story) "A separate fresh test mark left ink on a second sheet when pressed; the original arrow print was not touched in that test." "The separate ink test has not yet been made."))
(defn access-answer [w] "Cress Print Room and its Drying Cord are for staff. Miles can carry the separate print inside; Ewan and the visitor stay outside.")
(setv story-type (connected-story "The Arrow on the Other Sheet" street.id
 "Outside the staff Cress Print Room, Miles has a fresh arrow print that points right when its ink side faces the reader. Ewan wants to know what happens if a blank sheet touches the wet ink. Beth suggests a separate test first. They can then preserve the original for drying, or deliberately make one transferred print and compare the two arrows."
 "Test wet ink on separate paper, then choose whether to dry the original or make a transfer."
 {"finish-dry" #("finish-dry" "Miles hangs the original print to dry; the spare sheet remains blank.") "finish-transfer" #("finish-transfer" "Ewan keeps the transferred arrow and Miles keeps the lighter original.")}
 #((Beat "ask-miles" "ask-miles" miles.id
   "Miles manages the staff Cress Print Room. He brings a fresh print outside on a tray: a dark arrow on the page points right when its ink side faces you. ‘The ink is still wet,’ he says. ‘I can hang the page on the staff Drying Cord, or, if we agree to change it, we can press it against another sheet.’"
   "Miles offered a fresh wet arrow print and two possible uses." :pattern "ask ?thing about the print" :reveal #(#(original tray) #(ink original) #(portion ink) #(copy tray) #(sample tray) #(tray street.id) #(note street.id)))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan says he would like a copy of the arrow but does not want to change the clear original without asking. Beth says touching wet ink to paper can leave a mark on the second sheet. Ewan asks to see a separate test before they decide whether to press the actual print."
   "Ewan wants to compare preserving the original with making a transfer." :pattern "ask ?thing about the arrow" :after #("ask-miles"))
   (Beat "ask-beth" "ask-beth" beth.id
   "Beth points to a separate small test mark made with the same fresh ink and a blank scrap. They can touch those together and pull them apart without changing the original arrow. Miles asks Ewan to keep the blank final sheet separate from the scrap so the test and the chosen result cannot be confused."
   "Beth offered a separate fresh-ink test before touching the original print." :pattern "ask ?thing about the test" :after #("ask-ewan"))
   (Beat "check-print" "check-print" ewan.id
   "Ewan looks at the actual print without touching its ink. With the marked side facing him, the arrow points right. Miles asks him to name the blank sheet too: it is separate and has no arrow yet. Beth leaves the original on the tray while she prepares the small test."
   "Ewan identified the original right-pointing arrow and the blank final sheet." :pattern "check the arrow print with ?thing" :after #("ask-beth"))
   (Beat "test-ink" "test-ink" beth.id
   "Beth presses the blank scrap against the separate fresh test mark and lifts it. Some ink appears on the scrap, and the test mark is lighter where it touched. Ewan sees that contact changed both pieces in this test. The original arrow print and final blank sheet have not touched each other."
   "The separate test left ink on a scrap and changed the test mark." :pattern "test the fresh ink with ?thing" :after #("check-print") :reveal #(#(test-mark sample)))
   (Beat "check-sides" "check-sides" ewan.id
   "Ewan points to the ink side of the original and the clean face of the final sheet. Beth says that if those faces meet, any transfer will be viewed from the ink side of the other sheet after the sheets are separated. Ewan wants to compare the arrow directions after an actual transfer rather than predict an unseen result."
   "Ewan identified which faces would meet in a transfer." :pattern "check the two faces with ?thing" :after #("test-ink"))
   (Beat "compare-plans" "compare-plans" miles.id
   "Miles compares the plans. He can take the untouched wet original inside to the staff Drying Cord while Ewan keeps the other sheet blank. Or, with agreement, they can press the blank sheet to the wet arrow and make a transferred mark, knowing the original may become lighter. The test does not promise a perfect copy."
   "Miles compared preserving the original with deliberately making a transfer." :pattern "compare the print plans with ?thing" :after #("check-sides"))
   (Beat "choose-dry" "choose-dry" ewan.id
   "Ewan chooses to keep the original dark and let it dry. Beth agrees because they have not pressed the final sheet onto it. Miles says he will carry the tray into the staff room and hang the print himself; Ewan and the visitor can wait outside. The spare sheet stays with Ewan."
   "Ewan chose to preserve the original and keep the spare sheet blank." :pattern "choose the dry original with ?thing" :after #("compare-plans") :group "plan" :reveal #(#(copy ewan.id)))
   (Beat "prepare-dry" "prepare-dry" miles.id
   "Miles clears space on the tray around the wet original. He checks that its marked face does not touch the tray or another sheet, and Ewan checks that his spare sheet remains blank. Miles writes ‘original arrow, drying’ on the separate note before taking the tray in."
   "Miles prepared the untouched wet original for a trip to the Drying Cord." :pattern "prepare the print for drying with ?thing" :after #("choose-dry") :reveal #(#(note ewan.id)))
   (Beat "hang-original" "hang-original" miles.id
   "Miles carries the tray into Cress Print Room and hangs the original by its clear edge on the staff Drying Cord. He leaves space around the wet face and returns outside to tell Ewan where it is. The cord location marker stays at its place. The original is drying, not yet claimed to be dry."
   "Miles hung the untouched original at the staff Drying Cord." :pattern "hang the original with ?thing" :after #("prepare-dry") :reveal #(#(original cord.id)))
   (Beat "check-dry-plan" "check-dry-plan" ewan.id
   "Ewan checks his blank sheet and the note: the original at the cord points right and is still drying. He has not made a transferred copy. Beth asks whether the blank sheet proves a future print will be clear; Ewan says no. It shows only that they kept this sheet separate today."
   "Ewan checked that his spare sheet is blank and the original is still drying." :pattern "check the dry plan with ?thing" :after #("hang-original"))
   (Beat "finish-dry" "finish-dry" miles.id
   "Miles leaves the original at the staff Drying Cord and the visitor stays outside. Ewan keeps the blank spare sheet and the note. The dark original has not been pressed against the spare sheet; no transferred arrow has been made. Miles will decide about it after it dries."
   "The original remains at the cord to dry and Ewan keeps the blank spare sheet." :pattern "finish the dry print with ?thing" :after #("check-dry-plan") :group "ending")
   (Beat "choose-transfer" "choose-transfer" ewan.id
   "Ewan chooses to make one transfer. Miles agrees to use the actual wet print, and Beth repeats that its original ink may become lighter. Ewan says he wants to compare the two visible arrows rather than call the new mark an exact copy. Miles keeps control of the sheets until they are ready."
   "Ewan chose one deliberate transfer, accepting a change to the original." :pattern "choose the transfer with ?thing" :after #("compare-plans") :group "plan")
   (Beat "align-faces" "align-faces" beth.id
   "Beth places the blank sheet clean face toward the wet ink face of the original. Miles holds the tray level and Ewan checks that the paper edges meet. The faces have not yet been pressed together. Beth asks Ewan to describe what will change if they do the next step; he says some ink may move."
   "Beth aligned the clean sheet and wet ink face before pressing." :pattern "align the paper faces with ?thing" :after #("choose-transfer"))
   (Beat "press-sheets" "press-sheets" miles.id
   "Miles presses the two faces together once, then lifts the blank sheet away. Some ink has moved onto it, and the original arrow is lighter where that ink came away. He sets both sheets ink side up on the tray without pressing them again. The moved ink is now on the second sheet."
   "Miles pressed the sheets once, moving some ink to the second sheet." :pattern "press the sheets with ?thing" :after #("align-faces") :reveal #(#(portion copy) #(copied copy)))
   (Beat "compare-arrows" "compare-arrows" ewan.id
   "Ewan looks at both marked faces side by side. The original arrow points right; the transferred arrow on the other sheet points left. The original is lighter where ink moved, and the transferred mark is not as dark as the first print was. Beth writes those observations on the note without calling the transfer an exact copy."
   "Ewan compared the right-pointing original with the left-pointing transfer." :pattern "compare the two arrows with ?thing" :after #("press-sheets") :reveal #(#(note ewan.id)))
   (Beat "finish-transfer" "finish-transfer" ewan.id
   "Ewan takes the transferred sheet and the note by their clear edges. Miles keeps the lighter original on the tray for further drying. The actual moved ink is on Ewan's sheet; it was not returned to the original. The group has made one transfer, not a second unchanged original."
   "Ewan keeps the left-pointing transfer and Miles keeps the lighter original." :pattern "finish the transferred print with ?thing" :after #("compare-arrows") :group "ending" :reveal #(#(copy ewan.id) #(original miles.id)))
   (Beat "ask-room" "ask-room" miles.id
   "Miles manages Cress Print Room, which is a staff workshop. The Drying Cord is inside for staff too. He may carry the separate print there himself, but Ewan and the visitor stay on Fern Road. Bringing a tray outside does not make the workshop public."
   "Miles explained the staff workshop and outside test." :pattern "ask ?thing about the print room" :after #("ask-miles"))
   (Beat "ask-cord" "ask-cord" miles.id
   "The Drying Cord is a staff place in the print room. Its location marker belongs there and Miles can shift it, but he has no reason to move it. He can hang the separate original by a clear edge and report where it is; the visitor need not enter to check the cord."
   "Miles kept the cord marker in place and offered to hang the original himself." :pattern "ask ?thing about the drying cord" :after #("ask-miles"))
   (Beat "ask-test" "ask-test" beth.id
   "Beth points to the separate test mark and scrap. They use the same fresh ink, but the test is not the actual arrow print. The scrap shows what happened to those touched marks; the group will still check both actual sheets if Ewan chooses a transfer."
   "Beth limited the fresh-ink test to the separate mark and scrap." :pattern "ask ?thing about the scrap" :after #("test-ink"))
   (Beat "ask-ink" "ask-ink" miles.id
   "Miles says the actual arrow is just printed and its ink is still wet. He will not call it dry merely because the sheet can be carried by its edge. If Ewan chooses to preserve it, it needs space at the cord; if they press another sheet to it, they will check what actually moves."
   "Miles distinguished carrying by an edge from dry ink." :pattern "ask ?thing about the wet ink" :after #("check-print"))
   (Beat "ask-blank" "ask-blank" ewan.id
   "Ewan holds up a clear corner of the final blank sheet. He wants it to remain blank until the group decides. The separate test scrap already has ink, so he puts it back on the tray instead of confusing it with the sheet that could receive the arrow."
   "Ewan distinguished the final blank sheet from the marked test scrap." :pattern "ask ?thing about the blank sheet" :after #("test-ink"))
   (Beat "ask-change" "ask-change" beth.id
   "Beth says pressing the actual wet arrow against another sheet can move some ink. They should not promise the original will remain as dark. If they choose drying instead, the original can stay untouched while the spare sheet remains blank. Ewan can choose either plan."
   "Beth explained why a deliberate transfer changes the original." :pattern "ask ?thing about changing the print" :after #("compare-plans"))
   (Beat "ask-direction" "ask-direction" ewan.id
   "Ewan points right along the original arrow while its ink side faces him. He has not yet seen a transfer, so he will not state its direction as a result. If the group makes one, he will put the two marked sides up and compare the actual arrows."
   "Ewan identified the original direction and left the transfer direction to observation." :pattern "ask ?thing about the arrow direction" :after #("compare-plans"))
   (Beat "ask-dry" "ask-dry" miles.id
   "Miles says he can report that the original has been hung, but not that it is dry immediately. The cord location marker stays inside. Ewan can keep the spare sheet and note outside without taking the marker or entering the staff room."
   "Miles limited the drying claim to the actual place of the print." :pattern "ask ?thing about drying" :after #("compare-plans")))
 :rooms [street.id room.id cord.id] :cast {miles.id street.id ewan.id street.id beth.id street.id}
 :props {marker.id None original None ink None portion None copy None copied None sample None test-mark None tray None note None}
 :local {original (Entity "feature" "the fresh arrow print" #("original" "arrow print") "The original paper with a right-pointing wet ink arrow.") ink (Entity "feature" "the original arrow ink" #("original ink") "The arrow ink on the original; a transfer can make it lighter.") portion (Entity "feature" "the moved ink" #("moved ink") "A portion of the original ink that can move to the other sheet.") copy (Entity "feature" "the second paper sheet" #("second sheet" "blank sheet") "A separate sheet that can receive a transferred mark.") copied (Entity "feature" "the transferred arrow" #("transferred arrow") "The left-pointing mark made on the second sheet.") sample (Entity "feature" "the test scrap" #("scrap" "test scrap") "A separate scrap used for the fresh-ink test.") test-mark (Entity "feature" "the test ink on the scrap" #("test mark") "Ink transferred during the separate test.") tray (Entity "feature" "the outside print tray" #("tray") "A separate tray for handling the practice sheets outside.") note (Entity "feature" "Ewan's print note" #("note") "A note of the chosen action and checked result.")}
 :fixtures [marker.id original ink portion copy copied sample test-mark tray note] :closed [room.id cord.id] :open-holders {tray "on" original "on" ink "on" copy "on" sample "on"} :aliases {miles.id #("miles") ewan.id #("ewan") beth.id #("beth")}
 :answers {"what happened to the arrow print" result-answer "what did the ink test show" test-answer "who can enter the drying cord" access-answer} :village v))
(setv entry-room street.id anchor-facts #("cress-print-room-drying-cord" "cress-print-room-drying-cord-location-marker" "cress-print-room" "fern-road" "miles-knox" "ewan-knox" "beth-knox")
 walkthroughs {"finish-dry" #("ask miles about the print" "ask ewan about the arrow" "ask beth about the test" "check the arrow print with ewan" "test the fresh ink with beth" "check the two faces with ewan" "compare the print plans with miles" "choose the dry original with ewan" "prepare the print for drying with miles" "hang the original with miles" "check the dry plan with ewan" "finish the dry print with miles") "finish-transfer" #("ask miles about the print" "ask ewan about the arrow" "ask beth about the test" "check the arrow print with ewan" "test the fresh ink with beth" "check the two faces with ewan" "compare the print plans with miles" "choose the transfer with ewan" "align the paper faces with beth" "press the sheets with miles" "compare the two arrows with ewan" "finish the transferred print with ewan")})
(setv optional-walkthroughs {"finish-dry" #("ask miles about the print" "ask miles about the print room" "ask miles about the drying cord" "ask ewan about the arrow" "ask beth about the test" "check the arrow print with ewan" "ask miles about the wet ink" "test the fresh ink with beth" "ask beth about the scrap" "ask ewan about the blank sheet" "check the two faces with ewan" "compare the print plans with miles" "ask beth about changing the print" "ask ewan about the arrow direction" "ask miles about drying" "choose the dry original with ewan" "prepare the print for drying with miles" "hang the original with miles" "check the dry plan with ewan" "finish the dry print with miles")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
