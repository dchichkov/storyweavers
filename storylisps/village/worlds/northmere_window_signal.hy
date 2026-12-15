"A signal at the staff claim window."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) locker (v.fact "basin-edge-locker") road (v.one locker.id "street") window (v.fact "basin-edge-locker-claim-window") bell (v.fact "basin-edge-locker-claim-window-desk-bell") kim (v.fact "kim-ross") aled (v.fact "aled-pond") gita (v.fact "gita-sen")
 public "window-signal-place" table "window-signal-table" card "window-signal-card" bell-note "window-signal-bell-note" wait-note "window-signal-wait-note" time-card "window-signal-time-card" reply "window-signal-reply" closed-sign "window-signal-closed-sign" stand "window-signal-aled-stand")
(assert (= "staff" (get locker.fields "access")))
(assert (= "staff" (get window.fields "access")))
(assert (locker.allowed? "manage" kim.id))
(assert (= locker.id (bell.one "owner")))
(assert (= window.id (bell.one "kept-at")))
(assert (bell.allowed? "shift" kim.id))
(assert (not (bell.allowed? "take" aled.id)))
(assert (in gita.id (kim.targets "neighbor")))
(defn test-answer [w] (cond (in "test-answer" w.story) "Kim's single bell sound reached Aled at the agreed public place, and Aled's reply reached Kim." (in "agree-test" w.story) "Kim and Aled agreed a single bell and reply test, but have not yet tried it." True "The bell and reply have not yet been tested."))
(defn plan-answer [w] (cond (in "finish-bell" w.story) "Kim rang once from the staff window and Aled answered from the public place; they are ready to talk." (in "finish-wait" w.story) "Aled chose a later conversation time and keeps the written time card on his nearby stand; no final bell signal was rung." (in "choose-bell" w.story) "Aled chose the bell signal; the final call has not yet happened." (in "choose-wait" w.story) "Aled chose to return later; Kim has not yet given him the time card." True "Aled has not yet chosen how to begin the conversation."))
(defn access-answer [w] "The Claim Window and locker are staff places. Kim may handle the desk bell; visitors remain outside and cannot take it.")
(setv story-type (connected-story "One Sound and an Answer" road.id
 "Kim is working at the staff Claim Window at Basin Edge Locker. Aled wants to speak to Kim about when to return for a later visit, but he is not sure how to get Kim's attention without entering the staff room. Gita suggests testing a signal and also discussing a quiet return plan. Neither plan establishes a claim or transfers a parcel."
 "Test whether a single bell and reply can be heard, then let Aled choose a signal now or an agreed later time."
 {"finish-bell" #("finish-bell" "Kim rings once and Aled answers from the agreed public place.") "finish-wait" #("finish-wait" "Aled keeps a written later time on his stand and no visit signal is rung.")}
 #(
 (Beat "ask-kim" "ask-kim" kim.id
 (+ "Kim manages the locker at " (get locker.fields "address") ". The Claim Window is a staff place inside. Its desk bell belongs to the locker; Kim can use it for work, but Aled cannot take it. ‘I can sound it from my side if we agree what the sound means,’ Kim says. ‘You can stay outside and answer from a place where I can hear you.’")
 "Kim offers to use the staff bell while Aled stays on the public side." :pattern "ask ?thing about the window")
 (Beat "ask-aled" "ask-aled" aled.id
 "Aled says he wants a short conversation with Kim about arranging a later visit. He is not asking anyone to hand over an item now. He can stay for a single signal and reply, or return at a written time if he prefers a quiet plan. ‘Please don't ring just because I am nearby,’ he says. Kim agrees that the final sound needs Aled's choice."
 "Aled wants to arrange a later visit and can choose a signal or written time." :after #("ask-kim") :pattern "ask ?thing about the visit")
 (Beat "ask-gita" "ask-gita" gita.id
 "Gita offers to stand beside Aled while the group checks the public place. She asks whether the bell means a parcel is ready. Kim says no: here it will only mean ‘I am ready to talk,’ followed by Aled's answer. Gita agrees not to infer a claim decision or a transfer from the sound. The plan concerns talking at the window, not ownership."
 "The proposed sound means ready to talk, not a claim decision." :after #("ask-aled") :pattern "ask ?thing about the sound")
 (Beat "check-place" "check-place" kim.id
 "Kim points out a public place outside the staff window where Aled can stand without blocking the doorway. Gita walks past and checks the route remains clear. Kim can hear toward that place from the staff side; the actual sound test will show whether this call and reply work now. A small table beside the place can hold a separate note without touching the staff bell."
 "The public place and note table leave a clear route to the staff doorway." :after #("ask-gita") :pattern "check the public place with ?thing" :reveal #(#(public road.id) #(table road.id)))
 (Beat "agree-test" "agree-test" aled.id
 "Aled agrees to one practice sound before choosing a final plan. Kim will ring the desk bell once from the staff window and then wait. Aled will say HERE from the checked public place. Gita will listen beside him and tell them whether she heard each part. They agree that the practice is not the final visit signal and does not authorize a parcel release."
 "Aled agrees to one practice bell and a HERE reply." :after #("check-place") :pattern "agree the practice with ?thing" :reveal #(#(aled.id public) #(gita.id public)))
 (Beat "test-answer" "test-answer" kim.id
 "Kim steps to the staff side, rings the desk bell once, and waits. Aled hears it at the checked public place and says HERE. Kim hears the reply and returns to the public side. Gita confirms that she heard the one sound and Aled's answer. The bell stays on the staff shelf; this was the agreed practice, not the final signal and not a parcel transfer."
 "The practice sound reached Aled and his HERE reply reached Kim." :after #("agree-test") :pattern "test the sound with ?thing" :reveal #(#(reply public)))
 (Beat "check-time" "check-time" aled.id
 "Aled checks when he can return if he chooses the quiet plan. Kim can speak with him at the agreed later time, and Gita repeats it so all three hear the same time. Kim writes the time on a separate blank card but keeps it on the table until Aled chooses. The card is a plan for a conversation, not evidence about a parcel or proof that the conversation has happened."
 "Aled and Kim can both make the later time; a separate card is ready." :after #("test-answer") :pattern "check the later time with ?thing" :reveal #(#(time-card table)))
 (Beat "compare-plans" "compare-plans" gita.id
 "Gita compares the actual practice with the later plan. A single bell now can tell Aled that Kim is ready to talk, and Aled can answer from the checked place. Or, Kim can give him the written later time without ringing a final signal. Aled asks whether the practice sound means he must pick the bell. Kim says no; he can choose either plan."
 "The practice does not decide between a final bell and a quiet return plan." :after #("check-time") :pattern "compare the two plans with ?thing")
 (Beat "discuss-choice" "discuss-choice" aled.id
 "Aled considers his time. If he stays, Kim will give one final bell and wait for HERE before beginning the conversation. If he returns, he will keep the time card and Kim will not ring a final visit signal now. Gita says either plan needs the same clear route outside the staff door. Aled is ready to choose, and Kim will follow his answer."
 "Aled can choose the final bell now or the quiet written return time." :after #("compare-plans") :pattern "discuss the signal with ?thing")
 (Beat "choose-bell" "choose-bell" aled.id
 "Aled chooses the bell now. He stands at the checked public place and agrees to answer HERE. Kim places a BELL ONCE, WAIT FOR HERE note on the separate table and returns to the staff side. Gita stays beside Aled. The time card remains on the table as an unused alternative; Kim has not yet given the final sound."
 "Aled is ready at the public place for one final bell and reply." :after #("discuss-choice") :group "choice" :pattern "choose the bell with ?thing" :reveal #(#(aled.id public) #(gita.id public) #(bell-note table)))
 (Beat "finish-bell" "finish-bell" kim.id
 "Kim rings the staff desk bell once and waits. Aled hears it from the public place and says HERE; Kim answers that they can begin their conversation. Gita confirms the route is clear and that this was the chosen signal, not a parcel release. Kim comes back to the public side, leaving the bell at its staff shelf and the note on the table."
 "The chosen bell and HERE reply have happened; Kim and Aled can talk." :after #("choose-bell") :group "ending" :pattern "finish the bell signal with ?thing" :reveal #(#(reply public)))
 (Beat "choose-wait" "choose-wait" aled.id
 "Aled chooses the quiet later plan. Kim leaves the desk bell untouched on the staff shelf and writes NO FINAL BELL, RETURN LATER on a separate note. Gita checks that the time card has the time all three agreed. Aled is ready to take it, but the final card transfer has not yet happened. The practice sound remains a past test, not the selected visit signal."
 "The quiet later plan is chosen and the final time-card transfer remains." :after #("discuss-choice") :group "choice" :pattern "choose the later time with ?thing" :reveal #(#(wait-note table)))
 (Beat "finish-wait" "finish-wait" kim.id
 "Kim gives Aled the written time card; he reads the time back and sets it on his nearby stand. Gita confirms it matches the time they agreed. Kim does not ring a final visit signal; the desk bell remains on its staff shelf. Aled keeps the card on his nearby stand for the later conversation. Nobody has claimed that the meeting has already happened or that any parcel has changed hands."
 "Aled keeps the later time card on his nearby stand; there was no final bell signal." :after #("choose-wait") :group "ending" :pattern "finish the later plan with ?thing" :reveal #(#(stand public) #(time-card stand)))
 (Beat "ask-access" "ask-access" kim.id
 "Kim explains that both the locker and Claim Window are staff spaces. Kim's agreement to test the bell does not let Aled or the visitor enter, take the bell, or inspect a staff parcel. The public place is outside, and the test has a clear beginning and end. A separate table and card can be used for the conversation plan without moving the locker equipment."
 "The locker and window stay closed to visitors; Kim handles the bell." :after #("ask-kim") :pattern "ask ?thing about access")
 (Beat "ask-bell" "ask-bell" kim.id
 "Kim names the locker-owned desk bell and its staff shelf. Kim may shift it for work; Aled may not take it. Aled asks if one sound automatically means a parcel is ready. Kim says no: the group must agree what a sound means in this visit, and the practice sound will only test hearing. The bell returns to its shelf after use and is not a portable visitor item."
 "The desk bell remains staff equipment and a sound means only what the group agrees." :after #("ask-kim") :pattern "ask ?thing about the bell")
 (Beat "ask-reply" "ask-reply" gita.id
 "Gita repeats the agreed practice: Kim gives one sound and waits, Aled says HERE, and Gita listens beside him. Aled says an answer matters because Kim should not assume he heard merely from ringing. Kim agrees to wait for the reply. The practice can be discussed later as one observation without claiming that a final plan has already been chosen."
 "The practice pairs a single sound with Aled's explicit reply." :after #("agree-test") :pattern "ask ?thing about the reply")
 (Beat "ask-practice" "ask-practice" aled.id
 "Aled describes what happened in the practice: he heard one bell at the checked place and answered HERE; Kim heard him. It was a test of those people and places at that time. It did not establish ownership of an item, and it did not decide whether he would choose another sound for the actual visit. Kim says the choice of a final plan is separate from the practice."
 "The practice showed that this sound and reply reached both people." :after #("test-answer") :pattern "ask ?thing about the practice")
 (Beat "ask-time" "ask-time" gita.id
 "Gita reads the proposed later time with Kim and Aled. All three can repeat the same time, and Aled can take the separate card if he chooses the quiet plan. Gita asks whether the card gives access to the staff room. Kim says no: it records a time to speak from the public side. It does not prove a claim, a delivery, or a completed conversation."
 "The written time is a conversation plan, not access or a claim." :after #("check-time") :pattern "ask ?thing about the time card")
 (Beat "ask-route" "ask-route" aled.id
 "Aled points to the checked place outside the staff window. Gita can walk past without stepping into the doorway, and Aled can answer Kim from there. If another person needs the route, they can move aside and check again before using the signal. Kim says the bell is not a reason to hold a path closed. The staff window and its bell stay under Kim's control."
 "The public position leaves a clear route and can be checked again if people move." :after #("check-place") :pattern "ask ?thing about the route")
 (Beat "ask-choice" "ask-choice" gita.id
 "Gita describes the choice without making it for Aled: one final bell and HERE reply now, or a time card for a later conversation with no final bell now. The earlier practice remains a test in either case. Kim agrees to wait for Aled's decision, and Aled says the two plans are clear. Neither changes the status of any locker item."
 "Aled chooses the talking plan; the earlier bell remains only a test." :after #("discuss-choice") :pattern "ask ?thing about the choice")
 ) :rooms [road.id locker.id window.id] :closed [locker.id window.id] :cast {kim.id road.id aled.id road.id gita.id road.id} :props {bell.id window.id public None table None card None bell-note None wait-note None time-card None reply None closed-sign None stand None}
 :local {public (Entity "feature" "public answer place" #("answer place") "A checked public position outside the staff window.") table (Entity "feature" "outside note table" #("table") "A small table beside the public place, clear of the route.") card (Entity "item" "blank plan card" #("blank card") "A separate card for a conversation plan.") bell-note (Entity "item" "bell signal note" #("bell note") "BELL ONCE, WAIT FOR HERE: the agreed final signal.") wait-note (Entity "item" "quiet return note" #("return note") "NO FINAL BELL, RETURN LATER.") time-card (Entity "item" "later time card" #("time card") "A written time for Kim and Aled to speak later from the public side.") reply (Entity "item" "heard reply note" #("reply note") "Aled answered HERE from the checked public place.") stand (Entity "feature" "Aled's card stand" #("card stand") "Aled's nearby stand for the later time card.") closed-sign (Entity "item" "staff access note" #("access note") "The locker and Claim Window are staff spaces.")}
 :fixtures [bell.id public table card bell-note wait-note time-card reply closed-sign stand] :open-holders {public "on" table "on" stand "on"} :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita") bell.id #("desk bell")} :answers {"test" test-answer "plan" plan-answer "access" access-answer "where is the bell" (fn [w] (at-item w bell.id)) "where is the time card" (fn [w] (at-item w time-card))} :village v))
(setv entry-room road.id anchor-facts #("basin-edge-locker" "basin-edge-locker-claim-window" "basin-edge-locker-claim-window-desk-bell" "kim-ross" "aled-pond" "gita-sen" "mirror-turn"))
(setv walkthroughs {"finish-bell" #("ask kim about the window" "ask aled about the visit" "ask gita about the sound" "check the public place with kim" "agree the practice with aled" "test the sound with kim" "check the later time with aled" "compare the two plans with gita" "discuss the signal with aled" "choose the bell with aled" "finish the bell signal with kim") "finish-wait" #("ask kim about the window" "ask aled about the visit" "ask gita about the sound" "check the public place with kim" "agree the practice with aled" "test the sound with kim" "check the later time with aled" "compare the two plans with gita" "discuss the signal with aled" "choose the later time with aled" "finish the later plan with kim")})
(setv optional-walkthroughs {"finish-wait" #("ask kim about the window" "ask kim about access" "ask kim about the bell" "ask aled about the visit" "ask gita about the sound" "check the public place with kim" "ask aled about the route" "agree the practice with aled" "ask gita about the reply" "test the sound with kim" "ask aled about the practice" "check the later time with aled" "ask gita about the time card" "compare the two plans with gita" "discuss the signal with aled" "ask gita about the choice" "choose the later time with aled" "finish the later plan with kim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
