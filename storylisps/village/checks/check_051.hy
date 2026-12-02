"The Labels on the Tray, a Dovecote episode about two ways to learn a first sorting job."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      sieve-marker (village.fact "spinney-seed-house-sieve-table-place-marker")
      tray (village.fact "spinney-seed-house-sorting-tray")
      scoop (village.fact "spinney-seed-house-sorting-tray-sorting-scoop")
      cold (village.fact "spinney-seed-house-cold-box")
      cold-marker (village.fact "spinney-seed-house-cold-box-location-marker")
      board (village.fact "spinney-seed-house-kit-inventory-board")
      flick (village.fact "dovecote-flick")
      flick-brush (village.fact "dovecote-flick-brush")
      calico (village.fact "dovecote-calico")
      calico-brush (village.fact "dovecote-calico-brush")
      seed-house (village.one tray.id "building")
      sieve (village.one sieve-marker.id "kept-at")
      tari (village.one seed-house.id "stewards")
      nell (village.one flick.id "owner")
      jo (village.fact "jo-reed")
      cora (village.fact "cora-yu")
      home (village.one nell.id "home")
      dove (village.one home.id "street")
      spinney (village.one seed-house.id "street")
      dry "lesson-dry-lot"
      hold "lesson-hold-lot"
      card "lesson-card"
      practice "lesson-paper-packet"
      ledge "seed-house-public-ledge"
      kitchen-table "reed-kitchen-table"
      kitchen-threshold "reed-kitchen-threshold"
      flick-box "reed-back-room-box"
      calico-seat "reed-hall-chair")

(assert (= jo.id (nell.one "child")))
(assert (= (jo.one "home") home.id))
(assert (in spinney.id (dove.targets "joins")))
(assert (seed-house.allowed? "manage" tari.id))
(for [room [sieve tray cold]]
  (assert (= seed-house.id (room.one "building"))))
(for [room [seed-house sieve tray cold]]
  (assert (= "staff" (get room.fields "access"))))
