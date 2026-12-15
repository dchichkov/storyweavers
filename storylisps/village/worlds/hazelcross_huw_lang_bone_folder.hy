"Ruth teaches a folding lesson on Clock Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      folder (v.fact "huw-lang-bone-folder")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang")
      home (v.fact "hazelcross-23-clock-lane")
      shop (v.fact "clock-lane-bookbindery")
      road (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent")
      tray "ruth-fold-tray"
      left-pad "ruth-fold-left-pad"
      right-pad "ruth-fold-right-pad"
      paper "ruth-fold-paper")

(assert (and (= (folder.attribute "base") "bone")
             (= (folder.one "owner") huw.id)
             (folder.allowed? "lend" huw.id)))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (in huw.id (ruth.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (folder.one "kept-at") home.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (huw.one "works-at") shop.id)))
(assert (and (= (road.attribute "access") "open")
             (in crescent.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("huw-lang-bone-folder" "huw-lang" "ruth-lang"
                     "hazelcross-23-clock-lane" "clock-lane-bookbindery"
                     "clock-lane" "hazel-crescent"))

(defn paper-place [w]
  (at-item w paper))

(defn folder-place [w]
  (at-item w folder.id))

(defn paper-shape [w]
  (cond
    (in "corner-again" w.story)
    "The paper has a straight corner fold. It rests on the left pad."
    (in "corner-open" w.story)
    "The paper is open on the left pad. The first, crooked crease is still visible."
    (in "corner-first" w.story)
    "The corner is folded on the left pad. Its edges don't meet."
    (in "edge-pocket" w.story)
    "The paper has an edge fold and a corner tucked into it. It rests on the right pad."
    (in "edge-first" w.story)
    "The paper has a straight edge fold on the right pad."
    True
    "The joke paper is flat on the tray."))

(defn lesson-state [w]
  (cond
    (in "corner-again" w.story)
    "Ruth showed you how to open the crooked fold and line up the edges before trying again."
    (in "corner-open" w.story)
    "Ruth asked you to open the crooked fold and use the edges as a guide."
    (in "corner-first" w.story)
    "Ruth has seen the corner go crooked. She wants to find out why."
    (in "edge-pocket" w.story)
    "Ruth used the straight edge fold to teach you a small tucked corner."
    (in "edge-first" w.story)
    "Ruth has seen your straight edge fold. She wants to use it for a tuck."
    (in "begin" w.story)
    "Ruth has offered you a corner or an edge to try first."
    True
    "Ruth hasn't started the folding lesson yet."))

(defn loan-state [w]
  (if (in "lend" w.story)
    (+ "Huw agreed to lend his folder for the lesson. " (folder-place w))
    "Huw hasn't lent his folder for the lesson."))

(setv story-type
  (connected-story
    "The Clock with Cold Hands"
    road.id
    "A paper clock is waiting on a tray in Clock Lane. Ruth points at it and says, ‘It stopped because its hands were cold.’ Huw looks closely at the drawn hands, then laughs. Ruth opens the paper flat. Huw has brought his bone folder from home, and Ruth has an idea for the joke paper."
    "Let Ruth teach you a fold, then return Huw's folder."
    {"corner-end" #("corner-fold" "The joke paper stays on the left pad, with its first crooked crease still showing.")
     "edge-end" #("edge-tuck" "The joke paper stays on the right pad, with its corner tucked into the edge.")}
    #(
      (Beat "joke" "share-joke" ruth.id
        "Ruth points to the little clock she drew. Its hands have tiny mittens. ‘I told Dad it needed a coat to keep it warm,’ she says. Huw smiles down at the paper. ‘I was ready to look for a fault.’ Ruth taps the flat sheet. ‘Now it can be something else. Would you like a lesson?’"
        "Ruth offered to teach with her joke paper."
        :pattern "share the joke with ?thing")

      (Beat "folder-talk" "discuss-folder" huw.id
        "Huw shows you the small brown folder in his hand. Its plain bone is dull, and the edge is round. ‘I brought it from its hook at home,’ he says. ‘It helps make a fold firm.’ He turns it over once. ‘Please ask before you use it. I don't want it to go missing.’"
        "Huw described his folder and asked to be consulted."
        :after #("joke")
        :pattern "ask ?thing about the folder")

      (Beat "teacher" "invite-teaching" ruth.id
        "Ruth speaks softly at first. ‘I want to be the teacher, not just hold the paper.’ Huw starts to explain where to put a hand, then stops. Ruth grins. ‘Dad, you're the one who has to wait.’ She asks you to learn from her and to tell her what the paper does."
        "Ruth took her turn as teacher."
        :after #("joke")
        :pattern "ask ?thing about teaching")

      (Beat "lend" "borrow-folder" huw.id
        "Huw places the folder in your hand. ‘Yes, you may use it for Ruth's lesson. Bring it back to me when you've finished.’ It is light, with a firm grip. Ruth waits until you have it, then points at the paper. Huw folds his arms and looks as if he is trying not to give directions."
        "Huw lent his folder to the visitor."
        :after #("folder-talk" "teacher")
        :reveal #(#(folder.id "pack"))
        :pattern "ask ?thing to lend the folder")

      (Beat "begin" "request-start" ruth.id
        "Ruth sets out her plan with a finger above the paper. ‘Try a corner first, or fold a long edge first. I'll watch what happens, and then we'll decide what comes next.’ Huw opens his mouth, catches Ruth's eye and closes it again. Neither the paper nor the folder moves while she talks."
        "Ruth offered two first folds."
        :after #("lend")
        :pattern "ask ?thing where to begin")

      (Beat "corner-first" "fold-corner-first" ruth.id
        "You slide the sheet from the tray onto the left pad and bring a corner across. The folder makes a crisp sound as you press. The point has gone past the edge; the two sides don't meet. ‘Oh,’ says Ruth. Huw leans forward, but she raises a hand. ‘Wait. I want to see it.’"
        "The first corner fold is crooked on the left pad."
        :after #("begin")
        :carry #(folder.id)
        :reveal #(#(paper left-pad))
        :group "first-fold"
        :pattern "try the corner first with ?thing")

      (Beat "corner-see" "study-corner" ruth.id
        "Ruth bends close to the corner without touching it. ‘You pressed before the edges met,’ she says. Huw nods, then keeps his hands in his pockets. Ruth looks pleased that he waited. ‘The crease tells us where you went, not where you meant to go. Let's open it and use the edge as a guide.’"
        "Ruth found why the corner went crooked."
        :after #("corner-first")
        :pattern "study the crooked corner with ?thing")

      (Beat "corner-open" "open-corner" ruth.id
        "At Ruth's direction, you lift the corner and open the sheet on the same pad. A slanted crease remains across it. ‘It won't disappear,’ Ruth says, running a finger beside the line. ‘But we can still make another one.’ She holds the far edge in place while you find the corner again."
        "The corner is open; its first crease remains."
        :after #("corner-see")
        :pattern "open the corner with ?thing")

      (Beat "corner-again" "align-corner" ruth.id
        "You bring the corner across again, this time matching the edges before pressing with the folder. Ruth keeps the far side steady. The new crease runs beside the old one, and the point now meets the edge. ‘There,’ she says. ‘The first line helped me see what to ask you to change.’ Huw smiles."
        "The corner is folded straight beside the first crease."
        :after #("corner-open")
        :carry #(folder.id)
        :pattern "align the corner with ?thing")

      (Beat "corner-end" "return-after-corner" huw.id
        "You hand the bone folder back to Huw. He takes it and looks at Ruth's two lines. ‘I wanted to tell you at once,’ he says. ‘I'm glad I waited to hear your way.’ Ruth touches the straight corner, then the crooked line beside it. ‘Both are ours to look at,’ she says."
        "Huw has his folder; the corner fold remains on the left pad."
        :after #("corner-again")
        :carry #(folder.id)
        :reveal #(#(folder.id huw.id))
        :pattern "return the folder after the corner to ?thing")

      (Beat "edge-first" "fold-edge-first" ruth.id
        "You slide the sheet from the tray onto the right pad. Ruth watches as you bring a long edge over and press it with the folder. The paper gives a dry little crackle. The edge lies straight. Huw reaches toward it, then stops himself. Ruth says, ‘Good. I have an idea for that fold.’"
        "The first edge fold is straight on the right pad."
        :after #("begin")
        :carry #(folder.id)
        :reveal #(#(paper right-pad))
        :group "first-fold"
        :pattern "try the edge first with ?thing")

      (Beat "edge-see" "study-edge" ruth.id
        "Ruth puts one finger beside the folded edge. ‘There's a little opening here,’ she says. Huw had thought she would ask you to make another crease across the middle. She shakes her head. ‘Not yet. We can tuck a corner in and make it stay.’ He moves back to give you room."
        "Ruth chose a tuck after seeing the edge fold."
        :after #("edge-first")
        :pattern "study the folded edge with ?thing")

      (Beat "edge-pocket" "tuck-corner" ruth.id
        "You bend a corner toward the folded edge. Ruth holds the opening apart with a fingertip while you slide the corner inside. Then you press the new fold with Huw's folder. The corner stays tucked. Ruth lifts her finger, and the paper gives a small spring but doesn't come apart. ‘A pocket for a clock hand,’ she says."
        "The corner is tucked into the edge fold."
        :after #("edge-see")
        :carry #(folder.id)
        :pattern "tuck the corner with ?thing")

      (Beat "edge-test" "test-tuck" ruth.id
        "Ruth asks you to lift the tucked corner just a little, then let it go. It settles back under the edge. ‘Not a real pocket for anything heavy,’ she says, ‘but it can hold the paper together.’ Huw looks at the little opening. ‘I didn't see that until you showed me,’ he tells her."
        "The tucked corner stayed under the edge when tested."
        :after #("edge-pocket")
        :pattern "test the tuck with ?thing")

      (Beat "edge-end" "return-after-edge" huw.id
        "You hand the folder back to Huw. He turns it in his hand and looks at Ruth's tuck. ‘I thought you were going to make a fold across the middle,’ he says. ‘So did I, at first,’ Ruth replies. She points to the opening under the edge. ‘Then I saw this instead.’"
        "Huw has his folder; the tuck remains on the right pad."
        :after #("edge-test")
        :carry #(folder.id)
        :reveal #(#(folder.id huw.id))
        :pattern "return the folder after the edge to ?thing")

      (Beat "joke-memory" "recall-joke" huw.id
        "Huw laughs again when you ask about the clock. ‘I looked at those mittens and thought she wanted me to mend the drawing.’ Ruth says she had been waiting to see his face. ‘It was very stern,’ she tells him. Huw puts a hand over his heart. ‘A cold clock is an important thing.’"
        "Huw remembered falling for Ruth's clock joke."
        :after #("joke")
        :pattern "ask ?thing about the joke")

      (Beat "ruth-hand" "discuss-hands" ruth.id
        "Ruth holds up her left hand. ‘This is the one I like to use,’ she says. She shows you how she can hold an edge with one hand and point with the other. ‘You don't have to copy my hands exactly. I want to see the edges meet, whichever hand you use.’"
        "Ruth described how she uses her hands."
        :after #("teacher")
        :pattern "ask ?thing about her hands")

      (Beat "huw-work" "discuss-work" huw.id
        "Huw tells you he works at the bookbindery on Hazel Crescent. ‘I spend a lot of time making folds,’ he says. Ruth gives him a quick look. ‘And today you spend some time listening.’ He nods. ‘That's work too, isn't it?’ Ruth considers this, then gives him a very small bow."
        "Huw spoke about his work and Ruth's lesson."
        :after #("teacher")
        :pattern "ask ?thing about his work")
    )
    :rooms [road.id crescent.id]
    :cast {huw.id road.id ruth.id road.id}
    :props {folder.id huw.id
            tray road.id
            left-pad road.id
            right-pad road.id
            paper tray}
    :local {tray (Entity "feature" "the paper tray" #("tray")
                   "A shallow tray for the paper.")
            left-pad (Entity "feature" "the left pad" #("left pad")
                       "A small flat pad on the public path.")
            right-pad (Entity "feature" "the right pad" #("right pad")
                        "A small flat pad beside the other pad.")
            paper (Entity "feature" "the joke paper" #("paper" "sheet")
                    "Ruth's sheet of paper has a little clock drawn on it.")}
    :fixtures [tray left-pad right-pad paper]
    :open-holders {tray "on" left-pad "on" right-pad "on"}
    :aliases {huw.id #("huw") ruth.id #("ruth") folder.id #("folder" "bone folder")}
    :answers {"where is the paper" paper-place
              "where is the folder" folder-place
              "what shape is the paper" paper-shape
              "what has ruth taught" lesson-state
              "what did huw agree" loan-state
              "what was the joke" (fn [w] "Ruth said the paper clock stopped because its hands were cold. She drew mittens on them.")}
    :village v))

(setv common
  #("share the joke with ruth"
    "where is the paper"
    "ask huw about the folder"
    "ask ruth about teaching"
    "where is the folder"
    "ask huw to lend the folder"
    "where is the folder"
    "ask ruth where to begin"
    "where is the paper"))

(setv corner-route
  #("try the corner first with ruth"
    "where is the paper"
    "what shape is the paper"
    "study the crooked corner with ruth"
    "open the corner with ruth"
    "align the corner with ruth"
    "what has ruth taught"
    "return the folder after the corner to huw"))

(setv edge-route
  #("try the edge first with ruth"
    "where is the paper"
    "what shape is the paper"
    "study the folded edge with ruth"
    "tuck the corner with ruth"
    "test the tuck with ruth"
    "what has ruth taught"
    "return the folder after the edge to huw"))

(setv walkthroughs
  {"corner-end" (+ common corner-route)
   "edge-end" (+ common edge-route)})

(setv optional-walkthroughs
  {"corner-end"
   (+ #("share the joke with ruth"
        "ask huw about the joke"
        "ask huw about the folder"
        "ask ruth about teaching"
        "ask ruth about her hands"
        "ask huw about his work"
        "go to hazel crescent"
        "go to clock lane"
        "ask huw to lend the folder"
        "ask ruth where to begin"
        "where is the paper")
      corner-route)
   "edge-end"
   (+ #("share the joke with ruth"
        "ask huw about the folder"
        "ask ruth about teaching"
        "ask ruth about her hands"
        "ask huw about his work"
        "ask huw to lend the folder"
        "ask ruth where to begin"
        "ask huw about the joke"
        "where is the paper")
      edge-route)})
