"A favor changes when Farah asks Dian."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) farah (v.fact "farah-bakr") dian (v.fact "dian-webb") home (v.fact "primrose-23-low-meadow") dian-home (v.fact "primrose-25-violet-row") road (v.one home.id "street") pad (v.fact "dian-webb-route-pad")
 bag "farah-favor-bag" loop "farah-favor-loop" table "farah-favor-table" check "farah-favor-check" fitted "farah-favor-fitted-note" carry "farah-favor-carry-note" mark "farah-favor-mark" rest "farah-favor-rest")
(assert (in dian.id (farah.targets "neighbor")))
(assert (= home.id (farah.one "home")))
(assert (= dian-home.id (dian.one "home")))
(assert (= "family" (get home.fields "access")))
(assert (= "family" (get dian-home.fields "access")))
(assert (= dian.id (pad.one "owner")))
(assert (pad.allowed? "take" dian.id))
(assert (not (pad.allowed? "take" farah.id)))
(defn need-answer [w] (cond (in "ask-dian" w.story) "Dian wants to carry her own bag; she asks Farah to help make its loose loop usable or carry it only as far as the rest place." True "Farah has not yet asked Dian what help she wants."))
(defn test-answer [w] (cond (in "test-loop" w.story) "Dian tested the separate loop on her actual bag: it stayed attached through a short lift, and she could open it again." (in "check-bag" w.story) "Dian showed the loose bag loop; no replacement has yet been tested." True "Dian has not yet shown the bag or a loop."))
(defn favor-answer [w] (cond (in "finish-loop" w.story) "Dian carries her own bag using the tested separate loop; Farah keeps the old loose loop." (in "finish-carry" w.story) "Farah carries the bag only to the nearby rest place and returns it to Dian there." (in "choose-loop" w.story) "Dian chose the tested loop; the final lift has not yet happened." (in "choose-carry" w.story) "Dian agreed to a short carry; Farah has not yet returned the bag." True "Dian has not yet chosen the help she wants."))
(setv story-type (connected-story "Ask What Would Help" road.id
 "Farah sees her neighbor Dian preparing a bag outside on Low Meadow. Farah thinks Dian might want someone to take it all the way home, but they have not spoken yet. Help Farah ask before acting, then follow Dian's own choice about the bag."
 "Find out what Dian needs, test a practical option, and help the neighbors agree on a limited favor."
 {"finish-loop" #("finish-loop" "Dian carries her own bag using the tested loop.") "finish-carry" #("finish-carry" "Farah carries the bag to the nearby rest place and gives it back to Dian.")}
 #(
 (Beat "ask-farah" "ask-farah" farah.id
 "Farah points to Dian's bag. ‘I was going to offer to carry it all the way to her door,’ she says. ‘But I have not asked whether she wants that, or where she is going.’ Farah knows Dian as a neighbor, not as someone whose plans she can decide. She agrees to ask first and not pick up the bag while they are talking about it."
 "Farah has an idea for a favor but has not yet asked Dian." :pattern "ask ?thing about the favor")
 (Beat "ask-dian" "ask-dian" dian.id
 "Dian thanks Farah for offering, then shakes her head. ‘I am not going straight home, and I would rather carry my own bag. Its small loop has come loose, though. Could you help me find a way to hold it, or carry it just to that nearby rest place while I make it ready?’ Farah repeats the two requests and leaves the bag in Dian's hands. The favor has changed because Dian has explained what would actually help."
 "Dian wants to carry her own bag, with help on the loop or a short carry to the rest place." :after #("ask-farah") :pattern "ask ?thing what would help" :reveal #(#(bag dian.id) #(rest road.id)))
 (Beat "check-bag" "check-bag" dian.id
 "Dian sets her closed bag on a small table and shows Farah its loose loop. One end has come free, so the loop cannot safely hold the bag as it is. Dian keeps the contents closed and asks that nobody pull on the loose end. Farah agrees. Dian says she can carry the bag by its body, but a working loop would leave her other hand free for her route pad."
 "The bag's original loop has come loose; Dian keeps the contents closed." :after #("ask-dian") :pattern "check the bag with ?thing" :reveal #(#(table road.id) #(bag table) #(mark bag)))
 (Beat "ask-pad" "ask-pad" dian.id
 "Dian shows her own route pad, kept at her family home and brought out for this trip. She may take it; Farah may not take it for her. Dian wants it in her hand so she can read her next stop. Farah says she will not look through it or decide the route. The pad stays with Dian while they work on the closed bag."
 "Dian keeps her own route pad and chooses her own route." :after #("check-bag") :pattern "ask ?thing about the route pad" :reveal #(#(pad.id dian.id)))
 (Beat "offer-loop" "offer-loop" farah.id
 "Farah offers a separate spare cloth loop with a fastening at each end. ‘You can try this on the outside of your bag if you want,’ she says. Dian agrees to a test, but not yet to accepting it. The old loose loop stays on the bag until Dian decides what to do; the spare is Farah's and can go back to her if it does not fit."
 "Farah offers a separate loop, and Dian agrees to test it." :after #("ask-pad") :pattern "offer the spare loop with ?thing" :reveal #(#(loop farah.id)))
 (Beat "fit-loop" "fit-loop" dian.id
 "Dian opens the two fastenings and puts the spare loop through the actual attachment points on her bag. Farah steadies the bag only after Dian asks her to. Dian closes both fastenings and checks that they lie flat without catching the bag opening. She has not lifted the bag yet. The bag remains closed on the table, and the old loose end has not been used to support it."
 "Dian fits the spare loop to the actual bag; a lift test remains." :after #("offer-loop") :pattern "fit the loop with ?thing" :reveal #(#(loop bag)))
 (Beat "test-loop" "test-loop" dian.id
 "Dian lifts her own bag a little by the spare loop, holds it briefly over the table, and sets it down. Both fastenings remain closed. She opens one and closes it again, showing she can remove the loop herself. Farah asks whether the short lift proves it would hold every bag. Dian says it proves only that this loop held this bag during this small test."
 "The spare loop held Dian's actual bag through a short lift and can be opened again." :after #("fit-loop") :pattern "test the loop with ?thing" :reveal #(#(check table)))
 (Beat "check-rest" "check-rest" farah.id
 "Farah walks with Dian to the nearby rest place and back, leaving the bag on the table. The way is clear and short enough for Farah to carry the closed bag there if Dian chooses. Dian says that at the rest place she would take it back and decide her own next direction. Farah agrees not to call that a delivery to Dian's home or a promise to carry it farther."
 "The neighbors check a short route to the rest place; Dian would take the bag back there." :after #("test-loop") :pattern "check the short route with ?thing")
 (Beat "discuss-help" "discuss-help" dian.id
 "Dian compares the options. She can accept Farah's spare loop and carry her own bag from here, or ask Farah to carry the bag only to the nearby rest place and return it there. If she chooses the short carry, the tested spare goes back to Farah. Farah says either is a favor she can do; she will not choose the destination or take the bag without Dian's agreement."
 "Dian can choose the tested loop or a short carry to the rest place." :after #("check-rest") :pattern "discuss the help with ?thing")
 (Beat "choose-loop" "choose-loop" dian.id
 "Dian chooses to use the tested spare loop and carry her own bag. Farah gives the loop to her; Dian checks both fastenings once more and keeps it on the bag. She removes the old loose loop and asks Farah to keep it until it can be mended. Farah agrees. The bag remains closed and Dian keeps her route pad."
 "Dian accepts the tested loop on her bag; Farah keeps the old loose loop." :after #("discuss-help") :group "choice" :pattern "choose the loop with ?thing" :reveal #(#(loop bag) #(mark farah.id) #(fitted table)))
 (Beat "finish-loop" "finish-loop" dian.id
 "Dian lifts the actual bag by the fitted loop and carries it herself. She says the loop is comfortable for this start and thanks Farah for asking what she needed. Farah holds the old loose loop for later mending, not the bag or the route pad. Dian decides where to go next; nothing in the favor says she has already reached any destination."
 "Dian holds her bag with the tested loop; Farah holds the old loose loop." :after #("choose-loop") :group "ending" :pattern "finish with the loop with ?thing" :reveal #(#(bag dian.id)))
 (Beat "choose-carry" "choose-carry" dian.id
 "Dian chooses the short carry. She opens and removes the tested spare loop and gives it back to Farah, then asks Farah to carry the closed bag only to the rest place. Farah accepts that limit and lifts the bag by its body, not by the loose original loop. Dian keeps her route pad and walks alongside. The note says where the bag is to be returned, not that it is going home."
 "Farah holds the closed bag for the agreed short carry; the spare loop is hers again." :after #("discuss-help") :group "choice" :pattern "choose the short carry with ?thing" :reveal #(#(loop farah.id) #(bag farah.id) #(carry road.id)))
 (Beat "finish-carry" "finish-carry" farah.id
 "Farah carries the bag to the nearby rest place and gives it back to Dian there. Dian sets it on the rest place and checks the closure. Farah has kept the spare loop, and Dian still has her own route pad. ‘I can take it from here,’ Dian says. Neither neighbor claims the bag has reached Dian's home or that Farah has agreed to carry it farther."
 "Farah returns Dian's bag at the agreed rest place." :after #("choose-carry") :group "ending" :pattern "finish the short carry with ?thing" :reveal #(#(bag rest) #(dian.id rest) #(farah.id rest)))
 (Beat "ask-home" "ask-home" farah.id
 (+ "Farah points toward her own family home at " (get home.fields "address") ". Dian has a different family home at " (get dian-home.fields "address") ". Neither house is open for this street visit. Farah says being neighbors does not give her a right to choose a destination for Dian's bag. They can make and complete the favor outside while both private doors stay closed.")
 "The neighbors' houses stay private and neither determines the bag's destination." :after #("ask-farah") :pattern "ask ?thing about the houses")
 (Beat "ask-original" "ask-original" dian.id
 "Dian points to the loose end of the bag's original loop. She can see that it no longer stays attached at one side, but she has not checked how to mend it. Farah suggests not putting weight on it during today's test. Dian agrees; they will use the bag body or a separate tested loop. The visible loose end is evidence of this fault, not evidence about all of Dian's things."
 "The original loop is loose at one end and will not carry weight during this visit." :after #("check-bag") :pattern "ask ?thing about the loose loop")
 (Beat "ask-boundary" "ask-boundary" farah.id
 "Farah repeats the limit Dian gave: the rest place is nearby, and Dian will take back the bag there. She asks whether Dian wants her to continue toward the family home afterward. Dian says she will decide then and has not asked for that. Farah accepts the answer. A short agreed carry can be useful without becoming an open promise to take over the trip."
 "The possible carry ends at the rest place unless Dian asks for something else later." :after #("ask-dian") :pattern "ask ?thing about the limit")
 (Beat "ask-fastening" "ask-fastening" dian.id
 "Dian opens each fastening of Farah's spare loop before putting it on the bag. She checks that she can close them again without using the loose original end. Farah says she made the spare for her own small bag, so she cannot promise it will fit Dian's. Dian agrees to try the actual attachment points and then lift gently over the table."
 "The spare fastenings on the loop can be opened and must be tested on Dian's bag." :after #("offer-loop") :pattern "ask ?thing about the fastenings")
 (Beat "ask-test" "ask-test" farah.id
 "Farah describes the lift she saw: Dian raised the bag a little, held it briefly, and set it back down. Both fastenings remained closed for that action. Dian then opened and closed one herself. Farah does not claim a long walk has happened or that the loop could hold a different load. They can choose based on this limited, visible test."
 "The lift test covered this bag and a short movement, not a completed trip." :after #("test-loop") :pattern "ask ?thing about the test")
 (Beat "ask-pad-again" "ask-pad-again" dian.id
 "Dian holds her route pad while Farah points to the rest place. She says she will read her own next stop after she has the bag ready. Farah has no permission to take the pad, and does not need to see its pages to help with a loop or a short carry. The bag remains closed, and Dian can change her mind before making a choice."
 "Dian keeps the pad and her route private while choosing help." :after #("check-rest") :pattern "ask ?thing about her route")
 (Beat "ask-choice" "ask-choice" farah.id
 "Farah asks Dian to say what she prefers rather than guessing from the successful loop test. Dian says a good test makes the loop available but does not make it her choice. She could still prefer the short carry and return the spare. Farah agrees to follow whichever plan Dian selects, including the agreed limit on the carry."
 "Dian's choice remains open after the test." :after #("discuss-help") :pattern "ask ?thing about the choice")
 ) :rooms [road.id home.id dian-home.id] :closed [home.id dian-home.id] :cast {farah.id road.id dian.id road.id} :props {pad.id dian-home.id bag None loop None table None check None fitted None carry None mark None rest None}
 :local {bag (Entity "feature" "Dian's closed bag" #("bag") "Dian's closed bag has a loose original loop and two places for a separate loop.") loop (Entity "item" "Farah's spare cloth loop" #("spare loop") "A separate cloth loop with an opening fastening at each end.") table (Entity "feature" "small favor table" #("table") "A place to support the closed bag during a careful test.") check (Entity "item" "loop test note" #("test note") "This loop held this bag through a short lift; Dian could open its fastening.") fitted (Entity "item" "loop agreement note" #("loop note") "Dian accepted the tested spare and carries her own bag.") carry (Entity "item" "short carry note" #("carry note") "Farah will carry the bag to the nearby rest place and return it to Dian.") mark (Entity "item" "old loose loop" #("old loop") "The bag's original loop, loose at one end and kept by Farah for later mending.") rest (Entity "feature" "nearby rest place" #("rest place") "A nearby place where Dian can take back her bag after the short carry.")}
 :fixtures [pad.id bag loop table check fitted carry mark rest] :open-holders {bag "on" table "on" rest "on"} :aliases {farah.id #("farah") dian.id #("dian") pad.id #("route pad")} :answers {"need" need-answer "loop test" test-answer "favor" favor-answer "where is the bag" (fn [w] (at-item w bag)) "where is the spare loop" (fn [w] (at-item w loop)) "where is the route pad" (fn [w] (at-item w pad.id))} :village v))
(setv entry-room road.id anchor-facts #("farah-bakr" "dian-webb" "primrose-23-low-meadow" "primrose-25-violet-row" "dian-webb-route-pad" "low-meadow"))
(setv walkthroughs {"finish-loop" #("ask farah about the favor" "ask dian what would help" "check the bag with dian" "ask dian about the route pad" "offer the spare loop with farah" "fit the loop with dian" "test the loop with dian" "check the short route with farah" "discuss the help with dian" "choose the loop with dian" "finish with the loop with dian") "finish-carry" #("ask farah about the favor" "ask dian what would help" "check the bag with dian" "ask dian about the route pad" "offer the spare loop with farah" "fit the loop with dian" "test the loop with dian" "check the short route with farah" "discuss the help with dian" "choose the short carry with dian" "finish the short carry with farah")})
(setv optional-walkthroughs {"finish-loop" #("ask farah about the favor" "ask farah about the houses" "ask dian what would help" "ask farah about the limit" "check the bag with dian" "ask dian about the loose loop" "ask dian about the route pad" "offer the spare loop with farah" "ask dian about the fastenings" "fit the loop with dian" "test the loop with dian" "ask farah about the test" "check the short route with farah" "ask dian about her route" "discuss the help with dian" "ask farah about the choice" "choose the loop with dian" "finish with the loop with dian")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
