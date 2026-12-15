"Vik and Salma choose how to prepare four coins at the tea stall."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) dish (v.fact "dock-tea-stall-kit-change-dish") stall (v.one dish.id "owner") road (v.one stall.id "street") vik (v.fact "vik-crow") salma (v.fact "salma-saab") zora (v.fact "zora-fay") counter "stall-four-counter" stock "stall-four-stock-tray" cup "stall-four-salma-cup" one "stall-four-coin-one" two "stall-four-coin-two" three "stall-four-coin-three" four "stall-four-coin-four" slip "stall-four-count-slip" marker "stall-four-check-mark")
(assert (= (get stall.fields "access") "public"))
(assert (stall.allowed? "manage" vik.id))
(assert (= (dish.one "owner") stall.id))
(assert (dish.allowed? "shift" vik.id))
(assert (in salma.id (stall.targets "workers")))
(assert (in vik.id (zora.targets "neighbor")))
(setv entry-room road.id anchor-facts #("dock-tea-stall-kit-change-dish" "dock-tea-stall" "dock-end" "vik-crow" "salma-saab" "zora-fay"))
(defn dish-place [w] (at-item w dish.id))
(defn first-count [w] (cond (in "check-two" w.story) "Vik and Salma checked two coins in the change dish and two still on the stock tray." (in "put-second" w.story) "Two coins are in the change dish; the group has not yet checked both groups." (in "put-first" w.story) "One coin is in the change dish and three remain on the stock tray." (in "set-out" w.story) "Four coins are on the stock tray; none has been moved into the dish yet." True "Vik has not yet set out the coins for a check."))
(defn choice [w] (cond (in "choose-together" w.story) "Vik and Salma agreed to keep all four together in the change dish for Vik to manage." (in "choose-split" w.story) "Vik and Salma agreed to prepare two in the dish and two in Salma's separate cup." (in "plans" w.story) "Vik and Salma are choosing one group of four or two separately checked groups." True "Vik and Salma have not yet agreed how to prepare the four coins."))
(defn result [w]
 (cond
  (in "receive-side-coin" w.story) "Salma put the returned coin back in her cup. Two coins are in the dish and two are in her cup."
  (in "lend-side-coin" w.story) "Vik's dish holds two coins. Salma's cup holds one while the other goes to Reem for a short check."
  (in "finish-four" w.story) "Vik checked all four coins together in the change dish; the separate cup remains empty."
  (in "finish-split" w.story) "Vik checked two coins in the dish and Salma checked two in her cup; Salma holds her cup."
  (in "give-cup" w.story) "Salma holds her cup with two coins; Vik has not yet completed the final two-group check."
  (in "put-fourth-together" w.story) "All four coins are in the change dish, but Vik has not yet completed the final count."
  (in "put-fourth-cup" w.story) "Two coins are in the dish and two in Salma's cup, but the final check is not complete."
  (in "put-third-together" w.story) "Three coins are in the dish; the fourth is still on the stock tray."
  (in "put-third-cup" w.story) "Two coins are in the dish and one is in Salma's cup; the fourth is still on the stock tray."
  (in "choose-together" w.story) "Keeping all four together is agreed, but two coins remain in the dish and two on the stock tray."
  (in "choose-split" w.story) "Two groups are agreed, but two coins remain in the dish and two on the stock tray."
  True "Vik and Salma have not completed their chosen preparation."))
(setv loan-note "stall-four-coin-loan"
      coin-detail "One of the two coins Salma checked in her cup. She lent it for a short trial at the Street Scale.")
(setv story-type (connected-story "Four Coins, One Dish" road.id
 "Vik and Salma are preparing four separate small coins at the public Dock Tea Stall. Vik wants a count he can check at a glance; Salma offers to be responsible for two coins at her own place if they split the work. They can keep all four in the stall's change dish or prepare two in the dish and two in Salma's separate cup. The coins are a preparation for later, not a customer's change in this scene."
 "Check the four physical coins, agree who will manage them, and complete the chosen preparation."
 {"together-end" #("four-checked-together" "Vik checks all four coins together in the change dish.") "split-end" #("two-checked-at-each-place" "Vik checks two in the dish and Salma checks two in her cup.")}
 #((Beat "ask-vik" "ask-vik" vik.id
 "On Dock End, Vik says he is preparing four small coins for later at the tea stall. 'I want to know how many are ready,' he says. 'We have not served anyone or paid a customer in this check.' The green change dish belongs to the stall; Vik manages it and will move it himself."
 "Vik wants a clear count of four coins for later." :pattern "ask ?thing about the change dish")
 (Beat "ask-salma" "ask-salma" salma.id
 "Salma works at the stall and offers to be responsible for two coins at her own place if Vik wants to split the preparation. 'I can check my two before using them,' she says. 'Or you can keep all four in the dish if that is easier to count.' Vik says they should inspect what is actually on the tray before deciding."
 "Salma offered to manage two coins if they split the work." :after #("ask-vik") :pattern "ask ?thing about the coins")
 (Beat "ask-zora" "ask-zora" zora.id
 "Zora says she is not buying anything during this check. She offers to watch the coins move so Vik and Salma can ask her what she saw. 'I won't take one or say a customer has paid,' she says. Vik thanks his neighbor and invites the group to the public stall counter."
 "Zora will watch the preparation without taking a coin." :after #("ask-salma") :pattern "ask ?thing about watching")
 (Beat "visit" "visit" vik.id
 "Vik welcomes Salma, Zora and you into the public tea stall. He says he will bring the stall's change dish from its hook to a clear counter. The serving path remains open. Salma brings a separate empty cup for the possible split; neither the dish nor the cup has been counted yet."
 "Vik brought the change dish to the public counter." :after #("ask-zora") :reveal #(#(vik.id stall.id) #(salma.id stall.id) #(zora.id stall.id) #(cup salma.id)) :pattern "visit the change counter with ?thing")
 (Beat "set-out" "set-out" vik.id
 "Vik sets the green change dish on the counter and puts four separate small coins on a stock tray beside it. Salma sets her empty cup nearby. Each coin is visible; the dish and cup are empty. Vik asks the group to move and count the coins one at a time, without treating a count as a sale."
 "Vik set out the empty dish, four coins and Salma's empty cup." :after #("visit") :reveal #(#(counter stall.id) #(stock counter) #(dish.id counter) #(cup counter) #(one stock) #(two stock) #(three stock) #(four stock)) :pattern "set out the four coins with ?thing")
 (Beat "check-start" "check-start" salma.id
 "Salma points to each of the four coins on the stock tray. Zora sees that the change dish and Salma's separate cup are empty. Vik says this is a starting check only: none of the coins has yet been moved into either holder."
 "Salma and Zora checked the four coins before moving them." :after #("set-out") :pattern "check the starting coins with ?thing")
 (Beat "put-first" "put-first" vik.id
 "Vik moves the first coin from the stock tray into the green change dish. The other three remain on the stock tray. He leaves the coin in the dish for Salma and the visitor to inspect before moving the next one."
 "Vik placed one coin in the change dish." :after #("check-start") :reveal #(#(one dish.id)) :pattern "place the first coin with ?thing")
 (Beat "put-second" "put-second" vik.id
 "Vik moves the second coin from the stock tray into the dish beside the first. Two coins remain on the stock tray, and Salma's cup is still empty. No one has chosen the final arrangement yet."
 "Vik placed a second coin in the change dish." :after #("put-first") :reveal #(#(two dish.id)) :pattern "place the second coin with ?thing")
 (Beat "check-two" "check-two" salma.id
 "Salma points to the two coins in the dish, then the two still on the stock tray. Zora agrees that each group has two. Vik says the groups together account for the four small coins they started with; the empty cup does not add a coin. They have not yet chosen where the remaining two will go."
 "Salma checked two in the dish and two on the stock tray." :after #("put-second") :pattern "check the two groups with ?thing")
 (Beat "plans" "plans" vik.id
 "Vik offers two plans. He can move both remaining coins into the change dish and manage all four together. Or Salma can move those two into her separate cup and be responsible for checking her two, while Vik manages the two in the dish. Salma says either works if both groups are checked and clearly kept apart."
 "Vik and Salma compared one group with two jobs." :after #("check-two") :pattern "discuss the coin plans with ?thing")
 (Beat "choose-together" "choose-together" salma.id
 "Salma agrees that Vik can manage all four together in the change dish. Vik agrees to move and count the two remaining coins himself. Two are still in the dish and two are still on the stock tray; choosing this plan has not moved them yet."
 "Vik and Salma chose one group of four." :after #("plans") :group "choice" :pattern "choose to keep the coins together with ?thing")
 (Beat "put-third-together" "put-third-together" vik.id
 "Vik moves the third coin from the stock tray into the change dish. Three coins are now in the dish and the fourth remains on the tray. Salma watches the separate fourth coin so it cannot be mistaken for one already moved."
 "Vik put the third coin in the dish." :after #("choose-together") :reveal #(#(three dish.id)) :pattern "place the third coin in the dish with ?thing")
 (Beat "put-fourth-together" "put-fourth-together" vik.id
 "Vik moves the fourth coin from the stock tray into the dish. The tray is now clear of these four coins. Zora sees all four in the dish; Vik has not yet completed the final count or written a result."
 "Vik put the fourth coin in the dish." :after #("put-third-together") :reveal #(#(four dish.id)) :pattern "place the fourth coin in the dish with ?thing")
 (Beat "finish-four" "finish-four" vik.id
 "Vik points to each coin in the dish and counts four. Salma confirms she can see the same four. Vik writes 'four together' on a separate slip and keeps the dish at the counter for his responsibility. Salma's cup stays empty. No customer has paid."
 "Vik checked four together and wrote the count." :after #("put-fourth-together") :reveal #(#(slip counter)) :pattern "check all four in the dish with ?thing")
 (Beat "together-end" "together-end" zora.id
 "Zora reads Vik's slip and points to the four coins in the dish. Salma says she knows Vik is managing the single group. The dish remains on the stall counter, her separate cup remains empty, and the check did not claim that any customer has paid."
 "Vik's checked group of four is ready at the counter." :after #("finish-four") :reveal #(#(marker counter)) :pattern "finish the single group with ?thing")
 (Beat "choose-split" "choose-split" salma.id
 "Salma chooses to manage two coins in her separate cup, and Vik agrees to keep two in the change dish. The other two coins are still on the stock tray. Their agreement has not moved them into Salma's cup or completed either final check."
 "Vik and Salma agreed to prepare two groups." :after #("plans") :group "choice" :pattern "choose to split the coins with ?thing")
 (Beat "put-third-cup" "put-third-cup" salma.id
 "Salma moves the third coin from the stock tray into her empty cup. The dish still holds two, and the fourth coin remains on the stock tray. She leaves the cup where the group can inspect that first placement."
 "Salma placed one of her two coins in her cup." :after #("choose-split") :reveal #(#(three cup)) :pattern "place the third coin in the cup with ?thing")
 (Beat "put-fourth-cup" "put-fourth-cup" salma.id
 "Salma moves the fourth coin from the stock tray into her cup. Two coins are now in the dish and two in her cup. The tray is clear of these coins, but neither person has completed the final two-group check yet."
 "Salma placed the second of her two coins in her cup." :after #("put-third-cup") :reveal #(#(four cup)) :pattern "place the fourth coin in the cup with ?thing")
 (Beat "give-cup" "give-cup" salma.id
 "Salma lifts her own cup with the two coins she agreed to manage. Vik leaves the stall's change dish on the counter with its two. Zora can still ask each person what was checked; the cup has moved, but the final count has not yet been completed."
 "Salma took responsibility for her cup and its two coins." :after #("put-fourth-cup") :reveal #(#(cup salma.id)) :pattern "accept responsibility for the cup with ?thing")
 (Beat "finish-split" "finish-split" vik.id
 "Vik counts the two coins in the dish. Salma counts the two in her cup. They compare their checks, and Vik writes 'two in the dish, two with Salma' on a separate slip. Zora hears both counts. No coin has been given to a customer."
 "Vik and Salma checked two coins at each place." :after #("give-cup") :reveal #(#(slip counter)) :pattern "check both groups with ?thing")
 (Beat "split-end" "split-end" zora.id
 "Zora reads the slip and repeats who checks each separate group. Vik's change dish remains on the counter with two coins; Salma holds her cup with two. Salma thanks Vik for agreeing who checks each group rather than treating the split as a count they had already checked."
 "The two checked groups remain with their agreed keepers." :after #("finish-split") :reveal #(#(marker counter)) :pattern "finish the two groups with ?thing")
 (Beat "detail-dish" "detail-dish" vik.id "Vik says the green change dish belongs to the stall. He can shift it; the visitor has not been offered it to take. A dish is a place for coins; it does not itself count the coins or pay anyone." "Vik explained control of the change dish." :after #("set-out") :pattern "ask ?thing who moves the dish")
 (Beat "detail-start" "detail-start" zora.id "Zora says she saw four separate coins on the stock tray at the start. She did not see a customer pay them. She can describe where the coins went during this check." "Zora explained what she saw at the start." :after #("check-start") :pattern "ask ?thing what she saw at the start")
 (Beat "detail-two" "detail-two" salma.id "Salma says the first check found two in the dish and two on the stock tray. That was the state before the group chose a final arrangement; a later move needs a new check." "Salma recalled the first two-group check." :after #("check-two") :pattern "ask ?thing about the first check")
 (Beat "detail-choice" "detail-choice" vik.id "Vik says keeping four together gives him one group to manage. Splitting gives Salma responsibility for checking two separately. The group must still move and count the coins after choosing." "Vik compared the two plans." :after #("plans") :pattern "ask ?thing what the plans change")
 (Beat "detail-cup" "detail-cup" salma.id "Salma says her separate cup starts empty and is not the stall's change dish. She may use it for her own two if Vik agrees, but she does not need it when Vik keeps the four together." "Salma explained the separate cup." :after #("plans") :pattern "ask ?thing about the separate cup")
 (Beat "detail-payment" "detail-payment" zora.id "Zora says the coins are being prepared for later. No customer paid during this scene, and seeing a coin in a dish is not proof of a sale." "Zora distinguished preparation from a sale." :after #("check-start") :pattern "ask ?thing about a sale")
 ) :rooms [road.id stall.id] :cast {vik.id road.id salma.id road.id zora.id road.id} :props {dish.id stall.id counter None stock None cup None one None two None three None four None slip None marker None}
 :local {counter (Entity "feature" "the change counter" #("counter") "A clear counter at the public stall.") stock (Entity "feature" "the coin stock tray" #("stock tray" "tray") "The tray for the four coins before preparation.") cup (Entity "feature" "Salma's separate cup" #("salmas cup" "cup") "Salma's separate cup for her two if chosen.") one (Entity "feature" "the first coin" #("first coin") "One of the four small coins.") two (Entity "feature" "the second coin" #("second coin") "One of the four small coins.") three (Entity "feature" "the third coin" #("third coin") "One of the four small coins.") four (Entity "feature" "the fourth coin" #("fourth coin") "One of the four small coins.") slip (Entity "feature" "the count slip" #("count slip" "slip") "Vik's note of the checked coin groups.") marker (Entity "feature" "the preparation mark" #("preparation mark") "A mark that the chosen preparation was checked.")}
 :fixtures [dish.id counter stock cup one two three four slip marker] :open-holders {counter "on" stock "on" dish.id "in" cup "in"} :aliases {vik.id #("vik") salma.id #("salma") zora.id #("zora") dish.id #("change dish" "dish")}
 :answers {"where is the change dish" dish-place "what did the first count show" first-count "what did vik and salma agree" choice "what happened to the coins" result "where is the first coin" (fn [w] (at-item w one)) "where is the second coin" (fn [w] (at-item w two)) "where is the third coin" (fn [w] (at-item w three)) "where is the fourth coin" (fn [w] (at-item w four)) "where is salmas cup" (fn [w] (at-item w cup))} :village v))
(defclass StallChangeFour [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-dish") (.play-beat (super) (beat._replace :reply (+ "Vik says the change dish belongs to the stall and has not been lent. " (dish-place self))))
   (= beat.id "detail-two") (.play-beat (super) (beat._replace :reply (+ "Salma recalls that the first check found two in the dish and two on the stock tray. " (result self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (result self))))
   (= beat.id "detail-cup") (.play-beat (super) (beat._replace :reply (+ "Salma says her cup is separate from the stall dish. " (result self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item dish.id) (+ "The stall's green change dish. " (dish-place self)) (= item slip) (result self) True (.description (super) item))))
(defclass ChangeWithLoan [StallChangeFour]
 (setv entities (| StallChangeFour.entities
       {four (._replace (get StallChangeFour.entities four) :kind "item")
        loan-note (Entity "feature" "the note about Salma's coin" #("coin loan note") "A separate note of the coin sent to the Street Scale.")})
       starting-positions (| StallChangeFour.starting-positions {loan-note None})
       fixtures (| (- StallChangeFour.fixtures #{four}) #{loan-note})
       linked-epilogues #{"receive-side-coin"}
       beats (+ StallChangeFour.beats #(
        (Beat "lend-side-coin" "lend-side-coin" salma.id
         "Salma counts her two again. 'I'd lend one for Reem to show what a small weight does at the Street Scale,' she says. Vik agrees and writes on a separate note that the dish still has two, her cup now has one, and the other is lent. Salma gives you the actual fourth coin."
         "Salma lent the fourth coin to the visitor for a trial with Reem."
         :after #("finish-split") :pattern "ask ?thing to lend a coin for the scale"
         :reveal #(#(four "pack") #(loan-note counter)))
        (Beat "receive-side-coin" "receive-side-coin" salma.id
         "Salma recognizes her coin and puts it back beside the other one in her cup. She points to the two in Vik's dish and the two in her cup. Vik marks the loan as returned. The four coins are ready for later."
         "Salma returned to two coins in her cup when the fourth coin came back."
         :after #("split-end" "lend-side-coin") :carry #(four)
         :pattern "give the borrowed coin back to ?thing" :reveal #(#(four cup))))))
 (defn take [self item]
  (when (and (= item four) (or (not (in "lend-side-coin" self.story))
                                 (in "receive-side-coin" self.story)))
    (raise (RuleError "Salma has not offered you that coin.")))
  (.take (super) item))
 (defn description [self item]
  (cond
   (and (= item four) (in "lend-side-coin" self.story)) coin-detail
   (= item loan-note) (result self)
   True (.description (super) item)))
 (defn play-beat [self beat]
  (if (and (= beat.id "split-end") (in "lend-side-coin" self.story))
    (.play-beat (super) (beat._replace
      :reply "Zora reads both checks in order. First they found two in each place. Now one of Salma's coins is going to the Street Scale. Vik still has two in his dish and Salma has one in her cup."
      :reason "Vik and Salma checked their two groups. Salma then lent one coin for the scale trial."))
    (.play-beat (super) beat))))
(setv story-type ChangeWithLoan)
(setv walkthroughs {"together-end" #("ask vik about the change dish" "ask salma about the coins" "ask zora about watching" "visit the change counter with vik" "go to dock tea stall" "set out the four coins with vik" "check the starting coins with salma" "place the first coin with vik" "place the second coin with vik" "check the two groups with salma" "discuss the coin plans with vik" "choose to keep the coins together with salma" "place the third coin in the dish with vik" "place the fourth coin in the dish with vik" "check all four in the dish with vik" "finish the single group with zora") "split-end" #("ask vik about the change dish" "ask salma about the coins" "ask zora about watching" "visit the change counter with vik" "go to dock tea stall" "set out the four coins with vik" "check the starting coins with salma" "place the first coin with vik" "place the second coin with vik" "check the two groups with salma" "discuss the coin plans with vik" "choose to split the coins with salma" "place the third coin in the cup with salma" "place the fourth coin in the cup with salma" "accept responsibility for the cup with salma" "check both groups with vik" "finish the two groups with zora")})
(setv split-steps (get walkthroughs "split-end")
      optional-walkthroughs {"split-end" (+ (cut split-steps None -1)
        #("ask salma to lend a coin for the scale" (get split-steps -1)))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
