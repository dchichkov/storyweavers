"Ada lends her dibber to test a planting guide."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) dibber (village.fact "ada-firth-sowing-dibber") ada (village.fact "ada-firth")
      mina (village.fact "mina-dari") salim (village.fact "salim-dari") bed (village.fact "bed-three")
      shed (village.fact "alderbank-garden-shed") street (village.one bed.id "street")
      tray "dibber-practice-tray" paper "dibber-practice-paper" card "dibber-count-card" row "dibber-test-row")
(assert (= (dibber.one "owner") ada.id))
(assert (= (get dibber.fields "use") "plant"))
(assert (dibber.allowed? "lend" ada.id))
(assert (not (dibber.allowed? "take" mina.id)))
(assert (= (get bed.fields "access") "public"))
(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "manage" salim.id))
(setv entry-room street.id anchor-facts #("ada-firth-sowing-dibber" "ada-firth" "mina-dari" "salim-dari" "bed-three" "alderbank-garden-shed" "alder-close"))
(defn outcome [w]
 (cond (in "soil-finished" w.story) "Mina made six shallow practice holes in the tray and returned Ada's dibber. No seeds were sown."
       (in "paper-finished" w.story) "Mina marked six places on paper. The soil stays untouched and Ada keeps her dibber."
       True "The group has not finished the chosen spacing practice."))
(defn loan [w]
 (cond (in "soil-choice" w.story) "Ada lent her dibber for the tray practice and asked Mina to return it."
       (in "paper-choice" w.story) "Mina chose paper; Ada keeps her dibber."
       True "Ada has offered a limited loan or a paper-only practice."))
(setv story-type
 (connected-story "Six Marks Before Seeds" street.id
  "Ada has brought her sowing dibber to Garden Bed Three. Mina wants to practice making six separate places, but no seeds are ready for this lesson. Salim can bring a tray of loose soil, or they can work on paper and leave the soil untouched. Ada owns the dibber and will lend it only for the tray practice."
  "Compare a soil practice with a paper plan, choose one, and count the six places without pretending seeds were sown."
  {"soil-finished" #("soil-practice" "Mina practiced six holes and returned the tool.") "paper-finished" #("paper-practice" "Mina made six paper marks and left the soil untouched.")}
  #((Beat "heard" "ask-tool" ada.id
      "Ada shows the dibber she uses for making planting holes. ‘It is mine. I can lend it to Mina for one tray practice if she returns it afterward.’ Mina asks if she has to use the soil. Salim says paper circles can practice a count without touching soil. The group will meet at the public bed; the shed remains staff space."
      "Ada offered a limited tool loan or a paper-only practice." :pattern "ask ?thing about the dibber")
    (Beat "move" "walk-bed" ada.id
      "Ada brings the group to public Garden Bed Three. Salim sets a shallow tray of loose soil beside a sheet of paper. He leaves the shed's bed marker where it is and does not open the staff shed. Ada keeps her dibber in hand until Mina chooses whether she wants the loan."
      "The group reached the public bed with separate soil and paper for practice." :after #("heard") :reveal #(#(ada.id bed.id) #(mina.id bed.id) #(salim.id bed.id) #(tray bed.id) #(paper bed.id) #(row bed.id) #(card bed.id)) :pattern "walk to the bed with ?thing")
    (Beat "count" "count-spaces" paper
      "Mina draws six circles on the paper without opening any seed tin. Salim asks her to count from the far end; she still gets six. Ada asks her to look at the gaps too, because counting six does not prove the places are evenly spaced. Mina shifts one paper circle and keeps the soil tray untouched."
      "Mina counted six paper places and adjusted one gap." :after #("move") :pattern "count the places on ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" ada.id
      "Ada says the dibber is hers and is kept at her home when not in use. She brought it for this lesson and can lend it to Mina for the soil tray. Mina should return it directly afterward; the offer does not permit taking it away. Mina repeats the agreement before choosing a method."
      "Ada owns the dibber and offers a limited loan." :after #("count") :pattern "ask ?thing who owns the dibber")
    (Beat "ask-soil-detail" "ask-soil-detail" salim.id
      "Salim brought loose soil in a shallow tray so practice need not disturb the actual bed. No seeds are in it. After a soil lesson he can smooth it, which removes the holes. Mina asks if that means the practice is lost. Ada says the movement and count can be remembered on the card, even though the holes are temporary."
      "The soil tray contains no seeds and can be smoothed after practice." :after #("count") :pattern "ask ?thing about the soil tray")
    (Beat "ask-paper-detail" "ask-paper-detail" mina.id
      "Mina likes that paper marks can be kept and counted again. She also wants to know how the dibber feels in soil. Ada says neither method is a full planting lesson today: paper shows a count, while the tray offers a movement. The group can choose one and leave the other for later."
      "Paper preserves the marks but does not give the feel of the tool." :after #("count") :pattern "ask ?thing about the paper")
    (Beat "ask-count-detail" "ask-count-detail" salim.id
      "Salim points to each circle from the near end, then lets Mina count from the far end. Both get six. Ada asks whether this proves the spaces are equal. Mina says no; they must look at the gaps separately. Salim likes that the group can notice a count and a spacing question without confusing them."
      "Counting checks the number; looking at gaps is a separate check." :after #("count") :pattern "ask ?thing why count twice")
    (Beat "ask-gap-detail" "ask-gap-detail" ada.id
      "Ada compares the paper gaps with a finger. One is smaller, and Mina moves that circle. Ada says a real row needs spacing chosen for the actual planting; six circles here are a practice, not a rule for every seed. Salim agrees to leave the public bed marker in place while they work beside it."
      "The practice gap is not a universal planting rule." :after #("count") :pattern "ask ?thing about the gaps")
    (Beat "ask-stop-detail" "ask-stop-detail" mina.id
      "Mina says she wants to stop after six places rather than keep pressing until the tray is full. Ada will ask her to look before making another. Salim can count without rushing her. Mina likes having a definite end to the lesson, and the group agrees that anyone can pause the practice sooner."
      "Mina will stop at six and can pause earlier." :after #("count") :pattern "ask ?thing when to stop")
    (Beat "ask-depth-detail" "ask-depth-detail" ada.id
      "Ada holds her hand over the tray and shows how to press straight down. “Stop if the soil is hard,” she says. Mina asks whether a deeper hole is always better. Ada says the depth depends on the plant. There are no seeds in this tray."
      "The tray lesson uses gentle shallow holes, with no planting claim." :after #("count") :pattern "ask ?thing about pressing")
    (Beat "ask-marker-detail" "ask-marker-detail" salim.id
      "Salim points to the marker belonging to the garden shed. He can shift it, but there is room for the tray without moving it. Mina asks whether the marker identifies the practice row. Salim says it marks the garden bed, not the loose tray. They leave it visible and untouched."
      "The shed marker identifies the bed and remains in place." :after #("count") :pattern "ask ?thing about the bed marker")
    (Beat "ask-record-detail" "ask-record-detail" mina.id
      "Mina wants a card that says what the group actually did. If the tray is used, it can record six holes and an uneven gap. If paper is chosen, it can say six marks with no seeds. Ada suggests writing the method as well as the count, so a later reader does not mistake the paper for a planted row."
      "The card will name the method and distinguish practice from sowing." :after #("count") :pattern "ask ?thing about the count card")
    (Beat "ask-return-detail" "ask-return-detail" ada.id
      "Ada asks Mina to hand the dibber back if she borrows it. “If you leave it on the bed, I won't know you're done.” Mina agrees. If she chooses paper, Ada keeps the tool. Salim offers to smooth the tray."
      "A soil loan ends with a direct return; Salim will smooth the tray." :after #("count") :pattern "ask ?thing about returning the tool")
    (Beat "choice" "ask-choice" mina.id
      "Mina can use Ada's dibber in the soil tray, which lets her feel how a hole is made but needs the tray smoothed afterward. Or she can mark the six places on paper, leaving the soil untouched but missing that feel. Ada will keep the dibber if Mina chooses paper. Salim confirms there are no seeds in the practice tray."
      "Mina can practice holes in soil or leave the soil untouched with paper marks." :after #("count") :pattern "ask ?thing which practice to use")
    (Beat "soil-choice" "choose-soil" ada.id
      "Mina chooses soil and asks Ada to lend the dibber. Ada agrees to lend it for this tray only and puts it within Mina's reach. Salim steadies the tray, leaving his fingers away from the places Mina will mark. They agree the tool goes directly back to Ada when the practice ends."
      "Ada lent her dibber for one soil-tray practice." :after #("choice") :group "practice" :reveal #(#(dibber.id bed.id)) :pattern "ask ?thing to lend the dibber")
    (Beat "soil-test" "make-holes" dibber.id
      "Mina presses the dibber lightly into the first place and lifts it straight out. She continues along the row while Salim counts, stopping at six. Ada asks her to look before making a seventh. Mina sees six shallow holes and puts the tool down. There are no seeds in them; they are a way to practice a movement and a count."
      "Mina made six shallow practice holes, with no seeds." :after #("soil-choice") :pattern "make six holes with ?thing")
    (Beat "soil-check" "check-holes" salim.id
      "Salim points from one end while Mina counts from the other. Both get six. One gap is smaller than the others, so Mina marks it on the card rather than claiming the practice was perfect. Ada says the tray can be smoothed after they have looked; the real bed and its marker remain undisturbed."
      "The group counted six holes and recorded one smaller gap." :after #("soil-test") :pattern "check the holes with ?thing")
    (Beat "soil-finished" "return-tool" ada.id
      "Mina returns the dibber directly to Ada. Salim smooths the tray, so the practice holes no longer remain; no seeds were lost because none were used. Mina keeps the card noting the smaller gap. She has felt the tool in soil, while accepting that the practice must be made again if she wants to show the holes later."
      "Mina returned Ada's dibber and Salim smoothed the practice tray." :after #("soil-check") :reveal #(#(dibber.id ada.id) #(card mina.id)) :pattern "return the dibber to ?thing")
    (Beat "paper-choice" "choose-paper" mina.id
      "Mina chooses to keep the soil untouched and work on paper. Ada retains her dibber. Salim offers a pencil and asks Mina to draw six separate places, leaving enough blank paper to count from either end. The group will have a plan to keep, but Mina will not have felt the tool in soil today."
      "Mina chose a paper plan and Ada kept her dibber." :after #("choice") :group "practice" :pattern "choose paper with ?thing")
    (Beat "paper-test" "mark-paper" paper
      "Mina draws six clear circles and passes the paper to Salim. He counts from the far end, then points to a smaller gap. Mina rubs out that circle and draws it again. Ada checks that the count is still six. The soil tray stays untouched and no seeds have been used."
      "Mina revised a gap on the paper while keeping six places." :after #("paper-choice") :pattern "mark six places on ?thing")
    (Beat "paper-check" "check-paper" salim.id
      "Salim reads the paper back to Mina: six practice places, no seeds sown. Mina writes those words on the card. Ada says a future row will need its own spacing check; the picture is a counting aid, not a promise about every plant. Salim leaves the real bed marker where it was."
      "The paper is labeled as a six-place practice rather than a sown row." :after #("paper-test") :pattern "check the paper with ?thing")
    (Beat "paper-finished" "save-paper" mina.id
      "Mina keeps the six-place paper and its card. Ada puts her dibber away without lending it, and Salim carries the untouched soil tray back. The group has a repeatable paper guide but has not practiced the feel of the tool. Mina can ask for a tray lesson another day."
      "Mina kept a paper plan; Ada kept the dibber and the soil stayed untouched." :after #("paper-check") :reveal #(#(paper mina.id) #(card mina.id) #(dibber.id ada.id)) :pattern "save the paper with ?thing"))
  :rooms [street.id bed.id] :cast {ada.id street.id mina.id street.id salim.id street.id}
  :props {dibber.id ada.id tray None paper None card None row None}
  :local {tray (Entity "feature" "the soil tray" #("tray") "A shallow tray of loose soil for practice.") paper (Entity "item" "the practice paper" #("paper") "Paper for six circles.") card (Entity "item" "the count card" #("card") "A record of the count and any uneven gap.") row (Entity "feature" "the practice row" #("row") "A short row for comparing six places.")}
  :fixtures [dibber.id tray paper card row] :aliases {ada.id #("ada") mina.id #("mina") salim.id #("salim") dibber.id #("dibber") bed.id #("bed")}
  :answers {"how were the places practiced" outcome "what was agreed about the dibber" loan "where is the dibber" (fn [w] (at-item w dibber.id)) "where is the count card" (fn [w] (at-item w card))} :village village))
(defclass DibberPractice [story-type]
 (setv import-views {#("alderbank-mei" "mei-row-guide") (ItemView "borrowed-mei-guide" (Entity "item" "Mei's row guide" #("row guide" "guide") "Six separate circles that can be counted from either end."))}
       beats (+ story-type.beats #((Beat "used-mei-guide" "use-mei-guide" mina.id
         "You show Mei's row guide to Mina. She counts the six circles from each end, then points to the spaces between them. Ada says the guide is a way to practice a count, not a rule for every plant. Mina draws a separate gap mark on the count card and returns the guide to you."
         "Mina used Mei's guide to count six and marked a gap on the card." :after #("count") :carry #("borrowed-mei-guide") :reveal #(#(card row)) :pattern "show the row guide to ?thing")))
       answers (| story-type.answers {"how did mei's row guide help" (fn [w] (if (in "used-mei-guide" w.story) "Mina counted six circles and marked a gap on the count card." "Mina has not used Mei's row guide."))})))
(setv story-type DibberPractice)
(setv walkthroughs {"soil-finished" #("ask ada about the dibber" "walk to the bed with ada" "go to garden bed three" "count the places on paper" "ask mina which practice to use" "ask ada to lend the dibber" "make six holes with dibber" "check the holes with salim" "return the dibber to ada")
 "paper-finished" #("ask ada about the dibber" "walk to the bed with ada" "go to garden bed three" "count the places on paper" "ask mina which practice to use" "choose paper with mina" "mark six places on paper" "check the paper with salim" "save the paper with mina")})
(setv optional-walkthroughs {"paper-finished" #("ask ada about the dibber" "walk to the bed with ada" "go to garden bed three" "count the places on paper" "ask ada who owns the dibber" "ask salim about the soil tray" "ask mina about the paper" "ask salim why count twice" "ask ada about the gaps" "ask mina when to stop" "ask ada about pressing" "ask salim about the bed marker" "ask mina about the count card" "ask ada about returning the tool" "ask mina which practice to use" "choose paper with mina" "mark six places on paper" "check the paper with salim" "save the paper with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
