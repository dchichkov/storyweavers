"One Piece Two Plans"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      card (village.fact "usha-patel-dough-card") usha (village.one card.id "owner") home (village.one card.id "kept-at")
      kiran (village.fact "kiran-patel") meera (village.fact "meera-patel") room (village.fact "haw-lane-lunch-room")
      steps (village.one room.id "street") gorse (village.fact "gorse-way") dough "practice-dough" two "two-dough-portions" four "four-dough-portions")
(assert (= "scrape" (get card.fields "use")))
(assert (= (village.initial-placement card.id) #(home.id "hook")))
(assert (card.allowed? "shift" usha.id))
(assert (card.allowed? "lend" usha.id))
(assert (in usha.id (kiran.targets "parent")))
(assert (in usha.id (meera.targets "parent")))
(assert (= "public" (get room.fields "access")))
(assert (room.allowed? "manage" usha.id))
(assert (in gorse.id (steps.targets "joins")))
(defn portion-answer [w]
  (cond (in "finish-two" w.story) "Two larger portions are on the tray for four people to share in pairs." (in "finish-four" w.story) "Four smaller portions are on the tray, one for each person." (in "choose-two" w.story) "The group chose one cut for two larger portions." (in "choose-four" w.story) "The group chose three cuts for four smaller portions." True "The group has not chosen how to divide the dough."))
(defn card-answer [w]
  (cond (in "ask-card" w.story) "Usha kept her own dough card and offered to show its edge." True "Usha has her dough card."))
(defn count-answer [w]
  (cond (in "ask-people" w.story) "Kiran counted four people and left any sharing partners undecided." True "The people have not been counted together."))
(defn weight-answer [w]
  (cond (in "ask-equal" w.story) "Meera said the paper fold shows cut order, not the weight of dough." True "The group has not discussed how to compare the pieces."))

(setv story-type
 (connected-story "One Piece Two Plans" room.id
 "At the public Haw Lane Lunch Room, Usha has one piece of dough and her own dough card. Kiran and Meera want to help plan bread for four people. The piece can become two larger rolls to share or four smaller rolls, but not both."
 "Compare the cutting order and choose how many portions to make."
 {"finish-two" #("finish-two" "Two larger portions are ready to share in pairs.") "finish-four" #("finish-four" "Four smaller portions are ready, one for each person.")}
 #(
  (Beat "ask-usha" "ask-usha" usha.id
   "Usha has brought one piece of dough and her own dough card to a table at the public lunch room. ‘Kiran wants to help with a small bread lesson,’ she says. ‘We can divide this piece into two larger rolls or four smaller ones. The card is mine, and I'll use it for the final cuts. Let's find out who will eat and what Kiran wants to practice before we choose.’ Meera offers to help count."
   "Usha can divide one piece of dough into two large rolls or four small ones." :pattern "ask ?thing about the dough")
  (Beat "ask-kiran" "ask-kiran" kiran.id
   "Kiran puts two fingers on the clean table, then four. ‘With four I can give one to each person at the table. With two we would need to share each one,’ they say. Meera asks which is easier to cut evenly. ‘Two, if we cut once. Four, if we cut both halves again,’ Kiran replies. Usha says they can practice the order on paper before touching the dough."
   "Kiran wants either four separate rolls or two rolls to share in pairs." :pattern "ask ?thing about the rolls" :after #("ask-usha"))
  (Beat "ask-meera" "ask-meera" meera.id
   "Meera folds a scrap in half, then folds each half again. She opens it to show four spaces. ‘The second cut needs to divide each half, not take another piece from the middle,’ she says. Kiran moves two paper pieces aside after the first fold and points to where each second cut would go. Usha reminds them that paper shows an order but does not prove that pieces of real dough are equal in weight."
   "Meera showed the order for four pieces with paper, without claiming equal weights." :pattern "ask ?thing about dividing four" :after #("ask-kiran"))
  (Beat "check-card" "check-card" usha.id
   "Usha holds her dough card so Kiran can see its straight edge. It is a small card she uses to scrape and divide; it normally hangs at her home. She may lend it, but today she keeps it for the final cuts. Kiran practices pointing where a cut should begin without putting a hand under the edge. Usha sets the card beside the dough. The group has not yet chosen how many rolls to make."
   "Usha kept her own dough card and showed its straight working edge." :pattern "check the card with ?thing" :after #("ask-meera"))
  (Beat "ask-first" "ask-first" kiran.id
   "Kiran asks Meera to point to the first cut on the paper. Meera points across the middle and then stops. ‘For either plan, that first cut makes two halves,’ she says. Kiran puts one finger beside each half. If they choose four, each half gets another cut; if they choose two, neither does. Usha keeps the card beside the actual dough while the children compare the two orders. The first step can be shared even though the finished portions differ."
   "Kiran and Meera found the first cut common to both plans." :pattern "ask ?thing about the first cut" :after #("check-card"))
  (Beat "ask-table" "ask-table" usha.id
   "Usha checks that the bread lesson occupies one end of the table and leaves the way to the lunch room door clear. A person can pass without leaning across the dough. Meera moves her paper scraps to her own side, and Kiran puts the count sheet beside the clean tray. ‘The paper can help us plan, but it doesn't go on the food,’ Usha says. They leave the places clear until the group has chosen how many portions to shape."
   "Usha kept the public way clear and the paper plan separate from the dough." :pattern "ask ?thing about the table" :after #("check-card"))
  (Beat "choose-two" "choose-two" usha.id
   "The group chooses two larger rolls. Kiran asks Usha to divide the piece once through the middle, and Meera will check that the two parts look close in size. Usha keeps the card. This early choice makes two portions for people to share in pairs; the dough will not also make four separate small rolls from the same piece. Kiran points to the cut before Usha makes it."
   "The group chose one cut to make two larger portions for sharing." :pattern "choose two rolls with ?thing" :after #("check-card") :group "cut")
  (Beat "choose-four" "choose-four" usha.id
   "The group chooses four smaller rolls. Kiran asks Usha to divide the dough in half and then divide each half again. Meera will keep the four places clear so each piece can be seen. Usha keeps the card. This early choice makes one small portion for each person; the same dough will not also make two large rolls. Kiran points to each cut before Usha makes it."
   "The group chose three cuts to make four smaller portions." :pattern "choose four rolls with ?thing" :after #("check-card") :group "cut")
  (Beat "divide-two" "divide-two" kiran.id
   "Kiran points to the middle. Usha presses the card down once, then lifts it without dragging either piece. Meera puts the two halves side by side. One looks slightly wider, so Usha adjusts the pieces before she makes the rolls. ‘We checked by looking, not by a scale,’ Meera says. Kiran agrees to tell the table there will be two rolls to share, rather than calling them four separate rolls."
   "Usha divided and adjusted two portions; Kiran will describe them as two to share." :pattern "divide the dough in two with ?thing" :after #("choose-two") :reveal #(#(dough two)))
  (Beat "divide-four" "divide-four" kiran.id
   "Kiran points to the middle. Usha presses the card down once, then cuts each half again. Meera moves the four pieces apart so Kiran can count without touching the same one twice. One piece looks smaller, and Usha adjusts it before she makes the rolls. ‘Four pieces, checked by looking,’ Meera says. Kiran agrees that each person will have one small roll rather than half of a larger one."
   "Usha divided and adjusted four portions; Kiran counted one for each person." :pattern "divide the dough in four with ?thing" :after #("choose-four") :reveal #(#(dough four)))
  (Beat "finish-two" "finish-two" usha.id
   "Usha shapes the two larger pieces and sets them on the baking tray. Kiran puts two marks on their own scrap to remember that each roll is for a pair. Meera asks who will share with whom; the people at the table can decide when the bread is ready. The single piece has become two portions, and the group will not promise four separate rolls. Usha wipes her card and keeps it with her own tools."
   "Two larger portions are on the tray for the group to share in pairs." :pattern "finish the two roll plan with ?thing" :after #("divide-two") :group "ending")
  (Beat "finish-four" "finish-four" usha.id
   "Usha shapes the four smaller pieces and sets them on the baking tray. Kiran puts four marks on their own scrap to remember one for each person. Meera counts the spaces between the pieces so none is hidden behind another. The single piece has become four portions, and the group will not promise two larger rolls. Usha wipes her card and keeps it with her own tools."
   "Four smaller portions are on the tray, one for each person at the table." :pattern "finish the four roll plan with ?thing" :after #("divide-four") :group "ending")
  (Beat "ask-card" "ask-card" usha.id
   "You ask to keep the dough card while the group talks. Usha says it belongs to her and she needs it for the cuts. ‘I can show you the edge, and I can lend it for a particular practice if we agree. I don't want anyone to take it without asking,’ she says. Kiran keeps their hands clear while Usha turns the card. The tool can be seen by the whole group without changing who controls it."
   "Usha kept her card and offered to show its edge." :pattern "ask ?thing about lending the card" :after #("ask-usha"))
  (Beat "ask-people" "ask-people" kiran.id
   "You ask who the rolls are for. Kiran counts four people at the table, touching one place for each rather than touching the dough. ‘If there are two rolls, each pair can decide how to share. If there are four, each person can have one,’ they say. Meera asks whether the people have already chosen partners. Kiran says no. The two-roll plan would leave that agreement for later instead of assigning it now."
   "Kiran counted four people and left the choice of sharing partners open." :pattern "ask ?thing about the people" :after #("ask-kiran"))
  (Beat "ask-equal" "ask-equal" meera.id
   "You ask whether a fold in paper tells you the weight of dough. Meera says no. She can use the fold to remember the order of cuts, but the two halves need a separate check. Usha says the group can compare the pieces by sight for this lesson and describe the result honestly. If an exact weight is needed later, someone must use a suitable scale rather than calling a paper fold a weighing test."
   "Meera distinguished a paper cutting order from a check of dough weight." :pattern "ask ?thing about equal pieces" :after #("ask-meera"))
  (Beat "ask-hand" "ask-hand" usha.id
   "Usha asks Kiran where their hand should be while she presses the card down. Kiran points to the table beside the dough, away from the edge. Usha agrees to wait until Kiran has moved their hand before making a cut. You practice saying ‘ready’ and watching the hand move, with the card held above the table. The group can use the same clear signal whether it chooses one cut or three."
   "Usha and Kiran practiced a ready signal before the card is used." :pattern "ask ?thing about the ready signal" :after #("check-card"))
  (Beat "ask-edge" "ask-edge" kiran.id
   "Kiran asks why Usha holds the card straight rather than using its corner. Usha presses the edge gently against a paper strip. It makes one line, while the corner makes only a point. Kiran asks if the same edge is used for scraping. ‘Yes, but I clean it between jobs,’ Usha says. She wipes her own card after the paper practice. The demonstration has not divided the actual dough."
   "Kiran saw the straight edge make a line and Usha kept her card clean." :pattern "ask ?thing about the straight edge" :after #("check-card"))
  (Beat "ask-space" "ask-space" meera.id
   "Meera lays four paper squares on the tray with a gap between each. Then she replaces them with two larger squares. Both sets fit the practice space, but they leave different gaps. Usha says she will place the real pieces on her baking tray herself after the choice. Kiran can count the portions without putting paper on the dough. The paper is a plan for space, not part of the food."
   "Meera compared two large and four small spaces without putting paper on the dough." :pattern "ask ?thing about the tray space" :after #("check-card"))
  (Beat "ask-wipe" "ask-wipe" usha.id
   "You ask what happens to the card after the dough is divided. Usha says she will wipe it and keep it with her own tools. Kiran offers a clean cloth; Usha accepts it after the cuts, not before touching the dough. Meera asks if the cloth should go on the tray. Usha says no, it has a separate place. The group has a return plan for the tool regardless of the number of portions."
   "Usha will wipe and keep her dough card after the chosen cuts." :pattern "ask ?thing about cleaning the card" :after #("check-card"))
  (Beat "ask-change" "ask-change" kiran.id
   "You ask what happens if the group cuts two pieces and then decides it wanted four. Kiran says Usha could cut each half again, but the choice should be made before making the rolls and after asking the people who will eat. ‘We shouldn't announce four and then leave them with two,’ they say. Usha agrees to repeat the chosen count aloud before she starts. The decision can change by agreement, but the group must not pretend both plans happened."
   "Kiran wants the chosen count said aloud before Usha cuts." :pattern "ask ?thing about changing the count" :after #("check-card")))
 :rooms [room.id steps.id gorse.id]
 :cast {usha.id room.id kiran.id room.id meera.id room.id}
 :props {card.id usha.id dough room.id two room.id four room.id}
 :local {dough (Entity "feature" "the dough" #("dough") "One piece for the bread lesson.") two (Entity "feature" "the two portion places" #("two places") "The places for two larger portions.") four (Entity "feature" "the four portion places" #("four places") "The places for four smaller portions.")}
 :fixtures [card.id dough two four]
 :aliases {usha.id #("usha") kiran.id #("kiran") meera.id #("meera")}
 :answers {"portion" portion-answer "card" card-answer "count" count-answer "weight" weight-answer}
 :village village))
(setv entry-room room.id anchor-facts #("usha-patel-dough-card" "usha-patel" "gorsewell-23-well-steps" "kiran-patel" "meera-patel" "haw-lane-lunch-room" "well-steps")
 walkthroughs {"finish-two" #("ask usha about the dough" "ask kiran about the rolls" "ask meera about dividing four" "check the card with usha" "choose two rolls with usha" "divide the dough in two with kiran" "finish the two roll plan with usha") "finish-four" #("ask usha about the dough" "ask kiran about the rolls" "ask meera about dividing four" "check the card with usha" "choose four rolls with usha" "divide the dough in four with kiran" "finish the four roll plan with usha")})
(setv optional-walkthroughs {"finish-four" #("ask usha about the dough" "ask usha about lending the card" "ask kiran about the rolls" "ask kiran about the people" "ask meera about dividing four" "ask meera about equal pieces" "check the card with usha" "ask usha about the ready signal" "ask kiran about the straight edge" "ask meera about the tray space" "ask usha about cleaning the card" "ask kiran about changing the count" "ask kiran about the first cut" "ask usha about the table" "choose four rolls with usha" "divide the dough in four with kiran" "finish the four roll plan with usha")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
