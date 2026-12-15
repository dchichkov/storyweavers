"Nell watches where Flick chooses to stand before using the cat's brush."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) flick (v.fact "dovecote-flick") brush (v.fact "dovecote-flick-brush") nell (v.fact "nell-reed") jo (v.fact "jo-reed") home (v.one flick.id "home") road (v.one home.id "street") box "flick-brush-rest-box" mat "flick-brush-open-mat" turn "flick-brush-turn-place" hook "flick-brush-hook" tray "flick-brush-tray" chair "flick-brush-wait-chair" marker "flick-brush-wait-marker" fur "flick-brush-loose-fur" note-a "flick-brush-short-note" note-b "flick-brush-wait-note")
(assert (= "cat" (get flick.fields "species")))
(assert (= 3 (get flick.fields "age")))
(assert (= nell.id (flick.one "owner")))
(assert (= nell.id (brush.one "owner")))
(assert (= flick.id (brush.one "used-with")))
(assert (= #(home.id "hook") (v.initial-placement brush.id)))
(assert (brush.allowed? "shift" nell.id))
(assert (brush.allowed? "lend" nell.id))
(assert (not (brush.allowed? "take" jo.id)))
(assert (in jo.id (nell.targets "child")))
(assert (= "family" (get home.fields "access")))
(defn flick-answer [w]
 (cond (= (.get w.positions flick.id) turn) "Flick stepped away to the turn place after the brief brush." (= (.get w.positions flick.id) mat) "Flick is standing on the open mat and can leave it." (= (.get w.positions flick.id) box) "Flick is in its familiar rest box." True "Flick is inside the family home; the visit has not yet begun."))
(defn brush-answer [w]
 (cond (= (.get w.positions brush.id) tray) (if (in "one-stroke" w.story) "Nell's brush is on the tray after one stroke; a little loose fur is on it." "Nell's brush is on the tray; it has not been used in this visit.") (= (.get w.positions brush.id) hook) "Nell's brush is at the family hook." (= (.get w.positions brush.id) nell.id) "Nell has her own brush." True "The brush has not been brought out."))
(defn agreement-answer [w]
 (cond (and (in "wait-chair" w.story) (!= w.location home.id)) "The visitor agreed to wait at the chair, then left; the visit ended." (in "one-stroke" w.story) "The visitor agreed to stay at the chair while Nell watched Flick, and kept that position during the check." (in "wait-chair" w.story) "The visitor agreed to wait at the chair and is there while Nell watches Flick." (in "choose-short" w.story) "The visitor did not promise to wait at the chair; Nell chose to leave the brush on its hook." (in "choose-wait" w.story) "The visitor agreed to wait at the chair, but has not yet taken the waiting place." True "The visitor has not chosen whether to wait at the chair."))
(setv base (connected-story "Flick's Waiting Place" road.id
 "Flick is Nell's shy cat. Nell invites a visitor for one quiet visit and asks that nobody reach into Flick's box. Jo offers a chair away from the open mat. The visitor can agree to wait there while Nell watches where Flick chooses to stand, or say that a longer wait does not work and let the brush wait too."
 "Hear the terms of the visit, choose whether to wait, and let Nell respond to Flick's actual position."
 {"finish-brush" #("finish-brush" "Flick approaches the mat, receives one brief stroke, and steps away.") "finish-rest" #("finish-rest" "The visitor chooses a shorter visit and the brush stays at its hook.")}
 #(
 (Beat "ask-nell" "ask-nell" nell.id
 "Nell lives at 21 Dove Street and looks after her three-year-old cat Flick. ‘Flick is shy and rests in a familiar box,’ she says. ‘I have a brush for the cat, but I do not pull Flick out for it.’ Jo, Nell's child, is at home too. Nell says a visitor may ask about one quiet visit, with room for the cat to stay or move."
 "Nell describes Flick's box and offers to discuss a quiet visit." :pattern "ask ?thing about flick")
 (Beat "ask-jo" "ask-jo" jo.id
 "Jo says they can place a visitor chair away from the box and a small mat where Nell can see Flick without blocking a way back. ‘The visitor doesn't need to approach the box,’ Jo says. Nell agrees that Flick should choose whether to leave it. Jo wants a clear agreement about waiting before arranging the chair."
 "Jo proposes a waiting chair and an open mat with a way back." :after #("ask-nell") :pattern "ask ?thing about a waiting place")
 (Beat "ask-brush" "ask-brush" nell.id
 "Nell says the tan wooden brush belongs to her and is kept on a hook at the family home. She may shift or lend it, but is not offering it to the visitor. She will decide whether to use it after seeing where Flick stands. ‘A brush being ready does not mean Flick has agreed to be brushed,’ she says."
 "Nell owns the brush and will handle it herself if the visit calls for it." :after #("ask-jo") :pattern "ask ?thing about flicks brush")
 (Beat "invite" "invite" nell.id
 "Nell invites you and Jo into the family home for one visit with her. ‘Please don't reach into Flick's box or handle the brush,’ she says. ‘We can talk about a waiting place inside before deciding what to do.’ The invitation ends when you leave the house; it does not allow a second entry. Nell goes in with Jo while Flick remains free in the familiar box."
 "Nell invited one visit and asked the visitor to leave the box and brush alone." :after #("ask-brush") :pattern "ask ?thing for one visit" :reveal #(#(nell.id home.id) #(jo.id home.id) #(box home.id) #(mat home.id) #(turn home.id) #(hook home.id) #(tray home.id) #(chair home.id) #(marker None) #(flick.id box) #(brush.id hook)))
 (Beat "settle" "settle" jo.id
 "Inside, Jo leaves the chair at the side of the room, away from both the box and the open mat. The route between the mat and box is clear. Nell's brush remains on its hook. Flick is in the box and can see the room. Jo asks the visitor to look from the chair area without reaching in; no one moves the cat or takes the brush."
 "The box, open mat, chair and brush hook are set apart." :after #("invite") :pattern "settle by the chair with ?thing")
 (Beat "first-look" "first-look" jo.id
 "Flick raises its head in the box and looks toward Nell, then settles its paws again. Jo says, ‘It looked, but it didn't come over.’ Nell agrees that this observation does not tell them what Flick will choose later. The mat remains empty, and Nell leaves the brush on its hook. The visitor has not yet agreed to wait for a longer check."
 "Flick looked from the box; it did not yet approach the mat." :after #("settle") :pattern "watch the first look with ?thing")
 (Beat "ask-place" "ask-place" jo.id
 "Jo shows the chair at the side and the open way from box to mat. ‘If you can stay at this chair while we watch, Flick won't need to pass a person standing over the mat,’ they say. The chair is a place for the visitor, not a wall around the cat. Nell says the visitor may say no; they would then leave the brush for another time."
 "Jo asks whether the visitor can wait at the chair during the check." :after #("first-look") :pattern "ask ?thing about the chair")
 (Beat "ask-signal" "ask-signal" nell.id
 "Nell explains what she will watch. If Flick stays in the box, she will not reach in. If the cat comes out and stands beside the brush, she may offer it briefly, and she will stop when Flick moves away. ‘A look by itself isn't a request,’ she says. Jo repeats that the cat is free to walk back to the box at any point."
 "Nell will watch the cat's position and stop if Flick moves away." :after #("ask-place") :pattern "ask ?thing about the brush offer")
 (Beat "check-path" "check-path" jo.id
 "Jo walks the empty route beside the mat, then returns to the side chair. The chair does not stand between the box and mat, and the turn place gives Flick another way to leave. Jo does not put the cat on the mat. Nell points out that a clear route makes movement possible; it does not promise that Flick will use it."
 "Jo checked that the path and the turn away remain clear." :after #("ask-signal") :pattern "check the open path with ?thing")
 (Beat "discuss" "discuss" nell.id
 "Nell asks whether the visitor can wait at the chair while she watches Flick's choice. If so, she can bring her brush to a tray beside the mat and wait without reaching toward the box. If a longer wait does not work, the visitor can say so and the brush will stay on its hook. Jo says either answer is welcome; neither requires Flick to leave the box."
 "The visitor may agree to the chair wait or choose a shorter visit." :after #("check-path") :pattern "discuss the visit with ?thing")
 (Beat "choose-wait" "choose-wait" jo.id
 "You agree to wait at Jo's chair during the check and not reach into the box or handle the brush. Jo thanks you and says Nell will make the care decision. Flick stays in the box for this agreement; the brush is still on its hook. The chair is available but the visitor has not yet settled into the waiting place."
 "The visitor agreed to the chair wait; Flick remains in the box." :after #("discuss") :group "choice" :pattern "agree to wait with ?thing")
 (Beat "wait-chair" "wait-chair" jo.id
 "You settle at the side chair. Jo puts a small waiting marker on its seat to make the agreed position easy to inspect, then stays nearby. The box-to-mat route remains open. Flick is still in the box; Nell has not yet moved the brush. The group pauses without calling or pulling the cat."
 "The visitor waits at the chair while Flick stays free in the box." :after #("choose-wait") :pattern "wait at the chair with ?thing" :reveal #(#(marker chair)))
 (Beat "set-brush" "set-brush" nell.id
 "Nell takes her own brush from its hook and places it on the tray beside the open mat. She sits back and leaves the way to the box clear. Flick remains in the box while she moves the brush; the visitor remains at the agreed chair. Jo can inspect the real brush on the tray before the group watches what the cat does."
 "Nell placed her brush on the tray and did not reach into the box." :after #("wait-chair") :pattern "set the brush beside the mat with ?thing" :reveal #(#(brush.id tray)))
 (Beat "watch-approach" "watch-approach" jo.id
 "Flick leaves the box on its own, walks to the open mat and pauses beside the tray. The visitor stays at the chair and Jo does not follow. Nell waits while Flick sniffs the brush and remains standing near it. ‘Flick came to this place today,’ she says, ‘and can leave it again.’ No stroke has happened yet; the actual cat, mat and brush remain available to inspect."
 "Flick voluntarily walked from the box to stand beside the brush." :after #("set-brush") :pattern "watch flick approach with ?thing" :reveal #(#(flick.id mat)))
 (Beat "one-stroke" "one-stroke" nell.id
 "Nell picks up her brush and, while Flick remains beside her on the mat, gives one gentle stroke. A little loose fur stays in the brush. Flick then turns and walks to the open turn place. Nell stops immediately and places the brush back on the tray. She does not follow Flick or ask the visitor to hold it. Jo says the visitor kept the agreed waiting place throughout."
 "Nell gave one stroke and stopped when Flick walked away." :after #("watch-approach") :pattern "offer one stroke with ?thing" :reveal #(#(flick.id turn) #(fur brush.id)))
 (Beat "finish-brush" "finish-brush" nell.id
 "Nell leaves the brush on the tray with the loose fur visible and writes ONE STROKE; FLICK WALKED AWAY on a note nearby. Flick remains free at the turn place, and the visitor is still at the agreed chair. ‘That was today's choice, not a promise about another day,’ Nell says. Jo agrees the cat was never carried or kept on the mat."
 "The brush and note record the brief stroke; Flick remains free away from the mat." :after #("one-stroke") :pattern "finish the brush visit with ?thing" :reveal #(#(note-a tray)))
 (Beat "choose-short" "choose-short" jo.id
 "You say you cannot stay at the chair for the longer check. Jo accepts the answer without asking you to promise otherwise. Nell decides not to set out the brush while the visit is ending; it stays on its hook. Flick remains in the box during this conversation, and the cat's position does not require a person to reach in."
 "The visitor chose a shorter visit; the brush remains at its hook." :after #("discuss") :group "choice" :pattern "choose the shorter visit with ?thing")
 (Beat "watch-rest" "watch-rest" jo.id
 "Jo watches from the side as Flick stretches in the box and settles again. Nell does not call the cat out or reach into the box. She points to her brush, still on its hook, and says another offer can wait for a different visit. Jo writes a note that Flick rested and no brushing was offered; the cat has not promised anything for later."
 "Flick remained in the box and Nell did not offer a brush." :after #("choose-short") :pattern "watch the rest with ?thing" :reveal #(#(note-b tray)))
 (Beat "finish-rest" "finish-rest" nell.id
 "Nell reads Jo's note: RESTED IN BOX; BRUSH NOT OFFERED. The original brush stays on its family hook, and Flick stays in the box with a clear way out. The visitor did not agree to a wait they could not make. Nell says she can offer the brush another time if Flick approaches, without promising what the cat will do."
 "Flick rests in the box and the brush stays on its hook." :after #("watch-rest") :pattern "finish the shorter visit with ?thing")
 (Beat "ask-first-late" "ask-first-late" jo.id
 "Jo recalls Flick raising its head in the box and looking toward Nell before the group made a choice. The cat settled its paws again. ‘That was a look, not a walk to the mat,’ Jo says. What Flick did later was a separate observation, and the first look did not tell them what would happen."
 "Jo recalls the first look without claiming a later movement." :after #("discuss") :pattern "ask ?thing about the first look")
 (Beat "ask-owner-late" "ask-owner-late" nell.id
 "Nell says Flick's tan wooden brush belongs to her and normally stays on its hook at the family home. She can lend it, but has not offered it to the visitor. Nell handles it herself if she chooses to offer a stroke. The brush is separate from Flick's choice to stay in or leave the box."
 "Nell remains responsible for the original brush." :after #("discuss") :pattern "ask ?thing about brush ownership")
 (Beat "ask-path-late" "ask-path-late" jo.id
 "Jo says the open route connects the rest box and the mat, with a turn place where Flick can leave the mat. The chair is at the side rather than blocking that route. A clear way does not tell them whether Flick will walk it; it lets the cat choose without being carried."
 "Jo distinguishes an open route from a promised walk." :after #("discuss") :pattern "ask ?thing about the clear path")
 ) :rooms [road.id home.id] :cast {nell.id road.id jo.id road.id}
 :props {flick.id home.id brush.id home.id box None mat None turn None hook None tray None chair None marker None fur None note-a None note-b None}
 :local {box (Entity "feature" "Flick's rest box" #("rest box" "box") "Flick's familiar box, which visitors leave undisturbed.") mat (Entity "feature" "open brushing mat" #("mat" "brushing mat") "A mat with a clear path back to the box and room to turn away.") turn (Entity "feature" "open turn place" #("turn place") "A clear place where Flick can move away from the mat.") hook (Entity "feature" "family brush hook" #("brush hook" "hook") "The family's hook for Nell's brush.") tray (Entity "feature" "brush work tray" #("brush tray" "tray") "A tray beside the open mat.") chair (Entity "feature" "side waiting chair" #("chair" "waiting chair") "Jo's waiting chair is away from the cat's route.") marker (Entity "item" "visitor waiting marker" #("waiting marker") "Jo's marker indicates the visitor's agreed chair position.") fur (Entity "item" "small brush trace" #("brush trace" "loose fur" "fur") "A little fur left in Nell's brush after one stroke.") note-a (Entity "item" "brief brush note" #("brush note") "ONE STROKE; FLICK WALKED AWAY.") note-b (Entity "item" "rest without brushing note" #("rest note") "RESTED IN BOX; BRUSH NOT OFFERED.")}
 :fixtures [flick.id brush.id box mat turn hook tray chair marker fur note-a note-b] :open-holders {box "in" mat "on" turn "on" hook "on" tray "on" chair "on" brush.id "on"} :aliases {nell.id #("nell") jo.id #("jo") flick.id #("flick") brush.id #("brush" "flicks brush")} :answers {"flick" flick-answer "brush" brush-answer "agreement" agreement-answer "where is the brush" (fn [w] (at-item w brush.id))} :village v))
(defclass FlickWait [base]
 (defn before-travel [self target]
  (when (and (= target home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Nell before entering.")))
  (when (and (= target home.id) (in home.id self.visited)) (raise (RuleError "The one visit ended when you left. Ask Nell another day.")))
  (when (and (= self.location home.id) (= target road.id) (not self.ending)) (setv (get self.positions marker) None))
  (.before-travel (super) target)))
(setv story-type FlickWait entry-room road.id anchor-facts #("dovecote-flick-brush" "dovecote-flick" "nell-reed" "jo-reed" "dovecote-21-dove-street" "dove-street"))
(setv common #("ask nell about flick" "ask jo about a waiting place" "ask nell about flicks brush" "ask nell for one visit" "go to 21 dove street" "settle by the chair with jo" "watch the first look with jo" "ask jo about the chair" "ask nell about the brush offer" "check the open path with jo" "discuss the visit with nell"))
(setv walkthroughs {"finish-brush" (+ common #("agree to wait with jo" "wait at the chair with jo" "set the brush beside the mat with nell" "watch flick approach with jo" "offer one stroke with nell" "finish the brush visit with nell")) "finish-rest" (+ common #("choose the shorter visit with jo" "watch the rest with jo" "finish the shorter visit with nell"))})
(setv optional-walkthroughs {"finish-brush" (+ common #("ask jo about the first look" "ask nell about brush ownership" "ask jo about the clear path" "agree to wait with jo" "wait at the chair with jo" "set the brush beside the mat with nell" "watch flick approach with jo" "offer one stroke with nell" "finish the brush visit with nell"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
