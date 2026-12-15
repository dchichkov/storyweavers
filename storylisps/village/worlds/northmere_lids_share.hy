"Six Lids for Eight Jars"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "basin-edge") store (village.fact "dock-leaf-food-store") shelf (village.fact "dock-leaf-food-store-lid-shelf") slip (village.fact "dock-leaf-food-store-lid-shelf-stock-slip") orla (village.fact "orla-finn") asha (village.fact "asha-finn") pavel (village.fact "pavel-cruz") board "lid-share-board" wide "lid-share-six-wide" small "lid-share-six-small" jar "lid-share-test-jar" wide-fit "lid-share-wide-fit" small-fit "lid-share-small-fit" archive "lid-share-used-place" four "lid-share-four" two "lid-share-two" three-a "lid-share-three-asha" three-p "lid-share-three-pavel" four-note "lid-share-four-two-note" three-note "lid-share-three-three-note" shelf-note "lid-share-shelf-note")
(assert (= road.id (store.one "street")))
(assert (= store.id (shelf.one "building")))
(assert (= "staff" (get store.fields "access") (get shelf.fields "access")))
(assert (store.allowed? "manage" orla.id))
(assert (= shelf.id (slip.one "kept-at")))
(assert (= 12 (get slip.fields "count")))
(assert (slip.allowed? "shift" orla.id))
(assert (= orla.id (asha.one "parent")))
(defn plan-answer [w] (cond (in "choose-four" w.story) "Asha has four wide lids and Pavel has two; he leaves two empty jars for later." (in "choose-three" w.story) "Asha and Pavel each have three wide lids; each leaves one empty jar for later." True "The six wide lids have not yet been shared."))
(defn stock-answer [w]
  (cond (in "choose-four" w.story) "The six wide lids went out as four and two. Six smaller lids remain on the staff shelf."
        (in "choose-three" w.story) "The six wide lids went out as three and three. Six smaller lids remain on the staff shelf."
        (in "test-wide" w.story) "The wide lid fit the test jar. There are six wide lids for eight matching jars."
        (in "test-small" w.story) "The smaller lid left a gap on the test jar. Orla still needs to check a wide lid."
        (in "check-stock" w.story) "Orla found six wide lids and six smaller ones. She still needs to check the fit."
        True "The twelve-item shelf slip has not yet been checked against the lids."))
