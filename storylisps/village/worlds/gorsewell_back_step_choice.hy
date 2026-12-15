"Usha checks the lunch room's back step."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) step (v.fact "haw-lane-lunch-room-back-step") mat (v.fact "haw-lane-lunch-room-back-step-grip-mat") room (v.one step.id "building") usha (v.fact "usha-patel") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel") road (v.one room.id "street") patch "step-wet-patch" edge "step-marker-edge" local "step-local-place-card" note "step-plan-note" test "step-mat-check" plate "step-waiting-plate")
(assert (= (get room.fields "access") "public"))
(assert (= (get step.fields "access") "public"))
(assert (= (get step.fields "setting") "outside"))
(assert (= (mat.one "owner") room.id))
(assert (= (mat.one "kept-at") step.id))
(assert (room.allowed? "manage" usha.id))
(assert (mat.allowed? "shift" usha.id))
(assert (in usha.id (kiran.targets "parent")))
(assert (in usha.id (meera.targets "parent")))
(setv entry-room step.id anchor-facts #("haw-lane-lunch-room-back-step" "haw-lane-lunch-room-back-step-grip-mat" "haw-lane-lunch-room" "usha-patel" "kiran-patel" "meera-patel" "well-steps"))
(defn outcome [w]
  (cond (in "mat-end" w.story) "Usha placed and checked the lunch room's grip mat at the back step. Kiran and Meera used that step."
        (in "front-end" w.story) "Usha left the mat at its place and led Kiran and Meera to the front entrance by Well Steps."
        (in "test-mat" w.story) "The mat stayed in place during Usha's check. Kiran and Meera are waiting to go inside."
        (in "mat-choice" w.story) "Usha placed the mat over the wet patch. She still needs to check it."
        (in "front-choice" w.story) "Usha chose to go around to the front entrance by Well Steps."
        True "Usha has not yet chosen how the group will enter."))
(defn local-check [w] (if (in "checked-step" w.story) "Usha found a wet patch on this back step. A report from another place cannot establish this step's condition." "Usha has not yet checked this back step."))
(defn marker-answer [w]
  (cond (= (.get w.positions "borrowed-lou-card") edge) "Lou's spare red place card marks the edge of the wet patch Usha found."
        (= (.get w.positions local) edge) "Usha's local place card marks the edge of the wet patch she found."
        True "There is no card at the edge of the wet patch."))
(setv story-type (connected-story "The Back Step After Rain" step.id
 "At the public back step of the Haw Lane Lunch Room, Usha notices water after rain. She can check this step and use the room's own grip mat if a local test works, or take Kiran and Meera to the front entrance. A place card can mark the wet patch; a report about a different place cannot tell them whether this step is wet."
 "Check the back step, mark the wet place, and choose a way inside."
 {"mat-end" #("back-step-checked" "The group used the mat Usha checked.") "front-end" #("front-entrance" "The group used the front entrance.")}
 #((Beat "heard" "ask-step" usha.id
 "At the public back step, Usha asks Kiran and Meera to wait while she looks after the rain. The lunch room's grip mat is kept here, but Usha says its being here alone does not tell them how it will sit on today's wet patch. The group can also reach the front entrance from Well Steps."
 "Usha asked the group to wait while she checks the step." :reveal #(#(patch step.id) #(edge step.id) #(plate step.id)) :pattern "ask ?thing about the back step")
 (Beat "checked-step" "check-step" usha.id
 "Usha checks the back step itself and finds a wet patch. She points to its edge without asking the children to step on it. 'This is what I can see here now,' she says. 'A wet stone at the pump, or a dry place elsewhere, would not tell us the condition of this step.'"
 "Usha checked this step and found a wet patch." :after #("heard") :pattern "check this step with ?thing")
 (Beat "local-marker" "mark-local" usha.id
 "Usha places her own local place card at the edge of the wet patch. Kiran can see where Usha checked without standing on the patch. Usha says the card only marks the place; it does not dry the step or prove that a mat will hold."
 "Usha marked the checked patch with her local card." :after #("checked-step") :group "mark-method" :reveal #(#(local edge)) :pattern "mark the wet place with ?thing")
 (Beat "hear-choice" "ask-choice" kiran.id
 "Kiran asks whether they should use the back step. Usha says she can place the lunch room's grip mat, check how it sits on this step, and only use it if that local check works. Or they can leave the mat where it is and go around to the front entrance. Meera agrees that the place card marks the patch but is not itself a grip test."
 "The group can check the mat or use the front entrance." :after #("checked-step") :pattern "ask ?thing about the two entrances")
 (Beat "mat-choice" "choose-mat" usha.id
 "Usha chooses to try the lunch room's own grip mat at the back step. She is allowed to move it and places it over the wet patch. Kiran and Meera wait beside her; the place card stays at the edge. Usha will check the mat before anyone uses it."
 "Usha placed the grip mat over the wet patch." :after #("hear-choice") :group "entrance" :reveal #(#(mat.id patch)) :pattern "place the grip mat with ?thing")
 (Beat "test-mat" "test-mat" usha.id
 "Usha presses the mat at its edges and gives it a small sideways check at this step. It stays in place during her check. She marks that one result on a separate card and asks Kiran and Meera to use the mat one at a time. She does not claim it would hold on every wet surface."
 "Usha checked the mat on this step and it stayed in place." :after #("mat-choice") :reveal #(#(test step.id)) :pattern "check the placed mat with ?thing")
 (Beat "mat-end" "finish-mat" meera.id
 "Kiran and Meera cross the mat one at a time while Usha watches. They enter the lunch room, and Usha leaves the mat on the step for a later check. Meera leaves a note of the entrance inside. The edge marker and the test card stay outside."
 "The group used the checked back-step mat." :after #("test-mat") :reveal #(#(kiran.id room.id) #(meera.id room.id) #(usha.id room.id) #(note room.id)) :pattern "finish the back step plan with ?thing")
 (Beat "front-choice" "choose-front" usha.id
 "Usha chooses the front entrance instead of moving the grip mat. She leaves the mat at its usual step place and asks Kiran and Meera to walk with her toward Well Steps. The wet patch remains marked; no one claims the back mat was tested."
 "Usha chose the front entrance without moving the mat." :after #("hear-choice") :group "entrance" :reveal #(#(usha.id road.id) #(kiran.id road.id) #(meera.id road.id)) :pattern "choose the front entrance with ?thing")
 (Beat "walk-front" "walk-front" usha.id
 "On Well Steps, Usha leads Kiran and Meera to the public front entrance of the lunch room. The back-step place card remains by the checked patch, and the grip mat is still at its usual place. Usha says they can return to check the back step another time."
 "Usha led the group from Well Steps to the front entrance." :after #("front-choice") :reveal #(#(usha.id room.id) #(kiran.id room.id) #(meera.id room.id)) :pattern "walk to the front entrance with ?thing")
 (Beat "front-end" "finish-front" meera.id
 "Inside the lunch room, Meera leaves a note of the front entrance. The mat is still in its usual place and the marker stands by the wet patch. Usha says she can check the back step again later."
 "The group entered through the public front entrance." :after #("walk-front") :reveal #(#(note room.id)) :pattern "finish the front entrance plan with ?thing")
 (Beat "detail-step" "detail-step" usha.id "Usha manages the public lunch room. The Back Step is public and outside; she checked it after the rain and saw a wet patch. She can mark that patch, use and check the room's grip mat, or lead the group around to the public front entrance." "They discussed step." :after #("hear-choice") :pattern "ask ?thing about the step")
 (Beat "detail-mat" "detail-mat" usha.id "The grip mat belongs to the lunch room and is kept at the Back Step. Usha can shift it. She says a mat must be placed and checked on this step before the group uses it; its name alone is not a result. If they use the front, the mat stays at its usual place." "They discussed mat." :after #("hear-choice") :pattern "ask ?thing about the grip mat")
 (Beat "detail-card" "detail-card" kiran.id "Kiran says a place card can show the edge of the wet patch Usha checked. It does not make the step dry or hold a mat in place. A card brought from another place is useful as a marker only after Usha has checked this step for herself." "They discussed card." :after #("hear-choice") :pattern "ask ?thing about a place card")
 (Beat "detail-rain" "detail-rain" meera.id "Meera says rain fell here before the group arrived. Usha found a wet patch on this step. They do not know the state of every other street or step from that observation. The group will choose a way into this lunch room using the check made here." "They discussed rain." :after #("hear-choice") :pattern "ask ?thing about the rain")
 (Beat "detail-front" "detail-front" usha.id "Usha points from the Back Step toward Well Steps and the lunch room's public front entrance. The group can walk that way if they do not use the back mat. The mat stays where it was, and the wet patch remains marked for a later check." "They discussed front." :after #("hear-choice") :pattern "ask ?thing about the front entrance")
 (Beat "detail-test" "detail-test" kiran.id "Kiran says Usha can press the mat and give it a small sideways check after placing it. The group should wait for her result rather than step on it first. Usha says a good result would describe this mat on this step at this time, not every surface." "They discussed test." :after #("hear-choice") :pattern "ask ?thing about testing the mat")
 (Beat "detail-edge" "detail-edge" meera.id "Meera points to a dry edge beside the patch where a place card can sit. Usha says the card should remain visible when the mat is placed over the wet patch. It is a marker for people, not a part of the mat or a way to dry the water." "They discussed edge." :after #("hear-choice") :pattern "ask ?thing about the edge")
 (Beat "detail-owner" "detail-owner" usha.id "Usha says the lunch room owns the grip mat and she can move it as the person who manages the room. Kiran and Meera do not need to take it. If they try it, Usha places and checks it. If they choose the front, its usual position at the step remains unchanged." "They discussed owner." :after #("hear-choice") :pattern "ask ?thing who owns the mat")
 (Beat "detail-visitor" "detail-visitor" kiran.id "Kiran says another visitor might come to the back while the group is inside. Usha can leave the place card visible and check again later. The card marks what was seen earlier; it is not a promise that a mat or step will stay in the same condition forever." "They discussed visitor." :after #("hear-choice") :pattern "ask ?thing about visitors")
 (Beat "detail-wait" "detail-wait" meera.id "Meera says she and Kiran can wait on the clear side while Usha checks. They need not hurry onto a wet patch. If the mat check does not work, the front remains another route. Usha says the group will use the result they actually see." "They discussed wait." :after #("hear-choice") :pattern "ask ?thing about waiting")
 (Beat "detail-other" "detail-other" usha.id "Usha says a card or report from another place can be carried here, but it cannot establish this step's condition. She must check the Back Step itself. After that, a blank place card may mark the patch. A later mat check is a separate action." "They discussed other." :after #("hear-choice") :pattern "ask ?thing about another place")
 (Beat "detail-choice" "detail-choice" meera.id "Meera says the back plan moves the lunch room's mat and tests it here before use. The front plan leaves the mat in place and takes the group around by Well Steps. Both keep the wet patch marked, and neither treats the marker as a grip test." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each entrance changes")
 ) :rooms [step.id road.id room.id] :cast {usha.id step.id kiran.id step.id meera.id step.id}
 :props {mat.id step.id patch None edge None local None note None test None plate None}
 :local {patch (Entity "feature" "the wet patch" #("wet patch") "The patch Usha checked on the Back Step.") edge (Entity "feature" "the edge of the wet patch" #("patch edge" "edge") "A clear place beside the checked here patch.") local (Entity "item" "Usha's local place card" #("local card" "place card") "Usha's local card can mark the edge after she checks the step.") note (Entity "item" "the back-step plan note" #("plan note") "A note of the entrance chosen.") test (Entity "item" "the local mat check card" #("mat check card") "Usha checked the placed mat at this Back Step; it stayed in place during that check.") plate (Entity "feature" "the clear waiting side" #("waiting side") "A clear side where Kiran and Meera wait.")}
 :fixtures [mat.id patch edge local note test plate] :open-holders {patch "on" edge "on"} :aliases {usha.id #("usha") kiran.id #("kiran") meera.id #("meera")}
 :answers {"what happened at the back step" outcome "what did usha check here" local-check "what marks the wet place" marker-answer "where is the grip mat" (fn [w] (at-item w mat.id)) "where is the local card" (fn [w] (at-item w local))} :village v))
(defclass BackStep [story-type]
 (setv import-views {#("gorsewell-water-board-update" "lou-red-place-card") (ItemView "borrowed-lou-card" (Entity "item" "Lou's spare red place card" #("lou place card" "red place card") "A separate red card Lou gave you to mark a place after checking it."))}
  beats (+ story-type.beats #((Beat "used-lou-card" "use-lou-card" usha.id
   "You offer Lou's spare red place card. Usha has already checked this Back Step and found the wet patch here. She sets the card at its edge so Kiran and Meera can see the place. 'Lou's card marks what we checked here,' she says. 'It did not tell us this step was wet or test the mat.'"
   "Usha marked the wet patch she found with Lou's card." :after #("checked-step") :group "mark-method" :carry #("borrowed-lou-card") :reveal #(#("borrowed-lou-card" edge)) :pattern "show the red place card to ?thing")))
  answers (| story-type.answers {"how did lou's card help" (fn [w] (if (in "used-lou-card" w.story) "Usha placed Lou's card at the edge after checking this step. The card did not establish the step's condition or test the mat." "Lou's card has not marked this step."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "hear-choice") (not (or (in "local-marker" self.story) (in "used-lou-card" self.story))))
       "Mark the wet place with Usha's card or show her Lou's card first.")))
 (defn description [self item]
  (if (= item note) (outcome self) (.description (super) item)))
 (defn toward-beat [self id]
  (if (and (= id "hear-choice") (in "checked-step" self.story) (not (or (in "local-marker" self.story) (in "used-lou-card" self.story))))
   (self.toward-beat (if (self.carried? "borrowed-lou-card") "used-lou-card" "local-marker"))
   (.toward-beat (super) id))))
(setv story-type BackStep)
(setv walkthroughs {"mat-end" #("ask usha about the back step" "check this step with usha" "mark the wet place with usha" "ask kiran about the two entrances" "place the grip mat with usha" "check the placed mat with usha" "finish the back step plan with meera") "front-end" #("ask usha about the back step" "check this step with usha" "mark the wet place with usha" "ask kiran about the two entrances" "choose the front entrance with usha" "go to well steps" "walk to the front entrance with usha" "go to haw lane lunch room" "finish the front entrance plan with meera")})
(setv optional-walkthroughs {"mat-end" #("ask usha about the back step" "check this step with usha" "mark the wet place with usha" "ask kiran about the two entrances" "ask usha about the step" "ask usha about the grip mat" "ask kiran about a place card" "ask meera about the rain" "ask usha about the front entrance" "ask kiran about testing the mat" "ask meera about the edge" "ask usha who owns the mat" "ask kiran about visitors" "ask meera about waiting" "ask usha about another place" "ask meera what each entrance changes" "place the grip mat with usha" "check the placed mat with usha" "finish the back step plan with meera")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
