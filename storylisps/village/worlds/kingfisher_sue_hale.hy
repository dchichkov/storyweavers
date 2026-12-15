"A paper kingfisher falls on Leat Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      sue (v.fact "sue-hale")
      beni (v.fact "beni-saab")
      niall (v.fact "niall-price")
      road (v.fact "leat-road")
      home (v.fact "kingfisher-31-leat-road")
      store (v.fact "kingfisher-museum-store")
      ground "kingfisher-joke-ground"
      tray "kingfisher-joke-tray"
      board "kingfisher-joke-board"
      stand "kingfisher-joke-stand"
      bird "kingfisher-joke-bird"
      clip "kingfisher-joke-clip"
      card "kingfisher-joke-card"
      label "kingfisher-joke-label")

(assert (= (get sue.fields "pronouns") "she"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get niall.fields "pronouns") "he")))
(assert (and (in beni.id (sue.targets "neighbor"))
             (in niall.id (sue.targets "neighbor"))))
(assert (and (= (get beni.fields "role") "boatwright")
             (= (get store.fields "access") "staff")
             (store.allowed? "manage" niall.id)))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("sue-hale" "beni-saab" "niall-price" "leat-road"
                     "kingfisher-31-leat-road" "kingfisher-museum-store"))

(defn bird-place [w] (at-item w bird))
(defn clip-place [w] (at-item w clip))
(defn card-place [w] (at-item w card))
(defn label-place [w] (at-item w label))

(defn clip-story [w]
  (cond
    (in "fit-loop" w.story)
      "Beni closed the wire loop. Its earlier open shape is gone."
    (in "test-edge" w.story)
      "The paper fold held. The wire loop had opened at its bend."
    True
      "The wire came away when the paper bird fell. Nobody has tested the fold yet."))

(defn sue-choice [w]
  (cond
    (in "choose-repair" w.story)
      "Sue chose to have the loop closed and use her bird again."
    (in "choose-evidence" w.story)
      "Sue chose to keep the open loop and the bird apart for a closer look."
    (in "discuss-plans" w.story)
      "Sue has heard both ideas, but has not chosen either."
    True
      "Sue has not chosen what to do with the bird and wire."))

(defn niall-memory [w]
  (if (in "compare-marks" w.story)
    "Niall saw the wire leave the fold and noticed a bright mark at the bend. That was before anyone chose a plan."
    "Niall saw the bird fall, but has not yet compared the marks at the fold."))

