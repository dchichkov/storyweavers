"A key-shape demonstration outside the staff workshop."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) shop (v.fact "copper-key-box") walk (v.one shop.id "street") zaki (v.one shop.id "stewards")
 safa (v.fact "safa-ames") rack (v.fact "copper-key-box-blank-rack") peg (v.fact "copper-key-box-blank-rack-rack-peg")
 desk (v.fact "copper-key-box-cutting-desk") marker (v.fact "copper-key-box-cutting-desk-location-marker")
 tray (v.fact "copper-key-box-number-tray") scoop (v.fact "copper-key-box-number-tray-sorting-scoop")
 key (v.fact "copper-key-box-kit-bench-key")
 paper "key-shape-paper" long "key-shape-long" short "key-shape-short" slot "key-shape-slot" card "key-shape-card")
(assert (= (get shop.fields "access") "staff")) (assert (shop.allowed? "manage" zaki.id))
(assert (= (safa.one "parent") zaki.id))
(for [room [rack desk tray]] (assert (= (room.one "building") shop.id)))
(for [item [peg marker scoop key]] (assert (= (item.one "owner") shop.id))
 (assert (item.allowed? "shift" zaki.id)) (assert (not (item.allowed? "take" safa.id))))
(assert (= (v.initial-placement key.id) #(shop.id "hook")))

(defn lesson-answer [w]
 (cond (in "test-together" w.story) "Zaki and Safa use the paper shapes together at the public work board; the workshop tools stay inside."
       (in "take-paper-game" w.story) "Safa takes a separate paper game to show a visitor; it uses no real keys or workshop tools."
       (in "show-the-answer" w.story) "Zaki shows the tested paper arrangement and explains why the longer shape stops."
       True "Zaki and Safa have not chosen how to share the paper test."))
(defn test-answer [w]
 (if (in "compare-lengths" w.story) "The short paper shape reaches the end of the paper slot; the long shape stops at the closed end. Neither is a real key test." "The two paper shapes have not yet been compared in the slot."))
(defn choice-answer [w]
 (cond (in "choose-predict" w.story) "Safa chose to make a prediction before seeing the test."
       (in "choose-see" w.story) "Safa chose to watch the test first and explain the result afterward."
       True "Safa has not chosen whether to predict or watch first."))
(setv story-type
 (connected-story "The Slot on Paper" walk.id
  (+ "Outside " (get shop.fields "address") ", Safa has drawn a long shape and a short shape that she calls keys. Zaki says they can make a paper game about length, but the real workshop and its tools are for staff. Safa thinks the longer shape will reach farther through every slot. Zaki folds a paper strip with a closed end and asks whether she wants to make a guess before they test it or watch the test first.")
  "Help Safa choose how to begin, compare the paper shapes, and decide how to share the result."
  {"test-together" #("a-paper-test-for-two" "Safa places the short shape in the paper slot and stops at the closed end. Zaki asks what would happen with the long one; she tries it and shows where it stops. Both work with paper, away from the staff door.")
   "take-paper-game" #("a-game-that-travels" "Safa carries the separate paper shapes and folded slot to a visitor. The visitor makes a guess, then tries both. Zaki keeps the workshop tools inside, where staff can find them.")
   "show-the-answer" #("an-answer-with-a-test" "Zaki shows the two paper positions and asks Safa to point to the closed end. She explains why the longer shape stops there. Their answer is about the paper game, not a claim about a real lock.")}
  #((Beat "ask-safa" "ask-about-shapes" safa.id
     "‘A long one should go farther,’ Safa says, placing the two drawings end to end. Zaki agrees that it is longer but asks where a closed slot ends. Safa draws a line at one end of a folded strip. ‘If it can't go past that line, maybe the extra part stays outside.’ She wants to find out with the pieces rather than change her answer just because he asked."
     "Safa predicts that a longer shape may reach farther but notices the slot has a closed end." :pattern "ask ?thing about the shapes")
    (Beat "ask-zaki" "ask-about-workshop" zaki.id
     (+ "Zaki manages " shop.name " at " (get shop.fields "address") ". ‘The workshop is staff-only. The rack, cutting desk, and number tray stay inside. We can make this test from paper out here; it will not tell us whether any real key fits a lock.’ Safa agrees to keep the paper game on the clear side of Pond Walk. Zaki asks her not to put the strip across the staff door.")
     "Zaki keeps the staff workshop closed and offers a paper-only length game outside." :after #("ask-safa") :pattern "ask ?thing about the workshop")
    (Beat "make-paper" "make-the-paper-slot" safa.id
     "Safa folds a separate strip and closes one end with another small fold. She cuts two flat paper shapes with the same width, one longer than the other. Zaki checks that both fit into the opening without forcing the paper apart. They put a mark at the closed end where the tip can be seen. ‘Same opening, two lengths,’ Safa says. The shapes do not copy any real key."
     "Safa makes a closed paper slot and two equal-width shapes of different lengths." :after #("ask-zaki") :reveal #(#(paper walk.id) #(long walk.id) #(short walk.id) #(slot walk.id)) :pattern "make the paper slot with ?thing")
    (Beat "choose-predict" "choose-to-predict" safa.id
     "Safa chooses to guess before either shape goes into the slot. She points to the long one. ‘I think its tip will go farther, because there is more of it.’ Zaki writes her prediction on a separate card without saying whether it is right. Safa agrees to leave the mark there even if the test surprises her. The watch-first plan is set aside so they can compare the guess with the result."
     "Safa chooses and records a prediction before testing either shape." :after #("make-paper") :group "first-choice" :reveal #(#(card walk.id)) :pattern "choose to predict with ?thing")
    (Beat "choose-see" "choose-to-watch" safa.id
     "Safa decides she wants to watch both shapes before making a claim. ‘I don't have to guess first to be curious,’ she says. Zaki agrees and leaves the prediction card blank. They will describe what each shape does, then compare the two positions. The prediction-first plan is set aside for this round, and Safa can ask questions while watching."
     "Safa chooses to observe before making a claim; the prediction card remains blank." :after #("make-paper") :group "first-choice" :reveal #(#(card walk.id)) :pattern "choose to watch with ?thing")
    (Beat "test-short-predict" "try-short-after-guess" short
     "Safa slides the short paper shape into the folded slot. Its tip reaches the line at the closed end; a little paper remains outside. She marks that position on the prediction card, separate from her guess. Zaki asks her to leave the slot where it is for the second test. She withdraws the paper gently and checks that the fold still closes the same end."
     "After predicting, Safa records where the short shape reaches in the paper slot." :after #("choose-predict") :pattern "try the short shape after the guess with ?thing")
    (Beat "test-short-see" "try-short-before-claim" short
     "Safa slides the short paper shape into the folded slot and watches its tip reach the closed end. She marks the position on the blank card. ‘I saw where it stopped; I haven't said what the long one will do,’ she says. Zaki asks her to keep the folded slot in the same place. Safa withdraws the short paper gently so the fold stays closed."
     "Without a prior prediction, Safa records the short shape's position at the closed end." :after #("choose-see") :pattern "try the short shape before a claim with ?thing")
    (Beat "finish-predict" "compare-after-guess" safa.id
     "Safa slides in the longer paper. Its tip also stops at the closed end; more paper remains outside. She checks the mark from the short shape. Both tips reached the same line. Her prediction said the longer tip would go farther, so she draws a line from the guess to the different result. ‘Longer outside, same end inside,’ she says. Zaki thanks her for keeping the original guess visible."
     "The long and short tips both stop at the closed end; Safa preserves her different prediction." :after #("test-short-predict") :reveal #(#(slot walk.id)) :pattern "compare after the guess with ?thing")
    (Beat "finish-see" "compare-after-watching" safa.id
     "Safa slides in the longer paper and sees that its tip also stops at the closed end. More paper remains outside. She places the two marks side by side and makes her first claim: ‘Both reach the same end of this slot, but the long one sticks out farther.’ Zaki asks what the game says about real keys. ‘Nothing yet,’ Safa replies. ‘These are paper and the end is folded shut.’"
     "After observing both, Safa says the tips reach the same closed end while the longer shape protrudes." :after #("test-short-see") :reveal #(#(slot walk.id)) :pattern "compare after watching with ?thing")
    (Beat "compare-lengths" "record-the-comparison" zaki.id
     "Zaki asks Safa to show the short shape's mark and the long shape's mark without moving the slot. Both are at the closed end. She circles the equal tip positions and draws the extra length outside the fold. ‘Our answer has two parts,’ she says. ‘Same place for the tip; different amount outside.’ Zaki writes PAPER GAME beside it so a visitor will not mistake the demonstration for a test of a real key."
     "Both paper shapes reach the closed end; the long one leaves more paper outside." :after #("make-paper") :pattern "record the comparison with ?thing")
    (Beat "check-rack" "ask-about-blank-rack" zaki.id
     (+ "Zaki checks the " (peg.attribute "hue" "spring-morning") " rack peg at Blank Rack inside the staff workshop. It belongs to the workshop and stays on its shelf. ‘That peg keeps real blanks where staff expect them,’ he says. Safa suggests using a real blank for the game, then sees why it would be confused with actual work. They keep both paper shapes on the separate board outside.")
     "The staff rack peg and real blanks remain inside; the game uses separate paper shapes." :after #("make-paper") :pattern "ask ?thing about the blank rack")
    (Beat "check-desk" "ask-about-cutting-desk" zaki.id
     "The cutting desk's location marker stays on its staff shelf. Zaki explains that cutting a real key requires the proper work area and his responsibility, while the paper game only compares lengths. Safa asks whether they can use the desk for their strip. ‘We have enough space here,’ he says. They keep the doorway clear for the actual workshop and do not take the marker outside."
     "The paper game stays outside; the cutting desk and its marker remain for staff work." :after #("make-paper") :pattern "ask ?thing about the cutting desk")
    (Beat "check-tray" "ask-about-number-tray" zaki.id
     (+ "Zaki shows Safa the " (scoop.attribute "hue" "spring-morning") " sorting scoop at Number Tray from the doorway. It belongs to the workshop and may be shifted by him, not taken by her. He says it sorts actual work items and will stay on its shelf. Safa makes a small paper pocket for their shapes instead. She can carry the game without borrowing the workshop scoop.")
     "A separate paper pocket holds the game; the staff sorting scoop stays on its shelf." :after #("make-paper") :pattern "ask ?thing about the number tray")
    (Beat "practice-visitor" "practice-with-a-visitor" safa.id
     "You pretend to be a visitor who has not seen either test. Safa offers the paper slot and asks whether you want to guess first or watch. She waits for the answer, then lets you move each shape. Zaki watches the path while a person passes the workshop door. Safa stops the game until the path is clear. She says the visitor may change their mind after seeing the closed end; the old guess can stay on the card as part of the story."
     "Safa practices offering a visitor a choice and pauses the paper game for the public path." :after #("compare-lengths") :pattern "practice with a visitor and ?thing")
    (Beat "write-explanation" "write-paper-answer" zaki.id
     "Zaki writes SAME END, MORE OUTSIDE on a separate card. Safa checks it against the two paper marks. She adds PAPER SLOT so a reader knows what was tested. They place the card face down until a player wants to see the answer. Zaki keeps his bench key on its staff hook and makes no change to the real workshop equipment."
     "A separate answer card names the paper slot and the two observed positions." :after #("compare-lengths") :reveal #(#(card walk.id)) :pattern "write the paper answer with ?thing")
    (Beat "discuss-game" "discuss-the-game" safa.id
     "Safa looks at the marks from the test. ‘We could let people try with us, carry the paper game to a visitor, or show the answer and explain it,’ she says. Zaki asks which version leaves room for someone to choose a guess. Safa says the first two do, while the explanation is useful when a person wants the result rather than another turn. All three use paper and keep the workshop's real tools inside."
     "Safa can share the paper test, carry a game, or give an explanation." :after #("compare-lengths") :pattern "discuss the game with ?thing")
    (Beat "test-together" "run-the-paper-test" safa.id
     "Safa sets the paper slot at the side of Pond Walk. A visitor chooses the short shape and slides it to the closed end. Zaki asks where the longer tip might stop; the visitor tries it and points to the same line. Safa shows how much extra paper stays outside. They pause for someone passing the workshop, then begin another round without moving a staff tool or blocking the door."
     "Safa and Zaki share the paper test at the side of Pond Walk." :after #("discuss-game" "practice-visitor") :group "game-result" :reveal #(#(slot walk.id) #(long walk.id) #(short walk.id)) :pattern "run the paper test with ?thing")
    (Beat "take-paper-game" "carry-the-paper-game" safa.id
     "Safa folds the two shapes and the paper slot into a separate pocket. She tells Zaki she will show a visitor the game and bring the pieces back afterward. No real blank or staff tool goes with her. She keeps the answer card face down so the visitor can choose to guess first. Zaki remains responsible for the workshop; the public path is clear when Safa leaves."
     "Safa carries a separate paper game while Zaki keeps all workshop tools inside." :after #("discuss-game" "practice-visitor") :group "game-result" :reveal #(#(slot safa.id) #(long safa.id) #(short safa.id)) :pattern "carry the paper game with ?thing")
    (Beat "show-the-answer" "show-the-paper-answer" zaki.id
     "Zaki places the answer card beside the paper slot. Safa demonstrates each shape reaching the same closed end and points to the extra paper outside. A visitor asks whether a longer key always works in a real lock. Safa points to the words PAPER SLOT. ‘We tested this game,’ she says. Zaki leaves the workshop key and tools inside and keeps the path clear for the next person."
     "Zaki and Safa explain the tested paper result without claiming it proves a real key will fit." :after #("discuss-game" "write-explanation") :group "game-result" :reveal #(#(card walk.id) #(slot walk.id)) :pattern "show the paper answer with ?thing"))
  :rooms [walk.id shop.id rack.id desk.id tray.id] :closed [shop.id rack.id desk.id tray.id] :cast {zaki.id walk.id safa.id walk.id}
  :props {peg.id None marker.id None scoop.id None key.id None paper None long None short None slot None card None}
  :local {paper (Entity "item" "the paper strip" #("paper strip") "A separate strip for the paper game.") long (Entity "item" "the long paper shape" #("long shape") "One of two equal-width paper shapes.") short (Entity "item" "the short paper shape" #("short shape") "The shorter paper shape has the same width.") slot (Entity "feature" "the closed paper slot" #("slot") "A folded paper slot has a visible closed end.") card (Entity "item" "the paper game card" #("card") "A separate card can record a guess or the paper result.")}
  :fixtures [peg.id marker.id scoop.id key.id paper long short card]
  :aliases {zaki.id #("zaki") safa.id #("safa") peg.id #("rack peg") marker.id #("desk marker") scoop.id #("sorting scoop") key.id #("bench key")}
  :answers {"how is the paper game shared" lesson-answer "what did the paper test show" test-answer "how did safa begin" choice-answer "where is the long paper shape" (fn [w] (at-item w long)) "where is the workshop key" (fn [w] (at-item w key.id))}
  :village v))
(defclass PaperSlot [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-lengths") (not (or (in "finish-predict" self.story) (in "finish-see" self.story))))
    "Choose how to begin and compare both paper shapes first.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-lengths") (not (or (in "finish-predict" self.story) (in "finish-see" self.story))))
   (self.toward-beat (if (in "choose-see" self.story) "finish-see" "finish-predict"))
   (.toward-beat (super) id))))
(setv story-type PaperSlot)
(setv entry-room walk.id anchor-facts #("copper-key-box" "zaki-ames" "safa-ames" "copper-key-box-blank-rack-rack-peg" "copper-key-box-cutting-desk-location-marker" "copper-key-box-number-tray-sorting-scoop" "copper-key-box-kit-bench-key"))
(setv walkthroughs {"test-together" #("Ask Safa Ames about the shapes." "Ask Zaki Ames about the workshop." "Make the paper slot with Safa Ames." "Choose to predict with Safa Ames." "Try the short shape after the guess with the short paper shape." "Compare after the guess with Safa Ames." "Record the comparison with Zaki Ames." "Discuss the game with Safa Ames." "Practice with a visitor and Safa Ames." "Run the paper test with Safa Ames.")
 "take-paper-game" #("Ask Safa Ames about the shapes." "Ask Zaki Ames about the workshop." "Make the paper slot with Safa Ames." "Choose to predict with Safa Ames." "Try the short shape after the guess with the short paper shape." "Compare after the guess with Safa Ames." "Record the comparison with Zaki Ames." "Discuss the game with Safa Ames." "Practice with a visitor and Safa Ames." "Carry the paper game with Safa Ames.")
 "show-the-answer" #("Ask Safa Ames about the shapes." "Ask Zaki Ames about the workshop." "Make the paper slot with Safa Ames." "Choose to predict with Safa Ames." "Try the short shape after the guess with the short paper shape." "Compare after the guess with Safa Ames." "Record the comparison with Zaki Ames." "Discuss the game with Safa Ames." "Write the paper answer with Zaki Ames." "Show the paper answer with Zaki Ames.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
