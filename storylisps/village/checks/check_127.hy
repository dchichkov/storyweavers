"The Two Dates in the Folder, a Willow Run story about two checks for the same toy boat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tara (village.fact "tara-crow")
      vik (village.one tara.id "parent")
      home (village.one vik.id "home")
      willow (village.one home.id "street")
      float-fish (village.fact "kingfisher-float")
      spoon (village.fact "kingfisher-float-food-spoon")
      pike (village.fact "kingfisher-pike")
      lead (village.fact "kingfisher-pike-lead")
      mat (village.fact "kingfisher-25-willow-run-doormat")
      folder (village.fact "vik-crow-receipt-folder")
      notebook (village.fact "vik-crow-notebook")
      tin (village.fact "vik-crow-pocket-tin")
      hat (village.fact "vik-crow-rain-hat")
      boat (village.fact "tara-crow-toy-boat")
      tank "float-familiar-tank"
      pike-mat "pike-hall-mat"
      dry-end "crow-dry-work-end"
      water-end "crow-table-basin"
      rack "crow-drying-rack"
      first "repair-bench-receipt"
      second "repair-float-receipt"
      note "crow-date-explanation"
      dry-copy "tara-bench-test-copy"
      wet-copy "tara-float-test-copy")

(assert (= home.id (tara.one "home") (float-fish.one "home") (pike.one "home")))
(assert (= vik.id (float-fish.one "owner") (pike.one "owner")))
(assert (= float-fish.id (spoon.one "used-with")))
(assert (= pike.id (lead.one "used-with")))
(assert (= "wait" (pike.attribute "trick" "baseline")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" tara.id)))
(for [[owner thing slot] [[vik spoon "shelf"] [vik lead "hook"] [vik folder "hook"] [vik notebook "desk"]
                          [vik tin "shelf"] [vik hat "hook"] [tara boat "shelf"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn dates-answer [world]
  (cond
    (= (.get world.positions note) folder.id)
      "The third was the dry bench check. The fifth was the test afloat. Vik filed the explanation with both receipts."
    (= (.get world.positions wet-copy) water-end)
      "Tara made two stations. The third of October is the dry inspection, and the fifth is the float test after it."
    True "Tara has found two dates and is still comparing what happened on them."))

(setv TwoDatesInFolder
  (connected-story
    "The Two Dates in the Folder" home.id
    "You are Tara Crow at 25 Willow Run. Vik has left your toy boat out after finding the receipts for its repair. One says 3 October. The other says 5 October. They have the same little sketch of the split near the stern. You remember getting the boat back once, so you can't see why there are two receipts."
    "Find what each date belongs to. File the explanation or change the way someone tries the boat next time."
    {"file-the-reason" #("one-repair-two-dates" "Vik shuts the folder without stirring up the loose paper. You put the boat down where the bottom can dry, with the stern facing you.")
     "run-two-stations" #("bench-before-basin" "Vik gives the little hull one last look on the dry end before he lowers it into the basin. You turn the second card over only when he tells you which test he's doing.")}
    #((Beat "heard-care-round" "ask-for-folder" vik.id
         "Vik hangs his rain hat just inside after wiping his shoes on the doormat. He unclips Pike's lead and waits until the dog lies on its own mat. Then he uses Float's food spoon at the tank and puts it back on the shelf. “Now I can show you which pocket the shop slips went into.”"
         "Vik settled Pike and fed Float, then took his folder off its hook."
         :reveal #(#(pike.id pike-mat) #(lead.id home.id) #(hat.id home.id) #(spoon.id home.id)
                   #(folder.id dry-end) #(first folder.id) #(second folder.id))
         :pattern "ask ?thing where the repair slips are")
      (Beat "read-two-stamps" "compare-receipts" folder.id
         "On the earlier slip, the word BENCH sits below the date. On the later one, FLOAT TEST is squeezed in at the side. Vik opens his notebook to the little square he drew where the stern was split. At the first visit the repair looked smooth under a lamp. The shop asked him to collect it after checking it in water as well."
         "The two dates are for a dry inspection and a later test afloat, recorded against the same split."
         :after #("heard-care-round") :reveal #(#(notebook.id dry-end) #(boat.id dry-end))
         :pattern "compare the two dates in ?thing")
      (Beat "kept-the-receipts-dry" "make-dry-check" dry-end
         "Vik sets his pocket tin beside the slips so a draft from the door won't lift them. You turn the boat over and find the square in the drawing. You can see the old split from here. You can run a finger across the join without finding a gap. “That's what I could check under the lamp,” Vik says."
         "Tara checked the old split dry. The tin keeps both slips away from the basin."
         :after #("read-two-stamps") :reveal #(#(tin.id dry-end))
         :pattern "try the dry check at ?thing")
      (Beat "tested-afloat" "test-the-hull" water-end
         "Vik puts out a shallow basin, well away from Float's tank. You lower the toy boat in and wait for the first splash to settle. Then you lift it and check the patch inside. It's still dry. Vik puts the boat back on the rack. “Now you've seen what the other slip could tell me.”"
         "Tara made a separate test afloat in the basin and verified the repaired spot stayed dry."
         :after #("kept-the-receipts-dry") :reveal #(#(boat.id rack)) :pattern "try the boat in ?thing")
      (Beat "talked-about-next-time" "choose-record-use" vik.id
         "Vik reads the two slips once more, thumb on the edge of the earlier one. “We can put your explanation with the dates so I know why I kept both. Or use two copies at this end and the wet end, so the next person has to tell you what they're checking before they start.” He leaves the original slips together in the folder."
         "The real receipts stay protected. Tara can make an archive note or use copies to organize the tests."
         :after #("tested-afloat") :pattern "ask ?thing how to use both dates")

      (Beat "file-the-reason" "file-difference" folder.id
         "You write '3 October, checked dry' and '5 October, checked afloat' on one small sheet. Vik slips it between the two receipts and puts the folder on its hook. You leave the boat open side up on the rack, where he can see the bit that stayed dry."
         "Vik filed the explanation between the two receipts. Tara left the tested boat to dry."
         :after #("talked-about-next-time") :group "date-use"
         :reveal #(#(note folder.id) #(folder.id home.id) #(notebook.id home.id) #(tin.id home.id))
         :pattern "file the explanation in ?thing")
      (Beat "made-two-copies" "copy-test-times" vik.id
         "Vik holds the originals while you copy each date onto stiff paper. You add BENCH to one and AFLOAT to the other. You lay the tin on the dry copy at the first station. Vik puts the originals away and gets ready to be the next person who has to follow your two cards."
         "Tara made two station labels using copies. The drying rack still holds the boat until a new check begins."
         :after #("talked-about-next-time") :group "date-use"
         :reveal #(#(dry-copy dry-end) #(wet-copy "pack") #(folder.id home.id))
         :pattern "make two test stations with ?thing")
      (Beat "run-two-stations" "run-both-checks" water-end
         "You set the second label beside the basin. Vik takes the boat from the rack to the dry end and turns it over. He shows you the old split before trying the basin. You keep the checks in that order. When he asks for another turn, he puts the boat back beside the first card."
         "The dry card and float card now run two actual stations in order. The boat is back at the dry station."
         :after #("made-two-copies") :carry #(wet-copy)
         :reveal #(#(wet-copy water-end) #(boat.id dry-end)) :pattern "run the two checks at ?thing"))
    :rooms [home.id willow.id]
    :cast {vik.id home.id}
    :props {float-fish.id tank pike.id home.id spoon.id None lead.id None mat.id None folder.id None notebook.id None
            tin.id None hat.id None boat.id None tank home.id pike-mat home.id dry-end home.id water-end home.id rack home.id
            first None second None note None dry-copy None wet-copy None}
    :local {tank (Entity "feature" "Float's tank" #("tank") "Float lives here, apart from the boat test.")
            pike-mat (Entity "feature" "Pike's hall mat" #("dog mat") "A place to wait while the door opens.")
            dry-end (Entity "feature" "the dry station" #("dry end") "A clear part of the table for turning the boat over.")
            water-end (Entity "feature" "the shallow test basin" #("basin") "A separate place for the float check.")
            rack (Entity "feature" "the drying rack" #("rack") "The toy boat can dry here after the test.")
            first (Entity "item" "the bench receipt" #("bench receipt") "3 October. BENCH. A square around the split.")
            second (Entity "item" "the float receipt" #("float receipt") "5 October. FLOAT TEST. The same square.")
            note (Entity "item" "the explanation sheet" #("note") "The two dates with the two meanings in Tara's writing.")
            dry-copy (Entity "item" "the bench check copy" #("bench card") "3 October. BENCH.")
            wet-copy (Entity "item" "the float check copy" #("float card") "5 October. AFLOAT.")}
    :aliases {vik.id #("vik") folder.id #("folder")}
    :fixtures [spoon.id lead.id mat.id folder.id notebook.id tin.id hat.id boat.id first second]
    :open-holders {tank "in" pike-mat "on" dry-end "on" rack "on" folder.id "in"}
    :answers {"what do the two dates mean" dates-answer
              "where is the boat" (fn [world] (at-item world boat.id))
              "where is the explanation" (fn [world] (at-item world note))
              "where is the float check copy" (fn [world] (at-item world wet-copy))
              "where is pike" (fn [world] (at-item world pike.id))
              "where is float" (fn [world] (at-item world float-fish.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoDatesInFolder
    {"file-the-reason" [["What do the two dates mean?" "third was the dry bench check"]
                       ["Where is the boat?" "on the drying rack"]
                       ["Where is the explanation?" "in Vik's receipt folder"]
                       ["Where is the float check copy?" "haven't found"]
                       ["Where is Pike?" "on Pike's hall mat"]
                       ["Where is Float?" "in Float's tank"]]
     "run-two-stations" [["What do the two dates mean?" "Tara made two stations"]
                         ["Where is the boat?" "on the dry station"]
                         ["Where is the explanation?" "haven't found"]
                         ["Where is the float check copy?" "with the shallow test basin"]
                         ["Where is Pike?" "on Pike's hall mat"]
                         ["Where is Float?" "in Float's tank"]]}))
