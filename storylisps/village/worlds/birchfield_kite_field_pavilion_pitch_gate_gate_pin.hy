"Two memories and a folded drawing at Pitch Gate."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pin (v.fact "kite-field-pavilion-pitch-gate-gate-pin")
      pavilion (v.fact "kite-field-pavilion")
      gate (v.fact "kite-field-pavilion-pitch-gate")
      rise (v.fact "kite-rise")
      walk (v.fact "birch-walk")
      danny (v.fact "danny-bell")
      mae (v.fact "mae-cole")
      edna (v.fact "edna-marsh")
      shelf "pitch-memory-shelf"
      counter "pitch-memory-counter"
      tray "pitch-memory-tray"
      paper "pitch-memory-paper")

(assert (= (pin.attribute "base") "steel"))
(assert (and (= (pin.one "owner") pavilion.id)
             (= (pin.one "kept-at") gate.id)
             (pin.allowed? "shift" danny.id)))
(assert (= (get gate.fields "setting") "outside"))
(assert (in walk.id (rise.targets "joins")))
(assert (and (= (get danny.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (= (get edna.fields "pronouns") "she")))

(setv entry-room rise.id
      anchor-facts #("kite-field-pavilion-pitch-gate-gate-pin"
                     "kite-field-pavilion" "kite-field-pavilion-pitch-gate"
                     "kite-rise" "birch-walk" "danny-bell" "mae-cole"
                     "edna-marsh"))

(defn pin-place [w]
  (setv place (.get w.positions pin.id))
  (cond
    (= place shelf) "The pin is on the high keeper's shelf, out of ordinary view."
    (= place counter) "The pin is on the public counter at Pitch Gate."
    (= place tray) "The pin is on the small tray at Pitch Gate."
    True (at-item w pin.id)))

(defn paper-place [w]
  (at-item w paper))

(defn paper-evidence [w]
  (cond
    (in "read-drawing" w.story)
      "Mae's drawing showed an oval on a counter. She made it after the afternoon; it shows what she drew, not where the pin must have been."
    (in "open-drawing" w.story)
      "Mae's drawing is open on the counter. You have not made a close study of the mark yet."
    True "Mae has a folded drawing. You have not made a close study of it."))

(defn memories [w]
  "Mae remembers the pin on the high shelf. Danny remembers it on the counter. Neither says the other is making it up.")

(defn edna-news [w]
  (cond
    (in "tell-memories" w.story)
      "You told Edna that Mae and Danny remember different places for the pin."
    (in "tell-drawing" w.story)
      "You told Edna that Mae's later drawing shows an oval on the counter."
    (in "choose-memories" w.story)
      "You chose to tell Edna about the different memories, but have not told her yet."
    (in "choose-drawing" w.story)
      "You chose to tell Edna about the drawing, but have not told her yet."
    True "You have not chosen what to tell Edna."))

(setv story-type
  (connected-story
    "The Oval in the Drawing"
    rise.id
    "Mae stops so suddenly on Kite Rise that Danny nearly walks past her. ‘The pin was on the shelf,’ she says. Danny shakes his head: he remembers it on the counter. Edna, waiting on Birch Walk, wants to make a picture of that afternoon. Mae has a folded drawing, and Danny can shift the pavilion's pin. They ask you to help decide what Edna should hear first."
    "Find what the drawing can show, then choose what to tell Edna."
    {"drawing-end" #("drawing-first" "Edna begins with the drawing; the pin is back on its shelf.")
     "memories-end" #("memories-first" "Edna begins with the two memories; the pin rests on the tray.")}
    #(
      (Beat "ask-mae" "hear-mae" mae.id
        "Mae holds a folded piece of paper close to her coat. ‘I remember Danny reaching up,’ she says. ‘The pin was on that high shelf, and I thought he would drop it.’ She gives a quick smile. ‘He didn't. But he says he was reaching across the counter, not up at all.’"
        "Mae remembers the pin on the shelf."
        :pattern "ask ?thing about her memory")

      (Beat "ask-danny" "hear-danny" danny.id
        "Danny looks at the counter outside Pitch Gate. ‘I remember the pin here,’ he says quietly. ‘Mae called out just as I reached for it.’ He rubs his thumb against a finger. ‘I remember the sound of her voice better than the reach. I don't want Edna to draw a thing just because I said it first.’"
        "Danny remembers the pin on the counter."
        :after #("ask-mae") :pattern "ask ?thing about his memory")

      (Beat "compare" "compare-accounts" mae.id
        "Mae unfolds one corner of her paper, then presses it shut again. ‘I drew it after we got home,’ she says. ‘Perhaps that will help.’ Danny asks to see the pin beside the drawing. Its oval shape might explain a mark, though neither a shape nor a drawing can put a hand back in an afternoon."
        "Mae offers a later drawing for comparison."
        :after #("ask-danny") :pattern "compare the memories with ?thing")

      (Beat "move-pin" "bring-pin" danny.id
        "Danny reaches behind the cover of the high keeper's shelf. He brings out the small steel pin and sets it on the public counter. It makes a light sound against the surface. ‘There,’ he says. ‘It's plain on both sides.’ Mae leans near, keeping her folded paper in her hand for the moment."
        "Danny moved the pin from the shelf to the counter."
        :after #("compare") :reveal #(#(pin.id counter))
        :pattern "ask ?thing to bring out the pin")

      (Beat "open-drawing" "open-drawing" mae.id
        "Mae opens her paper on the counter beside the pin. A breeze lifts one corner; Danny holds that edge down with a finger. ‘Just a moment,’ Mae says. ‘I don't want it blowing away.’ The drawing is small and a little crooked. There is an oval near a line that looks like a counter."
        "Mae opened her drawing beside the pin."
        :after #("move-pin") :reveal #(#(paper counter))
        :pattern "ask ?thing to open the drawing")

      (Beat "read-drawing" "study-drawing" paper
        "The oval is drawn above a long flat line. Under it Mae wrote ‘counter’ in small letters. The pin beside the paper has the same general shape, but no mark says where it was that afternoon. Mae watches you read. ‘I drew the oval later,’ she says. ‘I thought I remembered it clearly then.’"
        "The later drawing shows an oval above a counter."
        :after #("open-drawing") :pattern "study the mark on ?thing")

      (Beat "fold-drawing" "fold-drawing" mae.id
        "A breath of air with more force lifts the paper against Danny's finger. Mae catches it, folds it and holds it against her coat again. The drawing is no longer open on the counter. ‘You saw it,’ she says. ‘Please don't tell Edna the drawing proves Danny right. I still remember him reaching up.’"
        "Mae folded the drawing and holds it."
        :after #("read-drawing") :reveal #(#(paper mae.id))
        :pattern "ask ?thing to fold the drawing")

      (Beat "discuss-news" "weigh-news" mae.id
        "Edna is waiting on Birch Walk with room for a picture. Mae wants her drawing mentioned, even though it does not match Mae's spoken memory. Danny wants Edna to hear that they disagree. ‘Either would be true,’ Mae says. ‘Which should she hear first?’ Danny waits beside the pin for your answer."
        "Mae and Danny offer two true things to tell Edna."
        :after #("fold-drawing") :pattern "weigh the news with ?thing")

      (Beat "choose-drawing" "choose-drawing" mae.id
        "You choose to tell Edna about the drawing first. Mae nods, though she keeps the paper folded. Danny offers to return the pin to its shelf before you go; the drawing does not need it beside it now. The pin is still on the counter. Mae asks you to make clear that she drew the oval later."
        "You chose the drawing as the first thing to share."
        :after #("discuss-news") :group "first-news"
        :pattern "choose the drawing with ?thing")

      (Beat "shelve-pin" "shelve-pin" danny.id
        "Danny lifts the pin from the counter and reaches up to the high shelf. He sets it behind the cover, where it is no longer in ordinary view. ‘I can remember this reach,’ he says, with a small smile. ‘It's the one I just made.’ Mae keeps the folded drawing; you can now go to Edna."
        "Danny returned the pin to its shelf."
        :after #("choose-drawing") :reveal #(#(pin.id shelf))
        :pattern "ask ?thing to return the pin")

      (Beat "tell-drawing" "tell-drawing" edna.id
        "On Birch Walk, you tell Edna that Mae's later drawing shows an oval above a line marked ‘counter’. You also tell her that Mae drew it after the afternoon, not while she watched Danny. Edna holds out her hands as if measuring the little picture. ‘A drawing of a memory,’ she says. ‘I can begin there.’"
        "Edna heard what Mae's later drawing shows."
        :after #("shelve-pin") :pattern "tell ?thing about the drawing")

      (Beat "drawing-end" "finish-drawing" edna.id
        "Edna traces an oval in the air, then lets her hand fall. ‘I'll leave room around it,’ she says. ‘Mae may want to tell me about the reach as well.’ You can still picture the open sheet, although Mae has folded it and stayed on Kite Rise. Danny has put the pin back on its shelf."
        "Edna will begin her picture with Mae's drawing."
        :after #("tell-drawing") :pattern "finish the drawing account with ?thing")

      (Beat "choose-memories" "choose-memories" mae.id
        "You choose to tell Edna about the two memories first. Mae gives a little laugh. ‘Then she'll have two places to draw.’ Danny offers to move the pin onto the small tray while they wait for you. The pin is still on the counter; he has not touched it since setting it there."
        "You chose the different memories as the first thing to share."
        :after #("discuss-news") :group "first-news"
        :pattern "choose the memories with ?thing")

      (Beat "tray-pin" "tray-pin" danny.id
        "Danny picks up the pin and lays it on the small tray beside the counter. Its dull surface catches little light. ‘I'll keep it here while we wait,’ he says. Mae points toward Birch Walk. ‘Tell Edna I remember the shelf, even if my drawing says counter. I want her to know both things can be mine.’"
        "Danny moved the pin from the counter to the tray."
        :after #("choose-memories") :reveal #(#(pin.id tray))
        :pattern "ask ?thing to set the pin on the tray")

      (Beat "tell-memories" "tell-memories" edna.id
        "You find Edna on Birch Walk and tell her that Mae remembers a reach up to the shelf, while Danny remembers a reach across the counter. Edna lifts one hand, then moves it sideways. ‘Those are quite different,’ she says. ‘I'll ask them both before I settle on a picture.’ She repeats the two movements slowly."
        "Edna heard the two different memories."
        :after #("tray-pin") :pattern "tell ?thing about the memories")

      (Beat "memories-end" "finish-memories" edna.id
        "Edna holds one hand high and the other level. ‘I could leave both in the picture for now,’ she says. ‘Then they can tell me what I missed.’ She smiles at the space between her hands. Back on Kite Rise, Danny has left the pin visible on the tray while he and Mae wait."
        "Edna will begin her picture with both memories."
        :after #("tell-memories") :pattern "finish the memory account with ?thing")

      (Beat "mae-detail" "recall-mae" mae.id
        "Mae turns her head toward the high shelf. ‘I can still see his arm going up in my mind,’ she says. ‘But I drew the counter after that afternoon, and I don't know why. Perhaps I saw something I didn't notice at the time. Perhaps I simply drew it wrong. I want Edna to ask me.’"
        "Mae described the uncertainty in her memory and drawing."
        :after #("compare") :pattern "ask ?thing about the reach")

      (Beat "pin-detail" "describe-pin" danny.id
        "Danny describes the pin without trying to make it settle the argument. ‘Steel, small, and oval,’ he says. ‘The sides are plain. Mae's oval could be this pin, but there isn't a name on it in her drawing.’ He smiles at Mae. ‘I wish remembering were as easy as finding the right shape.’"
        "Danny compared the shape of the pin with the drawing."
        :after #("compare") :pattern "ask ?thing about the shape")
     )
    :rooms [rise.id walk.id]
    :cast {mae.id rise.id danny.id rise.id edna.id walk.id}
    :props {pin.id shelf shelf rise.id counter rise.id tray rise.id paper mae.id}
    :local {shelf (Entity "feature" "the high shelf" #("shelf")
                   "A high keeper's shelf at Pitch Gate, behind a cover.")
            counter (Entity "feature" "the public counter" #("counter")
                     "A counter outside Pitch Gate, within reach of visitors.")
            tray (Entity "feature" "the small tray" #("tray")
                  "A small tray beside the public counter.")
            paper (Entity "feature" "Mae's drawing" #("drawing" "paper")
                   "A small piece of paper with Mae's drawing on it.")}
    :fixtures [pin.id shelf counter tray paper]
    :open-holders {counter "on" tray "on"}
    :aliases {mae.id #("mae") danny.id #("danny") edna.id #("edna")
              pin.id #("pin" "gate pin")}
    :answers {"where is the pin" pin-place
              "where is the drawing" paper-place
              "what did the drawing show" paper-evidence
              "what do mae and danny remember" memories
              "what will edna hear" edna-news}
    :village v))

(setv common-start #("ask mae about her memory"
                     "ask danny about his memory"
                     "compare the memories with mae")
      common-evidence #("ask danny to bring out the pin"
                        "ask mae to open the drawing"
                        "study the mark on drawing"
                        "ask mae to fold the drawing"
                        "weigh the news with mae")
      common (+ common-start common-evidence)
      drawing-route #("choose the drawing with mae"
                      "ask danny to return the pin"
                      "go to birch walk"
                      "tell edna about the drawing"
                      "finish the drawing account with edna")
      memories-route #("choose the memories with mae"
                       "ask danny to set the pin on the tray"
                       "go to birch walk"
                       "tell edna about the memories"
                       "finish the memory account with edna")
      walkthroughs {"drawing-end" (+ common drawing-route)
                    "memories-end" (+ common memories-route)}
      optional-walkthroughs
        {"drawing-end" (+ common-start
                          #("ask mae about the reach" "ask danny about the shape")
                          common-evidence drawing-route)
         "memories-end" (+ common-start
                           #("ask mae about the reach" "ask danny about the shape")
                           common-evidence memories-route)})
