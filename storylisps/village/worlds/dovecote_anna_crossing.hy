"One Crossing at a Time"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      anna (village.fact "anna-yu") cora (village.fact "cora-yu") shuttle (village.fact "anna-yu-thread-shuttle")
      home (village.one anna.id "home") row (village.one home.id "street") spinney (village.fact "church-spinney")
      pantry (village.fact "dovecote-pantry"))
(assert (= "weaver" (get anna.fields "role")))
(assert (= anna.id (cora.one "parent")))
(assert (= anna.id (shuttle.one "owner")))
(assert (= (village.initial-placement shuttle.id) #(home.id "hook")))
(assert (shuttle.allowed? "lend" anna.id))
(assert (not (shuttle.allowed? "take" cora.id)))
(assert (= "staff" (get pantry.fields "access")))
(assert (pantry.allowed? "manage" anna.id))
(assert (in spinney.id (row.targets "joins")))
(defn lesson-answer [w]
  (cond (in "finish-band" w.story) "Anna demonstrated the real thread while Cora marked each crossing; Anna kept the band and shuttle." (in "finish-paper" w.story) "Cora made a labeled paper crossing for the neighbor; Anna kept the band and shuttle." (in "choose-band" w.story) "Anna chose a real-band demonstration and kept her shuttle." (in "choose-paper" w.story) "Anna chose a paper practice and put her shuttle away." True "The group has not chosen a lesson."))
(defn crossing-answer [w]
  (cond (in "test-paper" w.story) "Cora passed one wide strip over the first and under the second." (in "test-band" w.story) "Cora followed the real thread with a loose card beside her place." True "The two views have not both been tried."))
(defn tool-answer [w]
  (cond (in "ask-shuttle" w.story) "Anna kept her own shuttle and did not offer the shuttle to anyone who asks." True "Anna has her shuttle."))
(defn neighbor-answer [w]
  (cond (in "ask-neighbor" w.story) "The neighbor wants to repeat the crossing at home; paper can travel while Anna keeps her tool." True "The neighbor’s later use has not been discussed."))

(setv story-type
 (connected-story "One Crossing at a Time" row.id
 "On Pear Tree Row, Anna and Cora are preparing to teach a neighbor how a thread crosses over and under. Anna has brought her own shuttle and a woven band; Cora has paper strips. One lesson can show the real thread, while the other gives the learner a wide piece to handle."
 "Try both views and choose a lesson for the neighbor."
 {"finish-band" #("finish-band" "Anna shows the real thread and keeps her band and shuttle.") "finish-paper" #("finish-paper" "Cora makes a paper crossing for the neighbor to take away.")}
 #(
  (Beat "ask-anna" "ask-anna" anna.id
   "Anna has brought a short woven band and her own thread shuttle out to Pear Tree Row. Cora wants to show a neighbor how a thread goes over and under. ‘I can demonstrate one crossing with the real band, or we can make a paper version with three wide strips,’ Anna says. ‘The real thread shows how the band is made; the paper gives another person room to try.’ She asks Cora to test both views before deciding what to teach."
   "Anna offers a real-thread demonstration or a wide paper practice." :pattern "ask ?thing about the band")
  (Beat "ask-cora" "ask-cora" cora.id
   "Cora puts a finger above one crossing on the band without pulling the thread. ‘I know the shuttle goes across, but I lose which side it should go on next,’ she says. Anna asks whether Cora wants to see the real movement or make a larger movement herself. ‘Can I try looking at both first?’ Cora asks. Anna agrees and keeps her shuttle in her own hand until the group chooses a lesson."
   "Cora wants to understand which side comes next and will compare the two views." :pattern "ask ?thing about the crossing" :after #("ask-anna"))
  (Beat "test-band" "test-band" anna.id
   "Anna holds the band still while Cora follows one thread over, then under. At the next crossing Cora loses her place. Anna places a small loose card beside the part already followed, without covering the thread. Cora can now return to the same point. ‘I can see the real thread, but I need something to keep my place,’ she says. Anna takes the card away and leaves the band unchanged for the choice."
   "Cora followed the real thread with a loose card marking her place." :pattern "test the band with ?thing" :after #("ask-cora"))
  (Beat "test-paper" "test-paper" cora.id
   "Cora lays three wide paper strips on the table. She passes one across the other two: over the first, under the second. Anna asks her to stop before pulling it tight. You can see the paper's edge on both sides, and Cora can undo the crossing without changing the woven band. ‘The paper is easier for my hand, but it doesn't show the small thread,’ she says. The trial tells the group what each lesson can offer."
   "Cora tried a wide paper crossing that can be undone without changing the band." :pattern "test the paper strips with ?thing" :after #("test-band"))
  (Beat "choose-band" "choose-band" anna.id
   "Anna chooses the real-band demonstration after Cora says she wants to see the thread move. Anna keeps the shuttle and offers Cora the place card. ‘You tell me when to pause. I'll move the thread; you can follow the crossing without handling my tool,’ she says. This early choice keeps the band as the lesson and leaves the paper strips unused for today. It gives the neighbor a close look but not a hand-made paper sample."
   "Anna chose the real band and kept her shuttle; Cora will call the pauses." :pattern "choose the real band with ?thing" :after #("test-paper") :group "lesson")
  (Beat "choose-paper" "choose-paper" anna.id
   "Anna chooses the wide paper practice after Cora says she wants to make a crossing herself. Anna puts her shuttle safely back in its case and offers Cora the three paper strips. Cora will move the wide strip while Anna names over and under. This early choice leaves the real band untouched and makes a practice piece the neighbor can handle, but it does not show the small thread moving in the band."
   "Anna chose a paper practice; her shuttle and real band remain with her." :pattern "choose the paper practice with ?thing" :after #("test-paper") :group "lesson")
  (Beat "try-band" "try-band" cora.id
   "Cora places the card beside the crossing she wants to follow. Anna moves the shuttle over one thread, pauses when Cora asks, and brings it under the next. The neighbor can see the same thread emerge on the other side. Cora moves the card only after the crossing is complete. ‘Now I know where I stopped,’ she says. Anna returns the shuttle to its case instead of offering it to someone who did not ask."
   "Anna moved the real thread while Cora marked each completed crossing." :pattern "teach with the real band to ?thing" :after #("choose-band"))
  (Beat "try-paper" "try-paper" cora.id
   "Cora passes the wide paper strip over the first and under the second. Anna asks the neighbor to point to the place where it changes sides. The neighbor points correctly, then asks to try. Cora offers the strip and keeps the other two still while they repeat the movement. They can lift and undo the paper without disturbing Anna's real band. Cora says the wide edge gave her room to see where her hand needed to go."
   "Cora and the neighbor each tried the over-and-under movement with paper." :pattern "teach the paper crossing with ?thing" :after #("choose-paper"))
  (Beat "finish-band" "finish-band" anna.id
   "Anna puts the shuttle away and Cora returns the place card. The neighbor describes the real thread going over and under without being given a piece of the band. The band remains whole, and Cora can ask for another close look another day. The lesson showed the real motion, but the neighbor will need permission and Anna there to handle the shuttle in a future lesson."
   "Anna kept the shuttle and band after a real-thread demonstration." :pattern "finish the real band lesson with ?thing" :after #("try-band") :group "ending")
  (Beat "finish-paper" "finish-paper" anna.id
   "Cora gives the neighbor the paper crossing to take away, and Anna keeps the real band and shuttle. The neighbor can undo and repeat the paper movement without asking for Anna's tool. Cora says the wide strip does not look exactly like the thread, so she adds OVER and UNDER beside the two crossings. The lesson produced a practice piece while leaving the original band untouched."
   "The neighbor kept a labeled paper practice piece; Anna kept the band and shuttle." :pattern "finish the paper lesson with ?thing" :after #("try-paper") :group "ending")
  (Beat "ask-shuttle" "ask-shuttle" anna.id
   "You ask to take the shuttle. Anna says it is hers and normally stays on a hook at home. She has brought it out herself, but will keep it unless she offers a loan for a particular task. Cora can point or handle the paper without taking it. You step back and let Anna show its flat shape in her palm. She says a tool can be part of a lesson without becoming something every visitor must handle."
   "Anna kept her own shuttle and offered a view rather than the shuttle to anyone who asks." :pattern "ask ?thing about the shuttle" :after #("ask-anna"))
  (Beat "ask-over" "ask-over" cora.id
   "Cora follows a single thread with her finger held just above the band. She says ‘over’ where it covers the crossing thread and ‘under’ where it disappears. Anna asks her not to pull the loose end while following. Cora tries again with a card beside the thread and can see the two different crossings. She says the words describe where the thread lies beside the other thread, not whether it is high or low in the room."
   "Cora practiced naming over and under without pulling the real thread." :pattern "ask ?thing what over means" :after #("ask-cora"))
  (Beat "ask-card" "ask-card" anna.id
   "Anna shows a loose card beside the band. You ask if it should cover the part Cora has already followed. Cora says that would hide her place when she looks back. Anna moves the card to the side, with one corner beside the last completed crossing. Now it marks the place without pressing on the thread. The card is their own scrap, not a fixture borrowed from the street or the nearby shop."
   "Anna placed a loose card beside, rather than on, the thread being followed." :pattern "ask ?thing about the place card" :after #("test-band"))
  (Beat "ask-reverse" "ask-reverse" cora.id
   "Cora turns the paper practice over and finds that the strip which was visible at one crossing is hidden on the other side. ‘Over here looks under there,’ she says. Anna agrees and asks which side they want the neighbor to look at first. Cora chooses the side facing the learner and turns it back before naming the two crossings. The practice can be reversed, but the group must say which view they mean."
   "Cora saw that over and under change when the paper practice is turned over." :pattern "ask ?thing to turn the paper over" :after #("test-paper"))
  (Beat "ask-break" "ask-break" anna.id
   "You ask what happens if a real thread catches while Anna shows the thread. ‘I stop and check it. I don't pull harder just to finish the lesson,’ she says. Cora practices saying stop and Anna takes her hand away from the shuttle. The paper strips are still available if the group wants to switch, but Anna will ask the learner first. A pause protects the band and means Anna will listen when Cora asks to stop."
   "Anna will stop the real demonstration if the thread catches or Cora asks." :pattern "ask ?thing about stopping" :after #("test-paper"))
  (Beat "ask-neighbor" "ask-neighbor" cora.id
   "Cora asks what the neighbor wants to do with the lesson afterward. The neighbor says they would like to repeat the crossing at home, not keep Anna's band. Cora notes that the paper version could be taken away, while the real version would need Anna and her shuttle again. Anna agrees to either choice and asks Cora not to promise a tool loan on her behalf. The two versions meet different needs after the visit."
   "The neighbor wants to repeat a crossing later; the paper can travel while Anna keeps her tool." :pattern "ask ?thing about the neighbor" :after #("test-paper"))
  (Beat "ask-order" "ask-order" anna.id
   "Anna shows the order without moving the shuttle: find the next thread, say over or under, make one crossing, then check where it comes out. Cora repeats the four parts and puts the place card down only after the crossing would be complete. You ask whether a learner must use those exact words. Anna says no; a clear way to distinguish the sides is enough. The group has a checkable order without requiring anyone to speak quickly."
   "Anna and Cora practiced finding, naming, crossing and checking one thread." :pattern "ask ?thing about the order" :after #("test-paper"))
  (Beat "ask-space" "ask-space" cora.id
   "Cora moves the paper strips away from the edge of the public path. A passer can walk between the table and the street without stepping over the pieces. Anna keeps the real band on her own side and the shuttle in its case. You try reaching the practice strip from the neighbor's place, and Cora adjusts the table so both can see. The check protects the shared path as well as the work on the table."
   "Cora left the public path clear and made the practice strip reachable." :pattern "ask ?thing about the table space" :after #("test-paper")))
 :rooms [row.id spinney.id]
 :cast {anna.id row.id cora.id row.id}
 :props {shuttle.id anna.id}
 :local {}
 :fixtures [shuttle.id]
 :aliases {anna.id #("anna") cora.id #("cora")}
 :answers {"lesson" lesson-answer "crossing" crossing-answer "tool" tool-answer "neighbor" neighbor-answer}
 :village village))
(setv entry-room row.id anchor-facts #("anna-yu" "cora-yu" "anna-yu-thread-shuttle" "dovecote-25-pear-tree-row" "pear-tree-row" "dovecote-pantry")
 walkthroughs {"finish-band" #("ask anna about the band" "ask cora about the crossing" "test the band with anna" "test the paper strips with cora" "choose the real band with anna" "teach with the real band to cora" "finish the real band lesson with anna") "finish-paper" #("ask anna about the band" "ask cora about the crossing" "test the band with anna" "test the paper strips with cora" "choose the paper practice with anna" "teach the paper crossing with cora" "finish the paper lesson with anna")})
(setv optional-walkthroughs {"finish-paper" #("ask anna about the band" "ask anna about the shuttle" "ask cora about the crossing" "ask cora what over means" "test the band with anna" "ask anna about the place card" "test the paper strips with cora" "ask cora to turn the paper over" "ask anna about stopping" "ask cora about the neighbor" "ask anna about the order" "ask cora about the table space" "choose the paper practice with anna" "teach the paper crossing with cora" "finish the paper lesson with anna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
