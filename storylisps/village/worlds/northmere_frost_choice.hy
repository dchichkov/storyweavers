"Frost Chooses a Place"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) street (village.fact "mirror-turn") home (village.fact "northmere-23-mirror-turn") frost (village.fact "northmere-frost") brush (village.fact "northmere-frost-brush") bryn (village.fact "bryn-lake") nell (village.fact "nell-lake") box "frost-rest-box" spot "frost-door-spot" hook "frost-brush-hook" fur "frost-loose-fur")
(assert (= street.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= bryn.id (frost.one "owner")))
(assert (= home.id (frost.one "home")))
(assert (= bryn.id (brush.one "owner")))
(assert (= frost.id (brush.one "used-with")))
(assert (= bryn.id (nell.one "parent")))
(assert (= "shy" (frost.attribute "mood" "baseline")))
(defn care-answer [w] (cond (in "finish-brush" w.story) "Frost approached Bryn and received a short brush before returning to the box." (in "finish-wait" w.story) "Bryn put the brush away and left Frost to rest in the box." (in "watch-frost" w.story) "Frost watched from the box; Bryn is waiting for it to approach." True "Bryn has not yet decided whether to brush Frost."))
(defn place-answer [w] (cond (in "finish-brush" w.story) "The box remains near Bryn; Frost returned to it after the short brush." (in "finish-wait" w.story) "The box remains in its quiet place, with Frost resting inside." True "Bryn has placed the box in a quiet place nearby."))
(defn brush-answer [w] (cond (in "finish-brush" w.story) "The brush is on its hook with a little loose fur from the short brush." (in "choose-rest" w.story) "Bryn put the brush on its hook without using it." (in "offer-brush" w.story) "The brush is beside Bryn at the doorway spot." True "Bryn holds Frost's brush while the group watches."))
(setv story-type
 (connected-story "Frost Chooses a Place" street.id
 "Bryn and Nell are outside their home on Mirror Turn. Frost, Bryn's shy cat, is resting in a box just inside the open door. Bryn has invited you to help them decide whether this is a good time for a short brush."
 "Watch Frost with Bryn and choose whether to brush briefly or leave it to rest."
 {"finish-brush" #("finish-brush" "Frost approaches for a short brush.") "finish-wait" #("finish-wait" "Frost rests while Bryn puts the brush away.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
 "Bryn has Frost's brush in one hand and keeps the other still. ‘Frost is shy, and may run if we crowd the box,’ they say. ‘I usually wait for Frost to come to me. Today we can offer a short brush, or leave it until later.’ Nell asks whether waiting means the brush was a bad idea. ‘No,’ Bryn says, ‘it means the cat gets a choice about the time.’"
 "Bryn will wait for Frost to approach and offers brushing or rest." :pattern "ask ?thing about frost")
 (Beat "ask-nell" "ask-nell" nell.id
 "Nell points toward the box without putting a hand inside. ‘Frost can sleep there,’ she says. ‘If I move close too fast, it goes farther in.’ Bryn invites you to stand beside them at the door, with room for Frost to come out or stay. Nell asks to watch from the same place. The family home is private; Bryn has invited you only to this spot for the visit."
 "Nell has seen Frost move farther into the box when someone approaches too quickly." :pattern "ask ?thing about the box" :after #("ask-bryn"))
 (Beat "watch-frost" "watch-frost" frost.id
 "You stand still with Bryn and Nell. Frost raises its head, looks at the three of you, and stays in the box. Bryn lowers the brush. ‘That is a look, not a request to be picked up,’ they say. Nell steps back to make the way clear. After a little while Frost moves to the edge of the box but does not yet come out. Bryn asks you to choose whether to offer a short brush or let the cat rest."
 "Frost looked up and came to the edge of the box without leaving it." :pattern "watch ?thing from the door" :after #("ask-nell"))
 (Beat "offer-brush" "offer-brush" bryn.id
 "You suggest offering the brush. Bryn puts it on the floor near their own hand, away from the box entrance. Frost comes out, sniffs Bryn's fingers, and pauses beside them. ‘We will do a little, then stop and see,’ Bryn tells Nell. Frost can walk back to the box at any time; nobody closes the way or reaches in after it."
 "Bryn offers the brush and Frost approaches by itself." :pattern "offer the brush with ?thing" :after #("watch-frost") :group "choice" :reveal #(#(frost.id spot) #(brush.id spot)))
 (Beat "choose-rest" "choose-rest" bryn.id
 "You suggest leaving Frost to rest. Bryn lifts the brush away and returns it to its hook. Nell asks whether Frost must come out before the visit is over. ‘No,’ Bryn says. ‘We can talk outside and leave the box where it is.’ Frost settles back in the box, and the path to it stays clear. Bryn will check again later rather than promise a time for the cat."
 "Bryn puts the brush away and leaves Frost to rest." :pattern "choose rest with ?thing" :after #("watch-frost") :group "choice" :reveal #(#(brush.id hook)))
 (Beat "finish-brush" "finish-brush" bryn.id
 "Bryn gives Frost a few gentle strokes with the brush, then stops. Frost turns toward the box, so Bryn puts the brush down and lets it go. Nell sees Frost settle inside. ‘A short brush was enough for now,’ Bryn says. They return the brush to its hook and thank you for watching with them. Frost has its box again and nobody needs to follow."
 "Frost returned to the box after a short brush, and Bryn put the brush away." :pattern "finish the brush with ?thing" :after #("offer-brush") :group "ending" :reveal #(#(frost.id box) #(brush.id hook) #(fur brush.id)))
 (Beat "finish-wait" "finish-wait" nell.id
 "Nell watches Frost settle and quietly joins you and Bryn outside. The brush is back on its hook, and the box stays in its quiet place. ‘We did help,’ Nell says, ‘even though we did not brush.’ Bryn agrees: the group watched, made room, and left the next approach to Frost. They can offer the brush another time when Frost is ready."
 "The group left Frost resting and will offer the brush another time." :pattern "finish the quiet visit with ?thing" :after #("choose-rest") :group "ending")
 (Beat "ask-door" "ask-door" bryn.id
 "You ask whether you should fetch the box. Bryn says the home is for family and they have invited you to stand at the door, not search inside. They brought the box near enough to see before you arrived. Frost can still choose its own way out, and Bryn can reach the brush. Nell says there is enough room for everyone to watch without going farther in."
 "Bryn invited the visitor to the doorway while keeping the family home private." :pattern "ask ?thing about the door" :after #("ask-bryn"))
 (Beat "ask-brush" "ask-brush" bryn.id
 "Bryn shows you Frost's brush. It belongs to them and is kept at home for Frost. They offer to do the brushing themselves while you and Nell watch. ‘We can stop as soon as Frost moves away,’ they say. Nell asks if the brush has to be used just because it is ready. Bryn shakes their head and sets it beside them until the group has watched Frost."
 "Bryn owns Frost's brush and offers to use it only if Frost approaches." :pattern "ask ?thing about the brush" :after #("ask-bryn"))
 (Beat "ask-space" "ask-space" nell.id
 "Nell takes one step back and points to the clear space between Bryn and the box. ‘Frost can use that way in either direction,’ she says. You ask where Nell would stand if Frost came out. She chooses a place beside you rather than directly in front of the box. Bryn says they will keep the same space clear even if the group chooses not to brush today."
 "Nell leaves a clear way between Bryn and the box." :pattern "ask ?thing about the clear way" :after #("ask-nell"))
 (Beat "ask-look" "ask-look" bryn.id
 "You ask what Frost's raised head means. ‘It tells us Frost is looking,’ Bryn says. ‘It does not tell us that it wants hands in the box.’ Nell offers another observation: the cat has moved toward the edge but has not crossed the floor. Bryn thanks her for saying what she saw before guessing what Frost wants. They continue to wait without calling the cat out."
 "Bryn distinguishes Frost looking from an invitation to reach into the box." :pattern "ask ?thing about the look" :after #("watch-frost"))
 (Beat "ask-cat" "ask-cat" bryn.id
 "Bryn tells you a little about Frost before anyone moves closer. The cat is small, with a short gray coat and a long tail. ‘Frost knows me, but a new person at the door can be a lot to take in,’ they say. Nell asks whether that means a visitor should leave at once. ‘Not always,’ Bryn replies. ‘We can make room and watch. Frost can tell us by moving closer or staying away.’"
 "Bryn describes Frost and asks the group to give the shy cat room." :pattern "ask ?thing about the cat" :after #("ask-bryn"))
 (Beat "ask-hands" "ask-hands" nell.id
 "Nell shows where she will keep her hands: down by her sides, away from the opening of the box. You ask whether Frost can smell a hand if it comes out. Bryn says they will offer their own hand first, without moving it toward Frost. ‘It is all right if Frost does not come over,’ Nell says. She moves back beside you and waits without tapping the box or trying to call the cat."
 "Nell keeps her hands away from the box and lets Bryn offer a hand if Frost comes out." :pattern "ask ?thing about hands" :after #("ask-nell"))
 (Beat "ask-box-place" "ask-box-place" bryn.id
 "Bryn points to the box and the clear floor beside it. The opening faces the room rather than a wall, so Frost has a way out. They will not turn the box to make the cat more visible. ‘We can see enough from here,’ Bryn says. Nell points out that Frost can also return by the same way. Bryn agrees and moves the brush away from that path while the group watches."
 "The box opening and the path back to it remain clear." :pattern "ask ?thing about the box opening" :after #("ask-nell"))
 (Beat "ask-wait" "ask-wait" nell.id
 "Nell asks how long the group should wait. Bryn says there is no count that makes Frost ready. They can watch for a little while and then decide whether to leave the cat alone. ‘If Frost stays in the box, that is useful to know,’ Bryn says. Nell tries standing quietly for a moment, then tells you she can see Frost without leaning over the opening. Nobody needs to make the cat move to complete the visit."
 "Bryn says waiting can end with leaving Frost alone; there is no required count." :pattern "ask ?thing about waiting" :after #("ask-nell"))
 (Beat "ask-call" "ask-call" bryn.id
 "You ask whether Bryn should call Frost. Bryn says Frost knows their call, but today they want to see whether the cat comes over without it. ‘A call might bring Frost to me, but it would not tell us as clearly what it chooses while we are standing here,’ they say. Nell asks if she may call later. Bryn says they can talk about it another time; for this visit they will keep the space quiet."
 "Bryn knows Frost's call but chooses to watch without calling today." :pattern "ask ?thing about calling frost" :after #("watch-frost"))
 (Beat "ask-approach" "ask-approach" bryn.id
 "Bryn explains what the offer would look like. They will set the brush beside their hand, not put it in front of the box. If Frost comes over and pauses, Bryn can begin with a few gentle strokes. If Frost stays in the box, the group will leave it there. Nell says she wants the path back to stay open even after Frost comes out. Bryn agrees and checks the floor once more."
 "Bryn will offer a short brush only if Frost comes over, with a clear way back." :pattern "ask ?thing about the offer" :after #("watch-frost"))
 (Beat "ask-later" "ask-later" nell.id
 "Nell wonders whether leaving the brush today means Frost will never be brushed. Bryn says it only means they will try again later. They can look for the same things: a clear path, quiet people, and Frost coming close. ‘We do not have to finish every job during one visit,’ they say. Nell looks at Frost in the box and says she can wait, even though she had hoped to see the brush used."
 "Nell learns that rest today leaves another chance to offer the brush later." :pattern "ask ?thing about later" :after #("watch-frost"))
 (Beat "ask-owner" "ask-owner" bryn.id
 "You ask who usually uses the brush. Bryn says they care for Frost and keep its brush at home. Nell sometimes watches and helps by keeping the way clear. Bryn asks you not to pick the brush up or follow Frost with it. ‘I know this cat and can stop quickly,’ they say. You agree to watch their hands as well as Frost, so you can tell Nell what changed when the brush is put down."
 "Bryn keeps and uses Frost's brush; Nell helps by keeping the way clear." :pattern "ask ?thing about caring for frost" :after #("ask-bryn"))
 (Beat "ask-turn" "ask-turn" nell.id
 "Nell tries to describe what she will watch if Frost comes to Bryn. ‘First Frost comes close, then Bryn can brush a little, then Bryn stops,’ she says. You ask what happens if Frost turns back before the brush starts. ‘Then Frost goes back to the box,’ Nell says. Bryn agrees. The brush does not need a turn; the cat can leave at any point."
 "Nell can describe both a short brush and an early return to the box." :pattern "ask ?thing about the order" :after #("watch-frost"))
 (Beat "ask-stop" "ask-stop" nell.id
 "Nell asks how she will know when the brush is finished. Bryn says they will stop after a few strokes and watch whether Frost stays or walks away. ‘If it goes back to the box, we leave it there,’ they add. Nell practices saying stop, and Bryn promises to put the brush down when she does. The group can also choose to leave the brush on its hook from the start."
 "Bryn will pause after a few strokes and let Frost return to the box." :pattern "ask ?thing about stopping" :after #("watch-frost")))
 :rooms [street.id] :cast {bryn.id street.id nell.id street.id frost.id box} :props {box street.id spot street.id hook street.id brush.id bryn.id fur None}
 :local {box (Entity "feature" "Frost's box" #("box") "A quiet place where Frost can rest and leave by its own choice.") spot (Entity "feature" "doorway spot" #("spot") "A clear spot beside Bryn where Frost can approach and turn back.") hook (Entity "feature" "brush hook" #("hook") "Bryn keeps Frost's brush here when it is put away.") fur (Entity "item" "loose fur" #("fur") "A little loose fur remains on the brush after the short use.")}
 :fixtures [box spot hook brush.id fur] :open-holders {box "in" spot "on" hook "on" brush.id "on"} :aliases {bryn.id #("bryn") nell.id #("nell") frost.id #("frost")}
 :answers {"care" care-answer "box" place-answer "brush" brush-answer} :village village))
(setv entry-room street.id anchor-facts #("mirror-turn" "northmere-23-mirror-turn" "northmere-frost" "northmere-frost-brush" "bryn-lake" "nell-lake")
 walkthroughs {"finish-brush" #("ask bryn about frost" "ask nell about the box" "watch frost from the door" "offer the brush with bryn" "finish the brush with bryn") "finish-wait" #("ask bryn about frost" "ask nell about the box" "watch frost from the door" "choose rest with bryn" "finish the quiet visit with nell")})
(setv optional-walkthroughs {"finish-wait" #("ask bryn about frost" "ask bryn about the cat" "ask bryn about caring for frost" "ask bryn about the door" "ask bryn about the brush" "ask nell about the box" "ask nell about the clear way" "ask nell about hands" "ask bryn about the box opening" "ask nell about waiting" "watch frost from the door" "ask bryn about the look" "ask bryn about calling frost" "ask bryn about the offer" "ask nell about later" "ask nell about the order" "ask nell about stopping" "choose rest with bryn" "finish the quiet visit with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
