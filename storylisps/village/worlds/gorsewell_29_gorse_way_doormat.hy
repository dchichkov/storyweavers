"Jemal and Eva test a curling edge on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-29-gorse-way-doormat")
      home (v.fact "gorsewell-29-gorse-way")
      road (v.fact "gorse-way")
      jemal (v.fact "jemal-kade")
      eva (v.fact "eva-piper")
      board "curl-board"
      sheet "curl-sheet"
      weight "curl-weight"
      patch "curl-wet-patch"
      tray "curl-tray"
      line "curl-line"
      clip "curl-clip"
      dry-strip "curl-dry-strip"
      wet-strip "curl-wet-strip"
      bottle "curl-bottle")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" jemal.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get jemal.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (in eva.id (jemal.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("gorsewell-29-gorse-way-doormat"
                     "gorsewell-29-gorse-way"
                     "gorse-way"
                     "jemal-kade"
                     "eva-piper"))

(defn sheet-place [w] (at-item w sheet))
(defn weight-place [w] (at-item w weight))
(defn dry-place [w] (at-item w dry-strip))
(defn wet-place [w] (at-item w wet-strip))

(defn test-state [w]
  (cond
    (in "compare-edges" w.story)
    "The damp strip curled before the breath test. The dry strip stayed flat until the breath moved it. The test points to damp as a cause of the curl; it didn't test shade."
    (in "try-breath" w.story)
    "A breath moved the dry strip off the tray. The damp strip stayed on the tray, with its edge curled. Eva and Jemal haven't compared the strips yet."
    (in "make-strips" w.story)
    "A dry strip and a strip with a damp edge are on the tray. The damp edge has begun to curl; nobody has blown on the strips yet."
    True
    "Eva and Jemal haven't made their two test strips yet."))

(defn plan-state [w]
  (cond
    (in "line-finish" w.story)
    "Eva left the drawing on the line, held by a clip."
    (in "tray-finish" w.story)
    "Eva left the drawing on the tray, held by a weight."
    (in "line-clip" w.story)
    "The drawing is on the line with a clip. Eva hasn't finished with it yet."
    (in "line-place" w.story)
    "The drawing is on the line, but the clip is not on it yet."
    (in "tray-weight" w.story)
    "The drawing is on the tray with a weight. Eva hasn't finished with it yet."
    (in "tray-place" w.story)
    "The drawing is on the tray, but the weight is not on it yet."
    (in "choose-line" w.story)
    "Eva chose the line. The choice alone didn't move the drawing."
    (in "choose-tray" w.story)
    "Eva chose the tray. The choice alone didn't move the drawing."
    (in "consider" w.story)
    "Eva can choose the line or the tray. The drawing is still on the board."
    True
    "Eva hasn't chosen a place for the drawing."))

(defn guess-state [w]
  (cond
    (in "compare-edges" w.story)
    "Eva first put the blame on the wind. After the strip test she thinks the damp edge matters, though the test didn't settle the question of shade."
    (in "try-breath" w.story)
    "Eva first put the blame on the wind. She has seen the two strips respond differently, but hasn't compared their edges with Jemal yet."
    (in "lift-weight" w.story)
    "Eva put the blame on the wind and lifted the weight. The drawing blew onto the wet patch; she knows her guess didn't keep it dry."
    True
    "Eva thinks the wind is making the edge curl. Jemal wonders about shade. Neither has tested the cause yet."))

