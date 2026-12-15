"One position of a model weight does not by itself show whether it is moving."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) case (v.fact "hazelcross-clock-room-pendulum-case") room (v.one case.id "building") road (v.one room.id "street") marker (v.fact "hazelcross-clock-room-pendulum-case-location-marker") huw (v.one room.id "stewards") pio (v.fact "pio-kish") ruth (v.fact "ruth-lang") table "pendulum-place-table" stand "pendulum-place-stand" left "pendulum-place-left" center "pendulum-place-center" right "pendulum-place-right" weight "pendulum-place-weight" cord "pendulum-place-cord" tab "pendulum-place-tab" tab-place "pendulum-place-tab-place" hold "pendulum-place-hold" first-note "pendulum-place-first-note" second-note "pendulum-place-second-note" stop-note "pendulum-place-stop-note" hold-result "pendulum-place-hold-result" follow-result "pendulum-place-follow-result")
(setv spare-flag "pendulum-spare-paper-flag"
      flag-detail "Huw's small folded paper flag. It can stand on one edge and tip over if something passes against it.")
(assert (= "staff" (get case.fields "access")))
(assert (= "staff" (get room.fields "access")))
(assert (room.allowed? "manage" huw.id))
(assert (= room.id (marker.one "owner")))
(assert (= case.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" huw.id))
(assert (not (marker.allowed? "take" ruth.id)))
(assert (in ruth.id (huw.targets "child")))
(assert (in pio.id (huw.targets "neighbor")))
(defn position-answer [w] (cond (= (.get w.positions weight) center) "The separate model weight is at the middle mark." (= (.get w.positions weight) right) "The separate model weight is at the right mark." (= (.get w.positions weight) left) "The separate model weight is at the left mark." True "Huw has not yet set up the outside model weight."))
(defn evidence-answer [w] (cond (in "show-left" w.story) "The weight was seen at the middle mark, guided to the right, seen at the middle again and then guided to the left. A single middle view did not establish that it was held still." (in "return-middle" w.story) "The weight is at the middle mark again after Huw guided it to the right. The next guided position has not yet been shown." (in "move-right" w.story) "The weight was at the middle and Huw then guided it to the right mark." (in "first-look" w.story) "Pio saw the model weight at the middle mark; no later movement has yet been shown." True "Pio has not yet made his first look at the model."))
(defn plan-answer [w] (cond (in "finish-hold" w.story) "Huw fitted the checked tab beside the model weight at the middle mark and tested the hold. The weight remains at the middle." (in "finish-follow" w.story) "Huw left the tab aside and guided the weight from the left through the middle to the right for the follow-up; the weight remains at the right mark." (in "follow-middle" w.story) "The free model weight is at the middle during the follow-up; guiding it to the right remains." (in "fit-hold" w.story) "The tab is fitted at the middle; the gentle hold check remains." (in "choose-hold" w.story) "Pio chose to hold the model at the middle; the tab is not yet fitted." (in "choose-follow" w.story) "Pio chose a guided follow-up; the tab remains aside." True "Pio has not yet chosen a follow-up with the model."))
(setv story-type (connected-story "A Look at the Middle" road.id
 "Huw brings a separate hanging-weight model outside the staff Pendulum Case. Pio sees the weight at the middle and assumes that a single look proves it is still. Huw guides the same weight through other positions and back through the middle; the next position shows why that one view was incomplete. Pio can choose a checked hold or another guided sequence, without changing a real clock."
 "Watch the same model weight at different moments, then hold it at the middle or follow another guided sequence."
 {"finish-hold" #("finish-hold" "The checked tab holds the model weight at the middle.") "finish-follow" #("finish-follow" "The weight is guided through the middle to the right with the tab aside.")}
 #(
 (Beat "ask-huw" "ask-huw" huw.id
 "Huw manages the staff Hazelcross Clock Room on Clock Lane. His neighbor Pio asks how someone can tell from a window whether a hanging weight is resting. ‘The Pendulum Case is a staff place,’ Huw says. ‘We can use a separate model outside and leave the real clock alone.’ Huw's child Ruth offers to note what Pio sees at each look."
 "Huw offers an outside model, leaving the staff clock alone." :pattern "ask ?thing about the pendulum case")
 (Beat "ask-pio" "ask-pio" pio.id
 "Pio says he once saw a weight at the middle of an opening and thought that meant it was still. He would like to know what more he can observe without touching a real clock. Huw says he can gently guide a model weight between marked places. ‘Look at what you actually see,’ he says, ‘and tell us when you need a second look.’"
 "Pio thinks one middle position might show the weight is still." :after #("ask-huw") :pattern "ask ?thing about the middle view")
 (Beat "ask-ruth" "ask-ruth" ruth.id
 "Ruth will write separate notes for the first middle view and a later guided sequence. She asks Huw to leave the model at each position long enough for Pio to point to it. Pio agrees that a note should say which look it records, not what happened in every unseen moment. Neither Ruth nor the visitor will go into the staff clock room."
 "Ruth will keep the observations separate for Pio." :after #("ask-pio") :pattern "ask ?thing about the notes")
 (Beat "ask-marker" "ask-marker" huw.id
 "Huw identifies the Pendulum Case location marker as belonging to the clock room and kept at the staff case. He may take, shift or lend it; Ruth may not take it. The marker stays inside. The outside hanging-weight model and its notes are separate from the case and the real clock; Huw keeps control of the practice pieces."
 "The clock-room marker stays at the staff Pendulum Case." :after #("ask-ruth") :pattern "ask ?thing about the case marker")
 (Beat "set-model" "set-model" huw.id
 "Huw sets a small stand on an outside table with a light practice weight hanging from a cord. Three marks show left, middle and right. He places the actual weight at the middle, with a separate paper holding tab beside the stand but not fitted. The model is a hand-guided demonstration, not part of the real clock. Pio and Ruth can inspect it before anyone describes the first look."
 "The separate model weight is at the middle; its holding tab is aside." :after #("ask-marker") :pattern "set the hanging model with ?thing" :reveal #(#(table road.id) #(stand table) #(left stand) #(center stand) #(right stand) #(weight center) #(cord stand) #(tab table) #(tab-place stand)))
 (Beat "first-look" "first-look" pio.id
 "Pio points to the actual model weight at the middle mark. ‘It is in the middle, so I think it is still,’ he says. Ruth writes FIRST LOOK: MIDDLE on a note. Huw asks whether that position alone proves the weight was held there before the look or will remain there afterward. Pio says he does not yet know and agrees to watch what Huw does next."
 "Pio saw the weight at the middle and proposed that it was still." :after #("set-model") :pattern "make the first middle look with ?thing" :reveal #(#(first-note table)))
 (Beat "move-right" "move-right" huw.id
 "Huw gently guides the same practice weight from the middle to the right mark and holds it there for Pio to inspect. Nothing inside the staff case moves. Ruth points back to her first note; it still records what Pio saw earlier. The model now occupies a different actual place, and the paper holding tab remains unused on the table."
 "Huw guided the actual model weight to the right mark." :after #("first-look") :pattern "guide the model weight right with ?thing" :reveal #(#(weight right)))
 (Beat "return-middle" "return-middle" huw.id
 "Huw guides the same weight back to the middle mark and pauses. From Pio's place the weight looks just as it did at the first middle look. The holding tab is still on the table, not touching the model. Pio says the matching view alone does not tell him what Huw will do next. Huw leaves the weight at the middle for inspection before continuing."
 "The model weight is at the same middle mark again, without the holding tab." :after #("move-right") :pattern "guide the weight back to the middle with ?thing" :reveal #(#(weight center)))
 (Beat "show-left" "show-left" huw.id
 "Huw guides the same weight onward from the middle to the left mark. Pio sees the new actual position. Ruth writes MIDDLE AGAIN, THEN LEFT on a second note. Pio says his single middle view did not establish that the model would stay at the middle; he had needed the later observation and Huw's explanation of what he was doing. The tab remains aside."
 "A later left position shows why the middle view alone was incomplete." :after #("return-middle") :pattern "guide the weight to the left with ?thing" :reveal #(#(weight left) #(second-note table)))
 (Beat "compare" "compare" pio.id
 "Pio compares Ruth's two actual notes with the model. The first records a middle position; later the weight was guided right, back through the middle, and left. ‘I should not have called a single view proof that it would remain still,’ he says. Huw agrees, while adding that the group deliberately guided this small model; they have not checked or adjusted the real pendulum."
 "Pio revises what he can infer from one middle view." :after #("show-left") :pattern "compare the middle looks with ?thing")
 (Beat "fit-tab-test" "fit-tab-test" huw.id
 "Huw brings the model weight back to the middle and fits the separate paper tab beside it at the marked holding place. He leaves both actual pieces there for Pio to inspect. The tab has not yet been tested against a push, and the real staff clock remains untouched."
 "The tab is fitted beside the model before the gentle test." :after #("compare") :pattern "fit the tab for a test with ?thing" :reveal #(#(weight center) #(tab tab-place)))
 (Beat "test-tab" "test-tab" huw.id
 "Huw gently tries to guide the weight toward the right; the tab stops it during that small test. Ruth writes TAB: HELD FOR GENTLE TEST on a note. Huw leaves the actual tab in position for inspection before removing it. This is not a test of the real clock or a guarantee against a bigger force."
 "The actual paper tab held the model weight at the middle for a gentle test." :after #("fit-tab-test") :pattern "test the holding tab with ?thing" :reveal #(#(stop-note table)))
 (Beat "clear-tab" "clear-tab" huw.id
 "Huw lifts the tested paper tab away and returns it to the table. He guides the model weight to the left mark again, leaving the stand and cord where they were. Ruth keeps the tab-test note. Pio can now choose whether to fit again the checked tab or follow another sequence of positions; the weight is not now held at the middle."
 "The tab is aside and the weight is at the left before the choice." :after #("test-tab") :pattern "clear the holding test with ?thing" :reveal #(#(tab table) #(weight left)))
 (Beat "discuss" "discuss" pio.id
 "Pio compares the choices. Huw can return the weight to the middle, fit the already checked tab and gently verify that it stays there. Or he can leave the tab aside and guide the weight from left through middle to right, with Ruth noting the ordered places. The first makes an actual held setup; the second keeps a sequence available to observe. Neither touches the staff clock."
 "Pio can request a held middle or another guided sequence." :after #("clear-tab") :pattern "discuss the model follow up with ?thing")
 (Beat "choose-hold" "choose-hold" pio.id
 "Pio chooses the held middle. He wants to inspect what actually stops the weight rather than infer a hold from position alone. The weight remains at the left mark and the tab remains on the table until Huw fits them. Ruth agrees to record the later check, not merely the choice."
 "Pio chose the held middle; the tab is not yet fitted." :after #("discuss") :group "choice" :pattern "choose the held middle with ?thing")
 (Beat "fit-hold" "fit-hold" huw.id
 "Huw guides the actual model weight from left to the middle and fits the checked paper tab beside it at the holding place. He leaves the weight and tab there for inspection. Pio can see the tab touching the model, but the gentle hold check remains. The stand, cord and real staff clock have not been moved."
 "The tab is fitted beside the model weight; the hold check remains." :after #("choose-hold") :pattern "fit the tab at the middle with ?thing" :reveal #(#(weight center) #(tab tab-place)))
 (Beat "finish-hold" "finish-hold" huw.id
 "Huw gently tries to guide the model weight to the right. It remains at the middle against the fitted tab. Pio points to both the actual weight and the tab; Ruth writes MIDDLE HELD BY TAB FOR GENTLE CHECK on a separate result note. The model remains held for inspection. Pio says the visible tab and the check support this result more than a single position alone."
 "The checked tab holds the model weight at the middle." :after #("fit-hold") :group "ending" :pattern "finish the held model check with ?thing" :reveal #(#(hold-result table)))
 (Beat "choose-follow" "choose-follow" pio.id
 "Pio chooses to follow another guided sequence rather than hold the model at the middle. The weight remains at the left mark, and the paper tab stays on the table. Huw says he will pause at the middle so Pio can inspect the position before seeing the next one. Ruth will keep the order without calling it a clock timing result."
 "Pio chose to follow a guided sequence; the weight remains left and the tab aside." :after #("discuss") :group "choice" :pattern "choose the guided sequence with ?thing")
 (Beat "follow-middle" "follow-middle" huw.id
 "Huw guides the same weight from left to the middle and pauses there. The tab remains on the table and does not touch it. Pio points to the actual middle position, which looks like the earlier views. He says this one position does not decide whether Huw will guide it onward. The right-hand step remains."
 "The weight is at the middle during the guided follow-up; the tab remains aside." :after #("choose-follow") :pattern "follow the weight to the middle with ?thing" :reveal #(#(weight center)))
 (Beat "give-paper-flag" "give-paper-flag" huw.id
 "Huw folds a spare paper flag and stands it near the model while Ruth checks the note. He taps the flag with a finger and it tips over. ‘You can see that something touched it even after the finger goes back,’ Ruth says. Huw gives you the flag to try at Haw Garden Hut. His holding tab stays on his table."
 "Huw gave the visitor a spare paper flag that can keep a sign of a touch."
 :after #("follow-middle") :pattern "ask ?thing for the spare paper flag" :reveal #(#(spare-flag "pack")))
 (Beat "finish-follow" "finish-follow" huw.id
 "Huw guides the actual model weight onward to the right mark. Ruth writes LEFT, MIDDLE, RIGHT: GUIDED MODEL on a separate result note. The weight remains at the right, the holding tab stays on the table, and Pio checks the order against what he watched. They do not claim a speed, a real clock result, or a hold that was never fitted."
 "The guided weight ends at the right and the tab stays aside." :after #("follow-middle") :group "ending" :pattern "finish the guided sequence with ?thing" :reveal #(#(weight right) #(follow-result table)))
 (Beat "ask-first" "ask-first" ruth.id
 "Ruth recalls that Pio's first note recorded the model weight at the middle mark. Later positions or a holding-tab check would not change that first view. The note says where the weight was at that look, not that it was held there before or after."
 "The first note records only the first middle view." :after #("first-look") :pattern "ask ?thing about the first look")
 (Beat "ask-tab" "ask-tab" huw.id
 "Huw recalls fitting the separate paper tab beside the model weight and gently trying to guide it. The tab held the weight at the middle during that test. The test used the small hand-guided model and a gentle attempt; it did not establish anything about holding a real clock."
 "The tab test used only this model and a gentle attempt." :after #("test-tab") :pattern "ask ?thing about the tab test")
 ) :rooms [road.id room.id case.id] :closed [room.id case.id] :cast {huw.id road.id pio.id road.id ruth.id road.id} :props {marker.id case.id table None stand None left None center None right None weight None cord None tab None tab-place None hold None first-note None second-note None stop-note None hold-result None follow-result None spare-flag None}
 :local {spare-flag (Entity "item" "Huw's spare paper flag" #("spare paper flag" "paper flag") flag-detail)
  table (Entity "feature" "outside model table" #("model table") "The outside table for Huw's separate hanging-weight model.") stand (Entity "feature" "hanging model stand" #("model stand") "The stand carries three position marks and a light cord.") left (Entity "feature" "left model mark" #("left mark") "The left marked position of the model weight.") center (Entity "feature" "middle model mark" #("middle mark") "The middle marked position of the model weight.") right (Entity "feature" "right model mark" #("right mark") "The right marked position of the model weight.") weight (Entity "item" "model hanging weight" #("model weight" "weight") "The same light weight used in each hand-guided model look.") cord (Entity "feature" "model hanging cord" #("model cord" "cord") "The separate cord from which the model weight hangs.") tab (Entity "item" "paper holding tab" #("holding tab" "tab") "The separate tab for a possible gentle hold at the middle.") tab-place (Entity "feature" "middle tab place" #("tab place") "The marked place beside the middle weight for the holding tab.") hold (Entity "feature" "model hold place" #("hold place") "The separate place for the model hold check.") first-note (Entity "item" "first middle note" #("first note") "FIRST LOOK: MIDDLE.") second-note (Entity "item" "later model note" #("later note") "MIDDLE AGAIN, THEN LEFT.") stop-note (Entity "item" "tab test note" #("tab note") "TAB: HELD FOR GENTLE TEST.") hold-result (Entity "item" "held model note" #("result note") "MIDDLE HELD BY TAB FOR GENTLE CHECK.") follow-result (Entity "item" "guided sequence note" #("result note") "LEFT, MIDDLE, RIGHT: GUIDED MODEL.")}
 :fixtures [marker.id table stand left center right weight cord tab tab-place hold first-note second-note stop-note hold-result follow-result] :open-holders {table "on" stand "on" left "on" center "on" right "on" tab-place "on"} :aliases {huw.id #("huw") pio.id #("pio") ruth.id #("ruth") marker.id #("case marker")} :answers {"position" position-answer "evidence" evidence-answer "plan" plan-answer "where is model weight" (fn [w] (at-item w weight)) "where is holding tab" (fn [w] (at-item w tab))} :village v))
(setv entry-room road.id anchor-facts #("hazelcross-clock-room-pendulum-case" "hazelcross-clock-room-pendulum-case-location-marker" "hazelcross-clock-room" "clock-lane" "huw-lang" "pio-kish" "ruth-lang"))
(setv common #("ask huw about the pendulum case" "ask pio about the middle view" "ask ruth about the notes" "ask huw about the case marker" "set the hanging model with huw" "make the first middle look with pio" "guide the model weight right with huw" "guide the weight back to the middle with huw" "guide the weight to the left with huw" "compare the middle looks with pio" "fit the tab for a test with huw" "test the holding tab with huw" "clear the holding test with huw" "discuss the model follow up with pio"))
(setv walkthroughs {"finish-hold" (+ common #("choose the held middle with pio" "fit the tab at the middle with huw" "finish the held model check with huw")) "finish-follow" (+ common #("choose the guided sequence with pio" "follow the weight to the middle with huw" "finish the guided sequence with huw"))})
(setv optional-walkthroughs {"finish-hold" (+ common #("ask ruth about the first look" "ask huw about the tab test" "choose the held middle with pio" "fit the tab at the middle with huw" "finish the held model check with huw"))
                              "finish-follow" (+ common #("choose the guided sequence with pio" "follow the weight to the middle with huw" "ask huw for the spare paper flag" "finish the guided sequence with huw"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
