"A limited tape loan and a choice of strap lengths."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) tape (village.fact "tom-soto-tape-measure") tom (village.fact "tom-soto")
      ray (village.fact "ray-soto") mina (village.fact "mina-soto") home (village.one tom.id "home")
      drive (village.one home.id "street") table "tape-work-table" strip "tape-cloth-strip" bag "tape-trial-bag" card "tape-measure-card")
(assert (= (tape.one "owner") tom.id))
(assert (= (get tape.fields "use") "measure"))
(assert (tape.allowed? "lend" tom.id))
(assert (not (tape.allowed? "take" ray.id)))
(assert (= (get tom.fields "role") "tailor"))
(assert (in tom.id (ray.targets "parent")))
(assert (in mina.id (ray.targets "parent")))
(setv entry-room drive.id anchor-facts #("tom-soto-tape-measure" "tom-soto" "ray-soto" "mina-soto" "maplefold-21-maple-drive" "maple-drive"))
(defn outcome [w]
 (cond (in "short-finished" w.story) "Tom cut the short handle from the strip; the remaining piece can be used later."
       (in "long-finished" w.story) "Tom used the whole strip for a long shoulder strap; no spare length remains."
       True "The strap length has not yet been chosen and made."))
(defn measurement [w] (if (in "measured" w.story) "The strip can make a short hand handle with spare length, or one long shoulder strap using the full strip." "The two lengths have not yet been compared."))
(setv story-type
 (connected-story "The Length Left Over" drive.id
  "Tom has one cloth strip for Mina's small bag. Mina would like to carry it over her shoulder; Ray wants a short handle that keeps it close to the hand. Tom can lend his tape measure for a careful comparison. The short handle leaves a spare piece, while a long strap uses the whole strip. Tom will cut only after Mina chooses."
  "Measure both possibilities, let Mina try their reach, and use the strip with the owner's agreement."
  {"short-finished" #("short-handle" "The short handle leaves a useful spare piece.") "long-finished" #("shoulder-strap" "The full strip makes a shoulder strap.")}
  #((Beat "heard" "ask-strip" tom.id
      "Tom spreads the cloth strip on the table. ‘I can lend my tape for this comparison. The strip is enough for one long strap or a short handle with some left over, not both finished straps.’ Mina says the bag is hers to use. Ray asks to hold one end while measuring. Tom agrees to a limited loan for the check, then wants the tape back."
      "Tom offered a limited tape loan and explained that the strip cannot make both straps." :pattern "ask ?thing about the strip")
    (Beat "loan" "borrow-tape" tom.id
      "You ask Tom to lend the tape. He places it on the table and shows Ray the starting mark. Mina holds the cloth flat while Ray holds the end, without pulling it tight. Tom says the tape belongs to him and is for this check; Ray agrees to return it after they have measured."
      "Tom lent the tape for the length check; Ray will return it afterward." :after #("heard") :reveal #(#(tape.id table)) :pattern "ask ?thing to lend the tape")
    (Beat "measure-short" "measure-short" tape.id
      "Ray lines the tape's start up with the strip's end. Tom marks a short handle length on a paper card rather than cutting. Mina holds the trial bag at her side and tries the imagined short loop with an extra strip of paper. ‘My hand stays close to the bag,’ she says. The cloth remains whole."
      "The short length was marked on paper and tried at Mina's side." :after #("loan") :pattern "measure the short length with ?thing")
    (Beat "measured" "measure-long" tape.id
      "Ray measures the full strip and Tom writes the longer length beside the first mark. Mina holds a paper guide over her shoulder. It reaches the bag but uses the full length they have. She can carry it with a free hand; there would be no spare cloth. Tom takes the tape back after Ray checks that both marks start at the same end."
      "The long length reaches Mina's shoulder and uses the full strip." :after #("measure-short") :reveal #(#(tape.id tom.id) #(card table)) :pattern "measure the long length with ?thing")
    (Beat "ask-loan-detail" "ask-loan-detail" tom.id
      "Tom says the tape belongs to him and normally stays at home. He lent it to Ray for this comparison and asked for it back immediately afterward. Ray points to the tape now in Tom’s hand. “The loan is finished, but we still have our paper marks,” he says. Tom agrees another use would need a new request."
      "Tom retained his tape after the agreed comparison." :after #("measured") :pattern "ask ?thing about the tape loan")
    (Beat "ask-end-detail" "ask-end-detail" ray.id
      "Ray shows how he lined the start of the tape up with the same end for both measurements. He first points to a mark farther in by mistake, then checks the edge of the cloth and corrects it. Tom says comparing two lengths requires a shared starting point. Mina can use the paper card without needing the tape again."
      "Both measured lengths begin at the same end of the strip." :after #("measured") :pattern "ask ?thing about the starting end")
    (Beat "ask-shoulder-detail" "ask-shoulder-detail" mina.id
      "Mina says a shoulder strap would leave one hand free when she carries the bag. Ray asks if that means a short handle is impossible for her to use. “No,” she says. “It means my hand would be occupied while I carry it.” She wants to try both reaches before choosing which compromise matters today."
      "A shoulder strap frees a hand; a short handle keeps the bag close." :after #("measured") :pattern "ask ?thing about a free hand")
    (Beat "ask-spare-detail" "ask-spare-detail" ray.id
      "Ray likes the idea of saving a piece for another repair. Tom says it can be folded and kept dry, but its final use is not known yet. Mina asks if Ray expects her to choose the short handle just for the spare. He says no; he wants her to know the benefit while she chooses for her own bag."
      "A short handle leaves spare cloth, but Mina decides how to carry her bag." :after #("measured") :pattern "ask ?thing about the remaining cloth")
    (Beat "ask-cut-detail" "ask-cut-detail" tom.id
      "Tom says a cloth cut separates the strip. The pieces can be sewn later, but placing them together does not restore the uncut length. Mina asks to see the mark before any scissors are used. Tom agrees to check it with her and move everyone’s hands clear before he makes the cut."
      "Tom will confirm the mark before an irreversible cut." :after #("measured") :pattern "ask ?thing about the cut")
    (Beat "ask-paper-detail" "ask-paper-detail" ray.id
      "Ray made two simple paper loops using the measured marks. They show reach without changing the cloth. A paper loop does not have the same strength as a finished strap, so Mina should not load the bag with it. Tom holds the bag while she tries the position; the test is about length, not strength."
      "The paper guides test reach but not the strength of a finished strap." :after #("measured") :pattern "ask ?thing about the paper guides")
    (Beat "ask-bag-detail" "ask-bag-detail" mina.id
      "Mina says the bag holds a few light things for a short walk. She wants to reach inside without taking it away from her body. Tom asks whether a shoulder strap needs to reach the ground. She laughs and says no; the paper guide should show a comfortable position at her side. Ray adjusts his drawing of the two positions."
      "Mina wants the bag reachable at her side." :after #("measured") :pattern "ask ?thing about the bag")
    (Beat "ask-table-detail" "ask-table-detail" tom.id
      "Tom clears the table so the full strip can lie flat. A curled end would make the measurement shorter than the cloth really is. Ray smooths the end with a hand instead of pulling the strip tight. Mina makes sure the tape and card remain where the starting mark can be checked."
      "The strip was laid flat without stretching it." :after #("measured") :pattern "ask ?thing about the table")
    (Beat "ask-note-detail" "ask-note-detail" ray.id
      "Ray writes “short” and “long” beside the two lines on the card. Mina asks whether the long mark means any shoulder strap would fit. Tom says this mark describes their strip and Mina’s trial position. Someone else should make their own check. Ray adds “Mina’s bag” so the card will not be mistaken for a general rule."
      "The card identifies Mina’s bag rather than claiming a universal length." :after #("measured") :pattern "ask ?thing about the marks")
    (Beat "ask-wait-detail" "ask-wait-detail" mina.id
      "Mina says the paper guides let her change her mind without using any cloth. Once she asks Tom to cut, the extra length is genuinely separate. Ray says waiting feels slow, but he likes having time to check for a curl. Tom agrees that measuring twice is useful only if someone can still act on what they discover."
      "Mina can revise the plan before the cloth is cut." :after #("measured") :pattern "ask ?thing why they wait to cut")
    (Beat "ask-carry-detail" "ask-carry-detail" mina.id
      "Mina tries the paper short loop at her side while Tom supports the empty trial bag. She can reach it easily, though that hand stays occupied. Ray asks if she could switch hands. She can, but would need to pass the bag across first. She keeps both possibilities in mind rather than treating the short loop as a failure."
      "The short loop keeps the bag near but occupies a hand." :after #("measured") :pattern "ask ?thing how the short handle feels")
    (Beat "ask-whole-detail" "ask-whole-detail" tom.id
      "Tom points to the ends needed to attach a long strap. What looks like spare cloth at the end is part of the attachment. Ray checks the paper mark against the full strip and sees there is no extra piece. Tom says they should not count it as spare until the ends have been accounted for."
      "The long strap uses the full strip, including its ends." :after #("measured") :pattern "ask ?thing about the whole strip")
    (Beat "ask-mina" "ask-choice" mina.id
      "Mina tries the two paper guides once more. ‘The shoulder strap frees my hand. The short handle leaves cloth for another repair and gives me the bag close by.’ Ray says he likes the spare piece but will not decide for her. Tom asks Mina to choose before he cuts; the paper guides can be changed, the cloth cannot be joined back as one piece."
      "Mina understands the free-hand benefit and the cost of using all the cloth." :after #("measured") :pattern "ask ?thing which length she wants")
    (Beat "short-choice" "choose-short" mina.id
      "Mina chooses the short handle and asks Tom to save the remaining cloth. Tom marks the measured length on the strip and checks it against the paper card. Ray holds the trial bag steady. Mina confirms where her hand will go, then asks Tom to make the cut."
      "Mina chose a short handle and asked Tom to save the spare cloth." :after #("ask-mina") :group "length" :pattern "choose the short handle with ?thing")
    (Beat "short-check" "check-short" tom.id
      "Tom checks the mark from the same end used for the measurement. Ray notices the cloth has curled under and flattens it before Tom cuts. Mina tries the paper loop at her side again. The mark matches the agreed length. Tom moves everyone's hands away and says the cut will leave two separate pieces."
      "The group checked the short mark before cutting the cloth." :after #("short-choice") :pattern "check the short mark with ?thing")
    (Beat "short-finished" "cut-short" tom.id
      "Tom cuts the short length and fits it to the trial bag. Mina carries the bag by hand; her hand is occupied, but the bag stays close. Ray folds the remaining cloth beside the card for another repair. Tom keeps his tape, and the cut cannot be undone by putting the pieces next to each other."
      "The short handle was cut and the remaining cloth saved." :after #("short-check") :reveal #(#(strip card) #(bag mina.id) #(tape.id tom.id)) :pattern "cut the short handle with ?thing")
    (Beat "long-choice" "choose-long" mina.id
      "Mina chooses the shoulder strap, accepting that no spare cloth will remain. Tom checks the full strip for a twist while Ray holds the trial bag. They agree to fit it as one piece rather than cut off a short handle first. Mina asks for one more reach check before Tom fixes the ends."
      "Mina chose the full strip for a shoulder strap." :after #("ask-mina") :group "length" :pattern "choose the long strap with ?thing")
    (Beat "long-check" "check-long" tom.id
      "Tom holds the two ends at the trial bag while Mina slips the loop over her shoulder. Her hand is free and she can reach the bag. Ray points to the last bit of cloth: it is needed at the end, not spare. Tom removes a twist, then asks Mina to confirm before he fixes the strap."
      "Mina checked the shoulder reach and the group confirmed the full length is needed." :after #("long-choice") :pattern "check the long strap with ?thing")
    (Beat "long-finished" "fit-long" tom.id
      "Tom fits the whole strip as a shoulder strap. Mina walks a few steps with one hand free and can still reach the bag. Ray puts the paper length card aside: there is no spare cloth for another repair, though it records why they chose this length. Tom keeps his tape and Mina keeps the trial bag."
      "The full strip became a shoulder strap, leaving no spare cloth." :after #("long-check") :reveal #(#(strip bag) #(bag mina.id) #(tape.id tom.id)) :pattern "fit the long strap with ?thing"))
  :rooms [drive.id] :cast {tom.id drive.id ray.id drive.id mina.id drive.id}
  :props {tape.id tom.id table drive.id strip table bag table card None}
  :local {table (Entity "feature" "the measuring table" #("table") "A flat place to compare lengths.") strip (Entity "item" "the cloth strip" #("strip" "cloth") "One strip, long enough for one shoulder strap.") bag (Entity "feature" "the trial bag" #("bag") "Mina's small bag for checking the reach.") card (Entity "item" "the length card" #("card") "Two marks measured from the same end.")}
  :fixtures [tape.id table strip bag card] :open-holders {table "on" card "on" bag "on"} :aliases {tom.id #("tom") ray.id #("ray") mina.id #("mina") tape.id #("tape")}
  :answers {"what happened to the strip" outcome "what did the lengths show" measurement "where is the tape" (fn [w] (at-item w tape.id)) "where is the length card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"short-finished" #("ask tom about the strip" "ask tom to lend the tape" "measure the short length with tape" "measure the long length with tape" "ask mina which length she wants" "choose the short handle with mina" "check the short mark with tom" "cut the short handle with tom")
 "long-finished" #("ask tom about the strip" "ask tom to lend the tape" "measure the short length with tape" "measure the long length with tape" "ask mina which length she wants" "choose the long strap with mina" "check the long strap with tom" "fit the long strap with tom")})
(setv optional-walkthroughs {"short-finished" #("ask tom about the strip" "ask tom to lend the tape" "measure the short length with tape" "measure the long length with tape" "ask tom about the tape loan" "ask ray about the starting end" "ask mina about a free hand" "ask ray about the remaining cloth" "ask tom about the cut" "ask ray about the paper guides" "ask mina about the bag" "ask tom about the table" "ask ray about the marks" "ask mina why they wait to cut" "ask mina how the short handle feels" "ask tom about the whole strip" "ask mina which length she wants" "choose the short handle with mina" "check the short mark with tom" "cut the short handle with tom")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
