"An oval marker and a paper circle make two different games."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "fernwick-school-annex-stone-yard-location-marker")
      annex (v.fact "fernwick-school-annex")
      yard (v.fact "fernwick-school-annex-stone-yard")
      road (v.fact "fern-road")
      hal (v.fact "hal-amin")
      lena (v.fact "lena-amin")
      ivy (v.fact "ivy-amin")
      curb "ivy-yard-curb"
      circle "ivy-yard-paper-circle"
      shelf "ivy-yard-high-shelf"
      ground "ivy-yard-low-place"
      start-patch "ivy-yard-start-patch"
      finish-patch "ivy-yard-finish-patch")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (and (= (marker.one "owner") annex.id)
             (marker.allowed? "lend" hal.id)
             (marker.allowed? "shift" hal.id)))
(assert (and (= (get yard.fields "access") "public")
             (= (get yard.fields "setting") "outside")
             (= (get annex.fields "access") "staff")
             (= (yard.one "street") road.id)))
(assert (and (= (get ivy.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")
             (< (get ivy.fields "age") (get lena.fields "age"))
             (in hal.id (ivy.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("fernwick-school-annex-stone-yard-location-marker"
                     "fernwick-school-annex"
                     "fernwick-school-annex-stone-yard"
                     "fern-road"
                     "hal-amin"
                     "lena-amin"
                     "ivy-amin"))

(defn marker-place [w]
  (at-item w marker.id))

(defn circle-place [w]
  (at-item w circle))

(defn ivy-attempt [w]
  (cond
    (in "finish-run" w.story)
      "Ivy placed her circle at the start and made her own way to the marker at the finish."
    (in "start-run" w.story)
      "Ivy placed her circle at the finish and made her own way back to the marker at the start."
    (in "try-marker" w.story)
      "Ivy set the marker down herself. She found that both sides are plain."
    (in "reach-shelf" w.story)
      "Ivy tried the high shelf, but her hand could not reach it. She has not tried the marker yet."
    True
      "Ivy wants to make a game she can play for herself. She has not tried the high shelf yet."))

(defn lena-mistake [w]
  (cond
    (in "ivy-corrects" w.story)
      "Lena thought the oval marker had an arrow. Ivy showed her its two plain sides, and Lena changed her mind."
    (in "try-marker" w.story)
      "Lena thought she saw an arrow on the marker. Ivy has not yet shown her the other side."
    True
      "Lena has not yet made a claim about an arrow on the marker."))

(defn loan-state [w]
  (if (in "lend-marker" w.story)
    "Hal lent the school marker for this game. He brought it down from the high shelf and handed it to Ivy."
    "Hal has not yet lent the school marker for the game."))

(defn game-choice [w]
  (cond
    (in "choose-start" w.story)
      (if (in "set-start" w.story)
        "Ivy chose the marker for the start, and Hal has set it there."
        "Ivy chose the marker for the start. Hal has not set it there yet.")
    (in "choose-finish" w.story)
      (if (in "set-finish" w.story)
        "Ivy chose the marker for the finish, and Hal has set it there."
        "Ivy chose the marker for the finish. Hal has not set it there yet.")
    (in "make-plans" w.story)
      "Ivy has two ideas for the marker, but has not chosen one."
    True
      "Ivy has not yet made the two plans for the marker."))

(setv story-type
  (connected-story
    "Ivy and the Arrow That Wasn't"
    road.id
    "A paper circle slides along the curb on Fern Road. Ivy makes a grab for it and misses. ‘That's my game!’ she says, as it comes to rest beside your shoe. Lena is already pointing toward the Stone Yard, and Hal has stopped to see whether the circle will blow away again."
    "Help Ivy try her game in the Stone Yard, and let her decide what the marker means."
    {"start-end" #("marker-at-start" "The marker stays at the start and the paper circle stays at the finish.")
     "finish-end" #("marker-at-finish" "The paper circle stays at the start and the marker stays at the finish.")}
    #(
      (Beat "catch-circle" "catch-circle" circle
        "You catch the paper circle before the breeze can take it farther, and hand it to Ivy. It is a little bent, but she smooths it against her coat. ‘That's the place I go to,’ she says. Lena offers to hold it for her. Ivy shakes her head and keeps it in her own hand, with one finger through a small fold."
        "You caught the circle and gave it back to Ivy."
        :reveal #(#(circle ivy.id))
        :pattern "catch ?thing before it blows")

      (Beat "lead-yard" "lead-yard" ivy.id
        "Ivy points along Fern Road to the Stone Yard. ‘There's room there. Come on!’ She leads Hal and Lena toward the open yard, still holding the circle. Lena walks beside her instead of taking it. Hal says he'll meet you there too; the school door stays shut, but the yard is outside and has a firm stone floor."
        "Ivy led Hal and Lena to the public yard."
        :after #("catch-circle")
        :reveal #(#(ivy.id yard.id) #(lena.id yard.id) #(hal.id yard.id))
        :pattern "follow ?thing toward the yard")

      (Beat "reach-shelf" "reach-shelf" ivy.id
        "Ivy stretches up toward the high covered shelf. Her fingers stop well below its edge. She stands on her toes, tries once more, and comes down with a little thump. ‘No. Not that high.’ The shelf stays shut. Lena starts to reach up for her, but Hal asks what Ivy wanted from it before anyone touches the cover."
        "Ivy tried to reach the shelf and could not."
        :after #("lead-yard")
        :pattern "ask ?thing to reach the shelf")

      (Beat "lend-marker" "lend-marker" hal.id
        "‘The Stone Yard marker,’ Ivy tells Hal. He knows the small wooden tag belongs to the school. He lifts the cover, brings the marker down himself, and lends it to her for the game. The shelf closes again. Ivy holds the gray oval in one hand and her paper circle in the other. ‘It's light,’ she says in a pleased voice."
        "Hal brought down the school marker and lent it to Ivy."
        :after #("reach-shelf")
        :reveal #(#(marker.id ivy.id))
        :pattern "ask ?thing to lend the marker")

      (Beat "try-marker" "try-marker" ivy.id
        "Ivy crouches and sets the marker on a low place in the yard without anyone guiding her hand. She puts it down neatly, then stands back. ‘I can do that.’ Lena looks at its narrow end and says, ‘The arrow should point the other way.’ Ivy picks at her paper fold and looks confused. She asks Lena to show her the arrow."
        "Ivy independently set the marker on the low place."
        :after #("lend-marker")
        :reveal #(#(marker.id ground))
        :pattern "invite ?thing to try the marker")

      (Beat "ivy-corrects" "ivy-corrects" lena.id
        "Lena points to the narrow end of the oval. ‘There. It points.’ Ivy shakes her head. ‘That's the end. There's no arrow.’ She tells Lena that she looked at both sides while she held it: both were plain. Lena bends closer, then smiles at her sister. ‘You're right. I saw a shape and made it into an arrow.’"
        "Ivy corrected Lena's guess about an arrow."
        :after #("try-marker")
        :pattern "ask ?thing to show the arrow")

      (Beat "make-plans" "make-plans" ivy.id
        "Ivy looks between two low patches on the stone. ‘It can be my start,’ she says of the marker. ‘Then I go to my circle and come back.’ She considers the other patch. ‘Or it can be the end. My circle can wait at the start.’ Hal offers to move the marker where she asks. Ivy wants you to help her choose."
        "Ivy made two different plans for the marker and circle."
        :after #("ivy-corrects")
        :pattern "make game plans with ?thing")

      (Beat "choose-start" "choose-start" ivy.id
        "‘Let's have the marker at the start,’ you suggest. Ivy nods and points to the first low patch. She wants to leave the paper circle at the other patch, then find her way back to the marker. Hal waits for her to finish speaking. No one has moved either thing for the new game yet; the choice is still only a plan."
        "Ivy chose a game with the marker at the start."
        :after #("make-plans")
        :group "yard-game-choice"
        :pattern "choose the starting marker with ?thing")

      (Beat "set-start" "set-start" hal.id
        "At your request, Hal picks up the marker from the low place and sets it on the starting patch Ivy showed him. The gray wood is easy to see against the stone. He takes his hand away, and Ivy checks the space between the two patches. ‘I can find that,’ she says. Her paper circle is still in her hand."
        "Hal moved the marker onto the starting patch."
        :after #("choose-start")
        :reveal #(#(marker.id start-patch))
        :pattern "ask ?thing to set the start")

      (Beat "start-circle" "start-circle" ivy.id
        "Ivy carries her paper circle to the finish patch. She crouches, smooths the bent edge, and leaves it there. Then she walks back without asking anyone to carry her or point the way. Lena watches her feet rather than calling out directions. The paper is white against the stone, and the gray marker remains at the other patch."
        "Ivy placed her circle at the finish patch."
        :after #("set-start")
        :reveal #(#(circle finish-patch))
        :pattern "invite ?thing to place the finish circle")

      (Beat "start-run" "start-run" ivy.id
        "Ivy starts beside the marker, walks to her circle, and comes back to the same gray oval. At the circle she pauses to look over her shoulder, then turns by herself. ‘It's my home place,’ she says, tapping the stone beside the marker. Lena begins to say ‘left,’ catches herself, and lets Ivy finish the trip in her own time."
        "Ivy completed a trip back to the starting marker."
        :after #("start-circle")
        :pattern "watch ?thing find the start")

      (Beat "start-end" "start-end" lena.id
        "Lena tries the trip after Ivy. She walks out to the circle, turns, and comes back to the marker. ‘Your home place works for me too,’ she says. Ivy grins. ‘Now I can tell you where to go.’ Hal stands back as Ivy points Lena toward the circle again. The marker and circle stay where Ivy chose to use them."
        "Lena joined Ivy's game with the marker at the start."
        :after #("start-run")
        :pattern "join the return game with ?thing")

      (Beat "choose-finish" "choose-finish" ivy.id
        "‘Let's have the marker at the finish,’ you suggest. Ivy nods and points to the farther low patch. She wants her paper circle to wait at the start, so she can go from the paper to the gray marker. Hal listens, then holds out his hand for her signal. Neither the marker nor the circle has moved for this plan yet."
        "Ivy chose a game with the marker at the finish."
        :after #("make-plans")
        :group "yard-game-choice"
        :pattern "choose the finishing marker with ?thing")

      (Beat "set-finish" "set-finish" hal.id
        "At your request, Hal picks up the marker from the low place and sets it on the finish patch Ivy showed him. The gray oval lies flat, with plenty of stone around it. Ivy looks from it to the other patch. ‘That's where I stop,’ she says. Her paper circle is still in her hand, ready for the start."
        "Hal moved the marker onto the finish patch."
        :after #("choose-finish")
        :reveal #(#(marker.id finish-patch))
        :pattern "ask ?thing to set the finish")

      (Beat "finish-circle" "finish-circle" ivy.id
        "Ivy carries her paper circle to the starting patch and places it there. She presses the bent edge flat with her palm, then takes her hand away. The circle stays on the stone. ‘I start here,’ she says, standing beside it and looking across to the marker. Lena gives her room and waits to see what she will do."
        "Ivy placed her circle at the starting patch."
        :after #("set-finish")
        :reveal #(#(circle start-patch))
        :pattern "invite ?thing to place the starting circle")

      (Beat "finish-run" "finish-run" ivy.id
        "Ivy begins at the paper circle and walks to the gray marker. Halfway there she slows, looks at the oval, and chooses her own last few steps. She stops with both boots beside it. ‘Finished!’ she calls. Lena claps once, then asks if Ivy will show her where to start. Ivy points back to the white circle."
        "Ivy completed a trip from her circle to the finishing marker."
        :after #("finish-circle")
        :pattern "watch ?thing find the finish")

      (Beat "finish-end" "finish-end" lena.id
        "Lena starts at the circle and walks to the marker, just as Ivy showed her. At the end she makes a very small bow. Ivy laughs. ‘Again, but slower!’ This time Lena lets Ivy call out when she has arrived. Hal watches from beside the stone path. The circle stays at the start and the marker stays at the finish."
        "Lena joined Ivy's game with the marker at the finish."
        :after #("finish-run")
        :pattern "join the finishing game with ?thing")

      (Beat "ivy-wish" "ivy-wish" ivy.id
        "‘I want to do the going,’ Ivy says. She takes two careful steps and turns back to you. ‘Not in somebody's arms. Me.’ She is happy for the others to watch, and she wants to tell them where the game starts. Lena listens without answering for her. Ivy gives her a quick smile, then makes a circle in the air with one finger."
        "Ivy explained that she wants to move through her game herself."
        :after #("catch-circle")
        :pattern "ask ?thing who will play")

      (Beat "hal-loan" "hal-loan" hal.id
        "Hal rubs a little dust from his thumb. ‘The marker belongs to the school,’ he says. ‘I brought it down and lent it to Ivy for this game.’ He remembers the covered shelf where it was kept, high above her hand. He does not ask her to pretend she reached it. ‘She can tell us what she wants to make with it.’"
        "Hal explained the loan and the high shelf."
        :after #("lend-marker")
        :pattern "ask ?thing about the loan")

      (Beat "lena-shape" "lena-shape" lena.id
        "Lena makes an oval with her hands, bringing them closer at each end. ‘I thought an end was an arrow,’ she says. ‘Ivy had looked at both sides, and I hadn't.’ She tips her head toward her sister. ‘Next time I'll ask what you saw before I tell you what it means.’ Ivy says, ‘Good,’ in a very grownup voice."
        "Lena described how she thought the oval shape was an arrow."
        :after #("ivy-corrects")
        :pattern "ask ?thing about the shape")

      (Beat "ivy-first-try" "ivy-first-try" ivy.id
        "Ivy bends her knees and shows you how she got into a crouch when she put the marker down. ‘Like this. Then I stood up.’ She straightens with both hands in the air. ‘I didn't need a hand for that bit.’ Hal says he saw her do it. Ivy gives a little nod, as if he has answered a question she did not need to ask."
        "Ivy showed how she set down the marker on her first try."
        :after #("try-marker")
        :pattern "ask ?thing to show her crouch")

      (Beat "hal-shelf" "hal-shelf" hal.id
        "Hal points up toward the covered shelf. ‘I could reach the cover. Ivy couldn't get her fingers to the edge when she tried.’ He looks down at Ivy, who stretches an arm up again just to show him. ‘Still high,’ she says. Hal smiles. ‘Yes. That didn't tell us what you could do once the marker was down, though.’"
        "Hal remembered Ivy's failed reach and her later chance to try."
        :after #("try-marker")
        :pattern "ask ?thing about the high shelf")
      )
    :rooms [road.id yard.id annex.id]
    :closed [annex.id]
    :cast {hal.id road.id lena.id road.id ivy.id road.id}
    :props {marker.id shelf
            curb road.id
            circle curb
            shelf yard.id
            ground yard.id
            start-patch yard.id
            finish-patch yard.id}
    :local {curb (Entity "feature" "the curb" #("curb")
                   "The low curb runs beside the paved road.")
            circle (Entity "feature" "the paper circle" #("circle" "paper circle")
                     "A small white paper circle with a bent edge.")
            shelf (Entity "feature" "the high shelf" #("shelf" "high shelf")
                    "A high shelf with a closed cover.")
            ground (Entity "feature" "the low place" #("low place")
                     "A low place on the stone where Ivy can set something down.")
            start-patch (Entity "feature" "the starting patch" #("starting patch" "start patch")
                          "A low patch of stone at one end of the game.")
            finish-patch (Entity "feature" "the finish patch" #("finish patch")
                           "A low patch of stone at the other end of the game.")}
    :details {yard.id "The Stone Yard is outside, with a firm stone floor and a clear way to Fern Road."
              road.id "Fern Road is paved. The Stone Yard is beside the school annex."
              annex.id "The school annex has a wooden door and a wide window."
              marker.id "The small gray wooden marker is an oval with a plain face and a plain back."}
    :aliases {hal.id #("hal")
              lena.id #("lena")
              ivy.id #("ivy")
              marker.id #("marker" "stone yard marker")}
    :fixtures [marker.id curb circle shelf ground start-patch finish-patch]
    :open-holders {curb "on" ground "on" start-patch "on" finish-patch "on"}
    :answers {"where is the marker" marker-place
              "where is the paper circle" circle-place
              "what can ivy do" ivy-attempt
              "what did lena get wrong" lena-mistake
              "what did hal lend" loan-state
              "which game was chosen" game-choice}
    :village v))

(setv common
  #("catch paper circle before it blows"
    "where is the paper circle"
    "where is the marker"
    "follow ivy toward the yard"
    "where is the paper circle"
    "where is the marker"
    "go to stone yard"
    "ask ivy to reach the shelf"
    "what can ivy do"
    "where is the marker"
    "ask hal to lend the marker"
    "where is the marker"
    "what did hal lend"
    "invite ivy to try the marker"
    "where is the marker"
    "what can ivy do"
    "ask lena to show the arrow"
    "what did lena get wrong"
    "make game plans with ivy"
    "which game was chosen"))

(setv start-route
  #("choose the starting marker with ivy"
    "which game was chosen"
    "where is the marker"
    "ask hal to set the start"
    "where is the marker"
    "where is the paper circle"
    "invite ivy to place the finish circle"
    "where is the paper circle"
    "watch ivy find the start"
    "what can ivy do"
    "join the return game with lena"))

(setv finish-route
  #("choose the finishing marker with ivy"
    "which game was chosen"
    "where is the marker"
    "ask hal to set the finish"
    "where is the marker"
    "where is the paper circle"
    "invite ivy to place the starting circle"
    "where is the paper circle"
    "watch ivy find the finish"
    "what can ivy do"
    "join the finishing game with lena"))

(setv walkthroughs
  {"start-end" (+ common start-route)
   "finish-end" (+ common finish-route)})

(setv optional-talk
  #("ask ivy who will play"
    "ask hal about the loan"
    "ask lena about the shape"
    "ask ivy to show her crouch"
    "ask hal about the high shelf"))

(setv optional-walkthroughs
  {"start-end" (+ common optional-talk start-route)
   "finish-end" (+ common optional-talk finish-route)})
