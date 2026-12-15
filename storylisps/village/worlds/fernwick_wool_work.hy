"Wool's choice to eat changes how the family handles its paper work."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.rules [RuleError])
(setv v (Village) wool (v.fact "fernwick-wool") bowl (v.fact "fernwick-wool-hay-bowl") beth (v.fact "beth-knox") miles (v.fact "miles-knox") ewan (v.fact "ewan-knox") home (v.one wool.id "home") road (v.one home.id "street") hutch "wool-work-hutch" feed "wool-work-feed" hay "wool-work-hay" work "wool-work-place" cloth "wool-work-cloth" scraps "wool-work-scraps" tray "wool-work-tray" boundary "wool-work-boundary" practice "wool-work-practice" air-sheet "wool-work-air-sheet" air-place "wool-work-air-place" moved "wool-work-moved" board "wool-work-board" sheet "wool-work-sheet" sleeve "wool-work-sleeve" sample "wool-work-sample" fold-place "wool-work-fold-place" fold-note "wool-work-fold-note" sleeve-note "wool-work-sleeve-note")
(assert (= "guinea" (get wool.fields "species")))
(assert (= beth.id (wool.one "owner")))
(assert (= home.id (wool.one "home")))
(assert (= beth.id (bowl.one "owner")))
(assert (= home.id (bowl.one "kept-at")))
(assert (bowl.allowed? "shift" beth.id))
(assert (not (bowl.allowed? "take" ewan.id)))
(assert (= "family" (get home.fields "access")))
(assert (in ewan.id (beth.targets "child")))
(assert (in miles.id (beth.targets "housemate")))
(defn wool-answer [w] (cond (= (.get w.positions wool.id) feed) "Wool is beside its hay bowl on the feeding mat; its hutch remains open." (= (.get w.positions wool.id) hutch) "Wool is in its open hutch inside the family home." True "Wool is inside the family home before the visit."))
(defn test-answer [w] (cond (in "clear-test" w.story) "The practice paper moved toward the marked boundary when Miles lifted the sheet; it has been cleared." (in "test-air" w.story) "The practice paper moved to the marked boundary and remains there to inspect." True "The separate paper movement has not yet been tested."))
(defn work-answer [w] (cond (in "finish-fold" w.story) "Beth folded the cloth around the actual scraps and put it in the separate tray; Wool remains beside its bowl." (in "finish-sleeve" w.story) "The scraps remain on the work cloth; Ewan made and tested a paper sleeve away from Wool." (in "carry-fold" w.story) "The folded cloth and scraps are in the tray; the final check remains." (in "fold-cloth" w.story) "The cloth is folded around the scraps but has not yet been moved to the tray." (in "test-sleeve" w.story) "The practice square fits the sleeve; the scraps remain on the work cloth." (in "make-sleeve" w.story) "Ewan made the sleeve, but has not yet tested it with the practice square." (in "choose-fold" w.story) "Beth chose a quiet fold; the cloth and scraps have not yet been moved." (in "choose-sleeve" w.story) "Beth chose to leave the cloth for later and make a sleeve now." True "Beth has not yet chosen how to continue the paper work."))
(setv base (connected-story "Wool Comes to the Bowl" road.id
 "Beth has loose paper scraps on a work cloth at her family home. She planned to lift the cloth, but a separate paper test shows that a quick lift can move light paper toward Wool's feeding area. Wool then chooses to leave its hutch and eat. Beth can fold the actual cloth quietly into a tray or leave it for later and make a useful paper sleeve away from the bowl."
 "Observe Wool's own move and the paper test, then choose what the people will do while the animal eats."
 {"finish-fold" #("finish-fold" "Beth quietly folds the work cloth around the scraps and moves it to a tray.") "finish-sleeve" #("finish-sleeve" "The cloth waits while Ewan makes and tests a paper sleeve away from Wool.")}
 #(
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth owns Wool and lives with Miles and their child Ewan at 27 Bracken Hill. The family has been doing paper work, leaving small scraps on a cloth. Beth planned to lift the cloth and clear them away. ‘Wool can stay in the hutch or come to its hay,’ she says. ‘We should make our plan fit what it actually does rather than move it for our work.’"
 "Beth plans to clear paper while letting Wool choose where to be." :pattern "ask ?thing about wool")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says a quick lift might move the light scraps toward the feeding place. He offers a separate clean practice square to check the air from a small sheet before anyone lifts the actual work cloth. Miles agrees to make only a gentle test and keep the square away from Wool. Beth asks Ewan to notice the paper, not guess what the animal is thinking."
 "Ewan proposes a separate paper movement test." :after #("ask-beth") :pattern "ask ?thing about the scraps")
 (Beat "ask-miles" "ask-miles" miles.id
 "Miles says he can help with the paper without touching Wool or its bowl. If the actual cloth should wait, he and Ewan can use a clean board at the other end of the room to make a paper sleeve for later work. Beth says a quiet fold into a tray might also collect the scraps. They will choose after the test and after watching Wool."
 "Miles offers a separate quiet task if the cloth cannot be lifted as planned." :after #("ask-ewan") :pattern "ask ?thing about the work")
 (Beat "invite" "invite" beth.id
 "Beth invites the visitor inside the family home for this one visit with her, Miles and Ewan. The invitation ends when the visitor leaves. Wool's own hay bowl belongs to Beth and is normally kept at the home; she may move or lend it, but Ewan may not take it. Beth will keep the bowl available and the hutch route open throughout the visit."
 "Beth permits one visit and keeps control of Wool's bowl." :after #("ask-miles") :pattern "ask ?thing for a visit" :reveal #(#(beth.id home.id) #(miles.id home.id) #(ewan.id home.id)))
 (Beat "set-room" "set-room" beth.id
 "Inside, Beth points to Wool resting in its open hutch. Its usual hay is in its own bowl on the feeding mat. The work cloth and its actual paper scraps are at a separate work place; a marked boundary lies between that place and the feeding area. Miles sets a clean board farther away. Ewan can see both the hutch route and the work without reaching toward Wool."
 "Wool rests in the hutch; hay and the separate paper work are available." :after #("invite") :pattern "set the room with ?thing" :reveal #(#(hutch home.id) #(feed home.id) #(wool.id hutch) #(bowl.id feed) #(hay bowl.id) #(work home.id) #(cloth work) #(scraps cloth) #(tray home.id) #(boundary home.id) #(practice work) #(air-sheet work) #(air-place work) #(board home.id) #(sheet board) #(sample board)))
 (Beat "check-path" "check-path" ewan.id
 "Ewan checks the open route between Wool's hutch and hay bowl without reaching into either. The bowl sits on the feeding mat, and the work cloth stays outside that route. Beth says she will not close the hutch or use food to pull Wool into a position for the visitor. The clean board and paper for the other task are at the far end of the room."
 "Wool can move between its hutch and bowl without crossing the work cloth." :after #("set-room") :pattern "check the feeding path with ?thing")
 (Beat "test-air" "test-air" miles.id
 "Miles gently lifts a separate small sheet at the work place while Ewan watches the clean practice square. The square moves across the table to the marked boundary toward the feeding area. The actual scraps remain on their cloth; Wool remains in the hutch. Miles leaves the moved square at the boundary so Ewan can inspect what happened before anyone clears it."
 "The separate practice square moved to the feeding-area boundary." :after #("check-path") :pattern "test the paper movement with ?thing" :reveal #(#(practice boundary) #(air-sheet air-place) #(moved boundary)))
 (Beat "clear-test" "clear-test" ewan.id
 "Miles lowers the test sheet, and Ewan returns the separate practice square from the boundary to the clean board away from Wool. He says the quick lift moved that light paper in this test. Beth agrees it is a reason to change the plan for lifting the actual cloth near the feeding place, not a measurement of where every scrap would go. The actual scraps remain on their cloth."
 "The moved practice square is cleared; the actual scraps remain on the cloth." :after #("test-air") :pattern "clear the practice square with ?thing" :reveal #(#(practice board) #(air-sheet work)))
 (Beat "watch-wool" "watch-wool" ewan.id
 "While the group waits quietly, Wool walks out of its open hutch to its own hay bowl and begins eating beside it. Beth does not carry or call it into place. Ewan points without reaching toward it. Miles says the bowl and hutch must stay available, so the planned quick lift of the nearby work cloth can wait while they choose another way to continue."
 "Wool chose to come to its bowl and began eating." :after #("clear-test") :pattern "watch wool choose with ?thing" :reveal #(#(wool.id feed)))
 (Beat "compare" "compare" beth.id
 "Beth compares what the group actually saw. The separate paper moved toward the feeding boundary during the quick-lift test, and Wool is now eating beside its bowl. She can gather the actual cloth slowly around its scraps and carry the fold to a separate tray, or leave the cloth untouched and make a paper sleeve on the far clean board. Both plans leave the animal and its food where they are."
 "Beth can quietly gather the cloth or leave it and make a sleeve." :after #("watch-wool") :pattern "compare the quiet plans with ?thing")
 (Beat "check-fold" "check-fold" miles.id
 "Miles points to the clean tray at the side of the room. Beth can bring the cloth edges together around the actual scraps before lifting, keeping the opening away from the feeding mat. Ewan asks to watch the scraps before the cloth leaves the table. Beth agrees to leave the folded bundle in view for a separate check before carrying it."
 "A quiet fold could contain the scraps before the cloth is carried." :after #("compare") :pattern "check the fold plan with ?thing")
 (Beat "check-sleeve" "check-sleeve" ewan.id
 "Ewan points to the clean board and a separate sheet at the far end of the room. He can fold that sheet into a sleeve and try a clean practice square inside it while the work cloth stays untouched. Miles says the sleeve would be useful for later paper, but making it does not mean the scraps have already been collected. Wool remains by the bowl."
 "The far board can be used for a sleeve while the scraps remain waiting." :after #("check-fold") :pattern "check the sleeve plan with ?thing")
 (Beat "discuss" "discuss" beth.id
 "Beth asks Miles and Ewan which task they want now. A quiet fold would collect the actual scraps and move the cloth to the tray, but needs careful hands. Making the sleeve would leave the scraps where they are and complete a different preparation away from the feeding place. Wool is free to keep eating or return to its hutch in either plan; neither asks the visitor to take the bowl."
 "The family can collect the scraps quietly or make the sleeve first." :after #("check-sleeve") :pattern "discuss the quiet work with ?thing")
 (Beat "choose-fold" "choose-fold" beth.id
 "Beth chooses to fold the work cloth around the scraps. Miles places the separate tray ready at the far work side. Ewan watches Wool eating and keeps the hutch route clear. The actual scraps and cloth have not yet moved; the family will check the fold before carrying it."
 "The quiet fold is chosen; the actual cloth is still open." :after #("discuss") :group "choice" :pattern "choose the quiet fold with ?thing")
 (Beat "fold-cloth" "fold-cloth" beth.id
 "Beth slowly brings the actual cloth edges together around the paper scraps without a quick lift. Ewan can see the scraps inside the fold and confirms that none crossed the marked boundary during this movement. She leaves the folded cloth at the work place for inspection. Wool continues eating at the bowl; the tray is still empty."
 "The actual scraps are inside the folded cloth; it has not yet been carried." :after #("choose-fold") :pattern "fold the work cloth with ?thing" :reveal #(#(fold-place work) #(cloth fold-place)))
 (Beat "carry-fold" "carry-fold" miles.id
 "Miles supports the folded cloth from below and carries it to the separate tray at the far work side. The scraps stay inside the folded cloth. Beth checks the marked boundary and the open hutch route; Ewan sees Wool still beside its bowl. The folded bundle remains in the tray for the final check."
 "The folded cloth and scraps are in the separate tray." :after #("fold-cloth") :pattern "carry the folded cloth with ?thing" :reveal #(#(fold-place tray)))
 (Beat "finish-fold" "finish-fold" ewan.id
 "Ewan points to the folded cloth in the tray and to Wool beside its bowl. Beth confirms that the actual scraps moved with the cloth, not across the feeding boundary. Miles leaves a QUIET FOLD note by the tray. The family has collected this paper without needing Wool to leave; its hutch and hay remain available."
 "The scraps are gathered in the tray while Wool stays by its bowl." :after #("carry-fold") :group "ending" :pattern "finish the quiet fold with ?thing" :reveal #(#(fold-note tray)))
 (Beat "choose-sleeve" "choose-sleeve" beth.id
 "Beth chooses to leave the work cloth and scraps undisturbed for now. Ewan and Miles go to the clean board at the far end of the room. The separate sheet is still flat, and no sleeve has been made yet. Wool remains beside its bowl with the hutch route open."
 "The cloth waits; the sleeve has not yet been made." :after #("discuss") :group "choice" :pattern "choose the sleeve work with ?thing")
 (Beat "make-sleeve" "make-sleeve" ewan.id
 "Ewan folds the separate clean sheet on the far board into a simple paper sleeve. Miles holds one edge, and Ewan leaves an opening large enough to try the clean practice square. The actual scraps remain on the original work cloth. Wool continues eating beside its bowl. Ewan leaves the new sleeve on the board for inspection before the fit test."
 "The sleeve is made on the far board; its fit remains to be tested." :after #("choose-sleeve") :pattern "make the paper sleeve with ?thing" :reveal #(#(sleeve board) #(sheet sleeve)))
 (Beat "test-sleeve" "test-sleeve" ewan.id
 "Ewan slides the separate clean practice square into the new sleeve without folding the square. Miles checks that one edge remains easy to find. They leave the actual square in the sleeve for the group to inspect. The scraps are still on the work cloth; this useful preparation is not a claim that cleaning has happened."
 "The practice square fits inside the new sleeve." :after #("make-sleeve") :pattern "test the paper sleeve with ?thing" :reveal #(#(sample sleeve)))
 (Beat "finish-sleeve" "finish-sleeve" miles.id
 "Miles checks the practice square inside the sleeve and leaves both on the far board. Beth leaves the actual scraps on the work cloth for later, with Wool still eating beside its bowl. Ewan writes SLEEVE TESTED, CLOTH WAITS on a separate note. The sleeve is ready for later paper; the family has not called the scraps collected."
 "The tested sleeve is on the far board and the actual cloth waits." :after #("test-sleeve") :group "ending" :pattern "finish the sleeve work with ?thing" :reveal #(#(sleeve-note board)))
 (Beat "ask-bowl" "ask-bowl" beth.id
 "Beth identifies Wool's hay bowl as her own, kept at the family home and used for Wool. She may move or lend it; Ewan may not take it without her agreement. The hay and bowl remain available during both work plans. Neither plan depends on moving Wool or using its food to make it perform."
 "Beth keeps Wool's bowl and hay available." :after #("set-room") :pattern "ask ?thing about the bowl")
 (Beat "ask-test" "ask-test" ewan.id
 "Ewan recalls the separate test: a gentle lift of the small sheet moved the clean practice square toward the marked feeding boundary. He then returned that square to the far board. The actual scraps were not lifted during the test. Beth says the observation helps them plan without claiming every scrap would travel to the same place."
 "The moved practice square was separate from the actual scraps." :after #("clear-test") :pattern "ask ?thing about the paper test")
 (Beat "ask-choice" "ask-choice" miles.id
 "Miles recalls the two plans: fold and carry the actual cloth with its scraps, or leave it waiting while making and testing a separate paper sleeve. Both were designed after Wool came to eat and both leave its hutch route open. A completed sleeve is useful work, but it does not count as collected scraps."
 "The two plans change the people's work, not Wool's freedom to move." :after #("discuss") :pattern "ask ?thing about the two plans")
 ) :rooms [road.id home.id] :cast {beth.id road.id miles.id road.id ewan.id road.id} :props {wool.id home.id bowl.id home.id hutch None feed None hay None work None cloth None scraps None tray None boundary None practice None air-sheet None air-place None moved None board None sheet None sleeve None sample None fold-place None fold-note None sleeve-note None}
 :local {hutch (Entity "feature" "Wool's open hutch" #("open hutch" "hutch") "Wool's resting hutch remains open.") feed (Entity "feature" "Wool's feeding mat" #("feeding mat") "The mat for Wool's own hay bowl.") hay (Entity "item" "Wool's usual hay" #("usual hay") "Hay available in Wool's bowl.") work (Entity "feature" "paper work place" #("work place") "The place for the cloth and actual paper scraps.") cloth (Entity "feature" "paper work cloth" #("work cloth") "The cloth carrying the actual paper scraps.") scraps (Entity "item" "actual paper scraps" #("paper scraps" "scraps") "The scraps left from the family's paper work.") tray (Entity "feature" "quiet work tray" #("work tray") "A separate tray for the folded cloth.") boundary (Entity "feature" "feeding boundary" #("boundary") "The marked boundary toward Wool's feeding area.") practice (Entity "item" "movement practice square" #("movement square") "The separate clean square used for the paper movement test.") air-sheet (Entity "feature" "movement test sheet" #("test sheet") "The separate sheet Miles lifts for the paper movement test.") air-place (Entity "feature" "raised sheet place" #("raised place") "The raised position of the test sheet during the check.") moved (Entity "item" "paper movement note" #("movement note") "The practice square moved to the boundary during a gentle lift.") board (Entity "feature" "far clean board" #("clean board") "A separate clean work board away from the feeding mat.") sheet (Entity "feature" "separate sleeve paper" #("sleeve paper") "The separate sheet Ewan can fold into a sleeve.") sleeve (Entity "feature" "new paper sleeve" #("paper sleeve" "sleeve") "A sleeve made from the separate clean sheet.") sample (Entity "item" "sleeve practice square" #("sleeve square") "A separate clean square for testing the paper sleeve.") fold-place (Entity "feature" "folded cloth position" #("folded place") "The folded position holds the work cloth around its actual scraps.") fold-note (Entity "item" "quiet fold note" #("fold note") "QUIET FOLD: the work cloth and scraps went to the separate tray.") sleeve-note (Entity "item" "sleeve work note" #("sleeve note") "SLEEVE TESTED, CLOTH WAITS.")}
 :fixtures [wool.id bowl.id hutch feed hay work cloth scraps tray boundary practice air-sheet air-place moved board sheet sleeve sample fold-place fold-note sleeve-note] :open-holders {hutch "in" feed "on" bowl.id "in" work "on" cloth "on" tray "in" boundary "on" air-place "on" board "on" sleeve "in" fold-place "on"} :aliases {beth.id #("beth") miles.id #("miles") ewan.id #("ewan") wool.id #("wool") bowl.id #("hay bowl")} :answers {"wool" wool-answer "test" test-answer "work" work-answer "where is the folded place" (fn [w] (at-item w fold-place)) "where is the cloth" (fn [w] (at-item w cloth)) "where are the scraps" (fn [w] (at-item w scraps))} :village v))
(defclass WoolWork [base]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invite" self.story))) (raise (RuleError "This is a family home. Ask Beth before entering.")))
  (when (and (= room home.id) (in home.id self.visited)) (raise (RuleError "The visit ended when you left. Ask Beth for a new invitation another day.")))
  (.before-travel (super) room)))
(setv story-type WoolWork entry-room road.id anchor-facts #("fernwick-wool" "fernwick-wool-hay-bowl" "fernwick-27-bracken-hill" "bracken-hill" "beth-knox" "miles-knox" "ewan-knox"))
(setv common #("ask beth about wool" "ask ewan about the scraps" "ask miles about the work" "ask beth for a visit" "go to 27 bracken hill" "set the room with beth" "check the feeding path with ewan" "test the paper movement with miles" "clear the practice square with ewan" "watch wool choose with ewan" "compare the quiet plans with beth" "check the fold plan with miles" "check the sleeve plan with ewan" "discuss the quiet work with beth"))
(setv walkthroughs {"finish-fold" (+ common #("choose the quiet fold with beth" "fold the work cloth with beth" "carry the folded cloth with miles" "finish the quiet fold with ewan")) "finish-sleeve" (+ common #("choose the sleeve work with beth" "make the paper sleeve with ewan" "test the paper sleeve with ewan" "finish the sleeve work with miles"))})
(setv optional-walkthroughs {"finish-sleeve" (+ common #("ask beth about the bowl" "ask ewan about the paper test" "ask miles about the two plans" "choose the sleeve work with beth" "make the paper sleeve with ewan" "test the paper sleeve with ewan" "finish the sleeve work with miles"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
