"One green marker has two appointments on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "hazelcross-clock-room-queue-porch-location-marker")
      clock-room (v.fact "hazelcross-clock-room")
      porch (v.fact "hazelcross-clock-room-queue-porch")
      lane (v.fact "clock-lane")
      huw (v.fact "huw-lang")
      inez (v.fact "inez-vega")
      huw-pronouns (get huw.fields "pronouns")
      inez-pronouns (get inez.fields "pronouns"))

(assert (and (= (marker.one "owner") clock-room.id)
             (= (marker.one "kept-at") porch.id)
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "shift" huw.id)
             (marker.allowed? "lend" huw.id)
             (not (marker.allowed? "take" huw.id))))
(assert (and (= (get porch.fields "access") "public")
             (= (get porch.fields "setting") "outside")
             (= (get (get porch.slots "shelf") "access") "keeper")
             (= (get (get porch.slots "counter") "access") "public")))
(assert (and (= (lane.attribute "access") "open")
             (in lane.id (porch.targets "street"))))
(assert (and (= huw-pronouns "he")
             (= inez-pronouns "she")
             (in inez.id (huw.targets "neighbor"))
             (= (get clock-room.fields "access") "staff")))

(setv entry-room lane.id
      anchor-facts #("hazelcross-clock-room-queue-porch-location-marker"
                     "hazelcross-clock-room"
                     "hazelcross-clock-room-queue-porch"
                     "clock-lane"
                     "huw-lang"
                     "inez-vega")
      shelf "green-appointment-shelf"
      counter "green-appointment-counter"
      post "green-appointment-post"
      ledge "green-appointment-ledge"
      card "green-appointment-card")

(defn marker-place [w]
  (setv place (.get w.positions marker.id)
        card-place (.get w.positions card))
  (cond
    (= place shelf)
      "The marker is on the keeper's high shelf at Queue Porch; you can't see it from the lane."
    (and (= place counter) (= card-place counter))
      "The marker is on the public counter, under Inez's card. The card hides it."
    True (at-item w marker.id)))

(defn card-place [w]
  (setv place (.get w.positions card))
  (cond
    (= place inez.id) "Inez has her card."
    (= place counter) "The card is on the counter, covering the marker."
    (= place ledge) "The card is on the little ledge, away from the marker."
    True (at-item w card)))

(defn first-appointment [w]
  (cond
    (in "first-signal" w.story)
      "Inez saw her friend notice the green marker and stop at the porch."
    (in "uncover" w.story)
      "The marker is visible again, but Inez hasn't seen her friend notice it yet."
    (in "cover" w.story)
      "Inez's card is hiding the marker. Her friend hasn't had the signal."
    (in "first-place" w.story)
      "Huw has set the marker out for Inez, but her friend hasn't had the signal yet."
    (in "promise" w.story)
      "You promised Inez the marker would stay out until her friend saw it."
    True "Inez hasn't yet told you what she needs the marker to do."))

(defn second-appointment [w]
  (cond
    (in "post-end" w.story)
      "Huw has his queue point at the post."
    (in "counter-end" w.story)
      "Huw has his queue point at the counter."
    (in "post-place" w.story)
      "Huw has placed the marker on the post for the later group."
    (in "counter-place" w.story)
      "Huw has placed the marker on the counter for the later group."
    (in "choose-post" w.story)
      "The post has been chosen; Huw hasn't placed the marker there yet."
    (in "choose-counter" w.story)
      "The counter has been chosen; Huw hasn't placed the marker there yet."
    (in "later-need" w.story)
      "Huw needs the marker for a later group, but its place hasn't been chosen."
    (in "first-signal" w.story)
      "Inez has had her signal. Huw hasn't explained his later need yet."
    True "Huw is waiting for Inez's signal before using the marker for his later group."))

(defn card-mistake [w]
  (cond
    (in "uncover" w.story)
      "Inez put her card over the marker by mistake. You moved the card away."
    (in "cover" w.story)
      "Inez put her card over the marker by mistake; it is still there."
    True "Inez hasn't put her card over the marker."))

(defn chosen-place [w]
  (cond
    (in "choose-post" w.story) "You chose the post for Huw's later group."
    (in "choose-counter" w.story) "You chose the counter for Huw's later group."
    True "You haven't chosen a place for Huw's later group."))

