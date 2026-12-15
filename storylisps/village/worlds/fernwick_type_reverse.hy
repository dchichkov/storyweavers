"A reader compares a type face with the mark it prints."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) drawer (v.fact "cress-print-room-type-drawer") room (v.one drawer.id "building") road (v.one room.id "street") tab (v.fact "cress-print-room-type-drawer-index-tab") miles (v.one room.id "stewards") ewan (v.fact "ewan-knox") beth (v.fact "beth-knox") table "type-reverse-table" block "type-reverse-block" block-face "type-reverse-block-face" guide "type-reverse-hand-guide" proof "type-reverse-proof" proof-face "type-reverse-proof-face" pad "type-reverse-pad" press-place "type-reverse-press-place" tray "type-reverse-tray" block-place "type-reverse-block-place" guide-note "type-reverse-guide-note" proof-note "type-reverse-proof-note" compare-note "type-reverse-compare-note" support "type-reverse-support" lift-place "type-reverse-lift-place" spare "miles-spare-two-sided-card" practice "type-reverse-support-test")
(assert (= "staff" (get room.fields "access")))
(assert (= "staff" (get drawer.fields "access")))
(assert (room.allowed? "manage" miles.id))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= room.id (tab.one "owner")))
(assert (= drawer.id (tab.one "kept-at")))
(assert (tab.allowed? "shift" miles.id))
(assert (not (tab.allowed? "take" ewan.id)))
(defn face-answer [w] (cond (and (in "press-proof" w.story) (not (in "lift-proof" w.story))) "The paper covers the type face while it is pressed; before contact its face looked reversed." (in "show-type" w.story) "The raised type face looks like a reversed F when viewed directly; the hand guide shows an ordinary reading F." (in "bring-type" w.story) "The type block is outside, but its face has not yet been turned toward the group." True "Miles has not yet brought the type block outside."))
(defn proof-answer [w] (cond (in "lift-proof" w.story) "The actual print on the separate proof reads F in the normal direction; it came from the reversed type face." (in "press-proof" w.story) "The paper is pressed on the type; the actual print has not yet been uncovered." True "The actual type print has not yet been made and uncovered."))
(defn plan-answer [w] (cond (in "finish-guide" w.story) "Beth uses the hand-drawn F as the reading guide; Miles keeps the separate printed proof for comparison." (in "finish-proof" w.story) "Beth uses the actual printed F as the reading guide; the hand-drawn F remains beside it for comparison." (in "choose-guide" w.story) "Beth chose the hand-drawn reading guide; the final check remains." (in "choose-proof" w.story) "Beth chose the printed reading guide; the final check remains." True "Beth has not yet chosen which readable sample will guide the reader."))
(setv base (connected-story "The Face and the Letter" road.id
 "Miles manages the staff Cress Print Room. Ewan expects the face of a type block to look just like the letter it prints. Miles brings a separate practice block outside with a hand-drawn reading letter. Ewan can look at the actual face, make a print, and help Beth choose a readable guide without mistaking the reversed face for the printed letter."
 "Inspect the reversed type face, lift its actual print, and choose a reading guide that Beth can check."
 {"finish-guide" #("finish-guide" "Beth uses the hand-drawn letter as the reader's guide.") "finish-proof" #("finish-proof" "Beth uses the actual printed print as the reader's guide.")}
 #(
 (Beat "ask-miles" "ask-miles" miles.id
 "Miles manages Cress Print Room at 48 Fern Road. Ewan wants to help a reader recognize the letter F and thinks the raised face on the type block must look exactly like the letter on the page. ‘We can check the actual face and what it prints,’ Miles says. Beth offers to read the result, but will not decide from a face she has not seen."
 "Miles offers an actual type-face and print check." :pattern "ask ?thing about the type")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan describes a hand-drawn F that reads normally from his side and offers to show it outside. He expects the type face used to print it to look the same when held toward him. Beth says a reader needs a letter that reads normally, while a person making a print also needs to know which surface meets the paper. Ewan agrees to compare both before choosing a guide."
 "Ewan expects the type face and the reading letter to look alike." :after #("ask-miles") :pattern "ask ?thing about the letter")
 (Beat "ask-drawer" "ask-drawer" miles.id
 "Miles explains that the print room and Type Drawer are staff places. The index tab belongs to the room and stays at the drawer; Miles may shift or lend it, but Ewan may not take it. Miles will bring one practice type block outside himself. The visitor and family can inspect and print at a separate table on Fern Road without entering the staff room."
 "Miles controls the staff drawer and keeps its index tab in place." :after #("ask-ewan") :pattern "ask ?thing about the drawer")
 (Beat "bring-type" "bring-type" miles.id
 "Miles checks the staff Type Drawer and leaves its index tab in place. He brings a separate practice block, a clean pad, a blank proof sheet, and a hand-drawn F outside. Beth sets a clean table away from the door and walking path. The type face is turned down for now; the blank proof has not touched it. Miles keeps the staff room closed to visitors."
 "The practice block and blank proof are outside; the type face is not yet shown." :after #("ask-drawer") :pattern "bring the practice type with ?thing" :reveal #(#(table road.id) #(block table) #(guide table) #(proof table) #(pad table) #(press-place table) #(tray table) #(block-place table)))
 (Beat "check-guide" "check-guide" beth.id
 "Beth reads the hand-drawn F from the normal reading side and points to its long upright and two arms. Ewan confirms that this is the direction he wants a reader to recognize. The practice type block stays face down. Beth asks Miles not to turn the block until the group can see it together; the blank proof remains separate."
 "Beth identified the normal reading F on the hand guide." :after #("bring-type") :pattern "check the reading letter with ?thing")
 (Beat "show-type" "show-type" miles.id
 "Miles turns the actual practice block so its raised face points toward the group. When read from this side it looks like a reversed F: the two arms face the other way from the hand-drawn guide. Ewan points to both and says he expected them to match. Miles leaves the block face up at its separate place for inspection; no print has been made yet."
 "The actual type face looks reversed beside the normal reading F." :after #("check-guide") :pattern "show the type face with ?thing" :reveal #(#(block block-place) #(block-face block)))
 (Beat "compare-faces" "compare-faces" ewan.id
 "Ewan compares the raised type face with the hand-drawn reading letter. One looks reversed when both face him, although both are intended for the same letter in this exercise. Beth asks whether the paper will carry the same visible direction as the type face. Miles says they should make and lift the actual print before answering."
 "Ewan sees the different direction of the type face but has not yet seen its print." :after #("show-type") :pattern "compare the two faces with ?thing")
 (Beat "ink-type" "ink-type" miles.id
 "Miles puts a small amount of ink on the raised practice type face. He keeps the hand-drawn guide and blank proof apart from the wet face. Ewan points to the face that will touch the paper. The type face still looks reversed from above; adding ink has not yet printed anything on the proof."
 "The reversed type face is inked; the proof remains blank." :after #("compare-faces") :pattern "ink the practice type with ?thing")
 (Beat "press-proof" "press-proof" ewan.id
 "Ewan places the blank proof sheet onto the inked face while Miles steadies the block. He presses once, then leaves the paper in contact. Beth can inspect the paper on the block, but the marked face is hidden between them. Miles asks Ewan not to describe the printed direction until the paper is lifted. The hand-drawn guide remains separate and dry."
 "The paper is pressed on the type; its print is still hidden." :after #("ink-type") :pattern "press the blank proof with ?thing" :reveal #(#(block press-place) #(proof block)))
 (Beat "lift-proof" "lift-proof" ewan.id
 "Ewan lifts the actual proof from the type and turns its marked side toward Beth. The print reads F in the normal direction, like the hand-drawn guide, even though the type face looked reversed when viewed directly. Beth points to the two printed arms and Ewan compares them with the hand drawing. The wet proof rests separately in the tray; the type block remains at the press place."
 "The actual print reads as a normal F after the reversed face is pressed." :after #("press-proof") :pattern "lift the printed proof with ?thing" :reveal #(#(proof tray) #(proof-face proof)))
 (Beat "check-proof" "check-proof" beth.id
 "Beth reads the actual proof without touching its wet mark. The upright and two arms face the same way as the hand-drawn F. Ewan looks back at the inked type face, which still faces the other way when seen directly. Miles says the proof and face are different views of this one print step; a reader should not be handed the bare type face as if it already read like the page."
 "Beth checked that the printed proof and hand guide read the same way." :after #("lift-proof") :pattern "check the printed letter with ?thing" :reveal #(#(compare-note table)))
 (Beat "wait-proof" "wait-proof" miles.id
 "Miles leaves the proof face up in its separate tray until the ink is dry enough to handle. Ewan keeps the hand guide away from the wet mark. Beth can still read the proof from the table. Miles says the demonstration concerns this type and one print, not every possible print or every letter. The type remains shop material under his care."
 "The proof waits separately until it can be handled." :after #("check-proof") :pattern "wait for the proof with ?thing")
 (Beat "discuss" "discuss" beth.id
 "Beth compares two samples that both read F in the normal direction: Ewan's hand-drawn guide and the actual print from the practice type. She can use either to guide a reader. The reversed type face remains with Miles as the type example, not the reader's letter. Ewan asks Beth to check the chosen sample again while the other stays available for comparison."
 "Beth can choose the hand guide or the readable printed proof." :after #("wait-proof") :pattern "discuss the reader guide with ?thing")
 (Beat "choose-guide" "choose-guide" beth.id
 "Beth chooses the hand-drawn F as the reader's guide. Ewan places that actual guide at the clear reader place and leaves the dried proof in its separate tray. Miles keeps the reversed type block at the press place. Beth will check the guide once more; choosing it does not turn the type face into a normal reading letter."
 "Beth chose the hand guide; the final reading check remains." :after #("discuss") :group "choice" :pattern "choose the hand guide with ?thing" :reveal #(#(guide block-place)))
 (Beat "finish-guide" "finish-guide" beth.id
 "Beth points to the upright and two arms on the actual hand-drawn F and reads it from the reader's side. Ewan confirms the dried printed F in the tray faces the same way. Miles leaves the reversed type block at its separate press place, with a note that the reader's guide is the hand drawing. Neither the staff drawer nor its index tab has been given away."
 "The hand-drawn F is checked as the reader's guide." :after #("choose-guide") :group "ending" :pattern "finish the hand guide with ?thing" :reveal #(#(guide-note table)))
 (Beat "choose-proof" "choose-proof" beth.id
 "Beth chooses the actual printed F as the reader's guide. Miles places the dry proof at the clear reader place, with the hand-drawn F beside it for comparison. The reversed type block stays at the separate press place. Beth will read the proof again before the group finishes."
 "Beth chose the printed proof; the final reading check remains." :after #("discuss") :group "choice" :pattern "choose the printed guide with ?thing" :reveal #(#(proof block-place)))
 (Beat "finish-proof" "finish-proof" beth.id
 "Beth reads the actual printed F from the reader's side and points to its upright and arms. Ewan checks the hand-drawn F beside it and sees the same direction. Miles leaves the reversed type block at the separate press place, with a note that the printed proof is the guide. The staff Type Drawer and its index tab stay inside."
 "The actual printed F is checked as the reader's guide." :after #("choose-proof") :group "ending" :pattern "finish the printed guide with ?thing" :reveal #(#(proof-note table)))
 (Beat "ask-tab" "ask-tab" miles.id
 "Miles identifies the Type Drawer index tab as owned by the print room. It stays at the staff drawer. He may shift or lend it, while Ewan may not take it. The tab helps staff find the type group; it is not the practice type or either reader sample. The visitor remains outside while Miles handles the drawer."
 "The staff index tab remains at the Type Drawer." :after #("bring-type") :pattern "ask ?thing about the index tab")
 (Beat "ask-face" "ask-face" ewan.id
 "Ewan recalls the direct type-face view: its raised F looked reversed next to the hand-drawn reading F. That was an observation of the face, not of its print. Pressing and lifting the paper gives a separate print to compare rather than a result guessed from the name of the type."
 "Ewan distinguishes the direct type face from the later print." :after #("show-type") :pattern "ask ?thing about the type face")
 (Beat "ask-print" "ask-print" beth.id
 "Beth recalls lifting and reading the actual proof: it reads F in the normal direction, while the raised type face looks reversed when turned toward her. The hand guide also reads normally. Beth says the readable samples can guide a reader without pretending the type face and page look identical from the same side."
 "The actual proof and hand guide read normally; the type face looks reversed." :after #("lift-proof") :pattern "ask ?thing about the printed result")
 (Beat "test-support" "test-support" miles.id
 "Miles brings a separate stiff card, eight by five centimeters, black on one face and white on the other. He lays a separate clean practice sheet on the card, then lifts the card a short distance by its edges. The sheet stays flat and its top face remains uncovered. Miles leaves it at the raised place for inspection. Ewan notes that this tests a carrying support for this practice sheet, not whether the card fits or helps any other job."
 "A separate two-sided card supported one clean practice sheet during a short lift." :after #("check-proof") :pattern "test the support card with ?thing" :reveal #(#(lift-place table) #(support lift-place) #(practice support)))
 (Beat "set-support" "set-support" miles.id
 "Miles lowers the tested card back onto the table, keeping the separate practice sheet on it. Ewan checks that the sheet stayed flat during the lift. The tested pieces remain together at the print table; Miles has not yet offered the spare card."
 "The tested support and practice sheet are back on the table." :after #("test-support") :pattern "set down the tested support with ?thing" :reveal #(#(support table)))
 (Beat "give-support" "give-support" miles.id
 "Miles offers a separate spare card of the same eight by five centimeter size, black on one face and white on the other. ‘You may keep this spare,’ he says. ‘The lift only checked our practice sheet; test the actual card against any different work before relying on it.’ He gives the spare directly to you. The tested support and sheet stay at the print table; the staff index tab stays at its drawer."
 "Miles gives the visitor a separate spare two-sided card after the support test." :after #("set-support") :pattern "ask ?thing for the spare card" :reveal #(#(spare "pack")))
 ) :rooms [road.id room.id drawer.id] :closed [room.id drawer.id] :cast {miles.id road.id ewan.id road.id beth.id road.id} :props {tab.id drawer.id table None block None block-face None guide None proof None proof-face None pad None press-place None tray None block-place None guide-note None proof-note None compare-note None support None lift-place None spare None practice None}
 :local {table (Entity "feature" "outside type table" #("type table") "A clean table outside the staff print room.") block (Entity "feature" "practice type block" #("type block") "The separate type block Miles brought out for one letter.") block-face (Entity "item" "raised type face" #("type face") "The raised F looks reversed when its face is viewed directly.") guide (Entity "feature" "hand drawn F guide" #("hand guide") "A hand-drawn F in the normal reading direction.") proof (Entity "feature" "type proof sheet" #("proof sheet" "proof") "The separate paper used for the type print.") proof-face (Entity "item" "printed proof letter" #("printed letter" "proof letter") "The print reads F in the normal direction.") pad (Entity "feature" "practice ink pad" #("ink pad") "A separate pad for the type-face test.") press-place (Entity "feature" "type press place" #("press place") "The table place where Miles holds the practice block.") tray (Entity "feature" "proof drying tray" #("drying tray") "A separate tray for the proof to wait face up.") block-place (Entity "feature" "reader sample place" #("reader place") "A clear table place for the selected reader sample.") guide-note (Entity "item" "hand guide note" #("guide note") "The hand-drawn F is the chosen reader guide.") proof-note (Entity "item" "printed guide note" #("proof note") "The printed F is the chosen reader guide.") compare-note (Entity "item" "face comparison note" #("comparison note") "The direct type face looks reversed; the printed F reads normally.") support (Entity "feature" "tested two-sided support" #("tested support") "A stiff card, eight by five centimeters, black on one face and white on the other.") lift-place (Entity "feature" "raised support place" #("raised place") "The checked place for the lifted support and practice sheet.") spare (Entity "item" "Miles's spare two-sided card" #("spare card") "A separate stiff card, eight by five centimeters, black on one face and white on the other; test any new use.") practice (Entity "item" "clean support sheet" #("support sheet") "A separate clean sheet used for the support lift.")}
 :fixtures [tab.id table block block-face guide proof proof-face pad press-place tray block-place guide-note proof-note compare-note support lift-place practice] :open-holders {table "on" block "on" proof "on" press-place "on" tray "in" block-place "on" support "on" lift-place "on"} :aliases {miles.id #("miles") ewan.id #("ewan") beth.id #("beth") tab.id #("index tab")} :answers {"face" face-answer "proof" proof-answer "plan" plan-answer "where is the proof" (fn [w] (at-item w proof)) "where is the spare card" (fn [w] (at-item w spare))} :village v))
(defclass TypeReverse [base]
 (defn here? [self id]
  (if (and (= id block-face) (in "press-proof" self.story) (not (in "lift-proof" self.story))) False
    (.here? (super) id)))
 (defn take [self item]
  (when (and (= item spare) (not (in "give-support" self.story))) (raise (RuleError "Miles has not offered the spare card.")))
  (.take (super) item)))
(setv story-type TypeReverse entry-room road.id anchor-facts #("cress-print-room-type-drawer" "cress-print-room-type-drawer-index-tab" "cress-print-room" "fern-road" "miles-knox" "ewan-knox" "beth-knox"))
(setv common #("ask miles about the type" "ask ewan about the letter" "ask miles about the drawer" "bring the practice type with miles" "check the reading letter with beth" "show the type face with miles" "compare the two faces with ewan" "ink the practice type with miles" "press the blank proof with ewan" "lift the printed proof with ewan" "check the printed letter with beth" "wait for the proof with miles" "discuss the reader guide with beth"))
(setv walkthroughs {"finish-guide" (+ common #("choose the hand guide with beth" "finish the hand guide with beth")) "finish-proof" (+ common #("choose the printed guide with beth" "finish the printed guide with beth"))})
(setv optional-walkthroughs {"finish-proof" (+ common #("ask miles about the index tab" "ask ewan about the type face" "ask beth about the printed result" "test the support card with miles" "set down the tested support with miles" "ask miles for the spare card" "choose the printed guide with beth" "finish the printed guide with beth"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
