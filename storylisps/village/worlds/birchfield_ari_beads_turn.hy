"Ari and Noel choose how much of a bead count to do now."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) beads (v.fact "ari-kim-tally-beads") ari (v.one beads.id "owner") home (v.one ari.id "home") road (v.one home.id "street") shelter (v.fact "lime-fold-shelter") noel (v.fact "noel-kim") anwar (v.fact "anwar-hess") fold (v.fact "lime-fold") table "ari-bead-turn-table" near "ari-bead-turn-near" far "ari-bead-turn-far" one "ari-bead-turn-one" two "ari-bead-turn-two" three "ari-bead-turn-three" four "ari-bead-turn-four" card "ari-bead-turn-card" mark "ari-bead-turn-mark" note "ari-bead-turn-note")
(assert (= (get ari.fields "age") 3))
(assert (= (get home.fields "access") "family"))
(assert (= (get shelter.fields "access") "public"))
(assert (= (get beads.fields "count") 4))
(assert (= (beads.one "owner") ari.id))
(assert (beads.allowed? "shift" ari.id))
(assert (in ari.id (noel.targets "child")))
(assert (shelter.allowed? "manage" anwar.id))
(assert (in fold.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("ari-kim-tally-beads" "ari-kim" "noel-kim" "anwar-hess" "birchfield-27-orchard-bank" "orchard-bank" "lime-fold" "lime-fold-shelter"))
(defn set-place [w] (cond (= (.get w.positions beads.id) ari.id) "Ari has their bead string." (= (.get w.positions beads.id) table) "Ari's bead string is on the low bead table." True (at-item w beads.id)))
(defn practice [w] (cond (in "practice-reset" w.story) "Ari slid one bead along the string and returned it; all four were at the near end before the choice." (in "practice-slide" w.story) "Ari slid one bead to the far end for practice; it has not yet been returned." True "Ari has not yet tried moving a bead on the string."))
(defn choice [w] (cond (in "choose-four" w.story) "Ari chose to count all four one at a time, and Noel agreed to wait for each move." (in "choose-pair" w.story) "Ari chose to count one pair now and leave the other pair for later; Noel agreed." (in "plans" w.story) "Ari is choosing four single moves or one pair now with a pair left for later." True "Ari and Noel have not yet compared the two turns."))
(defn count-state [w] (cond (in "four-done" w.story) "Ari moved all four beads to the far end, one at a time." (in "one-third" w.story) "Ari moved three beads to the far end; one remains near." (in "one-second" w.story) "Ari moved two beads to the far end one at a time; two remain near." (in "one-first" w.story) "Ari moved one bead to the far end; three remain near." (in "pair-done" w.story) "Ari moved one pair to the far end together; the other pair remains near for later." (in "choose-four" w.story) "Ari chose four single moves, but all four beads remain near and none has moved for that turn." (in "choose-pair" w.story) "Ari chose one pair now, but all four beads remain near and no pair has moved for that turn." (in "practice-reset" w.story) "All four beads are at the near end after the practice." True "The final count has not yet begun."))
(setv story-type (connected-story "Ari's Two Ways to Count" road.id
 "Ari has four tally beads on one string. Noel wants to count with Ari without taking over the turns. After Ari practices sliding and returning one bead, Ari chooses to move all four one at a time now or move one pair and leave the other pair for later. The string stays whole and belongs to Ari."
 "Watch the practice, agree on Ari's chosen turn, and count only the beads actually moved."
 {"four-end" #("four-single-moves" "Ari moves all four beads one at a time.") "pair-end" #("one-pair-now" "Ari moves one pair and leaves the other pair for later.")}
 #((Beat "ask-ari" "ask-ari" ari.id
 "On Orchard Bank, Ari holds their own string of four tally beads. 'Count,' they say, and show Noel the string. Noel asks whether Ari wants help without anyone taking it. Ari nods and keeps hold. The family home is private; Ari brought the beads outside."
 "Ari wants to count with their own bead string." :pattern "ask ?thing about the beads")
 (Beat "ask-noel" "ask-noel" noel.id
 "Noel says he would like to count with Ari but does not want to move a bead before Ari is ready. 'We can say each number after Ari moves,' he says. Ari points toward the public shelter; Noel agrees to ask for a clear table there."
 "Noel wants to follow Ari's moves rather than take over." :after #("ask-ari") :pattern "ask ?thing about counting")
 (Beat "ask-anwar" "ask-anwar" anwar.id
 "Anwar manages the public Lime Fold Shelter. He offers a low table away from the entrance. 'You may use this table while the path stays clear,' he says. The table is public for the visit; Ari's beads remain Ari's."
 "Anwar offered a clear low table at the public shelter." :after #("ask-noel") :pattern "ask ?thing about a table")
 (Beat "visit" "visit" anwar.id
 "Anwar welcomes Ari, Noel and the visitor into the public shelter. Ari carries the bead string; Noel stays alongside. The family home is not part of this visit. Anwar points to the clear table and leaves the entrance open for others."
 "Ari and Noel went to the public shelter with the bead string." :after #("ask-anwar") :reveal #(#(ari.id shelter.id) #(noel.id shelter.id) #(anwar.id shelter.id)) :pattern "visit the shelter table with ?thing")
 (Beat "set-out" "set-out" ari.id
 "Ari puts the whole string on the low table. All four beads rest together at its near end; neither end has been cut or taken apart. Noel sets a separate blank count card beside it. The visitor can inspect the string and card but has not been offered the beads to take."
 "Ari set the whole string down with all four beads near." :after #("visit") :reveal #(#(table shelter.id) #(beads.id table) #(near beads.id) #(far beads.id) #(one near) #(two near) #(three near) #(four near) #(card table)) :pattern "set out the bead string with ?thing")
 (Beat "check-string" "check-string" noel.id
 "Noel points to the four beads at the near end. Ari touches the string and says, 'Mine.' Anwar can see the separate near and far ends. Noel asks whether Ari wants to try sliding one bead before choosing the counting turn; Ari nods."
 "Noel and Ari checked four beads on one string." :after #("set-out") :pattern "check the bead string with ?thing")
 (Beat "practice-slide" "practice-slide" ari.id
 "Ari slides the first bead along the same string to its far end. The other three remain near. Noel waits and says, 'One,' after Ari moves it. The bead stays at the far end for the visitor to inspect; this is a practice, not the chosen final turn."
 "Ari slid one bead to the far end for practice." :after #("check-string") :reveal #(#(one far)) :pattern "slide one bead for practice with ?thing")
 (Beat "practice-reset" "practice-reset" ari.id
 "Ari slides the practice bead back to the near end. All four are together again on the same string. Noel says he followed Ari's move rather than moving it himself. Ari can now choose how much to count for the next turn."
 "Ari returned the practice bead to the other three." :after #("practice-slide") :reveal #(#(one near)) :pattern "return the practice bead with ?thing")
 (Beat "plans" "plans" noel.id
 "Noel offers two turns. Ari can move all four beads one at a time now, with Noel counting after each move. Or Ari can move one pair together now and leave the other pair near for later. Ari looks at the string. Anwar says both turns leave the entrance clear and the choice belongs to Ari."
 "Noel offered four single moves or one pair now." :after #("practice-reset") :pattern "discuss the counting turns with ?thing")
 (Beat "choose-four" "choose-four" ari.id
 "Ari points along the string and says, 'All.' Noel checks: one at a time? Ari nods. Noel agrees to say each number after the move. All four beads are still at the near end; choosing has not moved any of them."
 "Ari chose to move all four one at a time." :after #("plans") :group "choice" :pattern "choose four single moves with ?thing")
 (Beat "choose-pair" "choose-pair" ari.id
 "Ari points to two beads and says, 'Two now.' Noel checks that the other two can stay for later. Ari nods. All four beads are still at the near end; choosing a pair has not moved it yet."
 "Ari chose one pair now and a pair for later." :after #("plans") :group "choice" :pattern "choose one pair now with ?thing")
 (Beat "mark-four" "mark-four" ari.id
 "Ari points to the separate count card and Noel makes one small mark for the chosen all-four turn. Ari watches. The card is not a moved bead, and all four beads remain at the near end until Ari slides them."
 "The card records Ari's choice; no bead has moved for the turn." :after #("choose-four") :reveal #(#(mark card)) :pattern "mark the four turn with ?thing")
 (Beat "one-first" "one-first" ari.id
 "Ari slides the first bead to the far end. Three stay at the near end. Noel says, 'One,' after the move. The string remains whole and the first bead stays visible at the far end."
 "Ari moved the first bead for the chosen turn." :after #("mark-four") :reveal #(#(one far)) :pattern "move the first bead with ?thing")
 (Beat "one-second" "one-second" ari.id
 "Ari slides the second bead to the far end beside the first. Two remain near. Noel says, 'Two,' after the move. The two at the far end are separate beads on the same string."
 "Ari moved the second bead for the chosen turn." :after #("one-first") :reveal #(#(two far)) :pattern "move the second bead with ?thing")
 (Beat "one-third" "one-third" ari.id
 "Ari slides the third bead to the far end. One remains near. Noel says, 'Three,' after Ari moves it; he does not push the fourth ahead of Ari."
 "Ari moved the third bead for the chosen turn." :after #("one-second") :reveal #(#(three far)) :pattern "move the third bead with ?thing")
 (Beat "four-done" "four-done" ari.id
 "Ari slides the fourth bead to the far end. None remains at the near end. Noel says, 'Four,' and Ari points to the group. All four are still on the same string, now at the far end."
 "Ari moved all four beads one at a time." :after #("one-third") :reveal #(#(four far)) :pattern "move the fourth bead with ?thing")
 (Beat "four-end" "four-end" noel.id
 "Noel checks the far end with Ari: four beads are there and the near end is empty. Ari says, 'All.' Anwar sees the entrance is clear. The whole string remains on the low table for Ari; no bead has been taken away."
 "All four beads are at the far end after Ari's single moves." :after #("four-done") :reveal #(#(note table)) :pattern "finish the four single moves with ?thing")
 (Beat "mark-pair" "mark-pair" ari.id
 "Ari points to the separate count card and Noel makes one small mark for the chosen pair turn. Ari watches. The card is not a moved bead, and all four beads remain at the near end until Ari slides the pair."
 "The card records Ari's choice; no bead has moved for the turn." :after #("choose-pair") :reveal #(#(mark card)) :pattern "mark the pair turn with ?thing")
 (Beat "pair-done" "pair-done" ari.id
 "Ari slides the first two beads together to the far end. The other two remain at the near end. Noel says, 'Two now,' after the move. The four beads remain on the same string; the pair left near is for another time, not already counted in this turn."
 "Ari moved one pair and left the other pair near." :after #("mark-pair") :reveal #(#(one far) #(two far)) :pattern "move the pair now with ?thing")
 (Beat "pair-end" "pair-end" noel.id
 "Noel checks with Ari: two beads are at the far end and two remain near. Ari says, 'Later,' and Noel agrees to leave the second pair there. Anwar sees the entrance is clear. The whole string remains on the low table for Ari."
 "One pair is far and one pair waits near." :after #("pair-done") :reveal #(#(note table)) :pattern "finish the pair for now with ?thing")
 (Beat "detail-owner" "detail-owner" ari.id "Ari says the bead string is theirs. Noel says Ari may let others look without lending the string. The visitor has not been offered it to take." "Ari and Noel explained whose string it is." :after #("set-out") :pattern "ask ?thing whose beads these are")
 (Beat "detail-string" "detail-string" noel.id "Noel says all four beads stay on one string. Moving a bead along it is not taking a bead away. Ari chooses when to move and Noel follows the move with a word." "Noel explained the whole string." :after #("set-out") :pattern "ask ?thing about the string")
 (Beat "detail-practice" "detail-practice" noel.id "Noel says Ari moved one bead to the far end and returned it during practice. All four were together again before the final choice. The practice did not count a final turn." "Noel recalled the practice." :after #("practice-reset") :pattern "ask ?thing what happened in practice")
 (Beat "detail-choice" "detail-choice" ari.id "Ari points to the four beads. Noel says Ari can choose all four one at a time or one pair now. A choice is not itself a bead move." "Ari and Noel compared the counting turns." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-card" "detail-card" noel.id "Noel says the separate card can remind them which turn Ari chose. A mark on the card is not a bead and cannot be counted as one." "Noel explained the separate card." :after #("plans") :pattern "ask ?thing about the count card")
 (Beat "detail-space" "detail-space" anwar.id "Anwar says the low table is in the public shelter for this visit. The bead string remains Ari's, and the entrance remains clear. A visit here does not give access to the family home." "Anwar explained the public table." :after #("set-out") :pattern "ask ?thing about the shelter table")
 ) :rooms [road.id fold.id shelter.id home.id] :closed [home.id] :cast {ari.id road.id noel.id road.id anwar.id road.id} :props {beads.id ari.id table None near None far None one None two None three None four None card None mark None note None}
 :local {table (Entity "feature" "the low bead table" #("table") "A low table at the public shelter.") near (Entity "feature" "the near end" #("near end") "The near end of Ari's bead string.") far (Entity "feature" "the far end" #("far end") "The far end of Ari's bead string.") one (Entity "feature" "the first bead" #("first bead") "The first bead on Ari's string.") two (Entity "feature" "the second bead" #("second bead") "The second bead on Ari's string.") three (Entity "feature" "the third bead" #("third bead") "The third bead on Ari's string.") four (Entity "feature" "the fourth bead" #("fourth bead") "The fourth bead on Ari's string.") card (Entity "feature" "the count card" #("count card" "card") "A separate card for the chosen turn.") mark (Entity "feature" "the count card mark" #("card mark") "A mark for Ari's chosen turn.") note (Entity "feature" "the count note" #("count note") "A note of Ari's chosen turn.")}
 :fixtures [beads.id table near far one two three four card mark note] :open-holders {table "on" beads.id "on" near "on" far "on" card "on"} :aliases {ari.id #("ari") noel.id #("noel") anwar.id #("anwar") beads.id #("tally beads" "beads" "bead string")}
 :answers {"where is aris bead string" set-place "what did the bead practice show" practice "what did ari choose" choice "what happened in the count" count-state "where is the first bead" (fn [w] (at-item w one)) "where is the fourth bead" (fn [w] (at-item w four))} :village v))
(defclass AriBeadsTurn [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Ari says the bead string is theirs and has not been lent. " (set-place self))))
   (= beat.id "detail-string") (.play-beat (super) (beat._replace :reply (+ "Noel says all four beads remain on the same string. " (count-state self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (count-state self))))
   (= beat.id "detail-card") (.play-beat (super) (beat._replace :reply (+ "Noel says the card mark is not a bead. " (count-state self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item beads.id) (+ "Ari's whole string of four tally beads. " (count-state self)) (= item card) (if (or (in "mark-four" self.story) (in "mark-pair" self.story)) "The count card has a mark for Ari's chosen turn." "The count card is blank.") (= item note) (+ (choice self) " " (count-state self)) True (.description (super) item))))
(setv story-type AriBeadsTurn)
(setv walkthroughs {"four-end" #("ask ari about the beads" "ask noel about counting" "ask anwar about a table" "visit the shelter table with anwar" "go to lime fold shelter" "set out the bead string with ari" "check the bead string with noel" "slide one bead for practice with ari" "return the practice bead with ari" "discuss the counting turns with noel" "choose four single moves with ari" "mark the four turn with ari" "move the first bead with ari" "move the second bead with ari" "move the third bead with ari" "move the fourth bead with ari" "finish the four single moves with noel") "pair-end" #("ask ari about the beads" "ask noel about counting" "ask anwar about a table" "visit the shelter table with anwar" "go to lime fold shelter" "set out the bead string with ari" "check the bead string with noel" "slide one bead for practice with ari" "return the practice bead with ari" "discuss the counting turns with noel" "choose one pair now with ari" "mark the pair turn with ari" "move the pair now with ari" "finish the pair for now with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
