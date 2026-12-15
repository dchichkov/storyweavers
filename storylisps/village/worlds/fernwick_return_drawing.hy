"The Drawing in the Book"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) slot (v.fact "cress-steps-library-return-slot") library (v.one slot.id "building") street (v.one library.id "street") sam (v.one library.id "stewards") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") marker (v.fact "cress-steps-library-return-slot-location-marker") book "return-drawing-book" drawing "return-drawing-picture" pocket "return-drawing-pocket" tray "return-drawing-tray" note "return-drawing-note" sample "return-drawing-paper" receiving "return-slot-receiving-side")
(assert (= "public" (get library.fields "access") (get slot.fields "access")))
(assert (library.allowed? "manage" sam.id))
(assert (in hal.id (library.targets "workers")))
(assert (= hal.id (ivy.one "parent")))
(assert (= slot.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-slot" w.story) "Ivy kept her drawing in its separate pocket and put the library book into the Return Slot." (in "finish-hand" w.story) "Hal received the book at the tray, returned Ivy's drawing directly, and left the book on the tray." True "Ivy has not chosen how to return the book and handle her drawing."))
(defn test-answer [w] (if (in "test-sample" w.story) "The separate loose paper moved when the practice book was tilted; it did not show what would happen to Ivy's drawing." "The separate paper test has not yet been made."))
(defn access-answer [w] "The Cress Steps Library and Return Slot are public. Sam manages the library, and Hal works there; the slot marker remains in place.")
(setv spare-pocket "sam-spare-flat-pocket")
(setv story-type (connected-story "The Drawing in the Book" street.id
 "Ivy is returning a library book at Cress Steps Library. Her own drawing is tucked loose inside it, and she wants it back. Hal says she can take it out before using the public Return Slot, or ask him to receive the book and drawing together at a tray where she can watch him take out the drawing. Sam offers a separate paper test before Ivy chooses."
 "Test what loose paper can do, then let Ivy choose how to return the book and handle her drawing."
 {"finish-slot" #("finish-slot" "Ivy keeps her drawing and returns the book through the slot.") "finish-hand" #("finish-hand" "Hal receives the book and drawing together for a watched check.")}
 #((Beat "ask-ivy" "ask-ivy" ivy.id
   "Ivy holds a library book against her coat. ‘My drawing is inside, but I want to return the book,’ she says. A corner of her drawing shows between the pages. Hal asks before looking; Ivy agrees he may see the corner, not read the picture. She has not chosen whether to take it out yet."
   "Ivy wants to return the book while keeping control of her loose drawing." :pattern "ask ?thing about the book" :reveal #(#(book ivy.id) #(drawing book) #(pocket ivy.id) #(sample sam.id) #(tray library.id) #(note ivy.id)))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal works at the public library and is Ivy's father. He says Ivy can remove her own drawing before putting the book through the Return Slot. Or she can hand the book and drawing to him at a separate return tray and watch him take the drawing out. He will not open the book or take the picture without her agreement."
   "Hal offered a slot return or a watched handoff while following Ivy's choice." :pattern "ask ?thing about returning" :after #("ask-ivy"))
   (Beat "ask-sam" "ask-sam" sam.id
   "Sam manages Cress Steps Library. They offer a separate practice book and a blank paper sheet to show what loose paper might do when a book is tilted. ‘The Return Slot is public, but once a book goes through it, you cannot see the pages from this side,’ Sam says. The practice sheet is not Ivy's drawing."
   "Sam offered a separate loose-paper test and explained the public slot." :pattern "ask ?thing about the slot" :after #("ask-hal"))
   (Beat "visit-slot" "visit-slot" sam.id
   "Sam, Hal and Ivy go inside the public library to the Return Slot with you. Ivy keeps the actual book closed in her hands. Sam puts the separate practice paper by the tray. The library's slot location marker remains at its usual place; it is not Ivy's drawing or the return tray."
   "The group reached the public slot with Ivy still holding her book." :pattern "visit the return slot with ?thing" :after #("ask-sam") :reveal #(#(sam.id slot.id) #(hal.id slot.id) #(ivy.id slot.id) #(tray slot.id) #(sample slot.id)))
   (Beat "check-picture" "check-picture" ivy.id
   "Ivy opens the book just enough to point to a corner of her drawing. It is a separate loose sheet, not a page attached to the book. She closes the book again without showing its picture. Hal says the library book needs returning but the drawing belongs to Ivy; both facts matter when she decides what to hand over."
   "Ivy checked that her drawing is a separate loose sheet." :pattern "check the drawing corner with ?thing" :after #("visit-slot"))
   (Beat "check-slot" "check-slot" sam.id
   "Sam shows where a returned book goes through the public slot. The opening takes the book away from the reader's view. They do not put Ivy's book through during the test. Ivy asks whether a loose sheet would stay inside for certain; Sam says they cannot promise that without looking, and will use separate practice paper."
   "Sam showed the slot without putting Ivy's actual book through." :pattern "check the return slot with ?thing" :after #("check-picture"))
   (Beat "test-sample" "test-sample" sam.id
   "Sam puts the blank practice sheet loosely in a separate practice book, then tilts that book over the return tray. The sheet moves toward the edge. Sam catches it before it falls. Ivy sees that this loose sheet can move, but her own drawing has not been tilted or tested, so they do not claim they know exactly what it would do."
   "A separate loose sheet moved in the tilted practice book." :pattern "test the loose paper with ?thing" :after #("check-slot"))
   (Beat "check-pocket" "check-pocket" ivy.id
   "Ivy opens her own flat pocket and checks that it is wide enough for the drawing without folding it. She closes the pocket again before taking the picture out. Hal says the pocket belongs to Ivy and can travel with her if she chooses the slot route. The library book and the separate return tray belong at the library."
   "Ivy checked her separate pocket as a place to keep the drawing flat." :pattern "check the flat pocket with ?thing" :after #("test-sample"))
   (Beat "offer-spare-pocket" "lend-spare-flat-pocket" sam.id
   "Sam slides the blank practice sheet into a second flat pocket. When Sam tips it over the return tray with the flap shut, the sheet stays inside. Sam takes the practice sheet back and offers you the empty pocket. ‘Huw at the bindery was looking for something for loose squares,’ Sam says. ‘This worked for one sheet. Ask him to check his pieces before he uses it.’ Ivy keeps her own pocket and drawing."
   "Sam offered you a separate flat pocket after checking it with the practice sheet."
   :pattern "ask ?thing for the spare pocket" :after #("check-pocket") :reveal #(#(spare-pocket "pack")))
   (Beat "compare-plans" "compare-plans" ivy.id
   "Ivy compares the plans. She can remove the drawing herself into the flat pocket, then put only the book through the slot. Or she can keep it inside for the moment and hand the closed book to Hal at the tray; Hal will separate them where she can watch. Ivy says neither plan gives Hal permission to keep her drawing."
   "Ivy compared removing the drawing herself with a watched handoff to Hal." :pattern "compare the return plans with ?thing" :after #("check-pocket"))
   (Beat "choose-slot" "choose-slot" ivy.id
   "Ivy chooses the slot route. She asks Hal to hold the flat pocket open, but keeps the book in her own hands. Sam waits at the side and leaves the slot clear. Ivy will remove the drawing before returning the book, so she can see both items separately."
   "Ivy chose to remove her drawing before using the slot." :pattern "choose the slot return with ?thing" :after #("compare-plans") :group "plan")
   (Beat "remove-drawing" "remove-drawing" ivy.id
   "Ivy opens the book, takes her drawing out by its clear edge, and slides it into the pocket Hal holds open. She closes the pocket and keeps it. Hal does not read or keep the picture. The library book is now separate and still in Ivy's hand."
   "Ivy placed her drawing in her own pocket before returning the book." :pattern "put the drawing in the pocket with ?thing" :after #("choose-slot") :reveal #(#(drawing pocket) #(pocket ivy.id)))
   (Beat "check-empty-book" "check-empty-book" ivy.id
   "Ivy checks between the book's pages once more. Her drawing is no longer there; it is in the pocket she holds. Hal points to the separate book and asks whether she is ready to return it. Ivy says yes and closes the book. This check concerns her drawing, not every possible mark in the library book."
   "Ivy checked that her drawing was separate from the book." :pattern "check the book before return with ?thing" :after #("remove-drawing"))
   (Beat "finish-slot" "finish-slot" ivy.id
   "Ivy puts the closed library book through the Return Slot. It is now on the receiving side, out of the public view. She keeps the flat pocket with her drawing inside. Sam will handle the book using the library's usual return steps; the group does not claim the book is already back on a shelf."
   "Ivy returned the book through the slot and kept her drawing in the pocket." :pattern "finish the slot return with ?thing" :after #("check-empty-book") :group "ending" :reveal #(#(book receiving)))
   (Beat "choose-hand" "choose-hand" ivy.id
   "Ivy chooses to hand the closed book to Hal at the tray and watch the drawing come out. She tells him he may open the book only to remove the drawing, then return it directly to her. Hal repeats the limit and leaves the Return Slot unused for this handoff."
   "Ivy agreed to a watched handoff with a direct return of her drawing." :pattern "choose the tray handoff with ?thing" :after #("compare-plans") :group "plan")
   (Beat "hand-book" "hand-book" ivy.id
   "Ivy gives Hal the closed book with her drawing still inside. Hal places the book on the separate return tray where Ivy can watch. He has not yet removed the drawing. Ivy keeps her pocket ready, and Sam keeps the public slot clear for other visitors."
   "Hal received the book with the drawing still inside at the tray." :pattern "hand the closed book to hal with ?thing" :after #("choose-hand") :reveal #(#(book tray)))
   (Beat "separate-at-tray" "separate-at-tray" hal.id
   "With Ivy watching, Hal opens the book to the visible corner and lifts her drawing out by its clear edge. He gives it directly to Ivy without reading the picture. Ivy puts it in her own flat pocket. The library book remains on the return tray; the slot has not been used."
   "Hal returned Ivy's drawing directly and left the book on the return tray." :pattern "separate the drawing at the tray with ?thing" :after #("hand-book") :reveal #(#(drawing pocket) #(pocket ivy.id)))
   (Beat "finish-hand" "finish-hand" ivy.id
   "Ivy checks that the drawing is in her pocket and the library book is on the return tray. Hal will handle the book through the library's usual return steps; it has not been put through the slot or said to be back on a shelf. Ivy keeps the pocket, and Sam leaves the slot marker in place."
   "Hal has the book at the return tray and Ivy keeps her drawing." :pattern "finish the tray return with ?thing" :after #("separate-at-tray") :group "ending")
   (Beat "ask-owner" "ask-owner" ivy.id
   "Ivy says she made the drawing and wants it back. The book belongs to the library and is due to be returned. Hal says he can handle the book as a worker and help his child if she asks, but neither role gives him permission to keep or display her picture."
   "Ivy distinguished her own picture from the library's book." :pattern "ask ?thing about the drawing owner" :after #("check-picture"))
   (Beat "ask-marker" "ask-marker" sam.id
   "The Return Slot location marker belongs at this library place. Sam may manage it, but it is not the book, the practice sheet, or Ivy's drawing. It remains where it is throughout the test and both return plans."
   "Sam kept the slot marker separate from the book and papers." :pattern "ask ?thing about the slot marker" :after #("visit-slot"))
   (Beat "ask-tilt" "ask-tilt" hal.id
   "Hal says the practice sheet moved when Sam tilted a different book. That shows one loose sheet can move in that setup; it does not show that Ivy's drawing must fall or say where it would land. The group has not put Ivy's book through the slot during the test."
   "Hal limited the practice observation to the separate paper and book." :pattern "ask ?thing about the paper test" :after #("test-sample"))
   (Beat "ask-pocket" "ask-pocket" ivy.id
   "Ivy opens and closes her own pocket and points to its flat space. If she chooses it, she can put the drawing inside herself and keep it while the book goes through the slot. The pocket is not a library return envelope and Hal has not offered to keep it."
   "Ivy checked that her own pocket stays with her." :pattern "ask ?thing about the pocket" :after #("check-pocket"))
   (Beat "ask-tray" "ask-tray" hal.id
   "Hal points to the separate return tray. If Ivy chooses the watched handoff, he can place the closed book there and wait until she is ready before opening it. The tray is not the Return Slot; putting a book there is a handoff to Hal, not a claim it went through the slot."
   "Hal distinguished the watched tray handoff from the slot route." :pattern "ask ?thing about the tray" :after #("compare-plans"))
   (Beat "ask-return" "ask-return" sam.id
   "Sam says either a book put through the slot or a book handed to Hal at the return tray can enter the library's usual return steps. Neither action by itself proves the book is already checked in or back on a shelf. The choice today is how Ivy keeps track of her loose drawing."
   "Sam distinguished handing over a book from later library return steps." :pattern "ask ?thing about the return steps" :after #("compare-plans"))
   (Beat "ask-private" "ask-private" ivy.id
   "Ivy says she will show her drawing if and when she wants to. Hal agrees to hold the pocket open or lift the paper by its clear edge, depending on her choice, without reading it. A person receiving a library book does not automatically get permission to share a separate picture."
   "Ivy kept control over whether her picture is shown." :pattern "ask ?thing about showing the picture" :after #("compare-plans"))
   (Beat "ask-choice" "ask-choice" sam.id
   "Sam asks Ivy which part she wants to do herself. Ivy can separate the drawing before the slot, or watch Hal do it at the tray after handing him the closed book. In both plans she keeps the drawing, but the book reaches the library by different actions and places."
   "Sam compared Ivy taking out the drawing herself with the watched tray handoff." :pattern "ask ?thing about the choice" :after #("compare-plans")))
 :rooms [street.id library.id slot.id] :cast {sam.id street.id hal.id street.id ivy.id street.id}
 :props {marker.id None receiving slot.id book None drawing None pocket None tray None note None sample None spare-pocket None}
 :local {spare-pocket (Entity "item" "Sam's spare flat pocket" #("spare flat pocket" "flat pocket") "An empty flat pocket with a flap. Sam tested it with a blank sheet and offered it to Huw.")
         receiving (Entity "feature" "the slot receiving side" #("receiving side") "The receiving side of the Return Slot, out of the public view.") book (Entity "feature" "the library book" #("book") "A library book Ivy is ready to return.") drawing (Entity "feature" "Ivy's loose drawing" #("drawing" "picture") "Ivy's own loose drawing, first inside the book.") pocket (Entity "feature" "Ivy's flat pocket" #("pocket") "Ivy's own flat pocket for keeping the drawing.") tray (Entity "feature" "the separate return tray" #("tray") "A tray for a watched handoff to Hal, separate from the slot.") note (Entity "feature" "Ivy's return note" #("note") "A separate note Ivy can keep with her things.") sample (Entity "feature" "Sam's practice sheet" #("practice sheet" "sample") "A blank separate sheet for a loose-paper test.")}
 :fixtures [marker.id receiving book drawing pocket tray note sample] :open-holders {book "in" pocket "in" tray "on"} :aliases {sam.id #("sam") hal.id #("hal") ivy.id #("ivy")}
 :answers {"where is ivy's drawing" result-answer "what did the paper test show" test-answer "who can use the return slot" access-answer} :village v))
(setv entry-room street.id anchor-facts #("cress-steps-library-return-slot" "cress-steps-library-return-slot-location-marker" "cress-steps-library" "cress-lane" "sam-flint" "hal-amin" "ivy-amin")
 walkthroughs {"finish-slot" #("ask ivy about the book" "ask hal about returning" "ask sam about the slot" "visit the return slot with sam" "go to cress steps library" "go to return slot" "check the drawing corner with ivy" "check the return slot with sam" "test the loose paper with sam" "check the flat pocket with ivy" "compare the return plans with ivy" "choose the slot return with ivy" "put the drawing in the pocket with ivy" "check the book before return with ivy" "finish the slot return with ivy") "finish-hand" #("ask ivy about the book" "ask hal about returning" "ask sam about the slot" "visit the return slot with sam" "go to cress steps library" "go to return slot" "check the drawing corner with ivy" "check the return slot with sam" "test the loose paper with sam" "check the flat pocket with ivy" "compare the return plans with ivy" "choose the tray handoff with ivy" "hand the closed book to hal with ivy" "separate the drawing at the tray with hal" "finish the tray return with ivy")})
(setv optional-walkthroughs {"finish-slot" #("ask ivy about the book" "ask hal about returning" "ask sam about the slot" "visit the return slot with sam" "go to cress steps library" "go to return slot" "ask sam about the slot marker" "check the drawing corner with ivy" "ask ivy about the drawing owner" "check the return slot with sam" "test the loose paper with sam" "ask hal about the paper test" "check the flat pocket with ivy" "ask ivy about the pocket" "compare the return plans with ivy" "ask hal about the tray" "ask sam about the return steps" "ask ivy about showing the picture" "ask sam about the choice" "choose the slot return with ivy" "put the drawing in the pocket with ivy" "check the book before return with ivy" "finish the slot return with ivy")})
(setv slot-route (get optional-walkthroughs "finish-slot")
      (get optional-walkthroughs "finish-slot")
        (+ (cut slot-route None -1) #("ask sam for the spare pocket") (cut slot-route -1 None)))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
