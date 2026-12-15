"Two Cups and a Short Wait"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv village (Village) cafe (village.fact "cross-piece-cafe") deniz (village.one cafe.id "stewards") tray (village.fact "cross-piece-cafe-tea-tray") scoop (village.fact "cross-piece-cafe-tea-tray-sorting-scoop") street (village.one cafe.id "street") oded (village.fact "oded-lowe") femi (village.fact "femi-blake") first "cafe-first-drink" second "cafe-second-drink" note "cafe-cup-time-note")
(assert (= "public" (get cafe.fields "access") (get tray.fields "access")))
(assert (= cafe.id (tray.one "building") (scoop.one "owner")))
(assert (= tray.id (get (village.initial-placement scoop.id) 0)))
(assert (in deniz.id (oded.targets "parent")))
(assert (in femi.id (deniz.targets "neighbor")))
(setv serving-tray "cafe-serving-tray")
(defn result-answer [w] (cond (in "finish-apart" w.story) "Deniz served Femi first, then brought Oded's cup after the agreed two-minute wait; Oded kept the timing note." (in "finish-together" w.story) "Deniz held Femi's cup while Oded's cooled, then served both together; Oded kept the timing note." True "The group has not chosen how to serve the two cups."))
(defn time-answer [w] (if (in "check-time" w.story) "For this practice, Femi's cup is ready now and Oded's needs two minutes before the agreed check." "The two cups have not yet been checked for timing."))
(defn service-answer [w] "Deniz manages the public cafe and retains its Tea Tray sorting scoop; the two cups use separate offered pieces.")
(setv story-type
 (connected-story "Two Cups and a Short Wait" cafe.id
 "At Cross Piece Cafe, Deniz has prepared a cup for their neighbor Femi and one for Oded. Femi's cup is ready; Oded wants his to cool for two minutes before a check. Deniz can serve Femi now and return with Oded's cup, or hold both and serve together after the wait."
 "Compare the timing and choose how Deniz will serve the two cups."
 {"finish-apart" #("finish-apart" "Femi receives his cup first, then Oded receives his.") "finish-together" #("finish-together" "Deniz serves the two cups together after the wait.")}
 #((Beat "ask-deniz" "ask-deniz" deniz.id
    "Deniz sets two cups on a separate serving tray at Cross Piece Cafe. ‘Femi's is ready to serve. Oded wants his to cool for two minutes, then we will check it with him,’ they say. ‘I can bring Femi's cup now and return for the other, or hold both and bring them together.’ Deniz keeps the cafe's Tea Tray sorting scoop in its own place."
    "Deniz offered separate service or a shared wait for the two cups." :pattern "ask ?thing about the cups" :reveal #(#(serving-tray cafe.id) #(first serving-tray) #(second serving-tray) #(note cafe.id)))
   (Beat "ask-femi" "ask-femi" femi.id
    "Femi says he is happy to take his ready cup now but can also wait for Oded. He is Deniz's neighbor and does not want them to assume that means he needs the first cup immediately. Oded asks if they can both see a note of the plan. Femi agrees: a clear order will help Deniz know which cup is ready for whom."
    "Femi accepts either an early cup or waiting for Oded." :pattern "ask ?thing about the ready cup" :after #("ask-deniz"))
   (Beat "ask-oded" "ask-oded" oded.id
    "Oded says he wants to wait two minutes before checking his cup. ‘I can tell you if I want more time,’ he says. Deniz agrees: the two minutes are the first check, not a guarantee that the cup will suit him. Oded asks Deniz to keep his cup apart from Femi's while it waits."
    "Oded requested a two-minute wait and retains the choice to wait longer." :pattern "ask ?thing about his cup" :after #("ask-femi"))
   (Beat "check-time" "check-time" deniz.id
    "Deniz points to Femi's ready cup and then to Oded's waiting cup. They set a two-minute mark for this practice and ask Oded to tell them when he is ready for the check. The two cups are kept apart. A time on the note describes when to check, not proof of how warm the drink is or a promise that Oded must accept it."
    "Deniz checked the ready cup and set two minutes before checking Oded's." :pattern "check the timing with ?thing" :after #("ask-oded"))
   (Beat "try-apart" "try-apart" femi.id
    "Femi points to his cup and practices receiving it before Oded's is ready. Deniz could make one trip now and another after the two-minute check. Oded says he would watch for the second trip and may still ask for more time. Femi leaves his cup on the tray during the rehearsal; no drink has been served yet."
    "Femi rehearsed receiving the ready cup before a later second trip." :pattern "try serving separately with ?thing" :after #("check-time"))
   (Beat "try-together" "try-together" oded.id
    "Oded points to both cups and asks Deniz to wait for the two-minute check before bringing either. Femi agrees that he can wait. Deniz explains that the ready cup will wait too, and the second cup still needs Oded's approval after the time has passed. The rehearsal does not serve either cup or force Oded to accept his."
    "Oded rehearsed waiting so both cups can be brought together after his check." :pattern "try serving together with ?thing" :after #("try-apart"))
   (Beat "compare" "compare" deniz.id
    "Deniz compares the service: two trips let Femi receive his ready cup now, while one later trip lets both cups arrive together. Both plans include the two-minute wait and Oded's check. Femi accepts the wait if chosen, and Oded can ask for more time in either plan. Deniz asks which service to prepare."
    "Deniz compared an early first cup with serving both after the check." :pattern "compare the service plans with ?thing" :after #("try-together"))
   (Beat "agree-note" "agree-note" oded.id
    "Oded draws one mark for the ready cup and a second mark after the two-minute check. Femi asks him to show which is his. He points to the first mark. Deniz will write the chosen service order on the note and keep the cups apart until Oded says his is ready. The note records a plan, not an exact measure of warmth."
    "Oded marked the ready cup and the later check without claiming a measure of warmth." :pattern "agree the timing note with ?thing" :after #("compare") :reveal #(#(note oded.id)))
   (Beat "choose-apart" "choose-apart" deniz.id
    "You choose separate service. Deniz gives the ready cup to Femi now and keeps Oded's cup on the serving tray. Oded marks the first service on the note and waits for the two-minute check. Femi accepts his cup; he does not take Oded's."
    "Deniz served Femi's ready cup and kept Oded's for the timed check." :pattern "choose separate service with ?thing" :after #("agree-note") :group "plan" :reveal #(#(first femi.id)))
   (Beat "finish-apart" "finish-apart" oded.id
    "After the two-minute wait, Deniz checks with Oded. He says his cup is ready, so Deniz brings it to him on the second trip. Oded marks the later service on his note. Femi already has his cup. The group has served both without treating the two-minute mark as a command to drink."
    "Femi received his cup first and Oded accepted his after the wait and check." :pattern "finish the separate service with ?thing" :after #("choose-apart") :group "ending" :reveal #(#(second oded.id)))
   (Beat "choose-together" "choose-together" deniz.id
    "You choose to serve together. Femi agrees to leave his ready cup on the serving tray while Oded's waits. Oded marks the shared wait on his note. Deniz keeps the cups apart and will ask Oded after two minutes whether he wants his cup yet."
    "Deniz held both cups while Oded waited for the two-minute check." :pattern "choose service together with ?thing" :after #("agree-note") :group "plan")
   (Beat "finish-together" "finish-together" oded.id
    "After the two-minute wait, Deniz checks with Oded. He says his cup is ready, and Femi says he is still happy to receive his. Deniz brings both cups together. Oded notes the shared service. The ready cup waited, and neither person had to accept a cup before agreeing."
    "Deniz served both cups together after the wait and Oded's check." :pattern "finish the shared service with ?thing" :after #("choose-together") :group "ending" :reveal #(#(first femi.id) #(second oded.id)))
   (Beat "ask-neighbor" "ask-neighbor" femi.id
    "Femi says Deniz is his neighbor, but he does not expect an early cup just because they know each other. He can receive the ready cup now or wait beside Oded. Deniz thanks him for saying so instead of having them guess. The choice will change the order of service, not whether either person may say no to a cup."
    "Femi told his neighbor Deniz he accepts either service order." :pattern "ask ?thing about waiting with oded" :after #("ask-femi"))
   (Beat "ask-check" "ask-check" oded.id
    "Oded explains that after two minutes he wants Deniz to ask whether he is ready. He may say yes or ask for more time. Deniz agrees not to treat the timer as a measure of what suits him. For this practice the later ending will happen only after Oded says he is ready."
    "Oded can ask for more time after the first two-minute check." :pattern "ask ?thing about the later check" :after #("ask-oded"))
   (Beat "ask-identify" "ask-identify" deniz.id
    "Deniz points to the ready cup and names Femi, then points to the waiting cup and names Oded. Oded asks if they could switch cups by accident while waiting. Deniz keeps them in separate places on the serving tray and will name each person before handing over a cup. The cafe's sorting scoop is not used for either drink."
    "Deniz kept the two cups separate and named their intended people." :pattern "ask ?thing about telling the cups apart" :after #("check-time"))
   (Beat "ask-two" "ask-two" oded.id
    "Oded points to two marks on the note and counts them. Deniz says they show two minutes before a check in this practice, not two cups already served. Oded agrees to wait for the check and then tell Deniz whether he wants the cup. Femi's cup is ready independently of that wait."
    "Oded distinguished two minutes before a check from two cups already served." :pattern "ask ?thing about two minutes" :after #("check-time"))
   (Beat "ask-first" "ask-first" femi.id
    "Femi practices accepting the ready cup first and then leaving room for Deniz to return to Oded. He says he will not take the second cup because he knows it is waiting for Oded's check. Deniz agrees to make two trips if this plan is chosen. The rehearsal ends with both cups still on the tray."
    "Femi practiced the early service without taking Oded's waiting cup." :pattern "ask ?thing about receiving first" :after #("try-apart"))
   (Beat "ask-wait" "ask-wait" femi.id
    "Femi says he can wait while Oded's cup is checked. Deniz asks if the ready cup will remain exactly as warm. Femi says it may cool during the wait, and he accepts that for this practice. They do not claim the two cups will be identical when served together."
    "Femi accepted that his ready cup may cool while waiting." :pattern "ask ?thing about the shared wait" :after #("try-together"))
   (Beat "ask-trips" "ask-trips" deniz.id
    "Deniz traces the two service paths with a finger: one trip now and one later, or a single trip after the check. They ask whether one trip means less attention to Oded. Oded says he still wants the same question after two minutes. Deniz agrees that the number of trips does not remove the check."
    "Deniz compared two trips with one later trip while retaining Oded's check." :pattern "ask ?thing about the trips" :after #("compare"))
   (Beat "ask-more" "ask-more" oded.id
    "Oded practices saying ‘more time’ when Deniz asks about his cup. Deniz leaves it on the tray. Oded then says he is ready and Deniz points to the second mark. The practice shows he can change the wait; the final scene will report what he actually says at the check."
    "Oded practiced asking for more time before accepting his cup." :pattern "ask ?thing about more time" :after #("compare"))
   (Beat "ask-note" "ask-note" oded.id
    "Oded shows the note to Femi. The first mark names Femi's ready cup; the second is the later check for Oded. Deniz asks him to add the chosen service plan only after the visitor decides. Oded agrees, leaving the note with room to distinguish a first trip from a shared later trip."
    "Oded will record the chosen service order after the choice." :pattern "ask ?thing about the timing note" :after #("agree-note"))
   (Beat "ask-service" "ask-service" deniz.id
    "Deniz says the cafe can hold a ready cup briefly or make a second trip. They will ask both people before serving rather than assume a neighbor's preference or a child's comfort. The Tea Tray scoop stays in its cafe place; the separate serving tray carries these cups."
    "Deniz explained the cafe's two service options and kept the scoop separate." :pattern "ask ?thing about cafe service" :after #("agree-note"))
   (Beat "ask-change" "ask-change" femi.id
    "Femi asks what happens if he changes his mind while waiting. Deniz says he can ask for his ready cup, and they will tell Oded if the order changes. Oded also can ask for more time. They will change the note to match the actual service instead of pretending the first plan happened unchanged."
    "Femi and Oded can tell Deniz if their timing preference changes." :pattern "ask ?thing about changing the plan" :after #("agree-note"))
   (Beat "ask-choice" "ask-choice" oded.id
    "Oded names both plans: Femi receives his cup first and Oded receives his after the check, or both wait and receive their cups together. Femi agrees either works for him. Deniz will ask Oded at the check in both plans. Oded invites the visitor to choose how the cafe will serve them today."
    "Oded and Femi accepted either service order with the same later check." :pattern "ask ?thing which service to choose" :after #("agree-note"))
   (Beat "ask-scoop" "ask-scoop" deniz.id
    "You ask whether the Tea Tray sorting scoop can be used to carry the cups. Deniz says it belongs with the cafe's Tea Tray and is not the serving tray they brought out. They can shift it as the person managing the cafe, but it stays in its place for this task. The two cups and the separate serving tray are enough."
    "Deniz retained the cafe's Tea Tray scoop and used a separate serving tray." :pattern "ask ?thing about the tea scoop" :after #("ask-deniz")))
 :rooms [cafe.id tray.id street.id] :cast {deniz.id cafe.id femi.id cafe.id oded.id cafe.id}
 :props {scoop.id None serving-tray None first None second None note None}
 :local {serving-tray (Entity "feature" "the separate serving tray" #("serving tray") "Deniz sets the two cups here while waiting to serve them.")
         first (Entity "feature" "Femi's ready cup" #("femi cup" "first cup") "A cup Femi is ready to receive.")
         second (Entity "feature" "Oded's waiting cup" #("oded cup" "second cup") "A cup Oded wants to check after two minutes.")
         note (Entity "feature" "Oded's timing note" #("note") "A note distinguishing the ready cup from the later check.")}
 :fixtures [scoop.id serving-tray first second note] :open-holders {serving-tray "on"}
 :aliases {deniz.id #("deniz") femi.id #("femi") oded.id #("oded")}
 :answers {"how were the cups served" result-answer "what was the timing" time-answer "who keeps the tea scoop" service-answer
           "where is femi's cup" (fn [w] (at-item w first)) "where is oded's cup" (fn [w] (at-item w second))} :village village))
(setv entry-room cafe.id anchor-facts #("cross-piece-cafe" "cross-piece-cafe-tea-tray" "cross-piece-cafe-tea-tray-sorting-scoop" "deniz-lowe" "oded-lowe" "femi-blake" "cross-piece")
 walkthroughs {"finish-apart" #("ask deniz about the cups" "ask femi about the ready cup" "ask oded about his cup" "check the timing with deniz" "try serving separately with femi" "try serving together with oded" "compare the service plans with deniz" "agree the timing note with oded" "choose separate service with deniz" "finish the separate service with oded") "finish-together" #("ask deniz about the cups" "ask femi about the ready cup" "ask oded about his cup" "check the timing with deniz" "try serving separately with femi" "try serving together with oded" "compare the service plans with deniz" "agree the timing note with oded" "choose service together with deniz" "finish the shared service with oded")})
(setv optional-walkthroughs {"finish-apart" #("ask deniz about the cups" "ask deniz about the tea scoop" "ask femi about the ready cup" "ask femi about waiting with oded" "ask oded about his cup" "ask oded about the later check" "check the timing with deniz" "ask deniz about telling the cups apart" "ask oded about two minutes" "try serving separately with femi" "ask femi about receiving first" "try serving together with oded" "ask femi about the shared wait" "compare the service plans with deniz" "ask deniz about the trips" "ask oded about more time" "agree the timing note with oded" "ask oded about the timing note" "ask deniz about cafe service" "ask femi about changing the plan" "ask oded which service to choose" "choose separate service with deniz" "finish the separate service with oded")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
