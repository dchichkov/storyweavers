"A seed note stays readable while a sowing choice is made."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) house (v.fact "primrose-potting-house") road (v.one house.id "street") bench (v.fact "primrose-potting-house-sowing-bench") brush (v.fact "primrose-potting-house-sowing-bench-bench-brush") abel (v.fact "abel-nunn") blythe (v.fact "blythe-pope") tari (v.fact "tari-day")
 work "sowing-note-work" packet "sowing-note-packet" card "sowing-note-card" pot-one "sowing-note-pot-one" pot-two "sowing-note-pot-two" seed-one "sowing-note-seed-one" seed-two "sowing-note-seed-two" raised "sowing-note-raised" dry-card "sowing-note-dry-card" sow-note "sowing-note-sow-note" wait-note "sowing-note-wait-note" mat-note "sowing-note-mat-note" cloth "sowing-note-cloth")
(assert (= "staff" (get house.fields "access")))
(assert (= "staff" (get bench.fields "access")))
(assert (house.allowed? "manage" abel.id))
(assert (= house.id (brush.one "owner")))
(assert (= bench.id (brush.one "kept-at")))
(assert (brush.allowed? "shift" abel.id))
(assert (not (brush.allowed? "take" tari.id)))
(defn evidence-answer [w] (cond (in "check-note" w.story) "The actual seed note asks for one seed in each pot; Tari read it from the tested raised place." (in "check-pots" w.story) "Both actual pots are ready; the seed note has not yet been checked from the raised place." True "The pots and note have not yet been checked for the sowing plan."))
(defn plan-answer [w] (cond (in "finish-mat" w.story) "Blythe sowed one seed in each pot with the note on Will's tested mat; the mat was returned to the visitor." (in "finish-sow" w.story) "Blythe sowed one seed in each pot while the original note stayed on the raised dry place." (in "finish-wait" w.story) "The seed packet stays closed and the note waits on the raised dry place for a later sowing." (in "choose-mat" w.story) "Blythe put one seed in each pot. The note is still on Will's mat for the final check." (in "choose-sow" w.story) "Blythe chose to sow; the final pot check remains." (in "choose-wait" w.story) "Blythe chose to wait; the seed packet is still closed." True "Blythe has not yet chosen when to sow."))
(defn mat-answer [w] (if (in "test-spare" w.story) "Will's spare mat fit the actual note and this work surface; the note stayed dry during the small wipe test." "Will's spare mat has not been tested with this note and work surface."))
(setv base (connected-story "A Dry Place for the Note" road.id
 "Blythe brings two pots and a seed packet to Abel at the Primrose Potting House. Her paper note says how many seeds she wants in each pot, but the work surface outside is damp from a wipe. Abel will check a dry raised place for the note before Blythe chooses whether to sow now or wait."
 "Check the pots and actual note, then let Blythe sow or leave the packet closed for later."
 {"finish-sow" #("finish-sow" "Blythe sows one seed in each pot while the note stays on the raised place.") "finish-wait" #("finish-wait" "The packet remains closed and the note waits dry for a later visit.")}
 #(
 (Beat "ask-abel" "ask-abel" abel.id
 (+ "Abel manages the staff potting house at " (get house.fields "address") ". He can prepare the staff Sowing Bench and bring a separate work surface outside. ‘The table was wiped and is still damp,’ he says. ‘Blythe's paper note needs a place where Tari can read it without laying it in the water.’ The visitor and Tari will stay outside the staff room.")
 "Abel will prepare the staff bench and a separate outside work place." :pattern "ask ?thing about the bench")
 (Beat "ask-blythe" "ask-blythe" blythe.id
 "Blythe shows a closed seed packet and two small pots. Her separate note says what she intends to put in each pot; she wants to choose whether to sow after the note and pots are checked. ‘Please do not open the packet just because I brought it,’ she says. Abel agrees that the packet remains hers and that she decides when its seeds are used."
 "Blythe owns the packet and will decide whether to open it." :after #("ask-abel") :pattern "ask ?thing about the seeds")
 (Beat "ask-tari" "ask-tari" tari.id
 "Tari offers to read Blythe's note while she handles her pots. They ask where it can sit without getting wet. Abel has a small raised dry place at the side of the work surface and offers to test it with the actual note. Tari says they will read what is written rather than guess from the number of pots."
 "Tari will read the actual note from a checked dry place." :after #("ask-blythe") :pattern "ask ?thing about the note")
 (Beat "check-bench" "check-bench" abel.id
 "Abel goes into the staff house and brushes the Sowing Bench with its own brush. He puts the brush back on its staff shelf and comes outside. The brush belongs to the potting house; Abel may shift it for work, but Tari may not take it. He checks the separate outside work surface too, and points out that the wiped part is still damp."
 "Abel cleaned the staff bench and returned its brush; the outside work surface remains damp." :after #("ask-tari") :pattern "check the sowing bench with ?thing")
 (Beat "prepare-work" "prepare-work" abel.id
 "Abel sets the damp work surface and a small raised dry place outside, clear of the staff door and walking route. Blythe brings her closed seed packet and two pots to it. Tari keeps the paper note separate until the raised place is checked. Abel says the visitor does not need to enter the staff house or handle its brush to take part."
 "The outside work place has two pots, a closed packet and a raised place for the note." :after #("check-bench") :pattern "prepare the sowing place with ?thing" :reveal #(#(work road.id) #(raised road.id) #(packet work) #(seed-one packet) #(seed-two packet) #(pot-one work) #(pot-two work) #(card tari.id)))
 (Beat "check-pots" "check-pots" blythe.id
 "Blythe looks into the two actual pots and says they are ready for this small sowing. She points to the first and second pot so Tari can follow her note without swapping them. Abel checks they sit flat on the work surface. The seed packet remains closed while Tari prepares to read the instructions; no seed has been placed yet."
 "Both actual pots are ready and the seed packet is still closed." :after #("prepare-work") :pattern "check the two pots with ?thing")
 (Beat "check-note" "check-note" tari.id
 "Tari puts Blythe's actual paper note on the raised dry place, checks the back with a dry finger, and reads ONE SEED IN EACH POT. Blythe confirms that is what she wrote. Tari can read it from the work surface without reaching across the damp area. The note has been checked here; a later move to another surface would need its own dry check."
 "Tari reads the actual one-per-pot note from the dry raised place." :after #("check-pots") :pattern "check the seed note with ?thing" :reveal #(#(card raised)))
 (Beat "compare-plans" "compare-plans" blythe.id
 "Blythe compares the plans. She can open the packet and put one seed in each ready pot now while Tari reads the note from its raised place. Or she can keep the packet closed and leave the note there for a later sowing. Abel will keep the two pots steady in either plan. Tari says a readable note supports the choice but does not choose for her."
 "Blythe can sow now or keep the packet closed for a later visit." :after #("check-note") :pattern "compare the sowing plans with ?thing")
 (Beat "discuss-plan" "discuss-plan" blythe.id
 "Blythe repeats the two plans to Abel. If she sows now, she will open her own packet and place one actual seed in each pot while Tari reads. If she waits, the packet remains closed and the note remains dry for the next visit. Abel says he can hold the pots but will not take the packet or plant for her without her request. Blythe is ready to choose."
 "Blythe chooses whether the actual seeds leave the packet." :after #("compare-plans") :pattern "discuss the sowing with ?thing")
 (Beat "choose-sow" "choose-sow" blythe.id
 "Blythe chooses to sow now. She opens her packet and puts one seed into the first pot and one into the second while Tari reads the note from the raised place. Abel steadies each pot when Blythe asks. Tari does not take her packet, and the note remains dry and separate from the damp work surface. The two seed positions are ready for a final check."
 "Blythe places one actual seed in each pot." :after #("discuss-plan") :group "choice" :pattern "choose to sow now with ?thing" :reveal #(#(seed-one pot-one) #(seed-two pot-two) #(sow-note work)))
 (Beat "finish-sow" "finish-sow" tari.id
 "Tari reads ONE SEED IN EACH POT again and points to the two actual pots. Blythe confirms she put one in each. Abel checks the pots are steady and keeps the note on the raised dry place. The opened packet stays with Blythe's work, and the group has not claimed that either seed has grown."
 "The two pots each contain one seed; the note stays dry on the raised place." :after #("choose-sow") :group "ending" :pattern "finish the sowing with ?thing")
 (Beat "choose-wait" "choose-wait" blythe.id
 "Blythe chooses to wait until another visit. She leaves the seed packet closed and asks Abel to keep the two empty pots together. Tari leaves the actual note on the raised dry place. Abel writes PACKET CLOSED, SOW LATER on a separate note. Nobody marks a pot as sown simply because the instructions have been read."
 "The packet remains closed and the pots remain empty for a later visit." :after #("discuss-plan") :group "choice" :pattern "choose to wait for sowing with ?thing" :reveal #(#(wait-note work)))
 (Beat "finish-wait" "finish-wait" tari.id
 "Tari reads the actual note from the raised place and the separate waiting note aloud. Blythe checks that her packet is still closed and both pots are empty. Abel agrees to keep the work for her next visit and closes the staff door. The current result is a dry instruction and an agreed wait, not a completed planting."
 "The packet remains closed and the actual note stays at the dry raised place." :after #("choose-wait") :group "ending" :pattern "finish the waiting sowing plan with ?thing")
 (Beat "ask-access" "ask-access" abel.id
 "Abel explains that the potting house and Sowing Bench are staff spaces. His agreement to help Blythe outside does not let a visitor enter the workroom or take the bench brush. He can bring separate work outside, and he returns the brush to its shelf after cleaning. Blythe remains in control of her packet and note."
 "The staff room stays closed while Abel brings separate work outside." :after #("ask-abel") :pattern "ask ?thing about access")
 (Beat "ask-brush" "ask-brush" abel.id
 "Abel names the Sowing Bench brush and its staff shelf. It belongs to the potting house. He may shift it for cleaning, but Tari may not take it. He uses it on the staff bench, not as a weight for Blythe's paper. A separate raised place can hold the note without moving the shop brush away from its proper work."
 "The staff brush stays at its shelf and is not used as a paper weight." :after #("check-bench") :pattern "ask ?thing about the brush")
 (Beat "ask-pots" "ask-pots" blythe.id
 "Blythe points to each pot in turn. She says the two are ready for this small packet, but their readiness does not mean a seed is already inside. Tari agrees to read the instruction before she opens anything. Abel can steady a pot if asked, and Blythe can still choose to wait with the packet closed."
 "The checked pots are ready; placing seeds is a separate later action." :after #("check-pots") :pattern "ask ?thing about the pots")
 (Beat "ask-paper" "ask-paper" tari.id
 "Tari describes the dry-place check: the actual note was placed on the raised place, its back was dry, and they could read ONE SEED IN EACH POT from the work surface. That check is about this note and this placement. Abel says the damp wiped area should not be treated as dry simply because the raised place is dry."
 "The note was readable and dry on the tested raised place." :after #("check-note") :pattern "ask ?thing about the paper")
 (Beat "ask-packet" "ask-packet" blythe.id
 "Blythe says the packet is hers and was closed while the group checked the pots and note. Reading her instruction does not give someone else permission to open it. The choice of when to open it belongs to her. Abel agrees to let her handle it and to ask before moving it if the work surface is needed for another visitor."
 "Blythe controls the packet and the choice to open it." :after #("compare-plans") :pattern "ask ?thing about the packet")
 (Beat "ask-choice" "ask-choice" abel.id
 "Abel repeats the two local options: sow one seed in each pot while Tari reads the dry note, or keep the packet closed and the pots empty for later. The note describes the intended planting but does not prove it has happened. Blythe can choose either, and Tari will check the actual pots or the closed packet at the end."
 "The final check will distinguish an actual sowing from a later plan." :after #("discuss-plan") :pattern "ask ?thing about the choice")
 ) :rooms [road.id house.id bench.id] :closed [house.id bench.id] :cast {abel.id road.id blythe.id road.id tari.id road.id} :props {brush.id bench.id work None packet None card None pot-one None pot-two None seed-one None seed-two None raised None dry-card None sow-note None wait-note None mat-note None cloth None}
 :local {work (Entity "feature" "outside sowing surface" #("work surface") "A separate surface whose wiped area is still damp.") packet (Entity "feature" "Blythe's seed packet" #("seed packet") "Blythe's packet, closed until she chooses to sow.") card (Entity "item" "Blythe's seed note" #("seed note") "ONE SEED IN EACH POT.") pot-one (Entity "feature" "first seed pot" #("first pot") "Blythe's first small pot for the sowing.") pot-two (Entity "feature" "second seed pot" #("second pot") "Blythe's second small pot for the sowing.") seed-one (Entity "item" "first seed" #("first seed") "The first seed Blythe places in the first pot.") seed-two (Entity "item" "second seed" #("second seed") "The second seed Blythe places in the second pot.") raised (Entity "feature" "raised dry note place" #("raised place") "The checked dry place from which Tari can read the note.") dry-card (Entity "item" "dry place test note" #("test note") "The raised place kept the actual seed note dry.") sow-note (Entity "item" "sowing result note" #("sowing note") "Blythe put one seed in each pot.") wait-note (Entity "item" "waiting sowing note" #("waiting note") "PACKET CLOSED, SOW LATER.") mat-note (Entity "item" "borrowed mat note" #("mat note") "The tested mat kept the actual seed note dry during the sowing and was returned afterward.") cloth (Entity "item" "work cloth" #("cloth") "A separate cloth for the outside work surface.")}
 :fixtures [brush.id work packet card pot-one pot-two seed-one seed-two raised dry-card sow-note wait-note mat-note cloth] :open-holders {work "on" pot-one "in" pot-two "in" raised "on"} :aliases {abel.id #("abel") blythe.id #("blythe") tari.id #("tari") brush.id #("bench brush")} :answers {"evidence" evidence-answer "plan" plan-answer "mat test" mat-answer "where is the seed note" (fn [w] (at-item w card)) "where is the first seed" (fn [w] (at-item w seed-one)) "where is the second seed" (fn [w] (at-item w seed-two))} :village v))
(defclass SowingNote [base]
 (setv open-holders (| base.open-holders {"will-mat-sowing" "on"})
 import-views {#("primrose-rain-difference" "will-spare-dry-mat") (ItemView "will-mat-sowing" (Entity "item" "Will's spare dry mat" #("spare mat") "A separate ten by ten centimeter plastic square like the one Will tested under a practice card."))}
 linked-outcomes {"story" {"finish-mat" #("finish-mat" "Blythe sowed both pots with the note on Will's checked mat and returned it to the visitor.")}}
 beats (+ base.beats #(
 (Beat "test-spare" "test-spare" abel.id
 "You offer Will's spare dry mat. Abel lays it on the actual wiped work surface and puts Blythe's actual paper note on top. Tari reads the words, then Abel wipes a little water around the mat without wetting the note. Blythe checks the back and confirms it remains dry in this small test. Abel returns the note to the raised place and gives the mat back to you before Blythe chooses."
 "The spare fit the actual note and kept it dry on this work surface during a small wipe test." :after #("check-note") :carry #("will-mat-sowing") :pattern "test the spare mat with ?thing" :reveal #(#("will-mat-sowing" "pack") #(card raised)))
 (Beat "choose-mat" "choose-mat" blythe.id
 "Blythe chooses to sow now with her note beside the pots on Will's tested mat. You lend it for the short work. Abel sets the mat on the damp surface and places the actual note on it. Blythe opens her packet and puts one seed in each pot while Tari reads. The raised place remains free, and Abel agrees to return the borrowed mat after the final check."
 "The actual note is on the borrowed mat while Blythe puts one seed in each pot." :after #("discuss-plan" "test-spare") :carry #("will-mat-sowing") :group "choice" :pattern "lend the spare mat to ?thing" :reveal #(#("will-mat-sowing" work) #(card "will-mat-sowing") #(seed-one pot-one) #(seed-two pot-two) #(mat-note work)))
 (Beat "finish-mat" "finish-mat" tari.id
 "Tari reads the actual note from Will's mat and Blythe confirms one seed in each pot. Abel lifts the dry note to the raised place, wipes the separate mat, and returns it to you. The mat note records the completed test and return; the pots and their seeds remain on the work surface. No one claims a seed has grown."
 "The pots each contain one seed, the note is on the raised place, and the borrowed mat is back in the visitor's pack." :after #("choose-mat") :group "ending" :pattern "finish the borrowed mat sowing with ?thing" :reveal #(#(card raised) #("will-mat-sowing" "pack"))))))
 (defn take [self item]
  (when (and (= item "will-mat-sowing") (in "choose-mat" self.story) (not (in "finish-mat" self.story))) (raise (RuleError "The mat is lent for Blythe’s sowing until Abel returns it.")))
  (.take (super) item))
 (defn description [self item]
  (cond
   (and (= item mat-note) (in "choose-mat" self.story) (not (in "finish-mat" self.story)))
    "Will's mat is still under the note. Tari and Blythe have the final check to do before Abel returns it."
   (and (= item packet) (or (in "choose-mat" self.story) (in "choose-sow" self.story)))
    "Blythe's open packet is empty. She put one seed in each pot."
   True (.description (super) item)))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-spare") (or (in "choose-sow" self.story) (in "choose-wait" self.story) (in "choose-mat" self.story))) "The sowing plan is already chosen; test the spare mat first."))))
(setv story-type SowingNote entry-room road.id anchor-facts #("primrose-potting-house" "primrose-potting-house-sowing-bench" "primrose-potting-house-sowing-bench-bench-brush" "abel-nunn" "blythe-pope" "tari-day" "low-meadow"))
(setv walkthroughs {"finish-sow" #("ask abel about the bench" "ask blythe about the seeds" "ask tari about the note" "check the sowing bench with abel" "prepare the sowing place with abel" "check the two pots with blythe" "check the seed note with tari" "compare the sowing plans with blythe" "discuss the sowing with blythe" "choose to sow now with blythe" "finish the sowing with tari") "finish-wait" #("ask abel about the bench" "ask blythe about the seeds" "ask tari about the note" "check the sowing bench with abel" "prepare the sowing place with abel" "check the two pots with blythe" "check the seed note with tari" "compare the sowing plans with blythe" "discuss the sowing with blythe" "choose to wait for sowing with blythe" "finish the waiting sowing plan with tari")})
(setv optional-walkthroughs {"finish-wait" #("ask abel about the bench" "ask abel about access" "ask blythe about the seeds" "ask tari about the note" "check the sowing bench with abel" "ask abel about the brush" "prepare the sowing place with abel" "check the two pots with blythe" "ask blythe about the pots" "check the seed note with tari" "ask tari about the paper" "compare the sowing plans with blythe" "ask blythe about the packet" "discuss the sowing with blythe" "ask abel about the choice" "choose to wait for sowing with blythe" "finish the waiting sowing plan with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
