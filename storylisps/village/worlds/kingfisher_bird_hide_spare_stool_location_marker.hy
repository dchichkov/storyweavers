"An oval on Leat Road sends a story in the wrong direction."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "kingfisher-bird-hide-spare-stool-location-marker")
      hide (v.fact "kingfisher-bird-hide")
      stool (v.fact "kingfisher-bird-hide-spare-stool")
      road (v.fact "leat-road")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab")
      rami (v.fact "rami-saab")
      shelf "oval-news-keeper-shelf"
      counter "oval-news-public-counter"
      tray "oval-news-road-tray"
      ledge "oval-news-road-ledge"
      card "oval-news-gray-card")

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") hide.id)
             (= (marker.one "kept-at") stool.id)))
(assert (marker.allowed? "shift" salma.id))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get fia.fields "pronouns") "she")
             (= (get rami.fields "pronouns") "he")))
(assert (and (= (hide.one "street") road.id)
             (= (stool.one "building") hide.id)
             (= (get (get stool.slots "shelf") "access") "keeper")))

(setv entry-room road.id
      anchor-facts #("kingfisher-bird-hide-spare-stool-location-marker"
                     "kingfisher-bird-hide"
                     "kingfisher-bird-hide-spare-stool"
                     "leat-road"
                     "salma-saab"
                     "fia-saab"
                     "rami-saab"))

(defn marker-place [w]
  (cond
    (= (.get w.positions marker.id) tray)
      (at-item w marker.id)
    (= (.get w.positions marker.id) counter)
      (at-item w marker.id)
    (in "check-shelf" w.story)
      "Salma saw the marker on the keeper shelf inside the hide. It is still there."
    True
      "You haven't found the marker yet."))

(defn card-place [w]
  (at-item w card))

(defn rami-view [w]
  (cond
    (in "compare-card" w.story)
      "Rami saw a gray oval and an empty-looking part of the high shelf. He took the oval for the marker; the oval he brought out is a paper card."
    (in "trace-news" w.story)
      "From the doorway Rami saw a gray oval and an empty-looking part of the high shelf. He thought the oval was the marker."
    True
      "You haven't asked Rami what he saw."))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Salma promised Fia that before shifting the marker she would ask where Fia wanted to wait. Salma can shift it herself; the promise gives Fia a say in the place."
    "You haven't heard what Salma promised Fia."))

(defn choice-state [w]
  (cond
    (in "choose-road" w.story)
      "Fia chose the road tray. Salma will do any shifting herself."
    (in "choose-counter" w.story)
      "Fia chose the public counter inside the hide. Salma will do any shifting herself."
    (in "waiting-place" w.story)
      "Fia has heard both places and hasn't chosen yet."
    True
      "Fia hasn't chosen a place for the marker."))

(defn news-state [w]
  (cond
    (in "check-shelf" w.story)
      "Salma found the marker on the high keeper shelf. The story that it had been taken was a mistake."
    (in "compare-card" w.story)
      "The gray oval Rami brought out is paper, not the wooden marker. Nobody has checked the shelf yet."
    (in "trace-news" w.story)
      "Rami told Fia what he thought he saw. His view from the doorway did not show the whole shelf."
    (in "hear-news" w.story)
      "Fia repeated that the marker had been taken. She heard it from Rami."
    True
      "Fia has something to tell you."))

(defn shelf-state [w]
  (cond
    (in "road-move" w.story)
      "Salma moved the marker from the keeper shelf to the road tray."
    (in "counter-move" w.story)
      "Salma moved the marker from the keeper shelf to the public counter."
    (in "check-shelf" w.story)
      "Salma looked behind the partial cover and saw the marker on the keeper shelf."
    True
      "No one has checked the keeper shelf for you yet."))

