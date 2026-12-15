"An eye on paper sends a story along Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-29-northmere-lane-doormat")
      home (v.fact "northmere-29-northmere-lane")
      lane (v.fact "northmere-lane")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      gita (v.fact "gita-sen")
      patch "oval-joke-patch"
      paper "oval-joke-paper"
      board "oval-joke-board"
      note "oval-joke-note")

(assert (= (mat.one "owner") home.id))
(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "mark") "none")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)
             (= (lane.attribute "access") "open")))
(assert (= #((get kim.fields "pronouns") (get aled.fields "pronouns")
             (get gita.fields "pronouns"))
           #("they" "he" "she")))
(assert (and (in aled.id (kim.targets "neighbor"))
             (in gita.id (kim.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("northmere-29-northmere-lane-doormat"
                     "northmere-29-northmere-lane"
                     "northmere-lane" "kim-ross" "aled-pond" "gita-sen"))

(defn paper-place [w]
  (at-item w paper))

(defn kim-place [w]
  (at-item w kim.id))

(defn mat-place [w]
  (at-item w mat.id))

(defn rumor-state [w]
  (cond
    (in "hear-gita" w.story)
      "Gita repeated that Kim's mat had an eye. She heard it from Aled."
    True
      "Gita has just said that Kim's mat has an eye, but you haven't asked where she heard it."))

(defn aled-state [w]
  (cond
    (in "waiting" w.story)
      "Aled says he saw a brown oval with an eye from the lane. He called it Kim's mat without seeing the mat itself."
    (in "trace-aled" w.story)
      "Aled says he saw a brown oval with an eye from the lane and called it Kim's mat."
    True
      "You haven't asked Aled what he saw."))

(defn kim-state [w]
  (cond
    (in "return-kim" w.story)
      "Kim looked at their mat inside: it was plain, with a gray trim. They did not move it."
    (in "send-kim" w.story)
      "Kim went inside to look at the mat. They haven't reported back yet."
    (in "joke-kim" w.story)
      "Kim says they drew the eye on a paper oval as a joke. They haven't checked the mat again."
    True
      "You haven't asked Kim about the paper or their mat."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story) "Kim has the paper and plans to keep it."
    (in "board-end" w.story) "The paper and Aled's note are on the board."
    (in "hand-paper" w.story) "Kim has the paper; they haven't decided where to keep it yet."
    (in "place-paper" w.story) "The paper is on the board."
    (in "choose-hand" w.story) "Kim chose to keep the paper, but it hasn't been handed over yet."
    (in "choose-board" w.story) "Gita chose to show the paper on the board, but it hasn't been moved yet."
    True "There is no plan for the paper yet."))

(defn board-state [w]
  (setv sheet-on (= (.get w.positions paper) board)
        note-on (= (.get w.positions note) board))
  (cond
    (and sheet-on note-on) "The paper oval and Aled's note are on the board."
    sheet-on "The paper oval is on the board. There is no note on it."
    note-on "Aled's note is on the board. The paper oval is elsewhere."
    True "The board is clear."))

(setv story-type
  (connected-story
    "The Eye That Wasn't on Kim's Mat"
    lane.id
    "A brown oval lies beside the pavement, with one enormous paper eye looking up at the sky. Aled has stopped so suddenly that Gita nearly walks into him. ‘Kim's mat has an eye!’ she says with a laugh. Kim, coming along the lane, stops having a laugh. ‘My mat?’ they ask. The oval is thin paper, and its eye looks very pleased with itself."
    "Find out how the story started, then help Kim and the others decide what to do with the paper."
    {"hand-end" #("paper-kept" "Kim takes the folded paper home later. The eye is hidden in their hand.")
     "board-end" #("paper-shown" "The paper eye and Aled's note remain visible on the board beside the lane.")}
    #(
      (Beat "hear-gita" "hear-rumor" gita.id
        "Gita points at the brown oval and tries not to laugh again. ‘Aled said Kim's mat had an eye. I thought he meant a new mark on the one at their door.’ She looks at Kim's face and grows quiet. ‘I passed that on as if I'd seen it myself. I haven't even been to their door today.’"
        "Gita named Aled as the source of the story."
        :pattern "trace the story with ?thing")

      (Beat "trace-aled" "trace-aled" aled.id
        "Aled rubs his chin. ‘From farther along the lane I saw that brown oval and the eye. I knew Kim lived here, so I said it was their mat. Gita heard me.’ His voice gets quieter. ‘I didn't see it at the door. I didn't see Kim's mat at all.’ He bends to get a better look at the paper."
        "Aled explained what he saw and what he guessed."
        :after #("hear-gita") :pattern "follow the story to ?thing")

      (Beat "joke-kim" "hear-joke" kim.id
        "Kim's quick smile returns, though only for a moment. ‘I made the paper eye. I left it out here for Gita to find, looking up at her boots. It was meant to be a small surprise.’ They hold out a hand toward the oval without touching it. ‘I didn't mean anyone to think I'd drawn on my mat.’"
        "Kim said they made the paper eye as a joke."
        :after #("trace-aled") :pattern "ask ?thing about the paper eye")

      (Beat "gita-sight" "separate-sight" gita.id
        "Gita crouches beside the oval, her silver hair falling forward. ‘I saw this from the lane too, after Aled spoke. I saw the eye, not where it came from.’ She rises with a little huff. ‘A story can travel faster than my feet. I'd like to tell it properly to the next person who asks.’"
        "Gita distinguished the paper she saw from the mat she did not."
        :after #("joke-kim") :pattern "compare the sightings with ?thing")

      (Beat "inspect-paper" "read-paper-eye" paper
        "You crouch by the oval. The eye is a broad black circle on brown paper, with a white center and a tiny line for a smile. Its edge lifts in the breeze. It is much thinner than a mat, and the back of the paper is blank. Aled watches from beside you. ‘Well,’ he says, ‘I could have come closer.’"
        "The visitor looked closely at the paper eye."
        :after #("gita-sight") :pattern "study the eye on ?thing")

      (Beat "send-kim" "request-mat-check" kim.id
        "Kim looks toward their home. ‘I remember a plain mat, but I can look again. You stay here with the eye; I won't be long.’ They walk up the front path and go inside. Aled watches the door shut. Gita keeps her boot beside the paper so the breeze does not take it, without putting her foot on the drawing."
        "Kim went inside to look at their mat."
        :after #("inspect-paper") :reveal #(#(kim.id home.id))
        :pattern "ask ?thing to check the mat")

      (Beat "waiting" "untangle-guess" aled.id
        "While Kim is inside, Aled points down the lane. ‘From there I could see brown and an eye. I thought the oval belonged at Kim's door, and I filled in the rest.’ He shakes his head. ‘Even if this had been a mat, I couldn't have known whose it was just by looking from there.’ Gita nods without interrupting."
        "Aled named the guess he had added to what he saw."
        :after #("send-kim") :pattern "untangle the guess with ?thing")

      (Beat "return-kim" "welcome-kim" aled.id
        "The door opens. Aled calls a greeting, and Kim comes back down the path to the lane. ‘The mat is where it belongs,’ they say. ‘It's brown coir, plain, with a gray trim. No eye. I looked; I didn't need to lift it.’ Gita lets out a breath. Kim looks at the paper and adds, ‘That eye is still rather good, though.’"
        "Kim returned and reported seeing their plain mat."
        :after #("waiting") :reveal #(#(kim.id lane.id))
        :pattern "welcome kim back with ?thing")

      (Beat "choose-hand" "choose-keeping" kim.id
        "Kim looks at their drawing and smiles properly this time. ‘I could keep it. Perhaps I'll show Gita another day, when she knows what she's looking at.’ Gita laughs. ‘I'll be ready to be surprised.’ You agree to hand the paper to Kim rather than leave it on show. For now the oval remains on the patch beside the pavement."
        "Kim chose to keep the paper; it has not moved."
        :after #("return-kim") :group "paper-choice"
        :pattern "choose to keep the paper with ?thing")

      (Beat "hand-paper" "hand-over-eye" paper
        "You lift the thin oval from the patch and hand it to Kim. Its edge bends against your fingers, but the eye stays whole. Kim takes it carefully between both hands. Gita leans in for one last look at the little smile before Kim holds the drawing against their coat. The patch beside the pavement is clear again."
        "The visitor handed the paper to Kim."
        :after #("choose-hand") :reveal #(#(paper kim.id))
        :pattern "hand ?thing to kim")

      (Beat "fold-paper" "fold-with-kim" kim.id
        "Kim folds the paper once, leaving the eye on the inside. ‘There. It won't be looking at anyone from my pocket.’ Aled asks if he may tell the story of his mistake. ‘Yes,’ Kim says, ‘but please say it was paper.’ Gita offers to help him remember that part. Aled gives her a long, firm nod, and she laughs."
        "Kim folded the paper with the eye inside."
        :after #("hand-paper") :pattern "fold the eye with ?thing")

      (Beat "hand-end" "settle-kept-eye" kim.id
        "Kim slips the folded paper into a deep pocket. They gently pat the pocket and turn toward home. ‘I wanted a laugh, not a puzzle,’ they say. ‘Still, the eye got us talking.’ Aled holds up two fingers as if making a pair of eyes. Gita catches him at it, and this time Kim laughs first."
        "Kim kept the folded paper."
        :after #("fold-paper") :pattern "settle the kept eye with ?thing")

      (Beat "choose-board" "choose-showing" gita.id
        "Gita points to the small board standing beside the lane. ‘Could we show the paper there, with a note? Then anyone who heard me can see what I was talking about.’ Kim agrees, provided the drawing stays whole. Aled offers to write what he actually saw. You agree to help. The paper is still on the patch, and the board is clear."
        "Gita chose to show the paper; it has not moved."
        :after #("return-kim") :group "paper-choice"
        :pattern "choose to show the paper with ?thing")

      (Beat "place-paper" "display-paper-eye" paper
        "You lift the oval by its edges and lay it on the small board. Kim holds one corner while Gita smooths the other. The eye looks out across the lane instead of up at the sky. ‘Now I can see it without bending,’ Gita says. The patch is clear, and Aled has room beside the drawing for his note."
        "The visitor moved the paper from the patch to the board."
        :after #("choose-board") :reveal #(#(paper board))
        :pattern "show ?thing on the board")

      (Beat "write-note" "write-sighting" aled.id
        "Aled writes on a small piece of paper: ‘Paper, not Kim's mat. I saw this from the lane. Aled.’ You set his note on the board beside the eye. He reads it aloud, then changes ‘mat’ from a bigger word to a smaller one so it fits. Gita reads the finished line and gives him a tap on the arm in approval."
        "Aled wrote a note and the visitor placed it beside the eye."
        :after #("place-paper") :reveal #(#(note board))
        :pattern "write the sighting with ?thing")

      (Beat "board-end" "settle-shown-eye" gita.id
        "Gita stands back to read the note beside Kim's eye. ‘That's what I should have said,’ she says. Aled tilts his head. ‘It's what I should have said first.’ Kim studies the drawing from the lane and adds, ‘It does look pleased with itself.’ The three of them try to copy its smile, and Gita's is the widest."
        "The paper eye and Aled's note stayed on the board."
        :after #("write-note") :pattern "settle the shown eye with ?thing")

      (Beat "gita-memory" "hear-gita-memory" gita.id
        "Gita tells you where she was when she heard Aled: a few steps along the lane, with the brown oval in sight. ‘He sounded certain. I was already having a laugh, and I didn't ask how he knew.’ She taps her own forehead. ‘I can remember that much. I can't remember seeing Kim's door from where I stood.’"
        "Gita recalled where she heard Aled."
        :after #("gita-sight") :pattern "ask ?thing about her place")

      (Beat "aled-distance" "hear-aled-distance" aled.id
        "Aled walks a few steps away and points back toward the patch. ‘That was about as far as I was when I spoke. I could see the eye, but not the little smile.’ He returns to you. ‘I wasn't trying to tell a big story. I made one all the same by calling the oval something I hadn't checked.’"
        "Aled showed where he had stood when he spoke."
        :after #("waiting") :pattern "pace the distance with ?thing")

      (Beat "kim-mat" "hear-mat-detail" kim.id
        "Kim holds their hands apart to show the size of Kim's mat. ‘About this wide, with a round edge. It's coir, brown with gray around it. I use it to wipe my boots.’ They smile at the paper eye. ‘The real mat doesn't look back at me. I think I'd have noticed that before this morning.’"
        "Kim described their mat after looking at it."
        :after #("return-kim") :pattern "ask ?thing about the real mat")

      (Beat "gita-next" "hear-gita-next" gita.id
        "Gita folds her arms and considers the next person she might meet. ‘I'll say I repeated Aled's guess. I won't say I saw the mat, because I didn't.’ She glances toward Kim. ‘And I'll ask before I turn the joke into another story.’ Kim gives her a small bow. ‘You can tell them the eye was looking for you.’"
        "Gita decided how to correct her part of the story."
        :after #("return-kim") :pattern "ask ?thing what she will say")

      (Beat "aled-smile" "recall-small-smile" aled.id
        "Aled draws a circle in the air with one finger, then adds a short line beneath it. ‘I missed that smile when I first saw the oval. I only noticed it when we came close.’ He tries to copy the look and manages a rather stern face. Gita covers her mouth. ‘The paper does it better,’ she says."
        "Aled recalled noticing the small smile when he was close."
        :after #("inspect-paper") :pattern "recall the small smile with ?thing")
    )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {kim.id lane.id aled.id lane.id gita.id lane.id}
    :props {mat.id home.id patch lane.id paper patch board lane.id note None}
    :local {
      patch (Entity "feature" "clear patch" #("patch")
        "A clear patch beside the pavement, out of the way of passing feet.")
      paper (Entity "item" "paper oval" #("paper" "oval")
        "A brown paper oval with a large eye and a small smile drawn on one face.")
      board (Entity "feature" "small board" #("board")
        "A small board beside the lane, with a flat surface.")
      note (Entity "feature" "Aled's note" #("note")
        "The note reads: ‘Paper, not Kim's mat. I saw this from the lane. Aled.’")}
    :fixtures [mat.id patch paper board note]
    :open-holders {patch "on" board "on"}
    :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")
              mat.id #("mat" "doormat")}
    :answers {
      "where is the paper oval" paper-place
      "where is kim" kim-place
      "where is kims mat" mat-place
      "what did gita say" rumor-state
      "what did aled see" aled-state
      "what did kim see" kim-state
      "what is the plan for the paper" plan-state
      "what is on the board" board-state}
    :village v))

(setv common
  #("trace the story with gita"
    "follow the story to aled"
    "ask kim about the paper eye"
    "compare the sightings with gita"
    "study the eye on paper oval"
    "where is kim"
    "ask kim to check the mat"
    "where is kim"
    "untangle the guess with aled"
    "where is kim"
    "welcome kim back with aled"
    "where is kim"
    "where is the paper oval"))

(setv hand-route
  #("choose to keep the paper with kim"
    "where is the paper oval"
    "hand paper oval to kim"
    "where is the paper oval"
    "fold the eye with kim"
    "settle the kept eye with kim"))

(setv board-route
  #("choose to show the paper with gita"
    "where is the paper oval"
    "what is on the board"
    "show paper oval on the board"
    "where is the paper oval"
    "what is on the board"
    "write the sighting with aled"
    "what is on the board"
    "settle the shown eye with gita"))

(setv walkthroughs {
  "hand-end" (+ common hand-route)
  "board-end" (+ common board-route)})

(setv optional-common
  #("trace the story with gita"
    "follow the story to aled"
    "ask kim about the paper eye"
    "compare the sightings with gita"
    "ask gita about her place"
    "study the eye on paper oval"
    "recall the small smile with aled"
    "where is kim"
    "ask kim to check the mat"
    "where is kim"
    "untangle the guess with aled"
    "pace the distance with aled"
    "where is kim"
    "welcome kim back with aled"
    "where is kim"
    "ask kim about the real mat"
    "ask gita what she will say"
    "where is the paper oval"))

(setv optional-walkthroughs {
  "hand-end" (+ optional-common hand-route)
  "board-end" (+ optional-common board-route)})
