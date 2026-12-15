"A large gift and a small tin on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "beth-knox-pocket-tin")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      mara (v.fact "mara-gill")
      home (v.fact "fernwick-27-bracken-hill")
      hill (v.fact "bracken-hill")
      brae (v.fact "school-brae")
      beth-pronouns (get beth.fields "pronouns")
      ewan-pronouns (get ewan.fields "pronouns")
      mara-pronouns (get mara.fields "pronouns")
      street-access (hill.attribute "access")
      home-access (get home.fields "access")
      sheet "knox-gift-sheet"
      trestle "knox-gift-trestle"
      frame "knox-gift-frame"
      scissors "knox-gift-scissors"
      slip "knox-gift-slip"
      ledge "knox-gift-ledge"
      lid "knox-gift-lid")

(assert (and (= (tin.attribute "base") "tin")
             (= (tin.one "owner") beth.id)))
(assert (tin.allowed? "shift" beth.id))
(assert (in beth.id (ewan.targets "parent")))
(assert (and (= beth-pronouns "she") (= ewan-pronouns "he")
             (= mara-pronouns "she")))
(assert (and (= street-access "open") (= home-access "family")
             (in brae.id (hill.targets "joins"))))

(setv entry-room hill.id
      anchor-facts #("beth-knox-pocket-tin" "beth-knox" "ewan-knox"
                     "mara-gill" "fernwick-27-bracken-hill"
                     "bracken-hill" "school-brae"))

