"A bottle return is recorded from the actual bottles."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) kiosk (v.fact "rose-bend-milk-kiosk") road (v.one kiosk.id "street") crate (v.fact "rose-bend-milk-kiosk-doorstep-crate") tag (v.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag") tari (v.fact "tari-day") farah (v.fact "farah-bakr") zo (v.fact "zo-webb")
 surface "crate-return-surface" tray "crate-return-tray" first "crate-return-first" second "crate-return-second" third "crate-return-third" card "crate-return-card" raised "crate-return-raised" group-note "crate-return-group-note" separate-note "crate-return-separate-note" mat-note "crate-return-mat-note" clean "crate-return-clean" single "crate-return-single-place" two-note "crate-return-two-note" one-note "crate-return-one-note")
(assert (= "public" (get kiosk.fields "access")))
(assert (= "public" (get crate.fields "access")))
(assert (kiosk.allowed? "manage" tari.id))
(assert (in farah.id (kiosk.targets "workers")))
(assert (= kiosk.id (tag.one "owner")))
(assert (= crate.id (tag.one "kept-at")))
(assert (tag.allowed? "shift" tari.id))
(assert (not (tag.allowed? "take" zo.id)))
(defn count-answer [w] (cond (in "check-third" w.story) "Zo and Tari checked three actual empty bottles; all three are ready for the return tray." (in "check-two" w.story) "The first two empty bottles are checked; the third has not yet been checked." True "The returned bottles have not yet been checked."))
(defn plan-answer [w] (cond (in "finish-mat" w.story) "Zo checked each bottle in turn on Will's tested mat, then Farah returned the mat to the visitor." (in "mat-third" w.story) "Zo has counted three; the third bottle remains on the mat and the mat has not yet been returned." (in "mat-second" w.story) "Zo has counted two; the second bottle is on the mat and the third remains to be counted." (in "mat-first" w.story) "Zo has counted one; the first bottle is on the mat and two remain to be counted." (in "choose-mat" w.story) "Zo chose the mat as a counting place; no bottle has yet been placed on it for this count." (in "finish-group" w.story) "The three checked bottles are in one return tray with a single three-bottle note." (in "finish-separate" w.story) "The checked bottles are in two marked groups: two and one, each with its own note." (in "choose-group" w.story) "The one-tray return is chosen; the final check remains." (in "choose-separate" w.story) "The two-group return is chosen; the final check remains." True "Zo has not yet chosen how the return will be recorded."))
(defn mat-answer [w] (if (in "test-spare" w.story) "Will's spare mat lay flat on the actual crate surface and held the first bottle steady during a small local test." "Will's spare mat has not yet been tested with this return card and crate surface."))
(setv base (connected-story "Three Bottles at the Crate" road.id
 "Zo brings three empty bottles to the public Rose Bend Milk Kiosk. Tari wants to check the actual return before writing a note, and Farah has just wiped the working surface by the Doorstep Crate. The surface is still damp, so they will find a dry place for Zo's paper return card before choosing how to record the bottles."
 "Check the actual bottles and dry card place, then let Zo choose one combined return or two marked groups."
 {"finish-group" #("finish-group" "Three checked bottles wait together with one return note.") "finish-separate" #("finish-separate" "The checked bottles wait in two marked groups, two and one.")}
 #(
 (Beat "ask-tari" "ask-tari" tari.id
 (+ "Tari manages the public milk kiosk at " (get kiosk.fields "address") ". Zo has brought empty bottles for return. ‘We should look at the actual bottles before writing a number,’ Tari says. Farah has wiped the separate working surface beside the Doorstep Crate; its damp patch needs to stay away from Zo's paper card. The kiosk's stock tag belongs on its own shelf.")
 "Tari will check the actual bottles and keep the paper away from the damp surface." :pattern "ask ?thing about the return")
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo says the three bottles are hers to return, and she wants a record she can read before she leaves. She is willing to put all three on one return note or make two groups, if the counts still add up to the bottles actually checked. She gives Tari permission to handle them for the check but does not ask anyone to mark more bottles than she brought."
 "Zo brings three bottles and wants a readable record of the actual return." :after #("ask-tari") :pattern "ask ?thing about the bottles")
 (Beat "ask-farah" "ask-farah" farah.id
 "Farah works at the kiosk and says she wiped the separate work surface because it was dusty. It is still damp where she wiped it. She offers a small raised dry place for Zo's return card and will test the actual card there. Tari asks her to keep the customer route beside the crate clear while Zo and the visitor watch."
 "Farah offers to check a raised dry place for Zo's card." :after #("ask-zo") :pattern "ask ?thing about the work surface")
 (Beat "visit-crate" "visit-crate" tari.id
 "Tari leads Zo and Farah to the public Doorstep Crate. The kiosk's stock tag remains on its shelf; Tari may shift it for work, but Zo cannot take it. Farah sets the separate wiped work surface and a return tray beside the crate, leaving the doorway clear. Zo puts two empty bottles on the tray and the third at the separate place for the check."
 "Two bottles are on the tray and one is separate for checking; the stock tag stays on its shelf." :after #("ask-farah") :pattern "visit the return crate with ?thing" :reveal #(#(tari.id crate.id) #(zo.id crate.id) #(farah.id crate.id) #(surface crate.id) #(single surface) #(tray surface) #(first tray) #(second tray) #(third single) #(raised crate.id)))
 (Beat "check-two" "check-two" zo.id
 "Zo points to the first bottle and then the second while Tari checks that both are empty. Farah keeps the third bottle separate so it is not counted twice. Zo says ‘two checked’ and asks them not to write three yet. Tari agrees; the return card will reflect the actual check, not merely the number Zo expected to have."
 "Two empty bottles are checked; the third still needs a check." :after #("visit-crate") :pattern "check the first two bottles with ?thing")
 (Beat "check-third" "check-third" tari.id
 "Tari checks the third actual bottle is empty and places it with the other two. Zo points to each once and confirms there are three checked bottles. Farah says this result is about this return, not the whole kiosk stock. The stock tag remains on its shelf and has not been treated as a count of the bottles on their separate tray."
 "Three actual empty bottles have been checked for Zo's return." :after #("check-two") :pattern "check the third bottle with ?thing" :reveal #(#(third tray)))
 (Beat "prepare-card" "prepare-card" zo.id
 "Zo brings her small paper return card to the group and writes THREE CHECKED on it after the count. Tari asks her not to put it on the still-damp work surface. Farah places it on the raised dry place and checks the back with a dry finger. Zo reads the actual card from there. The three bottles remain on the return tray."
 "Zo's actual three-bottle card is dry and readable on the raised place." :after #("check-third") :pattern "prepare the return card with ?thing" :reveal #(#(card raised)))
 (Beat "compare-records" "compare-records" zo.id
 "Zo compares two ways to record the same three checked bottles. One note can say THREE and travel with one return tray. Or the bottles can wait as a group of two and a group of one, each with its own marked note. Tari says both plans must still describe the same three actual bottles; neither permits adding an unchecked bottle. Farah can keep the paper on the raised dry place."
 "One group of three or two groups of two and one both describe the checked return." :after #("prepare-card") :pattern "compare the return records with ?thing")
 (Beat "discuss-record" "discuss-record" tari.id
 "Tari asks Zo which record she would find easier to check later. Farah can keep one return tray together, or mark two separate groups on the dry side of the counter. Zo says she wants to choose after seeing both plans, and Tari agrees. The stock tag is not moved or changed; their separate paper notes describe only this return."
 "Zo can choose a single return group or two separately marked groups." :after #("compare-records") :pattern "discuss the return plan with ?thing")
 (Beat "choose-group" "choose-group" zo.id
 "Zo chooses one group of three. Tari keeps all three checked bottles on the return tray and writes THREE RETURNED on a separate note. Farah puts the note beside the tray away from the damp patch; Zo's original card remains on the raised dry place. Zo will point to the actual bottles again for the final check."
 "Three checked bottles remain together with a single return note." :after #("discuss-record") :group "choice" :pattern "choose one return group with ?thing" :reveal #(#(group-note tray)))
 (Beat "finish-group" "finish-group" tari.id
 "Zo points to the three bottles on the return tray while Tari reads THREE RETURNED. Farah checks that the paper is dry and the customer route remains clear. Zo confirms that this is the return she brought. The bottles and note remain together for kiosk work; the shop stock tag stays on its shelf and no later collection is claimed."
 "Zo checks all three bottles against the single return note." :after #("choose-group") :group "ending" :pattern "finish the one group return with ?thing")
 (Beat "choose-separate" "choose-separate" zo.id
 "Zo chooses two marked groups. Tari sets the first two checked bottles at one end of the return tray and the third at a separate place on the work surface. Farah writes TWO and ONE on separate notes beside the matching groups, away from the damp patch. Zo's original card remains on the raised dry place. Zo will check both groups before leaving."
 "Two checked bottles and one checked bottle wait in separate marked groups." :after #("discuss-record") :group "choice" :pattern "choose two return groups with ?thing" :reveal #(#(third single) #(two-note tray) #(one-note single) #(separate-note surface)))
 (Beat "finish-separate" "finish-separate" tari.id
 "Zo points to the two bottles on the tray and the one at the separate place. Tari reads TWO and ONE; Zo confirms they are the three bottles she brought. Farah checks the notes and the original return card are dry and the customer route remains clear. The groups stay distinct for kiosk work, and the stock tag remains on its shelf."
 "Zo checks two and one against her actual three-bottle return." :after #("choose-separate") :group "ending" :pattern "finish the two group return with ?thing")
 (Beat "ask-tag" "ask-tag" tari.id
 "Tari shows where the Doorstep Crate stock tag belongs on its kiosk shelf. Tari may shift it for work, while Zo may not take it. It marks the crate and is not a record of this particular return. Zo's separate paper card and the chosen return note can record today's actual bottles without moving or changing the shop tag."
 "The kiosk stock tag stays at its shelf and is not Zo's return card." :after #("visit-crate") :pattern "ask ?thing about the stock tag")
 (Beat "ask-two" "ask-two" zo.id
 "Zo describes the first part of the check: she pointed to two actual empty bottles, and Tari checked them once each. At that point they did not call the third checked. Farah kept it separate until Tari could look. Zo says it is useful to name what has happened so far rather than repeat a final number before the check is complete."
 "The first two bottles were checked before the third." :after #("check-two") :pattern "ask ?thing about the first check")
 (Beat "ask-three" "ask-three" tari.id
 "Tari describes the completed check: the third bottle was empty, and Zo pointed to all three actual bottles once. The result is three for this return. It does not establish the kiosk's full stock or an expected future delivery. Farah can now help Zo record either one group or two groups that still describe these same bottles."
 "Three checked empty bottles make this return." :after #("check-third") :pattern "ask ?thing about the three")
 (Beat "ask-card" "ask-card" farah.id
 "Farah describes the dry-place check: Zo's actual paper card was placed on the raised place, its back was dry, and Zo could read THREE CHECKED. The wiped part of the work surface was still damp. Tari says the card's dry result belongs to this tested place and card; another surface or support needs its own check."
 "The actual return card was dry and readable on the raised place." :after #("prepare-card") :pattern "ask ?thing about the paper card")
 (Beat "ask-groups" "ask-groups" zo.id
 "Zo points to the two possible records. A single group would keep all three bottles together; two groups would keep two on the tray and one in a separate place. Either way she expects Tari to check that the notes describe the actual bottles. Farah agrees to keep the paper dry and the public route clear. The choice belongs to Zo."
 "Zo chooses how to group the same three checked bottles." :after #("compare-records") :pattern "ask ?thing about the groups")
 (Beat "ask-choice" "ask-choice" tari.id
 "Tari repeats the two choices without deciding for Zo: one note for the group of three, or separate notes for a group of two and one bottle. Zo can point to the actual bottles at the end and correct the note if it does not match. Farah will keep the shop stock tag on its shelf. The return is not a claim about stock beyond this visit."
 "The final note will be checked against Zo's actual bottles." :after #("discuss-record") :pattern "ask ?thing about the choice")
 ) :rooms [road.id kiosk.id crate.id] :cast {tari.id road.id farah.id road.id zo.id road.id} :props {tag.id crate.id surface None tray None first None second None third None card None raised None group-note None separate-note None mat-note None clean None single None two-note None one-note None}
 :local {surface (Entity "feature" "wiped crate work surface" #("work surface") "A separate work surface beside the crate, still damp from a wipe.") tray (Entity "feature" "bottle return tray" #("return tray") "A separate tray for Zo's checked empty bottles.") first (Entity "item" "first returned bottle" #("first bottle") "The first empty bottle in Zo's return.") second (Entity "item" "second returned bottle" #("second bottle") "The second empty bottle in Zo's return.") third (Entity "item" "third returned bottle" #("third bottle") "The third empty bottle in Zo's return.") card (Entity "item" "Zo's return card" #("return card") "THREE CHECKED: Zo's paper record for this return.") raised (Entity "feature" "raised dry card place" #("raised place") "A checked dry place for Zo's return card.") group-note (Entity "item" "one group note" #("group note") "THREE RETURNED.") separate-note (Entity "item" "two group note" #("groups note") "TWO on the tray, ONE at the separate place.") single (Entity "feature" "single bottle place" #("single place") "A separate marked place beside the tray for the third bottle.") two-note (Entity "item" "two bottle note" #("two note") "TWO bottles on the return tray.") one-note (Entity "item" "one bottle note" #("one note") "ONE bottle at the separate place.") mat-note (Entity "item" "borrowed mat return note" #("mat note") "Zo counted each actual bottle on the tested mat and Farah returned it afterward.") clean (Entity "item" "wipe check note" #("wipe note") "The crate work surface was wiped and remained damp for this visit.")}
 :fixtures [tag.id surface tray first second third card raised group-note separate-note mat-note clean single two-note one-note] :open-holders {surface "on" tray "on" raised "on" single "on"} :aliases {tari.id #("tari") farah.id #("farah") zo.id #("zo") tag.id #("stock tag")} :answers {"count" count-answer "plan" plan-answer "mat test" mat-answer "where is the card" (fn [w] (at-item w card)) "where is the third bottle" (fn [w] (at-item w third)) "where is the stock tag" (fn [w] (at-item w tag.id))} :village v))
(defclass CrateReturn [base]
 (setv open-holders (| base.open-holders {"will-mat-crate" "on"})
 import-views {#("primrose-rain-difference" "will-spare-dry-mat") (ItemView "will-mat-crate" (Entity "item" "Will's spare dry mat" #("spare mat") "A separate ten by ten centimeter plastic square, like the practice square at the weather table; a new surface and bottle need their own test."))}
 linked-outcomes {"story" {"finish-mat" #("finish-mat" "Zo counts three bottles one at a time on Will's tested mat; it is returned to the visitor.")}}
 beats (+ base.beats #(
 (Beat "test-spare" "test-spare" farah.id
 "You offer Will's spare mat. Farah lays the actual ten-centimeter square on the wiped crate surface and puts Zo's first empty bottle on it. The bottle base fits within the square and stands flat while Zo touches the tray beside it. Tari lifts the bottle back to its tray. Farah returns the mat to you before Zo chooses. The test is for this bottle and surface, not a promise about every bottle."
 "The spare mat fits the first actual bottle and lies flat on this crate surface." :after #("prepare-card") :carry #("will-mat-crate") :pattern "test the spare mat with ?thing" :reveal #(#("will-mat-crate" "pack") #(first tray)))
 (Beat "choose-mat" "choose-mat" zo.id
 "Zo chooses to count the three checked bottles one at a time on Will's tested mat. You lend it for the short check. Farah lays the mat on the wiped surface beside the return tray, while Zo keeps her paper card on the raised dry place. Zo will move each bottle onto the mat in turn, say its number, and return it to the tray before moving the next. Farah will return the mat afterward."
 "Zo chooses the mat as a one-bottle counting place; the count and return remain." :after #("discuss-record" "test-spare") :carry #("will-mat-crate") :group "choice" :pattern "lend the spare mat to ?thing" :reveal #(#("will-mat-crate" surface)))
 (Beat "mat-first" "mat-first" zo.id
 "Zo puts the first checked bottle on the mat and says ONE. Tari points to it and confirms that the other two remain on the tray. They leave the first bottle on the mat until Zo is ready to exchange it for the next one. The paper card stays dry on the raised place."
 "The first bottle is on the mat; Zo has counted one." :after #("choose-mat") :pattern "count the first on the mat with ?thing" :reveal #(#(first "will-mat-crate")))
 (Beat "mat-second" "mat-second" zo.id
 "Zo returns the first bottle to the tray, puts the second on the mat, and says TWO. Farah confirms that the first is back and the third has not yet been moved onto the mat. Zo can inspect the actual second bottle on the square before continuing."
 "The second bottle is on the mat; Zo has counted two." :after #("mat-first") :pattern "count the second on the mat with ?thing" :reveal #(#(first tray) #(second "will-mat-crate")))
 (Beat "mat-third" "mat-third" zo.id
 "Zo returns the second bottle to the tray, puts the third on the mat, and says THREE. Tari compares the three spoken numbers with Zo's card on the dry raised place. The first two bottles are back on the tray, and the third is visibly on the borrowed mat until the final return."
 "The third bottle is on the mat; Zo has counted all three." :after #("mat-second") :pattern "count the third on the mat with ?thing" :reveal #(#(second tray) #(third "will-mat-crate")))
 (Beat "finish-mat" "finish-mat" tari.id
 "Zo returns the third bottle to the tray and reads THREE CHECKED on her card. Tari confirms she placed each actual bottle on the mat once. Farah wipes Will's separate mat and returns it to you. The mat note records the completed local counting check and return; the three bottles remain together for kiosk work."
 "Zo counted all three actual bottles on the mat; Farah returned it to the visitor." :after #("mat-third") :group "ending" :pattern "finish the borrowed mat return with ?thing" :reveal #(#(third tray) #("will-mat-crate" "pack") #(mat-note surface))))))
 (defn take [self item]
  (when (and (= item "will-mat-crate") (in "choose-mat" self.story) (not (in "finish-mat" self.story))) (raise (RuleError "The mat is lent for Zo's bottle check until Farah returns it.")))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-spare") (or (in "choose-group" self.story) (in "choose-separate" self.story) (in "choose-mat" self.story))) "The return plan is already chosen; test the spare mat first."))))
(setv story-type CrateReturn entry-room road.id anchor-facts #("rose-bend-milk-kiosk" "rose-bend-milk-kiosk-doorstep-crate" "rose-bend-milk-kiosk-doorstep-crate-stock-tag" "tari-day" "farah-bakr" "zo-webb" "rose-bend"))
(setv walkthroughs {"finish-group" #("ask tari about the return" "ask zo about the bottles" "ask farah about the work surface" "visit the return crate with tari" "go to rose bend milk kiosk" "go to doorstep crate" "check the first two bottles with zo" "check the third bottle with tari" "prepare the return card with zo" "compare the return records with zo" "discuss the return plan with tari" "choose one return group with zo" "finish the one group return with tari") "finish-separate" #("ask tari about the return" "ask zo about the bottles" "ask farah about the work surface" "visit the return crate with tari" "go to rose bend milk kiosk" "go to doorstep crate" "check the first two bottles with zo" "check the third bottle with tari" "prepare the return card with zo" "compare the return records with zo" "discuss the return plan with tari" "choose two return groups with zo" "finish the two group return with tari")})
(setv optional-walkthroughs {"finish-separate" #("ask tari about the return" "ask zo about the bottles" "ask farah about the work surface" "visit the return crate with tari" "go to rose bend milk kiosk" "go to doorstep crate" "ask tari about the stock tag" "check the first two bottles with zo" "ask zo about the first check" "check the third bottle with tari" "ask tari about the three" "prepare the return card with zo" "ask farah about the paper card" "compare the return records with zo" "ask zo about the groups" "discuss the return plan with tari" "ask tari about the choice" "choose two return groups with zo" "finish the two group return with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
