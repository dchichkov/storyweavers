"A Number at the Window"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) street (village.fact "mirror-turn") locker (village.fact "basin-edge-locker") rail (village.fact "basin-edge-locker-number-rail") kim (village.fact "kim-ross") aled (village.fact "aled-pond") luka (village.fact "luka-pond") parcel "locker-parcel" holder "claim-note-holder" released "claim-released-note" pending "claim-pending-note" waiting "luka-waiting-place")
(assert (= street.id (locker.one "street")))
(assert (= "staff" (get locker.fields "access")))
(assert (locker.allowed? "manage" kim.id))
(assert (= locker.id (rail.one "building")))
(assert (= "staff" (get rail.fields "access")))
(assert (in aled.id (kim.targets "neighbor")))
(assert (= aled.id (luka.one "parent")))
(defn claim-answer [w]
 (cond (in "finish-witness" w.story) "Kim gave Aled the parcel after a witness described its tied corner." (in "finish-wait" w.story) "Kim kept the parcel at the locker until another witness can be found." (in "check-number" w.story) "The number finds a record, but it does not prove who may claim the parcel." True "The claim has not been checked."))
(defn access-answer [w] "The locker and its number rail are for staff. Kim manages them; the conversation takes place outside.")
(defn parcel-answer [w]
 (cond (in "finish-witness" w.story) "Aled has the parcel, with its tied corner checked by Kim and the witness." (in "finish-wait" w.story) "Kim has kept the parcel inside for a later check." True "Kim keeps the parcel while the claim is checked."))
