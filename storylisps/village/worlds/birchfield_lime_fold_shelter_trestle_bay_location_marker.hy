"Anwar's quiet marker and Naji's missing tick."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "lime-fold-shelter-trestle-bay-location-marker")
      shelter (v.fact "lime-fold-shelter")
      bay (v.fact "lime-fold-shelter-trestle-bay")
      street (v.fact "orchard-bank")
      road (v.fact "lime-fold")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      bell "trestle-cue-bell"
      shelf "trestle-cue-shelf"
      stand "trestle-cue-stand")

(assert (and (= (marker.one "owner") shelter.id)
             (= (marker.one "kept-at") bay.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "sound") "none")
             (marker.allowed? "shift" anwar.id)))
(assert (and (= (get shelter.fields "access") "public")
             (= (get bay.fields "access") "public")
             (= (get bay.fields "setting") "inside")))
(assert (and (= (shelter.one "street") street.id)
             (in bay.id (street.targets "places"))
             (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (in anwar.id (naji.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("lime-fold-shelter-trestle-bay-location-marker"
                     "lime-fold-shelter"
                     "lime-fold-shelter-trestle-bay"
                     "orchard-bank"
                     "lime-fold"
                     "anwar-hess"
                     "naji-hess"
                     "mae-cole"))

(defn marker-place [w]
  (at-item w marker.id))

(defn bell-place [w]
  (at-item w bell))

(defn cue-state [w]
  (cond
    (in "set-marker" w.story)
      "The tan marker is on the stand outside. It is a sight cue for the shelter entrance, not a written sign for Trestle Bay."
    (in "set-bell" w.story)
      "The bell is on the stand outside. It is a sound cue only when someone rings it."
    (in "choose-sight" w.story)
      "Mae chose the sight cue for the test. The marker has not been set outside yet."
    (in "choose-sound" w.story)
      "Naji chose the sound cue for the test. The bell has not been set on the stand yet."
    (in "compare-cues" w.story)
      "A visible marker and a bell are both possible. No cue has been chosen."
    True
      "No new cue has been chosen."))

(defn naji-heard [w]
  (cond
    (in "sound-trial" w.story)
      "In the later test Naji heard the bell from the stand. Earlier, he heard Mae's ring but turned toward the cart."
    (in "naji-turn" w.story)
      "Naji heard Mae's ring, but the clatter of the cart led him to turn the wrong way."
    (in "try-bell" w.story)
      "Naji heard a ring among the clatter of the cart. He has not yet said which way he turned."
    True
      "Naji has not yet heard Mae try the bell."))

(defn mae-notice [w]
  (cond
    (in "sight-trial" w.story)
      "In the sight test Mae saw Naji find the tan marker on the stand. Earlier, she saw him turn toward the cart after her ring."
    (in "sound-trial" w.story)
      "In the sound test Mae saw Naji turn toward the stand after the bell rang. Earlier, he turned toward the cart."
    (in "try-bell" w.story)
      "Mae saw Naji turn toward the cart after she rang the bell."
    True
      "Mae has not yet tried the bell for Naji."))

(setv story-type
  (connected-story
    "Naji and the Missing Tick"
    street.id
    "On Orchard Bank, Naji is counting under his breath. A cart clatters past Lime Fold Shelter, and he stops at four. ‘There! No, that was a wheel.’ He is trying to find the shelter by its familiar clock sound, but he can't pick out the tick from the street. A little bell swings in his hand. Anwar and Mae are watching. The shelter entrance is close, but Naji wants a cue he can find for himself."
    "Help Naji and the others try a sight cue or a sound cue for the shelter entrance."
    {"sight-end" #("marker-outside"
                    "The plain marker stays on the stand for this short visit. The bell remains with Mae.")
     "sound-end" #("bell-outside"
                    "The bell stays on the stand for this short visit. The marker remains on its shelf in Trestle Bay.")}
    #(
      (Beat "catch-count" "catch-count" naji.id
        "Naji holds up a finger. ‘One, two, three, four.’ He waits, his head turned toward the shelter. A wheel knocks against the paving and he starts again. ‘I know the clock is in there. I just can't find its tick from here today.’ He wants to come back along the street and find the entrance without being led by the arm."
        "Naji wants a cue he can find for himself."
        :pattern "catch the count with ?thing")

      (Beat "bell-fall" "bell-fall" naji.id
        "You listen with Naji. The cart rattles again, and he lifts the little bell, hoping to hear it against the noise. His fingers slip. The bell drops onto the paving with a bright clink and rolls to a stop near the stand. Naji looks steadily at it. ‘That was louder than I meant.’ Anwar watches the cart pass before anyone reaches down."
        "Naji dropped the bell onto the paving."
        :after #("catch-count")
        :reveal #(#(bell street.id))
        :pattern "listen with ?thing")

      (Beat "lift-bell" "lift-bell" bell
        "You bend and lift the bell by its round handle. The metal is cool, and the piece inside gives a tiny click against the side. Naji holds out his hand, then stops. ‘Could you give it to Mae? I want to turn away and see if I can tell where the sound comes from.’ Mae steps nearer, ready to take it."
        "You lifted the bell for Mae's test."
        :after #("bell-fall")
        :reveal #(#(bell "pack"))
        :pattern "lift ?thing carefully")

      (Beat "try-bell" "try-bell" mae.id
        "You hand the bell to Mae. Naji turns away, and she gives it one quick ring. At the same moment the cart gives another clatter farther along the road. Naji turns toward the cart. ‘Found it!’ he says, pointing. Mae gives him a surprised look. The bell is in her hand on the other side of him. She doesn't ring it again yet."
        "Mae rang the bell; Naji turned toward the cart."
        :after #("lift-bell")
        :carry #(bell)
        :reveal #(#(bell mae.id))
        :pattern "try the bell with ?thing")

      (Beat "naji-turn" "naji-turn" naji.id
        "Naji looks from his pointing hand to Mae. ‘Oh. I heard it, but I followed the wrong sound.’ Both sides of his face go warm. Mae says, ‘You were quick, though. I nearly thought you were right.’ He laughs and asks for another chance with a little more time between the cart and the bell. He still wants to find the entrance without anyone pulling him along."
        "Naji noticed that he followed the sound of the cart."
        :after #("try-bell")
        :pattern "ask ?thing about the turn")

      (Beat "marker-plan" "marker-plan" anwar.id
        "Anwar points toward the shelter. ‘There's a small wooden marker kept on the high shelf in Trestle Bay. I can shift it.’ It is plain, he says, with no picture or writing, and it doesn't make a sound. He thinks its tan face might be easy to pick out on the dark stand outside. He hasn't brought it from the shelf."
        "Anwar offered to shift the plain wooden marker."
        :after #("naji-turn")
        :pattern "ask ?thing about the marker")

      (Beat "compare-cues" "compare-cues" mae.id
        "Mae holds the bell still. ‘We could put this on the stand, and someone could ring it when Naji comes near. Or Anwar could set the marker there, where Naji can see it without waiting for a sound.’ Naji squints at the stand. The marker would show the entrance, not give the name of the bay. Both ideas need a real test."
        "Mae offered a sight test and a sound test."
        :after #("marker-plan")
        :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" mae.id
        "‘Let's try the bit of wood,’ Mae says. ‘My bell can wait in my hand.’ Naji likes the idea of a cue that stays there while he looks. Anwar nods toward the shelter, but doesn't go in yet. The marker is still on its shelf, and the stand is still bare. You can ask him to fetch it for the test."
        "Mae chose the sight test; nothing was moved by the choice."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the sight cue with ?thing")

      (Beat "fetch-marker" "fetch-marker" anwar.id
        "Anwar goes into the public shelter and reaches the keeper's high shelf in Trestle Bay. He brings out the small oval marker in his hand. Its tan wood has a gray edge, and both faces are plain. ‘No arrow,’ he says. ‘We'll use it to show the entrance, not pretend it tells you which bay is inside.’ The stand outside is still empty."
        "Anwar fetched the marker from the shelf."
        :after #("choose-sight")
        :reveal #(#(marker.id anwar.id))
        :pattern "fetch the marker with ?thing")

      (Beat "set-marker" "set-marker" anwar.id
        "You point to the top of the stand. Anwar lays the marker there with its tan face upward. Against the dark wood it is easy to pick out from nearby, though it carries no words. He takes his hand away. Mae keeps the bell quiet while Naji turns toward the other end of the street, ready to try finding the stand."
        "Anwar placed the marker on the outside stand."
        :after #("fetch-marker")
        :reveal #(#(marker.id stand))
        :pattern "set the marker with ?thing")

      (Beat "sight-trial" "sight-trial" naji.id
        "Naji takes a few steps along the pavement, turns, and looks back. He passes over the green trim, then points at the tan oval. ‘There. That wasn't the clock, but I can see it.’ Mae asks him to come nearer and look again; the marker is still on the stand. Anwar tells him the way from the entrance to Trestle Bay inside."
        "Naji found the marker by sight."
        :after #("set-marker")
        :pattern "test the sight cue with ?thing")

      (Beat "sight-end" "sight-end" mae.id
        "Mae gives the bell a rest against her coat. ‘A quiet answer for a noisy afternoon,’ she says. Naji looks once more at the marker, then at the shelter entrance beside it. He can leave the clock alone for now. Anwar agrees to leave the marker on the stand for this short visit and put it back on its shelf afterward."
        "The marker remains visible outside for the visit."
        :after #("sight-trial")
        :pattern "finish the sight test with ?thing")

      (Beat "choose-sound" "choose-sound" naji.id
        "Naji shakes his head at the thought of looking for the marker. ‘I want another try with the bell. This time, please wait for that cart to get farther away.’ Mae smiles and holds the bell steady. Anwar leaves the marker on its shelf. The bell hasn't gone onto the stand yet; Naji points to the place where he would like it."
        "Naji chose the sound test; nothing was moved by the choice."
        :after #("compare-cues")
        :group "cue-choice"
        :pattern "choose the sound cue with ?thing")

      (Beat "set-bell" "set-bell" mae.id
        "Mae sets the bell on the stand where Naji pointed. Its handle leans a little, and the metal makes a soft click against the wood. She takes her hand away. The cart is farther along Orchard Bank now. ‘I won't ring until you're ready,’ she says. Anwar stays by the entrance; he hasn't fetched the marker from Trestle Bay."
        "Mae placed the bell on the outside stand."
        :after #("choose-sound")
        :reveal #(#(bell stand))
        :pattern "set the bell with ?thing")

      (Beat "ready-sound" "ready-sound" naji.id
        "Naji takes a few steps along the pavement and turns his back to the stand. ‘All right. One ring, please, and give me a moment.’ Mae waits until the clatter of the cart has grown faint. Anwar watches Naji rather than pointing. The bell is still on the stand; Mae holds a finger near it, ready for the small tap Naji requested."
        "Naji prepared to listen for one ring."
        :after #("set-bell")
        :pattern "ready the listening test with ?thing")

      (Beat "sound-trial" "sound-trial" naji.id
        "At your nod, Mae taps the bell where it rests on the stand. A clear ring carries across the short space. Naji waits, then turns toward the stand instead of the cart. ‘There you are,’ he says. He walks back and sees the bell on the wood. Mae grins. ‘That one had a little more room around it.’"
        "Naji turned toward the bell in the later test."
        :after #("ready-sound")
        :pattern "test the sound cue with ?thing")

      (Beat "sound-end" "sound-end" mae.id
        "Mae leaves the bell on the stand for the short visit. ‘I can ring when you're coming back,’ she tells Naji. ‘It won't do it by itself.’ He says that will do for today and asks her for one more ring when he is ready to return. Anwar stays by the entrance, and the plain marker remains on its shelf."
        "The bell remains on the stand for the visit."
        :after #("sound-trial")
        :pattern "finish the sound test with ?thing")

      (Beat "clock-memory" "clock-memory" naji.id
        "‘I used to hear the tick before I saw the door,’ Naji says. He taps a slow beat on his sleeve, then lets his hand fall. ‘I liked knowing where I was before I looked up.’ He doesn't know whether the clock can be heard from the same place every day. What he misses is that small, familiar sound among the street sounds."
        "Naji described the familiar clock sound."
        :after #("catch-count")
        :pattern "ask ?thing about the tick")

      (Beat "plain-wood" "plain-wood" anwar.id
        "Anwar traces an oval in the air. ‘The marker is wood, with a gray edge. Both sides are plain.’ He smiles at Mae. ‘If it had an arrow, we'd have to take care which way it pointed. This one can't tell anyone a direction on its own.’ He wants Naji to know what the marker can show before deciding whether to use it."
        "Anwar described the plain faces of the marker."
        :after #("marker-plan")
        :pattern "ask ?thing about the wood")

      (Beat "street-sounds" "street-sounds" mae.id
        "Mae listens for a moment. Shoes scuff the paving, and a wheel gives a last faint rattle down the road. ‘A sound can be just the thing,’ she says, ‘but it has to happen while you're listening. A thing you can see can wait for your eyes.’ She gives Naji a quick smile. ‘And either way, you get to tell us what you found.’"
        "Mae described the difference between the two cues."
        :after #("compare-cues")
        :pattern "ask ?thing about the street sounds")
      )
    :rooms [street.id road.id bay.id]
    :cast {anwar.id street.id naji.id street.id mae.id street.id}
    :props {marker.id shelf
            bell naji.id
            shelf bay.id
            stand street.id}
    :local {bell (Entity "item" "the small bell" #("bell")
                         "A small hand bell with a round handle.")
            shelf (Entity "feature" "the high shelf" #("shelf")
                          "A high shelf for the keeper in Trestle Bay.")
            stand (Entity "feature" "the dark stand" #("stand")
                          "A low wooden stand near the shelter entrance.")}
    :details {marker.id "A small tan oval of plain wood with gray trim."
              street.id "The paved street runs past the shelter entrance."
              road.id "Lime Fold joins Orchard Bank."
              bay.id "Trestle Bay is inside Lime Fold Shelter."}
    :aliases {anwar.id #("anwar")
              naji.id #("naji")
              mae.id #("mae")
              marker.id #("marker")}
    :fixtures [marker.id bell shelf stand]
    :open-holders {shelf "on" stand "on"}
    :answers {"where is the marker" marker-place
              "where is the bell" bell-place
              "what is the cue" cue-state
              "what did naji hear" naji-heard
              "what did mae notice" mae-notice}
    :village v))

(setv common
  #("catch the count with naji"
    "where is the marker"
    "where is the bell"
    "listen with naji"
    "where is the bell"
    "lift bell carefully"
    "where is the bell"
    "try the bell with mae"
    "where is the bell"
    "what did mae notice"
    "ask naji about the turn"
    "what did naji hear"
    "ask anwar about the marker"
    "compare the cues with mae"
    "what is the cue"
    "where is the marker"
    "where is the bell"))

(setv sight-route
  #("choose the sight cue with mae"
    "what is the cue"
    "where is the marker"
    "fetch the marker with anwar"
    "where is the marker"
    "set the marker with anwar"
    "where is the marker"
    "what is the cue"
    "test the sight cue with naji"
    "what did mae notice"
    "finish the sight test with mae"))

(setv sound-route
  #("choose the sound cue with naji"
    "what is the cue"
    "where is the bell"
    "set the bell with mae"
    "where is the bell"
    "what is the cue"
    "ready the listening test with naji"
    "test the sound cue with naji"
    "what did naji hear"
    "what did mae notice"
    "finish the sound test with mae"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
    (+ common
       #("ask naji about the tick"
         "ask anwar about the wood"
         "ask mae about the street sounds"
         "go to lime fold"
         "go to orchard bank")
       sight-route)
   "sound-end"
    (+ common
       #("ask naji about the tick"
         "ask anwar about the wood"
         "ask mae about the street sounds"
         "go to lime fold"
         "go to orchard bank")
       sound-route)})