(setv story-type
 (connected-story
  "Sue's Sudden Kingfisher"
  road.id
  "A blue paper kingfisher darts past Sue Hale's shoulder and lands with a soft thump on Leat Road. A little wire loop jumps away. Beni Saab puts a hand over his mouth; Niall Price looks down at the paving. Sue turns, then sees Beni's face. ‘Was that your bird call?’ she asks. Beside them are Sue's tray, board and small stand."
  "Help Sue decide whether to close the loop now or keep its shape as evidence."
  {"repair-end" #("bird-ready" "Sue's bird is on its stand, with the wire loop closed around its fold.")
   "evidence-end" #("break-kept" "The bird and its open wire loop remain apart on Sue's board.")}
  #(
   (Beat "steady-bird" "steady-bird" sue.id
    "You slide Sue's tray close to the bird, and she lifts the paper onto it by the broad blue wings. The wire stays on the paving. ‘There,’ she says softly. ‘Now the next breeze can have a turn at my hat instead.’ Beni catches his breath at last, and Niall crouches beside the little loop without touching it."
    "Sue moved the bird from the paving to her tray."
    :reveal #(#(bird tray))
    :pattern "steady the bird with ?thing")

   (Beat "hear-fall" "hear-fall" beni.id
    "Beni admits he sent the bird past Sue as a joke. She had folded it for her stand, and he thought a quick flight would make her laugh. Instead it struck the paving and the wire came away. ‘I thought the paper had torn,’ he says. ‘I'd like to get it back up for her, if she wants that.’"
    "Beni explained the joke and his first guess."
    :after #("steady-bird")
    :pattern "hear about the fall from ?thing")

   (Beat "test-edge" "test-edge" beni.id
    "Beni points to the crease he thought had torn. With Sue holding the tray, you ease a fingertip along the fold. It stays together. The wire loop, though, has a bright open bend where its ends no longer meet. Beni shakes his head. ‘I was wrong about the paper. If I close that wire, I may lose the shape it has now.’"
    "The fold held; Beni found an open bend in the wire."
    :after #("hear-fall")
    :pattern "test the fold with ?thing")

   (Beat "compare-marks" "compare-marks" niall.id
    "Niall points from the mark on the paper to the bright bend in the wire. ‘I saw the loop leave this edge when the bird landed,’ he says. ‘Those marks are worth keeping together in our minds, even if the pieces stay apart.’ He would like time to study the open bend. Sue asks whether a bird can wait as well as fly."
    "Niall compared the marks and recalled the fall."
    :after #("test-edge")
    :pattern "compare the marks with ?thing")

   (Beat "discuss-plans" "discuss-plans" sue.id
    "Sue looks from her little stand to the flat board. Beni can close the loop and fit it back around the fold; then the bird can stand up again. Niall suggests setting the pieces apart on the board, with a note about what he saw. ‘You can help me choose,’ Sue says. Neither the wire nor the bird moves yet."
    "Sue considered a repair and a way to keep the evidence."
    :after #("compare-marks")
    :pattern "weigh the plans with ?thing")

   (Beat "choose-repair" "choose-repair" sue.id
    "‘Let's have the bird up again,’ Sue says when you suggest closing the loop. She wants to see its blue wings from the road, not keep it flat all afternoon. Niall nods, though he would have liked more time with the bend. Beni holds out his hand for the wire, but waits; it is still on the paving."
    "Sue chose repair; the wire has not moved."
    :after #("discuss-plans") :group "bird-plan"
    :pattern "choose the repair with ?thing")

   (Beat "recover-loop" "recover-loop" beni.id
    "At your invitation Beni picks up the wire loop and sets it beside the bird on the tray. Its ends are still apart. He keeps a finger beside it as a breeze passes, then moves his hand away. ‘I can see where to press,’ he says. Sue holds the tray steady, watching his hands rather than the stand."
    "Beni moved the open wire from the paving to the tray."
    :after #("choose-repair")
    :reveal #(#(clip tray))
    :pattern "recover the loop with ?thing")

   (Beat "fit-loop" "fit-loop" beni.id
    "Beni presses the ends of the wire toward each other, a little at a time. The bright bend changes shape. He slips the closed loop around the bird's paper fold and lets go; it holds there. ‘That's better for standing,’ he says. Niall watches closely, but the old open shape can no longer be seen."
    "Beni closed the wire and fitted it around the bird."
    :after #("recover-loop")
    :reveal #(#(clip bird))
    :pattern "fit the loop with ?thing")

   (Beat "raise-bird" "raise-bird" sue.id
    "You bring the small stand alongside the tray. Sue lifts her bird by the wings and sets it on the stand, with the wire against the support. For a moment it leans; then it stays upright. A blue wing makes a narrow shadow. Sue steps back and gives Beni a look. ‘No more flying practice today,’ she says."
    "Sue moved the bird from the tray to the stand."
    :after #("fit-loop")
    :reveal #(#(bird stand))
    :pattern "raise the bird with ?thing")

   (Beat "repair-end" "repair-end" sue.id
    "Sue taps the edge of the stand, not the bird. The paper wings remain upright. ‘I wanted to see it like this again,’ she says. Beni offers her a very quiet bird call, and she answers with one even quieter. Niall smiles. He remembers the open bend he saw, although the wire no longer has that shape."
    "Sue kept her repaired bird on the stand."
    :after #("raise-bird")
    :pattern "finish the repair with ?thing")

   (Beat "choose-evidence" "choose-evidence" sue.id
    "‘Let's keep the bend as it is,’ Sue says when you suggest the board. She wants Niall to have a proper look, even though her bird will not stand up yet. Beni lets his hand fall to his side. The wire remains on the paving and the bird remains on the tray; the choice alone has moved neither."
    "Sue chose to keep the open bend; both pieces remain where they were."
    :after #("discuss-plans") :group "bird-plan"
    :pattern "choose the evidence with ?thing")

   (Beat "place-loop" "place-loop" niall.id
    "You hold the board steady while Niall picks up the wire by its side and lays it on the flat surface. The open ends face the light. He does not press them together. ‘There's the bright place,’ he says. Beni bends down to see it too, and this time leaves enough room for Sue to look between them."
    "Niall moved the open wire from the paving to the board."
    :after #("choose-evidence")
    :reveal #(#(clip board))
    :pattern "set the loop beside ?thing")

   (Beat "place-bird" "place-bird" sue.id
    "Sue lifts the bird from the tray and sets it on the board, a little way from the wire. Its folded edge faces the loop, so both marks can be seen. You turn the board toward the light at her request without shifting the pieces. ‘Now I can see the gap between them,’ she says, and Beni nods."
    "Sue moved the bird from the tray to the board."
    :after #("place-loop")
    :reveal #(#(bird board))
    :pattern "arrange the bird with ?thing")

   (Beat "write-label" "write-label" niall.id
    "Niall writes a short note on a scrap of paper: the wire came away when the bird hit the paving. He puts the note on the board, clear of both pieces. ‘That's what I saw,’ he says. ‘The bright bend is what we found afterward.’ Sue likes that he has left room for another look without closing the loop."
    "Niall placed a note beside the separate pieces."
    :after #("place-bird")
    :reveal #(#(label board))
    :pattern "write the note with ?thing")

   (Beat "evidence-end" "evidence-end" sue.id
    "Sue reads Niall's note, then looks at the open wire and the fold beside it. ‘The stand can wait,’ she says. Beni gives the bird a small bow instead of another push. She laughs and holds the board steady for Niall's closer look. The bird and wire stay apart, with the note beside them."
    "Sue kept the pieces and Niall's note visible on the board."
    :after #("write-label")
    :pattern "finish the display with ?thing")

   (Beat "bird-history" "bird-history" sue.id
    "‘I folded it this morning,’ Sue says. She chose blue paper because she wanted a flash of colour on her little stand. ‘It doesn't need to look exactly like a real bird. It only needs to make me look twice.’ She smiles at Beni. ‘And I did look twice, though not quite in the way I meant to.’"
    "Sue described making her paper bird."
    :pattern "ask ?thing about the bird")

   (Beat "wind-story" "wind-story" beni.id
    "Beni says he had watched the breeze lift one wing before he tried his joke. ‘I thought a little push would send it past Sue and down gently. I didn't give the paving enough thought.’ He rubs his thumb against his palm. ‘A boat has water under it. This bird had stone.’ Sue's quick smile makes him smile too."
    "Beni explained what he expected from his push."
    :after #("hear-fall")
    :pattern "ask ?thing about the breeze")

   (Beat "witness-story" "witness-story" niall.id
    "‘I saw the bird strike the road and the wire spring away,’ Niall says. ‘I didn't see which part of the loop opened first.’ He holds his hands a little apart to show the movement he remembers. ‘That's different from looking at a mark afterward. The mark might help, but I won't say I saw more than I did.’"
    "Niall distinguished his memory of the fall from the later marks."
    :after #("compare-marks")
    :pattern "ask ?thing what he saw")

   (Beat "shade-card" "shade-card" sue.id
    "Sue takes a plain card from her pocket and sets it on the paving beside her board. It throws a small patch of shade across the surface. You move your head and the bright paving no longer makes you blink. ‘That may help us see,’ she says. The card stays where she set it, ready for another look."
    "Sue set a shade card beside the board."
    :after #("steady-bird")
    :reveal #(#(card ground))
    :pattern "set the shade with ?thing")

   (Beat "trace-memory" "trace-memory" niall.id
    "Niall traces a loop on his palm, leaving a gap between his finger and thumb. ‘This is how the wire looked when we looked at it,’ he says. He is careful to call the shape a memory, not a new view of the wire. Beni tries the same shape with his own fingers, then opens his hand wide."
    "Niall showed the earlier open shape with his hands."
    :after #("compare-marks")
    :pattern "trace the remembered loop with ?thing")

   (Beat "joke-story" "joke-story" beni.id
    "Beni says he meant to make a bird call just as the blue shape passed Sue. Instead he was watching the landing and forgot the call altogether. ‘A bad joke needs less explaining than this one,’ he says. Sue tells him she heard quite enough from the thump on the road. Niall makes a soft sound that might be a laugh."
    "Beni described the bird call he forgot."
    :after #("hear-fall")
    :pattern "ask ?thing about the joke")
   )
  :rooms [road.id home.id store.id]
  :closed [home.id store.id]
  :cast {sue.id road.id beni.id road.id niall.id road.id}
  :props {ground road.id tray road.id board road.id stand road.id
          bird ground clip ground card None label None}
  :local
   {ground (Entity "feature" "the paving" #("paving")
             "The paved edge of Leat Road.")
    tray (Entity "feature" "Sue's tray" #("tray")
           "A shallow tray with a flat bottom.")
    board (Entity "feature" "Sue's board" #("board")
            "A flat board with room for a few small things.")
    stand (Entity "feature" "the bird stand" #("stand")
            "A small stand made to support Sue's paper bird.")
    bird (Entity "feature" "the paper bird" #("bird" "paper kingfisher")
           "A folded paper bird with blue wings.")
    clip (Entity "feature" "the wire loop" #("loop" "wire")
           "A small loop of wire used with the paper bird.")
    card (Entity "feature" "the shade card" #("card")
           "A plain card that can throw a little shade.")
    label (Entity "feature" "Niall's note" #("note")
            "A short note about the bird and the wire.")}
  :fixtures [ground tray board stand bird clip card label]
  :open-holders {ground "on" tray "on" board "on" stand "on" bird "on"}
  :aliases {sue.id #("sue") beni.id #("beni") niall.id #("niall")}
  :answers {"where is the paper bird" bird-place
            "where is the wire loop" clip-place
            "where is the shade card" card-place
            "where is nialls note" label-place
            "what happened to the wire" clip-story
            "what has sue chosen" sue-choice
            "what did niall see" niall-memory}
  :village v))

(setv qbird "where is the paper bird"
      qloop "where is the wire loop"
      qcard "where is the shade card"
      qnote "where is nialls note"
      common #("ask sue about the bird"
               "where is the paper bird"
               "steady the bird with sue"
               "where is the paper bird"
               "hear about the fall from beni"
               "test the fold with beni"
               "compare the marks with niall"
               "weigh the plans with sue")
      repair-route
       #("choose the repair with sue"
         "where is the wire loop"
         "recover the loop with beni"
         "where is the wire loop"
         "fit the loop with beni"
         "where is the wire loop"
         "where is the paper bird"
         "raise the bird with sue"
         "where is the paper bird"
         "finish the repair with sue")
      evidence-route
       #("choose the evidence with sue"
         "where is the wire loop"
         "set the loop beside niall"
         "where is the wire loop"
         "where is the paper bird"
         "arrange the bird with sue"
         "where is the paper bird"
         "where is nialls note"
         "write the note with niall"
         "where is nialls note"
         "finish the display with sue")
      extra
       #("ask beni about the breeze"
         "ask niall what he saw"
         "where is the shade card"
         "set the shade with sue"
         "where is the shade card"
         "trace the remembered loop with niall"
         "ask beni about the joke"))

(setv walkthroughs
      {"repair-end" (+ common repair-route)
       "evidence-end" (+ common evidence-route)}
      optional-walkthroughs
      {"repair-end" (+ common extra repair-route)
       "evidence-end" (+ common extra evidence-route)})
