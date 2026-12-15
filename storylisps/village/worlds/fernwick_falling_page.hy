"A falling-page demonstration at Cress Steps Library."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) library (v.fact "cress-steps-library") lane (v.one library.id "street")
 sam (v.one library.id "stewards") hal (v.fact "hal-amin")
 alcove (v.fact "cress-steps-library-picture-alcove") marker (v.fact "cress-steps-library-picture-alcove-location-marker")
 slot (v.fact "cress-steps-library-return-slot") slot-marker (v.fact "cress-steps-library-return-slot-location-marker")
 drawer (v.fact "cress-steps-library-label-drawer") tab (v.fact "cress-steps-library-label-drawer-index-tab")
 ramp (v.fact "cress-steps-library-curb-ramp") ramp-marker (v.fact "cress-steps-library-curb-ramp-location-marker")
 sheet "page-test-sheet" fold "page-test-fold" card "page-test-card" tray "page-test-tray" sign "page-test-sign")
(assert (= (get library.fields "access") "public"))
(assert (library.allowed? "manage" sam.id))
(assert (in hal.id (library.targets "workers")))
(for [room [alcove slot drawer ramp]] (assert (= (room.one "building") library.id)))
(for [item [marker slot-marker tab ramp-marker]]
 (assert (= (item.one "owner") library.id))
 (assert (item.allowed? "shift" sam.id))
 (assert (not (item.allowed? "take" hal.id))))