(for [[thing room slot] [[sieve-marker sieve "shelf"] [scoop tray "shelf"]
                         [cold-marker cold "shelf"] [board seed-house "hook"]]]
  (assert (= seed-house.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" tari.id)))
(for [[pet brush] [[flick flick-brush] [calico calico-brush]]]
  (assert (= nell.id (pet.one "owner") (brush.one "owner")))
  (assert (= home.id (pet.one "home")))
  (assert (= brush.id (pet.one "equipment")))
  (assert (= pet.id (brush.one "used-with")))
  (assert (= (village.initial-placement brush.id) #(home.id "hook")))
  (assert (brush.allowed? "shift" nell.id)))

(defn lesson-answer [world]
  (setv place (.get world.positions card))
  (cond
    (= place kitchen-table)
      "Cora practiced the two labels at the Reeds' kitchen table using a packet of paper seeds."
    (= place tari.id)
      "Cora matched a real dry lot to its label at the Seed House door. Tari has her work card."
    True "Cora hasn't tried a label yet."))

(defn cats-answer [world]
  (+ (at-item world flick.id) " " (at-item world calico.id)))

(setv TrayLabels
  (connected-story
    "The Labels on the Tray" home.id
    (+ "You are Jo Reed at " home.name ". There is a seed lesson at the end of the street, and you promised to find out whether Cora can try it. Nell is hanging two cat brushes back on their hooks. Calico watches her hand. Flick has already gone quiet at the first sound of people on the step.")
    "Work out how Cora can try sorting the seeds and give the cats a quieter afternoon."
    {"practice-at-home" #("paper-seeds-at-home" "Cora puts a single paper seed in the fold marked HOLD. Behind the closed back-room door, the house stays quiet. Nell sets the kettle on with one hand.")
     "brush-after-lesson" #("real-seeds-at-the-door" "Nell hangs the two brushes up after you tell her how Cora heard the dry seeds move. Calico rubs against the chair leg. The sound is almost the same.")}

    #((Beat "asked-about-cats" "ask-care" nell.id
         "Nell shows you the two hooks. “Calico will lean all its weight into the brush when it sees me. Flick needs the box in the back room. If Cora comes here, I'll set the brushes out in separate places first. The front door opening and people shaking envelopes would be a lot at once.”"
         "Nell can set up two quiet places for the cats if Cora practices at the house."
         :pattern "ask ?thing about the cats")
      (Beat "heard-cora" "ask-lesson" cora.id
         "Cora keeps one hand over the cuff of her coat where the drizzle has started to collect. “Last time someone said to set a packet aside, I put it with the ones ready to take. I want to see what the two labels look like. Would I get to try one myself?”"
         "Cora wants practice telling a ready packet from one meant to wait."
         :after #("asked-about-cats") :pattern "ask ?thing what she wants to learn")
      (Beat "saw-sorting" "ask-labels" tari.id
         "Tari props the Seed House door while you stand on the pavement. She turns the place marker on the Sieve Table to the finished side and taps the dry lot with the Sorting Tray scoop. Then she takes a damp lot by its edges to the Cold Box. “The location marker tells me where this one waits. If we leave those two packets in one pile, I won't know which I can hand out.” She returns the scoop to the Sorting Tray before coming back to the door."
         "Tari set the dry lot at the Sieve Table and the damp lot apart in the Cold Box."
         :after #("heard-cora") :reveal #(#(dry sieve.id) #(hold cold.id)) :pattern "ask ?thing to explain the labels")
      (Beat "copied-labels" "read-copy" ledge
         "Tari checks the two entries against her inventory board, then puts a copy at the public ledge. On the copy READY has a plain underline and HOLD has a square around it. “The rain is moving in. I can take Cora through the real dry lot out here before it reaches us, or she can have a practice packet and the copy at your table. The cold lot stays put either way.”"
         "There is one work card and time for either a real sorting lesson or a dry practice run."
         :after #("saw-sorting") :reveal #(#(card ledge)) :pattern "read the labels at ?thing")

      (Beat "choose-paper" "request-practice" tari.id
         "Tari cuts three folded paper seeds from a scrap, one with a damp-looking crease drawn on. She sets them in a practice packet and gives you the packet and the work card. “Leave the folded one in HOLD. I'll put the real READY packet through to the tray myself when the rain eases.”"
         "The copy and paper seeds can be used at home. Tari kept the real dry lot at the Sieve Table."
         :after #("copied-labels") :group "lesson-site"
         :reveal #(#(card "pack") #(practice "pack")) :pattern "ask ?thing for a paper lesson")
      (Beat "ready-quiet-rooms" "prepare-home" nell.id
         "Nell sets Flick's brush at the back-room box and gives it space to go in first. She settles Calico on the familiar hall chair and lays Calico's brush beside it. She closes the back-room door before fetching Cora from the step. You listen for scratching. There's only a thump from Calico sitting down harder."
         "Nell set the cats and their separate brushes in quiet places and invited Cora to the kitchen."
         :after #("choose-paper") :carry #(card practice)
         :reveal #(#(flick.id flick-box) #(flick-brush.id flick-box)
                   #(calico.id calico-seat) #(calico-brush.id calico-seat) #(cora.id home.id))
         :pattern "ask ?thing to get the quiet rooms ready")
      (Beat "practice-at-home" "teach-paper" cora.id
         "You put the copy on the kitchen table. Cora empties the practice packet, turns two pieces over, and slides the creased one into HOLD. “If I were the next person to come in, I'd leave that one where I found it,” she says. Nell watches from the hall chair with Calico. You leave the paper out so Cora can try it again before she goes."
         "Cora can repeat the paper lesson at the kitchen table. Nell can finish tending the cats in their own spaces."
         :after #("ready-quiet-rooms") :carry #(card practice)
         :reveal #(#(card kitchen-table) #(practice kitchen-table)) :pattern "sort paper seeds with ?thing")

      (Beat "choose-real" "request-door" tari.id
         "Tari lays the READY lot on the public ledge, alongside the card. You wave Cora over. She holds her coat cuff away from the envelope. “Can I leave the other lot where it is?” Tari nods. “Tell me where you think it is first.”"
         "Cora joined Tari by the Seed House door. Only the dry lot came out."
         :after #("copied-labels") :group "lesson-site"
         :reveal #(#(dry ledge) #(cora.id spinney.id)) :pattern "ask ?thing for a lesson at the door")
      (Beat "sort-real" "teach-real" cora.id
         "You tip the dry envelope to hear what moves. Cora matches it to READY, then tells Tari to leave HOLD in the Cold Box with its marker. Tari carries the dry lot through to the Sorting Tray and checks the move on her board. Cora gives her back the card. “That sound's what I'll remember,” she says, just as a drop lands in the mark her cuff left."
         "Cora identified a real lot for Tari to move to the Sorting Tray. Tari kept the work card."
         :after #("choose-real") :reveal #(#(dry tray.id) #(card tari.id)) :pattern "sort the dry lot with ?thing")
      (Beat "brush-after-lesson" "return-cats" nell.id
         "You come through the door alone and tell Nell how the envelope sounded. Nell brushes Flick near its box after it comes out to sniff her hand, then uses the other brush on Calico on the hall chair. Flick follows the brush back to the kitchen as far as the doorway and lies down. Nell puts both brushes back on their own hooks."
         "Nell finished both brushes at the usual quiet time. Flick settled at the kitchen and Calico stayed on the chair."
         :after #("sort-real") :reveal #(#(flick.id kitchen-threshold) #(calico.id calico-seat)
                                         #(flick-brush.id home.id) #(calico-brush.id home.id))
         :pattern "help ?thing finish with the cats"))
    :rooms [home.id dove.id spinney.id seed-house.id sieve.id tray.id cold.id]
    :cast {nell.id home.id cora.id dove.id tari.id spinney.id}
    :props {sieve-marker.id None scoop.id None cold-marker.id None board.id None
            flick.id home.id calico.id home.id flick-brush.id None calico-brush.id None
            dry None hold None card None practice None ledge spinney.id
            kitchen-table home.id kitchen-threshold home.id flick-box home.id calico-seat home.id}
    :local {dry (Entity "item" "the dry lot" #("ready lot" "dry envelope") "A paper envelope with seeds loose inside.")
            hold (Entity "item" "the damp lot" #("hold lot" "damp envelope") "These seeds need to wait apart from the ready lot.")
            card (Entity "item" "the work card" #("labels" "copy") "READY is underlined. HOLD sits in a square.")
            practice (Entity "item" "the practice packet" #("paper seeds") "Three paper seeds, one with a pencilled crease.")
            ledge (Entity "feature" "the public ledge" #("ledge") "A short ledge just outside the Seed House door.")
            kitchen-table (Entity "feature" "the kitchen table" #("table") "There's enough room to read a card and spread out the paper pieces.")
            kitchen-threshold (Entity "feature" "the kitchen threshold" #("threshold") "A sheltered strip where the hall meets the kitchen.")
            flick-box (Entity "feature" "Flick's back-room box" #("box") "The box at the quiet end of the house.")
            calico-seat (Entity "feature" "the hall chair" #("chair") "Calico likes the worn curve at the front of the cushion.")}
    :details {home.id "At home on Dove Street, you can talk to Nell in the hall. The cats are inside."
              dove.id "Cora is above the puddle on the small rise outside your house."
              spinney.id "Tari speaks with visitors at the public ledge at the Seed House door."}
    :aliases {nell.id #("nell") cora.id #("cora") tari.id #("tari")}
    :fixtures [sieve-marker.id scoop.id cold-marker.id board.id flick-brush.id calico-brush.id dry hold]
    :closed [seed-house.id sieve.id tray.id cold.id]
    :open-holders {ledge "on" kitchen-table "on" kitchen-threshold "on" flick-box "in" calico-seat "on"}
    :answers {"what did cora learn" lesson-answer
              "where are the cats" cats-answer
              "where is the dry lot" (fn [world] (at-item world dry))
              "where is the damp lot" (fn [world] (at-item world hold))
              "where is flick's brush" (fn [world] (at-item world flick-brush.id))
              "where is calico's brush" (fn [world] (at-item world calico-brush.id))
              "where is the scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TrayLabels
    {"practice-at-home" [["What did Cora learn?" "paper seeds"]
                         ["Where are the cats?" "Flick is in Flick's back-room box. Calico is on the hall chair."]
                         ["Where is Flick's brush?" "in Flick's back-room box"]
                         ["Where is Calico's brush?" "on the hall chair"]
                         ["Where is the dry lot?" "at Sieve Table"]
                         ["Where is the damp lot?" "at Cold Box"]
                         ["Where is the scoop?" "at Sorting Tray"]]
     "brush-after-lesson" [["What did Cora learn?" "matched a real dry lot"]
                           ["Where are the cats?" "Flick is on the kitchen threshold. Calico is on the hall chair."]
                           ["Where is Flick's brush?" "at 21 Dove Street"]
                           ["Where is Calico's brush?" "at 21 Dove Street"]
                           ["Where is the dry lot?" "at Sorting Tray"]
                           ["Where is the damp lot?" "at Cold Box"]
                           ["Where is the scoop?" "at Sorting Tray"]]}))