(setv story-type
 (connected-story "A Number at the Window" street.id
 "Outside the Basin Edge Locker on Mirror Turn, Aled has a number but no claim slip. Kim can find a parcel by number; that alone does not show whom it belongs to. A witness is nearby, but Aled may prefer to wait."
 "Help Kim and Aled decide what evidence is enough for this claim."
 {"finish-witness" #("finish-witness" "A witness helps Kim check and release the parcel.") "finish-wait" #("finish-wait" "Kim keeps the parcel for a later check.")}
 #(
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim stands at the locker window with a small parcel inside. ‘Aled knows the number, but the slip is missing,’ they say. ‘The number tells me where to look. I cannot tell from that alone who should receive what I find.’ Aled says the parcel is for him. Kim asks him to describe something that is not written on the number rail, and asks you to listen for what the description can actually establish."
 "Kim can use a number to find a parcel but needs another check before release." :pattern "ask ?thing about the claim")
 (Beat "ask-aled" "ask-aled" aled.id
 "Aled says he remembers tying one corner of the wrapping with a short piece of blue thread. ‘I could have seen it after someone else tied it,’ Kim replies. ‘Do you remember anyone seeing you tie it?’ Aled names his child Luka, who is on the street today. He would rather Kim ask Luka without first showing the parcel; otherwise Luka might simply repeat what is in front of him."
 "Aled remembers blue thread at one corner and names Luka as a possible witness." :pattern "ask ?thing about the parcel" :after #("ask-kim"))
 (Beat "check-number" "check-number" kim.id
 "Kim goes inside alone and checks the staff number rail. They return to the window: the number points to one parcel, and there is no second parcel under that number. ‘That narrows the search,’ Kim says, ‘but it is not a name.’ Aled agrees that anyone who had heard the number could have repeated it. The parcel remains with Kim while the group decides whether to ask Luka or wait for another check."
 "The number identifies one parcel in the locker, not who may collect it." :pattern "check the number with ?thing" :after #("ask-aled"))
 (Beat "ask-luka" "ask-luka" aled.id
 "Aled calls Luka over and asks him to describe what he saw before Kim brings anything out. Luka says he saw Aled tie blue thread around a corner of a small parcel. Kim asks whether Luka saw the number as well. ‘No,’ Luka says, ‘I was watching the knot.’ Kim checks the parcel inside and confirms the thread and corner match. The two accounts fit, though neither is the missing slip."
 "Luka independently described Aled tying blue thread at a corner; Kim found a match." :pattern "ask ?thing to call luka" :after #("check-number") :reveal #(#(luka.id street.id)))
 (Beat "choose-witness" "choose-witness" kim.id
 "You suggest using Luka's account together with Aled's number and description. Kim asks Aled if he wants Luka's account used, and Aled agrees. Kim repeats the limits: Luka saw the tie, not the number; Kim checked the number and the tie separately. ‘Together that is enough for me to release this parcel,’ Kim says. Aled waits at the window rather than entering the staff room."
 "Kim accepts the number and the separately described tie together." :pattern "choose the witness check with ?thing" :after #("ask-luka") :group "choice")
 (Beat "choose-wait" "choose-wait" kim.id
 "You suggest waiting rather than releasing the parcel today. Aled says he can return with the missing slip or another person who saw the giving of the parcel. Kim agrees to keep the parcel under the same number and note that it has not been claimed. No witness has to be called today; the group can leave the decision open. They agree to meet again at this window."
 "Kim will retain the parcel while Aled looks for the slip or another witness." :pattern "choose to wait with ?thing" :after #("check-number") :group "choice")
 (Beat "finish-witness" "finish-witness" kim.id
 "Kim brings the parcel to the window and points out the blue thread. Aled checks the corner and accepts it. Luka says he is glad he was asked before seeing the wrapping: ‘Otherwise I might have remembered what you showed me instead.’ Kim marks the number as claimed. Aled thanks both of them, and the parcel is now with him, not left on the public path."
 "Aled received the parcel after the independent witness check." :pattern "finish the witness claim with ?thing" :after #("choose-witness") :group "ending" :reveal #(#(parcel aled.id) #(released holder)))
 (Beat "finish-wait" "finish-wait" kim.id
 "Kim returns the parcel to its place inside and keeps the number on the rail. Aled agrees to come back with the slip or another witness, and Kim will check before handing anything over. Kim puts a pending note in the holder at the window so Aled can check the plan. The parcel remains with Kim, and Aled knows where to return."
 "Kim kept the parcel for another check at the locker window." :pattern "finish the waiting claim with ?thing" :after #("choose-wait") :group "ending" :reveal #(#(pending holder)))
 (Beat "ask-access" "ask-access" kim.id
 "You ask to look along the number rail yourself. Kim explains that the locker and rail are staff spaces; they can check the number and report what it finds. Aled asks if that means he cannot ask questions about the parcel. ‘Ask as many as you need,’ Kim says. ‘I will keep the rail private while we work out the claim here.’ The boundary changes who handles the record, not who can take part in the decision."
 "Kim checks the staff rail while everyone can discuss the claim outside." :pattern "ask ?thing about access" :after #("ask-kim"))
 (Beat "ask-slip" "ask-slip" aled.id
 "Aled looks in his pockets once more and finds a pencil, but no slip. He does not know whether he left it at home or lost it on the way. Kim says a missing slip is a reason to make another check, not proof that the claim is wrong. Aled says he can look at home later. For now, the number and his memory are what he has brought."
 "The missing slip calls for another check; it does not settle the claim either way." :pattern "ask ?thing about the slip" :after #("ask-aled"))
 (Beat "ask-limits" "ask-limits" kim.id
 "Kim sets out what each person knows. Aled supplied a number and a detail of the wrapping. Luka described the detail before seeing the parcel and said he saw Aled tie it. Kim found the number and compared the wrapping. ‘No one saw every part of the giving of the parcel,’ they say. ‘We can decide whether these separate observations are enough today, or keep the parcel for another check.’"
 "The number, the wrapping, and Luka's account are separate pieces of evidence." :pattern "ask ?thing about the evidence" :after #("ask-luka"))
 (Beat "ask-number" "ask-number" kim.id
 "You ask why Kim will not simply hand over the parcel when Aled gives the right number. Kim points out that a number can be copied or heard. ‘It is a good way for me to find the right place on the rail,’ they say, ‘but it is not a name, and it does not tell me who tied the parcel.’ Aled says he would want the same care if somebody else came in with a number for his things. Kim agrees that a careful question can protect the person making the claim as well as the person who left the parcel."
 "Kim explains that a number can be heard by someone other than the person who came to collect it." :pattern "ask ?thing about the number" :after #("ask-kim"))
 (Beat "ask-thread" "ask-thread" aled.id
 "Aled holds up his hands to show how he tied the thread around the corner. He remembers that the two ends were short and that he had to turn the parcel to reach them. Kim stops him before he tries to draw the knot. ‘Let Luka tell us what he saw first,’ they say. ‘Then we can compare both accounts with the parcel, instead of giving him the answer in our question.’ Aled puts his hands down and agrees to ask an open question."
 "Aled remembers a short blue thread but agrees not to show Luka the answer." :pattern "ask ?thing about the thread" :after #("ask-aled"))
 (Beat "ask-question" "ask-question" aled.id
 "You and Aled practice how to ask Luka. Aled first says, ‘Did you see me tie blue thread?’ Then he stops. That question already contains the detail Kim wants Luka to supply. He tries again: ‘What do you remember seeing me do to the parcel?’ Kim says the second question leaves room for Luka to say he does not remember, or to remember a different detail. Aled agrees to let Luka finish before he speaks."
 "Aled practices an open question that does not supply the detail to Luka." :pattern "ask ?thing about the question" :after #("check-number"))
 (Beat "ask-place" "ask-place" kim.id
 "Kim shows you the outside of the wide window. The number rail is inside, and the parcel is still out of sight. ‘I can listen here and go back to compare what Luka says,’ Kim explains. Aled asks whether Luka needs to go in. ‘No. We can ask him out here, and I will make the inside check.’ The three of you stand to one side so that another person can reach the window."
 "The witness can speak outside while Kim makes the comparison inside." :pattern "ask ?thing about the window" :after #("check-number"))
 (Beat "ask-memory" "ask-memory" aled.id
 "Aled says Luka might remember the thread but not the day. ‘That would still be an answer,’ Kim says. ‘We should not ask him to fill in a day if he cannot remember one.’ They agree that Luka can say what he saw and what he did not see. Aled is glad; he had thought a witness had to know the entire story. Kim says a small account can be useful when its limits are clear."
 "Kim and Aled agree that a witness can describe only the part they remember." :pattern "ask ?thing about memory" :after #("check-number"))
 (Beat "ask-match" "ask-match" kim.id
 "Kim explains how they made the comparison. Luka described the thread before the parcel was visible. Kim then looked at the corner and found blue thread there. ‘I also checked the number separately,’ they say. ‘The match tells us the accounts fit this parcel. It does not make Luka a witness to the number, because he already said he did not see it.’ Aled repeats the distinction and asks Kim to keep it in mind when they decide."
 "The thread matches, but Luka did not witness the number." :pattern "ask ?thing about the match" :after #("ask-luka"))
 (Beat "ask-choice" "ask-choice" aled.id
 "You ask Aled what matters to him about the decision. He would like the parcel today, but he also wants Kim to be able to explain why they gave it to him. ‘If you are not satisfied, keep it and I will look for the slip,’ he says. Kim answers that the independent account may be enough, but they will not pretend it is the missing slip. Both agree that waiting is a real option, even after Luka has helped."
 "Aled wants either an explained release or a clear plan to return." :pattern "ask ?thing about the choice" :after #("ask-luka"))
 (Beat "ask-record" "ask-record" kim.id
 "Kim says the mark beside the number needs to show what happened. If Aled takes the parcel, Kim will mark it claimed; if he waits, the number stays in place and Kim will note that a further check is due. ‘Otherwise the next person at the window might think a decision was made when it was not,’ they say. Aled asks to hear the result before he leaves, and Kim agrees."
 "Kim will mark a release or leave the number in place for a further check." :pattern "ask ?thing about the record" :after #("ask-luka"))
 (Beat "ask-time" "ask-time" aled.id
 "Aled considers the trip home. He can look for the slip there and come back to the same window, but he cannot promise he will find it. Kim says a second witness is also possible if that person saw a useful part of the giving of the parcel. ‘Do not ask them to guess what they missed,’ Kim adds. Aled says he can explain that the parcel is being kept safely while they check. The group still has both choices open."
 "Aled can look for the slip or bring another person who saw a useful part." :pattern "ask ?thing about the next visit" :after #("ask-luka"))
 (Beat "ask-return" "ask-return" aled.id
 "Aled asks where to come back if he finds the slip. Kim points to the window on Mirror Turn. ‘Bring it here and ask for me. Please do not try to enter the locker yourself.’ Aled repeats the place and says he will also tell Luka what happened. Kim agrees to keep the parcel under the same number if the group chooses to wait."
 "Aled can return to Kim at the Mirror Turn window with the slip." :pattern "ask ?thing about returning" :after #("check-number")))
 :rooms [street.id] :cast {kim.id street.id aled.id street.id luka.id waiting} :props {parcel kim.id holder street.id released None pending None waiting None}
 :local {waiting (Entity "feature" "a place nearby" #("nearby") "A place away from the window.") parcel (Entity "feature" "the parcel" #("parcel") "A small parcel kept by Kim while the claim is checked.") holder (Entity "feature" "the note holder" #("holder") "A holder at the window for the claim result.") released (Entity "item" "the claimed note" #("claimed note") "Kim marked the parcel claimed after the witness check.") pending (Entity "item" "the pending note" #("pending note") "Kim kept the parcel for a later check with the slip or another witness.")}
 :fixtures [parcel holder] :aliases {kim.id #("kim") aled.id #("aled") luka.id #("luka") street.id #("mirror turn")}
 :answers {"claim" claim-answer "access" access-answer "parcel" parcel-answer} :village village))
(setv entry-room street.id anchor-facts #("mirror-turn" "basin-edge-locker" "basin-edge-locker-number-rail" "kim-ross" "aled-pond" "luka-pond")
 walkthroughs {"finish-witness" #("ask kim about the claim" "ask aled about the parcel" "check the number with kim" "ask aled to call luka" "choose the witness check with kim" "finish the witness claim with kim") "finish-wait" #("ask kim about the claim" "ask aled about the parcel" "check the number with kim" "choose to wait with kim" "finish the waiting claim with kim")})
(setv optional-walkthroughs {"finish-wait" #("ask kim about the claim" "ask kim about access" "ask kim about the number" "ask aled about the parcel" "ask aled about the thread" "ask aled about the slip" "check the number with kim" "ask aled about the question" "ask kim about the window" "ask aled about memory" "ask aled about returning" "ask aled to call luka" "ask kim about the evidence" "ask kim about the match" "ask aled about the choice" "ask kim about the record" "ask aled about the next visit" "choose to wait with kim" "finish the waiting claim with kim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
