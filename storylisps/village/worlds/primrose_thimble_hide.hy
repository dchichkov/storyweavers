"Thimble chooses whether to come out."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) thimble (v.fact "primrose-thimble") dian (v.fact "dian-webb") ella (v.fact "ella-webb") home (v.fact "primrose-25-violet-row") road (v.one home.id "street") bowl (v.fact "primrose-thimble-hay-bowl") pen "thimble-visit-pen" hide "thimble-visit-hide" tunnel "thimble-visit-tunnel" feed "thimble-visit-feed" cloth "thimble-visit-cloth" wait-note "thimble-wait-note" play-note "thimble-play-note")
(assert (= "guinea" (get thimble.fields "species")))
(assert (= dian.id (thimble.one "owner")))
(assert (= home.id (thimble.one "home")))
(assert (= dian.id (bowl.one "owner")))
(assert (= home.id (bowl.one "kept-at")))
(assert (bowl.allowed? "shift" dian.id))
(assert (not (bowl.allowed? "take" ella.id)))
(assert (= "family" (get home.fields "access")))
(assert (in ella.id (home.targets "residents")))
(defn thimble-answer [w] (cond (= (.get w.positions thimble.id) feed) "Thimble is at the hay bowl in Dian's closed visit pen." (= (.get w.positions thimble.id) tunnel) "Thimble is in the short tunnel in Dian's closed visit pen." (= (.get w.positions thimble.id) hide) "Thimble is in the sheltered hiding place in Dian's closed visit pen." True "Thimble is at home with Dian before the visit pen is ready."))
(defn response-answer [w] (cond (in "check-response" w.story) "At the quiet first offer, Thimble came to the bowl, ate a little, and returned to the hiding place." (in "offer-hay" w.story) "Thimble has come to the bowl after the quiet offer; the group has not yet checked what happens afterward." True "The group has not yet made the quiet offer."))
(defn plan-answer [w] (cond (in "finish-play" w.story) "Thimble chose the short tunnel and can return to the shelter; Dian stays nearby." (in "finish-wait" w.story) "Thimble stays in the shelter while Dian gives the visit more quiet time." (in "choose-play" w.story) "The tunnel is offered; Dian has not yet checked Thimble's response." (in "choose-wait" w.story) "Dian chose more quiet time; the final check is still to come." True "Dian has not yet chosen a plan after the first response."))
(setv story-type (connected-story "Thimble Has Time" road.id
 "Dian is preparing a quiet visit for Thimble, a shy guinea pig, while Ella would like to see the little animal explore. Dian brings Thimble to an closed pen on the front path at 25 Violet Row. The family home stays private, and Dian will decide what to offer after watching Thimble's response."
 "Help Dian make a quiet first offer and choose what Thimble can do next."
 {"finish-play" #("finish-play" "Thimble enters the short tunnel and can return to the sheltered place.") "finish-wait" #("finish-wait" "Thimble stays in the sheltered place while Dian gives it more time.")}
 #(
 (Beat "ask-dian" "ask-dian" dian.id
 "Dian explains that Thimble is her guinea pig and can be shy with a visitor. ‘Ella would like to watch it explore, but we do not have to make it perform,’ she says. She has brought an closed pen to the front path so the family home can remain private. The pen has a sheltered place, room for the hay bowl, and a clear place for a small tunnel if Thimble is ready."
 "Dian offers a quiet closed visit and will watch Thimble before choosing an activity." :pattern "ask ?thing about thimble" :reveal #(#(pen road.id)))
 (Beat "ask-ella" "ask-ella" ella.id
 "Ella says she hopes to see Thimble use its tunnel. Dian asks her to stay low and still while they get the pen ready. ‘You can watch from here, and you can tell me what you see,’ Dian says. ‘Please leave the bowl and Thimble to me unless I ask.’ Ella agrees. She does not take the hay bowl, which belongs to Dian and is kept at the family home."
 "Ella will watch and describe Thimble's behavior while Dian handles its bowl." :after #("ask-dian") :pattern "ask ?thing about the visit")
 (Beat "prepare-pen" "prepare-pen" dian.id
 "Dian checks the pen is closed all the way around and rests flat on the front path. She puts a covered hiding place inside and leaves an open route between it and the feeding place. Ella checks from her side that a person can pass the path without touching the pen. Dian says the pen is for this supervised visit; the door to the family home remains closed."
 "The closed pen has a sheltered place and a clear route to the feeding place." :after #("ask-ella") :pattern "prepare the pen with ?thing" :reveal #(#(hide pen) #(feed pen)))
 (Beat "bring-thimble" "bring-thimble" dian.id
 "Dian brings Thimble from the family home in its sheltered carrier and places it at the hiding place inside the pen. She lets it move out of the carrier at its own pace. Ella sees gray and tan fur at the opening, then Thimble goes into the shelter. Dian does not reach in after it. ‘A hiding place is useful only if it can stay there,’ she says."
 "Thimble is in the sheltered place inside the closed pen." :after #("prepare-pen") :pattern "bring thimble with ?thing" :reveal #(#(thimble.id hide)))
 (Beat "bring-bowl" "bring-bowl" dian.id
 "Dian brings Thimble's own small clay hay bowl from its feeding place at home. She is its owner and may move it. She puts fresh hay in the bowl and sets it at the feeding place inside the pen, with a clear route from the shelter. Ella asks whether the bowl is a gift for the visit. ‘No,’ Dian says. ‘It goes home with Thimble afterward.’"
 "Dian places Thimble's own hay bowl inside the pen; it remains hers." :after #("bring-thimble") :pattern "bring the hay bowl with ?thing" :reveal #(#(bowl.id feed)))
 (Beat "offer-hay" "offer-hay" dian.id
 "Dian makes a small familiar rustle near the hay bowl and then moves her hand away. Ella keeps still rather than reaching into the hiding place. Thimble can see the bowl from the shelter and has a clear way back. Dian asks the visitor to give it a quiet moment. The offer does not require Thimble to approach a hand or leave the pen."
 "Dian offers hay without reaching into the sheltered place." :after #("bring-bowl") :pattern "offer the hay with ?thing" :reveal #(#(thimble.id feed)))
 (Beat "check-response" "check-response" ella.id
 "Ella watches from outside the pen. Thimble comes to the bowl, takes a little hay, and then goes back into the sheltered place. ‘It came out, ate, and went back,’ Ella says. Dian thanks her for describing the three things she saw rather than deciding why Thimble returned. They leave the bowl where it can still be reached and let the animal remain under cover."
 "Thimble ate a little hay and returned to the shelter." :after #("offer-hay") :pattern "check the response with ?thing" :reveal #(#(thimble.id hide)))
 (Beat "discuss-next" "discuss-next" dian.id
 "Dian considers the response with Ella. They can leave Thimble in the shelter with more quiet time, or set a short tunnel at the open side of the pen and let it choose whether to enter. The bowl and route to it stay available either way. ‘If it stays hidden, that is an answer too,’ Dian says. Ella agrees not to lift the shelter to make the visit more interesting."
 "Dian can offer a tunnel or leave more quiet time; Thimble keeps access to shelter and hay." :after #("check-response") :pattern "discuss the next choice with ?thing")
 (Beat "choose-wait" "choose-wait" dian.id
 "Dian chooses to give Thimble more quiet time. She leaves the tunnel out of the pen and places a light cloth beside the outside edge to make the sheltered end less busy, without covering the air or blocking the path to the bowl. Ella moves her chair back. Dian writes WAIT AND WATCH on a note so anyone joining the visit knows why the group is quiet."
 "The group gives Thimble more quiet time, with its bowl and shelter available." :after #("discuss-next") :group "choice" :pattern "choose quiet time with ?thing" :reveal #(#(cloth road.id) #(wait-note pen)))
 (Beat "finish-wait" "finish-wait" ella.id
 "Ella watches for another short time without reaching into the pen. Thimble stays in the sheltered place; its hay bowl remains at the feeding place and Dian stays beside the pen. ‘We did not see the tunnel today,’ Ella says. Dian agrees, and thanks her for leaving Thimble a choice. They will end the visit later with Dian carrying both Thimble and its bowl home; that return has not happened yet."
 "Thimble remains sheltered during the quiet visit, with its hay bowl available." :after #("choose-wait") :group "ending" :pattern "finish the quiet visit with ?thing")
 (Beat "choose-play" "choose-play" dian.id
 "Dian sets the short tunnel inside the pen with one end near the open space and the other facing the sheltered place. Neither end blocks the bowl or the shelter. She lets go of the tunnel and sits back. Ella says she will watch rather than call or push Thimble toward it. A small note says the tunnel is an offer, and the animal may leave it when it wants."
 "The short tunnel is available without blocking the shelter or the hay bowl." :after #("discuss-next") :group "choice" :pattern "offer the tunnel with ?thing" :reveal #(#(tunnel pen) #(play-note pen)))
 (Beat "finish-play" "finish-play" ella.id
 "Ella watches while Thimble comes out and enters the short tunnel on its own. Dian waits until it has room to turn; the way back to the shelter and the way to the hay bowl remain open. ‘It went in by itself,’ Ella says. They keep watching quietly rather than closing either end. Dian remains beside the pen and will carry Thimble and the bowl home after the visit."
 "Thimble enters the offered tunnel and can return to its shelter." :after #("choose-play") :group "ending" :pattern "finish the tunnel visit with ?thing" :reveal #(#(thimble.id tunnel)))
 (Beat "ask-home" "ask-home" dian.id
 (+ "Dian points to " (get home.fields "address") ". The house is for the family, not a public place to inspect. She has brought the pen to the front path and will bring out what is needed herself. Ella says the visitor can stay beside the pen without going indoors. Dian keeps the door closed and checks that the pen does not stop a neighbor from passing the path.")
 "The visit takes place outside; the family home remains closed." :after #("ask-dian") :pattern "ask ?thing about the home")
 (Beat "ask-bowl" "ask-bowl" dian.id
 "Dian shows Ella the small hay bowl before setting it in the pen. Its clay base makes a stable place for Thimble's hay. Ella asks whether she may move it to the other side for a better view. Dian says she will handle the bowl herself and place it where Thimble can reach it from the shelter. Ella agrees, and does not take or lend the bowl."
 "Dian controls the bowl and places it for Thimble's access." :after #("bring-thimble") :pattern "ask ?thing about the bowl")
 (Beat "ask-shelter" "ask-shelter" ella.id
 "Ella looks at the opening of the sheltered place. From outside the pen she can see whether Thimble comes out, but not every movement inside. Dian says that is all right: nobody needs to lift the shelter to prove the animal is still there. They can wait for it to choose the opening. The space between shelter and bowl stays clear of hands and play things."
 "The shelter stays in place and Ella watches its opening without lifting it." :after #("bring-thimble") :pattern "ask ?thing about the shelter")
 (Beat "ask-rustle" "ask-rustle" dian.id
 "Dian explains that the soft rustle is a familiar sound near Thimble's hay. It is an invitation to look, not a promise that Thimble will come out. Ella practices making the sound once away from the pen and then stops. Dian asks her to wait and watch rather than repeat it until the guinea pig moves. Their first offer will have a clear beginning and a quiet interval afterward."
 "The familiar rustle is one offer followed by quiet, not a demand to approach." :after #("bring-bowl") :pattern "ask ?thing about the rustle")
 (Beat "ask-observation" "ask-observation" ella.id
 "Ella repeats what happened: Thimble went from the shelter to the bowl, ate a little, then returned. She cannot tell from that alone whether it would enjoy a tunnel or prefer more rest. Dian agrees. The next choice should leave both the shelter and the bowl available, and any tunnel must be something Thimble can enter or ignore without a hand guiding it."
 "The first response does not establish what Thimble will choose next." :after #("check-response") :pattern "ask ?thing about the response")
 (Beat "ask-tunnel" "ask-tunnel" dian.id
 "Dian shows Ella the separate short tunnel. Both ends are open. Before offering it, she checks that it can fit in the pen without taking the route between the sheltered place and the hay bowl. Ella asks whether she can put Thimble at one end. Dian says no: she will set the tunnel down and let Thimble decide. If it stays hidden, they can simply leave the tunnel unused."
 "The tunnel can be offered without moving Thimble or blocking the bowl." :after #("discuss-next") :pattern "ask ?thing about the tunnel")
 (Beat "ask-quiet" "ask-quiet" ella.id
 "Ella tries sitting back where she can still see the pen opening. She notices that the path remains clear and that she does not need to lean over Thimble to watch. Dian says a quiet visit can still be a visit: both people can talk softly and pay attention without asking for another movement. Ella agrees that she can tell the difference between waiting and hiding the bowl."
 "Ella can watch quietly from outside the pen while keeping the route clear." :after #("discuss-next") :pattern "ask ?thing about waiting")
 ) :rooms [road.id home.id] :closed [home.id] :cast {dian.id road.id ella.id road.id} :props {thimble.id home.id bowl.id home.id pen None hide None tunnel None feed None cloth None wait-note None play-note None}
 :local {pen (Entity "feature" "closed visit pen" #("pen") "Dian's closed pen on the front path, with room for Thimble to choose a sheltered place.") hide (Entity "feature" "sheltered hiding place" #("shelter" "hiding place") "A covered place inside the pen that Thimble can enter and leave.") tunnel (Entity "feature" "short open tunnel" #("tunnel") "A small tunnel with both ends open, offered only after Dian chooses it.") feed (Entity "feature" "feeding place" #("feeding place") "A clear place inside the pen for Thimble's own hay bowl.") cloth (Entity "item" "light visit cloth" #("cloth") "A light cloth beside the outside of the sheltered end, leaving air and access clear.") wait-note (Entity "item" "quiet visit note" #("note") "WAIT AND WATCH: Thimble has shelter and hay available.") play-note (Entity "item" "tunnel visit note" #("note") "The tunnel is an offer; Thimble may return to the shelter.")}
 :fixtures [bowl.id pen hide tunnel feed cloth wait-note play-note] :open-holders {pen "in" hide "in" tunnel "in" feed "on"} :aliases {dian.id #("dian") ella.id #("ella") thimble.id #("thimble") bowl.id #("hay bowl")}
 :answers {"thimble" thimble-answer "response" response-answer "plan" plan-answer "where is the bowl" (fn [w] (at-item w bowl.id))} :village v))
(setv entry-room road.id anchor-facts #("primrose-thimble" "primrose-thimble-hay-bowl" "primrose-25-violet-row" "dian-webb" "ella-webb" "violet-row"))
(setv walkthroughs {"finish-wait" #("ask dian about thimble" "ask ella about the visit" "prepare the pen with dian" "bring thimble with dian" "bring the hay bowl with dian" "offer the hay with dian" "check the response with ella" "discuss the next choice with dian" "choose quiet time with dian" "finish the quiet visit with ella") "finish-play" #("ask dian about thimble" "ask ella about the visit" "prepare the pen with dian" "bring thimble with dian" "bring the hay bowl with dian" "offer the hay with dian" "check the response with ella" "discuss the next choice with dian" "offer the tunnel with dian" "finish the tunnel visit with ella")})
(setv optional-walkthroughs {"finish-play" #("ask dian about thimble" "ask dian about the home" "ask ella about the visit" "prepare the pen with dian" "bring thimble with dian" "ask dian about the bowl" "ask ella about the shelter" "bring the hay bowl with dian" "ask dian about the rustle" "offer the hay with dian" "check the response with ella" "ask ella about the response" "discuss the next choice with dian" "ask dian about the tunnel" "ask ella about waiting" "offer the tunnel with dian" "finish the tunnel visit with ella")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