(setv story-type
  (connected-story
    "Inez's Card and the Green Oval"
    lane.id
    "A green card is not the surprise. The surprise is Inez Vega calling, ‘Don't put it away yet!’ as Huw Lang reaches the Clock Room porch. She needs the small green location marker before a friend comes along the lane. Huw needs that same marker a little later. He turns to you, one hand on the porch post. ‘Can you help us keep both times straight?’"
    "Keep the marker visible for Inez's friend first, then help Huw set it out for his later group."
    {"counter-end" #("counter-point" "The green marker remains on the public counter for Huw's later group.")
     "post-end" #("post-point" "The green marker remains on the post for Huw's later group.")}
    #(
      (Beat "reach-porch" "reach-porch" huw.id
        "Huw stops so suddenly that Inez almost walks into him. ‘First Inez, then me,’ he says in a low voice. ‘I can get the marker from its shelf.’ He goes to the porch with Inez, lifts the small oval from the keeper's high shelf and holds it in his hand. He looks back toward you. ‘Come and see where she wants it.’"
        "Huw brought the marker from its shelf and holds it at the porch."
        :reveal #(#(huw.id porch.id) #(inez.id porch.id) #(marker.id huw.id))
        :pattern "catch ?thing at the lane")

      (Beat "promise" "promise-first" inez.id
        "Inez points down the lane. ‘My friend knows to look for green, but she doesn't know which porch is mine for today. If the marker stays where she can see it, she'll stop here.’ She presses a card against her coat. You promise not to have the marker moved for Huw's later group until her friend has seen it. Inez smiles. ‘That's the part I needed.’"
        "You promised Inez the first use of the marker."
        :after #("reach-porch")
        :pattern "promise ?thing the first signal")

      (Beat "first-place" "first-place" huw.id
        "Huw sets the green wooden oval on the public counter, with its plain face upward. Its round edge catches a little light. ‘There. I can move it again after her friend has seen it.’ Inez looks along the lane, then at the counter. From here the green shows against the pale surface. Huw takes his hand away and lets you judge the view."
        "Huw placed the marker on the counter for Inez."
        :after #("promise")
        :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set out the first signal")

      (Beat "cover" "cover-marker" inez.id
        "Inez takes out her card and lays it on the counter to show you the name she has written. ‘I thought I'd hold this up too,’ she says. The card lands squarely over the little oval. She steps back and looks down the lane, pleased with both ideas. Huw opens his mouth, then waits for you to see what has happened to the green."
        "Inez accidentally covered the marker with her card."
        :after #("first-place")
        :reveal #(#(card counter))
        :pattern "read the name with ?thing")

      (Beat "uncover" "uncover-marker" inez.id
        "You lift Inez's card by one corner and set it on the little ledge beside her. The green oval appears again, still on the counter. Inez leans close, then gives a short laugh. ‘I was so busy showing you the name that I hid the thing she was meant to see.’ She leaves the card on the ledge and watches the lane with you."
        "You moved the card to the ledge and uncovered the marker."
        :after #("cover")
        :reveal #(#(card ledge))
        :pattern "clear the green for ?thing")

      (Beat "first-signal" "first-signal" inez.id
        "A woman at the far end of the lane raises a hand. Inez raises hers in answer. The woman looks toward the green oval, points at it and stops by the porch. ‘She saw it,’ Inez says, with a breath, no longer worried. ‘I can go to her in a moment.’ She turns to Huw. ‘You've waited for me. It's your turn now.’"
        "Inez's friend saw the marker and stopped at the porch."
        :after #("uncover")
        :pattern "watch for the friend with ?thing")

      (Beat "recover-marker" "recover-marker" huw.id
        "Huw lifts the oval from the counter and holds it while Inez gives her friend a little wave. ‘Thank you for waiting until she saw it,’ he tells you. The counter is clear now; the card is still on the ledge. Huw turns the marker over. Both faces are plain. ‘For my group, the place matters more than which way up it is.’"
        "Huw picked up the marker after Inez's friend saw it."
        :after #("first-signal")
        :reveal #(#(marker.id huw.id))
        :pattern "release the first signal to ?thing")

      (Beat "later-need" "later-need" huw.id
        "Huw expects a small group later, and he wants the marker to show where their queue should begin. ‘The counter is easy to see from the porch. The top of the post is easier to see from the lane,’ he says. Inez studies both. ‘I needed the counter for my friend. Your group may come from a different way.’ Huw asks you to choose a place."
        "Huw needs the marker to show the later group's queue point."
        :after #("recover-marker")
        :pattern "weigh the later view with ?thing")

      (Beat "choose-counter" "choose-counter" huw.id
        "You choose the counter. Huw follows your pointing hand and nods. ‘They'll see it once they reach the porch. I like having a broad place under it.’ Inez says the counter was clear enough for the signal from her friend once the card was out of the way. Huw is still holding the marker; choosing the counter hasn't put it there."
        "You chose the counter for the later group."
        :after #("later-need")
        :group "later-place"
        :pattern "choose the counter for ?thing")

      (Beat "counter-place" "counter-place" huw.id
        "Huw carries the oval to the public counter and sets it down where the green face is clear. He leaves space beside it. The card stays on the ledge, and the marker no longer rests in his hand. ‘That will be our point,’ he says. Inez looks from the marker to the lane, then walks a step toward the counter to try the view."
        "Huw placed the marker on the counter for the later group."
        :after #("choose-counter")
        :reveal #(#(marker.id counter))
        :pattern "set the counter point with ?thing")

      (Beat "counter-view" "counter-view" inez.id
        "Inez stands at the edge of the porch and looks toward the counter. ‘I can see the green from here. From farther down the lane, I'd need to come closer.’ Huw listens rather than moving it at once. The counter gives the oval a broad, steady place, and the ledge keeps the card apart from it. Inez returns to stand beside you."
        "Inez tested the view of the counter from the porch edge."
        :after #("counter-place")
        :pattern "try the counter view with ?thing")

      (Beat "counter-end" "counter-finish" huw.id
        "Huw looks at the clear counter and then down the lane. ‘I'll meet them near the porch, so they can come close enough to see it.’ He leaves the marker on the counter. Inez picks up her end of the conversation with her waiting friend and smiles at the little oval. ‘It has had more to do this morning than my boots,’ she says quietly."
        "The marker remains on the counter for Huw's group."
        :after #("counter-view")
        :pattern "settle the counter point with ?thing")

      (Beat "choose-post" "choose-post" huw.id
        "You choose the top of the post. Huw follows your pointing hand and looks along the lane. ‘They may see it before they reach the porch,’ he says. Inez agrees that the green should show against the wood there. Huw keeps the oval in his hand while he considers the small flat top. The choice has not moved the marker yet."
        "You chose the post for the later group."
        :after #("later-need")
        :group "later-place"
        :pattern "choose the post for ?thing")

      (Beat "post-place" "post-place" huw.id
        "Huw sets the marker flat on the post top. He moves the small oval to the center, lifts his fingers and watches it stay. From the lane its green face stands out against the wood. The counter is empty, and Inez's card remains on the ledge. ‘It fits,’ he says. Inez takes a careful step toward the lane for another look."
        "Huw placed the marker on the post for the later group."
        :after #("choose-post")
        :reveal #(#(marker.id post))
        :pattern "set the post point with ?thing")

      (Beat "post-view" "post-view" inez.id
        "Inez looks back from the lane side of the porch. ‘That's easy to find from here,’ she says. She moves nearer and sees that the oval is still flat on the post. Huw points out the narrower top; he will be nearby when his group comes. Inez glances at her card on the ledge. ‘And nothing is sitting on the green this time.’"
        "Inez tested the view of the post from the lane side."
        :after #("post-place")
        :pattern "try the post view with ?thing")

      (Beat "post-end" "post-finish" huw.id
        "Huw leaves the green oval in the center of the post for his group. ‘I'll stand near it when they come,’ he says, looking once more at the little flat top. Inez turns toward her waiting friend, then looks back at the marker. ‘It has had more to do this morning than my boots,’ she says quietly. Huw's quick smile answers her."
        "The marker remains on the post for Huw's group."
        :after #("post-view")
        :pattern "settle the post point with ?thing")

      (Beat "marker-details" "marker-details" huw.id
        "Huw describes the marker while you look at the porch. ‘Small, green, wooden, with a round edge. Both faces are plain. The Clock Room owns it, and it's kept on the porch shelf.’ He smiles. ‘It doesn't say anyone's name. That's why I want people to know which place it is showing.’ He lets you decide whether the shape is easy to remember."
        "Huw described the Clock Room's green wooden marker."
        :after #("reach-porch")
        :pattern "hear the marker details from ?thing")

      (Beat "inez-plan" "inez-plan" inez.id
        "‘My friend and I agreed on green,’ Inez says. ‘I wanted her to find the porch without having to ask at every door.’ She touches her coat where she had kept the card. ‘The name on the card was my extra idea. I didn't think about how much of a small oval a card can cover.’ Her voice is soft, but her eyes are bright."
        "Inez explained why she asked her friend to look for green."
        :after #("cover")
        :pattern "hear the green plan from ?thing")

      (Beat "huw-work" "huw-work" huw.id
        "Huw says his work is binding books. He holds his hands a little apart as if a book were between them. ‘A plain piece can be useful without any writing on it. But people have to know where to look.’ He glances toward Inez and smiles. ‘I was thinking about my later group. She was thinking about one friend. Both are worth a little time.’"
        "Huw spoke about his work and the plain marker."
        :after #("reach-porch")
        :pattern "hear about binding from ?thing")

      (Beat "inez-witness" "inez-witness" inez.id
        "Inez remembers the moment she put down her card. ‘I saw the name I'd written. I didn't see the green disappear underneath until you moved the card.’ She presses her fingertips together. ‘I was wrong to think both would show from the lane.’ She looks toward her friend and gives a small wave, glad that the mistake was found in time."
        "Inez described what she noticed during her mistake."
        :after #("first-signal")
        :pattern "hear what disappeared from ?thing")

      (Beat "huw-shelf" "huw-shelf" huw.id
        "Huw points toward the high shelf where the marker is kept. ‘That shelf is for the keeper. The public counter is lower, and the post is out here too.’ He rubs a thumb against his palm. ‘I can shift the marker when it's needed. You don't have to reach up there for me.’ Beyond him, the lane is bright and quiet."
        "Huw explained the shelf and the two outside places."
        :after #("reach-porch")
        :pattern "hear about the high shelf from ?thing")
    )
    :rooms [lane.id porch.id clock-room.id]
    :closed [clock-room.id]
    :cast {huw.id lane.id inez.id lane.id}
    :props {marker.id shelf
            shelf porch.id
            counter porch.id
            post porch.id
            ledge porch.id
            card inez.id}
    :local {
      shelf (Entity "feature" "keeper shelf" #("shelf")
        "A high shelf for the keeper at Queue Porch.")
      counter (Entity "feature" "public counter" #("counter")
        "The public counter has a broad surface.")
      post (Entity "feature" "porch post" #("post")
        "A wooden post with a small flat top.")
      ledge (Entity "feature" "little ledge" #("ledge")
        "A little ledge beside the counter.")
      card (Entity "feature" "name card" #("card")
        "Inez's card has a name on it.")
    }
    :fixtures [marker.id shelf counter post ledge card]
    :open-holders {counter "on" post "on" ledge "on"}
    :holder-covers {counter card}
    :aliases {huw.id #("huw")
              inez.id #("inez")
              marker.id #("marker" "green marker" "oval")}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "has inez had her signal" first-appointment
              "what does huw need" second-appointment
              "what happened to the marker" card-mistake
              "which place was chosen" chosen-place}
    :village v))

(setv common
  #("catch huw at the lane"
    "where is the marker"
    "go to queue porch"
    "promise inez the first signal"
    "where is the marker"
    "ask huw to set out the first signal"
    "where is the marker"
    "read the name with inez"
    "where is the marker"
    "clear the green for inez"
    "where is the marker"
    "watch for the friend with inez"
    "where is the marker"
    "release the first signal to huw"
    "where is the marker"
    "weigh the later view with huw"))

(setv counter-route
  #("choose the counter for huw"
    "where is the marker"
    "set the counter point with huw"
    "where is the marker"
    "try the counter view with inez"
    "settle the counter point with huw"))

(setv post-route
  #("choose the post for huw"
    "where is the marker"
    "set the post point with huw"
    "where is the marker"
    "try the post view with inez"
    "settle the post point with huw"))

(setv walkthroughs
  {"counter-end" (+ common counter-route)
   "post-end" (+ common post-route)})

(setv long-common
  (+ common
     #("hear the marker details from huw"
       "hear the green plan from inez"
       "hear about binding from huw"
       "hear what disappeared from inez"
       "hear about the high shelf from huw"
       "has inez had her signal"
       "what does huw need"
       "where is the card")))

(setv optional-walkthroughs
  {"counter-end" (+ long-common counter-route)
   "post-end" (+ long-common post-route)})
