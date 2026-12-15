"Pavel opens a staff vent only after Bea's drawing has a safe place."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) house (v.fact "northmere-greenhouse") road (v.one house.id "street") pavel (v.fact "pavel-cruz") bea (v.fact "bea-cruz") celia (v.fact "celia-cruz") vent (v.fact "northmere-greenhouse-side-vent") marker (v.fact "northmere-greenhouse-side-vent-location-marker") stand (v.fact "northmere-greenhouse-plant-stand") standmark (v.fact "northmere-greenhouse-plant-stand-location-marker") trayplace (v.fact "northmere-greenhouse-potting-tray") scoop (v.fact "northmere-greenhouse-potting-tray-sorting-scoop") bench (v.fact "northmere-greenhouse-seed-bench") brush (v.fact "northmere-greenhouse-seed-bench-bench-brush") key (v.fact "northmere-greenhouse-kit-bench-key") drawing "greenhouse-bea-drawing" ribbon "greenhouse-air-ribbon" test "greenhouse-test-strip" folder "greenhouse-drawing-folder" clip "greenhouse-paper-clip")
(assert (= (get house.fields "access") "staff")) (assert (house.allowed? "manage" pavel.id)) (assert (in pavel.id (house.targets "workers"))) (assert (in bea.id (pavel.targets "child"))) (assert (in bea.id (celia.targets "child"))) (assert (= (marker.one "owner") house.id)) (assert (marker.allowed? "shift" pavel.id)) (assert (not (marker.allowed? "take" bea.id)))
(setv glass "greenhouse-lane-window" sleeve "borrowed-rain-sleeve")
(defn first-answer [w] (cond (in "choose-guess" w.story) "Bea guesses what the air will do before Pavel tests it." (in "choose-watch" w.story) "Bea watches the air test before making a guess." True "Bea has not chosen how to begin the air test."))
(defn air-answer [w] (if (in "compare-air" w.story) "The separate strip moved when Pavel opened the vent and settled when he closed it; Bea's drawing stayed out of the test." "They have not yet compared the strip with the vent open and shut."))
(defn result-answer [w] (cond (= (.get w.positions folder) sleeve) "Pavel opens the vent after Bea puts her drawing in the folder and closes Lise's rain sleeve around it." (in "open-with-folder" w.story) "Pavel opens the vent after Bea places her drawing safely in a folder." (in "open-with-clip" w.story) "Pavel opens the vent after Bea chooses to hold her drawing on the separate board with a clip." (in "leave-closed" w.story) "Pavel leaves the vent shut for now and Bea keeps her drawing with her." True "Pavel and Bea have not chosen the final vent and drawing plan."))
(defn sleeve-answer [w]
 (cond (= (.get w.positions folder) sleeve) "Bea kept her drawing flat in the folder inside Lise's rain sleeve. The flap covers the opening on her walk."
       (= (.get w.positions sleeve) bea.id) "Bea has Lise's sleeve ready for the folder she tested."
       (in "test-rain-sleeve" w.story) "A few drops ran off the flap, and the scrap in the folder stayed dry."
       True "Bea has not tried a rain sleeve for her drawing."))
