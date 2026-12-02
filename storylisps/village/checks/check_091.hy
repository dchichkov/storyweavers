"A Chair for the Corner. Meera finds a place where Jemal would actually like to eat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      place-marker (village.fact "haw-lane-lunch-room-corner-table-place-marker")
      bay (village.fact "haw-lane-lunch-room-chair-bay")
      bay-marker (village.fact "haw-lane-lunch-room-chair-bay-location-marker")
      step (village.fact "haw-lane-lunch-room-back-step")
      mat (village.fact "haw-lane-lunch-room-back-step-grip-mat")
      tray (village.fact "haw-lane-lunch-room-kit-tray")
      shop (village.fact "well-steps-joinery")
      dowels (village.fact "well-steps-joinery-dowel-tin")
      dowel-marker (village.fact "well-steps-joinery-dowel-tin-location-marker")
      saw-bench (village.fact "well-steps-joinery-saw-bench")
      lunch-room (village.one bay.id "building")
      corner (village.one place-marker.id "kept-at")
      usha (village.one lunch-room.id "stewards")
      dev (village.one shop.id "stewards")
      jemal (village.one shop.id "workers")
      meera (village.fact "meera-patel")
      osman (village.fact "osman-yildiz")
      well (village.one lunch-room.id "street")
      haw (village.one shop.id "street")
      corner-edge "soup-corner-edge"
      bay-wall "spare-chair-wall"
      step-foot "back-step-foot"
      dowel-ledge "dowel-marking-ledge"
      lunch-bench "joinery-window-bench"
      chair "spare-lunch-chair"
      stool-foot "replacement-chair-foot")

(assert (= (get shop.fields "access") "staff"))
(assert (= (get lunch-room.fields "access") "public"))
(assert (= (jemal.one "works-at") shop.id))
(assert (in usha.id (meera.targets "parent")))
(assert (in osman.id (usha.targets "neighbor")))
(assert (in haw.id (well.targets "joins")))
(for [place [corner bay step]]
  (assert (= (place.one "building") lunch-room.id)))
(for [place [dowels saw-bench]]
  (assert (= (place.one "building") shop.id)))
