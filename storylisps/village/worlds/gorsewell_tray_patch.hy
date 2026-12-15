"Jemal compares one tray patch at two times."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) tray (village.fact "haw-garden-hut-drip-tray") hut (village.fact "haw-garden-hut") scoop (village.fact "haw-garden-hut-drip-tray-sorting-scoop") street (village.one hut.id "street") jemal (village.fact "jemal-kade") kiran (village.fact "kiran-patel") meera (village.fact "meera-patel") pot "tray-plant-pot" patch "tray-wet-patch" second "tray-spare-tray" local-mark "tray-corner-check" frame-mark "tray-frame-check" note "tray-patch-note")
(assert (= (get tray.fields "access") "public"))
(assert (= (tray.one "building") hut.id))
(assert (in jemal.id (hut.targets "stewards")))
(assert (= (scoop.one "kept-at") tray.id))
(assert (in kiran.id (meera.targets "sibling")))
(setv entry-room street.id anchor-facts #("haw-garden-hut-drip-tray" "haw-garden-hut" "haw-garden-hut-drip-tray-sorting-scoop" "well-steps" "jemal-kade" "kiran-patel" "meera-patel"))
(defn result [w] (cond (in "move-end" w.story) "Jemal moved the pot to a separate tray, freeing the checked patch but using the spare tray." (in "stay-end" w.story) "Jemal kept the pot on the original tray, leaving the spare free and arranging another check of the patch." True "Jemal has not yet chosen where the pot will wait."))
(defn evidence [w] (if (in "later-look" w.story) "In the same marked tray patch, they saw two drops first and four at the later look. This compares two moments in that patch only; it does not establish where the water came from." "The later look at the same tray patch has not yet been made."))
(defn method [w] (cond (in "repeat-view-frame" w.story) "Kiran held Hal's viewing frame above the tray, set its lower corner at a fixed mark, and returned it to that mark for the second look." (in "used-view-frame" w.story) "Kiran set Hal's frame at a fixed mark for the first look; the second look has not yet been made." (in "local-view" w.story) "Kiran used two fixed corner marks on the tray to find the same patch for both looks." True "No method for finding the same patch has yet been chosen."))
(setv story-type
 (connected-story "Two Looks at the Tray" street.id
  "Jemal tends the public Haw Garden Hut. Kiran sees drops beside a pot on the Drip Tray and wants to know whether the same small patch changes while they wait. Meera suggests comparing two looks before deciding where the pot should stand. A spare tray is available, but moving the pot to it would use that tray. Jemal can also leave the pot and check the original tray again later."
  "Find the same tray patch twice, record the change, and agree where the pot will wait."
  {"move-end" #("pot-on-spare" "The pot moved to a separate tray.") "stay-end" #("pot-stays" "The pot stayed on the original tray for another check.")}
  #((Beat "invited" "ask-tray" jemal.id
      "Jemal says the hut and Drip Tray are public and invites you to look with him. Kiran points to a small wet patch beside a plant pot. Meera wants to know whether more drops appear in that same patch, not merely somewhere else on the tray. Jemal asks the group to leave the hut's sorting scoop where it belongs."
      "Jemal invited the group to compare a small tray patch." :reveal #(#(jemal.id tray.id) #(kiran.id tray.id) #(meera.id tray.id)) :pattern "ask ?thing about the tray")
    (Beat "looked" "look-first" kiran.id
      "At the Drip Tray, Kiran finds two drops in a small patch beside the pot. Two small fixed marks on the dry rim can identify the corners of the patch. Meera asks how they will make sure the next look covers that same place. Jemal says they can use the corner marks, or another suitable viewing boundary if one is available."
      "Kiran saw two drops and needs a way to find the same patch again." :after #("invited") :reveal #(#(pot tray.id) #(patch tray.id) #(second tray.id) #(note tray.id)) :pattern "ask ?thing about the first drops")
    (Beat "detail-hut" "detail-hut" jemal.id
      "Jemal tends the public Haw Garden Hut and welcomes the group to its Drip Tray. The tray is a shared place, so the pot and their record must leave the other work visible. He asks them not to move the hut’s sorting scoop; it belongs at the tray and is not needed for this check."
      "The group discussed hut." :after #("looked") :pattern "ask ?thing about the hut")
    (Beat "detail-marks" "detail-marks" kiran.id
      "Kiran points to two fixed marks on the dry rim. They stay with the tray if the pot moves. Meera asks Kiran to name both ends before counting, so a different patch is not mistaken for a change. The marks identify this small area, not every part of the tray."
      "The group discussed marks." :after #("looked") :pattern "ask ?thing about the corner marks")
    (Beat "detail-first" "detail-first" meera.id
      "Meera reads the first result: two visible drops in the selected patch. She asks Kiran to leave the first number on the record before waiting. Jemal says they will count what they can see at each look; a record of two moments cannot show every drop that came between them."
      "The group discussed first." :after #("looked") :pattern "ask ?thing about the first count")
    (Beat "detail-water" "detail-water" jemal.id
      "Jemal says he does not yet know where the water came from. The pot is nearby, but that alone does not prove it made the drops. They can compare the patch and choose where the pot should wait without claiming to have found a leak or a source."
      "The group discussed water." :after #("looked") :pattern "ask ?thing where the water came from")
    (Beat "detail-frame" "detail-frame" kiran.id
      "Kiran says a small frame with an open middle could help show the part to count. It would need to return to the same fixed mark in the same direction for the second look. Jemal says a frame does not remember its position or establish what happens outside its opening."
      "The group discussed frame." :after #("looked") :pattern "ask ?thing about a viewing boundary")
    (Beat "detail-spare" "detail-spare" jemal.id
      "Jemal has a clean spare tray large enough for the pot. Moving the pot there would leave the checked patch clear and use the spare for this job. Keeping the pot where it is leaves the spare available, but someone must return to the original tray for a later check."
      "The group discussed spare." :after #("looked") :pattern "ask ?thing about the spare tray")
    (Beat "detail-time" "detail-time" meera.id
      "Meera says the two looks will be separated by a short wait. She asks Kiran to keep the first count rather than rely on memory. Even if the later number is larger, it says what was seen in this patch at two moments, not exactly when each new drop arrived."
      "The group discussed time." :after #("looked") :pattern "ask ?thing about the wait")
    (Beat "detail-pot" "detail-pot" kiran.id
      "Kiran points to the pot beside the wet patch. Jemal says the plant can remain supported in either tray. Moving the pot is a practical way to separate it from the checked patch; it is not a test that proves the pot made the drops. The spare tray would no longer be free."
      "The group discussed pot." :after #("looked") :pattern "ask ?thing about the pot")
    (Beat "detail-note" "detail-note" meera.id
      "Meera wants the record to say where they looked, the first count, and the later count. It should also say which plan Jemal chooses for the pot. Kiran adds that the source of the water remains unknown. Jemal agrees to keep the record for the next check."
      "The group discussed note." :after #("looked") :pattern "ask ?thing what the record needs")
    (Beat "detail-scoop" "detail-scoop" jemal.id
      "Jemal points to the hut’s scoop kept at the Drip Tray. They do not need to move it to count drops or shift the pot. Kiran asks whether it could mark a corner. Jemal says the fixed marks on the dry rim already do that and the scoop can stay available for sorting."
      "The group discussed scoop." :after #("looked") :pattern "ask ?thing about the sorting scoop")
    (Beat "local-view" "mark-patch" kiran.id
      "Kiran points to the two fixed corner marks on the dry rim. Jemal holds a separate card beside the tray and draws the same two corners, then records two drops between them. Meera checks that neither mark moves with the pot. They can return their eyes to those two corners for a second look at the same patch."
      "Kiran used fixed corner marks and recorded the first two drops." :after #("looked") :reveal #(#(local-mark note)) :pattern "mark the patch corners with ?thing")
    (Beat "later-look" "compare-later" meera.id
      "After a short wait, the group returns to the same chosen patch. Meera counts four drops there. Kiran checks the first record: two at the earlier look. ‘There are two more in this patch now,’ Kiran says. Jemal agrees but asks them not to say the whole tray changed or that they have found the source of the water."
      "The same patch showed two drops first and four at the later look." :after #("looked") :pattern "compare the later patch with ?thing")
    (Beat "discuss" "ask-plan" jemal.id
      "Jemal says the observed change is enough reason to keep this area under care, but it does not explain where the water came from. He can move the pot onto a clean spare tray, leaving the first patch clear to watch, or leave it on the original tray and return to check. The first plan uses the spare tray; the second leaves it available."
      "Jemal offered a spare tray or another check in place." :after #("later-look") :pattern "ask ?thing about the pot plan")
    (Beat "move-choice" "choose-move" kiran.id
      "Kiran chooses to move the pot to the spare tray. Jemal agrees and carries it carefully; the spare tray will catch anything that comes from the pot. The checked patch on the original tray is now clear to observe. Meera notes that the move uses the spare tray and does not prove what made the earlier drops."
      "The pot moved to the spare tray, leaving the original patch clear." :after #("discuss") :group "pot" :reveal #(#(pot second)) :pattern "choose the spare tray with ?thing")
    (Beat "move-check" "check-move" meera.id
      "Meera checks that the pot sits on the spare tray and that the original patch can still be seen. Kiran reads the record: two drops, then four in that same patch. Jemal writes ‘pot moved; source not yet known’ on the separate note. The hut's sorting scoop remains where it was."
      "The pot and note reflect the move without claiming a source." :after #("move-choice") :pattern "check the moved pot with ?thing")
    (Beat "move-end" "finish-move" jemal.id
      "Jemal leaves the pot on the spare tray and keeps the record for a later check. Kiran is pleased that two looks produced a specific answer, while Meera reminds the group that only one small patch was checked. The spare tray is now in use; the original patch remains visible."
      "The pot waits on the spare tray and the checked patch stays visible." :after #("move-check") :reveal #(#(note jemal.id)) :pattern "finish the moved pot plan with ?thing")
    (Beat "stay-choice" "choose-stay" kiran.id
      "Kiran chooses to leave the pot on the original tray. Jemal agrees to check the same patch later and keeps the spare tray free for another use. Meera writes that the earlier patch gained two visible drops; they are not calling it dry or claiming that the drops must have come from the pot."
      "The pot stayed and Jemal will check the patch again." :after #("discuss") :group "pot" :pattern "choose to leave the pot with ?thing")
    (Beat "stay-check" "check-stay" meera.id
      "Meera checks that the two corner marks are still visible and the spare tray remains free. Kiran asks whether the four drops prove a leak in the pot. Jemal says no; the two looks show a change in the patch, not the route the water took. He writes a later-check reminder on the note."
      "The pot stayed, the spare is free, and the source is unknown." :after #("stay-choice") :pattern "check the waiting pot with ?thing")
    (Beat "stay-end" "finish-stay" jemal.id
      "Jemal keeps the note and agrees to look at the patch again later. The pot remains on the original tray and the spare is free. Kiran knows what their two looks showed and what remains unanswered; no one has promised the water will stop."
      "The pot waits on the original tray for another check." :after #("stay-check") :reveal #(#(note jemal.id)) :pattern "finish the waiting pot plan with ?thing"))
  :rooms [street.id hut.id tray.id] :cast {jemal.id street.id kiran.id street.id meera.id street.id}
  :props {scoop.id tray.id pot None patch None second None local-mark None frame-mark None note None}
  :local {pot (Entity "item" "the plant pot" #("pot") "A plant pot waiting on the original drip tray.") patch (Entity "feature" "the marked tray patch" #("patch") "A small wet patch beside the pot, chosen by fixed dry rim marks.") second (Entity "feature" "the spare tray" #("spare tray") "A clean spare tray available for the pot.") local-mark (Entity "item" "the corner comparison mark" #("corner mark") "A mark showing that the fixed tray corners were used for the first look.") frame-mark (Entity "item" "the frame comparison mark" #("frame mark") "A mark showing that Hal's frame was set for the first look.") note (Entity "item" "the tray patch record" #("patch record" "record") "A separate record for the two looks at the tray patch.")}
  :fixtures [scoop.id pot patch second local-mark frame-mark note] :aliases {jemal.id #("jemal") kiran.id #("kiran") meera.id #("meera")}
  :answers {"what did the tray looks show" evidence "how was the same patch found" method "what happened to the pot" result "where is the pot" (fn [w] (at-item w pot)) "where is the patch record" (fn [w] (at-item w note))} :village village))
(defclass TrayPatch [story-type]
 (setv import-views {#("fernwick-picture-alcove-frame" "alcove-spare-view-frame") (ItemView "borrowed-view-frame" (Entity "item" "Hal's spare viewing frame" #("viewing frame" "frame") "A small paper frame with an open middle. Set it at a remembered mark to return to a chosen patch."))}
  beats (+ story-type.beats #((Beat "used-view-frame" "use-view-frame" kiran.id
    "You offer Hal's spare paper frame. Kiran holds it above the dry tray rim without touching the water, sets its lower corner with the fixed mark, and counts the two drops within the opening. Meera notes both the corner and the frame's direction so they can return to the same patch after waiting. Kiran gives the frame back to you. ‘The frame doesn't remember its place for us,’ Jemal says."
    "Kiran set Hal's frame and recorded two drops within its opening."  :after #("looked") :carry #("borrowed-view-frame") :reveal #(#(frame-mark note)) :pattern "show the viewing frame to ?thing")
   (Beat "repeat-view-frame" "repeat-view-frame" kiran.id
    "After a short wait, Kiran holds Hal's frame above the tray again, returns its lower corner to the same fixed mark, and checks that it points in the same direction as before. Four drops now show inside the opening where there were two. Meera adds the later count to the frame mark and Kiran gives the paper frame back to you, dry. They have compared only this patch at two moments."
    "Kiran returned Hal's frame to the same mark and counted four drops." :after #("used-view-frame") :carry #("borrowed-view-frame") :pattern "repeat the frame view with ?thing")))
  answers (| story-type.answers {"how did hal's frame help" (fn [w] (if (in "used-view-frame" w.story) "Kiran set the paper frame to a fixed mark and remembered its direction, so the two looks used the same patch." "Hal's frame was not used here."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "later-look") (not (or (in "local-view" self.story) (in "repeat-view-frame" self.story))))
    "Mark the patch corners with Kiran, or use and repeat the viewing frame first.")))
 (defn toward-beat [self id]
  (if (and (= id "later-look") (in "looked" self.story) (not (or (in "local-view" self.story) (in "repeat-view-frame" self.story))))
   (self.toward-beat (if (self.carried? "borrowed-view-frame") "repeat-view-frame" "local-view"))
   (.toward-beat (super) id)))
 (defn description [self item]
  (if (= item patch)
   (if (in "later-look" self.story) "The checked tray patch showed two drops at the first look and four at the later look." "Two drops are visible in the small patch beside the pot.")
   (.description (super) item))))
(setv story-type TrayPatch)
(setv walkthroughs {"move-end" #("ask jemal about the tray" "go to haw garden hut" "go to drip tray" "ask kiran about the first drops" "mark the patch corners with kiran" "compare the later patch with meera" "ask jemal about the pot plan" "choose the spare tray with kiran" "check the moved pot with meera" "finish the moved pot plan with jemal") "stay-end" #("ask jemal about the tray" "go to haw garden hut" "go to drip tray" "ask kiran about the first drops" "mark the patch corners with kiran" "compare the later patch with meera" "ask jemal about the pot plan" "choose to leave the pot with kiran" "check the waiting pot with meera" "finish the waiting pot plan with jemal")})
(setv optional-walkthroughs {"stay-end" #("ask jemal about the tray" "go to haw garden hut" "go to drip tray" "ask kiran about the first drops" "ask jemal about the hut" "ask kiran about the corner marks" "ask meera about the first count" "ask jemal where the water came from" "ask kiran about a viewing boundary" "ask jemal about the spare tray" "ask meera about the wait" "ask kiran about the pot" "ask meera what the record needs" "ask jemal about the sorting scoop" "mark the patch corners with kiran" "compare the later patch with meera" "ask jemal about the pot plan" "choose to leave the pot with kiran" "check the waiting pot with meera" "finish the waiting pot plan with jemal")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
