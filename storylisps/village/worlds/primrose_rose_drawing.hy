"Suri's Drawing for Ida"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) bend (village.fact "rose-bend") wren (village.fact "wren-lane") board (village.fact "alderbank-notice-board") suri (village.fact "suri-noel") sacha (village.fact "sacha-noel") ida (village.fact "ida-vale") drawing "suri-drawing-for-ida" cover "suri-drawing-cover" note "suri-drawing-plan")
(assert (in wren.id (bend.targets "joins")))
(assert (= wren.id (board.one "street")))
(assert (in sacha.id (suri.targets "parent")))
(assert (in board.id (ida.targets "visits")))
(assert (= "public" (get board.fields "access")))
(defn result-answer [w] (cond (in "finish-carry" w.story) "Sacha and Suri met Ida at Alderbank Notice Board and gave her Suri's drawing." (in "finish-keep" w.story) "Suri kept the drawing on Rose Bend for a later visit; Ida has not received it." True "Suri and Sacha have not completed a drawing plan."))
(defn consent-answer [w] (cond (in "used-offer" w.story) "Ida's signed offer agrees to receive one small drawing at Alderbank Notice Board when she is there; it gives no fixed time." (in "ask-ida" w.story) "Ida agreed at the Notice Board to receive one small drawing there when she is present; no fixed time was agreed." True "Ida's offer has not been checked."))
(defn absence-answer [w] "If Ida is away, the carrier keeps the drawing and checks with her later; the offer is not proof of delivery.")
(setv story-type
 (connected-story "Suri's Drawing for Ida" bend.id
 "On Rose Bend, Suri has made a small drawing for Ida at the Alderbank Notice Board. Sacha wants to ask whether Ida would like to receive it before carrying it across to Wren Lane. Suri can take it with Sacha after the offer is checked, or keep it for a later visit."
 "Check Ida's offer, then choose whether Suri carries the drawing now or keeps it for later."
 {"finish-carry" #("finish-carry" "Suri and Sacha meet Ida and give her the drawing.") "finish-keep" #("finish-keep" "Suri keeps the drawing for a later visit.")}
 #((Beat "ask-sacha" "ask-sacha" sacha.id
    "Sacha holds a flat cover beside Suri's small drawing. ‘Suri wants to give this to Ida at Alderbank Notice Board,’ they say. ‘I want to check whether Ida agrees before we carry it across. The board is on Wren Lane, which joins Rose Bend. If Ida is not there when we arrive, we will keep the drawing and check with her later.’"
    "Sacha wants Ida's agreement and a plan for Ida being away." :pattern "ask ?thing about the drawing" :reveal #(#(drawing suri.id) #(cover sacha.id) #(note bend.id)))
   (Beat "ask-suri" "ask-suri" suri.id
    "Suri points to the drawing. ‘For Ida,’ she says. Sacha asks whether the visitor may touch it. Suri holds it close and says ‘mine’ until she is ready to give it. Sacha agrees to carry it inside the flat cover only with her permission. Ida's agreement matters too; a wish to give something does not mean the other person has accepted."
    "Suri wants to give Ida her drawing and keeps it until she is ready." :pattern "ask ?thing about ida" :after #("ask-sacha"))
   (Beat "ask-ida" "ask-ida" ida.id
    "At Alderbank Notice Board, you ask Ida whether she would receive one small drawing from Suri. Ida agrees to receive it here when she is present. She asks the carrier to keep it and check with her later if she is away. She gives no fixed meeting time. You can return to Rose Bend with that limited offer."
    "Ida agreed to receive one drawing at the board when present, with a keep-and-check plan if away." :pattern "ask ?thing about receiving a drawing" :after #("ask-suri"))
   (Beat "share-offer" "share-offer" sacha.id
    "Back on Rose Bend, you tell Sacha and Suri that Ida agreed to receive one small drawing at the Notice Board when she is there. Sacha repeats the limit: no fixed time was agreed, and Ida being away means keeping the drawing and checking later. Suri says ‘Ida’ and points toward the joining road."
    "Sacha and Suri heard Ida's limited offer and the absence plan." :pattern "share the offer with ?thing" :after #("ask-suri"))
   (Beat "check-route" "check-route" sacha.id
    "Sacha points from Rose Bend to its joining road, Wren Lane, and then to Alderbank Notice Board on that street. Suri follows the line with a finger. The route shows where to go; it does not show whether Ida is there now. Sacha will accompany Suri if they carry the drawing."
    "Sacha checked the Rose Bend to Wren Lane route and the board destination." :pattern "check the board route with ?thing" :after #("share-offer"))
   (Beat "check-cover" "check-cover" suri.id
    "Suri puts the drawing flat in Sacha's cover and points to the side that opens. Sacha asks whether they may carry the cover for the walk. Suri says yes and watches while Sacha closes it without folding the page. They leave the drawing available if Suri chooses to keep it for later instead."
    "Suri agreed that Sacha may carry the drawing flat in the cover." :pattern "check the flat cover with ?thing" :after #("check-route"))
   (Beat "agree-absence" "agree-absence" sacha.id
    "Sacha repeats Ida's condition with Suri: if Ida is at the board and still agrees, they can offer the drawing; if she is away, they keep it and ask her later. The signed offer or a past conversation does not prove she is present now. Suri points to the cover. Sacha agrees not to leave the drawing unattended at the board."
    "Sacha and Suri agreed to keep the drawing if Ida is away." :pattern "agree what to do if ida is away with ?thing" :after #("check-cover"))
   (Beat "ask-suri-choice" "ask-suri-choice" suri.id
    "Suri holds the drawing and points toward the road. ‘Ida,’ she says, then points back to herself. Sacha asks if Suri wants the drawing kept flat. She nods. Sacha explains that the visitor can suggest a visit now or later, but Suri can say if she does not want to give the drawing. She holds the page until she is ready."
    "Suri retained a say in whether to give her drawing." :pattern "ask ?thing about her choice" :after #("ask-suri"))
   (Beat "ask-route" "ask-route" sacha.id
    "Sacha points to Rose Bend and Wren Lane on the small route sketch. The roads join, and the Notice Board is on Wren Lane. Suri traces the turn with a finger. Sacha says the sketch gives the route but not the time of Ida's next visit. They will look for Ida at the board and ask rather than guess."
    "Sacha distinguished the checked route from where Ida is now." :pattern "ask ?thing about the joining road" :after #("check-route"))
   (Beat "ask-board" "ask-board" sacha.id
    "Sacha says Alderbank Notice Board is a public meeting place, not a place to leave Suri's drawing without agreement. If Ida is there and accepts it, Suri can give it to her. If she is away, Sacha will keep the cover and drawing with Suri and check another time. The earlier offer does not replace that check."
    "Sacha will not leave the drawing unattended at the board." :pattern "ask ?thing about the board" :after #("check-route"))
   (Beat "ask-cover" "ask-cover" suri.id
    "Suri points to the edge of the drawing where it rests in the cover. Sacha asks before closing it and keeps the page flat. Suri says ‘open’ and Sacha opens the cover again to show it is still her drawing. They can close it for the walk or take the drawing back out for the later plan."
    "Suri checked that the drawing stays flat and can be removed from the cover." :pattern "ask ?thing about the cover" :after #("check-cover"))
   (Beat "ask-time" "ask-time" sacha.id
    "Sacha asks whether Ida's offer gives a meeting time. It does not: she agreed to receive the drawing at the board when she is there. Suri says ‘wait,’ and Sacha agrees that a missed meeting means keeping the drawing and asking later, not inventing a time or marking the gift delivered."
    "Sacha confirmed that Ida's offer contains no fixed time." :pattern "ask ?thing about a meeting time" :after #("agree-absence"))
   (Beat "ask-later" "ask-later" suri.id
    "Suri takes the drawing from the cover and holds it against her chest. Sacha asks whether she may want to keep it until another day. Suri nods and says ‘later.’ Sacha gives it back when she reaches for it. The option to wait belongs to Suri too; the earlier offer does not require her to give the drawing now."
    "Suri practiced keeping her drawing for a later visit." :pattern "ask ?thing about keeping it" :after #("agree-absence"))
   (Beat "ask-choice" "ask-choice" sacha.id
    "Sacha names the two plans for Suri: walk together with the covered drawing and look for Ida, or keep it on Rose Bend for another visit. Suri points to each as Sacha speaks. In either plan Ida must be present and willing before the drawing changes hands. Sacha asks the visitor to choose the first plan."
    "Sacha described both plans and retained Ida's and Suri's choices." :pattern "ask ?thing which plan to use" :after #("agree-absence"))
   (Beat "choose-carry" "choose-carry" sacha.id
    "You choose to carry the drawing now. Suri gives Sacha the flat cover for the walk, and Sacha accompanies her from Rose Bend toward Wren Lane. They will look for Ida at the Notice Board rather than leave the drawing there. The offer permits the attempt; it does not establish that a handoff has happened."
    "Suri and Sacha set off with the covered drawing toward the board." :pattern "choose the walk with ?thing" :after #("agree-absence") :group "plan" :reveal #(#(drawing cover) #(cover sacha.id) #(sacha.id board.id) #(suri.id board.id)))
   (Beat "check-present" "check-present" ida.id
    "At Alderbank Notice Board, Ida is present. Sacha asks whether she still wants the small drawing. Ida says yes and holds out her hand; Suri nods. The group has checked the actual handoff rather than treating an earlier offer as evidence that Ida was already here."
    "Ida was present at the board and confirmed that she wants the drawing." :pattern "ask ?thing if she is ready" :after #("choose-carry"))
   (Beat "finish-carry" "finish-carry" suri.id
    "Sacha opens the flat cover and Suri gives Ida the small drawing. Ida looks at it and thanks Suri. The drawing is now with Ida at the Notice Board; Sacha keeps the cover. The earlier offer gave permission for an attempt, while the meeting and handoff actually completed it."
    "Suri gave the drawing to Ida after checking she was present and willing." :pattern "give the drawing with ?thing" :after #("check-present") :group "ending" :reveal #(#(drawing ida.id)))
   (Beat "choose-keep" "choose-keep" suri.id
    "You choose to wait for a later visit. Suri takes the drawing back out of the cover and keeps it on Rose Bend. Sacha writes ‘ask Ida at the board later’ on the plan note. The checked offer gives no fixed time and does not mean Ida has received the drawing."
    "Suri kept the drawing and Sacha recorded a later check with Ida." :pattern "choose to keep the drawing with ?thing" :after #("agree-absence") :group "plan" :reveal #(#(drawing suri.id) #(note sacha.id)))
   (Beat "finish-keep" "finish-keep" sacha.id
    "Suri points to the drawing and says ‘later.’ Sacha keeps the note and agrees to accompany her when they next arrange the visit. Ida has not received the drawing, and the family will check whether she is present rather than leave it at the board."
    "Suri kept the drawing for a later visit; Sacha retained the plan note." :pattern "finish the later plan with ?thing" :after #("choose-keep") :group "ending"))
 :rooms [bend.id wren.id board.id] :cast {suri.id bend.id sacha.id bend.id ida.id board.id}
 :props {drawing None cover None note None}
 :local {drawing (Entity "feature" "Suri's small drawing" #("drawing") "A small drawing Suri wants to offer Ida.") cover (Entity "feature" "the flat drawing cover" #("cover") "Sacha can carry Suri's drawing flat inside it.") note (Entity "feature" "the later visit note" #("note") "A note to check with Ida at the board later.")}
 :fixtures [drawing cover note] :open-holders {cover "in"} :aliases {suri.id #("suri") sacha.id #("sacha") ida.id #("ida")}
 :answers {"what happened to suri's drawing" result-answer "what did ida agree to" consent-answer "what if ida is absent" absence-answer} :village village))
(defclass RoseDrawing [story-type]
 (setv import-views {#("alderbank-hall-gathering" "ida-drawing-offer") (ItemView "borrowed-ida-drawing-offer" (Entity "item" "Ida's drawing offer" #("drawing offer" "offer") "Ida agrees to receive one small drawing at Alderbank Notice Board when she is there; if away, the carrier keeps it and checks later."))}
       beats (+ story-type.beats #((Beat "used-offer" "use-offer" sacha.id
         "You show Sacha Ida's signed drawing offer. Sacha reads that Ida will receive one small drawing at Alderbank Notice Board when she is there; if away, the carrier keeps it and checks later. Sacha shows the signature to Suri and gives the note back to you. They can plan the walk without first making a separate trip to ask Ida, but still must check that she is present and willing at the handoff."
         "Sacha used Ida's signed offer to plan the drawing trip without a first visit." :after #("ask-suri") :carry #("borrowed-ida-drawing-offer") :pattern "show the drawing offer to ?thing")))
       answers (| story-type.answers {"how did ida's offer help" (fn [w] (if (in "used-offer" w.story) "Sacha read Ida's signed agreement and planned the trip without a separate first visit. They still need to check that Ida is there and wants the drawing." "Sacha has not used Ida's signed offer."))}))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "share-offer") (not (or (in "ask-ida" self.story) (in "used-offer" self.story)))) "Ask Ida at the Notice Board or show Sacha Ida's signed offer first.")))
 (defn toward-beat [self id] (if (and (= id "share-offer") (in "ask-suri" self.story) (not (or (in "ask-ida" self.story) (in "used-offer" self.story)))) (self.toward-beat (if (self.carried? "borrowed-ida-drawing-offer") "used-offer" "ask-ida")) (.toward-beat (super) id))))
(setv story-type RoseDrawing entry-room bend.id anchor-facts #("rose-bend" "wren-lane" "alderbank-notice-board" "suri-noel" "sacha-noel" "ida-vale")
 walkthroughs {"finish-carry" #("ask sacha about the drawing" "ask suri about ida" "go to wren lane" "go to alderbank notice board" "ask ida about receiving a drawing" "go to wren lane" "go to rose bend" "share the offer with sacha" "check the board route with sacha" "check the flat cover with suri" "agree what to do if ida is away with sacha" "choose the walk with sacha" "go to wren lane" "go to alderbank notice board" "ask ida if she is ready" "give the drawing with suri") "finish-keep" #("ask sacha about the drawing" "ask suri about ida" "go to wren lane" "go to alderbank notice board" "ask ida about receiving a drawing" "go to wren lane" "go to rose bend" "share the offer with sacha" "check the board route with sacha" "check the flat cover with suri" "agree what to do if ida is away with sacha" "choose to keep the drawing with suri" "finish the later plan with sacha")})
(setv optional-walkthroughs {"finish-keep" #("ask sacha about the drawing" "ask suri about ida" "ask suri about her choice" "go to wren lane" "go to alderbank notice board" "ask ida about receiving a drawing" "go to wren lane" "go to rose bend" "share the offer with sacha" "check the board route with sacha" "ask sacha about the joining road" "ask sacha about the board" "check the flat cover with suri" "ask suri about the cover" "agree what to do if ida is away with sacha" "ask sacha about a meeting time" "ask suri about keeping it" "ask sacha which plan to use" "choose to keep the drawing with suri" "finish the later plan with sacha")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
