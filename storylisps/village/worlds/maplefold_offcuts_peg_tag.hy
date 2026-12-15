"Two Loops and a Tag"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) peg (v.fact "acorn-woodshop-short-offcuts-rack-rack-peg") rack (v.one peg.id "kept-at") shop (v.one peg.id "owner") road (v.one rack.id "street") mina (v.one shop.id "stewards") lise (v.one shop.id "workers") erin (v.fact "erin-muir") stand "offcut-peg-stand" table "offcut-peg-table" one "offcut-peg-first" two "offcut-peg-second" tag "offcut-peg-lise-tag" tray "offcut-peg-tray" note "offcut-peg-record")
(assert (= "staff" (get shop.fields "access"))) (assert (= "staff" (get rack.fields "access"))) (assert (= shop.id (rack.one "building"))) (assert (shop.allowed? "manage" mina.id)) (assert (peg.allowed? "take" mina.id)) (assert (not (peg.allowed? "take" lise.id))) (assert (= #(rack.id "shelf") (v.initial-placement peg.id)))
(defn peg-answer [w] (cond (= (.get w.positions peg.id) stand) "Mina's shop peg is on the outside demonstration stand." (= (.get w.positions peg.id) rack.id) (if (or (in "return-tag" w.story) (in "return-pieces" w.story)) "Mina returned the shop peg to the staff Short Offcuts Rack." "The shop peg is at the staff Short Offcuts Rack.") True "The shop peg has not been set out."))
(defn tag-answer [w] (+ (cond (= (.get w.positions tag) peg.id) "Lise's tag hangs on the peg beside the first offcut." (= (.get w.positions tag) tray) "Lise's tag is on the separate tray." (= (.get w.positions tag) table) "Lise's tag is on the public table." True "Lise has not set out the tag.") (if (or (in "return-tag" w.story) (in "return-pieces" w.story)) " The peg and tray are at the staff rack." "")))
(defn offcut-answer [w] (+ (cond (= (.get w.positions two) peg.id) "The second shop offcut hangs on the peg." (= (.get w.positions two) tray) "The second shop offcut is on the separate tray." True "The second shop offcut has not been set out.") (if (or (in "return-tag" w.story) (in "return-pieces" w.story)) " The peg and tray are at the staff rack." "")))
(defn note-answer [w] (cond (in "record-tag" w.story) "The record says FIRST OFFCUT AND TAG ON PEG; SECOND IN TRAY." (in "record-pieces" w.story) "The record says TWO OFFCUTS ON PEG; TAG IN TRAY." (in "bring" w.story) "The record is blank." True "The record has not been set out."))
(setv base (connected-story "Two Loops and a Tag" road.id
 "Mina brings the shop's Short Offcuts Rack peg outside with two looped offcuts. Lise wants room for her work tag. The group can keep the tag on the peg and one offcut in a tray, or hang both offcuts and keep the tag on the tray. Mina returns both holders to the staff rack."
 "Test the actual loops, agree which two hang together, and have Mina return the shop peg."
 {"finish-tag" #("finish-tag" "The tag and first offcut hang on the returned peg.") "finish-pieces" #("finish-pieces" "Both offcuts hang on the returned peg and the tag waits in the tray.")}
 #(
 (Beat "ask-mina" "ask-mina" mina.id
  "Mina manages Acorn Woodshop. The Short Offcuts Rack is staff space inside, and its small peg belongs to the shop. Mina may take or shift the peg; the visitor and Lise may not take it. Two short offcuts hang there by their own loops. Lise would like space for a separate looped work tag."
  "Mina manages Acorn Woodshop." :pattern "ask ?thing about the rack peg")
 (Beat "ask-lise" "ask-lise" lise.id
  "Lise says her separate tag names the next lesson. She wants it to hang with the offcuts so a worker can find the right place, but she does not want to lose either piece. She asks Mina whether a tagged place and the two pieces can be arranged without pretending the short peg has room for every loop."
  "Lise says her separate tag names the next lesson." :pattern "ask ?thing about the work tag" :after #("ask-mina"))
 (Beat "ask-erin" "ask-erin" erin.id
  "Erin asks whether removing an offcut from the peg would mean throwing it away. Mina says no: the shop can keep it in a separate tray at the rack. The visitor can help compare the actual loops outside while Mina handles her shop peg. The staff room stays closed to visitors."
  "Erin asks whether removing an offcut from the peg would mean throwing it away." :pattern "ask ?thing about the two offcuts" :after #("ask-lise"))
 (Beat "bring" "bring" mina.id
  "Mina takes the actual shop peg from the staff rack and brings it to a public table on Red Sill. The two actual looped offcuts remain hanging on it. Lise sets her separate looped tag and an empty tray on the table. Mina retains the peg; it has not been lent to the visitor."
  "Mina takes the actual shop peg from the staff rack and brings it to a public table on Red Sill." :pattern "bring the peg outside with ?thing" :after #("ask-erin") :reveal #(#(stand road.id) #(table road.id) #(peg.id stand) #(one peg.id) #(two peg.id) #(tag table) #(tray table) #(note table)))
 (Beat "check-one" "check-one" lise.id
  "Lise points to the first short offcut and its loop on Mina’s peg. The second piece hangs by a separate loop beside it. Both are shop pieces and neither is cut or changed in this lesson. Erin asks where the separate work tag could go."
  "Lise points to the first short offcut and its loop on Mina’s peg." :pattern "check the first hanging offcut with ?thing" :after #("bring"))
 (Beat "check-two" "check-two" mina.id
  "Mina shows that the second offcut also hangs on the short peg. With those two particular loops in place, the end of the peg has no clear space for Lise’s tag loop. Mina will test that at the table rather than say every possible object would fit or fail."
  "Mina shows that the second offcut also hangs on the short peg." :pattern "check the second hanging offcut with ?thing" :after #("check-one"))
 (Beat "try-tag" "try-tag" lise.id
  "Lise brings the actual tag loop to the occupied end. With the two offcut loops already there, she cannot seat it on the peg without moving one of them. She puts the tag back on the table. Both offcuts remain on the peg; the test did not hang the tag."
  "Lise brings the actual tag loop to the occupied end." :pattern "try the tag loop with ?thing" :after #("check-two") :reveal #(#(tag table)))
 (Beat "ask-space" "ask-space" erin.id
  "Erin suggests putting one shop offcut in the empty rack tray, then trying Lise’s tag in its place. Mina agrees to move the second offcut for a real test. She will keep the first on the peg, and the second stays owned by the shop even when it is on the tray."
  "Erin suggests putting one shop offcut in the empty rack tray, then trying Lise’s tag in its place." :pattern "ask ?thing about making space" :after #("try-tag"))
 (Beat "move-two" "move-two" mina.id
  "Mina lifts the actual second offcut and its loop off the peg and puts it on the separate tray. The first offcut still hangs on the peg. Lise’s tag remains on the table, and Mina has not yet tested it in the cleared place."
  "Mina lifts the actual second offcut and its loop off the peg and puts it on the separate tray." :pattern "move the second offcut to the tray with ?thing" :after #("ask-space") :reveal #(#(two tray)))
 (Beat "hang-tag" "hang-tag" lise.id
  "Lise puts her actual tag loop on the cleared part of the peg beside the first offcut. Mina checks that both loops are seated. The second offcut remains on the tray. This check establishes this arrangement only; the group has not returned the peg to the staff rack."
  "Lise puts her actual tag loop on the cleared part of the peg beside the first offcut." :pattern "hang the tag beside the first offcut with ?thing" :after #("move-two") :reveal #(#(tag peg.id)))
 (Beat "discuss" "discuss" mina.id
  "Mina asks Lise whether the work tag should stay on the peg with the first offcut, or whether both offcuts should hang there and the tag wait on the tray. In either arrangement the peg and both shop offcuts will return to the staff rack, and Lise can read the separate record outside. Both pieces stay with the shop."
  "Mina asks Lise whether the work tag should stay on the peg with the first offcut, or whether both offcuts should hang there and the tag wait on the tray." :pattern "discuss the rack arrangement with ?thing" :after #("hang-tag"))
 (Beat "choose-tag" "choose-tag" lise.id
  "Lise chooses to leave her tag hanging beside the first offcut. Mina agrees to keep the second offcut in the rack tray. The pieces are still on the public demonstration table until Mina actually takes the setup back inside."
  "Lise chooses to leave her tag hanging beside the first offcut." :pattern "choose the hanging tag with ?thing" :after #("discuss") :group "choice")
 (Beat "record-tag" "record-tag" erin.id
  "Erin writes FIRST OFFCUT AND TAG ON PEG; SECOND IN TRAY on the separate card. Mina checks the actual objects: first offcut and tag on the peg, second offcut in the tray. She has not yet carried either holder back to the staff rack."
  "Erin writes FIRST OFFCUT AND TAG ON PEG; SECOND IN TRAY on the separate card." :pattern "record the hanging tag with ?thing" :after #("choose-tag"))
 (Beat "return-tag" "return-tag" mina.id
  "Mina takes the actual peg and separate tray back to the staff Short Offcuts Rack, then comes outside. The first offcut and Lise’s tag remain on the peg; the second offcut remains in the tray at the rack. Erin keeps the record at the public table. No visitor entered the staff shop."
  "Mina takes the actual peg and separate tray back to the staff Short Offcuts Rack, then comes outside." :pattern "return the tagged setup with ?thing" :after #("record-tag") :reveal #(#(peg.id rack.id) #(tray rack.id)))
 (Beat "finish-tag" "finish-tag" lise.id
  "Lise reads the record outside: the first offcut and her tag hang on the peg; the second offcut is in the tray at the staff rack. Mina has returned the shop peg. Both offcuts remain with the shop, and Lise has not taken the peg."
  "Lise reads the record outside: the first offcut and her tag hang on the peg; the second offcut is in the tray at the staff rack." :pattern "finish the hanging tag plan with ?thing" :after #("return-tag") :group "ending")
 (Beat "choose-pieces" "choose-pieces" lise.id
  "Lise chooses to keep both offcuts hanging and leave her work tag on the tray. Mina agrees. The tag still hangs beside the first offcut until Lise actually removes it; the second offcut is still on the tray."
  "Lise chooses to keep both offcuts hanging and leave her work tag on the tray." :pattern "choose both hanging offcuts with ?thing" :after #("discuss") :group "choice")
 (Beat "exchange" "exchange" mina.id
  "Lise removes her tag from the peg and puts it on the tray. Mina puts the actual second offcut back on the peg beside the first. The two offcuts now hang together; the tag rests separately on the tray. The setup is still on the public demonstration table."
  "Lise removes her tag from the peg and puts it on the tray." :pattern "exchange the tag and second offcut with ?thing" :after #("choose-pieces") :reveal #(#(tag tray) #(two peg.id)))
 (Beat "record-pieces" "record-pieces" erin.id
  "Erin writes TWO OFFCUTS ON PEG; TAG IN TRAY on the separate card. Mina checks both offcut loops on the peg and Lise’s tag on the tray. She has not yet taken the holders back to the staff rack."
  "Erin writes TWO OFFCUTS ON PEG; TAG IN TRAY on the separate card." :pattern "record the two offcuts with ?thing" :after #("exchange"))
 (Beat "return-pieces" "return-pieces" mina.id
  "Mina takes the actual peg and the separate tray back to the staff Short Offcuts Rack, then comes outside. Both offcuts remain on the peg and Lise’s tag remains on the tray at the rack. Erin keeps the record on the public table. No visitor entered the staff shop."
  "Mina takes the actual peg and the separate tray back to the staff Short Offcuts Rack, then comes outside." :pattern "return the two offcuts with ?thing" :after #("record-pieces") :reveal #(#(peg.id rack.id) #(tray rack.id)))
 (Beat "finish-pieces" "finish-pieces" lise.id
  "Lise reads the record outside: both shop offcuts hang on the peg and her tag waits on the rack tray. Mina has returned the shop peg. Both offcuts remain with the shop, and Lise has not taken the peg."
  "Lise reads the record outside: both shop offcuts hang on the peg and her tag waits on the rack tray." :pattern "finish the two offcut plan with ?thing" :after #("return-pieces") :group "ending")
 (Beat "ask-peg" "ask-peg" mina.id
  "Mina says the peg is on the outside stand."
  "Mina says the peg is on the outside stand.." :pattern "ask ?thing where the peg is" :after #("bring"))
 (Beat "ask-tag" "ask-tag" lise.id
  "Lise says the tag is on the outside table."
  "Lise says the tag is on the outside table.." :pattern "ask ?thing where the tag is" :after #("bring"))
 (Beat "ask-offcut" "ask-offcut" erin.id
  "Erin says the second offcut hangs on the peg."
  "Erin says the second offcut hangs on the peg.." :pattern "ask ?thing where the second offcut is" :after #("bring"))
 ) :rooms [road.id shop.id rack.id] :closed [shop.id rack.id] :cast {mina.id road.id lise.id road.id erin.id road.id} :props {peg.id rack.id stand None table None one peg.id two peg.id tag None tray None note None}
 :local {stand (Entity "feature" "the outside peg stand" #("peg stand" "stand") "A stand for Mina's demonstration peg.") table (Entity "feature" "the outside work table" #("work table" "table") "A public table for the loop test.") one (Entity "feature" "the first looped offcut" #("first offcut") "One short shop offcut with its own loop.") two (Entity "feature" "the second looped offcut" #("second offcut") "A separate short shop offcut with its own loop.") tag (Entity "feature" "Lise's looped work tag" #("work tag" "tag") "Lise's separate tag for the next lesson.") tray (Entity "feature" "the rack tray" #("rack tray" "tray") "A separate tray for the rack arrangement.") note (Entity "feature" "the rack arrangement record" #("arrangement record" "record") "A separate public record of the agreed arrangement.")}
 :fixtures [peg.id stand table one two tag tray note] :open-holders {stand "on" table "on" peg.id "on" tray "on"} :aliases {mina.id #("mina") lise.id #("lise") erin.id #("erin") peg.id #("rack peg" "peg")} :answers {"where is the rack peg" peg-answer "where is lises tag" tag-answer "where is the second offcut" offcut-answer "what does the arrangement record say" note-answer} :village v))
(defclass OffcutPeg [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "return-tag") (not (in "record-tag" self.story))) "The group has not chosen and recorded the tag arrangement.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-peg") (.play-beat (super) (beat._replace :reply (peg-answer self))) (= beat.id "ask-tag") (.play-beat (super) (beat._replace :reply (tag-answer self))) (= beat.id "ask-offcut") (.play-beat (super) (beat._replace :reply (offcut-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item peg.id) (peg-answer self) (= item tag) (tag-answer self) (= item two) (offcut-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type OffcutPeg entry-room road.id anchor-facts #("acorn-woodshop-short-offcuts-rack-rack-peg" "acorn-woodshop-short-offcuts-rack" "acorn-woodshop" "red-sill" "mina-soto" "lise-clay" "erin-muir") walkthroughs {"finish-tag" #("ask mina about the rack peg" "ask lise about the work tag" "ask erin about the two offcuts" "bring the peg outside with mina" "check the first hanging offcut with lise" "check the second hanging offcut with mina" "try the tag loop with lise" "ask erin about making space" "move the second offcut to the tray with mina" "hang the tag beside the first offcut with lise" "discuss the rack arrangement with mina" "choose the hanging tag with lise" "record the hanging tag with erin" "return the tagged setup with mina" "finish the hanging tag plan with lise") "finish-pieces" #("ask mina about the rack peg" "ask lise about the work tag" "ask erin about the two offcuts" "bring the peg outside with mina" "check the first hanging offcut with lise" "check the second hanging offcut with mina" "try the tag loop with lise" "ask erin about making space" "move the second offcut to the tray with mina" "hang the tag beside the first offcut with lise" "discuss the rack arrangement with mina" "choose both hanging offcuts with lise" "exchange the tag and second offcut with mina" "record the two offcuts with erin" "return the two offcuts with mina" "finish the two offcut plan with lise")})
(setv optional-walkthroughs {"finish-tag" #("ask mina about the rack peg" "ask lise about the work tag" "ask erin about the two offcuts" "bring the peg outside with mina" "ask mina where the peg is" "ask lise where the tag is" "ask erin where the second offcut is" "check the first hanging offcut with lise" "check the second hanging offcut with mina" "try the tag loop with lise" "ask erin about making space" "move the second offcut to the tray with mina" "hang the tag beside the first offcut with lise" "discuss the rack arrangement with mina" "choose the hanging tag with lise" "record the hanging tag with erin" "return the tagged setup with mina" "finish the hanging tag plan with lise")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
