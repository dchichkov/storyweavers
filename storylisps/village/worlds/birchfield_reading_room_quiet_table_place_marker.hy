"A paper boat and a quiet island on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "birchfield-reading-room-quiet-table-place-marker")
      reading-room (v.fact "birchfield-reading-room")
      table (v.fact "birchfield-reading-room-quiet-table")
      street (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      shelf "island-play-high-shelf"
      boat "island-play-paper-boat"
      board "island-play-card-board"
      quay "island-play-quay-card")

(assert (and (= (marker.one "owner") reading-room.id)
             (= (marker.one "kept-at") table.id)
             (= (marker.attribute "base") "clay")
             (= (marker.attribute "shape") "oval")))
(assert (and (marker.allowed? "lend" iona.id)
             (marker.allowed? "shift" iona.id)))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get oona.fields "pronouns") "she")
             (= (get oona.fields "group") "child")))
(assert (and (= (street.attribute "access") "open")
             (= (reading-room.one "street") street.id)
             (in reading-room.id (street.targets "buildings"))))
(assert (and (= (get table.fields "setting") "inside")
             (= (get table.fields "access") "public")
             (= (table.one "building") reading-room.id)))

(setv entry-room street.id
      anchor-facts #("birchfield-reading-room-quiet-table-place-marker"
                     "birchfield-reading-room"
                     "birchfield-reading-room-quiet-table"
                     "birch-walk"
                     "iona-bell"
                     "lee-bell"
                     "oona-bell"))

(defn boat-place [w]
  (at-item w boat))

(defn marker-place [w]
  (at-item w marker.id))

(defn wind-story [w]
  (cond
    (in "recover-boat" w.story)
      "Oona blew on the boat. It slipped into the street, and you caught it for her."
    (in "test-wind" w.story)
      "Oona blew on the boat. It slipped into the street."
    (in "catch-boat" w.story)
      "You caught the boat after the breeze sent it into the street. Oona has not tested her own wind yet."
    True
      "A breeze sent Oona's paper boat into the street."))

(defn island-plan [w]
  (cond
    (in "return-island" w.story)
      "Lee's island journey is over. Iona has the marker."
    (in "lend-island" w.story)
      "Iona has lent the marker to Oona for the dock game."
    (in "choose-island" w.story)
      "You chose Lee's journey around the island."
    (in "choose-quay" w.story)
      "You chose Oona's journey to the dock."
    (in "compare-routes" w.story)
      "Lee offers a journey around the island; Oona offers a landing at the dock."
    (in "invent-journey" w.story)
      "Oona wants the paper boat to find a quiet island."
    True
      "Oona has not told you her whole journey yet."))

(defn loan-plan [w]
  (cond
    (in "return-island" w.story)
      "Iona took the marker back from Lee."
    (in "lend-island" w.story)
      "Iona lent the marker to Oona for the dock game."
    (in "lift-from-quay" w.story)
      "Iona has lifted the marker from the dock card. She has not lent it to Oona again yet."
    (in "dock-island" w.story)
      "Iona set the marker on the dock card after Oona handed it back."
    (in "raise-quay" w.story)
      "Iona lent the marker to Oona for the landing."
    (in "raise-island" w.story)
      "Iona lent the marker to Lee for the island journey."
    (in "stage-island" w.story)
      "Iona set the marker on the card board. It has not yet gone to either child."
    (in "fetch-marker" w.story)
      "Iona brought the marker out and has it in her hand."
    (in "ask-loan" w.story)
      "Iona agreed to bring the marker out for the game. She has not fetched it yet."
    True
      "Iona has not agreed to bring the marker out for the game."))

(defn boat-test [w]
  (cond
    (in "recover-boat" w.story)
      "The paper boat got away during Oona's wind test. You caught it for her."
    (in "test-wind" w.story)
      "The paper boat got away during Oona's wind test."
    (in "invent-journey" w.story)
      "Oona has a journey in mind, but she has not tested her wind."
    True
      "Oona has not yet described a test for the boat."))