(setv story-type
  (connected-story
    "The Curl on Gorse Way"
    road.id
    "The corner of Eva's drawing lifts with a little crackle. It is lying on a board outside 29 Gorse Way, and a dark wet patch shines on the paving beside it. ‘Wind,’ Eva says. Jemal looks up at the shade and shakes his head. A small weight is within your reach. The drawing is inching toward the wet patch."
    "Help Eva test the curling edge, then give her drawing a place to stay."
    {"line-finish" #("drawing-on-line"
                     "The drawing hangs on the line, clipped where Eva can see it.")
     "tray-finish" #("drawing-on-tray"
                     "The drawing rests on the tray under the weight.")}
    #(
      (Beat "steady" "steady-sheet" eva.id
        "You set the small weight on the board beside the edge of Eva's drawing. The paper stops inching toward the wet patch. Eva lets out a breath. ‘That was close. I wanted Jemal to see the whole drawing before I carried it on.’ Jemal bends to look, his bright voice going quiet for a moment. ‘That corner wasn't up when you first showed me.’"
        "The weight now holds the drawing on the board."
        :reveal #(#(weight board))
        :pattern "steady the sheet with ?thing")

      (Beat "lift-weight" "try-weight" eva.id
        "Eva points at the corner. ‘If the wind is doing it, the weight is hiding the answer.’ She lifts the weight off the board and sets it on the paving. A puff catches the sheet and sends it onto the wet patch. ‘Oh,’ she says. Jemal reaches out, then stops short. The drawing lies with one edge against the wet paving."
        "Eva removed the weight and the sheet blew onto the wet patch."
        :after #("steady")
        :reveal #(#(weight road.id) #(sheet patch))
        :pattern "let ?thing try her wind idea")

      (Beat "recover" "rescue-sheet" eva.id
        "You lift the drawing by its dry side and lay it back on the board. A dark line shows along the edge that touched the paving. Eva holds the board still while you work. ‘I thought taking the weight away would show us more,’ she says. Jemal nods toward the line. ‘It did, though not quite the way you wanted.’"
        "The drawing is back on the board with a damp edge."
        :after #("lift-weight")
        :reveal #(#(sheet board))
        :pattern "rescue the drawing with ?thing")

      (Beat "make-strips" "make-samples" jemal.id
        "Jemal tears two small strips from spare paper and sets them on the tray. You touch a little water from the bottle to one edge of one strip, leaving the other dry. The wet edge begins to curl while the air is still. ‘Same paper, different edge,’ Jemal says. Eva leans close, her voice low. ‘Let's see what a breath does.’"
        "A dry strip and a strip with a damp edge are on the tray."
        :after #("recover")
        :reveal #(#(dry-strip tray) #(wet-strip tray))
        :pattern "make two strips with ?thing")

      (Beat "try-breath" "blow-samples" eva.id
        "You blow across both strips. The dry one slides off the tray onto the paving; the damp one stays on the tray, its curled edge lifting. Eva watches the dry strip settle. ‘So air can move the paper,’ she says, ‘but that wet edge was curling before you blew.’ Jemal keeps his hands clear of the tray. He wants to see both edges together."
        "A breath moved the dry strip to the paving; the damp strip remains on the tray."
        :after #("make-strips")
        :reveal #(#(dry-strip road.id))
        :pattern "blow across the strips with ?thing")

      (Beat "compare-edges" "compare-samples" jemal.id
        "You point from the flat dry strip on the paving to the curled, damp edge on the tray. Jemal crouches for a closer look. ‘The wet strip curled before the breath. That gives damp a good claim.’ Eva nods. ‘I was quick to blame the wind.’ The test has not compared sun and shade, but the two strips have changed her mind about the wet edge."
        "The strips point to damp as a cause of the curl."
        :after #("try-breath")
        :pattern "compare the edges with ?thing")

      (Beat "consider" "weigh-options" eva.id
        "Eva studies the drawing on the board. ‘I still want Jemal to see the lines. I could leave it on that low line, held by the clip, with air around it. Or I could spread it on the tray and hold one dry corner with the weight.’ Jemal wants to see it too, but he doesn't want to hide the drawing under his hand. Eva waits for your suggestion."
        "Eva has two places in mind; the drawing has not moved."
        :after #("compare-edges")
        :pattern "weigh the places with ?thing")

      (Beat "choose-line" "choose-line" eva.id
        "‘The line, then,’ Eva says. She looks at the clip resting beside it and makes room for you to reach the board. ‘The drawing will hang where Jemal can see both the top and the edge. I won't call it dry just because it has air around it.’ The drawing remains on the board while she waits for you to move it."
        "Eva chose the line; the drawing remains on the board."
        :after #("consider") :group "drawing-place"
        :pattern "suggest the line to ?thing")

      (Beat "line-place" "hang-drawing" eva.id
        "You lift the drawing from the board and hang it over the low line. Its damp edge curves away from the other side. Eva catches the line with one hand so it doesn't swing, but leaves the paper where you set it. ‘I can see the whole edge now,’ she says. The clip is still beside the line, not yet holding the drawing."
        "The drawing moved from the board to the line."
        :after #("choose-line")
        :reveal #(#(sheet line))
        :pattern "hang the drawing with ?thing")

      (Beat "line-clip" "clip-drawing" jemal.id
        "Jemal holds the line steady while you fasten the clip over a dry part of the drawing. The clip clicks, and the paper stops sliding along the line. ‘That's the bit I wanted to show you,’ Eva says, pointing to a set of fine crossing lines. Jemal follows them with one finger in the air, careful not to press the damp edge."
        "The clip now holds the drawing on the line."
        :after #("line-place")
        :reveal #(#(clip line))
        :pattern "fasten the clip with ?thing")

      (Beat "line-sample" "save-line-sample" eva.id
        "The dry test strip is still on the paving. You lift it onto the board, where Eva can see it beside the line. She glances from its flat edge to the curl in her drawing. ‘I'll keep that in mind when I carry paper on a wet day,’ she says. Jemal grins. ‘And I'll look at the ground before I talk about the sky.’"
        "The dry test strip moved from the paving to the board."
        :after #("line-clip")
        :reveal #(#(dry-strip board))
        :pattern "save the dry strip with ?thing")

      (Beat "line-finish" "finish-line" jemal.id
        "Jemal takes another look at the crossing lines while Eva watches the clipped edge. The paper hangs above the paving, and the wet patch is no longer underneath it. ‘I can leave it there a little while,’ Eva says. Jemal tips his head toward the strip on the board. ‘A very small piece of paper has had a very large day.’"
        "The drawing remains clipped on the line."
        :after #("line-sample")
        :pattern "finish at the line with ?thing")

      (Beat "choose-tray" "choose-tray" eva.id
        "‘The tray, please,’ Eva says. ‘I want the drawing spread out while Jemal looks at it. We can keep the weight on a dry corner and leave the damp edge clear.’ She points to the tray, then to the board. The choice has not moved either the drawing or the weight; she waits while you make space for the sheet."
        "Eva chose the tray; the drawing remains on the board."
        :after #("consider") :group "drawing-place"
        :pattern "suggest the tray to ?thing")

      (Beat "tray-place" "spread-drawing" eva.id
        "You lift the drawing off the board and spread it on the tray beside the damp test strip. Eva steadies the tray's edge. The curled side of the drawing is clear of the strip and of the wet patch on the paving. ‘I can show him the lines this way,’ she says. The weight is still on the paving, so you keep a hand near the sheet."
        "The drawing moved from the board to the tray."
        :after #("choose-tray")
        :reveal #(#(sheet tray))
        :pattern "spread the drawing with ?thing")

      (Beat "tray-weight" "weight-drawing" jemal.id
        "You pick up the small weight and set it on a dry corner of the drawing. Jemal watches the damp edge remain free. ‘There. I can see the lines without putting my hand all over them.’ Eva draws the tray a little closer to him without lifting it from its place. The weight stays on the tray, and the drawing stays spread beneath it."
        "The weight moved from the paving to the tray."
        :after #("tray-place")
        :reveal #(#(weight tray))
        :pattern "anchor the corner with ?thing")

      (Beat "tray-samples" "separate-samples" eva.id
        "You move the damp test strip from the tray to the wet patch, then lift the dry strip from the paving onto the board. Now the little damp strip is away from the drawing. Eva points to the flat dry strip and smiles. ‘That one ran away when you blew on it.’ Jemal answers, ‘It wanted a better view of the test.’"
        "The damp strip moved to the wet patch and the dry strip to the board."
        :after #("tray-weight")
        :reveal #(#(wet-strip patch) #(dry-strip board))
        :pattern "separate the strips with ?thing")

      (Beat "tray-finish" "finish-tray" jemal.id
        "Jemal follows the fine crossing lines on the drawing with his finger just above the paper. Eva leaves the drawing spread on the tray, the weight on its dry corner and its damp edge free. ‘You can see it all now,’ she says. Jemal nods at the strip on the board. ‘A very small piece of paper has had a very large day.’"
        "The drawing remains spread on the tray under the weight."
        :after #("tray-samples")
        :pattern "finish at the tray with ?thing")

      (Beat "drawing-story" "hear-drawing" eva.id
        "Eva says the crossing lines are her drawing, and she brought it out because she wanted Jemal to see them. ‘I like the places where one line slips past another,’ she says softly. She points in the air as if following a thread. ‘I don't need him to say they're perfect. I want to know which ones he can see from where he stands.’"
        "Eva explained why she wanted to show Jemal the drawing."
        :pattern "hear about the drawing from ?thing")

      (Beat "mat-story" "hear-mat" jemal.id
        "Jemal says that earlier, inside his home, he noticed the cream coir doormat was dry. Its plain oval face and gray trim were easy to see in the soft light. ‘I nearly said that meant the paving outside would be dry too,’ he says. ‘Good thing I looked first.’ He leaves the mat where it belongs; the wet patch is outside."
        "Jemal recalled the dry mat he saw inside earlier."
        :pattern "hear about the mat from ?thing")

      (Beat "first-guess" "revisit-guess" eva.id
        "Eva rubs a thumb against her finger. ‘When the corner lifted, I saw the air move it and thought the air had made the curl too.’ She remembers lifting the weight and watching the drawing land on the wet patch. ‘That was a bad way to find out. Next time I'll keep the drawing still and try something smaller first.’"
        "Eva recalled her first guess and how the drawing fell."
        :after #("lift-weight")
        :pattern "revisit the first guess with ?thing")

      (Beat "shade-talk" "discuss-shade" jemal.id
        "‘I was wondering about shade,’ Jemal says. ‘We didn't set one strip in sun and one in shade, so I can't say what that would do.’ He smiles at Eva. ‘The damp strip gave us something we could see without settling every other question.’ Eva says she likes a test that leaves room for another test. Jemal says he likes one that uses pieces of paper this small."
        "Jemal distinguished the damp test from a shade test they hadn't tried."
        :after #("compare-edges")
        :pattern "discuss shade with ?thing")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {jemal.id road.id eva.id road.id}
    :props {mat.id home.id
            board road.id
            sheet board
            weight road.id
            patch road.id
            tray road.id
            line road.id
            clip road.id
            dry-strip None
            wet-strip None
            bottle road.id}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board with room for Eva's drawing.")
            sheet (Entity "feature" "Eva's drawing" #("drawing" "sheet")
                    "Fine crossing lines cover the drawing.")
            weight (Entity "feature" "the small weight" #("weight")
                     "A small, smooth weight.")
            patch (Entity "feature" "the wet patch" #("wet patch" "patch")
                    "A dark patch of water on the paving.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for the drawing.")
            line (Entity "feature" "the low line" #("line")
                   "A short line set low enough to reach from the paving.")
            clip (Entity "feature" "the paper clip" #("clip")
                   "A clip large enough to hold paper on the line.")
            dry-strip (Entity "feature" "the dry strip" #("dry strip")
                        "A small strip of paper, kept dry for the test.")
            wet-strip (Entity "feature" "the damp strip" #("damp strip" "wet strip")
                        "A small strip of paper with a damp edge.")
            bottle (Entity "feature" "the test bottle" #("bottle")
                     "A little water remains in the bottle.")}
    :fixtures [mat.id board sheet weight patch tray line clip dry-strip wet-strip bottle]
    :open-holders {board "on" patch "on" tray "on" line "on"}
    :aliases {jemal.id #("jemal") eva.id #("eva")}
    :answers {"where is the drawing" sheet-place
              "where is the weight" weight-place
              "where is the dry strip" dry-place
              "where is the damp strip" wet-place
              "what did the test show" test-state
              "what is evas plan" plan-state
              "what did eva think" guess-state}
    :village v))

