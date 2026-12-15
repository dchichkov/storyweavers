(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "kingfisher-rusk-brush")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      rusk (v.fact "kingfisher-rusk")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      run (v.fact "willow-run")
      tray "rusk-view-tray"
      card "rusk-view-card"
      curb "rusk-view-curb"
      board "rusk-view-board"
      patch "rusk-view-patch"
      drawing "rusk-view-drawing")

(assert (and (= (brush.one "owner") liv.id)
             (= (brush.one "used-with") rusk.id)
             (brush.allowed? "shift" liv.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "trim") "gray")
             (= (brush.attribute "part") "whole")))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get rusk.fields "pronouns") "it")
             (= (mo.one "parent") liv.id)))
(assert (and (= (rusk.one "owner") liv.id)
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in run.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-rusk-brush" "liv-aster" "mo-aster"
                     "kingfisher-rusk" "kingfisher-23-leat-road"
                     "leat-road" "willow-run"))

(defn brush-place [w] (at-item w brush.id))
(defn card-place [w] (at-item w card))
(defn board-place [w] (at-item w board))
(defn drawing-place [w] (at-item w drawing))

(defn prediction [w]
  (cond
    (in "check-trim" w.story)
      "You predicted a split. The open view showed the gray trim instead."
    (in "predict-split" w.story)
      "You predicted that the dark line would be a split. It has not been checked from the end yet."
    True "You have not made a prediction about the dark line yet."))

(defn view-result [w]
  (cond
    (in "check-trim" w.story)
      "From the end, Mo saw the gray trim continue around the brush. They no longer think the line is a split."
    (in "compare-end" w.story)
      "Liv has looked from the end and seen the gray trim continue. Mo has not checked that view yet."
    (in "slide-card" w.story)
      "The card is out of the way, but Liv has not checked the view from the end yet."
    True "The card still covers most of the brush. No one has checked the view from the end yet."))

(defn choice-state [w]
  (cond
    (in "board-end" w.story)
      "Liv left the brush on the board, which is on the dry patch."
    (in "hand-end" w.story)
      "Liv has the brush in her hand."
    (in "move-board" w.story)
      "Liv chose the board. The brush is on it, and you have moved the board to the dry patch."
    (in "place-brush" w.story)
      "Liv chose the board and put the brush on it."
    (in "choose-board" w.story)
      "Liv chose the board, but the brush has not been moved there yet."
    (in "show-edge" w.story)
      "Liv chose to hold the brush. She set it back on the tray to show its edge."
    (in "lift-brush" w.story)
      "Liv chose to hold the brush and has picked it up."
    (in "choose-hand" w.story)
      "Liv chose to hold the brush, but it is still on the tray."
    True "Liv has not chosen where to leave the brush."))

