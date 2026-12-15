"The Wait Between Two Calls"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) room (village.fact "hazelcross-clock-room") huw (village.one room.id "stewards") stool (village.fact "hazelcross-clock-room-timing-stool") marker (village.fact "hazelcross-clock-room-timing-stool-location-marker") porch (village.fact "hazelcross-clock-room-queue-porch") lane (village.one room.id "street") pio (village.fact "pio-kish") rosa (village.fact "rosa-dale") message "pio-garden-message" card "clock-routine-card" peg "clock-practice-peg")
(assert (= "staff" (get room.fields "access") (get stool.fields "access")))
(assert (= room.id (stool.one "building") (porch.one "building")))
(assert (= stool.id (get (village.initial-placement marker.id) 0)))
(assert (room.allowed? "manage" huw.id))
(assert (marker.allowed? "shift" huw.id))
(assert (in huw.id (pio.targets "neighbor")))
(defn result-answer [w]
 (cond
  (in "finish-wait" w.story) "Pio heard Huw's second call from the porch. Huw kept the practice card."
  (in "finish-card" w.story) "Pio kept the practice card. He missed the second call while speaking with Rosa and asked Huw if the check was done."
  True "Huw and Pio have not chosen how Pio will use the wait."))
(defn time-answer [w] (if (in "practice" w.story) "Huw calls when the first check begins and again when it ends; the interval is a wait, not a measured number of minutes." "The two calls have not been practiced."))
(defn duty-answer [w] (cond (in "finish-wait" w.story) "Rosa took Pio’s garden message to the neighbor while Pio waited and heard Huw’s finish call." (in "finish-card" w.story) "Pio gave Rosa the message at the porch end, missed Huw’s finish call, and asked Huw before speaking." True "Pio still has a garden message for Rosa to take to the neighbor."))
(defn access-answer [w] "The Clock Room and Timing Stool are for staff; Huw does the check inside while Pio waits outside.")
(setv story-type
 (connected-story "The Wait Between Two Calls" porch.id
 "At the Queue Porch outside Hazelcross Clock Room, Huw is about to perform a timing check at the staff Timing Stool. His neighbor Pio needs to speak with him afterward. Pio also promised Rosa a garden message for a neighbor. Huw can call when he begins and when he is ready, but neither knows exactly how long this check will take."
 "Practice the two calls and choose how Pio will use the wait."
 {"finish-wait" #("finish-wait" "Pio waits at the porch until Huw calls again.") "finish-card" #("finish-card" "Pio misses the call while speaking with Rosa and checks with Huw when he returns.")}
 #((Beat "ask-huw" "ask-huw" huw.id
    "Huw meets his neighbor Pio at the Queue Porch. ‘I need to sit at the Timing Stool and check the clock inside,’ he says. ‘The Clock Room is for staff. I can call when I start and call again when I have finished, but I cannot promise how many minutes the check will take.’ Pio says he has a question to ask afterward and a garden message to give Rosa."
    "Huw will perform the staff timing check and make a start and finish call." :pattern "ask ?thing about the clock check")
   (Beat "ask-pio" "ask-pio" pio.id
    "Pio wants to speak with Huw after the check, not interrupt him in the room. ‘Rosa is taking my garden message to a neighbor. I can hand it to her here and wait for you, or take it to her at the porch end while you work,’ he says. Huw asks him to try hearing the calls before choosing. Neither plan assumes the first call means the work is complete."
    "Pio can give Rosa the message here or take it to her at the porch end." :pattern "ask ?thing about waiting" :after #("ask-huw") :reveal #(#(message pio.id)))
   (Beat "check-porch" "check-porch" huw.id
    "Huw points out a place on the public porch beside the path, where Pio can hear the room door without blocking it. The Timing Stool and its marker remain inside the staff room. Huw may move the marker when managing the room, but a visitor does not need to enter or handle it to hear a call. Pio checks that someone can pass."
    "Huw found a clear waiting place outside and retained the staff stool and marker." :pattern "check the porch with ?thing" :after #("ask-pio"))
   (Beat "practice" "practice" huw.id
    "Huw gives a practice start call from the door, waits while Pio points to the card's first mark, and then gives a finish call. Pio points to the second mark. ‘First means the check has begun; second means you are ready to speak,’ Pio says. Huw agrees. The practice shows the order of two calls, not the actual length of the clock check."
    "Huw and Pio practiced distinct start and finish calls without measuring the interval." :pattern "practice the calls with ?thing" :after #("check-porch") :reveal #(#(card porch.id) #(peg porch.id)))
   (Beat "test-near" "test-near" pio.id
    "Pio stands at the porch waiting place while Huw makes a quiet practice call from the door. Pio hears and raises a hand. A person coming through can pass beside him. He says waiting here would make the second call easy to notice, though he would spend the whole check at the porch. Huw asks him to test the other place too."
    "Pio heard the practice call at the clear porch waiting place." :pattern "test waiting here with ?thing" :after #("practice"))
   (Beat "test-card" "test-card" pio.id
    "Pio takes the practice card to the end of the porch and turns it so the two marks are visible. Huw gives another practice call from the door; Pio hears it and returns to the waiting place. The card can remind him which call comes first, but it cannot tell him when Huw has actually finished. Pio gives it back while they compare plans."
    "Pio heard a practice call from the porch end and returned with the card." :pattern "test the card with ?thing" :after #("test-near"))
   (Beat "ask-rosa" "ask-rosa" rosa.id
    "Rosa comes to the porch for Pio's garden message. ‘I can take it from you here, or meet you at the porch end if you want to explain the change,’ she says. Pio asks whether she can carry it to the neighbor afterward. Rosa agrees, and Huw points out that his finish call may come while Pio is speaking with her. They decide to compare the two handoffs."
    "Rosa agreed to carry Pio's message after either handoff." :pattern "ask ?thing about the garden message" :after #("test-card"))
   (Beat "compare" "compare" pio.id
    "Pio compares the plans. If Rosa collects the garden message here, she carries it to the neighbor while Pio waits for Huw. If Pio takes it to Rosa at the porch end, he can explain the change himself, but may be busy speaking when Huw calls. Rosa agrees to take the message on either plan. Huw says the check may be short or long."
    "Pio compared giving Rosa the message here with taking it to her at the porch end." :pattern "compare the two waits with ?thing" :after #("ask-rosa"))
   (Beat "agree-calls" "agree-calls" huw.id
    "Huw repeats the arrangement: the first call says he is starting the check; the second says he has finished and is ready for Pio's question. Pio will not treat a passing sound or the practice card as the finish call. If he cannot hear the second call, he will ask Huw rather than guess that the check is done."
    "Huw and Pio agreed what each call means and how to ask when unsure." :pattern "agree the calls with ?thing" :after #("compare"))
   (Beat "choose-wait" "choose-wait" pio.id
    "You choose to wait at the porch. Pio gives Rosa the garden message here and asks her to carry it to the neighbor. Rosa accepts and leaves. Pio gives the practice card to Huw and takes the clear waiting place. Huw goes inside to the Timing Stool and gives the first call. Pio hears that the check has started and stays outside, leaving the doorway open."
    "Pio waited on the porch while Huw began the check inside." :pattern "choose the porch wait with ?thing" :after #("agree-calls") :group "plan" :reveal #(#(card huw.id) #(message rosa.id) #(rosa.id lane.id)))
   (Beat "finish-wait" "finish-wait" pio.id
    "After the check, Huw gives the second call and comes out from the staff room. Pio hears it at the porch and asks his question. Rosa carries the garden message to the neighbor. Huw keeps the practice card and explains that the two calls marked the beginning and end; they did not establish a fixed length for the next check."
    "Pio heard the finish call at the porch and spoke with Huw." :pattern "finish the porch wait with ?thing" :after #("choose-wait") :group "ending")
   (Beat "choose-card" "choose-card" pio.id
    "You choose the card practice. Huw gives Pio the card and goes inside to the Timing Stool. At the first call, Pio takes his garden message to Rosa at the porch end. He wants to explain the change himself before she carries it to the neighbor. He will return to the waiting place and check whether Huw has finished before asking his question."
    "Pio took his message to Rosa at the porch end while Huw began the check." :pattern "choose the card practice with ?thing" :after #("agree-calls") :group "plan" :reveal #(#(card pio.id)))
   (Beat "finish-card" "finish-card" pio.id
    "Pio gives Rosa the garden message and explains the change. While they speak, Huw gives the second call; Pio misses it. Rosa carries the message to the neighbor. Pio returns to the waiting place and asks whether Huw has finished. Huw confirms that he has, and Pio asks his question. Pio keeps the practice card; it did not tell him that the call had happened."
    "Pio gave Rosa the message, missed the finish call, and checked with Huw before asking his question." :pattern "finish the card practice with ?thing" :after #("choose-card") :group "ending" :reveal #(#(message rosa.id) #(rosa.id lane.id)))
   (Beat "ask-neighbor" "ask-neighbor" pio.id
    "Pio says he and Huw are neighbors, so he can ask his question another time if the clock check takes longer than expected. Huw says he would rather finish the check before answering than try to do both at once. Pio agrees. Knowing each other helps them make a plan, but it does not give Pio access to the staff room."
    "Pio and Huw agreed to speak after the check, even as neighbors." :pattern "ask ?thing about the question" :after #("ask-pio"))
   (Beat "ask-path" "ask-path" huw.id
    "Huw walks through the porch entrance while Pio stands at the proposed waiting place. Huw can pass without asking him to move. Pio shifts the practice card to the side so it will not cover the path. They agree to leave the doorway clear whether Pio waits there or goes to the porch end."
    "Huw and Pio checked a waiting place clear of the doorway." :pattern "ask ?thing about the doorway" :after #("check-porch"))
   (Beat "ask-first" "ask-first" pio.id
    "Pio points to the first mark on the card. Huw asks what it means. ‘You have started,’ Pio says. He does not move to the door or ask his question yet. Huw confirms that the first call marks the beginning of the staff check; the second is the invitation to speak afterward."
    "Pio identified the first call as the beginning, not the end, of the check." :pattern "ask ?thing about the first call" :after #("practice"))
   (Beat "ask-second" "ask-second" huw.id
    "Huw points to the second mark. He will call it only after finishing the timing check and putting the staff work down. Pio asks whether hearing it means the clock has been repaired. Huw says no: it means the check is finished and he is ready to speak. The result of the check is a separate question."
    "Huw distinguished finishing the check from claiming a repair." :pattern "ask ?thing about the second call" :after #("practice"))
   (Beat "ask-duration" "ask-duration" huw.id
    "You ask how many minutes to write between the marks. Huw leaves the space blank. The check might take a different length each time, and today's practice did not measure it. Pio agrees to listen for the second call rather than use an invented number. The blank space is part of an honest record of what they know."
    "Huw left the interval without a guessed number of minutes." :pattern "ask ?thing about the interval" :after #("practice"))
   (Beat "ask-near" "ask-near" pio.id
    "Pio stands at the clear porch place again. He can face the door and hear Huw's practice call without filling the entrance. Huw points out that a louder sound nearby might make a later call harder to hear. Pio agrees to ask if he is unsure instead of assuming that any sound means the check has finished."
    "Pio checked the porch place and will ask if another sound makes the call unclear." :pattern "ask ?thing about hearing here" :after #("test-near"))
   (Beat "ask-end" "ask-end" pio.id
    "Pio walks to the end of the porch with the card and looks back toward Huw's door. He can return to the agreed waiting place without crossing the doorway. Huw makes one practice call and Pio hears it from there. They have not tested farther down Clock Lane, so the card plan remains within the porch."
    "Pio checked the porch end, not a place farther down Clock Lane." :pattern "ask ?thing about the porch end" :after #("test-card"))
   (Beat "ask-card" "ask-card" pio.id
    "Pio points to the two marks in order. He asks whether the second mark moves by itself when Huw finishes. Huw says no: the card is a reminder, and the actual call tells Pio what has happened. Pio can carry the card for practice, but must still listen and return when he hears the finish call."
    "Pio distinguished the practice card from the actual finish call." :pattern "ask ?thing what the card shows" :after #("test-card"))
   (Beat "ask-marker" "ask-marker" huw.id
    "Huw explains that the Timing Stool marker belongs inside the staff Clock Room. He can shift it while managing the room, but the outside card is a separate practice item. Pio will not take the marker to help him wait. Huw keeps the staff place ready for the actual check."
    "Huw kept the stool marker inside and used a separate outside card." :pattern "ask ?thing about the stool marker" :after #("test-card"))
   (Beat "ask-unclear" "ask-unclear" pio.id
    "Pio asks what to do if he hears a sound but cannot tell which call it was. Huw says he can wait for Huw to appear or ask from the porch without entering the staff room. They will not describe an uncertain sound as a completed check. The plan works whether Pio holds the practice card or leaves it with Huw."
    "Pio will ask rather than guess if a call is unclear." :pattern "ask ?thing about an unclear call" :after #("agree-calls"))
   (Beat "ask-work" "ask-work" huw.id
    "Huw describes the order of his own routine: enter the staff room, start the timing check at the stool, finish the check, and then come out to speak. Pio asks if he can put a question in the middle. Huw asks him to wait for the second call so the check has a clear beginning and end. Pio agrees."
    "Huw will complete the staff check before taking Pio's question." :pattern "ask ?thing about the work order" :after #("agree-calls"))
   (Beat "ask-choice" "ask-choice" pio.id
    "Pio names both plans: give Rosa the garden message here and wait, or take it to her at the porch end and explain it himself. Huw accepts either. Pio says he wants to speak after the check in both plans and asks the visitor to choose how he will spend the wait."
    "Pio and Huw accepted either wait with the same finish call." :pattern "ask ?thing which wait to choose" :after #("agree-calls"))
   (Beat "ask-stool" "ask-stool" huw.id
    "You ask to sit at the Timing Stool. Huw says the Clock Room and its stool are for staff. He can sit there while doing the check and tell Pio when the work is done, but he has not invited a visitor to use the stool or its marker. The two calls can be practiced at the public porch."
    "Huw retained the staff Timing Stool and practiced the calls outside." :pattern "ask ?thing about the timing stool" :after #("ask-huw")))
 :rooms [porch.id lane.id room.id stool.id] :cast {huw.id porch.id pio.id porch.id rosa.id porch.id}
 :props {marker.id None card None peg None message None}
 :local {message (Entity "feature" "Pio’s garden message" #("message") "A message Rosa will carry to a neighbor.") card (Entity "feature" "the two-call practice card" #("card") "Two marks show start and finish, without a duration.") peg (Entity "feature" "the practice peg" #("peg") "A small peg for pointing to the two calls.")}
 :fixtures [marker.id card peg message] :closed [room.id stool.id] :aliases {huw.id #("huw") pio.id #("pio") rosa.id #("rosa")}
 :answers {"how did pio wait" result-answer "what do the two calls mean" time-answer "who can use the timing stool" access-answer "who carried the garden message" duty-answer} :village village))
(setv entry-room porch.id anchor-facts #("hazelcross-clock-room" "hazelcross-clock-room-timing-stool" "hazelcross-clock-room-timing-stool-location-marker" "hazelcross-clock-room-queue-porch" "huw-lang" "pio-kish" "rosa-dale" "clock-lane")
 walkthroughs {"finish-wait" #("ask huw about the clock check" "ask pio about waiting" "check the porch with huw" "practice the calls with huw" "test waiting here with pio" "test the card with pio" "ask rosa about the garden message" "compare the two waits with pio" "agree the calls with huw" "choose the porch wait with pio" "finish the porch wait with pio") "finish-card" #("ask huw about the clock check" "ask pio about waiting" "check the porch with huw" "practice the calls with huw" "test waiting here with pio" "test the card with pio" "ask rosa about the garden message" "compare the two waits with pio" "agree the calls with huw" "choose the card practice with pio" "finish the card practice with pio")})
(setv optional-walkthroughs {"finish-wait" #("ask huw about the clock check" "ask huw about the timing stool" "ask pio about waiting" "ask pio about the question" "check the porch with huw" "ask huw about the doorway" "practice the calls with huw" "ask pio about the first call" "ask huw about the second call" "ask huw about the interval" "test waiting here with pio" "ask pio about hearing here" "test the card with pio" "ask pio about the porch end" "ask pio what the card shows" "ask huw about the stool marker" "ask rosa about the garden message" "compare the two waits with pio" "agree the calls with huw" "ask pio about an unclear call" "ask huw about the work order" "ask pio which wait to choose" "choose the porch wait with pio" "finish the porch wait with pio")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
