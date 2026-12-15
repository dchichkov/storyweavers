"Wag Can Come or Wait"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) wag (v.fact "gorsewell-wag") osman (v.one wag.id "owner") home (v.one wag.id "home") road (v.one home.id "street") lead (v.fact "gorsewell-wag-lead") sena (v.fact "sena-yildiz") usha (v.fact "usha-patel") owner-place "wag-choice-owner-place" greeting "wag-choice-greeting-place" seat "wag-choice-seat" table "wag-choice-table" display "wag-choice-display" picture "wag-choice-picture")
(assert (= "dog" (get wag.fields "species")))
(assert (= osman.id (lead.one "owner")))
(assert (= wag.id (lead.one "used-with")))
(assert (= home.id (get (v.initial-placement lead.id) 0)))
(assert (lead.allowed? "shift" osman.id))
(assert (= osman.id (sena.one "parent")))
(assert (in usha.id (osman.targets "neighbor")))
(defn dog-answer [w] (cond (in "wait-approach" w.story) "Wag chose to approach the seated Usha and paused at the greeting place; Osman followed with the lead." (in "prepare" w.story) "Wag is beside Osman at the owner place and has not approached Usha." True "The public waiting places have not yet been prepared."))
(defn result-answer [w] (cond (in "say-hello" w.story) "Usha said hello from her seat after Wag chose to approach; she did not touch or feed the dog." (in "place-picture" w.story) "Sena placed her picture on the display and Usha looked; Wag remained beside Osman." True "Usha has not yet greeted Wag or finished the picture activity."))
(defn lead-answer [w] (if (= (.get w.positions lead.id) osman.id) "Osman owns and holds Wag's lead for this visit; he has not offered it to another person." "Wag's lead is kept at the family home; Osman has not yet brought it out."))
(setv story-type (connected-story "Wag Can Come or Wait" road.id
 "On Haw Lane, Usha is deciding whether she wants a close greeting with Wag, Osman's dog. Osman keeps the lead while Sena offers a separate picture activity. Usha can wait to see whether Wag chooses to approach, or look at the picture while Wag stays beside Osman."
 "Give Usha room to choose, and let Wag's actual response determine whether a greeting happens."
 {"finish-greeting" #("finish-greeting" "Wag chooses to approach, then Usha says hello from her seat.") "finish-picture" #("finish-picture" "Sena displays her picture while Wag stays beside Osman.")}
 #(
 (Beat "ask-osman" "ask-osman" osman.id
  "Osman is on public Haw Lane with Wag, his small dog, on Osman's own lead. Wag is beside him at the edge of a clear place. Sena has brought a small paper picture, and their neighbor Usha is deciding whether she wants the dog near her today. Osman says Wag can choose whether to approach; nobody needs to pull or call the dog over."
  "Osman is on public Haw Lane with Wag, his small dog, on Osman's own lead." :pattern "ask ?thing about wag" :reveal #(#(wag.id road.id) #(lead.id osman.id)))
 (Beat "ask-usha" "ask-usha" usha.id
  "Usha says she likes seeing Wag but is not sure she wants a close greeting. She would rather sit and decide than have someone bring the dog to her. She can also look at Sena's paper picture from a separate table while Osman and Wag wait nearby. She asks to hear both possibilities before choosing."
  "Usha says she likes seeing Wag but is not sure she wants a close greeting." :pattern "ask ?thing about the greeting" :after #("ask-osman"))
 (Beat "ask-sena" "ask-sena" sena.id
  "Sena says the small picture is hers. She can keep it on the table while Usha waits for a possible greeting, or place it on a low display if Usha chooses the table activity. The picture is not a toy for Wag and will not be used to call the dog. Sena will move her own paper."
  "Sena says the small picture is hers." :pattern "ask ?thing about the picture" :after #("ask-usha"))
 (Beat "check-lead" "check-lead" osman.id
  "Osman points to Wag's lead. It belongs to him, is used with Wag and normally stays at the family home. Osman holds it for this visit and has not offered it to Usha, Sena or the visitor. He can follow Wag's small movements it chooses while keeping the public path clear."
  "Osman points to Wag's lead." :pattern "check wags lead with ?thing" :after #("ask-sena"))
 (Beat "prepare" "prepare" sena.id
  "Sena sets a seat and a separate table beside the public way, with a clear path between them and the street. She places her picture on the table and an empty low display beside it. Usha sits at the seat. Osman stands with Wag at a separate owner place; the dog has not approached Usha."
  "Sena sets a seat and a separate table beside the public way, with a clear path between them and the street." :pattern "prepare the seated place with ?thing" :after #("check-lead") :reveal #(#(owner-place road.id) #(greeting road.id) #(seat road.id) #(table road.id) #(display road.id) #(picture table) #(osman.id owner-place) #(wag.id owner-place) #(usha.id seat) #(sena.id table)))
 (Beat "check-space" "check-space" usha.id
  "Usha checks that the clear path remains open and that she can stay seated without reaching toward Wag. Osman keeps the lead and stays with the dog at the owner place. Sena can reach her own picture at the table. The group has not yet chosen whether Usha will wait for a possible greeting or look at the picture."
  "Usha checks that the clear path remains open and that she can stay seated without reaching toward Wag." :pattern "check the space with ?thing" :after #("prepare"))
 (Beat "watch-first" "watch-first" osman.id
  "Osman waits without pulling the lead or giving a cue. Wag looks toward Usha and remains beside him. Usha says that looking once does not tell them what Wag will do next. The dog has not approached, and she can still choose the table activity."
  "Osman waits without pulling the lead or giving a cue." :pattern "watch wag from the owner place with ?thing" :after #("check-space"))
 (Beat "compare" "compare" sena.id
  "Sena compares the plans. Usha can remain seated and wait to see whether Wag chooses to approach, while Sena keeps her picture on the table. Or Usha can choose the separate table activity and Sena will put her picture on the low display, leaving Wag with Osman. Neither choice is a command to the dog."
  "Sena compares the plans." :pattern "compare the two quiet plans with ?thing" :after #("watch-first"))
 (Beat "check-picture" "check-picture" sena.id
  "Sena checks that the low display is empty and the actual paper picture is on her table. She can move it herself for the table activity. Usha does not need to cross in front of the dog to see it. The picture has not been placed on the display yet."
  "Sena checks that the low display is empty and the actual paper picture is on her table." :pattern "check the paper display with ?thing" :after #("compare"))
 (Beat "discuss" "discuss" osman.id
  "Osman says he will keep Wag's lead in either plan. If Usha waits and Wag does not approach, they can simply stop; if it does, Usha may still say no to a greeting. If Usha chooses the picture, Sena can place her own paper while Wag remains beside Osman. Usha's choice will not be treated as a promise about the dog's response."
  "Osman says he will keep Wag's lead in either plan." :pattern "discuss the space with ?thing" :after #("check-picture"))
 (Beat "choose-greeting" "choose-greeting" usha.id
  "Usha chooses to stay seated and see whether Wag approaches. Osman agrees to follow the dog without pulling it toward her. Sena keeps her picture on the table. Wag is still beside Osman; no greeting has happened merely because Usha chose to wait."
  "Usha chooses to stay seated and see whether Wag approaches." :pattern "choose to wait for a greeting with ?thing" :after #("discuss") :group "choice")
 (Beat "wait-approach" "wait-approach" osman.id
  "The group waits quietly. Wag chooses to walk a few steps toward the seated Usha and pauses at the separate greeting place. Osman follows while keeping his own lead. Usha does not reach for the dog. The approach happened in this visit; it does not promise what Wag will choose another time."
  "The group waits quietly." :pattern "wait for wags choice with ?thing" :after #("choose-greeting") :reveal #(#(wag.id greeting) #(osman.id greeting)))
 (Beat "say-hello" "say-hello" usha.id
  "Usha chooses to say hello softly from her seat. Wag remains at the greeting place beside Osman. She does not touch or feed the dog, and Osman keeps the lead. Sena's picture remains on the table; this greeting is a real action by Usha after Wag chose to approach."
  "Usha chooses to say hello softly from her seat." :pattern "say hello from the seat with ?thing" :after #("wait-approach"))
 (Beat "finish-greeting" "finish-greeting" sena.id
  "Sena checks that Wag and Osman are at the greeting place, Usha is at her seat, and the lead remains with Osman. Her own picture is still on the table and the display is empty. Usha chose to speak only after Wag approached and paused."
  "Sena checks that Wag and Osman are at the greeting place, Usha is at her seat, and the lead remains with Osman." :pattern "finish the seated greeting with ?thing" :after #("say-hello") :group "ending")
 (Beat "choose-picture" "choose-picture" usha.id
  "Usha chooses to look at Sena's picture instead of waiting for a greeting. Sena agrees to set it on the low display. Osman stays at the owner place with Wag and keeps the lead. The picture has not moved yet, and Wag has not been asked to approach."
  "Usha chooses to look at Sena's picture instead of waiting for a greeting." :pattern "choose the table activity with ?thing" :after #("discuss") :group "choice")
 (Beat "place-picture" "place-picture" sena.id
  "Sena moves her actual picture from the table to the low display. Usha looks at it from the separate seat. Wag remains beside Osman at the owner place and is free to settle there; nobody pulls it toward Usha. The lead remains with Osman."
  "Sena moves her actual picture from the table to the low display." :pattern "place the picture on the display with ?thing" :after #("choose-picture") :reveal #(#(picture display)))
 (Beat "finish-picture" "finish-picture" usha.id
  "Usha checks that Sena's picture is on the display and thanks Sena for showing it. Wag remains at the owner place with Osman, and no close greeting has been claimed. The public path is clear and the lead remains with its owner."
  "Usha checks that Sena's picture is on the display and thanks Sena for showing it." :pattern "finish the picture activity with ?thing" :after #("place-picture") :group "ending")
 (Beat "ask-lead" "ask-lead" osman.id
  "Osman says the lead belongs to him and is used with Wag. He is holding it for this visit and has not offered it to another person. Keeping hold of the lead does not require pulling Wag to Usha or treating a possible approach as certain."
  "Osman says the lead belongs to him and is used with Wag." :pattern "ask ?thing about the lead" :after #("check-lead"))
 (Beat "ask-first" "ask-first" usha.id
  "Usha says Wag looked toward her and remained beside Osman during the first check. That did not tell her whether the dog would approach later. She can choose her own activity without claiming to know the next response."
  "Usha says Wag looked toward her and remained beside Osman during the first check." :pattern "ask ?thing about the first look" :after #("watch-first"))
 (Beat "ask-plan" "ask-plan" sena.id
  "Sena says the greeting plan is a wait, not a command to Wag. The picture plan lets her place her own paper on the low display while Usha looks. Neither plan has been chosen or carried out yet."
  "Sena says the greeting plan is a wait, not a command to Wag." :pattern "ask ?thing about the two plans" :after #("discuss"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {osman.id road.id sena.id road.id usha.id road.id wag.id home.id}
 :props {lead.id home.id owner-place None greeting None seat None table None display None picture None}
 :local {owner-place (Entity "feature" "the owner waiting place" #("owner place") "The place where Osman and Wag begin.") greeting (Entity "feature" "the greeting place" #("greeting place") "A separate place near Usha's seat.") seat (Entity "feature" "Usha's seat" #("ushas seat" "seat") "Usha's place for either quiet choice.") table (Entity "feature" "Sena's picture table" #("picture table" "table") "The table for Sena's paper picture.") display (Entity "feature" "the low picture display" #("picture display" "display") "A low place where Sena may show her own picture.") picture (Entity "feature" "Sena's paper picture" #("paper picture" "picture") "A separate picture owned by Sena, not a dog toy.")}
 :fixtures [lead.id owner-place greeting seat table display picture] :open-holders {owner-place "on" greeting "on" seat "on" table "on" display "on"} :aliases {osman.id #("osman") sena.id #("sena") usha.id #("usha") wag.id #("wag") lead.id #("wag lead" "lead")}
 :answers {"where is wag" dog-answer "what did usha choose to do" result-answer "who holds wags lead" lead-answer} :village v))
(defclass WagChoice [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "say-hello") (not (in "wait-approach" self.story))) "First wait to see whether Wag chooses to approach.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-first") (in "wait-approach" self.story)) (.play-beat (super) (beat._replace :reply "Usha says Wag first looked and stayed beside Osman; later Wag chose to approach and pause. That describes this visit only."))
        (and (= beat.id "ask-plan") (and (in "wait-approach" self.story) (not (in "say-hello" self.story)))) (.play-beat (super) (beat._replace :reply "Sena says Wag chose to approach and paused; Usha has not yet said hello."))
        (and (= beat.id "ask-plan") (in "say-hello" self.story)) (.play-beat (super) (beat._replace :reply "Sena says Usha spoke from her seat after Wag chose to approach; the picture remains on the table."))
        (and (= beat.id "ask-plan") (in "place-picture" self.story)) (.play-beat (super) (beat._replace :reply "Sena says her picture is on the display, while Wag remains with Osman at the owner place."))
        (and (= beat.id "ask-plan") (in "choose-greeting" self.story)) (.play-beat (super) (beat._replace :reply "Sena says Usha chose to wait for a possible greeting; Wag has not yet approached."))
        (and (= beat.id "ask-plan") (in "choose-picture" self.story)) (.play-beat (super) (beat._replace :reply "Sena says Usha chose the picture activity; Sena has not yet moved the paper."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item wag.id) (dog-answer self)
        (= item owner-place) (if (= (.get self.positions wag.id) owner-place) "Osman and Wag are at the owner place." "Osman and Wag left the owner place together.")
        (= item greeting) (if (= (.get self.positions wag.id) greeting) "Wag paused at the greeting place; Osman is beside the dog with the lead." "Wag has not approached the greeting place.")
        (= item seat) "Usha is seated here for her chosen activity."
        (= item picture) (if (= (.get self.positions picture) display) "Sena's actual paper picture is on the low display." "Sena's paper picture remains on the table.")
        (= item display) (if (= (.get self.positions picture) display) "The low display holds Sena's paper picture." "The low picture display is empty.")
        (= item table) (if (= (.get self.positions picture) table) "Sena's table holds her paper picture." "Sena's picture is no longer on the table.")
        True (.description (super) item))))
(setv story-type WagChoice entry-room road.id anchor-facts #("gorsewell-wag" "gorsewell-wag-lead" "gorsewell-25-haw-lane" "haw-lane" "osman-yildiz" "sena-yildiz" "usha-patel")
 walkthroughs {"finish-greeting" #("ask osman about wag" "ask usha about the greeting" "ask sena about the picture" "check wags lead with osman" "prepare the seated place with sena" "check the space with usha" "watch wag from the owner place with osman" "compare the two quiet plans with sena" "check the paper display with sena" "discuss the space with osman" "choose to wait for a greeting with usha" "wait for wags choice with osman" "say hello from the seat with usha" "finish the seated greeting with sena")
 "finish-picture" #("ask osman about wag" "ask usha about the greeting" "ask sena about the picture" "check wags lead with osman" "prepare the seated place with sena" "check the space with usha" "watch wag from the owner place with osman" "compare the two quiet plans with sena" "check the paper display with sena" "discuss the space with osman" "choose the table activity with usha" "place the picture on the display with sena" "finish the picture activity with usha")})
(setv optional-walkthroughs {"finish-greeting" #("ask osman about wag" "ask usha about the greeting" "ask sena about the picture" "check wags lead with osman" "ask osman about the lead" "prepare the seated place with sena" "check the space with usha" "watch wag from the owner place with osman" "ask usha about the first look" "compare the two quiet plans with sena" "check the paper display with sena" "discuss the space with osman" "ask sena about the two plans" "choose to wait for a greeting with usha" "wait for wags choice with osman" "say hello from the seat with usha" "finish the seated greeting with sena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
