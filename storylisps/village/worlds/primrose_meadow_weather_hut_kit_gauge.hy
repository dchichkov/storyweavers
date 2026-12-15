"A paper strip gives Will and Tari a surprising count outside the weather hut."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gauge (v.fact "meadow-weather-hut-kit-gauge")
      hut (v.fact "meadow-weather-hut")
      road (v.fact "primrose-road")
      step (v.fact "meadow-weather-hut-reading-step")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      board "weather-count-board"
      strip "weather-count-strip"
      line "weather-count-line"
      stand "weather-count-stand"
      tray "weather-count-tray"
      clip "weather-count-clip"
      stone "weather-count-stone")

(assert (and (= (gauge.one "owner") hut.id)
             (gauge.allowed? "shift" will.id)
             (gauge.allowed? "lend" will.id)))
(assert (and (= (gauge.attribute "base") "steel")
             (= (gauge.attribute "form") "dial")))
(assert (and (= (get step.fields "access") "public")
             (= (get step.fields "setting") "outside")
             (= (step.one "street") road.id)))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (in tari.id (will.targets "housemate"))))
(assert (and (= (road.attribute "access") "open")
             (= (get hut.fields "access") "staff")
             (= (hut.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("meadow-weather-hut-kit-gauge"
                     "meadow-weather-hut"
                     "primrose-road"
                     "meadow-weather-hut-reading-step"
                     "will-day"
                     "tari-day"))

(defn gauge-place [w]
  (at-item w gauge.id))

(defn strip-place [w]
  (at-item w strip))

(defn count-state [w]
  (cond
    (in "repeat-count" w.story)
    "Tari counted the starting edge and the far edge as two widths. The two edges belong to one width."
    (in "line-up" w.story)
    "The strip and the gauge are lined up. Tari hasn't shown you his count yet."
    True
    "Tari said the strip was two gauge widths wide. He hasn't shown you how he counted."))

(defn test-state [w]
  (cond
    (in "mark-edge" w.story)
    "The pencil line marks the far edge of one gauge width on the strip."
    (in "test-span" w.story)
    "You have compared the two edges with one width of the gauge; the pencil line isn't there yet."
    True
    "You haven't compared the whole width yet."))

(defn making-state [w]
  (cond
    (in "brace-tent" w.story)
    "The paper is folded into a tent, with a clip holding a fold."
    (in "fold-tent" w.story)
    "The paper is folded into a tent on the stand. Its loose fold has no clip yet."
    (in "weight-flat" w.story)
    "The paper is flat on the tray, with a stone on one corner."
    (in "slide-flat" w.story)
    "The paper is flat on the tray. The stone isn't on it yet."
    (in "choose-tent" w.story)
    "You chose a paper tent. The paper hasn't been folded for it yet."
    (in "choose-flat" w.story)
    "You chose a flat paper strip. It hasn't been moved to the tray yet."
    True
    "No paper display has been chosen yet."))

(defn will-plan [w]
  (cond
    (in "set-out" w.story)
    "Will brought the hut's gauge out and set it on the board. He plans to return it to its hook."
    True
    "Will has the hut's gauge. He wants to find out how Tari got the odd count."))

(setv story-type
  (connected-story
    "Tari Counts Both Edges"
    road.id
    "‘Two widths,’ Tari says, holding up a short paper strip. Will puts a hand beside it and laughs. ‘Then my hand has grown twice as wide since breakfast.’ Outside the Meadow Weather Hut, Tari and Will look from the strip to the gauge Will has brought out. Tari wants to show his count. Will wants to know what went wrong."
    "Copy Tari's count, test one width, and make a display that shows the difference."
    {"tent-end" #("paper-tent" "The little paper tent stands outside, its line visible.")
     "flat-end" #("flat-strip" "The marked strip lies flat on the tray, held by a stone.")}
    #(
      (Beat "hear-count" "hear-count" tari.id
        "Tari holds the paper between his fingers. ‘I counted the start and then the end. That makes two, doesn't it?’ His voice is bright, but he looks again at the short strip. Will holds the hut's gauge and gives Tari a questioning look. Tari wants you to try his count before either of them changes the paper."
        "Tari offered to show his count."
        :pattern "listen to the count with ?thing")

      (Beat "set-out" "set-out" will.id
        "Will sets the gauge on a small board beside the public Reading Step. Tari puts his strip beside it. The blue dial has a round edge and a steel base; the paper is pale against the wood. ‘There,’ Will says. ‘We can see both ends without anyone having to hold them in the air.’"
        "Will set out the gauge and Tari's strip."
        :after #("hear-count")
        :reveal #(#(gauge.id board) #(strip board))
        :pattern "set out the gauge with ?thing")

      (Beat "line-up" "line-up" tari.id
        "You help Tari line up one edge of the strip with one side of the gauge. He presses the paper flat with a fingertip while Will looks from above. The other edge reaches just as far as the other side of the gauge. ‘It looks like one,’ Tari says, ‘but wait until you hear how I counted.’"
        "The strip was lined up with the gauge."
        :after #("set-out")
        :pattern "line up the strip with ?thing")

      (Beat "repeat-count" "repeat-count" tari.id
        "Tari taps the starting edge. ‘One.’ He taps the far edge. ‘Two.’ You follow his taps and get his answer. Then Will puts a finger between Tari's two fingers. ‘That bit between them is the width. You counted its two ends, not two bits.’ Tari tries the taps again and lets out a short laugh."
        "Tari's count used the two ends of one width."
        :after #("line-up")
        :pattern "repeat the taps with ?thing")

      (Beat "test-span" "test-span" will.id
        "Will asks you to trace the width once, from the first edge to the other. You do, and Tari follows with his finger. There is only one crossing of the paper. Tari tries to add another without starting again, but his finger is already at the far edge. ‘Oh,’ he says. ‘That's where my second width went.’"
        "One crossing of the strip matched one gauge width."
        :after #("repeat-count")
        :pattern "trace one span with ?thing")

      (Beat "mark-edge" "mark-edge" tari.id
        "Tari offers you his pencil. You draw a small line at the far edge of the gauge's width, and he takes his pencil back. The line sits near the end of the strip, not halfway across it. Will bends to see it in the soft light. ‘One trip,’ he says, moving a finger toward the line."
        "A pencil line marked the end of one width."
        :after #("test-span")
        :reveal #(#(line strip))
        :pattern "mark the far edge with ?thing")

      (Beat "compare-ideas" "compare-ideas" will.id
        "Tari wants to keep the line where he can show it to someone else. Will points to a little stand and a flat tray. ‘A folded tent could stand up,’ he says. Tari turns the tray toward you. ‘Or leave it flat, with a stone on the corner.’ Both wait for you to choose what to make."
        "Will and Tari offered two ways to display the marked paper."
        :after #("mark-edge")
        :pattern "compare the displays with ?thing")

      (Beat "choose-tent" "choose-tent" tari.id
        "You choose the little paper tent. Tari smiles and holds two fingers apart like a roof. ‘It will stand up where the line can be seen,’ he says. Will finds the clip on the board, but leaves it there for now. The strip is still where Tari set it; choosing the tent has not folded it."
        "You chose a standing paper tent."
        :after #("compare-ideas")
        :group "display-choice"
        :pattern "choose the paper tent with ?thing")

      (Beat "fold-tent" "fold-tent" tari.id
        "You lift the strip from the board and fold it with Tari, leaving the pencil line on the outside. Together you set it on the small stand. It stands for a moment, then one side begins to open. Tari catches the edge with a fingertip. ‘A roof that wants to be a floor,’ he says."
        "You folded the strip and set it on the stand."
        :after #("choose-tent")
        :reveal #(#(strip stand))
        :pattern "fold the tent with ?thing")

      (Beat "brace-tent" "brace-tent" will.id
        "Will offers the small clip from the board. You fasten it over the loose fold, and Tari takes his finger away. The tent stays up; the pencil line still shows on its outside. A little breeze touches the paper without opening it. Will lets out the breath he was holding and gives the stand a pleased look."
        "The clip holds the fold of the tent."
        :after #("fold-tent")
        :reveal #(#(clip strip))
        :pattern "clip the fold with ?thing")

      (Beat "tent-end" "tent-end" tari.id
        "Tari crouches to see the line at the height of the stand. ‘One trip from this edge to that one,’ he says, tracing the air rather than touching the paper. Will reaches for the gauge to return it later, but leaves it on the board for now. Tari looks at the tent. ‘It has a better roof than my count.’"
        "The clipped tent stands with its line visible."
        :after #("brace-tent")
        :pattern "finish the tent with ?thing")

      (Beat "choose-flat" "choose-flat" tari.id
        "You choose the flat display. Tari holds out the tray for you to see. ‘Then nobody has to open a fold to follow the whole trip,’ he says. Will points to the small stone on the board. It could hold a corner in the breeze. The marked strip is still on the board, just as it was."
        "You chose a flat paper display."
        :after #("compare-ideas")
        :group "display-choice"
        :pattern "choose the flat display with ?thing")

      (Beat "slide-flat" "slide-flat" tari.id
        "You lift the marked strip from the board and lay it flat on the tray. Tari turns the tray so the line is easy to see from the road. The paper rises at one corner in the breeze. He holds it down for a moment and looks at the little stone Will pointed out."
        "You moved the strip to the flat tray."
        :after #("choose-flat")
        :reveal #(#(strip tray))
        :pattern "lay the strip on the tray with ?thing")

      (Beat "weight-flat" "weight-flat" will.id
        "Will passes you the small stone from the board. You set it on the corner Tari is holding, away from the pencil line. He lifts his hand, and the paper stays flat. The stone leaves the line and both edges visible. ‘Now I can show the whole trip,’ Tari says, following it with his eyes."
        "The stone holds one corner of the flat strip."
        :after #("slide-flat")
        :reveal #(#(stone strip))
        :pattern "weight the corner with ?thing")

      (Beat "flat-end" "flat-end" tari.id
        "Tari follows the strip from its first edge to the line, keeping his hands in his pockets. Will looks at the gauge on the board; he plans to return it to the hut when they are done outside. Tari looks at the stone. ‘If nothing else, that hasn't counted itself twice,’ he says quietly."
        "The marked strip remains flat under the stone."
        :after #("weight-flat")
        :pattern "finish the flat strip with ?thing")

      (Beat "gauge-detail" "gauge-detail" will.id
        "Will says the gauge belongs to the hut. He brought it outside himself and plans to put it back on its hook. ‘Today we used its width as our measure,’ he says. ‘We didn't need to read the dial for that.’ He holds his hands apart to show the distance between the two sides."
        "Will explained how they used the gauge's width."
        :after #("set-out")
        :pattern "ask ?thing about the gauge")

      (Beat "count-detail" "count-detail" tari.id
        "‘I was so pleased to get an answer quickly,’ Tari says, ‘that I didn't stop to ask what I'd counted.’ He taps two fingers in the air, as he did at the paper's edges. ‘Two taps are real. They just aren't two widths.’ He grins at Will, who makes a small bow."
        "Tari described the two taps he made."
        :after #("repeat-count")
        :pattern "ask ?thing about the taps")

      (Beat "span-detail" "span-detail" will.id
        "Will holds out one hand and asks you to follow the distance from one side to the other. ‘A start and a finish,’ he says. ‘Both belong to the same trip.’ He closes his hand and opens it again. ‘If I count my two sides as two hands, I still can't carry twice as much.’"
        "Will described a width between two edges."
        :after #("test-span")
        :pattern "ask ?thing about one span")

      (Beat "line-detail" "line-detail" tari.id
        "Tari rolls his pencil between his fingers. ‘The line gives my eye somewhere to stop,’ he says. He remembers making the two taps and shakes his head at himself. ‘I could have filled a page with numbers before noticing the gap between them.’ Will asks whether the page would have been two pages, and Tari laughs."
        "Tari explained why the line helps him."
        :after #("mark-edge")
        :pattern "ask ?thing about the pencil line")

      (Beat "wish-detail" "wish-detail" tari.id
        "‘I want to show someone the count without making them listen to a long talk,’ Tari says. ‘They can follow the paper with a finger and tell me what they see.’ He folds his arms, then opens one hand. ‘I'd like them to find my mistake themselves. It was much more funny when I found it.’"
        "Tari wants someone else to follow the marked width."
        :after #("compare-ideas")
        :pattern "ask ?thing who will see it")

      (Beat "hook-detail" "hook-detail" will.id
        "Will says the gauge is kept on a hook at the hut. ‘I'll see it back there when we're finished,’ he says. He glances toward the wooden door, then back at Tari. ‘I brought it out to settle a very large width on a very small piece of paper. That seemed worth a moment.’"
        "Will plans to return the gauge to its hook."
        :after #("set-out")
        :pattern "ask ?thing about the hook")
      )
    :rooms [road.id hut.id]
    :closed [hut.id]
    :cast {will.id road.id tari.id road.id}
    :props {gauge.id will.id
            board road.id
            strip tari.id
            line None
            stand road.id
            tray road.id
            clip board
            stone board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small wooden board beside the public Reading Step.")
            strip (Entity "feature" "the paper strip" #("strip" "paper")
                    "Tari's short strip of pale paper.")
            line (Entity "feature" "the pencil line" #("line")
                   "A small pencil line on Tari's paper.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand with room for a paper display.")
            tray (Entity "feature" "the flat tray" #("tray")
                   "A flat tray with room for the strip.")
            clip (Entity "feature" "the small clip" #("clip")
                   "A small clip for holding a fold.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone, heavy enough to hold a corner of paper.")}
    :fixtures [gauge.id board strip line stand tray clip stone]
    :open-holders {board "on" strip "on" stand "on" tray "on"}
    :aliases {will.id #("will")
              tari.id #("tari")
              gauge.id #("gauge")}
    :answers {"where is the gauge" gauge-place
              "where is the paper strip" strip-place
              "what did tari count" count-state
              "what did the test show" test-state
              "what has been made" making-state
              "what is wills plan" will-plan}
    :village v))

(setv paper-question "where is the paper strip?"
      common #("listen to the count with tari"
               "where is the paper strip?"
               "set out the gauge with will"
               "where is the paper strip?"
               "line up the strip with tari"
               "repeat the taps with tari"
               "trace one span with will"
               "mark the far edge with tari"
               "compare the displays with will")
      tent-route #("choose the paper tent with tari"
                   "where is the paper strip?"
                   "fold the tent with tari"
                   "where is the paper strip?"
                   "clip the fold with will"
                   "where is the paper strip?"
                   "finish the tent with tari")
      flat-route #("choose the flat display with tari"
                   "where is the paper strip?"
                   "lay the strip on the tray with tari"
                   "where is the paper strip?"
                   "weight the corner with will"
                   "where is the paper strip?"
                   "finish the flat strip with tari")
      walkthroughs {"tent-end" (+ common tent-route)
                    "flat-end" (+ common flat-route)}
      optional-walkthroughs
      {"tent-end" (+ common
                     #("ask will about the gauge"
                       "ask tari about the taps"
                       "ask will about one span"
                       "ask tari about the pencil line"
                       "ask tari who will see it"
                       "ask will about the hook")
                     tent-route)
       "flat-end" (+ common
                     #("ask will about the gauge"
                       "ask tari about the taps"
                       "ask will about one span"
                       "ask tari about the pencil line"
                       "ask tari who will see it"
                       "ask will about the hook")
                     flat-route)})