(setv story-type
  (connected-story
    "Mo's Line on Rusk's Brush"
    road.id
    "A card blows across Liv's tray on Leat Road. Beneath it, a dark line appears on Rusk's red brush. ‘It's split!’ Mo says, reaching for the card, then stopping. Liv brought the brush out from home and wants it ready for Rusk; Mo wants to draw what they saw. The card covers most of the brush, and the two of them are looking from the same side."
    "Help Mo and Liv change the view, test a prediction, and decide where the brush will wait."
    {"board-end" #("brush-on-board" "The brush waits on the board on the dry patch.")
     "hand-end" #("brush-in-hand" "Liv holds the brush; the tray is clear of it.")}
    #(
      (Beat "notice-line" "notice-line" mo.id
        "Mo crouches by the tray, their finger stopping short of the card. ‘That line wasn't there before. I think the brush has split.’ A narrow dark strip shows under the card, but neither end is visible. They want to draw it before anyone changes anything. Liv bends beside them, her boots at the edge of the paving, and asks you what you can make out."
        "Mo thought the partly hidden trim was a split."
        :pattern "ask ?thing what caught their eye")

      (Beat "liv-guess" "liv-guess" liv.id
        "Liv peers from beside Mo. ‘It does look like a crack from here,’ she says. ‘I don't want to use it on Rusk until I know.’ Her voice is warm, but she leaves the brush where it is. Mo says a crack ought to have an end. Liv smiles at that and asks you to make a guess before moving the card."
        "Liv also thought there was a crack and wants a better view."
        :after #("notice-line")
        :pattern "hear ?thing guess at the line")

      (Beat "predict-split" "predict-split" mo.id
        "You tell Mo you think the line will turn out to be a split in the wood. They nod and hold a finger above their paper as if drawing the line in the air. ‘Then it should stop somewhere,’ they say. Liv points to the free edge of the card. The prediction is made; the card and brush have not moved."
        "The visitor predicted a split before changing the view."
        :after #("liv-guess")
        :pattern "predict a split with ?thing")

      (Beat "slide-card" "slide-card" card
        "You slide the card off the tray and onto the curb. It makes a soft scrape, then rests flat. The small red brush is visible on the tray, with gray along its edge. Mo leans forward, then pauses. ‘I can see more, but I can't see the end from here.’ Liv moves her head toward the end of the tray."
        "The visitor moved the card from the tray to the curb."
        :after #("predict-split")
        :reveal #(#(card curb))
        :pattern "slide ?thing to the curb")

      (Beat "compare-end" "compare-end" liv.id
        "At your suggestion Liv looks along the end of the brush, rather than across its side. ‘Oh,’ she says. ‘The gray goes round.’ She points without touching it. From the first place, the card had cut the gray down to one dark strip; from this place, she can follow the trim around the end. Mo shifts their feet, impatient to see."
        "Liv saw the trim continue around the end."
        :after #("slide-card")
        :pattern "compare the end with ?thing")

      (Beat "check-trim" "check-trim" mo.id
        "You invite Mo to stand where Liv stood. They bend low, look along the end and then return to their first place. ‘It's the gray edge! I said split, and you guessed split too.’ They laugh, a little surprised. The line looked different because the card hid the rest. Liv says the brush is whole and ready to wait for Rusk."
        "Mo checked the changed sightline and found gray trim, not a split."
        :after #("compare-end")
        :pattern "share the end view with ?thing")

      (Beat "discuss-places" "discuss-places" liv.id
        "Liv looks from the tray to a small board beside the paving. ‘I could set the brush on that board while Mo draws, or hold it and show them the edge again.’ Mo wants time to see the red and gray together. Liv wants to keep the brush ready for Rusk. She asks which arrangement you would like them to try; nothing moves yet."
        "Liv offered the board or her hand for the brush."
        :after #("check-trim")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-board" "choose-board" liv.id
        "You suggest the board. Liv agrees that Mo can have a steady view while they work. ‘We'll use the dry patch as well,’ she says, pointing to a clear place beside the curb. Mo looks at the board and then at their paper. The brush is still on the tray; Liv has not picked it up or set it anywhere else."
        "Liv chose the board; the brush remains on the tray."
        :after #("discuss-places") :group "brush-place-choice"
        :pattern "choose the board with ?thing")

      (Beat "place-brush" "place-brush" liv.id
        "Liv lifts her brush from the tray and sets it on the board, red side up. The gray trim shows against the pale wood. Mo starts to reach toward it, then uses a finger to trace the shape in the air instead. ‘Now I can see where the gray turns,’ they say. The brush rests on the board, not in Liv's hand."
        "Liv transferred the brush from the tray to the board."
        :after #("choose-board")
        :reveal #(#(brush.id board))
        :pattern "set the brush on the board with ?thing")

      (Beat "move-board" "move-board" board
        "You slide the board onto the dry patch. The brush travels with it and stays on top; the board makes a low sound against the paving. Mo follows the movement with their eyes. ‘There, the light is better,’ they say, and crouch on the other side. Liv watches the brush settle and leaves enough room for Mo to see its end."
        "The visitor moved the board and its brush onto the dry patch."
        :after #("place-brush")
        :reveal #(#(board patch))
        :pattern "slide ?thing onto the dry patch")

      (Beat "trace-board" "trace-board" brush.id
        "You trace the oval in the air above the brush, following the red and then the gray. Mo copies your movement with one finger. ‘The line joins the edge there,’ they say. Liv looks from where she stands and can see it too. Nobody turns or lifts the brush; it stays on the board while Mo chooses where to begin."
        "The visitor followed the visible edge without moving the brush."
        :after #("move-board")
        :pattern "trace ?thing above the board")

      (Beat "board-end" "board-end" mo.id
        "Mo settles beside the dry patch, pencil ready. ‘I'm going to start with the whole shape, not just that line,’ they say. Liv leaves the brush on the board for them to see. A breeze lifts one corner of the card on the curb, but the board stays where you slid it, and the brush remains in its place on top."
        "The brush remains visible on the board for Mo."
        :after #("trace-board")
        :pattern "leave the board view with ?thing")

      (Beat "choose-hand" "choose-hand" liv.id
        "You suggest that Liv hold the brush and show Mo the edge. She likes being able to turn it for them. Mo asks for one more look at the red side before Liv puts it away, and Liv agrees. The brush is still on the tray. Choosing Liv's hand has not moved it there; she reaches only after Mo has made room."
        "Liv chose to hold the brush; it remains on the tray for now."
        :after #("discuss-places") :group "brush-place-choice"
        :pattern "choose the hand view with ?thing")

      (Beat "lift-brush" "lift-brush" liv.id
        "Liv takes the brush from the tray and holds it in her right hand. Mo watches the gray edge turn as she raises it. ‘Wait, I lost the end,’ they say. Liv lowers her hand and asks where they need it. The tray is empty now, and the brush is with Liv rather than on the board or in your pack."
        "Liv transferred the brush from the tray to her hand."
        :after #("choose-hand")
        :reveal #(#(brush.id liv.id))
        :pattern "lift the brush with ?thing")

      (Beat "show-edge" "show-edge" liv.id
        "Mo asks for the brush to be still. Liv sets it back on the tray, this time with the gray edge toward Mo. ‘Is that the end you meant?’ she asks. Mo nods and crouches until their eyes are level with it. The card remains on the curb. You can see the brush again, resting on the uncovered tray."
        "Liv returned the brush to the tray so Mo could see its edge."
        :after #("lift-brush")
        :reveal #(#(brush.id tray))
        :pattern "show the edge with ?thing")

      (Beat "trace-tray" "trace-tray" brush.id
        "You point along the gray trim without touching it. Mo follows your finger around the end and makes a small oval in the air. ‘It doesn't stop where I thought it did,’ they say. Liv waits while they take another look at the red side. The brush remains on the tray; Mo has had the still view they asked for."
        "The visitor showed Mo the continuous edge on the tray."
        :after #("show-edge")
        :pattern "trace ?thing above the tray")

      (Beat "hand-end" "hand-end" liv.id
        "Liv picks the brush up from the tray again and holds it ready for Rusk. Mo stands, still drawing the oval in the air. ‘I want gray all the way around mine,’ they say. Liv turns the brush once in her hand so Mo can see the end as they speak. The tray is empty, and the brush is with her."
        "Liv took the brush back into her hand."
        :after #("trace-tray")
        :reveal #(#(brush.id liv.id))
        :pattern "finish the hand view with ?thing")

      (Beat "mo-first-view" "mo-first-view" mo.id
        "Mo remembers the first view. ‘The card hid both ends. I only saw a dark bit, so I thought it was a crack.’ They hold their hands apart to show how little of the edge they could see. ‘I wanted to draw that bit straight away.’ Their first guess was about that narrow view, not about anything hidden inside the wood."
        "Mo described what they saw before the card moved."
        :after #("notice-line")
        :pattern "ask ?thing about the first view")

      (Beat "liv-brush" "liv-brush" liv.id
        "Liv says the brush belongs to her and is for Rusk, her cat. ‘It's small enough for my hand, and I keep it on a hook at home.’ She likes to have it ready when Rusk needs grooming. Mo says the red is easier to draw than the gray. Liv laughs. ‘Then perhaps the gray will make you look twice.’"
        "Liv explained whose brush it is and what it is for."
        :after #("notice-line")
        :pattern "ask ?thing about rusks brush")

      (Beat "draw-line" "draw-line" mo.id
        "Mo takes their paper and pencil to the board and draws a short dark line. Beside it they draw an oval with gray around the edge. ‘This was my first look, and this is the end view,’ they say. They leave the paper on the board so Liv can see both shapes. The brush is not moved by the drawing."
        "Mo placed a drawing of the two views on the board."
        :after #("check-trim")
        :reveal #(#(drawing board))
        :pattern "draw the two views with ?thing")

      (Beat "ask-change" "ask-change" mo.id
        "‘I thought the line had to stop,’ Mo says, remembering their guess. ‘From the end I saw it turn instead.’ They make a turn with their finger, then straighten it for the first view. They do not say that the brush is in either place now; they are showing you the difference between the two looks they took earlier."
        "Mo explained what changed their mind."
        :after #("check-trim")
        :pattern "ask ?thing what changed their mind")

      (Beat "ask-care" "ask-care" liv.id
        "Liv rubs her thumb against her own sleeve. ‘The brush has a wooden base. I wipe it after use and keep it on its hook at home,’ she says. ‘I wanted to know what that line was before using it again.’ Mo asks whether the wood is red too. Liv points out that the red is the color they can see outside."
        "Liv explained how she cares for the wooden brush."
        :after #("check-trim")
        :pattern "ask ?thing how she cares for the brush")
      )
    :rooms [road.id run.id home.id]
    :closed [home.id]
    :cast {liv.id road.id mo.id road.id}
    :props {brush.id tray
            tray road.id
            card tray
            curb road.id
            board road.id
            patch road.id
            drawing mo.id}
    :local {tray (Entity "feature" "the tray" #("tray")
                   "A small tray beside the public path.")
            card (Entity "feature" "the card" #("card")
                   "A light piece of card.")
            curb (Entity "feature" "the curb" #("curb")
                   "The low curb beside the paving.")
            board (Entity "feature" "the board" #("board")
                    "A pale board with room for the brush and a sheet of paper.")
            patch (Entity "feature" "the dry patch" #("patch" "dry patch")
                    "A clear, dry patch beside the curb.")
            drawing (Entity "feature" "Mo's drawing" #("drawing" "paper")
                      "Mo's paper and pencil.")}
    :details {brush.id "A small, oval red brush with a wooden base and gray trim."}
    :aliases {liv.id #("liv") mo.id #("mo") brush.id #("brush")}
    :fixtures [brush.id tray card curb board patch drawing]
    :open-holders {tray "on" curb "on" board "on" patch "on"}
    :holder-covers {tray card}
    :answers {"where is the brush" brush-place
              "where is the card" card-place
              "where is the board" board-place
              "where is mos drawing" drawing-place
              "what did i predict" prediction
              "what did the new view show" view-result
              "what has liv chosen" choice-state}
    :village v))

(setv common
  #("ask mo what caught their eye"
    "hear liv guess at the line"
    "predict a split with mo"
    "where is the card"
    "where is the brush"
    "slide card to the curb"
    "where is the card"
    "where is the brush"
    "compare the end with liv"
    "share the end view with mo"
    "weigh the two places with liv"))

