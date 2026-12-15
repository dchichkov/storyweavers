"Two Loops Through Each Other"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) chain (v.fact "fernwick-bike-shed-chain-tray") shed (v.one chain.id "building") street (v.one shed.id "street") beth (v.one shed.id "stewards") sam (v.fact "sam-flint") ewan (v.fact "ewan-knox") scoop (v.fact "fernwick-bike-shed-chain-tray-sorting-scoop") a "paper-link-first" b "paper-link-second" tab "paper-link-tab" mat "paper-link-mat" a-place "paper-link-first-place" b-place "paper-link-second-place" note "paper-link-note")
(assert (= "staff" (get shed.fields "access") (get chain.fields "access")))
(assert (shed.allowed? "manage" beth.id))
(assert (in sam.id (shed.targets "workers")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= shed.id (scoop.one "owner")))
(assert (= chain.id (get (v.initial-placement scoop.id) 0)))
(assert (scoop.allowed? "shift" beth.id))
(defn result-answer [w] (cond (in "finish-separate" w.story) "Sam opened the paper tab, separated the loops and closed the first loop again; the two loops are on separate places." (in "finish-linked" w.story) "Sam lent Ewan the two still-linked paper loops for a lesson; the tab remains closed." True "Sam and Ewan have not chosen what to do with the paper loops."))
(defn link-answer [w] (cond (in "separate-loops" w.story) "The second paper loop was lifted free while the first was open." (in "try-pull" w.story) "The closed loops stayed linked when Ewan tried to draw them apart without tearing or opening either one." True "The closed paper loops have not yet been tested."))
(defn limit-answer [w] "The exercise uses Sam's separate paper loops and a removable paper tab. It does not establish that a real bicycle chain is repaired or fit to use.")
(setv story-type (connected-story "Two Loops Through Each Other" street.id
 "Outside Fernwick Bike Shed, Sam has made two linked paper loops for Ewan to inspect. Ewan thinks they can be pulled apart while both stay closed. Beth suggests testing that gently, then deciding whether to open one loop and separate them or keep them linked for a lesson. The real Chain Tray and its sorting scoop stay inside the staff shed."
 "Test the closed loops, then choose whether to separate them or keep the linked sample."
 {"finish-separate" #("finish-separate" "Sam opens a tab and leaves the two paper loops separate.") "finish-linked" #("finish-linked" "Sam lends Ewan the still-linked loops for a lesson.")}
 #((Beat "ask-sam" "ask-sam" sam.id
   "Sam works at the staff Bike Shed. He brings two paper loops outside on a separate mat, one passing through the other. A removable paper tab closes the first loop; the second is a complete loop. ‘These are my practice pieces, not a real bicycle chain,’ he says. The Chain Tray and its scoop remain inside."
   "Sam offered two linked paper loops outside the staff shed." :pattern "ask ?thing about the paper loops" :reveal #(#(mat street.id) #(a mat) #(b a) #(tab a) #(a-place mat) #(b-place mat) #(note street.id)))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan thinks he can draw the two loops apart without opening either one. Beth asks what he would do if the paper starts to bend. Ewan agrees to stop rather than tear it. He wants to try the linked sample, not pull on anything in the staff shed."
   "Ewan predicted that the two closed loops could come apart without opening." :pattern "ask ?thing about pulling" :after #("ask-sam"))
   (Beat "ask-beth" "ask-beth" beth.id
   "Beth manages the staff Bike Shed. She asks the group to stay on the public side and work on Sam's separate mat. ‘If pulling does not work, Sam can open his paper tab,’ she says. ‘But let Ewan see the closed loops first, and don't treat a paper test as a bicycle repair.’"
   "Beth offered an outside test and kept the staff Chain Tray separate." :pattern "ask ?thing about the test" :after #("ask-ewan"))
   (Beat "check-closed" "check-closed" ewan.id
   "Ewan traces around the first paper loop with a finger and finds its tab closed. He then traces around the second complete loop. Each goes through the space inside the other. Sam asks him not to open or tear anything yet; the first question is what happens while both loops remain closed."
   "Ewan checked that both paper loops are closed and linked." :pattern "check the closed loops with ?thing" :after #("ask-beth"))
   (Beat "check-tab" "check-tab" sam.id
   "Sam points out the removable paper tab on the first loop. It can be lifted and pressed down again without cutting the paper. He leaves it closed for the pulling test. Ewan checks that the second loop has no opening to use in this exercise."
   "Sam identified a removable tab but left it closed for the test." :pattern "check the paper tab with ?thing" :after #("check-closed"))
   (Beat "try-pull" "try-pull" ewan.id
   "Ewan holds one loop in each hand and gently draws them apart. They move until each meets the other, but cannot separate while both are closed. When the paper begins to bend, he stops and puts the pair back on the mat. The loops are still linked and the tab is still closed."
   "The closed loops stayed linked during Ewan's gentle pull." :pattern "try the closed loops with ?thing" :after #("check-tab"))
   (Beat "compare" "compare" beth.id
   "Beth asks Ewan what the test showed. He says pulling gently did not separate these closed loops; it did not prove that tearing paper was impossible. Sam offers to open the tab if Ewan wants to see one way to free them. Or the linked sample can stay together for a later lesson."
   "Ewan revised his prediction and identified opening the tab as a possible next action." :pattern "compare the loop plans with ?thing" :after #("try-pull"))
   (Beat "choose-separate" "choose-separate" ewan.id
   "Ewan chooses to see the loops separated and closed again. Sam agrees to open only his removable paper tab, slide the second loop free, and close the first afterward. Beth asks them to put the two loops in separate places so the result can be checked."
   "Ewan chose to open the first paper loop and separate the pair." :pattern "choose separate loops with ?thing" :after #("compare") :group "plan")
   (Beat "open-tab" "open-tab" sam.id
   "Sam lifts the removable tab on his first paper loop and lays the tab at the side of the mat. The first loop now has an opening; the second is still through it. Ewan points to the opening, but does not pull the second loop free until Sam is ready."
   "Sam opened the first paper loop while the second remained linked through it." :pattern "open the paper tab with ?thing" :after #("choose-separate") :reveal #(#(tab mat)))
   (Beat "separate-loops" "separate-loops" sam.id
   "Sam guides the complete second loop through the opening in the first and sets it on its own place. He puts the first loop on the other place, still open. Ewan can see the gap left by the lifted tab. Neither loop has been torn."
   "Sam moved the second loop through the open first loop and set them apart." :pattern "separate the paper loops with ?thing" :after #("open-tab") :reveal #(#(a a-place) #(b b-place)))
   (Beat "close-tab" "close-tab" sam.id
   "Sam presses the same paper tab back over the opening in the first loop. Ewan traces both loops: each is closed, and they are now on separate places rather than passing through each other. Beth writes ‘opened, separated, closed again’ on the note."
   "Sam closed the first loop again after separating the pair." :pattern "close the paper tab with ?thing" :after #("separate-loops") :reveal #(#(tab a) #(note ewan.id)))
   (Beat "finish-separate" "finish-separate" ewan.id
   "Ewan points to the two closed paper loops in their separate places. Sam keeps them on the mat for a later comparison; Ewan keeps the note of the steps. Beth confirms that no real chain has been taken from the staff tray or repaired."
   "The two paper loops remain separate and closed on the outside mat." :pattern "finish the separate loops with ?thing" :after #("close-tab") :group "ending")
   (Beat "choose-linked" "choose-linked" ewan.id
   "Ewan chooses to keep the paper pair linked for a lesson. He wants to show another learner what the closed-loop pull did before anyone opens the tab. Sam agrees to lend him the whole paper pair for that lesson and asks for it back directly afterward."
   "Ewan chose to borrow the still-linked paper pair for a lesson." :pattern "choose the linked sample with ?thing" :after #("compare") :group "plan")
   (Beat "check-linked" "check-linked" beth.id
   "Beth checks with Ewan that the paper tab is still closed and the second loop still passes through the first. Sam asks Ewan to describe the result without saying the loops can never be cut or torn. Ewan says the gentle pull did not separate them while closed."
   "Beth and Ewan checked that the paper pair and closed tab remain as tested." :pattern "check the linked sample with ?thing" :after #("choose-linked"))
   (Beat "lend-linked" "lend-linked" sam.id
   "Sam gives Ewan the whole linked paper pair and a separate note for the lesson. Ewan repeats that the sample belongs to Sam and will return directly after the lesson. The second loop stays through the first, and the tab remains closed; no real bike part is included."
   "Sam lent Ewan the linked paper pair with a direct-return agreement." :pattern "lend the linked sample with ?thing" :after #("check-linked") :reveal #(#(a ewan.id) #(note ewan.id)))
   (Beat "finish-linked" "finish-linked" ewan.id
   "Ewan keeps the linked pair and note for the lesson. Sam will receive them back afterward. The tab on the first loop remains closed, and the second still passes through it. Beth keeps the real Chain Tray and its sorting scoop at the staff shed."
   "Ewan has the linked paper sample and its lesson note." :pattern "finish the linked sample with ?thing" :after #("lend-linked") :group "ending")
   (Beat "ask-shed" "ask-shed" beth.id
   "Beth manages Fernwick Bike Shed, a staff place on Bracken Hill. The Chain Tray is also for staff. Sam may bring his own separate paper sample outside, but Ewan and the visitor do not enter the shed or handle its chain stock during this game."
   "Beth explained the staff shed and the separate public-side sample." :pattern "ask ?thing about the shed" :after #("ask-beth"))
   (Beat "ask-scoop" "ask-scoop" beth.id
   "The Chain Tray sorting scoop belongs to the shed and is kept at the staff tray. Beth may shift it, but it is not needed for the paper-loop exercise and she leaves it inside. Sam's paper tab and loops are separate practice pieces, not the shop scoop."
   "Beth kept the shop scoop at the staff Chain Tray." :pattern "ask ?thing about the sorting scoop" :after #("ask-beth"))
   (Beat "ask-tab" "ask-tab" sam.id
   "Sam owns the paper pair and its removable tab. He offers to open the tab if Ewan chooses the separate-loop plan; he has not opened it during the closed-loop test. After separating the loops, Sam can close the first one again so Ewan can compare two closed loops that are apart."
   "Sam explained the role of the tab and his control of the sample." :pattern "ask ?thing about the paper tab" :after #("check-tab"))
   (Beat "ask-tear" "ask-tear" ewan.id
   "Ewan says he stopped pulling when the paper began to bend. Beth asks whether the result means paper cannot tear. Ewan says no: they agreed not to tear it. The useful observation is that his gentle pull did not free the pair while both loops stayed closed."
   "Ewan limited the pull result to the test they actually made." :pattern "ask ?thing about tearing" :after #("try-pull"))
   (Beat "ask-opening" "ask-opening" sam.id
   "Sam points to the tab without lifting it. Opening that join would make a gap large enough for the second paper loop to pass through in this small model. The group has not tried the opening yet. Sam will do the opening only if Ewan chooses that plan."
   "Sam described a possible opening without claiming it has happened." :pattern "ask ?thing about the opening" :after #("compare"))
   (Beat "ask-lesson" "ask-lesson" ewan.id
   "Ewan says a learner could first try a gentle pull on the linked pair, then decide whether to open the tab. Keeping them linked would preserve that starting condition. Separating them now would instead leave two closed loops to compare, so Ewan must choose which result he needs today."
   "Ewan considered a later closed-loop lesson against separating the pair now." :pattern "ask ?thing about the lesson" :after #("compare"))
   (Beat "ask-note" "ask-note" beth.id
   "Beth offers a separate note for whichever plan is chosen. It can say that Sam opened, separated and closed the paper, or that he lent the still-linked pair after a gentle pull. It must not say a bicycle chain was repaired or that the shop scoop was used."
   "Beth will record the actual paper-loop action without claiming a repair." :pattern "ask ?thing about the note" :after #("compare"))
   (Beat "ask-path" "ask-path" sam.id
   "Sam keeps the small mat beside Bracken Hill, away from the shed door and the public walking way. If someone needs the space, he can gather his own paper pieces. Ewan and the visitor can watch without entering the staff shed."
   "Sam kept the outside paper exercise clear of the public path." :pattern "ask ?thing about the path" :after #("ask-beth")))
 :rooms [street.id shed.id chain.id] :cast {sam.id street.id ewan.id street.id beth.id street.id}
 :props {scoop.id None a None b None tab None mat None a-place None b-place None note None}
 :local {a (Entity "feature" "Sam's first paper loop" #("first loop") "A paper loop with a removable closing tab.") b (Entity "feature" "Sam's second paper loop" #("second loop") "A complete paper loop that can pass through the opened first loop.") tab (Entity "feature" "the removable paper tab" #("paper tab" "tab") "The tab closing the opening in Sam's first paper loop.") mat (Entity "feature" "the outside paper mat" #("mat") "A mat for the separate paper-loop exercise.") a-place (Entity "feature" "the first loop place" #("first place") "A place on the mat for the first loop when separated.") b-place (Entity "feature" "the second loop place" #("second place") "A separate place on the mat for the second loop.") note (Entity "feature" "the paper-loop note" #("note") "A note of the paper test and chosen final arrangement.")}
 :fixtures [scoop.id a b tab mat a-place b-place note] :closed [shed.id chain.id] :open-holders {a "in" mat "on" a-place "on" b-place "on"} :aliases {sam.id #("sam") ewan.id #("ewan") beth.id #("beth")}
 :answers {"what happened to the paper loops" result-answer "what did the closed-loop test show" link-answer "did this repair a bicycle chain" limit-answer} :village v))
(setv entry-room street.id anchor-facts #("fernwick-bike-shed-chain-tray" "fernwick-bike-shed-chain-tray-sorting-scoop" "fernwick-bike-shed" "bracken-hill" "beth-knox" "sam-flint" "ewan-knox")
 walkthroughs {"finish-separate" #("ask sam about the paper loops" "ask ewan about pulling" "ask beth about the test" "check the closed loops with ewan" "check the paper tab with sam" "try the closed loops with ewan" "compare the loop plans with beth" "choose separate loops with ewan" "open the paper tab with sam" "separate the paper loops with sam" "close the paper tab with sam" "finish the separate loops with ewan") "finish-linked" #("ask sam about the paper loops" "ask ewan about pulling" "ask beth about the test" "check the closed loops with ewan" "check the paper tab with sam" "try the closed loops with ewan" "compare the loop plans with beth" "choose the linked sample with ewan" "check the linked sample with beth" "lend the linked sample with sam" "finish the linked sample with ewan")})
(setv optional-walkthroughs {"finish-separate" #("ask sam about the paper loops" "ask ewan about pulling" "ask beth about the test" "ask beth about the shed" "ask beth about the sorting scoop" "ask sam about the path" "check the closed loops with ewan" "check the paper tab with sam" "ask sam about the paper tab" "try the closed loops with ewan" "ask ewan about tearing" "compare the loop plans with beth" "ask sam about the opening" "ask ewan about the lesson" "ask beth about the note" "choose separate loops with ewan" "open the paper tab with sam" "separate the paper loops with sam" "close the paper tab with sam" "finish the separate loops with ewan")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
