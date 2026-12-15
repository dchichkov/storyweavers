"A place in line without a demand to stand."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) queue (village.fact "gravel-bus-shelter-queue-line")
      marker (village.fact "gravel-bus-shelter-queue-line-location-marker") shelter (village.fact "gravel-bus-shelter")
      bina (village.fact "bina-gray") ned (village.fact "ned-lloyd") lia (village.fact "lia-kent")
      street (village.one shelter.id "street") card "queue-place-card" bench "queue-wait-bench" sign "queue-wait-note")
(assert (= (get shelter.fields "access") "public"))
(assert (= (get queue.fields "access") "public"))
(assert (= (queue.one "building") shelter.id))
(assert (= (marker.one "owner") shelter.id))
(assert (marker.allowed? "shift" bina.id))
(assert (shelter.allowed? "manage" bina.id))
(setv entry-room street.id anchor-facts #("gravel-bus-shelter-queue-line" "gravel-bus-shelter-queue-line-location-marker" "gravel-bus-shelter" "bina-gray" "ned-lloyd" "lia-kent" "gravel-cross"))
(defn outcome [w]
 (cond (in "seat-finished" w.story) "Ned waits on the bench; Lia keeps his place and will call him when the line moves."
       (in "line-finished" w.story) "Ned waits at the line with a planned pause; Bina keeps the bench available if he wants it."
       True "Ned has not yet chosen how to wait."))
(defn place-answer [w] (if (in "tested-space" w.story) "The public queue line leaves space for the shelter entrance when people wait to one side." "The queue space has not yet been checked."))
(setv story-type
 (connected-story "A Place That Waits" street.id
  "At Gravel Bus Shelter, Ned wants to wait for the next bus without losing his place. He can stand for a little while, but does not want to spend the whole wait on his feet. Lia is also waiting; Bina looks after the shelter. Together they can try a way to keep a place while sitting, or make a shorter standing wait with a clear option to rest."
  "Check the waiting space, ask Ned what he wants, and make a plan the other people in line can understand."
  {"seat-finished" #("bench-place" "Ned sits while Lia keeps his place.") "line-finished" #("standing-place" "Ned waits at the line with a planned pause.")}
  #((Beat "heard" "ask-wait" ned.id
      "Ned points to the shelter. ‘I would like to catch the next bus, but I don't know how long the wait will be. I can stand for a bit; I would rather not promise to stand until it comes.’ Lia says she can keep a place if he chooses to sit. Bina invites everyone to look at the public queue line before making a promise about where to wait."
      "Ned can stand briefly but wants a way to rest without losing his place." :pattern "ask ?thing about waiting")
    (Beat "move" "accept-invite" bina.id
      "Bina leads the group into the public shelter and points out the Queue Line. Its location marker belongs to the shelter. Bina can shift it if the actual space needs a change; nobody moves it just to make the plan easier. Ned and Lia come in with you. Bina brings a small card and a loose bench from the shelter for testing where each can go."
      "Bina brought the group to the public queue line and kept its marker in place." :after #("heard") :reveal #(#(bina.id queue.id) #(ned.id queue.id) #(lia.id queue.id) #(bench queue.id) #(card queue.id)) :pattern "accept the invitation from ?thing")
    (Beat "tested-space" "test-space" queue.id
      "Lia stands at the line while Bina walks through the entrance carrying an imaginary bag. There is room when Lia stays to one side. Ned sits on the loose bench and can see Lia from there, though he cannot see the end of the street as well. Bina leaves the shelter's marker where it is and shifts only the loose bench until the doorway is clear."
      "The line and bench can be used without blocking the entrance." :after #("move") :pattern "test the space at ?thing")
    (Beat "ask-lia" "ask-lia" lia.id
      "Lia says she can hold Ned's place if he sits, but wants him to know she might have to speak to a new arrival. ‘I can say you are waiting on the bench, if you want me to.’ Ned asks her to use his name only if necessary. Lia agrees to point him out and explain the order without telling anyone why he wants to sit."
      "Lia can keep Ned's place without explaining his reason for sitting." :after #("tested-space") :pattern "ask ?thing about keeping a place")
    (Beat "ask-ned" "ask-ned" ned.id
      "Ned tries standing at the line, then sits. ‘I can do either for a short time. If I sit, I need a call before everyone starts moving. If I stand, I want to know I can change my mind without losing my place.’ Bina agrees to keep the bench available. Lia will tell a new arrival what the group agreed."
      "Ned wants either a clear call from the bench or an option to sit later." :after #("ask-lia") :pattern "ask ?thing what would work")
    (Beat "ask-marker" "ask-marker" bina.id
      "Bina points to the shelter marker. It belongs to the shelter and marks this public queue place. She can move it if she decides it is needed, but the group is testing the loose bench first. Ned asks whether the marker holds a person’s place. “No,” Bina says. “People have to agree to do that. A marker tells us where the line is.”"
      "Bina kept the shelter marker in place and distinguished a location from a held turn." :after #("ask-ned") :pattern "ask ?thing about the marker")
    (Beat "ask-arrival" "ask-arrival" lia.id
      "Lia practices explaining the order to Bina as though Bina has just arrived. “One person is waiting on the bench; I am keeping his place.” Bina asks what if she cannot see the person. Lia points to Ned and says she will tell him when the line moves. Ned confirms that she may point him out without explaining his reason for sitting."
      "Lia can explain the order without disclosing why Ned sits." :after #("ask-ned") :pattern "ask ?thing about a new arrival")
    (Beat "ask-view" "ask-view" ned.id
      "Ned tries the view from the bench. He can see the people in line but not as much of the street as he can from the entrance. “I like seeing the bus approach,” he says. “I also like having a seat.” Bina does not decide which matters more. She asks him to weigh the two after the group has checked the call."
      "Ned values both a street view and the chance to sit." :after #("ask-ned") :pattern "ask ?thing about seeing the road")
    (Beat "ask-call" "ask-call" lia.id
      "Lia offers a spoken call rather than touching Ned or waving from across the shelter. He says his name and “the line is moving” would be clear. She asks if he wants a hand standing. “I will ask if I need one,” Ned says. Lia agrees to leave him time and to ask before helping physically."
      "Lia will call clearly and wait for Ned to request physical help." :after #("ask-ned") :pattern "ask ?thing how to call")
    (Beat "ask-stand" "ask-stand" ned.id
      "Ned says he can stand briefly but cannot predict the wait. If he chooses the line now, he wants to be able to sit later without explaining himself to each new person. Bina says she can speak to the line when needed. Ned appreciates the offer but wants her to confirm she is free to stay before relying on it."
      "Ned can stand briefly and wants a named person to keep his place if he pauses." :after #("ask-ned") :pattern "ask ?thing about standing")
    (Beat "ask-time" "ask-time" bina.id
      "Bina checks the information available at the shelter. The next bus is expected, but no one can promise the exact waiting time. She refuses to tell Ned he will only need to stand for a minute. Lia says the plan should work if the bus is late as well as if it arrives quickly. They keep the bench available until Ned decides."
      "The group cannot promise the length of the bus wait." :after #("ask-ned") :pattern "ask ?thing about the bus")
    (Beat "ask-bench" "ask-bench" bina.id
      "Bina checks that the loose bench is steady and clear of the door before Ned tries it. He sits and rises without anyone pulling him. “A moment to get my feet under me is enough,” he says. Bina leaves the bench where he can reach it from the line and where a person entering the shelter can pass."
      "The bench was checked for a clear approach and a steady seat." :after #("ask-ned") :pattern "ask ?thing about the bench")
    (Beat "ask-privacy" "ask-privacy" ned.id
      "Ned says he does not mind someone knowing that his place is held. He does mind having a stranger told why he needs to sit. Lia offers the simple explanation “he was here before me and is waiting over there.” Ned agrees to that wording. Bina says the group can ask again if a different situation comes up."
      "Ned agreed to an explanation of order without personal details." :after #("ask-ned") :pattern "ask ?thing what to tell others")
    (Beat "ask-change" "ask-change" lia.id
      "Lia says she will tell Ned before leaving the line, not simply walk away with his place. Bina offers to take over if she is still at the shelter. They practice a handoff: Lia names Ned’s place, Bina repeats it, and Ned hears who will call him. The agreement belongs to people who can answer, not to an empty card."
      "Lia will hand the place to another willing person before leaving." :after #("ask-ned") :pattern "ask ?thing if the plan changes")
    (Beat "ask-order" "ask-order" bina.id
      "Bina shows the practice card and explains that it is a reminder, not a ticket or an official claim. Another person may not know what it means if left by itself. Ned suggests using it only while practicing, then having Lia or Bina speak to anyone who arrives. Bina agrees to put it away once the group has a person responsible."
      "The card is a practice reminder, not an unattended reservation." :after #("ask-ned") :pattern "ask ?thing about the card")
    (Beat "choice" "ask-choice" bina.id
      "Bina describes both plans. Ned can sit now while Lia holds the place and calls him when the line moves. Or Ned can wait at the line and take a pause on the bench when he asks; Bina will tell the next person he keeps his place. Sitting now costs him the view down the street. Standing now uses some of his energy before the bus arrives."
      "The group understands the trade between a seat and a view from the line." :after #("ask-ned") :pattern "ask ?thing about the two plans")
    (Beat "seat-choice" "choose-seat" ned.id
      "Ned chooses the bench now. Lia takes the place beside the line that Ned would have used. Bina writes ‘place held’ on a small card for the practice, then asks Lia not to leave it as an unattended reservation. Lia holds it while Ned checks whether he can hear her from the seat."
      "Ned chose to sit; Lia will actively hold his place." :after #("choice") :group "wait" :reveal #(#(card lia.id)) :pattern "choose the bench with ?thing")
    (Beat "call-test" "test-call" lia.id
      "Lia says, ‘Ned, the line is moving,’ in a normal voice. Ned hears her and stands at his own pace. Bina acts as a new arrival and waits while he returns to the place Lia kept. ‘I don't need you to pull me up,’ Ned says. Lia agrees to call early enough for him to stand without rushing."
      "Lia practiced calling early, and Ned returned to his held place." :after #("seat-choice") :pattern "test the call with ?thing")
    (Beat "seat-finished" "begin-seat" ned.id
      "Ned sits again. Lia keeps the place and tells the next arrival that someone is waiting on the bench. Bina puts the practice card away; Lia's actual agreement, not an unattended card, holds the place. Ned cannot see as far down the street, but he can rest and hear Lia. He thanks her for asking before explaining anything about him."
      "Ned rests on the bench while Lia actively holds his place." :after #("call-test") :reveal #(#(card bina.id) #(ned.id bench)) :pattern "begin the seated wait with ?thing")
    (Beat "line-choice" "choose-line" ned.id
      "Ned chooses to stand for now so he can watch the street. Bina puts the loose bench within easy reach and agrees to tell the next person that Ned keeps his place if he asks for a pause. Lia practices stepping aside so Ned can reach the seat without crossing in front of someone entering."
      "Ned chose the line; Bina will preserve his place during a pause." :after #("choice") :group "wait" :pattern "choose the line with ?thing")
    (Beat "pause-test" "test-pause" bina.id
      "Ned says, ‘A moment on the bench, please.’ Bina tells Lia he will return to his place. Ned walks over, sits briefly, and comes back when ready. The practice shows that the others must remember the agreement while he is away; the line itself cannot do that for them. Bina repeats his place to Lia before they reset."
      "Bina and Lia practiced keeping Ned's place during a pause." :after #("line-choice") :pattern "test the pause with ?thing")
    (Beat "line-finished" "begin-line" ned.id
      "Ned stands at the line and watches the street. The bench remains nearby and Bina knows to keep his place if he asks to sit. He has chosen the view now, knowing that standing uses energy. Lia keeps the entrance clear and asks a new arrival to leave room for Ned to reach the bench."
      "Ned waits at the line with a named agreement for a later pause." :after #("pause-test") :reveal #(#(sign bina.id)) :pattern "begin the standing wait with ?thing"))
  :rooms [street.id shelter.id queue.id] :cast {bina.id street.id ned.id street.id lia.id street.id}
  :props {card None bench None sign None}
  :local {card (Entity "item" "the practice place card" #("card") "A card for practicing the place agreement.") bench (Entity "feature" "the loose waiting bench" #("bench") "A seat that can be moved clear of the entrance.") sign (Entity "item" "the waiting note" #("note") "Bina's reminder of the agreement.")}
  :fixtures [card bench sign] :aliases {bina.id #("bina") ned.id #("ned") lia.id #("lia") queue.id #("queue" "line")}
  :answers {"how is ned waiting" outcome "what did the space test show" place-answer "where is the place card" (fn [w] (at-item w card)) "where is the waiting note" (fn [w] (at-item w sign))} :village village))
(setv walkthroughs {"seat-finished" #("ask ned about waiting" "accept the invitation from bina" "go to gravel bus shelter" "go to queue line" "test the space at queue" "ask lia about keeping a place" "ask ned what would work" "ask bina about the two plans" "choose the bench with ned" "test the call with lia" "begin the seated wait with ned")
 "line-finished" #("ask ned about waiting" "accept the invitation from bina" "go to gravel bus shelter" "go to queue line" "test the space at queue" "ask lia about keeping a place" "ask ned what would work" "ask bina about the two plans" "choose the line with ned" "test the pause with bina" "begin the standing wait with ned")})
(setv optional-walkthroughs {"seat-finished" #("ask ned about waiting" "accept the invitation from bina" "go to gravel bus shelter" "go to queue line" "test the space at queue" "ask lia about keeping a place" "ask ned what would work" "ask bina about the marker" "ask lia about a new arrival" "ask ned about seeing the road" "ask lia how to call" "ask ned about standing" "ask bina about the bus" "ask bina about the bench" "ask ned what to tell others" "ask lia if the plan changes" "ask bina about the card" "ask bina about the two plans" "choose the bench with ned" "test the call with lia" "begin the seated wait with ned")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
