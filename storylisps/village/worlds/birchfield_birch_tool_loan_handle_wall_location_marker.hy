"Two Handles on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "birch-tool-loan-handle-wall-location-marker")
      loan (v.fact "birch-tool-loan")
      wall (v.fact "birch-tool-loan-handle-wall")
      road (v.fact "kite-rise")
      tess (v.fact "tess-lark")
      edna (v.fact "edna-marsh")
      door-board "two-handles-door-board"
      sample-board "two-handles-sample-board"
      sample "two-handles-sample"
      slip "two-handles-trial-slip"
      card "two-handles-direction-card")

(assert (= (marker.attribute "base") "wood"))
(assert (= (marker.one "owner") loan.id))
(assert (marker.allowed? "shift" tess.id))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get edna.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (get wall.fields "access") "staff")))

(setv entry-room road.id
      anchor-facts #("birch-tool-loan-handle-wall-location-marker"
                     "birch-tool-loan" "birch-tool-loan-handle-wall"
                     "kite-rise" "tess-lark" "edna-marsh"))

(defn marker-place [w]
  (at-item w marker.id))

(defn slip-place [w]
  (at-item w slip))

(defn instruction-state [w]
  (cond
    (in "compare-readings" w.story)
      "The words could point to the door handle or the sample tool handle. Tess meant the tool handle; Edna first heard the door handle."
    (in "test-sample" w.story)
      "The slip has been used to try both handles. Tess and Edna have not yet compared what each place tells a visitor."
    (in "test-door" w.story)
      "Edna has shown the door reading. The sample handle has not yet been tried."
    True
      "Tess said to put the marker by the handle. Edna heard those words and placed a trial slip by the door handle."))

(defn choice-state [w]
  (cond
    (in "choose-sample" w.story)
      (if (in "place-sample" w.story)
        "Tess chose the sample handle and placed the marker beside it."
        "Tess chose the sample handle. She has not placed the marker there yet.")
    (in "choose-door" w.story)
      (if (in "place-door" w.story)
        "Tess chose the door and placed the marker beside it."
        "Tess chose the door. She has not placed the marker there yet.")
    (in "weigh-places" w.story)
      "Both places have been considered. Tess has not chosen one."
    True
      "Tess has not chosen a place for the marker."))

(defn card-state [w]
  (if (in "write-card" w.story)
    (at-item w card)
    "There is no direction card yet."))

(defn first-reading [w]
  (if (in "test-door" w.story)
    "Edna showed how the trial slip by the door could make the door handle seem to be the handle Tess meant."
    "Edna placed the trial slip by the door after hearing Tess say to put the marker by the handle."))