(defn access-answer [w] "Orla manages the staff food store and lid shelf. She handles the stock slip and brings the jars and lids outside for the agreed check.")
(setv story-type (connected-story "Six Lids for Eight Jars" road.id
 "Outside Dock Leaf Food Store, Asha and Pavel each have four clean empty jars. Orla will check the twelve lids counted on the shelf slip and find which fit these jars. Both people can leave jars empty for later; they need to agree how to share the fitting lids today."
 "Check the fit and stock, then agree how six fitting lids cover eight empty jars."
 {"finish-four" #("finish-four" "Asha receives four lids and Pavel two.") "finish-three" #("finish-three" "Asha and Pavel each receive three lids.")}
 #(
 (Beat "ask-orla" "ask-orla" orla.id
 "Orla comes out of the staff food store. ‘The Lid Shelf slip counts twelve lids,’ she says. ‘I will check which fit the empty jars before promising any of them.’ Asha and Pavel each have four clean empty jars; neither will put food into an uncovered jar for this plan. Orla offers to bring out a test jar and the lids she can share, while the staff shelf and slip stay inside."
 "Orla will check the twelve lids before promising a share." :pattern "ask ?thing about the lids")
 (Beat "ask-asha" "ask-asha" asha.id
 "Asha says she can use four lids now, but can leave one jar empty if she receives three. Pavel says he can use two now and leave two empty, or take three and leave one empty. ‘Please tell me what is decided before I prepare the jars,’ he says. Orla agrees that neither should discover that there are fewer fitting lids than jars only after taking a set home."
 "Asha and Pavel each have four empty jars and can use different shares." :pattern "ask ?thing about the jars" :after #("ask-orla"))
 (Beat "check-stock" "check-stock" orla.id
 "Orla checks the staff shelf and its twelve-item slip. She finds six wide lids and six smaller ones, then brings the groups outside with a clean empty test jar. The slip and the actual staff shelf stay inside. Asha asks whether twelve means twelve lids that fit. ‘No,’ Orla says. ‘The slip counts items. We need to test which size matches these jars.’"
 "The shelf held six wide and six smaller lids, twelve items in total." :pattern "check the shelf with ?thing" :after #("ask-asha") :reveal #(#(wide board) #(small board) #(jar board)))
 (Beat "test-small" "test-small" asha.id
 "Asha places one smaller lid over the empty test jar without forcing it. It does not cover the opening. Orla asks her to set it back with the smaller group; the jar stays empty. Pavel says a lid that happens to be in the store is not necessarily a lid for this jar. They will try a wide lid on the same opening next."
 "The smaller lid does not cover the opening of the empty test jar." :pattern "test the small lid with ?thing" :after #("check-stock") :reveal #(#(small-fit board)))
 (Beat "test-wide" "test-wide" pavel.id
 "Pavel places one wide lid on the same empty test jar. It covers the opening, and Orla checks that it sits properly without forcing it. Asha removes it and returns it to the wide group. All eight jars are the same opening size for this arrangement. Orla counts six fitting wide lids for eight jars; the six smaller lids are stock but do not fit these openings."
 "The wide lid fits the test jar; six wide lids are available for eight matching jars." :pattern "test the wide lid with ?thing" :after #("test-small") :reveal #(#(wide-fit board)))
 (Beat "ask-choice" "ask-choice" orla.id
 "Orla compares the two agreed possibilities. Asha can take four wide lids and Pavel two, leaving his other two jars empty; or each can take three, leaving one empty jar each. All six fitting lids go out in either plan. The six smaller lids remain on the staff shelf, and Orla will record the change on the stock slip. Pavel asks Asha to choose only after both have said the trade works for them."
 "Four and two or three and three both use all six fitting lids; the smaller six stay." :pattern "ask ?thing about the shares" :after #("test-wide"))
 (Beat "choose-four" "choose-four" asha.id
 "Asha chooses four and Pavel confirms that two will serve his immediate need. Orla gives Asha four wide lids and Pavel two. Their remaining jars stay empty. Orla sets the six smaller lids back on the staff shelf and records six items there on the stock slip. Asha reads the separate note: four wide lids for her, two for Pavel, with two of his jars still empty."
 "Asha receives four wide lids, Pavel two, and six smaller lids remain in stock." :pattern "choose four and two with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(wide archive) #(small shelf.id) #(four asha.id) #(two pavel.id) #(four-note board) #(shelf-note slip.id)))
 (Beat "choose-three" "choose-three" asha.id
 "Asha chooses three each and Pavel confirms that share works for him. Orla gives each three wide lids. Each person leaves one jar empty for later. Orla sets the six smaller lids back on the staff shelf and records six items there on the stock slip. Pavel reads the separate note: three wide lids to each person, with one empty jar each."
 "Asha and Pavel each receive three wide lids; six smaller lids remain in stock." :pattern "choose three each with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(wide archive) #(small shelf.id) #(three-a asha.id) #(three-p pavel.id) #(three-note board) #(shelf-note slip.id)))
 (Beat "finish-four" "finish-four" pavel.id
 "Pavel counts his two lids and Asha counts her four. He names the two jars he will leave empty for now. Orla reads the shelf note: the six smaller lids remain inside, while all six wide ones went out. Asha agrees the four-and-two share was her choice and Pavel's agreement, not a claim that his other jars are covered."
 "Four wide lids went to Asha and two to Pavel; six smaller lids remain on the shelf." :pattern "finish the four and two share with ?thing" :after #("choose-four") :group "ending")
 (Beat "finish-three" "finish-three" pavel.id
 "Pavel counts his three lids and Asha counts hers. Each names one jar to leave empty for now. Orla reads the shelf note: the six smaller lids remain inside, while all six wide ones went out. Pavel agrees the equal share works for him today; neither person claims the remaining empty jar is covered."
 "Three wide lids went to each person; six smaller lids remain on the shelf." :pattern "finish the three each share with ?thing" :after #("choose-three") :group "ending")
 (Beat "ask-access" "ask-access" orla.id
 "You ask to count the shelf yourself. Orla says the food store and Lid Shelf are staff spaces. She manages them and can shift the stock slip, but will keep it with the shelf. She will bring the two lid groups and an empty test jar outside for the group to inspect. Asha says the group can discuss the share without entering the store or treating the slip as a list of fitting sizes."
 "Orla handles the staff shelf and slip while the group checks separate items outside." :pattern "ask ?thing about the store" :after #("ask-orla"))
 (Beat "ask-empty" "ask-empty" asha.id
 "Asha confirms that both sets of four jars are clean and empty. A jar left without a matching lid will remain empty for this arrangement. Pavel says he can label his waiting jars for later rather than put food in them now. Orla agrees to talk about lid fit and the share, not assume what anyone might store in the jars on another day."
 "Uncovered jars stay empty for this arrangement." :pattern "ask ?thing about the empty jars" :after #("ask-asha"))
 (Beat "ask-count" "ask-count" orla.id
 "Orla points to the twelve-item count on the slip. The six wide and six smaller lids account for those twelve items in this scene, but the slip does not say which jar each lid fits. Asha repeats six plus six and asks to see a fit rather than infer it from the count. Orla keeps the two groups separate and offers the same empty jar for both tests."
 "The count of twelve includes two sizes and does not itself establish fit." :pattern "ask ?thing about the count" :after #("check-stock"))
 (Beat "ask-small" "ask-small" asha.id
 "Asha holds the smaller lid above the empty jar and sees the opening around its edge. Orla asks her not to press it down or use it as a cover. Pavel says the six smaller lids may be useful for different jars, so they should remain together on the shelf. Asha puts the test lid back with that group before trying the wide one."
 "The smaller test lid returns to its group because it does not cover this jar." :pattern "ask ?thing about the small lid" :after #("test-small"))
 (Beat "ask-wide" "ask-wide" pavel.id
 "Pavel counts the wide group after the test lid returns: six. Asha counts eight jars in the two sets. They cannot cover all eight jars with these six lids today. Orla asks them to discuss the uncovered jars as part of either share. Pavel says he can leave two empty if Asha needs four now, or leave one empty if they take three each."
 "Six fitting lids leave two of the eight jars empty in either share." :pattern "ask ?thing about the fitting lids" :after #("test-wide"))
 (Beat "ask-consent" "ask-consent" asha.id
 "Asha checks Pavel's offer before choosing. He says both shares work today, although the four-and-two share leaves him with two jars to set aside. Asha says the three-each share leaves her with one empty too. Orla asks them to say the selected numbers aloud before she divides the lids, so no one has to infer agreement from a pile on the board."
 "Pavel agrees to either share before Asha chooses; Orla will repeat the numbers." :pattern "ask ?thing about agreeing" :after #("ask-choice"))
 (Beat "ask-later" "ask-later" pavel.id
 "Pavel says he can leave the jars without lids empty and ask Orla later if more fitting lids become available. Asha agrees to do the same for any jar she leaves uncovered. Orla says the note can record today's share without promising when more lids will arrive. Both people can check again before changing their plans."
 "Pavel and Asha will leave uncovered jars empty and can ask later about more lids." :pattern "ask ?thing about the waiting jars" :after #("ask-choice")))
 :rooms [road.id store.id shelf.id] :closed [store.id shelf.id] :cast {orla.id road.id asha.id road.id pavel.id road.id} :props {slip.id shelf.id board road.id wide None small None jar None wide-fit None small-fit None archive None four None two None three-a None three-p None four-note None three-note None shelf-note None}
 :local {board (Entity "feature" "lid test board" #("board") "A board outside the staff store for the lid fit and share.") wide (Entity "feature" "six wide lids" #("wide lids") "Six lids that fit the test jar before they are shared.") small (Entity "feature" "six smaller lids" #("small lids") "Six lids too small for this jar opening.") jar (Entity "feature" "empty test jar" #("jar") "A clean empty jar with the same opening size as the eight jars.") wide-fit (Entity "item" "wide fit check" #("wide check") "The wide lid covered the test jar opening without force.") small-fit (Entity "item" "small fit check" #("small check") "The smaller lid did not cover the test jar opening.") archive (Entity "feature" "shared lid source" #("source") "The six wide lids have been divided into the named groups.") four (Entity "item" "Asha's four wide lids" #("four lids") "Four fitting wide lids for Asha.") two (Entity "item" "Pavel's two wide lids" #("two lids") "Two fitting wide lids for Pavel.") three-a (Entity "item" "Asha's three wide lids" #("asha lids") "Three fitting wide lids for Asha.") three-p (Entity "item" "Pavel's three wide lids" #("pavel lids") "Three fitting wide lids for Pavel.") four-note (Entity "item" "four and two note" #("note") "Asha has four; Pavel has two and leaves two jars empty.") three-note (Entity "item" "three each note" #("note") "Asha and Pavel each have three and each leaves one jar empty.") shelf-note (Entity "item" "remaining shelf count" #("shelf count") "Six smaller lids remain on the staff shelf after the six wide lids went out.")}
 :fixtures [slip.id board wide small jar wide-fit small-fit archive four two three-a three-p four-note three-note shelf-note] :open-holders {board "on" slip.id "on"} :aliases {orla.id #("orla") asha.id #("asha") pavel.id #("pavel")}
 :answers {"plan" plan-answer "stock" stock-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("basin-edge" "dock-leaf-food-store" "dock-leaf-food-store-lid-shelf" "dock-leaf-food-store-lid-shelf-stock-slip" "orla-finn" "asha-finn" "pavel-cruz") walkthroughs {"finish-four" #("ask orla about the lids" "ask asha about the jars" "check the shelf with orla" "test the small lid with asha" "test the wide lid with pavel" "ask orla about the shares" "choose four and two with asha" "finish the four and two share with pavel") "finish-three" #("ask orla about the lids" "ask asha about the jars" "check the shelf with orla" "test the small lid with asha" "test the wide lid with pavel" "ask orla about the shares" "choose three each with asha" "finish the three each share with pavel")})
(setv optional-walkthroughs {"finish-three" #("ask orla about the lids" "ask orla about the store" "ask asha about the jars" "ask asha about the empty jars" "check the shelf with orla" "ask orla about the count" "test the small lid with asha" "ask asha about the small lid" "test the wide lid with pavel" "ask pavel about the fitting lids" "ask orla about the shares" "ask asha about agreeing" "ask pavel about the waiting jars" "choose three each with asha" "finish the three each share with pavel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