(setv common
  #("steady the sheet with eva"
    "let eva try her wind idea"
    "rescue the drawing with eva"
    "make two strips with jemal"
    "blow across the strips with eva"
    "compare the edges with jemal"
    "weigh the places with eva"))

(setv walkthroughs
  {"line-finish"
   (+ common #("suggest the line to eva"
               "hang the drawing with eva"
               "fasten the clip with jemal"
               "save the dry strip with eva"
               "finish at the line with jemal"))
   "tray-finish"
   (+ common #("suggest the tray to eva"
               "spread the drawing with eva"
               "anchor the corner with jemal"
               "separate the strips with eva"
               "finish at the tray with jemal"))})

(setv optional-walkthroughs
  {"line-finish"
   (+ common #("hear about the drawing from eva"
               "hear about the mat from jemal"
               "revisit the first guess with eva"
               "discuss shade with jemal"
               "suggest the line to eva"
               "hang the drawing with eva"
               "fasten the clip with jemal"
               "save the dry strip with eva"
               "finish at the line with jemal"))
   "tray-finish"
   (+ common #("hear about the mat from jemal"
               "suggest the tray to eva"
               "spread the drawing with eva"
               "anchor the corner with jemal"
               "separate the strips with eva"
               "hear about the drawing from eva"
               "revisit the first guess with eva"
               "discuss shade with jemal"
               "finish at the tray with jemal"))})
