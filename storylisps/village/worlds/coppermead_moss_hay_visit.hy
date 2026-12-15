"Moss's hay routine and a visit that can wait."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) moss (v.fact "coppermead-moss") ula (v.one moss.id "owner") basket (v.fact "coppermead-moss-hay-basket")
 home (v.one moss.id "home") green (v.one home.id "street") mat (v.fact "coppermead-31-bell-green-doormat")
 ren (v.fact "ren-tan") hall (v.fact "copper-notice-room") bench (v.fact "copper-notice-room-long-bench")
 brush (v.fact "copper-notice-room-long-bench-bench-brush") board (v.fact "copper-notice-room-pinboard") marker (v.fact "copper-notice-room-pinboard-location-marker")
 slate (v.fact "copper-notice-room-kit-booking-slate")
 note "moss-visit-note" tray "moss-visit-tray" clock "moss-visit-time" cloth "moss-visit-cloth" seat "moss-visit-seat")
(assert (= (get moss.fields "species") "rabbit"))
(assert (= (basket.one "owner") ula.id)) (assert (= (basket.one "used-with") moss.id))
(assert (basket.allowed? "shift" ula.id)) (assert (not (basket.allowed? "take" ren.id)))
(assert (= (v.initial-placement basket.id) #(home.id "shelf")))
(assert (= (mat.one "owner") home.id))
(assert (in ren.id (ula.targets "neighbor")))
(assert (= (get hall.fields "access") "public")) (assert (hall.allowed? "manage" ula.id))
(for [item [brush marker slate]] (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" ula.id)) (assert (not (item.allowed? "take" ren.id))))

(defn plan-answer [w]
 (cond (in "feed-then-meet" w.story) "Ula gives Moss hay first, then meets Ren at the notice-room bench after Moss has settled."
       (in "short-message" w.story) "Ren leaves a short message while Ula keeps Moss's usual feeding time; they speak later."
       (in "wait-at-bench" w.story) "Ren waits at the notice-room bench while Ula finishes the hay routine, then they meet."
       True "Ula has not yet chosen how to fit the visit around Moss's hay."))
(defn choice-answer [w]
 (cond (in "choose-feed" w.story) "Ula chose to finish Moss's hay first; the visit is arranged afterward."
       (in "choose-message" w.story) "Ula chose a short message now and a conversation later, keeping the feeding time."
       True "Ula has not chosen whether to feed first or receive a short message."))
(defn basket-answer [w]
 (if (or (in "offer-hay" w.story) (in "keep-feeding-time" w.story)) "Ula used Moss's own hay basket and returned it to its shelf; Ren did not take it." "The hay basket remains on its shelf until Ula brings it for the routine."))
(setv story-type
 (connected-story "Moss Eats Before the Visit" green.id
  (+ "Ren has come to " (get home.fields "address") " to ask Ula about a notice-room booking. It is also the time Ula usually gives Moss hay. From the doorway, the rabbit pauses at a sound on Bell Green and stays close to the familiar feeding place. Ula asks Ren to wait on the public path. ‘I can finish the hay first, or take a short message and speak later,’ she says. ‘I don't want to move Moss's basket just to make the visit quicker.’")
  "Help Ula choose a feeding-first plan or a short message, then arrange the visit without rushing Moss."
  {"feed-then-meet" #("hay-before-the-meeting" "Moss begins eating in the familiar place. Ula returns the basket to its shelf and meets Ren at the bench. The booking question can wait for the rabbit's routine to finish.")
   "short-message" #("one-message-and-a-later-talk" "Ren gives Ula the time he needs, then leaves the doorway clear. Ula keeps the feeding routine and they arrange the longer conversation later. Neither has to guess what was urgent.")
   "wait-at-bench" #("a-seat-while-moss-eats" "Ren sits at the notice-room bench with the short note. Ula comes after tending Moss, and they check the booking together. The waiting place is useful because they agreed who would come and when.")}
  #((Beat "ask-ula" "ask-about-moss" ula.id
     (+ "‘Moss is " (str (get moss.fields "age")) " and usually eats hay in the same place,’ Ula says. ‘A sudden visitor can make the rabbit pause, so I want to keep the basket and the feeding place familiar.’ Ren says the booking question matters but need not be answered this instant. Ula thanks him for saying so. She keeps the private doorway clear and asks you to help them choose what needs to happen first.")
     "Ula wants to preserve Moss's familiar feeding place; Ren's booking question can wait briefly." :pattern "ask ?thing about moss")
    (Beat "observe-moss" "observe-the-rabbit" moss.id
     (+ "Moss's " (moss.attribute "coat" "spring-morning") " coat is visible just inside the family doorway. The rabbit looks toward a sound on the street and stops at the edge of the feeding place. Ula waits without reaching in. When the sound passes, Moss returns to sniff the hay area. ‘That pause tells me not to bring an audience inside,’ Ula says. Ren remains on the public path and keeps his voice low.")
     "Moss pauses at street noise and returns to the familiar feeding area when it passes." :after #("ask-ula") :pattern "observe ?thing")
    (Beat "check-basket" "ask-about-hay-basket" ula.id
     (+ "Moss's " (basket.attribute "hue" "spring-morning") " hay basket belongs to Ula and is kept on a shelf at home. It is used with Moss. Ula may move it; Ren cannot take it. She shows him where it is kept without inviting him into the family home. ‘I'll bring it to the feeding place and put it back myself,’ she says. Ren agrees that helping with the visit does not mean handling Moss's equipment.")
     "Ula controls Moss's hay basket and will return it to its home shelf." :after #("observe-moss") :pattern "ask ?thing about the hay basket")
    (Beat "check-door" "check-doorway" mat.id
     "The doormat belongs at Ula's home. It stays on the floor, and the visitor remains outside. Ren steps to the side while Ula opens the door. The door and the route from the feeding area are clear when he stands there; a bag left on the mat would block the opening. Ren keeps his bag with him. Ula can bring the basket without asking Moss to pass a visitor or a pile of things."
     "Ren keeps the family doorway and doormat clear for Ula's hay routine." :after #("check-basket") :pattern "check the doorway by ?thing")
    (Beat "ask-visit" "ask-about-booking" ren.id
     (+ "Ren needs to know whether the public notice room at " (get hall.fields "address") " is free for a short meeting. Ula manages the room and can check its booking slate, but the question does not require an answer at this second. Ren can give her the requested time and leave, or wait at the room while she finishes the hay. He says he does not need to enter the home or see the rabbit eat.")
     "Ren needs a booking answer but can give a short message or wait outside the home." :after #("check-door") :pattern "ask ?thing about the booking")
    (Beat "choose-feed" "choose-hay-first" ula.id
     "Ula chooses to finish the hay routine before discussing the booking. Ren agrees to wait away from the doorway. ‘I'll tell you when I am ready, rather than make you guess whether to come back,’ Ula says. They leave the short-message plan aside for this visit. You can help Ren find a public waiting place while Ula remains responsible for Moss."
     "Ula chooses to tend Moss first and tell Ren when she is ready." :after #("ask-visit") :group "first-choice" :pattern "choose hay first with ?thing")
    (Beat "choose-message" "choose-short-message" ula.id
     "Ula asks for only the requested meeting time now. Ren tells her the time and writes it on a separate note so she can check the slate later. He does not ask her to stop the feeding routine to read the booking. Ula agrees to send him an answer after Moss has hay. The longer face-to-face visit waits; the early choice keeps the doorway and the routine quiet."
     "Ula accepts only the requested time now and will answer after the hay routine." :after #("ask-visit") :group "first-choice" :reveal #(#(note green.id)) :pattern "choose a short message with ?thing")
    (Beat "offer-hay" "offer-the-hay" ula.id
     "Ula brings Moss's basket from the shelf to the familiar feeding place inside. The visitor and Ren remain outside. Moss approaches after Ula sets the basket down and steps back. Ula checks that hay is within reach and lets the rabbit begin without picking Moss up. She returns the basket to its shelf after placing the hay. ‘Now I can talk,’ she says, keeping the quiet doorway clear."
     "Ula places hay in the familiar spot and returns Moss's basket to its shelf." :after #("choose-feed") :reveal #(#(basket.id home.id) #(moss.id home.id)) :pattern "offer the hay with ?thing")
    (Beat "read-slate" "ask-about-slate" ula.id
     (+ "At the public Copper Notice Room, Ula checks the " (slate.attribute "hue" "spring-morning") " booking slate on its hook. It belongs to the room and stays available for the next booking. Ren waits for her answer rather than moving the slate. Ula finds the requested time and writes it on a separate note. She does not need to lend Moss's basket or admit a visitor to her home to check a hall booking.")
     "Ula checks the hall's own booking slate and writes a separate note for Ren." :after #("offer-hay") :reveal #(#(note hall.id) #(ula.id hall.id)) :pattern "ask ?thing about the slate")
    (Beat "check-bench" "check-bench-brush" brush.id
     "The long bench's brush belongs to the hall and stays on its shelf. Ula clears one seat herself, returns the brush, and leaves space for another visitor. Ren sits at the side while she reads the note. ‘I can wait here without making the doorway at your house busy,’ he says. Ula agrees that a named waiting place helps only if she also tells him when she will come."
     "Ula makes a public waiting seat and returns the hall brush to its shelf." :after #("read-slate") :reveal #(#(seat bench.id)) :pattern "check the bench by ?thing")
    (Beat "check-board" "check-public-board" marker.id
     "The pinboard marker belongs to the notice room and remains on its shelf. Ula points to a clear place for a separate booking note; the marker does not itself promise a time. Ren reads the requested time and asks her to say whether it is confirmed. Ula checks her note before answering. They agree not to post a question as if the room had already been booked."
     "The public board can hold a separate note, but a requested time is not yet a confirmed booking." :after #("read-slate") :pattern "check the board by ?thing")
    (Beat "compare-wait" "compare-waiting-places" ren.id
     "Ren compares the public bench with waiting at Ula's door. At the bench he can sit and read the note without making the family entrance busy. At the door he would be nearby, but Moss may hear each arrival. Ula says she can come to the bench after the hay is in place. Ren agrees to wait there only after they name the meeting time, so neither expects the other to appear without a plan."
     "The public bench offers a separate waiting place once Ula and Ren agree a meeting time." :after #("read-slate") :pattern "compare waiting places with ?thing")
    (Beat "write-message" "write-the-time" ren.id
     "Ren writes only the time he wants to request on the separate note. Ula reads it from the doorway and repeats it. ‘That is the request, not the answer,’ she says. Ren agrees to wait for confirmation later. He moves away from the mat so Ula can bring hay without passing him, and says he will check for her answer at the notice room."
     "Ren gives a single requested time and leaves the booking unconfirmed until Ula checks." :after #("choose-message") :reveal #(#(note green.id)) :pattern "write the requested time with ?thing")
    (Beat "keep-feeding-time" "keep-the-hay-time" ula.id
     "Ula brings Moss's own basket to the familiar feeding place and sets out hay. Moss approaches after the street is quiet. Ren does not enter or take the basket. Ula returns it to its shelf and keeps the message in her pocket for the later booking check. The note does not interrupt the food routine or pretend the room is already booked."
     "Ula keeps Moss's hay time and returns the basket before answering Ren." :after #("write-message") :reveal #(#(basket.id home.id) #(note ula.id)) :pattern "keep the hay time with ?thing")
    (Beat "discuss-meeting" "discuss-the-meeting" ula.id
     "With Moss eating and the slate checked, Ula asks Ren whether he would rather talk now at the bench or wait there for the agreed time. Ren says either works, provided the answer is stated clearly. They check that the home doorway is no longer part of the meeting place and that a visitor can still use the notice-room bench. Ula keeps the original slate on its hook and offers Ren only the separate note."
     "Ula and Ren can meet now or use a named bench wait after the feeding routine." :after #("read-slate") :pattern "discuss the meeting with ?thing")
    (Beat "feed-then-meet" "meet-after-hay" ula.id
     "Ula meets Ren at the notice-room bench after setting out Moss's hay. She gives the booking answer from her separate note and points to the time she checked. Ren repeats it so they can correct a mistake before he leaves. The slate stays on its hook, the bench brush is back on its shelf, and no one needed to handle Moss's basket except Ula."
     "Ula gives Ren the checked booking answer at the bench after feeding Moss." :after #("discuss-meeting" "check-bench") :group "result" :reveal #(#(ula.id bench.id) #(ren.id bench.id) #(note ren.id)) :pattern "meet after hay with ?thing")
    (Beat "wait-at-bench" "wait-at-the-bench" ren.id
     "Ren sits at the notice-room bench for the agreed short wait. Ula joins him after Moss has hay and checks the separate note against the booking slate. She gives him a clear answer rather than leaving the requested time as a promise. A visitor can still use the other end of the bench, and the hall brush remains on its shelf. Ren thanks Ula for naming when and where she would meet him."
     "Ren waits at the public bench and Ula confirms the booking after Moss's routine." :after #("discuss-meeting" "compare-wait" "check-bench") :group "result" :reveal #(#(ula.id bench.id) #(ren.id bench.id) #(note ren.id)) :pattern "wait at the bench with ?thing")
    (Beat "short-message" "finish-the-message" ren.id
     "Ren leaves the short request with Ula and steps away from the doorway. Ula finishes giving Moss hay and returns the basket to its shelf. She will check the hall slate and tell Ren the answer later; the note in her pocket is still only a request. Moss stays in the familiar feeding place, and Ren has not entered the home or handled the rabbit's equipment."
     "Ula keeps the hay routine and a separate unconfirmed request for a later conversation." :after #("keep-feeding-time") :group "result" :reveal #(#(moss.id home.id) #(ula.id home.id) #(ren.id green.id) #(basket.id home.id) #(note ula.id)) :pattern "finish the message with ?thing"))
  :rooms [green.id home.id hall.id bench.id board.id] :closed [home.id] :cast {ula.id green.id moss.id green.id ren.id green.id}
  :props {basket.id None mat.id green.id brush.id None marker.id None slate.id None note None tray None clock None cloth None seat None}
  :local {note (Entity "item" "the booking note" #("note") "A separate note distinguishes a request from a checked answer.") tray (Entity "feature" "the hay tray" #("tray") "A clear place for the hay inside the home.") clock (Entity "feature" "the meeting time" #("time") "A named time for Ula and Ren to meet.") cloth (Entity "feature" "the quiet cloth" #("cloth") "A soft cloth kept away from the doorway.") seat (Entity "feature" "the bench waiting place" #("seat") "A clear place to wait at the public bench.")}
  :fixtures [basket.id mat.id brush.id marker.id slate.id note]
  :aliases {ula.id #("ula") moss.id #("moss") ren.id #("ren") basket.id #("hay basket") mat.id #("doormat") brush.id #("bench brush") marker.id #("pinboard marker") slate.id #("booking slate")}
  :answers {"what is the visit plan" plan-answer "what did ula choose first" choice-answer "what happened to the hay basket" basket-answer "where is moss's hay basket" (fn [w] (at-item w basket.id)) "where is the booking note" (fn [w] (at-item w note))}
  :village v))
(setv entry-room green.id anchor-facts #("coppermead-moss" "coppermead-moss-hay-basket" "ula-dunn" "coppermead-31-bell-green-doormat" "ren-tan" "copper-notice-room" "copper-notice-room-long-bench-bench-brush" "copper-notice-room-pinboard-location-marker" "copper-notice-room-kit-booking-slate"))
(setv walkthroughs {"feed-then-meet" #("Ask Ula Dunn about moss." "Observe Moss." "Ask Ula Dunn about the hay basket." "Check the doorway by 31 Bell Green doormat." "Ask Ren Tan about the booking." "Choose hay first with Ula Dunn." "Offer the hay with Ula Dunn." "Ask Ula Dunn about the slate." "Go to Copper Notice Room." "Discuss the meeting with Ula Dunn." "Go to Long Bench." "Check the bench by Long Bench bench brush." "Go to Copper Notice Room." "Meet after hay with Ula Dunn.")
 "short-message" #("Ask Ula Dunn about moss." "Observe Moss." "Ask Ula Dunn about the hay basket." "Check the doorway by 31 Bell Green doormat." "Ask Ren Tan about the booking." "Choose a short message with Ula Dunn." "Write the requested time with Ren Tan." "Keep the hay time with Ula Dunn." "Finish the message with Ren Tan.")
 "wait-at-bench" #("Ask Ula Dunn about moss." "Observe Moss." "Ask Ula Dunn about the hay basket." "Check the doorway by 31 Bell Green doormat." "Ask Ren Tan about the booking." "Choose hay first with Ula Dunn." "Offer the hay with Ula Dunn." "Ask Ula Dunn about the slate." "Go to Copper Notice Room." "Discuss the meeting with Ula Dunn." "Go to Bell Green." "Compare waiting places with Ren Tan." "Go to Copper Notice Room." "Go to Long Bench." "Check the bench by Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Wait at the bench with Ren Tan.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
