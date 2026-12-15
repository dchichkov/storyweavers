"A stage costume gets a temporary place while its label is checked."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) rail (v.fact "hazel-stage-store-costume-rail") store (v.one rail.id "building") road (v.one rail.id "street") clip (v.fact "hazel-stage-store-costume-rail-spring-clip") femi (v.one store.id "stewards") deniz (v.fact "deniz-lowe") table "costume-pause-table" garment "costume-pause-garment" hanger "costume-pause-hanger" tray "costume-pause-tray" tie "costume-pause-tie" label "costume-pause-label" clip-place "costume-pause-clip-place" tie-note "costume-pause-tie-note" tray-note "costume-pause-tray-note" guard-note "costume-pause-guard-note" marked "costume-pause-marked-edge" held "costume-pause-held-edge" guard-edge "costume-pause-guard-edge")
(assert (= "staff" (get store.fields "access")))
(assert (= "staff" (get rail.fields "access")))
(assert (store.allowed? "manage" femi.id))
(assert (in deniz.id (store.targets "workers")))
(assert (= store.id (clip.one "owner")))
(assert (= rail.id (clip.one "kept-at")))
(assert (clip.allowed? "shift" femi.id))
(assert (not (clip.allowed? "take" deniz.id)))
(defn test-answer [w] (cond (in "test-clip" w.story) "The actual clip held the garment edge briefly but left a small mark; Femi released it." (in "inspect-edge" w.story) "The garment edge is clear before the clip check." True "The actual garment edge has not yet been checked with the clip."))
(defn plan-answer [w] (cond (in "finish-guard" w.story) "Femi used Lena's tested strip briefly under the clip, then returned the strip and left the garment on the outside hanger." (in "guard-lend" w.story) "The strip is lent beneath the clip during the label check; Femi has not returned it yet." (in "finish-tie" w.story) "The garment hangs from a soft tie on the outside hanger; the clip is back at the staff rail." (in "finish-tray" w.story) "The garment is folded in the clean outside tray; the clip is back at the staff rail." (in "choose-tie" w.story) "The hanger and soft tie have been chosen; the final label check remains." (in "choose-tray" w.story) "The clean tray has been chosen; the final label check remains." True "Femi has not yet chosen how to keep the garment during the label check."))
(defn guard-answer [w] (cond (in "finish-guard" w.story) "The strip has been returned to the visitor after the garment check." (in "guard-lend" w.story) "The strip is lent beneath the clip; the label check and return remain." (in "clear-guard-test" w.story) "The actual strip, clip and cloth held briefly without a new visible mark; the strip was returned after that test." (in "test-guard" w.story) "The strip and clip are on the actual cloth for the test; the release and inspection remain." True "No borrowed strip has yet been tested on this garment and clip."))
(setv base (connected-story "The Costume Can Wait" road.id
 "At Hazel Stage Store, Femi and Deniz need to read a costume label before the garment goes back onto the staff rail. The spring clip from the rail holds the cloth but leaves a mark during a short test. Outside the staff store they can use a soft tie on a hanger or lay the garment in a clean tray while checking the label."
 "Inspect the actual garment and clip, then choose and check a temporary arrangement for reading the label."
 {"finish-tie" #("finish-tie" "The garment hangs from a soft tie while its label is read.") "finish-tray" #("finish-tray" "The garment rests in a clean tray while its label is read.")}
 #(
 (Beat "ask-femi" "ask-femi" femi.id
 "Femi manages Hazel Stage Store at 48 Hazel Crescent. One costume needs its inside label read before it is returned to the rail. ‘We can bring it out to a clean place for a short check,’ Femi says. ‘I want the label visible without making a new mark on the cloth.’ Deniz, who works at the store, agrees to help prepare the table outside."
 "Femi wants a short label check without marking the costume." :pattern "ask ?thing about the costume")
 (Beat "ask-deniz" "ask-deniz" deniz.id
 "Deniz says the garment is waiting for a label check, not for a performance to begin. The group need only read the label and leave the costume ready for Femi's next staff step. Deniz can help support it outside, but does not have permission to take the store's spring clip. Femi says they will test the actual cloth rather than assume a strong clip is automatically a good fit."
 "Deniz will help support the costume while Femi handles the clip." :after #("ask-femi") :pattern "ask ?thing about the label")
 (Beat "ask-rail" "ask-rail" femi.id
 "Femi explains that the store and its Costume Rail are staff places. The spring clip belongs to the store and is kept at the rail. Femi may move or lend it; Deniz may not take it. Femi will bring the clip and the garment to a clean table outside for this check. The visitor remains on Hazel Crescent and does not enter the staff room."
 "Femi controls the staff rail and brings the clip outside for the test." :after #("ask-deniz") :pattern "ask ?thing about the rail")
 (Beat "bring-garment" "bring-garment" femi.id
 "Femi checks the staff Costume Rail and brings out its spring clip and the costume. Deniz puts a clean work table outside, away from the walking route, and sets out a hanger, a soft tie, and an empty tray. Femi lays the garment on the table with its inside label visible. The staff store and rail remain closed to the visitor."
 "The actual costume and spring clip are at the clean outside table." :after #("ask-rail") :pattern "bring the costume with ?thing" :reveal #(#(table road.id) #(garment table) #(label garment) #(clip.id table) #(hanger table) #(tray table) #(tie table) #(clip-place table)))
 (Beat "inspect-edge" "inspect-edge" deniz.id
 "Deniz points to a small free edge of the actual garment. It is clean and has no visible clip mark there. Femi asks Deniz to watch that same place during the test and to speak up if the cloth pulls. The inside label can be reached without entering the store. The clean tray and the soft tie remain separate, ready as other choices."
 "The actual garment edge is clear before the clip test." :after #("bring-garment") :pattern "inspect the garment edge with ?thing" :reveal #(#(marked garment)))
 (Beat "test-clip" "test-clip" femi.id
 "Femi puts the store's spring clip on the checked edge and holds it briefly. It grips, but when Femi releases the clip, Deniz sees a small mark on that same piece of cloth. The cloth is not torn, and Femi stops the test. The clip is back on the table, not on the garment. They agree that holding alone is not enough if this edge is to stay clear."
 "The actual clip held briefly but left a mark, so Femi released it." :after #("inspect-edge") :pattern "test the spring clip with ?thing" :reveal #(#(clip.id table) #(held garment)))
 (Beat "test-tie" "test-tie" deniz.id
 "Deniz loops the soft tie around the hanger and supports the garment without putting the spring clip on its marked edge. Femi reads the inside label while the cloth hangs free. The tie holds through a small movement, and the label remains visible. Deniz lifts the garment back to the table after the test so that the clean tray can also be checked."
 "The soft tie held the actual garment with the label visible." :after #("test-clip") :pattern "test the soft tie with ?thing")
 (Beat "test-tray" "test-tray" femi.id
 "Femi checks that the tray is dry and clean, then lays the actual garment in it with the label turned upward. Deniz reads the label without pulling the cloth or using the clip. Femi lifts the garment back onto the table afterward. Both the soft-tie and tray tests used the actual garment; either arrangement can serve for the short check."
 "The clean tray supported the garment with its label visible." :after #("test-tie") :pattern "test the clean tray with ?thing")
 (Beat "compare" "compare" deniz.id
 "Deniz compares the two tested arrangements. The soft tie leaves the garment hanging and the label visible; the tray supports it flat with the label on top. The spring clip held but marked the bare edge, so they will not leave it on that edge without another suitable method. Femi says both local choices are complete on their own and neither requires the visitor to bring a tool."
 "The hanger and tray both work for the short label check." :after #("test-tray") :pattern "compare the two places with ?thing")
 (Beat "discuss" "discuss" femi.id
 "Femi asks which arrangement the group should use for the final reading. Deniz can check the actual label once it is in place, then Femi will take responsibility for the next staff step. With a tie, the cloth hangs; with the tray, it lies flat. Femi will put the store's clip back at the rail after the check. No one is claiming that the costume has already been returned inside."
 "Femi can choose the hanging or flat arrangement for the final reading." :after #("compare") :pattern "discuss the label check with ?thing")
 (Beat "choose-tie" "choose-tie" femi.id
 "Femi chooses the soft-tie arrangement. Deniz supports the actual garment on the outside hanger using the tie, leaving the marked edge free of the clip and the label visible. Femi sets a HANGING note beside it. The clip remains on the table until Femi takes it back; the final label reading is still to come."
 "The garment is hanging from the soft tie; the final reading remains." :after #("discuss") :group "choice" :pattern "choose the soft tie with ?thing" :reveal #(#(garment hanger) #(tie hanger) #(tie-note table)))
 (Beat "finish-tie" "finish-tie" deniz.id
 "Deniz reads the label while the actual garment hangs from the tie. Femi confirms the words are visible and the marked edge is free, then returns the spring clip to its staff rail. The garment remains on the outside hanger for the next staff step. The label check is complete; nobody says the costume itself has already gone back inside."
 "The label was read with the garment hanging; the clip is back at the rail." :after #("choose-tie") :group "ending" :pattern "finish the hanging check with ?thing" :reveal #(#(clip.id rail.id)))
 (Beat "choose-tray" "choose-tray" femi.id
 "Femi chooses the clean tray. Deniz lays the actual garment flat inside it with the label on top, away from the spring clip. Femi sets a FLAT note beside the tray. The clip remains on the table until Femi returns it, and the final label reading has not yet happened."
 "The garment is in the clean tray; the final reading remains." :after #("discuss") :group "choice" :pattern "choose the clean tray with ?thing" :reveal #(#(garment tray) #(tray-note table)))
 (Beat "finish-tray" "finish-tray" deniz.id
 "Deniz reads the label while the actual garment lies in the clean tray. Femi confirms the cloth is supported and the marked edge is free, then returns the spring clip to its staff rail. The garment remains in the outside tray for the next staff step. The label check is complete; returning the garment to the rail is a later job."
 "The label was read with the garment in the tray; the clip is back at the rail." :after #("choose-tray") :group "ending" :pattern "finish the flat check with ?thing" :reveal #(#(clip.id rail.id)))
 (Beat "ask-clip" "ask-clip" femi.id
 "Femi names the store's spring clip and the Costume Rail where it is normally kept. Femi may shift or lend it for store work; Deniz may not take it. During the outside test, the clip held the cloth but left a visible mark. A useful arrangement must account for both grip and the actual cloth, not merely show that a clip can close."
 "The clip belongs to the store; its bare-cloth test left a mark." :after #("test-clip") :pattern "ask ?thing about the clip")
 (Beat "ask-label" "ask-label" deniz.id
 "Deniz describes the label as an inside label on the actual garment. The group needs to read it, not remove it or say that the garment is already back on the staff rail. Both the hanger and the tray keep the words visible during their tests. Femi will decide the next staff step after the reading."
 "The label stays on the garment and can be read in either local arrangement." :after #("test-tray") :pattern "ask ?thing about the inside label")
 (Beat "ask-mark" "ask-mark" femi.id
 "Femi recalls the bare-clip test on the checked edge: the clip held briefly and left a small visible mark. It was released rather than left there. That observation belongs to the bare cloth and clip used in this test; a layer between them would need its own check before anyone used it."
 "The mark came from the actual bare-clip test." :after #("test-clip") :pattern "ask ?thing about the mark")
 ) :rooms [road.id store.id rail.id] :closed [store.id rail.id] :cast {femi.id road.id deniz.id road.id} :props {clip.id rail.id table None garment None hanger None tray None tie None label None clip-place None tie-note None tray-note None guard-note None marked None held None guard-edge None}
 :local {table (Entity "feature" "outside costume table" #("costume table") "A clean work table outside the staff stage store.") garment (Entity "feature" "stage costume" #("costume" "garment") "The actual garment whose inside label needs a check.") hanger (Entity "feature" "outside costume hanger" #("hanger") "A hanger for the garment outside the staff store.") tray (Entity "feature" "clean costume tray" #("clean tray") "A clean dry tray for the garment.") tie (Entity "feature" "soft costume tie" #("soft tie") "A soft tie that supports the garment on the outside hanger.") label (Entity "item" "inside costume label" #("inside label") "The label to be read while it remains on the costume.") clip-place (Entity "feature" "clip test place" #("test place") "A clear place on the table for the store clip.") tie-note (Entity "item" "hanging check note" #("hanging note") "HANGING: the soft tie supports the garment.") tray-note (Entity "item" "flat check note" #("flat note") "FLAT: the clean tray supports the garment.") guard-note (Entity "item" "guard check note" #("guard note") "The tested card protected the edge during the temporary label check and was returned.") marked (Entity "item" "checked cloth edge" #("checked edge") "The actual edge checked before the bare-clip test.") guard-edge (Entity "feature" "clear test edge" #("clear edge") "A second checked edge of the actual garment for the strip test.") held (Entity "item" "bare clip mark" #("clip mark") "A small mark observed after the bare clip held this edge.")}
 :fixtures [clip.id table garment hanger tray tie label clip-place tie-note tray-note guard-note marked held guard-edge] :open-holders {table "on" garment "on" guard-edge "on" hanger "on" tray "in"} :aliases {femi.id #("femi") deniz.id #("deniz") clip.id #("spring clip")} :answers {"test" test-answer "plan" plan-answer "guard" guard-answer "where is the costume" (fn [w] (at-item w garment)) "where is the clip" (fn [w] (at-item w clip.id))} :village v))
(defclass CostumePause [base]
 (setv open-holders (| base.open-holders {"lena-strip-stage" "on"})
 import-views {#("hazelcross-cloth-choices" "lena-spare-card-strip") (ItemView "lena-strip-stage" (Entity "item" "Lena's spare card strip" #("spare strip") "The separate ten by two centimeter card strip from the bindery; test it with the actual clip and cloth."))}
 linked-outcomes {"story" {"finish-guard" #("finish-guard" "The tested strip guards the costume edge during the short check and is returned.")}}
 beats (+ base.beats #(
 (Beat "test-guard" "test-guard" femi.id
 "You offer Lena's spare card strip. Femi checks the actual ten by two centimeter strip against the jaws of the clip and a different clear edge of this garment. The strip covers both contact points and stays in place while the clip holds the cloth briefly. Femi leaves the strip under the clip so Deniz can inspect the actual position before the release and the check for a new mark."
 "The strip covers the clip contact points on the checked edge; the release remains." :after #("test-clip") :carry #("lena-strip-stage") :pattern "test the spare strip with ?thing" :reveal #(#(guard-edge garment) #("lena-strip-stage" guard-edge) #(clip.id "lena-strip-stage")))
 (Beat "clear-guard-test" "clear-guard-test" femi.id
 "Femi releases the clip and Deniz checks the same clear edge. No new mark is visible there. Femi returns the strip to you and sets the clip on the table. This result applies to the actual strip, clip and cloth in the short test; it does not promise a result on other material."
 "The test is complete without a new visible mark; the strip is returned." :after #("test-guard") :pattern "clear the strip test with ?thing" :reveal #(#("lena-strip-stage" "pack") #(clip.id table)))
 (Beat "guard-lend" "guard-lend" femi.id
 "You lend Lena's tested strip to Femi for a short label check. Femi lays it over the checked clear edge, places the actual store clip on the strip, and confirms the cloth is held with the strip between it and the clip. Deniz can now read the label while Femi watches the contact. The borrowed strip is under the clip until Femi releases it and returns it."
 "The strip is lent beneath the clip for the label check." :after #("discuss" "clear-guard-test") :carry #("lena-strip-stage") :group "choice" :pattern "lend the spare strip to ?thing" :reveal #(#("lena-strip-stage" guard-edge) #(clip.id "lena-strip-stage")))
 (Beat "finish-guard" "finish-guard" deniz.id
 "Deniz reads the label while Femi keeps the garment held at the tested edge. Femi releases the clip and checks the cloth: the strip stayed between the clip and cloth, and no new mark is visible at that place. Femi returns Lena's original strip to you, returns the clip to its staff rail, and puts the garment on the outside hanger using the soft tie. The note records the temporary check and the strip's return; the garment has not yet gone back inside."
 "The clip with its card held the garment for the check; the strip was returned." :after #("guard-lend") :group "ending" :pattern "finish the card check with ?thing" :reveal #(#("lena-strip-stage" "pack") #(clip.id rail.id) #(garment hanger) #(tie hanger) #(guard-note table))))))
 (defn take [self item]
  (when (and (= item "lena-strip-stage") (in "test-guard" self.story) (not (in "clear-guard-test" self.story))) (raise (RuleError "Femi is using the strip for the fit test until he releases the clip.")))
  (when (and (= item "lena-strip-stage") (in "guard-lend" self.story) (not (in "finish-guard" self.story))) (raise (RuleError "Femi is using the lent strip until the label check is finished.")))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in "test-guard" self.story) (not (in "clear-guard-test" self.story)) (!= beat.id "clear-guard-test")) "Femi must release the clip and return the strip before the next step.")
      (when (and (= beat.id "test-guard") (or (in "choose-tie" self.story) (in "choose-tray" self.story) (in "guard-lend" self.story))) "The arrangement is already chosen; test the spare strip first."))))
(setv story-type CostumePause entry-room road.id anchor-facts #("hazel-stage-store-costume-rail" "hazel-stage-store-costume-rail-spring-clip" "hazel-stage-store" "hazel-crescent" "femi-blake" "deniz-lowe"))
(setv common #("ask femi about the costume" "ask deniz about the label" "ask femi about the rail" "bring the costume with femi" "inspect the garment edge with deniz" "test the spring clip with femi" "test the soft tie with deniz" "test the clean tray with femi" "compare the two places with deniz" "discuss the label check with femi"))
(setv walkthroughs {"finish-tie" (+ common #("choose the soft tie with femi" "finish the hanging check with deniz")) "finish-tray" (+ common #("choose the clean tray with femi" "finish the flat check with deniz"))})
(setv optional-walkthroughs {"finish-tray" (+ common #("ask femi about the clip" "ask femi about the mark" "ask deniz about the inside label" "choose the clean tray with femi" "finish the flat check with deniz"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
