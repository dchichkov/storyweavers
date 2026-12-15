"Two Checks by the Dowel Tin"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) tin (v.fact "well-steps-joinery-dowel-tin") shop (v.one tin.id "building") road (v.one shop.id "street") dev (v.one shop.id "stewards") jemal (v.fact "jemal-kade") kiran (v.fact "kiran-patel") marker (v.fact "well-steps-joinery-dowel-tin-location-marker") fit-tray "dowel-check-fit-tray" mark-tray "dowel-check-mark-tray" fit-place "dowel-check-fit-place" mark-place "dowel-check-mark-place" display "dowel-check-display" dowel "dowel-check-fit-dowel" ring "dowel-check-ring" marked "dowel-check-marked-dowel" strip "dowel-check-reference-strip")
(assert (= "staff" (get tin.fields "access")))
(assert (= "staff" (get shop.fields "access")))
(assert (shop.allowed? "manage" dev.id))
(assert (marker.allowed? "shift" dev.id))
(assert (= tin.id (get (v.initial-placement marker.id) 0)))
(assert (= shop.id (jemal.one "works-at")))
(assert (in dev.id (kiran.targets "parent")))
(defn fit-answer [w] (cond (in "separate-fit" w.story) "The first dowel passed through the loose ring in the check; Jemal later separated them into the tray." (in "fit-piece" w.story) "The first practice dowel passed through the loose ring without forcing. This is a result for those two pieces." True "The first dowel has not yet been checked in the loose ring."))
(defn marks-answer [w] (if (in "check-marks" w.story) "With the second dowel and paper strip aligned at their starting ends, the dowel mark fell short of the reference line." "The second dowel and reference marks have not yet been compared."))
(defn display-answer [w] (cond (in "place-fit" w.story) "The display holds the first practice dowel inside the loose ring; the marked pair remains at the mark place." (in "place-mark" w.story) "The display holds the aligned marked dowel and reference strip; the first dowel and ring are separate in the tray." True "The group has not yet prepared either final display."))
(setv story-type (connected-story "Two Checks by the Dowel Tin" road.id
 "At the staff Dowel Tin, Dev offers two independent practice checks: a first dowel through a loose ring, and a different marked dowel against a paper reference. The group can perform the checks in either order, then choose whether to display the fitted pair or the aligned marks."
 "Inspect the separate pieces, do both actual checks in either order, and prepare one display."
 {"finish-fit" #("finish-fit" "The fitted practice dowel and ring are displayed together.") "finish-mark" #("finish-mark" "The marked dowel and reference are displayed together; the fit pair is separate.")}
 #(
 (Beat "ask-dev" "ask-dev" dev.id
  "Dev manages the staff Well Steps Joinery. At the Dowel Tin he has two separate practice checks: a short dowel and a loose ring for a fit, and a different marked dowel with a paper reference strip. Kiran wants to choose what the next learner will find prepared. Dev offers one supervised visit; no actual joint needs to be repaired."
  "Dev manages the staff Well Steps Joinery." :pattern "ask ?thing about the dowel tin")
 (Beat "ask-jemal" "ask-jemal" jemal.id
  "Jemal says he can place the first practice dowel in the separate ring and let the group see whether it passes through without forcing it. The ring and dowel are made for this exercise. A fit here would describe those two pieces only, not certify an unseen joint or a real building."
  "Jemal says he can place the first practice dowel in the separate ring and let the group see whether it passes through without forcing it." :pattern "ask ?thing about the ring test" :after #("ask-dev"))
 (Beat "ask-kiran" "ask-kiran" kiran.id
  "Kiran says the second dowel has a dark mark, and the paper reference has its own line. They want to line up the ends and compare where the two marks fall. They can do that independently of the ring test, because it uses a different practice dowel. Neither check has happened yet."
  "Kiran says the second dowel has a dark mark, and the paper reference has its own line." :pattern "ask ?thing about the mark" :after #("ask-jemal"))
 (Beat "invite" "invite" dev.id
  "Dev invites you, Jemal and Kiran into the staff joinery and its Dowel Tin for one supervised practice visit. Dev will handle the joinery location marker; Jemal will handle the wooden pieces. Leaving ends the invitation. The exercise does not open any other staff place to the visitor."
  "Dev invites you, Jemal and Kiran into the staff joinery and its Dowel Tin for one supervised practice visit." :pattern "ask ?thing to invite us to the tin" :after #("ask-kiran") :reveal #(#(dev.id tin.id) #(jemal.id tin.id) #(kiran.id tin.id)))
 (Beat "prepare" "prepare" jemal.id
  "At Dowel Tin, Jemal sets a first practice dowel and loose ring in one tray. A separate marked dowel and paper reference strip wait in a second tray. A fit place and a mark place are clear. Kiran puts an empty display nearby. The joinery marker remains at its own staff place; neither check has happened."
  "At Dowel Tin, Jemal sets a first practice dowel and loose ring in one tray." :pattern "prepare both practice checks with ?thing" :after #("invite") :reveal #(#(fit-tray tin.id) #(mark-tray tin.id) #(fit-place tin.id) #(mark-place tin.id) #(display tin.id) #(dowel fit-tray) #(ring fit-tray) #(marked mark-tray) #(strip mark-tray) #(marker.id tin.id)))
 (Beat "check-pieces" "check-pieces" kiran.id
  "Kiran points to the first dowel and ring in the fit tray, then to the different marked dowel and paper strip in the mark tray. Jemal confirms they are separate pieces and can be checked in either order. The display is empty, and the store marker is not one of the practice pieces."
  "Kiran points to the first dowel and ring in the fit tray, then to the different marked dowel and paper strip in the mark tray." :pattern "check the separate practice pieces with ?thing" :after #("prepare"))
 (Beat "fit-piece" "fit-piece" jemal.id
  "Jemal places the actual first dowel through the loose ring without forcing it. The ring now holds that dowel at the fit place. Kiran can inspect both pieces together. The different marked dowel and reference strip remain in their own tray unless that separate check was already done."
  "Jemal places the actual first dowel through the loose ring without forcing it." :pattern "fit the first dowel in the ring with ?thing" :after #("check-pieces") :reveal #(#(ring fit-place) #(dowel ring)))
 (Beat "check-marks" "check-marks" kiran.id
  "Kiran places the separate marked dowel and paper reference strip side by side at the mark place, with their starting ends aligned. The line on the dowel falls short of the line on the strip. Jemal says the difference concerns these two marks in this position; it is not a measurement of a hidden hole."
  "Kiran places the separate marked dowel and paper reference strip side by side at the mark place, with their starting ends aligned." :pattern "compare the marks on the second dowel with ?thing" :after #("check-pieces") :reveal #(#(marked mark-place) #(strip mark-place)))
 (Beat "compare" "compare" dev.id
  "Dev compares the two observations: the first dowel passed through its loose ring without forcing, and the mark on the second dowel fell short of the reference line when their ends were aligned. They concern different objects and answer different questions. The group can now choose what to prepare for the next learner."
  "Dev compares the two observations: the first dowel passed through its loose ring without forcing, and the mark on the second dowel fell short of the reference line when their ends were aligned." :pattern "compare the two practice checks with ?thing" :after #("fit-piece" "check-marks"))
 (Beat "check-next" "check-next" kiran.id
  "Kiran points to the empty display. They can leave the actual fitted first dowel and ring there together, so the next learner sees the fit. Or Jemal can separate those pieces and put the actual marked dowel and strip side by side on the display. Neither choice claims a real joinery repair."
  "Kiran points to the empty display." :pattern "check the two next learner options with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" jemal.id
  "Jemal says the fit display would leave the first dowel inside its ring and keep the marked pair at the mark place. The mark display would put the marked pair together on the display and return the fit dowel and ring separately to their tray. Kiran agrees that the learner should see the actual pieces, not a note claiming the other setup."
  "Jemal says the fit display would leave the first dowel inside its ring and keep the marked pair at the mark place." :pattern "discuss the two preparations with ?thing" :after #("check-next"))
 (Beat "choose-fit" "choose-fit" kiran.id
  "Kiran chooses to show the fitted pair. Jemal agrees to move the actual dowel and ring together to the display. The fitted pair is still at the fit place and the display remains empty until he moves it."
  "Kiran chooses to show the fitted pair." :pattern "choose the fitted pair display with ?thing" :after #("discuss") :group "choice")
 (Beat "place-fit" "place-fit" jemal.id
  "Jemal moves the loose ring, with the same first dowel still through it, from the fit place onto the display. The marked dowel and reference remain aligned at the mark place. Kiran checks the actual fitted pair; no glue or permanent joint was made."
  "Jemal moves the loose ring, with the same first dowel still through it, from the fit place onto the display." :pattern "place the fitted pair on the display with ?thing" :after #("choose-fit") :reveal #(#(ring display)))
 (Beat "finish-fit" "finish-fit" dev.id
  "Dev checks the first dowel inside the ring on the display and the separate marked pair at the mark place. The joinery marker remains at Dowel Tin. The display shows a fit for two practice pieces, not a completed repair."
  "Dev checks the first dowel inside the ring on the display and the separate marked pair at the mark place." :pattern "finish the fit preparation with ?thing" :after #("place-fit") :group "ending")
 (Beat "choose-mark" "choose-mark" kiran.id
  "Kiran chooses the mark comparison. Jemal will separate the first dowel from its ring and return both to the fit tray, then move the other dowel and reference strip to the display with their ends aligned. No piece has moved yet merely because Kiran chose."
  "Kiran chooses the mark comparison." :pattern "choose the mark comparison display with ?thing" :after #("discuss") :group "choice")
 (Beat "separate-fit" "separate-fit" jemal.id
  "Jemal removes the first dowel from its loose ring and puts the two actual pieces separately in the fit tray. The display is still empty. The marked dowel and reference strip remain side by side at the mark place, waiting to be moved."
  "Jemal removes the first dowel from its loose ring and puts the two actual pieces separately in the fit tray." :pattern "separate the fitted pair to the tray with ?thing" :after #("choose-mark") :reveal #(#(dowel fit-tray) #(ring fit-tray)))
 (Beat "place-mark" "place-mark" kiran.id
  "Kiran moves the actual marked dowel and paper strip together to the display, keeping their starting ends aligned. The dowel mark still falls short of the reference line. Jemal checks the first dowel and ring are separate in their tray. The marked display is a comparison, not a hole-depth claim."
  "Kiran moves the actual marked dowel and paper strip together to the display, keeping their starting ends aligned." :pattern "place the mark pair on the display with ?thing" :after #("separate-fit") :reveal #(#(marked display) #(strip display)))
 (Beat "finish-mark" "finish-mark" dev.id
  "Dev checks the aligned marked dowel and reference strip on the display, with the separate first dowel and ring in their tray. The joinery marker remains at Dowel Tin. The next learner can see the actual mark difference without treating it as a completed repair."
  "Dev checks the aligned marked dowel and reference strip on the display, with the separate first dowel and ring in their tray." :pattern "finish the mark preparation with ?thing" :after #("place-mark") :group "ending")
 (Beat "ask-marker" "ask-marker" dev.id
  "Dev says the location marker belongs to the joinery and is kept at Dowel Tin. He may shift it but has not offered it to the visitor. The marker names the staff place; it is not a dowel, a reference strip or evidence that either check has happened."
  "Dev says the location marker belongs to the joinery and is kept at Dowel Tin." :pattern "ask ?thing about the tin marker" :after #("prepare"))
 (Beat "ask-fit" "ask-fit" jemal.id
  "Jemal says the first practice dowel and loose ring are the pieces for the fit check. The separate marked dowel and paper strip are for a different comparison. The order of the checks does not require treating one result as evidence for the other."
  "Jemal says the first practice dowel and loose ring are the pieces for the fit check." :pattern "ask ?thing about the fit" :after #("check-pieces"))
 (Beat "ask-order" "ask-order" kiran.id
  "Kiran says either check can happen first because the fit pair and mark pair are separate. The group should compare the results only after both actual checks. Choosing the order does not move any piece by itself."
  "Kiran says either check can happen first because the fit pair and mark pair are separate." :pattern "ask ?thing about the check order" :after #("check-pieces"))
 ) :rooms [road.id shop.id tin.id] :cast {dev.id road.id jemal.id road.id kiran.id road.id}
 :props {marker.id tin.id fit-tray None mark-tray None fit-place None mark-place None display None dowel None ring None marked None strip None}
 :local {fit-tray (Entity "feature" "the fit practice tray" #("fit tray") "The tray for the first dowel and its separate ring.") mark-tray (Entity "feature" "the mark practice tray" #("mark tray") "The tray for the different marked dowel and reference.") fit-place (Entity "feature" "the fit check place" #("fit place") "The place for testing the first dowel and ring.") mark-place (Entity "feature" "the mark check place" #("mark place") "The place for lining up the marked dowel and reference.") display (Entity "feature" "the practice display" #("practice display" "display") "The place for the chosen actual pieces.") dowel (Entity "feature" "the first practice dowel" #("first dowel" "fit dowel") "The separate dowel for the ring test.") ring (Entity "feature" "the loose practice ring" #("practice ring" "ring") "The loose ring for the first dowel.") marked (Entity "feature" "the marked practice dowel" #("marked dowel") "A different dowel for comparing a mark.") strip (Entity "feature" "the paper reference strip" #("reference strip" "strip") "The strip with a separate reference line.")}
 :fixtures [marker.id fit-tray mark-tray fit-place mark-place display dowel ring marked strip] :open-holders {fit-tray "in" mark-tray "in" fit-place "on" mark-place "on" display "on" ring "in"} :aliases {dev.id #("dev") jemal.id #("jemal") kiran.id #("kiran") marker.id #("tin marker" "location marker")}
 :answers {"what did the fit check show" fit-answer "what did the mark check show" marks-answer "what is on the practice display" display-answer} :village v))
(defclass DowelChecks [story-type]
 (defn before-travel [self room]
  (when (in room #(shop.id tin.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Dev must invite you for the supervised joinery visit first.")))
   (when (and (= room shop.id) (= self.location road.id) (in tin.id self.visited)) (raise (RuleError "That supervised joinery visit has ended; the staff shop is closed to this visitor.")))
   (when (and (= room tin.id) (in tin.id self.visited)) (raise (RuleError "That supervised tin visit has ended; the staff place is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "compare") (not (and (in "fit-piece" self.story) (in "check-marks" self.story)))) "First complete both independent practice checks, in either order.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "fit-piece") (in "check-marks" self.story)) (.play-beat (super) (beat._replace :reply "Jemal places the first dowel through the loose ring without forcing it. The already checked marked dowel and reference stay aligned at the mark place."))
        (and (= beat.id "ask-fit") (in "fit-piece" self.story)) (.play-beat (super) (beat._replace :reply (fit-answer self)))
        (and (= beat.id "ask-order") (and (in "fit-piece" self.story) (in "check-marks" self.story))) (.play-beat (super) (beat._replace :reply "Kiran says both independent checks are complete; their results concern different practice pieces."))
        (and (= beat.id "ask-order") (in "fit-piece" self.story)) (.play-beat (super) (beat._replace :reply "Kiran says the fit check is complete; the separate mark comparison remains."))
        (and (= beat.id "ask-order") (in "check-marks" self.story)) (.play-beat (super) (beat._replace :reply "Kiran says the mark comparison is complete; the separate fit check remains."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item dowel) (if (= (.get self.positions dowel) ring) "The first practice dowel is through the loose ring." "The first practice dowel is separate in the fit tray.")
        (= item ring) (if (= (.get self.positions dowel) ring) (if (= (.get self.positions ring) display) "The loose ring holds the first dowel on the display." "The loose ring holds the first dowel at the fit place.") "The loose ring is separate from the first dowel in the fit tray.")
        (= item marked) (cond (= (.get self.positions marked) display) "The marked dowel is on the display beside its aligned reference; its mark falls short of the reference line." (= (.get self.positions marked) mark-place) "The marked dowel is aligned beside the reference at the mark place; its mark falls short of the reference line." True "The marked dowel remains in its tray.")
        (= item strip) (cond (= (.get self.positions strip) display) "The reference strip is on the display beside the marked dowel." (= (.get self.positions strip) mark-place) "The reference strip is aligned beside the marked dowel." True "The reference strip remains in its tray.")
        (= item display) (display-answer self)
        (= item fit-tray) (if (= (.get self.positions dowel) fit-tray) "The fit tray holds the first dowel and loose ring separately." "The fit tray does not hold the first dowel and ring.")
        (= item fit-place) (if (= (.get self.positions ring) fit-place) "The fit place holds the loose ring with the first dowel through it." "The fit place does not hold the fitted pair.")
        (= item mark-place) (if (= (.get self.positions marked) mark-place) "The mark place holds the aligned marked dowel and reference strip." "The mark place does not hold the marked pair.")
        True (.description (super) item))))
(setv story-type DowelChecks entry-room road.id anchor-facts #("well-steps-joinery-dowel-tin" "well-steps-joinery-dowel-tin-location-marker" "well-steps-joinery" "haw-lane" "dev-patel" "jemal-kade" "kiran-patel")
 walkthroughs {"finish-fit" #("ask dev about the dowel tin" "ask jemal about the ring test" "ask kiran about the mark" "ask dev to invite us to the tin" "go to well steps joinery" "go to dowel tin" "prepare both practice checks with jemal" "check the separate practice pieces with kiran" "fit the first dowel in the ring with jemal" "compare the marks on the second dowel with kiran" "compare the two practice checks with dev" "check the two next learner options with kiran" "discuss the two preparations with jemal" "choose the fitted pair display with kiran" "place the fitted pair on the display with jemal" "finish the fit preparation with dev")
 "finish-mark" #("ask dev about the dowel tin" "ask jemal about the ring test" "ask kiran about the mark" "ask dev to invite us to the tin" "go to well steps joinery" "go to dowel tin" "prepare both practice checks with jemal" "check the separate practice pieces with kiran" "compare the marks on the second dowel with kiran" "fit the first dowel in the ring with jemal" "compare the two practice checks with dev" "check the two next learner options with kiran" "discuss the two preparations with jemal" "choose the mark comparison display with kiran" "separate the fitted pair to the tray with jemal" "place the mark pair on the display with kiran" "finish the mark preparation with dev")})
(setv optional-walkthroughs {"finish-fit" #("ask dev about the dowel tin" "ask jemal about the ring test" "ask kiran about the mark" "ask dev to invite us to the tin" "go to well steps joinery" "go to dowel tin" "prepare both practice checks with jemal" "ask dev about the tin marker" "check the separate practice pieces with kiran" "ask jemal about the fit" "ask kiran about the check order" "compare the marks on the second dowel with kiran" "fit the first dowel in the ring with jemal" "compare the two practice checks with dev" "check the two next learner options with kiran" "discuss the two preparations with jemal" "choose the fitted pair display with kiran" "place the fitted pair on the display with jemal" "finish the fit preparation with dev")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
