"Deniz lends a paint comb for a careful brush-cleaning lesson."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) comb (village.fact "deniz-lowe-paint-comb") deniz (village.fact "deniz-lowe")
      oded (village.fact "oded-lowe") hana (village.fact "hana-kish") home (village.one deniz.id "home")
      street (village.one home.id "street") table "comb-clean-table" brush "comb-demo-brush" cloth "comb-clean-cloth" card "comb-care-card")
(assert (= (comb.one "owner") deniz.id))
(assert (= (get comb.fields "use") "clean"))
(assert (comb.allowed? "lend" deniz.id))
(assert (comb.allowed? "shift" deniz.id))
(assert (not (comb.allowed? "take" oded.id)))
(assert (in deniz.id (oded.targets "parent")))
(assert (= (get deniz.fields "role") "painter"))
(setv entry-room street.id anchor-facts #("deniz-lowe-paint-comb" "deniz-lowe" "oded-lowe" "hana-kish" "hazelcross-27-cross-piece" "cross-piece"))
(defn outcome [w]
 (cond (in "comb-finished" w.story) "Oded used Deniz's lent comb on the damp practice brush, then returned the comb. The brush is clean enough for the next test."
       (in "cloth-finished" w.story) "Oded wiped the brush with a cloth and set it aside for a later wash. Deniz kept the comb."
       True "The group has not yet chosen and completed a brush-care method."))
(defn loan [w]
 (cond (in "comb-choice" w.story) "Deniz lent the comb for this practice and asked Oded to return it afterward."
       (in "cloth-choice" w.story) "The group chose a cloth; Deniz keeps the comb."
       True "Deniz has offered a limited comb loan or a cloth method."))
(setv story-type
 (connected-story "The Brush After Blue" street.id
  "Outside Deniz's home on Cross Piece, a practice brush has a little blue paint left after a picture. Oded wants to help clean it. Deniz can lend their paint comb for a careful demonstration, or Oded can wipe the brush and leave the full wash for later. Hana is waiting to use the table for her own drawing."
  "Choose a care method, check what it can accomplish, and leave the tool and brush with clear owners."
  {"comb-finished" #("comb-cleaned" "The comb was returned and the brush is ready for another test.") "cloth-finished" #("waiting-wash" "The brush was wiped and set aside for a later wash.")}
  #((Beat "heard" "ask-brush" deniz.id
      "Deniz holds up a damp practice brush. ‘There is blue paint near the ends. My paint comb can help separate the bristles gently, but it belongs to me and I will lend it only for this demonstration.’ Oded asks whether he can help without the comb. ‘You can wipe this brush and leave the rest for a later wash,’ Deniz says. Hana points out that the table will be needed for her drawing."
      "Deniz offered a limited comb loan or a wipe before a later wash." :pattern "ask ?thing about the brush")
    (Beat "hear-oded" "ask-oded" oded.id
      "Oded wants to do a real part of the work, not just watch. He also wants to begin Hana's drawing soon. Deniz says using the comb will take a little more time now; wiping can clear the table sooner but leaves a wash to do later. Hana says she can wait for either plan if she knows which tools will stay on the table."
      "Oded can spend time cleaning now or leave a wash for later." :after #("heard") :pattern "ask ?thing what he wants to do")
    (Beat "ask-owner-detail" "ask-owner-detail" deniz.id
      "Deniz says the paint comb is theirs and is normally kept at home. They can lend it for this practice, but Oded should ask before taking it. Oded repeats that the offer is for one brush and one visit. Deniz agrees and says a future loan can be discussed separately. The comb remains in Deniz’s hand until a method is chosen."
      "Deniz owns the comb and offered a loan for this practice only." :after #("hear-oded") :pattern "ask ?thing who owns the comb")
    (Beat "ask-ends-detail" "ask-ends-detail" deniz.id
      "Deniz points to the ends of the damp bristles where the blue paint remains. A stiff pull could bend or break them, so the group should work lightly and stop if the brush resists. Oded asks if a comb is a shortcut that removes all the paint at once. Deniz says no; they will check the cloth and rinse as needed."
      "Deniz will work lightly from the damp bristle ends and check the result." :after #("hear-oded") :pattern "ask ?thing about the brush ends")
    (Beat "ask-time-detail" "ask-time-detail" hana.id
      "Hana has a drawing ready to begin and can wait a little. She wants a clear place for the paper, away from a damp brush. A careful comb lesson takes longer now; a wipe lets her start sooner but leaves Deniz another task afterward. She says either trade is acceptable if the brush is not put among clean tools prematurely."
      "Hana can wait for a lesson or start sooner while the wash remains." :after #("hear-oded") :pattern "ask ?thing about drawing time")
    (Beat "ask-cloth-detail" "ask-cloth-detail" oded.id
      "Oded finds a clean corner of the cloth and asks if he should rub back and forth. Deniz suggests drawing the bristle ends lightly across it, then checking a fresh section. That will show visible paint coming away without proving all paint is gone. Oded practices the movement in the air while the brush stays on the table."
      "Oded can use a clean cloth section to see whether visible paint remains." :after #("hear-oded") :pattern "ask ?thing about the cloth")
    (Beat "ask-resist-detail" "ask-resist-detail" deniz.id
      "Oded asks what happens if the comb catches in the bristles. Deniz says to stop rather than pull harder, dampen the caught part, and work gently from the ends. They will handle the brush together if needed. Hana says the extra pause is worth taking even if her drawing starts a little later."
      "The group will stop and dampen a caught section rather than pull." :after #("hear-oded") :pattern "ask ?thing what to do if it catches")
    (Beat "ask-color-detail" "ask-color-detail" hana.id
      "Hana wants to use a pale color for her drawing. A brush with blue still in it could change that color, so she will use another brush if this one only receives a wipe. Oded asks whether that means his wipe was useless. Hana says it removes some paint and keeps the remaining work visible; it simply is not the full wash."
      "A partial wipe is useful but does not make the brush ready for a new color." :after #("hear-oded") :pattern "ask ?thing why the blue matters")
    (Beat "ask-table-detail" "ask-table-detail" hana.id
      "Hana checks the public path beside the table. She moves her bag under the near side, leaving a clear way past. Deniz puts the cloth away from the edge and makes space for a later drawing. Oded can reach the brush without stretching across Hana’s paper. They have not yet chosen which cleaning method to use."
      "The group cleared the path and gave each task a reachable place." :after #("hear-oded") :pattern "ask ?thing about the table")
    (Beat "ask-water-detail" "ask-water-detail" deniz.id
      "Deniz says the practice brush is already damp and a little clean water is available for rinsing. They will not need to tip a full container near Hana’s drawing. Oded asks whether the brush should be put away wet. Deniz says it can rest on the cloth until it is ready to be stored properly."
      "Deniz will rinse carefully and leave the damp brush on the cloth." :after #("hear-oded") :pattern "ask ?thing about the water")
    (Beat "ask-result-detail" "ask-result-detail" deniz.id
      "Deniz shows Oded how a clean cloth section can reveal visible blue. If no color appears on one wipe, it is a useful sign for the next test, not a guarantee about every part of the brush. Oded says he will describe the wipe rather than write “perfectly clean.” Hana likes a note that tells her what was actually checked."
      "The cloth check shows visible color on that wipe, not an absolute guarantee." :after #("hear-oded") :pattern "ask ?thing what a check can show")
    (Beat "ask-promise-detail" "ask-promise-detail" oded.id
      "Oded says that if he borrows the comb he will hand it back to Deniz after the practice. He asks whether placing it on the table would count. Deniz prefers a direct return so both know the loan has ended. If they use the cloth, Deniz will keep the comb throughout. Oded accepts both arrangements."
      "Oded agreed to return the comb directly if he borrows it." :after #("hear-oded") :pattern "ask ?thing about the return")
    (Beat "ask-later-detail" "ask-later-detail" deniz.id
      "Deniz can wash the brush after Hana’s drawing if the group chooses the quick wipe. They ask Hana to leave the note visible so the task is not forgotten. Oded asks if he can help then. “Ask when we get there,” Deniz says. “Today we should make the current choice and label what remains.”"
      "Deniz will handle the later wash if the quick wipe is chosen." :after #("hear-oded") :pattern "ask ?thing about the later wash")
    (Beat "ask-practice-detail" "ask-practice-detail" oded.id
      "Oded wants to learn a small real movement he can repeat. He does not mind that Deniz keeps responsibility for the tool and brush. Hana says she wants to know when the table is free, not to hurry him through a difficult knot. The three agree to tell each other before changing tasks."
      "Oded wants an active role while Deniz retains responsibility." :after #("hear-oded") :pattern "ask ?thing about helping")
    (Beat "comb-choice" "choose-comb" deniz.id
      "Oded chooses the comb demonstration. Deniz explicitly lends their paint comb for this one brush and places it on the table. Hana agrees to wait while they use the damp brush and then asks for the table back. Deniz asks Oded to return the comb directly afterward, not leave it on the public path."
      "Deniz lent the comb for one demonstration and Hana agreed to wait." :after #("hear-oded") :group "method" :reveal #(#(comb.id table)) :pattern "ask ?thing to lend the comb")
    (Beat "comb-test" "test-comb" comb.id
      "Deniz demonstrates on the ends of the damp bristles with a light hand. Oded tries the same movement and stops when a small knot resists. ‘Do not pull harder,’ Deniz says. They dampen that section and work from the ends again. The brush remains supported on the cloth; no one drags the comb through a dry knot."
      "Oded practiced a light pass and stopped when the bristles resisted." :after #("comb-choice") :pattern "test ?thing")
    (Beat "comb-check" "check-brush" brush
      "Oded wipes the bristle ends on a clean part of the cloth. Little blue marks remain, so Deniz helps him rinse the practice brush and try once more. The next wipe leaves no visible blue on the cloth. Deniz says that is enough for the next paint test, not proof the brush will never need another wash."
      "The rinsed brush left no visible blue on a fresh part of the cloth." :after #("comb-test") :pattern "check the ends of ?thing")
    (Beat "comb-finished" "return-comb" deniz.id
      "Oded returns the comb to Deniz, who puts it away. The damp brush rests on the cloth and the table is cleared for Hana. Oded shows Hana the clean wipe before she starts. She thanks him for letting her know when the space was free; he had a real task and the full wash did not need to wait."
      "Oded returned the comb, and the brush is ready for a later paint test." :after #("comb-check") :reveal #(#(comb.id deniz.id) #(brush cloth)) :pattern "return the comb to ?thing")
    (Beat "cloth-choice" "choose-cloth" oded.id
      "Oded chooses to wipe the brush and leave the wash for later. Deniz keeps the comb. Hana can begin sooner, but the brush will not be ready for another paint color until the later wash. Deniz offers a clean section of cloth and asks Oded not to rub the bristles hard."
      "Oded chose a quicker wipe, leaving a wash for later." :after #("hear-oded") :group "method" :pattern "choose the cloth with ?thing")
    (Beat "cloth-wipe" "wipe-brush" brush
      "Oded draws the damp bristle ends gently across the cloth. Some blue comes away. He tries a clean section and sees a little more blue. Deniz says the wipe removed some paint but did not finish the wash. Oded puts the brush on the cloth instead of returning it to the clean tools."
      "The cloth removed some paint but the brush still needs a wash." :after #("cloth-choice") :pattern "wipe ?thing")
    (Beat "cloth-note" "write-note" hana.id
      "Hana writes ‘brush waiting for a wash’ on a card and puts it beside the brush. She moves her drawing to the clear side of the table. Oded asks whether she can use this brush now. ‘I'll use another one,’ she says. Deniz promises to wash the first brush after the drawing, without pretending it is already clean."
      "Hana labeled the waiting brush and chose another for her drawing." :after #("cloth-wipe") :reveal #(#(card table)) :pattern "write the wash note with ?thing")
    (Beat "cloth-finished" "finish-cloth" deniz.id
      "Deniz keeps the comb and moves the labeled brush and cloth aside. Hana begins her drawing at the cleared table. Oded has helped, but the later wash remains a real job for Deniz. He points out the card so nobody puts the partly cleaned brush back with the clean ones."
      "The partly cleaned brush is labeled for a later wash; Hana can draw now." :after #("cloth-note") :reveal #(#(brush cloth) #(card deniz.id)) :pattern "finish the cloth plan with ?thing"))
  :rooms [street.id] :cast {deniz.id street.id oded.id street.id hana.id street.id}
  :props {comb.id deniz.id table street.id brush table cloth table card None}
  :local {table (Entity "feature" "the cleaning table" #("table") "A work surface with room for a brush and cloth.") brush (Entity "item" "the practice brush" #("brush") "A damp brush with blue paint near its ends.") cloth (Entity "feature" "the cleaning cloth" #("cloth") "A cloth with a clean area for checking the brush.") card (Entity "item" "the wash note" #("card" "note") "A reminder that a brush needs a later wash.")}
  :fixtures [comb.id table brush cloth card] :open-holders {table "on" cloth "on"} :aliases {deniz.id #("deniz") oded.id #("oded") hana.id #("hana") comb.id #("comb")}
  :answers {"how was the brush cared for" outcome "what was agreed about the comb" loan "where is the comb" (fn [w] (at-item w comb.id)) "where is the wash note" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"comb-finished" #("ask deniz about the brush" "ask oded what he wants to do" "ask deniz to lend the comb" "test comb" "check the ends of brush" "return the comb to deniz")
 "cloth-finished" #("ask deniz about the brush" "ask oded what he wants to do" "choose the cloth with oded" "wipe brush" "write the wash note with hana" "finish the cloth plan with deniz")})
(setv optional-walkthroughs {"comb-finished" #("ask deniz about the brush" "ask oded what he wants to do" "ask deniz who owns the comb" "ask deniz about the brush ends" "ask hana about drawing time" "ask oded about the cloth" "ask deniz what to do if it catches" "ask hana why the blue matters" "ask hana about the table" "ask deniz about the water" "ask deniz what a check can show" "ask oded about the return" "ask deniz about the later wash" "ask oded about helping" "ask deniz to lend the comb" "test comb" "check the ends of brush" "return the comb to deniz")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
