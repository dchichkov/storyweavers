"Tari and Jo decide how to handle a damp packet."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) box (village.fact "spinney-seed-house-cold-box") house (village.fact "spinney-seed-house") marker (village.fact "spinney-seed-house-cold-box-location-marker") street (village.one house.id "street") tari (village.fact "tari-okoro") jo (village.fact "jo-reed") nell (village.fact "nell-reed") packet "cold-damp-packet" tray "cold-clean-tray" label "cold-original-label" note "cold-packet-note")
(assert (= (box.one "building") house.id))
(assert (= (get box.fields "access") "staff"))
(assert (in tari.id (house.targets "stewards")))
(assert (= (marker.one "kept-at") box.id))
(assert (marker.allowed? "shift" tari.id))
(assert (in jo.id (nell.targets "child")))
(setv entry-room street.id anchor-facts #("spinney-seed-house-cold-box" "spinney-seed-house" "spinney-seed-house-cold-box-location-marker" "tari-okoro" "jo-reed" "nell-reed" "church-spinney"))
(defn result [w] (cond (in "open-end" w.story) "Tari opened the damp packet with the original label beside the seeds on a clean tray. The seeds have not been called dry or ready." (in "wait-end" w.story) "Tari kept the packet closed in a separate marked place for a later check. Its contents have not been checked." True "Tari and Jo have not chosen what to do with the damp packet."))
(defn observation [w] (if (in "checked-edge" w.story) "The outside lower edge of the packet felt damp and the label could still be read. The check did not show whether its contents were damp." "The packet edge and label have not yet been checked."))
(setv story-type
 (connected-story "The Damp Edge" street.id
  "Tari manages the staff-only Spinney Seed House. A closed seed packet near the Cold Box has a damp lower edge after water reached its outside. Jo wants to help; Nell asks whether the seeds inside are wet too. Tari can invite them in for a supervised check. The outside alone cannot answer the question inside. Tari may open the packet onto a clean tray with its label kept beside it, or keep it closed in a separate marked place until a later check."
  "Check the outside and label, then decide how Tari will keep the packet and its contents together."
  {"open-end" #("packet-opened" "Tari opened the packet onto a labeled tray.") "wait-end" #("packet-waits" "Tari kept the packet closed for a later check.")}
  #((Beat "invited" "ask-packet" tari.id
      "Tari says, ‘The seed house is a staff place. You may come in with me for this check, and I will handle the packet.’ Jo asks if a damp outside means the seeds must be wet. Nell says they should not guess before checking it. Tari invites the group to the Cold Box and keeps the store's marker in its place."
      "Tari invited the group for a supervised check." :reveal #(#(tari.id box.id) #(jo.id box.id) #(nell.id box.id)) :pattern "ask ?thing about the packet")
    (Beat "checked-edge" "check-edge" jo.id
      "At the Cold Box, Tari holds the closed packet so Jo can feel its lower outside edge. It feels damp. Nell reads the label, which is still clear. Tari says the outside check does not show whether the seeds inside are damp. She sets the packet on a separate tray and asks the group not to open it without her."
      "The outside edge is damp; the label is readable; the contents are unknown." :after #("invited") :reveal #(#(packet box.id) #(tray box.id) #(label packet)) :pattern "check the packet edge with ?thing")
    (Beat "hear-choice" "ask-choice" nell.id
      "Nell asks what each plan would reveal. Tari says opening the packet onto a clean tray would let her look at the seeds while keeping the original label beside them. Keeping it closed in a separate marked place avoids opening it now but leaves the inside unknown. Jo says either note must say exactly what was checked."
      "Opening allows a look; waiting keeps the inside unknown." :after #("checked-edge") :pattern "ask ?thing about the two plans")
    (Beat "detail-house" "detail-house" tari.id
      "Tari manages the Spinney Seed House and says the inside is for staff. She invited this group in to observe this particular check while she handles the packet. A visitor may not use the invitation to open other packets or move store tools. The public starting place is Church Spinney."
      "The group discussed house." :after #("hear-choice") :pattern "ask ?thing about the seed house")
    (Beat "detail-box" "detail-box" tari.id
      "The Cold Box is a staff place inside the seed house. A packet was near it when water reached the lower outside edge. Tari says the name of the place does not tell them whether the packet contents are wet. They need to describe the edge they actually felt and keep the packet separate."
      "The group discussed box." :after #("hear-choice") :pattern "ask ?thing about the cold box")
    (Beat "detail-edge" "detail-edge" jo.id
      "Jo felt the lower outside edge while Tari held the packet. The edge felt damp, but Jo did not feel the seeds through the paper. Nell asks Jo to say “outside edge” on the note. That makes the useful observation clear without adding a guess about the contents."
      "The group discussed edge." :after #("hear-choice") :pattern "ask ?thing about the damp edge")
    (Beat "detail-label" "detail-label" nell.id
      "Nell reads the original packet label while Tari holds it still. The words are clear enough to identify this packet. If Tari opens it, she will keep the label beside its contents. If it stays closed, the label can stay attached. The group will not mix it with another packet."
      "The group discussed label." :after #("hear-choice") :pattern "ask ?thing about the label")
    (Beat "detail-water" "detail-water" tari.id
      "Tari says water reached the outside of this packet, but she has not seen through its paper. She has moved it away from other packets for the check. Jo asks whether every packet is affected. Tari says their observation is about this one edge, not a report on the whole store."
      "The group discussed water." :after #("hear-choice") :pattern "ask ?thing about the water")
    (Beat "detail-inside" "detail-inside" jo.id
      "Jo wants to know whether the seeds are wet. Tari says opening the packet would allow a look, but a quick look alone may not settle whether they are ready to use. Keeping it closed leaves the inside unknown. Jo agrees to choose what to do without calling either answer certain in advance."
      "The group discussed inside." :after #("hear-choice") :pattern "ask ?thing about the contents")
    (Beat "detail-tray" "detail-tray" tari.id
      "Tari brings a clean tray for this packet only. If she opens it, she can put the contents on the tray and keep the original label beside them. The tray is separate from other seeds. Nell asks Tari to check that nothing else is mixed in before she writes the note."
      "The group discussed tray." :after #("hear-choice") :pattern "ask ?thing about the tray")
    (Beat "detail-open" "detail-open" jo.id
      "Jo says opening would let Tari see the seeds today. Tari agrees, but says the packet would no longer be closed. She will open it herself if they choose that plan. The group should not describe the seeds as dry or ready merely because the packet has been opened."
      "The group discussed open." :after #("hear-choice") :pattern "ask ?thing about opening")
    (Beat "detail-closed" "detail-closed" nell.id
      "Nell says the closed plan avoids opening the packet now and leaves the original label attached. It also leaves the inside unseen. Tari can put the packet in a separate marked place and check later. A note will say what they know about the outside and what remains unknown."
      "The group discussed closed." :after #("hear-choice") :pattern "ask ?thing about leaving it closed")
    (Beat "detail-marker" "detail-marker" tari.id
      "The Cold Box marker belongs to the seed house and is kept at this place. Tari may shift it, but there is no need to move it for this check. Jo can read the marker to find the place; the packet note is a separate item and will not replace it."
      "The group discussed marker." :after #("hear-choice") :pattern "ask ?thing about the location marker")
    (Beat "detail-mix" "detail-mix" jo.id
      "Jo asks what would happen if the contents were poured beside another packet. Tari says it could become hard to tell which label belongs to which seeds. That is why she will use one clean tray and keep the original label with the contents. The group will not combine the packets."
      "The group discussed mix." :after #("hear-choice") :pattern "ask ?thing about mixing seeds")
    (Beat "detail-note" "detail-note" nell.id
      "Nell offers a separate note after the choice. An open packet needs a note saying the contents and label are together for a further check. A closed packet needs a note saying the outside edge is damp and the inside was not checked. Neither note should claim the seeds are ready."
      "The group discussed note." :after #("hear-choice") :pattern "ask ?thing about the note")
    (Beat "detail-guess" "detail-guess" jo.id
      "Jo says the damp edge might mean the inside is wet, but it does not prove it. Nell agrees and asks Jo to keep the observed edge separate from the unanswered question. Tari says that is useful whether they open the packet or decide to wait."
      "The group discussed guess." :after #("hear-choice") :pattern "ask ?thing what they cannot know")
    (Beat "detail-care" "detail-care" tari.id
      "Tari manages the staff place and will handle its packet. Jo may point, read, and choose between the two plans Tari offers, but should not open the packet alone. Nell agrees to check the note with them. This keeps one person responsible for the label and the seeds."
      "The group discussed care." :after #("hear-choice") :pattern "ask ?thing who handles the packet")
    (Beat "detail-choice" "detail-choice" jo.id
      "Jo says opening gives a view inside but changes the packet from closed to open. Waiting keeps it closed but leaves the inside unknown and needs a later check. Tari says both are possible with the packet kept separate. She asks Jo which cost to accept today."
      "The group discussed choice." :after #("hear-choice") :pattern "ask ?thing what each plan gives")
    (Beat "detail-later" "detail-later" tari.id
      "Tari will check again after either plan. If the packet is open, she will keep its label beside the contents and continue from the tray. If it remains closed, she will begin with the marked packet and its waiting note. No one will call a future check completed today."
      "The group discussed later." :after #("hear-choice") :pattern "ask ?thing about the next check")
    (Beat "open-choice" "choose-open" jo.id
      "Jo chooses a supervised look, and Tari agrees. Tari opens the packet herself and tips its contents onto the clean tray. She places the original label beside the seeds so their identity stays with them. The packet is now open and cannot be called sealed; the seeds have not yet been called dry or ready."
      "Tari opened the packet and kept the label with its contents." :after #("hear-choice") :group "packet" :reveal #(#(label tray)) :pattern "choose to open the packet with ?thing")
    (Beat "open-check" "check-tray" nell.id
      "Nell points to the seeds and the original label on the tray. Tari checks that no other seeds are mixed in. Jo asks if they can call the seeds dry. Tari says no: opening let them look, but this short check has not shown that. She writes ‘opened for checking; label beside contents’ on a note."
      "The contents and label stay together, without a claim that the seeds are dry." :after #("open-choice") :reveal #(#(note box.id)) :pattern "check the open tray with ?thing")
    (Beat "open-end" "finish-open" tari.id
      "Tari leaves the labeled contents on the clean tray for her next check. Jo has seen what was inside, and Nell can read the note, but nobody has promised the seeds are ready. Tari keeps the Cold Box marker at the store and thanks the visitors for asking before opening the packet."
      "The opened packet and labeled contents wait for Tari's next check." :after #("open-check") :reveal #(#(note tari.id)) :pattern "finish the open check with ?thing")
    (Beat "wait-choice" "choose-wait" jo.id
      "Jo chooses to keep the packet closed for now. Tari places it in a separate marked spot by the Cold Box and writes that its lower outside edge is damp. Nell asks her to add that the inside has not been checked. Tari agrees; the clear original label stays attached to the packet."
      "The closed packet waits separately with its original label." :after #("hear-choice") :group "packet" :reveal #(#(note box.id)) :pattern "choose to keep it closed with ?thing")
    (Beat "wait-check" "check-note" nell.id
      "Nell reads the note back: ‘Closed packet, damp outside edge, inside not checked.’ Jo checks that the original label is still attached and can be read. Tari says she will inspect the contents later; the waiting note does not mean the seeds are dry, wet, or ready to use."
      "The waiting note distinguishes outside evidence from the unknown inside." :after #("wait-choice") :pattern "check the waiting note with ?thing")
    (Beat "wait-end" "finish-wait" tari.id
      "Tari keeps the closed packet and its waiting note in the marked spot. Jo did not see inside today, but the label and the limit of their check are clear for the next person. Tari retains responsibility for the staff area and the Cold Box marker. The contents still need a later check."
      "The closed labeled packet waits for a later check." :after #("wait-check") :pattern "finish the waiting check with ?thing"))
  :rooms [street.id house.id box.id] :cast {tari.id street.id jo.id street.id nell.id street.id}
  :props {marker.id box.id packet None tray None label None note None}
  :local {packet (Entity "item" "the damp seed packet" #("packet") "A closed seed packet with a damp lower outside edge and a readable label.") tray (Entity "feature" "the clean checking tray" #("tray") "A clean tray for keeping one packet and its contents apart from other seeds.") label (Entity "item" "the original packet label" #("original label" "label") "The readable original label for this packet.") note (Entity "item" "the packet check note" #("check note" "note") "A note recording what Tari checked and what remains unknown.")}
  :fixtures [marker.id packet tray label note] :aliases {tari.id #("tari") jo.id #("jo") nell.id #("nell")}
  :answers {"what happened to the packet" result "what did the outside check show" observation "where is the original label" (fn [w] (at-item w label)) "where is the packet" (fn [w] (at-item w packet)) "where is the packet note" (fn [w] (at-item w note))} :village village))
(defclass PacketCheck [story-type]
 (defn before-travel [self room]
  (when (and (in room [house.id box.id]) (not (in "invited" self.story)))
   (raise (RuleError "Tari manages this staff area. Ask for her invitation before entering.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item packet)
   (cond (in "open-choice" self.story) "The packet has been opened; its contents and original label are together on the clean tray." (in "wait-choice" self.story) "The packet remains closed in a separate marked spot; its lower outside edge is damp." True (.description (super) item))
   (.description (super) item))))
(setv story-type PacketCheck)
(setv walkthroughs {"open-end" #("ask tari about the packet" "go to spinney seed house" "go to cold box" "check the packet edge with jo" "ask nell about the two plans" "choose to open the packet with jo" "check the open tray with nell" "finish the open check with tari") "wait-end" #("ask tari about the packet" "go to spinney seed house" "go to cold box" "check the packet edge with jo" "ask nell about the two plans" "choose to keep it closed with jo" "check the waiting note with nell" "finish the waiting check with tari")})
(setv optional-walkthroughs {"open-end" #("ask tari about the packet" "go to spinney seed house" "go to cold box" "check the packet edge with jo" "ask nell about the two plans" "ask tari about the seed house" "ask tari about the cold box" "ask jo about the damp edge" "ask nell about the label" "ask tari about the water" "ask jo about the contents" "ask tari about the tray" "ask jo about opening" "ask nell about leaving it closed" "ask tari about the location marker" "ask jo about mixing seeds" "ask nell about the note" "ask jo what they cannot know" "ask tari who handles the packet" "ask jo what each plan gives" "ask tari about the next check" "choose to open the packet with jo" "check the open tray with nell" "finish the open check with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
