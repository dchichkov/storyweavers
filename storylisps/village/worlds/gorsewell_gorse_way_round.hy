"Osman chooses one of two useful ways home."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) road (v.fact "gorse-way") steps (v.fact "well-steps") white (v.fact "whitepath") haw (v.fact "haw-lane") osman (v.fact "osman-yildiz") usha (v.fact "usha-patel") eva (v.fact "eva-piper") room (v.fact "haw-lane-lunch-room") table "gorse-round-table" meal "gorse-round-meal" letter "gorse-round-letter" left-card "gorse-well-route-card" right-card "gorse-white-route-card" note "gorse-round-note")
(assert (in steps.id (road.targets "joins")))
(assert (in white.id (road.targets "joins")))
(assert (in haw.id (steps.targets "joins")))
(assert (in haw.id (white.targets "joins")))
(assert (in usha.id (osman.targets "neighbor")))
(assert (in eva.id (osman.targets "neighbor")))
(assert (= (room.one "street") steps.id))
(assert (= (get room.fields "access") "public"))
(setv entry-room road.id anchor-facts #("gorse-way" "well-steps" "whitepath" "haw-lane" "osman-yildiz" "usha-patel" "eva-piper" "haw-lane-lunch-room"))
(defn result [w] (cond (in "meal-end" w.story) "Osman went home by Well Steps and collected Usha's meal. Eva kept her letter for later." (in "letter-end" w.story) "Osman went home by Whitepath and received Eva's letter. Usha kept the meal for later." True "Osman has not yet chosen which way home to take."))
(defn route-answer [w] (if (in "checked-roads" w.story) "Both routes begin at Gorse Way and reach Haw Lane: one passes Well Steps, and the other passes Whitepath." "The group has not yet checked both routes from Gorse Way."))
(setv story-type (connected-story "Two Ways Home from Gorse Way" road.id
 "Osman is going home to Haw Lane. Usha offers a meal she can bring to the public lunch room on Well Steps; Eva has a letter she can give him on Whitepath. Both streets join Gorse Way and lead on to Haw Lane. Osman has time to meet one neighbor on this trip, so the other offer will wait."
 "Check both real routes, choose one meeting, and walk home with the item actually received."
 {"meal-end" #("meal-by-well" "Osman collected the meal on Well Steps.") "letter-end" #("letter-by-white" "Osman collected the letter on Whitepath.")}
 #((Beat "heard" "ask-home" osman.id
 "On Gorse Way, Osman says he is heading home to Haw Lane and can stop once. Usha offers to bring a prepared meal to her public lunch room on Well Steps. Eva says she can wait at Whitepath with a letter for him. Osman thanks them and asks which roads each plan uses."
 "Osman can meet one neighbor while going home." :reveal #(#(table road.id) #(meal usha.id) #(letter eva.id) #(left-card table) #(right-card table)) :pattern "ask ?thing about going home")
 (Beat "heard-usha" "ask-meal" usha.id
 "Usha says the meal is ready and hers to offer. She can meet Osman at Well Steps and hand it to him; if he takes the other way, she will keep it for later. She manages the public lunch room there, but Osman need not enter a staff place or take food without her giving."
 "Usha offered a prepared meal at Well Steps." :after #("heard") :pattern "ask ?thing about the meal")
 (Beat "heard-eva" "ask-letter" eva.id
 "Eva says the letter is for Osman, and she will give it to him herself on Whitepath. If he chooses the other way, she will keep it and speak with him later. She does not ask the visitor to read it or pretend it has been delivered."
 "Eva offered to give Osman a letter at Whitepath." :after #("heard-usha") :pattern "ask ?thing about the letter")
 (Beat "checked-roads" "check-roads" osman.id
 "Osman and the two neighbors trace the actual joins on two cards. Gorse Way joins Well Steps, which joins Haw Lane. Gorse Way also joins Whitepath, which joins Haw Lane. Both reach home, but only the first reaches Usha's meeting and only the second reaches Eva's."
 "Both routes to Haw Lane were checked." :after #("heard-eva") :pattern "check the two roads with ?thing")
 (Beat "hear-choice" "ask-options" eva.id
 "Eva says Osman has time for one meeting now, not both. Usha says she can keep the meal if he comes by Whitepath. Eva can keep the letter if he comes by Well Steps. Osman says he will tell both neighbors which plan he chooses before anyone walks away."
 "One neighbor's offered item will wait." :after #("checked-roads") :pattern "ask ?thing about the two meetings")
 (Beat "meal-choice" "choose-meal" osman.id
 "Osman chooses Well Steps to meet Usha and collect the meal. Eva says she will keep the letter for another meeting. Usha takes the meal toward Well Steps; Osman follows with you. The Whitepath route card remains on the table as a reminder of the offer he did not take today."
 "Osman chose Usha's meeting on Well Steps." :after #("hear-choice") :group "route" :reveal #(#(usha.id steps.id) #(osman.id steps.id)) :pattern "choose well steps with ?thing")
 (Beat "meet-usha" "meet-usha" usha.id
 "On Well Steps, Usha hands the prepared meal directly to Osman. He thanks her and keeps it. The public lunch room is here, but they can make this giving outside. Eva's letter remains with Eva; reaching this road does not collect it."
 "Usha gave Osman the meal." :after #("meal-choice") :reveal #(#(meal osman.id)) :pattern "collect the meal with ?thing")
 (Beat "walk-haw-meal" "walk-haw" osman.id
 "Osman walks from Well Steps to Haw Lane with the meal. Usha stays on Well Steps. He says he will speak with Eva later about her letter; he has not read or received it today. The road to Haw Lane is the checked join from this side."
 "Osman went from Well Steps to Haw Lane." :after #("meet-usha") :reveal #(#(osman.id haw.id)) :pattern "walk home with ?thing")
 (Beat "meal-end" "finish-meal" osman.id
 "At Haw Lane, Osman has Usha's meal. Eva still has the letter for another meeting. He says choosing this route gave him one useful stop, not both. The two cards remain back on Gorse Way and describe the two possible joins."
 "Osman reached home with the meal; the letter waited." :after #("walk-haw-meal") :pattern "finish the meal route with ?thing")
 (Beat "letter-choice" "choose-letter" osman.id
 "Osman chooses Whitepath to meet Eva and receive the letter. Usha says she will keep the meal for another time. Eva takes the letter toward Whitepath; Osman follows with you. The Well Steps route card remains on the table as a reminder of the offer that waits."
 "Osman chose Eva's meeting on Whitepath." :after #("hear-choice") :group "route" :reveal #(#(eva.id white.id) #(osman.id white.id)) :pattern "choose whitepath with ?thing")
 (Beat "meet-eva" "meet-eva" eva.id
 "On Whitepath, Eva gives Osman the closed letter. He thanks her and puts it away to read himself. Usha keeps the prepared meal for later. The visitor does not need to open the letter or claim that the meal was collected."
 "Eva gave Osman the closed letter." :after #("letter-choice") :reveal #(#(letter osman.id)) :pattern "receive the letter with ?thing")
 (Beat "walk-haw-letter" "walk-white-home" osman.id
 "Osman walks from Whitepath to Haw Lane with Eva's letter. Eva stays on Whitepath. He says he will meet Usha later about the meal; he has not taken it today. The road to Haw Lane is the checked join from this side."
 "Osman went from Whitepath to Haw Lane." :after #("meet-eva") :reveal #(#(osman.id haw.id)) :pattern "walk from whitepath with ?thing")
 (Beat "letter-end" "finish-letter" osman.id
 "At Haw Lane, Osman has Eva's closed letter. Usha still has the meal for another meeting. He says choosing this route gave him one useful stop, not both. The two cards remain back on Gorse Way and describe the two possible joins."
 "Osman reached home with the letter; the meal waited." :after #("walk-haw-letter") :pattern "finish the letter route with ?thing")
 (Beat "detail-roads" "detail-roads" osman.id "Osman points to Gorse Way on both cards. One line goes to Well Steps and then Haw Lane; the other goes to Whitepath and then Haw Lane. Both use real joining streets. The cards show a route for this trip, not how long every future journey will take." "They discussed roads." :after #("hear-choice") :pattern "ask ?thing about the joins")
 (Beat "detail-meal" "detail-meal" usha.id "Usha says the prepared meal belongs to her until she hands it to Osman. She can bring it to Well Steps and meet him there, or keep it if he chooses Whitepath. The public lunch room is on Well Steps. Usha says waiting does not mean she has already given it away." "They discussed meal." :after #("hear-choice") :pattern "ask ?thing about keeping the meal")
 (Beat "detail-letter" "detail-letter" eva.id "Eva says the closed letter is for Osman, but she will keep it until she meets him. She can wait on Whitepath if he chooses that route. The visitor need not read or carry it. If Osman goes via Well Steps, Eva will arrange another meeting." "They discussed letter." :after #("hear-choice") :pattern "ask ?thing about keeping the letter")
 (Beat "detail-one" "detail-one" osman.id "Osman says he has time for one meeting on his way home today. Going to both streets would take another trip around the joins. He does not say which road is always shorter. Usha and Eva both hear that one offer will wait and agree to keep their own items." "They discussed one." :after #("hear-choice") :pattern "ask ?thing about one stop")
 (Beat "detail-well" "detail-well" usha.id "Usha points to the card from Gorse Way to Well Steps and then Haw Lane. Her public lunch room stands on Well Steps, where she can meet Osman. He can continue to Haw Lane afterward. This route does not pass through Eva's Whitepath meeting in the plan they checked." "They discussed well." :after #("hear-choice") :pattern "ask ?thing about well steps")
 (Beat "detail-white" "detail-white" eva.id "Eva points to the card from Gorse Way to Whitepath and then Haw Lane. She can meet Osman on Whitepath with the letter. He can continue to Haw Lane afterward. This route does not include Usha's Well Steps meeting in the plan they checked." "They discussed white." :after #("hear-choice") :pattern "ask ?thing about whitepath")
 (Beat "detail-choice" "detail-choice" osman.id "Osman says the Well Steps plan gets the meal today while the letter waits. The Whitepath plan gets the letter today while the meal waits. Both lead home to Haw Lane. He will tell Usha and Eva which one he chooses, so neither waits at an unchosen meeting." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each route changes")
 (Beat "detail-carry" "detail-carry" usha.id "Usha says she will carry her prepared meal to the meeting if Osman chooses Well Steps. She will hand it to him herself. Osman will then carry it home. If he chooses Whitepath, Usha keeps it; the visitor does not take it on her behalf." "They discussed carry." :after #("hear-choice") :pattern "ask ?thing who carries the meal")
 (Beat "detail-private" "detail-private" eva.id "Eva says Osman can open the letter after she gives it to him. The group only needs the fact that it is a letter for him. A road card cannot prove what the letter says, and reaching Whitepath cannot by itself prove he received it; the giving is a separate step." "They discussed private." :after #("hear-choice") :pattern "ask ?thing about the closed letter")
 (Beat "detail-later" "detail-later" osman.id "Osman says he can arrange another meeting for the offer he leaves today. He will not mark that item as received. Eva and Usha agree to keep their own items until they speak again. Neither makes up a time for that later meeting." "They discussed later." :after #("hear-choice") :pattern "ask ?thing about later")
 (Beat "detail-table" "detail-table" eva.id "Eva says the two cards are on a small table on Gorse Way. They record the joining streets the group checked. The cards stay there when Osman walks; they do not stand for the meal or letter and do not authorize taking either one." "They discussed table." :after #("hear-choice") :pattern "ask ?thing about the route cards")
 (Beat "detail-home" "detail-home" usha.id "Usha says Haw Lane joins both Well Steps and Whitepath. Osman can reach his home street by either plan. She asks him to tell her which meeting he chooses before she carries the meal away. Eva says she wants the same clear answer about the letter." "They discussed home." :after #("hear-choice") :pattern "ask ?thing about haw lane")
 ) :rooms [road.id steps.id white.id haw.id] :cast {osman.id road.id usha.id road.id eva.id road.id}
 :props {table None meal None letter None left-card None right-card None note None}
 :local {table (Entity "feature" "the route card table" #("table") "A small table on Gorse Way for the two route cards.") meal (Entity "item" "Usha's prepared meal" #("prepared meal" "meal") "A meal Usha offered to Osman at Well Steps.") letter (Entity "item" "Eva's closed letter" #("closed letter" "letter") "A closed letter Eva offered to Osman on Whitepath.") left-card (Entity "item" "the Well Steps route card" #("well route card") "Gorse Way joins Well Steps; Well Steps joins Haw Lane.") right-card (Entity "item" "the Whitepath route card" #("white route card") "Gorse Way joins Whitepath; Whitepath joins Haw Lane.") note (Entity "item" "the meeting plan note" #("plan note") "A note of the chosen meeting.")}
 :fixtures [table meal letter left-card right-card note] :open-holders {table "on"} :aliases {osman.id #("osman") usha.id #("usha") eva.id #("eva")}
 :answers {"which route did osman take" result "which roads were checked" route-answer "where is the meal" (fn [w] (at-item w meal)) "where is the letter" (fn [w] (at-item w letter)) "where is osman" (fn [w] (at-item w osman.id))} :village v))
(setv walkthroughs {"meal-end" #("ask osman about going home" "ask usha about the meal" "ask eva about the letter" "check the two roads with osman" "ask eva about the two meetings" "choose well steps with osman" "go to well steps" "collect the meal with usha" "walk home with osman" "go to haw lane" "finish the meal route with osman") "letter-end" #("ask osman about going home" "ask usha about the meal" "ask eva about the letter" "check the two roads with osman" "ask eva about the two meetings" "choose whitepath with osman" "go to whitepath" "receive the letter with eva" "walk from whitepath with osman" "go to haw lane" "finish the letter route with osman")})
(setv optional-walkthroughs {"meal-end" #("ask osman about going home" "ask usha about the meal" "ask eva about the letter" "check the two roads with osman" "ask eva about the two meetings" "ask osman about the joins" "ask usha about keeping the meal" "ask eva about keeping the letter" "ask osman about one stop" "ask usha about well steps" "ask eva about whitepath" "ask osman what each route changes" "ask usha who carries the meal" "ask eva about the closed letter" "ask osman about later" "ask eva about the route cards" "ask usha about haw lane" "choose well steps with osman" "go to well steps" "collect the meal with usha" "walk home with osman" "go to haw lane" "finish the meal route with osman")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
