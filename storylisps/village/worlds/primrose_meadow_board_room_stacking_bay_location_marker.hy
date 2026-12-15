"Farah's high shelf and the brown edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "meadow-board-room-stacking-bay-location-marker")
      hall (v.fact "meadow-board-room")
      bay (v.fact "meadow-board-room-stacking-bay")
      street (v.fact "low-meadow")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel")
      shelf "brown-edge-high-shelf"
      tray "brown-edge-tray"
      counter "brown-edge-counter"
      mat "brown-edge-mat")

(assert (and (= (marker.one "owner") hall.id)
             (= (marker.one "kept-at") bay.id)
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "shift" farah.id)
             (not (marker.allowed? "take" farah.id))))
(assert (and (= (get (get bay.slots "shelf") "access") "keeper")
             (= (get (get bay.slots "counter") "access") "public")))
(assert (and (= (street.attribute "access") "open")
             (= (hall.one "street") street.id)))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("meadow-board-room-stacking-bay-location-marker"
                     "meadow-board-room" "meadow-board-room-stacking-bay"
                     "low-meadow" "farah-bakr" "tariq-bakr" "sacha-noel"))

(defn marker-place [w]
  (setv place (.get w.positions marker.id))
  (cond
    (= place farah.id) "Farah has the marker in her hand."
    (= place counter) "The marker is on the bay counter."
    (and (= place shelf) (= (.get w.positions tray) shelf))
      "Farah expects the marker on the high shelf, but the tray hides that spot."
    (= place shelf) "The marker is on the high shelf, clear of the tray."
    True (at-item w marker.id)))

(defn tray-place [w]
  (at-item w tray))

(defn chosen-place [w]
  (cond
    (in "counter-choice" w.story)
      "Farah agreed to try the counter. The choice alone did not move the marker."
    (in "shelf-choice" w.story)
      "Farah agreed to use the high shelf. The choice alone did not move the marker."
    (in "compare-places" w.story)
      "Farah is thinking about the high shelf and the counter; she has not chosen either."
    True "Farah has not yet compared the two places."))

(defn sacha-view [w]
  (setv place (.get w.positions marker.id))
  (cond
    (= place farah.id)
      "Sacha saw Farah lift the marker. Farah has it now; it is not on either support."
    (= place counter)
      "Sacha can see the marker on the counter from the doorway."
    (and (= place shelf) (= (.get w.positions tray) shelf))
      "The tray hides the marker on the high shelf from the doorway."
    (= place shelf)
      "Sacha can see the oval on the high shelf, though its faces are too far away to make out from the doorway."
    True "Sacha cannot point out the marker from the doorway."))

(defn tariq-observation [w]
  (cond
    (in "spot-oval" w.story)
      "Tariq first took a brown edge for the marker. After the tray moved, he saw the oval behind it."
    (in "ease-tray" w.story)
      "Tariq moved the tray to the counter. The space behind it can now be checked."
    (in "trace-edge" w.story)
      "Tariq thinks the brown edge is the marker, but he has not seen its shape."
    True "Tariq has not yet had a good look at the high shelf."))

(defn counter-space [w]
  (if (= (.get w.positions tray) counter)
    "The tray is on the counter and takes up the clear space."
    "The tray is not on the counter."))

