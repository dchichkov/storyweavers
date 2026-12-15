"The Log Can Wait"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) route (v.fact "haw-garden-hut-kit-route-card") hut (v.one route.id "owner") road (v.one hut.id "street") hook (v.fact "haw-garden-hut-tool-hook") log (v.fact "haw-garden-hut-outside-log") jemal (v.one hut.id "stewards") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel") model "hut-route-model" hookmark "hut-route-hook-place" hutmark "hut-route-room-place" logmark "hut-route-log-place" sheet "hut-route-display-sheet" foldplace "hut-route-fold-place" plan "hut-route-plan" message "hut-route-kiran-note")
(assert (= "public" (get hut.fields "access"))) (assert (= "public" (get hook.fields "access"))) (assert (= "public" (get log.fields "access"))) (assert (= hut.id (hook.one "building") (log.one "building"))) (assert (hut.allowed? "manage" jemal.id)) (assert (route.allowed? "shift" jemal.id)) (assert (not (route.allowed? "take" kiran.id))) (assert (= #(hut.id "hook") (v.initial-placement route.id))) (assert (in meera.id (kiran.targets "sibling")))
(assert (in hut.id (v.adjacent hook.id))) (assert (in log.id (v.adjacent hut.id)))
(defn route-answer [w] (cond (= (.get w.positions route.id) hut.id) (if (or (in "return-card-here" w.story) (in "return-card-later" w.story)) "Jemal returned the hut route card to its hook in the hut room." "The hut route card is at its hook in the hut room.") (= (.get w.positions route.id) hookmark) "The hut route card marks Tool Hook on the route model." (= (.get w.positions route.id) hutmark) "The hut route card marks the hut room on the route model." (= (.get w.positions route.id) logmark) "The hut route card marks Outside Log on the route model." True "The hut route card has not been set out."))
(defn sheet-answer [w] (cond (= (.get w.positions sheet) foldplace) "Meera's display sheet is folded at its separate place on the table." (= (.get w.positions sheet) model) "Meera's display sheet is flat on the table and still needs folding." True "Meera has not set out her sheet."))
(defn message-answer [w] (cond (= (.get w.positions message) meera.id) "Meera holds Kiran's note." (= (.get w.positions message) kiran.id) "Kiran holds their own note; Meera has not received it." True "Kiran has not set out the note."))
(defn log-answer [w] (cond (in "return-room" w.story) "Kiran told Jemal that Meera was not at the log on the first visit." True "Jemal has not yet heard a report from the log."))
(defn plan-answer [w] (cond (in "give-here" w.story) "The plan note says NOTE RECEIVED HERE; FOLDING WAITS." (in "visit" w.story) "The separate plan note is blank." True "The plan note has not been set out."))
(setv base (connected-story "The Log Can Wait" road.id
 "Kiran plans to hand Meera a note at the Outside Log. Jemal uses the public hut's route card to mark the three places on a model, but Kiran finds that Meera has not left her folding task. Back in the hut, Meera can receive the note now or finish the fold and go to the log together."
 "Follow the public route, check who is present, and agree when to hand over the note."
 {"finish-now" #("finish-now" "Meera receives the note in the hut while the fold waits.") "finish-later" #("finish-later" "Meera folds the sheet and receives the note at the log.")}
 #(
 (Beat "ask-jemal" "ask-jemal" jemal.id
  "Jemal manages the public Haw Garden Hut. Its route card belongs to the hut and is normally kept on a hook there. He may shift or lend it, but the visitor cannot take it. Kiran wants to give Meera a note at the Outside Log while Meera finishes a separate paper task inside."
  "Jemal manages the public Haw Garden Hut." :pattern "ask ?thing about the hut route")
 (Beat "ask-kiran" "ask-kiran" kiran.id
  "Kiran has a small note for their sister Meera. They planned to meet her at the Outside Log and hand it over there. They have not given it to her yet. Jemal says the route card can help them follow the public places, but a route alone cannot make another person arrive."
  "Kiran has a small note for their sister Meera." :pattern "ask ?thing about the note" :after #("ask-jemal"))
 (Beat "ask-meera" "ask-meera" meera.id
  "Meera says she wants to fold a sheet for a hut display before she goes to the log. She has not finished that task. She expects to join Kiran afterward, but says she may still be working when Kiran gets there. Kiran agrees to check rather than assume she is waiting."
  "Meera says she wants to fold a sheet for a hut display before she goes to the log." :pattern "ask ?thing about the paper" :after #("ask-kiran"))
 (Beat "visit" "visit" jemal.id
  "Jemal brings Kiran and Meera into the public Haw Garden Hut. He sets out a route model, three separate place cards, Meera’s sheet and a blank plan note. Kiran keeps their own message. The original hut route card remains on its hook until Jemal shifts it."
  "Jemal brings Kiran and Meera into the public Haw Garden Hut." :pattern "visit the route table with ?thing" :after #("ask-meera") :reveal #(#(jemal.id hut.id) #(kiran.id hut.id) #(meera.id hut.id) #(model hut.id) #(hookmark model) #(hutmark model) #(logmark model) #(sheet model) #(foldplace model) #(plan model) #(message kiran.id)))
 (Beat "show-card" "show-card" jemal.id
  "Jemal moves the actual hut route card from its hook to the model’s Tool Hook place. The card is a movable guide for their position in this exercise; nobody has written a new route on the hut card. Meera’s sheet is still flat, and Kiran still holds the message."
  "Jemal moves the actual hut route card from its hook to the model’s Tool Hook place." :pattern "set the hut route card at the hook place with ?thing" :after #("visit") :reveal #(#(route.id hookmark)))
 (Beat "point-hut" "point-hut" kiran.id
  "With Jemal’s agreement, Kiran moves the actual route card from the model’s Tool Hook place to its Haw Garden Hut room place. Jemal points out that the public Tool Hook opens into the hut room. This is one step in their model, not a promise that Meera is already at the log."
  "With Jemal’s agreement, Kiran moves the actual route card from the model’s Tool Hook place to its Haw Garden Hut room place." :pattern "move the route card to the room with ?thing" :after #("show-card") :reveal #(#(route.id hutmark)))
 (Beat "point-log" "point-log" kiran.id
  "Kiran moves the hut route card from the model’s room place to its Outside Log place. Jemal says the public log place opens from the hut room. The model now names Tool Hook, room, then Outside Log; the same card marks the last place. The card still belongs to the hut."
  "Kiran moves the hut route card from the model’s room place to its Outside Log place." :pattern "move the route card to the log with ?thing" :after #("point-hut") :reveal #(#(route.id logmark)))
 (Beat "check-work" "check-work" meera.id
  "Meera shows the actual flat sheet on the table. She still needs to fold it for the display and has not left the room. Kiran says they will go to the log and look for her, not leave the message there without asking. Jemal keeps the original route card on the model."
  "Meera shows the actual flat sheet on the table." :pattern "check the unfinished sheet with ?thing" :after #("point-log"))
 (Beat "begin-hook" "begin-hook" kiran.id
  "Kiran walks from the hut room to the actual public Tool Hook, holding their own note. The model placed the route card at that starting place first. Meera and Jemal remain in the hut room; Meera's sheet is still flat."
  "Kiran reached the Tool Hook with the note." :pattern "begin at the tool hook with ?thing" :after #("check-work") :reveal #(#(kiran.id hook.id)))
 (Beat "walk-room" "walk-room" kiran.id
  "Kiran walks from the actual Tool Hook back into the Haw Garden Hut room, matching the model's second place. Meera is still working beside Jemal. Kiran holds the note and will follow the public exit to the Outside Log next."
  "Kiran walked from Tool Hook to the hut room." :pattern "walk from the hook to the room with ?thing" :after #("begin-hook") :reveal #(#(kiran.id hut.id)))
 (Beat "go-log" "go-log" kiran.id
  "Kiran walks from the hut room to the actual public Outside Log while holding their own note. Meera stays in the hut room with the flat sheet, and Jemal stays by the route model. The visitor can follow through the public exit. No note has been handed over."
  "Kiran walks from the hut room to the actual public Outside Log while holding their own note." :pattern "walk to the outside log with ?thing" :after #("walk-room") :reveal #(#(kiran.id log.id)))
 (Beat "find-empty" "find-empty" kiran.id
  "At the actual Outside Log, Kiran sees that Meera is not there. They still hold the note and do not leave it unattended. Kiran decides to go back and ask her whether to receive it now or finish the folding before they meet at the log. Jemal has not yet heard this report."
  "At the actual Outside Log, Kiran sees that Meera is not there." :pattern "check for meera at the log with ?thing" :after #("go-log"))
 (Beat "return-room" "return-room" kiran.id
  "Kiran returns from the log to the public hut room, still holding the note. Meera is there with her flat sheet; Jemal is by the route model. Kiran tells them Meera was not at the log. Jemal now knows the result from Kiran’s report, not from watching the log himself."
  "Kiran returns from the log to the public hut room, still holding the note." :pattern "return to the hut room with ?thing" :after #("find-empty") :reveal #(#(kiran.id hut.id)))
 (Beat "discuss" "discuss" meera.id
  "Meera says she can accept Kiran’s note here while her folding waits, or fold the sheet first and walk with Kiran to the log for the handoff. Kiran agrees to either. Jemal says he will return the hut route card to its hook after the chosen plan; neither a route model nor a plan card transfers the note."
  "Meera says she can accept Kiran’s note here while her folding waits, or fold the sheet first and walk with Kiran to the log for the handoff." :pattern "discuss the note timing with ?thing" :after #("return-room"))
 (Beat "choose-now" "choose-now" meera.id
  "Meera chooses to receive the note in the hut now and leave her sheet flat for later. Kiran agrees. The note is still in Kiran’s hands until the actual handoff, and the route card remains on the model until Jemal returns it."
  "Meera chooses to receive the note in the hut now and leave her sheet flat for later." :pattern "choose the note here with ?thing" :after #("discuss") :group "choice")
 (Beat "give-here" "give-here" kiran.id
  "Kiran gives their actual note to Meera in the hut room and she accepts it. Her sheet remains flat and unfolded on the model table. Jemal writes NOTE RECEIVED HERE; FOLDING WAITS on the separate plan note. The original hut route card has not yet been put away."
  "Kiran gives their actual note to Meera in the hut room and she accepts it." :pattern "give the note in the hut with ?thing" :after #("choose-now") :reveal #(#(message meera.id)))
 (Beat "return-card-here" "return-card-here" jemal.id
  "Jemal lifts the actual hut route card from the model’s log place and returns it to its usual hook in the hut room. Meera holds Kiran’s note; her sheet is still flat. The separate plan note stays on the model table."
  "Jemal lifts the actual hut route card from the model’s log place and returns it to its usual hook in the hut room." :pattern "return the route card after the hut handoff with ?thing" :after #("give-here") :reveal #(#(route.id hut.id)))
 (Beat "finish-now" "finish-now" meera.id
  "Meera holds Kiran’s note in the public hut. Her sheet remains flat for later folding, and Jemal has returned the hut route card to its own hook. The plan note records the actual handoff, not a later visit to the log."
  "Meera holds Kiran’s note in the public hut." :pattern "finish the hut handoff with ?thing" :after #("return-card-here") :group "ending")
 (Beat "choose-later" "choose-later" meera.id
  "Meera chooses to finish the sheet before walking to the log with Kiran. Kiran agrees to keep the note until they reach her chosen place. The sheet remains flat and the message remains with Kiran until those actions actually happen."
  "Meera chooses to finish the sheet before walking to the log with Kiran." :pattern "choose to fold before the log with ?thing" :after #("discuss") :group "choice")
 (Beat "fold" "fold" meera.id
  "Meera folds the actual display sheet and places it at the separate folded-sheet place on the model table. The sheet is no longer flat. Kiran still holds the note. Jemal sees the finished fold and says the route card can be returned before they go."
  "Meera folds the actual display sheet and places it at the separate folded-sheet place on the model table." :pattern "fold the display sheet with ?thing" :after #("choose-later") :reveal #(#(sheet foldplace)))
 (Beat "return-card-later" "return-card-later" jemal.id
  "Jemal returns the actual hut route card from the model to its usual hook. Meera’s folded sheet remains at its place on the table. Kiran still holds the note; nobody has yet gone back to the log or made the handoff."
  "Jemal returns the actual hut route card from the model to its usual hook." :pattern "return the route card after the fold with ?thing" :after #("fold") :reveal #(#(route.id hut.id)))
 (Beat "walk-together" "walk-together" kiran.id
  "Kiran and Meera walk together from the hut room to the actual Outside Log. Kiran carries the note; Meera has left her folded sheet on the table. Jemal remains in the hut beside the returned route card. The visitor can follow the public exit."
  "Kiran and Meera walk together from the hut room to the actual Outside Log." :pattern "walk to the log with meera with ?thing" :after #("return-card-later") :reveal #(#(kiran.id log.id) #(meera.id log.id)))
 (Beat "give-log" "give-log" kiran.id
  "Kiran gives the actual note to Meera at the Outside Log and she accepts it. Her folded sheet remains at the hut table. Jemal is in the other room and has not watched this handoff; no one says he has received a report of it."
  "Kiran gives the actual note to Meera at the Outside Log and she accepts it." :pattern "give the note at the log with ?thing" :after #("walk-together") :reveal #(#(message meera.id)))
 (Beat "finish-later" "finish-later" meera.id
  "Meera holds Kiran’s note at the Outside Log after completing the fold. The folded sheet and the original route card remain in the hut room. Jemal was not at the log for the handoff and has not been told it happened."
  "Meera holds Kiran’s note at the Outside Log after completing the fold." :pattern "finish the log handoff with ?thing" :after #("give-log") :group "ending")
 (Beat "ask-route" "ask-route" jemal.id
  "Jemal says the hut route card is on its hook."
  "Jemal says the hut route card is on its hook.." :pattern "ask ?thing where the hut route card is" :after #("visit"))
 (Beat "ask-sheet" "ask-sheet" meera.id
  "Meera says the sheet is flat and still needs folding."
  "Meera says the sheet is flat and still needs folding.." :pattern "ask ?thing about the display sheet" :after #("visit"))
 (Beat "ask-message" "ask-message" kiran.id
  "Kiran says they hold the note."
  "Kiran says they hold the note.." :pattern "ask ?thing who holds the note" :after #("visit"))
 (Beat "ask-log" "ask-log" jemal.id
  "Jemal has not heard a report from the log."
  "Jemal has not heard a report from the log.." :pattern "ask ?thing what happened at the log" :after #("check-work"))
 ) :rooms [road.id hut.id hook.id log.id] :cast {jemal.id road.id kiran.id road.id meera.id road.id} :props {route.id hut.id model None hookmark None hutmark None logmark None sheet None foldplace None plan None message None}
 :local {model (Entity "feature" "the hut route model" #("route model" "model" "table") "A table showing the three public places.") hookmark (Entity "feature" "the model tool hook" #("model hook") "The Tool Hook place on the model.") hutmark (Entity "feature" "the model hut room" #("model room") "The hut room place on the model.") logmark (Entity "feature" "the model outside log" #("model log") "The Outside Log place on the model.") sheet (Entity "feature" "Meera's display sheet" #("display sheet" "sheet") "Meera's separate sheet for the hut display.") foldplace (Entity "feature" "the folded sheet place" #("folded place") "A place for Meera's folded sheet.") plan (Entity "feature" "the hut plan note" #("plan note") "A separate note of an actual hut handoff.") message (Entity "feature" "Kiran's note for Meera" #("kiran note" "message") "Kiran's own small note for Meera.")}
 :fixtures [route.id model hookmark hutmark logmark sheet foldplace plan message] :open-holders {model "on" hookmark "on" hutmark "on" logmark "on" foldplace "on"} :aliases {jemal.id #("jemal") kiran.id #("kiran") meera.id #("meera") route.id #("hut route card" "route card")} :answers {"where is the hut route card" route-answer "what happened to the display sheet" sheet-answer "who holds kirans note" message-answer "what has jemal heard about the log" log-answer "what does the hut plan note say" plan-answer} :village v))
(defclass HutRoute [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give-log") (not (in "walk-together" self.story))) "Meera has not agreed and walked to the log for that handoff.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-route") (.play-beat (super) (beat._replace :reply (route-answer self))) (= beat.id "ask-sheet") (.play-beat (super) (beat._replace :reply (sheet-answer self))) (= beat.id "ask-message") (.play-beat (super) (beat._replace :reply (message-answer self))) (= beat.id "ask-log") (.play-beat (super) (beat._replace :reply (log-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item route.id) (route-answer self) (= item sheet) (sheet-answer self) (= item message) (message-answer self) (= item plan) (plan-answer self) True (.description (super) item))))
(setv story-type HutRoute entry-room road.id anchor-facts #("haw-garden-hut-kit-route-card" "haw-garden-hut" "haw-garden-hut-tool-hook" "haw-garden-hut-outside-log" "well-steps" "jemal-kade" "kiran-patel" "meera-patel") walkthroughs {"finish-now" #("ask jemal about the hut route" "ask kiran about the note" "ask meera about the paper" "visit the route table with jemal" "go to haw garden hut" "set the hut route card at the hook place with jemal" "move the route card to the room with kiran" "move the route card to the log with kiran" "check the unfinished sheet with meera" "begin at the tool hook with kiran" "go to tool hook" "walk from the hook to the room with kiran" "go to haw garden hut" "walk to the outside log with kiran" "go to outside log" "check for meera at the log with kiran" "return to the hut room with kiran" "go to haw garden hut" "discuss the note timing with meera" "choose the note here with meera" "give the note in the hut with kiran" "return the route card after the hut handoff with jemal" "finish the hut handoff with meera") "finish-later" #("ask jemal about the hut route" "ask kiran about the note" "ask meera about the paper" "visit the route table with jemal" "go to haw garden hut" "set the hut route card at the hook place with jemal" "move the route card to the room with kiran" "move the route card to the log with kiran" "check the unfinished sheet with meera" "begin at the tool hook with kiran" "go to tool hook" "walk from the hook to the room with kiran" "go to haw garden hut" "walk to the outside log with kiran" "go to outside log" "check for meera at the log with kiran" "return to the hut room with kiran" "go to haw garden hut" "discuss the note timing with meera" "choose to fold before the log with meera" "fold the display sheet with meera" "return the route card after the fold with jemal" "walk to the log with meera with kiran" "go to outside log" "give the note at the log with kiran" "finish the log handoff with meera")})
(setv optional-walkthroughs {"finish-now" #("ask jemal about the hut route" "ask kiran about the note" "ask meera about the paper" "visit the route table with jemal" "go to haw garden hut" "ask jemal where the hut route card is" "ask meera about the display sheet" "ask kiran who holds the note" "set the hut route card at the hook place with jemal" "move the route card to the room with kiran" "move the route card to the log with kiran" "check the unfinished sheet with meera" "begin at the tool hook with kiran" "go to tool hook" "walk from the hook to the room with kiran" "go to haw garden hut" "walk to the outside log with kiran" "go to outside log" "check for meera at the log with kiran" "return to the hut room with kiran" "go to haw garden hut" "discuss the note timing with meera" "ask jemal what happened at the log" "choose the note here with meera" "give the note in the hut with kiran" "return the route card after the hut handoff with jemal" "finish the hut handoff with meera")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