(for [[item owner place slot use keeper] [[place-marker lunch-room corner "shelf" "mark" usha]
                                         [bay-marker lunch-room bay "shelf" "mark" usha]
                                         [mat lunch-room step "shelf" "grip" usha]
                                         [tray lunch-room lunch-room "hook" "serve" usha]
                                         [dowel-marker shop dowels "shelf" "mark" dev]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn company-answer [world]
  (cond
    (and (= (.get world.positions jemal.id) (.get world.positions chair) corner-edge)
         (= (.get world.positions osman.id) corner.id))
      "Jemal is at the Corner Table with Osman. Meera brought back the repaired chair for him."
    (and (= (.get world.positions jemal.id) (.get world.positions tray.id) lunch-bench)
         (= (.get world.positions osman.id) corner.id))
      "Jemal and Meera can eat on the joinery bench. Osman has the Corner Table at the lunch room."
    True "Usha is still keeping Osman's corner and Meera hasn't found Jemal a place."))

(defn path-answer [world]
  (if (and (= (.get world.positions mat.id) step-foot)
           (= (.get world.positions bay-marker.id) bay-wall)
           (= (.get world.positions place-marker.id) corner-edge))
    "The grip mat is flat at the Back Step. The bay marker points out the chair wall, and the Corner Table marker is off the serving edge."
    "Usha hasn't moved the markers and the grip mat into place yet."))

(setv ChairForTheCorner
  (connected-story
    "A Chair for the Corner" corner.id
    "You're Meera Patel. Osman has set his little book against the wall at the Corner Table. He's brought it to show Jemal a sketch of the hill before the new paving went in. There is no second chair at the table. Usha looks past you at the door and says, “If he comes in carrying a plane again, make him put it down before you ask.”"
    "Find Jemal somewhere to eat before service and make sure Usha can still get through with a tray."
    {"seat-jemal-at-the-corner" #("one-table-for-two" "Osman slides the book toward Jemal with one thumb in the page. Jemal leans forward first, then puts his weight on the back of the chair. “I remember that bit of wall,” he says, before the soup comes.")
     "serve-the-joinery-bench" #("a-break-by-the-window" "Jemal turns the end of the bench cushion down so you can sit too. For once he puts his hands flat on his knees before he reaches for anything. Osman said to bring the book back tomorrow. He put a scrap of ribbon in the right page for you.")}
    #((Beat "mark-osmans-place" "ask-about-the-corner" usha.id
        "Usha moves the Corner Table place marker away from the serving edge. “Osman's here already. Ask Jemal if he'd like this side before you make him a seat. Sometimes he wants ten minutes away from everybody.” Osman takes one finger out of his book and nods."
        "Usha kept Osman's seat and left a serving edge clear."
        :reveal #(#(place-marker.id corner-edge) #(usha.id bay.id)) :pattern "ask ?thing about a second place")
      (Beat "check-the-spare" "inspect-the-spare-chair" usha.id
        "Usha stands the Chair Bay marker against the chair wall so you can see where the row begins. The spare chair stands away from the row. It rocks on one bare foot. “Take it to Jemal if he has a minute. Otherwise he can sit by his window. I'll want my tray where you settle it.”"
        "Usha marked the chair row and authorized Meera to bring the spare chair to the joinery."
        :after #("mark-osmans-place") :reveal #(#(bay-marker.id bay-wall) #(chair "pack") #(usha.id step.id))
        :pattern "ask ?thing to check the spare chair")
      (Beat "clear-the-back-step" "ask-for-the-tray" usha.id
        "At the Back Step, Usha takes the grip mat off its dry shelf and lays it down flat. You hold the chair sideways to leave the door clear. She fetches the lunch tray from its hook and hands it over lengthwise. “No soup on it yet. Show me where it can land without me asking somebody to get up.”"
        "Usha flattened the step mat and lent her tray for planning service."
        :after #("check-the-spare") :carry #(chair)
        :reveal #(#(mat.id step-foot) #(tray.id "pack")) :pattern "ask ?thing for the empty tray")
      (Beat "find-a-chair-foot" "ask-about-the-dowels" dev.id
        "Dev lets you into the joinery at 44 Haw Lane. He moves the Dowel Tin marker from its shelf to the ledge and takes out a round foot from the rack it marks. “I saved the matching one. Jemal can see if it still seats all the way in.” He puts it beside the chair on the Saw Bench."
        "Dev moved his marker and found a matching foot for Jemal to check."
        :after #("clear-the-back-step") :carry #(chair)
        :reveal #(#(dowel-marker.id dowel-ledge) #(stool-foot saw-bench.id) #(chair saw-bench.id))
        :pattern "ask ?thing to find the matching foot")
      (Beat "hear-jemals-choice" "ask-how-to-sit" jemal.id
        "Jemal brushes a line of sawdust off the bench with his sleeve and tests the foot against the chair. “This is the right one. Give me a minute to fit it if you want me at the table.” He points at the clean break bench by the window. “We could eat there instead. I have one job to finish after lunch and wouldn't need to cross back.”"
        "Jemal offered to fix the chair for a shared table or take his break on the joinery bench."
        :after #("find-a-chair-foot") :carry #(tray.id)
        :pattern "ask ?thing where to have lunch")
      (Beat "bring-back-the-chair" "fix-the-spare-chair" jemal.id
        "“Come and see Osman's book,” you say. Jemal fits the foot, sets the chair on the floor, and presses it down at each corner. It stays level. He lets you take it back and carries the empty tray for you. “Tell Osman to find the page that shows the steps.”"
        "Jemal made the chair stable and agreed to share the Corner Table."
        :after #("hear-jemals-choice") :group "lunch-choice"
        :reveal #(#(stool-foot chair) #(chair "pack") #(tray.id jemal.id) #(jemal.id corner.id) #(usha.id corner.id))
        :pattern "ask ?thing to fit the chair foot")
      (Beat "seat-jemal-at-the-corner" "set-a-place-for-jemal" jemal.id
        "You make space beside Osman and set the chair where Usha moved her marker. Jemal returns the tray to her. She rests it on the serving edge and slides two bowls off without asking either man to stand. Osman moves his book half the width of his hand."
        "The repaired chair seats Jemal beside Osman while the lunch tray has a separate serving edge."
        :after #("bring-back-the-chair") :carry #(chair)
        :reveal #(#(chair corner-edge) #(jemal.id corner-edge) #(tray.id corner.id))
        :pattern "set the spare chair for ?thing")
      (Beat "serve-the-joinery-bench" "put-the-tray-by-the-window" lunch-bench
        "“Would you eat here with me?” you ask. Jemal clears his end of the clean bench. You set the empty tray on the table beside it. He says he'll ask Usha for two bowls and invite Osman for a look at the drawings tomorrow. You leave the repair where it is so nobody takes the spare chair back before it's ready."
        "Meera set the lunch tray at the joinery bench for two. Jemal can rest there and Osman keeps his Corner Table."
        :after #("hear-jemals-choice") :carry #(tray.id) :group "lunch-choice"
        :reveal #(#(tray.id lunch-bench) #(jemal.id lunch-bench))
        :pattern "set the lunch tray by ?thing"))
    :rooms [lunch-room.id corner.id bay.id step.id well.id haw.id shop.id dowels.id saw-bench.id]
    :cast {usha.id corner.id osman.id corner.id dev.id dowels.id jemal.id saw-bench.id}
    :props {place-marker.id None bay-marker.id None mat.id None tray.id None dowel-marker.id None
            corner-edge corner.id bay-wall bay.id step-foot step.id dowel-ledge dowels.id lunch-bench saw-bench.id
            chair bay.id stool-foot None}
    :local {corner-edge (Entity "feature" "the second place" #("place") "A seat fits here clear of the serving edge.")
            bay-wall (Entity "feature" "the chair wall" #("wall") "The row leaves a path for people carrying chairs.")
            step-foot (Entity "feature" "the back step tread" #("tread") "The grip mat sits flat here.")
            dowel-ledge (Entity "feature" "the dowel ledge" #("ledge") "The marker points to the rack of small wooden pieces.")
            lunch-bench (Entity "feature" "the joinery break bench" #("bench") "The clean table by it can hold a lunch tray.")
            chair (Entity "item" "the spare chair" #("chair") "The short foot can take a matching piece.")
            stool-foot (Entity "item" "the replacement foot" #("foot") "Jemal can check the fit.")}
    :open-holders {corner-edge "in" bay-wall "on" step-foot "on" dowel-ledge "on" lunch-bench "on" chair "in"}
    :fixtures [place-marker.id bay-marker.id mat.id tray.id dowel-marker.id chair stool-foot]
    :details {lunch-room.id "The Haw Lane Lunch Room is at 42 Well Steps."
              saw-bench.id "Dev has asked Jemal to check the chair inside the joinery. The clean break bench is off to one side."}
    :answers {"who is eating together" company-answer
              "is the serving way clear" path-answer
              "where is the spare chair" (fn [world] (at-item world chair))
              "where is the tray" (fn [world] (at-item world tray.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ChairForTheCorner
    {"seat-jemal-at-the-corner" [["Who is eating together?" "at the Corner Table with Osman"]
                               ["Is the serving way clear?" "grip mat is flat at the Back Step"]
                               ["Where is the spare chair?" "in the second place"]]
     "serve-the-joinery-bench" [["Who is eating together?" "Jemal and Meera can eat on the joinery bench"]
                               ["Is the serving way clear?" "Corner Table marker is off the serving edge"]
                               ["Where is the tray?" "on the joinery break bench"]]}))
