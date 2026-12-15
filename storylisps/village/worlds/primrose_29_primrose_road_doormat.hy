"A torn paper tab gives Abel and Tari two different things to save."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-29-primrose-road-doormat")
      home (v.fact "primrose-29-primrose-road")
      road (v.fact "primrose-road")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      shop (v.fact "primrose-cake-shop")
      board "primrose-tab-board"
      tray "primrose-tab-tray"
      sample "primrose-tab-sample"
      tab "primrose-tab-paper"
      card "primrose-tab-card"
      tape "primrose-tab-tape"
      sketch "primrose-tab-sketch")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "trim") "gray")))
(assert (and (= (mat.one "owner") home.id)
             (= (get home.fields "access") "family")))
(assert (not (mat.allowed? "shift" abel.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (in tari.id (abel.targets "neighbor"))
             (in tari.id (shop.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("primrose-29-primrose-road-doormat"
                     "primrose-29-primrose-road"
                     "primrose-road"
                     "abel-nunn"
                     "tari-day"
                     "primrose-cake-shop"))

(defn tab-place [w] (at-item w tab))
(defn card-place [w] (at-item w card))
(defn mat-place [w] (at-item w mat.id))

(defn test-state [w]
  (cond
    (in "press-test" w.story)
      "The tab slipped off the sample when you pressed the coir. Your prediction that it would stay in place was wrong."
    (in "predict" w.story)
      "You predicted that the tab would stay in place. You have not pressed the sample yet."
    True
      "You have not made a prediction or pressed the sample yet."))

(defn plan-state [w]
  (cond
    (in "repair-end" w.story)
      "The tab is taped to the sample, with the card resting on another part of the coir."
    (in "weight-repair" w.story)
      "The tab is taped to the sample and the card is back on the coir."
    (in "mend-tab" w.story)
      "The tab is taped to the sample; the card is still on the tray."
    (in "choose-repair" w.story)
      "You and Abel chose to mend the model, but the tab has not been taped on."
    (in "keep-end" w.story)
      "The torn tab is on the tray, and your sketch of the gap is on the board."
    (in "trace-gap" w.story)
      "The torn tab is on the tray, and your sketch is on the board."
    (in "save-tab" w.story)
      "The torn tab is on the tray; you have not made the sketch yet."
    (in "choose-keep" w.story)
      "You and Tari chose to keep the torn edge, but the tab has not been moved to the tray."
    True
      "No one has chosen between mending the model and keeping the torn edge."))

(defn break-state [w]
  (if (in "tari-tug" w.story)
    "Tari said he pulled the gray paper because he thought it was loose. The paper was torn; the coir doormat was not."
    "Tari pulled the paper tab on the small model. He has not yet explained why."))

(defn sketch-state [w]
  (if (in "trace-gap" w.story)
    (at-item w sketch)
    "There is no sketch yet."))

(setv story-type
 (connected-story
  "Abel and the Tab That Slipped"
  road.id
  "Snap! Tari has just pulled a gray paper tab on Abel's little coir model. A card jumps on top of it, and the torn paper curls up. ‘I thought that bit was loose,’ Tari says. Abel reaches for the card, then stops. The model is on a board outside on Primrose Road; it is not Abel's doormat."
  "Find out what the torn tab does, then mend the model or keep the torn edge to show how it broke."
  {"repair-end" #("model-mended" "The paper tab is taped to the model. Tari can show the joined edge.")
   "keep-end" #("tear-kept" "The torn tab is on the tray, with a sketch of the gap beside the model.")}

  #((Beat "lift-card" "lift-card" abel.id
     "The card rocks on the little coir sample. You lift it before it can slide over the torn paper and set it on the tray beside the board. Abel lets out his breath. ‘Thank you. Now we can see where the paper gave way.’ The gray tab still rests against the sample, but one end has come loose."
     "You moved the card from the sample to the tray."
     :reveal #(#(card tray)) :pattern "lift the card with ?thing")

    (Beat "mat-story" "mat-story" abel.id
     "Abel runs a finger along the board, not over the tear. ‘My doormat gave me the idea. Earlier I saw its plain red face and gray trim at home. It has a coir base and a seam.’ He smiles. ‘This is only a small sample with a paper edge. Nothing has happened to the doormat.’"
     "Abel explained that the model is separate from his doormat."
     :after #("lift-card") :pattern "ask ?thing about the mat")

    (Beat "tari-tug" "tari-tug" tari.id
     "Tari holds up his thumb and finger. ‘I saw a bit of gray sticking out and thought it was a scrap. I pulled. It was part of the edge, and it was torn.’ His bright voice goes quiet for a moment. ‘I wanted a neat model for the shop window. Now I don't even know which side let go first.’"
     "Tari explained why he pulled the paper."
     :after #("mat-story") :pattern "hear how ?thing pulled")

    (Beat "predict" "predict-hold" abel.id
     "Abel points to the coir beside the tab. ‘If you press here, will the paper stay where it is?’ You predict that it will. Tari leans close, his hands behind his back. ‘I thought that too,’ he says. Abel asks you to press the coir rather than the paper, so everyone can see what the loose end does."
     "You predicted that the tab would stay in place."
     :after #("tari-tug") :pattern "predict the tab will hold with ?thing")

    (Beat "press-test" "press-sample" abel.id
     "You press the coir beside the tear. The sample gives a little, and the tab slips off it onto the board. ‘Oh!’ says Tari. ‘I didn't think that would move.’ Abel turns his head to see the pale torn edge. Your prediction was wrong: the paper did not stay against the sample. Nobody touches the tab again yet."
     "The tab slipped from the sample onto the board."
     :after #("predict") :reveal #(#(tab board))
     :pattern "press the sample with ?thing")

    (Beat "compare" "compare-tear" tari.id
     "You and Tari compare the torn end on the board with the gap in the paper edge. The little pale fibers at the end fit the shape of the gap, though they do not tell you every detail of the pull. Tari says, ‘That was my mistake, all right.’ Abel nods. He would like to keep the edge just as it is."
     "The torn end and the gap fit together."
     :after #("press-test") :pattern "compare the torn edge with ?thing")

    (Beat "discuss" "discuss-model" abel.id
     "Tari wants to tape the tab back so the model will look whole in the shop window. Abel wants to leave the torn end open so he can study it later. ‘I can accept either,’ Abel says, ‘but let's not call a taped edge the same thing as this tear.’ They ask you to choose what happens to the model."
     "Abel and Tari offered two different plans for the model."
     :after #("compare") :pattern "discuss the model with ?thing")

    (Beat "choose-repair" "choose-repair" abel.id
     "You choose to mend the model for Tari's window. Tari's face lights up. Abel takes a small strip of tape from his pocket but keeps it in his hand. ‘We can join the paper to the sample,’ he says. ‘The torn end will be under the tape, so I won't be able to study it in the same way.’ Nothing has moved yet."
     "You chose to mend the model."
     :after #("discuss") :group "model-choice"
     :pattern "choose the repair with ?thing")

    (Beat "mend-tab" "mend-tab" abel.id
     "You line up the tab with the gap, and Abel lays his strip of tape over the join. The paper goes back onto the coir sample; the tape holds the torn end against it. Tari bends low to see. ‘That's much more like the edge I wanted,’ he says. Abel presses the tape lightly, leaving the rest of the model clear."
     "The tab and tape are on the sample."
     :after #("choose-repair") :reveal #(#(tab sample) #(tape sample))
     :pattern "mend the tab with ?thing")

    (Beat "weight-repair" "weight-repair" tari.id
     "Tari asks you to give the tape a moment under a little weight. You lift the card from the tray and set it on the coir, beside rather than over the paper join. Tari presses the card once with a fingertip. ‘That should keep the sample flat while we wait.’ The gray edge and its tape remain visible."
     "You moved the card back onto the sample."
     :after #("mend-tab") :reveal #(#(card sample))
     :pattern "weight the sample with ?thing")

    (Beat "repair-end" "finish-repair" tari.id
     "Tari looks along the gray edge and gives a quick smile. ‘I can show this side in the window. I'll say there's tape on it.’ Abel tilts his head; he can still see where the tape begins, although the torn end is covered. The card stays on the coir. Tari leaves it there while the join settles."
     "Tari accepted the taped model for his display."
     :after #("weight-repair") :pattern "finish the repair with ?thing")

    (Beat "choose-keep" "choose-keep" tari.id
     "You choose to keep the torn edge for Abel to study. Tari looks toward the shop, then back at the little sample. ‘All right. A neat edge can wait.’ Abel points to the empty side of the tray, away from the card. The tab is still on the board; choosing a place has not moved it."
     "You chose to keep the torn edge."
     :after #("discuss") :group "model-choice"
     :pattern "choose the torn edge with ?thing")

    (Beat "save-tab" "save-tab" tari.id
     "You lift the tab by its intact end and lay it on the tray beside the card. Its pale torn end faces the light. Tari crouches to see the little fibers. ‘I pulled harder than I meant to,’ he says. The gap remains open on the sample, and nothing covers the edge Abel wants to study."
     "You moved the torn tab from the board to the tray."
     :after #("choose-keep") :reveal #(#(tab tray))
     :pattern "save the tab with ?thing")

    (Beat "trace-gap" "trace-gap" abel.id
     "Abel offers a scrap of paper and a pencil. You draw the shape of the gap, then place the sketch on the board beside the sample. Tari compares it with the tab on the tray. ‘I can see why you wanted both,’ he says. The sketch marks the gap; the real torn end remains uncovered on the tray."
     "Your sketch of the gap is on the board."
     :after #("save-tab") :reveal #(#(sketch board))
     :pattern "trace the gap with ?thing")

    (Beat "keep-end" "finish-keeping" abel.id
     "Abel studies the pale end without picking it up. ‘There are the fibers I wanted to see.’ Tari points from the sketch to the sample and asks if he can make another model for the window. ‘Of course,’ Abel says. The torn tab stays on the tray, and the sketch stays beside the open gap."
     "Abel kept the torn edge and the sketch visible."
     :after #("trace-gap") :pattern "finish keeping the tear with ?thing")

    (Beat "edge-talk" "edge-talk" abel.id
     "Abel holds his hands apart to show the width of the little model. ‘The real mat is oval, but this sample is only a short piece. I wanted to show the idea of an edge, not make another doormat.’ He smiles at Tari. ‘A paper edge is much easier to cut, and today it proved easy to tear, too.’"
     "Abel described the small sample."
     :after #("compare") :pattern "ask ?thing about the sample edge")

    (Beat "window-talk" "window-talk" tari.id
     "Tari makes a frame with his hands. ‘I wanted something small in the window, where people could see the gray edge against the red. A whole mat would hide too much of the glass.’ He laughs. ‘I was trying to make it neat before Abel had even finished showing me how he'd made it.’"
     "Tari described the display he wanted."
     :after #("compare") :pattern "ask ?thing about the window")

    (Beat "pull-talk" "pull-talk" tari.id
     "Tari puts his hands behind his back again. ‘I didn't ask first. I thought I knew what I was pulling, and I was wrong.’ He points with his elbow toward the board, careful not to touch anything. ‘The sound was so small. I nearly said it was nothing, until I saw the pale end of the paper.’"
     "Tari described noticing that the paper had torn."
     :after #("compare") :pattern "ask ?thing about the sound")

    (Beat "weight-talk" "weight-talk" abel.id
     "Abel remembers the card rocking when the paper snapped. ‘It was only there to keep the sample flat while we spoke. The card didn't make the tear.’ He turns to Tari. ‘When you lifted that paper, the edge took the pull. We saw what happened afterward, but we didn't see every strand give way.’"
     "Abel separated the card's weight from Tari's pull."
     :after #("compare") :pattern "ask ?thing about the card")

    (Beat "fibers-talk" "fibers-talk" abel.id
     "‘The pale fibers caught my eye,’ Abel says. ‘A clean cut and a tear don't always leave the same edge. I can't tell you everything from a glance, but I can look more closely if the end is not covered.’ He cups his hands as though holding a watch, then opens them again. ‘Small things can still be worth seeing.’"
     "Abel explained his interest in the torn fibers."
     :after #("compare") :pattern "ask ?thing about the fibers")

    (Beat "next-talk" "next-talk" tari.id
     "Tari looks toward the cake shop. ‘I can make a fresh sample another day. I know now to ask which bits are meant to stay on.’ He grins at Abel. ‘You can tell me when to pull and when to stop.’ Abel returns the smile. ‘And I can tell you when I don't know what a test will do.’"
     "Tari suggested making another sample later."
     :after #("compare") :pattern "ask ?thing about another sample"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {abel.id road.id tari.id road.id}
  :props {mat.id home.id
          board road.id tray road.id sample board tab sample card sample
          tape abel.id sketch None}
  :local {board (Entity "feature" "the small board" #("board")
                  "A small board holds Abel's coir sample.")
          tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray stands beside the board.")
          sample (Entity "feature" "the coir sample" #("sample")
                   "A short red coir sample has a gray paper edge.")
          tab (Entity "feature" "the gray tab" #("tab" "paper tab")
                "A short gray paper tab has a pale torn end.")
          card (Entity "feature" "the weight card" #("card")
                 "A small card can rest on the coir without covering its edge.")
          tape (Entity "feature" "the tape" #("tape")
                 "A small strip of tape for joining paper.")
          sketch (Entity "feature" "the gap sketch" #("sketch")
                   "A pencil sketch shows the shape of the gap.")}
  :fixtures [mat.id board tray sample tab card tape sketch]
  :open-holders {board "on" tray "on" sample "on"}
  :aliases {abel.id #("abel") tari.id #("tari") mat.id #("doormat" "mat")}
  :answers {"where is the gray tab" tab-place
            "where is the card" card-place
            "where is the doormat" mat-place
            "what did the test show" test-state
            "what is the plan" plan-state
            "what did tari pull" break-state
            "where is the sketch" sketch-state}
  :village v))

(setv common
 #("lift the card with abel"
   "where is the card"
   "where is the gray tab"
   "ask abel about the mat"
   "hear how tari pulled"
   "predict the tab will hold with abel"
   "what did the test show"
   "where is the gray tab"
   "press the sample with abel"
   "where is the gray tab"
   "what did the test show"
   "compare the torn edge with tari"
   "discuss the model with abel"
   "what is the plan"))

(setv repair-route
 #("choose the repair with abel"
   "what is the plan"
   "where is the gray tab"
   "mend the tab with abel"
   "where is the gray tab"
   "where is the card"
   "weight the sample with tari"
   "where is the card"
   "what is the plan"
   "finish the repair with tari"))

(setv keep-route
 #("choose the torn edge with tari"
   "what is the plan"
   "where is the gray tab"
   "save the tab with tari"
   "where is the gray tab"
   "where is the sketch"
   "trace the gap with abel"
   "where is the sketch"
   "what is the plan"
   "finish keeping the tear with abel"))

(setv extra-talk
 #("ask abel about the sample edge"
   "ask tari about the window"
   "ask tari about the sound"
   "ask abel about the card"
   "ask abel about the fibers"
   "ask tari about another sample"))

(setv walkthroughs
 {"repair-end" (+ common repair-route)
  "keep-end" (+ common keep-route)})

(setv optional-walkthroughs
 {"repair-end" (+ common extra-talk repair-route)
  "keep-end" (+ common extra-talk keep-route)})
