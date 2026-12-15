"The Note After One Ring"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bell (v.fact "birch-tool-loan-loan-window-desk-bell") window (v.one bell.id "kept-at") shop (v.one bell.id "owner") road (v.one window.id "street") walk (v.fact "birch-walk") tess (v.one shop.id "stewards") edna (v.fact "edna-marsh") noel (v.fact "noel-kim") table "tool-bell-public-table" message "tool-bell-meeting-note" plan "tool-bell-plan")
(assert (= "staff" (get shop.fields "access"))) (assert (= "staff" (get window.fields "access"))) (assert (= shop.id (window.one "building"))) (assert (shop.allowed? "manage" tess.id)) (assert (bell.allowed? "shift" tess.id)) (assert (not (bell.allowed? "take" edna.id))) (assert (= #(window.id "shelf") (v.initial-placement bell.id))) (assert (in walk.id (road.targets "joins")))
(defn holder-answer [w] (cond (= (.get w.positions message) noel.id) "Noel holds Tess's meeting note." (= (.get w.positions message) edna.id) "Edna holds Tess's meeting note for the agreed carry; Noel has not received it yet." (= (.get w.positions message) table) "Tess's meeting note is on the public table." True "Tess has not set out the meeting note."))
(defn favor-answer [w] (cond (in "deliver" w.story) "Edna carried the note and gave it to Noel on Birch Walk." (in "choose-carry" w.story) "Edna agreed to carry the note to Noel on Birch Walk." (in "choose-direct" w.story) "Edna said no to the carrying favor; Tess and Noel chose a direct handoff." True "Edna has not chosen whether to carry the note."))
(defn bell-answer [w] (if (in "ring" w.story) "Tess rang the staff window bell once for this note; the agreed sound meant the written note was ready, not that it had been delivered." "The bell has not yet been rung for this note."))
(defn plan-answer [w] (cond (in "give-edna" w.story) "The plan card says EDNA CARRIES TO NOEL; DELIVERY NOT CHECKED HERE. No one has reported the delivery at the public table." (in "give-direct" w.story) "The plan card says DIRECT TO NOEL; NO CARRYING FAVOR." (in "set-plan" w.story) "The plan card is blank." True "The plan card has not been set out."))
(setv base (connected-story "The Note After One Ring" road.id
 "Tess writes a meeting-place note for Noel. She rings the staff window bell once as an agreed signal that it is ready. Edna can agree to carry the note to Noel on Birch Walk or say no, leaving Tess to hand it to him directly on Kite Rise. The sound itself does not deliver the note."
 "Check the signal, ask Edna about the favor, and carry out the agreed physical handoff."
 {"finish-carry" #("finish-carry" "Edna carries Tess's note to Noel on Birch Walk.") "finish-direct" #("finish-direct" "Tess gives the note directly to Noel on Kite Rise.")}
 #(
 (Beat "ask-tess" "ask-tess" tess.id
  "Tess manages the staff Birch Tool Loan. Its desk bell stays at the staff Loan Window; Tess may shift or lend it, but the visitor cannot enter to fetch it. She has a short written note for Noel about a meeting place. Edna can help carry it if she agrees, or Tess can give it directly to Noel outside."
  "Tess manages the staff Birch Tool Loan." :pattern "ask ?thing about the window bell")
 (Beat "ask-noel" "ask-noel" noel.id
  "Noel is on Kite Rise and wants Tess’s note naming the place where they can meet for a conversation. He can wait here to receive it or go to Birch Walk if Edna agrees to bring it there. He says a bell sound alone would not tell him what the note says or prove anyone has received it."
  "Noel is on Kite Rise and wants Tess’s note naming the place where they can meet for a conversation." :pattern "ask ?thing about the note" :after #("ask-tess"))
 (Beat "ask-edna" "ask-edna" edna.id
  "Edna says she might carry the note to Noel on Birch Walk, but she wants to hear what the favor means before agreeing. Tess says Edna can say no. In that case Noel can stay on Kite Rise and Tess can give him the note herself. No one has promised a delivery yet."
  "Edna says she might carry the note to Noel on Birch Walk, but she wants to hear what the favor means before agreeing." :pattern "ask ?thing about carrying the note" :after #("ask-noel"))
 (Beat "set-plan" "set-plan" tess.id
  "Tess sets an empty note card on a public table on Kite Rise. A separate plan card is beside it. The actual window bell remains at the staff Loan Window inside. The visitor, Edna and Noel remain outside; Tess has not written or handed over the note."
  "Tess sets an empty note card on a public table on Kite Rise." :pattern "set out the note plan with ?thing" :after #("ask-edna") :reveal #(#(table road.id) #(message table) #(plan table)))
 (Beat "write" "write" tess.id
  "Tess writes MEET AT BIRCH WALK on the actual note card. Noel reads the words at the public table and says that place works for him; it names a place, not an agreed hour. The card remains on the table, and no one has yet agreed to carry or accepted it."
  "Tess writes MEET AT BIRCH WALK on the actual note card." :pattern "write the meeting note with ?thing" :after #("set-plan"))
 (Beat "explain-signal" "explain-signal" tess.id
  "Tess proposes one ring from the staff window to mark that the written note is ready to be collected from her. Edna and Noel agree to that limited meaning for this occasion. A ring does not mean Edna accepted the favor, Noel holds the note, or any meeting has taken place."
  "Tess proposes one ring from the staff window to mark that the written note is ready to be collected from her." :pattern "explain the bell signal with ?thing" :after #("write"))
 (Beat "ring" "ring" tess.id
  "Tess steps inside the staff Loan Window and rings its actual desk bell once, then returns to the public table. Edna and Noel hear this one ring and identify it as the agreed signal that the note is ready. The bell stays at the window; the note stays on the table. No handoff has happened."
  "Tess steps inside the staff Loan Window and rings its actual desk bell once, then returns to the public table." :pattern "ring the note signal with ?thing" :after #("explain-signal") :reveal #(#(bell.id window.id)))
 (Beat "check-note" "check-note" noel.id
  "Noel reads MEET AT BIRCH WALK again on the card at the public table. He confirms it names the meeting place, with no time written. Edna says she heard the bell but did not learn the words from the sound. Tess agrees the physical card still needs to reach Noel."
  "Noel reads MEET AT BIRCH WALK again on the card at the public table." :pattern "check the ready note with ?thing" :after #("ring"))
 (Beat "discuss" "discuss" tess.id
  "Tess asks Edna if she is willing to take this note to Noel on Birch Walk. Noel can walk there and wait if she agrees; Edna would receive the card from Tess and hand it directly to him. If Edna says no, Noel can remain on Kite Rise and receive the same card directly from Tess. Neither transfer is done yet."
  "Tess asks Edna if she is willing to take this note to Noel on Birch Walk." :pattern "discuss the handoff with ?thing" :after #("check-note"))
 (Beat "ask-favor" "ask-favor" edna.id
  "Edna says the favor would mean carrying this actual note from Tess to Noel at Birch Walk, not announcing that Noel already has it. She is willing to choose either plan. Tess promises not to describe a request as an agreement, and Noel agrees not to leave for Birch Walk unless Edna accepts."
  "Edna says the favor would mean carrying this actual note from Tess to Noel at Birch Walk, not announcing that Noel already has it." :pattern "ask ?thing what the favor needs" :after #("discuss"))
 (Beat "choose-carry" "choose-carry" edna.id
  "Edna agrees to carry the note to Noel on Birch Walk. Noel agrees to go there and wait for her. The card remains on the public table until Tess actually gives it to Edna. The bell has already sounded but has not carried or delivered the card."
  "Edna agrees to carry the note to Noel on Birch Walk." :pattern "agree to carry the note with ?thing" :after #("ask-favor") :group "choice")
 (Beat "send-noel" "send-noel" noel.id
  "Noel walks from Kite Rise to the actual public Birch Walk and waits there. Tess and Edna remain on Kite Rise with the note still on the table. Noel has not received it yet. The visitor can follow the public road after Edna is ready to carry the note."
  "Noel walks from Kite Rise to the actual public Birch Walk and waits there." :pattern "go ahead to birch walk with ?thing" :after #("choose-carry") :reveal #(#(noel.id walk.id)))
 (Beat "give-edna" "give-edna" tess.id
  "Tess hands the actual written note to Edna, who accepts the agreed carrying favor. The card is now with Edna, not Noel. Tess writes EDNA CARRIES TO NOEL; DELIVERY NOT CHECKED HERE on the separate plan card. Noel is waiting on Birch Walk."
  "Tess hands the actual written note to Edna, who accepts the agreed carrying favor." :pattern "give the note to edna with ?thing" :after #("send-noel") :reveal #(#(message edna.id)))
 (Beat "walk-edna" "walk-edna" edna.id
  "Edna walks to the actual Birch Walk carrying Tess’s note. Noel is waiting there. Tess stays on Kite Rise beside the public plan card; the bell stays inside the staff window. Edna still holds the note until she actually hands it to Noel."
  "Edna walks to the actual Birch Walk carrying Tess’s note." :pattern "carry the note to birch walk with ?thing" :after #("give-edna") :reveal #(#(edna.id walk.id)))
 (Beat "deliver" "deliver" edna.id
  "Edna gives the actual note to Noel, and Noel accepts it. He reads MEET AT BIRCH WALK again. The favor has been completed as a physical handoff. The earlier plan card remains on Kite Rise as the record made before delivery; it has not been updated from this road."
  "Edna gives the actual note to Noel, and Noel accepts it." :pattern "give the note to noel with ?thing" :after #("walk-edna") :reveal #(#(message noel.id)))
 (Beat "finish-carry" "finish-carry" noel.id
  "Noel holds Tess’s note at Birch Walk after Edna delivered it. Edna is with him; Tess remains on Kite Rise, and the bell remains at the staff window. The note names a place but no time, and this handoff does not claim a separate meeting has occurred."
  "Noel holds Tess’s note at Birch Walk after Edna delivered it." :pattern "finish the carried handoff with ?thing" :after #("deliver") :group "ending")
 (Beat "choose-direct" "choose-direct" edna.id
  "Edna says no to the carrying favor. Tess and Noel agree that Noel will stay on Kite Rise and receive the note directly from Tess. The card is still on the table until that handoff happens. Edna has not promised to go to Birch Walk."
  "Edna says no to the carrying favor." :pattern "say no to the carrying favor with ?thing" :after #("ask-favor") :group "choice")
 (Beat "give-direct" "give-direct" tess.id
  "Tess gives the actual written note directly to Noel on Kite Rise and he accepts it. Edna stays nearby without carrying it. Tess writes DIRECT TO NOEL; NO CARRYING FAVOR on the separate plan card. The bell remains at the staff Loan Window."
  "Tess gives the actual written note directly to Noel on Kite Rise and he accepts it." :pattern "give the note directly to noel with ?thing" :after #("choose-direct") :reveal #(#(message noel.id)))
 (Beat "check-direct" "check-direct" noel.id
  "Noel holds the note and reads MEET AT BIRCH WALK. He confirms Tess gave it to him here on Kite Rise, not through Edna. Edna points to the separate plan card and confirms she said no to the favor. The note names no time."
  "Noel holds the note and reads MEET AT BIRCH WALK." :pattern "check the direct handoff with ?thing" :after #("give-direct"))
 (Beat "finish-direct" "finish-direct" noel.id
  "Noel holds Tess’s note on Kite Rise after she gave it to him directly. Edna has not carried it, and the plan card records the direct handoff. The bell remains at the staff window. The note names a place but no time."
  "Noel holds Tess’s note on Kite Rise after she gave it to him directly." :pattern "finish the direct handoff with ?thing" :after #("check-direct") :group "ending")
 (Beat "ask-holder" "ask-holder" tess.id
  "Tess says the note is on the table."
  "Tess says the note is on the table.." :pattern "ask ?thing where the note is" :after #("set-plan"))
 (Beat "ask-favor-state" "ask-favor-state" edna.id
  "Edna has not chosen whether to carry the note."
  "Edna has not chosen whether to carry the note.." :pattern "ask ?thing whether she agreed" :after #("ask-favor"))
 (Beat "ask-bell" "ask-bell" noel.id
  "Noel says the bell will mean the written note is ready."
  "Noel says the bell will mean the written note is ready.." :pattern "ask ?thing what the bell means" :after #("explain-signal"))
 ) :rooms [road.id walk.id shop.id window.id] :closed [shop.id window.id] :cast {tess.id road.id edna.id road.id noel.id road.id} :props {bell.id window.id table None message None plan None}
 :local {table (Entity "feature" "the public note table" #("note table" "table") "A separate table on Kite Rise.") message (Entity "feature" "Tess's meeting note" #("meeting note" "note") "A note for Noel naming a meeting place.") plan (Entity "feature" "the handoff plan card" #("plan card") "A separate note about the handoff.")}
 :fixtures [bell.id table message plan] :open-holders {table "on"} :aliases {tess.id #("tess") edna.id #("edna") noel.id #("noel") bell.id #("window bell" "desk bell" "bell")} :answers {"where is the meeting note" holder-answer "did edna agree to carry" favor-answer "what did the bell mean" bell-answer "what does the handoff plan say" plan-answer "where is noel" (fn [w] (at-item w noel.id))} :village v))
(defclass ToolBell [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give-direct") (not (in "choose-direct" self.story))) "Edna has not said no to the favor and Noel has not agreed to a direct handoff.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-holder") (.play-beat (super) (beat._replace :reply (if (in "deliver" self.story) "Edna took the note to Birch Walk; Tess has not heard whether Noel received it." (holder-answer self)))) (= beat.id "ask-favor-state") (.play-beat (super) (beat._replace :reply (favor-answer self))) (= beat.id "ask-bell") (.play-beat (super) (beat._replace :reply (bell-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item message) (+ (holder-answer self) (if (in "write" self.story) " The note says MEET AT BIRCH WALK." " The note is blank.")) (= item plan) (plan-answer self) True (.description (super) item))))
(setv story-type ToolBell entry-room road.id anchor-facts #("birch-tool-loan-loan-window-desk-bell" "birch-tool-loan-loan-window" "birch-tool-loan" "kite-rise" "birch-walk" "tess-lark" "edna-marsh" "noel-kim") walkthroughs {"finish-carry" #("ask tess about the window bell" "ask noel about the note" "ask edna about carrying the note" "set out the note plan with tess" "write the meeting note with tess" "explain the bell signal with tess" "ring the note signal with tess" "check the ready note with noel" "discuss the handoff with tess" "ask edna what the favor needs" "agree to carry the note with edna" "go ahead to birch walk with noel" "give the note to edna with tess" "carry the note to birch walk with edna" "go to birch walk" "give the note to noel with edna" "finish the carried handoff with noel") "finish-direct" #("ask tess about the window bell" "ask noel about the note" "ask edna about carrying the note" "set out the note plan with tess" "write the meeting note with tess" "explain the bell signal with tess" "ring the note signal with tess" "check the ready note with noel" "discuss the handoff with tess" "ask edna what the favor needs" "say no to the carrying favor with edna" "give the note directly to noel with tess" "check the direct handoff with noel" "finish the direct handoff with noel")})
(setv optional-walkthroughs {"finish-direct" #("ask tess about the window bell" "ask noel about the note" "ask edna about carrying the note" "set out the note plan with tess" "ask tess where the note is" "write the meeting note with tess" "explain the bell signal with tess" "ask noel what the bell means" "ring the note signal with tess" "check the ready note with noel" "discuss the handoff with tess" "ask edna what the favor needs" "ask edna whether she agreed" "say no to the carrying favor with edna" "give the note directly to noel with tess" "check the direct handoff with noel" "finish the direct handoff with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
