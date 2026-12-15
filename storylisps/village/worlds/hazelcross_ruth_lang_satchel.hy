"A loose stitch on Clock Lane gives Ruth a choice."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ruth-lang-satchel")
      ruth (v.fact "ruth-lang")
      huw (v.fact "huw-lang")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-23-clock-lane")
      lane (v.fact "clock-lane")
      board "ruth-stitch-board"
      thread "ruth-stitch-thread"
      paper "ruth-stitch-paper"
      pencil "ruth-stitch-pencil")

(assert (and (= (satchel.one "owner") ruth.id)
             (satchel.allowed? "shift" ruth.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "red")))
(assert (and (= (get ruth.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (in huw.id (ruth.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in inez.id (huw.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("ruth-lang-satchel" "ruth-lang" "huw-lang"
                     "inez-vega" "hazelcross-23-clock-lane" "clock-lane"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn thread-place [w]
  (cond
    (in "stitch-gap" w.story)
      "The gray thread is stitched into the satchel's seam."
    (in "wrap-thread" w.story)
      "The loose gray thread is in the folded paper on the board."
    (in "lend-for-mending" w.story)
      "Huw has the loose gray thread with the satchel."
    (in "pull-thread" w.story)
      "The loose gray thread is on the board."
    True
      "A gray thread is still caught in the satchel's seam."))

(defn seam-state [w]
  (cond
    (in "stitch-gap" w.story)
      "Huw has stitched the gap. The red cloth is joined again at that spot."
    (in "pull-thread" w.story)
      "A short gap remains in the seam where the gray thread came out."
    True
      "A gray thread sticks out of the seam; the cloth is still joined there."))

(defn plan-state [w]
  (cond
    (in "choose-mend" w.story)
      "Ruth chose to mend the gap now."
    (in "choose-evidence" w.story)
      "Ruth chose to keep the loose thread and the gap for a closer look."
    (in "weigh-choices" w.story)
      "Ruth has heard both plans but has not chosen one."
    True
      "Ruth has not yet chosen what to do about the seam."))

(defn pull-state [w]
  (if (in "pull-thread" w.story)
    "Huw tried to ease out the loose end. It came free, and the seam opened at that spot."
    "The loose end has not been pulled."))

(defn paper-state [w]
  (cond
    (in "mark-paper" w.story)
      "The folded paper has a pencil line beside the place where the thread went in."
    (in "wrap-thread" w.story)
      "The loose thread is inside the folded paper."
    (in "fold-paper" w.story)
      "Inez has folded the paper; the thread has not been placed inside it."
    True
      "A sheet of paper lies on the board."))

(setv story-type
  (connected-story
    "Ruth and the Runaway Stitch"
    lane.id
    "A gray thread sticks out of the red satchel in Ruth's hands. She gives it a little shake, and the thread jumps in the light. ‘It wasn't there when I came out,’ she says. Huw sets a small board on the pavement, and Inez stops beside them. Ruth wants to carry her things, but she also wants to know what happened to her bag."
    "Help Ruth decide what to do with the loose stitch and the gap it leaves."
    {"mend-end" #("satchel-mended" "Ruth has her satchel back, with the gap stitched.")
     "evidence-end" #("stitch-kept" "The satchel and the saved thread remain on the board for a closer look.")}

    #((Beat "pull-thread" "ease-thread" huw.id
        "You suggest pulling the loose end clear. ‘Wait,’ Ruth says. ‘What if it belongs there?’ Huw thinks a gentle pull will only remove a stray bit. He tries, but the gray thread comes right out and a short gap opens in the seam. ‘Oh. You were right to ask,’ he says. Ruth sets the satchel on his board, and he lays the thread beside it."
        "Huw's attempt to pull the seam closed failed."
        :reveal #(#(satchel.id board) #(thread board))
        :pattern "pull the thread with ?thing")

      (Beat "ask-gap" "hear-ruth-gap" ruth.id
        "Ruth bends close, her curls falling forward. ‘I didn't hear it tear,’ she says. ‘I only saw the end after I came outside.’ She points to the gap without putting a finger through it. She wants the satchel ready to carry again, but she doesn't want anyone to hide what happened before she has had a good look."
        "Ruth wants both a usable satchel and a chance to understand the gap."
        :after #("pull-thread")
        :pattern "ask ?thing about the gap")

      (Beat "compare-edges" "compare-edges" satchel.id
        "You bring your eyes level with the board. The red edges meet at either end of the gap, but not in the middle. The gray thread beside the bag has a small bend at one end. Huw points out where it came free; he doesn't pull either edge. Ruth follows his finger and says, ‘That bit was together before.’"
        "The edges and the loose thread can be compared."
        :after #("ask-gap")
        :pattern "compare the edges of the ?thing")

      (Beat "quick-fix" "propose-quick-fix" ruth.id
        "You suggest sewing the gap at once. Ruth shakes her head. ‘Then how will I show anyone the thread as it came out?’ Huw starts to answer, but stops and looks at the little gray bend again. Ruth isn't saying she never wants it mended. She wants to choose after she knows what she would lose by doing it now."
        "Ruth did not agree to an immediate fix."
        :after #("compare-edges")
        :pattern "suggest a quick fix to ?thing")

      (Beat "hear-inez" "hear-thread-idea" inez.id
        "Inez touches the edge of the paper on the board. ‘We could fold this around the thread,’ she says. ‘Then Ruth can keep the gap as it is until she has shown it.’ Huw offers another idea: use the same thread to stitch the gap now. ‘I can do it here,’ he says. Ruth looks from the paper to the red cloth."
        "Inez offered a way to keep the loose thread."
        :after #("quick-fix")
        :pattern "hear ?thing on the loose thread")

      (Beat "weigh-choices" "weigh-seam-choices" ruth.id
        "You hold the two ideas up for Ruth to consider. A stitch now would join the edges, and Huw could give her the satchel back. Saving the thread would leave the gap open, but she could show the thread and the place it came from. ‘Both have a cost,’ Ruth says. She rests her hand near the board, ready to decide."
        "Ruth has heard the two plans."
        :after #("hear-inez")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-mend" "choose-mending" ruth.id
        "‘Let's mend it now,’ Ruth says. ‘I want to carry it, and I've seen the gap.’ She asks Huw to use the gray thread if he can. Inez leaves the paper where it is and gives them room at the board. Nothing has been moved yet; Ruth waits for Huw to take up the bag and the thread."
        "Ruth chose mending without moving the satchel."
        :after #("weigh-choices") :group "seam-choice"
        :pattern "choose mending with ?thing")

      (Beat "lend-for-mending" "invite-mending" huw.id
        "At Ruth's invitation, you ask Huw to begin. She lets him lift her satchel from the board, and he picks up the loose thread with his other hand. ‘I'll bring the edges together first,’ he says. The place where the bag lay is bare now, apart from the paper and pencil. Ruth stands close enough to see what he does."
        "Ruth let Huw take the satchel and thread for mending."
        :after #("choose-mend")
        :reveal #(#(satchel.id huw.id) #(thread huw.id))
        :pattern "invite ?thing to mend")

      (Beat "stitch-gap" "stitch-gap" huw.id
        "Huw takes a small needle from his pocket. He brings the red edges together and works the saved gray thread through them. Ruth watches his hands; Inez holds the board steady for him to work above it. When he finishes, the thread is part of the seam again. ‘I can't show it loose now,’ Ruth says, ‘but I did see it.’"
        "Huw stitched the gap with the saved thread."
        :after #("lend-for-mending")
        :reveal #(#(thread satchel.id))
        :pattern "ask ?thing to stitch the gap")

      (Beat "return-board" "return-to-board" huw.id
        "You ask to see the join in the light. Huw sets the satchel back on the board, with the seam on top. Ruth leans in and follows the gray stitches with her eyes. The edges meet where the gap had been. She gives Huw a quick smile. ‘That looks like my bag again,’ she says, and holds out her hands for it."
        "Huw put the stitched satchel on the board."
        :after #("stitch-gap")
        :reveal #(#(satchel.id board))
        :pattern "request the stitched bag from ?thing")

      (Beat "mend-end" "finish-mending" ruth.id
        "Ruth lifts the satchel from the board and holds it against her side. ‘I'll carry it,’ she says. Huw puts his needle away and lets her take the weight herself. Inez folds up the unused paper for another time. Ruth gives the seam one last look, then turns her attention to the things she wants to carry."
        "Ruth took back her mended satchel."
        :after #("return-board")
        :reveal #(#(satchel.id ruth.id))
        :pattern "finish the mending with ?thing")

      (Beat "choose-evidence" "choose-evidence" ruth.id
        "‘Keep it as it is,’ Ruth says. ‘I want to show someone the thread and the gap together.’ Huw nods, though he had been ready to mend. Inez moves her hand toward the paper but waits for Ruth to finish speaking. The satchel and thread are still on the board; choosing to save them has not wrapped or moved either one."
        "Ruth chose to keep the thread and gap for inspection."
        :after #("weigh-choices") :group "seam-choice"
        :pattern "choose the evidence with ?thing")

      (Beat "fold-paper" "fold-for-thread" inez.id
        "Inez folds the paper on the board, making a small pocket with an open edge. You hold one corner while she presses the fold flat. ‘Not too tight,’ she says. ‘We want to find the thread again, not press it into a crease.’ The thread remains beside the satchel while she turns the pocket so its opening faces you."
        "Inez made a paper pocket for the thread."
        :after #("choose-evidence")
        :pattern "fold the paper with ?thing")

      (Beat "wrap-thread" "save-loose-thread" inez.id
        "With Inez holding the paper open, you slide the loose gray thread inside. Its bent end catches for a moment, then goes in without being made straight. Inez lets the fold settle over it. Ruth peers at the opening. ‘There it is,’ she says. The satchel stays on the board, its short gap still available to compare with the thread."
        "The loose thread is inside the folded paper."
        :after #("fold-paper")
        :reveal #(#(thread paper))
        :pattern "save the thread with ?thing")

      (Beat "mark-paper" "mark-thread-paper" paper
        "You use the pencil on the board to draw a short line beside the opening in the folded paper. Ruth adds a small dot at the end of your line. ‘That's the side to open,’ she says. Inez turns the paper so the mark can be seen without opening it. The thread stays inside; the gap stays open."
        "The paper has a mark beside its opening."
        :after #("wrap-thread")
        :pattern "mark the opening on the ?thing")

      (Beat "evidence-end" "finish-saving" ruth.id
        "Ruth turns the satchel on the board so the gap faces the marked paper. She doesn't close the edges or take out the thread. ‘Now I can show both,’ she says. Huw sets the pencil beside the board and admits he wants another look too. Inez stays with Ruth while the red cloth and folded paper lie side by side."
        "Ruth left the open seam beside the saved thread."
        :after #("mark-paper")
        :pattern "finish saving the thread with ?thing")

      (Beat "huw-fold" "hear-huw-fold" huw.id
        "Huw rubs a thumb along the edge of the board. ‘At the bookbindery my job is to fold paper,’ he says, ‘but even a good fold can catch a tiny thing if you press it in the wrong place.’ He shows you a fold in the air with his hands. ‘Leave a little room where you want the thing to rest.’"
        "Huw described leaving room inside a fold."
        :after #("hear-inez")
        :pattern "ask ?thing about a fold")

      (Beat "inez-saw" "hear-inez-witness" inez.id
        "‘I saw Huw take hold of the end,’ Inez says. ‘It looked like one loose bit until it came away. Then I saw the edges come apart.’ She holds her hands a little way from each other. ‘I couldn't tell what had made it loose before that. I came along after Ruth had found it.’ Her voice stays gentle."
        "Inez distinguished what she saw from what she did not see."
        :after #("pull-thread")
        :pattern "ask ?thing what she saw")

      (Beat "ruth-carry" "hear-ruth-carry" ruth.id
        "Ruth taps her boot against the pavement. ‘I like the satchel because I can hold it in one hand,’ she says. ‘It doesn't take both hands like a big box.’ She thinks for a moment. ‘I don't want things falling out through a gap, though. That's why I wanted to look at it before deciding what to do.’"
        "Ruth explained why the satchel matters to her."
        :after #("ask-gap")
        :pattern "ask ?thing about carrying")

      (Beat "huw-mistake" "hear-huw-mistake" huw.id
        "Huw looks at Ruth. ‘I thought that end was a spare bit,’ he says. ‘I should have listened before I pulled.’ Ruth answers, ‘You didn't know it would come out like that.’ He smiles a little. ‘No, but you asked a good question.’ He tells you that he will ask her before he works on her satchel again."
        "Huw acknowledged his mistaken guess."
        :after #("pull-thread")
        :pattern "ask ?thing about his guess")

      (Beat "inez-bend" "hear-inez-bend" inez.id
        "Inez curls a finger to show the shape she noticed. ‘There was a little bend at the end of the thread after it came out,’ she says. ‘I don't know if that tells us why it came loose. It is something Ruth can remember seeing, though.’ Ruth curls her own finger in the same way and laughs at the tiny hook."
        "Inez described the bend without guessing its cause."
        :after #("compare-edges")
        :pattern "ask ?thing about the bend"))

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {ruth.id lane.id huw.id lane.id inez.id lane.id}
    :props {satchel.id ruth.id board lane.id thread None paper board pencil board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small flat board resting beside the paved walk.")
            thread (Entity "feature" "the gray thread" #("thread")
                     "A short gray thread with a little bend at one end.")
            paper (Entity "feature" "the paper" #("paper")
                    "A small piece of paper for holding a loose thread.")
            pencil (Entity "feature" "the pencil" #("pencil")
                     "A pencil for making a small mark.")}
    :fixtures [satchel.id board thread paper pencil]
    :open-holders {board "on" paper "in"}
    :aliases {ruth.id #("ruth")
              huw.id #("huw")
              inez.id #("inez")
              satchel.id #("satchel")}
    :answers {"where is ruths satchel" satchel-place
              "where is the gray thread" thread-place
              "what is the state of the seam" seam-state
              "what has ruth chosen" plan-state
              "what happened when huw pulled" pull-state
              "what is on the paper" paper-state}
    :village v))

(setv common
  #("where is ruths satchel"
    "what is the state of the seam"
    "pull the thread with huw"
    "where is ruths satchel"
    "what is the state of the seam"
    "ask ruth about the gap"
    "compare the edges of the satchel"
    "suggest a quick fix to ruth"
    "hear inez on the loose thread"
    "weigh the choices with ruth"
    "what has ruth chosen"))

(setv mend-route
  #("choose mending with ruth"
    "where is ruths satchel"
    "where is the gray thread"
    "invite huw to mend"
    "where is ruths satchel"
    "where is the gray thread"
    "ask huw to stitch the gap"
    "where is the gray thread"
    "what is the state of the seam"
    "request the stitched bag from huw"
    "where is ruths satchel"
    "finish the mending with ruth"
    "where is ruths satchel"))

(setv evidence-route
  #("choose the evidence with ruth"
    "where is the gray thread"
    "fold the paper with inez"
    "where is the gray thread"
    "save the thread with inez"
    "where is the gray thread"
    "mark the opening on the paper"
    "what is on the paper"
    "where is ruths satchel"
    "finish saving the thread with ruth"
    "where is ruths satchel"))

(setv walkthroughs
  {"mend-end" (+ common mend-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-actions
  #("ask huw about a fold"
    "ask inez what she saw"
    "ask ruth about carrying"
    "ask huw about his guess"
    "ask inez about the bend"
    "what happened when huw pulled"))

(setv optional-walkthroughs
  {"mend-end" (+ common optional-actions mend-route)
   "evidence-end" (+ common optional-actions evidence-route)})
