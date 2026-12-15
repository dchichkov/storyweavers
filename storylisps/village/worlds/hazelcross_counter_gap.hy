"A small handle needs room to move, or a different way to pull it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) counter (v.fact "clock-lane-fitting-shop-small-parts-counter") shop (v.one counter.id "building") road (v.one shop.id "street") token (v.fact "clock-lane-fitting-shop-small-parts-counter-claim-token") rosa (v.one shop.id "stewards") inez (v.fact "inez-vega") huw (v.fact "huw-lang") table "counter-gap-table" drawer "counter-gap-drawer" face "counter-gap-face" handle "counter-gap-handle" thin "counter-gap-thin-washer" thick "counter-gap-thick-washer" screw "counter-gap-screw" sample-screw "counter-gap-sample-screw" tray "counter-gap-tray" strip "counter-gap-test-strip" spare "rosa-spare-smooth-strip" loop "counter-gap-soft-loop" rub "counter-gap-rub-mark" gap "counter-gap-open-gap" ready-note "counter-gap-ready-note" loop-note "counter-gap-loop-note" test-note "counter-gap-test-note")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get counter.fields "access")))
(assert (shop.allowed? "manage" rosa.id))
(assert (= shop.id (token.one "owner")))
(assert (= counter.id (token.one "kept-at")))
(assert (token.allowed? "shift" rosa.id))
(assert (not (token.allowed? "take" huw.id)))
(assert (in inez.id (rosa.targets "neighbor")))
(defn gap-answer [w] (cond (in "check-final-gap" w.story) "The test strip passes through the checked gap after the thin washer was fitted; the handle turns in this short test." (in "fit-thin" w.story) "The thin washer is fitted; the gap and turn have not yet been checked." (in "try-gap" w.story) "The strip did not pass behind the handle in the first test; the handle rubbed the drawer face." True "The group has not yet tested the gap behind the handle."))
(defn plan-answer [w] (cond (in "finish-washer" w.story) "Huw's handle has the thin washer, and the checked strip passed the gap; the drawer remains at the counter." (in "finish-loop" w.story) "Huw's handle remains unchanged, with a soft loop added for pulling the drawer; the washer is unused." (in "choose-washer" w.story) "Huw chose the thin washer; fitting and a repeated gap check remain." (in "choose-loop" w.story) "Huw chose the soft loop; the loop still needs to be fitted and tried." True "Huw has not yet chosen how to use the drawer handle."))
(defn mark-answer [w] (cond (in "show-rub" w.story) "A small rubbed line is visible on the drawer face behind the handle." (in "open-drawer" w.story) "The drawer is on the counter, but the group has not yet turned the handle to inspect behind it." True "Huw's drawer has not yet been prepared for the handle check."))
(setv base (connected-story "Room for the Handle" road.id
 "Huw brings a small drawer to Rosa's public fitting shop. Its handle pulls the drawer, but he notices it rubs when he turns it. Rosa and Inez check the actual contact and compare a thin washer with a separate soft loop. Huw can choose whether Rosa changes the handle or leaves it alone and adds the loop for pulling."
 "Find the rubbed place, test the gap, and help Huw choose and check one way to use his drawer."
 {"finish-washer" #("finish-washer" "A thin washer makes room for the handle in the repeated check.") "finish-loop" #("finish-loop" "A soft loop lets Huw pull the drawer without changing the handle.")}
 #(
 (Beat "ask-huw" "ask-huw" huw.id
 "Huw brings his own small drawer to the fitting shop on Clock Lane. He can pull it by its round handle, but when he turns the handle he feels it rub against the drawer face. ‘I would like to know where it touches before we change anything,’ he says. Rosa agrees to inspect the actual handle and asks Inez to watch the contact from the side."
 "Huw asks for an actual contact check before choosing a change." :pattern "ask ?thing about the drawer")
 (Beat "ask-rosa" "ask-rosa" rosa.id
 "Rosa manages the public Clock Lane Fitting Shop at 50 Clock Lane. She offers a clean place at the Small Parts Counter for the drawer and two separate washers to compare. ‘A part that fits the screw is not automatically the right thickness for the job,’ she says. Huw keeps ownership of his drawer and will decide whether any part is fitted to it."
 "Rosa offers two washers for a check; Huw retains the decision." :after #("ask-huw") :pattern "ask ?thing about the handle")
 (Beat "ask-inez" "ask-inez" inez.id
 "Inez says she can watch from the side and point to the place where the handle touches. She suggests a soft loop as another way to pull the drawer without needing to turn the handle. Huw says that would leave the rubbing handle unchanged, but might still meet his need. Rosa agrees to compare that option with making a small gap before Huw chooses."
 "Inez offers a pulling loop as an alternative to changing the handle." :after #("ask-rosa") :pattern "ask ?thing about pulling")
 (Beat "visit-counter" "visit-counter" rosa.id
 "Rosa leads the group into the public shop and to the public Small Parts Counter. The shop's claim token is kept there; Rosa may shift or lend it, but Huw may not take it. This visit is not an order collection, so the token stays in its own place. Rosa sets a clean table, two washers, a soft loop and a thin card test strip beside Huw's closed drawer."
 "The shop token stays at its place while separate parts are prepared." :after #("ask-inez") :pattern "visit the parts counter with ?thing" :reveal #(#(rosa.id counter.id) #(inez.id counter.id) #(huw.id counter.id) #(table counter.id) #(drawer table) #(handle drawer) #(screw handle) #(face drawer) #(thin table) #(thick table) #(loop table) #(strip table) #(tray table)))
 (Beat "open-drawer" "open-drawer" huw.id
 "Huw opens his small drawer and takes out its loose contents before the handle check. He closes it again and holds the empty drawer steady on the clean table. Rosa leaves the handle fitted for the first observation; no screw or washer has yet been removed. Inez takes a position where she can see the edge without placing a finger under the handle."
 "Huw prepared the empty drawer without changing its handle." :after #("visit-counter") :pattern "prepare the empty drawer with ?thing")
 (Beat "show-rub" "show-rub" huw.id
 "Huw slowly turns his actual handle once while Inez watches its edge. A small rubbed line appears on the drawer face where the handle meets it. Huw stops and points to the same line. Rosa says they have found one contact on this drawer, not proved that every stiff handle has the same cause. The handle remains fitted, and the line is visible for inspection."
 "A small rubbed line is visible behind Huw's handle." :after #("open-drawer") :pattern "turn the handle slowly with ?thing" :reveal #(#(rub face)))
 (Beat "try-gap" "try-gap" inez.id
 "Inez tries the separate thin card strip at the checked point behind the handle. It does not pass between the handle and the drawer face. She leaves the strip beside the drawer and tells Huw what she saw. Rosa says this is a check of this position with this strip; the result does not measure every part of the handle."
 "The thin strip did not pass at the rubbed point." :after #("show-rub") :pattern "try the test strip with ?thing" :reveal #(#(test-note table)))
 (Beat "compare-washers" "compare-washers" rosa.id
 "Rosa tries the two washer openings on a separate practice screw of the same size as the fitted handle screw. Both openings fit the practice screw. She compares their thickness with the exposed length of the actual screw: the thick one would leave too little screw, while the thin one leaves enough for a short check. Huw asks to see the two pieces separately, and Rosa leaves them side by side instead of fitting either before he decides."
 "Both washers fit the screw opening, but only the thin one leaves enough screw for this handle." :after #("try-gap") :pattern "compare the washers with ?thing" :reveal #(#(sample-screw table)))
 (Beat "try-loop" "try-loop" huw.id
 "Huw holds the separate soft loop around the outside of his handle without fastening it. He can pull the drawer toward himself without turning the handle. Inez points out that the rubbed line remains: the loop gives another way to pull, not a repair to the contact. Huw puts the loop back on the table, and Rosa leaves both washers loose."
 "The loose loop offers a pull without changing the rubbing handle." :after #("compare-washers") :pattern "try the soft loop with ?thing")
 (Beat "discuss" "discuss" huw.id
 "Huw compares what he saw. If he agrees to the thin washer, Rosa can fit it, check the screw and try the same strip and handle again. Or he can keep the handle as it is and tie the soft loop for a pull that does not require turning it. Both choices answer his use differently; neither makes the rubbed line disappear. The shop token is not needed."
 "Huw can choose a checked washer change or a pull using the soft loop." :after #("try-loop") :pattern "discuss the handle plans with ?thing")
 (Beat "choose-washer" "choose-washer" huw.id
 "Huw asks Rosa to fit the thin washer. He agrees to let her remove the handle screw for this work; the thick washer and soft loop stay separate on the table. Rosa says the handle is not ready until she seats the screw and repeats the actual gap and turn checks. The drawer remains Huw's throughout."
 "Huw authorized the thin washer; fitting and checking remain." :after #("discuss") :group "choice" :pattern "choose the thin washer with ?thing")
 (Beat "remove-handle" "remove-handle" rosa.id
 "Rosa removes the screw and lifts the handle clear of the drawer face. She puts the actual handle and screw on the catch tray. The thin washer remains beside the drawer and the rubbed line remains visible on the face. Huw can inspect the separate pieces before Rosa adds anything. Inez checks that the small screw stays inside the tray."
 "The handle and screw are in the catch tray; the thin washer is still separate." :after #("choose-washer") :pattern "remove the handle with ?thing" :reveal #(#(handle tray) #(screw tray)))
 (Beat "fit-thin" "fit-thin" rosa.id
 "Rosa puts the thin washer between the handle and the drawer face, then seats the same screw. The handle is back on Huw's drawer, with the washer in the joint. Huw checks that the thick washer is still on the table. Rosa has not yet tried the strip or turned the handle after the change, so the fitting alone is not a successful test."
 "The thin washer is fitted; the repeated gap and turn checks remain." :after #("remove-handle") :pattern "fit the thin washer with ?thing" :reveal #(#(handle drawer) #(thin handle) #(screw handle)))
 (Beat "check-final-gap" "check-final-gap" inez.id
 "Inez tries the same thin card strip at the same checked point. This time it passes behind the handle. She leaves the strip in the gap for Huw to see before removing it. Rosa turns the handle slowly and it moves without rubbing during this short check. Huw agrees that the gap test and the movement both concern this drawer and this position."
 "The same strip passes the checked gap and the handle turns without rubbing in this short check." :after #("fit-thin") :pattern "check the new gap with ?thing" :reveal #(#(gap handle) #(strip gap)))
 (Beat "finish-washer" "finish-washer" huw.id
 "Huw removes the test strip and leaves it on the table, then turns his own handle once more. It moves without rubbing during the short repeat. The thin washer and screw remain in the handle; the thick washer and soft loop remain unused. Rosa writes a separate CHECKED GAP note beside the drawer. Huw's drawer stays on the counter for him to take when he is ready."
 "The thin washer remains fitted after the repeated gap and turn check." :after #("check-final-gap") :group "ending" :pattern "finish the washer check with ?thing" :reveal #(#(strip table) #(ready-note table)))
 (Beat "choose-loop" "choose-loop" huw.id
 "Huw chooses the soft loop and asks Rosa to leave the handle and screw unchanged. He says he needs a comfortable pull and can avoid turning the handle. Rosa confirms that the rubbed line and original contact will remain; she will not describe the loop as a repair. The two washers stay loose on the table while the actual loop is tied."
 "Huw chose the loop and did not authorize a handle change." :after #("discuss") :group "choice" :pattern "choose the soft loop with ?thing")
 (Beat "fit-loop" "fit-loop" huw.id
 "Huw ties the actual soft loop around the outside of his handle. The handle and screw stay in their original positions, and both washers remain on the table. Inez checks that the loop is secure enough for a gentle pull and that it does not cover the rubbed line. Huw has not yet pulled the drawer using the tied loop."
 "The loop is tied to the unchanged handle; the final pull remains." :after #("choose-loop") :pattern "tie the soft loop with ?thing" :reveal #(#(loop handle)))
 (Beat "finish-loop" "finish-loop" huw.id
 "Huw uses the tied loop to pull his empty drawer gently across the clean table without turning the handle. The loop stays tied for this short pull, and the rubbed line remains visible. Rosa writes LOOP FOR PULLING on a separate note. The handle was not repaired; both washers remain unused and Huw's drawer stays at the counter for him to take when ready."
 "The loop supports a gentle pull while the original handle remains unchanged." :after #("fit-loop") :group "ending" :pattern "finish the loop pull with ?thing" :reveal #(#(loop-note table)))
 (Beat "ask-token" "ask-token" rosa.id
 "Rosa identifies the shop's claim token at the Small Parts Counter. It belongs to the fitting shop; she can lend or shift it, but Huw cannot simply take it. No order is being collected in this visit, so the token stays at its own place. Huw's drawer and the separate practice parts can be checked without using it."
 "The claim token remains at the public counter." :after #("visit-counter") :pattern "ask ?thing about the token")
 (Beat "ask-rub" "ask-rub" inez.id
 "Inez recalls the first turn of Huw's actual handle and the rubbed line she saw on the drawer face. The line records that contact in the first check. It will not disappear merely because a washer or loop is later chosen. The group must check movement after any fitting instead of treating the old line as a result of the new setup."
 "The rubbed line belongs to the first handle observation." :after #("show-rub") :pattern "ask ?thing about the line")
 (Beat "ask-washers" "ask-washers" rosa.id
 "Rosa recalls comparing the two washer openings with the screw and the remaining screw length. Both openings fit; only the thin washer left enough screw for this handle. That comparison is about these actual pieces, not a general rule for every screw. The comparison did not require fitting either washer."
 "The washer choice depends on both the opening and the available screw length." :after #("compare-washers") :pattern "ask ?thing about the washer sizes")
 (Beat "prepare-spare" "prepare-spare" rosa.id
 "Rosa takes a separate smooth card strip of the same eight by two centimeter size as the test strip. She checks its straight edge against the work table and slides it along a small practice gap, then lifts it clear. It is a separate spare, not Huw's drawer or the shop token. The result only shows that this strip passed that practice gap; any later work needs its own fit check."
 "A separate spare strip passed a small practice gap." :after #("compare-washers") :pattern "prepare a spare strip with ?thing" :reveal #(#(spare table)))
 (Beat "give-spare" "give-spare" rosa.id
 "Rosa offers the separate spare strip to you after its practice check. ‘You may keep this one,’ she says. ‘Try its actual size and surface for a new job before relying on it.’ She gives it directly to you. The original test strip stays at the shop with Huw's drawer, and the shop claim token stays at the counter."
 "Rosa gives the separate spare strip to the visitor." :after #("prepare-spare") :pattern "ask ?thing for the spare strip" :reveal #(#(spare "pack")))
 ) :rooms [road.id shop.id counter.id] :cast {rosa.id road.id inez.id road.id huw.id road.id} :props {token.id counter.id table None drawer None face None handle None thin None thick None screw None sample-screw None tray None strip None spare None loop None rub None gap None ready-note None loop-note None test-note None}
 :local {table (Entity "feature" "small parts work table" #("work table") "A clean work table at the public Small Parts Counter.") drawer (Entity "feature" "Huw's small drawer" #("small drawer" "drawer") "Huw's own small drawer with a round handle.") face (Entity "feature" "drawer front face" #("drawer face") "The front face behind Huw's handle.") handle (Entity "feature" "Huw's round handle" #("round handle" "handle") "The round handle Huw wants to use on his drawer.") thin (Entity "item" "thin handle washer" #("thin washer") "A thin washer Rosa brought for comparison.") thick (Entity "item" "thick handle washer" #("thick washer") "A thicker washer Rosa brought for comparison.") screw (Entity "item" "handle screw" #("handle screw") "The screw for Huw's round handle.") sample-screw (Entity "item" "practice screw" #("practice screw") "A separate practice screw of the same size as the handle screw.") tray (Entity "feature" "small parts catch tray" #("catch tray") "A tray for holding Huw's removed small parts.") strip (Entity "item" "test gap strip" #("test strip") "A thin smooth card strip eight centimeters long and two centimeters wide, used for the gap check.") spare (Entity "item" "Rosa's spare smooth strip" #("spare strip") "A separate smooth card strip eight centimeters long and two centimeters wide; check its fit for a new job.") loop (Entity "item" "soft pulling loop" #("soft loop") "A separate loop for pulling without turning the handle.") rub (Entity "item" "drawer rub line" #("rub line") "A small line where the original handle rubbed the drawer face.") gap (Entity "feature" "checked handle gap" #("handle gap") "The place behind the fitted handle where the strip passed.") ready-note (Entity "item" "checked gap note" #("gap note") "CHECKED GAP: the strip passed and the handle turned in a short repeat.") loop-note (Entity "item" "pulling loop note" #("loop note") "LOOP FOR PULLING: the original handle contact remains.") test-note (Entity "item" "first gap note" #("first note") "The strip did not pass at the checked point before the change.")}
 :fixtures [token.id table drawer face handle thin thick screw sample-screw tray strip loop rub gap ready-note loop-note test-note] :open-holders {table "on" drawer "on" face "on" handle "on" tray "in" gap "in"} :aliases {rosa.id #("rosa") inez.id #("inez") huw.id #("huw") token.id #("claim token")} :answers {"gap" gap-answer "plan" plan-answer "mark" mark-answer "where is the drawer" (fn [w] (at-item w drawer)) "where is the strip" (fn [w] (at-item w spare))} :village v))
(defclass CounterGap [base]
 (defn take [self item]
  (when (and (= item spare) (not (in "give-spare" self.story))) (raise (RuleError "Rosa has not offered the spare strip.")))
  (.take (super) item)))
(setv story-type CounterGap entry-room road.id anchor-facts #("clock-lane-fitting-shop-small-parts-counter" "clock-lane-fitting-shop-small-parts-counter-claim-token" "clock-lane-fitting-shop" "clock-lane" "rosa-dale" "inez-vega" "huw-lang"))
(setv common #("ask huw about the drawer" "ask rosa about the handle" "ask inez about pulling" "visit the parts counter with rosa" "go to clock lane fitting shop" "go to small parts counter" "prepare the empty drawer with huw" "turn the handle slowly with huw" "try the test strip with inez" "compare the washers with rosa" "try the soft loop with huw" "discuss the handle plans with huw"))
(setv walkthroughs {"finish-washer" (+ common #("choose the thin washer with huw" "remove the handle with rosa" "fit the thin washer with rosa" "check the new gap with inez" "finish the washer check with huw")) "finish-loop" (+ common #("choose the soft loop with huw" "tie the soft loop with huw" "finish the loop pull with huw"))})
(setv optional-walkthroughs {"finish-washer" (+ common #("ask rosa about the token" "ask inez about the line" "ask rosa about the washer sizes" "prepare a spare strip with rosa" "ask rosa for the spare strip" "choose the thin washer with huw" "remove the handle with rosa" "fit the thin washer with rosa" "check the new gap with inez" "finish the washer check with huw"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
