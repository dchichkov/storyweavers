"A Place on the Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "dock-leaf") shop (village.fact "mirror-embroidery-shop") rail (village.fact "mirror-embroidery-shop-work-rail") clip (village.fact "mirror-embroidery-shop-work-rail-spring-clip") bryn (village.fact "bryn-lake") orla (village.fact "orla-finn") cloth "rail-practice-cloth" holder "rail-plan-holder" single "rail-single-plan" shared "rail-shared-plan" practice "practice-rail" first "first-practice-piece" second "second-practice-piece")
(assert (= road.id (shop.one "street")))
(assert (= shop.id (rail.one "building")))
(assert (= "staff" (get shop.fields "access")))
(assert (= "staff" (get rail.fields "access")))
(assert (shop.allowed? "manage" bryn.id))
(assert (= rail.id (clip.one "kept-at")))
(assert (clip.allowed? "shift" bryn.id))
(assert (in orla.id (bryn.targets "neighbor")))
(defn plan-answer [w] (cond (in "finish-shared" w.story) "Bryn will use the rail for two short turns, leaving a clear space between the pieces." (in "finish-single" w.story) "Bryn will hold Orla's piece alone on the rail, then make room for the other work." True "The work rail plan has not been decided."))
(defn test-answer [w] (cond (in "test-two" w.story) "Two practice pieces fit when Bryn leaves a hand of space between them, but each has less room." True "The group has not yet tested two pieces on the practice rail."))
(defn access-answer [w] "The shop and work rail are staff spaces. Bryn manages them and brings a practice rail outside for the discussion.")
(setv story-type (connected-story "A Place on the Rail" road.id
 "Outside the embroidery shop on Dock Leaf, Bryn and Orla are deciding how to use the work rail. Orla's piece needs a place to hang while Bryn checks its edge; another piece is due a turn too. Bryn has brought a small practice rail outside."
 "Try the space and agree how the two pieces will use the work rail."
 {"finish-single" #("finish-single" "Each piece gets the whole rail in turn.") "finish-shared" #("finish-shared" "The two pieces share the rail for short turns.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
 "Bryn sets a small practice rail on the table outside the shop. ‘The work rail inside holds pieces while I check them,’ they say. ‘Orla's edge needs a look, and I have another piece that needs a turn. I can give each one the whole rail in turn, or divide the space for a short check of both.’ Orla asks how much room is left for a hand between pieces. Bryn offers to try with practice cloth first."
 "Bryn offers separate turns or a divided rail and brings a practice rail outside." :pattern "ask ?thing about the rail")
 (Beat "ask-orla" "ask-orla" orla.id
 "Orla says she wants Bryn to see the full edge of her piece before choosing where the work will begin. ‘I can wait for a full turn, if I know when you will look,’ she says. ‘But if a short check beside the other piece is enough, I can come back after that.’ Bryn says the other work can wait too; the decision is about how much room each check needs, not whose work matters more."
 "Orla can wait for a full turn or accept a short check in shared space." :pattern "ask ?thing about the edge" :after #("ask-bryn"))
 (Beat "test-one" "test-one" bryn.id
 "Bryn clips one piece of practice cloth to the small rail. Orla follows the edge with a finger without pulling it. There is room to lay the whole edge flat and see from one end to the other. Bryn moves the clip and shows how a piece can hang without being folded over the next one. ‘That uses the whole width,’ Orla says. ‘The second piece would need to wait.’"
 "One practice piece leaves the whole edge visible but uses the rail alone." :pattern "test one piece with ?thing" :after #("ask-orla") :reveal #(#(first practice)))
 (Beat "test-two" "test-two" bryn.id
 "Bryn adds a second practice piece at the other end and leaves a hand of space between them. Orla can see a short section of each edge, but neither lies as wide as the single piece did. Bryn keeps the two pieces from touching while moving the clips. ‘I can make a short check this way,’ they say, ‘but for a full edge I would need a separate turn.’ Orla tries pointing to the gap and finds it easy to name."
 "Two practice pieces fit with a gap, but only short sections can be checked." :pattern "test two pieces with ?thing" :after #("test-one") :reveal #(#(second practice)))
 (Beat "choose-single" "choose-single" bryn.id
 "You suggest separate turns. Bryn agrees to put Orla's piece on the work rail alone first, check the whole edge, then take it down before the second piece goes up. Orla will wait for that full check rather than return after a short one. Bryn writes the order on a small card for the holder outside, where Orla can read it without entering the staff shop."
 "Bryn will check Orla's full edge first and give the second piece its own turn." :pattern "choose separate turns with ?thing" :after #("test-two") :group "choice")
 (Beat "choose-shared" "choose-shared" bryn.id
 "You suggest two short checks with the pieces side by side. Bryn agrees to leave a hand of space between them and check only the exposed section of each edge. Orla accepts that the rest of her edge will need another turn. Bryn writes that limit on a small card for the holder outside. ‘If either piece needs more room, I will take the other down before moving it,’ they say."
 "Bryn will check short sections side by side and arrange more time for the rest." :pattern "choose shared space with ?thing" :after #("test-two") :group "choice")
 (Beat "finish-single" "finish-single" bryn.id
 "Bryn takes Orla's piece inside for its full turn and returns with the practice cloth. The card in the outside holder says Orla's edge first, then the second piece. Orla reads it back and knows she can ask Bryn when the full check is done. The second piece has to wait, but each edge gets the whole width. Bryn folds the practice cloth and puts the little rail away."
 "Orla's piece goes first on the full rail; the second waits for its own turn." :pattern "finish separate turns with ?thing" :after #("choose-single") :group "ending" :reveal #(#(single holder) #(first cloth) #(second cloth)))
 (Beat "finish-shared" "finish-shared" bryn.id
 "Bryn takes the two pieces inside and makes the short checks with space between them. They return to tell Orla that the exposed part of her edge is ready for a longer look later. The outside card says the two checks were short and leaves the rest for another turn. Orla reads it and asks Bryn to tell her before that longer check. Both pieces have had attention, but neither has had a full edge check yet."
 "Both pieces got short checks; Orla's remaining edge needs another turn." :pattern "finish shared space with ?thing" :after #("choose-shared") :group "ending" :reveal #(#(shared holder) #(first cloth) #(second cloth)))
 (Beat "ask-access" "ask-access" bryn.id
 "You ask whether you can inspect the work rail inside. Bryn says the shop and rail are staff spaces, and they will handle the work there. The little practice rail is outside so everyone can test the shape of the decision. ‘You can tell me what you notice and ask what I will do inside,’ Bryn says. Orla agrees that seeing the practice does not require touching either person's work."
 "Bryn handles the staff work rail while the group tests a small rail outside." :pattern "ask ?thing about access" :after #("ask-bryn"))
 (Beat "ask-clip" "ask-clip" bryn.id
 "Bryn shows how a clip holds the practice cloth without putting a hole in it. The spring clip for the work rail belongs to the shop and stays with Bryn, who may move it. Orla asks whether one clip can hold two pieces together. ‘I would rather hold them separately so one does not pull the other,’ Bryn says. They return the practice clip to the rail and leave both pieces flat on the table."
 "Bryn may move the shop's spring clip and will keep the pieces separately held." :pattern "ask ?thing about the clip" :after #("ask-bryn"))
 (Beat "ask-gap" "ask-gap" orla.id
 "Orla puts her hand between the two practice pieces. It fits without touching either one. She asks what happens if Bryn needs to move one piece toward the other. Bryn says they will take one down or make a new gap first. The hand is a way to agree on space today, not a fixed measure for every piece. Orla repeats that a full edge still needs more room than the two pieces leave."
 "A hand fits between the two practice pieces; a full edge needs a separate turn." :pattern "ask ?thing about the gap" :after #("test-two"))
 (Beat "ask-width" "ask-width" orla.id
 "Orla holds the practice cloth at its ends before Bryn puts it on the rail. ‘This is not my actual piece,’ she says, ‘but it lets us try the space without moving my work.’ Bryn agrees that the real piece may need a different position. If the practice looks close, they will check the real edge rather than promise it will fit in exactly the same way. Orla puts the cloth back flat and lets Bryn work the clip."
 "The practice cloth can show the space, but Bryn must still check the real piece." :pattern "ask ?thing about the practice cloth" :after #("ask-orla"))
 (Beat "ask-full" "ask-full" orla.id
 "Orla points along the single practice edge from one end to the other. With the whole width available, she can follow it without folding the cloth or moving another piece. Bryn says that is why a full check takes the rail for a turn. Orla asks if she needs to stay while the second piece is checked. ‘No,’ Bryn says, ‘I can tell you when your own edge has been checked.’"
 "A single piece lets Orla follow the full practice edge without a fold." :pattern "ask ?thing about the full edge" :after #("test-one"))
 (Beat "ask-touch" "ask-touch" bryn.id
 "You ask what Bryn will do if the two pieces touch. Bryn says they will stop and separate them before checking an edge. A shared plan does not mean pressing both pieces into whatever space remains. Orla points to the gap between the practice pieces and asks Bryn to leave that much room for the short checks. Bryn agrees to take one piece down if the real pieces do not leave enough space."
 "Bryn will separate touching pieces before checking an edge." :pattern "ask ?thing about touching" :after #("test-two"))
 (Beat "ask-short" "ask-short" orla.id
 "Orla asks what a short check can tell her. Bryn says they can look at the part of the edge that is visible and talk about where to begin, but they cannot claim to have checked the whole length. ‘Tell me which part you saw,’ Orla says. Bryn agrees, and will arrange another turn for the rest if the group chooses shared space. Orla says that is useful as long as the card makes the limit clear."
 "A short check covers the visible section, with the remaining edge still to check." :pattern "ask ?thing about the short check" :after #("test-two"))
 (Beat "ask-card" "ask-card" bryn.id
 "Bryn points to the holder outside the shop. They can put a card there after the group agrees, so Orla can read the plan without going into the staff room. Orla asks that it name the next step, not just say ‘done.’ Bryn agrees: separate turns will name the order, while shared space will say the checks are short and another turn is needed. They leave the holder empty until a choice is made."
 "The outside card will state the agreed order or the limit of the short checks." :pattern "ask ?thing about the card" :after #("test-two"))
 (Beat "ask-return" "ask-return" orla.id
 "Orla considers the shared plan. She can come back to ask Bryn which section was checked, but she does not want to guess when the rest will be ready. Bryn says they will speak with her before the longer check. ‘A card can remind us what is still to do,’ Orla says, ‘but it does not replace that conversation.’ Bryn agrees and leaves room on the card for the next step."
 "Bryn will speak with Orla before a longer check of the remaining edge." :pattern "ask ?thing about returning" :after #("test-two"))
 (Beat "ask-wait" "ask-wait" bryn.id
 "Bryn sets out the cost of separate turns. Orla gets the full width first, so the other piece cannot go on the rail until hers comes down. That makes the first check clear, but the other person waits. With two short checks, both people hear about part of their work sooner, while both still need a later full check. Orla says either plan can be fair if Bryn tells the other person what to expect."
 "Separate turns give full width but make the second piece wait; shared checks leave work for later." :pattern "ask ?thing about waiting" :after #("test-two"))
 (Beat "ask-hand" "ask-hand" orla.id
 "Orla places her hand in the gap again, then moves it away without touching the cloth. She asks you to name what the test showed. You say there is room for a hand between the two practice pieces, but each has less width than when it was alone. Bryn says that is enough to compare these options. They will not treat the size of a hand as a promise that every pair of pieces will fit."
 "The hand shows a gap for this test; it is not a promise about every pair of pieces." :pattern "ask ?thing about a hand of space" :after #("test-two"))
 (Beat "ask-place" "ask-place" bryn.id
 "You ask where the practice rail will go after the decision. Bryn says they will fold the cloth and put the small rail away, then handle the real work inside. Orla asks to read the plan card first. ‘Of course,’ Bryn says. ‘The card stays outside, where you can find it, and the work stays with me until we have agreed what happens next.’ The practice pieces are still on the small rail for one last look."
 "Bryn will put the practice rail away and leave the plan outside for Orla." :pattern "ask ?thing about putting the practice away" :after #("test-two"))
 (Beat "ask-order" "ask-order" bryn.id
 "You ask why Orla's work would go first if the group chooses separate turns. Bryn says Orla is here to discuss the edge now, and the other person has agreed to a later check. The order does not make the second piece less important. Orla asks Bryn to tell that person if the first check takes longer than expected. Bryn agrees and points to the holder where the order can be read."
 "Bryn will tell the other person if Orla's full check takes longer than expected." :pattern "ask ?thing about the order" :after #("test-two")))
 :rooms [road.id] :cast {bryn.id road.id orla.id road.id} :props {cloth road.id holder road.id single None shared None practice road.id first cloth second cloth}
 :local {practice (Entity "feature" "practice rail" #("practice rail") "A small rail for trying the space outside.") first (Entity "item" "first practice piece" #("first piece") "A piece of cloth for trying a full edge.") second (Entity "item" "second practice piece" #("second piece") "A second piece of cloth for trying shared space.") cloth (Entity "feature" "practice cloth" #("cloth") "Two practice pieces for trying the rail without moving either person's work.") holder (Entity "feature" "plan holder" #("holder") "A holder outside the shop for the agreed plan.") single (Entity "item" "separate turns card" #("card") "Orla's full edge first; the second piece has its own turn.") shared (Entity "item" "shared space card" #("card") "Two short checks with a gap; the rest needs another turn.")}
 :fixtures [cloth holder practice first second] :open-holders {cloth "on" practice "on" holder "in"} :aliases {bryn.id #("bryn") orla.id #("orla")}
 :answers {"plan" plan-answer "test" test-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("dock-leaf" "mirror-embroidery-shop" "mirror-embroidery-shop-work-rail" "mirror-embroidery-shop-work-rail-spring-clip" "bryn-lake" "orla-finn") walkthroughs {"finish-single" #("ask bryn about the rail" "ask orla about the edge" "ask orla about the practice cloth" "test one piece with bryn" "test two pieces with bryn" "choose separate turns with bryn" "finish separate turns with bryn") "finish-shared" #("ask bryn about the rail" "ask orla about the edge" "ask orla about the practice cloth" "test one piece with bryn" "test two pieces with bryn" "choose shared space with bryn" "finish shared space with bryn")})
(setv optional-walkthroughs {"finish-shared" #("ask bryn about the rail" "ask bryn about access" "ask bryn about the clip" "ask orla about the edge" "ask orla about the practice cloth" "test one piece with bryn" "ask orla about the full edge" "test two pieces with bryn" "ask orla about the gap" "ask bryn about touching" "ask orla about the short check" "ask bryn about the card" "ask orla about returning" "ask bryn about waiting" "ask orla about a hand of space" "ask bryn about putting the practice away" "ask bryn about the order" "choose shared space with bryn" "finish shared space with bryn")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