(setv story-type
  (connected-story
    "Tess and Edna's Two Handles"
    road.id
    "A red paper slip is pointing at the wrong handle. Edna has set it beside the door of Birch Tool Loan, and Tess is standing over it with a hand on her head. ‘I said put the marker by the handle,’ Tess says. ‘I didn't mean that handle.’

On the pavement are two small boards: one by the door, the other holding a sample tool handle. Tess wants to bring out the Handle Wall marker for a short demonstration. Edna wants a passerby to know where to find the wall. Help them try the two readings before Tess moves the marker."
    "Try both meanings of the instruction, then help Tess choose where to show the marker."
    {"sample-end" #("marker-by-sample" "The marker is beside the sample handle; the trial slip gives the door direction.")
     "door-end" #("marker-by-door" "The marker and a direction card are by the door; the trial slip remains beside the sample handle.")}
    #(
      (Beat "hear-instruction" "hear-instruction" tess.id
        "Tess lets out a short laugh. ‘That was my fault. I could see the sample handle when I spoke, but Edna was looking at the door.’ She points to the little red slip, not the wooden marker. ‘I asked her to try the place with paper first. The real marker is still at the Handle Wall, inside.’ Her low voice carries over the quiet street."
        "Tess explained why Edna tried a paper slip."
        :pattern "listen to ?thing about the shout")

      (Beat "hear-edna" "hear-edna" edna.id
        "Edna looks from the door to the sample. ‘I heard “the handle” and saw this one. I thought a visitor would see it too.’ She had put the slip on the door board before Tess stopped her. ‘If the red mark sends someone to the door, will they know what to do next?’ She asks you to stand where a passerby would stand."
        "Edna described her first reading."
        :after #("hear-instruction")
        :pattern "ask ?thing what she heard")

      (Beat "test-door" "test-door" edna.id
        "You stand back with Edna. From the pavement, the trial slip sits close to the door handle. Edna points along the line from slip to handle. ‘There. I can see the door, but I can't see the Handle Wall from here.’ Tess nods. The slip has not been moved; this is the first reading made visible, not a place chosen for the wooden marker."
        "Edna demonstrated the door reading."
        :after #("hear-edna")
        :pattern "test the doorway with ?thing")

      (Beat "test-sample" "test-sample" edna.id
        "You lift the trial slip from the door board and set it beside the sample tool handle. Edna follows it with her finger. The red paper now points to the handle on the other board, and the door is no longer marked by the slip. ‘Oh,’ she says. ‘That handle was in your mind.’ Tess smiles, though Edna still looks toward the door."
        "The trial slip moved beside the sample handle."
        :after #("test-door")
        :reveal #(#(slip sample-board))
        :pattern "test the sample handle with ?thing")

      (Beat "compare-readings" "compare-readings" tess.id
        "‘The sample tells you what sort of handle,’ Tess says. ‘The door tells you where to start.’ Edna puts her head on one side. ‘I was wrong about what you meant, but the door wasn't a bad thing to see.’ Tess agrees. Neither board shows the wall itself. They need to decide which bit of help a person on the street should see first."
        "Tess and Edna compared the two readings."
        :after #("test-sample")
        :pattern "compare the two readings with ?thing")

      (Beat "bring-marker" "bring-marker" tess.id
        "Tess goes inside and returns with the Handle Wall marker in her hand. It is a small red oval of wood, with no shine, plain on both faces and smooth at the edge. ‘The Tool Loan owns this,’ she says. ‘I can shift it for our demonstration.’ She holds it up for Edna to see, then keeps it in her hand while they look at the boards."
        "Tess brought the actual marker out from the Handle Wall."
        :after #("compare-readings")
        :reveal #(#(marker.id tess.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "weigh-places" "weigh-places" edna.id
        "Edna holds one hand over each board in turn. ‘At the sample, the marker can show which handle we mean. At the door, it can catch the eye before someone walks past.’ Tess turns the plain oval in her hand. ‘We can add a paper direction either way. Which job do we want the wooden marker to do first?’ Nothing changes places yet."
        "The two possible jobs for the marker are clear."
        :after #("bring-marker")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-sample" "choose-sample" tess.id
        "You suggest putting the marker beside the sample tool handle, where its shape and colour can be seen with the thing Tess meant. Tess considers the doorway, then nods. ‘Let's make the paper do the pointing from the door.’ Edna agrees to read that direction from the pavement. Tess still has the wooden marker; choosing the place has not set it down."
        "Tess chose the sample handle as the place for the marker."
        :after #("weigh-places") :group "marker-place"
        :pattern "choose the sample with ?thing")

      (Beat "move-slip-door" "move-slip-door" slip
        "You slide the trial slip back onto the door board. With a pencil, Edna adds a short arrow toward the sample board. ‘Now the first handle I saw can lead me to the other one,’ she says. The paper lies flat, its red edge bright against the board. Tess holds the wooden marker clear while you make room beside the sample."
        "The trial slip moved to the door board as a direction."
        :after #("choose-sample")
        :reveal #(#(slip door-board))
        :pattern "slide ?thing to the door board")

      (Beat "place-sample" "place-sample" tess.id
        "Tess sets the wooden marker on the sample board beside the tool handle. She leaves its plain face showing; no mark has been added to the wood. Edna follows the paper arrow from the door and stops at the sample. ‘That is the handle you meant,’ she says. The marker is no longer in Tess's hand, and the two boards can be checked separately."
        "Tess placed the marker beside the sample handle."
        :after #("move-slip-door")
        :reveal #(#(marker.id sample-board))
        :pattern "set the marker beside the sample with ?thing")

      (Beat "read-door" "read-door" edna.id
        "Edna steps back to the street and reads the paper direction aloud. Then she follows it with her eyes to the red oval beside the sample. ‘I can get from my handle to yours,’ she says. ‘I still need to ask for the wall inside.’ Tess says she can give that answer. Edna asks you to leave the slip where she can see it."
        "Edna followed the paper direction from door to sample."
        :after #("place-sample")
        :pattern "read the door direction with ?thing")

      (Beat "sample-end" "sample-end" tess.id
        "Tess stands beside Edna and looks at the two boards. The paper at the door catches her eye; the wooden oval beside the sample gives the word ‘handle’ a more exact meaning. ‘That is much better than my shout,’ she says. Edna grins. ‘Next time, tell me which handle before I fetch the paper.’ Tess promises she will try."
        "The sample display is ready."
        :after #("read-door")
        :pattern "finish at the sample with ?thing")

      (Beat "choose-door" "choose-door" tess.id
        "You suggest using the marker at the door, where a passerby is likely to see it first. Edna's face lights up. Tess looks at the sample and then at the door. ‘All right. We'll need words as well, so the door handle doesn't get mistaken for the Handle Wall.’ She keeps the marker in her hand while Edna finds space for a card."
        "Tess chose the door as the place for the marker."
        :after #("weigh-places") :group "marker-place"
        :pattern "choose the door with ?thing")

      (Beat "place-door" "place-door" tess.id
        "Tess sets the wooden marker on the door board, close to the door handle. The red oval shows against the pale board, but its plain face says nothing about the wall. Edna looks at it and gives a small shake of her head. ‘That's easy to see. It still needs a name.’ The trial slip remains beside the sample handle."
        "Tess placed the marker beside the door."
        :after #("choose-door")
        :reveal #(#(marker.id door-board))
        :pattern "set the marker beside the door with ?thing")

      (Beat "write-card" "write-card" edna.id
        "Edna holds a card while you write ‘Handle Wall: ask Tess’ in clear letters. She places it on the door board beside the red oval, without writing on the marker itself. ‘Now a person can see where to begin and whom to ask,’ she says. Tess reads the words once, then moves aside so you can try them from the street."
        "A direction card was written and placed by the marker."
        :after #("place-door")
        :reveal #(#(card door-board))
        :pattern "write a handle wall card with ?thing")

      (Beat "read-card" "read-card" tess.id
        "You and Tess step back. From the pavement you can see the red oval and read the card beside it. Tess points to the sample board as well: the trial slip still shows the other handle that was part of the confusion. ‘The card makes the door useful without calling it the wall,’ she says. Edna waits for your answer before she smiles."
        "The door card was read from the street."
        :after #("write-card")
        :pattern "read the card from the street with ?thing")

      (Beat "door-end" "door-end" edna.id
        "Edna stands where she first heard Tess's call. This time she reads the card and looks up at Tess instead of guessing which handle is meant. ‘I can do that,’ she says. Tess gives the red oval a final look and leaves it on the door board for the demonstration. The card stays beside it, and the sample remains on its own board."
        "The door display is ready."
        :after #("read-card")
        :pattern "finish at the door with ?thing")

      (Beat "marker-detail" "marker-detail" tess.id
        "Tess describes the marker without adding a name or arrow to its plain faces. ‘It belongs to the Tool Loan. I can shift it, and I wanted Edna to see the place before I did.’ She rubs a thumb against her own sleeve. ‘Paper is easier to change while we're still working out what we want a visitor to notice.’"
        "Tess explained the marker and the paper trial."
        :after #("hear-instruction")
        :pattern "ask ?thing about the marker")

      (Beat "first-detail" "first-detail" edna.id
        "Edna remembers hearing Tess while she was looking at the door. ‘I didn't hear a direction, only that word. I thought I was helping by being quick.’ She taps her forehead. ‘When we tried the door reading, I could see why I had put the paper there. I could also see that it didn't tell me where the wall was.’"
        "Edna recalled how she read the instruction."
        :after #("test-door")
        :pattern "ask ?thing about the first reading")

      (Beat "sample-detail" "sample-detail" tess.id
        "‘A handle on a tool has a different job from a handle on a door,’ Tess says. She describes how the sample gave her the word she used, and how little of that thought reached Edna. ‘I was looking at the sample when I called out. I should have said that, instead of expecting her to see what I could see.’"
        "Tess described what prompted her instruction."
        :after #("test-sample")
        :pattern "ask ?thing about the sample")

      (Beat "word-detail" "word-detail" edna.id
        "Edna tries the words slowly: ‘The handle on the sample board.’ Then she tries, ‘The handle on the door.’ She gives each phrase a little space. ‘Either one is short enough to say. It's the missing word that sent me the wrong way.’ Tess agrees that a person coming from the street might be looking somewhere else when she speaks."
        "Edna gave each handle a distinct name."
        :after #("compare-readings")
        :pattern "ask ?thing for a clear word")
      )
    :rooms [road.id loan.id wall.id]
    :closed [loan.id wall.id]
    :cast {tess.id road.id edna.id road.id}
    :props {marker.id wall.id
            door-board road.id sample-board road.id
            sample sample-board slip door-board card None}
    :local {
      door-board (Entity "feature" "door board" #("door board")
        "A small board beside the Tool Loan door, with room for a marker and a card.")
      sample-board (Entity "feature" "sample board" #("sample board")
        "A small board holding a sample tool handle for the demonstration.")
      sample (Entity "feature" "sample handle" #("sample handle")
        "A wooden tool handle used to show what Tess meant.")
      slip (Entity "feature" "trial slip" #("trial slip" "slip")
        "A small red paper slip used to try a place before moving the wooden marker.")
      card (Entity "feature" "direction card" #("direction card" "card")
        "A card reading: Handle Wall: ask Tess.")}
    :details {
      road.id "The paved way runs past Birch Tool Loan. Two small boards stand on the pavement, one by the door and one holding a sample handle."
      marker.id "A small red oval of wood, with no shine, a round edge and two plain faces."
      tess.id "Tess Lark speaks in a low voice. Her red-brown hair falls in curls."
      edna.id "Edna Marsh has silver hair and a quiet voice."}
    :aliases {tess.id #("tess") edna.id #("edna") marker.id #("marker")}
    :fixtures [marker.id door-board sample-board sample slip card]
    :open-holders {door-board "on" sample-board "on"}
    :answers {
      "where is the marker" marker-place
      "where is the trial slip" slip-place
      "what does the instruction mean" instruction-state
      "which place did tess choose" choice-state
      "where is the direction card" card-state
      "what did edna hear" first-reading}
    :village v))

(setv common
  #("listen to tess about the shout"
    "ask edna what she heard"
    "test the doorway with edna"
    "test the sample handle with edna"
    "compare the two readings with tess"
    "ask tess to bring the marker"
    "weigh the two places with edna"))

