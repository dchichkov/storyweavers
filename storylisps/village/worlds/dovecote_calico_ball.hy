"Calico taps a paper ball with a paw in Nell's home."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) cat (v.fact "dovecote-calico") brush (v.fact "dovecote-calico-brush") nell (v.fact "nell-reed") jo (v.fact "jo-reed") hamid (v.fact "hamid-reed") home (v.one cat.id "home") road (v.one home.id "street") rug "calico-play-rug" chair "calico-low-chair" beside "calico-chair-side" ball "calico-paper-ball" tray "calico-low-tray" cloth "calico-soft-stop" end "calico-rug-end" note "calico-play-note" card "calico-first-roll-card")
(assert (= (get cat.fields "species") "cat"))
(assert (= (cat.one "owner") nell.id))
(assert (= (cat.one "home") home.id))
(assert (= (nell.one "home") home.id))
(assert (= (brush.one "owner") nell.id))
(assert (= (brush.one "used-with") cat.id))
(assert (in nell.id (jo.targets "parent")))
(assert (in hamid.id (jo.targets "parent")))
(assert (= (get home.fields "access") "family"))
(setv entry-room road.id anchor-facts #("dovecote-calico" "dovecote-calico-brush" "nell-reed" "jo-reed" "hamid-reed" home.id road.id))
(defn outcome [w] (cond (in "stop-end" w.story) "Calico pushed the paper ball with a paw across the rug and it stopped against the soft cloth." (in "tray-end" w.story) "Calico pushed the paper ball with a paw in a shallow tray and it stayed there for that turn." True "The family has not yet chosen how to set up the next turn."))
(defn first-roll [w]
  (cond (in "retrieve" w.story) "Calico sent the paper ball under the chair. Jo brought it back with Nell's agreement."
        (in "batted-first" w.story) "Calico sent the paper ball under the chair. It is still there."
        True "The group has not yet observed the first ball turn."))
(setv story-type (connected-story "Calico and the Paper Ball" road.id
 "Calico is Nell's cat and lives with her family on Dove Street. Jo rolls a paper ball for Calico inside. When Calico taps it with a paw under a low chair, Jo can bring it back and the family can change the play space: a soft cloth can stop the ball at the rug edge, or a shallow tray can hold the next turn. Nell invites the visitor for this observation."
 "Watch Calico's first turn, choose a different setup, and see what actually happens next."
 {"stop-end" #("ball-at-cloth" "The ball stopped at the soft cloth.") "tray-end" #("ball-in-tray" "The ball stayed in the shallow tray.")}
 #((Beat "invited" "ask-cat" nell.id
 "On Dove Street, Nell says Calico has a small paper ball inside and Jo is about to play. She invites you to the family room to watch this visit, while asking everyone to let Calico leave or stop whenever the cat chooses. Hamid and Jo go in with Nell."
 "Nell invited the group to watch Calico at home." :reveal #(#(nell.id home.id) #(jo.id home.id) #(hamid.id home.id) #(rug home.id) #(chair home.id) #(beside home.id) #(cat.id rug) #(ball jo.id) #(tray home.id) #(cloth home.id) #(end rug)) :pattern "ask ?thing about calico")
 (Beat "heard-jo" "ask-jo" jo.id
 "Inside, Jo shows the small paper ball. 'Calico may bat it, or may leave it alone,' they say. Nell says the cat can stay on the rug or walk away. Hamid watches from the side so he does not block the route to the chair or the rest of the room."
 "Jo offered a ball without requiring Calico to play." :after #("invited") :pattern "ask ?thing about the paper ball")
 (Beat "batted-first" "watch-first" jo.id
 "Jo rolls the paper ball a short way along the rug. Calico reaches out and taps it with a paw; the ball rolls under the low chair. Calico walks to the side of the chair and looks toward it. Jo says, 'That is where it went,' without claiming the cat will always follow."
 "Calico pushed the ball with a paw under the low chair." :after #("heard-jo") :reveal #(#(ball chair) #(cat.id beside)) :pattern "watch the first ball turn with ?thing")
 (Beat "retrieve" "retrieve-ball" jo.id
 "Jo asks Nell before reaching under the chair, then takes the paper ball out and sets it beside the rug. Calico stays at the chair side and can choose whether to approach it again. Hamid suggests changing the play setup so another roll is easier to find."
 "Jo brought the ball back with Nell's agreement." :after #("batted-first") :reveal #(#(ball rug)) :pattern "bring the paper ball back with ?thing")
 (Beat "hear-choice" "ask-choice" hamid.id
 "Hamid says a soft cloth can be placed at the rug end so the ball has something to meet. Or Nell can place a shallow tray on the rug for one turn. Jo says Calico may play or stop under either plan. The family agrees to watch the next action rather than promise what the cat will do."
 "The family can try a cloth stop or a shallow tray." :after #("retrieve") :pattern "ask ?thing about the two setups")
 (Beat "stop-choice" "choose-stop" nell.id
 "Nell chooses the soft cloth. She lays it at the far end of the rug, clear of Calico's path. Jo keeps the ball beside the rug until Nell says the cloth is ready. The shallow tray stays in its place; Calico remains free to approach or leave."
 "Nell placed the soft cloth at the rug end." :after #("hear-choice") :group "setup" :reveal #(#(cloth end)) :pattern "place the soft stop with ?thing")
 (Beat "stop-play" "play-stop" jo.id
 "Jo rolls the ball gently along the rug. Calico comes from the chair side and taps it with a paw. The ball reaches the soft cloth and stops against it during this turn. Calico pauses on the rug. Nell asks Jo to write down what happened in this one roll."
 "Calico pushed the ball with a paw and it stopped at the cloth." :after #("stop-choice") :reveal #(#(ball cloth) #(cat.id rug)) :pattern "try the rug turn with ?thing")
 (Beat "stop-end" "finish-stop" nell.id
 "Nell leaves the ball by the cloth and lets Calico decide whether to keep playing. Jo writes that the first ball went under the chair and this turn stopped at the cloth. The tray was not used; the cat was not carried or held in place."
 "The rug game used the soft stop for one observed turn." :after #("stop-play") :reveal #(#(note home.id)) :pattern "finish the rug game with ?thing")
 (Beat "tray-choice" "choose-tray" nell.id
 "Nell chooses the shallow tray. She puts it flat on the rug and asks Jo to set the paper ball inside. The soft cloth stays aside. Calico can look, bat the ball, or walk away; nobody picks the cat up to place it at the tray."
 "Nell placed the shallow tray on the rug." :after #("hear-choice") :group "setup" :reveal #(#(tray rug) #(ball tray)) :pattern "place the shallow tray with ?thing")
 (Beat "tray-play" "play-tray" jo.id
 "Jo gives the ball a small roll inside the tray. Calico comes from the chair side and taps it with a paw; this time it moves to the tray edge and stays inside during the turn. Nell says that is what they saw with this shallow tray, not a promise about every ball or every turn."
 "Calico pushed the ball with a paw and it stayed in the tray for this turn." :after #("tray-choice") :reveal #(#(cat.id rug)) :pattern "try the tray turn with ?thing")
 (Beat "tray-end" "finish-tray" nell.id
 "Nell leaves the ball in the tray and gives Calico room to stop or play again. Jo writes that the first ball went under the chair and the next stayed in the tray. The soft cloth was not used; the cat was not carried or held in place."
 "The game used the shallow tray for one observed turn." :after #("tray-play") :reveal #(#(note home.id)) :pattern "finish the tray game with ?thing")
 (Beat "detail-home" "detail-home" nell.id "Nell says the home on Dove Street is for her family and Calico. She invited the visitor for this particular observation. The invitation does not allow taking the cat or household objects. Jo and Hamid are family, and Nell remains responsible for Calico." "They discussed home." :after #("hear-choice") :pattern "ask ?thing about the family room")
 (Beat "detail-cat" "detail-cat" jo.id "Jo says Calico is Nell's cat and lives here. The cat pushed the paper ball with a paw once and walked to the chair side afterward. Jo cannot tell from that alone whether Calico wants a long game. Nell says the cat can walk away before or after the next turn." "They discussed cat." :after #("hear-choice") :pattern "ask ?thing about the cat")
 (Beat "detail-brush" "detail-brush" nell.id "Nell owns Calico's brush and uses it for grooming. It stays with her things and is not part of this ball game. The visitor need not take it or touch the cat. Nell says play and grooming are separate activities." "They discussed brush." :after #("hear-choice") :pattern "ask ?thing about the brush")
 (Beat "detail-chair" "detail-chair" hamid.id "Hamid points to the low chair. The paper ball rolled underneath after Calico pushed it with a paw. Jo can bring it back with Nell's agreement; the cat does not need to be pushed under or lifted. A different setup may keep a later ball easier to find, but the group must watch the next turn." "They discussed chair." :after #("hear-choice") :pattern "ask ?thing about the chair")
 (Beat "detail-cloth" "detail-cloth" nell.id "Nell says a soft cloth can sit at the far end of the rug. It gives the ball something to meet after a roll. Calico can approach from the side or walk away. A single ball stopping there would describe this setup, not prove the cloth stops every object." "They discussed cloth." :after #("hear-choice") :pattern "ask ?thing about the soft cloth")
 (Beat "detail-tray" "detail-tray" jo.id "Jo shows the shallow tray. It can sit flat on the rug with the paper ball inside. Calico can reach the ball without being put in the tray. The group can watch where the ball goes for one turn; Jo will not claim every future roll will stay there." "They discussed tray." :after #("hear-choice") :pattern "ask ?thing about the shallow tray")
 (Beat "detail-ball" "detail-ball" hamid.id "Hamid says the small paper ball is a separate play object. It rolled under the chair in the first turn and Jo brought it back. He can help put the tray or cloth in place, but Nell and Jo will let Calico choose whether to play with the ball again." "They discussed ball." :after #("hear-choice") :pattern "ask ?thing about the ball itself")
 (Beat "detail-pause" "detail-pause" nell.id "Nell says Calico can pause, stay where it is, or leave. The group does not need to follow or call the cat back. If Calico taps the ball with a paw, they can observe where it goes. If the cat stops, the family can leave the ball and choose another time." "They discussed pause." :after #("hear-choice") :pattern "ask ?thing about stopping play")
 (Beat "detail-first" "detail-first" jo.id "Jo says they rolled the ball along the rug and Calico pushed it with a paw under the chair. They then brought it back with Nell's agreement. That observation explains why they are thinking about a cloth stop or tray; it does not tell them what Calico felt about the game." "They discussed first." :after #("hear-choice") :pattern "ask ?thing about the first roll")
 (Beat "detail-note" "detail-note" hamid.id "Hamid says Jo can write where the first and second observed rolls went. The note should name the chosen setup and not say the ball will always behave that way. Nell can keep the note in the family room with the game." "They discussed note." :after #("hear-choice") :pattern "ask ?thing about the play note")
 (Beat "detail-choice" "detail-choice" jo.id "Jo says the cloth plan leaves the ball rolling on the rug until it meets the soft stop. The tray plan starts the ball inside a shallow tray. The next observed ball position will differ, while Calico remains free to stop or walk away in either plan." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each setup changes")
 (Beat "detail-visitor" "detail-visitor" nell.id "Nell invited the visitor to watch this play in the family room. She did not offer ownership of Calico, the brush, or the household things. Jo and Hamid will set up the game with her. The visitor can watch and ask before doing anything to the cat." "They discussed visitor." :after #("hear-choice") :pattern "ask ?thing about visiting")
 ) :rooms [road.id home.id] :cast {nell.id road.id jo.id road.id hamid.id road.id cat.id home.id}
 :props {brush.id home.id rug None chair None beside None ball None tray None cloth None end None note None card None}
 :local {rug (Entity "feature" "the play rug" #("rug") "A rug in Nell's family room.") chair (Entity "feature" "the low chair" #("chair") "A low chair with space under it where the ball rolled.") beside (Entity "feature" "the chair side" #("chair side") "A place beside the low chair.") ball (Entity "item" "the paper ball" #("paper ball" "ball") "Jo's small paper ball for Calico's game.") tray (Entity "feature" "the shallow play tray" #("tray") "A shallow tray that can be put on the rug.") cloth (Entity "feature" "the soft cloth stop" #("cloth stop" "cloth") "A soft cloth for the rug end.") end (Entity "feature" "the far end of the rug" #("rug end") "The far end where Nell can place the cloth.") note (Entity "item" "the play note" #("play note" "note") "Jo's note of the observed ball turns.") card (Entity "item" "the first-roll card" #("roll card") "A card about the ball going under the chair.")}
 :fixtures [brush.id rug chair beside ball tray cloth end note card] :open-holders {rug "on" chair "in" beside "on" tray "in" cloth "on" end "on"} :aliases {nell.id #("nell") jo.id #("jo") hamid.id #("hamid") cat.id #("calico")}
 :answers {"what happened in calico's game" outcome "what happened to the first roll" first-roll "where is calico" (fn [w] (at-item w cat.id)) "where is the paper ball" (fn [w] (at-item w ball)) "where is the soft cloth" (fn [w] (at-item w cloth))} :village v))
(defclass CalicoBall [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when self.ending (raise (RuleError "Nell's invitation was for the visit that just ended.")))
   (when (not (in "invited" self.story))
    (raise (RuleError "This is a family home. Ask Nell before entering for the visit."))))
  (.before-travel (super) room))
 (defn description [self item] (cond (and (= item note) (in "stop-end" self.story)) "Jo wrote that the first ball went under the chair and the next stopped at the cloth." (and (= item note) (in "tray-end" self.story)) "Jo wrote that the first ball went under the chair and the next stayed in the tray." True (.description (super) item))))
(setv story-type CalicoBall)
(setv walkthroughs {"stop-end" #("ask nell about calico" "go to 21 dove street" "ask jo about the paper ball" "watch the first ball turn with jo" "bring the paper ball back with jo" "ask hamid about the two setups" "place the soft stop with nell" "try the rug turn with jo" "finish the rug game with nell") "tray-end" #("ask nell about calico" "go to 21 dove street" "ask jo about the paper ball" "watch the first ball turn with jo" "bring the paper ball back with jo" "ask hamid about the two setups" "place the shallow tray with nell" "try the tray turn with jo" "finish the tray game with nell")})
(setv optional-walkthroughs {"tray-end" #("ask nell about calico" "go to 21 dove street" "ask jo about the paper ball" "watch the first ball turn with jo" "bring the paper ball back with jo" "ask hamid about the two setups" "ask nell about the family room" "ask jo about the cat" "ask nell about the brush" "ask hamid about the chair" "ask nell about the soft cloth" "ask jo about the shallow tray" "ask hamid about the ball itself" "ask nell about stopping play" "ask jo about the first roll" "ask hamid about the play note" "ask jo what each setup changes" "ask nell about visiting" "place the shallow tray with nell" "try the tray turn with jo" "finish the tray game with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