(assert (= (v.initial-placement tab.id) #(drawer.id "shelf")))

(defn result [w]
 (cond (in "open-test" w.story) "Visitors predict and release a flat sheet and a folded sheet at the picture alcove."
       (in "show-pairs" w.story) "Hal shows the pair on a tray at the return slot; visitors point to their prediction."
       (in "take-outside" w.story) "Sam and Hal carry the covered demonstration to the curb ramp and compare it with the indoor result."
       True "The demonstration has not been set out yet."))
(defn prediction [w]
 (if (in "second-drop" w.story) "The flat sheet took longer than the folded sheet in both indoor drops. That is what these two trials showed, not a rule for every sheet." "The two indoor drops have not both been made."))
(defn guide [w]
 (cond (in "open-test" w.story) "The prediction card is at the picture alcove beside the two sheets."
       (in "show-pairs" w.story) "The prediction card is at the return slot beside the tray."
       (in "take-outside" w.story) "The prediction card is at the curb ramp with Sam and Hal."
       True "The prediction card is still being prepared."))
(setv story-type
 (connected-story "A Page Takes Its Time" lane.id
  (+ "The door of " library.name " at " (get library.fields "address") " opens just as a sheet of paper floats past it. Hal catches the sheet before it reaches the pavement. Sam has been asked for a small demonstration for visitors waiting for the afternoon picture reading. Hal thinks the flat sheet fell slowly because of its shape. Sam wants a way for people to test that thought, not simply take his word for it.")
  "Help Sam and Hal make a fair comparison and decide how visitors can try it."
  {"open-test" #("drop-and-compare" "A child guesses that the flat sheet will land first. Both sheets fall; the child watches the flat one drift down after the fold. ‘Again,’ they say, before Sam has finished asking what they saw.")
   "show-pairs" #("a-question-on-the-tray" "A visitor points to the fold and explains their guess to the person beside them. Hal releases the pair while both watch. The visitor changes their mind, then asks whether a smaller sheet would do the same.")
   "take-outside" #("a-second-place-to-try" "Outside, a puff moves the flat page sideways. Sam catches it before it reaches the ramp. ‘That wasn't the same drop,’ Hal says, and the visitor adds a second line to the card: inside and outside are different tests.")}
  #((Beat "hear-question" "ask-about-page" sam.id
     "‘Hal caught it before it went out,’ Sam says. ‘He thinks it fell slowly because it was flat.’ Hal holds the page between two fingers. ‘I think a folded page will get down first. I haven't tried it yet.’ You ask whether it matters which paper they use. ‘It might,’ says Sam. ‘Let's start with two pieces alike, and change just the fold.’"
     "Hal predicts that a folded page will land before an otherwise matching flat page." :pattern "ask ?thing about the page")
    (Beat "read-marker" "check-alcove" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker identifies the picture alcove. Sam points to the open floor. ‘We can drop the paper here if we keep the way to the door clear. We'll leave the marker on its shelf; people use it to find the reading.’ Hal stands at the edge and holds his arms out. There is room to release two pieces side by side without standing in the path.")
     "The alcove has an open drop space away from the door; its marker stays in place." :after #("hear-question") :pattern "check the space at ?thing")
    (Beat "prepare-pair" "make-pair" hal.id
     "Hal tears two equal pieces from the same spare sheet, lays one flat, and folds the other twice. You place them together and check the edges against each other before the folding. ‘Same paper, same starting size,’ he says. ‘Now the shape is different.’ Sam writes FLAT and FOLDED on a card, with a blank beside each word. He asks you to make a guess before either piece is released."
     "Two pieces started alike; only one was folded. A card records the prediction." :after #("read-marker") :reveal #(#(sheet alcove.id) #(fold alcove.id) #(card alcove.id)) :pattern "make a paper pair with ?thing")
    (Beat "predict" "mark-prediction" card
     "You mark the folded piece as your guess for the first to land. Hal marks the same. Sam points to the other blank. ‘Someone may choose flat. The important thing is that they get to say it before the drop.’ You add a small question mark next to each word, so a visitor can point without needing to write. Hal sets the card where it will not be under the falling paper."
     "The card asks for a prediction before the release and accepts either answer." :after #("prepare-pair") :pattern "mark a prediction on ?thing")
    (Beat "first-drop" "drop-first-pair" sheet
     "You hold the two pieces level at shoulder height. Hal checks your hands. ‘Together, please. If one starts lower, we won't know which part mattered.’ You open both hands. The folded piece drops nearly straight and lands first. The flat piece rocks once and lands beside it. Sam says, ‘That fits our guess for this drop. Shall we do it again?’"
     "The folded piece landed first in the first simultaneous indoor drop." :after #("predict") :pattern "release the pair beside ?thing")
    (Beat "second-drop" "repeat-drop" hal.id
     "Hal swaps hands so the flat sheet starts where the folded one was. You both check that the pieces start at the same height, then he opens his hands together. Again the fold lands first, and the flat sheet turns on its way down. Sam writes two short lines on the back of the card: FOLD FIRST, FOLD FIRST. ‘Two tries here,’ he says. ‘Not every piece of paper in the world.’"
     "The folded piece landed first in two indoor drops, with the sides swapped." :after #("first-drop") :pattern "repeat the drop with ?thing")
    (Beat "inspect-tab" "ask-about-tab" tab.id
     (+ "The " (tab.attribute "hue" "spring-morning") " index tab belongs to the library's label drawer. Sam shows you how it points to a group without covering the words behind it. ‘We can put a separate tab on our card,’ he says. ‘This one stays here. If I move it, someone looking for a label will have a harder time.’ Hal folds a scrap into a small pointer and tries it on the prediction card.")
     "Sam keeps the library's index tab in place; a separate paper pointer can mark a guess." :after #("second-drop") :pattern "ask sam about ?thing")
    (Beat "test-slot" "check-return-slot" slot-marker.id
     "At the return slot, a visitor steps up with a book and stops beside its marker. Hal waits until the visitor is finished, then holds the tray at the side. ‘Someone can point to a guess here while they wait,’ he says. Sam sets a book down to show how little free counter space remains. ‘The tray has to stay with a person, not cover the return.’ You agree to keep the marker and slot clear."
     "A hand-held tray could invite predictions near the return slot without blocking it." :after #("second-drop") :pattern "check the queue by ?thing")
    (Beat "test-ramp" "check-ramp" ramp-marker.id
     "Sam walks with you to the curb ramp. The marker shows the clear route to the door. A breeze lifts the edge of your card, and Hal catches it before it can cross the path. ‘If we try a drop here, we'll need a person to catch the paper and a cover for the walk out,’ he says. Sam adds, ‘And the ramp stays clear even if a sheet gets away. We can stop the test and pick it up.’"
     "The ramp must stay clear; an outside drop needs a catcher and a covered carry." :after #("second-drop") :pattern "check the way at ?thing")
    (Beat "choose-method" "discuss-demonstration" sam.id
     "‘We have two indoor results,’ you tell Sam. ‘How should a visitor meet the question?’ Hal offers to stand at the alcove and let people release the pair themselves. Sam offers to carry a tray to the return area and ask for a pointing guess. ‘Or we could try outside,’ Hal says, ‘but we must say that wind makes it another test.’ Sam nods. ‘Choose one for today. We can put the other ideas in the register later.’"
     "Sam offers a hands-on alcove test, a guided tray, or a separate outside comparison." :after #("second-drop") :pattern "discuss the demonstration with ?thing")
    (Beat "open-test" "set-open-test" hal.id
     "You set the two pieces and the prediction card in the alcove. Hal stands beside the clear floor and practices asking, ‘Which do you think lands first?’ He waits while you point, then lets you hold the pieces level and release them. Sam checks the doorway from both sides. ‘There is space to stop and watch without standing in the way,’ he says. Hal leaves the sheets flat until the next visitor is ready to make the fold."
     "Visitors can make the fold and release both pieces at the picture alcove." :after #("choose-method") :group "demo" :reveal #(#(card alcove.id) #(sheet alcove.id) #(fold alcove.id)) :pattern "set the hands on test with ?thing")
    (Beat "show-pairs" "set-tray-test" sam.id
     "Sam puts the two pieces on a tray and carries it to the side of the return slot. Hal takes the prediction card and stands where a waiting visitor can see both choices. You pretend to return a book and point to one word. Hal waits until you step away from the slot, then drops the pair. ‘We can do the moving,’ Sam says, ‘and the visitor can decide whether to watch or join in.’ They leave the return marker and the slot clear."
     "Sam holds the tray beside the return area while Hal asks for a prediction." :after #("choose-method") :group "demo" :reveal #(#(tray slot.id) #(card slot.id) #(sheet slot.id) #(fold slot.id) #(hal.id slot.id) #(sam.id slot.id)) :pattern "set the tray test with ?thing")
    (Beat "take-outside" "set-outside-test" sam.id
     "Sam covers the sheets on the tray and carries them to the curb ramp with Hal. You take the card and agree to catch anything that drifts toward the path. They stop beside the marker, leaving the ramp itself free. Hal releases both pieces level. The fold lands nearby; a puff takes the flat one sideways. You catch it and write OUTSIDE: MOVED SIDEWAYS. ‘The indoor result is still on the back,’ Sam says. ‘Now we can ask what changed.’"
     "The outside trial is labeled separately; a catcher keeps the ramp clear." :after #("choose-method" "test-ramp") :group "demo" :reveal #(#(tray ramp.id) #(card ramp.id) #(sheet ramp.id) #(fold ramp.id) #(sam.id ramp.id) #(hal.id ramp.id)) :pattern "try the outside test with ?thing"))
  :rooms [lane.id library.id alcove.id slot.id drawer.id ramp.id] :cast {sam.id alcove.id hal.id alcove.id}
  :props {marker.id None slot-marker.id None tab.id None ramp-marker.id None sheet None fold None card None tray slot.id sign None}
  :local {sheet (Entity "item" "the flat sheet" #("flat sheet") "One of two matching pieces of paper.") fold (Entity "item" "the folded sheet" #("folded sheet") "The other piece is folded twice.") card (Entity "item" "the prediction card" #("card") "The card asks which sheet will land first.") tray (Entity "feature" "the demonstration tray" #("tray") "A tray for carrying the sheets together.") sign (Entity "feature" "the reading sign" #("sign") "A small sign for the afternoon reading.")}
  :fixtures [marker.id slot-marker.id tab.id ramp-marker.id sheet fold card]
  :aliases {sam.id #("sam") hal.id #("hal") marker.id #("alcove marker") slot-marker.id #("slot marker") tab.id #("index tab") ramp-marker.id #("ramp marker")}
  :answers {"what is the demonstration" result "what happened in the drops" prediction "where is the prediction card" guide "where is the index tab" (fn [w] (at-item w tab.id))}
  :village v))
(setv entry-room lane.id anchor-facts #("cress-steps-library" "cress-steps-library-picture-alcove-location-marker" "cress-steps-library-label-drawer-index-tab" "cress-steps-library-return-slot-location-marker" "cress-steps-library-curb-ramp-location-marker" "sam-flint" "hal-amin"))
(setv walkthroughs {"open-test" #("Go to Cress Steps Library." "Go to Picture Alcove." "Ask Sam Flint about the page." "Check the space at Picture Alcove location marker." "Make a paper pair with Hal Amin." "Mark a prediction on the prediction card." "Release the pair beside the flat sheet." "Repeat the drop with Hal Amin." "Discuss the demonstration with Sam Flint." "Set the hands on test with Hal Amin.")
 "show-pairs" #("Go to Cress Steps Library." "Go to Picture Alcove." "Ask Sam Flint about the page." "Check the space at Picture Alcove location marker." "Make a paper pair with Hal Amin." "Mark a prediction on the prediction card." "Release the pair beside the flat sheet." "Repeat the drop with Hal Amin." "Discuss the demonstration with Sam Flint." "Set the tray test with Sam Flint.")
 "take-outside" #("Go to Cress Steps Library." "Go to Picture Alcove." "Ask Sam Flint about the page." "Check the space at Picture Alcove location marker." "Make a paper pair with Hal Amin." "Mark a prediction on the prediction card." "Release the pair beside the flat sheet." "Repeat the drop with Hal Amin." "Discuss the demonstration with Sam Flint." "Go to Cress Steps Library." "Go to Curb Ramp." "Check the way at Curb Ramp location marker." "Go to Cress Steps Library." "Go to Picture Alcove." "Try the outside test with Sam Flint.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
