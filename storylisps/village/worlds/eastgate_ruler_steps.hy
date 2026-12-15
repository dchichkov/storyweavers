"Three Steps of a Ruler"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "market-walk") home (village.fact "eastgate-23-market-walk") enzo (village.fact "enzo-lane") ciro (village.fact "ciro-lane") reem (village.fact "reem-moss") ruler (village.fact "enzo-lane-pocket-ruler") table "ruler-steps-table" strip "ruler-steps-strip" first "ruler-first-mark" second "ruler-second-mark" third "ruler-third-mark" long-card "ruler-long-record" fold-card "ruler-fold-record" folded "ruler-folded-strip")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= enzo.id (ruler.one "owner")))
(assert (= home.id (ruler.one "kept-at")))
(assert (ruler.allowed? "lend" enzo.id))
(assert (= enzo.id (ciro.one "parent")))
(assert (in reem.id (enzo.targets "neighbor")))
(defn measure-answer [w] (cond (in "check-third" w.story) "All three marks are visible; three equal four-unit steps reach twelve units." (in "check-second" w.story) "The first and second marks are visible; two equal steps reach eight units." (in "check-first" w.story) "Only the first mark is visible; it is four units from the start." True "The strip has not yet been stepped off with the ruler."))
(defn result-answer [w] (cond (in "finish-long" w.story) "The twelve-unit strip remains straight as a guide; Ciro recorded the three steps." (in "finish-fold" w.story) "Ciro folded the strip at the eight-unit mark; four units remain as a flap." True "Ciro has not chosen what to make from the marked strip."))
(defn ruler-answer [w] (cond (= (.get w.positions ruler.id) ciro.id) "Ciro has Enzo's ruler on loan for the measured steps." (in "ask-enzo" w.story) "Enzo has his ruler back after lending it to Ciro." True "Enzo has his pocket ruler; he has not yet lent it."))
(setv story-type (connected-story "Three Steps of a Ruler" road.id
 "Outside their home on Market Walk, Ciro wants to mark a paper strip longer than the short part of Enzo's pocket ruler he can use as a repeated step. Enzo offers the ruler and asks him to keep the end of each step in place before moving it."
 "Mark three equal steps, check the total, and choose how to use the strip."
 {"finish-long" #("finish-long" "The strip stays straight as a twelve-unit guide.") "finish-fold" #("finish-fold" "The strip folds at the eight-unit mark.")}
 #(
 (Beat "ask-enzo" "ask-enzo" enzo.id
 "Enzo lends Ciro his pocket ruler outside the family home. The part they will repeat is four units from the start mark to the four mark. ‘This strip needs three of those steps,’ Enzo says. ‘Put a mark at each end before you move the ruler, or a gap or overlap could change the total.’ Reem offers to check Ciro's marks without moving his ruler."
 "Enzo lends his ruler and proposes three repeated four-unit steps." :pattern "ask ?thing about the ruler" :reveal #(#(ruler.id ciro.id)))
 (Beat "ask-ciro" "ask-ciro" ciro.id
 "Ciro lays a long paper strip on the table. He points to the start of the ruler and the four mark. ‘I can use this part again if I put the start at my last mark,’ he says. Reem asks him to make each step visible rather than move the ruler by eye. Ciro picks up a pencil and says he will check each new start before marking the next end."
 "Ciro will put the start of the ruler at each last mark." :pattern "ask ?thing about the strip" :after #("ask-enzo"))
 (Beat "check-first" "check-first" ciro.id
 "Ciro puts the start of the ruler at the beginning of the strip and marks the four-unit end. Reem points to the start and end before he lifts the ruler. ‘One step,’ Ciro says. He moves the start of the ruler to the new mark and holds it there while Enzo looks. The first mark stays on the strip so the next position can be checked."
 "The first mark is four units from the beginning." :pattern "mark the first step with ?thing" :after #("ask-ciro") :reveal #(#(first strip)))
 (Beat "check-second" "check-second" ciro.id
 "Enzo confirms the ruler starts at Ciro's first mark, without a gap. Ciro marks the four-unit end again. Reem counts two equal steps: four and four make eight units from the beginning. Ciro checks that the second mark lies beyond the first, then moves the start of the ruler to it. The earlier marks remain visible."
 "The second four-unit step reaches eight units from the beginning." :pattern "mark the second step with ?thing" :after #("check-first") :reveal #(#(second strip)))
 (Beat "check-third" "check-third" ciro.id
 "Ciro places the start of the ruler at the second mark and makes a third four-unit step. Reem counts four, eight, twelve, pointing to each mark in order. Enzo asks whether twelve means the ruler itself is twelve units long. ‘No,’ Ciro says. ‘We used the same four-unit part three times.’ He leaves the third mark at the end of the strip and offers to return the ruler after they choose a use."
 "Three equal four-unit steps reach twelve units; this does not state the length of the ruler." :pattern "mark the third step with ?thing" :after #("check-second") :reveal #(#(third strip)))
 (Beat "ask-choice" "ask-choice" reem.id
 "Reem asks what Ciro wants the marked strip to do. He can keep it straight as a twelve-unit guide, with all three steps visible, or fold it at the eight-unit mark to make an eight-unit guide with a four-unit flap. Enzo says neither needs the marks erased. Ciro can check the fold against the marks before deciding and return the ruler to Enzo afterward."
 "Ciro can keep the twelve-unit strip straight or fold it at eight with a four-unit flap." :pattern "ask ?thing about the two uses" :after #("check-third"))
 (Beat "choose-long" "choose-long" ciro.id
 "Ciro chooses the straight guide. He leaves all three marks visible and writes ‘three steps of four’ on a card. Enzo checks the start and each mark once more. Ciro returns the ruler to Enzo and keeps the strip flat. Reem says someone using it later should read the marks rather than assume the whole ruler was twelve units."
 "Ciro keeps the strip straight and returns Enzo's ruler." :pattern "choose the straight guide with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(ruler.id enzo.id) #(long-card table)))
 (Beat "choose-fold" "choose-fold" ciro.id
 "Ciro chooses to fold at the eight-unit mark. He brings the remaining four-unit section back as a flap, leaving the eight-unit length visible. Enzo checks the fold is at the second mark, not the first or third. Ciro returns the ruler to Enzo and writes the fold position on a card. The original marks remain on the strip, so the group can open it and check the three steps later."
 "Ciro folds at eight, keeps the four-unit flap, and returns the ruler." :pattern "choose the folded guide with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(ruler.id enzo.id) #(folded strip) #(fold-card table)))
 (Beat "finish-long" "finish-long" reem.id
 "Reem follows Ciro's card from the beginning to the first, second, and third marks: four, eight, twelve. The strip is still straight and can serve as a twelve-unit guide. Enzo has his ruler back, and Ciro keeps the strip on the table. Reem says the written steps show how the result was made, so another person can check rather than merely trust the total."
 "The straight strip remains a twelve-unit guide with three visible steps." :pattern "finish the straight guide with ?thing" :after #("choose-long") :group "ending")
 (Beat "finish-fold" "finish-fold" reem.id
 "Reem reads Ciro's card and points to the fold at the second mark. The visible guide is eight units and the remaining four-unit section is a flap. Ciro opens it briefly to show the third mark, then folds it back at eight. Enzo has his ruler back. The folded strip and its note remain on the table for another person to check."
 "The strip is folded at eight, with the last four units in a flap." :pattern "finish the folded guide with ?thing" :after #("choose-fold") :group "ending")
 (Beat "ask-home" "ask-home" enzo.id
 "You ask if another ruler is needed from the house. Enzo says the home is for family and he has brought his own ruler outside for Ciro to borrow. The comparison can happen on the table without entering. Ciro agrees to return the ruler to Enzo when the group has finished marking, and Reem keeps the public path clear."
 "Enzo lends his own ruler outside while the family home stays private." :pattern "ask ?thing about the home" :after #("ask-enzo"))
 (Beat "ask-gap" "ask-gap" reem.id
 "Reem points to Ciro's first mark. If the start of the ruler is placed beyond it, a gap would be added without being counted. If the start is placed before it, part of the strip would be counted twice. Ciro puts the start directly at the mark and asks Enzo to look before he makes the next one. Reem says the check is about each placement, not just the final total."
 "A gap or overlap between steps would change the total." :pattern "ask ?thing about a gap" :after #("check-first"))
 (Beat "ask-four" "ask-four" enzo.id
 "Enzo points to the same start and four mark Ciro used for each step. Reem asks whether the end of the ruler has to be the end of the measured part. ‘No,’ Enzo says. ‘We chose a known part of the ruler and repeated it. The start and four mark must be used in the same way each time.’ Ciro checks both before the third step."
 "The repeated part is from the start to the four mark, not necessarily the full ruler." :pattern "ask ?thing about four units" :after #("check-second"))
 (Beat "ask-part" "ask-part" ciro.id
 "Ciro points to the start and the four mark on Enzo's ruler. He does not need to use its whole length for this job. Enzo asks him to show the same part again before moving it. Ciro does so and says each step must begin where the last one ended. Reem agrees to watch the marks while Ciro holds the ruler; she will not move his hand without asking."
 "Ciro identifies the same four-unit section before repeating it." :pattern "ask ?thing about the ruler part" :after #("ask-ciro"))
 (Beat "ask-first-mark" "ask-first-mark" enzo.id
 "Enzo asks where the second step should begin. Ciro points to the first mark, not the end of the paper. He puts the start of the ruler there and holds it still. Reem asks whether the first four units have disappeared when the ruler moved. Ciro points to the mark left on the paper. ‘The first step stays here; the ruler can make the next one,’ he says."
 "The first mark preserves the end of the first step when the ruler moves." :pattern "ask ?thing about the first mark" :after #("check-first"))
 (Beat "ask-count" "ask-count" reem.id
 "Reem counts with Ciro while touching the three marks in order: four, eight, twelve. Enzo asks why the number grows by four each time. Ciro points back to the same four-unit part of the ruler. The steps are equal because he used that part each time and began at the last mark. Reem says the marks show the work and the total, not just a number written at the end."
 "The marks show three equal steps as well as the twelve-unit total." :pattern "ask ?thing about the count" :after #("check-third"))
 (Beat "ask-error" "ask-error" ciro.id
 "Ciro asks what to do if a mark does not meet the start of the ruler on the next placement. Enzo says to stop and put the start on the mark before drawing the next line. If a line was already drawn in the wrong place, Ciro can make a fresh strip rather than add a doubtful step. Reem asks him to point to the last accepted mark first. He does, and the group can continue from a known place."
 "A doubtful step can be checked from the last accepted mark before continuing." :pattern "ask ?thing about a missed mark" :after #("check-second"))
 (Beat "ask-guide" "ask-guide" reem.id
 "Reem asks how a later person will use the guide. Ciro says the straight strip can show the full twelve-unit length without repeating the ruler steps. The folded version presents eight units with the last four as a flap. Neither should be used to claim a longer length than was marked. Enzo says the note can tell the next person where the start and the chosen end are."
 "The straight and folded guides present different marked lengths." :pattern "ask ?thing about the guide" :after #("ask-choice"))
 (Beat "ask-return" "ask-return" enzo.id
 "Enzo holds out his hand for the ruler when the decision is made. Ciro says he will return it directly rather than leave it on the public table. Reem asks whether they need to keep the ruler to understand the strip. Ciro points to the three marks and the note he plans to write. The marks remain on the paper, while the borrowed tool returns to its owner."
 "Ciro will return the borrowed ruler while the marks stay on the paper." :pattern "ask ?thing about returning the ruler" :after #("check-third"))
 (Beat "ask-fold" "ask-fold" ciro.id
 "Ciro points to the second mark and traces back to the start: eight units. The last section from the second to the third mark is one four-unit step. He asks whether folding there would remove the earlier marks. Enzo says they can keep the marks visible when the strip is opened. Reem asks Ciro to decide whether he needs the straight twelve-unit guide or the shorter folded one."
 "A fold at the second mark leaves an eight-unit guide and a four-unit flap." :pattern "ask ?thing about the fold" :after #("check-third")))
 :rooms [road.id] :cast {enzo.id road.id ciro.id road.id reem.id road.id} :props {ruler.id enzo.id table road.id strip table first None second None third None long-card None fold-card None folded None}
 :local {table (Entity "feature" "measuring table" #("table") "A table outside the home for the ruler and strip.") strip (Entity "feature" "paper strip" #("strip") "A paper strip for three repeated steps.") first (Entity "item" "first step mark" #("first mark") "The first mark is four units from the start.") second (Entity "item" "second step mark" #("second mark") "The second mark is eight units from the start.") third (Entity "item" "third step mark" #("third mark") "The third mark is twelve units from the start.") long-card (Entity "item" "straight guide card" #("card") "Three steps of four make twelve units on the straight strip.") fold-card (Entity "item" "folded guide card" #("card") "Fold at eight; the last four units form a flap.") folded (Entity "item" "fold at eight" #("fold") "The strip is folded at the second mark, with four units as a flap.")}
 :fixtures [table strip first second third long-card fold-card folded] :open-holders {table "on" strip "on"} :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem") ruler.id #("ruler")}
 :answers {"measure" measure-answer "result" result-answer "ruler" ruler-answer} :village village))
(setv entry-room road.id anchor-facts #("market-walk" "eastgate-23-market-walk" "enzo-lane" "ciro-lane" "reem-moss" "enzo-lane-pocket-ruler") walkthroughs {"finish-long" #("ask enzo about the ruler" "ask ciro about the strip" "mark the first step with ciro" "mark the second step with ciro" "mark the third step with ciro" "ask reem about the two uses" "choose the straight guide with ciro" "finish the straight guide with reem") "finish-fold" #("ask enzo about the ruler" "ask ciro about the strip" "mark the first step with ciro" "mark the second step with ciro" "mark the third step with ciro" "ask reem about the two uses" "ask reem about the guide" "choose the folded guide with ciro" "finish the folded guide with reem")})
(setv optional-walkthroughs {"finish-fold" #("ask enzo about the ruler" "ask enzo about the home" "ask ciro about the strip" "ask ciro about the ruler part" "mark the first step with ciro" "ask reem about a gap" "ask enzo about the first mark" "mark the second step with ciro" "ask enzo about four units" "ask ciro about a missed mark" "mark the third step with ciro" "ask ciro about the fold" "ask reem about the count" "ask enzo about returning the ruler" "ask reem about the two uses" "ask reem about the guide" "choose the folded guide with ciro" "finish the folded guide with reem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
