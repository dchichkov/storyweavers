"Lake's Six Centimeters"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-23-cress-lane-doormat")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      brae (v.fact "school-brae")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      board "six-centimeters-board"
      tray "six-centimeters-tray"
      paper "six-centimeters-paper"
      sample "six-centimeters-sample"
      ruler "six-centimeters-ruler")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" sam.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (in lake.id (sam.targets "child"))))
(assert (and (= (lane.attribute "access") "open")
             (in brae.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("fernwick-23-cress-lane-doormat"
                     "fernwick-23-cress-lane"
                     "cress-lane" "school-brae"
                     "sam-flint" "lake-flint"))

(defn paper-place [w] (at-item w paper))
(defn ruler-place [w] (at-item w ruler))
(defn mat-place [w] (at-item w mat.id))

(defn reading [w]
  (cond
    (in "compare-length" w.story)
      "The sample is six centimeters long. The first reading was ten plus six because its near end was at ten, not zero."
    (in "find-zero" w.story)
      "The ruler now starts at zero. Lake and Sam have not yet read the far end together."
    (in "read-start" w.story)
      "Lake found ten at the near end. The first reading of ten plus six was not the length."
    (in "replay-measure" w.story)
      "Sam read ten plus six at the far end, but the near end was at ten."
    True
      "Sam has called the sample ten plus six centimeters long. They have not yet shown you how they read it."))

(defn promise [w]
  (cond
    (in "lake-marks" w.story)
      "Sam promised Lake the first mark on the paper. Lake has made that mark."
    (in "recall-promise" w.story)
      "Sam promised Lake the first mark on the paper. Lake has not made it yet."
    True
      "Sam has not yet told you about their promise to Lake."))

(defn choice [w]
  (cond
    (in "oval-display" w.story)
      "Lake chose an oval. The cut paper is on the tray."
    (in "strip-lift" w.story)
      "Lake chose a measuring strip. Sam has lifted the cut paper and holds it."
    (in "oval-cut" w.story)
      "Lake chose an oval. The paper has been cut and is still on the board."
    (in "strip-cut" w.story)
      "Lake chose a measuring strip. The paper has been cut and is still on the board."
    (in "choose-oval" w.story)
      "Lake chose an oval, but the paper has not been cut."
    (in "choose-strip" w.story)
      "Lake chose a measuring strip, but the paper has not been cut."
    True
      "Lake has not chosen what to make."))

(defn first-mark [w]
  (if (in "lake-marks" w.story)
    "Lake made a small dot on the paper before anyone cut it."
    "Lake has not yet made the first mark on the paper."))

(setv story-type
  (connected-story
    "Lake's Six Centimeters" lane.id
    "‘Ten plus six centimeters!’ Sam says. Lake holds up a little paper sample. It is much shorter than Sam's hand. On Cress Lane, a work board and a shallow tray stand beside them. Lake wants to make something from a larger piece of paper, but the number has made them both stop. Sam has a ruler in their hand, and Lake has a question for you."
    "Find out what went wrong with the measurement, then help Lake make the paper thing they choose."
    {"oval-end" #("oval-on-tray" "Lake's paper oval stays on the tray, with their dot on its face.")
     "strip-end" #("strip-in-hand" "Sam holds Lake's paper measuring strip, ready to hand it back.")}

    #(
      (Beat "hear-number" "hear-number" sam.id
        "Sam holds their hand beside the little sample and laughs once. ‘That can't be ten plus six. My hand isn't that big.’ Lake squints at the paper. ‘Maybe your hand got smaller.’ Sam shakes their head. They want a number they can use, not a guess. ‘Will you watch me do it again? I want to know where I went wrong.’"
        "Sam asked you to watch the measurement again."
        :pattern "hear the number from ?thing")

      (Beat "replay-measure" "replay-measure" sam.id
        "Sam lays the ruler on the work board beside the sample. They line one end of the paper up with a mark and point at the other end. ‘There. Ten plus six.’ Lake leans close, their black waves falling forward. From this side you can see the numbers at both ends of the sample. The ruler remains on the board, beside the paper."
        "Sam put the ruler on the board and repeated the reading."
        :after #("hear-number")
        :reveal #(#(ruler board))
        :pattern "replay the measure with ?thing")

      (Beat "read-start" "read-start" lake.id
        "Lake points at the near end of the sample. ‘That's ten, not nothing!’ Sam bends down. The far end does reach ten plus six, but the paper starts at ten. ‘I read the number at the end as if we had started at zero,’ Sam says. Lake grins. ‘Your hand can stay the same size.’ Neither of them has moved the ruler yet."
        "Lake found ten at the start of the sample."
        :after #("replay-measure")
        :pattern "read the start with ?thing")

      (Beat "find-zero" "find-zero" sam.id
        "You point to zero, and Sam slides the ruler onto the sample so its zero meets the near end. The paper makes a faint scratch against the board. Sam keeps one finger at the start but leaves the far end clear for Lake to read. ‘Same little piece,’ they say. ‘Let's see what changes when we start here.’"
        "Sam aligned zero with the sample."
        :after #("read-start")
        :reveal #(#(ruler sample))
        :pattern "align zero with ?thing")

      (Beat "compare-length" "compare-length" lake.id
        "Lake follows the ruler with a fingertip. ‘Six! It only goes to six now.’ Sam counts the spaces from ten to ten plus six on the other part of the ruler: six there too. The sample has not grown or shrunk. Lake holds their hand beside it again and nods. ‘That looks much more like six than ten plus six.’"
        "Lake read six centimeters from zero."
        :after #("find-zero")
        :pattern "compare the length with ?thing")

      (Beat "recall-promise" "recall-promise" sam.id
        "Sam reaches toward the larger paper, then stops with their hand in the air. ‘I nearly forgot. I promised Lake the first mark. We said nobody else would mark or cut this piece before they did.’ Lake draws the paper a little closer on the board. ‘You remembered,’ they say. Sam offers them the pencil instead of taking it up."
        "Sam remembered their promise that Lake would make the first mark."
        :after #("compare-length")
        :pattern "recall the promise with ?thing")

      (Beat "lake-marks" "lake-marks" lake.id
        "Lake takes the pencil from Sam and makes a small dot on the larger paper. ‘That's mine,’ they say, tapping beside it. ‘Now we can use the rest.’ Sam's shoulders come down. They ask Lake to keep the dot in whatever they make, if they want to. Lake says they do, and puts the pencil beside the board."
        "Lake made the first mark on the paper."
        :after #("recall-promise")
        :pattern "invite the first mark from ?thing")

      (Beat "offer-plans" "offer-plans" lake.id
        "Lake looks from the dot to the tray. ‘I could make an oval, like our mat, and draw around my dot.’ Sam has another idea: a strip with marks six centimeters apart, to help them remember where a measure begins. Lake likes both. You offer to help with either. Lake can decide; the paper is still whole on the board."
        "Lake heard the two ideas and can choose between them."
        :after #("lake-marks")
        :pattern "offer the plans to ?thing")

      (Beat "choose-oval" "choose-oval" lake.id
        "‘The oval,’ Lake says. They put a finger beside their dot and draw a curve in the air around it. ‘I want it on the tray where I can see the whole thing.’ Sam smiles. ‘Then my measuring strip can wait.’ You have agreed on the shape, but the paper has not moved or been cut."
        "Lake chose the oval; the paper remains whole."
        :after #("offer-plans") :group "paper-choice"
        :pattern "choose an oval with ?thing")

      (Beat "oval-cut" "oval-cut" paper
        "Lake holds the paper still while you cut a broad oval around their dot. The scissors make a soft, regular sound. Sam gathers the small scraps to one side of the board; the cut piece stays flat where Lake can see it. ‘The dot's still there,’ Lake says. They trace the air above the new edge without touching it."
        "You cut the paper into an oval on the board."
        :after #("choose-oval")
        :pattern "cut an oval from ?thing")

      (Beat "oval-display" "oval-display" lake.id
        "Lake lifts the paper oval by its edges and lays it in the shallow tray. The cream paper is flat against the tray, and the dot shows near its middle. ‘It isn't a mat for wiping boots,’ Lake says. ‘It's a picture of one.’ Sam looks at the open curve. ‘And we didn't have to move the real mat.’"
        "Lake moved the paper oval to the tray."
        :after #("oval-cut")
        :reveal #(#(paper tray))
        :pattern "lay the oval in the tray with ?thing")

      (Beat "oval-draw" "oval-draw" lake.id
        "Lake draws a gray line just inside the edge, leaving the dot clear. Their line goes a little wide at one end. They look at Sam, who starts to speak, then waits. Lake adds another short line to meet it. ‘That end is mine too,’ they say. Sam nods, and the pencil comes to rest beside the tray."
        "Lake drew a gray edge on the oval."
        :after #("oval-display")
        :pattern "draw the oval edge with ?thing")

      (Beat "oval-end" "oval-end" sam.id
        "Sam bends to see the oval without lifting it. ‘The gray edge makes me think of our mat,’ they say. Lake points to the dot. ‘That's where it started.’ A breeze moves the scraps on the board, but the oval stays in the tray. Sam puts a hand over the scraps and asks Lake to help gather them later."
        "The paper oval remains visible on the tray."
        :after #("oval-draw")
        :pattern "finish the oval beside ?thing")

      (Beat "choose-strip" "choose-strip" lake.id
        "Lake points along the paper. ‘The strip. I want to make the marks myself.’ Sam offers to hold it steady while Lake works. ‘We can start at the end this time,’ they say. Lake taps their first dot. ‘Keep that bit.’ The paper is still whole; choosing the strip has not yet made a cut."
        "Lake chose the measuring strip; the paper remains whole."
        :after #("offer-plans") :group "paper-choice"
        :pattern "choose a strip with ?thing")

      (Beat "strip-cut" "strip-cut" paper
        "Sam holds the larger paper steady while you cut a long strip, keeping Lake's dot on it. The scissors pass close to the dot but leave room on both sides. Lake watches the cut edge come free. ‘It looks like a road,’ they say. The new strip rests on the board; Sam has not picked it up."
        "You cut a strip from the paper on the board."
        :after #("choose-strip")
        :pattern "cut a strip from ?thing")

      (Beat "strip-marks" "strip-marks" lake.id
        "Lake sets the pencil at the end of the strip. With Sam reading the ruler beside them, they add a mark at six centimeters and another six centimeters farther on. Their first dot remains between the marks. ‘This end is zero,’ Lake says, and writes a small zero there. Sam checks the spaces with them, counting aloud."
        "Lake marked a zero and two six centimeter spaces."
        :after #("strip-cut")
        :pattern "mark the strip with ?thing")

      (Beat "strip-lift" "strip-lift" sam.id
        "Sam lifts the marked strip from the board and holds it by the end with zero. They place their other finger at the first mark. ‘Six from here to here,’ they say. Lake points to the next space. ‘And six again.’ The strip bends between Sam's hands; the board underneath is clear of the cut piece."
        "Sam lifted and holds the marked strip."
        :after #("strip-marks")
        :reveal #(#(paper sam.id))
        :pattern "lift the marked strip with ?thing")

      (Beat "strip-end" "strip-end" lake.id
        "Lake asks Sam to hold the strip a moment longer. ‘I want to find a place for it,’ they say. Sam keeps the zero end in one hand and does not fold it. Lake stands back, looking pleased with the long row of marks. ‘Next time we can start at zero,’ they say. ‘Or count the spaces,’ Sam answers."
        "Sam holds the strip while Lake looks for a place for it."
        :after #("strip-lift")
        :pattern "finish the strip beside ?thing")

      (Beat "remember-mat" "remember-mat" sam.id
        "Sam remembers the mat at home: cream coir, an oval with a gray edge. ‘It smells a little like wood when it's dry,’ they say. Lake curls a finger into an oval in the air. Sam adds that the real mat stays at home; their picture can be any size Lake likes. You cannot see the mat from the board."
        "Sam described the mat they remember at home."
        :pattern "remember the mat with ?thing")

      (Beat "inspect-sample" "inspect-sample" lake.id
        "You lift one edge of the little sample with Lake and find that its other side is plain. There is no secret number underneath. Lake laughs. ‘I thought it might say ten plus six on the back.’ You lower it again where it was. Sam says a number on the paper would still need checking against the spaces on the ruler."
        "You and Lake checked the back of the sample."
        :pattern "check the sample back with ?thing")

      (Beat "talk-promise" "talk-promise" sam.id
        "Sam tells you why they made the promise. ‘Last time we shared paper, I started a line before Lake had decided what they wanted. They were cross, and I could see why.’ Lake says, ‘I wanted some space that was mine first.’ Sam smiles at them. ‘So we made a new plan for this piece.’"
        "Sam explained why Lake was promised the first mark."
        :after #("recall-promise")
        :pattern "hear the promise story from ?thing")
    )

    :rooms [lane.id brae.id home.id]
    :closed [home.id]
    :cast {sam.id lane.id lake.id lane.id}
    :props {mat.id home.id
            board lane.id tray lane.id paper board
            sample board ruler sam.id}
    :local {board (Entity "feature" "work board" #("board")
                    "A flat work board stands beside the lane.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray stands beside the work board.")
            paper (Entity "feature" "project paper" #("paper")
                    "Lake's cream paper has room for a small dot.")
            sample (Entity "feature" "paper sample" #("sample")
                     "A short piece of paper for comparing lengths.")
            ruler (Entity "feature" "numbered ruler" #("ruler")
                    "A ruler with a zero and numbered centimeter marks.")}
    :fixtures [mat.id board tray paper sample ruler]
    :open-holders {board "on" tray "in" sample "on"}
    :aliases {sam.id #("sam") lake.id #("lake")
              mat.id #("doormat" "mat")}
    :answers {"where is the paper" paper-place
              "where is the ruler" ruler-place
              "where is the mat" mat-place
              "what did sam measure" reading
              "what did sam promise" promise
              "what has lake chosen" choice
              "has lake made the first mark" first-mark}
    :village v))

(setv common
  #("hear the number from sam"
    "where is the ruler"
    "replay the measure with sam"
    "where is the ruler"
    "read the start with lake"
    "where is the ruler"
    "align zero with sam"
    "where is the ruler"
    "compare the length with lake"
    "what did sam measure"
    "recall the promise with sam"
    "what did sam promise"
    "invite the first mark from lake"
    "what did sam promise"
    "offer the plans to lake"))

(setv walkthroughs
  {"oval-end"
    (+ common
       #("choose an oval with lake"
         "what has lake chosen"
         "cut an oval from paper"
         "where is the paper"
         "lay the oval in the tray with lake"
         "where is the paper"
         "draw the oval edge with lake"
         "finish the oval beside sam"))
   "strip-end"
    (+ common
       #("choose a strip with lake"
         "what has lake chosen"
         "cut a strip from paper"
         "mark the strip with lake"
         "where is the paper"
         "lift the marked strip with sam"
         "where is the paper"
         "finish the strip beside lake"))})

(setv optional-walkthroughs
  {"oval-end"
    (+ common
       #("remember the mat with sam"
         "where is the mat"
         "check the sample back with lake"
         "hear the promise story from sam"
         "choose an oval with lake"
         "cut an oval from paper"
         "where is the paper"
         "lay the oval in the tray with lake"
         "where is the paper"
         "draw the oval edge with lake"
         "finish the oval beside sam"))})
