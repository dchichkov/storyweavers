"Two accounts of a route from Dock End to Leat Road."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) pad (v.fact "zora-fay-route-pad") zora (v.one pad.id "owner") eli (v.fact "eli-fay") vik (v.fact "vik-crow")
 home (v.one zora.id "home") dock (v.one home.id "street") way (v.fact "kingfisher-way") willow (v.fact "willow-run") road (v.fact "leat-road")
 stall (v.fact "dock-tea-stall") queue (v.fact "dock-tea-stall-queue-turn") queue-marker (v.fact "dock-tea-stall-queue-turn-location-marker")
 hide (v.fact "kingfisher-bird-hide") route (v.fact "kingfisher-bird-hide-kit-route-card")
 stool (v.fact "kingfisher-bird-hide-spare-stool") stool-marker (v.fact "kingfisher-bird-hide-spare-stool-location-marker")
 strap (v.fact "zora-fay-water-bottle")
 card "zora-two-accounts-card" map "zora-two-accounts-map" mark "zora-two-accounts-mark" seat "zora-two-accounts-seat" strip "zora-two-accounts-strip")
(assert (= (pad.one "owner") zora.id)) (assert (pad.allowed? "shift" zora.id))
(assert (not (pad.allowed? "take" eli.id))) (assert (= (v.initial-placement pad.id) #(home.id "desk")))
(assert (= (eli.one "parent") zora.id)) (assert (in vik.id (zora.targets "neighbor")))
(assert (in way.id (dock.targets "joins"))) (assert (in willow.id (dock.targets "joins")))
(assert (in road.id (way.targets "joins"))) (assert (in road.id (willow.targets "joins")))
(assert (= (get stall.fields "access") "public")) (assert (stall.allowed? "manage" vik.id))
(assert (= (get hide.fields "access") "public"))
(assert (= (queue-marker.one "owner") stall.id)) (assert (= (route.one "owner") hide.id))
(assert (= (stool-marker.one "owner") hide.id)) (assert (= (strap.one "owner") zora.id))

(defn plan-answer [w]
 (cond (in "walk-way" w.story) "Zora and Eli take the Kingfisher Way route, using the workshop as the middle place."
       (in "walk-willow" w.story) "Zora and Eli take the Willow Run route, using the bend before Leat Road."
       (in "meet-at-hide" w.story) "Vik and Zora keep their different route accounts and meet Eli at the bird hide on Leat Road."
       True "Zora has not chosen how to use the two route accounts."))
(defn route-answer [w]
 (if (in "compare-accounts" w.story) "Both accounts reach Leat Road: one goes by Kingfisher Way, the other by Willow Run. They describe different routes, not a single turn." "The two route accounts have not yet been compared."))
(defn choice-answer [w]
 (cond (in "choose-way" w.story) "Zora chose to check the Kingfisher Way account first."
       (in "choose-willow" w.story) "Zora chose to check the Willow Run account first."
       True "Zora has not chosen which account to check first."))
(setv story-type
 (connected-story "Two Ways Zora Knows" dock.id
  (+ "Zora has two ways of describing how to reach Leat Road from " dock.name ". She remembers going by Kingfisher Way; Vik remembers Willow Run. Eli thinks one of them must be wrong because the middle street names are different. Zora opens her own route pad. ‘They may be two trips, not two versions of one turn,’ she says. Vik offers to compare them, but both adults want Eli to choose which account they check first.")
  "Help Zora check the two accounts against the real street joins and choose a route or meeting."
  {"walk-way" #("the-way-by-the-workshop" "Eli sees the workshop on Kingfisher Way before turning to Leat Road. Zora lets Eli name the next street from the tested route rather than supplying each word first.")
   "walk-willow" #("the-way-by-willow-run" "Eli recognizes Willow Run as the middle street and follows it to Leat Road. Vik's account was not a correction of Zora's; it was another way to arrive.")
   "meet-at-hide" #("two-accounts-one-meeting" "Zora and Vik reach the bird hide by their chosen streets. Eli checks the two middle names against the pad and sees why both accounts could end at the same place.")}
  #((Beat "ask-zora" "ask-about-the-accounts" zora.id
     "‘I wrote Kingfisher Way because that is the route I used,’ Zora says. Vik says, ‘I came by Willow Run, and I remember the bend before Leat Road.’ Eli asks why the adults do not agree. Zora answers, ‘We agree on where we arrived. We may have taken different streets to get there.’ She asks Eli to keep both accounts until they have checked the joins."
     "Zora and Vik agree on the destination but remember different middle streets." :pattern "ask ?thing about the accounts")
    (Beat "ask-pad" "ask-about-route-pad" zora.id
     (+ "Zora's " (pad.attribute "hue" "spring-morning") " route pad belongs to her and came from the desk at her home. Eli asks before turning a page. Zora writes the two middle names on separate lines and keeps the pad in her hands. ‘A route pad can hold two accounts without deciding one is a mistake,’ she says. Vik offers to walk the Willow Run join while Zora checks the other route.")
     "Zora records two accounts in her own pad without lending it." :after #("ask-zora") :pattern "ask ?thing about the route pad")
    (Beat "ask-eli" "ask-which-first" eli.id
     "Eli says he wants to see both routes, but asks if they must choose one as the correct one before walking. Vik says no. Zora points to the two lines in her pad and asks him to choose the first check. ‘We can still walk the other route afterward,’ she says. Eli may start with Kingfisher Way or Willow Run; the first choice sets which account they test before comparing them."
     "Eli can choose which route account to check first while keeping the other." :after #("ask-pad") :pattern "ask ?thing which route first")
    (Beat "choose-way" "choose-kingfisher-way" eli.id
     "Eli chooses Zora's Kingfisher Way account first. Zora points to the street join at Dock End and asks him to name the next street before they move. He says Kingfisher Way. Vik agrees to wait for the comparison before describing his own middle street again. They set aside the Willow Run check for the second part, not as a wrong answer."
     "Eli chooses to check Kingfisher Way first." :after #("ask-eli") :group "first-route" :pattern "choose kingfisher way with ?thing")
    (Beat "choose-willow" "choose-willow-run" eli.id
     "Eli chooses Vik's Willow Run account first. Vik points to that street join at Dock End and asks Eli to name it before they move. Eli says Willow Run. Zora agrees to wait for the comparison before describing her route again. They set aside the Kingfisher Way check for the second part, not as a wrong answer."
     "Eli chooses to check Willow Run first." :after #("ask-eli") :group "first-route" :pattern "choose willow run with ?thing")
    (Beat "check-way-first" "check-way-first" zora.id
     "Zora walks with Eli to Kingfisher Way. They pass the boat workshop, then find the join to Leat Road. Eli reads both street names in order: Dock End, Kingfisher Way, Leat Road. Zora writes that sequence on the first line of her pad. She does not cross out Willow Run, which they have not checked yet. They stop at the side while a person comes out of the workshop."
     "The Kingfisher Way account reaches Leat Road through the real street join." :after #("choose-way") :reveal #(#(zora.id way.id) #(eli.id way.id) #(pad.id way.id)) :pattern "check kingfisher way first with ?thing")
    (Beat "check-willow-first" "check-willow-first" vik.id
     "Vik walks with Eli to Willow Run and follows it to its join with Leat Road. Eli reads Dock End, Willow Run, Leat Road. Zora writes that sequence on the second line of her pad. She does not cross out Kingfisher Way, which they have not checked yet. They stop at the side for a passerby before turning back to compare the other route."
     "The Willow Run account reaches Leat Road through the real street join." :after #("choose-willow") :reveal #(#(zora.id willow.id) #(eli.id willow.id) #(vik.id willow.id) #(pad.id willow.id)) :pattern "check willow run first with ?thing")
    (Beat "check-other-after-way" "check-willow-after-way" vik.id
     "After checking Kingfisher Way, the group returns to Dock End and takes Willow Run. Vik points out its join with Leat Road. Eli traces the route on a separate paper map and sees that it reaches the same destination without passing through Kingfisher Way. Zora adds the second sequence to her pad. They do not need to say the routes take the same time; they have checked which streets connect."
     "After Kingfisher Way, the group checks the different Willow Run route to Leat Road." :after #("check-way-first") :reveal #(#(map willow.id) #(zora.id willow.id) #(eli.id willow.id) #(vik.id willow.id) #(pad.id willow.id)) :pattern "check willow run after the way with ?thing")
    (Beat "check-other-after-willow" "check-way-after-willow" zora.id
     "After checking Willow Run, the group returns to Dock End and takes Kingfisher Way. Zora points out its join with Leat Road. Eli traces the route on a separate paper map and sees that it reaches the same destination without passing through Willow Run. Zora adds the first sequence to her pad. They do not need to say the routes take the same time; they have checked which streets connect."
     "After Willow Run, the group checks the different Kingfisher Way route to Leat Road." :after #("check-willow-first") :reveal #(#(map way.id) #(zora.id way.id) #(eli.id way.id) #(vik.id way.id) #(pad.id way.id)) :pattern "check kingfisher way after willow with ?thing")
    (Beat "compare-accounts" "compare-the-accounts" eli.id
     "Eli places two fingers at Dock End on the separate map. One follows Kingfisher Way to Leat Road; the other follows Willow Run to Leat Road. ‘They meet at both ends,’ he says. Zora agrees that the same start and finish do not make the middle identical. Vik points out that their memories described different trips, so neither needs to be erased. Eli asks to try choosing one route for himself."
     "Both checked routes connect Dock End and Leat Road through different middle streets." :after #("ask-eli") :pattern "compare the accounts with ?thing")
    (Beat "check-queue" "check-stall-queue" queue-marker.id
     (+ "At the public Dock Tea Stall, the " (queue-marker.attribute "hue" "spring-morning") " Queue Turn marker belongs to the stall and stays on its shelf. Vik manages the stall and asks the group not to stand in the customer route while discussing directions. Eli moves the separate map to the side. Zora reads the two lines from there. The public path stays useful for people who are not joining their route game.")
     "The stall's queue marker stays available while the group compares routes at the side." :after #("compare-accounts") :pattern "check the stall queue by ?thing")
    (Beat "check-hide" "read-hide-route" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " bird-hide route card hangs at the public shelter on Leat Road. It belongs to the hide and stays on its hook. Eli checks that the shelter is on the destination street, not on either middle street. Zora leaves her own pad closed and asks him to say which two roads can lead here from Dock End. He names each route separately.")
     "The public hide is a shared destination on Leat Road; its route card remains on its hook." :after #("compare-accounts") :pattern "read ?thing")
    (Beat "check-stool" "check-hide-waiting-place" stool-marker.id
     "The Spare Stool location marker stays on its shelf at the hide. Vik tests a waiting place beside it while Eli walks through the entrance. There is room to wait without covering the route. Zora says a meeting needs a name and time as well as a place. Vik offers to wait for Eli at the agreed time if Zora takes the other route. They do not promise a meeting without first asking who can be there."
     "A side place at the hide can serve a named meeting while the entrance remains clear." :after #("check-hide") :pattern "check the hide waiting place by ?thing")
    (Beat "check-bottle" "ask-about-water" zora.id
     (+ "Zora's " (strap.attribute "hue" "spring-morning") " water bottle belongs to her. Eli asks before taking a drink, and she hands it to him for that turn. He gives it back afterward. Vik says either route should include a pause if someone needs one; the group has not timed the routes and should not promise one is faster. Zora keeps the bottle with her, not on the public route card.")
     "Zora lends her own bottle for one drink and keeps it afterward; neither route has been timed." :after #("compare-accounts") :pattern "ask ?thing about water")
    (Beat "practice-way" "practice-way-sequence" eli.id
     "Eli says, ‘Dock End, Kingfisher Way, Leat Road,’ and points to the workshop as the middle landmark. Zora asks what happens if he needs to stop before Leat Road. ‘We stop,’ he says. They practice naming the next place after the pause instead of starting the whole route over. Vik confirms that the sequence describes Zora's checked journey, not a rule that everyone must use it."
     "Eli practices the Kingfisher Way sequence and can pause without losing his place." :after #("compare-accounts") :pattern "practice the way sequence with ?thing")
    (Beat "practice-willow" "practice-willow-sequence" eli.id
     "Eli says, ‘Dock End, Willow Run, Leat Road,’ and points to the bend on Willow Run. Vik asks him to name the destination after a pause. Eli says Leat Road, then checks the map. Zora says that if a sign or path differs on another day, they can stop and check instead of treating a remembered account as more important than the actual street."
     "Eli practices the Willow Run sequence and checks the destination after a pause." :after #("compare-accounts") :pattern "practice the willow sequence with ?thing")
    (Beat "agree-meeting" "agree-on-a-meeting" vik.id
     "Vik offers to wait beside the hide's spare stool at a named time while Zora and Eli take the other route. Zora asks what happens if Vik must leave. He says he will tell them before leaving rather than let a waiting place stand in for a person. Eli repeats the destination and time. Zora records the agreement on a separate strip; her route pad remains her own and the hide's route card stays on its hook."
     "Vik agrees to a named meeting at the hide and will tell the others if he must leave." :after #("check-stool") :reveal #(#(strip stool.id)) :pattern "agree on a meeting with ?thing")
    (Beat "discuss-routes" "discuss-the-routes" eli.id
     "Zora asks Eli which account he would like to use now. He can walk the checked Kingfisher Way sequence with her, walk Vik's Willow Run sequence, or arrange a meeting at the hide while the adults use different routes. Vik says the meeting needs his agreement, not just a mark on a map. Eli says both routes are real even though they do not pass the same middle place. Zora leaves both lines in her pad."
     "Eli can choose either checked route or a named meeting at the common destination." :after #("compare-accounts") :pattern "discuss the routes with ?thing")
    (Beat "walk-way" "walk-by-kingfisher-way" zora.id
     "Zora and Eli set off from Dock End by Kingfisher Way. Eli names the workshop as the middle place and pauses at the side for a person coming out. At the join he names Leat Road before Zora points. They reach the public hide together. Zora keeps her route pad and water bottle, and the hide route card remains available to visitors."
     "Zora and Eli use the tested Kingfisher Way route to Leat Road." :after #("discuss-routes" "practice-way") :group "route-result" :reveal #(#(zora.id road.id) #(eli.id road.id) #(pad.id zora.id)) :pattern "walk by kingfisher way with ?thing")
    (Beat "walk-willow" "walk-by-willow-run" vik.id
     "Vik and Eli set off from Dock End by Willow Run. Eli names the bend as their middle place, pauses for a passerby, and then identifies the join to Leat Road. Zora follows with her own pad. At the hide they check that the destination matches the one in Zora's account. They have used Vik's route without treating Zora's different route as a mistake."
     "Vik and Eli use the tested Willow Run route to the same destination." :after #("discuss-routes" "practice-willow") :group "route-result" :reveal #(#(vik.id road.id) #(eli.id road.id) #(zora.id road.id) #(pad.id zora.id)) :pattern "walk by willow run with ?thing")
    (Beat "meet-at-hide" "meet-at-the-hide" eli.id
     "Vik waits beside the spare stool at the agreed time while Zora and Eli arrive by the other checked route. Eli names each middle street and points out that both reached Leat Road. Vik confirms he would have told them if he had needed to leave. The hide's marker and route card stay in their places; Zora keeps her pad with both accounts intact."
     "Vik, Zora, and Eli meet at the hide after using the two checked routes." :after #("discuss-routes" "agree-meeting") :group "route-result" :reveal #(#(vik.id stool.id) #(eli.id stool.id) #(zora.id stool.id) #(pad.id zora.id)) :pattern "meet at the hide with ?thing"))
  :rooms [dock.id home.id way.id willow.id road.id stall.id queue.id hide.id stool.id] :closed [home.id]
  :cast {zora.id dock.id eli.id dock.id vik.id dock.id}
  :props {pad.id dock.id queue-marker.id None route.id None stool-marker.id None strap.id None card None map None mark None seat None strip None}
  :local {card (Entity "item" "the route choice card" #("card") "A separate card can name either route.") map (Entity "feature" "the two route map" #("map") "Two middle streets connect the same start and destination.") mark (Entity "feature" "the route mark" #("mark") "A mark shows one street join.") seat (Entity "feature" "the meeting place" #("seat") "A side place leaves the hide entrance clear.") strip (Entity "item" "the meeting strip" #("strip") "A separate strip names a person, place, and time.")}
  :fixtures [pad.id queue-marker.id route.id stool-marker.id strap.id card strip]
  :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik") pad.id #("route pad") queue-marker.id #("queue marker") route.id #("route card") stool-marker.id #("stool marker") strap.id #("water bottle")}
  :answers {"what is the route plan" plan-answer "how can both accounts be right" route-answer "which account came first" choice-answer "where is zora's route pad" (fn [w] (at-item w pad.id)) "where is the hide route card" (fn [w] (at-item w route.id))}
  :village v))
(defclass TwoAccounts [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-accounts") (not (or (in "check-other-after-way" self.story) (in "check-other-after-willow" self.story)))) "Choose and check both routes before comparing the accounts.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-accounts") (not (or (in "check-other-after-way" self.story) (in "check-other-after-willow" self.story))))
   (self.toward-beat (if (in "choose-willow" self.story) "check-other-after-willow" "check-other-after-way")) (.toward-beat (super) id))))
(setv story-type TwoAccounts entry-room dock.id anchor-facts #("zora-fay-route-pad" "zora-fay" "eli-fay" "vik-crow" "dock-end" "kingfisher-way" "willow-run" "leat-road" "dock-tea-stall-queue-turn-location-marker" "kingfisher-bird-hide-kit-route-card" "kingfisher-bird-hide-spare-stool-location-marker"))
(setv walkthroughs {"walk-way" #("Ask Zora Fay about the accounts." "Ask Zora Fay about the route pad." "Ask Eli Fay which route first." "Choose kingfisher way with Eli Fay." "Check kingfisher way first with Zora Fay." "Check willow run after the way with Vik Crow." "Go to Willow Run." "Compare the accounts with Eli Fay." "Discuss the routes with Eli Fay." "Practice the way sequence with Eli Fay." "Walk by kingfisher way with Zora Fay.")
 "walk-willow" #("Ask Zora Fay about the accounts." "Ask Zora Fay about the route pad." "Ask Eli Fay which route first." "Choose kingfisher way with Eli Fay." "Check kingfisher way first with Zora Fay." "Check willow run after the way with Vik Crow." "Go to Willow Run." "Compare the accounts with Eli Fay." "Discuss the routes with Eli Fay." "Practice the willow sequence with Eli Fay." "Walk by willow run with Vik Crow.")
 "meet-at-hide" #("Ask Zora Fay about the accounts." "Ask Zora Fay about the route pad." "Ask Eli Fay which route first." "Choose kingfisher way with Eli Fay." "Check kingfisher way first with Zora Fay." "Check willow run after the way with Vik Crow." "Go to Willow Run." "Compare the accounts with Eli Fay." "Discuss the routes with Eli Fay." "Go to Leat Road." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Spare Stool." "Check the hide waiting place by Spare Stool location marker." "Go to Kingfisher Bird Hide." "Go to Leat Road." "Go to Willow Run." "Agree on a meeting with Vik Crow." "Meet at the hide with Eli Fay.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
