"The Fourth Bottle"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "milk-row") dairy (village.fact "milk-row-dairy") crate (village.fact "milk-row-dairy-bottle-crate") tag (village.fact "milk-row-dairy-bottle-crate-stock-tag") lia (village.fact "lia-kent") mel (village.fact "mel-kent") bina (village.fact "bina-gray") board "dairy-count-board" first "dairy-first-bottle" second "dairy-second-bottle" third "dairy-third-bottle" fourth "dairy-fourth-bottle" shelf "dairy-count-shelf" reserve "dairy-reserve-place" count-three "dairy-three-count-note" count-four "dairy-four-count-note" tag-four "dairy-tag-four" tag-three "dairy-tag-three" old-tag "dairy-tag-old-four")
(assert (= road.id (dairy.one "street")))
(assert (= dairy.id (crate.one "building")))
(assert (= "public" (get dairy.fields "access") (get crate.fields "access")))
(assert (dairy.allowed? "manage" lia.id))
(assert (= crate.id (tag.one "kept-at")))
(assert (tag.allowed? "shift" lia.id))
(assert (= lia.id (mel.one "parent")))
(assert (in bina.id (lia.targets "neighbor")))
(defn count-answer [w]
  (when (not (in "count-crate" w.story))
    (return "The crate count has not yet been checked."))
  (setv place (.get w.positions fourth)
        count (sum (gfor bottle #(first second third fourth) (= (.get w.positions bottle) crate.id)))
        amount (.get {3 "Three" 4 "Four"} count (str count))
        counted f"{amount} bottles are in the crate.")
  (+ counted (cond (= place crate.id) " That includes the one found on the shelf."
                   (= place reserve) " The fourth is reserved for Bina beside it."
                   (= place shelf) " The fourth is on the side shelf."
                   True " The tag still says four.")))
(defn tag-answer [w] "The stock tag belongs to the dairy and stays with the crate; Lia can change it for the checked count.")
(defn bottle-answer [w] (cond (= (.get w.positions fourth) crate.id) "The found bottle is in the crate." (= (.get w.positions fourth) reserve) "The found bottle is reserved for Bina beside the crate." (= (.get w.positions fourth) shelf) "The fourth bottle is on the side shelf, where Mel found it." True "The fourth bottle has not yet been found."))
(setv story-type (connected-story "The Fourth Bottle" road.id
 "At Milk Row Dairy, Lia's crate tag says four bottles, but Mel sees only three in the crate. Bina is waiting to choose whether to take a bottle today. Before they change the count or make a promise, the group will look for the missing fourth bottle."
 "Count the crate, find the fourth bottle, and agree where it should go."
 {"finish-crate" #("finish-crate" "The fourth bottle returns to the crate, making four there.") "finish-reserve" #("finish-reserve" "The fourth bottle is reserved for Bina, leaving three in the crate.")}
 #(
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia welcomes Mel and Bina to the public dairy. ‘The bottle crate tag says four,’ she says, ‘but Mel thinks there are only three here. We should count what is actually in the crate and look for the other bottle before changing the tag.’ Bina says she may want a bottle today but will wait for the check. Lia asks Mel to count aloud while she keeps the bottles steady."
 "Lia will count the crate and look for the missing bottle before changing the tag." :pattern "ask ?thing about the crate")
 (Beat "visit-crate" "visit-crate" lia.id
 "Lia leads the group to the public Bottle Crate. Its stock tag belongs to the dairy and stays with the crate; Lia can shift it when she changes the count. A side shelf and a separate waiting place for a reserved bottle are nearby. Mel can see the crate without reaching across the bottles. Bina waits to one side and says she will decide about a bottle after the group finds out what is available."
 "Lia brings the group to the public crate and keeps its stock tag there." :pattern "visit the crate with ?thing" :after #("ask-lia") :reveal #(#(lia.id crate.id) #(mel.id crate.id) #(bina.id crate.id) #(board crate.id) #(first crate.id) #(second crate.id) #(third crate.id) #(shelf crate.id) #(reserve crate.id)))
 (Beat "count-crate" "count-crate" mel.id
 "Mel points while Lia steadies the bottles: one, two, three in the crate. The tag says four. Bina asks whether that means a bottle has been taken. Lia says they only know the count and tag differ; they have not yet shown where the fourth bottle went. Mel suggests checking the side shelf before changing a number. Lia agrees and leaves the three together in the crate."
 "Mel counted three in the crate against a tag of four; the fourth is not yet found." :pattern "count the crate with ?thing" :after #("visit-crate"))
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina says she would like one bottle if there is one available, but does not want the missing one invented to make the numbers agree. ‘If you find it, I can take it today or leave it in the crate,’ she says. Lia asks Bina to choose only after the bottle is found and checked. Mel points toward the side shelf, where a folded cloth partly covers the surface."
 "Bina can take the found bottle or leave it in the crate after the check." :pattern "ask ?thing about a bottle" :after #("count-crate"))
 (Beat "find-fourth" "find-fourth" mel.id
 "Mel points to the side shelf. Lia lifts the folded cloth and finds one closed bottle behind it. Mel counts again: three in the crate and one on the shelf make four bottles found. Lia says the four on the tag counted bottles, but did not say all four were in the crate. They leave the found bottle on the shelf while Bina decides whether to take it."
 "Mel found the fourth bottle on the side shelf; three remain in the crate." :pattern "check the side shelf with ?thing" :after #("ask-bina") :reveal #(#(fourth shelf)))
 (Beat "ask-choice" "ask-choice" lia.id
 "Lia checks the found bottle is closed and asks Bina what she wants. Bina can leave it to return to the crate, making four there, or reserve it for herself while Lia records three in the crate and one beside it. Mel says both plans account for the same four bottles, but the crate count differs. Lia agrees to change the tag to the actual crate count, with a separate note if one is reserved."
 "Bina can return the fourth bottle to the crate or reserve it separately." :pattern "ask ?thing about the two places" :after #("find-fourth"))
 (Beat "choose-crate" "choose-crate" bina.id
 "Bina chooses to leave the bottle for the crate. Lia moves it from the side shelf into the crate and counts with Mel. There are four in the crate. Bina says she can decide about buying one another time. Lia changes the crate tag to four and records on the board where they found the bottle."
 "The found bottle returns to the crate, making four there." :pattern "choose the crate with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(fourth crate.id) #(count-four board) #(old-tag board) #(tag-four tag.id)))
 (Beat "choose-reserve" "choose-reserve" bina.id
 "Bina chooses to reserve the found bottle. Lia puts it in the separate waiting place and records Bina's agreement to collect it today. Mel counts the crate again: three there, one reserved beside it. Lia changes the crate tag to three and puts the separate reservation note on the board. The total found is still four, but the reserved bottle is not counted as sitting in the crate."
 "Bina reserves the fourth bottle; three remain in the crate." :pattern "choose the reservation with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(fourth reserve) #(count-three board) #(old-tag board) #(tag-three tag.id)))
 (Beat "finish-crate" "finish-crate" mel.id
 "Mel counts the crate again with Lia: four bottles, matching the changed tag. She points to the note that says one was found on the side shelf and returned. Bina leaves without keeping one today. Lia says the first count was useful because it named a difference, even though it did not prove a bottle had been taken. The found bottle remains in the crate."
 "Four bottles are in the crate; Bina did not reserve one." :pattern "finish the crate count with ?thing" :after #("choose-crate") :group "ending" :reveal #(#(bina.id road.id)))
 (Beat "finish-reserve" "finish-reserve" mel.id
 "Mel counts three in the crate and points to the separate bottle for Bina. Lia reads the tag and reservation note together: three in the crate, one reserved, four found. Bina confirms she will collect her bottle today. Lia says a crate count and a total can both be right when they name different places. The reserved bottle remains separate until Bina collects it."
 "Three bottles are in the crate and one remains reserved for Bina." :pattern "finish the reservation count with ?thing" :after #("choose-reserve") :group "ending")
 (Beat "ask-tag" "ask-tag" lia.id
 "You ask whether Mel can take the stock tag to look at it. Lia says it belongs to the dairy and stays with the crate. She can show Mel the number there. Bina asks whether the tag can also tell her who handled each bottle. ‘It records the crate count,’ Lia says. ‘We can ask whoever saw the bottles to learn anything else.’"
 "Lia keeps the dairy stock tag with the crate and can change its count." :pattern "ask ?thing about the tag" :after #("visit-crate"))
 (Beat "ask-count" "ask-count" mel.id
 "Mel shows how she pointed to each bottle once while Lia held the crate steady. ‘One, two, three on the first count,’ she says. Bina saw her point once to each bottle. Lia says the first count gave them a number to check against the tag and a reason to look elsewhere."
 "Mel explains how she made the first count of three." :pattern "ask ?thing about counting" :after #("count-crate"))
 (Beat "ask-shelf" "ask-shelf" lia.id
 "Lia points to the side shelf and then to the crate. A bottle on either can count toward the dairy's total. Mel says a count for the crate needs its own check. Bina asks which place the tag names. Lia points to where it stays, right on the crate."
 "The side shelf and crate are distinct places for the count." :pattern "ask ?thing about the shelf" :after #("ask-bina"))
 (Beat "ask-three" "ask-three" mel.id
 "Mel points to the first three bottles she counted. Lia agreed to leave those three in the crate while the group looked elsewhere. Bina asks how Mel can show which bottles she counted first. Mel points to those same three in the crate."
 "The three bottles from the first count are still together in the crate." :pattern "ask ?thing about the three bottles" :after #("count-crate"))
 (Beat "ask-cloth" "ask-cloth" bina.id
 "Bina points to the folded cloth. ‘From where I first stood I could only see the cloth,’ she says. She asks Lia to do any checking behind it. Mel wants to know where a bottle was when they found it, so it can be counted in the right place."
 "The cloth hides part of the shelf from Bina's first view." :pattern "ask ?thing about the cloth" :after #("ask-bina"))
 (Beat "ask-fourth" "ask-fourth" lia.id
 "Lia reminds Mel where they found the closed bottle. At that point three were in the crate and one stood on the shelf. Bina asks whether their total was already four at that point. ‘Yes,’ says Lia. ‘Three in the crate and one on the shelf.’ Mel points to each place as Lia names it."
 "The shelf bottle belongs in the total but not in the crate count while it stays on the shelf." :pattern "ask ?thing about the found bottle" :after #("find-fourth"))
 (Beat "ask-reservation" "ask-reservation" bina.id
 "Bina asks what a reservation for the found bottle would mean. Lia says she will place it separately and write Bina's name and today's collection on the note. It will remain at the dairy until Bina takes it; the note is not a claim that she has already collected it. Bina says she can collect today if she chooses that plan. Mel will count the three bottles remaining in the crate."
 "A reservation keeps the bottle separate for Bina's collection today." :pattern "ask ?thing about the reservation" :after #("ask-choice"))
 (Beat "ask-four" "ask-four" mel.id
 "Mel considers returning the shelf bottle to the crate. She can then count all four together and Lia can leave a checked four on the tag. Bina says that would leave her free to decide about buying one later, without a bottle being held for her now. Lia agrees that the note should say what changed, so a later reader understands why the earlier count was different."
 "Returning the bottle would make four in the crate with none reserved." :pattern "ask ?thing about four in the crate" :after #("ask-choice"))
 (Beat "ask-total" "ask-total" mel.id
 "Mel recalls the first count after the search. ‘Three in the crate and one from the shelf. Four altogether.’ Bina asks whether the tag can say four in both plans. Lia asks her to look at what it counts. If the found bottle sits in its own place, the crate has three and the note accounts for the fourth."
 "The total of four is distinct from the count actually in the crate." :pattern "ask ?thing about the total" :after #("find-fourth")))
 :rooms [road.id dairy.id crate.id] :cast {lia.id road.id mel.id road.id bina.id road.id} :props {tag.id crate.id board None first None second None third None fourth None shelf None reserve None count-three None count-four None tag-four None tag-three None old-tag tag.id}
 :local {old-tag (Entity "item" "earlier four count" #("earlier count") "The tag showed four before Mel checked the crate.") tag-four (Entity "item" "four bottle count" #("count") "The checked crate count is four.") tag-three (Entity "item" "three bottle count" #("count") "The checked crate count is three; one bottle is reserved separately.") board (Entity "feature" "count board" #("board") "A board for the checked crate count and reservation note.") first (Entity "item" "first crate bottle" #("first bottle") "The first closed bottle Mel counted.") second (Entity "item" "second crate bottle" #("second bottle") "The second closed bottle Mel counted.") third (Entity "item" "third crate bottle" #("third bottle") "The third closed bottle Mel counted.") fourth (Entity "item" "found fourth bottle" #("fourth bottle") "The closed bottle found on the side shelf.") shelf (Entity "feature" "side shelf" #("side shelf") "The place where the fourth bottle was found behind a folded cloth.") reserve (Entity "feature" "reserved bottle place" #("reserved place") "A separate place beside the crate for Bina's bottle.") count-three (Entity "item" "three and one note" #("note") "Three bottles in the crate; one found bottle reserved for Bina today.") count-four (Entity "item" "four in crate note" #("note") "Four bottles in the crate after the shelf bottle was returned.")}
 :fixtures [tag.id board first second third fourth shelf reserve count-three count-four old-tag tag-four tag-three] :open-holders {board "on" shelf "on" reserve "on" tag.id "on"} :aliases {lia.id #("lia") mel.id #("mel") bina.id #("bina") crate.id #("bottle crate")}
 :answers {"count" count-answer "tag" tag-answer "bottle" bottle-answer} :village village))
(setv entry-room road.id anchor-facts #("milk-row" "milk-row-dairy" "milk-row-dairy-bottle-crate" "milk-row-dairy-bottle-crate-stock-tag" "lia-kent" "mel-kent" "bina-gray") walkthroughs {"finish-crate" #("ask lia about the crate" "visit the crate with lia" "go to milk row dairy" "go to bottle crate" "count the crate with mel" "ask bina about a bottle" "check the side shelf with mel" "ask lia about the two places" "choose the crate with bina" "finish the crate count with mel") "finish-reserve" #("ask lia about the crate" "visit the crate with lia" "go to milk row dairy" "go to bottle crate" "count the crate with mel" "ask bina about a bottle" "check the side shelf with mel" "ask lia about the two places" "ask bina about the reservation" "ask mel about four in the crate" "choose the reservation with bina" "finish the reservation count with mel")})
(setv optional-walkthroughs {"finish-reserve" #("ask lia about the crate" "visit the crate with lia" "go to milk row dairy" "go to bottle crate" "ask lia about the tag" "count the crate with mel" "ask mel about counting" "ask mel about the three bottles" "ask bina about a bottle" "ask lia about the shelf" "ask bina about the cloth" "check the side shelf with mel" "ask mel about the total" "ask lia about the found bottle" "ask lia about the two places" "ask bina about the reservation" "ask mel about four in the crate" "choose the reservation with bina" "finish the reservation count with mel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
