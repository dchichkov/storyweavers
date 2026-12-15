"The Chair and the Call"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) lane (village.fact "northmere-lane") shop (village.fact "northmere-barber-shop") chair (village.fact "northmere-barber-shop-waiting-chair") aled (village.fact "aled-pond") irma (village.fact "irma-pond") kim (village.fact "kim-ross") holder "chair-turn-holder" card-one "chair-first-card" card-two "chair-call-card")
(assert (= lane.id (shop.one "street")))
(assert (= shop.id (chair.one "building")))
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get chair.fields "access")))
(assert (shop.allowed? "manage" aled.id))
(assert (= aled.id (irma.one "child")))
(assert (in kim.id (aled.targets "neighbor")))
(defn plan-answer [w] (cond (in "finish-chair" w.story) "Irma waits in the chair and Kim returns when Aled calls." (in "finish-call" w.story) "Kim waits in the chair while Irma steps outside and returns when Aled calls." True "The waiting plan is not yet settled."))
(defn place-answer [w] (cond (in "finish-chair" w.story) "Irma is in the waiting chair; Kim has gone outside with a return call agreed." (in "finish-call" w.story) "Kim is in the waiting chair; Irma has gone outside with a return call agreed." True "The waiting chair is available while the group talks about its use."))
(defn order-answer [w] (cond (in "choose-chair" w.story) "Irma's turn with Aled remains first, with Kim after her." (in "choose-call" w.story) "Irma's turn with Aled remains first, with Kim after her." True "Aled says Irma's appointment is first and Kim's is next."))
(setv story-type (connected-story "The Chair and the Call" lane.id
 "On Northmere Lane, Aled is opening the barber shop. Irma and Kim have come for separate visits. There is one waiting chair, and each has a reason to use it or step outside before the first call."
 "Find a waiting plan that keeps the appointment order clear."
 {"finish-chair" #("finish-chair" "Irma waits in the chair and Kim steps outside.") "finish-call" #("finish-call" "Kim waits in the chair while Irma steps outside.")}
 #(
 (Beat "ask-aled" "ask-aled" aled.id
 "Aled opens the public shop and welcomes Irma and Kim. ‘Irma is first, Kim is next,’ he says. ‘The waiting chair is inside, and I will call the first person when I am ready.’ Irma wants a moment to sit; Kim has brought a small task that could be done outside. Neither wants to lose a turn by leaving the chair. Aled asks you to help them agree who waits where and how the call will work."
 "Aled confirms Irma's appointment first and Kim's next." :pattern "ask ?thing about the visits")
 (Beat "visit-shop" "visit-shop" aled.id
 "Aled leads the group into the public shop. He points to the waiting chair and keeps the path to the door clear. ‘Sitting here is not the same thing as taking the next appointment,’ he says. ‘We can keep the order even if someone steps outside.’ Irma asks Kim to say what would make the wait useful. Kim says a clear call matters more than being first to the chair."
 "Aled opens the shop and separates the chair from the appointment order." :pattern "visit the shop with ?thing" :after #("ask-aled") :reveal #(#(aled.id shop.id) #(irma.id shop.id) #(kim.id shop.id) #(holder shop.id)))
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma says the chair would let her rest while Aled gets ready. She also has a reason to step outside for a moment: she wants to check that she left her gloves with her coat. ‘I can sit first or do that first,’ she says. ‘Please call me by name rather than asking for whoever is in the chair.’ Aled agrees that her appointment stays first whichever waiting place she chooses."
 "Irma would like to rest and may step outside; her appointment stays first." :pattern "ask ?thing about waiting" :after #("visit-shop"))
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim says they can check a note outside while Aled prepares. They can also sit for a moment if Irma wants to step out first. ‘I do not want the chair to look like a claim to her turn,’ Kim says. Irma replies that she is happy for Kim to sit if Aled knows where she has gone. They agree to test the call before choosing, so no one has to guess whether it can be heard."
 "Kim can sit or check a note outside, provided the order remains clear." :pattern "ask ?thing about their wait" :after #("ask-irma"))
 (Beat "test-call" "test-call" aled.id
 "Kim stands just outside the open door while Aled says Irma's name from the shop. Kim hears the name and repeats it. Irma asks what will happen if the door is shut or she goes farther away. ‘I will come to the door and look for you,’ Aled says. They agree that anyone who cannot hear will return to the door at the agreed time rather than assume silence means they have lost a place. Kim comes back inside."
 "The name can be heard just outside the open door; Aled will check at the door if needed." :pattern "test the call with ?thing" :after #("ask-kim"))
 (Beat "choose-chair" "choose-chair" irma.id
 "You suggest Irma take the chair while Kim checks the note outside. Irma sits, and Kim says they will stay close enough to hear Aled or return to the door. Aled puts a card in the holder: Irma first, Kim next. The card records the appointment order, not ownership of the chair. Kim knows that taking a short step away will not send them to the end of a new line."
 "Irma takes the chair; Kim steps outside with their second appointment kept." :pattern "offer the chair to ?thing" :after #("test-call") :group "choice" :reveal #(#(irma.id chair.id) #(kim.id lane.id) #(card-one holder)))
 (Beat "choose-call" "choose-call" kim.id
 "You suggest Kim use the chair while Irma checks her gloves outside. Kim sits after Irma agrees. Aled writes Irma first, Kim next on a card and adds that Irma is outside by the door. He will call her by name and come to the door if she does not answer. Irma repeats the plan before stepping outside. Kim has the chair for the wait, not the first appointment."
 "Kim takes the chair while Irma steps outside; Aled will call Irma first." :pattern "offer the seat to ?thing" :after #("test-call") :group "choice" :reveal #(#(kim.id chair.id) #(irma.id lane.id) #(card-two holder)))
 (Beat "finish-chair" "finish-chair" aled.id
 "Aled checks that Irma is comfortable in the waiting chair and sees Kim by the door with their note. The holder still shows Irma first and Kim next. ‘When I am ready I will call Irma, then let Kim know when the next turn is near,’ he says. Irma thanks Kim for making room. Kim says the card makes it easy to return without having to ask everyone to remember."
 "Irma waits in the chair, Kim is outside, and the appointment order is recorded." :pattern "finish the chair plan with ?thing" :after #("choose-chair") :group "ending")
 (Beat "finish-call" "finish-call" aled.id
 "Aled looks through the open door and sees Irma nearby with her gloves. Kim is sitting in the waiting chair. The card says Irma is first and outside; Kim is next. Aled practices the call once more, and Irma answers from the door. ‘The person in the chair is not automatically next,’ Kim says. Aled agrees, and Irma knows he will look for her before calling anyone else."
 "Kim waits in the chair; Aled will call Irma from outside for the first appointment." :pattern "finish the call plan with ?thing" :after #("choose-call") :group "ending")
 (Beat "ask-seat" "ask-seat" irma.id
 "Irma looks at the chair and asks whether she can sit before the plan is settled. Aled says she may; the others can still discuss where each person will wait. Irma chooses to remain standing for the moment so Kim can see it too. ‘I want a rest, but I can also check my gloves first,’ she says. Kim replies that a seat is useful to them as well, and neither has to make the choice without hearing the other."
 "Irma and Kim both have a reason to use the chair while waiting." :pattern "ask ?thing about the seat" :after #("ask-irma"))
 (Beat "ask-note" "ask-note" kim.id
 "Kim takes a folded note from their pocket. They want to check the time of another meeting, not leave the barber shop altogether. ‘I can read it inside or just outside,’ they say. Irma asks whether the note will take long. Kim says it needs only a short look and they can remain by the door. Aled says he will tell Kim when their own turn is near, even if the note has their attention."
 "Kim's note can be checked near the door without giving up their turn." :pattern "ask ?thing about the note" :after #("ask-kim"))
 (Beat "ask-gloves" "ask-gloves" irma.id
 "Irma remembers putting her gloves with her coat but wants to see them before sitting. She does not need to leave the lane to do that. ‘I can go out, check, and come straight back,’ she says. Kim offers to tell Aled where she has gone. Aled asks Irma to answer when he calls, or come to the door if she cannot hear. She repeats both parts and says that gives her room to make the short check."
 "Irma can check her gloves nearby and return to the door for her call." :pattern "ask ?thing about the gloves" :after #("ask-irma"))
 (Beat "ask-name" "ask-name" aled.id
 "Aled practices the words he will use: ‘Irma, I am ready for you.’ Kim says that is clearer than ‘next,’ because the person in the chair might otherwise think the call is for them. Irma asks Aled to look toward the door when he says it. He agrees. If he does not hear an answer he will look for Irma before inviting Kim, rather than silently changing the agreed order."
 "Aled will call Irma by name and look for her before calling Kim." :pattern "ask ?thing about the name" :after #("ask-kim"))
 (Beat "ask-return" "ask-return" kim.id
 "You ask Kim what they would do if they could not hear from outside. Kim points to the open door and says they would come back to it, rather than wait farther down the lane. Irma says she will do the same if she is the one outside. Aled agrees to check the doorway if his call gets no answer. They now have a way to meet even if the first call is missed."
 "Both visitors will return to the door if they cannot hear the call." :pattern "ask ?thing about returning" :after #("test-call"))
 (Beat "ask-change" "ask-change" irma.id
 "Irma asks what happens if she sits down and then wants to check the gloves after all. Kim says they can change places if Irma tells Aled first. Aled will change the card to say who is outside; the order of the visits stays the same. ‘The plan can change while we wait,’ Irma says. ‘It only needs to be clear to all three of us.’ Kim agrees and leaves the chair free until the group chooses."
 "The group can change waiting places by telling Aled and changing the card." :pattern "ask ?thing about changing places" :after #("test-call"))
 (Beat "ask-path" "ask-path" aled.id
 "Aled points out the path between the chair and the door. A person sitting should still be able to stand and reach him, and a person outside should not block the entrance. Kim tries standing to one side of the doorway and finds they can see Aled without being in the path. Irma asks to use that same place if she goes outside. Aled agrees to look there when he calls."
 "A clear path connects the chair, the door, and Aled's work area." :pattern "ask ?thing about the path" :after #("test-call"))
 (Beat "ask-order" "ask-order" aled.id
 "You ask Aled to repeat the appointment order. ‘Irma first, Kim next,’ he says. Kim asks whether that changes if they sit down. Aled says no. Irma asks whether it changes if she steps outside. Again he says no, as long as he knows where to call her. They agree to write the order where both can see it. The chair can then serve the person who needs it during the wait."
 "Aled confirms that using the chair does not change the appointment order." :pattern "ask ?thing about the order" :after #("visit-shop"))
 (Beat "ask-door" "ask-door" kim.id
 "Kim points to the door and suggests staying just outside rather than walking down the lane. Aled can see that spot when he comes to the door. Irma asks what to do if she needs to go farther. ‘Tell me before you go, and we can agree where to meet,’ Aled says. For the present plan everyone can stay close, and the path through the doorway remains clear for other visitors."
 "Anyone stepping out will remain near the door or make a new plan with Aled." :pattern "ask ?thing about the door" :after #("ask-kim"))
 (Beat "ask-card" "ask-card" aled.id
 "Aled shows the small holder by the waiting chair. A card can say who is first and who is next without putting either person's private business on display. Irma asks for her name and order only; she does not want details of her appointment written there. Aled agrees. Kim can read the card on returning, and Aled can change it when the first appointment has begun."
 "The holder can show the order without details of either appointment." :pattern "ask ?thing about the card" :after #("ask-kim"))
 (Beat "ask-hearing" "ask-hearing" irma.id
 "Irma asks whether a call from the work area will be clear at the door. Aled says they should test it rather than guess. Kim offers to stand outside for the test while Irma stays with Aled. The test will not start either appointment. Aled will say Irma's name, and Kim will repeat what they heard. If the test is not enough for a closed door or a longer distance, Aled will come to the door."
 "Kim offers to test the call outside without starting an appointment." :pattern "ask ?thing about hearing the call" :after #("ask-kim")))
 :rooms [lane.id shop.id chair.id] :cast {aled.id lane.id irma.id lane.id kim.id lane.id} :props {holder None card-one None card-two None}
 :local {holder (Entity "feature" "waiting plan holder" #("holder") "A holder for the order of the two visits.") card-one (Entity "item" "chair plan card" #("card") "Irma first, Kim next; Kim is near the door.") card-two (Entity "item" "call plan card" #("card") "Irma first and outside; Kim next and waiting in the chair.")}
 :fixtures [holder card-one card-two] :open-holders {holder "in"} :aliases {aled.id #("aled") irma.id #("irma") kim.id #("kim") chair.id #("chair")}
 :answers {"plan" plan-answer "chair" place-answer "order" order-answer} :village village))
(setv entry-room lane.id anchor-facts #("northmere-lane" "northmere-barber-shop" "northmere-barber-shop-waiting-chair" "aled-pond" "irma-pond" "kim-ross") walkthroughs {"finish-chair" #("ask aled about the visits" "visit the shop with aled" "go to northmere barber shop" "ask irma about waiting" "ask kim about their wait" "test the call with aled" "offer the chair to irma" "finish the chair plan with aled") "finish-call" #("ask aled about the visits" "visit the shop with aled" "go to northmere barber shop" "ask irma about waiting" "ask kim about their wait" "test the call with aled" "ask kim about returning" "ask irma about changing places" "ask aled about the path" "offer the seat to kim" "finish the call plan with aled")})
(setv optional-walkthroughs {"finish-call" #("ask aled about the visits" "visit the shop with aled" "go to northmere barber shop" "ask aled about the order" "ask irma about waiting" "ask irma about the seat" "ask irma about the gloves" "ask kim about their wait" "ask kim about the note" "ask aled about the name" "ask kim about the door" "ask aled about the card" "ask irma about hearing the call" "test the call with aled" "ask kim about returning" "ask irma about changing places" "ask aled about the path" "offer the seat to kim" "finish the call plan with aled")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
