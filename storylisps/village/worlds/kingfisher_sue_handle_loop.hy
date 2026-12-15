"Sue chooses how to make a bag handle easier to hold."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) needle (v.fact "sue-hale-needle-case") sue (v.one needle.id "owner")
 home (v.one sue.id "home") road (v.one home.id "street") mat (v.fact "kingfisher-31-leat-road-doormat")
 beni (v.fact "beni-saab") hide (v.fact "kingfisher-bird-hide") salma (v.one hide.id "stewards")
 stool (v.fact "kingfisher-bird-hide-spare-stool") stool-marker (v.fact "kingfisher-bird-hide-spare-stool-location-marker")
 window (v.fact "kingfisher-bird-hide-low-window") bell (v.fact "kingfisher-bird-hide-low-window-desk-bell")
 desk (v.fact "kingfisher-bird-hide-sighting-desk") desk-marker (v.fact "kingfisher-bird-hide-sighting-desk-location-marker")
 route (v.fact "kingfisher-bird-hide-kit-route-card")
 bag "sue-handle-bag" local-cloth "sue-handle-cloth" liv-cloth "liv-cloth-here"
 loop "sue-handle-loop" tray "sue-handle-tray" sample "sue-handle-sample")
(assert (= (needle.one "owner") sue.id)) (assert (needle.allowed? "shift" sue.id))
(assert (not (needle.allowed? "take" beni.id))) (assert (= (v.initial-placement needle.id) #(home.id "shelf")))
(assert (= (mat.one "owner") home.id)) (assert (in beni.id (sue.targets "neighbor")))
(assert (= (get hide.fields "access") "public")) (assert (hide.allowed? "manage" salma.id))
(for [item [stool-marker bell desk-marker route]] (assert (= (item.one "owner") hide.id))
 (assert (item.allowed? "shift" salma.id)) (assert (not (item.allowed? "take" sue.id))))

(defn result-answer [w]
 (cond (in "fit-loop" w.story) "Sue fits a soft loop to the bag handle and tests it with her own grip."
       (in "carry-in-turns" w.story) "Sue and Beni carry the bag in short turns; the handle stays unchanged."
       (in "set-aside" w.story) "Sue keeps the bag and plans a later fitting; no new grip is attached today."
       True "Sue has not chosen how to carry the bag."))
(defn choice-answer [w]
 (cond (in "choose-feel" w.story) "Sue chose to test the handle by feel first."
       (in "choose-load" w.story) "Sue chose to test the handle with a light load first."
       True "Sue has not chosen which handle test comes first."))
(defn material-answer [w]
 (cond (= (.get w.positions liv-cloth) bag) "Sue used Liv's wide practice cloth for the handle loop. The fold made a broad place to hold."
       (= (.get w.positions local-cloth) bag) "Sue used her own cloth strip for the handle loop."
       True "There is no cloth on the handle."))
(setv story-type
 (connected-story "Sue's Handle Has Room" road.id
  (str "Sue is taking a small bag to the bird hide on Leat Road. Its narrow handle presses into her hand even with a light load. Beni offers to carry it, but Sue wants to see whether she can make the grip wider first. Her needle case came from its shelf at home; she is willing to do the sewing herself. Beni asks whether she wants to test the handle by feel or try a light load first.")
  "Help Sue choose a handle test and decide whether to fit a loop, share the carry, or wait."
  {"fit-loop" #("a-loop-sue-can-hold" "Sue lifts the bag from the stool, holds it for a moment, and sets it down. The wider loop stays under her fingers. She decides when the test is finished and keeps the bag herself.")
   "carry-in-turns" #("a-carry-shared-in-turns" "Sue tells Beni when she wants him to take the bag. He waits for her answer before lifting it and gives it back at the next stop. The unchanged handle is no longer the only way the journey can happen.")
   "set-aside" #("a-fitting-for-later" "Sue leaves the handle unchanged and puts the small bag beside her at the stool. She will try a fitting later, when she has time to choose the material. Beni does not repair it without her.")}
  #((Beat "ask-sue" "ask-about-the-handle" sue.id
     "‘It holds the bag, but it presses in a narrow line,’ Sue says. Beni asks whether he should take it. ‘Not yet. I want to know what I can change, and I want to keep the choice of carrying it.’ She puts the bag on a separate tray so neither of them has to hold it while they talk. Beni agrees to help only as asked."
     "Sue wants to test a wider grip before deciding whether to share the carry." :pattern "ask ?thing about the handle")
    (Beat "ask-needle" "ask-about-needle-case" sue.id
     (+ "Sue's " (needle.attribute "hue" "spring-morning") " needle case belongs to her and came from its shelf at " (get home.fields "address") ". Beni asks before opening it. Sue says she will handle the needle herself, but he may hold a piece of cloth if she asks. He agrees and leaves the case closed until she needs it. The visitor remains on the public path; the family home is not opened for the test.")
     "Sue controls her own needle case and offers Beni a specific holding role." :after #("ask-sue") :pattern "ask ?thing about the needle case")
    (Beat "check-door" "check-the-home-mat" mat.id
     "The doormat belongs at Sue's home and stays on its floor. The tray fits at the side of the path, but catches the door when placed on the mat. Sue moves the bag off the mat and opens the door while Beni watches the public path. ‘If we need more room, the hide has a public stool,’ he says. Sue agrees to check it without spreading the sewing things across the entrance."
     "Sue keeps the home door and doormat clear while testing the bag at the side." :after #("ask-needle") :reveal #(#(tray road.id) #(bag road.id)) :pattern "check the home mat by ?thing")
    (Beat "choose-feel" "choose-to-feel" sue.id
     "Sue chooses to hold the empty handle first. She wants to find where it presses before adding a load. Beni keeps the tray still and asks her to say when she has enough information. They set aside the load-first test for this first round. Sue will not have to hold the bag longer simply to meet someone else's count."
     "Sue chooses to feel the empty handle before adding a load." :after #("check-door") :group "first-test" :pattern "choose to feel with ?thing")
    (Beat "choose-load" "choose-a-light-load" sue.id
     "Sue chooses to put one light practice item in the bag first. She wants to feel the handle under a small known load rather than guess from an empty bag. Beni agrees to keep his hands off until she asks. They set aside the empty-handle-first test for this first round and will stop when Sue says the grip is uncomfortable."
     "Sue chooses to test the handle with one light practice item first." :after #("check-door") :group "first-test" :pattern "choose a light load with ?thing")
    (Beat "feel-first" "feel-the-empty-handle" sue.id
     "Sue curls her fingers around the empty handle and lifts it just clear of the tray. She shows Beni the narrow place where it rests. ‘Here, across these fingers,’ she says. He asks if a broad piece of cloth might spread that line. Sue puts the bag down before answering. She wants to compare a folded strip, not have him sew one onto the bag yet."
     "Sue identifies the narrow pressure point on the empty handle." :after #("choose-feel") :pattern "feel the empty handle with ?thing")
    (Beat "load-first" "lift-the-light-load" sue.id
     "Sue puts one light practice item into the bag and lifts the handle just clear of the tray. The narrow edge presses across her fingers. She sets it down before Beni reaches for it. ‘That is the place,’ she says, pointing to the part she held. Beni asks if he may hold a cloth strip there while she tries again; Sue says they can test a fold without sewing it yet."
     "Sue identifies the same narrow pressure point with a light practice load." :after #("choose-load") :pattern "lift the light load with ?thing")
    (Beat "compare-grip" "compare-the-grip" sue.id
     "Sue folds her own spare cloth around a separate sample handle. The fold makes a wider place for her fingers. She lifts the light practice item briefly, then sets it down and compares the two holds. ‘The wider fold feels easier to find,’ she says. Beni asks whether that proves it will suit every bag. Sue shakes her head. It is a useful result for this handle and her hand; they still need to choose how to finish it."
     "Sue finds a folded strip easier to hold on the sample handle." :after #("check-door") :reveal #(#(local-cloth road.id) #(sample road.id)) :pattern "compare the grip with ?thing")
    (Beat "ask-salma" "ask-about-the-hide" salma.id
     (+ "Salma manages the public bird hide on " road.name ". She offers Sue the spare stool for a short fitting, leaving room for other visitors. The hide's route card stays on its hook, and its stool marker stays on its shelf. ‘Please keep the passage to the window clear,’ Salma says. Sue agrees to put the needle away whenever she needs to move and to clear the seat after the fitting.")
     "Salma offers the public stool for a short fitting while the passage and markers remain clear." :after #("compare-grip") :pattern "ask ?thing about the hide")
    (Beat "read-route" "read-hide-route" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " hide route card shows Spare Stool, Low Window, and Sighting Desk. It stays on its hook for visitors. Sue reads the path to the stool and asks Beni to carry the empty tray while she carries her bag. He accepts that specific help and gives the tray back at the stool. The card is a public guide, not a loan of Sue's personal things.")
     "The public route card identifies the stool and remains on its hook." :after #("ask-salma") :pattern "read ?thing")
    (Beat "check-stool" "check-the-stool" stool-marker.id
     "The stool marker belongs to the hide and stays on its shelf. Sue sits and holds the sample handle over her knees. Beni stands at the side where a visitor can still pass. Sue can reach her needle case without leaning into the window path. Salma asks them to keep loose cloth on the tray, not on the marker. Sue agrees and puts the needle back before standing again."
     "Sue can test at the public stool while leaving the route and marker available." :after #("read-route") :reveal #(#(sue.id stool.id) #(beni.id stool.id) #(needle.id stool.id) #(bag stool.id) #(local-cloth stool.id) #(sample stool.id)) :pattern "check the stool by ?thing")
    (Beat "check-window" "check-the-window" bell.id
     (+ "The " (bell.attribute "hue" "spring-morning") " desk bell belongs at Low Window and stays on its shelf. A visitor taps it once to get Salma's attention. Beni steps aside with the tray so the visitor can approach. Sue closes her needle case during the interruption. She says a fitting needs a pause point as well as a comfortable seat; neither the visitor nor the sewing should have to hurry.")
     "The window bell remains available and Sue can safely pause the fitting for a visitor." :after #("check-stool") :pattern "check the window by ?thing")
    (Beat "check-desk" "check-the-sighting-desk" desk-marker.id
     "The sighting desk marker belongs to the hide and remains on its shelf. Salma shows Sue where a visitor would write a sighting; it is not a sewing table. Sue keeps her case and bag at the stool instead. Beni asks if the desk could hold the spare cloth. Salma offers the separate tray for that purpose, leaving the desk and marker free for their own work."
     "The sighting desk remains available; the fitting uses a separate tray at the stool." :after #("check-stool") :pattern "check the sighting desk by ?thing")
    (Beat "ask-carry" "ask-about-sharing-the-carry" beni.id
     "Beni offers to carry the bag for part of the trip if Sue would rather leave the handle unchanged. Sue asks him to wait for her words before taking it and to give it back at the next stop. They practice with the empty bag: she says ‘please take it,’ he answers ‘I have it,’ and she lets go. The choice gives Sue help without changing her bag or lending him her needle case."
     "Beni offers a named carry turn without altering Sue's handle." :after #("compare-grip") :pattern "ask ?thing about sharing the carry")
    (Beat "choose-own-cloth" "fit-sues-strip" sue.id
     "Sue folds her own spare strip around the handle and asks Beni to hold its ends while she checks the width. She says where she wants it to sit, then takes the strip back before he moves his hands. The sample is broad enough for her fingers without covering the opening of the bag. She keeps the needle in her own case until she chooses to finish the loop."
     "Sue chooses her own cloth strip for a handle loop and tests its position." :after #("compare-grip" "check-stool") :group "loop-material" :reveal #(#(local-cloth bag)) :pattern "fit sues strip with ?thing")
    (Beat "discuss-carry" "discuss-the-carry" sue.id
     "Sue considers the wider loop, the shared carry, and leaving the handle as it is for a later fitting. Beni says a loop would let her carry the bag herself, while taking turns requires him to be there. Sue says waiting is also a choice if the material does not feel right. Salma reminds them the public stool must be cleared for others when they finish. Sue makes the decision for her own bag."
     "Sue can fit a loop, share carrying turns, or keep the handle unchanged for now." :after #("compare-grip" "check-stool") :pattern "discuss the carry with ?thing")
    (Beat "fit-loop" "finish-the-loop" sue.id
     "Sue asks Beni to hold the chosen cloth at the position she tested. She takes a needle from her own case and secures the fold while he keeps the bag still. After the last stitch she returns the needle to its case, lifts the bag, and checks the grip herself. She places the tray out of the way and clears the public stool. The choice of material and the length of the test remain hers."
     "Sue finishes and tests a soft handle loop using the cloth she chose." :after #("discuss-carry") :group "carry-result" :reveal #(#(loop bag) #(bag sue.id) #(needle.id sue.id)) :pattern "finish the loop with ?thing")
    (Beat "carry-in-turns" "share-the-carry" beni.id
     "Sue leaves the handle unchanged and asks Beni to carry the bag to the next stop. He says ‘I have it’ before she lets go, then waits for her to ask for it back. They repeat the exchange once without either pulling. Sue keeps her needle case closed and clears the tray from the public stool. The plan depends on a named person being there, not on assuming the handle has been changed."
     "Sue and Beni share carrying turns while the handle remains unchanged." :after #("discuss-carry" "ask-carry") :group "carry-result" :reveal #(#(bag beni.id) #(needle.id sue.id)) :pattern "share the carry with ?thing")
    (Beat "set-aside" "save-the-fitting" sue.id
     "Sue puts her spare strip and needle case away without sewing. She wants more time to decide whether a loop is the right change. Beni offers to carry the bag only if she asks; he does not fit anything while she is thinking. They clear the tray from the public stool, leaving the route card, window bell, and sighting marker in their usual places. Sue keeps the bag."
     "Sue keeps the handle unchanged and takes the materials for a later fitting." :after #("discuss-carry") :group "carry-result" :reveal #(#(bag sue.id) #(needle.id sue.id) #(local-cloth sue.id)) :pattern "save the fitting with ?thing"))
  :rooms [road.id home.id hide.id stool.id window.id desk.id] :closed [home.id] :cast {sue.id road.id beni.id road.id salma.id road.id}
  :props {needle.id road.id mat.id road.id stool-marker.id None bell.id None desk-marker.id None route.id None bag None local-cloth None loop None tray None sample None}
  :local {bag (Entity "item" "Sue's small bag" #("bag") "The narrow handle can be tested or left unchanged.") local-cloth (Entity "item" "Sue's spare cloth" #("sue cloth") "Sue's own strip can make a soft handle loop.") loop (Entity "feature" "the soft handle loop" #("handle loop") "A wider fold gives Sue more room for her fingers.") tray (Entity "feature" "the separate fitting tray" #("tray") "A tray keeps the fitting clear of the public route.") sample (Entity "feature" "the sample handle" #("sample") "A separate handle lets Sue test a fold before sewing.")}
  :fixtures [needle.id mat.id stool-marker.id bell.id desk-marker.id route.id bag local-cloth] :open-holders {bag "on" tray "on"}
  :aliases {sue.id #("sue") beni.id #("beni") salma.id #("salma") needle.id #("needle case") mat.id #("doormat") stool-marker.id #("stool marker") bell.id #("desk bell") desk-marker.id #("desk marker") route.id #("route card")}
  :answers {"what is sue's carry plan" result-answer "which handle test came first" choice-answer "what material is on the handle" material-answer "where is sue's bag" (fn [w] (at-item w bag)) "where is sue's needle case" (fn [w] (at-item w needle.id))}
  :village v))
(defclass SueHandle [story-type]
 (setv import-views {#("kingfisher-step-turn-cloth" "liv-practice-cloth") (ItemView liv-cloth
  (Entity "item" "Liv's spare practice cloth" #("spare cloth" "practice cloth") "A wide cloth strip with a small fold, given by Liv at Practice Step."))}
  beats (+ story-type.beats #((Beat "use-liv-cloth" "fit-livs-cloth" sue.id
   "You show Sue Liv's spare practice cloth, a wide strip with a small fold. Sue asks where it came from and you tell her Liv gave it to you at Practice Step. Sue folds it around the handle and tests the broad place with her fingers. ‘I can feel the fold without squeezing the narrow edge,’ she says. With your permission she keeps the strip on her bag for the fitting; her own spare stays on the tray."
   "Sue used Liv's carried cloth to make a broad handle fold, leaving her own strip available."
   :after #("compare-grip" "check-stool") :carry #(liv-cloth) :group "loop-material" :reveal #(#(liv-cloth bag)) :pattern "offer livs cloth to ?thing"))))
 (defn play-beat [self beat]
  (.play-beat (super) beat)
  (cond
   (= beat.id "use-liv-cloth") (setv self.fixtures (| self.fixtures #{liv-cloth}))
   (in beat.id #("carry-in-turns" "set-aside"))
    (do
     (when (= (.get self.positions liv-cloth) bag)
      (setv (get self.positions liv-cloth) "pack" self.fixtures (- self.fixtures #{liv-cloth}))
      (self.tell "Sue takes Liv's cloth off the handle and gives it back to you."))
     (when (= (.get self.positions local-cloth) bag)
      (setv (get self.positions local-cloth) sue.id)))))
 (defn measured? [self] (or (in "feel-first" self.story) (in "load-first" self.story)))
 (defn material? [self]
  (or (= (.get self.positions local-cloth) bag) (= (.get self.positions liv-cloth) bag)))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-grip") (not (self.measured?))) "Choose and finish a first handle test.")
   (when (and (= beat.id "fit-loop") (not (self.material?))) "Choose a cloth and test its position before sewing.")))
 (defn toward-beat [self id]
  (cond
   (and (= id "compare-grip") (not (self.measured?))) (self.toward-beat (if (in "choose-load" self.story) "load-first" "feel-first"))
   (and (= id "fit-loop") (not (self.material?))) (self.toward-beat (if (self.carried? liv-cloth) "use-liv-cloth" "choose-own-cloth"))
   True (.toward-beat (super) id))))
(setv story-type SueHandle entry-room road.id anchor-facts #("sue-hale-needle-case" "sue-hale" "beni-saab" "salma-saab" "kingfisher-31-leat-road-doormat" "kingfisher-bird-hide" "kingfisher-bird-hide-spare-stool-location-marker" "kingfisher-bird-hide-low-window-desk-bell" "kingfisher-bird-hide-sighting-desk-location-marker" "kingfisher-bird-hide-kit-route-card"))
(setv walkthroughs {"fit-loop" #("Ask Sue Hale about the handle." "Ask Sue Hale about the needle case." "Check the home mat by 31 Leat Road doormat." "Choose to feel with Sue Hale." "Feel the empty handle with Sue Hale." "Compare the grip with Sue Hale." "Ask Salma Saab about the hide." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Spare Stool." "Check the stool by Spare Stool location marker." "Fit sues strip with Sue Hale." "Discuss the carry with Sue Hale." "Finish the loop with Sue Hale.")
 "carry-in-turns" #("Ask Sue Hale about the handle." "Ask Sue Hale about the needle case." "Check the home mat by 31 Leat Road doormat." "Choose to feel with Sue Hale." "Feel the empty handle with Sue Hale." "Compare the grip with Sue Hale." "Ask Salma Saab about the hide." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Spare Stool." "Check the stool by Spare Stool location marker." "Discuss the carry with Sue Hale." "Ask Beni Saab about sharing the carry." "Share the carry with Beni Saab.")
 "set-aside" #("Ask Sue Hale about the handle." "Ask Sue Hale about the needle case." "Check the home mat by 31 Leat Road doormat." "Choose to feel with Sue Hale." "Feel the empty handle with Sue Hale." "Compare the grip with Sue Hale." "Ask Salma Saab about the hide." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Spare Stool." "Check the stool by Spare Stool location marker." "Discuss the carry with Sue Hale." "Save the fitting with Sue Hale.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
