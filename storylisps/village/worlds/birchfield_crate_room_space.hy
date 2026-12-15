"Mae tests two actual crate places inside the staff room."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) room (v.fact "orchard-press-crate-room") press (v.one room.id "building") road (v.one press.id "street") mae (v.one press.id "stewards") erin (v.fact "erin-cole") iona (v.fact "iona-bell") crate "press-room-one-empty-crate" near "press-room-near-place" far "press-room-far-place" table "press-room-outside-table" model "press-room-small-plan" near-mark "press-room-near-mark" far-mark "press-room-far-mark" note "press-room-place-note" rest "press-room-note-rest")
(assert (= "staff" (get press.fields "access") (get room.fields "access")))
(assert (press.allowed? "manage" mae.id)) (assert (= press.id (room.one "building")))
(assert (in erin.id (mae.targets "child"))) (assert (in iona.id (mae.targets "neighbor")))
(defn crate-answer [w] (cond (= (.get w.positions crate) near) "The empty crate is at the near place inside the staff Crate Room." (= (.get w.positions crate) far) "The empty crate is at the far place inside the staff Crate Room." (= (.get w.positions crate) mae.id) "Mae holds the empty crate outside the press." (= (.get w.positions crate) table) "The empty crate is on the outside table." True "The empty crate has not been set out."))
(defn choice-answer [w] (cond (in "place-near" w.story) "Mae placed the empty crate at the near place inside; the far place stays free." (in "place-far" w.story) "Mae placed the empty crate at the far place inside; the near place stays free." (in "choose-near" w.story) "Mae chose the near place, but the crate is still outside until she moves it." (in "choose-far" w.story) "Mae chose the far place, but the crate is still outside until she moves it." True "Mae has not chosen where to keep the crate."))
(defn test-answer [w] (cond (in "test-far" w.story) "Mae tried the empty crate at both room places and reported that each lets her pass; the far place takes a longer walk." (in "test-near" w.story) "Mae tried the near place and reported room to pass; the far place has not yet been tried." True "Mae has not yet tried either actual place in the room."))
(defn report-answer [w] (cond (in "report-near" w.story) "Mae told Erin and Iona that she placed the crate at the near place and the far place is free." (in "report-far" w.story) "Mae told Erin and Iona that she placed the crate at the far place and the near place is free." (or (in "place-near" w.story) (in "place-far" w.story)) "Mae has placed the crate, but has not yet given Erin and Iona her final report." True "There is no final placement for Mae to report yet."))
(defn note-answer [w] (cond (in "place-near" w.story) "The note says EMPTY CRATE AT NEAR PLACE; FAR PLACE FREE." (in "place-far" w.story) "The note says EMPTY CRATE AT FAR PLACE; NEAR PLACE FREE." (in "prepare" w.story) "The separate place note is blank." True "The place note has not been set out."))
(setv base (connected-story "One Crate, Two Places" road.id
 "Outside Orchard Press, Mae has one empty crate to put into the staff Crate Room. Erin would like to know where Mae will keep it; Iona asks that Mae be able to get past it inside. Mae can try a near place and a far place, then decide which one to use. Erin and the visitor stay outside while Mae handles the actual room."
 "Help Mae compare two room places, then follow her choice and listen to her report."
 {"finish-near" #("crate-near-and-far-free" "Mae places the empty crate at the near room place and reports that the far place remains free.") "finish-far" #("crate-far-and-near-free" "Mae places the empty crate at the far room place and reports that the near place remains free.")}
 #(
 (Beat "ask-mae" "ask-mae" mae.id
 "Mae manages Orchard Press and its staff Crate Room. She has one empty crate to put away. ‘I can choose a place inside, but I want to check that I can still pass it,’ she says. Erin and the visitor do not enter the staff room. Mae offers to try each place herself and report what happened outside."
 "Mae offers to try the two staff-room places herself and report outside." :pattern "ask ?thing about the empty crate")
 (Beat "ask-erin" "ask-erin" erin.id
 "Erin says they would like to know where Mae leaves the crate so they can ask her for it later. ‘Please don't tell me you put it away until it is really there,’ Erin says. Mae agrees to make the move first, then give Erin an exact report. Erin will not enter the staff Crate Room."
 "Erin asks Mae to report the actual final place after the move." :after #("ask-mae") :pattern "ask ?thing about finding the crate")
 (Beat "ask-iona" "ask-iona" iona.id
 "Iona asks whether the crate will get in Mae's way when she enters the room. Mae says she can try walking past it at each place before settling on one. Iona offers a small outside plan for their discussion, not as proof of the inside space. She says Mae's actual test and report matter more than a drawing on the pavement."
 "Iona wants Mae to be able to pass the crate inside the room." :after #("ask-erin") :pattern "ask ?thing about the space")
 (Beat "prepare" "prepare" mae.id
 "Mae sets the actual empty crate on a table outside Orchard Press. Erin puts a small plan on the table with separate near and far marks, plus a blank place note on a rest. Inside the staff Crate Room, Mae identifies a near place and a far place for the real test. Both are empty now. The outside plan does not itself move the actual crate."
 "Mae sets out the empty crate and identifies two actual empty room places." :after #("ask-iona") :pattern "prepare the crate places with ?thing" :reveal #(#(table road.id) #(crate table) #(model table) #(near-mark model) #(far-mark model) #(rest table) #(note rest) #(near room.id) #(far room.id)))
 (Beat "check-plan" "check-plan" erin.id
 "Erin points to the near and far marks on the outside plan. They ask whether the far mark means the crate is already in the room. ‘No,’ Mae says, touching the real empty crate on the table. ‘That is just a place on the plan. I must carry this one inside and try it.’ Iona agrees the plan can help them discuss the route without pretending to see the room."
 "Erin distinguishes the outside plan from the actual crate still on the table." :after #("prepare") :pattern "check the outside plan with ?thing")
 (Beat "ask-near" "ask-near" iona.id
 "Iona asks Mae to try the near place first. Mae agrees to carry the one empty crate inside, set it there and walk past it, then return outside to report. The choice of a first test is not the final storage decision. The crate remains on the outside table until Mae picks it up."
 "Mae agrees to a near-place test, but the actual crate is still outside." :after #("check-plan") :pattern "ask mae to test the near place with ?thing")
 (Beat "test-near" "test-near" mae.id
 "Mae carries the actual empty crate into the staff Crate Room and sets it at the near place. She walks past it into the room, then comes back out to Lime Fold. She tells Erin and Iona she could pass the crate at that near place. The crate remains there for the moment; Erin and the visitor have not seen inside."
 "Mae places the actual crate at the near place, tests passage and reports outside." :after #("ask-near") :pattern "test the near crate place with ?thing" :reveal #(#(crate near)))
 (Beat "check-near" "check-near" erin.id
 "Erin repeats Mae's report: she set the crate at the near place and could walk past it. Iona says that does not yet tell them how the far place works. Mae confirms she is the one who saw and tried the near placement; Erin and Iona know it from her report. The actual crate remains inside until Mae retrieves it."
 "Erin identifies Mae's near-place test as a report, not a view from outside." :after #("test-near") :pattern "check the near report with ?thing")
 (Beat "retrieve-near" "retrieve-near" mae.id
 "Mae goes into the staff Crate Room, lifts the actual empty crate from the near place and returns outside holding it. The near place is free again. Erin points to the outside plan and asks about the far mark. Mae says she can now try that place with the same crate."
 "Mae retrieves the actual crate, leaving the near room place free." :after #("check-near") :pattern "bring the crate back from near with ?thing" :reveal #(#(crate mae.id)))
 (Beat "test-far" "test-far" mae.id
 "Mae carries the same empty crate into the Crate Room and sets it at the far place. She walks back past it toward the door, then returns to Lime Fold. She tells Erin and Iona that she could pass it there too, though putting it at the far place took a longer walk. The actual crate remains at the far place for now."
 "Mae places the crate at the far place, tests passage and reports the longer walk." :after #("retrieve-near") :pattern "test the far crate place with ?thing" :reveal #(#(crate far)))
 (Beat "check-far" "check-far" erin.id
 "Erin repeats Mae's second report: Mae could pass the crate at the far place, but walked farther to put it there. Iona says both tests concern this one empty crate and Mae's path today; they do not establish room for a bigger crate. Mae agrees. The visitors know the far result from her report, not from entering the staff room."
 "Erin checks the limits of Mae's report about the same empty crate." :after #("test-far") :pattern "check the far report with ?thing")
 (Beat "retrieve-far" "retrieve-far" mae.id
 "Mae goes back into the staff Crate Room, lifts the actual crate from the far place and returns to the outside table holding it. Both tested places are free for the moment. Erin can see the crate is back with Mae; the outside plan still has not recorded a final choice."
 "Mae retrieves the actual crate from the far place and holds it outside." :after #("check-far") :pattern "bring the crate back from far with ?thing" :reveal #(#(crate mae.id)))
 (Beat "discuss" "discuss" mae.id
 "Mae compares the two actual tests with Erin and Iona. At the near place she could pass the crate and reach it with a shorter walk; the far place also allowed her past it and would leave the near place free. Either plan keeps one room place open. Erin says the note should name the chosen place only after Mae actually puts the crate there. Mae agrees."
 "Mae considers the near place or far place after testing both with the same crate." :after #("retrieve-far") :pattern "discuss the room places with ?thing")
 (Beat "choose-near" "choose-near" mae.id
 "Mae chooses the near place so she can reach the crate with a shorter walk. Erin and Iona understand the choice. The actual crate is still in Mae's hand outside, and the place note is blank. Choosing the place has not yet put the crate in the room."
 "Mae chooses the near place, but still holds the crate outside." :after #("discuss") :group "choice" :pattern "choose the near place with ?thing")
 (Beat "place-near" "place-near" mae.id
 "Mae carries the actual empty crate inside the staff Crate Room and sets it at the near place she tested. The far place remains free. She returns outside and writes EMPTY CRATE AT NEAR PLACE; FAR PLACE FREE on the separate note. Erin and Iona have not yet heard her spoken final report; they can see the writing on the outside note."
 "Mae places the crate at the near place and writes the matching outside note." :after #("choose-near") :pattern "place the crate near with ?thing" :reveal #(#(crate near)))
 (Beat "choose-far" "choose-far" mae.id
 "Mae chooses the far place so the near place stays free. Erin and Iona understand the choice. The actual crate is still in Mae's hand outside, and the place note is blank. Choosing the place has not yet put the crate in the room."
 "Mae chooses the far place, but still holds the crate outside." :after #("discuss") :group "choice" :pattern "choose the far place with ?thing")
 (Beat "place-far" "place-far" mae.id
 "Mae carries the actual empty crate inside the staff Crate Room and sets it at the far place she tested. The near place remains free. She returns outside and writes EMPTY CRATE AT FAR PLACE; NEAR PLACE FREE on the separate note. Erin and Iona have not yet heard her spoken final report; they can see the writing on the outside note."
 "Mae places the crate at the far place and writes the matching outside note." :after #("choose-far") :pattern "place the crate far with ?thing" :reveal #(#(crate far)))
 (Beat "report-near" "report-near" mae.id
 "Mae tells Erin and Iona, ‘I set the empty crate at the near place; the far place is free.’ Erin checks that the separate note says the same. Iona says they know this final inside placement from Mae's actual report, not from watching through the staff door. Mae confirms the same crate was used for both tests."
 "Mae reports the near placement to Erin and Iona." :after #("place-near") :pattern "report the near placement with ?thing")
 (Beat "report-far" "report-far" mae.id
 "Mae tells Erin and Iona, ‘I set the empty crate at the far place; the near place is free.’ Erin checks that the separate note says the same. Iona says they know this final inside placement from Mae's actual report, not from watching through the staff door. Mae confirms the same crate was used for both tests."
 "Mae reports the far placement to Erin and Iona." :after #("place-far") :pattern "report the far placement with ?thing")
 (Beat "finish-near" "finish-near" erin.id
 "The actual empty crate is at the near place inside the staff Crate Room, and the far place is free. Mae has reported that placement to Erin and Iona, and the outside note agrees. The visitors have not entered the staff room or claimed a direct view of the crate there."
 "The empty crate is at the near room place and Mae has reported it." :after #("report-near") :pattern "finish the near crate plan with ?thing" :group "ending")
 (Beat "finish-far" "finish-far" erin.id
 "The actual empty crate is at the far place inside the staff Crate Room, and the near place is free. Mae has reported that placement to Erin and Iona, and the outside note agrees. The visitors have not entered the staff room or claimed a direct view of the crate there."
 "The empty crate is at the far room place and Mae has reported it." :after #("report-far") :pattern "finish the far crate plan with ?thing" :group "ending")
 (Beat "ask-place" "ask-place" mae.id "Mae answers about the crate." "Mae answers about the crate." :after #("prepare") :pattern "ask ?thing where the crate is")
 (Beat "ask-test" "ask-test" erin.id "Erin answers about the tests." "Erin answers about the tests." :after #("test-near") :pattern "ask ?thing what mae tested")
 (Beat "ask-choice" "ask-choice" mae.id "Mae answers about the choice." "Mae answers about the choice." :after #("discuss") :pattern "ask ?thing what place was chosen")
 (Beat "ask-report" "ask-report" iona.id "Iona answers about the report." "Iona answers about the report." :after #("discuss") :pattern "ask ?thing what mae reported")
 ) :rooms [road.id press.id room.id] :closed [press.id room.id] :cast {mae.id road.id erin.id road.id iona.id road.id} :props {crate None near None far None table None model None near-mark None far-mark None note None rest None}
 :local {crate (Entity "feature" "the empty crate" #("empty crate" "crate") "The one empty crate Mae is putting away.") near (Entity "feature" "the near room place" #("near room place") "A tested place inside the staff Crate Room.") far (Entity "feature" "the far room place" #("far room place") "A tested place inside the staff Crate Room.") table (Entity "feature" "the outside crate table" #("outside table" "table") "A table outside Orchard Press.") model (Entity "feature" "the outside room plan" #("room plan" "plan") "A small plan for discussing the two room places.") near-mark (Entity "feature" "the near plan mark" #("near mark") "The near mark on the outside plan.") far-mark (Entity "feature" "the far plan mark" #("far mark") "The far mark on the outside plan.") note (Entity "feature" "the separate place note" #("place note" "note") "A note for Mae's actual final placement.") rest (Entity "feature" "the place note rest" #("note rest") "A rest for the separate place note.")}
 :fixtures [crate near far table model near-mark far-mark note rest] :open-holders {table "on" model "on" near "on" far "on" rest "on"} :aliases {mae.id #("mae") erin.id #("erin") iona.id #("iona")} :answers {"where is the empty crate" crate-answer "what place was chosen" choice-answer "what did mae test" test-answer "what did mae report" report-answer "what does the place note say" note-answer} :village v))
(defclass CrateRoomSpace [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-place") (.play-beat (super) (beat._replace :reply (crate-answer self))) (= beat.id "ask-test") (.play-beat (super) (beat._replace :reply (test-answer self))) (= beat.id "ask-choice") (.play-beat (super) (beat._replace :reply (choice-answer self))) (= beat.id "ask-report") (.play-beat (super) (beat._replace :reply (report-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item crate) (crate-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type CrateRoomSpace entry-room road.id anchor-facts #("orchard-press-crate-room" "orchard-press" "lime-fold" "mae-cole" "erin-cole" "iona-bell")
 walkthroughs {"finish-near" #("ask mae about the empty crate" "ask erin about finding the crate" "ask iona about the space" "prepare the crate places with mae" "check the outside plan with erin" "ask mae to test the near place with iona" "test the near crate place with mae" "check the near report with erin" "bring the crate back from near with mae" "test the far crate place with mae" "check the far report with erin" "bring the crate back from far with mae" "discuss the room places with mae" "choose the near place with mae" "place the crate near with mae" "report the near placement with mae" "finish the near crate plan with erin")
 "finish-far" #("ask mae about the empty crate" "ask erin about finding the crate" "ask iona about the space" "prepare the crate places with mae" "check the outside plan with erin" "ask mae to test the near place with iona" "test the near crate place with mae" "check the near report with erin" "bring the crate back from near with mae" "test the far crate place with mae" "check the far report with erin" "bring the crate back from far with mae" "discuss the room places with mae" "choose the far place with mae" "place the crate far with mae" "report the far placement with mae" "finish the far crate plan with erin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
