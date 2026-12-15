"The Ball on Two Paths"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) arno (v.fact "arno-noel") suri (v.fact "suri-noel") sacha (v.fact "sacha-noel") home (v.one arno.id "home") street (v.one home.id "street") ball "arno-roll-ball" ramp "arno-roll-ramp" smooth "arno-roll-smooth" cloth "arno-roll-cloth" start "arno-roll-start" short "arno-roll-short" stop "arno-roll-stop" box "arno-roll-box" record "arno-roll-record" place "arno-roll-work")
(assert (= sacha.id (arno.one "parent")))
(assert (= suri.id (arno.one "sibling")))
(assert (= home.id (suri.one "home")))
(assert (= "family" (get home.fields "access")))
(defn result-answer [w] (cond (in "finish-smooth" w.story) "Arno and Suri kept the smooth path with its end stop; the ball reached that stop in their checked turn." (in "finish-cloth" w.story) "Arno and Suri kept the cloth path; the ball stopped before the end stop in their checked turn." True "Arno and Suri have not chosen a play path."))
(defn test-answer [w] (if (in "compare-rolls" w.story) "With the same ball and ramp start, the tested smooth path let the ball reach the stop; the tested cloth path stopped it earlier." "Both paths have not yet been compared."))
(defn limit-answer [w] "The result describes this ball, this ramp start, and these two particular paths. It does not establish the stopping place of every ball or surface.")
(setv story-type (connected-story "The Ball on Two Paths" street.id
 "Arno has a small ball and a low ramp outside his family home. Suri wants to see where the ball stops. Arno has a smooth path and a cloth path of the same length, with a stop at the far end. Sacha suggests starting the same ball at the same place on the ramp for each test before the children choose a path for their game."
 "Roll the same ball from the same ramp start on both paths, compare the stops, and choose a game."
 {"finish-smooth" #("finish-smooth" "The ball reaches the stop on the chosen smooth path.") "finish-cloth" #("finish-cloth" "The ball stops earlier on the chosen cloth path.")}
 #((Beat "ask-arno" "ask-arno" arno.id
   "Arno puts his small ball and low ramp on a work place outside. He has two paths of the same length: one smooth board and one covered with cloth. ‘I want to see which one lets my ball get to the stop,’ he says. Both paths lead toward the same low end stop, and the play area is clear of the public way."
   "Arno offered one ball, one ramp, and two different paths to the same stop." :pattern "ask ?thing about the ball" :reveal #(#(place street.id) #(ball arno.id) #(ramp place) #(smooth place) #(cloth place) #(start ramp) #(short place) #(stop place) #(box place) #(record arno.id)))
   (Beat "ask-suri" "ask-suri" suri.id
   "Suri points at the end stop and says ‘there!’ Arno asks whether she wants to watch the ball reach it or stop short. Suri points at both paths. Sacha says they can test both, then let Suri choose which one she wants to watch in the game. Arno keeps his ball while they set up."
   "Suri wants to watch the ball and can choose after both tests." :pattern "ask ?thing about the paths" :after #("ask-arno"))
   (Beat "ask-sacha" "ask-sacha" sacha.id
   "Sacha suggests a fair comparison: use Arno's same ball, release it from the same mark on the same low ramp, and change only which path is at the bottom. The paths are the same length. They can observe where the ball stops in each actual trial without claiming a rule for every surface."
   "Sacha proposed keeping the ball, ramp and starting mark the same." :pattern "ask ?thing about the test" :after #("ask-suri"))
   (Beat "check-space" "check-space" sacha.id
   "Sacha checks the low work place beside Primrose Road. The path to passers remains clear, and the small end stop keeps the trial within the play place. Their family home stays private. Suri stands beside Sacha where she can see the ball, without needing to step into the rolling lane."
   "Sacha prepared a low play place away from the walking path." :pattern "check the play space with ?thing" :after #("ask-sacha"))
   (Beat "check-start" "check-start" arno.id
   "Arno points to the marked start near the top of the same low ramp. He sets the ball there and lifts his hand without pushing it for a practice start, catching it before it reaches either path. Suri points to the mark too. Arno agrees to release from that mark without a push in both tests."
   "Arno identified a repeatable ramp start and agreed not to push the ball." :pattern "check the ramp start with ?thing" :after #("check-space"))
   (Beat "set-smooth" "set-smooth" arno.id
   "Arno puts the smooth board at the foot of the ramp and sets the end stop at its far end. Sacha checks that the board meets the ramp without a gap. The cloth path waits beside the work place. Arno puts the same ball on the marked start for the first observed roll."
   "Arno aligned the smooth path with the ramp and placed the ball at the start." :pattern "set the smooth path with ?thing" :after #("check-start") :reveal #(#(smooth ramp) #(stop smooth) #(ball start)))
   (Beat "roll-smooth" "roll-smooth" arno.id
   "Arno releases the ball from the mark without pushing. It rolls down the ramp and along the smooth board until it touches the end stop. Suri points to it there. Sacha asks Arno to record the actual stopping place before moving the ball; the cloth path has not yet been tested."
   "The same ball reached the end stop on the smooth path." :pattern "roll on the smooth path with ?thing" :after #("set-smooth") :reveal #(#(ball stop)))
   (Beat "set-cloth" "set-cloth" arno.id
   "Arno puts the ball back at the same start. He moves the smooth board aside and puts the equally long cloth path at the foot of the same ramp, with the end stop at its far end. Sacha checks the join and the start mark again. They have changed the path, not the ball or ramp."
   "Arno reset the ball and put in the cloth path of the same length." :pattern "set the cloth path with ?thing" :after #("roll-smooth") :reveal #(#(smooth place) #(cloth ramp) #(stop cloth) #(ball start)))
   (Beat "roll-cloth" "roll-cloth" arno.id
   "Arno releases the same ball from the same mark without pushing. This time it rolls along the cloth and comes to rest at the short place before the end stop. Suri points first to the ball and then to the empty space before the stop. Sacha records the observed stopping place without claiming that the ball would always stop there."
   "The ball stopped before the end stop on the cloth path in this trial." :pattern "roll on the cloth path with ?thing" :after #("set-cloth") :reveal #(#(short cloth) #(ball short)))
   (Beat "compare-rolls" "compare-rolls" sacha.id
   "Sacha and Arno compare the two notes: smooth path, ball reached the end stop; cloth path, ball stopped at the short place before it. They used the same ball and ramp start. Sacha says this is evidence about these two trials, not a measurement of a general speed or a promise about every ball."
   "The group compared the two observed stopping places under the same start." :pattern "compare the two rolls with ?thing" :after #("roll-cloth"))
   (Beat "choose-smooth" "choose-smooth" suri.id
   "Suri points to the end stop and chooses the smooth path for the game. Arno says she wants to watch the ball reach the stop. Sacha asks him to reset the smooth board, the same ramp, and the end stop, then check the result rather than simply claim it will repeat."
   "Suri chose a game with the smooth path and the end stop." :pattern "choose the smooth game with ?thing" :after #("compare-rolls") :group "game")
   (Beat "prepare-smooth" "prepare-smooth" arno.id
   "Arno moves the cloth path aside, returns the smooth board to the ramp, and sets the end stop at its far end. He puts the ball at the same marked start. Suri watches beside Sacha. The play area remains clear of the public path."
   "Arno prepared the smooth path and reset the same ball." :pattern "prepare the smooth game with ?thing" :after #("choose-smooth") :reveal #(#(cloth place) #(smooth ramp) #(stop smooth) #(ball start)))
   (Beat "play-smooth" "play-smooth" arno.id
   "Arno releases the ball without a push. It rolls along the smooth board and reaches the end stop again. Suri points and says ‘there!’ Sacha writes the checked result on Arno's separate record: the ball reached the stop on this turn. They leave the ball at the stop for Suri to see."
   "The ball reached the end stop in the chosen smooth-path turn." :pattern "play the smooth game with ?thing" :after #("prepare-smooth") :reveal #(#(ball stop) #(record arno.id)))
   (Beat "finish-smooth" "finish-smooth" suri.id
   "Suri points to the ball at the end stop and Arno keeps the smooth path in place for one more turn later. The cloth path is beside the work place, not under the ball. Arno keeps the note of the checked result. Sacha remains with both children and keeps the public path clear."
   "The smooth path remains set with the ball at its end stop." :pattern "finish the smooth game with ?thing" :after #("play-smooth") :group "ending")
   (Beat "choose-cloth" "choose-cloth" suri.id
   "Suri points to the short place and chooses the cloth path for the game. Arno says she wants to watch the ball stop before the end. Sacha asks him to set the same ramp and start again and observe the actual roll; the earlier trial is not a promise about the next one."
   "Suri chose a game with the cloth path and the short stopping place." :pattern "choose the cloth game with ?thing" :after #("compare-rolls") :group "game")
   (Beat "prepare-cloth" "prepare-cloth" arno.id
   "Arno checks the cloth path is still at the foot of the ramp and the end stop is at its far end. He puts the same ball back on the marked start. Suri watches beside Sacha while Arno keeps his hand still until he is ready to release the ball."
   "Arno prepared the cloth path and reset the same ball." :pattern "prepare the cloth game with ?thing" :after #("choose-cloth") :reveal #(#(ball start)))
   (Beat "play-cloth" "play-cloth" arno.id
   "Arno releases the ball without a push. It rolls along the cloth and comes to rest at the short place before the end stop again. Suri points to the gap between the ball and the stop. Sacha writes the actual result on Arno's separate record and leaves the ball where it stopped."
   "The ball stopped short of the end stop in the chosen cloth-path turn." :pattern "play the cloth game with ?thing" :after #("prepare-cloth") :reveal #(#(ball short) #(record arno.id)))
   (Beat "finish-cloth" "finish-cloth" suri.id
   "Suri points to the ball at the short place and Arno keeps the cloth path in place for one more turn later. The smooth board remains beside the work place, not under the ball. Arno keeps the note of the checked result. Sacha remains with both children and keeps the public path clear."
   "The cloth path remains set with the ball at the short place." :pattern "finish the cloth game with ?thing" :after #("play-cloth") :group "ending")
   (Beat "ask-home" "ask-home" sacha.id
   "Sacha and the children live at the nearby family home, but the visitor is on the public street for this game. The low work place is outside and clear of the walking way. Sacha can return Arno's separate play things home later; the visitor does not need to enter the house."
   "Sacha kept the game outside the family home." :pattern "ask ?thing about the home" :after #("ask-sacha"))
   (Beat "ask-same" "ask-same" arno.id
   "Arno says the two tests use his same ball and the same low ramp. Sacha asks why the start mark matters. Arno says a different starting height could change the roll as well, making it harder to compare the two paths. He will let the ball go from the mark without pushing each time."
   "Arno identified the shared ball, ramp and start as part of the comparison." :pattern "ask ?thing about the same start" :after #("check-start"))
   (Beat "ask-length" "ask-length" sacha.id
   "Sacha puts the two paths beside each other with their near ends even. Their far ends meet: they are the same length for this test. The end stop can sit at the far end of either one. A different length could change whether the ball reaches the end, so they keep this part the same."
   "Sacha checked the two paths have the same length." :pattern "ask ?thing about the path lengths" :after #("check-start"))
   (Beat "ask-smooth" "ask-smooth" arno.id
   "Arno runs a finger along the smooth board. It is a separate play surface, not the public road. He does not predict a stopping place for every smooth object; the group will watch the same ball from the marked start and record where it actually comes to rest."
   "Arno checked the smooth play board without treating the road as the test surface." :pattern "ask ?thing about the smooth board" :after #("check-start"))
   (Beat "ask-cloth" "ask-cloth" arno.id
   "Arno touches the cloth covering on the second path. It feels different from the smooth board. Sacha says the feeling alone does not show where the ball will stop; they need the roll. Arno leaves the cloth path aside until the first trial is recorded."
   "Arno compared the feel of the cloth with the smooth board." :pattern "ask ?thing about the cloth path" :after #("check-start"))
   (Beat "ask-stop" "ask-stop" sacha.id
   "Sacha points to the low end stop. It is a separate part of the play setup, not a claim that any ball can be stopped anywhere. Arno will use the same stop at the far end of each path. If the ball stops before it, the group will not describe that as reaching it."
   "Sacha distinguished reaching the end stop from stopping before it." :pattern "ask ?thing about the end stop" :after #("check-start"))
   (Beat "ask-note" "ask-note" arno.id
   "Arno has a separate record for the two stopping places. He will write what happened, including which path was used, rather than write a rule for all balls. Suri can point to the ball and the stop as he checks the note with Sacha."
   "Arno prepared a record naming each tested path and stopping place." :pattern "ask ?thing about the record" :after #("check-start"))
   (Beat "ask-change" "ask-change" sacha.id
   "Sacha points to the same ball, the same ramp, and the same start mark. The thing the group changes between trials is the path at the ramp foot. She says they still need to observe rather than assume the result, and they should not claim an exact speed from these stopping places."
   "Sacha identified the changed path and the limits of the test." :pattern "ask ?thing about the change" :after #("compare-rolls"))
   (Beat "ask-choice" "ask-choice" arno.id
   "Arno tells Suri that the smooth game reaches the end stop in their first test, while the cloth game stopped short. Suri points between the two places. Arno waits for her choice and says he will set the chosen path up again before they play."
   "Arno offered Suri the two observed stopping games." :pattern "ask ?thing about the game choice" :after #("compare-rolls")))
 :rooms [street.id home.id] :cast {arno.id street.id suri.id street.id sacha.id street.id}
 :props {ball None ramp None smooth None cloth None start None short None stop None box None record None place None}
 :local {ball (Entity "feature" "Arno's small ball" #("ball") "The same small ball used in both rolls.") ramp (Entity "feature" "the low ramp" #("ramp") "The same low ramp for both tests.") smooth (Entity "feature" "the smooth play path" #("smooth path" "smooth board") "A separate smooth board the same length as the cloth path.") cloth (Entity "feature" "the cloth play path" #("cloth path") "A separate cloth-covered path the same length as the smooth board.") start (Entity "feature" "the marked ramp start" #("start mark") "The shared release point on the ramp.") short (Entity "feature" "the short stopping place" #("short place") "The observed place before the end stop on the cloth path.") stop (Entity "feature" "the low end stop" #("end stop" "stop") "A low stop placed at the far end of the active path.") box (Entity "feature" "Arno's ball box" #("box") "A separate box for the ball after play.") record (Entity "feature" "Arno's roll record" #("record" "note") "A note of the actual paths and stopping places.") place (Entity "feature" "the low play place" #("play place") "A low work place clear of the public walking path.")}
 :fixtures [ball ramp smooth cloth start short stop box record place] :closed [home.id] :open-holders {place "on" ramp "on" smooth "on" cloth "on" start "on" short "on" stop "on" box "in"} :aliases {arno.id #("arno") suri.id #("suri") sacha.id #("sacha")}
 :answers {"where did the ball stop" result-answer "what did the two rolls show" test-answer "what does the test prove" limit-answer} :village v))
(defclass ArnoRolling [story-type]
 (setv fixtures (| story-type.fixtures #{"borrowed-lift-stop"})
       import-views {#("eastgate-avenue-rise" "ciro-lift-up-stop") (ItemView "borrowed-lift-stop" (Entity "item" "Ciro's lift-up start stop" #("lift up stop" "start stop") "A small wooden start stop Ciro gave the visitor after a model-cart test; another toy and ramp need their own check."))}
       beats (+ story-type.beats #((Beat "fit-ciro-stop" "fit-ciro-stop" sacha.id
          "You offer Ciro's small lift-up stop for the ball game. Sacha fits it at the actual marked start on Arno's ramp and checks that it holds the round ball there. Suri lifts the stop straight up while Arno catches the released ball at the ramp foot; the stop clears the ball without touching it after release. Sacha and Arno check the actual fit, not just Ciro's model-cart result. You agree to leave the stop at the ramp for this game, so Suri can release the ball herself while Sacha stays beside her."
          "Sacha checked Ciro's stop on Arno's actual ramp and ball; Suri lifted it for a caught trial." :pattern "test the lift up stop with ?thing" :after #("check-start") :carry #("borrowed-lift-stop") :reveal #(#("borrowed-lift-stop" start) #(ball arno.id)))
         (Beat "check-ciro-both" "check-ciro-both" suri.id
          "Suri checks both starts with the fitted stop. First Arno puts the smooth path at the ramp and sets the same ball against the stop at the marked start. Suri lifts the stop; the ball rolls without being touched after release and reaches the end stop. After it rests, Arno resets the stop and ball, changes to the equally long cloth path, and moves the end stop to its far end. Suri lifts again; the ball rolls without being touched after release and stops at the short place. Sacha records both actual results. The cloth path remains on the ramp, the ball at the short place, and Ciro's stop at the start for the chosen game."
          "Suri lifted Ciro's fitted stop for both paths: the ball reached the smooth-path stop and stopped short on the cloth." :pattern "check both starts with ?thing" :after #("fit-ciro-stop" "roll-cloth") :reveal #(#(smooth place) #(cloth ramp) #(stop cloth) #(ball short) #("borrowed-lift-stop" start)))))
       answers (| story-type.answers {"how did ciro's stop help" (fn [w] (cond (in "check-ciro-both" w.story) "After an actual fit check, Suri lifted Ciro's stop to release Arno's ball on both paths without touching it after release. The stop remains at the ramp for the game." (in "fit-ciro-stop" w.story) "Sacha checked Ciro's stop with this ramp and ball, and Suri lifted it in a caught trial; both path releases have not yet been completed." True "Ciro's start stop has not been tested on Arno's ramp."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in beat.id #("fit-ciro-stop" "check-ciro-both"))
                 (or (in "choose-cloth" self.story) (in "choose-smooth" self.story)))
        "The game path has been chosen. The start checks belong before that choice.")))
 (defn play-beat [self beat]
  (setv use-stop (and (in "fit-ciro-stop" self.story) (= (.get self.positions "borrowed-lift-stop") start))
        replacements {"roll-smooth" #( "Suri lifts Ciro's fitted stop straight up. The same ball rolls from the marked start without a push and reaches the end stop on the smooth board. Arno does not touch the ball after release. Suri points to the ball at the stop; Sacha records this actual result." "Suri released the ball with the fitted stop, and it reached the end on the smooth path.")
                      "roll-cloth" #( "Suri lifts Ciro's fitted stop straight up. The same ball rolls from the marked start without a push and stops at the short place on the cloth, before the end stop. Arno does not touch it after release. Suri points to the gap and Sacha records this actual result." "Suri released the ball with the fitted stop, and it stopped short on the cloth path.")
                      "play-smooth" #( "Suri lifts the fitted stop again. The ball rolls without a push along the smooth board and reaches the end stop. Arno does not touch the ball after release. Sacha writes the checked game result on Arno's record; the stop remains at the marked start." "Suri released the ball with the fitted stop and it reached the smooth-path stop.")
                      "play-cloth" #( "Suri lifts the fitted stop again. The ball rolls without a push along the cloth and stops at the short place before the end stop. Arno does not touch the ball after release. Sacha writes the checked game result on Arno's record; the stop remains at the marked start." "Suri released the ball with the fitted stop and it stopped short on the cloth path.")})
  (if (and use-stop (in beat.id replacements))
      (do (setv [reply reason] (get replacements beat.id))
          (.play-beat (super) (beat._replace :reply reply :reason reason)))
      (.play-beat (super) beat))))
(setv story-type ArnoRolling)
(setv entry-room street.id anchor-facts #("arno-noel" "suri-noel" "sacha-noel" "primrose-21-primrose-road" "primrose-road")
 walkthroughs {"finish-smooth" #("ask arno about the ball" "ask suri about the paths" "ask sacha about the test" "check the play space with sacha" "check the ramp start with arno" "set the smooth path with arno" "roll on the smooth path with arno" "set the cloth path with arno" "roll on the cloth path with arno" "compare the two rolls with sacha" "choose the smooth game with suri" "prepare the smooth game with arno" "play the smooth game with arno" "finish the smooth game with suri") "finish-cloth" #("ask arno about the ball" "ask suri about the paths" "ask sacha about the test" "check the play space with sacha" "check the ramp start with arno" "set the smooth path with arno" "roll on the smooth path with arno" "set the cloth path with arno" "roll on the cloth path with arno" "compare the two rolls with sacha" "choose the cloth game with suri" "prepare the cloth game with arno" "play the cloth game with arno" "finish the cloth game with suri")})
(setv optional-walkthroughs {"finish-smooth" #("ask arno about the ball" "ask suri about the paths" "ask sacha about the test" "ask sacha about the home" "check the play space with sacha" "check the ramp start with arno" "ask arno about the same start" "ask sacha about the path lengths" "ask arno about the smooth board" "ask arno about the cloth path" "ask sacha about the end stop" "ask arno about the record" "set the smooth path with arno" "roll on the smooth path with arno" "set the cloth path with arno" "roll on the cloth path with arno" "compare the two rolls with sacha" "ask sacha about the change" "ask arno about the game choice" "choose the smooth game with suri" "prepare the smooth game with arno" "play the smooth game with arno" "finish the smooth game with suri")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
