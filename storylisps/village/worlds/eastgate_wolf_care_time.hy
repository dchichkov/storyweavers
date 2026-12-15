"Time for Wolf"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) wolf (v.fact "eastgate-wolf") enzo (v.one wolf.id "owner") home (v.one wolf.id "home") road (v.one home.id "street") lead (v.fact "eastgate-wolf-lead") ciro (v.fact "ciro-lane") reem (v.fact "reem-moss") avenue (v.fact "east-avenue") shed (v.fact "market-repair-shed") step (v.fact "market-repair-shed-wait-step") table "wolf-care-table" stand "wolf-care-public-stand" model "wolf-care-reem-model" drawing "wolf-care-ciro-drawing" card "wolf-care-later-card" door "wolf-care-home-door")
(assert (= "dog" (get wolf.fields "species")))
(assert (= "bolt" (wolf.attribute "risk" "baseline")))
(assert (= enzo.id (lead.one "owner")))
(assert (= wolf.id (lead.one "used-with")))
(assert (= home.id (get (v.initial-placement lead.id) 0)))
(assert (= enzo.id (ciro.one "parent")))
(assert (in reem.id (enzo.targets "neighbor")))
(assert (in avenue.id (road.targets "joins")))
(assert (= "public" (get step.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(defn care-answer [w] (cond (in "show-now" w.story) "Ciro stays at home with Wolf while Enzo has seen Reem's model at the Wait Step." (in "go-step" w.story) "Ciro is at home with Wolf while Enzo is at the Wait Step with Reem." (in "go-home" w.story) "Ciro is at the family home with Wolf during the agreed care period; Enzo can meet Reem." (in "leave-work" w.story) "Enzo is at the family home with Wolf while Ciro takes his drawing to East Avenue." (in "choose-home" w.story) "Ciro chose to stay with Wolf but has not yet gone into the family home." (in "choose-work" w.story) "Enzo agreed to stay with Wolf while Ciro goes out; they have not yet moved." (in "check-wolf" w.story) "Enzo checked Wolf inside the family home and closed the door; who stays for the care period is not yet settled." True "Enzo has not yet checked Wolf for this visit."))
(defn model-answer [w] (cond (in "show-now" w.story) "Reem showed her paper model at the public Wait Step; it remains on the stand." (in "leave-work" w.story) "Reem keeps her model and the separate card for the agreed meeting at three; that meeting has not happened." (in "record-later" w.story) "Reem wrote the later meeting card; the model and card are still on the table." (in "go-step" w.story) "Reem brought her model to the public Wait Step; she has not yet shown its fold there." (in "prepare" w.story) "Reem's model is on the public table; no Wait Step demonstration has happened." True "The model has not yet been set on the table."))
(defn wolf-answer [w] "Wolf and the lead remain at the family home. Enzo owns both; no one has claimed a particular response from Wolf during this visit.")
(setv copy-id "reem-signed-meeting-copy"
      copy-text "Reem Moss agrees to meet Enzo Lane at the public Wait Step at three, after his short turn with Wolf. Reem brings her own model.")
(setv story-type (connected-story "Time for Wolf" road.id
 "Enzo wants someone at home with Wolf during a planned care period; Wolf can dash toward an open door. Reem hopes to show Enzo her paper model, and Ciro has his own drawing to finish. Ciro can agree to stay home while Enzo meets Reem now, or take his drawing to East Avenue while Enzo stays and Reem keeps a specific later plan."
 "Check Wolf's actual place, ask both people about their time, and carry out one agreed plan."
 {"finish-now" #("finish-now" "Ciro stays with Wolf while Enzo sees Reem's model now.") "finish-later" #("finish-later" "Enzo stays with Wolf, Ciro takes his drawing out, and Reem keeps the later plan.")}
 #(
 (Beat "ask-enzo" "ask-enzo" enzo.id
  "Enzo says Wolf is his young dog and remains at the family home on Market Walk. Wolf can dash toward an open door, so Enzo wants someone with Wolf during the planned care time and will keep the door secured. Reem has brought a small paper model she hoped to show Enzo at the public Wait Step. He cannot be at the step and home at once."
  "Enzo says Wolf is his young dog and remains at the family home on Market Walk." :pattern "ask ?thing about wolf and the visit")
 (Beat "ask-ciro" "ask-ciro" ciro.id
  "Ciro says he has a small drawing he wanted to finish on East Avenue. He can instead work on it at home and stay with Wolf for the agreed short time, or take it to East Avenue as planned. He wants Enzo to ask him before counting on his time. Staying does not require taking Wolf's lead or making the dog do anything."
  "Ciro says he has a small drawing he wanted to finish on East Avenue." :pattern "ask ?thing about his work" :after #("ask-enzo"))
 (Beat "ask-reem" "ask-reem" reem.id
  "Reem owns the separate paper model. She would like Enzo to look at its fold now, but can keep it and meet him at the Wait Step at three instead. She will not leave it for someone else to handle without agreeing. The model is a demonstration, not a repair that must happen at once."
  "Reem owns the separate paper model." :pattern "ask ?thing about her model" :after #("ask-ciro"))
 (Beat "prepare" "prepare" enzo.id
  "On the public part of Market Walk, Enzo sets a small table beside the path. Reem places her paper model on it, and Ciro places his own drawing beside it. Wolf and the lead remain at the family home; the home door is closed. The visitor is not invited into the family home or the staff repair shed."
  "On the public part of Market Walk, Enzo sets a small table beside the path." :pattern "prepare the care discussion with ?thing" :after #("ask-reem") :reveal #(#(table road.id) #(door road.id) #(model table) #(drawing table) #(wolf.id home.id) #(lead.id home.id)))
 (Beat "check-wolf" "check-wolf" enzo.id
  "Enzo goes into his own family home, checks that Wolf is inside and the lead is at its home place, and returns to the public side with the door closed. He tells Ciro and Reem what he checked. He does not claim Wolf will dash or remain still; he wants the agreed care time covered without leaving the door open."
  "Enzo goes into his own family home, checks that Wolf is inside and the lead is at its home place, and returns to the public side with the door closed." :pattern "check wolf at home with ?thing" :after #("prepare"))
 (Beat "check-model" "check-model" reem.id
  "Reem opens the actual paper model on the table and folds it shut again. She asks Enzo to look at that fold at the public Wait Step if they can meet now. She keeps control of her model; it is still on the table and no demonstration at the step has happened."
  "Reem opens the actual paper model on the table and folds it shut again." :pattern "check the paper model with ?thing" :after #("check-wolf"))
 (Beat "check-drawing" "check-drawing" ciro.id
  "Ciro checks his own drawing on the table. He can work on it inside the family home while he stays with Wolf, or carry it to East Avenue for his planned work there. Either way the drawing stays his. East Avenue joins Market Walk; he has not yet taken either course."
  "Ciro checks his own drawing on the table." :pattern "check ciros drawing with ?thing" :after #("check-model"))
 (Beat "discuss" "discuss" enzo.id
  "Enzo asks both people rather than assigning their time. If Ciro agrees to stay home with Wolf for the short care period, Enzo can meet Reem now and check her model. If Ciro chooses his East Avenue work, Enzo will stay home with Wolf and Reem will keep the model for a meeting at three. Neither plan requires a predicted response from Wolf."
  "Enzo asks both people rather than assigning their time." :pattern "discuss wolf and the two plans with ?thing" :after #("check-drawing"))
 (Beat "hear-ciro" "hear-ciro" ciro.id
  "Ciro says he accepts either plan: he can work on his drawing at home while staying with Wolf, or go to East Avenue and let Enzo cover the care period. He has not yet chosen. He does not take the lead or offer to make Wolf perform for the visitor."
  "Ciro says he accepts either plan: he can work on his drawing at home while staying with Wolf, or go to East Avenue and let Enzo cover the care period." :pattern "ask ciro about both plans with ?thing" :after #("discuss"))
 (Beat "hear-reem" "hear-reem" reem.id
  "Reem confirms that she can show her own model now at the public Wait Step if Enzo is free, or keep it and meet him there at three. She does not promise that the later meeting has already happened. Enzo thanks her for making the later time specific."
  "Reem confirms that she can show her own model now at the public Wait Step if Enzo is free, or keep it and meet him there at three." :pattern "ask reem about both meeting times with ?thing" :after #("hear-ciro"))
 (Beat "choose-home" "choose-home" ciro.id
  "Ciro chooses to stay at the family home for the agreed short care period and work on his own drawing there. Enzo agrees; Reem can show her model now. Ciro has not yet carried the drawing inside, and Enzo has not yet reached the Wait Step."
  "Ciro chooses to stay at the family home for the agreed short care period and work on his own drawing there." :pattern "choose to stay with wolf with ?thing" :after #("hear-reem") :group "choice")
 (Beat "go-home" "go-home" ciro.id
  "Ciro carries his actual drawing into the family home to stay with Wolf. The dog and its lead remain at home; the visitor stays outside. Ciro closes the home door. Enzo can now meet Reem for their agreed short demonstration without assuming that Wolf has done anything on cue."
  "Ciro carries his actual drawing into the family home to stay with Wolf." :pattern "carry the drawing home with ?thing" :after #("choose-home") :reveal #(#(ciro.id home.id) #(drawing home.id)))
 (Beat "go-step" "go-step" enzo.id
  "Enzo and Reem go together to the public Wait Step on Market Walk. Reem brings her own paper model. Ciro and Wolf remain at home for the agreed care period. The visitor can follow to the public step; the staff repair shed remains closed."
  "Enzo and Reem go together to the public Wait Step on Market Walk." :pattern "accompany reem to the wait step with ?thing" :after #("go-home") :reveal #(#(enzo.id step.id) #(reem.id step.id) #(model step.id) #(stand step.id)))
 (Beat "show-now" "show-now" reem.id
  "At the Wait Step Reem opens her actual paper model on a separate public stand and Enzo looks at the fold. She folds it shut and keeps it on the stand. This is the agreed demonstration, not a repair. Ciro's drawing and Wolf remain at the family home."
  "At the Wait Step Reem opens her actual paper model on a separate public stand and Enzo looks at the fold." :pattern "show the fold at the wait step with ?thing" :after #("go-step") :reveal #(#(model stand)))
 (Beat "finish-now" "finish-now" enzo.id
  "Enzo checks that Reem's model is on the public stand after the demonstration. Ciro stayed at home with Wolf and his own drawing, and Wolf's lead remains there. The group has not claimed that Wolf reacted in any particular way or that a repair was made."
  "Enzo checks that Reem's model is on the public stand after the demonstration." :pattern "finish the model visit now with ?thing" :after #("show-now") :group "ending")
 (Beat "choose-work" "choose-work" ciro.id
  "Ciro chooses to take his drawing to East Avenue. Enzo agrees to stay with Wolf during the care period, and Reem accepts the specific meeting at the Wait Step at three. Nobody has yet moved to the new place, and the later demonstration has not happened."
  "Ciro chooses to take his drawing to East Avenue." :pattern "choose the east avenue work with ?thing" :after #("hear-reem") :group "choice")
 (Beat "record-later" "record-later" reem.id
  "Reem writes a separate card: ‘Meet Enzo at the Wait Step at three; Reem keeps the model.’ Enzo confirms the words. She keeps the card and her own model together on the table until she picks them up. The note is a plan, not proof of a later demonstration."
  "Reem writes the agreed meeting at three on a separate card." :pattern "record the later model meeting with ?thing" :after #("choose-work") :reveal #(#(card table)))
 (Beat "give-meeting-copy" "give-meeting-copy" reem.id
  "Reem makes a separate copy of the agreed plan and signs it. ‘You may keep this,’ she says. ‘Show it to Ciro and Ned if they are still arranging their time at the step. I can show my model quietly if they need to rest.’ She gives you the signed copy. Her own card stays with the model."
  "Reem gave the visitor a signed copy of the later meeting."
  :pattern "ask ?thing for a meeting copy" :after #("record-later") :reveal #(#(copy-id "pack")))
 (Beat "leave-work" "leave-work" ciro.id
  "Ciro takes his actual drawing and walks from Market Walk onto the joined East Avenue. Enzo goes into the family home and closes the door to remain with Wolf for the care period. Reem keeps her model and the later-meeting card at the public table. No one has asked Wolf to move or perform."
  "Ciro takes his actual drawing and walks from Market Walk onto the joined East Avenue." :pattern "carry the drawing to east avenue with ?thing" :after #("record-later") :reveal #(#(ciro.id avenue.id) #(drawing avenue.id) #(enzo.id home.id)))
 (Beat "finish-later" "finish-later" reem.id
  "Reem checks the model and the card naming the Wait Step at three. Ciro and his drawing are on East Avenue; Enzo and Wolf are at the family home, with the lead there. Reem has not yet shown the model at the later meeting."
  "Reem checks the model and the card naming the Wait Step at three." :pattern "finish the later model plan with ?thing" :after #("leave-work") :group "ending")
 (Beat "ask-lead" "ask-lead" enzo.id
  "Enzo says Wolf's lead belongs to him and is kept at the family home. He has not offered it to the visitor or Ciro. Neither plan requires using the lead or bringing Wolf outside; the choice is who stays available during the planned care time."
  "Enzo says Wolf's lead belongs to him and is kept at the family home." :pattern "ask ?thing about wolfs lead" :after #("prepare"))
 (Beat "ask-door" "ask-door" enzo.id
  "Enzo says Wolf can dash toward an open door, but that is a possibility rather than a claim about what the dog did today. He checked Wolf inside and closed the family door. He wants the care period covered; the group does not need to open the door to repeat that check."
  "Enzo says Wolf can dash toward an open door, but that is a possibility rather than a claim about what the dog did today." :pattern "ask ?thing about the closed door" :after #("check-wolf"))
 (Beat "ask-plan" "ask-plan" reem.id
  "Reem says she can show her own model now if Ciro agrees to stay with Wolf, or keep it for the agreed meeting at three if Enzo stays. Neither option has yet been chosen, and the model remains on the table."
  "Reem says she can show her own model now if Ciro agrees to stay with Wolf, or keep it for the agreed meeting at three if Enzo stays." :pattern "ask ?thing about the two times" :after #("hear-reem"))
 ) :rooms [road.id home.id avenue.id shed.id step.id] :closed [home.id shed.id] :cast {enzo.id road.id ciro.id road.id reem.id road.id wolf.id home.id}
 :props {lead.id home.id table None stand None model None drawing None card None door None copy-id None}
 :local {table (Entity "feature" "the public model table" #("model table" "table") "A table beside the public path.") stand (Entity "feature" "the public model stand" #("model stand" "stand") "The separate stand at the public Wait Step.") model (Entity "feature" "Reem's paper model" #("reems model" "paper model" "model") "Reem's own small folded paper model.") drawing (Entity "feature" "Ciro's drawing" #("ciros drawing" "drawing") "Ciro's own drawing for his work.") card (Entity "feature" "Reem's later meeting card" #("later card" "meeting card" "card") "A separate card for Reem's agreed later meeting.") door (Entity "feature" "the family home door" #("home door" "door") "The closed door of Enzo's family home.")
  copy-id (Entity "item" "Reem's signed meeting copy" #("meeting copy") copy-text)}
 :fixtures [lead.id table stand model drawing card door] :open-holders {table "on" stand "on"} :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem") wolf.id #("wolf") lead.id #("wolf lead" "lead")}
 :answers {"who stays with wolf" care-answer "what happened to reems model" model-answer "where is wolf and the lead" wolf-answer "where is ciros drawing" (fn [w] (cond (= (.get w.positions drawing) home.id) "Ciro's drawing is at the family home with him." (= (.get w.positions drawing) avenue.id) "Ciro's drawing is with him on East Avenue." (in "prepare" w.story) "Ciro's drawing is on the public table." True "Ciro has not yet set out his drawing."))} :village v))
(defclass WolfCare [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "go-step") (not (in "go-home" self.story))) "First let Ciro take his drawing home and stay with Wolf.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-plan") (in "show-now" self.story)) (.play-beat (super) (beat._replace :reply "Reem says she showed her model at the Wait Step while Ciro stayed at home with Wolf."))
        (and (= beat.id "ask-plan") (in "record-later" self.story)) (.play-beat (super) (beat._replace :reply "Reem says the card records a meeting at the Wait Step at three; she keeps the model and has not shown it there yet."))
        (and (= beat.id "ask-plan") (in "go-step" self.story)) (.play-beat (super) (beat._replace :reply "Reem brought her model to the Wait Step; she has not yet shown its fold there."))
        (and (= beat.id "ask-plan") (in "go-home" self.story)) (.play-beat (super) (beat._replace :reply "Ciro and his drawing are at home with Wolf; the demonstration has not yet happened."))
        (and (= beat.id "ask-plan") (in "choose-home" self.story)) (.play-beat (super) (beat._replace :reply "Ciro chose to stay home with Wolf; the group has not yet moved to either place."))
        (and (= beat.id "ask-plan") (in "choose-work" self.story)) (.play-beat (super) (beat._replace :reply "Ciro chose East Avenue work; Reem has not yet written the later meeting card."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item model) (cond (= (.get self.positions model) stand) "Reem's paper model is on the public Wait Step stand after the demonstration." (= (.get self.positions model) step.id) "Reem brought her paper model to the Wait Step; it is not yet on the stand." True "Reem's paper model remains on the public table.")
        (= item drawing) (cond (= (.get self.positions drawing) home.id) "Ciro's drawing is at the family home with Ciro and Wolf." (= (.get self.positions drawing) avenue.id) "Ciro's drawing is with him on East Avenue." True "Ciro's drawing remains on the public table.")
        (= item card) (if (in "record-later" self.story) "Reem's card says to meet Enzo at the Wait Step at three; the meeting has not yet happened." "No later meeting card has been written.")
        (= item stand) (if (= (.get self.positions model) stand) "The public stand holds Reem's paper model after the demonstration." "The public stand does not yet hold the model.")
        (= item table) (cond (in "leave-work" self.story) "The public table holds Reem's model and the later meeting card." (in "go-step" self.story) "The model and Ciro's drawing have left the public table." True "The public table holds Reem's model and Ciro's drawing.")
        (= item door) "Enzo's family home door is closed; the visitor has not been invited inside."
        True (.description (super) item))))
(setv story-type WolfCare entry-room road.id anchor-facts #("eastgate-wolf" "eastgate-wolf-lead" "eastgate-23-market-walk" "market-walk" "east-avenue" "market-repair-shed" "market-repair-shed-wait-step" "enzo-lane" "ciro-lane" "reem-moss")
 walkthroughs {"finish-now" #("ask enzo about wolf and the visit" "ask ciro about his work" "ask reem about her model" "prepare the care discussion with enzo" "check wolf at home with enzo" "check the paper model with reem" "check ciros drawing with ciro" "discuss wolf and the two plans with enzo" "ask ciro about both plans with ciro" "ask reem about both meeting times with reem" "choose to stay with wolf with ciro" "carry the drawing home with ciro" "accompany reem to the wait step with enzo" "go to wait step" "show the fold at the wait step with reem" "finish the model visit now with enzo")
 "finish-later" #("ask enzo about wolf and the visit" "ask ciro about his work" "ask reem about her model" "prepare the care discussion with enzo" "check wolf at home with enzo" "check the paper model with reem" "check ciros drawing with ciro" "discuss wolf and the two plans with enzo" "ask ciro about both plans with ciro" "ask reem about both meeting times with reem" "choose the east avenue work with ciro" "record the later model meeting with reem" "carry the drawing to east avenue with ciro" "finish the later model plan with reem")})
(setv optional-walkthroughs {"finish-later" #("ask enzo about wolf and the visit" "ask ciro about his work" "ask reem about her model" "prepare the care discussion with enzo" "ask enzo about wolfs lead" "check wolf at home with enzo" "ask enzo about the closed door" "check the paper model with reem" "check ciros drawing with ciro" "discuss wolf and the two plans with enzo" "ask ciro about both plans with ciro" "ask reem about both meeting times with reem" "ask reem about the two times" "choose the east avenue work with ciro" "record the later model meeting with reem" "ask reem for a meeting copy" "carry the drawing to east avenue with ciro" "finish the later model plan with reem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
