"An experiment with a thread on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-29-birch-walk-doormat")
      home (v.fact "birchfield-29-birch-walk")
      road (v.fact "birch-walk")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim"))

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" tess.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in noel.id (tess.targets "neighbor"))))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("birchfield-29-birch-walk-doormat"
                     "birchfield-29-birch-walk"
                     "birch-walk" "tess-lark" "noel-kim")
      tray "thread-test-tray"
      sample "thread-test-sample"
      thread "thread-test-thread"
      card "thread-test-card")

(defn thread-place [w] (at-item w thread))
(defn card-place [w] (at-item w card))
(defn mat-place [w] (at-item w mat.id))

(defn prediction [w]
  (cond
    (in "breath" w.story)
    "Noel guessed that a breath would send the thread off. The card moved instead; the thread stayed on the coir."
    (in "predict" w.story)
    "Noel thinks a breath will send the thread off. Tess thinks it will stay caught."
    True
    "Neither neighbor has given a prediction for the breath yet."))

(defn test-choice [w]
  (cond
    (in "slide-end" w.story) "The card test is finished; the thread rests on the card."
    (in "tap-end" w.story) "The tapping test is finished; the thread rests in the tray."
    (in "slide-thread" w.story) "You slid the card under the thread. The thread is on the card."
    (in "tap-thread" w.story) "You tapped the sample. The thread fell into the tray."
    (in "choose-slide" w.story) "You chose the card test. The thread has not been moved by that choice."
    (in "choose-tap" w.story) "You chose the tapping test. The thread has not been moved by that choice."
    (in "options" w.story) "Tess and Noel have offered a tap or a card slide. You have not chosen."
    True "No test for getting the thread off has been chosen."))

(defn breath-result [w]
  (cond
    (in "recover-card" w.story)
    "The breath sent the card onto the pavement and left the thread on the sample. You have since returned the card to the tray."
    (in "breath" w.story)
    "The breath sent the card onto the pavement and left the thread on the sample."
    True "The breath has not been tried."))

(defn card-mark [w]
  (if (in "mark-card" w.story)
    "Noel drew two small arrows on the card, one for each proposed way to move the thread."
    "Noel has not drawn the two arrows on the card."))