(setv story-type
  (connected-story
    "Oona's Island on Birch Walk"
    street.id
    "A paper boat skips off the pavement and turns in the air. Oona reaches for it, but a breeze has sent it into the quiet street. Lee calls, ‘The sea is running away!’ Iona starts toward the boat and stops when she sees you are closer. Oona holds out both hands, ready for the little boat if you can catch it."
    "Catch the boat, join Oona's journey, and choose what happens to its island."
    {"return-island" #("island-returned" "Iona holds the place marker. Lee's boat journey around the island is over.")
     "lend-island" #("island-lent" "Oona holds the place marker on loan from Iona for the dock game.")}
    #(
      (Beat "catch-boat" "catch-boat" oona.id
        "You step forward and catch the paper boat before the breeze can carry it farther. Its folded sides have come apart a little. Oona takes it from your hands and presses the sides together with her thumbs. ‘It was going to the sea,’ she says. Lee points at the dry paving. ‘A very big sea, if you're that small.’ Oona gives them a quick smile."
        "You caught the boat and gave it to Oona."
        :reveal #(#(boat oona.id))
        :pattern "catch the boat for ?thing")

      (Beat "invent-journey" "invent-journey" oona.id
        "Oona holds the boat at eye level. ‘It's going to an island where everyone can hear a story,’ she says. ‘But it can't find the island yet.’ She moves the boat slowly over her hand. Lee offers to be the person who calls out the way. Oona says you can be the person who decides which way the boat goes."
        "Oona invented an island journey and gave you a part."
        :after #("catch-boat")
        :pattern "hear the journey from ?thing")

      (Beat "test-wind" "test-wind" oona.id
        "‘I can make the wind,’ Oona says. She gives the boat a strong puff. It jumps out of her hand, turns once, and lands on the street again. Oona looks at her empty fingers. Lee starts to laugh, then sees her face. ‘Oh. The wind was too big,’ they say. Oona nods. She hadn't meant to send her boat away."
        "Oona's strong puff sent the boat into the street."
        :after #("invent-journey")
        :reveal #(#(boat street.id))
        :pattern "test the wind with ?thing")

      (Beat "recover-boat" "recover-boat" oona.id
        "You catch the boat again and carry it back to Oona. One corner is bent, but the folds still hold. She takes it carefully and smooths the corner against her palm. ‘Little wind next time,’ she says. Lee gives a tiny puff at their own hand, and Oona copies them. This time she keeps her fingers around the boat."
        "You recovered the boat and returned it to Oona."
        :after #("test-wind")
        :reveal #(#(boat oona.id))
        :pattern "rescue the boat for ?thing")

      (Beat "visitor-part" "visitor-part" lee.id
        "Lee draws two lines in the air. ‘You can choose the route when we have an island. I can call out the way, and Oona can sail.’ They pause. ‘A route isn't the same as moving the island. We still have to do that part.’ Oona makes a quiet boat noise and keeps the paper folds between her fingers."
        "Lee explained the visitor's part in the journey."
        :after #("recover-boat")
        :pattern "hear the callers plan from ?thing")

      (Beat "ask-loan" "ask-loan" iona.id
        "Iona listens to the children. ‘The Quiet Table has a place marker,’ she says softly. ‘It belongs to the reading room. I can bring it out and lend it for your game, then take care of it.’ Oona asks if the island is really quiet. ‘It's a plain gray tile,’ Iona says with a smile. ‘You can make up the rest.’ She hasn't gone inside yet."
        "Iona agreed to bring the marker out for the game."
        :after #("visitor-part")
        :pattern "ask ?thing about an island")

      (Beat "fetch-marker" "fetch-marker" iona.id
        "Iona goes into the reading room and comes back with the place marker from its high shelf. She holds the light clay tile in her hand. It is gray and oval, with a round edge and no picture on either face. Oona leans close. ‘That's enough island for my boat,’ she says. Lee lets her have the first look."
        "Iona brought the place marker from its shelf."
        :after #("ask-loan")
        :reveal #(#(marker.id iona.id))
        :pattern "invite ?thing to fetch the marker")

      (Beat "stage-island" "stage-island" iona.id
        "You hold a piece of card steady while Iona sets the marker on it. The tile makes a small sound against the card. Oona keeps the boat in her hands and looks from the boat to the gray oval. ‘There's a lot of sea between them,’ she says. Lee moves a finger through that sea, without touching the marker."
        "Iona placed the marker on the card board."
        :after #("fetch-marker")
        :reveal #(#(marker.id board))
        :pattern "steady the board for ?thing")

      (Beat "compare-routes" "compare-routes" lee.id
        "Lee points around the oval. ‘My route goes all the way around. I can hold the island while Oona sails, then give it back to Iona.’ Oona points to a smaller card. ‘Mine has a dock. The boat can stop there, and I'd like to hold the island for the rest of our game.’ Both wait for your choice. The marker stays on the board."
        "Lee and Oona offered different routes."
        :after #("stage-island")
        :pattern "compare the routes with ?thing")

      (Beat "choose-island" "choose-island" lee.id
        "You choose the journey around the island. Lee makes a wide circle in the air and says, ‘I'll call the way, then.’ Oona brings the paper boat close to the card board, but leaves it in her hand. Iona agrees to lend the marker to Lee for the journey. For now the gray tile is still resting on the board."
        "You chose Lee's route; the marker is still on the board."
        :after #("compare-routes")
        :group "island-route"
        :pattern "choose the circle with ?thing")

      (Beat "raise-island" "raise-island" lee.id
        "At your signal, Iona lifts the marker from the board and lends it to Lee. They hold the oval flat on an open hand, as if it were a real island in a very small sea. Oona brings her boat beside it. ‘Not too much wind,’ she says, and gives a tiny puff that doesn't move the paper at all."
        "Iona lent the marker to Lee."
        :after #("choose-island")
        :reveal #(#(marker.id lee.id))
        :pattern "raise the island with ?thing")

      (Beat "circle-island" "circle-island" lee.id
        "‘Round the quiet side,’ Lee calls. Oona takes her boat around Lee's hand, slowly enough for the folded bow to pass the end of the oval. She makes the boat stop when Lee calls, ‘Story time!’ Then she takes it the rest of the way around. Lee keeps the tile level, and Iona watches with her hand ready nearby."
        "Oona sailed around the marker Lee holds."
        :after #("raise-island")
        :pattern "circle the island with ?thing")

      (Beat "return-island" "return-island" lee.id
        "Lee brings the island journey to an end and passes the marker into Iona's waiting hand. ‘The boat got all the way round,’ they say. Oona holds up the paper boat as if it can answer. Iona turns the plain tile over once. ‘And the island came back,’ she says. Lee gives Oona a little bow for the careful way she sailed the boat."
        "Lee returned the marker to Iona."
        :after #("circle-island")
        :reveal #(#(marker.id iona.id))
        :pattern "return the island with ?thing")

      (Beat "choose-quay" "choose-quay" oona.id
        "You choose Oona's dock. She puts her free hand beside the smaller card. ‘The boat can stop here, and the people can get off for a story.’ Lee offers to call the landing. Iona agrees to lend Oona the marker while they play. The tile is still on the board; Oona waits for Iona to lift it."
        "You chose Oona's route; the marker is still on the board."
        :after #("compare-routes")
        :group "island-route"
        :pattern "choose the quay with ?thing")

      (Beat "raise-quay" "raise-quay" oona.id
        "Iona lifts the marker and lends it to Oona. Oona holds the gray oval balanced in one hand and holds the boat in the other. ‘The island is coming to meet us,’ she says. Lee calls, ‘Slowly into the dock!’ Oona brings her hands together so carefully that the paper bow only just touches the edge of the tile."
        "Iona lent the marker to Oona for the landing."
        :after #("choose-quay")
        :reveal #(#(marker.id oona.id))
        :pattern "sail to the quay with ?thing")

      (Beat "dock-island" "dock-island" oona.id
        "Oona hands the marker back to Iona so she can put it beside the dock. Iona sets the oval on the smaller card. Oona keeps hold of the boat and brings its bow alongside. ‘Everyone off,’ Lee calls. Oona walks two fingers out of the boat and onto the card, then makes them sit down for the promised story."
        "Iona set the returned marker on the dock card."
        :after #("raise-quay")
        :reveal #(#(marker.id quay))
        :pattern "make the landing with ?thing")

      (Beat "lift-from-quay" "lift-from-quay" iona.id
        "Oona's finger people have finished their story, but she wants to play at taking them home. Iona lifts the marker from the dock card. ‘I can lend it to you a little longer,’ she tells Oona. ‘I'll take it back when the game is finished.’ Oona makes space in her free hand, while Lee keeps calling out for the boat."
        "Iona lifted the marker from the dock card."
        :after #("dock-island")
        :reveal #(#(marker.id iona.id))
        :pattern "ask ?thing to lift the island")

      (Beat "lend-island" "lend-island" oona.id
        "Iona places the marker in Oona's free hand. Oona holds the paper boat beside it and makes a tiny sound for the people getting aboard. ‘This time I know how much wind,’ she says. Lee calls, ‘Ready to sail!’ The two hands move together, boat and island almost touching, as Iona smiles and lets the game continue."
        "Iona lent the marker to Oona for the continuing game."
        :after #("lift-from-quay")
        :reveal #(#(marker.id oona.id))
        :pattern "continue the voyage with ?thing")

      (Beat "boat-folds" "boat-folds" oona.id
        "Oona shows you how she pressed the two sides of the paper together. ‘The point is the front. This bit is where the people sit.’ She opens one fold just enough to show a little hollow, then presses it back. ‘They can hear the story from here, if they don't want to get off.’ Her fingers make a soft paper sound."
        "Oona showed how the paper boat is folded."
        :after #("invent-journey")
        :pattern "ask ?thing about the folds")

      (Beat "wind-witness" "wind-witness" lee.id
        "Lee remembers Oona's first strong puff. ‘I thought the boat would stay close. It went farther than I expected.’ They hold a finger and thumb a little way apart. ‘A smaller wind might be enough for a paper boat. Or Oona can move it with her hand and make the sound herself.’ They try the quiet boat sound and smile."
        "Lee described the earlier wind test."
        :after #("recover-boat")
        :pattern "ask ?thing about the wind")

      (Beat "plain-tile" "plain-tile" iona.id
        "‘Both faces are plain,’ Iona says. ‘There's no picture to tell you which way the island has to go.’ She traces an oval in the air rather than reaching for the marker. ‘The clay has a round edge. At the Quiet Table it marks a place; here, for this little game, Oona can call it an island.’ Oona likes having both names."
        "Iona described the marker and its ordinary use."
        :after #("ask-loan")
        :pattern "ask ?thing about the tile")
      )
    :rooms [street.id reading-room.id table.id]
    :cast {iona.id street.id lee.id street.id oona.id street.id}
    :props {marker.id shelf
            shelf table.id
            boat street.id
            board street.id
            quay street.id}
    :local {shelf (Entity "feature" "high shelf" #("shelf")
                    "A high shelf at the Quiet Table.")
            boat (Entity "item" "paper boat" #("boat")
                    "A little boat folded from paper, with a pointed bow.")
            board (Entity "feature" "card board" #("board")
                    "A flat piece of card for the island game.")
            quay (Entity "feature" "quay card" #("quay")
                    "A smaller piece of card for Oona's imagined dock.")}
    :details {street.id "Birch Walk is paved, with a clear way past the reading room."
              reading-room.id "The reading room has a wide window and a wooden front door."
              table.id "The Quiet Table is inside the reading room."}
    :aliases {iona.id #("iona")
              lee.id #("lee")
              oona.id #("oona")
              marker.id #("marker" "place marker")}
    :fixtures [marker.id shelf boat board quay]
    :open-holders {board "on" quay "on"}
    :answers {"where is the boat" boat-place
              "where is the marker" marker-place
              "what happened in the wind" wind-story
              "what is the journey" island-plan
              "what did iona agree" loan-plan
              "what was the boat test" boat-test}
    :village v))

(setv common
  #("catch the boat for oona"
    "hear the journey from oona"
    "test the wind with oona"
    "what happened in the wind"
    "rescue the boat for oona"
    "where is the boat"
    "hear the callers plan from lee"
    "ask iona about an island"
    "where is the marker"
    "invite iona to fetch the marker"
    "where is the marker"
    "steady the board for iona"
    "where is the marker"
    "compare the routes with lee"))

(setv circle-route
  #("choose the circle with lee"
    "where is the marker"
    "raise the island with lee"
    "where is the marker"
    "circle the island with lee"
    "return the island with lee"
    "where is the marker"))

(setv quay-route
  #("choose the quay with oona"
    "where is the marker"
    "sail to the quay with oona"
    "where is the marker"
    "make the landing with oona"
    "where is the marker"
    "ask iona to lift the island"
    "where is the marker"
    "continue the voyage with oona"
    "where is the marker"))

(setv walkthroughs
  {"return-island" (+ common circle-route)
   "lend-island" (+ common quay-route)})

(setv optional-prefix
  (+ common #("ask oona about the folds"
              "ask lee about the wind"
              "ask iona about the tile"
              "what was the boat test"
              "what did iona agree")))

(setv optional-walkthroughs
  {"return-island" (+ optional-prefix circle-route)
   "lend-island" (+ optional-prefix quay-route)})
