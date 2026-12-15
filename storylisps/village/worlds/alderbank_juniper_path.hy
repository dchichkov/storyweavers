"Juniper's Two Paths"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.rules [RuleError])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rabbit (v.fact "alderbank-juniper") nora (v.one rabbit.id "owner") home (v.one rabbit.id "home") road (v.one home.id "street") basket (v.fact "alderbank-juniper-hay-basket") kit (v.fact "kit-vale") mei (v.fact "mei-vale") pen "juniper-path-pen" start "juniper-path-start" through "juniper-path-through" around "juniper-path-around" finish "juniper-path-finish" box "juniper-path-box" arrow "juniper-path-arrow" note "juniper-path-note")
(assert (= "rabbit" (get rabbit.fields "species")))
(assert (= nora.id (basket.one "owner")))
(assert (= rabbit.id (basket.one "used-with")))
(assert (= home.id (get (v.initial-placement basket.id) 0)))
(assert (basket.allowed? "shift" nora.id))
(assert (in kit.id (nora.targets "child")))
(assert (in mei.id (nora.targets "child")))
(defn result-answer [w]
 (cond
  (in "record-through" w.story) "Juniper went through the open box and reached the far place; Kit's arrow records that route."
  (in "record-around" w.story) "Juniper went around the box and reached the far place; Kit's arrow records that route."
  (in "rabbit-through" w.story) "Juniper went through the open box and reached the far place. Kit has not placed his arrow yet."
  (in "rabbit-around" w.story) "Juniper went around the box and reached the far place. Kit has not placed his arrow yet."
  True "Juniper has not yet completed a chosen route for this visit."))
