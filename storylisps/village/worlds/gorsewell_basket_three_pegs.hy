"Three Pegs Back to Eva"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) basket (v.fact "gorsewell-laundry-kit-peg-basket") laundry (v.one basket.id "owner") road (v.one laundry.id "street") eva (v.one laundry.id "stewards") ott (v.fact "ott-piper") enid (v.fact "enid-pike") table "basket-count-table" one "basket-count-first-peg" two "basket-count-second-peg" three "basket-count-third-peg" first-card "basket-count-first-card" second-card "basket-count-second-card" note "basket-count-note")
(assert (= "public" (get laundry.fields "access"))) (assert (laundry.allowed? "manage" eva.id)) (assert (= laundry.id (basket.one "kept-at"))) (assert (basket.allowed? "lend" eva.id)) (assert (basket.allowed? "shift" eva.id)) (assert (not (basket.allowed? "take" ott.id))) (assert (= eva.id (ott.one "parent")))
(defn count-answer [w] (if (not (in "prepare" w.story)) "Eva has not yet set out the three selected pegs." (do (setv count (sum (gfor x [one two three] (if (= (.get w.positions x) basket.id) 1 0)))) (+ (str count) " of the three selected pegs are in the basket; " (str (- 3 count)) " are elsewhere in this practice."))))
(defn loan-answer [w] (cond (or (in "stow-all" w.story) (in "stow-two" w.story)) "Ott returned the laundry basket to Eva, and she put it back at its usual laundry place." (or (in "give-all" w.story) (in "give-two" w.story)) "Ott returned the laundry basket to Eva; she holds it before putting it back at its usual place." (in "set-basket" w.story) "Ott's borrowed basket is on the table; the basket still belongs to the laundry." (in "ask-loan" w.story) "Eva lent the basket to Ott for this practice; he holds it and will return it." (in "prepare" w.story) "Eva has set out the basket but has not yet lent it." True "Eva has not yet set out the basket."))
(defn note-answer [w] (cond (in "record-two" w.story) "The count card says TWO IN BASKET; ONE ON CARD." (in "return-second" w.story) "The count card says THREE IN BASKET." (in "prepare" w.story) "The count card is blank." True "The count card has not yet been set out."))
(setv base (connected-story "Three Pegs Back to Eva" road.id
 "Eva lends the laundry peg basket and three selected pegs to Ott for a short card display. The group counts the same pegs as they return them and decides whether the last card is cleared or one peg remains in use under Eva's care."
 "Count the actual pegs, agree what happens to the last one, and return the laundry basket."
 {"finish-all" #("finish-all" "The basket returns with all three selected pegs.") "finish-two" #("finish-two" "The basket returns with two pegs and one remains on the agreed display.")}
 #(
 (Beat "ask-eva" "ask-eva" eva.id
  "Eva manages Gorsewell Laundry and its peg basket. Ott and Enid want to use three laundry pegs for a short card display. Eva can lend the basket for this practice, but wants them to count what actually comes back. The basket belongs to the laundry; a loan does not make it Ott's."
  "Eva manages Gorsewell Laundry and its peg basket." :pattern "ask ?thing about the peg basket")
 (Beat "ask-ott" "ask-ott" ott.id
  "Ott wants to clip one peg to each of two separate practice cards. He thinks a count afterward will show what is still in use. Enid asks whether the group can leave one card on display after the practice. Eva says that can be a separate agreement, not a reason to guess that all three pegs are back."
  "Ott wants to clip one peg to each of two separate practice cards." :pattern "ask ?thing about the peg display" :after #("ask-eva"))
 (Beat "ask-enid" "ask-enid" enid.id
  "Enid would like to keep one practice card clipped for a little longer. She is also willing to clear it now if Eva needs every peg back. She agrees that any peg left on the card must be counted as still in use. Ott says he can return the basket without pretending it contains a peg that is elsewhere."
  "Enid would like to keep one practice card clipped for a little longer." :pattern "ask ?thing about her card" :after #("ask-ott"))
 (Beat "visit" "visit" eva.id
  "Eva invites the group into the public laundry. She can shift and lend the laundry basket, but has not offered the visitor permission to take it. She will set out exactly three selected pegs for this lesson; the count is for that small set, not a claim about all the laundry's stock."
  "Eva invites the group into the public laundry." :pattern "visit the laundry basket with ?thing" :after #("ask-enid") :reveal #(#(eva.id laundry.id) #(ott.id laundry.id) #(enid.id laundry.id)))
 (Beat "prepare" "prepare" eva.id
  "Eva places the laundry's actual peg basket on a low table and puts three separate selected pegs in it. She sets out two separate practice cards and a blank count card. The three pegs are the entire set for this lesson. The basket remains in Eva's care until she explicitly lends it."
  "Eva places the laundry's actual peg basket on a low table and puts three separate selected pegs in it." :pattern "set out the three pegs with ?thing" :after #("visit") :reveal #(#(table laundry.id) #(basket.id table) #(one basket.id) #(two basket.id) #(three basket.id) #(first-card table) #(second-card table) #(note table)))
 (Beat "count-start" "count-start" ott.id
  "Ott points to each actual peg in the basket: one, two, three. Enid checks that none of this selected set is on either practice card. Eva says their starting count is three, and a useful return check must name where those same three pegs are later."
  "Ott points to each actual peg in the basket: one, two, three." :pattern "count the starting pegs with ?thing" :after #("prepare"))
 (Beat "ask-loan" "ask-loan" ott.id
  "Ott asks Eva if he may borrow the basket and its three selected pegs for the display. Eva agrees to this one practice and asks him to return the basket to her afterward. Ott accepts the actual basket; all three pegs remain inside. The visitor has not been offered the laundry basket."
  "Ott asks Eva if he may borrow the basket and its three selected pegs for the display." :pattern "ask ?thing to lend the basket" :after #("count-start") :reveal #(#(basket.id ott.id)))
 (Beat "set-basket" "set-basket" ott.id
  "Ott places the borrowed laundry basket on the table where both players can reach it. The same three pegs remain inside. Eva stays nearby and retains ownership. Enid's two practice cards are separate, and neither has a peg on it yet."
  "Ott places the borrowed laundry basket on the table where both players can reach it." :pattern "set the borrowed basket on the table with ?thing" :after #("ask-loan") :reveal #(#(basket.id table)))
 (Beat "clip-first" "clip-first" ott.id
  "Ott takes the first actual peg from the borrowed basket and clips it to the first practice card. Two selected pegs remain in the basket. Enid points to the clipped peg and says it is in use, not missing. The second card remains clear."
  "Ott takes the first actual peg from the borrowed basket and clips it to the first practice card." :pattern "clip the first practice card with ?thing" :after #("set-basket") :reveal #(#(one first-card)))
 (Beat "clip-second" "clip-second" enid.id
  "Enid takes the second actual peg from the borrowed basket and clips it to the second practice card. One selected peg remains in the basket; two are on the cards. Ott points to all three places. The basket has not yet been returned to Eva."
  "Enid takes the second actual peg from the borrowed basket and clips it to the second practice card." :pattern "clip the second practice card with ?thing" :after #("clip-first") :reveal #(#(two second-card)))
 (Beat "count-used" "count-used" ott.id
  "Ott counts one selected peg in the basket and one on each practice card. Enid agrees that one plus the two in use accounts for the same three pegs. Eva says the physical count, not the original number alone, should guide the return."
  "Ott counts one selected peg in the basket and one on each practice card." :pattern "count the pegs in use with ?thing" :after #("clip-second"))
 (Beat "return-first" "return-first" ott.id
  "Ott removes the actual first peg from its practice card and puts it back in the basket beside the third peg. The second peg still clips Enid's card. Two selected pegs are now in the basket and one is on the card. Eva has not yet received the basket back."
  "Ott removes the actual first peg from its practice card and puts it back in the basket beside the third peg." :pattern "return the first peg with ?thing" :after #("count-used") :reveal #(#(one basket.id)))
 (Beat "discuss" "discuss" eva.id
  "Eva asks whether Enid wants to clear the last card now or keep it clipped a little longer. If she clears it, all three selected pegs can return in the basket. If she keeps the display, Eva agrees to keep that one peg in use and record it separately while the basket goes back with two. The final note must match the actual positions."
  "Eva asks whether Enid wants to clear the last card now or keep it clipped a little longer." :pattern "discuss the last peg with ?thing" :after #("return-first"))
 (Beat "hear-enid" "hear-enid" enid.id
  "Enid says she would like the second card to stay clipped for another look, but can clear it now. She will not take the laundry peg away. Eva says the card may remain on the table under her care if that plan is chosen. Ott asks for a count that distinguishes the basket from the card."
  "Enid says she would like the second card to stay clipped for another look, but can clear it now." :pattern "ask ?thing about keeping the display" :after #("discuss"))
 (Beat "hear-ott" "hear-ott" ott.id
  "Ott says the basket has two selected pegs now, and the third is on Enid's card. If the card is cleared, he expects three in the basket. If it stays, he expects two in the basket and one on the card. Eva agrees to check the actual places before taking the basket back."
  "Ott says the basket has two selected pegs now, and the third is on Enid's card." :pattern "ask ?thing about the return count" :after #("hear-enid"))
 (Beat "choose-all" "choose-all" enid.id
  "Enid chooses to clear her practice card and return the last peg. The second peg is still clipped to the card until she actually removes it. Two pegs remain in the basket. Eva waits to check all three before accepting the basket back."
  "Enid chooses to clear her practice card and return the last peg." :pattern "choose to clear the display with ?thing" :after #("hear-ott") :group "choice")
 (Beat "return-second" "return-second" enid.id
  "Enid removes the actual second peg from her card and puts it in the basket. Ott counts the first, second and third selected pegs inside. Both practice cards are clear. Eva writes THREE IN BASKET on a separate count card. The basket has not yet been handed back to her."
  "Enid removes the actual second peg from her card and puts it in the basket." :pattern "return the second peg with ?thing" :after #("choose-all") :reveal #(#(two basket.id)))
 (Beat "give-all" "give-all" ott.id
  "Ott gives the actual laundry basket to Eva and she accepts it. All three selected pegs remain inside. The short basket loan has ended. Eva holds the basket before putting it back at its usual laundry hook; the count card stays at the table and both practice cards remain clear."
  "Ott gives the actual laundry basket to Eva and she accepts it." :pattern "return the full basket to eva with ?thing" :after #("return-second") :reveal #(#(basket.id eva.id)))
 (Beat "stow-all" "stow-all" eva.id
  "Eva puts the returned laundry basket back at its usual hook. The same three selected pegs remain inside, and Ott's basket loan has ended. The separate count card stays on the practice table."
  "Eva returned the full basket to its usual place." :pattern "put the full basket away with ?thing" :after #("give-all") :reveal #(#(basket.id laundry.id)))

 (Beat "finish-all" "finish-all" eva.id
  "Eva checks the laundry basket back at its usual place with all three selected pegs inside. The count card says THREE IN BASKET. Ott returned the basket and Enid cleared the display. Neither player keeps a laundry peg or the basket."
  "Eva checks the laundry basket back at its usual place with all three selected pegs inside." :pattern "finish the full basket return with ?thing" :after #("stow-all") :group "ending")
 (Beat "choose-two" "choose-two" enid.id
  "Enid chooses to leave her card clipped for another look. Eva agrees that the second selected peg may stay on that card under her care. The first and third pegs remain in the basket. Ott will return the basket with two, and the count card must name the one still in use."
  "Enid chooses to leave her card clipped for another look." :pattern "choose to keep the display clipped with ?thing" :after #("hear-ott") :group "choice")
 (Beat "record-two" "record-two" eva.id
  "Eva checks the actual first and third pegs in the basket and the second peg still on Enid's card. She writes TWO IN BASKET; ONE ON CARD on the separate count card. Ott reads it back. The basket has not yet been handed to Eva, and the displayed peg has not been returned."
  "Eva checks the actual first and third pegs in the basket and the second peg still on Enid's card." :pattern "record the peg still in use with ?thing" :after #("choose-two"))
 (Beat "give-two" "give-two" ott.id
  "Ott gives the actual laundry basket with two selected pegs to Eva and she accepts it. Eva holds the basket before returning it to its usual laundry hook. The second peg remains on Enid's practice card at the table under Eva's agreed care. The count card records that outstanding peg; no later return has happened."
  "Ott gives the actual laundry basket with two selected pegs to Eva and she accepts it." :pattern "return the two peg basket to eva with ?thing" :after #("record-two") :reveal #(#(basket.id eva.id)))
 (Beat "stow-two" "stow-two" eva.id
  "Eva puts the returned laundry basket back at its usual hook. The first and third selected pegs remain inside; the second stays clipped to Enid's card under the agreed plan. The count card stays on the table."
  "Eva returned the two-peg basket to its usual place." :pattern "put the two peg basket away with ?thing" :after #("give-two") :reveal #(#(basket.id laundry.id)))

 (Beat "finish-two" "finish-two" eva.id
  "Eva checks the laundry basket at its usual place with two selected pegs inside, and the second peg still clipped to Enid's card at the table. The count card says TWO IN BASKET; ONE ON CARD. The basket loan has ended, while that one peg remains in use under Eva's agreement."
  "Eva checks the laundry basket at its usual place with two selected pegs inside, and the second peg still clipped to Enid's card at the table." :pattern "finish the two peg return with ?thing" :after #("stow-two") :group "ending")
 (Beat "ask-basket" "ask-basket" eva.id
  "Eva says the peg basket belongs to the laundry and its usual place is the laundry hook. She may shift or lend it, but the visitor may not take it. She can lend the selected set to Ott for this practice and accept the basket back afterward. The three pegs are a selected practice set, not a whole-stock count."
  "Eva says the peg basket belongs to the laundry and its usual place is the laundry hook." :pattern "ask ?thing who owns the basket" :after #("prepare"))
 (Beat "ask-count" "ask-count" ott.id
  "Ott says the selected set has three pegs: two are now in the basket and the second peg is still on Enid's card. The basket has not yet gone back to Eva. He will count the actual places again after the group decides whether to clear the last card."
  "Ott says the selected set has three pegs: two are now in the basket and the second peg is still on Enid's card." :pattern "ask ?thing about the three pegs" :after #("return-first"))
 ) :rooms [road.id laundry.id] :cast {eva.id road.id ott.id road.id enid.id road.id} :props {basket.id laundry.id table None one None two None three None first-card None second-card None note None}
 :local {table (Entity "feature" "the peg practice table" #("practice table" "table") "A separate table for the three selected pegs.") one (Entity "feature" "the first selected peg" #("first peg") "The first of three selected laundry pegs.") two (Entity "feature" "the second selected peg" #("second peg") "The second of three selected laundry pegs.") three (Entity "feature" "the third selected peg" #("third peg") "The third of three selected laundry pegs.") first-card (Entity "feature" "the first practice card" #("first card") "A separate card for the first peg.") second-card (Entity "feature" "Enid's practice card" #("second card" "enid card") "A separate card for the second peg.") note (Entity "feature" "the peg count card" #("count card") "A separate note for the return count.")}
 :fixtures [basket.id table one two three first-card second-card note] :open-holders {basket.id "in" table "on" first-card "on" second-card "on"} :aliases {eva.id #("eva") ott.id #("ott") enid.id #("enid") basket.id #("laundry basket" "peg basket")} :answers {"how many selected pegs are in the basket" count-answer "where is the laundry basket" loan-answer "what does the count card say" note-answer "where is the second peg" (fn [w] (at-item w two))} :village v))
(defclass BasketCount [base]
 (defn beat-blocker [self beat] (or (when (and (in beat.id #("give-all" "give-two")) (not (or (in "return-second" self.story) (in "record-two" self.story)))) "Eva must check the actual return count before Ott gives the basket back." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-count") (or (in "return-second" self.story) (in "record-two" self.story))) (.play-beat (super) (beat._replace :reply (+ (count-answer self) " " (note-answer self))))
  (and (= beat.id "ask-basket") (in "ask-loan" self.story)) (.play-beat (super) (beat._replace :reply (loan-answer self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item note) (note-answer self) (= item basket.id) (+ (loan-answer self) " " (count-answer self)) True (.description (super) item))))
(setv story-type BasketCount entry-room road.id anchor-facts #("gorsewell-laundry-kit-peg-basket" "gorsewell-laundry" "gorse-way" "eva-piper" "ott-piper" "enid-pike")
 walkthroughs {"finish-all" #("ask eva about the peg basket" "ask ott about the peg display" "ask enid about her card" "visit the laundry basket with eva" "go to gorsewell laundry" "set out the three pegs with eva" "count the starting pegs with ott" "ask ott to lend the basket" "set the borrowed basket on the table with ott" "clip the first practice card with ott" "clip the second practice card with enid" "count the pegs in use with ott" "return the first peg with ott" "discuss the last peg with eva" "ask enid about keeping the display" "ask ott about the return count" "choose to clear the display with enid" "return the second peg with enid" "return the full basket to eva with ott" "put the full basket away with eva" "finish the full basket return with eva") "finish-two" #("ask eva about the peg basket" "ask ott about the peg display" "ask enid about her card" "visit the laundry basket with eva" "go to gorsewell laundry" "set out the three pegs with eva" "count the starting pegs with ott" "ask ott to lend the basket" "set the borrowed basket on the table with ott" "clip the first practice card with ott" "clip the second practice card with enid" "count the pegs in use with ott" "return the first peg with ott" "discuss the last peg with eva" "ask enid about keeping the display" "ask ott about the return count" "choose to keep the display clipped with enid" "record the peg still in use with eva" "return the two peg basket to eva with ott" "put the two peg basket away with eva" "finish the two peg return with eva")})
(setv optional-walkthroughs {"finish-all" #("ask eva about the peg basket" "ask ott about the peg display" "ask enid about her card" "visit the laundry basket with eva" "go to gorsewell laundry" "set out the three pegs with eva" "ask eva who owns the basket" "count the starting pegs with ott" "ask ott to lend the basket" "set the borrowed basket on the table with ott" "clip the first practice card with ott" "clip the second practice card with enid" "count the pegs in use with ott" "return the first peg with ott" "ask ott about the three pegs" "discuss the last peg with eva" "ask enid about keeping the display" "ask ott about the return count" "choose to clear the display with enid" "return the second peg with enid" "return the full basket to eva with ott" "put the full basket away with eva" "finish the full basket return with eva")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
