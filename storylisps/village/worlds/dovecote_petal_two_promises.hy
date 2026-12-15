"One Petal and Two Promises"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) place (v.fact "stone-arch-florist-petal-tray") shop (v.one place.id "building") road (v.one shop.id "street") em (v.one shop.id "stewards") nell (v.fact "nell-reed") jo (v.fact "jo-reed") scoop (v.fact "stone-arch-florist-petal-tray-sorting-scoop") source "petal-promise-source" petal "petal-promise-original" paper "petal-promise-test-paper" test-place "petal-promise-test-place" dish "petal-promise-test-dish" sheet "petal-promise-drawing" em-env "petal-promise-em-envelope" nell-env "petal-promise-nell-envelope")
(assert (= "public" (get place.fields "access")))
(assert (= "public" (get shop.fields "access")))
(assert (shop.allowed? "manage" em.id))
(assert (scoop.allowed? "shift" em.id))
(assert (= place.id (get (v.initial-placement scoop.id) 0)))
(assert (in nell.id (shop.targets "workers")))
(assert (in nell.id (jo.targets "parent")))
(defn promise-answer [w] (cond (in "give-nell-drawing" w.story) "Em accepted the original petal and Nell accepted the separate drawing, releasing her claim to the original." (in "give-em-drawing" w.story) "Nell accepted the original petal and Em accepted the separate drawing, releasing their claim to the original." (in "give-em-original" w.story) "Em accepted the original petal; Nell has not yet received the drawing." (in "give-nell-original" w.story) "Nell accepted the original petal; Em has not yet received the drawing." (in "discuss" w.story) "Each person agreed to accept the drawing if the other receives the single original; neither piece has been delivered." True "The group has not yet agreed how to settle the two promises."))
(defn pieces-answer [w] (cond (in "give-nell-drawing" w.story) "The original petal is in Em's envelope and the drawing is in Nell's envelope." (in "give-em-drawing" w.story) "The original petal is in Nell's envelope and the drawing is in Em's envelope." (in "give-em-original" w.story) "The original is in Em's envelope; the drawing remains on the table." (in "give-nell-original" w.story) "The original is in Nell's envelope; the drawing remains on the table." (in "draw" w.story) "The original remains on the source mat; Jo made a separate drawing on the sheet." (in "prepare" w.story) "The original is on the source mat and the drawing sheet is still blank." True "The pieces have not yet been set out."))
(defn test-answer [w] (cond (in "check-test" w.story) "The paper practice piece is in the test dish. Jo's original petal stayed on the source mat during that test." (in "test-scoop" w.story) "Em moved the paper piece to the dish; Jo has not yet checked it." True "The separate paper test has not yet been checked."))
(setv story-type (connected-story "One Petal and Two Promises" road.id
 "Jo promised the same single pressed petal to Em for a thank-you card and Nell for a lesson. At the public Petal Tray, Jo explains the overlap, makes a separate drawing, and hears both people agree to accept the drawing if the other receives the original. Jo chooses a plan and the actual pieces are handed over."
 "Discuss the two promises, distinguish original and drawing, and deliver both agreed pieces."
 {"finish-em" #("finish-em" "Em accepts the original and Nell accepts the drawing.") "finish-nell" #("finish-nell" "Nell accepts the original and Em accepts the drawing.")}
 #(
 (Beat "ask-jo" "ask-jo" jo.id
  "Jo has one small pressed petal that Nell gave them for a project. Jo promised Em the original petal for a thank-you card, then promised Nell the same original for a lesson display. Jo still owns this separate petal and has not given it to either person. They need to explain the overlap before making another promise."
  "Jo has one small pressed petal that Nell gave them for a project." :pattern "ask ?thing about the petal")
 (Beat "ask-em" "ask-em" em.id
  "Em says the card is for someone who helped at the shop. They would like the original petal on it, but the thanks can still be written if Nell needs the original. If they do not receive it, Em would accept a separate drawing to put beside the words. They do not claim Jo already gave them the petal."
  "Em says the card is for someone who helped at the shop." :pattern "ask ?thing about the thank you" :after #("ask-jo"))
 (Beat "ask-nell" "ask-nell" nell.id
  "Nell says she hoped to use the original petal on a small lesson display at the shop. A separate drawing would also let her explain its shape, although it would not be the pressed petal itself. She will accept either the original or Jo's drawing, provided Em also agrees to the plan."
  "Nell says she hoped to use the original petal on a small lesson display at the shop." :pattern "ask ?thing about the lesson" :after #("ask-em"))
 (Beat "visit" "visit" em.id
  "Em brings Jo and Nell to the public Petal Tray inside Stone Arch Florist. Em manages the shop and may shift its sorting scoop; the scoop is not offered for the visitor to take. Jo carries the single pressed petal, and Nell brings a blank sheet for a separate drawing."
  "Em brings Jo and Nell to the public Petal Tray inside Stone Arch Florist." :pattern "visit the petal tray with ?thing" :after #("ask-nell") :reveal #(#(em.id place.id) #(nell.id place.id) #(jo.id place.id)))
 (Beat "prepare" "prepare" jo.id
  "At the tray Jo puts their one original petal on a small source mat. Em sets two separate open envelopes on the table, one for Em and one for Nell. Nell puts the blank drawing sheet beside them. Em points to the shop scoop at the tray. Neither envelope holds the petal or drawing yet."
  "At the tray Jo puts their one original petal on a small source mat." :pattern "prepare the two places with ?thing" :after #("visit") :reveal #(#(source place.id) #(petal source) #(em-env place.id) #(nell-env place.id) #(sheet place.id) #(scoop.id place.id)))
 (Beat "check-promises" "check-promises" jo.id
  "Jo tells both people, in the same conversation, that the two promises concern this one petal. Em sees it on the source mat; Nell sees the separate blank sheet. Jo says a drawing cannot be called a second original. Em and Nell thank Jo for explaining before handing the single piece to either person."
  "Jo tells both people, in the same conversation, that the two promises concern this one petal." :pattern "check both promises with ?thing" :after #("prepare"))
 (Beat "check-scoop" "check-scoop" em.id
  "Em shows the shop sorting scoop. They can shift it within the Petal Tray and return it there; the visitor is not offered it. Jo asks Em to handle the actual petal when the person who receives it is chosen. Em proposes trying a separate paper piece first, so the group can see exactly where the scoop will put it."
  "Em shows the shop sorting scoop." :pattern "check the petal scoop with ?thing" :after #("check-promises"))
 (Beat "prepare-test" "prepare-test" nell.id
  "Nell puts a separate paper practice piece on a test place beside an empty test dish. It is not Jo's pressed petal or the promised drawing. The group can follow the actual paper piece from its starting place to the dish before Em uses the scoop for Jo's chosen envelope."
  "Nell puts a separate paper practice piece on a test place beside an empty test dish." :pattern "prepare the paper scoop test with ?thing" :after #("check-scoop") :reveal #(#(test-place place.id) #(dish place.id) #(paper test-place)))
 (Beat "test-scoop" "test-scoop" em.id
  "Em uses the shop scoop to lift the paper practice piece from its test place into the test dish. The piece is now in the dish; Jo's original petal is still on the source mat. Em puts the scoop back at the Petal Tray. The test shows this movement with this paper piece, not that the petal has already been handed over."
  "Em uses the shop scoop to lift the paper practice piece from its test place into the test dish." :pattern "test the scoop with the paper piece with ?thing" :after #("prepare-test") :reveal #(#(paper dish) #(scoop.id place.id)))
 (Beat "check-test" "check-test" jo.id
  "Jo checks the actual paper practice piece in the test dish and the original petal still on the source mat. The scoop did not deliver the original during the test. Jo wants to draw the petal before deciding, so that the person who does not receive the original can see the separate drawing."
  "Jo checks the actual paper practice piece in the test dish and the original petal still on the source mat." :pattern "check the paper test with ?thing" :after #("test-scoop"))
 (Beat "draw" "draw" jo.id
  "Jo looks at the actual pressed petal and draws its outline on Nell's separate sheet. The drawing is made on paper and remains beside the source mat; it is not cut from the petal. Em and Nell can compare the original and drawing before agreeing who receives each."
  "Jo looks at the actual pressed petal and draws its outline on Nell's separate sheet." :pattern "draw the petal on the sheet with ?thing" :after #("check-test"))
 (Beat "compare" "compare" nell.id
  "Nell points to Jo's single original petal on the source mat and the separate drawing on the sheet. She can use either for the lesson, but would describe the drawing as a drawing. Em confirms that the original would fit their thank-you card and the drawing would also be welcome. Neither envelope has received either piece."
  "Nell points to Jo's single original petal on the source mat and the separate drawing on the sheet." :pattern "compare the original and drawing with ?thing" :after #("draw"))
 (Beat "discuss" "discuss" jo.id
  "Jo tells Em and Nell they cannot give the one original to both. Em explicitly releases the original-petal promise if Nell receives it and Em receives the drawing; Nell explicitly releases that promise if Em receives it and Nell receives the drawing. Jo may choose between those two agreed plans. A release is not a delivery: both pieces remain on the table for now."
  "Jo tells Em and Nell they cannot give the one original to both." :pattern "discuss both promises with ?thing" :after #("compare"))
 (Beat "choose-em" "choose-em" jo.id
  "Jo chooses to give Em the original for the thank-you card and Nell the separate drawing for the lesson. Nell agrees to release the original-petal promise, and Em agrees to accept the original. Jo asks Em to move the original with the shop scoop. Neither piece has yet reached an envelope."
  "Jo chooses to give Em the original for the thank-you card and Nell the separate drawing for the lesson." :pattern "choose the original for em with ?thing" :after #("discuss") :group "choice")
 (Beat "give-em-original" "give-em-original" em.id
  "With Jo's request, Em uses the shop scoop to move the actual pressed petal from the source mat into Em's open envelope. They accept it for their thank-you card and return the scoop to the Petal Tray. Jo keeps the separate drawing on its sheet until Nell receives it."
  "With Jo's request, Em uses the shop scoop to move the actual pressed petal from the source mat into Em's open envelope." :pattern "put the original in ems envelope with ?thing" :after #("choose-em") :reveal #(#(petal em-env) #(scoop.id place.id)))
 (Beat "give-nell-drawing" "give-nell-drawing" jo.id
  "Jo places the actual drawing sheet in Nell's open envelope. Nell accepts the drawing for the lesson and says she will identify it as a drawing. Em's envelope holds the original petal. The paper test piece remains in its separate dish; it is not either gift."
  "Jo places the actual drawing sheet in Nell's open envelope." :pattern "put the drawing in nells envelope with ?thing" :after #("give-em-original") :reveal #(#(sheet nell-env)))
 (Beat "finish-em" "finish-em" nell.id
  "Nell checks that Em's envelope holds Jo's original petal and her own envelope holds Jo's separate drawing. She has released the promise of the original and accepted the drawing instead. Em accepts the petal; the shop scoop is back at the Petal Tray. Jo has not claimed there was a second original petal."
  "Nell checks that Em's envelope holds Jo's original petal and her own envelope holds Jo's separate drawing." :pattern "finish ems original plan with ?thing" :after #("give-nell-drawing") :group "ending")
 (Beat "choose-nell" "choose-nell" jo.id
  "Jo chooses to give Nell the original for the lesson and Em the separate drawing for the thank-you card. Em agrees to release the original-petal promise, and Nell agrees to accept the original. Jo asks Em to move it with the shop scoop. Neither piece has yet reached an envelope."
  "Jo chooses to give Nell the original for the lesson and Em the separate drawing for the thank-you card." :pattern "choose the original for nell with ?thing" :after #("discuss") :group "choice")
 (Beat "give-nell-original" "give-nell-original" em.id
  "With Jo's request, Em uses the shop scoop to move the actual pressed petal from the source mat into Nell's open envelope. Nell accepts it for her lesson and Em returns the scoop to the Petal Tray. Jo keeps the separate drawing on its sheet until Em receives it."
  "With Jo's request, Em uses the shop scoop to move the actual pressed petal from the source mat into Nell's open envelope." :pattern "put the original in nells envelope with ?thing" :after #("choose-nell") :reveal #(#(petal nell-env) #(scoop.id place.id)))
 (Beat "give-em-drawing" "give-em-drawing" jo.id
  "Jo places the actual drawing sheet in Em's open envelope. Em accepts the drawing for the thank-you card and says they will describe it as a drawing. Nell's envelope holds the original petal. The paper test piece remains in its separate dish; it is not either gift."
  "Jo places the actual drawing sheet in Em's open envelope." :pattern "put the drawing in ems envelope with ?thing" :after #("give-nell-original") :reveal #(#(sheet em-env)))
 (Beat "finish-nell" "finish-nell" em.id
  "Em checks that Nell's envelope holds Jo's original petal and their own envelope holds Jo's separate drawing. They have released the promise of the original and accepted the drawing instead. Nell accepts the petal; the shop scoop is back at the Petal Tray. Jo has not claimed there was a second original petal."
  "Em checks that Nell's envelope holds Jo's original petal and their own envelope holds Jo's separate drawing." :pattern "finish nells original plan with ?thing" :after #("give-em-drawing") :group "ending")
 (Beat "ask-test" "ask-test" nell.id
  "Nell says the paper practice piece moved to the test dish, while Jo's actual petal stayed on the source mat. The test piece is not the petal or the separate drawing. Its place does not tell the group who will receive the original."
  "Nell says the paper practice piece moved to the test dish, while Jo's actual petal stayed on the source mat." :pattern "ask ?thing about the paper test" :after #("test-scoop"))
 (Beat "ask-scoop" "ask-scoop" em.id
  "Em says the sorting scoop belongs to the florist and is kept at the Petal Tray. They can shift it for this work and will return it there; the visitor is not offered it. Jo decides where the original petal goes."
  "Em says the sorting scoop belongs to the florist and is kept at the Petal Tray." :pattern "ask ?thing about the scoop" :after #("prepare"))
 (Beat "ask-choice" "ask-choice" jo.id
  "Jo says Em and Nell have each agreed to accept the drawing if the other receives the original. Jo can choose which plan to carry out; neither the petal nor the drawing has moved into an envelope yet."
  "Jo says Em and Nell have each agreed to accept the drawing if the other receives the original." :pattern "ask ?thing about the two promises" :after #("discuss"))
 ) :rooms [road.id shop.id place.id] :cast {em.id road.id nell.id road.id jo.id road.id}
 :props {scoop.id place.id source None petal None paper None test-place None dish None sheet None em-env None nell-env None}
 :local {source (Entity "feature" "the petal source mat" #("source mat") "The starting place for Jo's original petal.") petal (Entity "feature" "Jo's original petal" #("original petal" "petal") "Jo's one separate pressed petal.") paper (Entity "feature" "the paper test piece" #("paper test piece" "test piece") "A separate paper piece for testing the scoop.") test-place (Entity "feature" "the paper test place" #("test place") "The starting place for the paper test piece.") dish (Entity "feature" "the test dish" #("test dish" "dish") "The receiving dish for the paper test piece.") sheet (Entity "feature" "Jo's drawing sheet" #("drawing sheet" "drawing") "A separate sheet for Jo's drawing of the petal.") em-env (Entity "feature" "Em's open envelope" #("ems envelope" "em envelope") "The envelope for the piece Em accepts.") nell-env (Entity "feature" "Nell's open envelope" #("nells envelope" "nell envelope") "The envelope for the piece Nell accepts.")}
 :fixtures [scoop.id source petal paper test-place dish sheet em-env nell-env] :open-holders {source "on" test-place "on" dish "in" em-env "in" nell-env "in"} :aliases {em.id #("em") nell.id #("nell") jo.id #("jo") scoop.id #("sorting scoop" "scoop")}
 :answers {"how were the two promises resolved" promise-answer "where are the original and drawing" pieces-answer "what did the paper test show" test-answer} :village v))
(defclass PetalPromises [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (in beat.id #("give-em-original" "give-nell-original")) (not (in "discuss" self.story))) "First let Jo discuss both promises and hear both agreements.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-scoop") (or (in "give-em-original" self.story) (in "give-nell-original" self.story))) (.play-beat (super) (beat._replace :reply "Em says the shop scoop has been returned to the Petal Tray after moving the original, and was not offered to the visitor."))
        (and (= beat.id "ask-scoop") (in "test-scoop" self.story)) (.play-beat (super) (beat._replace :reply "Em says the shop scoop was returned to the Petal Tray after the paper test; Jo will choose where the original goes."))
        (and (= beat.id "ask-choice") (in "choose-em" self.story) (not (in "give-em-original" self.story))) (.play-beat (super) (beat._replace :reply "Jo chose Em for the original and Nell for the drawing; neither piece has been delivered yet."))
        (and (= beat.id "ask-choice") (in "choose-nell" self.story) (not (in "give-nell-original" self.story))) (.play-beat (super) (beat._replace :reply "Jo chose Nell for the original and Em for the drawing; neither piece has been delivered yet."))
        (and (= beat.id "ask-choice") (or (in "give-em-original" self.story) (in "give-nell-original" self.story))) (.play-beat (super) (beat._replace :reply (promise-answer self)))
        (and (= beat.id "ask-test") (in "test-scoop" self.story)) (.play-beat (super) (beat._replace :reply "Nell says the paper test piece is in the dish; the original petal did not move in that test."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item source) (if (= (.get self.positions petal) source) "The source mat holds Jo's original petal." "The source mat no longer holds Jo's original petal.")
        (= item petal) (cond (= (.get self.positions petal) em-env) "Jo's original petal is in Em's envelope." (= (.get self.positions petal) nell-env) "Jo's original petal is in Nell's envelope." True "Jo's original petal is on the source mat.")
        (= item sheet) (cond (= (.get self.positions sheet) em-env) "Jo's separate drawing is in Em's envelope." (= (.get self.positions sheet) nell-env) "Jo's separate drawing is in Nell's envelope." (in "draw" self.story) "Jo's separate drawing is on the sheet beside the source mat." True "The separate drawing sheet is blank.")
        (= item em-env) (cond (= (.get self.positions petal) em-env) "Em's envelope holds Jo's original petal." (= (.get self.positions sheet) em-env) "Em's envelope holds Jo's separate drawing." True "Em's envelope is empty.")
        (= item nell-env) (cond (= (.get self.positions petal) nell-env) "Nell's envelope holds Jo's original petal." (= (.get self.positions sheet) nell-env) "Nell's envelope holds Jo's separate drawing." True "Nell's envelope is empty.")
        (= item dish) (if (= (.get self.positions paper) dish) "The test dish holds the separate paper test piece." "The test dish is empty.")
        True (.description (super) item))))
(setv story-type PetalPromises entry-room road.id anchor-facts #("stone-arch-florist-petal-tray" "stone-arch-florist-petal-tray-sorting-scoop" "stone-arch-florist" "pear-tree-row" "em-daw" "nell-reed" "jo-reed")
 walkthroughs {"finish-em" #("ask jo about the petal" "ask em about the thank you" "ask nell about the lesson" "visit the petal tray with em" "go to stone arch florist" "go to petal tray" "prepare the two places with jo" "check both promises with jo" "check the petal scoop with em" "prepare the paper scoop test with nell" "test the scoop with the paper piece with em" "check the paper test with jo" "draw the petal on the sheet with jo" "compare the original and drawing with nell" "discuss both promises with jo" "choose the original for em with jo" "put the original in ems envelope with em" "put the drawing in nells envelope with jo" "finish ems original plan with nell")
 "finish-nell" #("ask jo about the petal" "ask em about the thank you" "ask nell about the lesson" "visit the petal tray with em" "go to stone arch florist" "go to petal tray" "prepare the two places with jo" "check both promises with jo" "check the petal scoop with em" "prepare the paper scoop test with nell" "test the scoop with the paper piece with em" "check the paper test with jo" "draw the petal on the sheet with jo" "compare the original and drawing with nell" "discuss both promises with jo" "choose the original for nell with jo" "put the original in nells envelope with em" "put the drawing in ems envelope with jo" "finish nells original plan with em")})
(setv optional-walkthroughs {"finish-em" #("ask jo about the petal" "ask em about the thank you" "ask nell about the lesson" "visit the petal tray with em" "go to stone arch florist" "go to petal tray" "prepare the two places with jo" "ask em about the scoop" "check both promises with jo" "check the petal scoop with em" "prepare the paper scoop test with nell" "test the scoop with the paper piece with em" "ask nell about the paper test" "check the paper test with jo" "draw the petal on the sheet with jo" "compare the original and drawing with nell" "discuss both promises with jo" "ask jo about the two promises" "choose the original for em with jo" "put the original in ems envelope with em" "put the drawing in nells envelope with jo" "finish ems original plan with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
