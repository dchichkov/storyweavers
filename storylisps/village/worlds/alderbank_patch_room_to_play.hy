"Patch's response changes where a ball game can happen."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) patch (v.fact "alderbank-patch") salim (v.fact "salim-dari") mina (v.fact "mina-dari") lead (v.fact "alderbank-patch-lead") home (v.fact "six-alder-close") street (v.one home.id "street") road (v.fact "miller-row") near "patch-play-near" far "patch-play-far" shade "patch-play-shade" ball "patch-play-ball" basket "patch-play-basket" mat "patch-play-mat" note "patch-play-note")
(assert (= (patch.one "owner") salim.id))
(assert (= (lead.one "owner") salim.id))
(assert (= (lead.one "used-with") patch.id))
(assert (lead.allowed? "shift" salim.id))
(assert (in salim.id (mina.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("alderbank-patch" "alderbank-patch-lead" "salim-dari" "mina-dari" "six-alder-close" "alder-close" "miller-row"))
(defn lead-place [w] (at-item w lead.id))
(defn owner-plan [w] (cond (in "bring" w.story) "Salim holds Patch's lead; he has not lent it to the visitor." (in "ask-lead" w.story) "Salim agreed to bring and hold Patch's lead; he has not yet brought it out." True "Salim has not agreed to bring Patch's lead for this visit."))
(defn dog-state [w] (cond (in "rest" w.story) "Patch is resting beside Salim at the shaded place; the ball is in its basket." (in "roll" w.story) "Patch followed Salim's short roll and is at the far place beside the ball." (in "dog-approach" w.story) "Patch approached the still ball after the visitor gave space; Salim remains close." (in "dog-pause" w.story) "Patch paused beside Salim instead of approaching the ball while the visitor stood near it." True "The group has not yet watched Patch respond to the ball."))
(defn choice [w] (cond (in "rest" w.story) "Salim chose a rest and has put the ball in its basket." (in "roll" w.story) "Salim chose a short ball game and has rolled the ball." (in "choose-rest" w.story) "Salim chose to offer a rest; he has not yet put the ball away." (in "choose-play" w.story) "Salim chose a short game with room for Patch; he has not yet rolled the ball." True "Salim has not yet chosen a game or a rest."))
(defn result [w] (cond (in "end-play" w.story) "Patch is beside the ball at the far place, with Salim close and the visitor at the side." (in "end-rest" w.story) "Patch is at the shaded resting place with Salim; Mina has the basket with the ball." (in "check-play" w.story) "Mina checked Patch after the roll, and the group agreed to stop the turn." (in "roll" w.story) "Patch followed the ball, but Mina has not yet checked whether to continue." (in "check-rest" w.story) "Mina checked the rest, and the ball remains put away while Patch rests." (in "rest" w.story) "Patch settled at the shaded place, but Mina has not yet checked the rest." True "The group has not finished either plan."))
(setv story-type (connected-story "Room for Patch" street.id
 "Salim brings Patch and Mina to a clear place on Alder Close. Mina wants a short game with Patch's ball; Patch is shy and stays close to Salim when the visitor stands near it. The group can change where the visitor stands, watch what Patch actually does, and decide whether to play or offer a rest. Salim owns Patch and keeps control of the lead."
 "Give Patch room, observe the response, and help Salim carry out a game or rest that fits it."
 {"end-play" #("a-short-roll" "Patch follows one short roll while the visitor gives space.") "end-rest" #("a-rest-in-shade" "Patch rests in shade while Mina keeps the ball in its basket.")}
 #((Beat "ask-salim" "ask-salim" salim.id
 "Salim stands outside with Patch close to his leg. Mina has brought a ball in a small basket. ‘Patch likes a ball,’ she says, ‘but sometimes wants room from someone new.’ Salim asks you to watch before trying to touch or call the dog. Patch looks at Mina, then at the basket, and stays beside Salim for the moment."
 "Salim asked the visitor to watch Patch and leave room." :pattern "ask ?thing about patch")
 (Beat "ask-mina" "ask-mina" mina.id
 "Mina says she wants to roll the ball a short way for Patch. ‘I would like you to see the game,’ she tells you, ‘but Patch doesn't have to play just because I am ready.’ Salim agrees. He says a visitor standing too close to the ball might make Patch choose to stay beside him instead. They can watch without giving the dog a name for that choice."
 "Mina wants to play, but agrees to watch Patch's response." :after #("ask-salim") :pattern "ask ?thing about the ball game")
 (Beat "ask-lead" "ask-lead" salim.id
 "Salim says the green lead belongs to him and is for Patch. He agrees to bring and hold it while they are outside. ‘Please don't take it or attach it yourself,’ he says. ‘You can help by leaving a clear path and telling me what you see.’ Mina agrees to keep the ball in its basket until Salim is ready."
 "Salim agreed to bring and hold Patch's lead." :after #("ask-mina") :pattern "ask ?thing about patchs lead")
 (Beat "bring" "bring" salim.id
 "Salim brings the lead from the family home and attaches it himself. He keeps the end in his hand. Mina sets the basket beside a clear place, away from the public path. Patch stands at Salim's side and watches her. Salim asks you to stand near the basket for the first quiet look, without reaching for Patch or the ball."
 "Salim attached and holds the lead; Mina set down the basket." :after #("ask-lead") :reveal #(#(lead.id salim.id) #(near street.id) #(far street.id) #(shade street.id) #(basket near) #(ball basket) #(mat None) #(note None) #(patch.id far) #(salim.id far) #(mina.id near)) :pattern "prepare the quiet look with ?thing")
 (Beat "set-ball" "set-ball" mina.id
 "Mina places the ball on the ground at the near place. She leaves it still and stands beside Salim, who keeps the lead loose. You are close to the ball as agreed, but nobody reaches for Patch. Patch looks at the ball, then stays beside Salim. Mina asks whether the dog will come closer; Salim says they should watch rather than predict."
 "Mina set the ball down while the visitor stood nearby." :after #("bring") :reveal #(#(ball near)) :pattern "set down the ball with ?thing")
 (Beat "dog-pause" "dog-pause" salim.id
 "Patch takes a small step toward the ball, then stops and turns back to Salim. Salim lets the lead remain loose and does not pull Patch forward. ‘The ball is interesting, but the space near it may not feel easy,’ he says. Mina notices that Patch is watching you as well as the ball. This is one response in this place, not a rule about every visitor."
 "Patch paused and turned back instead of approaching the ball." :after #("set-ball") :pattern "watch patch from nearby with ?thing")
 (Beat "give-space" "give-space" salim.id
 "Salim asks you to move to a side place farther from the still ball. You agree and step there; Mina keeps the ball where it was. Salim stays near Patch and gives the dog time to look. ‘We changed one thing: the space beside the ball,’ he says. ‘Let's wait to see what Patch chooses before we decide on a game.’"
 "The visitor moved aside while the ball stayed in place." :after #("dog-pause") :pattern "give patch more room with ?thing")
 (Beat "dog-approach" "dog-approach" salim.id
 "Patch looks toward the ball, walks up to it, and sniffs it. Salim moves with the dog while keeping the lead loose. Mina smiles but does not roll the ball yet. ‘Patch came over after you moved,’ she says. Salim agrees that they saw that sequence, without claiming to know every reason for it or promising the same response next time."
 "Patch approached the still ball after the visitor moved aside." :after #("give-space") :reveal #(#(patch.id near) #(salim.id near)) :pattern "watch patch with more room with ?thing")
 (Beat "discuss" "discuss" mina.id
 "Mina would still like one short roll. Salim says Patch has approached the still ball, which makes a small game possible if the dog remains interested. He also offers a shaded rest, leaving the ball in its basket for later. Mina asks whether resting would mean she did something wrong. ‘No,’ Salim says. ‘It gives Patch a choice about what comes next.’"
 "Mina and Salim compared a short roll with a shaded rest." :after #("dog-approach") :pattern "discuss the next step with ?thing")
 (Beat "choose-play" "choose-play" salim.id
 "Salim chooses to try one short roll while you remain at the side. Mina agrees not to throw the ball toward Patch or across the path. Patch is still near the ball, which has not yet moved. ‘If Patch turns away, we can stop,’ Salim says. A choice to try is not a promise that the dog will chase."
 "Salim chose to try a short roll; the ball has not moved yet." :after #("discuss") :group "next" :pattern "choose a short roll with ?thing")
 (Beat "roll" "roll" salim.id
 "Salim rolls the ball a short distance within the clear place. Patch follows it and stops beside it. Salim goes with the dog, keeping the lead loose; you stay at the side and Mina watches. ‘Patch chose to follow this time,’ Mina says. Salim asks everyone to pause before deciding whether there should be another roll."
 "Patch followed one short roll and stopped beside the ball." :after #("choose-play") :reveal #(#(ball far) #(patch.id far) #(salim.id far)) :pattern "roll the ball once with ?thing")
 (Beat "check-play" "check-play" mina.id
 "Mina watches Patch beside the ball. The dog noses it, then looks back at Salim. ‘We can end this turn while Patch is still comfortable,’ she says. Salim agrees and does not roll again. You can describe the one roll you saw, but there is no need to ask Patch to repeat it for proof. The path remains clear."
 "Mina checked Patch after the one roll and agreed to stop." :after #("roll") :pattern "check patch after the roll with ?thing")
 (Beat "end-play" "end-play" mina.id
 "Patch stays beside the ball at the far place, close to Salim. Mina is pleased she saw one short roll; you remain at the side where Patch had room to approach. Salim holds the lead and says any later turn will depend on what Patch wants then. The ball stays within the clear play place, away from the public path."
 "One short roll ended with Patch beside the ball." :after #("check-play") :reveal #(#(note far)) :pattern "finish the short game with ?thing")
 (Beat "choose-rest" "choose-rest" salim.id
 "Salim chooses to offer a rest in shade. Mina agrees to put the ball back in its basket so it will not lie in the way. Patch remains beside Salim for now, and the ball has not yet been put away. ‘We can offer another game later if Patch wants one,’ Mina says. Salim thanks her for waiting."
 "Salim chose a rest; the ball is still on the ground." :after #("discuss") :group "next" :pattern "choose a shaded rest with ?thing")
 (Beat "rest" "rest" salim.id
 "Mina puts the ball in its basket and carries it to her side. Salim sets a small mat at the shaded place and invites Patch over without pulling. Patch follows and settles beside him. Salim keeps the lead in his hand. You remain at the side, leaving the dog room to look around or get up."
 "Mina put the ball away; Patch settled beside Salim in shade." :after #("choose-rest") :reveal #(#(ball basket) #(basket mina.id) #(mat shade) #(patch.id shade) #(salim.id shade)) :pattern "offer the shaded rest with ?thing")
 (Beat "check-rest" "check-rest" mina.id
 "Mina watches from her place with the basket. Patch stays on the mat for a quiet moment and looks toward Salim. She asks whether to take the ball out again. ‘Not while Patch is resting,’ Salim says. Mina agrees that the dog can stand or ask for attention in its own time; a rest does not have to end as soon as a person is ready."
 "Mina checked the quiet rest and kept the ball away." :after #("rest") :pattern "check patch at rest with ?thing")
 (Beat "end-rest" "end-rest" mina.id
 "Patch remains beside Salim at the shaded place. Mina holds the basket with the ball inside, ready to take it home later. She gives up the roll for now but knows she can ask Salim again. You stay at the side and leave Patch a clear way to get up. Salim keeps the lead and watches the dog rather than setting a time for the rest to end."
 "Patch rests in shade while Mina holds the ball basket." :after #("check-rest") :reveal #(#(note shade)) :pattern "finish the shaded rest with ?thing")
 (Beat "detail-owner" "detail-owner" salim.id "Salim says Patch and the green lead are his responsibility. He has not lent the lead to the visitor, and he will keep hold of it throughout this visit." "Salim explained who handles the lead." :after #("bring") :pattern "ask ?thing who holds the lead")
 (Beat "detail-first" "detail-first" mina.id "Mina says Patch looked at the ball, took a small step, and turned back while the visitor stood nearby. She does not claim to know exactly what Patch thought." "Mina recalled the first response." :after #("dog-pause") :pattern "ask ?thing about the first look")
 (Beat "detail-room" "detail-room" salim.id "Salim says the visitor stepped aside and the ball stayed still. Only after that did Patch approach. This shows what happened during this test; it does not prove Patch will always behave the same way." "Salim described the change of space." :after #("dog-approach") :pattern "ask ?thing about the extra room")
 (Beat "detail-ball" "detail-ball" mina.id "Mina says Patch likes to chase a ball, but may not want to play at every moment. She can keep the ball still and wait for Patch to show interest." "Mina explained the ball game." :after #("ask-mina") :pattern "ask ?thing why the ball matters")
 (Beat "detail-shade" "detail-shade" salim.id "Salim says the shaded place gives Patch a place to rest without blocking the public path. The mat is an offer, not a command to lie down. He will let Patch get up when the dog is ready." "Salim explained the rest place." :after #("discuss") :pattern "ask ?thing about the shaded place")
 (Beat "detail-choice" "detail-choice" mina.id "Mina says a game would let her see Patch follow the ball, while a rest gives the dog quiet time and leaves the ball for later. Salim will choose after watching Patch." "Mina compared the possible next steps." :after #("discuss") :pattern "ask ?thing what the choice changes")
 (Beat "detail-path" "detail-path" salim.id "Salim points along the public path. They set the basket and ball away from it so a passerby need not cross the game. If the space becomes busy, they can end the game and move the things themselves." "Salim explained the clear path." :after #("bring") :pattern "ask ?thing about the public path")
 ) :rooms [street.id road.id home.id] :closed [home.id] :cast {salim.id street.id mina.id street.id patch.id street.id} :props {lead.id home.id near None far None shade None ball None basket None mat None note None}
 :local {near (Entity "feature" "the near play place" #("near place") "A clear place beside the public path.") far (Entity "feature" "the far play place" #("far place") "A short distance within the clear play place.") shade (Entity "feature" "the shaded place" #("shaded place") "A place where Patch may rest without blocking the path.") ball (Entity "feature" "Patch's ball" #("ball") "A ball for Patch's game, set out by Mina.") basket (Entity "feature" "the ball basket" #("basket") "A small basket Mina uses to carry the ball.") mat (Entity "feature" "the rest mat" #("mat") "A mat Salim offers Patch at the shaded place.") note (Entity "feature" "the play note" #("note") "A note of the plan for Patch.")}
 :fixtures [lead.id near far shade ball basket mat note] :open-holders {near "on" far "on" shade "on" basket "in" mat "on"} :aliases {salim.id #("salim") mina.id #("mina") patch.id #("patch") lead.id #("lead")}
 :answers {"where is patchs lead" lead-place "what did salim agree" owner-plan "what did patch do" dog-state "what did salim choose" choice "what is patch doing now" result "where is patchs ball" (fn [w] (at-item w ball))} :village v))
(defclass PatchRoomToPlay [story-type]
 (defn play-beat [self beat] (cond (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ (owner-plan self) " " (lead-place self)))) (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (result self)))) True (.play-beat (super) beat))))
(setv story-type PatchRoomToPlay)
(setv walkthroughs {"end-play" #("ask salim about patch" "ask mina about the ball game" "ask salim about patchs lead" "prepare the quiet look with salim" "set down the ball with mina" "watch patch from nearby with salim" "give patch more room with salim" "watch patch with more room with salim" "discuss the next step with mina" "choose a short roll with salim" "roll the ball once with salim" "check patch after the roll with mina" "finish the short game with mina") "end-rest" #("ask salim about patch" "ask mina about the ball game" "ask salim about patchs lead" "prepare the quiet look with salim" "set down the ball with mina" "watch patch from nearby with salim" "give patch more room with salim" "watch patch with more room with salim" "discuss the next step with mina" "choose a shaded rest with salim" "offer the shaded rest with salim" "check patch at rest with mina" "finish the shaded rest with mina")})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))
