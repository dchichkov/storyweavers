"No Rail on Clock Lane"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) road (v.fact "clock-lane") huw (v.fact "huw-lang") ruth (v.fact "ruth-lang") inez (v.fact "inez-vega") near "clock-no-rail-near" far "clock-no-rail-far" note "clock-no-rail-note")
(assert (= "none" (road.attribute "rail" "baseline"))) (assert (= huw.id (ruth.one "parent"))) (assert (in inez.id (huw.targets "neighbor")))
(defn promise [w] (cond (in "revise" w.story) "Huw replaced the rail promise with a promise to stay beside Ruth until she meets Inez." (in "check-street" w.story) "Huw promised to wait beside a rail, but the actual street has no rail here; he has not yet replaced that promise." True "Huw promised to wait with Ruth beside a rail; the street has not yet been checked."))
(defn positions-answer [w] (cond (in "cross-together" w.story) "Huw and Ruth crossed together to Inez's waiting place." (in "cross-inez" w.story) "Inez crossed to Huw and Ruth's waiting place." (in "set-up" w.story) "Huw and Ruth are at the first waiting place; Inez is at the second." True "The waiting places have not yet been set out."))
(defn note-answer [w] (if (or (in "offer-there" w.story) (in "offer-here" w.story)) "Inez accepted Ruth's note; it asks her to look at a drawing another day, without an agreed date." "Ruth still holds her own note; Inez has not received it."))
(setv base (connected-story "No Rail on Clock Lane" road.id
 "Huw promised Ruth they would wait beside a rail for Inez. Checking Clock Lane shows there is no rail there. Ruth and Inez help him replace that promise and choose how they will actually meet before the note changes hands."
 "Check the street, agree a promise Huw can keep, and carry out one meeting."
 {"finish-together" #("finish-together" "Huw accompanies Ruth to Inez and Ruth gives her note.") "finish-come" #("finish-come" "Inez comes to Huw and Ruth and accepts Ruth's note.")}
 #(
 (Beat "ask-huw" "ask-huw" huw.id
  "Huw has promised Ruth that they will wait together beside the rail on Clock Lane while she gives Inez a small message. Ruth owns the folded message and wants to hand it to Inez herself. Inez is willing to receive it. Huw has not checked whether the promised rail is actually at this street."
  "Huw has promised Ruth that they will wait together beside the rail on Clock Lane while she gives Inez a small message." :pattern "ask ?thing about the message")
 (Beat "ask-ruth" "ask-ruth" ruth.id
  "Ruth says her note asks Inez to look at her drawing on another day. She wants Inez to receive the note, but does not want to cross the road alone to give it to her. Huw says he will stay with Ruth. Inez says she can also come to their side if that is the plan they choose."
  "Ruth says her note asks Inez to look at her drawing on another day." :pattern "ask ?thing about her message" :after #("ask-huw"))
 (Beat "ask-inez" "ask-inez" inez.id
  "Inez says she is happy to receive Ruth's note and can wait on her side while Huw and Ruth come together, or cross to them. She does not claim that the later drawing visit has already happened. Ruth keeps her note until she chooses to hand it over. Huw agrees to check the actual street before settling the plan."
  "Inez says she is happy to receive Ruth's note and can wait on her side while Huw and Ruth come together, or cross to them." :pattern "ask ?thing about meeting ruth" :after #("ask-ruth"))
 (Beat "set-up" "set-up" huw.id
  "Huw points to two clear waiting places on opposite sides of Clock Lane. Ruth and Huw stand at the first; Inez stands at the second. Ruth holds her own folded note. The public street stays open and the group does not enter either nearby private home or the staff clock room. No handoff has happened."
  "Huw points to two clear waiting places on opposite sides of Clock Lane." :pattern "set out the crossing places with ?thing" :after #("ask-inez") :reveal #(#(near road.id) #(far road.id) #(huw.id near) #(ruth.id near) #(inez.id far) #(note ruth.id)))
 (Beat "check-street" "check-street" huw.id
  "Huw looks at the actual street edge with Ruth. Clock Lane has no rail at this place, so his promise to wait beside one cannot describe their meeting. The paved street is open and the crossing is flat here, but that observation is not a guarantee about traffic or every person's crossing. Inez remains at the other waiting place."
  "Huw looks at the actual street edge with Ruth." :pattern "check the clock lane edge with ?thing" :after #("set-up"))
 (Beat "hear-ruth" "hear-ruth" ruth.id
  "Ruth says she wanted Huw beside her, not a particular piece of rail. She still wants to give her note to Inez herself and does not want to cross alone. Huw says he had named a rail without checking. He asks Ruth what promise would help instead of pretending the first place is there."
  "Ruth says she wanted Huw beside her, not a particular piece of rail." :pattern "ask ?thing about the missing rail" :after #("check-street"))
 (Beat "revise" "revise" huw.id
  "Huw tells Ruth, ‘I cannot promise a rail here. I can stay beside you until you have met Inez.’ Ruth accepts that promise. It can be kept whether Huw accompanies her across or Inez comes to them. Inez agrees to hear the new plan; nobody has crossed or received the note yet."
  "Huw tells Ruth, ‘I cannot promise a rail here." :pattern "revise the waiting promise with ?thing" :after #("hear-ruth"))
 (Beat "ask-inez-plan" "ask-inez-plan" inez.id
  "Inez says she can come to Huw and Ruth, or wait for them to come together. She wants the group to choose one plan before anyone moves. Huw will remain beside Ruth in either case. Inez is willing to accept the note when Ruth offers it; she does not need to know what is written before Ruth decides to give it."
  "Inez says she can come to Huw and Ruth, or wait for them to come together." :pattern "ask ?thing about coming over" :after #("revise"))
 (Beat "ask-ruth-plan" "ask-ruth-plan" ruth.id
  "Ruth says both plans are acceptable if Huw stays beside her. She wants to see Inez take her note rather than leave it at an empty place. Huw says they can look and wait before any crossing, but cannot promise that a road is always clear. The note remains in Ruth's hand while they decide."
  "Ruth says both plans are acceptable if Huw stays beside her." :pattern "ask ?thing about the meeting place" :after #("ask-inez-plan"))
 (Beat "discuss" "discuss" huw.id
  "Huw repeats the choices. He can accompany Ruth to Inez's waiting place, or Inez can come to Huw and Ruth. The revised promise is the same: Huw stays with Ruth until the meeting. The actual people must move before Ruth can hand over her note. Inez and Ruth agree to either plan."
  "Huw repeats the choices." :pattern "discuss the two meeting plans with ?thing" :after #("ask-ruth-plan"))
 (Beat "choose-together" "choose-together" ruth.id
  "Ruth chooses to go with Huw to Inez's side. Huw agrees to accompany her and Inez agrees to wait. Ruth still holds the note. No one has crossed yet; Huw's revised promise means he will stay beside Ruth when they make the short crossing."
  "Ruth chooses to go with Huw to Inez's side." :pattern "choose to cross with huw with ?thing" :after #("discuss") :group "choice")
 (Beat "cross-together" "cross-together" huw.id
  "Huw and Ruth look along Clock Lane and wait for this crossing before moving together to Inez's waiting place. Huw stays beside Ruth. Inez remains at her agreed place. Ruth still holds the folded note; she has not yet offered it. The group does not claim the road will remain clear afterward."
  "Huw and Ruth look along Clock Lane and wait for this crossing before moving together to Inez's waiting place." :pattern "cross with ruth and ?thing" :after #("choose-together") :reveal #(#(huw.id far) #(ruth.id far)))
 (Beat "offer-there" "offer-there" ruth.id
  "Ruth offers her own note to Inez at Inez's waiting place. Inez says yes and takes it. Huw is beside Ruth as promised. The note asks Inez to look at the drawing on another day; no date or later visit has been agreed. The note is now actually in Inez's hand."
  "Ruth offers her own note to Inez at Inez's waiting place." :pattern "offer the note on inezs side with ?thing" :after #("cross-together") :reveal #(#(note inez.id)))
 (Beat "finish-together" "finish-together" inez.id
  "Inez holds Ruth's note at the second waiting place. Huw and Ruth are with her there, having crossed together. Huw kept his revised promise to remain beside Ruth until the meeting. The original rail promise was corrected after they checked the street, and no later drawing visit is claimed."
  "Inez holds Ruth's note at the second waiting place." :pattern "finish the meeting on inezs side with ?thing" :after #("offer-there") :group "ending")
 (Beat "choose-come" "choose-come" ruth.id
  "Ruth chooses to wait with Huw while Inez comes to their side. Inez agrees to cross when she has checked the way. Huw stays beside Ruth and Ruth keeps her note. Inez is still at the other place until she actually makes the crossing; the choice itself does not move anyone."
  "Ruth chooses to wait with Huw while Inez comes to their side." :pattern "choose to meet on ruths side with ?thing" :after #("discuss") :group "choice")
 (Beat "cross-inez" "cross-inez" inez.id
  "Inez looks along Clock Lane and waits for this crossing, then comes to the waiting place where Huw and Ruth stand. Huw stays beside Ruth. Inez has not yet received the folded note; Ruth still holds it. The group does not claim the road will remain clear afterward."
  "Inez looks along Clock Lane and waits for this crossing, then comes to the waiting place where Huw and Ruth stand." :pattern "come to ruths side with ?thing" :after #("choose-come") :reveal #(#(inez.id near)))
 (Beat "offer-here" "offer-here" ruth.id
  "Ruth offers her own note to Inez at the first waiting place. Inez says yes and takes it. Huw is beside Ruth as promised. The note asks Inez to look at the drawing on another day; no date or later visit has been agreed. The note is now actually in Inez's hand."
  "Ruth offers her own note to Inez at the first waiting place." :pattern "offer the note on ruths side with ?thing" :after #("cross-inez") :reveal #(#(note inez.id)))
 (Beat "finish-come" "finish-come" inez.id
  "Inez holds Ruth's note at the first waiting place. Huw and Ruth stayed there while she came to them. Huw kept his revised promise to remain beside Ruth until the meeting. The original rail promise was corrected after they checked the street, and no later drawing visit is claimed."
  "Inez holds Ruth's note at the first waiting place." :pattern "finish the meeting on ruths side with ?thing" :after #("offer-here") :group "ending")
 (Beat "ask-rail" "ask-rail" huw.id
  "Huw says he promised a rail before looking. Clock Lane has no rail at this place. He should name an actual person or place in the new promise rather than ask Ruth to wait by something that is not there. He has not claimed the street edge is safe in every condition."
  "Huw says he promised a rail before looking." :pattern "ask ?thing about the rail" :after #("check-street"))
 (Beat "ask-note" "ask-note" ruth.id
  "Ruth says the folded note is hers and asks Inez to look at her drawing on another day. She wants to hand it to Inez when they meet. Huw agrees not to give it away for her, and Inez has agreed only to receive it. The note stays with Ruth until she offers it."
  "Ruth says the folded note is hers and asks Inez to look at her drawing on another day." :pattern "ask ?thing about the note" :after #("set-up"))
 (Beat "ask-inez-note" "ask-inez-note" inez.id
  "Inez says she is willing to receive Ruth's note when they actually meet. She knows Ruth wants to ask about showing a drawing another day, but receiving the note does not set a date or mean the drawing has already been shown. Ruth still holds the paper. Inez agrees to wait until Ruth offers it rather than take it from her hand."
  "Inez will accept Ruth's note when Ruth offers it at the meeting." :pattern "ask ?thing about receiving the note" :after #("discuss"))

 ) :rooms [road.id] :cast {huw.id road.id ruth.id road.id inez.id road.id} :props {near None far None note ruth.id}
 :local {near (Entity "feature" "the first waiting place" #("first waiting place") "The public waiting place where Huw and Ruth begin.") far (Entity "feature" "the second waiting place" #("second waiting place") "The public waiting place where Inez begins.") note (Entity "feature" "Ruth's folded note" #("ruth note" "folded note") "Ruth's own note asking Inez to look at a drawing another day.")}
 :fixtures [near far note] :open-holders {near "on" far "on"} :aliases {huw.id #("huw") ruth.id #("ruth") inez.id #("inez")} :answers {"what did huw promise" promise "where are the three people" positions-answer "who holds ruths note" note-answer "where is the folded note" (fn [w] (at-item w note))} :village v))
(defclass ClockNoRail [base]
 (defn beat-blocker [self beat] (or (when (and (in beat.id #("cross-together" "cross-inez")) (not (or (in "choose-together" self.story) (in "choose-come" self.story)))) "Ruth has not chosen a meeting plan yet.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-inez-note") (or (in "offer-there" self.story) (in "offer-here" self.story))) (.play-beat (super) (beat._replace :reply (note-answer self)))
  (and (= beat.id "ask-rail") (in "revise" self.story)) (.play-beat (super) (beat._replace :reply (promise self)))
  (and (= beat.id "ask-note") (or (in "offer-there" self.story) (in "offer-here" self.story))) (.play-beat (super) (beat._replace :reply (note-answer self)))
  True (.play-beat (super) beat))))
(setv story-type ClockNoRail entry-room road.id anchor-facts #("clock-lane" "huw-lang" "ruth-lang" "inez-vega")
 walkthroughs {"finish-together" #("ask huw about the message" "ask ruth about her message" "ask inez about meeting ruth" "set out the crossing places with huw" "check the clock lane edge with huw" "ask ruth about the missing rail" "revise the waiting promise with huw" "ask inez about coming over" "ask ruth about the meeting place" "discuss the two meeting plans with huw" "choose to cross with huw with ruth" "cross with ruth and huw" "offer the note on inezs side with ruth" "finish the meeting on inezs side with inez") "finish-come" #("ask huw about the message" "ask ruth about her message" "ask inez about meeting ruth" "set out the crossing places with huw" "check the clock lane edge with huw" "ask ruth about the missing rail" "revise the waiting promise with huw" "ask inez about coming over" "ask ruth about the meeting place" "discuss the two meeting plans with huw" "choose to meet on ruths side with ruth" "come to ruths side with inez" "offer the note on ruths side with ruth" "finish the meeting on ruths side with inez")})
(setv optional-walkthroughs {"finish-come" #("ask huw about the message" "ask ruth about her message" "ask inez about meeting ruth" "set out the crossing places with huw" "ask ruth about the note" "check the clock lane edge with huw" "ask huw about the rail" "ask ruth about the missing rail" "revise the waiting promise with huw" "ask inez about coming over" "ask ruth about the meeting place" "discuss the two meeting plans with huw" "choose to meet on ruths side with ruth" "come to ruths side with inez" "offer the note on ruths side with ruth" "finish the meeting on ruths side with inez")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
