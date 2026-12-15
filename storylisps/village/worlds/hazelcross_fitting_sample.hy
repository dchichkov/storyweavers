"The Pin After the Marks"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) shelf (village.fact "clock-lane-fitting-shop-loan-shelf") shop (village.one shelf.id "building") rosa (village.one shop.id "stewards") inez (village.fact "inez-vega") stock (village.fact "clock-lane-fitting-shop-loan-shelf-stock-slip") lane (village.one shop.id "street") lower "fitting-lower-strip" upper "fitting-upper-strip" pin "fitting-practice-pin" marks "fitting-matching-marks" card "fitting-order-card")
(assert (= "public" (get shop.fields "access") (get shelf.fields "access")))
(assert (= shelf.id (get (village.initial-placement stock.id) 0)))
(assert (shop.allowed? "manage" rosa.id))
(assert (stock.allowed? "shift" rosa.id))
(assert (in rosa.id (inez.targets "neighbor")))
(defn result-answer [w] (cond (in "finish-display" w.story) "Rosa left the lined up practice strips and pin on the Loan Shelf for a demonstration; Inez kept the order card." (in "finish-card" w.story) "Inez took the written order card to teach with; Rosa kept the loose practice pieces at the shop." True "Rosa and Inez have not chosen how to keep the practice."))
(defn sequence-answer [w] (if (in "check-order" w.story) "They slid the tongue into the slot until its marks met, then put in the removable pin; the early pin did not make the marks match." "The group has not checked the two-step order."))
(defn shelf-answer [w] "Rosa manages the public fitting shop and keeps the Loan Shelf stock slip at the shelf.")
(setv story-type
 (connected-story "The Pin After the Marks" shop.id
 "At Clock Lane Fitting Shop, Rosa and her neighbor Inez disagree about a dry practice joint. Inez thinks putting in the removable pin first will bring two marked strips into line; Rosa thinks the marks must be lined up before the pin goes through. They can test both claims with loose practice pieces."
 "Test the order and choose how to keep the practice for a learner."
 {"finish-display" #("finish-display" "The lined up joint stays at the shop for a demonstration.") "finish-card" #("finish-card" "Inez takes a written order card for teaching.")}
 #((Beat "ask-rosa" "ask-rosa" rosa.id
    "Rosa brings a practice slot, a sliding tongue, and a removable pin to the public Loan Shelf counter. ‘The tongue and slot each have a mark,’ she says. The slot has a long opening for the pin. ‘I want the marks and holes lined up before the pin goes through.’ Inez thinks the pin will make the marks line up by itself. Rosa suggests trying both ways rather than keep guessing what will happen."
    "Rosa proposes lining up marked practice strips before adding the pin." :pattern "ask ?thing about the practice joint" :reveal #(#(lower shop.id) #(upper shop.id) #(pin shop.id) #(marks shop.id)))
   (Beat "ask-inez" "ask-inez" inez.id
    "Inez points to the holes. ‘If the pin goes through both, the pieces will be in the right place,’ she says. Rosa asks what ‘right’ means. Inez agrees it means the marks meet as well as the holes. They decide to check the marks after the pin goes in, then try Rosa's proposed order with the same pieces."
    "Inez expects the pin to line up the marks and agrees to check that claim." :pattern "ask ?thing about the pin" :after #("ask-rosa"))
   (Beat "check-shelf" "check-shelf" rosa.id
    "Rosa clears a public counter beside the Loan Shelf so both people can see. She checks the shop's stock slip and returns it to the shelf. The loose strips and pin are offered for this practice; the stock slip remains a shop record. Inez can handle the practice pieces while Rosa manages the shelf."
    "Rosa checked the Loan Shelf stock slip and set out separate practice pieces." :pattern "check the loan shelf with ?thing" :after #("ask-inez"))
   (Beat "try-pin-first" "try-pin-first" inez.id
    "Inez slides the tongue only partway into the slot, leaving the marks apart. Its hole overlaps the long opening, so she pushes the pin through. The pin fits, but the tongue has not reached the intended position. ‘The pin found an opening, not the mark,’ she says. Rosa asks her to remove it before the next trial."
    "Inez's pin-first trial joined the partly fitted pieces but left the marks apart." :pattern "try the pin first with ?thing" :after #("check-shelf"))
   (Beat "line-up-marks" "line-up-marks" rosa.id
    "Rosa slides the tongue into the slot until the marks meet. The tongue hole overlaps the long opening at the intended position. Inez checks both marks before touching the pin. Rosa points out that lining up the marks is a position for this practice joint, not proof about a different pair of pieces."
    "Rosa and Inez lined up the practice marks and checked the overlapping holes." :pattern "line up the marks with ?thing" :after #("try-pin-first") :reveal #(#(upper lower) #(marks upper)))
   (Beat "put-in-pin" "put-in-pin" inez.id
    "Inez holds the marked position while Rosa offers the removable pin. She puts it through the tongue hole and long opening without moving the pieces. The marks stay together. She lifts the pin out and repeats the step once, keeping the marks in view. The result is a dry practice model, not a finished repair."
    "Inez added the pin after matching and checked that the marks stayed together." :pattern "put in the pin with ?thing" :after #("line-up-marks") :reveal #(#(pin upper)))
   (Beat "check-order" "check-order" inez.id
    "Inez compares the trials. The first pin went through the long opening but did not set the marks. The second trial slid the tongue into the slot until the marks met, then added the pin while the pieces were held in place. ‘I was wrong that the pin would do both jobs,’ she says. Rosa agrees the test supports that conclusion for these loose pieces."
    "Inez revised her claim after comparing the two orders." :pattern "check the two orders with ?thing" :after #("put-in-pin"))
   (Beat "compare" "compare" rosa.id
    "Rosa can leave the practice model on the Loan Shelf so a learner can see the lined up marks and removable pin. Or Inez can take a written order card to teach elsewhere while Rosa keeps the pieces loose at the shop. The display shows the finished practice position; the card can state the order without carrying the model."
    "Rosa offered a shop display or a written card for Inez to teach elsewhere." :pattern "compare how to teach with ?thing" :after #("check-order") :reveal #(#(card shop.id)))
   (Beat "agree-record" "agree-record" inez.id
    "Inez writes two lines on the card: slide the tongue into the slot until the marks meet; then hold it and put in the pin. Rosa asks her to add ‘practice’ so nobody mistakes it for a repair instruction for a particular object. She does. A learner still needs to check their own pieces; this card describes only the dry exercise they just did."
    "Inez recorded the two-step order as a practice, not a repair claim." :pattern "agree the practice record with ?thing" :after #("compare"))
   (Beat "choose-display" "choose-display" rosa.id
    "You choose the shop display. Rosa leaves the lined up strips with the removable pin at the Loan Shelf counter. Inez takes the order card so she can explain why the marks were lined up first. Rosa keeps the stock slip at its shelf and will supervise anyone trying the practice pieces."
    "Rosa left the lined up practice model on the Loan Shelf counter." :pattern "choose the shelf display with ?thing" :after #("agree-record") :group "plan" :reveal #(#(lower shelf.id) #(card inez.id)))
   (Beat "finish-display" "finish-display" inez.id
    "Inez points to the marks and then the pin while Rosa checks that both remain in the intended position. The model stays at the public counter for a learner to examine; Inez keeps the order card. The stock slip remains at the shelf. The model shows this dry exercise, not a tested repair."
    "The lined up practice model remains at the shop and Inez keeps the order card." :pattern "finish the shelf display with ?thing" :after #("choose-display") :group "ending")
   (Beat "choose-card" "choose-card" rosa.id
    "You choose the teaching card. Rosa removes the pin and separates the loose practice strips at the shop. Inez takes the card to teach the two-step order elsewhere. The pieces are available for a fresh trial, but there is no joined display left on the Loan Shelf."
    "Inez took the order card while Rosa separated the practice pieces." :pattern "choose the teaching card with ?thing" :after #("agree-record") :group "plan" :reveal #(#(lower rosa.id) #(upper rosa.id) #(pin rosa.id) #(card inez.id)))
   (Beat "finish-card" "finish-card" inez.id
    "Inez reads the two lines back: slide the tongue into the slot until the marks meet, hold it, then put in the pin. Rosa confirms that is what they tested. Inez keeps the card for a learner; Rosa keeps the separate practice pieces at the shop. They have recorded a dry method, not proved a repair."
    "Inez keeps the teaching card and Rosa keeps the loose practice pieces." :pattern "finish the teaching card with ?thing" :after #("choose-card") :group "ending")
   (Beat "ask-neighbors" "ask-neighbors" inez.id
    "Inez says she and Rosa are neighbors and have helped each other before. She is comfortable saying she thinks the pin should come first, and Rosa is comfortable asking her to test the idea. Neither expects the other to accept a claim just because they know each other. They will compare the marks after each trial."
    "Inez and Rosa agreed to test their different accounts as neighbors." :pattern "ask ?thing about the disagreement" :after #("ask-inez"))
   (Beat "ask-opening" "ask-opening" rosa.id
    "Rosa points to the long opening in the slot and the smaller hole in the tongue. A pin can pass through while the tongue is only partway in, because the long opening gives the hole more than one possible position. The marks identify the intended stop. She sets the pin down so Inez can try her proposed order."
    "Rosa showed why the pin can fit before the tongue reaches its marked stop." :pattern "ask ?thing about the long opening" :after #("check-shelf"))
   (Beat "ask-first" "ask-first" inez.id
    "Inez removes the pin and repeats the first position slowly. The tongue is only partway in, but its hole still meets the long opening. She puts the pin through and shows Rosa that the marks are apart. Rosa agrees: a pin that fits does not by itself establish that these marks meet. Inez removes the pin again."
    "Inez repeated the early-pin trial and saw that the marks stayed apart." :pattern "ask ?thing to repeat the first trial" :after #("try-pin-first"))
   (Beat "ask-stop" "ask-stop" rosa.id
    "Rosa slides the tongue in until the two marks meet and asks Inez to point to that stop. Inez checks that the hole remains over the long opening. Rosa says the marks belong to this set of practice pieces; a different joint may have a different stopping place. The group still has to put in the pin without moving the tongue."
    "Rosa and Inez identified the marked stop on this practice joint." :pattern "ask ?thing about the marked stop" :after #("line-up-marks"))
   (Beat "ask-hold" "ask-hold" inez.id
    "Inez holds the tongue still while Rosa points to the marks. If she lets it slide before the pin goes in, the marks may separate again. They try the hold once, then Inez puts the pin through. The hold keeps the chosen position for this dry test; it is not a claim that a pin alone prevents every later movement."
    "Inez practiced holding the marked position while adding the pin." :pattern "ask ?thing about holding the position" :after #("put-in-pin"))
   (Beat "ask-evidence" "ask-evidence" inez.id
    "Inez says she first expected the pin to set the marks. She saw it pass through the long opening while the marks were apart, then saw the marks meet when the tongue was slid farther in. Rosa says that is evidence about these particular practice pieces. Inez is willing to change her account because the two trials made the difference visible."
    "Inez changed her account after observing the early and marked positions." :pattern "ask ?thing why her view changed" :after #("check-order"))
   (Beat "ask-limit" "ask-limit" rosa.id
    "Rosa asks what a learner can conclude from this joint. Inez says the model shows the order that worked on its own tongue, slot, marks, and removable pin. It cannot show that a boat or another object has been repaired. Rosa agrees and asks her to include the word ‘practice’ on any record they offer."
    "Rosa and Inez limited the conclusion to their dry practice pieces." :pattern "ask ?thing what the model proves" :after #("check-order"))
   (Beat "ask-display" "ask-display" rosa.id
    "Rosa points to the Loan Shelf counter. If they leave the model assembled, a learner can look at the marked stop and the pin, but must still ask how the parts reached that position. Rosa will be there to supervise a fresh trial. The shop's stock slip stays separately on its shelf and does not become part of the model."
    "Rosa can supervise a learner at the assembled model on the counter." :pattern "ask ?thing about the shelf display" :after #("compare"))
   (Beat "ask-card" "ask-card" inez.id
    "Inez reads the two proposed card lines aloud: slide to the marks, hold the position, then put in the pin. She asks Rosa whether the card shows the pieces themselves. Rosa says no; it records the tested order, so a learner elsewhere still needs suitable practice pieces. Inez agrees to say that when she teaches."
    "Inez will describe the written order as a guide, not a set of pieces." :pattern "ask ?thing about teaching with the card" :after #("agree-record"))
   (Beat "ask-stock" "ask-stock" rosa.id
    "You ask to take the Loan Shelf stock slip. Rosa says it is the shop's record and stays at the shelf. She can shift it while managing the shop, but Inez's separate order card is the record offered for this practice. The public counter is available for the test without removing the stock slip."
    "Rosa retained the shop stock slip and used separate practice pieces." :pattern "ask ?thing about the stock slip" :after #("check-shelf")))
 :rooms [shop.id shelf.id lane.id] :cast {rosa.id shop.id inez.id shop.id}
 :props {stock.id None lower None upper None pin None marks None card None}
 :local {lower (Entity "feature" "the lower practice strip" #("lower strip") "A practice slot with a mark and a long pin opening.") upper (Entity "feature" "the upper practice strip" #("upper strip") "A marked tongue that slides into the practice slot.") pin (Entity "feature" "the removable practice pin" #("pin") "A pin that passes through the practice tongue and long opening.") marks (Entity "feature" "the practice matching marks" #("marks") "Marks that meet when the strips are in the intended position.") card (Entity "feature" "the practice order card" #("card") "Slide the tongue into the slot until the marks meet, hold it, then put in the pin.")}
 :fixtures [stock.id lower upper pin marks card] :open-holders {lower "in" upper "on"} :aliases {rosa.id #("rosa") inez.id #("inez")}
 :answers {"where is the practice result" result-answer "what order worked" sequence-answer "where is the stock slip" shelf-answer} :village village))
(defclass FittingSample [story-type]
 (setv entities (| story-type.entities {"rosa-practice-joint" (Entity "item" "Rosa's practice joint" #("practice joint" "joint") "A marked tongue, a slot, and a removable pin. Slide the tongue into the slot until the marks meet, hold it, then put in the pin. This is a dry practice sample, not a repair.")})
       beats (+ story-type.beats #((Beat "received-practice-joint" "receive-practice-joint" rosa.id
         "You ask Rosa for a way to show the order elsewhere. She slides the marked tongue of a separate practice joint into its slot until the marks meet, then puts a removable pin through while Inez watches. She hands the practice joint to you to keep. ‘Undo it and try those same steps,’ she says. ‘It shows this exercise, not whether another object has been repaired.’ The shop's original practice pieces remain for the chosen plan."
         "Rosa gave you a separate dry practice joint showing matching before the removable pin." :after #("check-order") :reveal #(#("rosa-practice-joint" "pack")) :pattern "ask ?thing for a practice joint")))
       answers (| story-type.answers {"what does rosa's practice joint show" (fn [w] (if (in "received-practice-joint" w.story) "Rosa's sample shows sliding its tongue into the slot until the marks meet before putting in its removable pin; it does not prove any other object repaired." "Rosa has not given you a separate practice joint."))})))
(setv story-type FittingSample entry-room shop.id anchor-facts #("clock-lane-fitting-shop-loan-shelf" "clock-lane-fitting-shop-loan-shelf-stock-slip" "clock-lane-fitting-shop" "rosa-dale" "inez-vega" "clock-lane")
 walkthroughs {"finish-display" #("ask rosa about the practice joint" "ask inez about the pin" "check the loan shelf with rosa" "try the pin first with inez" "line up the marks with rosa" "put in the pin with inez" "check the two orders with inez" "compare how to teach with rosa" "agree the practice record with inez" "choose the shelf display with rosa" "finish the shelf display with inez") "finish-card" #("ask rosa about the practice joint" "ask inez about the pin" "check the loan shelf with rosa" "try the pin first with inez" "line up the marks with rosa" "put in the pin with inez" "check the two orders with inez" "compare how to teach with rosa" "agree the practice record with inez" "choose the teaching card with rosa" "finish the teaching card with inez")})
(setv optional-walkthroughs {"finish-display" #("ask rosa about the practice joint" "ask inez about the pin" "ask inez about the disagreement" "check the loan shelf with rosa" "ask rosa about the stock slip" "ask rosa about the long opening" "try the pin first with inez" "ask inez to repeat the first trial" "line up the marks with rosa" "ask rosa about the marked stop" "put in the pin with inez" "ask inez about holding the position" "check the two orders with inez" "ask inez why her view changed" "ask rosa what the model proves" "ask rosa for a practice joint" "compare how to teach with rosa" "ask rosa about the shelf display" "agree the practice record with inez" "ask inez about teaching with the card" "choose the shelf display with rosa" "finish the shelf display with inez")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