(setv walkthroughs
  {"sample-end"
    (+ common #("choose the sample with tess"
                "slide trial slip to the door board"
                "set the marker beside the sample with tess"
                "read the door direction with edna"
                "finish at the sample with tess"))
   "door-end"
    (+ common #("choose the door with tess"
                "set the marker beside the door with tess"
                "write a handle wall card with edna"
                "read the card from the street with tess"
                "finish at the door with edna"))})

(setv optional-walkthroughs
  {"sample-end"
    #("listen to tess about the shout"
      "ask tess about the marker"
      "ask edna what she heard"
      "test the doorway with edna"
      "ask edna about the first reading"
      "test the sample handle with edna"
      "ask tess about the sample"
      "compare the two readings with tess"
      "ask edna for a clear word"
      "ask tess to bring the marker"
      "weigh the two places with edna"
      "choose the sample with tess"
      "slide trial slip to the door board"
      "set the marker beside the sample with tess"
      "read the door direction with edna"
      "finish at the sample with tess")
   "door-end"
    #("listen to tess about the shout"
      "ask tess about the marker"
      "ask edna what she heard"
      "test the doorway with edna"
      "ask edna about the first reading"
      "test the sample handle with edna"
      "ask tess about the sample"
      "compare the two readings with tess"
      "ask edna for a clear word"
      "ask tess to bring the marker"
      "weigh the two places with edna"
      "choose the door with tess"
      "set the marker beside the door with tess"
      "write a handle wall card with edna"
      "read the card from the street with tess"
      "finish at the door with edna")})
