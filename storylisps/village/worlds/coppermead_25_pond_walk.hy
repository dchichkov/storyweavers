"An arrow breaks outside 25 Pond Walk."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-25-pond-walk")
      street (v.fact "pond-walk")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      mika (v.fact "mika-north"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (home.one "street") street.id))
(assert (and (in zaki.id (safa.targets "parent"))
             (in mika.id (zaki.targets "neighbor"))))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (= (get mika.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("coppermead-25-pond-walk" "pond-walk"
                     "zaki-ames" "safa-ames" "mika-north")
      board "ames-arrow-board"
      tray "ames-arrow-tray"
      arrow "ames-arrow-arrow"
      tab "ames-arrow-tab"
      strip "ames-arrow-strip"
      drawing "ames-arrow-drawing"
      cover "ames-arrow-cover")

(defn arrow-place [w]
  (at-item w arrow))

(defn tab-place [w]
  (at-item w tab))

(defn plan-state [w]
  (cond
    (in "repair-end" w.story)
      "The arrow is fixed to the board with a paper strip."
    (in "fit-arrow" w.story)
      "The arrow is fixed to the board; Zaki and Safa have not finished with it yet."
    (in "lay-strip" w.story)
      "The strip is on the board, but the arrow has not been fixed to it."
    (in "choose-repair" w.story)
      "Safa chose to fix the arrow. It has not been fixed yet."
    (in "evidence-end" w.story)
      "The torn pieces are under the cover, and the drawing is on the board."
    (in "cover-pieces" w.story)
      "The pieces are covered on the tray. The drawing remains on the board."
    (in "move-tab" w.story)
      "The tab is beside the arrow on the tray; the pieces are not covered yet."
    (in "draw-tear" w.story)
      "The drawing is on the board. The arrow and tab have not been brought together."
    (in "choose-evidence" w.story)
      "Safa chose to keep the torn edges. Nobody has moved them for that plan yet."
    (in "compare" w.story)
      "Safa can choose a repair now or keep the torn edges for a closer look."
    (in "pull-arrow" w.story)
      "The arrow has torn. Safa has not yet chosen what to do with it."
    True
      "The arrow is still on the board. Safa has not chosen a plan."))

(defn cover-state [w]
  (if (in "cover-pieces" w.story)
    "The paper cover is on the tray. It hides the arrow and the torn tab."
    "The tray has no cover on it."))

(defn drawing-place [w]
  (at-item w drawing))

(defn witness-state [w]
  (cond
    (in "pull-arrow" w.story)
      "Safa saw the arrow catch when Zaki pulled it. The tab stayed on the board as the arrow came away."
    (in "steady-board" w.story)
      "Safa has seen the arrow bend down, but Zaki has not pulled it."
    True
      "Safa has seen the arrow bend down. Nobody has pulled it yet."))

(setv story-type
  (connected-story
    "Safa's Arrow and the Torn Tab"
    street.id
    "A cardboard arrow gives a sudden little flap outside 25 Pond Walk. Safa catches the board before it tips, but the arrow hangs by one corner. She made the arrow to point toward a plant she wants to show Zaki. Zaki reaches for the loose card; Mika, passing on Pond Walk, stops at the sound. A small tray of paper rests beside the board on the paved walk."
    "Help Safa decide what to do with her broken arrow, and carry out her choice."
    {"repair-end" #("arrow-fixed" "The arrow points again, held to the board by its new strip.")
     "evidence-end" #("tear-kept" "The torn pieces rest under the cover; Safa's drawing shows where they were.")}
    #(
      (Beat "steady-board" "steady-board" safa.id
        "You ask Safa to hold the board while you take its other edge. Her small boots press against the paving. ‘It was pointing at my plant,’ she says. ‘Now it's pointing at my foot.’ Zaki crouches beside you, with a smile at the arrow's slow swing. Mika stops a little way off, with room for people to pass. Safa says you may help her keep the board steady."
        "Safa and the visitor steadied the board."
        :pattern "steady the board with ?thing")

      (Beat "pull-arrow" "pull-arrow" zaki.id
        "Zaki thinks the arrow will slide out of its slot. ‘Just a little pull,’ he says. Instead, the card catches: a tearing sound. He lays the arrow on the tray, and a small torn tab stays on the board. Safa's mouth opens. Zaki looks from the tab to his hand. ‘Oh. I thought it was loose all the way through. I was wrong.’"
        "Zaki pulled the arrow; it was torn, leaving a tab on the board."
        :after #("steady-board")
        :reveal #(#(arrow tray) #(tab board))
        :pattern "try the loose arrow with ?thing")

      (Beat "inspect-edge" "inspect-edge" arrow
        "You turn your head to see the edge of the arrow on the tray. There is a pale, uneven tear where the tab came away. It isn't a clean cut. Safa leans close without touching it. ‘That's the bit that went in the hole,’ she says. Zaki holds the board still so she can compare the edge with the little tab still caught there."
        "The visitor noticed the uneven torn edge."
        :after #("pull-arrow")
        :pattern "study the torn edge of ?thing")

      (Beat "hear-safa" "hear-safa" safa.id
        "‘I pushed it in this way,’ Safa says, showing you with her left hand. ‘It went in, but then it wouldn't turn.’ She hadn't seen the back of the slot while Zaki pulled. She did see the arrow catch and the card tear. She wants the arrow to point again, but she also wants to show someone the funny shape of the break."
        "Safa described what she saw and what she wants."
        :after #("pull-arrow")
        :pattern "hear what happened from ?thing")

      (Beat "hear-mika" "hear-mika" mika.id
        "Mika crouches beside the tray. ‘The two edges might tell us where it caught,’ they say quietly. ‘We could keep them as they are until Safa has shown someone.’ Zaki points out that the plant will have no arrow in the meantime. Mika nods. ‘Or we could make the arrow stay up now. We'd learn something different by fitting it.’ Safa looks at both of them."
        "Mika offered a way to keep the torn edges."
        :after #("pull-arrow")
        :pattern "hear the other idea from ?thing")

      (Beat "compare" "compare-plans" zaki.id
        "Zaki holds a finger above the board, not on the tab. ‘I can measure a paper strip and help fit the arrow back. The strip will cover part of the tear.’ Mika indicates the tray. ‘Or we can draw where each piece is, then keep both pieces under paper.’ Safa asks you to help her choose. Neither plan has moved anything yet."
        "The two plans are ready for Safa to choose."
        :after #("inspect-edge" "hear-safa" "hear-mika")
        :pattern "compare the plans with ?thing")

      (Beat "choose-repair" "choose-repair" safa.id
        "Safa points toward her plant. ‘I want the arrow back today.’ She chooses the paper strip, even though it will cover part of the torn edge. Zaki says he can help her measure it. Mika offers to hold the board if needed. The arrow stays on the tray for now, and the tab stays where it caught; choosing has not put either piece back."
        "Safa chose a repair; the pieces have not moved."
        :after #("compare")
        :group "arrow-choice"
        :pattern "choose the repair with ?thing")

      (Beat "measure-strip" "measure-strip" board
        "You measure the width of the space beside the slot against a narrow piece of paper. Zaki shows you where the strip can lie without covering the point of the arrow. ‘A little longer than the gap,’ he says, ‘so both ends have something to hold.’ Safa watches your fingers. The strip is still in Zaki's hand; the arrow remains on the tray."
        "The visitor measured a strip for the board."
        :after #("choose-repair")
        :pattern "measure the strip against ?thing")

      (Beat "lay-strip" "lay-strip" zaki.id
        "Zaki folds the measured paper strip and lays it on the board beside the slot. One end has a sticky face; the other can reach across the arrow. Safa asks whether the old tab has to come out. ‘No,’ he says. ‘We'll leave it where it is and use this new piece to hold the arrow.’ The arrow is still on the tray."
        "Zaki placed the measured strip on the board."
        :after #("measure-strip")
        :reveal #(#(strip board))
        :pattern "lay the measured strip with ?thing")

      (Beat "fit-arrow" "fit-arrow" safa.id
        "You lift the arrow from the tray and set it against the strip. Safa points along its edge toward her plant. Zaki presses the free end of the strip across the card, and the arrow stays on the board. The old tab is still caught by the slot, partly covered by the repair. Safa lets go, waits, and grins when the arrow doesn't fall."
        "The arrow was fixed to the board with the strip."
        :after #("lay-strip")
        :reveal #(#(arrow board))
        :pattern "fit the arrow back with ?thing")

      (Beat "repair-end" "finish-repair" zaki.id
        "Zaki takes his hand away from the board. The arrow gives a little shake and settles, still pointing the way Safa wants. ‘I pulled too soon,’ he says. Safa runs a finger along the new strip, then stands beside the board to see it from farther away. ‘There,’ she says. ‘Now you can find my plant.’ Mika smiles and steps back onto the walk."
        "The repaired arrow remains on the board."
        :after #("fit-arrow")
        :pattern "finish the pointing arrow with ?thing")

      (Beat "choose-evidence" "choose-evidence" safa.id
        "Safa looks from the ragged arrow to the bit caught in the board. ‘I want to show the break,’ she says. She chooses to keep both edges instead of covering the tear with a repair. Mika offers to help make a drawing before anything moves. Zaki agrees to wait. The arrow is still on the tray; the tab is still at the slot."
        "Safa chose to keep the torn edges; the pieces have not moved."
        :after #("compare")
        :group "arrow-choice"
        :pattern "choose the torn edges with ?thing")

      (Beat "draw-tear" "draw-tear" mika.id
        "Mika holds a sheet against the board while you draw the slot and the small tab beside it. Safa adds a long arrow on the page and points out the uneven edge. Mika writes ‘on tray’ beside that part. They place the finished drawing on the board. ‘Now we can tell where each bit was,’ Safa says, ‘even after we move the little one.’"
        "The visitor and Safa drew the pieces in their first positions."
        :after #("choose-evidence")
        :reveal #(#(drawing board))
        :pattern "draw the break with ?thing")

      (Beat "move-tab" "move-tab" safa.id
        "Safa holds the tray near the board while you ease the small tab out of the slot. It comes free without another tear. You set it beside the arrow on the tray, with the uneven edges facing each other but not joined. Safa brings her eyes close. ‘They match!’ she says. The drawing remains on the board to show where the tab was before."
        "The tab was moved from the board to the tray."
        :after #("draw-tear")
        :reveal #(#(tab tray))
        :pattern "bring the torn pieces together with ?thing")

      (Beat "cover-pieces" "cover-pieces" mika.id
        "Mika folds a clean piece of paper into a low cover. You set it over the arrow and tab on the tray, leaving the drawing out on the board. The two pieces are hidden beneath the paper, not joined or repaired. Safa taps the cover lightly. ‘Don't blow away,’ she tells it. Mika tucks its edge under the rim of the tray."
        "The cover now hides the two torn pieces on the tray."
        :after #("move-tab")
        :reveal #(#(cover tray))
        :pattern "cover the torn pieces with ?thing")

      (Beat "evidence-end" "finish-evidence" safa.id
        "Safa stands beside her drawing and follows the line from the slot to the arrow she drew. ‘I'll show this bit first,’ she says, ‘then the real bits.’ Zaki nods and leaves the cover in place. The plant has no pointing arrow yet, but the torn card can be shown without a strip across its edge. Mika asks Safa to tell them when she shows it."
        "The covered pieces and the drawing are ready for Safa to show."
        :after #("cover-pieces")
        :pattern "finish the break drawing with ?thing")

      (Beat "plant-place" "plant-place" safa.id
        "Safa points along the walk, then changes the angle of her finger. ‘Not that one. The little plant by the other one.’ She laughs at your first guess. She wants an arrow because the small leaves are easy to miss from where you stand. Zaki says he has walked past them himself. Safa makes him guess again before she tells him which plant she means."
        "Safa showed why the direction of her arrow matters."
        :after #("steady-board")
        :pattern "ask ?thing about the plant")

      (Beat "strip-talk" "strip-talk" zaki.id
        "Zaki holds his hands apart, then closer together. ‘When I measure for cooking, a little more can change the whole thing,’ he says. ‘Here I want enough paper to hold, but not so much that it hides the arrow's point.’ Safa asks whether he can measure a smile. He tries with his fingers, and she makes hers wider until his hands are too close together."
        "Zaki described how he thinks about the width of a strip."
        :after #("pull-arrow")
        :pattern "ask ?thing about measuring")

      (Beat "first-sound" "first-sound" mika.id
        "‘I heard a flap, then a tearing sound,’ Mika says. ‘I looked up at the first sound. I saw Zaki pull, but I couldn't see the back of the slot from where I stood.’ They pause while Safa makes the two sounds again, first with her lips and then with one clap. Mika laughs. ‘Your tearing sound is much louder than the one I heard.’"
        "Mika described what they heard and saw when the card was torn."
        :after #("pull-arrow")
        :pattern "ask ?thing about the sound")

      (Beat "arrow-name" "arrow-name" safa.id
        "‘It's not just any arrow,’ Safa says. ‘It's my plant-finding arrow.’ She gives the words a proud, slow voice, then says them fast enough to make Zaki laugh. She explains that the point is the important end. The other end can be plain, or it can have a little line on it. She has not decided what the line should look like."
        "Safa gave her arrow a name."
        :after #("steady-board")
        :pattern "ask ?thing to name the arrow")

      (Beat "zaki-mistake" "zaki-mistake" zaki.id
        "Zaki rubs his thumb against his finger. ‘I felt it catch just as I pulled,’ he says. ‘By then the tab was already tearing. I didn't see that it was still held in the slot.’ Safa asks him to show her the size of the tab with his fingers. He leaves a small gap. ‘About that, before I made it smaller,’ he says."
        "Zaki explained the pull he thought meant a loose fit, but he was wrong."
        :after #("pull-arrow")
        :pattern "ask ?thing about the pull")

      (Beat "drawing-talk" "drawing-talk" mika.id
        "Mika traces a shape in the air. ‘A drawing doesn't have to be lovely to be useful,’ they say. ‘It can show which way something pointed, or where a little piece was before it moved.’ Safa draws a square in the air too, then gives it a long tail. ‘That's you,’ she tells Mika. They try to draw her back, and both of them laugh."
        "Mika explained one use for a drawing."
        :after #("pull-arrow")
        :pattern "ask ?thing about drawing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {zaki.id street.id safa.id street.id mika.id street.id}
    :props {board street.id tray street.id arrow board tab None
            strip None drawing None cover None}
    :local {
      board (Entity "feature" "the plant board" #("board")
                    "A small board for Safa's plant arrow.")
      tray (Entity "feature" "the paper tray" #("tray")
                   "A shallow tray beside the board.")
      arrow (Entity "feature" "the plant arrow" #("arrow")
                    "Safa's cardboard arrow has a pointed end.")
      tab (Entity "feature" "the torn tab" #("tab")
                  "A small piece of cardboard with an uneven edge.")
      strip (Entity "feature" "the paper strip" #("strip")
                    "A narrow folded strip of paper.")
      drawing (Entity "feature" "the break drawing" #("drawing")
                      "A drawing of the slot, the tab and the arrow.")
      cover (Entity "feature" "the paper cover" #("cover")
                    "A folded paper cover for the tray.")}
    :fixtures [board tray arrow tab strip drawing cover]
    :open-holders {board "on" tray "on"}
    :holder-covers {tray cover}
    :aliases {zaki.id #("zaki") safa.id #("safa") mika.id #("mika")}
    :answers {"where is the arrow" arrow-place
              "where is the tab" tab-place
              "what is the plan" plan-state
              "what is covered" cover-state
              "where is the drawing" drawing-place
              "what did safa see" witness-state}
    :village v))

(setv arrow-question "where is the arrow"
      common #("steady the board with safa"
               arrow-question
               "try the loose arrow with zaki"
               arrow-question
               "study the torn edge of arrow"
               arrow-question
               "hear what happened from safa"
               arrow-question
               "hear the other idea from mika"
               arrow-question
               "compare the plans with zaki"
               arrow-question))

(setv walkthroughs
  {"repair-end"
    (+ common
       #("choose the repair with safa"
         arrow-question
         "measure the strip against board"
         arrow-question
         "lay the measured strip with zaki"
         arrow-question
         "fit the arrow back with safa"
         arrow-question
         "finish the pointing arrow with zaki"
         arrow-question))
   "evidence-end"
    (+ common
       #("choose the torn edges with safa"
         arrow-question
         "draw the break with mika"
         arrow-question
         "bring the torn pieces together with safa"
         arrow-question
         "cover the torn pieces with mika"
         arrow-question
         "finish the break drawing with safa"
         arrow-question))})

(setv optional-walkthroughs
  {"repair-end"
    (+ common
       #("ask safa about the plant"
         "ask zaki about measuring"
         "ask mika about the sound"
         "ask safa to name the arrow"
         "ask zaki about the pull"
         "ask mika about drawing"
         "choose the repair with safa"
         arrow-question
         "measure the strip against board"
         arrow-question
         "lay the measured strip with zaki"
         arrow-question
         "fit the arrow back with safa"
         arrow-question
         "finish the pointing arrow with zaki"))
   "evidence-end"
    (+ common
       #("ask safa about the plant"
         "ask zaki about measuring"
         "ask mika about the sound"
         "ask safa to name the arrow"
         "ask zaki about the pull"
         "ask mika about drawing"
         "choose the torn edges with safa"
         arrow-question
         "draw the break with mika"
         arrow-question
         "bring the torn pieces together with safa"
         arrow-question
         "cover the torn pieces with mika"
         arrow-question
         "finish the break drawing with safa"))})
