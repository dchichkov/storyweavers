"A Meeting on Dock Leaf"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) dock (village.fact "dock-leaf") mirror (village.fact "mirror-turn") basin (village.fact "basin-edge") bryn (village.fact "bryn-lake") orla (village.fact "orla-finn") asha (village.fact "asha-finn") board "dock-meeting-board" mirror-card "dock-mirror-card" basin-card "dock-basin-card")
(assert (= "paved" (get dock.fields "surface")))
(assert (= "grass" (dock.attribute "verge" "baseline")))
(assert (in mirror.id (dock.targets "joins")))
(assert (in basin.id (dock.targets "joins")))
(assert (= orla.id (asha.one "parent")))
(assert (in orla.id (bryn.targets "neighbor")))
(defn meeting-answer [w] (cond (in "finish-mirror" w.story) "Bryn and Asha met at the Mirror Turn end of Dock Leaf." (in "finish-basin" w.story) "Bryn and Asha met at the Basin Edge end of Dock Leaf." True "The meeting end has not yet been chosen."))
(defn route-answer [w] (cond (in "finish-mirror" w.story) "The card names Mirror Turn as the end to meet and Dock Leaf as the street." (in "finish-basin" w.story) "The card names Basin Edge as the end to meet and Dock Leaf as the street." True "Dock Leaf joins Mirror Turn and Basin Edge; the grass edge alone does not name an end."))
(defn grass-answer [w] "The grass verge is along Dock Leaf; it does not by itself say which junction to use.")
(setv story-type (connected-story "A Meeting on Dock Leaf" dock.id
 "On Dock Leaf, Bryn and Orla are arranging where Asha should meet Bryn after a short errand. The paved street has a grass verge and joins a different road at each end. ‘Meet by the grass’ sounds easy until everyone has to choose an end."
 "Make a meeting instruction that names an end, then test it with Asha."
 {"finish-mirror" #("finish-mirror" "Asha meets Bryn at the Mirror Turn end.") "finish-basin" #("finish-basin" "Asha meets Bryn at the Basin Edge end.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
 "Bryn says they will meet Asha after her short errand. ‘I was going to say meet by the grass on Dock Leaf,’ they say. Orla points out that the grass runs along the street and does not identify an end. Bryn asks you to help them name a junction and check that Asha can follow the instruction. Both ends are possible meeting places; neither requires anyone to enter a shop or a home."
 "Bryn's first instruction names the grass but not an end of Dock Leaf." :pattern "ask ?thing about the meeting")
 (Beat "ask-orla" "ask-orla" orla.id
 "Orla points one way along Dock Leaf. ‘That end joins Mirror Turn,’ she says. She points the other way: ‘That end joins Basin Edge.’ Asha says she knows both road names but would like to hear the full instruction before she sets off. Orla offers to stay here while Bryn and Asha test it, so she can hear where they actually met when they return."
 "Orla names the Mirror Turn and Basin Edge roads at opposite ends." :pattern "ask ?thing about the ends" :after #("ask-bryn"))
 (Beat "check-grass" "check-grass" dock.id
 "You walk a short way along the paved street with Bryn and Asha. The grass verge is still beside you after several steps. Asha stops and asks which end was meant. Bryn admits that ‘by the grass’ has not settled the question. They return to Orla and agree to name the road at the chosen end. The grass can help Asha recognize Dock Leaf, but it cannot replace the junction name."
 "The grass continues along Dock Leaf and does not distinguish its two ends." :pattern "check the grass on ?thing" :after #("ask-orla"))
 (Beat "ask-asha" "ask-asha" asha.id
 "Asha asks what to do if she reaches a junction and Bryn is not there. Bryn says to stay at the named end, away from the path, and call their name. If they cannot find each other, both will return to Orla at the starting point. Asha repeats the plan. Orla asks them to choose the end before leaving, so she knows where they plan to meet and can help if they return separately."
 "Asha will wait at the named end and return to Orla if the meeting fails." :pattern "ask ?thing about finding bryn" :after #("check-grass"))
 (Beat "choose-mirror" "choose-mirror" bryn.id
 "You suggest the Mirror Turn end. Bryn writes ‘Dock Leaf, at Mirror Turn’ on a card and places it on the board for Orla to read. Asha repeats the full instruction, including the street and the junction. Bryn says they will go to that end and wait where Asha can see them. Orla keeps the card in view while Asha takes a separate short walk before the test."
 "The group chooses the Mirror Turn end and records the full instruction." :pattern "choose mirror turn with ?thing" :after #("ask-asha") :group "choice" :reveal #(#(mirror-card board)))
 (Beat "choose-basin" "choose-basin" bryn.id
 "You suggest the Basin Edge end. Bryn writes ‘Dock Leaf, at Basin Edge’ on a card and places it on the board for Orla to read. Asha repeats the full instruction, including the street and the junction. Bryn says they will go to that end and wait where Asha can see them. Orla keeps the card in view while Asha takes a separate short walk before the test."
 "The group chooses the Basin Edge end and records the full instruction." :pattern "choose basin edge with ?thing" :after #("ask-asha") :group "choice" :reveal #(#(basin-card board)))
 (Beat "test-mirror" "test-mirror" asha.id
 "Asha follows Dock Leaf to its Mirror Turn end. Bryn is waiting there, clear of the path. Asha says the junction name aloud before joining them. ‘The grass helped me know I was on Dock Leaf, but the road name told me where to stop,’ she says. They wait there so you can check the meeting before returning to Orla."
 "Asha found Bryn at the Mirror Turn end." :pattern "test the mirror meeting with ?thing" :after #("choose-mirror") :reveal #(#(asha.id mirror.id) #(bryn.id mirror.id)))
 (Beat "test-basin" "test-basin" asha.id
 "Asha follows Dock Leaf to its Basin Edge end. Bryn is waiting there, clear of the path. Asha says the junction name aloud before joining them. ‘The grass helped me know I was on Dock Leaf, but the road name told me where to stop,’ she says. They wait there so you can check the meeting before returning to Orla."
 "Asha found Bryn at the Basin Edge end." :pattern "test the basin meeting with ?thing" :after #("choose-basin") :reveal #(#(asha.id basin.id) #(bryn.id basin.id)))
 (Beat "return-mirror" "return-mirror" asha.id
 "You find Asha and Bryn together at the Mirror Turn end. Asha names Dock Leaf and Mirror Turn; Bryn points back along the paved street. They return together to Orla so she can compare the meeting with the card. The test has used the named end, not merely a place beside grass."
 "Asha and Bryn return from the Mirror Turn end together." :pattern "return from mirror turn with ?thing" :after #("test-mirror") :reveal #(#(asha.id dock.id) #(bryn.id dock.id)))
 (Beat "return-basin" "return-basin" asha.id
 "You find Asha and Bryn together at the Basin Edge end. Asha names Dock Leaf and Basin Edge; Bryn points back along the paved street. They return together to Orla so she can compare the meeting with the card. The test has used the named end, not merely a place beside grass."
 "Asha and Bryn return from the Basin Edge end together." :pattern "return from basin edge with ?thing" :after #("test-basin") :reveal #(#(asha.id dock.id) #(bryn.id dock.id)))
 (Beat "finish-mirror" "finish-mirror" orla.id
 "Orla reads the card: Dock Leaf at Mirror Turn. Asha confirms that she met Bryn there and that they returned together. Bryn says a street and a junction are more useful than a direction to stop at the grass. Orla leaves the card on the board so the chosen end can still be checked. Asha says she would ask again if the meeting place changed."
 "The group met at Mirror Turn and left the instruction visible." :pattern "finish the mirror meeting with ?thing" :after #("return-mirror") :group "ending")
 (Beat "finish-basin" "finish-basin" orla.id
 "Orla reads the card: Dock Leaf at Basin Edge. Asha confirms that she met Bryn there and that they returned together. Bryn says a street and a junction are more useful than a direction to stop at the grass. Orla leaves the card on the board so the chosen end can still be checked. Asha says she would ask again if the meeting place changed."
 "The group met at Basin Edge and left the instruction visible." :pattern "finish the basin meeting with ?thing" :after #("return-basin") :group "ending")
 (Beat "ask-surface" "ask-surface" asha.id
 "Asha points to the paved walking surface and the grass beside it. She says both are useful signs of Dock Leaf, but neither tells her which road she will meet at an end. Bryn asks her not to stand in the path while checking the name. Asha agrees to stop to one side and look for the junction before calling. Orla says she can always return to the starting point if the instruction is unclear."
 "The paving and grass identify the street but do not distinguish its ends." :pattern "ask ?thing about the street" :after #("ask-orla"))
 (Beat "ask-return" "ask-return" bryn.id
 "Bryn explains the return plan again. If Asha reaches the named end and cannot see them, she should call, wait a moment, and return to Orla rather than try the other end without telling anyone. Bryn will do the same. Orla repeats the starting place and says she will remain there during the test. The group will choose a single end before anyone leaves."
 "Both will return to Orla if they cannot find each other at the named end." :pattern "ask ?thing about returning" :after #("ask-asha"))
 (Beat "ask-both" "ask-both" orla.id
 "Orla asks Asha to name both roads again before choosing. Asha points toward Mirror Turn, then toward Basin Edge. Bryn asks whether she has to remember a left or a right. ‘No,’ Orla says. ‘Those depend on the way you are facing. The road names stay on the card.’ Asha reads the names aloud and says she will use the chosen one when she reaches the end."
 "Asha names both roads without relying on left or right." :pattern "ask ?thing about both ends" :after #("ask-orla"))
 (Beat "ask-wait" "ask-wait" asha.id
 "Asha asks where Bryn will stand at the chosen end. Bryn says they will wait where she can see them while leaving the walking path open. If Asha gets there first, she will do the same. Orla asks them not to leave the named junction to look along the other road without telling each other. Both agree that returning to Orla is their shared plan if a call does not bring an answer."
 "Both will keep the path clear at the chosen end and return to Orla if needed." :pattern "ask ?thing about waiting" :after #("ask-asha"))
 (Beat "ask-word" "ask-word" bryn.id
 "Bryn tries the first instruction again: ‘Meet by the grass.’ Asha points to two places along the verge and asks which one. Bryn adds ‘at the Mirror Turn end’ and Asha can now name a single end. Orla reminds them that Basin Edge would work just as well if that is what everyone chose. The point of the test is to agree on one place, not to say one end is the only possible place."
 "Adding a road name identifies one end; either end can be chosen." :pattern "ask ?thing about the words" :after #("check-grass"))
 (Beat "ask-orla-place" "ask-orla-place" orla.id
 "Orla chooses a place beside the board where she can be found on return. Asha asks whether Orla will follow them to the end. ‘No, I will stay here for this test,’ Orla says. ‘If you both return, tell me which road you reached and I can compare it with the card.’ Bryn agrees that the card should remain here rather than go in a pocket during the walk."
 "Orla stays at the board to compare the return with the written instruction." :pattern "ask ?thing about staying" :after #("ask-asha"))
 (Beat "ask-other" "ask-other" asha.id
 "Asha asks whether she should try the other end if Bryn is missing. Bryn says no: going to a second end without telling anyone could make them pass each other. The group has already agreed to call at the chosen end and return to Orla if they cannot meet. Asha repeats that sequence. Orla says the return plan matters for either choice, not only one road."
 "Asha will not switch ends without agreeing a new plan." :pattern "ask ?thing about the other end" :after #("ask-asha"))
 (Beat "ask-read" "ask-read" bryn.id
 "Bryn practices an instruction without writing it: ‘Meet me on Dock Leaf at Basin Edge.’ Asha repeats it and points toward that end. Bryn then says the version with Mirror Turn; Asha points the other way. Orla asks which one they have chosen. ‘Neither yet,’ Bryn says. ‘We are checking that both versions name a place before we pick one.’ The final card will contain only the agreed version."
 "Asha can distinguish both full instructions before the group chooses." :pattern "ask ?thing to practice the words" :after #("ask-asha"))
 (Beat "ask-card" "ask-card" orla.id
 "Orla points to the small board. The card needs two names: Dock Leaf, where the meeting takes place, and the road at the chosen end. Asha asks why the junction alone is not enough. Bryn says naming the street makes clear which side of the junction they mean. They agree to read the whole card aloud before the test and leave it with Orla while they walk."
 "The card will name both Dock Leaf and the road at the chosen end." :pattern "ask ?thing about the card" :after #("ask-asha")))
 :rooms [dock.id mirror.id basin.id] :cast {bryn.id dock.id orla.id dock.id asha.id dock.id} :props {board dock.id mirror-card None basin-card None}
 :local {board (Entity "feature" "meeting board" #("board") "A board for the agreed meeting instruction.") mirror-card (Entity "item" "Mirror Turn meeting card" #("card") "Meet on Dock Leaf at the Mirror Turn end.") basin-card (Entity "item" "Basin Edge meeting card" #("card") "Meet on Dock Leaf at the Basin Edge end.")}
 :fixtures [board mirror-card basin-card] :open-holders {board "on"} :aliases {bryn.id #("bryn") orla.id #("orla") asha.id #("asha") dock.id #("dock leaf")}
 :answers {"meeting" meeting-answer "route" route-answer "grass" grass-answer} :village village))
(setv entry-room dock.id anchor-facts #("dock-leaf" "mirror-turn" "basin-edge" "bryn-lake" "orla-finn" "asha-finn") walkthroughs {"finish-mirror" #("ask bryn about the meeting" "ask orla about the ends" "check the grass on dock leaf" "ask asha about finding bryn" "choose mirror turn with bryn" "test the mirror meeting with asha" "go to mirror turn" "return from mirror turn with asha" "go to dock leaf" "finish the mirror meeting with orla") "finish-basin" #("ask bryn about the meeting" "ask orla about the ends" "check the grass on dock leaf" "ask asha about finding bryn" "choose basin edge with bryn" "test the basin meeting with asha" "go to basin edge" "return from basin edge with asha" "go to dock leaf" "finish the basin meeting with orla")})
(setv optional-walkthroughs {"finish-basin" #("ask bryn about the meeting" "ask orla about the ends" "ask asha about the street" "ask orla about both ends" "check the grass on dock leaf" "ask asha about finding bryn" "ask bryn about returning" "ask asha about waiting" "ask bryn about the words" "ask orla about staying" "ask asha about the other end" "ask bryn to practice the words" "ask orla about the card" "choose basin edge with bryn" "test the basin meeting with asha" "go to basin edge" "return from basin edge with asha" "go to dock leaf" "finish the basin meeting with orla")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
