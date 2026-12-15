"A Promise on Violet Row"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) ella (v.fact "ella-webb") zo (v.fact "zo-webb") dian (v.fact "dian-webb") home (v.one ella.id "home") violet (v.one home.id "street") rose (v.fact "rose-bend") place "violet-promise-place" board "violet-promise-board" picture "violet-promise-picture")
(assert (= "family" (get home.fields "access"))) (assert (= dian.id (ella.one "child"))) (assert (= zo.id (ella.one "grandchild"))) (assert (in rose.id (violet.targets "joins")))
(defn promise [w] (cond (in "choose-stay" w.story) "Ella changed the old wave promise and agreed to stay with Zo for another look on Violet Row." (in "choose-walk" w.story) "Ella changed the old wave promise and agreed to accompany Zo to Rose Bend." (in "tell-dian" w.story) "Ella has seen the circle and wants Zo to agree to a new plan; the old promise was to wait at Rose Bend and wave." (in "ask-zo" w.story) "Ella promised to wait at Rose Bend and wave; Zo has explained the small mark she wants Ella to see." True "Ella promised to wait at Rose Bend and wave; she has not yet heard what Zo wants her to see."))
(defn picture-answer [w] (if (in "look-picture" w.story) "Zo showed Ella a small circle in the corner of their own picture; Ella has seen it." "Zo has not yet shown Ella the small circle in their picture."))
(defn where-answer [w] (cond (in "walk" w.story) "Ella and Zo are together at Rose Bend; Dian remains on Violet Row, and Zo carries the board and picture." (in "choose-walk" w.story) "Ella and Zo are still on Violet Row; Zo holds the board and picture before the walk." (in "prepare" w.story) "Ella, Zo and Dian are at the clear public place on Violet Row; Zo's picture rests on their board." True "The group has not yet set out Zo's picture."))
(setv base (connected-story "A Promise on Violet Row" violet.id
 "Ella promised to wait at Rose Bend and wave, but Zo wants her to see a detail on their picture first. On the public side of Violet Row they can talk about the promise and agree whether to stay for another look or walk together to the bend."
 "Hear Zo's detail, let Ella change her promise with Zo's agreement, and follow the chosen plan."
 {"finish-stay" #("finish-stay" "Ella stays with Zo for another look on Violet Row.") "finish-walk" #("finish-walk" "Ella accompanies Zo and the picture to Rose Bend.")}
 #(
 (Beat "ask-ella" "ask-ella" ella.id
  "Ella promised to wait at Rose Bend and wave when Zo came along Violet Row. Zo has a small paper picture to show her. Ella thought a wave from the bend would let them both keep going. Dian asks whether Ella has heard what Zo actually wants to do with the picture."
  "Ella promised to wait at Rose Bend and wave when Zo came along Violet Row." :pattern "ask ?thing about the promise")
 (Beat "ask-dian" "ask-dian" dian.id
  "Dian says Violet Row joins Rose Bend, but a person around the bend is not necessarily in view from the family path. Ella agrees that waving cannot show Zo that she has seen the picture itself. Dian offers to stay with Zo while Ella considers another promise. Nobody needs to enter the family home."
  "Dian says Violet Row joins Rose Bend, but a person around the bend is not necessarily in view from the family path." :pattern "ask ?thing about the bend" :after #("ask-ella"))
 (Beat "ask-zo" "ask-zo" zo.id
  "Zo says the picture is their own. They want Ella to see a little mark in one corner before anyone carries it to Rose Bend. A distant wave would be kind, but would not let Ella look at the mark. Zo keeps the picture and asks Ella not to promise that it will be given away."
  "Zo says the picture is their own." :pattern "ask ?thing about the picture" :after #("ask-dian"))
 (Beat "prepare" "prepare" zo.id
  "Zo puts their picture on a small board at a clear place beside the family path on Violet Row. The place is outside the private home and leaves the path open. Ella and Dian stand with Zo. The board holds the actual picture while Zo decides how they want Ella to see it."
  "Zo puts their picture on a small board at a clear place beside the family path on Violet Row." :pattern "show the picture place with ?thing" :after #("ask-zo") :reveal #(#(place violet.id) #(board place) #(picture board)))
 (Beat "check-path" "check-path" dian.id
  "Dian points to the clear public place beside the path. From here Ella can stand with Zo and look at the picture on its board. The nearby family door stays closed to the visitor. Dian says the bend is a different place; a wave there cannot stand in for looking closely at the paper here."
  "Dian points to the clear public place beside the path." :pattern "check the violet row place with ?thing" :after #("prepare"))
 (Beat "ask-mark" "ask-mark" zo.id
  "Zo points to a small circle at the corner of the picture. They say it is the part they most want to show Ella. They do not ask anyone to decide what the picture means. Ella says she had promised a wave before she knew about the small circle and would like to change that promise with Zo's agreement."
  "Zo points to a small circle at the corner of the picture." :pattern "ask ?thing about the small mark" :after #("check-path"))
 (Beat "look-picture" "look-picture" ella.id
  "Ella comes beside Zo at the board and looks closely at their actual picture. Zo points to the small circle in the corner. Ella says, ‘I can see the circle now. I did not know you wanted me to see that before I offered to wait at the bend.’ Zo keeps their hand on the board and says Ella may tell Dian about the circle."
  "Ella comes beside Zo at the board and looks closely at their actual picture." :pattern "study the picture with ?thing" :after #("ask-mark"))
 (Beat "tell-dian" "tell-dian" ella.id
  "Ella tells Dian that Zo showed her a small circle in the corner of Zo's picture. Dian looks when Zo invites her and confirms she sees it too. Ella says her original promise was to wave from Rose Bend; now she wants Zo to choose whether they stay together here or take the picture with them to the bend."
  "Ella tells Dian that Zo showed her a small circle in the corner of Zo's picture." :pattern "tell dian about the circle with ?thing" :after #("look-picture"))
 (Beat "hear-zo" "hear-zo" zo.id
  "Zo says they would enjoy a little more time with Ella on Violet Row, or they could carry the picture to Rose Bend with her. Either choice is fine now that Ella has seen the circle. Zo wants to keep the picture and board in either plan. Dian agrees to hear the new promise rather than assume the old wave still settles everything."
  "Zo says they would enjoy a little more time with Ella on Violet Row, or they could carry the picture to Rose Bend with her." :pattern "ask ?thing about the new promise" :after #("tell-dian"))
 (Beat "hear-ella" "hear-ella" ella.id
  "Ella says she cannot both stay beside Zo here and already be waiting at Rose Bend. She is willing to change her old promise. If Zo wants to stay, Ella promises to stay for another look. If Zo wants to walk, Ella promises to accompany Zo to the bend, not wait there ahead of them. Dian agrees to the plan they choose."
  "Ella says she cannot both stay beside Zo here and already be waiting at Rose Bend." :pattern "ask ?thing about changing the promise" :after #("hear-zo"))
 (Beat "choose-stay" "choose-stay" zo.id
  "Zo chooses another look on Violet Row. Ella replaces the promise to wait ahead at the bend with a promise to stay beside Zo for the look. Dian stays too. Zo keeps the picture on their board at the clear public place. No one has gone to Rose Bend as part of the new plan."
  "Zo chooses another look on Violet Row." :pattern "choose another look with ?thing" :after #("hear-ella") :group "choice")
 (Beat "look-again" "look-again" ella.id
  "Ella and Zo look again at the actual picture. Zo points out the small circle a second time, then turns the board toward Dian. Ella remains beside them on Violet Row, keeping the revised promise. Zo says the picture can go back in their own hands when they are ready; there is no claim that it has been delivered elsewhere."
  "Ella and Zo look again at the actual picture." :pattern "look again with ?thing" :after #("choose-stay"))
 (Beat "finish-stay" "finish-stay" dian.id
  "Dian sees Ella and Zo still together at the clear place on Violet Row. Zo keeps their picture on its board; Ella has stayed for the look she promised. The earlier plan to wait alone at Rose Bend has been replaced. The private family door and path remain clear."
  "Dian sees Ella and Zo still together at the clear place on Violet Row." :pattern "finish the violet row look with ?thing" :after #("look-again") :group "ending")
 (Beat "choose-walk" "choose-walk" zo.id
  "Zo chooses to walk to Rose Bend with Ella and carry the picture on their board. Ella replaces her promise to wait ahead with a promise to accompany Zo. Dian will stay on Violet Row. Zo takes the board with its picture; the walk has not happened yet, and Ella is not already at the bend."
  "Zo chooses to walk to Rose Bend with Ella and carry the picture on their board." :pattern "choose the walk to the bend with ?thing" :after #("hear-ella") :group "choice" :reveal #(#(board zo.id)))
 (Beat "walk" "walk" ella.id
  "Ella and Zo walk together from Violet Row to the adjoining Rose Bend. Zo carries their board and picture; Ella stays with Zo instead of going ahead to wave. Dian remains on Violet Row. They reach Rose Bend together, with no claim that the picture has been given to anyone."
  "Ella and Zo walk together from Violet Row to the adjoining Rose Bend." :pattern "walk to rose bend with ?thing" :after #("choose-walk") :reveal #(#(ella.id rose.id) #(zo.id rose.id)))
 (Beat "finish-walk" "finish-walk" zo.id
  "At Rose Bend, Zo holds their picture on the board and Ella stands beside them. They have made the short walk together after Ella saw the circle. Dian remains on Violet Row. Ella kept the revised promise to accompany Zo; she did not wait ahead at the bend or give away the picture."
  "At Rose Bend, Zo holds their picture on the board and Ella stands beside them." :pattern "finish the walk with ?thing" :after #("walk") :group "ending")
 (Beat "ask-promise" "ask-promise" ella.id
  "Ella says she first offered to wait at Rose Bend and wave. She has since learned that Zo wanted her to see a small circle on their picture, and she has actually looked at it. She wants Zo's agreement before replacing the old promise with a specific new plan."
  "Ella says she first offered to wait at Rose Bend and wave." :pattern "ask ?thing about the old promise" :after #("tell-dian"))
 (Beat "ask-picture" "ask-picture" zo.id
  "Zo says the picture and its small board are theirs. They can show the picture while keeping it; nobody has permission to carry it away for them. Ella listens before choosing a plan. The board stays at the public place beside the family path while Zo decides."
  "Zo says the picture and its small board are theirs." :pattern "ask ?thing who keeps the picture" :after #("prepare"))
 (Beat "ask-dian-path" "ask-dian-path" dian.id
  "Dian points out the family path and the clear public place beside it. The home is a family place and the visitor does not need to enter. Dian says a promise to wait at a bend names a place, but it does not by itself promise that the people there can see a small mark on paper. Zo can decide where to show the picture while keeping the way to the door clear."
  "The group uses the public place beside the path, keeping the family door clear." :pattern "ask ?thing about the family path" :after #("check-path"))
 (Beat "ask-ella-change" "ask-ella-change" ella.id
  "Ella says she made the first offer because she thought a wave would be enough. Now she has heard Zo wanted her to see a small circle, she is glad she can say she was mistaken without pretending the old plan was kept. She asks Zo which new plan they would like. Dian says a changed promise can still be clear when everyone hears the new place and action."
  "Ella wants Zo to hear and choose the new plan." :pattern "ask ?thing why the promise changed" :after #("tell-dian"))

 ) :rooms [violet.id rose.id home.id] :closed [home.id] :cast {ella.id violet.id zo.id violet.id dian.id violet.id} :props {place None board None picture None}
 :local {place (Entity "feature" "the clear picture place" #("picture place") "A public place beside the family path, clear of the doorway.") board (Entity "feature" "Zo's picture board" #("picture board" "board") "Zo's small board for holding their picture.") picture (Entity "feature" "Zo's picture" #("picture") "Zo's own picture, with a small circle in one corner.")}
 :fixtures [place board picture] :open-holders {place "on" board "on"} :aliases {ella.id #("ella") zo.id #("zo") dian.id #("dian")} :answers {"what is ellas promise" promise "what did zo show ella" picture-answer "where are ella and zo" where-answer "where is zos picture" (fn [w] (at-item w picture))} :village v))
(defclass VioletPromise [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "walk") (not (in "choose-walk" self.story))) "Zo and Ella must agree to the walk before setting out.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-ella-change") (or (in "choose-stay" self.story) (in "choose-walk" self.story))) (.play-beat (super) (beat._replace :reply (promise self)))
  (and (= beat.id "ask-promise") (or (in "choose-stay" self.story) (in "choose-walk" self.story))) (.play-beat (super) (beat._replace :reply (promise self)))
  (and (= beat.id "ask-picture") (in "choose-walk" self.story)) (.play-beat (super) (beat._replace :reply "Zo keeps their picture on the board and carries it. Ella is going with Zo; nobody has been given the picture."))
  (and (= beat.id "ask-picture") (in "choose-stay" self.story)) (.play-beat (super) (beat._replace :reply "Zo keeps their picture on the board at the clear place on Violet Row. Ella is staying for another look; nobody has been given the picture."))
  True (.play-beat (super) beat))))
(setv story-type VioletPromise entry-room violet.id anchor-facts #("violet-row" "rose-bend" "primrose-25-violet-row" "ella-webb" "zo-webb" "dian-webb")
 walkthroughs {"finish-stay" #("ask ella about the promise" "ask dian about the bend" "ask zo about the picture" "show the picture place with zo" "check the violet row place with dian" "ask zo about the small mark" "study the picture with ella" "tell dian about the circle with ella" "ask zo about the new promise" "ask ella about changing the promise" "choose another look with zo" "look again with ella" "finish the violet row look with dian") "finish-walk" #("ask ella about the promise" "ask dian about the bend" "ask zo about the picture" "show the picture place with zo" "check the violet row place with dian" "ask zo about the small mark" "study the picture with ella" "tell dian about the circle with ella" "ask zo about the new promise" "ask ella about changing the promise" "choose the walk to the bend with zo" "walk to rose bend with ella" "go to rose bend" "finish the walk with zo")})
(setv optional-walkthroughs {"finish-stay" #("ask ella about the promise" "ask dian about the bend" "ask zo about the picture" "show the picture place with zo" "ask zo who keeps the picture" "check the violet row place with dian" "ask zo about the small mark" "study the picture with ella" "tell dian about the circle with ella" "ask ella about the old promise" "ask zo about the new promise" "ask ella about changing the promise" "choose another look with zo" "look again with ella" "finish the violet row look with dian")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
