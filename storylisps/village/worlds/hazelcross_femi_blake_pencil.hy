"A contest on Hazel Crescent finds two ways to count."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "femi-blake-pencil")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      home (v.fact "hazelcross-29-hazel-crescent")
      street (v.fact "hazel-crescent"))

(assert (and (= (pencil.one "owner") femi.id)
             (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "use") "write")))
(assert (and (= (pencil.one "kept-at") home.id)
             (pencil.allowed? "shift" femi.id)
             (pencil.allowed? "lend" femi.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (in deniz.id (femi.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "cross-piece" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("femi-blake-pencil" "femi-blake" "deniz-lowe"
                     "hazelcross-29-hazel-crescent" "hazel-crescent")
      board "ring-count-board"
      sample "ring-count-sample"
      sample-mat "ring-count-sample-mat"
      sheet "ring-count-sheet"
      drawing-mat "ring-count-drawing-mat"
      femi-marks "ring-count-femi-marks"
      deniz-marks "ring-count-deniz-marks"
      tile "ring-count-tile"
      femi-mat "ring-count-femi-mat"
      deniz-mat "ring-count-deniz-mat")

(defn pencil-place [w] (at-item w pencil.id))
(defn sample-place [w] (at-item w sample))
(defn sheet-place [w] (at-item w sheet))
(defn tile-place [w] (at-item w tile))

(defn sample-count [w]
  (if (in "test-sample" w.story)
    "Femi first counted three strokes against one. Deniz showed him that his three strokes make only two closed rings; Deniz's one stroke makes one ring."
    "Femi has called three strokes against one. The two have not yet compared strokes with closed rings."))

(defn final-rule [w]
  (cond
    (in "choose-rings" w.story)
      "The final round will count closed rings. A dot inside a ring will not add a point."
    (in "choose-dots" w.story)
      "The final round will count dots inside closed rings. The rings themselves will not add points."
    (in "agree-round" w.story)
      "Femi and Deniz have agreed to let you choose either closed rings or dots inside closed rings. The choice has not yet been made."
    (in "offer-rules" w.story)
      "Deniz has offered two ways to count: closed rings, or dots inside closed rings. Femi has not yet agreed to the final round."
    True "There is no agreed rule for the final round yet."))

(defn final-drawing [w]
  (if (or (in "draw-rings" w.story) (in "draw-dots" w.story))
    "On the final sheet, Femi's one closed ring holds three dots. Deniz's two closed rings hold one dot each."
    "The final sheet is blank. Neither player has drawn the final round yet."))

(defn contest-result [w]
  (cond
    (in "count-rings" w.story)
      "The final count is two closed rings for Deniz and one for Femi. Deniz won that round."
    (in "count-dots" w.story)
      "The final count is three dots for Femi and two for Deniz. Femi won that round."
    True "The final round has not been counted."))

(setv story-type
  (connected-story
    "Femi Counts the Lines"
    street.id
    "‘Three to one! I win!’ Femi's pencil stops above a sheet on a small board. Deniz bends closer, then laughs. ‘You may have counted the wrong thing.’ On Hazel Crescent, the two neighbors have been drawing rings for a contest. Femi has brought his gray pencil from home; he keeps it in his own hand. The little blue tile for the winner is still between them."
    "Find out what Femi counted, then help the neighbors agree on and play a final round."
    {"rings-end" #("deniz-wins-rings" "The blue tile stays on Deniz's mat, beside the final drawing.")
     "dots-end" #("femi-wins-dots" "The blue tile stays on Femi's mat, beside the final drawing.")}
    #(
      (Beat "hear-count" "hear-count" femi.id
        "Femi taps the board with his free hand. ‘Look: three marks for me, one for Deniz.’ His quick smile disappears when Deniz points at the first shape. A little breeze lifts one corner of the sample sheet. ‘I thought we were counting rings,’ they say. Femi holds his pencil above the paper, not quite ready to make another mark."
        "Femi called the sample three to one; Deniz questioned his count."
        :pattern "hear the count from ?thing")

      (Beat "slide-sample" "slide-sample" board
        "You slide the sample onto the small mat at the side of the board. Its corner settles under the edge of the mat. Femi's two shapes are together on one side; Deniz's single shape is on the other. Femi leans in. ‘I can see my three lines better now,’ he says. Deniz puts a finger beside the first shape."
        "You moved the sample onto its mat."
        :after #("hear-count") :reveal #(#(sample sample-mat))
        :pattern "slide the sample across ?thing")

      (Beat "test-sample" "test-sample" deniz.id
        "‘Follow the lines, not the pencil lifts,’ Deniz says. Femi follows the first shape with the end of his pencil. Two strokes meet to make one closed ring; his other stroke makes a second. Deniz's single stroke makes one ring. ‘Oh,’ says Femi. ‘Three strokes, two rings.’ He rubs his chin. His sample still has more rings, but not three."
        "Femi found that three strokes made two rings."
        :after #("slide-sample")
        :pattern "test the sample with ?thing")

      (Beat "offer-rules" "offer-rules" deniz.id
        "Deniz takes a breath. ‘For the last round we could count closed rings. Or we could count dots inside closed rings. One dot is one point, even if there are several in a ring.’ They prefer rings: ‘I like making the ends meet.’ Femi likes the dots. ‘A ring can hold a whole little crowd,’ he says."
        "Deniz offered a ring count and a dot count."
        :after #("test-sample")
        :pattern "invite a rule from ?thing")

      (Beat "agree-round" "agree-round" femi.id
        "Femi looks from the blank sheet to Deniz. ‘We each draw what we like, then the count follows the rule chosen before we draw.’ Deniz agrees, and asks you to choose which rule. Femi will keep hold of his pencil and draw for them both. Neither puts a mark on the final sheet yet. The blue tile remains between the two mats."
        "Both players agreed to let the visitor choose the final rule."
        :after #("offer-rules")
        :pattern "settle the final round with ?thing")

      (Beat "choose-rings" "choose-rings" deniz.id
        "‘Closed rings,’ you say. Deniz grins and makes a circle in the air with one finger. Femi nods. ‘Dots can go inside, but they won't count.’ The blank sheet stays where it is, and the blue tile stays between the mats. Deniz asks Femi for two rings, each with a dot inside. Femi says he has a different drawing in mind."
        "The visitor chose to count closed rings."
        :after #("agree-round") :group "final-rule"
        :pattern "choose closed rings with ?thing")

      (Beat "draw-rings" "draw-rings" femi.id
        "You move the blank sheet onto the drawing mat. Femi draws one closed ring with three dots inside. Then, at Deniz's request, he draws two closed rings with one dot in each. The pencil makes a soft sound on the paper. He holds it up at the end. ‘No extra points for my crowd,’ he says and smiles at the three dots."
        "The final drawing is on the drawing mat."
        :after #("choose-rings")
        :reveal #(#(sheet drawing-mat) #(femi-marks sheet) #(deniz-marks sheet))
        :pattern "draw the ring round with ?thing")

      (Beat "count-rings" "count-rings" deniz.id
        "Deniz follows the outside of each shape without covering the dots. ‘One for Femi. One, two for me.’ Femi checks the joins and finds all three rings closed. ‘Two to one,’ he says. ‘Those are rings, not strokes this time.’ The tile is still between the mats. Deniz waits for you to move it rather than reaching across the drawing."
        "Deniz won the final round by two closed rings to one."
        :after #("draw-rings")
        :pattern "count the closed shapes with ?thing")

      (Beat "award-rings" "award-rings" tile
        "You slide the blue tile onto Deniz's mat. It makes a small click against the board. Deniz puts a finger beside it, pleased, while Femi holds the sheet flat with his free hand. The three dots in his ring are still easy to see, but they have not added to the ring count. The tile now rests on Deniz's side."
        "You moved the tile to Deniz's mat."
        :after #("count-rings") :reveal #(#(tile deniz-mat))
        :pattern "slide the ring prize onto the mat with ?thing")

      (Beat "rings-end" "finish-rings" deniz.id
        "Deniz looks at Femi's crowded ring, then at their two neat ones. ‘I nearly asked for one big ring,’ they say. Femi turns his pencil slowly in his hand. ‘Then my dots might have had a neighbour.’ Deniz laughs so suddenly that the sample lifts in the breeze again. The tile stays on their mat and the final drawing stays open."
        "The ring round ended with the tile on Deniz's mat."
        :after #("award-rings")
        :pattern "finish the ring round with ?thing")

      (Beat "choose-dots" "choose-dots" femi.id
        "‘Dots inside closed rings,’ you say. Femi gives the pencil a little turn in his fingers. ‘One point for each dot, not each ring,’ he says, and Deniz agrees. The blank sheet stays where it is, and the blue tile stays between the mats. Deniz asks for two rings with one dot in each. Femi says he has another idea."
        "The visitor chose to count dots inside closed rings."
        :after #("agree-round") :group "final-rule"
        :pattern "choose the inside dots with ?thing")

      (Beat "draw-dots" "draw-dots" femi.id
        "You move the blank sheet onto the drawing mat. Femi draws one closed ring with three dots inside. Then, at Deniz's request, he draws two closed rings with one dot in each. The pencil makes a soft sound on the paper. Femi lifts its point. ‘My three are all in one room,’ he says. Deniz bends close to see them."
        "The final drawing is on the drawing mat."
        :after #("choose-dots")
        :reveal #(#(sheet drawing-mat) #(femi-marks sheet) #(deniz-marks sheet))
        :pattern "draw the dot round with ?thing")

      (Beat "count-dots" "count-dots" deniz.id
        "Deniz checks that each dot is inside a closed ring. ‘Three for Femi. One, two for me.’ Femi follows their count with the pencil, keeping its point above the paper. ‘Three to two,’ he says. ‘This time I know what the three means.’ The tile is still between the mats. Deniz asks you to move it to Femi's side."
        "Femi won the final round by three inside dots to two."
        :after #("draw-dots")
        :pattern "count the inside marks with ?thing")

      (Beat "award-dots" "award-dots" tile
        "You slide the blue tile onto Femi's mat. It makes a small click against the board. Femi puts a finger beside it, pleased, while Deniz holds the sheet flat. Their two rings are still easy to see, but they have not added to the dot count. The tile now rests on Femi's side, a little way from his pencil hand."
        "You moved the tile to Femi's mat."
        :after #("count-dots") :reveal #(#(tile femi-mat))
        :pattern "slide the dot prize onto the mat with ?thing")

      (Beat "dots-end" "finish-dots" femi.id
        "Femi looks at the three dots in his ring and then at the tile. Deniz points to the two separate rings. ‘Mine have more room,’ they say. Femi turns his pencil slowly in his hand. ‘Mine will have to take turns sitting down.’ Deniz laughs, and the sample lifts in the breeze. The tile stays on his mat and the final drawing stays open."
        "The dot round ended with the tile on Femi's mat."
        :after #("award-dots")
        :pattern "finish the dot round with ?thing")

      (Beat "pencil-story" "pencil-story" femi.id
        "Femi holds out his hand so you can see the gray pencil without taking it. ‘It's mine. I brought it from my desk at home because I wanted to draw the rings myself.’ The wood is plain and the pencil sits firmly in his hand. ‘I don't mind drawing Deniz's shapes too. They tell me where to put the marks.’"
        "Femi showed the pencil he brought from his desk."
        :after #("hear-count")
        :pattern "ask ?thing about the gray pencil")

      (Beat "deniz-work" "deniz-work" deniz.id
        "Deniz looks at the pale space between the marks. ‘I paint at Hazel Stage Store. When I'm making a shape, I notice the space inside as much as the line around it.’ They spread their fingers above the board. ‘A tiny gap can change what you see.’ Femi follows the air between their fingers and nods."
        "Deniz spoke about noticing the space inside a shape."
        :after #("hear-count")
        :pattern "ask ?thing about painted shapes")

      (Beat "femi-mistake" "femi-mistake" femi.id
        "‘I lifted the pencil three times and thought that meant three rings,’ Femi says. ‘I was pleased with the number, so I didn't follow the lines around.’ He points toward the sample with the pencil still in his hand. ‘Deniz didn't say I drew badly. They asked what I meant to count. That's a much better question.’"
        "Femi explained how he counted strokes as rings."
        :after #("test-sample")
        :pattern "ask ?thing about the first mistake")

      (Beat "deniz-gap" "deniz-gap" deniz.id
        "Deniz holds a finger just above the sample. ‘If the ends don't meet, I wouldn't call it a closed ring. For the final round we should look at the joins before counting.’ They lift their finger without touching the paper. ‘Dots can sit in the middle of an open shape too, but that isn't the dot rule I offered.’"
        "Deniz described what would make a ring open."
        :after #("offer-rules")
        :pattern "ask ?thing about a gap")

      (Beat "tie-talk" "tie-talk" femi.id
        "Femi studies the little blue tile. ‘If the final count is the same, let's leave it between our mats,’ he says. Deniz likes that. ‘Then we can both see it without cutting it in half.’ Femi puts the pencil behind his ear for a moment, then takes it back into his hand. The tile does not move."
        "The players agreed where the tile would stay in a tie."
        :after #("agree-round")
        :pattern "ask ?thing about a tie")

      (Beat "shape-talk" "shape-talk" deniz.id
        "‘I wanted two rings for the last drawing,’ Deniz says. ‘Not because two is always better, but because I like the little spaces side by side.’ Femi says he likes a crowd in one space. Deniz smiles. ‘It was worth saying what we each wanted before you chose what to count. Otherwise I might have guessed wrong again.’"
        "Deniz explained their wish for two separate rings."
        :after #("agree-round")
        :pattern "ask ?thing about the two spaces")
    )
    :rooms [street.id]
    :cast {femi.id street.id deniz.id street.id}
    :props {pencil.id femi.id
            board street.id
            sample board
            sample-mat board
            sheet board
            drawing-mat board
            femi-marks None
            deniz-marks None
            tile board
            femi-mat board
            deniz-mat board}
    :local {
      board (Entity "feature" "the contest board" #("board")
        "A small board on the public street holds paper, two mats and a blue tile.")
      sample (Entity "feature" "the sample sheet" #("sample" "sample sheet")
        "Femi's side has two closed rings made with three strokes. Deniz's side has one closed ring made with one stroke.")
      sample-mat (Entity "feature" "the sample mat" #("sample mat")
        "A small mat at the side of the board holds the sample flat.")
      sheet (Entity "feature" "the final sheet" #("final sheet" "sheet")
        "A sheet for the last drawing. Ask what is on the final sheet to see its marks.")
      drawing-mat (Entity "feature" "the drawing mat" #("drawing mat")
        "A flat mat on the board gives the final sheet a place of its own.")
      femi-marks (Entity "feature" "Femi's final marks" #("femi marks")
        "One closed ring holds three dots.")
      deniz-marks (Entity "feature" "Deniz's final marks" #("deniz marks")
        "Two closed rings hold one dot each.")
      tile (Entity "feature" "the blue tile" #("tile" "blue tile")
        "A little blue tile marks the side of the winner.")
      femi-mat (Entity "feature" "the Femi mat" #("femi mat")
        "A small mat on Femi's side of the board.")
      deniz-mat (Entity "feature" "the Deniz mat" #("deniz mat")
        "A small mat on Deniz's side of the board.")}
    :details {pencil.id "Femi's pencil is gray, plain and made of wood. He uses it to write and draw."}
    :aliases {femi.id #("femi") deniz.id #("deniz") pencil.id #("pencil" "gray pencil")}
    :fixtures [pencil.id board sample sample-mat sheet drawing-mat
               femi-marks deniz-marks tile femi-mat deniz-mat]
    :open-holders {board "on" sample-mat "on" drawing-mat "on"
                   sheet "on" femi-mat "on" deniz-mat "on"}
    :answers {"where is the pencil" pencil-place
              "where is the sample" sample-place
              "where is the final sheet" sheet-place
              "where is the blue tile" tile-place
              "what did femi count" sample-count
              "what is the final rule" final-rule
              "what is on the final sheet" final-drawing
              "who won the final round" contest-result}
    :village v))

(setv common
  #("hear the count from femi"
    "where is the sample"
    "slide the sample across board"
    "where is the sample"
    "what did femi count"
    "test the sample with deniz"
    "what did femi count"
    "invite a rule from deniz"
    "settle the final round with femi"
    "what is the final rule"
    "where is the pencil"
    "where is the final sheet"
    "what is on the final sheet"
    "where is the blue tile"))

(setv walkthroughs
  {"rings-end"
   (+ common
      #("choose closed rings with deniz"
        "what is the final rule"
        "where is the final sheet"
        "draw the ring round with femi"
        "where is the final sheet"
        "what is on the final sheet"
        "count the closed shapes with deniz"
        "who won the final round"
        "where is the blue tile"
        "slide the ring prize onto the mat with tile"
        "where is the blue tile"
        "where is the pencil"
        "finish the ring round with deniz"))
   "dots-end"
   (+ common
      #("choose the inside dots with femi"
        "what is the final rule"
        "where is the final sheet"
        "draw the dot round with femi"
        "where is the final sheet"
        "what is on the final sheet"
        "count the inside marks with deniz"
        "who won the final round"
        "where is the blue tile"
        "slide the dot prize onto the mat with tile"
        "where is the blue tile"
        "where is the pencil"
        "finish the dot round with femi"))})

(setv optional-walkthroughs
  {"rings-end"
   (+ common
      #("ask femi about the gray pencil"
        "ask deniz about painted shapes"
        "ask femi about the first mistake"
        "ask deniz about a gap"
        "ask femi about a tie"
        "ask deniz about the two spaces"
        "choose closed rings with deniz"
        "draw the ring round with femi"
        "count the closed shapes with deniz"
        "slide the ring prize onto the mat with tile"
        "finish the ring round with deniz"))
   "dots-end"
   (+ common
      #("ask femi about the gray pencil"
        "ask deniz about painted shapes"
        "ask femi about the first mistake"
        "ask deniz about a gap"
        "ask femi about a tie"
        "ask deniz about the two spaces"
        "choose the inside dots with femi"
        "draw the dot round with femi"
        "count the inside marks with deniz"
        "slide the dot prize onto the mat with tile"
        "finish the dot round with femi"))})
