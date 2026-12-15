"Osman and Sena choose a short walk for Pru."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) pru (village.fact "gorsewell-pru") lead (village.fact "gorsewell-pru-lead") osman (village.fact "osman-yildiz") sena (village.fact "sena-yildiz") home (village.one pru.id "home") street (village.one home.id "street") white (village.fact "whitepath") well (village.fact "well-steps") walk-note "pru-walk-note")
(assert (= (get pru.fields "species") "dog"))
(assert (= (pru.one "owner") osman.id))
(assert (= (lead.one "owner") osman.id))
(assert (in pru.id (lead.targets "used-with")))
(assert (lead.allowed? "lend" osman.id))
(assert (not (lead.allowed? "take" sena.id)))
(assert (in sena.id (osman.targets "child")))
(assert (in white.id (street.targets "joins")))
(assert (in well.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("gorsewell-pru" "gorsewell-pru-lead" "osman-yildiz" "sena-yildiz" "gorsewell-25-haw-lane" "haw-lane" "whitepath" "well-steps"))
(defn result [w] (cond (in "white-end" w.story) "Pru went with Osman and Sena to Whitepath after the cart had passed. Osman held the lead." (in "well-end" w.story) "Pru went with Osman and Sena to Well Steps. Sena held the lead with Osman's permission." True "Pru's short walk has not yet been completed."))
(defn condition [w] (if (in "checked-paths" w.story) "A cart was passing near the Whitepath turn at the time of the check; the Well Steps turn was clear then. This does not describe either street all day." "The two turns have not yet been checked."))
(setv story-type
 (connected-story "Pru at the Two Turns" street.id
  "Osman has brought Pru out on its lead on Haw Lane. Sena wants to take a short walk together. A cart is passing near the Whitepath turn; the Well Steps turn is clear at this moment. Both roads join Haw Lane. They can wait for the cart and go to Whitepath with Osman holding Pru's lead, or take the Well Steps turn now with Sena holding the lead if Osman lends it to her. Pru stays with its people."
  "Check the turns, agree who holds the lead, and take one short walk."
  {"white-end" #("whitepath-walk" "Pru walked to Whitepath after the cart passed.") "well-end" #("well-steps-walk" "Pru walked to Well Steps with Sena holding the lead.")}
  #((Beat "heard" "ask-walk" osman.id
      "Osman says Pru is his dog and the lead is his too. ‘We can walk together, and I can lend the lead to Sena if she asks. Pru stays with us on the lead.’ Sena wants to see which turn gives them room before they choose. Osman points to Whitepath on one side and Well Steps on the other."
      "Osman offered a short walk and may lend Pru's lead." :pattern "ask ?thing about the walk")
    (Beat "checked-paths" "check-paths" sena.id
      "Sena looks toward both turns with Osman. A cart is passing near Whitepath, so they would wait before going that way. The Well Steps turn is clear at this moment. Pru stands beside Osman. Sena says a clear turn now does not promise it will stay clear, and both agree to look again when they move."
      "The cart is passing near Whitepath; Well Steps is clear for now." :after #("heard") :pattern "check the two turns with ?thing")
    (Beat "ask-lead" "ask-lead" osman.id
      "Sena asks whether she may hold Pru's lead on the walk. Osman says yes for the Well Steps plan, while he stays beside her. For the Whitepath plan he will hold it while they wait for the cart and walk together. Sena does not take the lead before the choice. Pru remains beside the person holding it."
      "Osman offered Sena the lead for the Well Steps plan." :after #("checked-paths") :pattern "ask ?thing about the lead")
    (Beat "detail-pru" "detail-pru" osman.id
      "Osman says Pru is his dog and lives with him and Sena on Haw Lane. He brought it out on its own lead for this walk. Sena knows Pru and wants to walk beside it. The group will stay together and will not ask Pru to wait alone while they choose."
      "Osman and Sena discussed pru." :after #("ask-lead") :pattern "ask ?thing about pru")
    (Beat "detail-lead" "detail-lead" osman.id
      "Osman owns Pru’s lead and may lend it. Sena should ask before holding it; an offer for one walk does not give her the lead to keep. Osman stays with Pru in either plan. Sena says she will hand it back at the end of the walk if he lends it to her."
      "Osman and Sena discussed lead." :after #("ask-lead") :pattern "ask ?thing who owns the lead")
    (Beat "detail-white" "detail-white" sena.id
      "Sena wants to see Whitepath today. It joins Haw Lane, but a cart is passing near that turn now. They can stand back and wait for it to pass, then look again before moving. The time spent waiting means the walking part of this short trip will be shorter."
      "Osman and Sena discussed white." :after #("ask-lead") :pattern "ask ?thing about whitepath")
    (Beat "detail-well" "detail-well" sena.id
      "Sena points to the Well Steps turn, which also joins Haw Lane. It is clear at this check. Osman says they should look again before walking, because a clear view at one moment is not a promise about the next. This route will not take them to Whitepath on the short walk."
      "Osman and Sena discussed well." :after #("ask-lead") :pattern "ask ?thing about well steps")
    (Beat "detail-cart" "detail-cart" osman.id
      "Osman watches the cart pass near Whitepath. He asks the group to stand back with Pru rather than hurry past it. Sena says waiting is possible if they choose that turn. Once the cart has gone, they will check the space again before walking; they need not guess how long the road stays clear."
      "Osman and Sena discussed cart." :after #("ask-lead") :pattern "ask ?thing about the cart")
    (Beat "detail-permission" "detail-permission" sena.id
      "Sena asks Osman if she may hold Pru’s lead. He offers it for the Well Steps plan while he stays beside them. She agrees to return it at the end. For the Whitepath plan he prefers to keep it while they wait and walk, and Sena accepts that boundary."
      "Osman and Sena discussed permission." :after #("ask-lead") :pattern "ask ?thing about holding the lead")
    (Beat "detail-together" "detail-together" osman.id
      "Osman says he will stay beside Pru and Sena whichever turn they choose. The person holding the lead will not walk away with Pru alone. Sena points to a place beside him where the group can pause without blocking the way. Pru remains with its people."
      "Osman and Sena discussed together." :after #("ask-lead") :pattern "ask ?thing about staying together")
    (Beat "detail-time" "detail-time" sena.id
      "Sena says they have time for one short walk, not a visit to both turns. Waiting for the cart uses part of that time, but may still be worth it if she wants Whitepath. Starting toward Well Steps gives them that part of the walk now and leaves Whitepath for another day."
      "Osman and Sena discussed time." :after #("ask-lead") :pattern "ask ?thing about the short time")
    (Beat "detail-look" "detail-look" osman.id
      "Osman asks Sena to check the chosen turn immediately before they move. Conditions can change while they are talking. A clear turn at the first look is useful for the choice, but it is not a promise that no one else will come along. Sena agrees to pause and look again."
      "Osman and Sena discussed look." :after #("ask-lead") :pattern "ask ?thing about looking again")
    (Beat "detail-note" "detail-note" sena.id
      "Sena offers to write a small note after the walk. It can say which turn they took, whether they waited, and who held Pru’s lead. Osman asks her not to describe the street as always clear or always busy based on this one look. She agrees."
      "Osman and Sena discussed note." :after #("ask-lead") :pattern "ask ?thing about the walk note")
    (Beat "detail-return" "detail-return" osman.id
      "Osman says that if Sena holds Pru’s lead on the Well Steps walk, she should hand it back to him at the end. It belongs to him and is for Pru. Sena repeats the plan: ask, hold it while they walk together, then give it back. Osman says yes."
      "Osman and Sena discussed return." :after #("ask-lead") :pattern "ask ?thing about returning the lead")
    (Beat "detail-choice" "detail-choice" sena.id
      "Sena says Whitepath means waiting for the cart, with Osman holding the lead. Well Steps means starting after another look and letting her hold the lead with permission, but leaving Whitepath for later. Osman says both are possible. He asks her to choose one while keeping Pru with them."
      "Osman and Sena discussed choice." :after #("ask-lead") :pattern "ask ?thing what each turn costs")
    (Beat "detail-pause" "detail-pause" osman.id
      "Osman says the group can stop together if Pru pauses or someone needs room to pass. Sena will not pull the lead from him or hurry away. Pru can remain beside the person holding it. They do not need to make the dog do anything else to complete a walk."
      "Osman and Sena discussed pause." :after #("ask-lead") :pattern "ask ?thing about stopping")
    (Beat "detail-home" "detail-home" sena.id
      "Sena says Pru lives at the family home on Haw Lane with Osman. Today Pru is already outside with him on the lead; the visitor does not need to enter the private home or fetch any equipment. Osman has made the offer to lend the lead himself."
      "Osman and Sena discussed home." :after #("ask-lead") :pattern "ask ?thing about pru at home")
    (Beat "detail-other" "detail-other" sena.id
      "Sena would like to see both turns eventually. Osman says this short trip has room for one, and they can discuss the other on another day. The note should name the turn actually visited rather than mark both as done. Sena likes being able to choose without claiming everything happened."
      "Osman and Sena discussed other." :after #("ask-lead") :pattern "ask ?thing about the other turn")
    (Beat "white-choice" "choose-white" sena.id
      "Sena chooses Whitepath. Osman keeps Pru's lead and they stand back together while the cart passes. Once the turn is clear again, Osman walks with Pru and Sena toward Whitepath. The wait costs some walking time, but Sena wanted to take that turn today."
      "Osman kept Pru's lead and waited for the cart." :after #("ask-lead") :group "walk" :reveal #(#(osman.id white.id) #(sena.id white.id) #(pru.id white.id) #(lead.id osman.id) #(walk-note white.id)) :pattern "choose the whitepath walk with ?thing")
    (Beat "white-check" "check-white" sena.id
      "On Whitepath, Sena looks back to the Haw Lane turn. Osman still holds Pru's lead. Pru pauses beside them, then moves on with Osman. Sena notes that they waited for the cart on this trip; she cannot say the turn is always busy. They agree to keep this walk short."
      "The group reached Whitepath with Osman holding Pru's lead." :after #("white-choice") :pattern "check the whitepath walk with ?thing")
    (Beat "white-end" "finish-white" osman.id
      "Osman and Sena finish the short walk with Pru on Whitepath. Osman keeps the lead. Sena holds the note about their wait and says she can ask to hold the lead on another walk. Pru went with its people; the group did not leave it behind while the cart passed."
      "The Whitepath walk ended after a wait, with Osman holding the lead." :after #("white-check") :reveal #(#(walk-note sena.id)) :pattern "finish the whitepath walk with ?thing")
    (Beat "well-choice" "choose-well" sena.id
      "Sena chooses Well Steps and asks Osman for the lead he offered. He hands it to her and stays beside her while she holds it. They look at the turn again and walk together with Pru. They can start now rather than wait for the passing cart, but will not visit Whitepath on this short trip."
      "Sena borrowed Pru's lead for the Well Steps walk." :after #("ask-lead") :group "walk" :reveal #(#(osman.id well.id) #(sena.id well.id) #(pru.id well.id) #(lead.id sena.id) #(walk-note well.id)) :pattern "choose the well steps walk with ?thing")
    (Beat "well-check" "check-well" osman.id
      "On Well Steps, Sena stops beside Osman with Pru. She checks that she is still holding the lead, then gives it back to Osman as agreed. Osman thanks her for asking before taking it. The group has reached the other turn; the note records that Whitepath was not visited on this walk."
      "Sena returned the borrowed lead to Osman on Well Steps." :after #("well-choice") :reveal #(#(lead.id osman.id)) :pattern "check the well steps walk with ?thing")
    (Beat "well-end" "finish-well" osman.id
      "Osman keeps Pru's lead as the short walk finishes on Well Steps. Sena keeps the note and is pleased she held the lead with his permission. They did not go to Whitepath; they can choose that turn another time. The clear turn was an observation at the start, not a promise about the whole street."
      "The Well Steps walk ended with the lead back in Osman's hand." :after #("well-check") :reveal #(#(walk-note sena.id)) :pattern "finish the well steps walk with ?thing"))
  :rooms [street.id white.id well.id] :cast {osman.id street.id sena.id street.id pru.id street.id}
  :props {lead.id osman.id walk-note None}
  :local {walk-note (Entity "item" "the short walk note" #("walk note" "note") "A small note for the turn they actually chose and what happened.")}
  :fixtures [lead.id walk-note] :aliases {osman.id #("osman") sena.id #("sena") pru.id #("pru")}
  :answers {"where did pru walk" result "what did they see at the turns" condition "where is pru" (fn [w] (at-item w pru.id)) "where is pru's lead" (fn [w] (at-item w lead.id)) "where is the walk note" (fn [w] (at-item w walk-note))} :village village))
(defclass PruWalk [story-type]
 (defn description [self item]
  (if (= item lead.id)
   (cond (and (in "well-choice" self.story) (not (in "well-check" self.story))) "Pru's lead is held by Sena with Osman's permission." (in "white-choice" self.story) "Pru's lead is held by Osman for the Whitepath walk." True "Pru's lead is held by its owner Osman.")
   (.description (super) item))))
(setv story-type PruWalk)
(setv walkthroughs {"white-end" #("ask osman about the walk" "check the two turns with sena" "ask osman about the lead" "choose the whitepath walk with sena" "go to whitepath" "check the whitepath walk with sena" "finish the whitepath walk with osman") "well-end" #("ask osman about the walk" "check the two turns with sena" "ask osman about the lead" "choose the well steps walk with sena" "go to well steps" "check the well steps walk with osman" "finish the well steps walk with osman")})
(setv optional-walkthroughs {"well-end" #("ask osman about the walk" "check the two turns with sena" "ask osman about the lead" "ask osman about pru" "ask osman who owns the lead" "ask sena about whitepath" "ask sena about well steps" "ask osman about the cart" "ask sena about holding the lead" "ask osman about staying together" "ask sena about the short time" "ask osman about looking again" "ask sena about the walk note" "ask osman about returning the lead" "ask sena what each turn costs" "ask osman about stopping" "ask sena about pru at home" "ask sena about the other turn" "choose the well steps walk with sena" "go to well steps" "check the well steps walk with osman" "finish the well steps walk with osman")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