(setv story-type
  (connected-story
    "Farah's High Shelf and the Brown Edge"
    street.id
    "A wooden clatter comes from the open Meadow Board Room. Farah stops on Low Meadow and peers through the doorway. ‘That should be the Stacking Bay marker,’ she says, pointing at a brown edge high inside. Tariq squints past her. Sacha, who has come along the street, cannot make out the edge at all. Farah wants the bay easy to find; Sacha wants to see it without walking all the way in."
    "Find out what is behind the brown edge and help Farah decide where the marker should rest."
    {"shelf-end" #("marker-on-high-shelf"
                    "The marker stays on the high shelf, with the tray on the counter.")
     "counter-end" #("marker-on-bay-counter"
                      "The marker stays on the bay counter, with the tray on the mat.")}
    #(
      (Beat "enter-together" "call-inside" farah.id
        "You call Farah back to the doorway. ‘Come and see it with me,’ she says, and leads the way inside. Tariq follows at once; Sacha comes more slowly, looking from the doorway toward the Stacking Bay. On a high shelf, a flat tray hides nearly all of the space behind it. A brown edge shows above the tray. Farah stops beneath the shelf."
        "Farah brought the others inside to inspect the bay."
        :reveal #(#(farah.id hall.id) #(tariq.id hall.id) #(sacha.id hall.id))
        :pattern "call ?thing to the doorway")

      (Beat "trace-edge" "trace-edge" tariq.id
        "You ask Tariq to follow the edge with his eyes. ‘There. Brown, just where Farah keeps it,’ he says. He thinks it is the marker and reaches toward the tray, then stops when Sacha asks what shape he can actually see. ‘A line,’ he admits. From the doorway Sacha can see even less. The high shelf is too far away for a closer look from there."
        "Tariq thought a brown edge was the marker."
        :after #("enter-together")
        :pattern "trace the brown edge with ?thing")

      (Beat "ease-tray" "ease-tray" tariq.id
        "Tariq eases the tray forward while you steady its near edge. He expects the marker to come with it. Instead the tray tips, lands flat on the counter with a sharp clack, and leaves the little oval on the shelf behind. ‘Oh. I was looking at the tray,’ he says. The tray now takes up the clear part of the counter; the marker has not moved."
        "Tariq moved the tray, exposing the marker and filling the counter."
        :after #("trace-edge")
        :reveal #(#(tray counter))
        :pattern "ease the tray with ?thing")

      (Beat "spot-oval" "spot-oval" farah.id
        "You point out the small oval behind the place where the tray stood. Farah looks up and smiles. ‘That's the one. I nearly sent you after the wrong thing.’ The marker is tan wood with a gray edge, not the long brown line Tariq saw. Sacha can now see an oval from the doorway, but not enough detail to tell one face from the other."
        "The exposed oval showed that the brown edge belonged to the tray."
        :after #("ease-tray")
        :pattern "point out the oval to ?thing")

      (Beat "lift-marker" "lift-marker" farah.id
        "Farah reaches to the keeper's shelf and lifts the marker down herself. It is light in her hand. She turns it over for you: both faces are plain, and the edge is round. ‘No letter to read,’ she says. ‘The place where we leave it has to do the work.’ Tariq watches the empty spot on the shelf; the tray remains on the counter."
        "Farah lifted the real marker from the shelf."
        :after #("spot-oval")
        :reveal #(#(marker.id farah.id))
        :pattern "ask ?thing to lift the marker")

      (Beat "compare-places" "compare-places" sacha.id
        "Sacha stands at the doorway and points first to the shelf, then to the counter. ‘High up, I can see the shape when nothing is in front of it. Down there, I could see it without coming close.’ Farah likes the shelf because it keeps the counter clear for work, but the tray is there now. She asks you to help her choose, without moving the marker yet."
        "Sacha and Farah compared the shelf and counter."
        :after #("lift-marker")
        :pattern "compare the places with ?thing")

      (Beat "test-distance" "test-distance" tariq.id
        "You and Tariq stand near the doorway and look toward the bay. He holds up a finger where the marker had been. ‘I can see that spot, but I can't see the faces from here,’ he says. Sacha nods. Farah turns the little wooden oval in her hand and waits. The tray is still on the counter, leaving no clear place there for the marker."
        "Tariq tested the view from the doorway."
        :after #("compare-places")
        :pattern "test the doorway view with ?thing")

      (Beat "shelf-choice" "choose-shelf" farah.id
        "‘Let's use the shelf,’ you suggest. Farah looks from the tray to the high place and agrees. The tray can stay on the counter for now, so it will not hide the oval again. Sacha would have preferred the lower place, but wants to see what the open shelf looks like from the door. Farah still holds the marker; no object moves with the choice."
        "Farah chose the high shelf without moving the marker."
        :after #("test-distance")
        :group "marker-place-choice"
        :pattern "choose the high shelf with ?thing")

      (Beat "shelf-place" "place-high" farah.id
        "Farah stretches up and sets the marker on the high shelf, clear of the edge. Its tan oval stands out against the back of the shelf. She leaves the tray where Tariq set it, on the counter below. ‘There,’ she says, lowering her hand. ‘This time the thing we saw is the thing we meant.’ Sacha takes a step back toward the doorway."
        "Farah placed the marker on the high shelf."
        :after #("shelf-choice")
        :reveal #(#(marker.id shelf))
        :pattern "set the marker on the shelf with ?thing")

      (Beat "shelf-view" "view-high" sacha.id
        "Sacha looks from the doorway again. ‘I can see the oval now,’ they say. ‘I still can't make out its faces from here.’ Tariq offers to point out the bay if someone needs a closer look. Sacha accepts the offer with a small smile, but asks Farah to leave the tray on the counter rather than slide it back in front of the marker."
        "Sacha saw the exposed oval from the doorway."
        :after #("shelf-place")
        :pattern "check the high view with ?thing")

      (Beat "shelf-space" "note-counter" tariq.id
        "Tariq rests a hand beside the tray without moving it. ‘I wanted this space clear,’ he says, ‘but I can use the other end for now.’ He looks up once more and traces an oval in the air, much shorter than the line he first pointed out. Farah laughs. ‘That is a better drawing than the one we started with.’"
        "Tariq found another part of the counter to use."
        :after #("shelf-view")
        :pattern "find counter space with ?thing")

      (Beat "shelf-end" "finish-high" farah.id
        "Farah steps back beside Sacha and looks up at the shelf. The oval is visible above the counter, with the tray lying below instead of covering it. ‘I'll leave it there,’ she says. Tariq taps the other end of the counter and starts arranging his work there. Sacha stays at the doorway a moment longer, looking at the small shape."
        "Farah left the marker on the shelf and the tray on the counter."
        :after #("shelf-space")
        :pattern "finish at the high shelf with ?thing")

      (Beat "counter-choice" "choose-counter" farah.id
        "‘Let's try the counter,’ you suggest. Farah nods, although she had hoped to keep it clear. Sacha moves aside to give you room and points out the tray taking up the space. ‘That will have to go first,’ they say. Farah still has the marker in her hand. Choosing the counter has not put it there, and Tariq's tray has not moved."
        "Farah chose the counter without moving the marker."
        :after #("test-distance")
        :group "marker-place-choice"
        :pattern "choose the bay counter with ?thing")

      (Beat "move-tray" "slide-tray" tray
        "You take hold of the tray by its near edge and slide it off the counter onto the mat beside it. The tray makes a soft scrape, then lies flat. Tariq catches the far edge before it can tip again. ‘Much better than my first try,’ he says. The counter is clear, but Farah still holds the marker; she has not set it down."
        "The visitor moved the tray from the counter to the mat."
        :after #("counter-choice")
        :reveal #(#(tray mat))
        :pattern "slide ?thing to the mat")

      (Beat "counter-place" "place-low" farah.id
        "Farah lowers the marker onto the clear counter. The little oval rests flat, with its plain face up and its gray edge showing. She draws her hand away and looks toward Sacha at the doorway. The tray stays on the mat beside the counter. ‘Now tell me what you can see,’ Farah says, before anyone else comes closer."
        "Farah placed the marker on the bay counter."
        :after #("move-tray")
        :reveal #(#(marker.id counter))
        :pattern "set the marker on the counter with ?thing")

      (Beat "counter-view" "view-low" sacha.id
        "From the doorway, Sacha points straight at the oval on the counter. ‘There. I can see the whole shape without coming in,’ they say. They walk closer and find the two faces are plain, just as Farah showed the others. Tariq looks at the tray on the mat and keeps his feet clear of it. Farah leaves the marker where it is."
        "Sacha saw the counter marker from the doorway."
        :after #("counter-place")
        :pattern "check the low view with ?thing")

      (Beat "counter-end" "finish-low" farah.id
        "Farah stands beside the counter and looks back at the doorway. ‘I can work at the other end,’ she says, moving her hand over the clear space without touching the marker. Tariq sets his foot beside the mat, not on the tray. Sacha smiles at the small oval. Farah leaves it on the counter, easy to see from the door."
        "Farah left the marker on the counter and the tray on the mat."
        :after #("counter-view")
        :pattern "finish at the bay counter with ?thing")

      (Beat "wood-detail" "ask-wood" farah.id
        "‘It feels almost too light for a piece of wood,’ Farah says, remembering the marker in her hand. She draws a small oval on her palm with one finger. ‘Both faces are plain. I know it by its shape and by where I keep it, not by a name written on it.’ Tariq looks at his long fingers and tries the same drawing."
        "Farah described the marker she had held."
        :after #("lift-marker")
        :pattern "ask ?thing about the wood")

      (Beat "edge-detail" "ask-edge" tariq.id
        "Tariq gives the high shelf a careful look. ‘I was so sure about that edge,’ he says. ‘Then the tray moved and the oval stayed behind.’ He holds his hands apart to show the long line he saw, then brings them close together for the marker. ‘Next time I'll ask what shape I can see before I reach.’ Sacha gives him a quick smile."
        "Tariq described how he discovered his mistake."
        :after #("spot-oval")
        :pattern "ask ?thing about the brown edge")

      (Beat "distance-detail" "ask-distance" sacha.id
        "Sacha puts one foot near the doorway and looks toward the bay. ‘A little shape can be easy to see and still be too far away to read,’ they say. ‘I wanted to know where to walk before coming all the way in.’ They make a small oval with their hands. ‘The shape helps, even though neither face has a letter.’"
        "Sacha explained why the doorway view matters."
        :after #("test-distance")
        :pattern "ask ?thing about the distance")

      (Beat "shelf-detail" "ask-keeper" farah.id
        "Farah points toward the high shelf. ‘That's the keeper's shelf in the bay. I can shift the marker myself,’ she says. She glances at the counter as well. ‘The lower counter is for people to use. I like having room there, but I also want someone at the door to find the bay.’ Her voice is warm, though she gives the question careful thought."
        "Farah explained the two supports and her different hopes."
        :after #("compare-places")
        :pattern "ask ?thing about the keeper shelf")
    )
    :rooms [street.id hall.id]
    :cast {farah.id street.id tariq.id street.id sacha.id street.id}
    :props {marker.id shelf shelf hall.id tray shelf counter hall.id mat hall.id}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "The high shelf is in the Stacking Bay. Farah keeps the marker there.")
            tray (Entity "feature" "the flat tray" #("tray" "flat tray")
                   "A flat brown tray, long enough to hide a small oval behind it.")
            counter (Entity "feature" "the bay counter" #("counter" "bay counter")
                      "The Stacking Bay counter is lower than the keeper's shelf.")
            mat (Entity "feature" "the floor mat" #("mat" "floor mat")
                  "A flat mat beside the bay counter.")}
    :details {street.id "Low Meadow is a paved public street outside the Meadow Board Room."
              hall.id "The open hall has a tiled floor. The Stacking Bay is inside, within sight of the front doorway."
              marker.id "A small, light, tan wooden oval with a gray edge and two plain faces."
              farah.id "Farah has gray curls and a quick smile."
              tariq.id "Tariq is tall, with black curls and a quick smile."
              sacha.id "Sacha has brown waves and speaks softly."}
    :aliases {farah.id #("farah") tariq.id #("tariq") sacha.id #("sacha")
              marker.id #("marker" "location marker")}
    :fixtures [marker.id shelf tray counter mat]
    :open-holders {shelf "on" counter "on" mat "on"}
    :holder-covers {shelf tray}
    :answers {"where is the marker" marker-place
              "where is the tray" tray-place
              "what has farah chosen" chosen-place
              "what can sacha see" sacha-view
              "what did tariq see" tariq-observation
              "is the counter clear" counter-space}
    :village v))

