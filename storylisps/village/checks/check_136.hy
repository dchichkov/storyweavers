"The Door That Stays Clear, a Maplefold visit for a bundle of spare towels."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      wind-marker (village.fact "elm-turn-shelter-wind-screen-location-marker")
      map-case (village.fact "elm-turn-shelter-map-case")
      map-marker (village.fact "elm-turn-shelter-map-case-location-marker")
      route (village.fact "elm-turn-shelter-kit-route-card")
      aid (village.fact "maple-first-aid-room")
      basin (village.fact "maple-first-aid-room-basin-shelf")
      slip (village.fact "maple-first-aid-room-basin-shelf-stock-slip")
      towel-peg (village.fact "maple-first-aid-room-towel-peg")
      towel-marker (village.fact "maple-first-aid-room-towel-peg-location-marker")
      step (village.fact "maple-first-aid-room-waiting-step")
      shelter (village.one route.id "kept-at")
      wind (village.one wind-marker.id "kept-at")
      lise (village.one shelter.id "stewards")
      sami (village.one aid.id "stewards")
      tao (village.one sami.id "child")
      erin (village.fact "erin-muir")
      elm (village.one shelter.id "street")
      maple (village.one aid.id "street")
      directions "tao-waiting-directions"
      bundle "maple-spare-towel-bundle"
      ledge "maple-side-ledge")

