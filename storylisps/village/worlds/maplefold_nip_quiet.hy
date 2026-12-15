"Nip approaches its own hay bowl when the room becomes quiet."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) nip (v.fact "maplefold-nip") bowl (v.fact "maplefold-nip-hay-bowl") tom (v.fact "tom-soto") ray (v.fact "ray-soto") home (v.fact "maplefold-21-maple-drive") road (v.one home.id "street") hutch "nip-quiet-hutch" mat "nip-quiet-mat" hay "nip-quiet-hay" near "nip-quiet-near" far "nip-quiet-far" cloth "nip-quiet-cloth" paper "nip-quiet-paper" near-note "nip-quiet-near-note" far-note "nip-quiet-far-note" rest-note "nip-quiet-rest-note" observation "nip-quiet-observation")
(assert (= "guinea" (get nip.fields "species")))
(assert (= tom.id (nip.one "owner")))
(assert (= home.id (nip.one "home")))
(assert (= tom.id (bowl.one "owner")))
(assert (= home.id (bowl.one "kept-at")))
(assert (bowl.allowed? "shift" tom.id))
(assert (not (bowl.allowed? "take" ray.id)))
(assert (= "family" (get home.fields "access")))
(assert (in tom.id (home.targets "residents")))
(assert (in ray.id (home.targets "residents")))
(defn nip-answer [w] (cond (= (.get w.positions nip.id) hutch) "Nip is in its open hutch inside the family home." (= (.get w.positions nip.id) mat) "Nip is on the feeding mat beside its hay bowl." True "Nip is inside the family home before the visit."))
(defn response-answer [w] (cond (in "watch-approach" w.story) "After the room became quiet, Nip came from the hutch to its bowl; this is one observation, not a promise of the next response." (in "wait-quiet" w.story) "The room is quiet and Nip is still in the hutch; the group has not yet watched its next move." (in "hear-rustle" w.story) "A cloth rustled and Nip stayed in the hutch during that short sound." True "The group has not yet observed Nip during the visit."))
(defn plan-answer [w] (cond (in "finish-near" w.story) "Ray sits at the checked near place while Nip remains beside its bowl; Tom keeps the hay available." (in "finish-far" w.story) "Ray sits at the farther place; Nip has returned to its hutch and Tom keeps the hay available." (in "choose-near" w.story) "Ray chose the checked near place; the final observation is still to come." (in "choose-far" w.story) "Ray chose the farther place; the final observation is still to come." True "Tom and Ray have not yet chosen where Ray will sit for the last look."))
(setv base (connected-story "Nip Takes a Moment" road.id
 "Tom invites a visitor to meet Nip at his family home. Ray expects the guinea pig to come to its hay as soon as a cloth rustles, but Nip stays in its hutch. Tom keeps the hay available and asks everyone to wait for the next move the animal chooses before deciding where Ray should sit for a quiet look."
 "With Tom's permission, observe Nip at its own pace and choose a checked place for Ray's final quiet look."
 {"finish-near" #("finish-near" "Ray sits at the checked near place while Nip stays by its bowl.") "finish-far" #("finish-far" "Ray sits at the farther place while Nip stays by its bowl.")}
 #(
 (Beat "ask-tom" "ask-tom" tom.id
 "Tom owns Nip and lives with Ray at 21 Maple Drive. Ray wants to show a visitor how Nip comes to its hay. Tom says the home is for the family, and a visitor must ask before entering. ‘Nip can stay in the hutch or come out,’ he says. ‘We will not lift it out or move the bowl away to make it follow a plan.’"
 "Tom explains the private home and Nip's freedom to stay in the hutch." :pattern "ask ?thing about nip")
 (Beat "ask-ray" "ask-ray" ray.id
 "Ray says he often hears a cloth rustle before Nip looks toward the feeding place. He expects the sound to bring Nip out this time. Tom asks him to describe what actually happens instead of promising the visitor a fixed response. Ray agrees not to reach into the hutch, call repeatedly, or put his hand in front of Nip. He can sit quietly while Tom cares for the bowl."
 "Ray expects a response to a rustle but agrees to watch without reaching in." :after #("ask-tom") :pattern "ask ?thing about the sound")
 (Beat "invite" "invite" tom.id
 "Tom invites the visitor inside for this one visit with him and Ray. The invitation ends when the visitor leaves the house. He asks everyone to keep the path to Nip's hutch clear and to let Nip remain there if it wants. Ray agrees. Tom will handle Nip's own hay bowl, which belongs to him and stays at the family home."
 "Tom gives permission for one visit with him and Ray." :after #("ask-ray") :pattern "ask ?thing for a visit" :reveal #(#(tom.id home.id) #(ray.id home.id)))
 (Beat "settle-room" "settle-room" tom.id
 "Inside the family home, Tom shows the open hutch and the feeding mat. Nip is resting in the hutch. Its hay bowl is on the feeding mat, and Tom has put its usual hay in the bowl. The way between hutch and bowl is clear, and Nip can return to the hutch whenever it wants. Tom points out that he may move or lend the bowl, while Ray may not take it."
 "Nip rests in the hutch and its usual hay is available in its own bowl." :after #("invite") :pattern "settle the room with ?thing" :reveal #(#(hutch home.id) #(mat home.id) #(nip.id hutch) #(bowl.id mat) #(hay bowl.id) #(near home.id) #(far home.id) #(cloth home.id) #(paper home.id)))
 (Beat "check-path" "check-path" ray.id
 "Ray checks the short route from the open hutch to the feeding mat without putting a hand in the hutch. The bowl sits level and the hay is within Nip's reach if it comes out. Tom checks that the route back stays open as well. Ray points out two places where he could sit without blocking either direction: one nearby and one farther away."
 "Nip has an open route between the hutch and its hay bowl." :after #("settle-room") :pattern "check the feeding path with ?thing")
 (Beat "hear-rustle" "hear-rustle" ray.id
 "Ray makes one small rustle with a cloth from the farther place, then puts it down. Nip stays in the hutch during that short sound. Ray says he expected it to come straight to the bowl. Tom answers, ‘That is useful to notice. It does not have to do the same thing every time.’ He leaves the hay where Nip can reach it and asks everyone to stop making sounds for a while."
 "The cloth rustled once and Nip stayed in the hutch during the sound." :after #("check-path") :pattern "make one rustle with ?thing" :reveal #(#(cloth far) #(observation home.id)))
 (Beat "wait-quiet" "wait-quiet" tom.id
 "Tom lets the room become quiet. Ray puts his hands on his knees at the farther place. The hay bowl remains on the mat; Nip remains in the hutch for this moment. Tom says they do not need to decide that Nip will stay there, and they should not make another sound to force a result. The next action is simply to watch and leave the path clear."
 "The room is quiet and the group is ready to observe the next move." :after #("hear-rustle") :pattern "wait quietly with ?thing")
 (Beat "watch-approach" "watch-approach" ray.id
 "After a quiet pause, Nip comes out of the hutch, walks to the feeding mat, and begins to eat from its own hay bowl. Ray points without reaching toward it. ‘It came after we stopped,’ he says. Tom agrees that they saw this sequence once; they cannot tell exactly why Nip chose that moment. The bowl stays on the mat, and the route back to the hutch stays open."
 "After the quiet pause Nip came to its bowl and began eating." :after #("wait-quiet") :pattern "watch nip approach with ?thing" :reveal #(#(nip.id mat)))
 (Beat "check-near" "check-near" tom.id
 "Tom checks the near sitting place without moving the bowl or blocking Nip's route to the hutch. Ray sits there for a short test with his hands in his lap. Nip keeps eating beside its bowl. Ray says the nearer view lets him see the bowl clearly, but Tom reminds him that a wish to touch is not permission: Nip can move away at any time. Ray remains there while they inspect the position."
 "The checked near place leaves Nip's route open during a short quiet test." :after #("watch-approach") :pattern "check the near place with ?thing" :reveal #(#(near-note near) #(ray.id near)))
 (Beat "check-far" "check-far" ray.id
 "Ray moves to the farther sitting place and can still see Nip and the bowl. Tom checks that this place also leaves the hutch route clear. Nip stays at the bowl through the short check. From here Ray has a wider view of both the feeding mat and the open hutch, though the bowl is farther away. Neither test promises Nip will stay in the same place later."
 "The checked farther place also leaves the hutch route open." :after #("check-near") :pattern "check the far place with ?thing" :reveal #(#(far-note far) #(ray.id far)))
 (Beat "discuss" "discuss" tom.id
 "Tom asks Ray which checked place he would like for one final quiet look. Ray can sit near enough to see the bowl clearly, or stay farther back to watch both the hutch and mat. In either case Nip has hay and an open way back. Tom will stop the visit if Nip moves away, and the visitor will not touch or take the bowl."
 "Ray may choose either checked sitting place for the final look." :after #("check-far") :pattern "discuss the final look with ?thing")
 (Beat "choose-near" "choose-near" ray.id
 "Ray chooses the near place and sits there quietly with his hands in his lap. The hay bowl remains on its mat and the hutch route remains open. Nip stays beside the bowl at this moment. Tom points to the NEAR note at Ray's place and asks him to watch once more rather than assume Nip has agreed to stay."
 "Ray is at the near place; a final observation remains." :after #("discuss") :group "choice" :pattern "choose the near place with ?thing" :reveal #(#(ray.id near)))
 (Beat "finish-near" "finish-near" tom.id
 "Tom and Ray watch quietly. Nip remains beside its bowl and eats for this short final look while Ray sits at the checked near place. Tom leaves the hay available and the hutch route open. Ray says he expected an immediate response to the rustle, but the approach they actually saw came after a pause. Tom will end the visit if Nip chooses to leave."
 "Nip stayed by the bowl during the near quiet look." :after #("choose-near") :group "ending" :pattern "finish the near look with ?thing")
 (Beat "choose-far" "choose-far" ray.id
 "Ray chooses the farther place and sits there quietly with his hands in his lap. From there he can see both the hutch and the feeding mat. The hay bowl remains on its mat and Nip remains beside it at this moment. Tom points to the FAR note at Ray's place and asks for one more observation before ending."
 "Ray is at the farther place; a final observation remains." :after #("discuss") :group "choice" :pattern "choose the far place with ?thing" :reveal #(#(ray.id far)))
 (Beat "finish-far" "finish-far" tom.id
 "Tom and Ray watch quietly. Nip finishes this short visit to the bowl and walks back to its open hutch while Ray sits at the checked farther place. Tom leaves the hay available and the route open. Ray can see both places and says the quiet pause, not the first rustle, came before the approach they observed. Tom does not claim Nip returned because of where Ray sat."
 "Nip returned to the hutch during the farther quiet look." :after #("choose-far") :group "ending" :pattern "finish the far look with ?thing" :reveal #(#(nip.id hutch)))
 (Beat "ask-bowl" "ask-bowl" tom.id
 "Tom identifies Nip's hay bowl as his own, kept at the family home and used for Nip. He may shift or lend it, but Ray may not take it. Tom has left the usual hay available on the feeding mat throughout this observation. A bowl being visible does not give a visitor permission to move it or use food to make Nip perform."
 "Tom keeps Nip's bowl and hay available on the feeding mat." :after #("settle-room") :pattern "ask ?thing about the bowl")
 (Beat "ask-first" "ask-first" ray.id
 "Ray recalls the first sound: he made one small rustle and Nip stayed in the hutch during that short interval. He had expected Nip to come out immediately. He says that was an observation of one moment, not a reason to keep repeating the sound or claim that Nip never answers it. Tom agrees to let the animal set its own pace."
 "Nip stayed in the hutch during the one short rustle." :after #("hear-rustle") :pattern "ask ?thing about the first sound")
 (Beat "ask-after" "ask-after" ray.id
 "Ray recalls the next part of the observation: after the room became quiet, Nip came from the hutch to the feeding mat and began eating. The hay and the route remained available during the wait. Ray says he saw the order but cannot know exactly what Nip was thinking. Tom agrees that the hutch must remain available if Nip wants it."
 "The observed approach followed a quiet pause." :after #("watch-approach") :pattern "ask ?thing about the quiet pause")
 ) :rooms [road.id home.id] :cast {tom.id road.id ray.id road.id} :props {nip.id home.id bowl.id home.id hutch None mat None hay None near None far None cloth None paper None near-note None far-note None rest-note None observation None}
 :local {hutch (Entity "feature" "Nip's open hutch" #("open hutch" "hutch") "Nip's resting hutch is open to the feeding mat.") mat (Entity "feature" "Nip's feeding mat" #("feeding mat") "The family feeding mat beside the hutch.") hay (Entity "item" "Nip's usual hay" #("usual hay") "Hay Tom has placed in Nip's own bowl.") near (Entity "feature" "near sitting place" #("near place") "A checked place where Ray can sit without blocking Nip's path.") far (Entity "feature" "far sitting place" #("far place") "A checked place with a wider view of the hutch and mat.") cloth (Entity "feature" "rustling cloth" #("cloth") "The cloth Ray used for one short sound.") paper (Entity "item" "visit paper" #("visit paper") "A separate paper for Ray's observation.") near-note (Entity "item" "near place note" #("near note") "The near place was checked with the hutch route clear.") far-note (Entity "item" "far place note" #("far note") "The farther place was checked with the hutch route clear.") rest-note (Entity "item" "quiet visit note" #("quiet note") "The bowl and hutch remain available to Nip.") observation (Entity "item" "first sound note" #("sound note") "Nip stayed in the hutch during one small rustle.")}
 :fixtures [nip.id bowl.id hutch mat hay near far cloth paper near-note far-note rest-note observation] :open-holders {hutch "in" mat "on" bowl.id "in" near "on" far "on"} :aliases {tom.id #("tom") ray.id #("ray") nip.id #("nip") bowl.id #("hay bowl")} :answers {"nip" nip-answer "response" response-answer "plan" plan-answer "where is the bowl" (fn [w] (at-item w bowl.id))} :village v))
(defclass NipQuiet [base]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Tom before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "The visit ended when you left. Ask Tom for a new invitation another day.")))
  (.before-travel (super) room)))
(setv story-type NipQuiet entry-room road.id anchor-facts #("maplefold-nip" "maplefold-nip-hay-bowl" "maplefold-21-maple-drive" "maple-drive" "tom-soto" "ray-soto"))
(setv common #("ask tom about nip" "ask ray about the sound" "ask tom for a visit" "go to 21 maple drive" "settle the room with tom" "check the feeding path with ray" "make one rustle with ray" "wait quietly with tom" "watch nip approach with ray" "check the near place with tom" "check the far place with ray" "discuss the final look with tom"))
(setv walkthroughs {"finish-near" (+ common #("choose the near place with ray" "finish the near look with tom")) "finish-far" (+ common #("choose the far place with ray" "finish the far look with tom"))})
(setv optional-walkthroughs {"finish-near" (+ common #("ask tom about the bowl" "ask ray about the first sound" "ask ray about the quiet pause" "choose the near place with ray" "finish the near look with tom"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