(defn tin-place [w]
  (at-item w tin.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn slip-place [w]
  (at-item w slip))

(defn gift-plan [w]
  (cond
    (in "whole-end" w.story)
      "Mara accepted the whole drawing on the frame."
    (in "small-end" w.story)
      "Mara accepted the small corner. Ewan kept the rest of the drawing."
    (in "cut-corner" w.story)
      "Ewan chose the small corner, and it has been cut from the drawing."
    (in "choose-small" w.story)
      "Ewan chose the small corner, but it has not been cut yet."
    (in "frame-sheet" w.story)
      "Ewan chose the whole drawing, and it is on the frame for Mara."
    (in "choose-whole" w.story)
      "Ewan chose to show Mara the whole drawing. The choice itself did not move it."
    (in "offer" w.story)
      "Ewan can invite Mara to the whole drawing or give her a small corner in the tin."
    True
      "Ewan wants to give Mara his drawing, but has not settled how she will see it."))

(defn trial-state [w]
  (cond
    (in "free-sheet" w.story)
      "The rolled sheet stuck out of the tin. Ewan took it out and opened it again."
    (in "try-tin" w.story)
      "The rolled sheet is in the tin, but most of it sticks out and the lid will not close."
    True
      "The sheet has not yet been tried in the tin."))

(defn drawing-state [w]
  (cond
    (in "cut-corner" w.story)
      "A small corner has been cut from the drawing. The rest is still a large sheet."
    (in "free-sheet" w.story)
      "The drawing was rolled for the tin, then opened again. Its corner has not been cut."
    (in "try-tin" w.story)
      "The drawing is rolled for the tin. Its corner has not been cut."
    True
      "The drawing is a whole sheet. Its corner has not been cut."))

(defn mara-place [w]
  (at-item w mara.id))

(defn ewan-place [w]
  (at-item w ewan.id))

(setv story-type
  (connected-story
    "The Gift Beyond the Tin"
    hill.id
    "Ewan's drawing is already slipping from his arms. It is wider than his coat, and a breeze is lifting one edge. Beth reaches for her small gray pocket tin. ‘It might roll up,’ she says. Across the junction on School Brae, Mara is waiting for Ewan. He wants to give her the drawing, but first he needs a hand with it."
    "Help Ewan try the tin, then find a way for Mara to receive his gift."
    {"whole-end" #("whole-drawing" "Mara stays by the frame with the whole drawing.")
     "small-end" #("small-corner" "Mara keeps the corner; Ewan has Beth's tin.")}
    #(
      (Beat "steady-sheet" "steady-sheet" ewan.id
        "You catch the lifting edge before it folds over Ewan's face. Together you lower the sheet onto a small trestle beside the path. Its painted line of roofs runs almost from one end to the other. ‘I wanted Mara to have the whole view,’ Ewan says. He keeps a hand on one corner while the paper settles with a dry rustle."
        "You and Ewan placed the drawing on the trestle."
        :reveal #(#(sheet trestle))
        :pattern "steady the drawing with ?thing")

      (Beat "show-tin" "show-tin" beth.id
        "Beth sets her oval gray tin on the trestle beside the drawing. The lid gives a little click as she takes it off and lays it next to the tin. ‘Let's see whether it helps before anyone goes anywhere,’ she says. Ewan looks from the tin to the wide sheet. He turns his head, as if that might make the sheet narrower."
        "Beth placed her open tin beside the drawing."
        :after #("steady-sheet")
        :reveal #(#(tin.id trestle) #(lid trestle))
        :pattern "ask ?thing to show the tin")

      (Beat "try-tin" "try-tin" sheet
        "You roll the sheet gently with Ewan and set one end in the open tin. The roll stands up far beyond the rim. Beth brings the lid near, then stops: it cannot reach the tin without crushing the painted paper. ‘Oh,’ she says, with a quick smile. ‘I was thinking of a much smaller drawing.’ Ewan holds the roll while you let go."
        "The rolled drawing stands in the tin and will not fit."
        :after #("show-tin")
        :reveal #(#(sheet tin.id))
        :pattern "roll ?thing into the tin")

      (Beat "free-sheet" "free-sheet" ewan.id
        "Ewan lifts the roll out and opens it on the trestle again. A soft curl remains at each end, but the painted roofs are still clear. Beth leaves the lid beside the tin. ‘I guessed wrong,’ she says. ‘I'm glad we tried it here.’ Ewan presses the sheet flat with his palms and studies one small corner of the picture."
        "Ewan returned the drawing to the trestle."
        :after #("try-tin")
        :reveal #(#(sheet trestle))
        :pattern "free the drawing with ?thing")

      (Beat "offer" "offer-gift" ewan.id
        "Ewan points to a tiny painted window at the corner. ‘I could cut that bit out for Mara. It would go in the tin, but the rest would stay with me.’ Beth points to the frame beside the trestle. ‘Or Mara could come here and see all of it.’ Ewan asks you which he should do. His hand stays on the uncut sheet."
        "Ewan offered a whole drawing or a small corner."
        :after #("free-sheet")
        :pattern "weigh the gift with ?thing")

      (Beat "choose-whole" "choose-whole" ewan.id
        "‘The whole thing,’ you say. Ewan lets out a breath. ‘I hoped you'd say that. Mara can see the little window and the roofs together.’ Beth asks whether Mara would be willing to come up from School Brae. Ewan nods toward the junction. The drawing stays on the trestle; nobody has lifted it onto the frame yet."
        "Ewan chose the whole drawing; it remains on the trestle."
        :after #("offer") :group "gift-choice"
        :pattern "choose the whole gift with ?thing")

      (Beat "invite-mara" "invite-mara" mara.id
        "Mara listens to your invitation on School Brae. ‘A drawing too wide for a tin? Now I want to see it.’ She walks with you toward Bracken Hill, her steps quick on the paving. At the junction she goes ahead to the trestle. ‘Don't tell me which bit to look at first,’ she calls back. ‘I want the surprise.’"
        "Mara walked to the drawing on Bracken Hill."
        :after #("choose-whole")
        :reveal #(#(mara.id hill.id))
        :pattern "invite ?thing to the drawing")

      (Beat "frame-sheet" "frame-sheet" sheet
        "Back on Bracken Hill, you lift the sheet with Ewan and set it on the frame. He holds the lower edge while you settle the upper edge against the wood. The last curl opens in the light. Mara steps back to take in the roofs, the street and the little window together. Beth reaches toward the lid, then leaves it beside the tin."
        "You and Ewan placed the whole drawing on the frame."
        :after #("invite-mara")
        :reveal #(#(sheet frame))
        :pattern "raise ?thing onto the frame")

      (Beat "read-whole" "read-whole" mara.id
        "Mara leans close to the painted window, then steps back again. ‘There's the view I know, and there's the bit I never noticed,’ she says. Ewan shows her a tiny blue mark at the edge of the roof. Beth watches his face rather than pointing anything out. The sheet stays on the frame while Mara follows the line across it."
        "Mara found the painted window in the whole view."
        :after #("frame-sheet")
        :pattern "follow the painted roofs with ?thing")

      (Beat "whole-end" "whole-end" ewan.id
        "Ewan offers Mara the drawing, still resting on the frame. ‘It's yours. I didn't know how to get it to you without folding it all up.’ Mara accepts and puts her hand on the wooden edge. ‘Then I'll come to it for now,’ she says. Beth closes her empty tin on the trestle, and Ewan stands beside Mara as she looks again."
        "Mara accepted the whole drawing on the frame."
        :after #("read-whole")
        :reveal #(#(lid tin.id))
        :pattern "give the whole drawing with ?thing")

      (Beat "choose-small" "choose-small" ewan.id
        "‘The little window,’ you say. Ewan looks at it for a moment, then nods. ‘Mara can keep that bit, and I'll keep the rest. It won't be the same picture, but the window is the part I made for her.’ Beth offers the scissors on the trestle. Ewan points out a cutting line; the sheet is still whole."
        "Ewan chose the small corner; it has not been cut."
        :after #("offer") :group "gift-choice"
        :pattern "choose the small gift with ?thing")

      (Beat "cut-corner" "cut-corner" sheet
        "You take the scissors from the trestle and cut along the line Ewan indicates. The paper makes a crisp sound at each cut. A small square with a blue window comes free; you set it beside the tin and return the scissors. Ewan turns the larger sheet toward himself. The missing corner is plain to see, but the painted roofs remain."
        "You cut the window corner from the drawing."
        :after #("choose-small")
        :reveal #(#(slip trestle))
        :pattern "cut the window from ?thing")

      (Beat "tuck-corner" "tuck-corner" slip
        "You lay the little painted square inside Beth's open tin. This time the paper lies flat under the rim. Beth closes the lid without pressing on the picture. ‘That's a fit,’ she says, and taps the gray top once. Ewan looks at the larger sheet and then at the tin. ‘I'll tell Mara where the rest of the roofs went.’"
        "The cut corner fits inside Beth's closed tin."
        :after #("cut-corner")
        :reveal #(#(slip tin.id) #(lid tin.id))
        :pattern "tuck ?thing into the tin")

      (Beat "lend-tin" "lend-tin" beth.id
        "Beth picks up her closed tin and passes it to Ewan. ‘You may borrow it to take the picture to Mara,’ she says. ‘I'd like the tin back afterward.’ He holds it carefully in one hand. The little window is inside, out of sight. Beth stays beside the larger sheet on the trestle while Ewan gets ready to go to School Brae."
        "Beth lent Ewan her tin for the short trip."
        :after #("tuck-corner")
        :reveal #(#(tin.id ewan.id))
        :pattern "ask ?thing to lend the tin")

      (Beat "send-ewan" "send-ewan" ewan.id
        "Ewan closes his fingers around the tin. ‘I'll take it to her. You can come too.’ He walks down to the junction and turns onto School Brae. Beth stays by the trestle with the larger sheet. Ewan doesn't open the tin on the way; the painted window travels inside it, and he keeps hold of Beth's gray box."
        "Ewan carried Beth's tin to School Brae."
        :after #("lend-tin")
        :reveal #(#(ewan.id brae.id))
        :pattern "send the tin with ?thing")

      (Beat "open-tin" "open-gift-tin" ewan.id
        "On School Brae, Ewan sets the tin on a low ledge and opens it. He lifts out the painted square and lays it beside the box. Mara bends to see the blue window. ‘That's a fine little view,’ she says. Ewan turns the square so she can see it without standing in his light. The tin is empty and still open."
        "Ewan placed the tin and the small picture on the ledge."
        :after #("send-ewan")
        :reveal #(#(tin.id ledge) #(lid ledge) #(slip ledge))
        :pattern "open the gift beside ?thing")

      (Beat "give-corner" "give-corner" ewan.id
        "Ewan offers the square to Mara, who takes it by its plain edges. ‘I cut it from a much bigger drawing,’ he says. ‘The rest is up the hill with Beth.’ Mara holds the little window close, then smiles at him. Ewan closes the empty tin and takes it from the ledge. He will return it to Beth after this visit."
        "Mara took the small picture; Ewan picked up the empty tin."
        :after #("open-tin")
        :reveal #(#(slip mara.id) #(lid tin.id) #(tin.id ewan.id))
        :pattern "offer the window with ?thing")

      (Beat "small-end" "small-end" mara.id
        "Mara holds the painted window against her palm. ‘I'll keep it where I can see it,’ she tells Ewan. ‘And another time I'd like to see those roofs too.’ He laughs. ‘They have a corner missing now.’ The ledge is clear, the picture is in Mara's hand, and Ewan has Beth's tin ready to take back up the hill."
        "Mara accepted the window; Ewan kept the tin for its return."
        :after #("give-corner")
        :pattern "finish the window gift with ?thing")

      (Beat "tin-story" "tin-story" beth.id
        "Beth describes her pocket tin with a fingertip in the air. ‘It's gray, with a plain face and round edges. I keep it on a shelf at home, and it's light enough for my hand.’ She smiles at Ewan. ‘I like keeping little things in it. The lid clicks when it closes. I can find it by touch in my pocket.’"
        "Beth described her small tin."
        :pattern "ask ?thing about her tin")

      (Beat "window-story" "window-story" ewan.id
        "Ewan tells you why he painted the window blue. ‘Mara noticed that one day when we were walking. I thought the color made the roofs look different.’ He rubs a little dry paint from his thumb. ‘I wanted her to have that view, not just hear me say I'd made it.’ Beth listens without telling him which part he ought to give."
        "Ewan explained why the blue window matters to him."
        :pattern "ask ?thing about the blue window")

      (Beat "mara-story" "mara-story" mara.id
        "Mara says she likes the view from the junction, where one street opens into the other. ‘I always find a detail I missed,’ she says. ‘A window, a roof, a bit of color.’ She remembers walking there with Ewan when he stopped to point at a roof. ‘I nearly missed what he saw. I'm glad he asked me to look.’"
        "Mara described the view she likes at the junction."
        :pattern "ask ?thing about the junction")
      )
    :rooms [hill.id brae.id home.id]
    :closed [home.id]
    :cast {beth.id hill.id ewan.id hill.id mara.id brae.id}
    :props {tin.id beth.id sheet ewan.id trestle hill.id frame hill.id
            scissors trestle slip None ledge brae.id lid beth.id}
    :local
      {sheet (Entity "feature" "the painted sheet" #("sheet" "drawing")
               "A large sheet with Ewan's painted view of roofs and a blue window.")
       trestle (Entity "feature" "the small trestle" #("trestle")
                 "A small wooden support beside the public path.")
       frame (Entity "feature" "the drawing frame" #("frame")
               "A wooden frame standing beside the trestle.")
       scissors (Entity "feature" "the scissors" #("scissors")
                  "A pair of scissors for cutting paper.")
       slip (Entity "feature" "the window corner" #("corner" "window")
              "A small square of paper painted with a blue window.")
       ledge (Entity "feature" "the low ledge" #("ledge")
               "A low ledge beside the path on School Brae.")
       lid (Entity "feature" "the tin lid" #("lid")
             "The plain gray lid of Beth's pocket tin.")}
    :fixtures [tin.id sheet trestle frame scissors slip ledge lid]
    :open-holders {trestle "on" frame "on" tin.id "in" ledge "on"}
    :holder-covers {tin.id lid}
    :aliases {beth.id #("beth") ewan.id #("ewan") mara.id #("mara")
              tin.id #("tin")}
    :answers {"where is beths tin" tin-place
              "where is the sheet" sheet-place
              "where is the window corner" slip-place
              "what is the gift plan" gift-plan
              "what happened in the tin" trial-state
              "what has happened to the drawing" drawing-state
              "where is mara" mara-place
              "where is ewan" ewan-place}
    :village v))

(setv common #("ask beth about her tin"
               "where is the sheet"
               "steady the drawing with ewan"
               "where is the sheet"
               "ask beth to show the tin"
               "where is the sheet"
               "roll sheet into the tin"
               "where is the sheet"
               "free the drawing with ewan"
               "where is the sheet"
               "weigh the gift with ewan"
               "where is the sheet"))

(setv walkthroughs
  {"whole-end"
    (+ common
       #("choose the whole gift with ewan"
         "where is the sheet"
         "go to school brae"
         "where is the sheet"
         "invite mara to the drawing"
         "where is the sheet"
         "go to bracken hill"
         "where is the sheet"
         "raise sheet onto the frame"
         "where is the sheet"
         "follow the painted roofs with mara"
         "where is the sheet"
         "give the whole drawing with ewan"))
   "small-end"
    (+ common
       #("choose the small gift with ewan"
         "where is the sheet"
         "cut the window from sheet"
         "where is the sheet"
         "tuck corner into the tin"
         "where is the sheet"
         "ask beth to lend the tin"
         "where is the sheet"
         "send the tin with ewan"
         "where is the sheet"
         "go to school brae"
         "where is the sheet"
         "open the gift beside ewan"
         "where is the sheet"
         "offer the window with ewan"
         "where is the sheet"
         "finish the window gift with mara"))})

(setv optional-walkthroughs
  {"whole-end"
    (+ common
       #("ask ewan about the blue window"
         "choose the whole gift with ewan"
         "go to school brae"
         "ask mara about the junction"
         "invite mara to the drawing"
         "go to bracken hill"
         "raise sheet onto the frame"
         "follow the painted roofs with mara"
         "give the whole drawing with ewan"))
   "small-end"
    (+ common
       #("ask ewan about the blue window"
         "choose the small gift with ewan"
         "cut the window from sheet"
         "tuck corner into the tin"
         "ask beth to lend the tin"
         "send the tin with ewan"
         "go to school brae"
         "ask mara about the junction"
         "open the gift beside ewan"
         "offer the window with ewan"
         "finish the window gift with mara"))})