(setv story-type (connected-story "Air Around Bea's Drawing" road.id
 "Pavel wants to open the side vent at the staff Northmere Greenhouse. Bea has left her own drawing on a work surface inside and does not want it blown out of place. Celia suggests testing the air with a separate strip first. Pavel can handle the vent himself while Bea and the visitor stay on public Northmere Lane, then Bea can choose where her drawing goes before the vent is opened again."
 "Help Pavel test the vent and respect Bea's choice about her drawing."
 {"open-with-folder" #("air-with-the-drawing-in-a-folder" "Bea puts her drawing in a separate folder; Pavel opens the vent for his work.") "open-with-clip" #("air-with-the-drawing-held" "Bea chooses a separate clip to hold her drawing while Pavel opens the vent.") "leave-closed" #("the-vent-waits" "Pavel leaves the vent closed for now, and Bea keeps her drawing with her.")}
 #((Beat "ask-pavel" "ask-about-the-vent" pavel.id
    (+ "Pavel manages the staff-only greenhouse at " (get house.fields "address") ". He wants fresh air while he works and plans to open the Side Vent himself. The vent marker belongs to the greenhouse and stays inside. Bea has a drawing on a separate work surface, so he will ask what she wants done with it before changing the air. The visitor and Bea can watch through the clear glass from the public lane.")
    "Pavel wants to open the staff vent but will ask Bea about her drawing first." :pattern "ask ?thing about the vent")
   (Beat "ask-bea" "ask-about-the-drawing" bea.id
    "Bea says the drawing is hers and she has not finished it. She does not mind Pavel opening the vent if her paper can stay where she chooses, but she does not want someone to fold or move it without asking. Celia says a test strip could show the air without using Bea's drawing. Bea agrees to let Pavel handle the drawing only after she has chosen a safe place."
    "Bea owns the drawing and asks to choose before anyone moves or folds it." :after #("ask-pavel") :pattern "ask ?thing about the drawing")
   (Beat "ask-celia" "ask-about-the-test" celia.id
    "Celia offers a separate paper strip and a light ribbon for the air test. She says the strip is not Bea's drawing and can move without changing it. Bea asks whether they can first guess what the vent will do. Pavel says yes, or they can watch before guessing. Either way, he will open and close the vent from inside the staff greenhouse and report what happens."
    "Celia offers separate test material and leaves Bea's drawing out of the test." :after #("ask-bea") :pattern "ask ?thing about the test")
   (Beat "prepare-test" "prepare-the-air-test" pavel.id
    "Pavel goes into the staff greenhouse himself and sets a separate light strip near the Side Vent. Bea and Celia watch through the clear glass from public Northmere Lane with the visitor. The vent is shut at the start of the test. Pavel leaves Bea's drawing in its agreed spot, away from the moving strip, then returns outside to ask whether she wants to predict first or watch first."
    "Pavel sets a separate strip inside while the family watches from the public lane." :after #("ask-celia") :reveal #(#(pavel.id road.id) #(drawing house.id) #(test house.id) #(ribbon house.id)) :pattern "prepare the air test with ?thing")
   (Beat "choose-guess" "guess-before-the-test" bea.id
    "Bea chooses to guess first. She thinks the strip will lift when Pavel opens the vent. Celia says they will keep that guess separate from what they see. Pavel returns inside and holds the vent shut until Bea says she is ready, then opens it a little. Bea watches the strip rather than her drawing, which remains away from the test."
    "Bea predicts the separate strip will lift when the vent opens." :after #("prepare-test") :group "first-check" :pattern "guess before the test with ?thing")
   (Beat "choose-watch" "watch-before-guessing" bea.id
    "Bea chooses to watch before making a claim. Pavel returns inside and holds the vent shut until she says she is ready, then opens it a little. Celia asks her to describe the strip before saying what she expected. Bea watches the separate test material rather than moving her drawing. The vent is handled only by Pavel inside the staff greenhouse."
    "Bea chooses to observe the strip before making a claim." :after #("prepare-test") :group "first-check" :pattern "watch before guessing with ?thing")
   (Beat "observe-after-guess" "observe-after-the-guess" bea.id
    "After Bea's guess, the strip lifts while Pavel holds the vent open. He closes the vent and the strip settles. Bea says the observed movement matches her guess for this test. Celia asks if that proves the drawing would always move in every position. Bea says no: the drawing has not been used in the test, and its position matters. Pavel leaves the vent shut and comes back outside while they compare."
    "After predicting a lift, Bea observes the strip lift and settle." :after #("choose-guess") :pattern "observe after the guess with ?thing")
   (Beat "observe-before-claim" "observe-before-a-claim" bea.id
    "Before making a claim, Bea sees the strip lift while Pavel holds the vent open. He closes the vent and the strip settles. Bea describes both movements to Celia. Celia asks if that proves the drawing would always move in every position. Bea says no: the drawing has not been used in the test, and its position matters. Pavel leaves the vent shut and comes back outside while they compare."
    "Before making a claim, Bea observes the strip lift and settle." :after #("choose-watch") :pattern "observe before a claim with ?thing")
   (Beat "compare-air" "compare-the-air-test" bea.id
    "Bea says the separate strip lifted with the vent open and settled when Pavel shut it. The test gives a reason to protect her loose drawing, but does not say exactly how the drawing will move in every place. Pavel agrees to leave the vent shut while Bea chooses where her work should go. Celia keeps the ribbon and test strip separate from the drawing."
    "The strip movement suggests the drawing needs a chosen place before the vent opens." :after #("prepare-test") :pattern "compare the air test with ?thing")
   (Beat "check-marker" "ask-about-the-vent-marker" pavel.id
    "Pavel says the Side Vent location marker belongs to the staff greenhouse and stays at the vent. Bea asks if it can hold her drawing down. Pavel says it marks a place rather than serving as a paper weight, and he will not use it on her work. They have a separate clip and folder to consider. The marker remains inside where staff can find it."
    "The greenhouse vent marker stays in place and is not used on Bea's drawing." :after #("compare-air") :pattern "ask ?thing about the vent marker")
   (Beat "check-stand" "ask-about-the-plant-stand" pavel.id
    "Celia asks if the Plant Stand marker could hold the drawing flat. Pavel says that marker belongs at the staff stand, not on Bea's paper. He can move his work items for greenhouse tasks, but a personal drawing needs Bea's permission and a separate solution. Bea says she would rather keep the plant stand free for plants. Pavel leaves its marker inside."
    "The staff Plant Stand marker stays with its own work." :after #("compare-air") :pattern "ask ?thing about the plant stand")
   (Beat "check-scoop" "ask-about-the-potting-scoop" pavel.id
    "Bea asks whether the Potting Tray sorting scoop can keep the paper from moving. Pavel says the scoop belongs to the greenhouse and is used for potting, not as a weight on her drawing. He leaves it at the staff tray. Celia offers a separate clean clip instead. Bea says she wants to test that clip on scrap before it touches her paper."
    "The staff potting scoop stays in place; Bea can test a separate clip." :after #("compare-air") :pattern "ask ?thing about the potting scoop")
   (Beat "check-brush" "ask-about-the-seed-brush" pavel.id
    "Pavel explains that the Seed Bench brush belongs to the greenhouse and remains at the bench. Celia asks whether the brush might touch the drawing if it is left nearby. Pavel says he can keep his staff tools at their places and Bea's work on its separate surface. Bea asks not to have the drawing moved until she has chosen a folder or clip. Pavel agrees."
    "The seed brush stays at the staff bench and Bea chooses before her drawing moves." :after #("compare-air") :pattern "ask ?thing about the seed brush")
   (Beat "check-key" "ask-about-the-bench-key" pavel.id
    "Bea asks if she should take the greenhouse bench key to fetch her drawing. Pavel says the key belongs to the staff greenhouse and stays for his work. She can choose a place from outside, and he will bring her drawing to her if she asks. Celia stays with Bea on the public lane. The visitor does not enter the staff greenhouse or take its key."
    "Pavel keeps the staff key and will move Bea's drawing only at her request." :after #("compare-air") :pattern "ask ?thing about the bench key")
   (Beat "test-folder" "test-the-separate-folder" bea.id
    "Bea asks to try a folder with the separate test strip, not her drawing. Celia puts the strip inside and closes the folder without folding the paper. Bea checks that the strip stays in place when the folder is carried. She says the drawing could rest there if she chooses, but she has not yet asked Pavel to move it. The vent remains shut."
    "Bea tests the folder with the separate strip without folding her drawing." :after #("check-marker" "check-scoop") :reveal #(#(folder road.id) #(test folder)) :pattern "test the separate folder with ?thing")
   (Beat "test-clip" "test-the-separate-clip" bea.id
    "Bea asks Celia to try a separate clean clip on a scrap edge. The scrap stays on the board and the clip can come off without tearing it. Bea says her drawing is still hers to decide about: a successful scrap test does not mean the clip must go on the drawing. Pavel keeps the vent shut while she considers the folder, the clip, or waiting."
    "Bea tests a separate clip on scrap without touching her drawing." :after #("check-marker" "check-scoop") :reveal #(#(clip road.id)) :pattern "test the separate clip with ?thing")
   (Beat "prepare-wait" "prepare-to-leave-the-vent" pavel.id
    "Pavel says he can leave the vent shut for this short work period and open it later after Bea has taken her drawing. He asks her if she wants the drawing brought outside now. Bea says yes and holds out her hand. Pavel brings it through the staff door and gives it to her; he does not fold it or hand her the greenhouse key. The visitor remains on the public lane."
    "Pavel offers to leave the vent shut and returns Bea's drawing to her hand." :after #("check-marker" "check-key") :reveal #(#(drawing bea.id)) :pattern "prepare to leave the vent with ?thing")
   (Beat "discuss-vent" "discuss-the-vent-plan" pavel.id
    "Pavel offers three plans: Bea can put her drawing in the tested folder, choose the tested clip, or take it back while he leaves the vent shut for now. Bea says she wants to choose the handling, not merely hear that the drawing is safe. Celia agrees to hold the folder or clip only as Bea asks. Pavel keeps the staff vent and tools under his own care."
    "Bea chooses a folder, a clip, or a return while the vent stays shut." :after #("check-marker" "check-stand" "check-brush" "check-key") :pattern "discuss the vent plan with ?thing")
   (Beat "open-with-folder" "open-the-vent-after-folder" pavel.id
    "If the drawing is still inside, Bea asks Pavel to bring it out and give it directly to her. She places it in the tested folder without folding it. Celia holds the folder while Bea checks the edge, then gives it back to her. Pavel returns inside and opens the Side Vent for his work. The drawing is safely with Bea, the separate strip may move, and the public lane and staff door remain clear."
    "Bea keeps her drawing in the tested folder while Pavel opens the vent." :after #("discuss-vent" "test-folder") :group "finish" :reveal #(#(drawing folder) #(folder bea.id) #(pavel.id house.id)) :pattern "open the vent after folder with ?thing")
   (Beat "open-with-clip" "open-the-vent-after-clip" pavel.id
    "Bea chooses the separate tested clip. If she already has her drawing outside, she gives it back to Pavel for this plan. She asks him to place the clip on the edge she indicates. He checks that the drawing stays on its work surface without folding, then opens the Side Vent. Bea watches through the clear glass; the drawing remains held while the test strip lifts. Pavel leaves the greenhouse marker at the vent and will return the drawing when Bea asks."
    "The drawing stays held by Bea's chosen clip while Pavel opens the vent." :after #("discuss-vent" "test-clip") :group "finish" :reveal #(#(drawing house.id) #(clip drawing) #(pavel.id house.id)) :pattern "open the vent after clip with ?thing")
   (Beat "leave-closed" "leave-the-vent-shut" pavel.id
    "Bea keeps her drawing in her hand on the public lane. Pavel leaves the Side Vent shut for this short work period and says he will open it later after checking his work space. Celia thanks Bea for saying what handling she wanted. The separate test strip and greenhouse equipment stay with Pavel's work, and the drawing has not been folded or clipped."
    "Pavel leaves the vent shut for now and Bea keeps her drawing." :after #("discuss-vent" "prepare-wait") :group "finish" :reveal #(#(drawing bea.id) #(pavel.id house.id)) :pattern "leave the vent shut with ?thing"))
 :rooms [road.id house.id vent.id stand.id trayplace.id bench.id] :closed [house.id vent.id stand.id trayplace.id bench.id] :cast {pavel.id road.id bea.id road.id celia.id road.id} :props {marker.id None standmark.id None scoop.id None brush.id None key.id None drawing None ribbon None test None folder None clip None glass road.id}
 :local {glass (Entity "feature" "the greenhouse glass" #("glass") "Through the glass you can see the Side Vent.")
         drawing (Entity "item" "Bea's unfinished drawing" #("drawing") "Bea's own paper drawing, which she decides how to handle.") ribbon (Entity "item" "the separate air ribbon" #("air ribbon") "A light ribbon for the air test, separate from Bea's drawing.") test (Entity "item" "the separate test strip" #("test strip") "A light scrap for observing the vent and testing a folder.") folder (Entity "feature" "the separate paper folder" #("folder") "A folder that can hold Bea's drawing without folding it.") clip (Entity "item" "the separate clean clip" #("paper clip") "A clean clip tested on scrap before Bea chooses whether to use it.")}
 :fixtures [marker.id standmark.id scoop.id brush.id key.id drawing test clip glass] :open-holders {folder "in" drawing "on"} :aliases {pavel.id #("pavel") bea.id #("bea") celia.id #("celia")}
 :answers {"what did bea do before the air test" first-answer "what did the air test show" air-answer "what happened to the vent and drawing" result-answer "where is beas drawing" (fn [w] (at-item w drawing)) "where is the separate clip" (fn [w] (at-item w clip))} :village v))
(defclass GreenhouseAir [story-type]
 (setv import-views {#("maplefold-shelter-rain" "lise-rain-sleeve")
                     (ItemView sleeve (Entity "item" "Lise's rain sleeve" #("rain sleeve" "spare sleeve")
                       "A flat sleeve from Elm Turn Shelter with a flap over the opening."))}
       open-holders (| story-type.open-holders {sleeve "in"})
       answers (| story-type.answers {"how did lise's sleeve help" sleeve-answer})
       beats (+ story-type.beats
         #((Beat "test-rain-sleeve" "try-rain-sleeve-on-folder" bea.id
             "Bea borrows your sleeve for the test. The folder with Celia's scrap slides inside without bending. Bea closes the flap over the opening and tips a few drops from the edge of her cup. The drops run down the outside. She takes out the folder and checks the scrap with Celia. It is dry. Bea hands the empty sleeve back and keeps the drawing away from the drops."
             "Bea checked that the folder fit under Lise's flap and the scrap stayed dry."
             :after #("test-folder") :carry #(sleeve) :pattern "try the rain sleeve with ?thing")
           (Beat "give-rain-sleeve" "pass-tested-rain-sleeve" bea.id
             "Bea asks to keep the sleeve for the walk. Celia opens the flap so Bea can put the folder inside once the drawing is ready. The visitor gives Bea the empty sleeve. Pavel asks her to check the drawing first and tells her he will wait at the vent."
             "Bea took the tested sleeve to carry her folder along the lane."
             :after #("test-rain-sleeve") :carry #(sleeve)
             :reveal #(#(sleeve bea.id)) :pattern "give the tested sleeve to ?thing"))))

 (defn play-beat [self beat]
  (when (and (= beat.id "open-with-folder") (= (.get self.positions sleeve) bea.id))
   (setv beat (beat._replace
     :reply "Pavel brings the drawing to Bea and lets her check its corners. She puts it flat in the folder, slides the folder into Lise's sleeve, and closes the flap. Celia holds the sleeve while Bea checks that the opening is covered, then Bea takes it for the walk along the lane. Pavel goes inside and opens the vent. The strip can lift while Bea carries the drawing under the folded cover."
     :reason "Bea put her drawing in the folder inside Lise's tested sleeve, then Pavel opened the vent."
     :reveal #(#(drawing folder) #(folder sleeve) #(pavel.id house.id)))))
  (.play-beat (super) beat))
 (defn description [self item]
  (if (= item glass)
   (cond
    (or (in "open-with-folder" self.story) (in "open-with-clip" self.story))
     "Through the glass you can see the Side Vent open and the test strip lifting in the air."
    (in "prepare-test" self.story)
     "Through the glass you can see the Side Vent shut and the separate test strip resting beside it."
    True "Through the glass you can see that the Side Vent is shut.")
   (.description (super) item)))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "compare-air") (not (or (in "observe-after-guess" self.story) (in "observe-before-claim" self.story)))) "Watch the separate strip with the vent open and shut before comparing.")))
 (defn toward-beat [self id] (if (and (= id "compare-air") (not (or (in "observe-after-guess" self.story) (in "observe-before-claim" self.story)))) (self.toward-beat (if (in "choose-watch" self.story) "observe-before-claim" "observe-after-guess")) (.toward-beat (super) id))))
(setv story-type GreenhouseAir entry-room road.id anchor-facts #("northmere-greenhouse" "pavel-cruz" "bea-cruz" "celia-cruz" "northmere-greenhouse-side-vent-location-marker" "northmere-greenhouse-plant-stand-location-marker" "northmere-greenhouse-potting-tray-sorting-scoop" "northmere-greenhouse-seed-bench-bench-brush" "northmere-greenhouse-kit-bench-key"))
(setv walkthroughs {"open-with-folder" #("Ask Pavel Cruz about the vent." "Ask Bea Cruz about the drawing." "Ask Celia Cruz about the test." "Prepare the air test with Pavel Cruz." "Guess before the test with Bea Cruz." "Observe after the guess with Bea Cruz." "Compare the air test with Bea Cruz." "Ask Pavel Cruz about the vent marker." "Ask Pavel Cruz about the plant stand." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the vent plan with Pavel Cruz." "Ask Pavel Cruz about the potting scoop." "Test the separate folder with Bea Cruz." "Open the vent after folder with Pavel Cruz.")
 "open-with-clip" #("Ask Pavel Cruz about the vent." "Ask Bea Cruz about the drawing." "Ask Celia Cruz about the test." "Prepare the air test with Pavel Cruz." "Guess before the test with Bea Cruz." "Observe after the guess with Bea Cruz." "Compare the air test with Bea Cruz." "Ask Pavel Cruz about the vent marker." "Ask Pavel Cruz about the plant stand." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the vent plan with Pavel Cruz." "Ask Pavel Cruz about the potting scoop." "Test the separate clip with Bea Cruz." "Open the vent after clip with Pavel Cruz.")
 "leave-closed" #("Ask Pavel Cruz about the vent." "Ask Bea Cruz about the drawing." "Ask Celia Cruz about the test." "Prepare the air test with Pavel Cruz." "Guess before the test with Bea Cruz." "Observe after the guess with Bea Cruz." "Compare the air test with Bea Cruz." "Ask Pavel Cruz about the vent marker." "Ask Pavel Cruz about the plant stand." "Ask Pavel Cruz about the seed brush." "Ask Pavel Cruz about the bench key." "Discuss the vent plan with Pavel Cruz." "Prepare to leave the vent with Pavel Cruz." "Leave the vent shut with Pavel Cruz.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
