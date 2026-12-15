"A cat's game has a beginning and an end."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) brass (v.fact "hazelcross-brass") huw (v.fact "huw-lang") ruth (v.fact "ruth-lang") home (v.fact "hazelcross-23-clock-lane") road (v.one home.id "street") brush (v.fact "hazelcross-brass-brush")
 pen "brass-pause-pen" box "brass-pause-box" start "brass-pause-start" end "brass-pause-end" toy "brass-pause-string" hand "brass-pause-hand" pouch "brass-pause-pouch" pause-note "brass-pause-note" rest-note "brass-rest-note" play-note "brass-play-note")
(assert (= "cat" (get brass.fields "species")))
(assert (= huw.id (brass.one "owner")))
(assert (= home.id (brass.one "home")))
(assert (= huw.id (brush.one "owner")))
(assert (= home.id (brush.one "kept-at")))
(assert (brush.allowed? "shift" huw.id))
(assert (not (brush.allowed? "take" ruth.id)))
(assert (= "family" (get home.fields "access")))
(assert (= huw.id (ruth.one "parent")))
(defn position-answer [w] (cond (= (.get w.positions brass.id) box) "Brass is in the resting box inside the closed pen." (= (.get w.positions brass.id) end) "Brass is at the far play mark inside the closed pen." (= (.get w.positions brass.id) start) "Brass is at the near play mark inside the closed pen." True "Brass is at home before Huw brings it to the pen."))
(defn response-answer [w] (cond (in "watch-pause" w.story) "Brass followed the moving string to the far mark, then stopped and looked back when Huw held it still." (in "move-toy" w.story) "Brass followed the moving string to the far mark; the quiet pause has not yet been watched." True "The short play and pause have not yet been observed."))
(defn plan-answer [w] (cond (in "finish-play" w.story) "Huw offered one more short movement; Brass followed it and the string was put away afterward." (in "finish-rest" w.story) "Huw ended the game after the pause; Brass went to its resting box and the string was put away." (in "choose-play" w.story) "Huw chose to offer one more short movement; Brass has not yet followed." (in "choose-rest" w.story) "Huw chose to end the game; the final rest check remains." True "Huw has not yet chosen what to do after the pause."))
(setv story-type (connected-story "Brass and the Still String" road.id
 "Huw and Ruth are preparing a short supervised game for Brass, their young cat, in a closed play pen beside their home on Clock Lane. Ruth wants to keep the string moving as long as Brass follows it. Huw asks her to try one movement and a quiet pause first, so they can see what the cat actually chooses."
 "Help Huw prepare the safe play place, watch Brass during a pause, and decide whether to offer one more move or end the game."
 {"finish-play" #("finish-play" "Brass follows one more movement, and Huw puts the string away afterward.") "finish-rest" #("finish-rest" "Huw puts the string away and Brass rests in its box.")}
 #(
 (Beat "ask-huw" "ask-huw" huw.id
 "Huw says Brass is his one-year-old cat and likes to stalk a moving string. ‘A game has to end as well as begin,’ he says. ‘I will hold the string and put it away after play. Ruth can watch and call a pause.’ He has a closed play pen for this supervised visit so the cat cannot run into the lane. Their family home remains private."
 "Huw will supervise the string game and keep Brass in a closed pen." :pattern "ask ?thing about brass")
 (Beat "ask-ruth" "ask-ruth" ruth.id
 "Ruth wants to see Brass jump. She says she might want to move the string again as soon as the cat reaches it. Huw asks her to call STOP after one short movement, then watch without pulling or calling the cat. ‘We can see whether it keeps going, stops, or chooses its box,’ he says. Ruth agrees to describe what she sees before asking for another move."
 "Ruth agrees to call a pause and describe Brass's response." :after #("ask-huw") :pattern "ask ?thing about the game")
 (Beat "prepare-pen" "prepare-pen" huw.id
 "Huw sets up the closed play pen beside the house and checks its cover and fastenings. A resting box sits inside; two small marks show a short path with room to turn. Ruth walks past the outside and checks the pen is clear of the lane and the family doorway. Huw says the string will be in his hand during play and in its pouch afterward, never left loose with the cat."
 "The pen is closed, has a rest box and short play path, and leaves the doorway clear." :after #("ask-ruth") :pattern "prepare the pen with ?thing" :reveal #(#(pen road.id) #(box pen) #(start pen) #(end pen) #(pouch road.id)))
 (Beat "bring-brass" "bring-brass" huw.id
 "Huw brings Brass from the family home in a closed carrier and places it inside the secured pen. Once the pen is closed, he opens the carrier. Brass steps out, looks around, and settles at the near play mark. Ruth stays outside the pen and lets the cat look at her before she speaks. The carrier and pen keep the visit separate from the open lane."
 "Brass is at the near play mark inside the secured pen." :after #("prepare-pen") :pattern "bring brass with ?thing" :reveal #(#(brass.id start)))
 (Beat "bring-string" "bring-string" huw.id
 "Huw takes a separate string toy from its pouch and holds one end. He checks that the other end is clear of the pen fastening and the resting box. Ruth asks to hold it. ‘I will handle it today,’ Huw says, ‘and you can call the pause so we both know when to stop.’ Ruth agrees. The string stays in Huw's hand, not on the floor with Brass."
 "Huw holds the string and Ruth will call the pause." :after #("bring-brass") :pattern "bring the string with ?thing" :reveal #(#(toy huw.id) #(hand pen)))
 (Beat "agree-call" "agree-call" ruth.id
 "Ruth practices the call before the cat moves. She says ‘go’ for the single short movement, then ‘stop’ when Huw reaches the far mark. Huw repeats the plan: after STOP he will hold the string still and watch rather than pull it away at once. If the cat goes to its box, they will leave it there. A shared pause gives them something real to observe."
 "Ruth and Huw agree on one movement followed by a quiet pause." :after #("bring-string") :pattern "agree the pause with ?thing")
 (Beat "move-toy" "move-toy" huw.id
 "Ruth says GO. Huw moves the end of the string slowly from the near mark to the far mark, keeping the other end in his hand. Brass follows, crouches, and puts a paw near the moving end. Ruth calls STOP when it reaches the far mark. Huw holds the string still rather than starting another chase. Brass is now at the far play mark inside the pen."
 "Brass follows the moving string to the far mark; Huw holds it still." :after #("agree-call") :pattern "move the string with ?thing" :reveal #(#(brass.id end) #(pause-note pen)))
 (Beat "watch-pause" "watch-pause" ruth.id
 "Ruth watches quietly. Brass stops at the far mark, looks at the still string, and then looks back toward Huw. It does not go into the box during this short pause. ‘It followed and then stopped,’ Ruth says. Huw thanks her for telling him what happened without claiming to know what the cat will want next. The string remains in his hand."
 "Brass stopped and looked back during the quiet pause." :after #("move-toy") :pattern "watch the pause with ?thing")
 (Beat "discuss-next" "discuss-next" huw.id
 "Huw considers the pause with Ruth. He can offer one more short movement back toward the near mark, stopping if Brass does not follow; or he can end the game now and put the string away. In either plan the resting box stays open and the pen stays closed. Ruth says she would like another turn but will not move the string herself. Huw is ready to choose."
 "Huw can offer one more movement or end the game after the observed pause." :after #("watch-pause") :pattern "discuss the next move with ?thing")
 (Beat "choose-play" "choose-play" huw.id
 "Huw chooses to offer one more short movement. He tells Ruth where he will move the string and asks her to call STOP at the near mark. The string remains in his hand; Brass may stay at the far mark or follow it. The open resting box remains available. Ruth agrees that one more offer is not a promise that the cat will chase."
 "Huw prepares one more short offer while Brass can choose whether to follow." :after #("discuss-next") :group "choice" :pattern "choose one more move with ?thing" :reveal #(#(play-note pen)))
 (Beat "finish-play" "finish-play" ruth.id
 "Huw moves the string toward the near mark. Brass follows and makes one small jump. Ruth calls STOP; Huw stops, lifts the string away, and puts it in its pouch outside the pen. Brass stays at the near mark for the moment, with its resting box open. Ruth says she saw one more follow and a jump, not a promise that Brass would play again."
 "Brass followed once more; Huw put the string safely in its pouch." :after #("choose-play") :group "ending" :pattern "finish the extra move with ?thing" :reveal #(#(brass.id start) #(toy pouch)))
 (Beat "choose-rest" "choose-rest" huw.id
 "Huw chooses to end the game after the observed pause. He lifts the string away from Brass and places it in its pouch outside the pen, leaving the resting box open. Ruth keeps her hands outside and gives the cat room to move. Huw puts a REST note by the pen so a later visitor will not mistake the finished game for an invitation to start again."
 "Huw puts the string away and leaves the resting box available." :after #("discuss-next") :group "choice" :pattern "choose to end the game with ?thing" :reveal #(#(toy pouch) #(rest-note pen)))
 (Beat "finish-rest" "finish-rest" ruth.id
 "Brass walks into the resting box and settles there while Ruth watches from outside the closed pen. Huw checks that the string is still in its pouch and that the box opening is clear. ‘We stopped after the first pause,’ Ruth says. They will take Brass home in its carrier later; they have not yet done that. The cat has a quiet place and no loose string in the pen."
 "Brass rests in the box and the string remains in the pouch." :after #("choose-rest") :group "ending" :pattern "finish the quiet rest with ?thing" :reveal #(#(brass.id box)))
 (Beat "ask-home" "ask-home" huw.id
 (+ "Huw and Ruth live at " (get home.fields "address") ", a family home. The visitor can watch the supervised pen from outside, but cannot enter the house. Huw brought the cat out in a closed carrier and keeps the pen closed while Brass is inside. The family doorway remains clear, and the pen is not a place for an animal without a watcher on the street.")
 "The family home remains closed and Brass stays in a secured pen." :after #("ask-huw") :pattern "ask ?thing about the house")
 (Beat "ask-brush" "ask-brush" huw.id
 "Ruth asks whether Brass's brush is needed for the game. Huw says the brush belongs to him and is kept at their home for grooming, not for the string game. He may move or lend it, but Ruth cannot take it. He leaves it on its home hook and brings the separate string toy instead. The play choice will not change where the brush is kept."
 "Brass's brush remains on its home hook; Huw uses a separate toy." :after #("ask-huw") :pattern "ask ?thing about the brush")
 (Beat "ask-box" "ask-box" ruth.id
 "Ruth looks at the resting box inside the pen. It is large enough for Brass to enter without the string crossing its opening. Huw says the box is a place the cat can choose, not a place to shut it into when the people want it still. They leave its entrance open during the game and watch from outside rather than reaching in to move Brass."
 "The resting box stays open and clear of the string." :after #("prepare-pen") :pattern "ask ?thing about the box")
 (Beat "ask-string" "ask-string" huw.id
 "Huw shows Ruth the string toy before the movement. He will hold it throughout the game, keep it away from the pen fastening, and store it in the separate pouch when they stop. Ruth asks why he does not leave it for Brass afterward. ‘Then I could not watch the game or know when it had ended,’ Huw says. Ruth agrees to tell him when she is ready for the pause."
 "Huw keeps control of the string during play and puts it away afterward." :after #("bring-string") :pattern "ask ?thing about the string")
 (Beat "ask-first" "ask-first" ruth.id
 "Ruth repeats the first movement: Brass followed the moving string to the far mark and put a paw near its end. That first movement ended at the far mark. Huw says they should describe that observation without assuming what Brass will do on another turn. They leave the box open and do not move Brass back to the start simply to make a second turn happen."
 "Ruth describes the first follow without predicting another turn." :after #("move-toy") :pattern "ask ?thing about the first move")
 (Beat "ask-pause" "ask-pause" huw.id
 "Huw points out that Brass stopped when the string stopped and looked back during this short pause. That is what the two people saw; it does not tell them what the cat would do through a longer wait. Ruth says she can ask for another offer without claiming the cat has already agreed to it. Huw keeps the toy still while they discuss whether to continue."
 "The short pause has an observed stop and look, with no claim about a longer wait." :after #("watch-pause") :pattern "ask ?thing about the pause")
 (Beat "ask-ending" "ask-ending" ruth.id
 "Ruth compares the endings before Huw chooses. A further short movement may give Brass a chance to follow again; stopping now gives it a quiet visit with the box open. In both plans Huw will put the string away afterward. Ruth says she can enjoy seeing the cat rest as well as jump, and she will not ask Huw to leave the toy loose in the pen."
 "Both plans end with Huw putting the string away and Brass able to rest." :after #("discuss-next") :pattern "ask ?thing about the endings")
 ) :rooms [road.id home.id] :closed [home.id] :cast {huw.id road.id ruth.id road.id} :props {brass.id home.id brush.id home.id pen None box None start None end None toy None hand None pouch None pause-note None rest-note None play-note None}
 :local {pen (Entity "feature" "closed cat play pen" #("pen") "Huw's secured pen, with an open resting box and a short play path inside.") box (Entity "feature" "Brass's resting box" #("box") "An open box inside the pen where Brass can rest.") start (Entity "feature" "near play mark" #("near mark") "The near end of the short supervised string path.") end (Entity "feature" "far play mark" #("far mark") "The far end of the short supervised string path.") toy (Entity "item" "Huw's string toy" #("string" "string toy") "A separate string toy Huw holds during play and puts in a pouch afterward.") hand (Entity "feature" "string holding place" #("holding place") "A reminder that Huw holds the string while Brass plays.") pouch (Entity "feature" "string storage pouch" #("pouch") "A separate pouch outside the pen for the string after play.") pause-note (Entity "item" "first play note" #("first note") "Brass followed the string to the far mark before the pause.") rest-note (Entity "item" "quiet rest note" #("rest note") "The game has ended and the string is put away.") play-note (Entity "item" "one more move note" #("play note") "Huw will offer one more short movement and then put the string away.")}
 :fixtures [brush.id pen box start end toy hand pouch pause-note rest-note play-note] :open-holders {pen "in" box "in" start "on" end "on" pouch "in"} :aliases {huw.id #("huw") ruth.id #("ruth") brass.id #("brass") brush.id #("brush")} :answers {"where is brass" position-answer "response" response-answer "plan" plan-answer "where is the string" (fn [w] (at-item w toy)) "where is the brush" (fn [w] (at-item w brush.id))} :village v))
(setv entry-room road.id anchor-facts #("hazelcross-brass" "hazelcross-brass-brush" "hazelcross-23-clock-lane" "huw-lang" "ruth-lang" "clock-lane"))
(setv walkthroughs {"finish-play" #("ask huw about brass" "ask ruth about the game" "prepare the pen with huw" "bring brass with huw" "bring the string with huw" "agree the pause with ruth" "move the string with huw" "watch the pause with ruth" "discuss the next move with huw" "choose one more move with huw" "finish the extra move with ruth") "finish-rest" #("ask huw about brass" "ask ruth about the game" "prepare the pen with huw" "bring brass with huw" "bring the string with huw" "agree the pause with ruth" "move the string with huw" "watch the pause with ruth" "discuss the next move with huw" "choose to end the game with huw" "finish the quiet rest with ruth")})
(setv optional-walkthroughs {"finish-rest" #("ask huw about brass" "ask huw about the house" "ask huw about the brush" "ask ruth about the game" "prepare the pen with huw" "ask ruth about the box" "bring brass with huw" "bring the string with huw" "ask huw about the string" "agree the pause with ruth" "move the string with huw" "ask ruth about the first move" "watch the pause with ruth" "ask huw about the pause" "discuss the next move with huw" "ask ruth about the endings" "choose to end the game with huw" "finish the quiet rest with ruth")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
