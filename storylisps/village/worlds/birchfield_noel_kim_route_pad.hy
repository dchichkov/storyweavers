"An unlikely length on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pad (v.fact "noel-kim-route-pad")
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim")
      tess (v.fact "tess-lark")
      home (v.fact "birchfield-27-orchard-bank")
      street (v.fact "orchard-bank")
      ruler "route-pad-scene-ruler"
      strip "route-pad-scene-strip"
      table "route-pad-scene-table"
      board "route-pad-scene-board"
      card "route-pad-scene-card"
      tray "route-pad-scene-tray")

(assert (and (= (pad.one "owner") noel.id)
             (= (pad.attribute "base") "paper")
             (pad.allowed? "shift" noel.id)))
(assert (and (= (get noel.fields "pronouns") "he")
             (= (get ari.fields "pronouns") "they")
             (= (get tess.fields "pronouns") "she")))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (in ari.id (noel.targets "child"))
             (in tess.id (noel.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("noel-kim-route-pad" "noel-kim" "ari-kim" "tess-lark"
                     "birchfield-27-orchard-bank" "orchard-bank"))

(defn pad-place [w]
  (at-item w pad.id))

(defn strip-place [w]
  (at-item w strip))

(defn ruler-place [w]
  (at-item w ruler))

(defn number-state [w]
  (cond
    (in "record-result" w.story)
      "Noel wrote twenty centimetres in his pad. The earlier reading was one hundred and twenty."
    (in "correct-reading" w.story)
      "The strip measures twenty centimetres: the reading starts at one hundred and ends at one hundred and twenty. Noel has not written that result yet."
    (in "find-start" w.story)
      "Ari found the one hundred at the start. Tess has not yet worked out the difference aloud."
    (in "repeat-reading" w.story)
      "The repeated reading ends at one hundred and twenty, but its starting mark still needs attention."
    True
      "Tess's first reading was one hundred and twenty centimetres. The strip looks much shorter."))

(defn plan-state [w]
  (cond
    (in "finish-guide" w.story)
      "The strip is a marked route guide on Noel's route card."
    (in "mark-guide" w.story)
      "Noel marked the strip on the route card. The guide is not quite finished."
    (in "set-guide" w.story)
      "The strip is on the route card; the guide still needs work."
    (in "choose-guide" w.story)
      "Noel chose a route guide. The strip has not moved for that choice."
    (in "finish-fish" w.story)
      "The folded paper fish rests on the tray."
    (in "draw-fish" w.story)
      "The folded fish has eyes and rests on the tray."
    (in "fold-fish" w.story)
      "Ari folded the strip into a fish on the tray; it has no drawn eyes yet."
    (in "set-fish" w.story)
      "The strip is on the tray, ready to become a fish."
    (in "choose-fish" w.story)
      "Ari chose a paper fish. The strip has not moved for that choice."
    (in "fish-wish" w.story)
      "Noel wants a route guide and Ari wants a paper fish. Neither has been chosen."
    (in "route-wish" w.story)
      "Noel has described his route guide. Ari has not yet offered their idea."
    True
      "No one has chosen what to make from the strip."))

(defn witness-state [w]
  (cond
    (in "find-start" w.story)
      "Ari saw the one hundred at the beginning of the repeated measurement. That was earlier; ask where the strip is to find its position now."
    (in "repeat-reading" w.story)
      "Ari watched the repeated reading end at one hundred and twenty. They have not yet pointed out its start."
    True
      "Ari saw Tess's first reading. The group has not yet repeated it."))

(defn fish-state [w]
  (cond
    (in "draw-fish" w.story)
      "The strip has been folded into a fish and Tess has drawn its eyes."
    (in "fold-fish" w.story)
      "The strip has been folded into a fish, but no eyes have been drawn."
    (in "choose-guide" w.story)
      "Ari's fish was not chosen; the strip is for Noel's guide."
    (in "choose-fish" w.story)
      "Ari chose a fish, but the strip has not been folded yet."
    True
      "Ari has not made a fish from the strip."))

(setv story-type
  (connected-story
    "Noel's Hundred and Twenty"
    street.id
    "‘One hundred and twenty centimetres,’ says Tess. Ari holds up both arms. The paper strip on the table is no longer than a small book.

Tess lifts the long ruler away and squints at it. Noel, outside on Orchard Bank with his gray route pad in hand, looks from the strip to Ari's arms. ‘That's going to be a very large book,’ he says. A little breeze lifts one corner of the paper."
    "Find out how the number happened, then make something from the measured strip."
    {"finish-guide" #("route-guide" "The marked strip stays on the route card.")
     "finish-fish" #("paper-fish" "The folded fish stays on the tray.")}

    #((Beat "ask-number" "ask-number" noel.id
       "Noel holds his pad against his coat and studies the strip. ‘I wanted a length I could use for a guide on my route card,’ he says. ‘I thought it was twenty centimetres. Tess said one hundred and twenty, and for a moment I thought I'd brought the wrong strip.’ Ari stretches their arms wider. Noel looks at the gap between their hands and smiles."
       "Noel expected a strip twenty centimetres long."
       :pattern "ask ?thing about the number")

      (Beat "show-scale" "show-scale" tess.id
       "Tess sets the long ruler on the table, with the high numbers nearest the paper. ‘I read the mark at the far end,’ she says. ‘I was so sure of it that I didn't stop to think about the other end.’ The ruler taps the wood. She leaves space on the small board beside it. ‘Would you show me just what I did?’"
       "Tess put the ruler on the table."
       :after #("ask-number")
       :reveal #(#(ruler table))
       :pattern "ask ?thing to show the scale")

      (Beat "repeat-reading" "repeat-reading" strip
       "You slide the strip onto the test board and line it up beside the ruler as Tess did. One end is at the mark that says one hundred; the other is at one hundred and twenty. Tess covers the first number with her thumb and reads the second again. ‘One hundred and twenty,’ she says, then takes her thumb away. Ari leans close to the board."
       "The strip is on the board for the repeated reading."
       :after #("show-scale")
       :reveal #(#(strip board))
       :pattern "repeat the reading with ?thing")

      (Beat "find-start" "find-start" ari.id
       "Ari puts a finger beside the first end, without covering the number. ‘That says one hundred,’ they say. ‘Did the paper start there?’ Tess follows their finger, then looks back at the other end. ‘It did. I read where it finished, not how far it went.’ Ari keeps their finger on the board while she looks, pleased to have found the little number."
       "Ari pointed out the starting mark."
       :after #("repeat-reading")
       :pattern "ask ?thing about the start")

      (Beat "correct-reading" "correct-reading" tess.id
       "Tess counts from one hundred to one hundred and twenty, touching the marks with a pencil. ‘Twenty centimetres between them,’ she says. She shifts the ruler a little, then lines its marks up again to see that both ends still meet. ‘I made the same mistake twice. Still, the second time we could see why.’ Ari takes their finger off the board."
       "Tess found a difference of twenty centimetres."
       :after #("find-start")
       :pattern "check the difference with ?thing")

      (Beat "record-result" "record-result" noel.id
       "Noel opens his gray paper pad in his hand. He writes twenty centimetres, then adds the two ruler marks beside it. ‘The first number will make sense if I see it again,’ he says. He keeps the pad himself, turning it so Tess and Ari can see the page. The pencil makes a soft sound on the paper; the strip stays on the board."
       "Noel recorded the result and the two marks."
       :after #("correct-reading")
       :pattern "ask ?thing to record the result")

      (Beat "route-wish" "route-wish" noel.id
       "Noel shows you a route card on the table. He wants to use the strip as a straight guide along its edge, with a little mark for each stop he plans to draw. ‘The card is only my drawing,’ he says. ‘The length on the paper isn't the length of the road.’ He holds a finger just above the card, showing where the strip could go."
       "Noel proposed a guide for his route drawing."
       :after #("record-result")
       :pattern "ask ?thing about the route")

      (Beat "fish-wish" "fish-wish" ari.id
       "Ari looks at the strip, then at the empty tray. ‘Fish,’ they say. They fold their hands together and move them through the air. ‘A little one, with big eyes.’ Tess smiles. Noel says the strip can become either the guide or the fish; he would like Ari to help decide. Ari looks at you, hands still making a slow swim above the table."
       "Ari proposed making a paper fish."
       :after #("route-wish")
       :pattern "ask ?thing about the paper")

      (Beat "choose-guide" "choose-guide" noel.id
       "You suggest making the guide. Noel nods and shows Ari the edge of the route card again. ‘I can use it when I draw the stops,’ he says. Ari looks at their hands as they move like a fish, then asks whether the guide can have a little fish mark. ‘That seems possible,’ Noel says. The strip is still on the test board; nobody has moved it yet."
       "The group chose the route guide."
       :after #("fish-wish")
       :group "strip-choice"
       :pattern "choose the route guide with ?thing")

      (Beat "set-guide" "set-guide" noel.id
       "You lift the strip from the test board and set it on the route card. Noel steadies the card with one hand, keeping his pad in the other. The paper settles with a soft scrape. Ari watches the edge you chose and points to the small space left at the top. ‘That's where the first stop can go,’ Noel says, without marking it yet."
       "The strip moved from the board to the route card."
       :after #("choose-guide")
       :reveal #(#(strip card))
       :pattern "set the guide with ?thing")

      (Beat "align-guide" "align-guide" tess.id
       "Tess bends close while you ease the strip along the card. ‘A little to the left. There, the edges meet.’ Ari holds the top of the card so it doesn't slide. Tess checks both ends rather than only the far one, and gives a small laugh when Noel catches her doing it. The strip stays on the card, straight beside the edge."
       "The strip is aligned with the route card."
       :after #("set-guide")
       :pattern "align the guide with ?thing")

      (Beat "mark-guide" "mark-guide" noel.id
       "Noel makes three small pencil marks on the strip while Ari counts them aloud. Beside the last one he draws a fish with a round eye. ‘That stop is a fish,’ Ari says. ‘On this card it is,’ Noel answers. Tess checks that the card can still be seen beside the strip. The pencil marks belong to the guide, not to the road outside."
       "Noel marked the guide and drew a fish."
       :after #("align-guide")
       :pattern "mark the guide with ?thing")

      (Beat "finish-guide" "finish-guide" ari.id
       "Ari follows the three marks with one finger, stopping at the fish. Noel holds the card steady until they reach the end, then leaves the marked strip resting on it. Tess offers the pencil for one more eye, but Ari shakes their head. ‘One is looking at us,’ they say. Noel closes his pad. ‘Good. The other can watch the road.’"
       "The marked guide remains on the route card."
       :after #("mark-guide")
       :pattern "finish the guide with ?thing")

      (Beat "choose-fish" "choose-fish" ari.id
       "You suggest making the fish. Ari's hands swim once around the tray. Noel looks at his route card, then puts his pencil beside it. ‘I can make my guide another day,’ he says. ‘I'd like to see this fish.’ Tess asks Ari which end will be the tail. Ari points to the strip on the board; it is still exactly where it was."
       "The group chose the paper fish."
       :after #("fish-wish")
       :group "strip-choice"
       :pattern "choose the paper fish with ?thing")

      (Beat "set-fish" "set-fish" ari.id
       "You lift the strip from the test board and lay it on the tray in front of Ari. They turn the tray a little, so the end they chose for the tail points toward them. Noel keeps his route card clear of the paper. ‘There is room for a very long fish,’ he says. Ari puts a hand beside the strip to show him how long."
       "The strip moved from the board to the tray."
       :after #("choose-fish")
       :reveal #(#(strip tray))
       :pattern "set the fish with ?thing")

      (Beat "fold-fish" "fold-fish" ari.id
       "Ari presses a fold with one small hand while you hold the other end of the strip. Tess shows them how to bring the corners together for a tail. The first fold slips, and Ari opens it again rather than pulling. On the next try the tail stays. The paper fish rests on the tray, still without eyes, with a crease along its side."
       "Ari folded the strip into a fish on the tray."
       :after #("set-fish")
       :pattern "fold the fish with ?thing")

      (Beat "draw-fish" "draw-fish" tess.id
       "Tess takes the pencil Noel offers and waits while Ari points to the fish's head. She draws one large eye on each side. ‘Now it can see the tray and the sky,’ Ari says. Tess turns the fish just enough to show the second eye, then leaves it resting on the tray. Noel looks at the tail and asks whether the fish has a name."
       "Tess drew two eyes on the folded fish."
       :after #("fold-fish")
       :pattern "draw the fish with ?thing")

      (Beat "finish-fish" "finish-fish" noel.id
       "Ari calls the fish Twenty and gives the tray a careful push. The fish slides a little but stays aboard. Noel closes his route pad and watches it settle beside the rim. Tess says it is a fine name for a fish that began with a measurement. Noel looks at its two wide eyes. ‘It does look surprised to be so short.’"
       "The folded fish remains on the tray."
       :after #("draw-fish")
       :pattern "finish the fish with ?thing")

      (Beat "first-reading" "first-reading" tess.id
       "‘I saw the end mark and said it as though it were the whole length,’ Tess says. She holds a finger in the air where her thumb covered the start during the repeat. ‘Ari could see what my hand was hiding. I was looking at the number I expected to read, not at both ends of the paper.’ She rubs a pencil mark from her thumb."
       "Tess described her earlier reading."
       :after #("find-start")
       :pattern "ask ?thing about the first reading")

      (Beat "ari-saw" "ari-saw" ari.id
       "Ari holds up one finger. ‘One hundred was there,’ they say, pointing to the test board. They put their other hand farther away. ‘And the big number was there.’ Noel asks if they remember which end Tess covered. Ari touches the first finger again and gives him a quick smile. ‘That one. I wanted to see it.’ Tess gives a small nod."
       "Ari described what they saw during the repeat."
       :after #("find-start")
       :pattern "ask ?thing what they saw")

      (Beat "pad-story" "pad-story" noel.id
       "Noel turns the pad so you can see its plain gray cover. ‘I keep my route notes in here,’ he says. The rounded edge fits in his hand, and the paper has a faint smell of wood. ‘If a number looks odd later, I like to know where it came from.’ Ari asks if the pad has room for a fish. ‘On a page, yes,’ Noel says."
       "Noel described his route pad."
       :pattern "ask ?thing about the pad"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {noel.id street.id ari.id street.id tess.id street.id}
    :props {pad.id noel.id
            ruler tess.id
            strip table
            table street.id
            board table
            card table
            tray table}
    :local {ruler (Entity "feature" "the long ruler" #("ruler")
                    "A long ruler with clear numbered marks.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A narrow strip of paper, about the length of a small book.")
            table (Entity "feature" "the street table" #("table")
                    "A long table standing beside the path.")
            board (Entity "feature" "the test board" #("board")
                    "A flat board with room to line up the paper.")
            card (Entity "feature" "the route card" #("card")
                    "Noel's card for a drawing of his route.")
            tray (Entity "feature" "the small tray" #("tray")
                    "A shallow tray with a low rim.")}
    :fixtures [pad.id ruler strip table board card tray]
    :open-holders {table "on" board "on" card "on" tray "on"}
    :aliases {noel.id #("noel") ari.id #("ari") tess.id #("tess")
              pad.id #("route pad" "pad")}
    :answers {"where is noels route pad" pad-place
              "where is the paper strip" strip-place
              "where is the long ruler" ruler-place
              "what is the measurement" number-state
              "what is the plan" plan-state
              "what did ari see" witness-state
              "what has ari made" fish-state}
    :village v))

(setv common
  #("ask noel about the number"
    "where is the long ruler"
    "ask tess to show the scale"
    "where is the long ruler"
    "where is the paper strip"
    "repeat the reading with paper strip"
    "where is the paper strip"
    "ask ari about the start"
    "check the difference with tess"
    "ask noel to record the result"
    "ask noel about the route"
    "ask ari about the paper"))

(setv guide-route
  #("where is the paper strip"
    "choose the route guide with noel"
    "where is the paper strip"
    "set the guide with noel"
    "where is the paper strip"
    "align the guide with tess"
    "mark the guide with noel"
    "finish the guide with ari"))

(setv fish-route
  #("where is the paper strip"
    "choose the paper fish with ari"
    "where is the paper strip"
    "set the fish with ari"
    "where is the paper strip"
    "fold the fish with ari"
    "draw the fish with tess"
    "finish the fish with noel"))

(setv walkthroughs
  {"finish-guide" (+ common guide-route)
   "finish-fish" (+ common fish-route)})

(setv optional-walkthroughs
  {"finish-guide" (+ common
                     #("ask tess about the first reading"
                       "ask ari what they saw"
                       "ask noel about the pad"
                       "what is the measurement"
                       "what did ari see")
                     guide-route)
   "finish-fish" (+ common
                    #("ask noel about the pad"
                      "ask ari what they saw"
                      "ask tess about the first reading"
                      "what is the plan"
                      "where is noels route pad")
                    fish-route)})
