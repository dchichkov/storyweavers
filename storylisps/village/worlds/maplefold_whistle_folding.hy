"Whistle and the Folding"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bird (v.fact "maplefold-whistle") moss (v.one bird.id "owner") home (v.one bird.id "home") road (v.one home.id "street") rin (v.fact "rin-dan") ami (v.fact "ami-dan") tom (v.fact "tom-soto") scoop (v.fact "maplefold-whistle-seed-scoop") cage "whistle-fold-cage" first-perch "whistle-fold-first-perch" second-perch "whistle-fold-second-perch" basket "whistle-fold-basket" table "whistle-fold-table" first "whistle-fold-first-cloth" second "whistle-fold-second-cloth" card "whistle-fold-plan-card")
(assert (= "family" (get home.fields "access"))) (assert (= moss.id (rin.one "parent"))) (assert (= moss.id (ami.one "parent"))) (assert (in tom.id (moss.targets "neighbor"))) (assert (= moss.id (scoop.one "owner")))
(defn folding [w] (cond (in "fold-second" w.story) "Both cloths are folded on the table and the basket is empty." (in "fold-first" w.story) "Rin's first cloth is folded on the table; the second remains unfolded in the basket." (in "choose-wait" w.story) "Both cloths remain unfolded in the basket; the plan card records a later choice of time." (in "prepare" w.story) "Both cloths are unfolded in the basket; no final plan has been completed." True "The folding basket has not yet been set out."))
(defn observed [w] (if (in "watch" w.story) "Whistle gave a chirp and moved from the first perch to the second while Rin put the cloth down. The cause is not known." "The family has not yet watched that moment with Whistle."))
(defn responsibility [w] (cond (in "fold-second" w.story) "Rin folded one cloth and Moss folded the other; Tom stayed with Ami." (in "choose-fold" w.story) "Rin chose to fold one cloth, with Moss helping with the other; the job may still be in progress." (in "choose-wait" w.story) "Rin chose to wait; Moss and Rin will choose another time, which is not yet set." True "Rin has not yet chosen whether to fold now or wait."))
(setv base (connected-story "Whistle and the Folding" road.id
 "Rin has offered to help fold two family cloths while Whistle is in its home cage. Moss wants the family to notice the bird without guessing what it feels. Rin can fold with help now or leave a clear plan to finish later."
 "Observe Whistle, let Rin choose, and leave the actual cloths in the state the plan describes."
 {"finish-fold" #("finish-fold" "Rin and Moss fold both cloths now.") "finish-wait" #("finish-wait" "Both cloths wait unfolded with a plan card.")}
 #(
 (Beat "ask-moss" "ask-moss" moss.id
  "Moss has asked Rin to help fold two clean household cloths. Whistle, Moss's finch, is in its usual home cage in the same room. Moss wants the family to notice what happens around the bird while they work, without assuming a single chirp tells them exactly what it feels. Rin can help decide how to handle the folding."
  "Moss has asked Rin to help fold two clean household cloths." :pattern "ask ?thing about whistles room")
 (Beat "ask-rin" "ask-rin" rin.id
  "Rin says they promised to help fold the two cloths for the family. ‘I can do one,’ they say, and ask Moss to help with the other. Ami points at the basket. Moss says the cloths are clean and can wait there if they decide not to finish now. No one needs to handle Whistle for this job."
  "Rin says they promised to help fold the two cloths for the family." :pattern "ask ?thing about the cloths" :after #("ask-moss"))
 (Beat "ask-tom" "ask-tom" tom.id
  "Tom is visiting his neighbor Moss and offers to keep Ami company while Moss and Rin decide. He can read the little household plan back if they write one. Moss says the family home is private; Tom and the visitor may enter only for this short visit. The bird and its seed scoop remain at home."
  "Tom is visiting his neighbor Moss and offers to keep Ami company while Moss and Rin decide." :pattern "ask ?thing about the visit" :after #("ask-rin"))
 (Beat "invite" "invite" moss.id
  "Moss invites Tom and the visitor into the family home for one short supervised visit. Rin and Ami are at home with Moss. Moss will keep Whistle's cage closed, and the visitor will not handle the bird or its scoop. Leaving ends the visitor's invitation. The family can still decide whether to fold the cloths today."
  "Moss invites Tom and the visitor into the family home for one short supervised visit." :pattern "ask ?thing for a household visit" :after #("ask-tom") :reveal #(#(moss.id home.id) #(rin.id home.id) #(ami.id home.id) #(tom.id home.id)))
 (Beat "prepare" "prepare" moss.id
  "Moss sets a basket with two actual clean cloths beside a low table. Whistle is inside its closed home cage on its first perch, with water available. Rin stands by the basket, and Ami stays with Tom. The bird's seed scoop remains on its home shelf; this is not a feeding turn."
  "Moss sets a basket with two actual clean cloths beside a low table." :pattern "set out the folding basket with ?thing" :after #("invite") :reveal #(#(cage home.id) #(first-perch cage) #(second-perch cage) #(bird.id first-perch) #(basket home.id) #(table home.id) #(first basket) #(second basket)))
 (Beat "hear-rin" "hear-rin" rin.id
  "Rin lifts one cloth from the basket and says they can fold it on the table. Moss asks them to put it back while everyone listens and watches the room. Rin returns it. The two cloths are still separate and unfolded in the basket. Ami points toward Whistle's cage but does not touch it."
  "Rin lifts one cloth from the basket and says they can fold it on the table." :pattern "ask ?thing about the first fold" :after #("prepare"))
 (Beat "watch" "watch" moss.id
  "As Rin puts the cloth down, Whistle chirps once and hops from the first perch to the second inside the closed cage. Nobody touches the bird. Moss says the hop and chirp are what they observed; they cannot tell from one moment whether the cloth caused either. Whistle remains free to move inside its home."
  "As Rin puts the cloth down, Whistle chirps once and hops from the first perch to the second inside the closed cage." :pattern "watch whistle with ?thing" :after #("hear-rin") :reveal #(#(bird.id second-perch)))
 (Beat "discuss" "discuss" moss.id
  "Moss offers two reasonable plans. Rin and Moss can fold the two cloths one at a time on the table while Tom keeps Ami nearby, watching the room without demanding any response from Whistle. Or they can leave both cloths in the basket for later and write that plan. Rin can choose; neither plan claims to say what the bird feels."
  "Moss offers two reasonable plans." :pattern "discuss the folding with ?thing" :after #("watch"))
 (Beat "ask-rin-choice" "ask-rin-choice" rin.id
  "Rin says, ‘One, then one.’ They can fold a cloth slowly with Moss and stop if they want. Rin is also happy to leave both in the basket and ask Moss to help later. Tom repeats both choices so Ami can see the cloths. Moss will keep the cage closed either way."
  "Rin says, ‘One, then one." :pattern "ask ?thing about folding now" :after #("discuss"))
 (Beat "ask-tom-choice" "ask-tom-choice" tom.id
  "Tom says waiting means the family still has two unfolded cloths to handle later, not that the job is done. If Rin folds now, Tom can watch Ami while Moss helps with the second cloth. If Rin waits, Tom can read a simple note back to Moss. The choice changes the actual cloths and the household plan."
  "Tom says waiting means the family still has two unfolded cloths to handle later, not that the job is done." :pattern "ask ?thing about waiting" :after #("ask-rin-choice"))
 (Beat "choose-fold" "choose-fold" rin.id
  "Rin chooses to fold now. Moss agrees to help with the second cloth, and Tom stays with Ami. Whistle remains in its closed cage, free to move inside. The two cloths are still in the basket until Rin and Moss actually fold them; the choice alone does not finish the job."
  "Rin chooses to fold now." :pattern "choose to fold the cloths with ?thing" :after #("ask-tom-choice") :group "choice")
 (Beat "fold-first" "fold-first" rin.id
  "Rin takes the first actual cloth from the basket, folds it on the low table and leaves it there. The second cloth remains unfolded in the basket. Moss watches and asks whether Rin still wants help with the other. Rin says yes. Nobody touches Whistle or claims the bird must stay on either perch."
  "Rin takes the first actual cloth from the basket, folds it on the low table and leaves it there." :pattern "fold the first cloth with ?thing" :after #("choose-fold") :reveal #(#(first table)))
 (Beat "fold-second" "fold-second" moss.id
  "Moss takes the second actual cloth from the basket, folds it and places it with the first on the table. Rin points to the two folded cloths; the basket is now empty. Tom says he has stayed with Ami. Whistle's cage remains closed and the family does not infer a future response from the earlier hop."
  "Moss takes the second actual cloth from the basket, folds it and places it with the first on the table." :pattern "fold the second cloth with ?thing" :after #("fold-first") :reveal #(#(second table)))
 (Beat "finish-fold" "finish-fold" rin.id
  "Rin checks the two actual folded cloths together on the table and the empty basket. Moss thanks Rin for doing one and accepting help with the other. Tom and Ami remain nearby. Whistle stays in its closed home cage; the family has not handled it or claimed to know why it gave a chirp."
  "Rin checks the two actual folded cloths together on the table and the empty basket." :pattern "finish the folding with ?thing" :after #("fold-second") :group "ending")
 (Beat "choose-wait" "choose-wait" rin.id
  "Rin chooses to wait before folding. Moss agrees and leaves both actual unfolded cloths in their basket. Tom keeps Ami nearby. Moss writes a separate plan card: two cloths wait in the basket; Moss and Rin will choose another time together. No exact time is promised."
  "Rin chooses to wait before folding." :pattern "choose to wait on the cloths with ?thing" :after #("ask-tom-choice") :group "choice" :reveal #(#(card table)))
 (Beat "read-wait" "read-wait" tom.id
  "Tom reads the actual plan card back to Moss and Rin. It says the two cloths remain in the basket and that Moss and Rin will choose another time. Rin points to both cloths. The low table is still clear, and the note does not describe an unfinished job as complete."
  "Tom reads the actual plan card back to Moss and Rin." :pattern "read the waiting plan with ?thing" :after #("choose-wait"))
 (Beat "finish-wait" "finish-wait" moss.id
  "Moss leaves the two actual unfolded cloths in the basket with the waiting plan card on the table. Rin has chosen to pause and will decide another time with Moss; no later folding is claimed. Tom and Ami remain nearby. Whistle stays in its closed home cage and is not handled."
  "Moss leaves the two actual unfolded cloths in the basket with the waiting plan card on the table." :pattern "finish the waiting plan with ?thing" :after #("read-wait") :group "ending")
 (Beat "ask-scoop" "ask-scoop" moss.id
  "Moss says Whistle's seed scoop belongs to them and stays on its shelf. Moss may shift or lend it, but has not offered it to the visitor. The family is folding clean cloths, not feeding Whistle. Tom keeps the basket away from the cage and the scoop is not used."
  "Moss says Whistle's seed scoop belongs to them and stays on its shelf." :pattern "ask ?thing about whistles scoop" :after #("prepare"))
 (Beat "ask-hop" "ask-hop" moss.id
  "Moss says Whistle gave a chirp once and moved from the first perch to the second while Rin put a cloth down. That is an observation, not proof that the cloth caused the hop or that the bird wants a particular plan. The cage stays closed and Whistle can move inside it."
  "Moss says Whistle gave a chirp once and moved from the first perch to the second while Rin put a cloth down." :pattern "ask ?thing about the hop" :after #("watch"))
 ) :rooms [road.id home.id] :cast {moss.id road.id rin.id road.id ami.id road.id tom.id road.id bird.id home.id} :props {scoop.id home.id cage None first-perch None second-perch None basket None table None first None second None card None}
 :local {cage (Entity "feature" "Whistle's closed home cage" #("cage") "Whistle's closed home cage, with water available.") first-perch (Entity "feature" "first perch" #("first perch") "One perch inside Whistle's cage.") second-perch (Entity "feature" "second perch" #("second perch") "A second perch inside Whistle's cage.") basket (Entity "feature" "the folding basket" #("folding basket" "basket") "A basket for the two family cloths.") table (Entity "feature" "the folding table" #("folding table" "table") "A low table for the family cloths and plan.") first (Entity "feature" "the first cloth" #("first cloth") "The first clean cloth for the family to fold.") second (Entity "feature" "the second cloth" #("second cloth") "The second clean cloth for the family to fold.") card (Entity "feature" "the waiting plan card" #("plan card") "A separate household plan for the cloths.")}
 :fixtures [scoop.id cage first-perch second-perch basket table first second card] :open-holders {cage "in" first-perch "on" second-perch "on" basket "in" table "on"} :aliases {moss.id #("moss") rin.id #("rin") ami.id #("ami") tom.id #("tom") bird.id #("whistle") scoop.id #("seed scoop")} :answers {"what happened to the cloths" folding "what did whistle do" observed "who will fold the cloths" responsibility "where is the seed scoop" (fn [w] (at-item w scoop.id))} :village v))
(defclass WhistleFolding [base]
 (defn before-travel [self room] (when (= room home.id) (when (not (in "invite" self.story)) (raise (RuleError "Moss must invite you for the household visit first."))) (when (in home.id self.visited) (raise (RuleError "The supervised family visit has ended.")))) (.before-travel (super) room))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "fold-first") (not (in "choose-fold" self.story))) "Rin has not chosen to fold now.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-hop") (or (in "choose-fold" self.story) (in "choose-wait" self.story))) (.play-beat (super) (beat._replace :reply (+ (observed self) " " (responsibility self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item first) (if (in "fold-first" self.story) "The first cloth is folded on the table." "The first cloth remains unfolded in the basket.") (= item second) (if (in "fold-second" self.story) "The second cloth is folded on the table." "The second cloth remains unfolded in the basket.") (= item card) "The waiting plan says two cloths wait in the basket; Moss and Rin will choose another time." True (.description (super) item))))
(setv story-type WhistleFolding entry-room road.id anchor-facts #("maplefold-whistle" "maplefold-whistle-seed-scoop" "maplefold-23-red-sill" "red-sill" "moss-dan" "rin-dan" "ami-dan" "tom-soto")
 walkthroughs {"finish-fold" #("ask moss about whistles room" "ask rin about the cloths" "ask tom about the visit" "ask moss for a household visit" "go to 23 red sill" "set out the folding basket with moss" "ask rin about the first fold" "watch whistle with moss" "discuss the folding with moss" "ask rin about folding now" "ask tom about waiting" "choose to fold the cloths with rin" "fold the first cloth with rin" "fold the second cloth with moss" "finish the folding with rin") "finish-wait" #("ask moss about whistles room" "ask rin about the cloths" "ask tom about the visit" "ask moss for a household visit" "go to 23 red sill" "set out the folding basket with moss" "ask rin about the first fold" "watch whistle with moss" "discuss the folding with moss" "ask rin about folding now" "ask tom about waiting" "choose to wait on the cloths with rin" "read the waiting plan with tom" "finish the waiting plan with moss")})
(setv optional-walkthroughs {"finish-wait" #("ask moss about whistles room" "ask rin about the cloths" "ask tom about the visit" "ask moss for a household visit" "go to 23 red sill" "set out the folding basket with moss" "ask moss about whistles scoop" "ask rin about the first fold" "watch whistle with moss" "ask moss about the hop" "discuss the folding with moss" "ask rin about folding now" "ask tom about waiting" "choose to wait on the cloths with rin" "read the waiting plan with tom" "finish the waiting plan with moss")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
