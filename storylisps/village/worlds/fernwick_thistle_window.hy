"Thistle sees a toy only after the screen moves."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) cat (v.fact "fernwick-thistle") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") home (v.fact "fernwick-21-fern-road") road (v.one home.id "street") brush (v.fact "fernwick-thistle-brush") window "thistle-window-view" left "thistle-window-left" right "thistle-window-right" screen "thistle-window-screen" closed-side "thistle-window-closed-side" open-side "thistle-window-open-side" toy "thistle-window-toy" hook "thistle-window-hook" brush-hook "thistle-window-brush-hook" waiting "thistle-window-waiting" note "thistle-window-note" open-note "thistle-window-open-note" pause-note "thistle-window-pause-note" marker "thistle-window-marker" box "thistle-window-box")
(assert (= "cat" (get cat.fields "species")))
(assert (= hal.id (cat.one "owner")))
(assert (= home.id (cat.one "home")))
(assert (= hal.id (brush.one "owner")))
(assert (= home.id (brush.one "kept-at")))
(assert (brush.allowed? "shift" hal.id))
(assert (not (brush.allowed? "take" ivy.id)))
(assert (= "family" (get home.fields "access")))
(assert (in ivy.id (home.targets "residents")))
(defn cat-answer [w] (cond (= (.get w.positions cat.id) left) "Thistle is on the left side of the inside window seat." (= (.get w.positions cat.id) right) "Thistle is on the right side of the inside window seat." (= (.get w.positions cat.id) box) "Thistle has returned to its resting box inside the family home." True "Thistle is inside the family home before the window game."))
(defn seeing-answer [w] (cond (in "finish-pause" w.story) "The screen is closed for the rest; Thistle has returned to its box." (in "finish-open" w.story) "The screen is open and Thistle can see the stopped toy at the right side." (in "reveal-toy" w.story) "The screen is open; Thistle can now see the toy on the right." (in "hide-toy" w.story) "The screen hides the toy from Thistle; the toy has been placed behind it." True "The toy has not yet been placed behind the screen for the game."))
(defn move-answer [w] (cond (in "watch-move" w.story) "When the screen opened, Thistle saw the toy and moved from the left side to the right; that is one observed move." (in "reveal-toy" w.story) "The screen is open; the group has not yet watched Thistle's next move." True "The group has not yet watched the move after the screen opens."))
(setv story-type (connected-story "When the Screen Moves" road.id
 "From outside 21 Fern Road, Ivy wants to play a small looking game with Thistle while Hal stays inside with the cat. A screen hides the next position of a string toy. They agree to wait until the toy can actually be seen before watching for a response, and to let Thistle stop whenever it chooses."
 "Check the window and the hidden toy, watch Thistle after the screen moves, and help Hal choose another quiet look or a rest."
 {"finish-open" #("finish-open" "Thistle stays at the right side beside the stopped toy with the screen open.") "finish-pause" #("finish-pause" "The toy is put away and Thistle returns to its resting box.")}
 #(
 (Beat "ask-ivy" "ask-ivy" ivy.id
 "Ivy is outside her family home on Fern Road. She can see Thistle through the closed window and wants to play a looking game, but the shy cat is resting inside. ‘I do not want to knock on the glass,’ she says. Hal, Thistle's owner, speaks to her from the doorway and agrees to stay inside with the cat and its toy. The visitor can watch from the public road without entering the house."
 "Ivy wants to watch a quiet game from outside while Hal remains with Thistle." :pattern "ask ?thing about thistle")
 (Beat "ask-hal" "ask-hal" hal.id
 "Hal says Thistle likes to stalk a string toy, but today it may watch, move, or leave the game. He will hold the string himself and keep the family door shut during play. Ivy may tell him what she sees through the window; neither she nor the visitor needs to touch the cat. Hal says a single response will tell them what happened once, not what Thistle will always do."
 "Hal will handle the toy and let Thistle choose whether to respond." :after #("ask-ivy") :pattern "ask ?thing about the game")
 (Beat "check-home" "check-home" hal.id
 "Hal explains that the family home is private and remains closed to the visitor. Thistle's brush belongs to him and is kept inside on its hook; he may move or lend it, but Ivy cannot take it. This game uses a separate string toy, so the brush stays inside. Ivy checks that her outside watching place leaves the front path clear for other people."
 "The private home remains closed and Thistle's brush stays on its hook." :after #("ask-hal") :pattern "check the home with ?thing" :reveal #(#(hook window) #(brush-hook window) #(brush.id brush-hook)))
 (Beat "check-window" "check-window" ivy.id
 "Ivy points to the window seat on the inside of the closed glass. Hal sets a small upright screen between its left and right sides. Both sides and the screen can be seen from the outside watching place, but a cat on the left cannot see a small toy behind the screen on the right. Hal checks that the window stays closed and the cat can leave the seat for its box."
 "The inside screen can hide a toy on the right from the left side." :after #("check-home") :pattern "check the window with ?thing" :reveal #(#(window road.id) #(hal.id window) #(left window) #(right window) #(closed-side window) #(open-side window) #(screen closed-side) #(box window) #(waiting road.id)))
 (Beat "bring-cat" "bring-cat" hal.id
 "Inside, Hal opens the way to the window seat and calls Thistle once. The cat walks onto the left side and sits there. Hal does not carry it or put its paws in place. The screen stands between the left and right sides, and the resting box remains available inside. Ivy watches without tapping the glass. Hal keeps the string toy in his hand for now."
 "Thistle came to the left side; the toy remains with Hal." :after #("check-window") :pattern "call thistle with ?thing" :reveal #(#(cat.id left) #(toy hal.id)))
 (Beat "test-screen" "test-screen" ivy.id
 "Ivy and Hal test the view before using the actual toy. Hal holds an empty card at the right side, then moves it behind the screen. From outside Ivy can see it, but Hal checks from the left side that the screen covers the card. He brings the card away again. Ivy says knowing where the card is from outside is different from knowing what Thistle can see from the left."
 "The screen hides an object at the right from the left side." :after #("bring-cat") :pattern "test the screen with ?thing" :reveal #(#(marker window)))
 (Beat "hide-toy" "hide-toy" hal.id
 "Hal slowly places the string toy on the right side behind the screen, keeping hold of the free end. Thistle remains on the left. Ivy can see the toy from outside, but the checked screen is between it and the cat. Hal asks her not to announce that Thistle has seen the toy yet. They will move the screen before watching for the next response."
 "The toy is behind the screen; Thistle has not yet been shown it." :after #("test-screen") :pattern "place the hidden toy with ?thing" :reveal #(#(toy right)))
 (Beat "make-rule" "make-rule" ivy.id
 "Ivy proposes a rule: wait until the screen opens and the toy is visible to Thistle before counting its next move as a response to that view. Hal agrees, adding that a cat might move for another reason or stay still. ‘We can say what we saw, not what it was thinking,’ he says. They will keep hands away from the glass and allow Thistle to leave."
 "The group will wait for the toy to become visible before watching the next move." :after #("hide-toy") :pattern "agree the looking rule with ?thing")
 (Beat "reveal-toy" "reveal-toy" hal.id
 "Hal lifts the screen clear without pulling the toy. Thistle remains at the left side for this instant, and the toy is on the right where the cat can now see it. Ivy checks that the screen is actually out of the view before asking what happens next. Hal says the group has not watched a response yet; opening the screen and observing the next move are separate steps."
 "The screen is open, but the next move has not yet been observed." :after #("make-rule") :pattern "open the screen with ?thing" :reveal #(#(screen open-side)))
 (Beat "watch-move" "watch-move" ivy.id
 "Ivy watches through the closed window. Thistle looks toward the now visible toy, walks from the left side to the right, and puts one paw near it. Hal holds the string still. Ivy reports the order: the screen opened, then the cat looked and moved. Hal agrees that this is one short observation; they cannot tell from it what the cat would have done if the toy had stayed hidden."
 "After the screen opened Thistle moved from the left to the right." :after #("reveal-toy") :pattern "watch the next move with ?thing" :reveal #(#(cat.id right) #(note window)))
 (Beat "discuss" "discuss" hal.id
 "Hal sees that Thistle is beside the toy. He can leave the screen open and keep the toy still for one more quiet look, or put the toy away and let Thistle return to its box. Ivy says she would like another look but does not need to make the cat perform. Hal will watch its movement and stop if it turns away. Both plans keep the window and family door closed."
 "Hal can leave the stopped toy visible or end the game for a rest." :after #("watch-move") :pattern "discuss the next turn with ?thing")
 (Beat "finish-open" "finish-open" hal.id
 "Hal leaves the screen open and the toy still. Thistle remains on the right side, looks once at the toy, then settles beside it without another move. Ivy describes only that brief second look. Hal keeps the string in his hand and will put it away after the visit; he has not yet done so. The window stays closed, the box remains available, and the brush stays on its hook."
 "Thistle stays by the stopped toy for a second quiet look." :after #("discuss") :group "ending" :pattern "leave the toy still with ?thing" :reveal #(#(open-note window)))
 (Beat "finish-pause" "finish-pause" hal.id
 "Hal lifts the toy away and puts it on a high inside hook, then returns the screen to its place. Thistle turns away from the window seat and walks to its resting box. Ivy says stopping is also a result: they saw one movement after the screen opened, and now the cat has chosen its box. The family door stays closed and the unused brush remains on its own hook."
 "The toy is put away and Thistle has gone to its box." :after #("discuss") :group "ending" :pattern "put the toy away with ?thing" :reveal #(#(toy hook) #(screen closed-side) #(cat.id box) #(pause-note window)))
 (Beat "ask-brush" "ask-brush" hal.id
 "Hal explains that Thistle's brush is his and is kept inside the family home. He may move it or lend it; Ivy cannot take it. He has left it on its own hook during this game. The toy has a different job, and watching the cat does not mean that it has agreed to be brushed. Hal can decide about grooming another time."
 "The brush stays inside and has not been used." :after #("check-home") :pattern "ask ?thing about the brush")
 (Beat "ask-rule" "ask-rule" ivy.id
 "Ivy repeats the agreed rule: first check that the screen is out of the way, then watch what Thistle actually does. From outside she could see behind the screen earlier, but that did not give the cat the same view. She says the group can describe the order without claiming to know why Thistle moved or predicting every later game."
 "Ivy distinguishes her outside view from the cat's view." :after #("make-rule") :pattern "ask ?thing about the rule")
 (Beat "ask-observation" "ask-observation" ivy.id
 "Ivy recalls the observed sequence: the screen opened, the toy became visible, and Thistle moved from the left side to the right. She knows this describes the first observed move only. The later choice can leave the cat at the toy or let it return to its box; neither choice changes what the group saw earlier."
 "The first observed move followed the screen opening." :after #("watch-move") :pattern "ask ?thing about the first move")
 ) :rooms [road.id home.id] :closed [home.id] :cast {hal.id road.id ivy.id road.id} :props {cat.id home.id brush.id home.id window None left None right None screen None closed-side None open-side None toy None hook None brush-hook None waiting None note None open-note None pause-note None marker None box None}
 :local {window (Entity "feature" "inside window view" #("window view") "The view through the closed window into the family home.") left (Entity "feature" "left window seat" #("left side") "The left side of the inside window seat.") right (Entity "feature" "right window seat" #("right side") "The right side of the inside window seat.") screen (Entity "feature" "inside window screen" #("window screen") "The small movable screen between the window-seat sides.") closed-side (Entity "feature" "closed screen place" #("closed screen place") "The inside position that hides the right side from the left.") open-side (Entity "feature" "open screen place" #("open screen place") "The inside position that leaves the view from left to right clear.") toy (Entity "feature" "Thistle's string toy" #("string toy") "A small string toy that Hal uses inside the family home.") hook (Entity "feature" "inside high hook" #("inside hook") "A high hook inside the family home.") brush-hook (Entity "feature" "inside brush hook" #("brush hook") "Thistle's brush hangs on its own hook inside the family home.") waiting (Entity "feature" "outside watching place" #("watching place") "A public watching place that leaves the family path clear.") note (Entity "item" "first move note" #("move note") "After the screen opened Thistle moved from left to right.") open-note (Entity "item" "open screen note" #("open note") "The screen is open and the toy is still.") pause-note (Entity "item" "rest note" #("rest note") "The toy is away and Thistle is in its box.") marker (Entity "item" "screen test card" #("test card") "The separate card used for a view test.") box (Entity "feature" "Thistle's inside box" #("inside box") "A resting box inside the family home.")}
 :fixtures [cat.id brush.id window left right screen closed-side open-side toy hook brush-hook waiting note open-note pause-note marker box] :open-holders {window "in" left "on" right "on" closed-side "on" open-side "on" hook "on" brush-hook "on" box "in"} :aliases {hal.id #("hal") ivy.id #("ivy") cat.id #("thistle") brush.id #("thistle brush")} :answers {"cat" cat-answer "seeing" seeing-answer "move" move-answer "where is the toy" (fn [w] (at-item w toy))} :village v))
(setv entry-room road.id anchor-facts #("fernwick-thistle" "fernwick-thistle-brush" "fernwick-21-fern-road" "fern-road" "hal-amin" "ivy-amin"))
(setv common #("ask ivy about thistle" "ask hal about the game" "check the home with hal" "check the window with ivy" "call thistle with hal" "test the screen with ivy" "place the hidden toy with hal" "agree the looking rule with ivy" "open the screen with hal" "watch the next move with ivy" "discuss the next turn with hal"))
(setv walkthroughs {"finish-open" (+ common #("leave the toy still with hal")) "finish-pause" (+ common #("put the toy away with hal"))})
(setv optional-walkthroughs {"finish-open" (+ common #("ask hal about the brush" "ask ivy about the rule" "ask ivy about the first move" "leave the toy still with hal"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