(setv story-type
  (connected-story
    "Tess and Noel's Stubborn Thread"
    road.id
    "‘It stayed!’ Tess is halfway through a small test on Birch Walk. She has just tipped a coir sample over a tray, but a blue thread has not fallen off. Noel leans close, ready with another idea. Tess sets the sample back on the tray. A small card lies beside it. Her doormat is at home; the sample is a separate piece."
    "Predict what a breath will do, then choose a way to get the thread off the sample."
    {"tap-end" #("thread-in-tray" "The blue thread rests in the tray beside the sample.")
     "slide-end" #("thread-on-card" "The blue thread rests on the small card.")}

    #((Beat "notice" "notice-thread" tess.id
       "Tess points to the blue thread. It lies across the brown fibers, with one end caught between them. ‘I tipped the sample, and it stayed there,’ she says in her low voice. Noel bends until his gray hair nearly touches the tray. ‘That tiny thing?’ He looks at you. ‘I'd have thought it would fall before she got halfway over.’"
       "Tess showed you the thread that stayed on the sample."
       :pattern "notice the thread with ?thing")

      (Beat "predict" "predict-breath" noel.id
       "Noel draws a breath, then stops. ‘Let's say what we think first. I think a little breath will send it straight into the tray.’ Tess smiles. ‘I think the fibers have it. It won't go just because you blow.’ She asks you to try the breath so both of them can watch the same thing. The card is still beside the sample."
       "Noel predicted that a breath would move the thread; Tess predicted it would stay."
       :after #("notice") :pattern "predict the breath with ?thing")

      (Beat "breath" "blow-sample" sample
       "You blow across the coir. The card flutters over the lip of the tray and lands on the pavement. The blue thread stays caught where it was. Noel blinks, then laughs. ‘I watched the thread so hard I forgot the card. I was wrong about what would move.’ Tess crouches for a closer look, keeping her hands clear of both pieces."
       "The breath moved the card to the pavement but left the thread on the sample."
       :after #("predict") :reveal #(#(card road.id))
       :pattern "blow across ?thing")

      (Beat "recover-card" "recover-card" card
       "You pick up the little card from the pavement and lay it back beside the sample in the tray. A corner has bent, but the card is still flat enough to slide. Noel follows its edge with his finger without touching the thread. ‘I thought the thread was the loose thing,’ he says. ‘The card was easier for the air to catch.’"
       "You returned the card from the pavement to the tray."
       :after #("breath") :reveal #(#(card tray))
       :pattern "return ?thing to the tray")

      (Beat "inspect-sample" "study-fibers" sample
       "You lean over the sample with Tess. The blue thread crosses several rough strands; a short end dips out of sight between two of them. Tess points beside it, not at it. ‘There. It isn't tied, but it isn't lying on a smooth board either.’ Noel changes his view and nods. ‘I couldn't see that end from where I was.’"
       "You and the neighbors saw one end of the thread between the fibers."
       :after #("recover-card") :pattern "study the fibers of ?thing")

      (Beat "options" "weigh-options" noel.id
       "‘We could tap the sample and catch the thread in the tray,’ Noel says. Tess holds up the card's bent corner. ‘Or slide this under the thread and lift it onto the card. I'd like to see whether we can get it off without shaking the whole piece.’ Noel wants a quick result. Both look to you to choose the test."
       "Noel proposed tapping; Tess proposed sliding the card under the thread."
       :after #("inspect-sample") :pattern "weigh the tests with ?thing")

      (Beat "choose-tap" "choose-tapping" noel.id
       "‘A tap,’ you say. Noel gives a quick nod and points to the open part of the tray. ‘That's where I expect it to land. Not on my boot this time, I hope.’ Tess steadies the tray with a fingertip. The choice itself has not moved the sample or the thread. You can now give the sample a light tap."
       "You chose tapping; the thread remains on the sample."
       :after #("options") :group "thread-test-choice"
       :pattern "choose tapping with ?thing")

      (Beat "tap-thread" "tap-sample" sample
       "You tap the edge of the coir sample. It gives a dry, soft sound against the tray. The blue thread jumps free and falls into the open part of the tray, just where Noel pointed. He bends to see it against the pale surface. Tess lifts her finger from the tray. ‘Well, that was enough of a shake,’ she says."
       "Your tap freed the thread into the tray."
       :after #("choose-tap") :reveal #(#(thread tray))
       :pattern "tap ?thing lightly")

      (Beat "tap-trace" "trace-tap" noel.id
       "Noel points from the sample to the blue line in the tray. ‘I saw it jump before it fell. The breath didn't do that.’ He keeps his hands back so you can see the space around the thread. Tess asks whether he expected it to land there. ‘Yes,’ he says, ‘but after the card flew off, I wanted to see it happen.’"
       "Noel saw the thread jump from the sample into the tray."
       :after #("tap-thread") :pattern "trace the tap with ?thing")

      (Beat "tap-end" "finish-tapping" tess.id
       "Tess looks at the thread in the tray and smiles at Noel. ‘You got your quick result.’ He smiles back. ‘And this time the thing I named actually moved.’ She leaves the sample beside the thread so both remain in view. The card rests nearby. Tess says she can lift the thread out later when she wants it for her work."
       "The tapping test ended with the thread in the tray."
       :after #("tap-trace") :pattern "finish the tapping test with ?thing")

      (Beat "choose-slide" "choose-sliding" tess.id
       "‘Let's try the card,’ you say. Tess turns the bent corner toward you. ‘Use this edge. I want to see if it can get under the thread without a tap.’ Noel moves to the other side for a view of the end between the fibers. The card and thread have not moved just because you chose. The next move is yours."
       "You chose the card test; the thread remains on the sample."
       :after #("options") :group "thread-test-choice"
       :pattern "choose sliding with ?thing")

      (Beat "slide-thread" "slide-card" card
       "You ease the card's edge under the blue thread. For a moment the caught end holds; then it comes up over a strand and settles on the card. You leave the card in the tray, clear of the sample. ‘There!’ Tess says. Noel comes around to your side. He can see a thin blue line against the card, not against the coir."
       "You lifted the thread from the sample onto the card."
       :after #("choose-slide") :reveal #(#(thread card))
       :pattern "slide ?thing under the thread")

      (Beat "slide-trace" "trace-slide" noel.id
       "Noel follows the path with one finger in the air. ‘The edge went under first. Then that little end came free.’ Tess nods. ‘I thought the card might bend before it reached far enough.’ Noel gives the corner a close look without touching it. The card held its shape for the slide, and the thread is visible on its face."
       "Noel saw the caught end come free onto the card."
       :after #("slide-thread") :pattern "trace the slide with ?thing")

      (Beat "slide-end" "finish-sliding" tess.id
       "Tess looks at the blue thread on the card. ‘I can see both ends now,’ she says. She leaves it there and lets Noel have another look. ‘That took a little longer than a tap,’ he says, ‘but I didn't expect the bent corner to reach under it at all.’ The sample lies beside the card in the tray."
       "The card test ended with the thread on the card."
       :after #("slide-trace") :pattern "finish the card test with ?thing")

      (Beat "mat-story" "hear-mat-story" tess.id
       "Tess points toward her home. ‘I wiped my boots on my doormat earlier. It's brown coir, with a gray edge. It gave me the idea to look at this other piece of coir when I found the thread.’ She brushes a curl back. ‘The mat stayed where it belongs. This sample is not a piece cut from it.’"
       "Tess explained how her doormat gave her the idea."
       :after #("notice") :pattern "ask ?thing about the mat")

      (Beat "coir-story" "hear-coir-story" tess.id
       "‘Coir has those rough fibers,’ Tess says. ‘I brought this little sample out to look at them in the light. I didn't expect a thread to stay when I tipped it.’ She holds her fingers apart to show how small the sample is. ‘It's useful to see one end caught, not just say that the surface feels rough.’"
       "Tess explained why she brought the separate coir sample."
       :after #("notice") :pattern "ask ?thing about the coir")

      (Beat "wrong-guess" "hear-wrong-guess" noel.id
       "Noel gives a quiet laugh. ‘I was certain the breath would be enough. I didn't even think about the card until it went over the edge.’ He holds his hands apart, showing the way it fluttered. ‘I saw the thread stay on the sample at that moment. I can't turn that one look into a guess about every thread.’"
       "Noel described his mistaken prediction and what he saw."
       :after #("breath") :pattern "ask ?thing about the wrong guess")

      (Beat "edge-story" "hear-edge-story" tess.id
       "Tess runs a finger through the air to show what she noticed when you looked at the sample together. ‘The blue end dipped between two strands. From the other side it looked like one straight line.’ She tilts her head. ‘That little change of view mattered. I could have missed the end if I'd only looked from where Noel stood.’"
       "Tess described the caught end as it was visible during the close look."
       :after #("inspect-sample") :pattern "ask ?thing about the caught end")

      (Beat "mark-card" "mark-card" noel.id
       "Noel takes a pencil from his pocket and draws two small arrows near one corner of the card. ‘One for a tap, one for the slide,’ he says. The arrows do not name a winner; they are just a way to remember the two ideas. He puts the pencil away and leaves the card where it was."
       "Noel drew two arrows on the card."
       :after #("options") :pattern "mark the card with ?thing")

      (Beat "tess-wish" "hear-tess-wish" tess.id
       "‘I work with thread all the time,’ Tess says, ‘but I usually want it to stay where I put it. Today I wanted to see how to get this bit free.’ She smiles at the small tray. ‘A card edge can be handy when fingers are too big for a little end. A tap might be quicker, though.’"
       "Tess explained why the small thread interested her."
       :after #("options") :pattern "ask ?thing what she wants")

      (Beat "noel-wish" "hear-noel-wish" noel.id
       "‘I like a result I can point to,’ Noel says. ‘If the thread lands on a plain surface, I can see where it went instead of looking for it among the strands.’ He makes a small square with his hands. ‘I was in a hurry to get it off, but seeing the card fly away made me slow down.’"
       "Noel wanted the thread on a surface where he could see it."
       :after #("options") :pattern "ask ?thing what he wants"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tess.id road.id noel.id road.id}
    :props {mat.id home.id tray road.id sample tray thread sample card tray}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                   "A pale, shallow tray with a low lip.")
            sample (Entity "feature" "the coir sample" #("sample" "coir sample")
                     "A small separate piece of brown coir.")
            thread (Entity "feature" "the blue thread" #("thread" "blue thread")
                     "A short piece of blue thread.")
            card (Entity "feature" "the small card" #("card" "small card")
                   "A small square of pale card.")}
    :fixtures [mat.id tray sample thread card]
    :open-holders {tray "in" sample "on" card "on"}
    :aliases {tess.id #("tess") noel.id #("noel") mat.id #("doormat" "mat")}
    :answers {"where is the thread" thread-place
              "where is the card" card-place
              "where is the doormat" mat-place
              "what did they predict" prediction
              "what happened to the card" breath-result
              "which test did i choose" test-choice
              "what is on the card" card-mark}
    :village v))

(setv q "where is the thread?"
      common #("notice the thread with tess"
               "predict the breath with noel"
               q "blow across sample" q
               "return card to the tray" q
               "study the fibers of sample"
               "weigh the tests with noel" q)
      tap-route #("choose tapping with noel" q
                  "tap sample lightly" q
                  "trace the tap with noel"
                  "finish the tapping test with tess")
      slide-route #("choose sliding with tess" q
                    "slide card under the thread" q
                    "trace the slide with noel"
                    "finish the card test with tess")
      longer #("ask tess about the mat"
               "ask tess about the coir"
               "ask noel about the wrong guess"
               "ask tess about the caught end"
               "ask tess what she wants"
               "ask noel what he wants"
               q "mark the card with noel" q))

(setv walkthroughs
  {"tap-end" (+ common tap-route)
   "slide-end" (+ common slide-route)})

(setv optional-walkthroughs
  {"tap-end" (+ common longer tap-route)
   "slide-end" (+ common longer slide-route)})