(setv common
  #("call farah to the doorway"
    "go to meadow board room"
    "where is the marker"
    "where is the tray"
    "trace the brown edge with tariq"
    "what did tariq see"
    "ease the tray with tariq"
    "where is the tray"
    "where is the marker"
    "point out the oval to farah"
    "what did tariq see"
    "where is the marker"
    "ask farah to lift the marker"
    "where is the marker"
    "compare the places with sacha"
    "test the doorway view with tariq"
    "what has farah chosen"))

(setv walkthroughs
  {"shelf-end"
   (+ common
      #("choose the high shelf with farah"
        "what has farah chosen"
        "where is the marker"
        "set the marker on the shelf with farah"
        "where is the marker"
        "what can sacha see"
        "check the high view with sacha"
        "find counter space with tariq"
        "finish at the high shelf with farah"))
   "counter-end"
   (+ common
      #("choose the bay counter with farah"
        "what has farah chosen"
        "where is the tray"
        "slide tray to the mat"
        "where is the tray"
        "is the counter clear"
        "where is the marker"
        "set the marker on the counter with farah"
        "where is the marker"
        "what can sacha see"
        "check the low view with sacha"
        "finish at the bay counter with farah"))})

(setv optional-walkthroughs
  {"counter-end"
   (+ common
      #("ask farah about the wood"
        "ask tariq about the brown edge"
        "ask sacha about the distance"
        "ask farah about the keeper shelf"
        "choose the bay counter with farah"
        "where is the tray"
        "slide tray to the mat"
        "where is the tray"
        "where is the marker"
        "set the marker on the counter with farah"
        "where is the marker"
        "check the low view with sacha"
        "finish at the bay counter with farah"))})
