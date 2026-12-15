"Two Edges for Ravi and Zaki."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "bell-green-cafe-side-awning-location-marker")
      cafe (v.fact "bell-green-cafe")
      awning (v.fact "bell-green-cafe-side-awning")
      road (v.fact "copper-way")
      ravi (v.fact "ravi-kaur")
      zaki (v.fact "zaki-ames")
      counter "two-edges-counter"
      patch "two-edges-shade-patch"
      slip "two-edges-pencil-slip"
      arrow "two-edges-paper-arrow")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") cafe.id)
             (= (marker.one "kept-at") awning.id)))
(assert (and (marker.allowed? "shift" ravi.id)
             (not (marker.allowed? "take" ravi.id))))
(assert (= (get ravi.fields "pronouns") "he"))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (zaki.one "works-at") cafe.id)))
(assert (and (= (get awning.fields "access") "public")
             (= (get awning.fields "setting") "outside")
             (= (awning.one "street") road.id)
             (in awning.id (road.targets "places"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("bell-green-cafe-side-awning-location-marker"
                     "bell-green-cafe" "bell-green-cafe-side-awning"
                     "copper-way" "ravi-kaur" "zaki-ames"))

(defn marker-place [w]
  (at-item w marker.id))

(defn slip-place [w]
  (at-item w slip))

(defn arrow-place [w]
  (at-item w arrow))

(defn slip-meaning [w]
  (cond
    (in "read-slip" w.story)
    "You saw a pencil arrow from a curb line toward a little rectangle. The words beside it said keep the curb clear."
    (in "test-counter" w.story)
    "The pencil slip is open on the counter. You have not read its little drawing yet."
    True
    "Zaki has a pencil slip, but you have not seen its drawing."))

(defn tests-so-far [w]
  (cond
    (in "test-shade" w.story)
    "Ravi tested the counter edge and then the edge of the shade. The second test came after you read the slip."
    (in "test-counter" w.story)
    "Ravi has tested the counter edge, but not yet the edge of the shade."
    (in "approach" w.story)
    "Zaki could not tell which edge was meant from the street. Neither reading has been tested yet."
    True
    "Zaki has repeated the instruction, but no reading has been tested."))

(defn decision-so-far [w]
  (cond
    (in "counter-finish" w.story)
    "The counter reading is in use, with a paper arrow beside the marker."
    (in "shade-finish" w.story)
    "The shade-edge reading is in use, with a paper arrow beside the marker."
    (in "counter-choice" w.story)
    "You chose the counter reading. Choosing it did not itself move the marker."
    (in "shade-choice" w.story)
    "You chose the shade-edge reading. Choosing it did not itself move the marker."
    (in "compare" w.story)
    "The drawing suggests the counter, but the shade edge can be seen sooner from the street. You have not chosen."
    True
    "You have not chosen an edge."))

(defn purpose-so-far [w]
  (cond
    (in "compare" w.story)
    "Zaki wants people to find the waiting place from the street. Ravi wants the marker to point out the place without using the curb."
    (in "approach" w.story)
    "Zaki wants a clear sign for people arriving. Ravi wants to understand the instruction before he settles the marker."
    True
    "Zaki wants people to find the waiting place; Ravi is listening to his instruction."))

(setv story-type
  (connected-story
    "Ravi and Zaki's Two Edges"
    road.id
    "A red wooden oval appears above Zaki's shoulder. Ravi has brought the Side Awning marker from its high shelf, and Zaki has just said, ‘Put it by the edge, under the awning.’ Ravi stops with the marker in his hand. From Copper Way, he can see more than one edge. A pencil slip in Zaki's pocket may show what the words were meant to say."
    "Test the two readings, catch the brief clue, and decide where Ravi should leave the marker."
    {"counter-finish" #("counter-edge" "The red marker and a paper arrow remain together on the awning counter.")
     "shade-finish" #("shade-edge" "The red marker and a paper arrow remain together at the edge of the shade.")}
    #(
      (Beat "approach" "approach-instruction" zaki.id
        "Zaki points from the street. ‘The edge. You know, by the awning.’ Ravi takes a step, then stops. From here he cannot tell whether Zaki means the counter edge or the edge of the shade. ‘I was sure that was clear,’ Zaki says. He follows Ravi to the awning, still holding the pencil slip. Ravi keeps the red marker in his hand."
        "Zaki's first instruction failed to identify one edge."
        :reveal #(#(ravi.id awning.id) #(zaki.id awning.id)
                  #(counter awning.id) #(patch awning.id))
        :pattern "try the instruction with ?thing")

      (Beat "test-counter" "test-counter-edge" ravi.id
        "Ravi sets the marker on the outside edge of the counter. The red oval stands out against the wood. ‘That is one reading,’ he says. Zaki takes the pencil slip from his pocket and lays it beside the marker. ‘Someone left me this with the words. I thought I knew what the little drawing meant.’ A breeze lifts one corner."
        "Ravi tested the counter reading and Zaki exposed the slip."
        :after #("approach")
        :reveal #(#(marker.id counter) #(slip counter))
        :pattern "test the counter with ?thing")

      (Beat "read-slip" "read-pencil-slip" slip
        "You lean over the slip before the lifted corner folds back. A pencil arrow runs from a line marked curb toward a small rectangle. Beside it are the words, ‘Keep the curb clear.’ Zaki bends to see. ‘I called that line the edge of the shade,’ he says, then notices the word curb. ‘Oh. I read it too quickly.’"
        "You saw the arrow and Zaki noticed the curb label."
        :after #("test-counter")
        :pattern "read ?thing")

      (Beat "test-shade" "test-shade-edge" ravi.id
        "Ravi lifts the marker from the counter and sets it on the stone at the outer edge of the shade, still inside the curb. From here it is easy to see from Copper Way. The breeze catches the slip. Zaki quickly catches it before it reaches the road and puts it in his pocket. ‘Good catch. I won't leave that out again.’"
        "Ravi tested the shade reading; Zaki put the slip in his pocket."
        :after #("read-slip")
        :reveal #(#(marker.id patch) #(slip zaki.id))
        :pattern "test the shade edge with ?thing")

      (Beat "compare" "compare-readings" ravi.id
        "Ravi looks from the stone to the counter. ‘The drawing points toward the counter, so I think that was the better reading of the note.’ Zaki stands where a visitor might arrive. ‘But I saw the red from here sooner when it was on the stone.’ Both places leave the curb clear. Ravi asks you which result they should use for now."
        "The drawing suggests the counter; the stone is visible sooner."
        :after #("test-shade")
        :pattern "compare the readings with ?thing")

      (Beat "counter-choice" "choose-counter-edge" ravi.id
        "You choose the counter. Ravi nods toward the small rectangle he remembers on the slip. ‘Then let's follow that drawing.’ Zaki would rather have the red nearer the street, but he can add a paper arrow to help a visitor find it. For the moment the marker is still on the stone, exactly where Ravi left it after the second test."
        "You chose the counter without moving the marker."
        :after #("compare") :group "edge-choice"
        :pattern "choose the counter with ?thing")

      (Beat "move-counter" "move-marker-counter" ravi.id
        "At your request Ravi picks up the wooden oval and returns it to the outside edge of the counter. He turns its plain red face toward the street and takes his hand away. Zaki walks a little way back and squints. ‘I can see red, though I had to look for it. Give me a moment for that arrow.’"
        "Ravi moved the actual marker to the counter."
        :after #("counter-choice")
        :reveal #(#(marker.id counter))
        :pattern "settle the counter marker with ?thing")

      (Beat "counter-arrow" "draw-counter-arrow" zaki.id
        "Zaki takes a small piece of paper from his pocket and draws a broad arrow. He lays it on the counter beside the oval, pointing toward the awning. ‘A bigger mark for anyone whose eyes go straight past that little red thing,’ he says. Ravi looks from the road and smiles. The marker and arrow are separate, side by side."
        "Zaki placed a paper arrow beside the counter marker."
        :after #("move-counter")
        :reveal #(#(arrow counter))
        :pattern "add the counter arrow with ?thing")

      (Beat "counter-finish" "finish-counter-reading" ravi.id
        "You stand with Ravi at the edge of Copper Way. The arrow catches his eye first; then he sees the red oval beside it. ‘That will do for this afternoon,’ he says. Zaki waves from under the awning and calls, ‘Next time I'll say which edge!’ Ravi laughs. Neither needs to move the marker again just now."
        "The counter reading is in use."
        :after #("counter-arrow")
        :pattern "finish the counter reading with ?thing")

      (Beat "shade-choice" "choose-shade-edge" ravi.id
        "You choose the edge of the shade. Ravi agrees that it is the less likely reading of the drawing, but he sees why you want the red nearer the arriving visitor. Zaki gives a quick nod. ‘Let's make the way to it clear.’ The marker remains on the stone while Ravi looks at a leaf beside it."
        "You chose the shade edge without moving the marker."
        :after #("compare") :group "edge-choice"
        :pattern "choose the shade with ?thing")

      (Beat "lift-shade" "lift-shade-marker" ravi.id
        "Ravi lifts the marker into his hand so you can brush a dry leaf off the stone. The leaf skips away from the curb. ‘I nearly set it on that,’ he says. The patch is clear now, but the marker is not back on it yet. Zaki watches from the street and points out the place where the red was clearest."
        "Ravi lifted the marker while you cleared the stone."
        :after #("shade-choice")
        :reveal #(#(marker.id ravi.id))
        :pattern "clear the shade patch with ?thing")

      (Beat "move-shade" "move-marker-shade" ravi.id
        "Ravi lowers the red oval onto the cleared patch, just inside the curb. He leaves its plain face toward Copper Way and steps back. Zaki can pick out the color without looking along the counter. ‘There it is,’ he says. The stone around the marker is open, and the marker itself rests at the edge of the short shade."
        "Ravi returned the actual marker to the shade patch."
        :after #("lift-shade")
        :reveal #(#(marker.id patch))
        :pattern "settle the shade marker with ?thing")

      (Beat "shade-arrow" "draw-shade-arrow" zaki.id
        "Zaki takes a small piece of paper from his pocket and draws a broad arrow. He lays it beside the red oval, pointing in toward the waiting place rather than out into the road. ‘That gives the red a little company,’ he says. Ravi looks at it from the curb, then moves aside so you can see the pair."
        "Zaki placed a paper arrow beside the shade marker."
        :after #("move-shade")
        :reveal #(#(arrow patch))
        :pattern "add the shade arrow with ?thing")

      (Beat "shade-finish" "finish-shade-reading" zaki.id
        "Zaki stands beside you on Copper Way. He sees the red oval and follows the paper arrow inward to the awning. ‘That's the view I wanted,’ he says. Ravi calls from the counter, ‘And now I know which edge you mean.’ Zaki grins. The marker remains on the stone, with the curb clear and the arrow beside it."
        "The shade-edge reading is in use."
        :after #("shade-arrow")
        :pattern "finish the shade reading with ?thing")

      (Beat "zaki-wish" "hear-zaki-wish" zaki.id
        "‘People come along the street and ask where to wait,’ Zaki says. ‘I can point from the cafe, but I can't stand there all afternoon.’ He holds out a hand as if showing a visitor the way, then drops it and laughs. ‘I'd like the place to do some of the pointing for me, even when I'm busy.’"
        "Zaki wants arriving visitors to find the waiting place."
        :after #("approach")
        :pattern "hear the wish of ?thing")

      (Beat "ravi-marker" "hear-marker-history" ravi.id
        "Ravi describes the little oval with his hands. ‘It belongs to the cafe. I brought it from the high shelf, and I can shift it for the cafe.’ The wood is light, he says, with a rounded edge and two plain faces. ‘There's no arrow on it to tell us which way it should point. Red is what we have to work with.’"
        "Ravi explained the cafe marker and his part in shifting it."
        :after #("approach")
        :pattern "ask ?thing about the wooden marker")

      (Beat "counter-detail" "study-counter-edge" counter
        "You follow the outside edge of the counter with your eyes. It is under the awning, and its surface can support a small object. From the street, the edge and the wood behind it are close in color. A red oval would stand out more than the wood, though a person would still have to look toward the counter."
        "You looked closely at the counter as one possible edge."
        :after #("approach")
        :pattern "trace the edge of ?thing")

      (Beat "patch-detail" "study-shade-patch" patch
        "You crouch by the stone at the outer edge of the shade. The patch is inside the curb, with open stone around it. From a little farther along Copper Way you can see it without looking toward the counter. The shade is short this afternoon; Ravi says he would want to check the light again on another day."
        "You looked closely at the stone as the other possible edge."
        :after #("approach")
        :pattern "study the stone at ?thing")

      (Beat "slip-memory" "hear-slip-memory" zaki.id
        "Zaki traces a short line in the air. ‘I saw that line and thought of the shade. You saw the word beside it, and I finally read it too.’ He remembers the pencil arrow pointing toward a rectangle. ‘I was so ready to give an answer that I didn't stop over the little writing. Thank you for reading it.’"
        "Zaki described the mistake he noticed when you read the slip."
        :after #("read-slip")
        :pattern "ask ?thing about the drawing")

      (Beat "ravi-wind" "hear-ravi-wind" ravi.id
        "Ravi holds out his palm as the air moves under the awning. ‘Paper might need watching if the breeze picks up. The wooden marker has a little more weight, even though it's light in my hand.’ He does not promise either will stay forever. Zaki says he can keep an eye on the waiting place during the afternoon."
        "Ravi and Zaki considered the afternoon breeze."
        :after #("approach")
        :pattern "ask ?thing about the breeze")

      (Beat "zaki-view" "hear-street-view" zaki.id
        "‘From the street I noticed the red on the stone sooner,’ Zaki says. He points toward Copper Way, not toward a particular object. ‘That was when Ravi tried the second reading. I thought a bigger paper arrow could help people find the marker on the counter, too.’ He folds his hands and looks along the street."
        "Zaki described his earlier street view and his idea for the counter."
        :after #("test-shade")
        :pattern "ask ?thing about the street view")
      )
    :rooms [road.id awning.id]
    :cast {ravi.id road.id zaki.id road.id}
    :props {marker.id ravi.id
            counter None patch None slip zaki.id arrow zaki.id}
    :local {counter (Entity "feature" "the awning counter" #("counter")
                      "The outside edge of the counter is under the awning.")
            patch (Entity "feature" "the shade patch" #("patch" "shade edge")
                    "A patch of stone at the edge of the shade, inside the curb.")
            slip (Entity "feature" "the pencil slip" #("slip")
                   "A pencil arrow points from a curb line toward a little rectangle. Beside it are the words keep the curb clear.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A broad arrow drawn on a small piece of paper.")}
    :details {road.id "Copper Way is paved, with a low curb. The Side Awning is outside the cafe."
              awning.id "The Side Awning opens onto Copper Way. A counter stands under it, and short shade falls across the stone."}
    :aliases {ravi.id #("ravi") zaki.id #("zaki")
              marker.id #("marker" "red marker" "oval")
              awning.id #("awning")}
    :fixtures [marker.id counter patch slip arrow]
    :open-holders {counter "on" patch "on"}
    :answers {"where is the marker" marker-place
              "where is the slip" slip-place
              "where is the arrow" arrow-place
              "what did the slip show" slip-meaning
              "what have they tested" tests-so-far
              "what have they decided" decision-so-far
              "what do they want" purpose-so-far}
    :village v))

(setv common
  #("try the instruction with zaki"
    "where is the marker"
    "where is the slip"
    "go to side awning"
    "test the counter with ravi"
    "where is the marker"
    "where is the slip"
    "read the slip"
    "what did the slip show"
    "where is the marker"
    "where is the slip"
    "test the shade edge with ravi"
    "where is the marker"
    "where is the slip"
    "compare the readings with ravi"))

(setv counter-route
  #("choose the counter with ravi"
    "where is the marker"
    "settle the counter marker with ravi"
    "where is the marker"
    "where is the arrow"
    "add the counter arrow with zaki"
    "where is the arrow"
    "finish the counter reading with ravi"))

(setv shade-route
  #("choose the shade with ravi"
    "where is the marker"
    "clear the shade patch with ravi"
    "where is the marker"
    "settle the shade marker with ravi"
    "where is the marker"
    "where is the arrow"
    "add the shade arrow with zaki"
    "where is the arrow"
    "finish the shade reading with zaki"))

(setv walkthroughs
  {"counter-finish" (+ common counter-route)
   "shade-finish" (+ common shade-route)})

(setv extra
  #("hear the wish of zaki"
    "ask ravi about the wooden marker"
    "trace the edge of the awning counter"
    "study the stone at the shade patch"
    "ask zaki about the drawing"
    "ask ravi about the breeze"
    "ask zaki about the street view"
    "what did the slip show"
    "what have they tested"
    "what have they decided"
    "what do they want"))

(setv optional-walkthroughs
  {"counter-finish" (+ common extra counter-route)
   "shade-finish" (+ common extra shade-route)})
