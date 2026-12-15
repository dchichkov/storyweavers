"A small screen and a surprising sight on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "eastgate-parcel-room-hatch-queue-location-marker")
      parcel-room (v.fact "eastgate-parcel-room")
      queue (v.fact "eastgate-parcel-room-hatch-queue")
      road (v.fact "east-avenue")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      market (v.fact "market-walk")
      tray "oval-test-tray"
      screen "oval-test-screen"
      side "oval-test-side-board"
      front "oval-test-front-board")

(assert (= (marker.one "owner") parcel-room.id))
(assert (and (= (marker.one "kept-at") queue.id)
             (= (get queue.fields "access") "public")
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "shift" reem.id)
             (not (marker.allowed? "take" reem.id))))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (in reem.id (faris.targets "parent"))))
(assert (and (in market.id (road.targets "joins"))
             (= (road.attribute "access") "open")
             (= (parcel-room.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("eastgate-parcel-room-hatch-queue-location-marker"
                     "eastgate-parcel-room"
                     "eastgate-parcel-room-hatch-queue"
                     "east-avenue"
                     "reem-moss"
                     "faris-moss"
                     "market-walk"))

(defn marker-place [w]
  (setv place (.get w.positions marker.id)
        screen-place (.get w.positions screen))
  (cond
    (= place reem.id) "Reem has the marker in her hand. It isn't visible while she holds it."
    (and (= place tray) (= screen-place tray))
      "The marker is on the tray behind the screen. You can't see it from outside the tray."
    True (at-item w marker.id)))

(defn screen-place [w]
  (at-item w screen))

(defn faris-prediction [w]
  (cond
    (in "guess-top" w.story)
      "Faris predicted that the top of the oval would show above the screen. That was his guess before the screen went up."
    (in "search-hand" w.story)
      "Faris couldn't see the oval in Reem's hand. He hasn't yet said what he expects when the screen goes up."
    True "Faris hasn't yet said what he expects from the screen."))

(defn faris-sight [w]
  (setv place (.get w.positions marker.id)
        screen-place (.get w.positions screen))
  (cond
    (= place reem.id)
      "Faris can't see the marker while Reem holds it in her hand."
    (and (= place tray) (= screen-place tray))
      "From the street side, Faris sees the screen, not the marker behind it."
    (= place tray)
      "Faris can see the oval on the tray; the screen isn't in front of it."
    (= place front)
      "Faris can see the oval on the front board, in front of the screen."
    True "Faris can't see the marker from where he stands."))

(defn mistake-state [w]
  (cond
    (in "claim-fell" w.story)
      "When the screen first hid the marker, Faris said it had fallen. He hadn't seen it fall; that was his guess."
    (in "raise-screen" w.story)
      "The screen has hidden the marker. Faris hasn't yet said where he thinks it went."
    (in "set-tag" w.story)
      "Reem has set the marker on the tray, but the screen isn't in front of it yet."
    True "The screen hasn't yet hidden the marker on the tray."))

(defn chosen-test [w]
  (cond
    (in "choose-screen" w.story)
      (if (in "lift-screen" w.story)
        "You chose the screen test and moved the screen to the side board. The marker stayed on the tray."
        "You chose the screen test. The screen and marker haven't moved for that test yet.")
    (in "choose-marker" w.story)
      (if (in "shift-marker" w.story)
        "You chose the marker test. Reem moved the marker to the front board, leaving the screen on the tray."
        "You chose the marker test. The screen and marker haven't moved for that test yet.")
    (in "offer-tests" w.story)
      "Reem has offered two tests: move the screen or have her move the marker. You haven't chosen."
    True "The two tests haven't been offered yet."))

(setv story-type
 (connected-story
  "Faris and the Vanishing Oval"
  road.id
  "‘It's gone!’ Faris is already standing on his toes outside the Eastgate Parcel Room. Reem has closed her hand around a small wooden oval, and he is trying to find even one cream edge. A tray, a folded card and two small boards stand on the pavement. Reem opens her other hand. ‘First tell me what you expect,’ she says. Faris has a quick answer ready."
  "Help Faris make a prediction, then choose a way to test what the screen hides."
  {"screen-end" #("screen-to-side" "The screen rests on the side board. The oval remains visible on the tray.")
   "marker-end" #("marker-to-front" "The screen remains on the tray. The oval is visible on the front board.")}
  #(
   (Beat "search-hand" "search-hand" faris.id
    "Faris bends to one side, then the other. ‘There! No, that's her finger.’ He tries to see the oval in Reem's closed hand, but no cream edge shows. He opens his own fist to show the gap he hoped to find. Reem smiles without opening hers. ‘You can try again when there's something to see,’ she says."
    "Faris tried and failed to see the marker in Reem's hand."
    :pattern "help ?thing find the oval")

   (Beat "guess-top" "guess-top" faris.id
    "Faris points at the folded card. ‘The oval will be taller. Its top will show, even with that in front.’ He holds his thumb above the card to show how much he expects to see. Reem says she will lay the marker flat, not stand it on its edge. Faris looks at his thumb, then leaves it where it is. ‘Still,’ he says."
    "Faris predicted that the oval would show above the screen."
    :after #("search-hand") :pattern "hear the prediction from ?thing")

   (Beat "set-tag" "set-tag" reem.id
    "Reem opens her hand and lays the cream wooden marker flat on the tray. Its round edge catches a little soft light. ‘There it is,’ Faris says, and puts his eye nearly level with the pavement. The card is still on the side board, not in front of the marker. Reem asks you to bring the card across when he is ready."
    "Reem placed the marker flat on the tray."
    :after #("guess-top") :reveal #(#(marker.id tray))
    :pattern "ask ?thing to set the oval")

   (Beat "raise-screen" "raise-screen" screen
    "You lift the folded card from the side board and stand its foot on the tray, between Faris and the oval. The card gives a little dry rustle. Faris keeps his eye low. His thumb is still above the card, but the cream top he expected does not appear. ‘Wait,’ he says. ‘Where did it go?’"
    "The visitor placed the screen in front of the marker."
    :after #("set-tag") :reveal #(#(screen tray))
    :pattern "stand ?thing on the tray")

   (Beat "claim-fell" "claim-fell" faris.id
    "‘It fell off the back!’ Faris says, and takes a quick step toward the tray. Reem asks what he actually saw. He stops. ‘I saw it before the card. Then I didn't. I didn't see it fall.’ His face grows pink, but he stays to hear her answer. The tray gives no clatter, and the card still stands."
    "Faris guessed that the marker fell, then noticed he hadn't seen a fall."
    :after #("raise-screen") :pattern "hear the missing oval from ?thing")

   (Beat "offer-tests" "offer-tests" reem.id
    "Reem puts one finger beside the tray, not behind the card. ‘We could move the screen away and leave the oval where it is. Or I could move the oval out in front and leave the screen standing.’ Faris likes both ideas. ‘Can I find out which one works?’ You can choose one test for this attempt."
    "Reem offered a screen test and a marker test."
    :after #("claim-fell") :pattern "compare the tests with ?thing")

   (Beat "choose-screen" "choose-screen" faris.id
    "‘Move the card,’ you suggest. Faris nods so hard that his hair falls over his eyes. ‘Then if the oval is there, we'll see where it was!’ Reem leaves the marker alone and gives you room beside the tray. The screen is still standing, and its folded foot has not yet been lifted."
    "The visitor chose to move the screen, without moving it yet."
    :after #("offer-tests") :group "oval-test-choice"
    :pattern "choose the screen test with ?thing")

   (Beat "lift-screen" "lift-screen" screen
    "You lift the folded foot clear of the tray and set the screen on the side board. There is the marker, flat on the tray exactly where Reem put it. Faris lets out a long ‘Oh!’ and puts his thumb down. No oval has fallen behind the tray. You have changed the place of the screen, not the place of the marker."
    "The visitor moved the screen to the side board, so the marker could be seen."
    :after #("choose-screen") :reveal #(#(screen side))
    :pattern "lift ?thing to the side board")

   (Beat "screen-sight" "screen-sight" faris.id
    "Faris lowers his head to the same level as before. Now he can see the whole cream oval on the tray. He moves his head a little higher and laughs. ‘I thought its top would stick up. It was flat all the time!’ Reem lets him point without touching the marker. The card rests beside them."
    "Faris saw the marker on the tray after the screen moved."
    :after #("lift-screen") :pattern "compare the clear sight with ?thing")

   (Beat "screen-end" "screen-end" reem.id
    "Reem looks at the marker and then at Faris's thumb. ‘Your eye was low, and the card was in the way.’ Faris draws an oval in the air, flat rather than upright. ‘I want to try that with my hand next time.’ For now the marker stays on the tray, and the screen stays on the side board."
    "The screen test ended with the marker visible on the tray."
    :after #("screen-sight") :pattern "finish the screen test with ?thing")

   (Beat "choose-marker" "choose-marker" reem.id
    "‘Move the oval,’ you suggest. Reem nods. ‘I'll bring it out in front of the card, and leave the card where it is.’ Faris crouches on the street side so he can watch. Reem has not reached behind the screen yet. Its folded foot remains on the tray, and the marker remains behind it."
    "The visitor chose to have Reem move the marker, without moving it yet."
    :after #("offer-tests") :group "oval-test-choice"
    :pattern "choose the oval test with ?thing")

   (Beat "shift-marker" "shift-marker" reem.id
    "Reem reaches behind the screen, picks up the wooden marker and sets it on the front board. Faris sees the cream oval come out from behind the card. ‘It was there!’ he says. The card has not moved: its foot is still on the tray. Reem keeps her hand clear so he can see the marker on the board."
    "Reem moved the marker from behind the screen to the front board."
    :after #("choose-marker") :reveal #(#(marker.id front))
    :pattern "ask ?thing to bring the oval forward")

   (Beat "marker-sight" "marker-sight" faris.id
    "Faris crouches again and looks across the front board. He can see the oval now, although the card still stands behind it. ‘I thought it had fallen. You picked it up from behind the card instead.’ He traces the path of Reem's hand in the air. She nods and leaves him space to look from his low place."
    "Faris saw the marker on the front board with the screen still standing."
    :after #("shift-marker") :pattern "compare the front sight with ?thing")

   (Beat "marker-end" "marker-end" reem.id
    "Reem taps the edge of the front board, away from the oval. ‘You saw my hand bring it out,’ she says. Faris nods. ‘The card didn't have to fall down for the oval to show.’ The marker stays on the front board for the moment. Behind it, the folded screen remains upright on the tray."
    "The marker test ended with the marker visible on the front board."
    :after #("marker-sight") :pattern "finish the oval test with ?thing")

   (Beat "marker-origin" "marker-origin" reem.id
    "Reem says the little oval is the Hatch Queue location marker. She brought it out from its place at the Parcel Room for this short test. ‘It's plain on both sides,’ she says. ‘I thought its light edge might be easy to spot.’ She leaves the looking to Faris, who is much more interested in the screen."
    "Reem explained which marker she brought outside."
    :pattern "ask ?thing about the oval")

   (Beat "thumb-guess" "thumb-guess" faris.id
    "Faris holds up his thumb again to show the height he had in mind. ‘I was thinking of the oval standing up like this,’ he says, turning his hand on its edge. Reem had said she would lay it flat. He turns his hand over and studies the difference, then gives a small laugh at his own first picture."
    "Faris explained the upright shape he imagined for his prediction."
    :after #("guess-top") :pattern "ask ?thing about the thumb")

   (Beat "tray-detail" "tray-detail" reem.id
    "Reem points out the flat tray and the two boards. The tray has room for the marker and the card; the front board is nearer Faris, and the side board is clear of his line of sight. ‘I wanted him to be able to see a change,’ she says. Faris gets down low again to try his view."
    "Reem described the tray and boards used for the test."
    :pattern "ask ?thing about the boards")

   (Beat "hand-sight" "hand-sight" faris.id
    "‘In her hand I couldn't see any of it,’ Faris says. He curls his own fingers around nothing and peers at them. ‘I thought I might see a bit between her fingers, but I only saw her hand.’ Reem moves her fingers back and forth at him. He grins, then tries closing his hand without leaving a gap."
    "Faris described his earlier attempt to see into Reem's hand, which had failed."
    :after #("search-hand") :pattern "ask ?thing about the first look")

   (Beat "shelf-detail" "shelf-detail" reem.id
    "Reem says the marker is usually kept at the Hatch Queue, on a high shelf. She works at the Parcel Room and brought it out herself. ‘It's a small thing, but it has its place,’ she says. Faris stretches his arm up to show how high he imagines the shelf. Reem laughs. ‘You'd need to grow a bit.’"
    "Reem described the usual place of the marker at the Hatch Queue."
    :pattern "ask ?thing about the shelf")

   (Beat "fall-detail" "fall-detail" faris.id
    "Faris shows you the quick step he made when he thought the oval had fallen. ‘I was ready to look on the ground,’ he says. ‘But I didn't hear it or see it fall. I just couldn't see it behind the card.’ He rocks back onto both feet. Reem lets him finish without supplying the answer for him."
    "Faris explained why his earlier claim about a fall was only a guess."
    :after #("claim-fell") :pattern "ask ?thing about the fall")

   (Beat "test-detail" "test-detail" reem.id
    "Reem draws two short lines in the air with her finger. ‘One way changes where the card stands. The other changes where the oval lies. That's why I wanted you to choose before either of us moved anything.’ Faris follows her finger with his eyes. ‘And I can watch what comes into sight,’ he says."
    "Reem explained the difference between the two proposed tests."
    :after #("offer-tests") :pattern "ask ?thing how the tests differ")
  )
  :rooms [road.id market.id]
  :cast {reem.id road.id faris.id road.id}
  :props {marker.id reem.id tray road.id screen side side road.id front road.id}
  :local {
    tray (Entity "feature" "the test tray" #("tray")
      "A flat tray with room for a small oval and a folded card.")
    screen (Entity "feature" "the folded screen" #("screen" "card")
      "A folded card with a broad foot and a plain upright face.")
    side (Entity "feature" "the side board" #("side board")
      "A small board to one side of the tray.")
    front (Entity "feature" "the front board" #("front board")
      "A small board on the street side of the tray.")}
  :fixtures [marker.id tray screen side front]
  :open-holders {tray "on" side "on" front "on"}
  :holder-covers {tray screen}
  :aliases {reem.id #("reem")
            faris.id #("faris")
            marker.id #("marker" "oval")}
  :answers {"where is the marker" marker-place
            "where is the screen" screen-place
            "what did faris predict" faris-prediction
            "what can faris see" faris-sight
            "did the marker fall" mistake-state
            "which test did we choose" chosen-test}
  :village v))

(setv common #("help faris find the oval"
               "hear the prediction from faris"
               "ask reem to set the oval"
               "stand screen on the tray"
               "hear the missing oval from faris"
               "compare the tests with reem"))

(setv walkthroughs
 {"screen-end"
   (+ common #("choose the screen test with faris"
               "lift screen to the side board"
               "compare the clear sight with faris"
               "finish the screen test with reem"))
  "marker-end"
   (+ common #("choose the oval test with reem"
               "ask reem to bring the oval forward"
               "compare the front sight with faris"
               "finish the oval test with reem"))})

(setv optional-common
 #("help faris find the oval"
   "ask reem about the oval"
   "ask faris about the first look"
   "ask reem about the boards"
   "go to market walk"
   "go to east avenue"
   "hear the prediction from faris"
   "ask faris about the thumb"
   "ask reem about the shelf"
   "ask reem to set the oval"
   "stand screen on the tray"
   "hear the missing oval from faris"
   "ask faris about the fall"
   "compare the tests with reem"
   "ask reem how the tests differ"))

(setv optional-walkthroughs
 {"screen-end"
   (+ optional-common #("choose the screen test with faris"
                        "lift screen to the side board"
                        "compare the clear sight with faris"
                        "finish the screen test with reem"))
  "marker-end"
   (+ optional-common #("choose the oval test with reem"
                        "ask reem to bring the oval forward"
                        "compare the front sight with faris"
                        "finish the oval test with reem"))})
