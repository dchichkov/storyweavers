"Huw lets Peg choose whether to approach Pio."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) peg (village.fact "hazelcross-peg") lead (village.fact "hazelcross-peg-lead")
      huw (village.fact "huw-lang") ruth (village.fact "ruth-lang") pio (village.fact "pio-kish")
      home (village.one peg.id "home") street (village.one home.id "street")
      card "peg-meeting-card" seat "peg-wait-seat" drawing "peg-drawing")
(assert (= (get peg.fields "species") "dog"))
(assert (= (peg.one "owner") huw.id))
(assert (= (lead.one "owner") huw.id))
(assert (= (lead.one "used-with") peg.id))
(assert (lead.allowed? "shift" huw.id))
(assert (not (lead.allowed? "take" pio.id)))
(assert (in huw.id (ruth.targets "parent")))
(assert (in pio.id (huw.targets "neighbor")))
(setv entry-room street.id anchor-facts #("hazelcross-peg" "hazelcross-peg-lead" "huw-lang" "ruth-lang" "pio-kish" "hazelcross-23-clock-lane" "clock-lane"))
(defn outcome [w]
 (cond (in "wait-finished" w.story) "Pio waited; Peg approached and then moved away. Huw kept the lead and did not follow the dog into another greeting."
       (in "draw-finished" w.story) "Pio watched Peg from a distance and Ruth drew the dog. Peg was not asked to approach."
       True "The group has not finished its chosen meeting with Peg."))
(defn care [w] "Peg is Huw's dog. Huw owns and holds Peg's lead during this visit.")
(setv story-type
 (connected-story "If Peg Comes Near" street.id
  "On Clock Lane, Pio would like to say hello to Huw's dog Peg. Ruth wants to draw Peg. Huw says the dog may approach or may prefer to continue the walk. Pio can wait quietly and let Peg decide, or stay farther away while Ruth draws. Huw will hold Peg's lead throughout."
  "Agree how to meet without pulling Peg closer, then say what actually happened."
  {"wait-finished" #("peg-approached" "Peg approached Pio and then moved away.") "draw-finished" #("peg-watched" "Ruth drew Peg from a distance.")}
  #((Beat "heard" "ask-peg" huw.id
      "Huw holds Peg's lead. ‘Peg is my dog, and this lead is mine. I'll keep it while we decide where to wait.’ Pio says he would like to say hello but will not reach for the dog. Ruth offers to draw from farther away if Pio prefers to watch first. Huw says Peg is free to approach or keep walking."
      "Huw holds his own lead and will let Peg choose whether to approach." :pattern "ask ?thing about peg")
    (Beat "hear-pio" "ask-meeting" pio.id
      "Pio says he can wait without calling Peg. ‘If Peg comes near, may I offer a hand?’ Huw says to wait for him to say when, and to stop if Peg moves away. Ruth asks whether the drawing must show a greeting. ‘No,’ Pio says. ‘Watching from a little distance would be a visit too.’"
      "Pio is willing to wait and to stop if Peg moves away." :after #("heard") :pattern "ask ?thing about saying hello")
    (Beat "ask-owner-detail" "ask-owner-detail" huw.id
      "Huw says Peg is his dog and the lead is his. He will hold it for this visit. Pio asks if he should take the lead while Ruth draws. “No, thank you,” Huw says. “I will stay with Peg.” Pio agrees not to reach for the lead or the dog without asking."
      "Huw owns and holds Peg’s lead." :after #("hear-pio") :pattern "ask ?thing who holds the lead")
    (Beat "ask-place-detail" "ask-place-detail" pio.id
      "Pio finds a place beside Clock Lane where he can wait without blocking the public path. Huw can give Peg room to pass or approach. Ruth moves her bag closer to the wall. A neighbor walks by while the group waits, and no one needs to pull Peg into the path."
      "The waiting place leaves the path clear." :after #("hear-pio") :pattern "ask ?thing about the path")
    (Beat "ask-wait-detail" "ask-wait-detail" pio.id
      "Pio says he can keep his hand by his side and wait without calling Peg. He asks Huw how long to wait. Huw says a short visit is enough; if Peg keeps walking, they will let the dog go. Pio agrees that Peg does not have to come near."
      "Pio will wait without calling or requiring a greeting." :after #("hear-pio") :pattern "ask ?thing about waiting")
    (Beat "ask-hand-detail" "ask-hand-detail" huw.id
      "Pio asks before offering a hand. Huw says to wait for Peg to come close and for his word, then keep the hand low and still. If Peg moves away, Pio will take his hand back. Pio practices the movement without reaching toward the dog. Huw keeps the lead loose enough for Peg to move."
      "Pio will ask and stop if Peg moves away." :after #("hear-pio") :pattern "ask ?thing about a hand")
    (Beat "ask-draw-detail" "ask-draw-detail" ruth.id
      "Ruth wants to draw Peg from where she can see the dog. She does not need Peg held still. If the dog walks on, she can leave a part blank or finish it from memory and say so. Huw likes that the drawing does not depend on making Peg wait."
      "Ruth can draw without asking Peg to hold still." :after #("hear-pio") :pattern "ask ?thing about drawing")
    (Beat "ask-choice-detail" "ask-choice-detail" pio.id
      "Pio would enjoy a close hello, but he also likes watching Ruth draw. He asks whether waiting nearby means Peg must come to him. Huw says no. Pio can choose a quiet wait or a more distant view, and the dog still chooses how close to come. Pio considers which he wants today."
      "Pio can choose his place; Peg chooses whether to approach." :after #("hear-pio") :pattern "ask ?thing what he wants")
    (Beat "ask-leave-detail" "ask-leave-detail" huw.id
      "Huw says moving away is enough reason to end a greeting. No one should follow Peg to make it last longer. Ruth asks if a brief hello still counts as a visit. Pio says it does, and he would rather stop at once than make the dog stay. Huw agrees to tell the group what he sees."
      "The greeting ends if Peg moves away." :after #("hear-pio") :pattern "ask ?thing when to stop")
    (Beat "ask-view-detail" "ask-view-detail" ruth.id
      "Ruth tests a place farther from the dog. She can see Peg and leave room on the pavement for a person walking past. Pio checks that he is not between Ruth and the path. Huw says they can move again if Peg needs more space; the drawing place does not belong to them."
      "Ruth found a clear place to watch and draw." :after #("hear-pio") :pattern "ask ?thing where to draw")
    (Beat "ask-note-detail" "ask-note-detail" ruth.id
      "Ruth offers a card for what happened. If Peg comes near and leaves, she can write those movements. If the group watches from a distance, she can label the drawing that way. Huw asks her not to write what Peg “wanted” unless she is clear it is a guess. Ruth agrees to use what she saw."
      "Ruth will write observed movements rather than guessed feelings." :after #("hear-pio") :pattern "ask ?thing what to write")
    (Beat "ask-dog-detail" "ask-dog-detail" pio.id
      "Pio knows Peg is Huw’s dog but asks what the group should do if Peg keeps walking. Huw says to let the walk continue; there is no need to call the dog back for the picture or a greeting. Pio can ask about another visit later. Huw will decide with Peg’s pace in mind."
      "The group will let Peg continue if the dog keeps walking." :after #("hear-pio") :pattern "ask ?thing about peg walking on")
    (Beat "ask-lead-detail" "ask-lead-detail" huw.id
      "Huw uses the lead for Peg’s walk and remains responsible for it. Pio says he had thought he should hold it during a greeting. Huw thanks him for asking, but keeps it himself. Pio can take part by waiting and watching for Huw’s word instead of taking a piece of equipment."
      "Pio can help without taking Peg’s lead." :after #("hear-pio") :pattern "ask ?thing why he holds the lead")
    (Beat "ask-picture-detail" "ask-picture-detail" ruth.id
      "Ruth says a drawing can show the position she saw, but it cannot prove whether Peg would have approached Pio. Pio asks her to write “watched from here” if they choose that plan. Ruth agrees. She leaves room on the page for the part she may not see before the walk continues."
      "A drawing records a view, not a greeting that did not happen." :after #("hear-pio") :pattern "ask ?thing what the picture can show")
    (Beat "ask-time-detail" "ask-time-detail" huw.id
      "Huw has time for one quiet visit before continuing the walk. A wait may lead to a brief hello or none; drawing from farther away lets Ruth work now but gives Pio no close greeting. Pio says the group should not try to make both happen by holding Peg still. Huw asks which plan Pio prefers."
      "The group has time for one plan without making Peg stay." :after #("hear-pio") :pattern "ask ?thing about the time")
    (Beat "ask-again-detail" "ask-again-detail" pio.id
      "Pio asks if he can request another visit later. Huw says yes, but cannot promise Peg will approach then either. Ruth can bring the drawing to show Pio without bringing the dog. Pio likes having a way to remember today even if a later walk takes a different path."
      "A later visit can be requested without promising Peg’s response." :after #("hear-pio") :pattern "ask ?thing about another day")
    (Beat "ask-ready-detail" "ask-ready-detail" huw.id
      "Huw checks that Pio knows he may stop or step back, and that Peg can move away. Ruth puts her pencil down until the group has chosen a plan. Pio says he is ready to decide. Huw keeps the lead in his own hand and leaves the public path open."
      "Huw checked that both Pio and Peg have room to move away." :after #("hear-pio") :pattern "ask ?thing before beginning")
    (Beat "wait-choice" "choose-wait" pio.id
      "Pio chooses to wait quietly. Huw holds the lead without pulling Peg toward him. Ruth stands to one side with her pencil. Pio knows Peg may not come near, so this plan may end without a greeting. Huw checks that the public path remains clear before they begin."
      "Pio chose a quiet wait and accepted that Peg might not approach." :after #("hear-pio") :group "visit" :reveal #(#(seat street.id) #(card street.id)) :pattern "choose a quiet wait with ?thing")
    (Beat "wait-check" "check-space" huw.id
      "Huw walks Peg to a clear place beside the path and stops. Pio stays still and gives the dog room to leave. Ruth watches rather than calling Peg toward the drawing. Huw says he will notice the lead and the dog, while Pio waits for his word before offering a hand."
      "Huw found a clear place where Peg can approach or move away." :after #("wait-choice") :pattern "check the meeting space with ?thing")
    (Beat "wait-observe" "wait-peg" pio.id
      "Pio waits. Peg comes toward him and sniffs nearby. Huw says Pio may offer his hand low and still. After a moment Peg turns away; Pio takes his hand back and does not follow. Ruth marks the two movements on the card: came near, then moved away. Huw keeps the lead."
      "Peg approached, then moved away; Pio stopped the greeting." :after #("wait-check") :pattern "wait for peg with ?thing")
    (Beat "wait-finished" "finish-wait" huw.id
      "Huw lets Peg continue the walk with the lead in his hand. Pio says he enjoyed the brief hello and is glad he knew when to stop. Ruth keeps the card saying what she saw, not a claim that Peg will approach next time. The drawing can wait for another visit."
      "The brief greeting ended when Peg moved away." :after #("wait-observe") :reveal #(#(card ruth.id) #(lead.id huw.id)) :pattern "finish the quiet visit with ?thing")
    (Beat "draw-choice" "choose-draw" pio.id
      "Pio chooses to watch from farther away while Ruth draws. Huw keeps Peg's lead and does not call the dog over. Pio will not have a close greeting this time, but Ruth can take her time with the picture. They choose a place clear of the public path."
      "Pio chose to watch from a distance rather than ask for a close greeting." :after #("hear-pio") :group "visit" :reveal #(#(seat street.id) #(drawing ruth.id)) :pattern "choose to watch with ?thing")
    (Beat "draw-test" "draw-peg" ruth.id
      "Ruth draws Peg from where she stands. The dog turns its head and she pauses, leaving that part of the page blank until she has another look. Huw does not hold Peg still for the picture. Pio asks what Ruth will do if Peg walks on. ‘Finish from what I remember, and say that,’ she replies."
      "Ruth draws from a distance without asking Huw to hold Peg still." :after #("draw-choice") :pattern "draw peg with ?thing")
    (Beat "draw-check" "show-drawing" pio.id
      "Ruth shows Pio the drawing. He points to the part she saw and the part she left blank. Huw says a picture can record the visit without proving Peg would approach. Ruth writes ‘watched from here’ on the back and leaves space for a later drawing if the dog moves."
      "Ruth labeled the drawing as a view from a distance." :after #("draw-test") :pattern "show the drawing to ?thing")
    (Beat "draw-finished" "finish-draw" huw.id
      "Huw and Peg continue their walk. Ruth keeps her picture, and Pio has seen Peg without a close greeting. He says he can ask again another day; Huw says Peg will still be free to choose. The group leaves the path clear, and the lead stays with its owner."
      "The group watched from a distance and saved a close greeting for another day." :after #("draw-check") :reveal #(#(drawing ruth.id) #(lead.id huw.id)) :pattern "finish the drawing visit with ?thing"))
  :rooms [street.id] :cast {huw.id street.id ruth.id street.id pio.id street.id peg.id street.id}
  :props {lead.id huw.id card None seat None drawing None}
  :local {card (Entity "item" "the meeting card" #("card") "A card for what the group actually saw.") seat (Entity "feature" "the clear waiting place" #("waiting place") "A place beside the path with room for Peg to leave.") drawing (Entity "item" "Ruth's dog drawing" #("drawing") "A picture of Peg from where Ruth watched.")}
  :fixtures [lead.id peg.id card seat drawing] :aliases {huw.id #("huw") ruth.id #("ruth") pio.id #("pio") peg.id #("peg")}
  :answers {"what happened with peg" outcome "who holds peg's lead" care "where is the meeting card" (fn [w] (at-item w card)) "where is ruth's drawing" (fn [w] (at-item w drawing))} :village village))
(setv walkthroughs {"wait-finished" #("ask huw about peg" "ask pio about saying hello" "choose a quiet wait with pio" "check the meeting space with huw" "wait for peg with pio" "finish the quiet visit with huw")
 "draw-finished" #("ask huw about peg" "ask pio about saying hello" "choose to watch with pio" "draw peg with ruth" "show the drawing to pio" "finish the drawing visit with huw")})
(setv optional-walkthroughs {"wait-finished" #("ask huw about peg" "ask pio about saying hello" "ask huw who holds the lead" "ask pio about the path" "ask pio about waiting" "ask huw about a hand" "ask ruth about drawing" "ask pio what he wants" "ask huw when to stop" "ask ruth where to draw" "ask ruth what to write" "ask pio about peg walking on" "ask huw why he holds the lead" "ask ruth what the picture can show" "ask huw about the time" "ask pio about another day" "ask huw before beginning" "choose a quiet wait with pio" "check the meeting space with huw" "wait for peg with pio" "finish the quiet visit with huw")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
