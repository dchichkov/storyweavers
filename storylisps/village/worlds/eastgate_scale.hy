"Reem explains what the street scale includes in a reading."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) place (village.fact "eastgate-parcel-room-street-scale") weight (village.fact "eastgate-parcel-room-street-scale-check-weight")
      room (village.fact "eastgate-parcel-room") reem (village.fact "reem-moss") faris (village.fact "faris-moss")
      enzo (village.fact "enzo-lane") street (village.one room.id "street")
      box "scale-demo-box" blocks "scale-demo-blocks" card "scale-demo-card" tray "scale-demo-tray")
(assert (= (get room.fields "access") "public"))
(assert (= (get place.fields "access") "public"))
(assert (= (place.one "building") room.id))
(assert (= (weight.one "owner") room.id))
(assert (weight.allowed? "shift" reem.id))
(assert (not (weight.allowed? "take" faris.id)))
(assert (room.allowed? "manage" reem.id))
(assert (in reem.id (faris.targets "parent")))
(setv entry-room street.id anchor-facts #("eastgate-parcel-room-street-scale" "eastgate-parcel-room-street-scale-check-weight" "eastgate-parcel-room" "reem-moss" "faris-moss" "enzo-lane" "east-avenue"))
(defn outcome [w]
 (cond (in "packed-finished" w.story) "Reem weighed the box with both blocks inside. The card records the packed total, including the box."
       (in "loose-finished" w.story) "Reem weighed the two blocks without the box. The card records the blocks alone; they still need packing."
       True "The group has not yet chosen what to weigh."))
(defn check-answer [w] (if (in "checked-scale" w.story) "Reem checked the street scale with the parcel room's check weight and returned the weight to its place." "Reem has not yet checked the scale."))
(setv story-type
 (connected-story "What Is on the Scale" street.id
  "Reem has a small box and two blocks for a scale lesson at Eastgate Parcel Room. Faris wants to know how heavy the blocks are; Enzo wants the weight of the packed box. The public Street Scale can answer either question, but the group has time to record only one reading before the next customer arrives."
  "Check the scale with Reem, choose exactly what goes on it, and label the reading so the next person knows what it includes."
  {"packed-finished" #("packed-reading" "The card records the packed box and its contents.") "loose-finished" #("blocks-reading" "The card records the blocks without their box.")}
  #((Beat "heard" "ask-scale" reem.id
      "Reem holds up the box. ‘If we put the blocks in this, the reading includes the box. If we weigh the blocks alone, it does not.’ Faris wants the blocks alone; Enzo wants to know the packed weight. Reem invites the group to the public Street Scale inside the parcel room. She will handle its check weight."
      "Reem explained the two different questions and invited the group to the public scale." :pattern "ask ?thing about the scale")
    (Beat "enter" "accept-invite" reem.id
      "Reem leads the group to the Street Scale in the public parcel room. The check weight belongs to the parcel room and only Reem may shift or lend it. Faris sets the box and blocks on a separate tray, clear of the scale until the check is complete. Enzo leaves space for the next customer to pass."
      "The group reached the public scale while Reem retained control of its check weight." :after #("heard") :reveal #(#(reem.id place.id) #(faris.id place.id) #(enzo.id place.id) #(tray place.id) #(box tray) #(blocks tray) #(card tray)) :pattern "accept the invitation from ?thing")
    (Beat "checked-scale" "check-scale" reem.id
      "Reem puts the parcel room's check weight on the scale and checks the reading against its known mark. She returns the weight to its place before the lesson. Faris asks whether that means the box is without weight. Reem laughs. ‘No. It means we checked the scale; we still need to say what we put on it.’"
      "Reem checked the scale with its weight and returned the weight." :after #("enter") :pattern "ask ?thing to check the scale")
    (Beat "test-box" "lift-box" box
      "Faris lifts the empty box and then a block with Reem watching. The box has some weight of its own. Enzo asks whether the group can ignore that weight in a packed reading. Faris says no: the scale feels everything on it. Reem puts both items back on the tray without taking a reading yet."
      "Faris noticed that the empty box adds to a packed reading." :after #("checked-scale") :pattern "lift the empty ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" reem.id
      "Reem says the check weight belongs to the parcel room and is kept at the Street Scale. She can shift it to check the scale, then returns it. Faris asks to carry it home. Reem says no: it stays here for the next check. The blocks and box are separate lesson items, not the shop’s check weight."
      "Reem returned the parcel room’s check weight to its place." :after #("test-box") :pattern "ask ?thing about the check weight")
    (Beat "ask-check-detail" "ask-check-detail" reem.id
      "Faris asks whether a good check means every parcel weighs the same. Reem says it only tells them the scale agrees with the known mark for that check. They still need to put the chosen objects on the scale and read it. Enzo repeats the two separate jobs: check the scale, then weigh the chosen load."
      "The check tests the scale; it is not the parcel reading." :after #("test-box") :pattern "ask ?thing what the check means")
    (Beat "ask-box-detail" "ask-box-detail" faris.id
      "Faris lifts the empty box and notices it is not without weight. He asks whether it matters if the box is small. Enzo says even a small box adds to the total if it is on the scale. Reem puts it back on the tray. They will not assign a number to its weight without a separate reading."
      "The empty box has weight, but its amount was not separately measured." :after #("test-box") :pattern "ask ?thing about the empty box")
    (Beat "ask-blocks-detail" "ask-blocks-detail" faris.id
      "Faris holds the two blocks together and wants to know their combined weight. He does not need the weight of each block separately today. Reem says they can put both on the scale together if that is the chosen question. Enzo asks for the label “two blocks” so a reader does not think the number is for one."
      "Faris wants one combined reading for both blocks." :after #("test-box") :pattern "ask ?thing about the blocks")
    (Beat "ask-packed-detail" "ask-packed-detail" enzo.id
      "Enzo wants to know the weight he would carry when the blocks are inside the closed box. The box is part of that load. He agrees the reading would not tell Faris the blocks-only weight. Faris asks whether he can still take his reading another day. Reem says yes, when the scale is free."
      "Enzo wants the packed total, including the box." :after #("test-box") :pattern "ask ?thing about carrying the box")
    (Beat "ask-label-detail" "ask-label-detail" reem.id
      "Reem asks Faris to leave room beside the number for words. A number without the objects named could be mistaken for a different reading. He writes two possible labels on scrap: “two blocks, no box” and “box and two blocks.” They will copy only the label that matches what they actually weigh."
      "The label must say which objects were weighed." :after #("test-box") :pattern "ask ?thing about the card")
    (Beat "ask-settle-detail" "ask-settle-detail" reem.id
      "Reem shows Faris the scale before adding the lesson objects. She says they must wait for the reading to settle rather than call out the first moving value. Enzo asks whether a person should touch the box while reading. Reem says to let it rest on the scale; a hand could change what is supported."
      "The group will let the load rest and the reading settle." :after #("test-box") :pattern "ask ?thing about the moving reading")
    (Beat "ask-space-detail" "ask-space-detail" enzo.id
      "Enzo walks through the public room and checks that the lesson tray leaves the path to the hatch clear. Reem says the next customer is due soon, so the group has time to record one reading. Faris asks if another reading is forbidden. “Not later,” she says. “We are leaving the scale free for its next use now.”"
      "The group will keep the public path clear and leave time for the next customer." :after #("test-box") :pattern "ask ?thing about the next customer")
    (Beat "ask-both-detail" "ask-both-detail" faris.id
      "Faris suggests putting one number beside both possible labels to save time. Reem asks him to hold the empty box. He feels its weight and crosses out the idea. “The number changes if the box is included,” he says. Enzo agrees they should leave the unanswered question blank rather than borrow the first result."
      "One reading cannot answer both differently loaded questions." :after #("test-box") :pattern "ask ?thing why not write both")
    (Beat "ask-note-detail" "ask-note-detail" enzo.id
      "Enzo points to the blank card. “A number can be right but still be misleading if we leave out what was on the scale.” Faris writes “what” beside the space for the number. Reem agrees to read the final label back with the result before clearing the scale."
      "The card will pair the number with the objects weighed." :after #("test-box") :pattern "ask ?thing what the number means")
    (Beat "ask-turn-detail" "ask-turn-detail" faris.id
      "Faris wants the blocks-only reading and accepts that Enzo wants the packed reading. He asks whether giving Enzo the first turn means he has lost his question. Reem says they can save it for another visit; today’s card should not imply it was answered. Enzo agrees to the same rule if Faris’s reading is chosen."
      "The unanswered reading can be saved without pretending it was measured." :after #("test-box") :pattern "ask ?thing about another turn")
    (Beat "choice" "ask-choice" faris.id
      "Faris wants a reading of the blocks themselves. Enzo wants the packed total because he is interested in what would travel. Reem says either is a useful question, but a single reading cannot be labeled as both. The next customer is due soon, so the group must choose one now and can try the other later."
      "The group can record blocks alone or a packed box including its weight." :after #("test-box") :pattern "ask ?thing which reading to take")
    (Beat "packed-choice" "choose-packed" enzo.id
      "Enzo chooses the packed reading after Faris agrees to save the blocks-only question. Reem puts both blocks in the box and closes it. Faris checks that the tray is empty of blocks before Reem places the box on the scale. The card is blank until the scale settles."
      "The group chose one reading of the box and both blocks together." :after #("choice") :group "reading" :reveal #(#(blocks box) #(box place.id)) :pattern "choose the packed box with ?thing")
    (Beat "packed-read" "read-packed" reem.id
      "Reem waits for the scale to settle and reads the result aloud. Faris writes the number on the card, followed by ‘box and two blocks’. Enzo asks him to add ‘including box’ so no one mistakes it for the blocks alone. Reem returns the packed box to the tray after the reading."
      "The card records a settled packed reading including the box." :after #("packed-choice") :reveal #(#(card tray) #(box tray)) :pattern "read the packed weight with ?thing")
    (Beat "packed-finished" "finish-packed" faris.id
      "Faris reads his label back: ‘The box and two blocks together, including the box.’ Reem agrees it says what was on the scale. Enzo keeps the packed box ready to carry; Faris keeps the card. The blocks-only weight remains not yet weighed today, but the recorded number will not be confused with it."
      "The packed reading is labeled; the blocks-only question remains for later." :after #("packed-read") :reveal #(#(box enzo.id) #(card faris.id)) :pattern "finish the packed reading with ?thing")
    (Beat "loose-choice" "choose-loose" faris.id
      "Faris chooses to weigh the blocks alone, and Enzo agrees to save the packed question. Reem leaves the empty box on the tray and places the two blocks on the scale together. Faris checks that the box is not touching the scale before she reads it."
      "The group chose one reading of the two blocks without the box." :after #("choice") :group "reading" :reveal #(#(blocks place.id)) :pattern "choose the blocks alone with ?thing")
    (Beat "loose-read" "read-loose" reem.id
      "Reem waits for the scale to settle and reads the result aloud. Faris writes the number and ‘two blocks, no box’ on the card. Enzo asks whether that is the weight of a packed parcel. Faris points to the empty box on the tray. ‘Not until the box is included.’ Reem moves the blocks back beside it."
      "The card records a settled reading of the blocks without the box." :after #("loose-choice") :reveal #(#(blocks tray) #(card tray)) :pattern "read the block weight with ?thing")
    (Beat "loose-finished" "finish-loose" faris.id
      "Faris keeps the card marked ‘two blocks, no box’. Enzo takes the empty box and blocks to pack later. The group knows the blocks-only reading, but cannot use that number as the packed weight without counting the box. Reem clears the scale for the next customer."
      "The blocks-only reading is labeled; the packed question remains for later." :after #("loose-read") :reveal #(#(blocks enzo.id) #(box enzo.id) #(card faris.id)) :pattern "finish the block reading with ?thing"))
  :rooms [street.id room.id place.id] :cast {reem.id street.id faris.id street.id enzo.id street.id}
  :props {weight.id None tray None box None blocks None card None}
  :local {tray (Entity "feature" "the lesson tray" #("tray") "A tray for the box and blocks before weighing.") box (Entity "feature" "the empty box" #("box") "A small box with its own weight.") blocks (Entity "item" "the two blocks" #("blocks") "Two blocks to weigh together.") card (Entity "item" "the reading card" #("card") "A place to write the number and what was weighed.")}
  :fixtures [weight.id tray box blocks card] :open-holders {tray "on" box "in"} :aliases {reem.id #("reem") faris.id #("faris") enzo.id #("enzo") place.id #("scale")}
  :answers {"what was weighed" outcome "how was the scale checked" check-answer "where is the reading card" (fn [w] (at-item w card)) "where is the box" (fn [w] (at-item w box))} :village village))
(setv walkthroughs {"packed-finished" #("ask reem about the scale" "accept the invitation from reem" "go to eastgate parcel room" "go to street scale" "ask reem to check the scale" "lift the empty box" "ask faris which reading to take" "choose the packed box with enzo" "read the packed weight with reem" "finish the packed reading with faris")
 "loose-finished" #("ask reem about the scale" "accept the invitation from reem" "go to eastgate parcel room" "go to street scale" "ask reem to check the scale" "lift the empty box" "ask faris which reading to take" "choose the blocks alone with faris" "read the block weight with reem" "finish the block reading with faris")})
(setv optional-walkthroughs {"loose-finished" #("ask reem about the scale" "accept the invitation from reem" "go to eastgate parcel room" "go to street scale" "ask reem to check the scale" "lift the empty box" "ask reem about the check weight" "ask reem what the check means" "ask faris about the empty box" "ask faris about the blocks" "ask enzo about carrying the box" "ask reem about the card" "ask reem about the moving reading" "ask enzo about the next customer" "ask faris why not write both" "ask enzo what the number means" "ask faris about another turn" "ask faris which reading to take" "choose the blocks alone with faris" "read the block weight with reem" "finish the block reading with faris")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