(setv board-route
  #("where is the brush"
    "choose the board with liv"
    "where is the brush"
    "where is the brush"
    "set the brush on the board with liv"
    "where is the brush"
    "where is the board"
    "slide board onto the dry patch"
    "where is the board"
    "trace brush above the board"
    "leave the board view with mo"))

(setv hand-route
  #("where is the brush"
    "choose the hand view with liv"
    "where is the brush"
    "where is the brush"
    "lift the brush with liv"
    "where is the brush"
    "where is the brush"
    "show the edge with liv"
    "where is the brush"
    "trace brush above the tray"
    "where is the brush"
    "finish the hand view with liv"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ #("ask mo what caught their eye"
        "ask mo about the first view"
        "ask liv about rusks brush"
        "go to willow run"
        "go to leat road"
        "hear liv guess at the line"
        "predict a split with mo"
        "what did i predict"
        "where is the card"
        "slide card to the curb"
        "where is the card"
        "compare the end with liv"
        "share the end view with mo"
        "what did the new view show"
        "where is mos drawing"
        "draw the two views with mo"
        "where is mos drawing"
        "ask mo what changed their mind"
        "ask liv how she cares for the brush"
        "weigh the two places with liv")
      board-route)
   "hand-end"
   (+ common
      #("ask mo about the first view"
        "ask liv about rusks brush"
        "where is mos drawing"
        "draw the two views with mo"
        "where is mos drawing"
        "ask mo what changed their mind"
        "ask liv how she cares for the brush")
      hand-route)})