(setv story-type
  (connected-story
    "Fia and the Gray Oval"
    road.id
    "Fia comes out of the Kingfisher Bird Hide so quickly that Rami has to step aside. ‘The marker has been taken!’ she says. In Rami's hand is a small gray oval. Salma turns from the road toward them, her quick smile gone. Fia wanted to wait near the Spare Stool; now she isn't sure what she can show another visitor."
    "Find out what the three people know, then help Fia and Salma decide where the marker will be visible."
    {"road-end" #("marker-on-road-tray" "The wooden marker remains on the road tray, where Fia can show it to someone arriving.")
     "counter-end" #("marker-on-public-counter" "The wooden marker remains on the public counter inside the hide.")}
    #(
      (Beat "hear-news" "hear-news" fia.id
        "Fia points at Rami's closed hand. ‘He said the marker was gone, so I told you. I thought someone had taken it away.’ She presses her lips together. ‘I wanted to wait by the Spare Stool and show someone where to come. If the marker is gone, how will they know?’ Salma asks who actually saw it leave. Fia looks at Rami."
        "Fia repeated what Rami said and wants a place to wait."
        :pattern "hear the news from ?thing")

      (Beat "trace-news" "trace-news" rami.id
        "Rami opens his hand a little. ‘I saw this gray oval from the doorway. The high shelf looked empty, so I thought the marker had fallen down. I picked this up and came out.’ He had told Fia that somebody must have taken the marker. Salma asks whether he saw anybody take it. ‘No,’ he says, and closes his hand again."
        "Rami described his view and admitted he saw nobody take the marker."
        :after #("hear-news")
        :pattern "trace the news with ?thing")

      (Beat "compare-card" "compare-card" rami.id
        "You ask Rami to let you compare the oval with what he remembers. He sets it on the ledge by the road. A corner bends under his finger: it is a gray paper card, not a piece of wood. ‘I was so sure,’ he says. Fia reaches toward it, then stops. The card stays on the ledge, its bent corner easy to see."
        "Rami set down the card and found it was paper."
        :after #("trace-news")
        :reveal #(#(card ledge))
        :pattern "compare the card with ?thing")

      (Beat "recall-promise" "recall-promise" fia.id
        "Fia rubs the edge of her sleeve. ‘Salma, do you remember what you promised? Before you moved the marker, you'd ask where I wanted to wait.’ Salma nods. ‘I do. I can shift it, but I haven't asked you today.’ Fia looks less worried. The promise was about asking her, not about letting her reach up to the keeper shelf herself."
        "Fia recalled Salma's promise to ask before shifting the marker."
        :after #("compare-card")
        :pattern "recall the promise with ?thing")

      (Beat "check-shelf" "check-shelf" salma.id
        "Salma goes into the hide and looks behind the partial cover on the high keeper shelf. She returns with empty hands. ‘The marker is there. Gray wood, round edge, no mark on either face. I haven't moved it.’ Rami lets out a breath. From the doorway he could see only part of that shelf; the covered part had hidden the oval from him."
        "Salma saw the marker on its keeper shelf without moving it."
        :after #("recall-promise")
        :pattern "check the shelf with ?thing")

      (Beat "weigh-places" "weigh-places" salma.id
        "Salma points first to a tray beside the road, then through the hide door toward the public counter. ‘I could set it on either one for now. On the tray, Fia can show it to someone coming along the road. On the counter, it stays inside, near the waiting place.’ The marker is still on the shelf while they talk."
        "Salma offered two places without moving the marker."
        :after #("check-shelf")
        :pattern "weigh the places with ?thing")

      (Beat "waiting-place" "waiting-place" fia.id
        "Fia looks along Leat Road, then into the hide. ‘I want to be able to tell someone where to come, not send them away because I heard a story.’ She likes the tray because she can see people arriving. She likes the counter because it is inside. ‘You can help me choose,’ she tells you. Salma waits for her answer."
        "Fia considered the road tray and the counter."
        :after #("weigh-places")
        :pattern "ask about waiting with ?thing")

      (Beat "choose-road" "choose-road" fia.id
        "You suggest the road tray. Fia looks at the open way along the pavement. ‘Yes. I can meet them here and point it out before we go in.’ She tells Salma that this is where she wants to wait. Salma agrees to bring the marker down herself. For the moment it is still on the high shelf, not on the tray."
        "Fia chose the road tray; the marker has not moved."
        :after #("waiting-place")
        :group "oval-place"
        :pattern "choose the road tray with ?thing")

      (Beat "road-move" "road-move" salma.id
        "Salma goes inside, reaches the keeper shelf and brings the wooden oval out in her hand. She lays it flat on the road tray. Its gray face is plain, and its round edge casts a short shadow. Fia leans close but leaves it where Salma placed it. Rami looks from the oval to the paper card on the ledge."
        "Salma moved the marker from the shelf to the road tray."
        :after #("choose-road")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to set the marker outside")

      (Beat "road-shape" "road-shape" marker.id
        "You look closely at the oval on the tray. The wood is dull gray, with a smooth round edge; there is no writing or picture on the face. Fia points to the paper card on the ledge. ‘That one bends. This one doesn't.’ Rami nods. The two gray shapes are in different places, and neither needs to be picked up for the comparison."
        "The visitor compared the visible marker with Rami's card."
        :after #("road-move")
        :pattern "read the shape of ?thing")

      (Beat "road-view" "road-view" fia.id
        "Fia walks a few steps along the pavement and turns back. From there she can see the tray, though she says the plain oval would not tell a stranger its name. ‘I'll meet them and tell them it's the Spare Stool marker,’ she says. Rami offers to stay where the ledge and tray are both in view. Fia gives him a quick smile."
        "Fia found a view by the road and offered to name the plain marker."
        :after #("road-shape")
        :pattern "try the roadside view with ?thing")

      (Beat "road-end" "road-end" salma.id
        "Salma stands beside Fia and looks down the road with her. ‘You asked me to bring it out, and here it is,’ she says. Fia calls back, ‘And if someone asks, I'll show them the wooden one.’ Rami touches the bent paper corner on the ledge, then leaves it alone. The marker stays flat on the tray."
        "The marker remains on the road tray for Fia to show."
        :after #("road-view")
        :pattern "finish the roadside plan with ?thing")

      (Beat "choose-counter" "choose-counter" fia.id
        "You suggest the public counter inside. Fia looks through the door. ‘Yes. I'll wait near the hide and bring them in to see it. I like knowing it won't be out by the road.’ She tells Salma where she wants it. Salma agrees to shift it herself. Their choice has not yet moved the marker from the high shelf."
        "Fia chose the public counter; the marker has not moved."
        :after #("waiting-place")
        :group "oval-place"
        :pattern "choose the inside counter with ?thing")

      (Beat "counter-move" "counter-move" salma.id
        "Salma goes into the hide and reaches the high keeper shelf. She brings the wooden oval down and sets it on the public counter, then comes back to the door. ‘It's inside now,’ she tells Fia. The gray face of the marker is up, plain against the counter. Rami's paper card remains outside on the ledge by the road."
        "Salma moved the marker from the shelf to the public counter."
        :after #("choose-counter")
        :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set the marker inside")

      (Beat "counter-shape" "counter-shape" marker.id
        "Inside the hide, you find the oval on the public counter. Its gray wooden face is plain, with no writing or picture. You can see its round edge without reaching for it. Through the doorway, the ledge by the road is in view; the paper card is still there. The two shapes looked alike at a distance, but the materials are different."
        "The visitor saw the wooden marker on the counter."
        :after #("counter-move")
        :pattern "check the shape of ?thing")

      (Beat "counter-view" "counter-view" counter
        "You stand back from the counter and try the view from the doorway. The oval is visible, but its plain face does not name the Spare Stool. Fia calls from outside, ‘I'll bring them in and tell them what it is.’ You answer that the marker can be seen from here. She stays near the door, ready to meet someone on the road."
        "The visitor found a view of the marker from the doorway."
        :after #("counter-shape")
        :pattern "try the doorway view at ?thing")

      (Beat "counter-end" "counter-end" counter
        "The counter holds the marker in the soft light. Outside, Fia asks Rami to tell the next person that the story was wrong. ‘I will,’ he says. Salma stands with them at the door. Fia points inside and practices the words she wants to use: ‘The Spare Stool marker is on the counter. Come and see.’"
        "The marker remains on the public counter for Fia to show."
        :after #("counter-view")
        :pattern "finish the inside plan at ?thing")

      (Beat "fia-words" "fia-words" fia.id
        "Fia thinks back to her first words on the road. ‘I said it had been taken. Rami hadn't said he'd seen anyone take it, and I didn't ask.’ She scrapes one boot on the pavement. ‘I can tell the next person I was wrong. I still want them to know where to meet me, though. That's why I was in a hurry.’"
        "Fia remembered what she repeated and why she hurried."
        :after #("hear-news")
        :pattern "remember the first words with ?thing")

      (Beat "rami-door" "rami-door" rami.id
        "Rami stands by the door and points toward the high shelf. ‘I didn't go up to it. I saw the part of the shelf that was open to my view, and I saw a gray shape lower down.’ He holds two fingers apart. ‘I joined those bits together in my head. I should have said what I saw, not what I thought happened.’"
        "Rami described the limits of his earlier view."
        :after #("trace-news")
        :pattern "revisit the doorway with ?thing")

      (Beat "salma-promise" "salma-promise" salma.id
        "Salma remembers making the promise when Fia was trying to explain where she liked to wait. ‘It was easy for me to reach the shelf and make a quick choice,’ she says. ‘I told her I'd ask first next time. Asking doesn't make the wooden marker move. It gives Fia time to tell me which place works for her.’"
        "Salma explained why she promised to ask Fia."
        :after #("recall-promise")
        :pattern "remember the promise with ?thing")

      (Beat "rami-card" "rami-card" rami.id
        "Rami remembers how light the gray oval felt in his hand. ‘I noticed, but I was already thinking it was the marker. I didn't even bend the corner until you asked me to compare it.’ He gives a small laugh. ‘A paper card can't tell me what was behind the shelf cover. I had only guessed about that.’"
        "Rami remembered the clue he missed in the paper card."
        :after #("compare-card")
        :pattern "ask about the light card with ?thing")
    )
    :rooms [road.id hide.id]
    :cast {salma.id road.id fia.id road.id rami.id road.id}
    :props {marker.id shelf
            shelf hide.id
            counter hide.id
            tray road.id
            ledge road.id
            card rami.id}
    :local {
      shelf (Entity "feature" "the keeper shelf" #("keeper shelf" "high shelf")
                    "A high shelf with a partial cover. Salma can reach the keeper space.")
      counter (Entity "feature" "the public counter" #("public counter" "counter")
                      "A counter inside the hide, below the high keeper shelf.")
      tray (Entity "feature" "the road tray" #("road tray" "tray")
                   "A shallow tray beside the public pavement.")
      ledge (Entity "feature" "the roadside ledge" #("roadside ledge" "ledge")
                    "A low ledge beside the hide door.")
      card (Entity "feature" "the gray card" #("gray card" "card")
                   "A small gray oval of paper with a bent corner.")}
    :details {road.id "Leat Road is paved. The hide door opens onto the public road."
              hide.id "The Kingfisher Bird Hide has a public counter and a high keeper shelf."
              marker.id "A small, light wooden oval, dull gray and plain on both faces."
              salma.id "Salma speaks quietly and watches the others carefully."
              fia.id "Fia has a warm voice and is quick to point out what she wants."
              rami.id "Rami speaks softly and looks closely at what is in front of him."}
    :aliases {salma.id #("salma")
              fia.id #("fia")
              rami.id #("rami")
              marker.id #("marker" "wooden marker" "wooden oval")
              hide.id #("hide" "bird hide")}
    :fixtures [marker.id shelf counter tray ledge card]
    :open-holders {counter "on" tray "on" ledge "on"}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "what did rami see" rami-view
              "what did salma promise" promise-state
              "what has fia chosen" choice-state
              "what happened to the news" news-state
              "what happened at the shelf" shelf-state}
    :village v))

(setv common #("hear the news from fia"
               "trace the news with rami"
               "where is the marker"
               "compare the card with rami"
               "where is the marker"
               "recall the promise with fia"
               "check the shelf with salma"
               "weigh the places with salma"
               "ask about waiting with fia"))

(setv walkthroughs
  {"road-end"
   (+ common #("choose the road tray with fia"
               "where is the marker"
               "ask salma to set the marker outside"
               "where is the marker"
               "read the shape of marker"
               "try the roadside view with fia"
               "finish the roadside plan with salma"))
   "counter-end"
   (+ common #("choose the inside counter with fia"
               "where is the marker"
               "ask salma to set the marker inside"
               "where is the marker"
               "go to kingfisher bird hide"
               "check the shape of marker"
               "try the doorway view at counter"
               "finish the inside plan at counter"))})

(setv optional-walkthroughs
  {"road-end"
   (+ common #("remember the first words with fia"
               "revisit the doorway with rami"
               "remember the promise with salma"
               "ask about the light card with rami"
               "what happened to the news"
               "choose the road tray with fia"
               "where is the marker"
               "ask salma to set the marker outside"
               "where is the marker"
               "read the shape of marker"
               "try the roadside view with fia"
               "finish the roadside plan with salma"))
   "counter-end"
   (+ common #("remember the first words with fia"
               "revisit the doorway with rami"
               "remember the promise with salma"
               "ask about the light card with rami"
               "what did rami see"
               "choose the inside counter with fia"
               "where is the marker"
               "ask salma to set the marker inside"
               "where is the marker"
               "go to kingfisher bird hide"
               "check the shape of marker"
               "try the doorway view at counter"
               "finish the inside plan at counter"))})
