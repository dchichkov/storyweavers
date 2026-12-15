"A Mark for the Next Cup"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "dock-end") stall (village.fact "dock-tea-stall") tray (village.fact "dock-tea-stall-used-cups-tray") scoop (village.fact "dock-tea-stall-used-cups-tray-sorting-scoop") vik (village.fact "vik-crow") salma (village.fact "salma-saab") eli (village.fact "eli-fay") board "cup-sort-board" round "cup-sort-round" square "cup-sort-square" round-place "cup-round-place" square-place "cup-square-place" single-place "cup-single-place" shape-card "cup-shape-card" single-card "cup-single-card")
(assert (= road.id (stall.one "street")))
(assert (= stall.id (tray.one "building")))
(assert (= "public" (get stall.fields "access") (get tray.fields "access")))
(assert (stall.allowed? "manage" vik.id))
(assert (in salma.id (stall.targets "workers")))
(assert (= stall.id (scoop.one "owner")))
(assert (= tray.id (scoop.one "kept-at")))
(assert (scoop.allowed? "shift" vik.id))
(assert (not (scoop.allowed? "take" eli.id)))
(defn sort-answer [w] (cond (in "finish-shape" w.story) "The practice cups are separated by round and square marks; Salma can take either group to wash." (in "finish-single" w.story) "The practice cups are in one return place, ready for Salma to sort later." True "The group has not chosen a return arrangement."))
(defn test-answer [w] (cond (in "test-shapes" w.story) "Eli matched the round and square practice marks to separate places without using color." True "The shape marks have not been tested."))
(defn scoop-answer [w] "The sorting scoop belongs to the stall. Vik may shift it; Eli does not take it.")
(setv story-type (connected-story "A Mark for the Next Cup" road.id
 "At the Dock Tea Stall, Vik and Salma want to make the used-cup return easier to understand. Eli offers to try their marks on two clean practice cups. The group can leave two marked places for sorting now, or one clear return place and let Salma sort later."
 "Test two marks with Eli, then choose how the next cups will be returned."
 {"finish-shape" #("finish-shape" "Two marked places separate the practice cups.") "finish-single" #("finish-single" "One place collects the practice cups for later sorting.")}
 #(
 (Beat "ask-vik" "ask-vik" vik.id
 "Vik welcomes you to the public tea stall. ‘The used-cup tray is for sorting returns,’ he says. ‘Salma can sort after collecting, or we can mark two places so people separate the cups when they return them.’ Eli has offered to try the marks with clean practice cups first. Vik asks you to help check whether the marks are clear before the group chooses a plan."
 "Vik offers sorting at return or collecting together for Salma to sort later." :pattern "ask ?thing about the return")
 (Beat "enter-stall" "enter-stall" vik.id
 "Vik leads everyone to the public used-cup tray and sets a board nearby without blocking the counter. He brings two clean, empty practice cups, one with a round mark and one with a square mark. The sorting scoop belongs to the stall and stays at the tray; Vik may move it when needed. Salma says the practice pieces are not ready-to-serve cups and will be washed after the test."
 "Vik sets clean practice cups beside the public return tray and keeps the scoop there." :pattern "visit the tray with ?thing" :after #("ask-vik") :reveal #(#(vik.id stall.id) #(salma.id stall.id) #(eli.id stall.id) #(board stall.id) #(round board) #(square board)))
 (Beat "ask-salma" "ask-salma" salma.id
 "Salma says the two marks stand for two groups she will wash separately. ‘The marks stand for the two sizes of cups we put in separate wash baskets. They are only for this practice,’ she says. ‘They do not mean a cup is clean just because it is on one side.’ If people separate the groups at return, she can see both groups at once. If they use one place, she will do the sorting herself afterward. Either way the cups go for washing before serving again."
 "Salma can receive two groups or sort one collection later; both require washing." :pattern "ask ?thing about washing" :after #("enter-stall"))
 (Beat "ask-eli" "ask-eli" eli.id
 "Eli points to the round mark, then the square. ‘Can the places use the same marks as the cups?’ he asks. Vik agrees and puts two paper place cards beside the tray. Salma asks Eli to use shape rather than color for the practice, so the group can tell whether the marks themselves are enough. Eli says he can try one cup at a time and tell them if a place is unclear."
 "Eli asks for matching shapes on the cups and places." :pattern "ask ?thing about the marks" :after #("ask-salma"))
 (Beat "test-shapes" "test-shapes" eli.id
 "Eli matches the round-marked practice cup to the round place and the square-marked cup to the square place. He says the shapes aloud as he places them. Salma checks both against the place cards and agrees. Vik asks whether the mark proves the cup has been washed. ‘No,’ Eli says. ‘It tells us which practice group it goes in.’ They leave both cups in the marked places for the next decision."
 "Eli matched both practice shapes; the marks do not indicate that a cup is washed." :pattern "test the shapes with ?thing" :after #("ask-eli") :reveal #(#(round round-place) #(square square-place)))
 (Beat "ask-choice" "ask-choice" vik.id
 "Vik compares the two arrangements. The marked places let a returning person sort now, but they need to read or ask about the marks. One place needs less of each visitor at return, but Salma must sort the cups later. Salma can do either today. Eli says he understood the two marks after trying them, and asks that the chosen instruction remain where the next person can see it."
 "The group compares sorting now with one collection that Salma sorts later." :pattern "ask ?thing about the two plans" :after #("test-shapes"))
 (Beat "choose-shape" "choose-shape" vik.id
 "Vik chooses the two marked places. Eli checks that the round cup is in the round place and the square cup in the square place. Salma puts a card above them: match the shape, then leave the cups for washing. Vik keeps the sorting scoop at the tray for stall work. The practice cups remain separated, and no one claims they have already been washed."
 "The two practice cups remain separated by shape with an instruction card." :pattern "choose two places with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(shape-card board)))
 (Beat "choose-single" "choose-single" vik.id
 "Vik chooses one return place. Eli moves both practice cups into that place, and Salma agrees to separate them later before washing. Vik puts a card above the place: return here; Salma will sort. The two shape cards remain available for another test, but do not direct today's returns. The sorting scoop stays at the tray for stall work."
 "Both practice cups go to one place for Salma to sort later." :pattern "choose one place with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(round single-place) #(square single-place) #(single-card board)))
 (Beat "finish-shape" "finish-shape" salma.id
 "Salma reads the shape card and points to each practice group. Eli checks the round cup and square cup one more time. ‘Both still need washing,’ he says. Salma agrees and leaves the examples in their marked places for the next visitor to see. The card explains what a visitor returning a cup does; it does not mark either cup ready for service."
 "The marked places show two groups awaiting washing." :pattern "finish the two places with ?thing" :after #("choose-shape") :group "ending")
 (Beat "finish-single" "finish-single" salma.id
 "Salma reads the single-place card and points to both practice cups together. ‘I sort after collecting, then wash,’ she says. Eli repeats the order and sees that neither shape place is used for today's return. The cups remain together for the example, and the card tells a visitor where to return one without saying the sorting has already happened."
 "The one return place holds both practice groups for later sorting and washing." :pattern "finish the one place with ?thing" :after #("choose-single") :group "ending")
 (Beat "ask-scoop" "ask-scoop" vik.id
 "You ask to take the sorting scoop for the practice. Vik says it belongs to the stall and he can move it when needed; Eli has no permission to take it. The paper place cards are enough for this test. Salma leaves the scoop at the used-cup tray, where staff can find it later. Eli agrees that the sample can be tested without changing ownership of a stall tool."
 "Vik keeps the stall's sorting scoop at the tray during the practice." :pattern "ask ?thing about the scoop" :after #("enter-stall"))
 (Beat "ask-color" "ask-color" eli.id
 "Eli asks why the group is not sorting by the color of a cup. Salma says these practice marks use shape so the same instruction can be checked without relying on color. She points to a round mark and a square mark; Eli traces each in the air. The marks name groups for this test, not the identity of the person who used a cup."
 "Shape marks name the practice groups without relying on color or naming a customer." :pattern "ask ?thing about color" :after #("ask-eli"))
 (Beat "ask-one" "ask-one" salma.id
 "Salma explains the one-place plan. A person returning a cup only needs to find one place, and she will do the shape sorting afterward. That saves a choice at return but leaves her an extra job before washing. Eli asks whether a cup put there is ready for a drink. Salma says no; all returned cups still go through the washing work first."
 "One return place leaves sorting and washing for Salma afterward." :pattern "ask ?thing about one place" :after #("test-shapes"))
 (Beat "ask-baskets" "ask-baskets" salma.id
 "Salma points to the two empty wash baskets she will use later. One fits the small cups and the other the larger cups. The practice marks stand for those two groups, so the exercise is about where the cups must go, not a rule that makes shapes important by themselves. Eli asks if the cups will be washed in the baskets. Salma says she will take the groups to the wash place; the baskets are for keeping them apart on the way."
 "Salma uses separate baskets for the two cup sizes on the way to washing." :pattern "ask ?thing about the baskets" :after #("ask-salma"))
 (Beat "ask-practice" "ask-practice" vik.id
 "Vik shows Eli that the two cups are clean and empty before the test. They are only examples for returns, and after being handled for the practice they will go to wash. Salma asks that no one place them at the serving counter. Eli agrees to use the board beside the return tray. That lets the group test a visitor's movement without mixing practice pieces with cups ready for drinks."
 "The clean empty cups are practice pieces and go to wash after being handled." :pattern "ask ?thing about the practice cups" :after #("enter-stall"))
 (Beat "ask-space" "ask-space" salma.id
 "Salma points to the clear route from the counter to the used-cup tray. The two practice places fit beside each other without covering the path, and one place also fits. Vik asks what will happen when the tray fills. Salma says she will collect it before placing more cups there, whichever arrangement they choose. Eli agrees not to stack a cup on a full place simply to follow the sign."
 "Both practice layouts fit beside the tray; Salma will collect before the place fills." :pattern "ask ?thing about the space" :after #("test-shapes"))
 (Beat "ask-next" "ask-next" eli.id
 "Eli asks how the next visitor will know what to do. Vik offers a card above the chosen arrangement. If there are two places, it will ask the visitor to match the shape; if there is one, it will point to the single return and say Salma sorts later. Eli asks for the card to mention washing too. Salma agrees: sorting is only one part of the return, not a sign that a cup is ready to serve."
 "The chosen card will explain the return and say the cups still need washing." :pattern "ask ?thing about the next visitor" :after #("test-shapes"))
 (Beat "ask-help" "ask-help" vik.id
 "Vik asks Eli what he would do if a mark were hard to read. ‘Ask Salma,’ Eli says. Salma agrees to help and says she can take a returned cup herself if someone cannot use the places. The trial is a way to make the work clear, not a test a visitor must pass. Vik promises that the instruction card will name the option to ask as well as the chosen place."
 "Salma can help a visitor who cannot use or read the marked places." :pattern "ask ?thing about help" :after #("ask-choice"))
 (Beat "ask-two" "ask-two" eli.id
 "Eli points to the separate shape cards. He can follow them, but asks what happens if another visitor cannot see a mark. Vik says the visitor can ask Salma or use the single return place if that is the plan they choose. A mark is an aid to sorting, not a reason to turn someone away. Salma agrees to explain the chosen plan when a visitor asks."
 "A visitor can ask for help if a sorting mark is unclear." :pattern "ask ?thing about two places" :after #("test-shapes")))
 :rooms [road.id stall.id tray.id] :cast {vik.id road.id salma.id road.id eli.id road.id} :props {scoop.id tray.id board None round None square None round-place board square-place board single-place board shape-card None single-card None}
 :local {board (Entity "feature" "return plan board" #("board") "A board for trying and recording the return plan.") round (Entity "item" "round mark practice cup" #("round cup") "A clean empty practice cup with a round mark; it needs washing after the test.") square (Entity "item" "square mark practice cup" #("square cup") "A clean empty practice cup with a square mark; it needs washing after the test.") round-place (Entity "feature" "round place" #("round place") "A practice return place with a round mark.") square-place (Entity "feature" "square place" #("square place") "A practice return place with a square mark.") single-place (Entity "feature" "single return place" #("single place") "One place for both practice cups before Salma sorts.") shape-card (Entity "item" "shape return card" #("card") "Match the shape or ask Salma; both groups still need washing.") single-card (Entity "item" "single return card" #("card") "Return here or ask Salma; she sorts the cups before washing.")}
 :fixtures [scoop.id board round square round-place square-place single-place shape-card single-card] :open-holders {board "on" round-place "on" square-place "on" single-place "on"} :aliases {vik.id #("vik") salma.id #("salma") eli.id #("eli") tray.id #("used cups tray")}
 :answers {"sort" sort-answer "test" test-answer "scoop" scoop-answer} :village village))
(setv entry-room road.id anchor-facts #("dock-end" "dock-tea-stall" "dock-tea-stall-used-cups-tray" "dock-tea-stall-used-cups-tray-sorting-scoop" "vik-crow" "salma-saab" "eli-fay") walkthroughs {"finish-shape" #("ask vik about the return" "visit the tray with vik" "go to dock tea stall" "ask salma about washing" "ask eli about the marks" "test the shapes with eli" "ask vik about the two plans" "choose two places with vik" "finish the two places with salma") "finish-single" #("ask vik about the return" "visit the tray with vik" "go to dock tea stall" "ask salma about washing" "ask eli about the marks" "test the shapes with eli" "ask vik about the two plans" "ask vik about help" "choose one place with vik" "finish the one place with salma")})
(setv optional-walkthroughs {"finish-single" #("ask vik about the return" "visit the tray with vik" "go to dock tea stall" "ask vik about the scoop" "ask vik about the practice cups" "ask salma about washing" "ask salma about the baskets" "ask eli about the marks" "ask eli about color" "test the shapes with eli" "ask salma about the space" "ask eli about the next visitor" "ask salma about one place" "ask eli about two places" "ask vik about the two plans" "ask vik about help" "choose one place with vik" "finish the one place with salma")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
