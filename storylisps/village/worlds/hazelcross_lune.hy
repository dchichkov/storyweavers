"Deniz gives Lune a choice during a quiet care visit."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) lune (village.fact "hazelcross-lune") brush (village.fact "hazelcross-lune-brush")
      deniz (village.fact "deniz-lowe") oded (village.fact "oded-lowe") home (village.one lune.id "home")
      street (village.one home.id "street") card "lune-care-card" drawing "lune-wait-drawing" bench "lune-outside-bench")
(assert (= (get lune.fields "species") "cat"))
(assert (= (lune.one "owner") deniz.id))
(assert (= (brush.one "owner") deniz.id))
(assert (= (brush.one "used-with") lune.id))
(assert (brush.allowed? "shift" deniz.id))
(assert (not (brush.allowed? "take" oded.id)))
(assert (in deniz.id (oded.targets "parent")))
(setv entry-room street.id anchor-facts #("hazelcross-lune" "hazelcross-lune-brush" "deniz-lowe" "oded-lowe" "hazelcross-27-cross-piece" "cross-piece"))
(defn outcome [w]
 (cond (in "brushed-finished" w.story) "Deniz brushed Lune briefly after the cat approached, then stopped when Lune moved away. Oded recorded the visit."
       (in "wait-finished" w.story) "Deniz left Lune to rest and agreed to try brushing later. Oded made a drawing while waiting."
       True "Deniz and Oded have not yet completed their care plan."))
(defn plan [w]
 (cond (in "try-choice" w.story) "Deniz chose a brief brush only if Lune approaches, with permission to stop at once."
       (in "wait-choice" w.story) "Deniz chose to leave Lune resting and try brushing later."
       True "The group has not yet chosen a care plan."))
(setv story-type
 (connected-story "When Lune Walks Away" street.id
  "Outside Deniz's home on Cross Piece, Oded has a picture he wants to show Lune. Deniz planned to brush their cat but saw Lune resting just inside. They can offer a brief brush if Lune approaches, or leave the cat alone and try later. Oded wants to help without turning the visit into a demand that Lune stay."
  "Choose how to respect Lune's pace, agree what Oded can do, and record what actually happens."
  {"brushed-finished" #("brief-brush" "Lune approached for a brief brush, then chose to leave.") "wait-finished" #("resting-cat" "Lune was left to rest and the brush was postponed.")}
  #((Beat "heard" "ask-lune" deniz.id
      "Deniz explains that Lune is their cat and is resting inside. ‘The brush belongs to me and stays at home. I could offer it if Lune comes over, but I won't pull Lune out of the resting place.’ Oded shows his picture. ‘I can wait,’ he says, ‘but I want to know what I should look for.’ Deniz offers to explain before anyone goes inside."
      "Deniz will not pull Lune from a resting place for a brush." :pattern "ask ?thing about lune")
    (Beat "hear-oded" "ask-picture" oded.id
      "Oded says the picture shows a cat beside a window. He would like Lune to see it, but Deniz says a picture is for people to enjoy; Lune can choose whether to approach. Oded considers leaving the picture by the door and looking at it with you instead. Deniz says he may accompany the check or wait outside, but the player will stay on the public street."
      "Oded wants to help and understands Lune need not approach a picture." :after #("heard") :pattern "ask ?thing about the picture")
    (Beat "ask-brush-detail" "ask-brush-detail" deniz.id
      "Deniz says the brush belongs to them and is used with Lune. It normally stays at home, and only Deniz will handle it today. Oded asks whether he can borrow it another time. “Ask me then,” Deniz says. “Today I want to watch Lune closely myself.” Oded agrees not to take it from its usual place."
      "Deniz retains the brush and will handle it today." :after #("hear-oded") :pattern "ask ?thing about the brush")
    (Beat "ask-rest-detail" "ask-rest-detail" deniz.id
      "Deniz saw Lune resting just inside before coming out. That is a report of where the cat was, not a promise that Lune will remain there. Oded asks if a quiet voice will always bring Lune over. “No,” Deniz says. “We can wait and see, but we should leave space for Lune to choose.”"
      "Lune was resting when Deniz last looked; the cat may move by choice." :after #("hear-oded") :pattern "ask ?thing about resting")
    (Beat "ask-picture-detail" "ask-picture-detail" oded.id
      "Oded wanted a picture of the window because Lune sometimes sits nearby. He drew the cat on a separate patch of paper so he could move it across the picture without moving Lune. Deniz likes the idea but reminds him the picture cannot tell them where the cat is now. Oded puts the paper cat down where he chooses."
      "Oded made a movable paper cat; the picture is not a report of Lune’s location." :after #("hear-oded") :pattern "ask ?thing why he drew the picture")
    (Beat "ask-stop-detail" "ask-stop-detail" deniz.id
      "Deniz explains that moving away is enough reason to stop a brush. There is no need to bring Lune back for one more stroke or make the visit last a set number of minutes. Oded asks whether a very short visit counts. Deniz says it does: paying attention to the cat matters more than filling a clock."
      "Deniz will stop if Lune moves away, even after a very short visit." :after #("hear-oded") :pattern "ask ?thing about stopping")
    (Beat "ask-wait-detail" "ask-wait-detail" oded.id
      "Oded says he can wait outside with the picture if Deniz chooses a check alone. He would miss seeing Lune, but could use the time to add the window. Deniz promises to report what happened instead of saying only “all done.” Oded asks to hear whether the cat approached or kept resting."
      "Oded can draw while waiting and wants an honest report afterward." :after #("hear-oded") :pattern "ask ?thing about waiting")
    (Beat "ask-home-detail" "ask-home-detail" deniz.id
      "Deniz says the player should remain on the public street; the cat is inside their private home. Oded can come with Deniz because he lives there and Deniz invites him for this visit. The group does not need to open the door or move Lune outside to make the story easier to see. Deniz will return and say what happened."
      "The player waits outside while Deniz handles any check at home." :after #("hear-oded") :pattern "ask ?thing about the home")
    (Beat "ask-plan-detail" "ask-plan-detail" deniz.id
      "Oded wants to write “brushed” on the care card now. Deniz suggests writing “offer a brush if Lune approaches” instead. The card can change to a record only after they see what happened. Oded leaves the result line blank and says he can add a time later. A plan and a completed visit are not the same thing."
      "The card separates a possible offer from a completed visit." :after #("hear-oded") :pattern "ask ?thing what the plan can promise")
    (Beat "ask-draw-detail" "ask-draw-detail" oded.id
      "Oded points to an empty space on his paper. He planned a window there, but has not decided whether it should be open or shut in the picture. Deniz says a drawing can show either; the real door and window will stay as Deniz left them for Lune. Oded likes being able to change the paper without changing the cat’s home."
      "Oded can change the drawing without changing Lune’s real surroundings." :after #("hear-oded") :pattern "ask ?thing about the window")
    (Beat "ask-sound-detail" "ask-sound-detail" deniz.id
      "Deniz says they will approach quietly and leave the resting place open. Oded asks if he should call Lune. “Not for this test,” Deniz says. “Let us see whether Lune comes over without being asked.” Oded practices waiting without making a noise. The group does not assume quietness guarantees that the cat will approach."
      "Deniz will leave Lune free to approach without calling." :after #("hear-oded") :pattern "ask ?thing how to approach")
    (Beat "ask-retry-detail" "ask-retry-detail" oded.id
      "Oded asks whether choosing to wait today means he can never see the brushing. Deniz says they can invite him another time when he is available, but cannot promise how Lune will respond. Oded accepts that he may get a report instead of a visit. The uncertainty is part of letting the cat move freely."
      "A later visit may be offered, but Lune’s response cannot be promised." :after #("hear-oded") :pattern "ask ?thing about another day")
    (Beat "ask-record-detail" "ask-record-detail" deniz.id
      "Deniz asks Oded to name things he can actually observe: where Lune is, whether the cat comes close, and whether Deniz uses the brush. Oded suggests writing that Lune is “happy” if she approaches. Deniz says a movement is easier to agree on than a guessed feeling. They decide to write the movement and let the reader know its limits."
      "The card will record observable actions rather than guessed feelings." :after #("hear-oded") :pattern "ask ?thing what to write")
    (Beat "ask-supply-detail" "ask-supply-detail" deniz.id
      "Deniz keeps Lune’s brush at home and returns it to its place after use. Oded asks whether a person waiting outside needs to hold it ready. Deniz says no; the tool stays in their care and need not be carried into the street. That also leaves the public path clear while the visitor waits."
      "The brush remains in Deniz’s care at home." :after #("hear-oded") :pattern "ask ?thing where the brush goes")
    (Beat "try-choice" "choose-try" deniz.id
      "Deniz chooses to offer a brief brush only if Lune comes over. Oded will go in with Deniz and watch quietly, with the picture left outside. Deniz keeps the brush and decides when to stop. Oded knows this uses some of his drawing time and may end without any brushing if Lune prefers to rest."
      "Deniz will offer a brush only if Lune approaches; Oded will observe." :after #("hear-oded") :group "care" :reveal #(#(drawing street.id)) :pattern "choose a brief offer with ?thing")
    (Beat "try-rules" "ask-stop" deniz.id
      "Deniz tells Oded to watch for Lune moving away and not follow with the brush. ‘I will handle it. If Lune comes close, I can give a short brush and pause. If Lune leaves, the visit ends.’ Oded asks whether that counts as finishing. ‘Yes,’ Deniz says. ‘Stopping when the cat has had enough is part of care.’"
      "Deniz will handle the brush and stop if Lune moves away." :after #("try-choice") :pattern "ask ?thing when to stop")
    (Beat "try-check" "wait-check" deniz.id
      "Deniz and Oded go inside while you wait outside. They return and tell you Lune approached Deniz, accepted a short brush, then walked away. Deniz stopped rather than following. Oded says he wanted a longer visit but liked seeing Lune decide when it ended. Deniz put the brush back at home."
      "Lune approached, received a brief brush, and moved away; Deniz stopped." :after #("try-rules") :reveal #(#(card street.id)) :pattern "wait for the visit with ?thing")
    (Beat "try-record" "record-visit" oded.id
      "Oded writes ‘Lune came close; Deniz brushed; Lune walked away’ on the card. He starts to add ‘Lune wanted more’ and crosses it out. ‘I don't know that,’ he says. Deniz agrees the card should say what they saw, not an invented thought. They add the time so a later reader knows which visit the note describes."
      "Oded recorded observed actions without claiming to know Lune's thoughts." :after #("try-check") :pattern "record the visit with ?thing")
    (Beat "brushed-finished" "finish-brush" deniz.id
      "Deniz keeps the care card and takes it home. Oded collects his picture; he has less time to draw now but saw Lune's choice to leave. ‘Next time I can wait again,’ he says. Deniz confirms that the brush is back in its usual place and that Lune is free to rest."
      "The brief visit is recorded and the brush is back in Deniz's care." :after #("try-record") :reveal #(#(card deniz.id) #(drawing oded.id)) :pattern "finish the brush visit with ?thing")
    (Beat "wait-choice" "choose-wait" deniz.id
      "Deniz chooses to leave Lune resting and try the brush later. Oded keeps his picture outside and has time to add the window he wanted. He is disappointed not to see Lune now; Deniz says they can tell him when they next check, without promising that the cat will approach then either."
      "Deniz postponed brushing; Oded has drawing time but does not see Lune now." :after #("hear-oded") :group "care" :reveal #(#(drawing street.id) #(bench street.id)) :pattern "choose to wait with ?thing")
    (Beat "wait-draw" "draw-window" oded.id
      "Oded sits on the bench and adds a window to his picture. He draws the cat away from the window, with an open space in between. ‘That way the cat can come over or stay put,’ he says. Deniz likes that the drawing leaves a choice. No one opens the door to make Lune match the picture."
      "Oded drew a cat with room to move rather than forcing a visit." :after #("wait-choice") :pattern "draw the window with ?thing")
    (Beat "wait-plan" "plan-later" deniz.id
      "Deniz writes a reminder to look in on Lune later, after their next task. The note says ‘offer brush if Lune approaches’, not ‘brush completed’. Oded asks if he can watch next time. Deniz says they will ask him if he is available, and will still stop if Lune walks away. The exact time remains open."
      "Deniz made a later reminder without recording an unmade brush as complete." :after #("wait-draw") :reveal #(#(card street.id)) :pattern "plan the later check with ?thing")
    (Beat "wait-finished" "finish-wait" oded.id
      "Oded shows Deniz the finished window in his picture. Deniz takes the reminder home and leaves Lune resting. Oded has not seen Lune this time, but has a picture he chose to finish. He asks Deniz to tell him what happens at the later check, even if the answer is that Lune stayed asleep."
      "Lune remains resting; Oded finished the drawing and will hear about the later check." :after #("wait-plan") :reveal #(#(drawing oded.id) #(card deniz.id)) :pattern "finish the waiting plan with ?thing"))
  :rooms [street.id] :cast {deniz.id street.id oded.id street.id}
  :props {card None drawing None bench None}
  :local {card (Entity "item" "the care card" #("card") "A note of an actual or planned visit.") drawing (Entity "item" "Oded's cat picture" #("picture" "drawing") "A picture with room for a cat and a window.") bench (Entity "feature" "the drawing bench" #("bench") "A place outside to draw while Lune rests.")}
  :fixtures [card drawing bench] :aliases {deniz.id #("deniz") oded.id #("oded")}
  :answers {"what happened with lune" outcome "what was the care plan" plan "where is the care card" (fn [w] (at-item w card)) "where is the picture" (fn [w] (at-item w drawing))} :village village))
(setv walkthroughs {"brushed-finished" #("ask deniz about lune" "ask oded about the picture" "choose a brief offer with deniz" "ask deniz when to stop" "wait for the visit with deniz" "record the visit with oded" "finish the brush visit with deniz")
 "wait-finished" #("ask deniz about lune" "ask oded about the picture" "choose to wait with deniz" "draw the window with oded" "plan the later check with deniz" "finish the waiting plan with oded")})
(setv optional-walkthroughs {"wait-finished" #("ask deniz about lune" "ask oded about the picture" "ask deniz about the brush" "ask deniz about resting" "ask oded why he drew the picture" "ask deniz about stopping" "ask oded about waiting" "ask deniz about the home" "ask deniz what the plan can promise" "ask oded about the window" "ask deniz how to approach" "ask oded about another day" "ask deniz what to write" "ask deniz where the brush goes" "choose to wait with deniz" "draw the window with oded" "plan the later check with deniz" "finish the waiting plan with oded")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
