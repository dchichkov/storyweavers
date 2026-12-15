"A drawing, a blue bottle, and a wet edge on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "salim-dari-water-bottle")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      nora (v.fact "nora-vale")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      road (v.fact "miller-row"))

(assert (and (= (bottle.one "owner") salim.id)
             (= (bottle.one "kept-at") home.id)
             (bottle.allowed? "shift" salim.id)
             (bottle.allowed? "lend" salim.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (get bottle.fields "portable")))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in road.id (street.targets "joins"))
             (in salim.id (mina.targets "parent"))
             (in nora.id (salim.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("salim-dari-water-bottle" "salim-dari" "mina-dari"
                     "nora-vale" "six-alder-close" "alder-close" "miller-row")
      board "dari-wet-board"
      tray "dari-wet-tray"
      ledge "dari-wet-ledge"
      drawing "dari-wet-drawing"
      strip "dari-wet-strip"
      cup "dari-wet-cup")

(defn bottle-place [w]
  (at-item w bottle.id))

(defn drawing-place [w]
  (at-item w drawing))

(defn strip-place [w]
  (at-item w strip))

(defn test-result [w]
  (cond
    (in "compare-ends" w.story)
    "The end touched to the patch became damp. The other end moved in the breeze but stayed dry."
    (in "test-patch" w.story)
    "The end touched to the patch became damp. The dry end has not yet been tested in the breeze."
    True
    "No paper has yet been tested against the wet patch."))

(defn plan-state [w]
  (cond
    (in "tray-drawing" w.story)
    "The drawing and Salim's bottle are on the tray."
    (in "tray-bottle" w.story)
    "Salim put his bottle on the tray; the drawing is still on the board."
    (in "choose-tray" w.story)
    "Salim chose the tray plan. Neither the bottle nor the drawing has moved as part of that choice."
    (in "lend-bottle" w.story)
    "Mina has the bottle, and the drawing is on the dry ledge."
    (in "ledge-drawing" w.story)
    "The drawing is on the dry ledge. Salim has not yet lent Mina the bottle."
    (in "choose-lend" w.story)
    "Salim chose to lend Mina the bottle and use the ledge. Neither has moved as part of that choice."
    (in "make-plans" w.story)
    "Salim and Mina have two plans, but Salim has not chosen one."
    True
    "There is no new plan for the drawing and bottle yet."))

(defn water-source [w]
  (if (in "trace-water" w.story)
    "Salim remembered spilling water from the little cup onto the board. The test showed water at the patch; it did not show the bottle leaking."
    "The source of the wet patch has not yet been settled."))

(defn bottle-owner [w]
  "Salim owns the small blue bottle. He may decide whether to lend it.")

(setv story-type
  (connected-story
    "Mina's Curling Corner"
    street.id
    "A corner of Mina's drawing curls up just as she tries to hold it down. A little cup rattles against the work board, and a wet mark shines beneath the paper. Salim has brought his small blue bottle outside from its shelf; he holds it while Nora comes over from the path. Mina wants her drawing to stay where people can see it. Salim thinks the breeze is to blame. Nora points at the wet edge. ‘Could be more than one thing,’ she says."
    "Find out what the wet patch does, then help Salim and Mina make a different place for the drawing."
    {"tray-end" #("drawing-and-bottle-on-tray"
                   "The drawing and the blue bottle remain together on the tray.")
     "lend-end" #("drawing-on-ledge-bottle-lent"
                   "The drawing remains on the dry ledge, and Mina has Salim's bottle.")}
    #((Beat "catch-corner" "catch-corner" mina.id
       "You press the curling corner for a moment. Mina slips her fingers beside yours, then lets the paper rise again so you can see the dark edge. ‘I thought Dad's bottle had leaked,’ she says quietly. Salim lifts his bottle away from the board. ‘I thought it was only the wind.’ Nora bends close without touching either thing. ‘Let's see what the patch does,’ she says."
       "Mina showed the curling edge and named her first guess."
       :pattern "press the edge with ?thing")

      (Beat "find-strip" "find-strip" nora.id
       "Nora points to a narrow strip of spare paper on the dry tray. ‘One end for the patch, one end for the air,’ she says. The work board has a dark, wet place beside the drawing; the little cup stands near it. Mina wants to use the drawing itself, but Nora asks her to keep that for looking at. A strip can show a mark without taking the picture apart."
       "Nora suggested testing the patch with the spare strip."
       :after #("catch-corner")
       :pattern "find a test with ?thing")

      (Beat "hear-salim" "hear-salim" salim.id
       "Salim looks at the blue bottle in his hand, then at the cup. ‘It's empty, and the top is on,’ he says of his bottle. ‘I brought it out ready to fill later.’ He had seen the drawing lift and called it a wind problem at once. He gives a small, warm laugh. ‘That was quick of me. Let's try Nora's paper before I say it again.’"
       "Salim admitted that he had guessed the cause."
       :after #("find-strip")
       :pattern "hear the first guess from ?thing")

      (Beat "test-patch" "test-patch" strip
       "You touch one end of the strip to the dark patch, then leave the strip on the work board. A damp mark spreads into the paper. Mina leans in until her hair nearly brushes it. ‘That end changed colour,’ she says. Salim sees it too. The strip has shown that the patch is wet; it has not shown which thing put the water there."
       "The strip picked up water from the patch."
       :after #("hear-salim")
       :reveal #(#(strip board))
       :pattern "touch the patch with ?thing")

      (Beat "compare-ends" "compare-ends" nora.id
       "Nora asks you to hold the strip by its middle with the dry end in the air. The breeze makes that end flutter, but it does not make a dark mark. You set the strip back on the tray. ‘The air can lift paper,’ Nora says, ‘but it didn't wet this end.’ Mina looks from the damp end to the curled drawing. ‘So I need a dry place too.’"
       "The dry end fluttered in the breeze and stayed dry."
       :after #("test-patch")
       :reveal #(#(strip tray))
       :pattern "compare the ends with ?thing")

      (Beat "trace-water" "trace-water" salim.id
       "Salim touches the outside of the little cup and stops. ‘Oh. I tipped it when I set the board down. I wiped the path, but I missed the board.’ Mina looks at the bottle in his hand. ‘Then I was wrong about that too.’ Salim nods. The wet strip is evidence of water on the board, while his memory gives the cup a likely part in it."
       "Salim remembered tipping the cup onto the board."
       :after #("compare-ends")
       :pattern "trace the water with ?thing")

      (Beat "make-plans" "make-plans" mina.id
       "Mina wants the blue arch in her drawing to be seen, not shut away. Salim wants his bottle close enough to take when they leave. Nora points out the dry tray and the dry ledge. Salim could set the bottle on the tray beside the drawing, or lend it to Mina while the drawing goes on the ledge. ‘I'll choose,’ he says, ‘but you can help us move things.’"
       "Salim and Mina considered the tray and the ledge."
       :after #("trace-water")
       :pattern "make a dry plan with ?thing")

      (Beat "choose-tray" "choose-tray" salim.id
       "Salim points to the tray. ‘Let's put my bottle beside the picture. I can see both from here, and the tray has room.’ Mina likes the way the blue bottle goes with her blue arch. Nora turns the tray so its broad side faces them, without moving the bottle or drawing. Salim keeps hold of his bottle while you get ready to help with the paper."
       "Salim chose the tray plan; the bottle and drawing have not moved."
       :after #("make-plans") :group "dry-place-choice"
       :pattern "choose the tray plan with ?thing")

      (Beat "tray-bottle" "tray-bottle" salim.id
       "Salim sets his bottle upright on the tray. Its matte blue side stands beside the spare strip, leaving a broad space for Mina's drawing. He takes his hand away and watches it stay there. ‘That's better than guessing where I put it,’ he says. Mina holds the drawing at its dry edge, still over the work board, and waits for you to help her move it."
       "Salim set his bottle on the tray."
       :after #("choose-tray")
       :reveal #(#(bottle.id tray))
       :pattern "set the bottle on the tray with ?thing")

      (Beat "tray-drawing" "tray-drawing" drawing
       "You lift the drawing by its dry side while Mina guides the other edge. Together you lay it on the tray beside the bottle. The damp corner is still curled; moving the paper does not make it dry at once. Mina turns the picture a little so the blue arch faces Nora. The dark patch remains on the board, with nothing covering that part of it now."
       "The drawing moved from the wet board to the tray."
       :after #("tray-bottle")
       :reveal #(#(drawing tray))
       :pattern "slide the picture beside ?thing")

      (Beat "tray-end" "tray-end" mina.id
       "Mina steps back, then comes close again. ‘The arch looks like a door,’ she says. Nora sees a bridge instead, and Mina lets her keep that answer. Salim points to the bottle beside the picture. ‘I won't forget it there.’ The damp corner is visible on the tray, and Mina decides to leave it alone while the three of them look."
       "Mina left her drawing beside the bottle on the tray."
       :after #("tray-drawing")
       :pattern "view the tray picture with ?thing")

      (Beat "choose-lend" "choose-lend" salim.id
       "Salim points to the dry ledge. ‘The picture can go there. Mina, would you like to hold my bottle until we leave?’ She says yes; she wants to show Nora the arch without a bottle beside it. Salim agrees to lend it to her, but keeps it in his hand for the moment. The drawing stays on the board while you prepare to move it."
       "Salim chose the ledge and agreed to lend Mina his bottle."
       :after #("make-plans") :group "dry-place-choice"
       :pattern "choose the ledge plan with ?thing")

      (Beat "ledge-drawing" "ledge-drawing" drawing
       "You lift the drawing by its dry side and carry it a short way to the ledge. Mina guides the curled corner so it does not catch. You lay the picture down with the blue arch facing out. The wet board is now clear of the drawing. Salim still has his bottle, and Mina holds out an empty hand for it when he is ready."
       "The drawing moved from the wet board to the dry ledge."
       :after #("choose-lend")
       :reveal #(#(drawing ledge))
       :pattern "carry the picture to ?thing")

      (Beat "lend-bottle" "lend-bottle" salim.id
       "Salim places his small bottle in Mina's hand. She wraps her fingers around the blue side and keeps it close, leaving the ledge clear around her drawing. ‘You can give it back when we go,’ he tells her. Nora watches the little exchange, then looks at the arch. The damp corner is still visible on the paper; the bottle is now held by Mina."
       "Salim lent his bottle to Mina."
       :after #("ledge-drawing")
       :reveal #(#(bottle.id mina.id))
       :pattern "lend the bottle through ?thing")

      (Beat "lend-end" "lend-end" mina.id
       "Mina holds the bottle against her side and points at the drawing with her free hand. ‘The arch is a door,’ she tells Nora. Nora says she can see a bridge as well. Salim smiles at both answers. Mina leaves the paper on the dry ledge rather than pressing its damp corner flat, and asks Nora which way she would walk through the picture."
       "Mina kept the lent bottle while the drawing stayed on the ledge."
       :after #("lend-bottle")
       :pattern "view the ledge picture with ?thing")

      (Beat "shade-talk" "shade-talk" nora.id
       "Nora looks at the narrow shade across the path. ‘I nearly said the shade made that mark,’ she admits. ‘Then I looked again. Shade can make a colour seem darker, but that doesn't tell us whether the paper is wet.’ She shifts her head to see the board in better light. ‘I'd rather have something we can touch than just a quick look.’"
       "Nora explained why shade alone would not settle the question."
       :after #("catch-corner")
       :pattern "ask ?thing about the shade")

      (Beat "bottle-talk" "bottle-talk" salim.id
       "Salim describes his bottle: small, blue and plain, with a steel base. He usually keeps it on the shelf at home. ‘I brought it out for a drink later,’ he says. ‘If Mina wants to hold it, she can ask me.’ He rubs a finger over the round edge of the top, then turns his attention back to the work in front of them."
       "Salim described his bottle and his willingness to be asked."
       :after #("catch-corner")
       :pattern "ask ?thing about his bottle")

      (Beat "picture-talk" "picture-talk" mina.id
       "Mina explains that she drew the arch with a blue line and left a little white space underneath. ‘That's where you go in,’ she says. She had wanted to show it outdoors, where Nora could see it in the daylight. She does not mind if Nora sees another shape in it. She does mind the dark wet mark that reached the edge of her paper."
       "Mina explained the blue arch in her drawing."
       :after #("catch-corner")
       :pattern "ask ?thing about her picture")

      (Beat "fold-corner" "fold-corner" mina.id
       "Mina finds a tiny dry corner at the top of the picture and asks you to fold it back. You make a small crease where she points. ‘That can be the sun,’ she says, and smiles when Nora has to lean in to find it. The fold is at the dry end, away from the wet mark. Mina wants the blue arch left as it is."
       "You folded a small dry corner at Mina's request."
       :after #("trace-water")
       :pattern "fold a sun with ?thing")

      (Beat "wind-talk" "wind-talk" nora.id
       "Nora remembers watching the dry end of the strip lift. ‘The breeze was real,’ she says. ‘It just didn't make that end wet.’ She taps one finger against her palm. ‘We might have had two things happening at once: air lifting the paper and water changing its edge.’ Mina likes having two answers, as long as she can still show Nora the drawing."
       "Nora distinguished the earlier flutter from the wet mark."
       :after #("compare-ends")
       :pattern "ask ?thing about the breeze")

      (Beat "cup-sound" "cup-sound" nora.id
       "Nora taps the little cup with a fingernail. It gives a thin, clear sound, quite different from the soft rustle the paper made. ‘That's what I heard when I came over,’ she says. She remembers the sound, not a view of the water being spilled. Salim thanks her for saying which part she noticed. Mina taps her own finger against her boot in answer."
       "Nora described the cup sound she heard on arriving."
       :after #("trace-water")
       :pattern "hear the cup with ?thing"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {salim.id street.id mina.id street.id nora.id street.id}
    :props {bottle.id salim.id
            board street.id tray street.id ledge street.id cup street.id
            drawing board strip tray}
    :local {board (Entity "feature" "the work board" #("board")
                         "A small work board with a dark wet patch on one side.")
            tray (Entity "feature" "the dry tray" #("tray")
                        "A broad dry tray with room for a drawing and a small bottle.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                         "A low, dry ledge beside the public path.")
            drawing (Entity "feature" "Mina's drawing" #("drawing" "picture")
                           "Mina's drawing has a blue arch and white space beneath it.")
            strip (Entity "feature" "the paper strip" #("strip")
                         "A narrow strip of spare paper with two ends.")
            cup (Entity "feature" "the little cup" #("cup")
                        "A little cup beside the work board.")}
    :details {street.id "A paved public street joins Miller Row. A work board and two dry places stand beside the path."
              road.id "Miller Row joins Alder Close."
              bottle.id "Salim's small bottle is matte blue, with a steel base and a round edge."}
    :aliases {salim.id #("salim") mina.id #("mina") nora.id #("nora")
              bottle.id #("bottle")}
    :fixtures [bottle.id board tray ledge drawing strip cup]
    :open-holders {board "on" tray "on" ledge "on"}
    :answers {"where is salims bottle" bottle-place
              "where is the drawing" drawing-place
              "where is the test strip" strip-place
              "what did the test show" test-result
              "what is the plan" plan-state
              "where did the water come from" water-source
              "who owns the bottle" bottle-owner}
    :village v))

(setv common
  #("press the edge with mina"
    "find a test with nora"
    "hear the first guess from salim"
    "touch the patch with strip"
    "compare the ends with nora"
    "trace the water with salim"
    "make a dry plan with mina"))

(setv walkthroughs
  {"tray-end"
   (+ common #("choose the tray plan with salim"
               "set the bottle on the tray with salim"
               "slide the picture beside drawing"
               "view the tray picture with mina"))
   "lend-end"
   (+ common #("choose the ledge plan with salim"
               "carry the picture to drawing"
               "lend the bottle through salim"
               "view the ledge picture with mina"))})

(setv optional-common
  #("press the edge with mina"
    "ask nora about the shade"
    "ask salim about his bottle"
    "ask mina about her picture"
    "find a test with nora"
    "hear the first guess from salim"
    "touch the patch with strip"
    "compare the ends with nora"
    "ask nora about the breeze"
    "trace the water with salim"
    "fold a sun with mina"
    "hear the cup with nora"
    "go to miller row"
    "go to alder close"
    "make a dry plan with mina"))

(setv optional-walkthroughs
  {"tray-end"
   (+ optional-common #("choose the tray plan with salim"
                        "set the bottle on the tray with salim"
                        "slide the picture beside drawing"
                        "view the tray picture with mina"))
   "lend-end"
   (+ optional-common #("choose the ledge plan with salim"
                        "carry the picture to drawing"
                        "lend the bottle through salim"
                        "view the ledge picture with mina"))})
