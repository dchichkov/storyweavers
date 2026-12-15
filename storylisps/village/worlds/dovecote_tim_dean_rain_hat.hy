"Tim's rain hat and a very large number."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "tim-dean-rain-hat")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      anna (v.fact "anna-yu")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch"))

(assert (and (= (hat.one "owner") tim.id)
             (hat.allowed? "shift" tim.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "shape") "oval")))
(assert (and (= (get tim.fields "pronouns") "he")
             (= (get billy.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in anna.id (billy.targets "neighbor"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("tim-dean-rain-hat" "tim-dean" "billy-dean"
                     "anna-yu" "dovecote-27-stone-arch" "stone-arch")
      board "hat-number-board"
      paper "hat-number-paper"
      patch "hat-number-patch"
      scraps "hat-number-scraps"
      gauge "hat-number-gauge"
      test-card "hat-number-test-card")

(defn hat-place [w]
  (at-item w hat.id))

(defn paper-place [w]
  (at-item w paper))

(defn scraps-place [w]
  (at-item w scraps))

(defn number-state [w]
  (cond
    (in "correct-number" w.story)
    "The first number, 61, was crossed out. Tim wrote 16 for the width Billy measured."
    (in "replay-number" w.story)
    "Tim has shown how he wrote six before one. The paper still says 61."
    (in "measure-width" w.story)
    "Billy measured 16 centimeters across the hat. The paper still says 61."
    True
    "The paper says 61 centimeters. Nobody has checked the number here yet."))

(defn plan-state [w]
  (cond
    (in "choose-oval" w.story)
    "Tim chose an oval paper pattern. Choosing it did not cut the paper."
    (in "choose-strip" w.story)
    "Tim chose a folded measuring strip. Choosing it did not cut the paper."
    (in "compare-plans" w.story)
    "Tim has two ideas: an oval pattern or a folded strip. He has not chosen one."
    True
    "Tim has not chosen what to make."))

(defn paper-state [w]
  (cond
    (in "set-oval" w.story)
    "The cut oval is on the board. The scraps are on the patch."
    (in "cut-oval" w.story)
    "The paper is cut into an oval. The oval and scraps are on the patch."
    (in "fold-strip" w.story)
    "Tim has the folded strip. The scraps are on the patch."
    (in "cut-strip" w.story)
    "The paper is cut into a long strip. The strip and scraps are on the patch."
    (in "correct-number" w.story)
    "The paper is still whole. It has the corrected number on it."
    True
    "The paper is still whole, with the first number on it."))

(defn measurement-state [w]
  (cond
    (in "replay-number" w.story)
    "Billy said one six for 16 centimeters. Tim showed that he had written the digits in the other order."
    (in "measure-width" w.story)
    "Billy read 16 centimeters across the hat. Tim has not yet shown how he got 61."
    True
    "The width has not yet been measured here."))

(defn test-state [w]
  (if (in "test-fold" w.story)
    "Billy folded the test card and left it on the patch."
    "The test card has not been folded."))

(setv story-type
  (connected-story
    "Tim and the Sixty One Centimeter Hat"
    street.id
    "‘Sixty one centimeters?’ Tim holds his rain hat close and looks closely at a number on a sheet of paper. The sheet lies on a small board beside the paved way on Stone Arch. Billy has a measuring strip; Anna has stopped beside them. Tim wants to make something for his hat, but that number seems much too big. A light breeze lifts one corner of the sheet."
    "Find out how Tim got the number, then help him make something with the corrected width."
    {"oval-end" #("oval-pattern" "The oval pattern stays on the board, ready for Tim to use.")
     "strip-end" #("folded-strip" "Tim holds the folded strip, ready to use as a measure.")}
    #(
      (Beat "suggest-shade" "suggest-shade" tim.id
        "You suggest making a paper shade for the hat, using the number on the sheet. Tim's eyes grow wider. ‘All the way to sixty one?’ He holds his hands apart, then a little farther apart. The space between them looks big enough for more than his head. ‘I'd like something for the hat,’ he says quietly, ‘but I don't want to waste the whole sheet.’"
        "The visitor suggested a shade using the first number."
        :pattern "suggest a shade to ?thing")

      (Beat "challenge-shade" "challenge-shade" anna.id
        "Anna shakes her head. ‘I don't think that shade will fit, not if that's the width.’ She holds her hands beside the paper, then beside Tim's hands. ‘A number can look very sure of itself. Let's find out where this one came from before we cut.’ Tim smiles at that. Billy lifts his measuring strip but waits for Tim to bring the hat closer."
        "Anna questioned the proposed width before any cutting."
        :after #("suggest-shade") :pattern "challenge the shade with ?thing")

      (Beat "set-hat" "set-hat" tim.id
        "Tim brings his blue rain hat from his hands and sets it on the board beside the paper. Its gray trim makes a quiet line around the edge. ‘It's mine,’ he says. ‘You can help me measure it here. I'll move it when it needs moving.’ The light nylon settles without a sound. Billy turns his strip so its marks face up."
        "Tim set his own hat on the board for the measurement."
        :after #("challenge-shade") :reveal #(#(hat.id board))
        :pattern "set the hat with ?thing")

      (Beat "measure-width" "measure-width" billy.id
        "Billy lays his measuring strip across the hat at its widest point. He puts zero at one edge and reads the mark at the other. ‘One six. Sixteen centimeters,’ he says in his low voice. He leaves the strip beside the hat so Tim can see both marks. Tim looks from the strip to the big 61 on the paper and presses his lips together."
        "Billy measured sixteen centimeters across the hat."
        :after #("set-hat") :reveal #(#(gauge board))
        :pattern "measure the width with ?thing")

      (Beat "replay-number" "replay-number" tim.id
        "Tim traces the two numbers in the air. ‘You said one six. I wrote the six first, then the one.’ He does it again slowly, making 61 with his finger. Billy says the same two numbers again, and Tim repeats his mistake on purpose. ‘There it is,’ Tim says. He laughs once, surprised that a small change made the hat so big."
        "Tim reproduced the reversed digits."
        :after #("measure-width") :pattern "replay the digits with ?thing")

      (Beat "compare-widths" "compare-widths" anna.id
        "Anna sets one finger at zero on the strip and another at sixteen. ‘This is the width Billy read.’ Then she spreads her hands much farther apart. ‘Sixty one would go well beyond the strip.’ Tim looks at the hat again. ‘My shade would have been enormous,’ he says. Anna gives you a quick smile. ‘I'm glad we checked your idea before cutting.’"
        "Anna compared the measured width with the mistaken number."
        :after #("replay-number") :pattern "compare the widths with ?thing")

      (Beat "correct-number" "correct-number" tim.id
        "Tim takes a pencil and draws a line through 61 on the sheet. Beside it he writes 16, saying ‘one, then six’ as he makes each number. He turns the sheet for Billy to read. Billy follows the marks on the strip once more and nods. The paper is still whole. Tim taps the corrected number, then looks at the hat instead of cutting."
        "Tim crossed out sixty one and wrote sixteen."
        :after #("compare-widths") :pattern "correct the number with ?thing")

      (Beat "compare-plans" "compare-plans" tim.id
        "Tim has two ideas now. He could cut an oval paper pattern and leave it on the board to try against his hat. Or he could cut a long strip and fold it at sixteen centimeters, making a measure he can hold. ‘The oval looks more like my hat,’ he says. Anna likes the strip because its fold would mark a length. Billy waits for Tim's choice."
        "Tim considered an oval pattern and a folded measuring strip."
        :after #("correct-number") :pattern "weigh the ideas with ?thing")

      (Beat "choose-oval" "choose-oval" tim.id
        "You point to the oval idea. Tim follows the edge of his hat with one finger. ‘Yes. I want to see the shape as well as the number.’ Anna says the strip would be easier to carry, but she can see why he likes the oval. Tim asks you to cut the paper for the pattern. The sheet remains whole on the board."
        "Tim chose the oval; the paper is still whole."
        :after #("compare-plans") :group "paper-choice"
        :pattern "choose the oval with ?thing")

      (Beat "cut-oval" "cut-oval" tim.id
        "Tim marks an oval on the sheet, using the corrected width and looking closely at his hat. You cut along his pencil line. A small curl of paper falls first, then the rest comes free. You set the oval and the scraps on the clear patch beside the board. Tim crouches to see the edge. ‘That looks more like my hat,’ he says."
        "The visitor cut the paper into an oval and set it on the patch."
        :after #("choose-oval") :reveal #(#(paper patch) #(scraps patch))
        :pattern "cut the oval with ?thing")

      (Beat "set-oval" "set-oval" tim.id
        "Tim lifts the oval from the patch and sets it on the board beside his hat. He does not cover the hat with it. Billy places the measuring strip across the paper; the widest part reaches the sixteen mark. Tim turns the oval a little and sees how its long and short sides differ. The scraps stay on the patch, away from the pattern."
        "Tim placed the oval pattern on the board."
        :after #("cut-oval") :reveal #(#(paper board))
        :pattern "place the oval with ?thing")

      (Beat "oval-end" "oval-end" tim.id
        "Tim leans close to the two oval edges. ‘The paper isn't a hat,’ he says, ‘but I can use it to show the shape I mean.’ He leaves the pattern beside the blue nylon and gives the board a little turn so Billy can see. Anna holds the corner of the board against the breeze. The paper oval stays in place."
        "Tim left his oval pattern beside the hat."
        :after #("set-oval") :pattern "finish the pattern with ?thing")

      (Beat "choose-strip" "choose-strip" tim.id
        "You point to the strip idea. Tim nods slowly. ‘I can use that for another measurement, too. I don't have to remember the number every time.’ Anna shows him where a fold could mark the length. Billy asks him to keep the fold at the measured width, not at the crossed out number. The sheet is still whole on the board."
        "Tim chose the strip; the paper is still whole."
        :after #("compare-plans") :group "paper-choice"
        :pattern "choose the strip with ?thing")

      (Beat "cut-strip" "cut-strip" tim.id
        "Tim marks a long, narrow part of the sheet. You cut along the line, leaving enough length for a fold at sixteen centimeters. The strip comes away in one piece. You set it and the scraps on the clear patch beside the board. Tim puts a finger on the end of the strip. ‘I nearly marked the other number,’ he admits, and checks the digits again."
        "The visitor cut a long paper strip and set it on the patch."
        :after #("choose-strip") :reveal #(#(paper patch) #(scraps patch))
        :pattern "cut the strip with ?thing")

      (Beat "fold-strip" "fold-strip" tim.id
        "Tim picks up the strip from the patch. With Billy's measure beside it, he folds the paper at sixteen centimeters and presses the crease between his finger and thumb. He keeps the folded strip in his hand. The scraps remain on the patch. Anna asks to see the fold, and Tim opens the strip just enough for her to see the sharp line."
        "Tim folded the strip at sixteen centimeters and holds it."
        :after #("cut-strip") :reveal #(#(paper tim.id))
        :pattern "fold the strip with ?thing")

      (Beat "strip-end" "strip-end" tim.id
        "Tim holds one end of his folded strip beside the hat and brings the crease to the other edge. ‘It reaches,’ he says. He lifts the strip again and folds it small enough for his hand. Anna grins. ‘A measure you can carry.’ Billy points to the crease rather than the crossed out number, and Tim shows him which end to start from."
        "Tim kept the folded strip as a measure."
        :after #("fold-strip") :pattern "finish the measure with ?thing")

      (Beat "tim-memory" "tim-memory" tim.id
        "Tim tells you what happened before you arrived. Billy called out the width while Tim was ready with the pencil. ‘I was so busy getting the sheet flat that I put down the six first.’ He makes the two digits in the air once more. ‘I thought the big number was funny, but I didn't know what I'd done until we tried it again.’"
        "Tim described how he first wrote the reversed digits."
        :after #("replay-number") :pattern "hear the number story from ?thing")

      (Beat "billy-edge" "billy-edge" billy.id
        "Billy holds up two fingers to show the edges he used. ‘I measured across the widest part, not around the hat,’ he says. ‘If I wanted the distance around it, I'd need a different way to measure.’ He rubs a finger along an imaginary line between his hands. ‘The sixteen is useful because we know where that line began and ended.’"
        "Billy explained which distance he measured."
        :after #("measure-width") :pattern "trace the measured line with ?thing")

      (Beat "anna-paper" "anna-paper" anna.id
        "Anna rubs the edge of the board with her thumb. ‘Paper can show a shape, and a fold can hold a place,’ she says. ‘Neither one has to do both jobs.’ She remembers the first suggestion of a broad shade and laughs softly. ‘I could almost see it over the whole board. Tim would have needed very long arms to hold it.’"
        "Anna described two different uses for paper."
        :after #("compare-widths") :pattern "talk paper with ?thing")

      (Beat "test-fold" "test-fold" billy.id
        "You ask Billy to try a fold on the little test card. He bends it once and presses the crease with his thumb, then sets the card on the clear patch. It opens a little but the line remains. Tim runs a finger along it. ‘I can feel that even when I can't see the pencil,’ he says. The larger sheet is left for Tim's work."
        "Billy folded the test card and set it on the patch."
        :after #("correct-number") :reveal #(#(test-card patch))
        :pattern "try a fold with ?thing")

      (Beat "tim-hat" "tim-hat" tim.id
        "Tim tells you what he likes about his rain hat. ‘It's light, and the edge goes all the way around. I can wipe it when it needs it.’ He says he brought it out from home for this work and wants to keep it nearby. The blue nylon and gray trim are familiar to him; he does not need a paper pattern to know which hat is his."
        "Tim described his own rain hat."
        :after #("set-hat") :pattern "hear about the hat from ?thing")

      (Beat "anna-breeze" "anna-breeze" anna.id
        "A breeze moves Anna's hair against her coat. She puts her hand on the board for a moment and looks along the open street. ‘A light thing can travel farther than you expect,’ she says. ‘When I'm working with a piece of cloth, I like to know which edge I can hold.’ Tim tests the idea with his fingertips on the board."
        "Anna noticed the breeze and considered a place to hold."
        :after #("challenge-shade") :pattern "feel the breeze with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tim.id street.id billy.id street.id anna.id street.id}
    :props {hat.id tim.id
            board street.id paper board patch street.id
            scraps None gauge billy.id test-card board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board with room for the hat and paper.")
            paper (Entity "feature" "the paper" #("sheet")
                    "A piece of paper with pencil marks on it.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the board.")
            scraps (Entity "feature" "the paper scraps" #("scraps")
                     "Small pieces left from the paper.")
            gauge (Entity "feature" "the measuring strip" #("measuring strip" "gauge")
                    "A strip with centimeter marks, from zero to thirty.")
            test-card (Entity "feature" "the test card" #("test card" "card")
                        "A small card for trying a fold.")}
    :fixtures [hat.id board paper patch scraps gauge test-card]
    :open-holders {board "on" patch "on"}
    :aliases {tim.id #("tim") billy.id #("billy") anna.id #("anna")
              hat.id #("hat" "rain hat")}
    :answers {"where is tims hat" hat-place
              "where is the paper" paper-place
              "where are the scraps" scraps-place
              "what does the number mean" number-state
              "what has tim chosen" plan-state
              "what happened to the paper" paper-state
              "what did billy measure" measurement-state
              "what happened to the test card" test-state}
    :village v))

(setv common
  #("suggest a shade to tim"
    "challenge the shade with anna"
    "where is tims hat"
    "set the hat with tim"
    "where is tims hat"
    "measure the width with billy"
    "what does the number mean"
    "replay the digits with tim"
    "compare the widths with anna"
    "what does the number mean"
    "correct the number with tim"
    "what does the number mean"
    "weigh the ideas with tim"
    "what has tim chosen"
    "where is the paper"))

(setv walkthroughs
  {"oval-end"
   (+ common
      #("choose the oval with tim"
        "what has tim chosen"
        "where is the paper"
        "cut the oval with tim"
        "where is the paper"
        "where are the scraps"
        "what happened to the paper"
        "place the oval with tim"
        "where is the paper"
        "finish the pattern with tim"))
   "strip-end"
   (+ common
      #("choose the strip with tim"
        "what has tim chosen"
        "where is the paper"
        "cut the strip with tim"
        "where is the paper"
        "where are the scraps"
        "what happened to the paper"
        "fold the strip with tim"
        "where is the paper"
        "finish the measure with tim"))})

(setv optional-walkthroughs
  {"oval-end"
   (+ common
      #("hear the number story from tim"
        "trace the measured line with billy"
        "talk paper with anna"
        "what happened to the test card"
        "try a fold with billy"
        "what happened to the test card"
        "hear about the hat from tim"
        "feel the breeze with anna"
        "choose the oval with tim"
        "where is the paper"
        "cut the oval with tim"
        "where is the paper"
        "place the oval with tim"
        "where is the paper"
        "finish the pattern with tim"))
   "strip-end"
   (+ common
      #("hear the number story from tim"
        "trace the measured line with billy"
        "talk paper with anna"
        "what happened to the test card"
        "try a fold with billy"
        "what happened to the test card"
        "hear about the hat from tim"
        "feel the breeze with anna"
        "choose the strip with tim"
        "where is the paper"
        "cut the strip with tim"
        "where is the paper"
        "fold the strip with tim"
        "where is the paper"
        "finish the measure with tim"))})
