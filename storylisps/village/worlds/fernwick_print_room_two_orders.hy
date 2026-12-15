"A print proof with a choice about which instruction comes first."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) room (v.fact "cress-print-room") road (v.one room.id "street") miles (v.one room.id "stewards")
 beth (v.fact "beth-knox") ewan (v.fact "ewan-knox")
 desk (v.fact "cress-print-room-stamp-desk") marker (v.fact "cress-print-room-stamp-desk-location-marker")
 drawer (v.fact "cress-print-room-type-drawer") tab (v.fact "cress-print-room-type-drawer-index-tab")
 cord (v.fact "cress-print-room-drying-cord") cord-marker (v.fact "cress-print-room-drying-cord-location-marker")
 key (v.fact "cress-print-room-kit-bench-key")
 first "print-order-first" second "print-order-second" card "print-order-card" board "print-order-board" mark "print-order-mark")
(assert (= (get room.fields "access") "staff")) (assert (room.allowed? "manage" miles.id))
(assert (in miles.id (ewan.targets "parent"))) (assert (in beth.id (miles.targets "housemate")))
(for [item [marker tab cord-marker key]] (assert (= (item.one "owner") room.id))
 (assert (item.allowed? "shift" miles.id)) (assert (not (item.allowed? "take" ewan.id))))
