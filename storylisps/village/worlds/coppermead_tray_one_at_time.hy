"A real empty-cup check changes a cafe service request."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) cafe (v.fact "bell-green-cafe") road (v.one cafe.id "street") tray (v.fact "bell-green-cafe-kit-tray") ravi (v.one cafe.id "stewards") zaki (v.fact "zaki-ames") mira (v.fact "mira-kaur") nila (v.fact "nila-kaur") counter "tray-once-counter" table "tray-once-table" hook "tray-once-hook" rest "tray-once-rest" trial "tray-once-trial" left "tray-once-left" middle "tray-once-middle" edge "tray-once-edge" cup-a "tray-once-mira-cup" cup-b "tray-once-nila-cup" water-a "tray-once-mira-water" water-b "tray-once-nila-water" note-a "tray-once-two-note" note-b "tray-once-counter-note")
(assert (= "public" (get cafe.fields "access")))
(assert (cafe.allowed? "manage" ravi.id))
(assert (in zaki.id (cafe.targets "workers")))
(assert (= cafe.id (tray.one "owner")))
(assert (= cafe.id (tray.one "kept-at")))
(assert (= #(cafe.id "hook") (v.initial-placement tray.id)))
(assert (tray.allowed? "shift" ravi.id))
(assert (tray.allowed? "lend" ravi.id))
(assert (not (tray.allowed? "take" zaki.id)))
(assert (in mira.id (ravi.targets "child")))
(assert (in nila.id (ravi.targets "child")))
(defn trial-answer [w]
 (cond (in "check-slide" w.story) "During one gentle empty-cup stop, Nila's cup moved to the tray edge; Mira's stayed at its starting place." (in "stop-trial" w.story) "The empty cups have stopped: Nila's cup is at the edge and Mira's is at its starting place; Zaki has not yet pointed out the positions." (in "load-trial" w.story) "Both empty cups are on the tray; Ravi has not yet tried the stop." True "The empty cups have not yet been checked on the tray."))
(defn request-answer [w]
 (cond (in "choose-two" w.story) "Mira and Nila agreed to two separate tray trips, one cup at a time." (in "choose-counter" w.story) "Mira agreed to a tray trip for her cup; Nila chose to collect her own cup at the counter." (in "change-request" w.story) "Nila changed her mind about a single trip with both cups after seeing the empty-cup slide. No final service plan is agreed yet." (in "check-slide" w.story) "Nila first agreed to one trip; her empty cup moved to the edge in the checked stop. She has not yet answered again." (in "stop-trial" w.story) "Nila first agreed to one trip; the empty stop happened and Zaki has not yet pointed out the positions." (in "ask-nila" w.story) "Nila first agreed with Mira's request for both cups in one trip if the check works." (in "ask-mira" w.story) "Mira requested one trip; Nila has not yet answered." True "The sisters have not yet made a service request."))
(defn cup-answer [w]
 (cond (and (= (.get w.positions cup-a) table) (= (.get w.positions cup-b) table)) "Both actual cups of water are at the table." (and (= (.get w.positions cup-a) table) (= (.get w.positions cup-b) nila.id)) "Mira's cup is at the table, and Nila has collected her own cup at the counter." (and (= (.get w.positions cup-a) table) (= (.get w.positions cup-b) counter)) "Mira's cup is at the table; Nila's cup remains at the counter." (and (= (.get w.positions water-a) cup-a) (= (.get w.positions water-b) cup-b)) "Zaki has filled the two separate cups; their final service is not yet complete." True "The two cups have not yet been filled for this service."))
(defn tray-answer [w]
 (cond (= (.get w.positions tray.id) hook) "The cafe's original tray is at its hook." (= (.get w.positions tray.id) table) "The cafe's original tray is at the table." (= (.get w.positions tray.id) counter) "The cafe's original tray is at the counter." (= (.get w.positions tray.id) trial) "The cafe's original tray is at the empty-cup test place." (= (.get w.positions tray.id) rest) "The cafe's original tray is at the separate rest." (= (.get w.positions tray.id) cafe.id) "The cafe's original tray is at Bell Green Cafe." True "The tray has not been set out."))
(setv base (connected-story "One Cup, Then the Next" road.id
 "At Bell Green Cafe, Mira and Nila first ask Ravi to bring two cups of water together on the cafe tray. Ravi checks the actual tray with empty cups while Zaki watches. The sisters can change their request after seeing what happens, then agree either to two separate trips or to Nila collecting her cup at the counter."
 "Check the empty cups, listen when the request changes, and carry out the agreed service."
 {"finish-two" #("finish-two" "Ravi brings both cups in separate tray trips.") "finish-counter" #("finish-counter" "Ravi brings Mira's cup and Nila collects her own at the counter.")}
 #(
 (Beat "ask-ravi" "ask-ravi" ravi.id
 "Ravi looks after the public Bell Green Cafe on Copper Way. The small green wooden tray belongs to the cafe and is normally kept on its hook. He may shift or lend it; he has not offered it to the visitor. His children Mira and Nila have asked for water, and Zaki, who works at the cafe, can fill their two separate cups once the group agrees on service."
 "Ravi identifies the cafe's tray and the two water requests." :pattern "ask ?thing about the tray")
 (Beat "ask-mira" "ask-mira" mira.id
 "Mira says she would like Ravi to bring her cup and Nila's cup to their table together on one trip. ‘Then we can both start at once,’ she says. Nila has not yet answered. Ravi says he can check the small tray with empty cups before carrying water; an empty trial will not claim the same result for every load."
 "Mira requests one trip with both cups if the check works." :after #("ask-ravi") :pattern "ask ?thing about the cups")
 (Beat "ask-nila" "ask-nila" nila.id
 "Nila says she would also like both cups brought together if the actual tray works for them. ‘Let's see the empty cups first,’ she adds. She reserves the right to change her mind after the check. Zaki agrees to wait before filling either cup, and Ravi says Nila's answer matters as much as Mira's."
 "Nila first agrees to one trip if the empty-cup check works." :after #("ask-mira") :pattern "ask ?thing about the first request")
 (Beat "ask-zaki" "ask-zaki" zaki.id
 "Zaki works at the cafe and can prepare two cups of water. He suggests setting each empty cup in its own place on the actual tray, then watching a short start and stop. ‘I'll look at the cup edges while Ravi moves the tray,’ he says. Ravi will handle the cafe's tray himself; Zaki and the visitor have not been given it to take."
 "Zaki proposes watching the actual empty cups while Ravi handles the tray." :after #("ask-nila") :pattern "ask ?thing about the check")
 (Beat "enter" "enter" ravi.id
 "Ravi brings everyone into the public cafe. He leaves the cafe's actual green tray at its hook for the moment. Zaki puts two distinct empty cups at the counter: one for Mira and one for Nila. A small test place, tray rest and the sisters' table are clear. No water has been poured and neither cup is on the tray yet."
 "The original tray and the two empty cups are set out for a check." :after #("ask-zaki") :pattern "prepare the cafe check with ?thing" :reveal #(#(ravi.id cafe.id) #(zaki.id cafe.id) #(mira.id cafe.id) #(nila.id cafe.id) #(counter cafe.id) #(table cafe.id) #(hook cafe.id) #(rest cafe.id) #(trial cafe.id) #(tray.id hook) #(left tray.id) #(middle tray.id) #(edge tray.id) #(cup-a counter) #(cup-b counter)))
 (Beat "inspect-tray" "inspect-tray" ravi.id
 "Ravi points to the actual small tray on its hook. He shows the flat surface and its edge without moving the cups. Ravi says he will move it for the test and put it back when the agreed service is finished."
 "Ravi will handle and return the cafe's original tray." :after #("enter") :pattern "inspect the cafe tray with ?thing")
 (Beat "inspect-cups" "inspect-cups" zaki.id
 "Zaki points out the two empty cups at the counter. Mira's and Nila's are separate, so the group can see whether either changes place during the trial. Nila asks him to wait to fill them until she has seen the test. He agrees; the cups contain no water for this job yet."
 "The two distinct cups are empty before the tray trial." :after #("inspect-tray") :pattern "inspect the empty cups with ?thing")
 (Beat "load-trial" "load-trial" ravi.id
 "Ravi takes the cafe tray from its hook and sets it at the test place. He places Mira's empty cup at the left trial position and Nila's empty cup at the middle position. Both actual cups are on the actual tray, and neither has been moved through the stop yet. Zaki asks everyone to look at the starting positions before Ravi moves."
 "Both empty cups are on their starting places on the tray." :after #("inspect-cups") :pattern "set the empty cups on the tray with ?thing" :reveal #(#(tray.id trial) #(cup-a left) #(cup-b middle)))
 (Beat "stop-trial" "stop-trial" ravi.id
 "Ravi carries the tray a short distance at the test place and stops gently. Zaki watches the actual empty cups. Nila's cup shifts toward the tray edge while Mira's remains at its starting place. Ravi stops the tray and leaves it still. Nobody has filled the cups; the group can inspect both positions before deciding what the movement means."
 "During the empty test, Nila's cup moved to the edge of the stopped tray." :after #("load-trial") :pattern "try the gentle tray stop with ?thing" :reveal #(#(cup-b edge)))
 (Beat "check-slide" "check-slide" zaki.id
 "Zaki points first to the actual cup at the edge, then to the other cup still at its left starting place. Nila confirms that it was her empty cup that moved. Ravi says this shows one gentle empty-cup stop with this arrangement; it does not prove what every tray or filled cup will do. Neither cup fell or contained water."
 "The actual empty Nila cup shifted to the tray edge in this stop." :after #("stop-trial") :pattern "check the stopped cups with ?thing")
 (Beat "clear-trial" "clear-trial" ravi.id
 "Ravi returns both empty cups from the tray to their separate places at the counter. He sets the original cafe tray on the nearby rest. Zaki has not filled either cup. Mira asks Nila what she wants after seeing the slide, and Nila asks for a moment to decide before anyone promises a trip."
 "The cups are back at the counter and the trial tray is at rest." :after #("check-slide") :pattern "clear the cup trial with ?thing" :reveal #(#(cup-a counter) #(cup-b counter) #(tray.id rest)))
 (Beat "change-request" "change-request" nila.id
 "Nila says, ‘I wanted both cups together, but seeing mine move changes my mind. Please don't carry both at once for us.’ Mira says she still wants her own cup at the table and is willing to wait while Nila chooses how to receive hers. Ravi agrees to set aside the original one-trip request. No water has been poured and no service has happened yet."
 "Nila withdraws her initial request for both cups on one tray trip." :after #("clear-trial") :pattern "hear the changed request from ?thing")
 (Beat "offer-plans" "offer-plans" zaki.id
 "Zaki offers two plans that respect Nila's changed request. Ravi can carry one cup to the table, return with the empty tray, then carry the other. Or Ravi can carry Mira's cup while Nila collects her own at the counter. ‘Either way I will fill the cups only after you choose,’ he says. Nila accepts either plan; Mira agrees her cup can go first."
 "Zaki offers two trips or Nila's counter collection." :after #("change-request") :pattern "ask ?thing about the service plans")
 (Beat "check-return" "check-return" ravi.id
 "Ravi points from the counter to the table and back to the tray hook. He can return the tray empty between trips and again after service. Nila checks the counter place where her own cup could wait if she chooses to collect it. Zaki says the next person expects the tray on its hook."
 "The group identifies the counter, table and tray return place." :after #("offer-plans") :pattern "check the tray route with ?thing")
 (Beat "discuss" "discuss" nila.id
 "Nila repeats the choice: two separate tray trips would bring both cups to the table; counter collection would let her take her own cup there while Ravi brings Mira's. Mira says she is happy with either, as long as they do not return to the two-cup trip Nila just declined. Ravi and Zaki agree to wait for Nila's choice."
 "Nila can choose either plan, and both respect her changed request." :after #("check-return") :pattern "discuss the final request with ?thing")
 (Beat "choose-two" "choose-two" nila.id
 "Nila chooses two separate tray trips and asks Ravi to bring Mira's cup first. Mira agrees to wait while he returns for the second. Ravi agrees to return the empty tray between trips. Zaki has not yet filled either cup; both are still at the counter."
 "Nila and Mira agree to two separate trips, starting with Mira's cup." :after #("discuss") :group "choice" :pattern "choose two tray trips with ?thing")
 (Beat "fill-two" "fill-two" zaki.id
 "Zaki fills the two distinct cups with water at the counter. Mira's and Nila's cups remain separate there, and the original tray is still at its rest. No cup has been delivered yet. Mira waits at the table and Nila agrees to wait for the second trip."
 "Both cups are filled at the counter before the first trip." :after #("choose-two") :pattern "fill the two cups for trips with ?thing" :reveal #( #(mira.id table) #(nila.id table) #(water-a cup-a) #(water-b cup-b)))
 (Beat "load-first-two" "load-first-two" ravi.id
 "Ravi places only Mira's actual filled cup on the cafe tray and brings the tray to the table. Nila's filled cup remains at the counter. The tray and Mira's cup stay together at the table for inspection before Ravi sets her cup down."
 "Mira's cup and the tray reached the table; Nila's cup stays at the counter." :after #("fill-two") :pattern "bring the first cup for two trips with ?thing" :reveal #(#(tray.id table) #(cup-a left)))
 (Beat "unload-first-two" "unload-first-two" ravi.id
 "Ravi lifts Mira's cup from the tray and sets it on the table. He brings the now-empty original tray back to the counter. Nila's cup still waits there, untouched by this trip."
 "Mira's cup is on the table and the empty tray is back at the counter." :after #("load-first-two") :pattern "set the first cup for two trips with ?thing" :reveal #(#(cup-a table) #(tray.id counter)))
 (Beat "load-second" "load-second" ravi.id
 "Ravi places only Nila's filled cup on the original tray and carries it to the table. Mira's cup remains where he set it. The actual tray and Nila's cup pause at the table while Nila checks that this is the second separate trip. Zaki stays at the counter."
 "Nila's cup reached the table on the second separate trip." :after #("unload-first-two") :pattern "bring the second cup with ?thing" :reveal #(#(cup-b left) #(tray.id table)))
 (Beat "unload-second" "unload-second" ravi.id
 "Ravi sets Nila's cup beside Mira's cup on the table. He returns the empty original tray to its hook at the cafe. Both cups remain on the table with their own water. Nila thanks Mira for waiting."
 "Both cups are at the table and the cafe tray is back at its hook." :after #("load-second") :pattern "set the second cup with ?thing" :reveal #(#(cup-b table) #(tray.id hook)))
 (Beat "finish-two" "finish-two" zaki.id
 "Zaki writes ONE CUP PER TRIP; BOTH AT TABLE on a note beside the counter. Mira and Nila read it and agree it describes the completed service. The actual cups remain at the table, and Ravi's cafe tray remains at its hook. Zaki says the trial used these cups."
 "Both agreed tray trips are complete and the original tray is returned." :after #("unload-second") :pattern "finish the two tray trips with ?thing" :reveal #(#(note-a counter)))
 (Beat "choose-counter" "choose-counter" nila.id
 "Nila chooses to collect her own cup at the counter while Ravi brings Mira's by tray. Mira agrees to receive hers first, and Ravi accepts that he will not carry both cups at once. Zaki has not yet filled either cup. Nila will tell him when she reaches the counter."
 "Nila chooses counter collection and Mira agrees to a single-cup trip." :after #("discuss") :group "choice" :pattern "choose counter collection with ?thing")
 (Beat "fill-counter" "fill-counter" zaki.id
 "Zaki fills the two distinct cups with water at the counter. He leaves Nila's cup there for her collection and tells her it is ready. Mira's cup remains beside it until Ravi loads the tray. Nila has not yet collected her cup."
 "Both cups are filled at the counter; Nila has not collected hers." :after #("choose-counter") :pattern "fill the two cups for collection with ?thing" :reveal #( #(mira.id table) #(nila.id table) #(water-a cup-a) #(water-b cup-b)))
 (Beat "bring-counter" "bring-counter" ravi.id
 "Ravi puts only Mira's actual filled cup on the cafe tray and carries it to the table. Nila's cup remains at the counter. Mira checks the tray with her cup and confirms that Nila's cup is not on it."
 "Mira's cup and the tray reached the table alone." :after #("fill-counter") :pattern "bring mira cup for collection with ?thing" :reveal #(#(tray.id table) #(cup-a left)))
 (Beat "set-counter" "set-counter" ravi.id
 "Ravi sets Mira's cup on the table and returns the empty original tray to its hook. Nila's filled cup is still at the counter, and she has not yet taken it. The group can inspect both cups before Nila moves."
 "Mira's cup is at the table, the tray is returned, and Nila's cup waits." :after #("bring-counter") :pattern "set mira cup and return tray with ?thing" :reveal #(#(cup-a table) #(tray.id hook)))
 (Beat "collect-counter" "collect-counter" nila.id
 "Nila walks to the counter and tells Zaki she is ready. Zaki points to her own cup. She picks it up herself and thanks him; Mira's cup stays at the table and the original tray stays on its hook."
 "Nila collected her own cup from the counter." :after #("set-counter") :pattern "collect your cup at the counter with ?thing" :reveal #(#(nila.id counter) #(cup-b nila.id)))
 (Beat "finish-counter" "finish-counter" zaki.id
 "Zaki writes MIRA AT TABLE; NILA COLLECTED AT COUNTER on a note at the counter. Both sisters agree it matches what happened. Mira's cup stays at the table, Nila has her own cup, and the actual cafe tray remains at its hook."
 "The different service duties are complete and the tray is returned." :after #("collect-counter") :pattern "finish the counter collection with ?thing" :reveal #(#(note-b counter)))
 (Beat "ask-first-late" "ask-first-late" mira.id
 "Mira recalls asking Ravi to bring both cups together in one trip. Nila first agreed if the empty-cup check worked, then changed her mind after seeing her own cup move to the tray edge. ‘I wanted us to start together, but I can wait for a different plan,’ Mira says."
 "Mira recalls the original request and Nila's change of mind." :after #("discuss") :pattern "ask ?thing about the original request")
 (Beat "ask-trial-late" "ask-trial-late" zaki.id
 "Zaki recalls watching the actual empty cups during Ravi's gentle stop. Nila's cup moved toward the edge; Mira's remained at its starting place. Neither cup fell or contained water in that trial. ‘We saw one movement with this arrangement,’ he says. ‘The filled service came later, after the sisters chose a new plan.’"
 "Zaki recalls the observed empty-cup movement." :after #("discuss") :pattern "ask ?thing about the empty trial")
 (Beat "ask-owner-late" "ask-owner-late" ravi.id
 "Ravi says the small green wooden tray belongs to Bell Green Cafe and normally stays on its hook. He may shift or lend it, but did not offer it to Zaki or the visitor to take. He is responsible for returning the original for shared cafe use."
 "Ravi describes ownership and responsibility for the cafe tray." :after #("discuss") :pattern "ask ?thing about tray ownership")
 (Beat "ask-change-late" "ask-change-late" nila.id
 "Nila remembers agreeing to both cups on one trip. After she saw her empty cup move to the edge, she asked Ravi not to carry both together for them. Mira heard and agreed to discuss another plan. ‘Changing my request was allowed,’ Nila says."
 "Nila recalls changing her first request after the observed slide." :after #("discuss") :pattern "ask ?thing about changing the request")
 ) :rooms [road.id cafe.id] :cast {ravi.id road.id zaki.id road.id mira.id road.id nila.id road.id}
 :props {tray.id cafe.id counter None table None hook None rest None trial None left None middle None edge None cup-a None cup-b None water-a None water-b None note-a None note-b None}
 :local {counter (Entity "feature" "cafe service counter" #("counter" "service counter") "The cafe counter where Zaki fills the cups.") table (Entity "feature" "sisters' cafe table" #("table" "cafe table") "The table where Mira receives her cup.") hook (Entity "feature" "cafe tray hook" #("tray hook" "hook") "The cafe's usual hook for the serving tray.") rest (Entity "feature" "tray work rest" #("tray rest" "rest") "A separate rest for the tray between the test and service.") trial (Entity "feature" "empty-cup test place" #("test place") "A clear place for one short empty-cup start and stop.") left (Entity "feature" "left tray place" #("left place") "The first marked position on the actual tray.") middle (Entity "feature" "middle tray place" #("middle place") "The second starting position on the actual tray.") edge (Entity "feature" "tray edge place" #("edge place" "tray edge") "A position at the edge of the tray.") cup-a (Entity "feature" "Mira's cafe cup" #("mira cup" "first cup") "The separate cup prepared for Mira.") cup-b (Entity "feature" "Nila's cafe cup" #("nila cup" "second cup") "The separate cup prepared for Nila.") water-a (Entity "item" "Mira's cup water" #("mira water") "Water prepared in Mira's own cup.") water-b (Entity "item" "Nila's cup water" #("nila water") "Water prepared in Nila's own cup.") note-a (Entity "item" "two trips note" #("trips note") "ONE CUP PER TRIP; BOTH AT TABLE.") note-b (Entity "item" "counter collection note" #("collection note") "MIRA AT TABLE; NILA COLLECTED AT COUNTER.")}
 :fixtures [tray.id counter table hook rest trial left middle edge cup-a cup-b water-a water-b note-a note-b] :open-holders {counter "on" table "on" hook "on" rest "on" trial "on" tray.id "on" left "on" middle "on" edge "on" cup-a "in" cup-b "in"} :aliases {ravi.id #("ravi") zaki.id #("zaki") mira.id #("mira") nila.id #("nila") tray.id #("tray" "cafe tray")} :answers {"trial" trial-answer "request" request-answer "cups" cup-answer "tray" tray-answer "where is the tray" (fn [w] (at-item w tray.id)) "where is nila cup" (fn [w] (at-item w cup-b))} :village v))
(defclass OneAtTime [base]
 (defn here? [self id]
  (if (and (in id #(cup-b water-b)) (= (.get self.positions cup-b) nila.id)) (.here? self nila.id) (.here? (super) id))))
(setv story-type OneAtTime entry-room road.id anchor-facts #("bell-green-cafe-kit-tray" "bell-green-cafe" "copper-way" "ravi-kaur" "zaki-ames" "mira-kaur" "nila-kaur"))
(setv common #("ask ravi about the tray" "ask mira about the cups" "ask nila about the first request" "ask zaki about the check" "prepare the cafe check with ravi" "go to bell green cafe" "inspect the cafe tray with ravi" "inspect the empty cups with zaki" "set the empty cups on the tray with ravi" "try the gentle tray stop with ravi" "check the stopped cups with zaki" "clear the cup trial with ravi" "hear the changed request from nila" "ask zaki about the service plans" "check the tray route with ravi" "discuss the final request with nila"))
(setv walkthroughs {"finish-two" (+ common #("choose two tray trips with nila" "fill the two cups for trips with zaki" "bring the first cup for two trips with ravi" "set the first cup for two trips with ravi" "bring the second cup with ravi" "set the second cup with ravi" "finish the two tray trips with zaki")) "finish-counter" (+ common #("choose counter collection with nila" "fill the two cups for collection with zaki" "bring mira cup for collection with ravi" "set mira cup and return tray with ravi" "collect your cup at the counter with nila" "finish the counter collection with zaki"))})
(setv optional-walkthroughs {"finish-two" (+ common #("ask mira about the original request" "ask zaki about the empty trial" "ask ravi about tray ownership" "ask nila about changing the request" "choose two tray trips with nila" "fill the two cups for trips with zaki" "bring the first cup for two trips with ravi" "set the first cup for two trips with ravi" "bring the second cup with ravi" "set the second cup with ravi" "finish the two tray trips with zaki"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
