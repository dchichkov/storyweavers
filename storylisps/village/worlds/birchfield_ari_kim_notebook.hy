"Ari's Leaf and Naji's Quiet Lesson."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "ari-kim-notebook")
      ari (v.fact "ari-kim")
      noel (v.fact "noel-kim")
      naji (v.fact "naji-hess")
      home (v.fact "birchfield-27-orchard-bank")
      street (v.fact "orchard-bank")
      board "kim-leaf-board"
      patch "kim-leaf-patch"
      first-leaf "kim-leaf-first"
      second-leaf "kim-leaf-second"
      third-leaf "kim-leaf-third"
      sheet "kim-leaf-sheet"
      pencil "kim-leaf-pencil")

(assert (and (= (notebook.one "owner") ari.id)
             (notebook.allowed? "lend" ari.id)
             (notebook.allowed? "shift" ari.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "size") "small")))
(assert (and (= (get ari.fields "pronouns") "they")
             (= (get noel.fields "pronouns") "he")
             (< (get ari.fields "age") (get naji.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "birch-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ari-kim-notebook" "ari-kim" "noel-kim" "naji-hess"
                     "birchfield-27-orchard-bank" "orchard-bank"))

(defn things-place [w]
  (+ (at-item w notebook.id) " "
     (at-item w first-leaf) " "
     (at-item w second-leaf) " "
     (at-item w third-leaf) " "
     (at-item w sheet) " "
     (at-item w pencil)))

(defn correction [w]
  (cond
    (in "ari-corrects" w.story)
      "Ari told Noel there were three leaves, not one. Noel had seen the stack before it slipped."
    (in "slide-stack" w.story)
      "Noel called the stack one leaf. One leaf has slipped away, but Ari has not yet answered him."
    (in "notice-stack" w.story)
      "Noel has called the stack one leaf. Ari has not yet answered him."
    True "Noel has not yet said how many leaves he thinks are on the board."))

(defn first-test [w]
  (cond
    (in "try-rubbing" w.story)
      "You tried a rubbing first. The dark patch did not show the two leaves apart."
    (in "try-outline" w.story)
      "You tried an outline first. The moving leaf left a gap in the line."
    (in "naji-teaches" w.story)
      "Naji has offered a lesson, but you have not chosen a first test."
    True "You have not chosen a first test."))

(defn page-state [w]
  (cond
    (in "ari-records" w.story)
      "Ari drew an outline in their notebook."
    (in "record-rubbing" w.story)
      "You made a single leaf rubbing in Ari's notebook, with their permission."
    (in "lend-book" w.story)
      "Ari lent you their notebook. You have not made the leaf rubbing in it yet."
    True "No leaf picture has been made in Ari's notebook during this lesson."))

(defn lesson-state [w]
  (cond
    (in "outline-lesson" w.story)
      "Naji showed you how to hold a leaf still while making an outline."
    (in "rubbing-lesson" w.story)
      "Naji showed you how to make a lighter rubbing with one leaf."
    (in "try-outline" w.story)
      "Naji has seen the gap in your outline; he has not yet shown you his next step."
    (in "try-rubbing" w.story)
      "Naji has seen the dark rubbing; he has not yet shown you his next step."
    (in "naji-teaches" w.story)
      "Naji is ready to teach, and is waiting to see what you try."
    True "Naji has not yet begun the lesson."))

(defn leaf-place [w]
  (+ (at-item w first-leaf) " " (at-item w second-leaf) " " (at-item w third-leaf)))

(setv story-type
  (connected-story
    "Ari's Leaf and Naji's Quiet Lesson"
    street.id
    "Ari's small brown notebook is shut in their hands on Orchard Bank. Beside them, three leaves lie so neatly one above another that Noel says, ‘Look, one leaf!’ Ari opens their mouth, but a breeze lifts the edge of the stack. Naji has brought a low board and a pencil. He watches the leaves, waiting for a chance to speak."
    "Find out what Ari saw, then let Naji teach you a way to record a leaf."
    {"rubbing-end" #("leaf-rubbing" "The notebook rests open on the board with a rubbing on its page.")
     "outline-end" #("leaf-outline" "Ari holds their notebook, with a leaf tucked inside.")}
    #(
      (Beat "notice-stack" "notice-stack" noel.id
        "Noel bends over the low board, his shadow falling across the leaves. ‘That's a fine big leaf,’ he says. Ari holds their notebook against their coat and looks from the board to Noel. Naji opens his hand as if to point, then lets it fall. You can see a thin edge under the leaf Noel means, but the edges are almost together."
        "Noel thought the stack was one leaf."
        :pattern "notice the stack with ?thing")

      (Beat "slide-stack" "slide-stack" noel.id
        "You try to slide the whole stack toward Noel as one leaf. The top leaf slips from the others and lands on a clear patch of pavement. The other two stay on the board. ‘Oh,’ says Noel, reaching out and then stopping. Ari points at the leaf on the pavement, then at the board. Your first try has shown that the edges can move apart."
        "The attempt to slide one leaf failed; the top leaf slipped to the patch."
        :after #("notice-stack")
        :reveal #(#(first-leaf patch))
        :pattern "try the leaf stack with ?thing")

      (Beat "ari-corrects" "ari-corrects" ari.id
        "‘Three, Dad,’ Ari says. They point to the leaf on the pavement and then tap the two edges on the board. ‘Not one.’ Noel looks closely, and his mouth opens. ‘You're right. I saw only the top.’ Ari smiles, quick and bright. Naji crouches beside the board, giving Ari room to point again without touching the leaves."
        "Ari corrected Noel's count."
        :after #("slide-stack")
        :pattern "hear ?thing correct the count")

      (Beat "naji-teaches" "naji-teaches" naji.id
        "Naji takes the pencil from his pocket and speaks so softly that Noel leans down. ‘We could make a picture that shows a leaf after we've gone.’ Ari holds out their closed notebook, then draws it back against their coat. Naji points to a loose sheet on the board. ‘Try on that first. I'll watch what happens, and then we can work from there.’"
        "Naji offered to teach from the visitor's first test."
        :after #("ari-corrects")
        :pattern "invite ?thing to teach")

      (Beat "noel-memory" "noel-memory" noel.id
        "Noel rubs his chin. ‘I saw the top one and gave the whole stack its name. Ari saw an edge I missed.’ He makes a little space beside the board with his boot and smiles at Ari. ‘I'm glad you told me.’ He does not claim to have seen the three separate leaves before the first one slipped."
        "Noel described his earlier mistake."
        :after #("ari-corrects")
        :pattern "ask ?thing about his mistake")

      (Beat "ari-page" "ari-page" ari.id
        "Ari touches the brown cover of their notebook. ‘A leaf I can find again,’ they say. They trace a small shape in the air with one finger, then look at Naji. Noel asks whether a picture might help. Ari nods. ‘In my book.’ They want to recognize the leaf later, not just remember that there were three."
        "Ari explained what they wanted from the page."
        :after #("naji-teaches")
        :pattern "ask ?thing about the page")

      (Beat "naji-paper" "naji-paper" naji.id
        "Naji turns the loose sheet by one corner, showing you its pale surface. ‘Paper can take a mark from a pencil,’ he says. ‘A hard mark and a light one don't look the same.’ He draws a line in the air that you can't see, first with a stiff wrist and then with a loose one. ‘Your hand can tell you something too.’"
        "Naji described how pressure changes a pencil mark."
        :after #("naji-teaches")
        :pattern "ask ?thing about pencil marks")

      (Beat "ari-book" "ari-book" ari.id
        "Ari pats the cover and says, ‘Mine.’ Noel smiles. ‘Ari decides about their notebook,’ he says. Ari points to the loose sheet as well. ‘That one first.’ Their notebook is small enough for their hands, and its plain cover has rounded edges. Ari likes having a place of their own for the things they want to keep."
        "Ari identified their notebook as their own."
        :after #("naji-teaches")
        :pattern "ask ?thing about the book")

      (Beat "naji-voice" "naji-voice" naji.id
        "Naji grins when Noel asks him to speak a little louder. ‘I was thinking about the leaves,’ he says. ‘Sometimes it's easier for me to show a thing than to call across the street about it.’ He taps the board gently with a fingertip. Ari copies him with one quiet tap. Naji answers with two, and Ari laughs."
        "Naji explained that he likes to show as well as speak."
        :after #("naji-teaches")
        :pattern "ask ?thing about showing")

      (Beat "try-rubbing" "try-rubbing" naji.id
        "You choose a rubbing. Naji gives you the pencil, and you lift the loose sheet from the board. You press it over the two leaves and rub hard. One leaf slides quickly onto the pavement; on the paper, a dark patch covers both shapes. ‘I can't see two,’ Ari says. Naji studies the patch rather than reaching for the pencil."
        "The first rubbing made a dark patch and shifted a leaf."
        :after #("naji-teaches")
        :group "first-test"
        :reveal #(#(sheet "pack") #(pencil "pack") #(second-leaf patch))
        :pattern "try a rubbing with ?thing")

      (Beat "rubbing-lesson" "rubbing-lesson" naji.id
        "‘One leaf, and a lighter hand,’ Naji suggests. You move the first leaf from the pavement to the board and hold the sheet over it. This time you let the side of the pencil just brush the paper. Fine lines appear around a pale middle. Naji points to the difference. ‘Now the shape has room to show.’ Ari leans in close."
        "Naji taught a light rubbing with one leaf."
        :after #("try-rubbing")
        :carry #(sheet pencil)
        :reveal #(#(first-leaf board))
        :pattern "practice a light rubbing with ?thing")

      (Beat "lend-book" "lend-book" ari.id
        "Ari studies the light rubbing, then opens their notebook to a clear page. ‘You can do one,’ they say, and place the small book in your hands. ‘Leave room.’ Noel watches without taking it. The page is soft under your thumb. Naji points to the leaf you used on the loose sheet and waits for you to begin."
        "Ari lent the notebook for one rubbing."
        :after #("rubbing-lesson")
        :reveal #(#(notebook.id "pack"))
        :pattern "ask ?thing to lend the notebook")

      (Beat "record-rubbing" "record-rubbing" ari.id
        "With Ari watching, you rest the page over the first leaf and move the pencil lightly across it. The edge and fine lines appear, with plenty of clear paper beside them. Ari follows the shape with a finger held just above the page. ‘There,’ they say. Naji smiles at your hand. The dark test on the loose sheet was useful after all."
        "The visitor made a single leaf rubbing in Ari's notebook."
        :after #("lend-book")
        :carry #(notebook.id pencil)
        :pattern "record the rubbing with ?thing")

      (Beat "board-book" "board-book" ari.id
        "‘Can it stay here while I see?’ Ari asks. You place their open notebook on the low board, beside the leaves. Ari crouches until their eyes are level with the page. The rubbing and the leaf are close enough to compare. Noel starts to point, then folds his hands and lets Ari look for themselves. The notebook stays on the board."
        "The visitor placed Ari's open notebook on the board."
        :after #("record-rubbing")
        :carry #(notebook.id)
        :reveal #(#(notebook.id board))
        :pattern "set the notebook on the board with ?thing")

      (Beat "rubbing-end" "finish-rubbing" naji.id
        "Ari points from the leaf to its light shape. ‘Same edge,’ they say. Naji nods and lets them take their time. The notebook lies open on the board; the loose test sheet is still in your hand. Noel looks at the pale lines and says, ‘I nearly missed all three leaves, and now I can see one twice.’ Ari laughs."
        "Ari compared the leaf with its rubbing."
        :after #("board-book")
        :pattern "finish the rubbing lesson with ?thing")

      (Beat "try-outline" "try-outline" naji.id
        "You choose an outline. Naji gives you the pencil, and you lift the loose sheet from the board. You set it beside a leaf and start to draw around the edge. The leaf slips under your hand and slides onto the pavement, leaving a gap in the line. ‘It got away,’ Ari says. Naji crouches to see where the line stopped."
        "The first outline had a gap when the leaf slipped."
        :after #("naji-teaches")
        :group "first-test"
        :reveal #(#(sheet "pack") #(pencil "pack") #(second-leaf patch))
        :pattern "try an outline with ?thing")

      (Beat "outline-lesson" "outline-lesson" naji.id
        "Naji points to the leaf still on the board. ‘Hold one place with your thumb. Draw as far as your hand can go, then change hands.’ You try again on the loose sheet. The leaf stays still and the two parts of the line meet. Ari bends close to the join. ‘No gap,’ they say. Naji's quiet smile grows wide."
        "Naji taught the visitor to hold the leaf while drawing."
        :after #("try-outline")
        :carry #(sheet pencil)
        :pattern "practice a steady outline with ?thing")

      (Beat "ari-records" "let-ari-record" ari.id
        "Ari opens their notebook and asks for a turn. You give them the pencil. With the notebook in their lap and the leaf beside it, they make their own round shape on the page. Naji does not guide their hand. ‘That's my leaf,’ Ari says, and adds a short line inside it. Noel keeps his hands on his knees and watches."
        "Ari took the pencil and drew a leaf in their notebook."
        :after #("outline-lesson")
        :carry #(pencil)
        :reveal #(#(pencil ari.id))
        :pattern "give the pencil to ?thing")

      (Beat "tuck-leaf" "tuck-leaf" ari.id
        "Ari points to the leaf on the board. ‘This one with my picture.’ You lift it for them, and they tuck it between the pages of their notebook. The leaf is out of sight when they close the cover. ‘I can find it again,’ Ari says. Noel asks before touching the book; Ari shakes their head and holds it close."
        "Ari tucked the leaf into their notebook and kept hold of it."
        :after #("ari-records")
        :reveal #(#(third-leaf ari.id))
        :pattern "help ?thing tuck the leaf")

      (Beat "give-sheet" "give-sheet" naji.id
        "You offer Naji the loose test sheet. He takes it and looks at the first line with its gap, then at the line you made after his suggestion. ‘That's where your hand changed,’ he says. He folds the sheet once and holds it. Ari listens to the dry paper sound and presses their closed notebook gently against their coat."
        "Naji took the sheet with both outline tests."
        :after #("tuck-leaf")
        :carry #(sheet)
        :reveal #(#(sheet naji.id))
        :pattern "offer the test sheet to ?thing")

      (Beat "outline-end" "finish-outline" ari.id
        "Ari holds the closed notebook with both hands. A real leaf is tucked inside, beside their own picture, and Naji has the loose sheet with your two tests. ‘You showed me,’ Ari tells him. Naji looks surprised, then pleased. Noel starts to say something, but Ari is already explaining the moving leaf to him, one small hand making a quick turn."
        "Ari kept the notebook and leaf while telling Noel about the lesson."
        :after #("give-sheet")
        :pattern "finish the outline lesson with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ari.id street.id noel.id street.id naji.id street.id}
    :props {notebook.id ari.id
            board street.id
            patch street.id
            first-leaf board
            second-leaf board
            third-leaf board
            sheet board
            pencil naji.id}
    :local {
      board (Entity "feature" "the low board" #("board")
                    "A low board with a flat top.")
      patch (Entity "feature" "the pavement patch" #("patch")
                    "A clear patch of pavement beside the board.")
      first-leaf (Entity "feature" "the first leaf" #("first leaf")
                         "A small leaf with a pointed edge.")
      second-leaf (Entity "feature" "the second leaf" #("second leaf")
                          "A leaf with a broad edge.")
      third-leaf (Entity "feature" "the third leaf" #("third leaf")
                         "A leaf with a rounded edge.")
      sheet (Entity "item" "the test sheet" #("test sheet" "sheet")
                    "A loose sheet of paper for trying pencil marks.")
      pencil (Entity "item" "the pencil" #("pencil")
                     "A pencil with a dark point.")}
    :details {notebook.id "A small brown paper notebook with a plain cover and rounded edges."
              street.id "The paved way on Orchard Bank has a low curb and room beside it for the board."}
    :aliases {ari.id #("ari") noel.id #("noel") naji.id #("naji")
              notebook.id #("notebook" "book")}
    :fixtures [notebook.id board patch first-leaf second-leaf third-leaf sheet pencil]
    :open-holders {board "on" patch "on"}
    :answers {"where are the things" things-place
              "where is the notebook" (fn [w] (at-item w notebook.id))
              "where are the leaves" leaf-place
              "where is the pencil" (fn [w] (at-item w pencil))
              "what did ari correct" correction
              "what did the visitor try" first-test
              "what is on the notebook page" page-state
              "what has naji taught" lesson-state}
    :village v))

(setv common
  #("notice the stack with noel"
    "where are the things"
    "try the leaf stack with noel"
    "where are the things"
    "hear ari correct the count"
    "invite naji to teach"
    "what did ari correct"
    "what did the visitor try"
    "where are the things"))

(setv rubbing-route
  #("try a rubbing with naji"
    "where are the things"
    "what did the visitor try"
    "practice a light rubbing with naji"
    "where are the things"
    "ask ari to lend the notebook"
    "where are the things"
    "record the rubbing with ari"
    "what is on the notebook page"
    "where are the things"
    "set the notebook on the board with ari"
    "where are the things"
    "finish the rubbing lesson with naji"))

(setv outline-route
  #("try an outline with naji"
    "where are the things"
    "what did the visitor try"
    "practice a steady outline with naji"
    "where are the things"
    "give the pencil to ari"
    "where are the things"
    "help ari tuck the leaf"
    "where are the things"
    "offer the test sheet to naji"
    "where are the things"
    "finish the outline lesson with ari"))

(setv walkthroughs
  {"rubbing-end" (+ common rubbing-route)
   "outline-end" (+ common outline-route)})

(setv optional-walkthroughs
  {"rubbing-end"
   (+ common
      #("ask noel about his mistake"
        "ask ari about the page"
        "ask naji about pencil marks"
        "ask ari about the book"
        "ask naji about showing"
        "where are the things")
      rubbing-route)})
