"A check weight reveals a pointer away from zero, then a choice determines whether to check again."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.worlds.kingfisher-stall-change-four [four coin-detail])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) scale (v.fact "eastgate-parcel-room-street-scale") room (v.one scale.id "building") road (v.one room.id "street") weight (v.fact "eastgate-parcel-room-street-scale-check-weight") reem (v.one room.id "stewards") faris (v.fact "faris-moss") enzo (v.fact "enzo-lane") table "weight-return-table" dial "weight-return-dial" zero "weight-return-zero" offset "weight-return-offset" high "weight-return-high" reference "weight-return-reference" transit "weight-return-transit" needle "weight-return-needle" pan "weight-return-pan" pan-flat "weight-return-pan-flat" pan-lift "weight-return-pan-lift" under "weight-return-under" scrap "weight-return-paper" tray "weight-return-tray" envelope "weight-return-envelope" empty-note "weight-return-empty-note" high-note "weight-return-high-note" clear-note "weight-return-clear-note" pass-note "weight-return-pass-note" ready-note "weight-return-ready-note" wait-note "weight-return-wait-note")
(assert (= "public" (get room.fields "access")))
(assert (= "public" (get scale.fields "access")))
(assert (room.allowed? "manage" reem.id))
(assert (= room.id (weight.one "owner")))
(assert (= scale.id (weight.one "kept-at")))
(assert (weight.allowed? "shift" reem.id))
(assert (not (weight.allowed? "take" faris.id)))
(assert (in faris.id (reem.targets "child")))
(assert (in enzo.id (reem.targets "neighbor")))
(defn reading-answer [w] (cond (= (.get w.positions needle) high) "With the check weight on the pan, the pointer is above its known reference mark." (= (.get w.positions needle) reference) "With the check weight on the pan after clearing the scrap, the pointer is at its known reference mark." (= (.get w.positions needle) offset) "With the empty pan, the pointer is away from zero; the cause is not shown by that reading alone." (= (.get w.positions needle) transit) "The pan is raised for inspection; no resting reading is being claimed." (= (.get w.positions needle) zero) "With the lowered empty pan, the pointer is at zero." True "The group has not yet set out the scale check.") )
(defn weight-answer [w] (cond (= (.get w.positions weight.id) pan) "The parcel room's actual check weight is on the scale pan under Reem's care." (= (.get w.positions weight.id) tray) "The actual check weight is on the separate rest tray under Reem's care." (= (.get w.positions weight.id) scale.id) "The check weight is at its place at the public Street Scale." True "The check weight has not yet been brought to the work setup."))
(defn plan-answer [w] (cond (in "finish-again" w.story) "Reem checked again with the actual weight at the reference mark, removed it and saw the empty pointer return to zero. A note records both checks at the scale." (in "finish-wait" w.story) "Reem did not check again with the weight after clearing the paper; a wait note is at the scale and the paper is kept for a later look." (in "return-again" w.story) "The weight is back at its place and the empty pointer is at zero; the result note remains." (in "check-again" w.story) "The pointer matched the reference with the weight on the pan; returning the weight and checking zero remain." (in "set-again" w.story) "The weight is on the cleared pan again; Reem has not yet compared the pointer with the reference." (in "choose-again" w.story) "Reem chose to repeat the weight check; the weight remains at rest until placed." (in "keep-scrap" w.story) "The removed paper is in the clear envelope; the wait note remains." (in "choose-wait" w.story) "Reem chose to leave the scale waiting for a later check; the removed paper is still on the table." True "Reem has not yet chosen whether to repeat the check after clearing the paper."))
(setv base (connected-story "The Pointer After the Weight" road.id
 "At the public Street Scale, Reem checks the parcel room's own reference weight and finds the pointer does not behave as expected. The group keeps the actual weight, the pan and the pointer visible at each step. They inspect the pan and choose whether to repeat the check now or leave it waiting. Neither outcome claims that every parcel reading is correct."
 "Observe the empty and weight readings, inspect the pan, then repeat the check or leave a clear wait note."
 {"finish-again" #("finish-again" "Reem repeats the reference-weight check and the empty return.") "finish-wait" #("finish-wait" "Reem leaves a wait note without claiming a repeated check.")}
 #(
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem manages the public Eastgate Parcel Room at 40 East Avenue. Her child Faris notices that the pointer at the Street Scale does not appear to sit at zero with an empty pan. Reem says the parcel room's own check weight has a known reference mark, but they should not use a parcel or promise a weight reading until they understand what the scale is showing."
 "Reem will examine an unexpected empty-scale pointer before any parcel reading." :pattern "ask ?thing about the pointer")
 (Beat "ask-faris" "ask-faris" faris.id
 "Faris says he sees the pointer away from the zero mark, but he cannot tell why from a single glance. He asks whether the check weight can help them compare the reading with a known mark. Reem agrees to show the empty view and the weight view separately. Faris will observe; the check weight belongs to the parcel room and is not his to take."
 "Faris wants separate observations with the pan empty and with the known weight." :after #("ask-reem") :pattern "ask ?thing about the empty view")
 (Beat "ask-enzo" "ask-enzo" enzo.id
 "Reem's neighbor Enzo works at the Market Repair Shed. He offers to watch the pointer and ask what is on the pan at each step, without claiming to know the cause already. ‘If something is in the way, show me before we call it fixed,’ he says. Reem agrees that any removal and a later check must be separate actions."
 "Enzo asks to see anything in the way before the group claims a fix." :after #("ask-faris") :pattern "ask ?thing about checking")
 (Beat "ask-weight" "ask-weight" reem.id
 "Reem identifies the actual Street Scale check weight as belonging to the parcel room and normally kept at the public scale. She may shift or lend it, but Faris may not take it. The visitor may inspect while Reem handles it. A good result with this one weight would be a check at its known mark, not proof that every possible parcel reading is correct."
 "Reem controls the parcel room's check weight." :after #("ask-enzo") :pattern "ask ?thing about the check weight")
 (Beat "visit" "visit" reem.id
 "Reem brings Faris and Enzo to the public Street Scale inside the parcel room. She sets a separate rest tray and work table nearby. The scale pan is empty and lowered; its pointer is away from the zero mark. A known reference mark is on the dial for the check weight. The actual weight remains at its scale place until Reem moves it."
 "At the public scale, with the empty pan, the pointer is away from zero." :after #("ask-weight") :pattern "visit the street scale with ?thing" :reveal #(#(reem.id scale.id) #(faris.id scale.id) #(enzo.id scale.id) #(table scale.id) #(tray table) #(envelope table) #(dial scale.id) #(zero dial) #(offset dial) #(high dial) #(reference dial) #(transit dial) #(needle offset) #(pan-flat scale.id) #(pan-lift scale.id) #(pan pan-flat) #(under pan) #(scrap under)))
 (Beat "check-empty" "check-empty" faris.id
 "Faris points to the empty pan and the pointer away from zero. Enzo confirms that no check weight or parcel is on the pan. Reem writes EMPTY PAN: POINTER AWAY FROM ZERO on a separate note. She says that this observation does not yet tell them what is underneath the pan or why it is away from zero. They leave the actual pan and pointer in position for inspection."
 "With the empty pan, the pointer is away from zero; the cause remains unknown." :after #("visit") :pattern "check the empty pointer with ?thing" :reveal #(#(empty-note table)))
 (Beat "set-weight" "set-weight" reem.id
 "Reem moves the parcel room's actual check weight from its place onto the lowered pan. The pointer moves above the known reference mark. She leaves the actual weight on the pan and asks Faris to inspect both the pointer and the reference before writing a conclusion. Nothing else has been put on the pan."
 "The actual check weight is on the pan and the pointer is above the reference." :after #("check-empty") :pattern "put the check weight on the pan with ?thing" :reveal #(#(weight.id pan) #(needle high)))
 (Beat "read-high" "read-high" enzo.id
 "Enzo points to the actual check weight on the pan and the pointer above its known reference mark. Faris writes WEIGHT ON PAN: ABOVE REFERENCE on a separate note. Reem says this check did not match the expected mark, and the earlier empty reading means they should not use the scale for a parcel yet. She does not claim to know the cause from this reading alone."
 "The weight reading is above its known reference mark." :after #("set-weight") :pattern "compare the weight reading with ?thing" :reveal #(#(high-note table)))
 (Beat "remove-weight" "remove-weight" reem.id
 "Reem lifts the actual check weight off the pan and sets it on the separate rest tray. The empty pan is lowered, and the pointer returns to the same place away from zero rather than zero. Faris can inspect the empty pan and the weight in its own holder before Reem looks underneath. The cause remains unknown."
 "The weight is on the rest tray and the empty pointer is still away from zero." :after #("read-high") :pattern "rest the check weight with ?thing" :reveal #(#(weight.id tray) #(needle offset)))
 (Beat "lift-pan" "lift-pan" reem.id
 "Reem carefully raises the empty pan at its inspection place. Under it the group can now see a small folded piece of paper caught against the pan support. The weight stays on the separate rest tray. Reem leaves the actual paper where it is so Enzo can inspect it before removal. With the pan raised, the pointer is not a resting reading."
 "A paper piece is visible under the raised empty pan." :after #("remove-weight") :pattern "raise the empty pan with ?thing" :reveal #(#(pan pan-lift) #(needle transit)))
 (Beat "inspect-paper" "inspect-paper" enzo.id
 "Enzo points to the actual folded paper caught against the pan support. He can see where it touches, but says they must remove it and lower the pan before knowing what changes. Faris agrees that seeing a possible cause is not the same as proving a later weight check will pass. Reem keeps the weight on its rest tray."
 "The actual paper touches the pan support and has not yet been removed." :after #("lift-pan") :pattern "inspect the paper under the pan with ?thing")
 (Beat "remove-paper" "remove-paper" reem.id
 "Reem removes the actual folded paper from beneath the raised pan and places it on the work table. The area under the pan is now clear, but the pan is still raised. The pointer is not yet a resting reading. Enzo asks Reem to lower the pan before anyone describes the empty result, and Faris agrees the weight has not yet been tried again."
 "The paper is on the table; the pan is still raised." :after #("inspect-paper") :pattern "remove the caught paper with ?thing" :reveal #(#(scrap table)))
 (Beat "lower-pan" "lower-pan" reem.id
 "Reem lowers the now-clear empty pan. Its pointer settles at zero. Faris points to the actual empty pan and zero position; Enzo writes AFTER PAPER REMOVED: EMPTY AT ZERO on a separate note. The check weight remains on the rest tray. They have learned what the empty pointer did after removal, but have not yet repeated the reference-weight check."
 "After the paper was removed, the empty pointer settled at zero." :after #("remove-paper") :pattern "lower the clear pan with ?thing" :reveal #(#(pan pan-flat) #(needle zero) #(clear-note table)))
 (Beat "compare" "compare" enzo.id
 "Enzo compares the observations: before removal, the empty pointer was away from zero and the check-weight reading was above its reference. After the actual paper was removed and the empty pan lowered, the pointer returned to zero. ‘That does not tell us the weight check has passed yet,’ he says. Reem agrees and considers whether there is time for a repeat now."
 "The empty result changed, but the weight has not yet been checked again." :after #("lower-pan") :pattern "compare the pointer checks with ?thing")
 (Beat "discuss" "discuss" reem.id
 "Reem can put the actual check weight on the cleared pan again, compare its pointer to the known reference, then remove it and check the empty return. Or she can leave the scale waiting for a later check, keeping the removed paper in a clear envelope for Enzo. In the second plan she will not claim a passing repeat check. Faris agrees either plan must name what was actually done."
 "Reem can repeat the reference check or leave the scale waiting." :after #("compare") :pattern "discuss the scale follow up with ?thing")
 (Beat "choose-again" "choose-again" reem.id
 "Reem chooses to repeat the reference-weight check now. The actual weight remains on its rest tray and the empty pan remains at zero until she places it. Enzo asks Faris to watch the pointer, not assume the result from the choice. The removed paper remains on the work table."
 "Reem chose a repeat; the weight is still on its rest tray." :after #("discuss") :group "choice" :pattern "choose to repeat the weight check with ?thing")
 (Beat "set-again" "set-again" reem.id
 "Reem places the same actual check weight on the cleared pan again. The pointer moves to the known reference mark. The weight and pointer remain in place for Faris and the visitor to inspect; Reem has not yet recorded the comparison or checked the empty return. The removed paper stays on the table, away from the pan."
 "The actual weight is on the cleared pan and the pointer is at the reference." :after #("choose-again") :pattern "put the weight on the clear pan with ?thing" :reveal #(#(weight.id pan) #(needle reference)))
 (Beat "check-again" "check-again" faris.id
 "Faris points to the pointer at the known reference mark for the check weight, and Reem agrees that this repeated comparison matches. Enzo writes WEIGHT ON CLEARED PAN: AT REFERENCE on a separate note. The actual weight stays on the pan for inspection. Reem still needs to remove it and see whether the empty pointer returns to zero."
 "The repeated weight comparison matches the known mark; the empty return remains." :after #("set-again") :pattern "compare the repeated weight with ?thing" :reveal #(#(pass-note table)))
 (Beat "return-again" "return-again" reem.id
 "Reem lifts the actual check weight off the pan and returns it to its place at the Street Scale. With the pan empty, the pointer settles at zero. Faris checks the empty pan and the actual weight at its proper place. The removed paper remains on the table; the final note has not yet been placed at the scale."
 "The weight is back at its place and the empty pointer returned to zero." :after #("check-again") :pattern "return the weight and check zero with ?thing" :reveal #(#(weight.id scale.id) #(needle zero)))
 (Beat "finish-again" "finish-again" reem.id
 "Reem puts the removed paper in the separate collection tray and places a REFERENCE MATCHED; EMPTY AT ZERO note at the scale. The actual check weight remains at its scale place and the empty pointer remains at zero. Enzo reads the comparison and return notes back: the weight matched its reference and the empty pointer returned. Reem says that describes this check, not every possible load."
 "The repeated check and empty return are recorded; the weight is back." :after #("return-again") :group "ending" :pattern "finish the repeated scale check with ?thing" :reveal #(#(scrap tray) #(ready-note scale.id)))
 (Beat "choose-wait" "choose-wait" reem.id
 "Reem chooses to leave the scale waiting for another check instead of repeating the reference-weight test now. The actual weight is still on the rest tray, the removed paper is on the table, and with the lowered empty pan, the pointer is at zero. Enzo offers to keep the paper in a clear envelope. Reem says no one should write a passing repeat weight check that did not happen."
 "Reem chose to wait; no repeated weight check has happened." :after #("discuss") :group "choice" :pattern "choose to wait for another check with ?thing")
 (Beat "keep-scrap" "keep-scrap" enzo.id
 "Enzo puts the actual removed paper into a clear envelope on the work table so it can be checked later. Reem returns the actual check weight from its rest tray to its place at the Street Scale; the pan remains empty and its pointer at zero. Neither action repeats the weight-on-pan comparison. The wait note has not yet been placed."
 "The paper is in the clear envelope and the weight is back; no repeat check occurred." :after #("choose-wait") :pattern "keep the removed paper with ?thing" :reveal #(#(scrap envelope) #(weight.id scale.id)))
 (Beat "finish-wait" "finish-wait" reem.id
 "Reem places WAIT: WEIGHT CHECK NOT YET DONE at the scale. The actual check weight stays at its place, the empty pointer stays at zero, and the removed paper remains visible in Enzo's clear envelope on the table. Faris reads the note back. Reem will leave the scale waiting for a later check rather than treating the improved empty reading as a passing weight comparison."
 "The scale has a wait note and the removed paper remains in the clear envelope." :after #("keep-scrap") :group "ending" :pattern "finish the waiting scale plan with ?thing" :reveal #(#(wait-note scale.id)))
 (Beat "ask-first" "ask-first" faris.id
 "Faris recalls the first two observations: with the empty pan, the pointer was away from zero, and the actual check weight gave a reading above its known reference. The later empty result did not change those earlier notes. Neither first observation alone identified the paper or showed a later passing check."
 "The first empty and weight observations remain separate." :after #("lower-pan") :pattern "ask ?thing about the first readings")
 (Beat "ask-weight-late" "ask-weight-late" reem.id
 "Reem identifies the check weight as parcel-room equipment normally kept at the Street Scale. She may shift or lend it; Faris may not take it. A weight on its own known mark checks this particular condition, not every possible parcel. The removed paper and the group's notes are separate from the weight."
 "The parcel room retains its actual check weight." :after #("remove-weight") :pattern "ask ?thing about the weight ownership")
 ) :rooms [road.id room.id scale.id] :cast {reem.id road.id faris.id road.id enzo.id road.id} :props {weight.id scale.id table None dial None zero None offset None high None reference None transit None needle None pan None pan-flat None pan-lift None under None scrap None tray None envelope None empty-note None high-note None clear-note None pass-note None ready-note None wait-note None}
 :local {table (Entity "feature" "scale work table" #("work table") "The separate table beside the public Street Scale.") dial (Entity "feature" "scale pointer dial" #("pointer dial" "dial") "The dial has zero and a known reference mark for the check weight.") zero (Entity "feature" "zero pointer place" #("zero place") "The zero position for the empty scale pointer.") offset (Entity "feature" "pointer place away from zero" #("away place") "The pointer position away from zero during the first empty check.") high (Entity "feature" "above reference pointer place" #("high place") "The pointer position above the known reference in the first weight check.") reference (Entity "feature" "known reference mark" #("reference mark") "The known pointer mark for the parcel room's check weight.") transit (Entity "feature" "raised pan pointer place" #("raised pointer place") "The pointer position while the pan is raised and no resting reading is claimed.") needle (Entity "item" "scale pointer" #("pointer" "needle") "The pointer on the scale dial.") pan (Entity "feature" "scale pan" #("scale pan" "pan") "The separate pan that Reem lowers for checks or raises for inspection.") pan-flat (Entity "feature" "lowered pan place" #("lowered place") "The normal lowered position for the pan.") pan-lift (Entity "feature" "raised pan place" #("raised place") "The inspection position for the empty pan.") under (Entity "feature" "area under the pan" #("area under the pan") "The support area beneath the raised pan.") scrap (Entity "item" "small folded paper" #("folded paper" "paper") "The small paper piece found at the pan support.") tray (Entity "feature" "check weight rest tray" #("rest tray") "The separate rest tray for the actual check weight.") envelope (Entity "feature" "clear paper envelope" #("clear envelope") "The clear envelope for the removed paper if another check waits.") empty-note (Entity "item" "first empty reading note" #("empty note") "EMPTY PAN: POINTER AWAY FROM ZERO.") high-note (Entity "item" "first weight reading note" #("first weight note") "WEIGHT ON PAN: ABOVE REFERENCE.") clear-note (Entity "item" "empty after removal note" #("clear note") "AFTER PAPER REMOVED: EMPTY AT ZERO.") pass-note (Entity "item" "repeated weight note" #("repeat note") "WEIGHT ON CLEARED PAN: AT REFERENCE.") ready-note (Entity "item" "scale result note" #("result note") "REFERENCE MATCHED; EMPTY AT ZERO.") wait-note (Entity "item" "scale wait note" #("result note") "WAIT: WEIGHT CHECK NOT YET DONE.")}
 :fixtures [weight.id table dial zero offset high reference transit needle pan pan-flat pan-lift under scrap tray envelope empty-note high-note clear-note pass-note ready-note wait-note] :open-holders {table "on" dial "on" zero "on" offset "on" high "on" reference "on" transit "on" pan "on" pan-flat "on" pan-lift "on" under "on" tray "on" envelope "in"} :aliases {reem.id #("reem") faris.id #("faris") enzo.id #("enzo") weight.id #("check weight")} :answers {"reading" reading-answer "weight" weight-answer "plan" plan-answer "where is the check weight" (fn [w] (at-item w weight.id))} :village v))
(defclass WeightReturn [base]
 (defn here? [self id]
  (if (or (and (= id under) (= (.get self.positions pan) pan-flat)) (and (= id scrap) (= (.get self.positions pan) pan-flat) (= (.get self.positions scrap) under))) False (.here? (super) id))))
(setv borrowed-coin "weight-return-salma-coin"
      coin-rest "weight-return-coin-rest"
      small-reading "weight-return-small-reading"
      coin-note "weight-return-coin-note"
      repeat-later "weight-return-repeat-later")

(defn coin-test [w]
 (cond
  (in "coin-off" w.story) "With Salma's coin on the pan, the pointer moved a little. With the coin off, the pointer returned to zero."
  (in "coin-on" w.story) "With Salma's coin on the pan, the pointer moved a little. Faris has yet to see it return to zero."
  (in "see-loan-coin" w.story) "Salma's coin is on its rest. The pan is empty and the pointer is at zero."
  True "Reem has not set out Salma's coin."))

(defn coin-plan [w]
 (cond
  (in "finish-coin-repeat" w.story) "The known weight matched its mark and the empty pointer returned to zero. The separate coin check is also recorded."
  (in "finish-coin-wait" w.story) "The coin check is recorded. Reem left the scale waiting for another check with the known weight."
  (in "repeat-with-known" w.story) "The known weight is on the pan and its mark matches. Reem has yet to take it off."
  (in "choose-coin-repeat" w.story) "Reem chose to repeat with the known weight, which still rests beside the pan."
  (in "choose-coin-wait" w.story) "Reem chose to wait. She has yet to put away the weight and paper."
  True (plan-answer w)))

(defclass WeightWithCoin [WeightReturn]
 (setv import-views {#("kingfisher-stall-change-four" four)
        (ItemView borrowed-coin (Entity "item" "Salma's borrowed coin" #("borrowed coin" "loan coin") coin-detail))}
       entities (| WeightReturn.entities
        {coin-rest (Entity "feature" "the coin rest" #("coin rest") "The small place on the table for Salma's coin.")
         small-reading (Entity "feature" "a small pointer move" #("small move") "A place just away from zero on the dial.")
         coin-note (Entity "feature" "the separate coin note" #("coin note") "COIN ON: SMALL MOVE. COIN OFF: EMPTY AT ZERO.")
         repeat-later (Entity "feature" "the repeat wait note" #("repeat wait note") "WAIT FOR ANOTHER CHECK WITH THE KNOWN WEIGHT.")})
       starting-positions (| WeightReturn.starting-positions {coin-rest None small-reading None coin-note None repeat-later None})
       fixtures (| WeightReturn.fixtures #{coin-rest small-reading coin-note repeat-later})
       open-holders (| WeightReturn.open-holders {coin-rest "on" small-reading "on"})
       answers (| WeightReturn.answers
         {"what did faris see with the coin" coin-test "plan" coin-plan
          "reading" (fn [w] (if (= (.get w.positions needle) small-reading)
                       "With Salma's coin on the pan, the pointer is a little away from zero."
                       (reading-answer w)))})
       linked-outcomes {"story"
        {"finish-coin-repeat" #("coin-and-reference-checked" "Reem records the coin move and the separate check with the known weight.")
         "finish-coin-wait" #("coin-observed-reference-waits" "Reem records the coin move and leaves the known weight check waiting.")}}
       beats (+ WeightReturn.beats #(
        (Beat "see-loan-coin" "see-loan-coin" reem.id
         "You give Reem Salma's coin for a short look at the pointer. Reem sets it on its own rest. Faris can see the empty pan and the pointer at zero. 'We can watch a small movement with this,' Reem says. She points to the parcel room's known weight on its separate tray."
         "Reem took the borrowed coin for a separate small-load observation."
         :after #("discuss") :carry #(borrowed-coin) :group "choice"
         :pattern "show the borrowed coin to ?thing"
         :reveal #(#(coin-rest table) #(borrowed-coin coin-rest)))
        (Beat "coin-on" "coin-on" reem.id
         "Reem sets the borrowed coin on the clear pan. The pointer moves a little away from zero. Faris can see the coin and its small movement at the same time. Reem keeps the known weight on its tray."
         "The pointer moved a little when Reem set Salma's coin on the pan."
         :after #("see-loan-coin") :pattern "set the borrowed coin on the pan with ?thing"
         :reveal #(#(borrowed-coin pan) #(small-reading dial) #(needle small-reading)))
        (Beat "coin-off" "coin-off" faris.id
         "Faris watches while Reem removes the coin and puts it on its rest. The empty pointer returns to zero. Enzo writes both observations on a separate note. 'Now we know what the pointer did with this coin,' Faris says. Reem asks whether they should still repeat the check with their own weight."
         "Faris saw the empty pointer return after Reem removed Salma's coin."
         :after #("coin-on") :pattern "watch the empty return after the coin with ?thing"
         :reveal #(#(borrowed-coin coin-rest) #(needle zero) #(coin-note table)))
        (Beat "choose-coin-repeat" "choose-coin-repeat" reem.id
         "Reem chooses to repeat the separate check with the known weight. The weight stays on its rest until she puts it on the pan. The coin will go back to Salma after this check."
         "Reem chose a separate repeat after the coin observation."
         :after #("coin-off") :group "coin-decision" :pattern "choose the known weight after the coin with ?thing")
        (Beat "repeat-with-known" "repeat-with-known" faris.id
         "Reem puts the known weight on the pan. Faris sees the pointer settle at its reference mark and tells her it matches. Enzo writes the result on the weight note. The actual weight stays on the pan for the last empty check."
         "Faris saw the known weight match its separate reference."
         :after #("choose-coin-repeat") :pattern "check the known weight after the coin with ?thing"
         :reveal #(#(weight.id pan) #(needle reference) #(pass-note table)))
        (Beat "finish-coin-repeat" "finish-coin-repeat" reem.id
         "Reem takes the weight off, returns it to the scale's shelf, and waits for the empty pointer to settle at zero. She puts the weight result at the scale and leaves Faris's coin note on the table. Reem gives you the same coin to return to Salma."
         "Reem recorded the weight check separately and gave Salma's original coin back to the visitor."
         :after #("repeat-with-known") :pattern "finish the weight and return the coin with ?thing"
         :reveal #(#(weight.id scale.id) #(needle zero) #(scrap tray) #(ready-note scale.id) #(borrowed-coin "pack")))
        (Beat "choose-coin-wait" "choose-coin-wait" reem.id
         "Reem decides to leave the weight check for another visit. The coin note can stay as a short observation. Enzo holds out the clear envelope for the paper they took out. The known weight remains on its tray for now."
         "Reem chose to wait for another reference check after the coin observation."
         :after #("coin-off") :group "coin-decision" :pattern "choose to wait after the coin with ?thing")
        (Beat "finish-coin-wait" "finish-coin-wait" reem.id
         "Reem returns the known weight to its place and sets the wait note at the scale. Enzo puts the removed paper in the clear envelope. Faris can read the coin observation beside the empty pan. Reem gives you the original coin to take back to Salma."
         "The coin observation stays on the table. Reem sends the coin back and leaves the weight check waiting."
         :after #("choose-coin-wait") :pattern "leave the wait note and return the coin with ?thing"
         :reveal #(#(weight.id scale.id) #(scrap envelope) #(repeat-later scale.id) #(borrowed-coin "pack"))))))
 (defn take [self item]
  (when (and (= item borrowed-coin) (in (.get self.positions item) #(coin-rest pan)))
    (raise (RuleError "Reem holds the coin for the pointer check.")))
  (.take (super) item)))

(setv story-type WeightWithCoin entry-room road.id anchor-facts #("eastgate-parcel-room-street-scale-check-weight" "eastgate-parcel-room-street-scale" "eastgate-parcel-room" "east-avenue" "reem-moss" "faris-moss" "enzo-lane"))
(setv common #("ask reem about the pointer" "ask faris about the empty view" "ask enzo about checking" "ask reem about the check weight" "visit the street scale with reem" "go to eastgate parcel room" "go to street scale" "check the empty pointer with faris" "put the check weight on the pan with reem" "compare the weight reading with enzo" "rest the check weight with reem" "raise the empty pan with reem" "inspect the paper under the pan with enzo" "remove the caught paper with reem" "lower the clear pan with reem" "compare the pointer checks with enzo" "discuss the scale follow up with reem"))
(setv walkthroughs {"finish-again" (+ common #("choose to repeat the weight check with reem" "put the weight on the clear pan with reem" "compare the repeated weight with faris" "return the weight and check zero with reem" "finish the repeated scale check with reem")) "finish-wait" (+ common #("choose to wait for another check with reem" "keep the removed paper with enzo" "finish the waiting scale plan with reem"))})
(setv optional-walkthroughs {"finish-again" (+ common #("ask faris about the first readings" "ask reem about the weight ownership" "choose to repeat the weight check with reem" "put the weight on the clear pan with reem" "compare the repeated weight with faris" "return the weight and check zero with reem" "finish the repeated scale check with reem"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