(defn proof-answer [w] (if (in "watch-first" w.story) "The family saw Juniper inspect the open box and return to the starting place. That did not show which route Juniper would take later." "The family has not yet watched Juniper inspect the box."))
(defn care-answer [w] "Nora owns Juniper and handles the rabbit's hay basket. The visitor does not need to handle the basket or pick Juniper up.")
(setv story-type (connected-story "Juniper's Two Paths" road.id
 "Nora and her children Kit and Mei have made a small path inside Juniper's secure pen at their family home. The rabbit can go through an open box or around it; Kit wants to draw the route actually taken. Nora invites the visitor to watch the short game and asks everyone to let Juniper move without being pushed."
 "Prepare the path with Nora, watch Juniper, and record the route that actually happens."
 {"finish-through" #("finish-through" "Juniper goes through the open box and Kit records that path.") "finish-around" #("finish-around" "Juniper goes around the box and Kit records that path.")}
 #((Beat "ask-nora" "ask-nora" nora.id
  "Nora meets the visitor on public Wren Lane. ‘Juniper is my rabbit and lives with us,’ she says. ‘The pen is inside our family home. You may come in with me to watch this short path game; I will handle Juniper's care. Nobody needs to pick Juniper up or take the hay basket.’"
  "Nora invited the visitor to a supervised path game at the family home." :pattern "ask ?thing about juniper")
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit has a small paper arrow and wants to use it to show which way Juniper goes. ‘I can point it through the box or along the outside path,’ he says. Nora asks him to wait until he has actually watched, rather than placing the arrow according to the route he hopes for. Kit agrees."
  "Kit offered to record the path after watching the rabbit." :pattern "ask ?thing about the arrow" :after #("ask-nora"))
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei has an open box for the pen. She says it can lie with both ends open so Juniper can go through, while space remains around its side. She would like to leave the choice to Juniper. Nora checks that the box is a separate play piece, not the rabbit's hay basket or a closed carrier."
  "Mei offered an open box with a clear way around it." :pattern "ask ?thing about the box" :after #("ask-kit"))
 (Beat "enter-home" "enter-home" nora.id
  "Nora repeats her invitation and leads Kit and Mei inside. She shows the visitor the small secure pen and the family's view beside it. Juniper is at the near place inside the pen; the hay basket remains at home for Nora's care. The visitor may watch the game here but is not asked to handle the rabbit."
  "Nora invited the group inside to watch Juniper in the secure pen." :pattern "enter the home with ?thing" :after #("ask-mei") :reveal #(#(nora.id home.id) #(kit.id home.id) #(mei.id home.id) #(pen home.id) #(start pen) #(through pen) #(around pen) #(finish pen) #(box pen) #(rabbit.id start) #(arrow home.id) #(note home.id) #(basket.id home.id)))
 (Beat "set-box" "set-box" mei.id
  "Mei lays the box on its side in the pen, open at both ends. She leaves a clear route around it as well. Nora checks that the near place and far place are reachable without closing either opening. Juniper stays at the near place while the family prepares; Kit leaves his arrow on the table."
  "Mei set the open box with a separate clear path around it." :pattern "set the open box with ?thing" :after #("enter-home") :reveal #(#(box through)))
 (Beat "check-paths" "check-paths" nora.id
  "Nora points to the near starting place, the open box route, the path around it and the far place. She can see both box openings and the space beside them. Kit and Mei can watch from outside the pen. The arrow is still on the table; no one has recorded a completed route yet."
  "Nora checked the two open routes and their shared start and finish." :pattern "check the two paths with ?thing" :after #("set-box"))
 (Beat "watch-first" "watch-first" kit.id
  "Juniper comes toward the box, sniffs its near opening, then returns to the starting place. Kit says what he saw: Juniper checked the opening and went back. Mei agrees that this first look was not a trip through the box and says they should not put the arrow on either finished route yet."
  "Juniper checked the near opening and returned to the start." :pattern "watch the first look with ?thing" :after #("check-paths"))
 (Beat "agree-watch" "agree-watch" nora.id
  "Nora asks everyone to keep hands outside the pen and let Juniper move in its own time. Kit may point out what he sees, but should not move the arrow until the rabbit reaches the far place. If Juniper stops, the group will wait rather than push the rabbit through or around the box."
  "Nora agreed a quiet observation without pushing Juniper." :pattern "agree the quiet watch with ?thing" :after #("watch-first"))
 (Beat "compare" "compare" mei.id
  "Mei proposes two arrangements for this small game. She can leave the box directly on the middle route with both ends open, or shift it to the side while leaving the outside path clear. Juniper can move freely in either arrangement. Kit will show the observed path afterward, not treat Mei's setup as proof of a route."
  "Mei compared leaving the box on the middle route with shifting it aside." :pattern "compare the path setups with ?thing" :after #("agree-watch"))
 (Beat "choose-through" "choose-through" mei.id
  "Mei chooses to leave the box across the middle route, open at both ends. The space around it remains clear, so Juniper can still go elsewhere. Nora and Kit wait quietly. This choice sets the pieces; it does not make Juniper go through."
  "Mei left the box on the middle route and both ways open." :pattern "leave the box in the middle with ?thing" :after #("compare") :group "setup")
 (Beat "rabbit-through" "rabbit-through" nora.id
  "After a pause, Juniper approaches the open box, hops into it, and comes out at the far place. Nora tells Kit what she sees at each end. The rabbit moved by itself; nobody picked it up. The family has now observed a real trip through the box in this setup."
  "Juniper voluntarily went through the open box to the far place." :pattern "watch the box path with ?thing" :after #("choose-through") :reveal #(#(rabbit.id finish)))
 (Beat "record-through" "record-through" kit.id
  "Kit places the paper arrow along the through route and writes ‘through the box’ on the note. Mei checks that it points from the near opening toward the far place. The arrow records the route they just saw; it does not direct Juniper or predict a later trip."
  "Kit recorded the observed route through the box." :pattern "record the box path with ?thing" :after #("rabbit-through") :reveal #(#(arrow through)))
 (Beat "finish-through" "finish-through" nora.id
  "Juniper rests at the far place in the secure pen. The box remains open on the middle route, and Kit's arrow points through it. Nora reads the note aloud: today Juniper went through the box. The hay basket remains in the family home under Nora's care."
  "Juniper reached the far place through the box and Kit recorded it." :pattern "finish the box path with ?thing" :after #("record-through") :group "ending")
 (Beat "choose-around" "choose-around" mei.id
  "Mei chooses to shift the box beside the middle route, leaving its openings clear and leaving the outside path open. Juniper stays at the starting place while she moves the box. The group will wait and watch; Mei's choice of setup does not guarantee which way Juniper will go."
  "Mei shifted the open box aside while Juniper stayed at the start." :pattern "move the box to the side with ?thing" :after #("compare") :group "setup" :reveal #(#(box around)))
 (Beat "rabbit-around" "rabbit-around" nora.id
  "After a pause, Juniper hops along the clear outside path around the box and reaches the far place. Nora points out the route to Kit as it happens. Juniper moved by itself and did not go inside the box during this trip. The family reports that route rather than a guess based on the setup."
  "Juniper voluntarily went around the box to the far place." :pattern "watch the outside path with ?thing" :after #("choose-around") :reveal #(#(rabbit.id finish)))
 (Beat "record-around" "record-around" kit.id
  "Kit places his paper arrow along the outside route and writes ‘around the box’ on the note. Mei checks that it points toward the far place, not through either opening. The arrow records the route they just saw; it does not direct Juniper or predict a later trip."
  "Kit recorded the observed route around the box." :pattern "record the outside path with ?thing" :after #("rabbit-around") :reveal #(#(arrow around)))
 (Beat "finish-around" "finish-around" nora.id
  "Juniper rests at the far place in the secure pen. The open box remains at the side, and Kit's arrow points along the outside route. Nora reads the note aloud: today Juniper went around the box. The hay basket remains in the family home under Nora's care."
  "Juniper reached the far place around the box and Kit recorded it." :pattern "finish the outside path with ?thing" :after #("record-around") :group "ending")
 (Beat "ask-basket" "ask-basket" nora.id
  "Nora points out Juniper's hay basket in the family home. She owns it and uses it for the rabbit; she will handle it herself. This is a path game, so the group is not measuring a meal or using hay to pull Juniper through the box. The basket stays where Nora keeps it."
  "Nora retained the rabbit's hay basket for her own care." :pattern "ask ?thing about the hay basket" :after #("enter-home"))
 (Beat "ask-exit" "ask-exit" mei.id
  "Mei shows both open ends of the box and the space along its side. She will not close either end or block Juniper inside. If Juniper stops near the opening, the group can wait and observe rather than assuming the rabbit has completed a path."
  "Mei checked that Juniper can enter or leave either box end." :pattern "ask ?thing about the openings" :after #("check-paths"))
 (Beat "ask-arrow" "ask-arrow" kit.id
  "Kit explains how he uses his separate paper arrow. Its tip can point toward the far place on either path. ‘I choose where it goes after I see where Juniper goes,’ he says. A drawing of an intended path can be useful, but this arrow is meant to record the path he actually sees."
  "Kit kept the paper arrow separate from the still-unobserved route." :pattern "ask ?thing about recording" :after #("watch-first"))
 (Beat "ask-pause" "ask-pause" nora.id
  "Nora says a pause is fine if Juniper stays at the start. She will not carry the rabbit to the far place to finish the game. Kit can leave the arrow on the table until there is a route to record, and Mei can leave space around the box."
  "Nora will wait rather than move Juniper to complete the game." :pattern "ask ?thing about a pause" :after #("agree-watch"))
 (Beat "ask-next" "ask-next" mei.id
  "Mei says the same box could be used differently on another day. A setup and a single trip tell the group what happened during this game, not what Juniper will always do. She asks Kit to write today's action rather than claim the rabbit always prefers one path."
  "Mei limited the record to the observed trip today." :pattern "ask ?thing about another day" :after #("compare")))
 :rooms [road.id home.id] :cast {nora.id road.id kit.id road.id mei.id road.id rabbit.id home.id}
 :props {basket.id home.id pen None start None through None around None finish None box None arrow None note None}
 :local {pen (Entity "feature" "Juniper's secure pen" #("pen") "The rabbit's secure pen in the family home.") start (Entity "feature" "the near starting place" #("near place") "The starting place inside the pen.") through (Entity "feature" "the middle box path" #("box path" "middle path") "The path through the open box.") around (Entity "feature" "the outside path" #("outside path") "The path around the side of the box.") finish (Entity "feature" "the far place" #("far place") "The far place inside the pen.") box (Entity "feature" "Mei's open play box" #("play box" "box") "A separate box open at both ends.") arrow (Entity "feature" "Kit's paper arrow" #("arrow") "A paper arrow for the path actually observed.") note (Entity "feature" "Kit's path note" #("note") "A note for the route Juniper actually takes.")}
 :fixtures [basket.id pen start through around finish box arrow note] :open-holders {pen "in" start "on" through "on" around "on" finish "on"} :aliases {nora.id #("nora") kit.id #("kit") mei.id #("mei") rabbit.id #("juniper")}
 :answers {"which path did juniper take" result-answer "what did the first look show" proof-answer "who handles junipers care" care-answer} :village v))
(defclass JuniperPath [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when self.ending (raise (RuleError "Nora's invitation was for the visit that just ended.")))
   (when (not (in "enter-home" self.story)) (raise (RuleError "Nora must invite you inside for the visit first."))))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item note)
   (cond (in "record-through" self.story) "Kit's note says Juniper went through the open box to the far place."
         (in "record-around" self.story) "Kit's note says Juniper went around the box to the far place."
         True "Kit's note is ready for the route the family actually observes.")
   (.description (super) item))))
(setv story-type JuniperPath entry-room road.id anchor-facts #("alderbank-juniper" "alderbank-juniper-hay-basket" "four-wren-lane" "wren-lane" "nora-vale" "kit-vale" "mei-vale")
 walkthroughs {"finish-through" #("ask nora about juniper" "ask kit about the arrow" "ask mei about the box" "enter the home with nora" "go to 4 wren lane" "set the open box with mei" "check the two paths with nora" "watch the first look with kit" "agree the quiet watch with nora" "compare the path setups with mei" "leave the box in the middle with mei" "watch the box path with nora" "record the box path with kit" "finish the box path with nora")
 "finish-around" #("ask nora about juniper" "ask kit about the arrow" "ask mei about the box" "enter the home with nora" "go to 4 wren lane" "set the open box with mei" "check the two paths with nora" "watch the first look with kit" "agree the quiet watch with nora" "compare the path setups with mei" "move the box to the side with mei" "watch the outside path with nora" "record the outside path with kit" "finish the outside path with nora")})
(setv optional-walkthroughs {"finish-around" #("ask nora about juniper" "ask kit about the arrow" "ask mei about the box" "enter the home with nora" "go to 4 wren lane" "ask nora about the hay basket" "set the open box with mei" "check the two paths with nora" "ask mei about the openings" "watch the first look with kit" "ask kit about recording" "agree the quiet watch with nora" "ask nora about a pause" "compare the path setups with mei" "ask mei about another day" "move the box to the side with mei" "watch the outside path with nora" "record the outside path with kit" "finish the outside path with nora")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
