"Sena and Ott choose when the rope may move."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) rope (v.fact "sena-yildiz-jump-rope") sena (v.one rope.id "owner") home (v.one rope.id "kept-at") road (v.one home.id "street") way (v.fact "whitepath") osman (v.fact "osman-yildiz") eva (v.fact "eva-piper") ott (v.fact "ott-piper") far "sena-rope-far-side" strip "sena-rope-clear-strip" ground "sena-rope-ground-place" step "sena-rope-step-place" card "sena-rope-signal-card" mark "sena-rope-signal-mark" note "sena-rope-plan-note")
(assert (= (get home.fields "access") "family"))
(assert (= (rope.one "owner") sena.id))
(assert (rope.allowed? "shift" sena.id))
(assert (in sena.id (osman.targets "child")))
(assert (in ott.id (eva.targets "child")))
(assert (in eva.id (osman.targets "neighbor")))
(setv entry-room road.id anchor-facts #("sena-yildiz-jump-rope" "sena-yildiz" "osman-yildiz" "eva-piper" "ott-piper" "gorsewell-25-haw-lane" "haw-lane" "whitepath"))
(defn rope-place [w] (at-item w rope.id))
(defn choice [w] (cond (in "choose-held" w.story) "Sena and Ott chose a stopped-rope turn: Sena will hold the rope still until Ott says ready." (in "choose-ground" w.story) "Sena and Ott chose a ground turn: the rope will stay flat while Ott steps over it." (in "plans" w.story) "Sena and Ott are choosing a held-still rope or a rope left flat on the ground." True "Sena and Ott have not yet compared the two turns."))
(defn action-state [w] (cond (in "held-step" w.story) "Ott said ready and stepped over the still rope while Sena held it." (in "ground-step" w.story) "Ott stepped over the rope while it lay flat on the ground." (in "lift-rope" w.story) "Sena holds the rope still; Ott has not yet stepped." (in "leave-ground" w.story) "The rope remains flat on the ground; Ott has not yet stepped." (in "choose-held" w.story) "The held-still turn is chosen, but the rope is still on the ground and Ott has not stepped." (in "choose-ground" w.story) "The ground turn is chosen; the rope is still on the ground and Ott has not stepped." True "Ott has not yet played a chosen turn."))
(defn test-state [w] (cond (in "ready-check" w.story) "Ott practiced saying ready before stepping across the separate mark; Sena did not move the rope during that check." (in "show-ready" w.story) "Ott has placed a foot at the separate mark; he has not yet said ready or stepped." True "Ott has not yet practiced the ready signal."))
(setv story-type (connected-story "Ott's Ready Word" road.id
 "Sena wants to play with her own jump rope; Ott wants to know when he can move. With Eva and Osman nearby, they practice Ott's ready word and choose either a rope held still by Sena or a rope left flat on the ground. Neither choice makes Ott step until he is ready."
 "Check the space and ready signal, agree how to place the rope, and play the chosen turn."
 {"held-end" #("sena-holds-rope" "Sena holds the still rope while Ott takes his turn.") "ground-end" #("rope-stays-on-ground" "The rope stays flat while Ott takes his turn.")}
 #((Beat "ask-sena" "ask-sena" sena.id
 "On Haw Lane, Sena holds her own jump rope. 'I want to play a turn with Ott,' she says. 'I can stop when he wants to speak.' Her family home is private, and she has not offered the rope for the visitor to take. Eva and Ott are nearby with Osman."
 "Sena wants to play and can stop for Ott's signal." :pattern "ask ?thing about the rope")
 (Beat "ask-ott" "ask-ott" ott.id
 "Ott says he wants to know when he may step. 'I can say ready,' he tells Sena. He does not have to start just because someone else is ready. Sena says she will wait for his word and will not move the rope while he is deciding."
 "Ott wants to say when he is ready." :after #("ask-sena") :pattern "ask ?thing about the turn")
 (Beat "ask-eva" "ask-eva" eva.id
 "Eva says she can stay beside Ott while he chooses whether to play. 'A word he can use to pause matters more than making him hurry,' she says. Osman offers to check a clear strip on the public street. Sena keeps her rope in her own hands."
 "Eva will stay nearby and listen to Ott." :after #("ask-ott") :pattern "ask ?thing about helping ott")
 (Beat "check-space" "check-space" osman.id
 "Osman marks a short clear strip away from the walking path and puts a separate foot mark at its edge. He asks whether everyone can see it. Sena, Ott and Eva agree they can. The rope is still with Sena, and the foot mark is not the rope or a game result."
 "Osman checked a clear strip and a separate foot mark." :after #("ask-eva") :reveal #(#(strip road.id) #(ground strip) #(step strip) #(far strip) #(card road.id)) :pattern "check the clear strip with ?thing")
 (Beat "lay-practice" "lay-practice" sena.id
 "Sena lays her rope flat at the ground place beside the separate foot mark. It remains there for the group to inspect. She says she will leave it still while Ott practices his ready word. Laying it down is not yet a choice between the two turns."
 "Sena placed her rope flat for the signal check." :after #("check-space") :reveal #(#(rope.id ground)) :pattern "lay the rope for the check with ?thing")
 (Beat "show-ready" "show-ready" ott.id
 "Ott puts one foot at the separate mark and looks at Sena. The rope stays flat beside him. He has not yet said ready or stepped across; Eva waits with him and Osman keeps the public path clear."
 "Ott stood at the separate mark before saying ready." :after #("lay-practice") :pattern "stand at the mark with ?thing")
 (Beat "ready-check" "ready-check" ott.id
 "Ott says, 'Ready,' and steps across the separate mark. Sena leaves the rope where it is. Eva says she heard his word before his step, and Ott says he wants the same chance to speak in the game. The signal practice did not move the rope or choose a final turn."
 "Ott practiced the ready word before stepping." :after #("show-ready") :pattern "practice the ready word with ?thing")
 (Beat "plans" "plans" eva.id
 "Eva asks what kind of turn Ott wants with Sena's rope. Sena can hold it still near the ground and wait until Ott says ready, or leave it flat while Ott steps over it. Ott says he wants a choice. Sena agrees to either and will move her own rope only after they decide."
 "Sena and Ott considered a held-still rope or a ground turn." :after #("ready-check") :pattern "discuss the rope plans with ?thing")
 (Beat "choose-held" "choose-held" ott.id
 "Ott chooses the held-still turn. Sena agrees to lift her own rope and hold it still while he decides when to step. The rope is still on the ground; their agreement has not lifted it, and Ott has not yet played the turn."
 "Ott chose the held-still turn and Sena agreed." :after #("plans") :group "choice" :pattern "choose the held rope with ?thing")
 (Beat "choose-ground" "choose-ground" ott.id
 "Ott chooses the ground turn. Sena agrees that her rope can stay flat while he steps over it. The rope remains on the ground as it was during the check; choosing has not yet made Ott's step."
 "Ott chose the ground turn and Sena agreed." :after #("plans") :group "choice" :pattern "choose the ground rope with ?thing")
 (Beat "mark-held" "mark-held" ott.id
 "Ott draws a small mark on the separate signal card to remember that he will say ready. The card lies on the street beside Eva. The rope is still flat on the ground, and Sena has not yet lifted it. The mark does not make Ott ready by itself."
 "Ott marked the signal card for the held-still turn." :after #("choose-held") :reveal #(#(mark card)) :pattern "mark the held turn with ?thing")
 (Beat "lift-rope" "lift-rope" sena.id
 "Sena lifts her rope from the ground and holds it still near the ground. Ott and Eva can see its new place. Sena asks Ott to say when he is ready; he has not yet stepped. The visitor has not taken or moved the rope."
 "Sena lifted her own rope and holds it still." :after #("mark-held") :reveal #(#(rope.id sena.id)) :pattern "hold the rope still with ?thing")
 (Beat "held-step" "held-step" ott.id
 "Ott looks at Sena and says, 'Ready.' Sena keeps the rope still while he steps over it. Eva says she heard his word; Osman sees that Sena has not moved the rope during the step. Sena continues holding her own rope."
 "Ott stepped after saying ready while Sena held the rope still." :after #("lift-rope") :reveal #(#(ott.id far)) :pattern "step over the held rope with ?thing")
 (Beat "held-end" "held-end" sena.id
 "Sena asks Ott whether he wants another turn. 'Later,' he says, and she agrees to stop. She still holds her rope, Ott's signal card remains beside Eva, and the public path stays clear. They played the held-still turn they both chose."
 "The held-still turn is complete and Sena holds her rope." :after #("held-step") :reveal #(#(note strip)) :pattern "finish the held rope turn with ?thing")
 (Beat "mark-ground" "mark-ground" ott.id
 "Ott draws a small mark on the separate signal card to remember that he can say ready. The card lies beside Eva. The rope is still flat on the ground, and Ott has not yet stepped over it. The mark does not make him ready by itself."
 "Ott marked the signal card for the ground turn." :after #("choose-ground") :reveal #(#(mark card)) :pattern "mark the ground turn with ?thing")
 (Beat "leave-ground" "leave-ground" sena.id
 "Sena checks that her rope still lies flat at the ground place and leaves it there. She asks Ott to say when he is ready; he has not yet stepped. The visitor has not taken or moved the rope."
 "Sena left her own rope flat for Ott's turn." :after #("mark-ground") :pattern "leave the rope on the ground with ?thing")
 (Beat "ground-step" "ground-step" ott.id
 "Ott looks at the flat rope and says, 'Ready.' He steps over it while Sena leaves it on the ground. Eva hears his word and Osman sees the rope stay flat. Ott can stop after this turn; nobody moves the rope to make him continue."
 "Ott stepped after saying ready while the rope lay flat." :after #("leave-ground") :reveal #(#(ott.id far)) :pattern "step over the ground rope with ?thing")
 (Beat "ground-end" "ground-end" sena.id
 "Sena asks Ott whether he wants another turn. 'Later,' he says, and she agrees to stop. Her rope remains flat on the ground, Ott's signal card stays beside Eva, and the public path is clear. They played the ground turn they both chose."
 "The ground turn is complete and the rope remains flat." :after #("ground-step") :reveal #(#(note strip)) :pattern "finish the ground rope turn with ?thing")
 (Beat "detail-rope" "detail-rope" sena.id "Sena says the rope belongs to her. She can hold it or lay it down, but she has not lent it. Her choice about moving it is separate from Ott's choice about when to step." "Sena explained control of her rope." :after #("lay-practice") :pattern "ask ?thing who moves the rope")
 (Beat "detail-ott" "detail-ott" ott.id "Ott says he can say ready or wait. He practiced the word at the separate mark and does not have to step just because a card is marked." "Ott explained his signal." :after #("ready-check") :pattern "ask ?thing about saying ready")
 (Beat "detail-eva" "detail-eva" eva.id "Eva says she heard Ott say ready before he stepped at the separate mark. She will listen again during whichever turn he chooses, and he can stop afterward." "Eva explained what she heard." :after #("ready-check") :pattern "ask ?thing what she heard")
 (Beat "detail-space" "detail-space" osman.id "Osman says the short strip leaves the public walking path clear. The separate foot mark is for the signal practice, not a score or a claim about how far Ott stepped." "Osman explained the clear strip." :after #("check-space") :pattern "ask ?thing about the strip")
 (Beat "detail-choice" "detail-choice" ott.id "Ott says Sena can hold the rope still or leave it flat. He wants to say ready before stepping in either turn. Sena controls the rope and Ott controls whether he starts." "Ott compared the two turns." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-card" "detail-card" eva.id "Eva says the separate signal card can help Ott remember his word. A mark on the card is not Ott's word and does not make him ready to step." "Eva explained the signal card." :after #("plans") :pattern "ask ?thing about the signal card")
 ) :rooms [road.id way.id home.id] :closed [home.id] :cast {sena.id road.id ott.id road.id eva.id road.id osman.id road.id} :props {rope.id sena.id strip None ground None step None far None card None mark None note None}
 :local {far (Entity "feature" "the far side" #("far side") "The far side of Ott's chosen rope turn.") strip (Entity "feature" "the clear practice strip" #("strip") "A short strip clear of the public walking path.") ground (Entity "feature" "the rope ground place" #("ground place") "The place where Sena can lay her rope flat.") step (Entity "feature" "the separate foot mark" #("foot mark") "A separate mark for Ott's ready practice.") card (Entity "feature" "the signal card" #("signal card" "card") "A separate card for Ott's signal mark.") mark (Entity "feature" "Ott's signal mark" #("signal mark") "Ott's mark to remember his ready word.") note (Entity "feature" "the turn note" #("turn note") "A note of the turn Sena and Ott chose.")}
 :fixtures [rope.id strip ground step far card mark note] :open-holders {strip "on" ground "on" far "on" card "on"} :aliases {sena.id #("sena") ott.id #("ott") eva.id #("eva") osman.id #("osman") rope.id #("jump rope" "rope")}
 :answers {"where is senas rope" rope-place "what did sena and ott choose" choice "what happened in the rope turn" action-state "what did the ready practice show" test-state "where is the signal card" (fn [w] (at-item w card)) "where is ott" (fn [w] (if (= (.get w.positions ott.id) far) "Ott stands on the far side of the strip." "Ott is on Haw Lane."))} :village v))
(defclass SenaRopePause [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-rope") (.play-beat (super) (beat._replace :reply (+ "Sena says the rope is hers and she has not lent it. " (rope-place self))))
   (= beat.id "detail-ott") (.play-beat (super) (beat._replace :reply (+ "Ott says he can say ready or wait. " (action-state self))))
   (= beat.id "detail-eva") (.play-beat (super) (beat._replace :reply (+ (test-state self) " " (action-state self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (action-state self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item rope.id) (+ "Sena's own jump rope. " (rope-place self)) (= item card) (if (or (in "mark-held" self.story) (in "mark-ground" self.story)) "Ott's signal card has his mark to remember ready." "Ott's signal card is blank.") (= item note) (+ (choice self) " " (action-state self)) True (.description (super) item))))
(setv story-type SenaRopePause)
(setv walkthroughs {"held-end" #("ask sena about the rope" "ask ott about the turn" "ask eva about helping ott" "check the clear strip with osman" "lay the rope for the check with sena" "stand at the mark with ott" "practice the ready word with ott" "discuss the rope plans with eva" "choose the held rope with ott" "mark the held turn with ott" "hold the rope still with sena" "step over the held rope with ott" "finish the held rope turn with sena") "ground-end" #("ask sena about the rope" "ask ott about the turn" "ask eva about helping ott" "check the clear strip with osman" "lay the rope for the check with sena" "stand at the mark with ott" "practice the ready word with ott" "discuss the rope plans with eva" "choose the ground rope with ott" "mark the ground turn with ott" "leave the rope on the ground with sena" "step over the ground rope with ott" "finish the ground rope turn with sena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