(assert (= "tao-park" tao.id))
(assert (in sami.id (aid.targets "workers")))
(assert (= aid.id (sami.one "works-at")))
(assert (in sami.id (erin.targets "neighbor")))
(assert (in maple.id (elm.targets "joins")))
(assert (and (shelter.allowed? "manage" lise.id) (aid.allowed? "manage" sami.id)))
(for [[room owner] [[map-case shelter] [wind shelter] [basin aid] [towel-peg aid] [step aid]]]
  (assert (= owner.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(assert (= "outside" (get step.fields "setting")))
(assert (in step.id (village.adjacent maple.id)))
(for [[thing owner room slot keeper] [[wind-marker shelter wind "shelf" lise] [map-marker shelter map-case "shelf" lise]
                                     [route shelter shelter "hook" lise] [slip aid basin "shelf" sami]
                                     [towel-marker aid towel-peg "shelf" sami]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" keeper.id)))
(assert (= 5 (get slip.fields "count")))

(defn wait-answer [world]
  (cond
    (= (.get world.positions directions) ledge)
      "Erin heard Sami at the side of the Waiting Step and collected the towels there. The directions mark where to stand."
    (= (.get world.positions directions) lise.id)
      "Erin waited behind the Wind Screen. Tao carried Sami's answer and the towels back to the shelter."
    True "Erin needs to hear from Sami. The doorway is still open."))

(setv DoorStaysClear
  (connected-story
    "The Door That Stays Clear" shelter.id
    "You are Tao Park. Erin needs two spare towels for a wet-weather class at Elm Turn Shelter. Sami is checking stock at the Maple First Aid Room. Erin wants to know soon whether she can take them, before her class comes back. She's tried waiting at his door before and ended up moving every time it opened."
    "Find a clear place for the reply and get the towels to Erin."
    {"answer-at-step" #("right-beside-the-step" "Erin takes the bundle under one arm. Someone else comes through the doorway without having to ask her to move.")
     "answer-at-shelter" #("word-back-through-the-wind" "Erin pulls the end of a towel out to see how wide it is. Lise turns toward the sound of the children coming up the path.")}
    #((Beat "checked-wind-screen" "ask-shelter-wait" lise.id
         "Lise points toward the Wind Screen marker. The little space behind it is out of the draft, and it leaves the shelter entrance open. She brings the route card from its hook so you can see where people usually stop on their way to Maple Drive."
         "Lise showed a sheltered waiting place that doesn't block the entrance."
         :reveal #(#(route.id lise.id)) :pattern "ask ?thing about a sheltered place to wait")
      (Beat "read-map-turn" "trace-waiting-route" map-marker.id
         "At the Map Case, Lise turns the marker toward the correct pocket. Her route card draws the turn onto Maple Drive in one plain line. You copy just that part onto a blank card so Erin can choose where to wait. Lise returns the original card and keeps the map case clear for the next reader."
         "Tao copied the Elm Turn to Maple Drive route. Lise returned the original route card to its hook."
         :after #("checked-wind-screen")
         :reveal #(#(directions "pack") #(route.id shelter.id)) :pattern "trace the turn by ?thing")
      (Beat "heard-erin" "ask-when-reply" erin.id
         "Erin puts two fingers on the copied turn. “I can hear Sami from the step if there's somewhere to stand out of the way. Or I'll stay here where Lise knows to look for me. Let me know before the class comes back. If the towels can't come, I need time to tell them what they'll use.”"
         "Erin can wait out of the wind or go to a clear spot by the Waiting Step."
         :after #("read-map-turn") :carry #(directions) :pattern "ask ?thing when she needs an answer")
      (Beat "counted-towels" "ask-about-stock" sami.id
         "At 48 Maple Drive, Sami counts the five pieces against the Basin Shelf slip. At the Towel Peg he checks the marked place for the spare bundle and lifts out the two towels he can lend. He keeps the slip and the marker where they belong. “Send Erin to the side of the step if she's coming. I can give her the answer right there.”"
         "Sami confirmed one bundle could go out after checking the inventory and the marked peg."
         :after #("heard-erin")
         :reveal #(#(bundle towel-peg.id)) :pattern "ask ?thing which towels can go")
      (Beat "checked-path" "test-clear-step" step.id
         "You stand off to the side of the Waiting Step while Sami comes through. At the center you'd have to back up. From beside the ledge you can see his hand and hear what he says without moving. He points out where the card could go if you want other people to find that spot."
         "Tao tested standing to the side of the Waiting Step. The door opened clear."
         :after #("counted-towels") :reveal #(#(sami.id step.id)) :pattern "try waiting beside ?thing")
      (Beat "led-erin" "choose-side-wait" erin.id
         "You go back to the shelter and show Erin the mark you made for the side of the step. Lise sees where you're both heading, so nobody needs to call back here after you leave. Erin takes the short turn onto Maple Drive before you. You keep the card to post where she tried standing."
         "Erin went to the clear side of the step for a direct answer. Tao kept the directions card."
         :after #("checked-path") :group "how-to-wait" :carry #(directions)
         :reveal #(#(erin.id step.id)) :pattern "show ?thing the space beside the step")
      (Beat "answer-at-step" "post-step-direction" ledge
         "You clip the card on the ledge facing the path. Erin stands beside it. Sami comes out, tells her the two towels can go, and holds the bundle across instead of making her stand in front of the door. She takes it while someone else comes through."
         "Erin heard Sami directly and accepted the towels. The next visitor can find the clear spot from the card."
         :after #("led-erin") :carry #(directions)
         :reveal #(#(directions ledge) #(bundle erin.id) #(sami.id step.id))
         :pattern "put up the waiting card at ?thing")
      (Beat "accepted-bundle" "choose-shelter-reply" sami.id
         "You tell Sami to keep Erin at the shelter. He writes 'two towels for the class' below your copied route and hands you the bundle. He asks you to give the card to Lise afterward, so she knows the waiting person has had an answer. Nobody needs to leave their spot here."
         "Sami confirmed the loan on the card and entrusted the bundle to Tao."
         :after #("checked-path") :group "how-to-wait" :carry #(directions)
         :reveal #(#(bundle "pack") #(erin.id wind.id))
         :pattern "ask ?thing for an answer to carry back")
      (Beat "answer-at-shelter" "deliver-sheltered-answer" erin.id
         "You find Erin behind the Wind Screen where Lise said she'd wait. You read Sami's answer before you hand her the bundle. A moment later boots sound outside as the first children come back. Lise takes the completed card so she knows which question was answered."
         "Erin got the answer before the class returned. Lise has the card at the shelter."
         :after #("accepted-bundle") :carry #(directions bundle)
         :reveal #(#(directions lise.id) #(bundle erin.id) #(lise.id wind.id))
         :pattern "bring the confirmed answer to ?thing"))
    :rooms [shelter.id elm.id maple.id wind.id map-case.id aid.id basin.id towel-peg.id step.id]
    :cast {lise.id shelter.id erin.id shelter.id sami.id basin.id}
    :props {wind-marker.id None map-marker.id None route.id None slip.id None towel-marker.id None
            directions None bundle None ledge step.id}
    :local {directions (Entity "item" "the waiting directions card" #("card") "A short route and space for a reply.")
            bundle (Entity "item" "the bundle of spare towels" #("towels") "Two towels Sami can lend to the class.")
            ledge (Entity "feature" "the side ledge" #("ledge") "A place to post where to wait, outside the door's usual path.")}
    :aliases {lise.id #("lise") sami.id #("sami") erin.id #("erin")}
    :fixtures [wind-marker.id map-marker.id route.id slip.id towel-marker.id bundle]
    :open-holders {ledge "on"}
    :answers {"where did erin wait" wait-answer
              "where is the directions card" (fn [world] (at-item world directions))
              "where is erin" (fn [world] (at-item world erin.id))
              "where are the spare towels" (fn [world] (at-item world bundle))
              "where is the basin slip" (fn [world] (at-item world slip.id))
              "where is the original route card" (fn [world] (at-item world route.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check DoorStaysClear
    {"answer-at-step" [["Where did Erin wait?" "heard Sami at the side of the Waiting Step"]
                        ["Where is the directions card?" "on the side ledge"]
                        ["Where is Erin?" "at Waiting Step"]
                        ["Where are the spare towels?" "Erin Muir has"]
                        ["Where is the basin slip?" "at Basin Shelf"]
                        ["Where is the original route card?" "at Elm Turn Shelter"]]
     "answer-at-shelter" [["Where did Erin wait?" "behind the Wind Screen"]
                           ["Where is the directions card?" "Lise Clay has"]
                           ["Where is Erin?" "at Wind Screen"]
                           ["Where are the spare towels?" "Erin Muir has"]
                           ["Where is the basin slip?" "at Basin Shelf"]
                           ["Where is the original route card?" "at Elm Turn Shelter"]]}))