(assert (= (v.initial-placement key.id) #(room.id "hook")))

(defn plan-answer [w]
 (cond (in "show-both" w.story) "Miles shows both instruction orders together and asks readers which they can follow."
       (in "give-one" w.story) "Miles prints the order readers tested first, with the other proof kept for comparison."
       (in "ask-later" w.story) "Miles keeps both proofs and asks a later reader before choosing an order."
       True "Miles has not chosen how to use the two proofs."))
(defn choice-answer [w]
 (cond (in "choose-read" w.story) "Ewan chose to read the instructions before trying the task."
       (in "choose-try" w.story) "Ewan chose to try the task first, then compare the written order."
       True "Ewan has not chosen how to begin the test."))
(defn finding-answer [w]
 (if (in "compare-orders" w.story) "Both proofs name the same two actions, but only one says to clear the table before laying down the paper." "The two instruction orders have not yet been compared."))
(setv story-type
 (connected-story "First Clear the Table" road.id
  (+ "Miles is preparing a short instruction card outside " (get room.fields "address") ". One proof says CLEAR THE TABLE, THEN LAY THE PAPER. The other puts those actions in the opposite order. Beth says both contain the right words; Ewan thinks the order changes what a reader does. The print room itself is staff-only. Miles offers to bring the proofs out and asks Ewan whether he wants to read first or try the task before seeing either card.")
  "Help Miles test the two instruction orders and decide how to share them."
  {"show-both" #("two-orders-for-a-reader" "A visitor reads both cards, clears the table, and lays down the paper. Ewan asks which order made that easy. The visitor points to the first card and explains why the second caused a pause.")
   "give-one" #("one-tested-order" "Miles gives the tested card to Beth, who clears a space before laying down a sheet. The second proof stays with him so he can explain what changed rather than pretending there was only one version.")
   "ask-later" #("two-proofs-kept" "Miles keeps both proofs with the test note. Ewan folds away the practice paper. The choice can wait for another reader without losing what the first tests showed.")}
  #((Beat "ask-miles" "ask-about-proofs" miles.id
     "‘The words are all there on both,’ Miles says. ‘But if the paper is already on a crowded table, clearing the table next could mean moving the paper again.’ Beth says a person may know to clear first even if the card says otherwise. Ewan asks to test a reader rather than settle it by argument. Miles agrees and says he will bring the two proofs outside the staff room."
     "Miles and Beth disagree about whether the order matters; Ewan offers a reader test." :pattern "ask ?thing about the proofs")
    (Beat "ask-access" "ask-about-print-room" miles.id
     (+ "The workshop at " (get room.fields "address") " is for staff. Miles manages it and keeps the bench key on its hook inside. He checks the stamp desk marker and type drawer before bringing out two separate proofs. Neither the key nor a type piece goes to Ewan. Beth sets a separate work board on the clear side of Fern Road, leaving the door free for Miles to return to his work.")
     "Miles brings two proofs out himself while the staff key and equipment remain inside." :after #("ask-miles") :reveal #(#(first road.id) #(second road.id) #(board road.id)) :pattern "ask ?thing about the print room")
    (Beat "ask-ewan" "ask-about-testing" ewan.id
     "Ewan wants to know whether the words help before someone sees what is on the board. ‘I can read a card first and then try,’ he says, ‘or I can try the task without a card and tell you what I needed.’ Beth asks him not to do both at once, because they will not know which part helped. Miles puts the proofs face down until Ewan chooses how to begin."
     "Ewan can test a written order first or try the task before reading." :after #("ask-access") :pattern "ask ?thing about testing")
    (Beat "choose-read" "choose-to-read" ewan.id
     "Ewan chooses to read before moving anything. Miles turns one proof face up and keeps the other face down. Beth asks him to say what he expects to do before touching the paper. ‘Clear first, then lay it down,’ Ewan reads. They set aside the try-first path for this round so the first action can be connected to the words he saw."
     "Ewan chooses to read the first proof before trying the task." :after #("ask-ewan") :group "first-choice" :pattern "choose to read with ?thing")
    (Beat "choose-try" "choose-to-try" ewan.id
     "Ewan chooses to try the task without seeing a proof. Miles keeps both cards face down. Ewan asks what they need to do; Beth says only that he should put a sheet on the crowded board so it can be read. Ewan can decide what to move first. They set aside the read-first path for this round, and Miles will show the proofs afterward."
     "Ewan chooses to try placing the paper before reading either proof." :after #("ask-ewan") :group "first-choice" :pattern "choose to try with ?thing")
    (Beat "read-first" "read-before-moving" ewan.id
     "Ewan reads CLEAR THE TABLE, THEN LAY THE PAPER. He moves the loose scraps off the work board, then lays down one sheet. Beth asks whether he would have cleared it without the instruction. ‘Maybe, but the card told me when,’ he says. Miles writes READ FIRST on a separate note so this trial will not be confused with an unprompted one."
     "After reading the first proof, Ewan clears the board before placing paper." :after #("choose-read") :reveal #(#(card road.id)) :pattern "follow the first proof with ?thing")
    (Beat "try-first" "try-before-reading" ewan.id
     "Ewan tries to lay the sheet on the crowded board. One corner rests on a scrap and will not lie flat. He lifts the sheet, clears the scraps, and tries again. Beth asks what changed. ‘I needed the table clear before the paper could stay down,’ Ewan says. Miles writes TRIED FIRST on a separate note, then shows him the two proofs without changing the board."
     "Without a proof, Ewan discovers the need to clear the board before the sheet lies flat." :after #("choose-try") :reveal #(#(card road.id)) :pattern "try the task first with ?thing")
    (Beat "compare-orders" "compare-the-proofs" ewan.id
     "Ewan reads both cards. The same two actions appear, but one puts the sheet down before clearing. He follows that order once on a reset board and has to lift the sheet again. The clear-first card avoids that extra move in this test. Beth says a reader might still understand the intended order, but she agrees the first card does less guessing for them. Miles writes the finding without calling the second card impossible to read."
     "The clear-first order avoids moving the sheet twice in the tested task." :after #("ask-ewan") :pattern "compare the proofs with ?thing")
    (Beat "check-desk" "ask-about-stamp-desk" miles.id
     (+ "Miles checks the " (marker.attribute "hue" "spring-morning") " location marker at Stamp Desk inside. It belongs to the print room and stays on its staff shelf. He says the marker tells him where to return the proof materials, not which wording is best. Ewan waits outside and keeps the separate test board clear of the door. Miles brings back a clean scrap for the next reader note.")
     "The staff stamp-desk marker stays in place while a separate scrap records the test." :after #("compare-orders") :pattern "ask ?thing about the stamp desk")
    (Beat "check-drawer" "ask-about-type-drawer" miles.id
     "Miles points to the type drawer and its index tab from the staff doorway. He explains that the tab identifies the letters' storage place; it is not a loose label for the public proof. Beth suggests writing FIRST and SECOND on separate paper slips instead. Ewan places one slip beside each proof. The tab remains inside, and the proofs can be compared without taking any type from the workshop."
     "Separate FIRST and SECOND slips distinguish the proofs while the staff index tab stays in its drawer." :after #("compare-orders") :pattern "ask ?thing about the type drawer")
    (Beat "check-cord" "ask-about-drying-cord" miles.id
     "Miles checks the drying cord marker inside. It belongs to the print room and stays on its shelf. He says a proof needs time to dry before he stacks it with another sheet; otherwise the fresh mark could mark the other sheet. Ewan asks whether they should hang the public card on the staff cord. Miles offers to do that himself, then bring the dry card outside. Visitors do not need to enter or shift the marker."
     "Miles controls the staff drying place and will bring a dry proof out himself." :after #("compare-orders") :pattern "ask ?thing about the drying cord")
    (Beat "practice-reader" "try-a-reader" beth.id
     "Beth resets the work board and reads the clear-first proof as if she has not seen the test. She removes the scraps, lays down the sheet, and stops. Ewan asks her to explain what told her to clear first. Beth points to the first line. She still thinks some people would have inferred the order, but says the card no longer asks them to do so. Miles records her account separately from Ewan's first trial."
     "Beth follows the clear-first proof and explains how its first line guided her." :after #("compare-orders") :pattern "try a reader with ?thing")
    (Beat "make-comparison" "prepare-both-proofs" miles.id
     "Miles sets the two proofs side by side on the separate board with FIRST and SECOND slips. Ewan checks that a passerby can read them without standing in the doorway. Beth adds a question on a separate card: WHICH WOULD YOU FOLLOW FIRST? The card does not say that one reader answer settles every case. Miles keeps the original staff type and marker inside."
     "Both proofs can be shown together with a question, outside the staff doorway." :after #("compare-orders") :reveal #(#(mark road.id)) :pattern "prepare both proofs with ?thing")
    (Beat "prepare-one" "prepare-one-proof" miles.id
     "Miles takes the clear-first proof inside to dry on the staff cord, then brings it back. Beth reads it once more and checks that the two actions are on separate lines. Ewan keeps the other proof in a paper sleeve, so the reason for the change remains available. Miles will not throw away the comparison simply because the group chooses one card for today's use."
     "Miles prepares the clear-first proof while retaining the other for comparison." :after #("compare-orders") :pattern "prepare one proof with ?thing")
    (Beat "discuss-proof" "discuss-the-proof" miles.id
     "The group considers showing both orders, using the clear-first card, or keeping both until a later reader can try. Beth says a single card helps a person who needs an instruction now. Ewan says showing both helps someone see why the order matters. Miles points to the next booking and says a later test is possible if they do not need to publish today. All three options preserve the first test and leave the staff room under his care."
     "Miles can show both proofs, use the tested order, or wait for a later reader." :after #("compare-orders") :pattern "discuss the proof with ?thing")
    (Beat "show-both" "show-both-proofs" miles.id
     "Miles places the two proofs and their separate question at the clear side of Fern Road. A visitor reads them in either order and tries the task on the reset board. Ewan notes which instruction the visitor follows and asks before recording their words. Beth can point to the different order without taking a type piece outside. When the short test ends, Miles will bring both proofs back to the staff room."
     "Miles shows both proofs for a visitor to compare without entering the workshop." :after #("discuss-proof" "make-comparison") :group "result" :reveal #(#(first road.id) #(second road.id) #(mark road.id)) :pattern "show both proofs with ?thing")
    (Beat "give-one" "give-the-tested-proof" beth.id
     "Miles gives Beth the clear-first proof for the agreed activity. She reads it and clears the board before putting down the paper. Ewan keeps the other proof in its sleeve so the group can still explain why the order was chosen. Miles records which separate proof left his hands; the staff key and type remain inside. The reader has a direct instruction, while the comparison is not lost."
     "Beth receives the tested clear-first proof; Miles retains the other version." :after #("discuss-proof" "prepare-one" "practice-reader") :group "result" :reveal #(#(first beth.id) #(second miles.id)) :pattern "give the tested proof to ?thing")
    (Beat "ask-later" "keep-proofs-for-later" miles.id
     "Miles places both proofs and the test note in a separate sleeve and brings them into the staff room. Ewan clears the public board and leaves the doorway free. Beth agrees to find another reader later; no card is called best for everyone today. Miles keeps the staff key on its hook and can take out the two proofs together when the next test is arranged."
     "Miles keeps both proofs and the test note for another reader." :after #("discuss-proof") :group "result" :reveal #(#(first room.id) #(second room.id) #(card room.id)) :pattern "keep the proofs for later with ?thing"))
  :rooms [road.id room.id desk.id drawer.id cord.id] :closed [room.id desk.id drawer.id cord.id] :cast {miles.id road.id beth.id road.id ewan.id road.id}
  :props {marker.id None tab.id None cord-marker.id None key.id None first None second None card None board None mark None}
  :local {first (Entity "item" "the clear first proof" #("first proof") "The card says to clear the table before laying down the paper.") second (Entity "item" "the paper first proof" #("second proof") "The card names the same actions in the opposite order.") card (Entity "item" "the test note" #("note") "A separate note records whether Ewan read or tried first.") board (Entity "feature" "the practice board" #("board") "A small board stands outside the staff door.") mark (Entity "feature" "the comparison question" #("question") "A question invites a reader to compare the two orders.")}
  :fixtures [marker.id tab.id cord-marker.id key.id first second card] :open-holders {board "on"}
  :aliases {miles.id #("miles") beth.id #("beth") ewan.id #("ewan") marker.id #("desk marker") tab.id #("index tab") cord-marker.id #("cord marker") key.id #("bench key")}
  :answers {"how are the proofs used" plan-answer "how did ewan begin" choice-answer "what did the order test show" finding-answer "where is the first proof" (fn [w] (at-item w first)) "where is the bench key" (fn [w] (at-item w key.id))}
  :village v))
(defclass PrintOrder [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-orders") (not (or (in "read-first" self.story) (in "try-first" self.story)))) "Choose and complete a first test before comparing the proofs.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-orders") (not (or (in "read-first" self.story) (in "try-first" self.story))))
   (self.toward-beat (if (in "choose-try" self.story) "try-first" "read-first")) (.toward-beat (super) id))))
(setv story-type PrintOrder entry-room road.id anchor-facts #("cress-print-room" "miles-knox" "beth-knox" "ewan-knox" "cress-print-room-stamp-desk-location-marker" "cress-print-room-type-drawer-index-tab" "cress-print-room-drying-cord-location-marker" "cress-print-room-kit-bench-key"))
(setv walkthroughs {"show-both" #("Ask Miles Knox about the proofs." "Ask Miles Knox about the print room." "Ask Ewan Knox about testing." "Choose to read with Ewan Knox." "Follow the first proof with Ewan Knox." "Compare the proofs with Ewan Knox." "Discuss the proof with Miles Knox." "Prepare both proofs with Miles Knox." "Show both proofs with Miles Knox.")
 "give-one" #("Ask Miles Knox about the proofs." "Ask Miles Knox about the print room." "Ask Ewan Knox about testing." "Choose to read with Ewan Knox." "Follow the first proof with Ewan Knox." "Compare the proofs with Ewan Knox." "Discuss the proof with Miles Knox." "Prepare one proof with Miles Knox." "Try a reader with Beth Knox." "Give the tested proof to Beth Knox.")
 "ask-later" #("Ask Miles Knox about the proofs." "Ask Miles Knox about the print room." "Ask Ewan Knox about testing." "Choose to read with Ewan Knox." "Follow the first proof with Ewan Knox." "Compare the proofs with Ewan Knox." "Discuss the proof with Miles Knox." "Keep the proofs for later with Miles Knox.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
