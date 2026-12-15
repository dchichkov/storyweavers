"Frog's own movement changes which drawing board Faris can bring out."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) frog (v.fact "eastgate-frog") reem (v.fact "reem-moss") faris (v.fact "faris-moss") home (v.one frog.id "home") road (v.one home.id "street"))
(assert (= (get frog.fields "species") "cat"))
(assert (= (frog.one "owner") reem.id))
(assert (= (reem.one "home") home.id))
(assert (= (faris.one "home") home.id))
(assert (in reem.id (faris.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (= (frog.attribute "play" "baseline") "stalk"))
(assert (= (frog.attribute "toy" "baseline") "string"))
(setv entry-room road.id anchor-facts #("eastgate-frog" "reem-moss" "faris-moss" "eastgate-21-east-avenue" "east-avenue"))
(setv window "frog-space-window" box "frog-space-box" mat "frog-space-mat" shelf "frog-space-side-shelf" string "frog-space-string" main "frog-space-main-board" side "frog-space-side-board" stand "frog-space-public-stand" paper "frog-space-paper" note "frog-space-note")
(defn frog-answer [w] (cond (= (.get w.positions frog.id) box) (if (in "return-box" w.story) "Frog is back in the indoor box after leaving the mat." "Frog is in the indoor box; the mat is empty.") (= (.get w.positions frog.id) mat) "Frog is on the indoor mat after choosing to approach the string." True "Frog is inside the family home."))
(defn plan-answer [w] (cond (in "start-main" w.story) "Faris is using the larger board outside; Frog returned to the indoor box." (in "start-side" w.story) "Faris is using the smaller board outside; Frog remains on the indoor mat." (in "bring-main" w.story) "Faris brought out the larger board; his paper is not on it yet." (in "bring-side" w.story) "Faris brought out the smaller board; his paper is not on it yet." (in "return-box" w.story) "Frog returned to the box; Faris has not brought out a board yet." (in "choose-wait" w.story) "Faris chose to wait; Frog is still on the mat and the larger board remains inside." (in "choose-side" w.story) "Faris chose the smaller board; he has not brought it out yet." True "Faris has not yet chosen which drawing plan to use."))
(defn observation-answer [w] (cond (in "return-box" w.story) "Frog approached the string at the mat, then later returned to the box without being carried." (in "watch-frog" w.story) "Frog left the box and approached the string at the indoor mat on this occasion." (in "offer-string" w.story) "Reem has offered the string, but Frog has not yet approached it." True "The group has not yet watched Frog approach the string."))
(setv story-type (connected-story "Frog Makes Room" road.id
 "Frog is Reem's cat and rests inside the family home. Faris wants a board for a drawing outside. Through a view Reem opens at the doorway, the group can watch what Frog does when Reem offers a string near the indoor mat where the larger board is kept. Faris can wait to see if Frog moves before using that board, or bring out a smaller board from a separate shelf."
 "Watch Frog's actual movement, then carry out Faris's choice for the drawing."
 {"finish-main" #("larger-board-after-wait" "Frog returned to the box and Faris uses the larger board outside.") "finish-side" #("smaller-board-now" "Frog stays at the mat and Faris uses the smaller board outside.")}
 #((Beat "ask" "ask-frog" reem.id
 "On East Avenue, Faris says he wants to draw outside. Reem says Frog, her small cat, is resting inside the family home. ‘The larger drawing board is on Frog's mat,’ she says. ‘Let's see where Frog chooses to be before Faris tries to take it.’ The visitor may stay at the public doorway; the family home is not open for entry."
 "Reem offered a view from the public doorway." :pattern "ask ?thing about frog and the drawing")
 (Beat "open-view" "open-view" reem.id
 "Reem opens the view at the doorway and shows Faris where Frog is resting: in a familiar box inside. The indoor mat is nearby, with the larger drawing board beside it. A smaller board is on a separate indoor side shelf. Reem says the visitor can look from here but should not enter or reach toward Frog. Faris holds his own drawing paper outside."
 "Frog is visible in the indoor box and Faris has his paper." :after #("ask") :pattern "open the doorway view with ?thing" :reveal #(#(window road.id) #(stand road.id) #(paper faris.id)))
 (Beat "offer-string" "offer-string" reem.id
 "Reem makes a small movement with Frog's string toy near the indoor mat, keeping hold of the string. Frog remains in the box for the moment. ‘Frog likes to stalk string,’ Reem says, ‘but can choose to stay there.’ Faris watches from outside rather than asking the cat to move on command. The larger board stays on the mat."
 "Reem offered the string; Frog is still in the box." :after #("open-view") :pattern "offer the string with ?thing")
 (Beat "watch-frog" "watch-frog" faris.id
 "Frog leaves the box and walks to the indoor mat, watching the string. Reem keeps hold of the toy and lets Frog stop there. Faris notices that the cat is now beside the larger board he wanted. Reem says this is what Frog chose on this occasion, not a promise that the same movement will work every time. Nobody carries or pushes the cat."
 "Frog chose to approach the string and is now beside the larger board." :after #("offer-string") :pattern "watch frog approach with ?thing" :reveal #(#(frog.id mat)))
 (Beat "check-boards" "check-boards" faris.id
 "Faris points out the larger board on Frog's mat and the smaller board at the separate side shelf. He does not reach across Frog. Reem says he can wait to see if the cat leaves before fetching the larger board, or bring the smaller one from the other shelf. Both boards belong to this drawing practice; the visitor stays at the doorway."
 "Faris checked the two actual board places." :after #("watch-frog") :pattern "check the board places with ?thing")
 (Beat "choose-wait" "choose-wait" faris.id
 "Faris chooses to wait for the larger board. ‘I would like the room it gives me, if Frog moves on,’ he says. Reem agrees to wait quietly rather than make the cat leave. Frog is still on the mat and the board is still inside. Choosing to wait has not moved Frog or fetched the board."
 "Faris chose to wait; Frog and the larger board have not moved." :after #("check-boards") :group "plan" :pattern "choose to wait for the larger board with ?thing")
 (Beat "return-box" "return-box" reem.id
 "Reem keeps the string in her hand and the group waits without reaching toward Frog. After a little while, Frog walks back to the familiar indoor box and settles there. Faris sees the mat is now clear. Reem says the cat chose to return on this occasion; waiting is not a guarantee that Frog will always move on a schedule."
 "Frog returned to the box without being carried." :after #("choose-wait") :pattern "wait while frog moves with ?thing" :reveal #(#(frog.id box)))
 (Beat "bring-main" "bring-main" faris.id
 "With Frog resting in the box, Faris goes into his family room, takes the larger board from the now-clear mat and brings it outside to the public stand. He comes back to the doorway. Reem keeps hold of the string. The visitor remains outside; Faris lives in the home. His drawing paper is still in his hands."
 "Faris brought out the larger board after Frog moved." :after #("return-box") :pattern "bring out the larger board with ?thing" :reveal #(#(main stand)))
 (Beat "start-main" "start-main" faris.id
 "Faris puts his drawing paper on the actual larger board at the outside stand. Reem checks through the doorway that Frog remains in the indoor box. The group can inspect the board and paper outside. Frog's earlier approach explains why Faris waited, but no one claims the cat moved because a board was wanted."
 "Faris's paper is on the larger board outside; Frog is in the box." :after #("bring-main") :pattern "start on the larger board with ?thing" :reveal #(#(paper main)))
 (Beat "finish-main" "finish-main" reem.id
 "Reem sees Faris's page on the larger board at the outside stand. Frog rests in the indoor box, and Reem still has the string. Faris says waiting worked for him today because he wanted more drawing room. The visitor has watched from the doorway and has not entered the family home."
 "The larger board is in use outside after Frog returned to the box." :after #("start-main") :pattern "finish the larger drawing with ?thing")
 (Beat "choose-side" "choose-side" faris.id
 "Faris chooses the smaller board from the side shelf. ‘I can start now and leave Frog's mat alone,’ he says. Reem agrees he can fetch his own board. Frog is still on the mat; the smaller board is still on its indoor shelf, and Faris has not yet brought it outside."
 "Faris chose the smaller board; neither the cat nor board has moved yet." :after #("check-boards") :group "plan" :pattern "choose the smaller board with ?thing")
 (Beat "bring-side" "bring-side" faris.id
 "Faris goes into his family room and takes the actual smaller board from its separate side shelf. He brings it to the public stand and returns to the doorway without reaching across Frog's mat. Frog remains there, watching Reem's held string. Faris still has his drawing paper; the board is outside but the drawing has not begun."
 "The smaller board is outside while Frog remains on the mat." :after #("choose-side") :pattern "bring out the smaller board with ?thing" :reveal #(#(side stand)))
 (Beat "start-side" "start-side" faris.id
 "Faris puts his drawing paper on the actual smaller board at the outside stand. Reem keeps the string in her hand and watches Frog at the indoor mat. The larger board remains on the mat. Faris has less drawing room than he wanted, but he can begin without asking the cat to leave."
 "Faris's paper is on the smaller board outside; Frog remains at the mat." :after #("bring-side") :pattern "start on the smaller board with ?thing" :reveal #(#(paper side)))
 (Beat "finish-side" "finish-side" reem.id
 "Reem sees Faris's page on the smaller board at the outside stand. Frog remains at the indoor mat, and she keeps hold of the string while watching the cat. Faris says he chose a smaller space so he could start without disturbing Frog. The visitor has stayed at the public doorway."
 "The smaller board is in use outside while Frog remains at the mat." :after #("start-side") :pattern "finish the smaller drawing with ?thing")
 (Beat "detail-home" "detail-home" reem.id
 "Reem says Frog is her cat and lives with the family at 21 East Avenue. The home is for family. Reem opened a view from the doorway; she did not invite the visitor inside. Faris is her child and lives there, so he can fetch his own board from the family room. The visitor does not need to enter or handle Frog."
 "Reem described the family home and the doorway view." :after #("open-view") :pattern "ask ?thing about the family room")
 (Beat "detail-frog" "detail-frog" reem.id
 "Reem says Frog is a small two-year-old cat who likes to stalk a string. A familiar box gives Frog somewhere to rest. She holds the toy and watches rather than pulling the cat from the box or promising a response. The group can report where Frog actually chose to go during this visit."
 "Reem described Frog's own choices." :after #("open-view") :pattern "ask ?thing about frog")
 (Beat "detail-string" "detail-string" reem.id
 "Reem says the string is a toy she keeps in her hand for this short play. Frog approached it at the mat on this occasion. Reem can stop moving it without assuming the cat must go to a particular place. She stays with the toy and cat; Faris does not leave the string for Frog unattended."
 "Reem described the supervised string play." :after #("watch-frog") :pattern "ask ?thing about the string")
 (Beat "detail-movement" "detail-movement" faris.id
 "Faris remembers Frog resting in the box, then walking to the mat after Reem offered the string. He saw the actual approach rather than being told the cat would be sure to move. Frog was beside the larger board afterward. Faris wanted to avoid reaching across that mat while deciding what to use for his drawing."
 "Faris described the movement he observed." :after #("watch-frog") :pattern "ask ?thing about frogs movement")
 (Beat "detail-choice" "detail-choice" faris.id
 "Faris compares the two plans. Waiting might give him the larger board if Frog chooses to move away; using the smaller board from a separate shelf lets him begin without asking the cat to leave. Neither plan treats the string as a command. The chosen board must be brought out before he puts his paper on it."
 "Faris compared waiting and the smaller board." :after #("check-boards") :pattern "ask ?thing about the drawing plans")
 (Beat "detail-main" "detail-main" faris.id
 "Faris says the larger board is normally kept on the indoor mat. It gives him more room for his drawing. He does not want to reach across Frog to get it while the cat is settled there. If Frog chooses to move to the box, Faris can fetch the board himself from his family room. He has not promised that waiting will make the cat move."
 "Faris described the larger board." :after #("check-boards") :pattern "ask ?thing about the larger board")
 (Beat "detail-side" "detail-side" faris.id
 "Faris says the smaller board is normally kept at a separate shelf away from Frog's mat. He can take it from his family room and bring it to the outside stand. It gives him less drawing space, but does not require reaching across the cat. A decision to use it is separate from actually bringing it out and putting paper on it."
 "Faris described the smaller board." :after #("check-boards") :pattern "ask ?thing about the smaller board")
 (Beat "detail-box" "detail-box" reem.id
 "Reem points through the open doorway view to Frog's familiar indoor box. It is a place for the cat to rest, not somewhere visitors should reach. Frog left it voluntarily to approach the string. Reem says the box remains available if the cat chooses to return; she does not use it to promise a particular next movement."
 "Reem described the indoor box." :after #("watch-frog") :pattern "ask ?thing about frogs box")
 (Beat "detail-view" "detail-view" reem.id
 "Reem says the public doorway gives the group a view into the family room without giving the visitor access to the home. The cat, box and mat remain inside. The outside stand is for Faris's drawing board. Looking from the doorway is different from entering the room or reaching for Frog."
 "Reem described the doorway view." :after #("open-view") :pattern "ask ?thing about the doorway view")
 (Beat "detail-paper" "detail-paper" faris.id
 "Faris says he has his own drawing paper outside. A board will give it a place to rest, but the paper does not move onto either board until he places it there. He can use a larger or smaller surface depending on his choice and what Frog actually does. Reem remains responsible for the cat and the string."
 "Faris described his paper and the board action." :after #("check-boards") :pattern "ask ?thing about the drawing paper")
 ) :rooms [road.id home.id] :closed [home.id] :cast {reem.id road.id faris.id road.id}
 :props {frog.id box box home.id mat home.id shelf home.id string reem.id main mat side shelf window None stand None paper None note None}
 :local {window (Entity "feature" "the open doorway view" #("doorway view" "view") "A view into the family room from the public doorway.") box (Entity "feature" "Frog's indoor box" #("frog box" "box") "Frog's familiar resting box, inside the family home.") mat (Entity "feature" "Frog's indoor mat" #("frog mat" "mat") "Frog's indoor mat, where the larger board is normally kept.") shelf (Entity "feature" "the indoor side shelf" #("side shelf" "shelf") "An indoor shelf away from Frog's mat.") string (Entity "feature" "Frog's string toy" #("string toy" "string") "The string Reem keeps in her hand during play.") main (Entity "feature" "the larger drawing board" #("larger board") "Faris's larger drawing board.") side (Entity "feature" "the smaller drawing board" #("smaller board") "Faris's smaller drawing board.") stand (Entity "feature" "the outside drawing stand" #("drawing stand" "stand") "A public place for Faris's chosen board.") paper (Entity "feature" "Faris's drawing paper" #("drawing paper" "paper") "Faris's separate drawing paper.") note (Entity "feature" "the drawing plan note" #("drawing note") "A note about the drawing plan.")}
 :fixtures [frog.id window box mat shelf string main side stand paper note] :open-holders {box "in" mat "on" shelf "on" main "on" side "on" stand "on"} :aliases {frog.id #("frog" "cat") reem.id #("reem") faris.id #("faris")}
 :answers {"where is frog" frog-answer "what did faris choose" plan-answer "what did frog do" observation-answer "where is the larger board" (fn [w] (at-item w main)) "where is the smaller board" (fn [w] (at-item w side))} :village v))
(defclass FrogSpace [story-type]
 (defn here? [self id]
  (if (and (= self.location road.id) (in "open-view" self.story) (in id [frog.id box mat shelf main side string]) (not (in (.get self.positions id) [stand]))) True (.here? (super) id)))
 (defn description [self id] (cond (and (= id frog.id) (= (.get self.positions frog.id) box)) "Frog is resting in the indoor box, visible from the doorway." (and (= id frog.id) (= (.get self.positions frog.id) mat)) "Frog is at the indoor mat, visible from the doorway." (= id string) "Reem holds Frog's string toy during the supervised play." True (.description (super) id))))
(setv story-type FrogSpace)
(setv common #("ask reem about frog and the drawing" "open the doorway view with reem" "offer the string with reem" "watch frog approach with faris" "check the board places with faris"))
(setv walkthroughs {"finish-main" (+ common #("choose to wait for the larger board with faris" "wait while frog moves with reem" "bring out the larger board with faris" "start on the larger board with faris" "finish the larger drawing with reem")) "finish-side" (+ common #("choose the smaller board with faris" "bring out the smaller board with faris" "start on the smaller board with faris" "finish the smaller drawing with reem"))})
(setv optional-walkthroughs {"finish-main" (+ common #("ask reem about the family room" "ask reem about frog" "ask reem about the string" "ask faris about frogs movement" "ask faris about the drawing plans" "ask faris about the larger board" "ask faris about the smaller board" "ask reem about frogs box" "ask reem about the doorway view" "ask faris about the drawing paper" "choose to wait for the larger board with faris" "wait while frog moves with reem" "bring out the larger board with faris" "start on the larger board with faris" "finish the larger drawing with reem"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
