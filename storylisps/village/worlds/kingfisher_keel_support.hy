"A checked model support makes two different pieces of work possible."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bay (v.fact "leat-boat-workshop-keel-bay") workshop (v.one bay.id "building") road (v.one workshop.id "street") marker (v.fact "leat-boat-workshop-keel-bay-location-marker") beni (v.one workshop.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") table "keel-support-table" tray "keel-support-tray" block "keel-support-shaped-block" slot "keel-support-slot" side "keel-support-side" model "keel-support-model" keel "keel-support-model-keel" seam "keel-support-seam" mast "keel-support-mast" rule "keel-support-rule" paper "keel-support-paper" fit-note "keel-support-fit-note" side-note "keel-support-side-note" upright-note "keel-support-upright-note" seam-note "keel-support-seam-note")
(assert (= "staff" (get bay.fields "access")))
(assert (= "staff" (get workshop.fields "access")))
(assert (workshop.allowed? "manage" beni.id))
(assert (in beni.id (workshop.targets "workers")))
(assert (= workshop.id (marker.one "owner")))
(assert (= bay.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" beni.id))
(assert (not (marker.allowed? "take" fia.id)))
(assert (in fia.id (beni.targets "child")))
(assert (in rami.id (beni.targets "child")))
(defn fit-answer [w] (cond (in "test-side" w.story) "The model's keel fit the shaped slot, and the separate side face also held the model during the short side test. Both checks concern this model and support only." (in "test-keel" w.story) "The model's keel fit the shaped slot and stood without Fia holding it; the side face has not yet been tested." True "Beni has not yet checked the model against the shaped support."))
(defn placement-answer [w] (cond (= (.get w.positions model) slot) "The model's keel sits in the shaped slot, with its mast pointing up." (= (.get w.positions model) side) "The model rests on the checked side face, with its marked seam exposed." (= (.get w.positions model) tray) "The model is separate from the support on the outside tray." True "Beni has not yet brought the model outside."))
(defn result-answer [w] (cond (in "finish-upright" w.story) "Fia checked the upright model mast against the rule; the model remains keel-down in the support." (in "finish-seam" w.story) "Rami copied the exposed model seam on paper; the model remains on the checked side face." (in "set-upright" w.story) "The model is keel-down in the slot; the mast comparison remains." (in "set-side" w.story) "The model is on the checked side face; the seam tracing remains." (in "choose-upright" w.story) "Fia chose the mast comparison, but the model is still on its tray." (in "choose-side" w.story) "Rami chose to trace the seam, but the model is still on its tray." True "The group has not yet chosen the model's next job."))
(setv story-type (connected-story "Two Jobs for the Keel Support" road.id
 "Beni brings a separate model boat and shaped support outside his staff-only workshop. The model's keel fits a slot, while a different checked face can hold the model on its side. Fia and Rami can use the first arrangement to compare the model mast with a rule, or the second to trace a marked seam. Neither model check establishes a real boat's condition."
 "Check the actual model and shaped support, then use a supported position for a mast comparison or seam tracing."
 {"finish-upright" #("finish-upright" "The model rests keel-down while Fia compares its mast with the rule.") "finish-seam" #("finish-seam" "The model rests on its side while Rami traces its marked seam.")}
 #(
 (Beat "ask-beni" "ask-beni" beni.id
 "Beni manages and works at the staff Leat Boat Workshop on Kingfisher Way. His children Fia and Rami have asked how a small boat model can be held without a hand covering the part they want to inspect. Beni has made a separate dry model and a shaped support for a short supervised check outside. ‘It will tell us about these pieces,’ he says, ‘not whether a real boat is sound.’"
 "Beni offers a supervised outside model check." :pattern "ask ?thing about the model")
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia wants to see whether the little model mast stands beside a straight rule. Holding the model herself would put her hand in the way and make it difficult to compare. ‘I would like both hands free for the rule,’ she says. Beni agrees that they must first see whether the actual keel and support fit, rather than assume that a slot will hold any model."
 "Fia wants a hands-free comparison of the model mast." :after #("ask-beni") :pattern "ask ?thing about the mast")
 (Beat "ask-rami" "ask-rami" rami.id
 "Rami wants to trace a marked line along one side of the model onto a small piece of paper. He can see the line when the model lies on its side, but he does not want it to roll while his pencil follows it. He asks whether the same block has a safe side for that job. Beni says they can test the actual model against it before choosing."
 "Rami wants to trace the model's side line without it rolling." :after #("ask-fia") :pattern "ask ?thing about the line")
 (Beat "ask-bay" "ask-bay" beni.id
 "Beni explains that the Keel Bay and the workshop are staff-only. The location marker for the bay belongs to the workshop and stays at the bay; Beni may take, shift, or lend it, while Fia may not take it. He will bring his separate practice pieces outside himself. An outside demonstration does not grant a visitor entry to the staff rooms or permission to use the marker."
 "The workshop and Keel Bay remain staff-only; Beni will bring separate pieces out." :after #("ask-rami") :pattern "ask ?thing about the keel bay")
 (Beat "bring" "bring" beni.id
 "Beni brings the small model boat, its shaped block, a straight rule, a pencil and a separate paper scrap to an outside table. He sets the model on a tray and the block beside it. The model has a raised keel underneath, a short mast above, and a dark line along one side. The block has a narrow shaped slot on top and a different broad side face."
 "The actual model and shaped support are separate on the outside table." :after #("ask-bay") :pattern "bring the model outside with ?thing" :reveal #(#(table road.id) #(tray table) #(block table) #(slot block) #(side block) #(model tray) #(keel model) #(mast model) #(seam model) #(rule table) #(paper table)))
 (Beat "inspect-model" "inspect-model" fia.id
 "Fia points to the actual raised keel under the model. She touches the short mast and then the dark line on one side, so Rami can distinguish the three parts. Beni says the line is a mark on the model for this exercise, not evidence of a crack or a real boat seam. Fia leaves the model on its tray while they look at the separate support."
 "The model has a keel, mast, and marked side line." :after #("bring") :pattern "inspect the model with ?thing")
 (Beat "inspect-block" "inspect-block" rami.id
 "Rami checks the block. The shaped slot has a low place for the model keel, and the broad side face is different from the slot. Beni asks him not to promise a fit just because the pieces seem about the right size. They will place the actual model, let go briefly over the table, and look for movement. Rami puts both hands clear so Fia can watch."
 "The shaped slot and broad side face need separate checks." :after #("inspect-model") :pattern "inspect the shaped block with ?thing")
 (Beat "test-keel" "test-keel" beni.id
 "Beni lowers the model's actual keel into the shaped slot and lets go briefly above the table. The keel seats without forcing, and the model remains upright while Fia brings her hands away. Rami checks that the mast is visible and the block is not covering it. Fia writes KEEL FITS SLOT on a separate note. Beni says this short test is for these particular pieces only."
 "The actual keel fits the slot and the model remains upright in the short test." :after #("inspect-block") :pattern "test the keel in the slot with ?thing" :reveal #(#(model slot) #(fit-note table)))
 (Beat "clear-keel" "clear-keel" fia.id
 "Fia asks Beni to lift the model out before they turn the block. He lifts it by the model body and returns it to the tray; the keel is no longer in the slot. The first fit note remains on the table. Rami turns the separate support so its broad side face is available. They have not yet checked whether this face will hold the model on its side."
 "The model is back on its tray before the side-face test." :after #("test-keel") :pattern "clear the slot with ?thing" :reveal #(#(model tray)))
 (Beat "test-side" "test-side" beni.id
 "Beni sets the actual model on the broad side face of the shaped block, with its marked line upward. He lets go briefly above the table. The model remains on its side rather than rolling, and Rami can reach along the line without pushing it. Fia writes SIDE FACE HOLDS MODEL on a second note. They have checked this model in this position, not every boat or support."
 "The actual model stays on the checked side face during a short test." :after #("clear-keel") :pattern "test the side face with ?thing" :reveal #(#(model side) #(side-note table)))
 (Beat "clear-side" "clear-side" rami.id
 "Rami asks Beni to put the model back on its tray before the family decides. Beni lifts it clear of the block. The slot and the broad face have each been tried with the actual model, and both short-test notes remain available. Fia says a fit is useful only if it leaves the particular part visible for the job they choose."
 "The model is separate again after both checks." :after #("test-side") :pattern "clear the side face with ?thing" :reveal #(#(model tray)))
 (Beat "discuss" "discuss" beni.id
 "Beni compares the two possible jobs. Keel-down in the slot leaves the mast up beside the rule, so Fia can compare the two without holding the hull. On the broad side face, the marked line faces up and Rami can trace it on a scrap. The same model cannot be in both positions at once. Fia and Rami agree to choose one job now and keep the other for another time."
 "The family can compare the upright mast or trace the side line." :after #("clear-side") :pattern "discuss the model jobs with ?thing")
 (Beat "choose-upright" "choose-upright" fia.id
 "Fia chooses the mast comparison. Beni agrees to set the model in the already checked slot, and Rami offers to hold the straight rule beside it without pushing the mast. The model remains on its tray until Beni places it. Fia says that a steady support lets her look carefully; it does not make the model into a measuring tool for the real workshop."
 "Fia chose the mast comparison; the model is still on the tray." :after #("discuss") :group "choice" :pattern "choose the mast comparison with ?thing")
 (Beat "set-upright" "set-upright" beni.id
 "Beni places the model keel into the tested slot. Fia checks that the model stands and that its mast is clear. Rami sets the rule beside the mast on the outside table, without touching or moving the mast. They leave the arrangement in place for inspection before Fia compares the two. The seam tracing has not been tried."
 "The model is keel-down with the rule beside its mast." :after #("choose-upright") :pattern "set the upright model with ?thing" :reveal #(#(model slot)))
 (Beat "finish-upright" "finish-upright" fia.id
 "Fia looks along the rule beside the actual upright model mast. She says the mast and rule appear to run in the same direction for the length she can see; Beni agrees that this is an observation of the small model, not a check of a boat. Fia writes MAST COMPARED BESIDE RULE on a result note. The model stays keel-down in the slot, with the side line unused for tracing."
 "Fia compared the mast with the rule while the model stayed keel-down." :after #("set-upright") :group "ending" :pattern "compare the upright mast with ?thing" :reveal #(#(upright-note table)))
 (Beat "choose-side" "choose-side" rami.id
 "Rami chooses to trace the side line. He asks Beni to put the model on the already checked broad face with the marked side upward. Fia will steady the paper beside the model while Rami draws. The model is still on its tray; the family has not yet moved it or made a tracing."
 "Rami chose the side tracing; the model is still on the tray." :after #("discuss") :group "choice" :pattern "choose the side tracing with ?thing")
 (Beat "set-side" "set-side" beni.id
 "Beni places the model on the checked broad side face, with the dark line facing up. Fia positions the paper scrap beside it, and Rami checks that he can reach the line without rolling the model. The model remains there for inspection. No line has yet been drawn on the scrap; the mast comparison has not been tried."
 "The model is supported on its side, ready for the tracing." :after #("choose-side") :pattern "set the side model with ?thing" :reveal #(#(model side)))
 (Beat "finish-seam" "finish-seam" rami.id
 "Rami follows the actual marked model line with his pencil and draws the same path on the scrap alongside it while Fia holds the scrap still. He writes SIDE LINE FROM MODEL beside his drawing. The paper stays on the outside table, and the model remains on the checked broad side face. The copied line is a practice result, not a record of a real boat's seam."
 "Rami copied the model's side line while the model stayed on its side." :after #("set-side") :group "ending" :pattern "trace the model line with ?thing" :reveal #(#(seam-note paper)))
 (Beat "ask-marker" "ask-marker" fia.id
 "Fia recalls that the Keel Bay location marker is workshop-owned and kept at the staff bay. Beni may take, shift or lend it, but she may not take it. The outside model, block and notes are separate from that marker. Beni has not opened the workshop to visitors by bringing these practice pieces outside."
 "The staff bay marker remains at the bay." :after #("bring") :pattern "ask ?thing about the bay marker")
 (Beat "ask-first" "ask-first" rami.id
 "Rami recalls seeing the actual model keel fit the shaped slot. Beni briefly released it above the table and it stayed upright. That test says nothing about whether the side face holds the model; the family made a separate check for that. Lifting the model away afterward did not change the result of the earlier slot test."
 "The slot test was a short check of these pieces." :after #("test-keel") :pattern "ask ?thing about the slot test")
 (Beat "ask-limits" "ask-limits" beni.id
 "Beni points out that the support and boat are small practice pieces. A steady model in either position does not prove a real keel, seam, or mast is sound. The useful result is that the family can inspect one selected part of this model while the tested support holds it. The actual workshop and its work remain staff-only."
 "The checks concern the actual model, not a real boat." :after #("test-side") :pattern "ask ?thing about the test limits")
 ) :rooms [road.id workshop.id bay.id] :closed [workshop.id bay.id] :cast {beni.id road.id fia.id road.id rami.id road.id} :props {marker.id bay.id table None tray None block None slot None side None model None keel None seam None mast None rule None paper None fit-note None side-note None upright-note None seam-note None}
 :local {table (Entity "feature" "outside model table" #("model table") "Beni's separate outside table for the supervised model check.") tray (Entity "feature" "model tray" #("model tray") "A tray for the model when it is separate from the support.") block (Entity "feature" "shaped model support" #("shaped block" "support") "A block with a shaped top slot and a different broad side face.") slot (Entity "feature" "shaped keel slot" #("keel slot" "slot") "The shaped slot on the support for the small model's keel.") side (Entity "feature" "broad support face" #("side face") "The different broad face tested with the model on its side.") model (Entity "feature" "small model boat" #("model boat" "model") "The separate small boat model for this practice.") keel (Entity "item" "model keel" #("model keel") "The raised keel underneath the practice model.") mast (Entity "item" "model mast" #("model mast") "The short mast above the practice model.") seam (Entity "item" "marked model line" #("model line") "A dark line on the side of the practice model.") rule (Entity "item" "straight comparison rule" #("straight rule" "rule") "The rule to place beside the small model mast.") paper (Entity "feature" "tracing paper scrap" #("paper scrap") "The separate scrap for a possible side-line tracing.") fit-note (Entity "item" "keel fit note" #("fit note") "KEEL FITS SLOT: the actual model stood briefly in the shaped slot.") side-note (Entity "item" "side face note" #("side note") "SIDE FACE HOLDS MODEL: the actual model stayed on its side in the short test.") upright-note (Entity "item" "mast comparison note" #("mast note") "MAST COMPARED BESIDE RULE: a result for the small model.") seam-note (Entity "item" "model line tracing" #("line tracing") "SIDE LINE FROM MODEL: Rami's practice copy of the model's marked line.")}
 :fixtures [marker.id table tray block slot side model keel seam mast rule paper fit-note side-note upright-note seam-note] :open-holders {table "on" tray "on" block "on" slot "in" side "on" model "on" paper "on"} :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami") marker.id #("bay marker")} :answers {"fit" fit-answer "placement" placement-answer "result" result-answer "where is model" (fn [w] (at-item w model))} :village v))
(setv entry-room road.id anchor-facts #("leat-boat-workshop-keel-bay" "leat-boat-workshop-keel-bay-location-marker" "leat-boat-workshop" "kingfisher-way" "beni-saab" "fia-saab" "rami-saab"))
(setv common #("ask beni about the model" "ask fia about the mast" "ask rami about the line" "ask beni about the keel bay" "bring the model outside with beni" "inspect the model with fia" "inspect the shaped block with rami" "test the keel in the slot with beni" "clear the slot with fia" "test the side face with beni" "clear the side face with rami" "discuss the model jobs with beni"))
(setv walkthroughs {"finish-upright" (+ common #("choose the mast comparison with fia" "set the upright model with beni" "compare the upright mast with fia")) "finish-seam" (+ common #("choose the side tracing with rami" "set the side model with beni" "trace the model line with rami"))})
(setv optional-walkthroughs {"finish-upright" (+ common #("ask fia about the bay marker" "ask rami about the slot test" "ask beni about the test limits" "choose the mast comparison with fia" "set the upright model with beni" "compare the upright mast with fia"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
