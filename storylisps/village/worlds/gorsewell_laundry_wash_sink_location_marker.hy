"An unexpected monster and a late welcome on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "gorsewell-laundry-wash-sink-location-marker")
      laundry (v.fact "gorsewell-laundry")
      sink (v.fact "gorsewell-laundry-wash-sink")
      road (v.fact "gorse-way")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      osman (v.fact "osman-yildiz")
      shelf "welcome-keeper-shelf"
      patch "welcome-paving-patch"
      ledge "welcome-window-ledge"
      sheet "welcome-paper-sheet"
      bundle "welcome-cloth-bundle")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "mark") "none")
             (= (marker.one "owner") laundry.id)
             (= (marker.one "kept-at") sink.id)))
(assert (and (marker.allowed? "shift" eva.id)
             (marker.allowed? "lend" eva.id)
             (not (marker.allowed? "take" eva.id))))
(assert (and (= (get sink.fields "access") "public")
             (= (get (get sink.slots "shelf") "access") "keeper")
             (= (get marker.fields "slot") "shelf")))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")
             (= (get osman.fields "pronouns") "he")
             (in eva.id (laundry.targets "stewards"))))
(assert (and (= (road.attribute "access") "open")
             (in "whitepath" (road.targets "joins"))
             (= (laundry.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("gorsewell-laundry-wash-sink-location-marker"
                     "gorsewell-laundry" "gorsewell-laundry-wash-sink"
                     "gorse-way" "eva-piper" "ott-piper" "osman-yildiz"))

(defn sheet-place [w] (at-item w sheet))
(defn marker-place [w] (at-item w marker.id))

(defn joke-state [w]
  (cond
    (in "arrival" w.story)
      "Ott made a paper monster. Later, Osman scuffed the paper by mistake as he came out of the laundry."
    (in "catch" w.story)
      "Ott made a paper monster, and you stopped the paper on the paving."
    (in "hear-ott" w.story)
      "Ott has shown you his paper monster; he is still holding the sheet."
    True
      "Ott is holding a sheet that seems to have grown a set of paper teeth."))

(defn welcome-state [w]
  (cond
    (in "hand-over" w.story)
      "The welcome is folded, and Osman has it."
    (in "fold-sheet" w.story)
      "The welcome is folded; Osman has not received it yet."
    (in "show-sheet" w.story)
      "The welcome is open on the window ledge."
    (in "choose-fold" w.story)
      "Ott has chosen a folded welcome for Osman. The choice did not move the sheet."
    (in "choose-window" w.story)
      "Ott has chosen the window ledge. The choice did not move the sheet."
    (in "lift-sheet" w.story)
      "The sheet is ready to be moved, but Ott has not chosen where it will go."
    (in "arrival" w.story)
      "Osman has arrived. The welcome still needs attention."
    True
      "Ott wants to give Osman a surprise welcome."))

(defn marker-state [w]
  (cond
    (in "return-marker" w.story)
      "Eva returned the plain marker to the high shelf at the Wash Sink."
    (in "fetch-marker" w.story)
      "Eva brought the plain wooden marker outside to show Ott. She has it now."
    True
      "The Wash Sink marker is kept on the high shelf. Eva can shift it."))

(defn arrival-state [w]
  (if (in "arrival" w.story)
    "Osman came out late with his folded laundry. He scuffed the paper, then stopped; he wanted a clear way past."
    "Osman has not yet come out to join the welcome."))

(setv story-type
  (connected-story
    "Ott's Paper Monster"
    road.id
    "A set of paper teeth suddenly opens in Ott's hand. ‘The laundry has a monster!’ he says, in a very small voice. Eva's quick smile gives him away. Behind them, the laundry door is shut, and a folded sheet of paper keeps trying to spring open. Ott has made something for Osman, who is late coming out with his laundry."
    "Help Ott make his surprise welcome, leaving the public way clear."
    {"window-end" #("welcome-on-the-ledge"
                     "The welcome can be read from the clear way outside the laundry.")
     "hand-end" #("welcome-in-osmans-hand"
                   "Osman has the folded welcome to open when he likes.")}

    #((Beat "hear-ott" "hear-ott" ott.id
       "Ott opens the paper teeth again. ‘It eats boots,’ he whispers, then laughs when Eva lifts one foot. On the other side of the sheet he has written WELCOME for Osman. He wants Osman to see it when he comes out with his laundry. ‘A surprise first, then the words,’ Ott says. The paper tries to spring open against his fingers."
       "Ott showed you his paper monster and explained the welcome."
       :pattern "hear the welcome idea from ?thing")

      (Beat "catch" "catch-paper" ott.id
       "The paper slips from Ott's fingers. You catch an edge before it can blow farther, and press the sheet flat on a patch of paving beside the laundry. The teeth fold under it. ‘It nearly ate the road,’ Ott says. Eva crouches for a closer look at the large letters; the sheet is still on the paving."
       "You stopped Ott's sheet on the paving."
       :after #("hear-ott") :reveal #(#(sheet patch))
       :pattern "catch the paper monster with ?thing")

      (Beat "fetch-marker" "fetch-marker" eva.id
       "Ott points toward the laundry. ‘Could the little cream one be our welcome sign?’ Eva knows which one he means. She goes inside and brings out the Wash Sink location marker from its high shelf. She holds the small oval in her palm. Its wood smells slightly warm, and its plain face has no word or picture on it."
       "Eva brought the Wash Sink marker from its shelf."
       :after #("catch") :reveal #(#(marker.id eva.id))
       :pattern "ask ?thing about the cream marker")

      (Beat "compare-marker" "compare-marker" eva.id
       "Eva turns the marker over for Ott. The back is plain too, and its rounded edge rests against her thumb. ‘It marks a place at the Wash Sink,’ she says. ‘Your welcome has words of its own.’ Ott compares the oval with his big sheet and grins. ‘Mine has teeth as well.’ Eva agrees that the teeth are hard to miss."
       "Eva showed Ott both plain sides of the marker."
       :after #("fetch-marker")
       :pattern "compare the marker with ?thing")

      (Beat "return-marker" "return-marker" eva.id
       "Eva carries the marker back inside and sets it on the high shelf at the Wash Sink. When she returns, she brushes her hands together. ‘Now I won't mistake our welcome for the sink marker,’ she says. Ott lifts his chin toward the laundry door and listens. There is a soft rustle inside, but no one comes out yet."
       "Eva returned the marker to its keeper shelf."
       :after #("compare-marker") :reveal #(#(marker.id shelf))
       :pattern "ask ?thing to return the marker")

      (Beat "arrival" "watch-arrival" eva.id
       "The laundry door opens. Osman comes out at last, with a long bundle of folded cloth under one arm. ‘Sorry I'm late. The last fold would not stay folded.’ Ott calls, ‘Surprise!’ Osman turns toward him and his boot leaves a scuff on the edge of the paper on the paving. He stops at once. ‘Oh. Did I spoil it?’"
       "Osman joined them and accidentally scuffed the welcome."
       :after #("return-marker")
       :reveal #(#(osman.id road.id) #(bundle osman.id))
       :pattern "watch the laundry door with ?thing")

      (Beat "trace-scuff" "trace-scuff" ott.id
       "Ott kneels beside the paper and traces the gray scuff with one finger. It crosses the edge, not the word WELCOME. ‘The monster got your boot instead,’ he tells Osman. Osman lets out a breath. Eva points out that the sheet was easy to miss down on the paving. Ott looks from the scuff to the clear space by the window."
       "Ott found that the scuff missed the welcome word."
       :after #("arrival")
       :pattern "trace the scuff with ?thing")

      (Beat "lift-sheet" "lift-sheet" ott.id
       "You lift the sheet from the paving. Its edge is soft where Osman's boot brushed it, but the paper holds together. Ott takes a careful look at the word and nods. ‘The teeth can hide inside if we fold it,’ he says. Eva steps aside so you can hold the sheet without its corners reaching across the way."
       "You lifted the welcome sheet."
       :after #("trace-scuff") :reveal #(#(sheet "pack"))
       :pattern "lift the welcome with ?thing")

      (Beat "talk-options" "talk-options" osman.id
       "Osman shifts his bundle against his side. ‘I can read a big welcome on the window ledge,’ he says, ‘or I can carry a folded one and open it after I put this down.’ Ott likes the thought of the teeth staying hidden. Eva likes the big letters in the daylight. Neither has moved the sheet while they talk."
       "Osman offered to read the sheet or carry it folded."
       :after #("lift-sheet")
       :pattern "weigh the welcome options with ?thing")

      (Beat "choose-window" "choose-window" ott.id
       "Ott looks at the bright window, then at his large letters. ‘The ledge,’ he says. ‘Osman can see the whole word at once. The monster can wait underneath.’ Eva points out the broad part of the ledge beside the door. Ott has made his choice, but the sheet is still with you; nobody has placed it yet."
       "Ott chose the window ledge without moving the sheet."
       :after #("talk-options") :group "welcome-choice"
       :pattern "choose the window welcome with ?thing")

      (Beat "show-sheet" "show-sheet" eva.id
       "You lay the sheet on the window ledge, with the welcome facing out and the paper teeth tucked underneath. Eva steadies one corner while you flatten the other. The scuffed edge remains visible, a thin gray line beside the W. Osman can stand to one side and read the word without setting his cloth bundle in the path."
       "You placed the open welcome on the ledge."
       :after #("choose-window") :carry #(sheet)
       :reveal #(#(sheet ledge))
       :pattern "set the welcome on the ledge with ?thing")

      (Beat "smooth-window" "smooth-window" ott.id
       "Ott reaches up and smooths a curl at the edge of the sheet. He leaves the scuff alone. ‘That's where the monster caught him,’ he says. Osman bends to read the word, then gives a small, careful bow while keeping the bundle tucked against his side. Ott returns the bow so low that Eva catches his shoulder."
       "Ott smoothed the welcome on the ledge."
       :after #("show-sheet")
       :pattern "smooth the window welcome with ?thing")

      (Beat "window-end" "finish-window" osman.id
       "‘Welcome to the laundry door,’ Ott says. ‘You've been inside it for a long time.’ Osman laughs. ‘Then I'm glad I came out.’ He reads the welcome once more, this time saying each letter aloud for the paper monster. The sheet stays open on the ledge. Eva stands beside Ott while Osman makes his way past with his bundle."
       "The open welcome remains on the window ledge."
       :after #("smooth-window")
       :pattern "finish the window welcome with ?thing")

      (Beat "choose-fold" "choose-fold" ott.id
       "Ott puts one finger to his lips. ‘Fold it. The teeth can surprise him again.’ Osman agrees to wait for the second surprise, though he says he will keep his boots to himself. Eva shows Ott how the large word could sit on the outside of a fold. The sheet is still with you; the choice itself has not folded it."
       "Ott chose a folded welcome without moving the sheet."
       :after #("talk-options") :group "welcome-choice"
       :pattern "choose the folded welcome with ?thing")

      (Beat "fold-sheet" "fold-welcome" ott.id
       "You fold the sheet with Ott, bringing the teeth together inside and leaving WELCOME on the outside. The scuffed corner makes a small gray triangle against the fold. Ott presses it with his palm, then takes his hand away so you can keep hold of the paper. ‘Don't open it yet,’ he tells Osman, who closes his eyes in answer."
       "You and Ott folded the welcome."
       :after #("choose-fold") :carry #(sheet)
       :pattern "fold the welcome with ?thing")

      (Beat "hand-over" "hand-welcome" osman.id
       "Osman opens one eye. You slide the folded welcome into his free hand, keeping clear of the bundle under his other arm. He closes his fingers around the paper without opening it. ‘I can feel the monster waiting,’ he says. Ott watches his face and tries not to laugh. The welcome is in Osman's hand now, not on the paving."
       "You gave the folded welcome to Osman."
       :after #("fold-sheet") :carry #(sheet)
       :reveal #(#(sheet osman.id))
       :pattern "hand the folded welcome to ?thing")

      (Beat "hand-end" "finish-hand" eva.id
       "Eva asks whether Osman can manage both his bundle and the little folded welcome. He lifts each hand a little. ‘Yes. I'll put the cloth away first, then meet the monster.’ Ott makes the tiniest paper teeth with his fingers. Osman pretends to be afraid and takes one slow step back, with a smile, with the welcome still in his hand."
       "Osman keeps the folded welcome in his hand."
       :after #("hand-over")
       :pattern "finish the folded welcome with ?thing")

      (Beat "joke-detail" "remember-joke" ott.id
       "‘I made the teeth by folding the corners in,’ Ott says. He opens and closes his fingers to show you how they worked. ‘Eva thought of the boot part. I thought of the voice.’ Eva says his monster voice was so quiet that she nearly missed it. Ott tries the voice again, even softer, and Eva lifts her foot."
       "Ott explained how he made the paper monster."
       :after #("catch")
       :pattern "ask ?thing about the monster voice")

      (Beat "marker-detail" "remember-marker" eva.id
       "Eva holds her thumb and finger apart to show the size of the marker. ‘Wood, with a round edge,’ she says. ‘There isn't a picture on either side.’ Ott says he thought the cream oval would be a fine nose for the monster. Eva laughs, but says she was glad to show him what the little marker was for first."
       "Eva recalled the marker Ott wanted to use."
       :after #("compare-marker")
       :pattern "ask ?thing about the plain oval")

      (Beat "bundle-detail" "remember-bundle" osman.id
       "‘The cloth kept opening at one end,’ Osman says. He shows you the movement with his elbow, keeping his hands occupied with what they hold. ‘I folded it twice inside before I came out. Then I was watching Ott instead of my feet.’ Ott says that is exactly what a surprise is for. Osman agrees, with a sideways smile."
       "Osman explained why he came out late."
       :after #("arrival")
       :pattern "ask ?thing about the late bundle")

      (Beat "window-detail" "study-window" eva.id
       "Eva points toward the laundry window. ‘The ledge is wide enough for Ott's sheet if we keep it flat,’ she says. ‘The letters would be easy to see from outside.’ She remembers the scuff and adds, ‘The paving was not as good a place for it.’ Ott says the monster has learned to watch for boots."
       "Eva considered the window and the paving."
       :after #("arrival")
       :pattern "study the window edge with ?thing")

      (Beat "word-detail" "remember-word" ott.id
       "Ott draws a big W in the air with one finger. ‘I made it so Osman could read it from far away,’ he says. ‘Then I folded the teeth on the other side. I wanted him to see the word and the monster, but not at the same time.’ He tries to draw both in the air and ends up with a laugh."
       "Ott described the letters and the hidden teeth."
       :after #("hear-ott")
       :pattern "ask ?thing about the big word"))

    :rooms [road.id laundry.id sink.id]
    :cast {eva.id road.id ott.id road.id osman.id laundry.id}
    :props {marker.id shelf
            shelf sink.id
            patch road.id
            ledge road.id
            sheet ott.id
            bundle osman.id}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "A high keeper shelf at the Wash Sink.")
            patch (Entity "feature" "the paving patch" #("paving patch" "patch")
                    "A patch of paving beside the laundry.")
            ledge (Entity "feature" "the window ledge" #("window ledge" "ledge")
                    "A broad ledge outside the laundry window.")
            sheet (Entity "feature" "the welcome sheet" #("welcome sheet" "sheet" "paper")
                    "A paper welcome with large letters on one side and folded teeth on the other.")
            bundle (Entity "feature" "the cloth bundle" #("cloth bundle" "bundle")
                     "Osman's long bundle of folded cloth.")}
    :details {road.id "Gorse Way runs past the laundry. The paved way is open, with grass at its edge."
              laundry.id "The laundry has a wide window and a wooden door. The Wash Sink is inside."
              sink.id "The Wash Sink has a high keeper shelf and a public counter."
              marker.id "A small cream wooden oval with a plain face and a rounded edge."}
    :aliases {eva.id #("eva") ott.id #("ott") osman.id #("osman")
              marker.id #("wash sink marker" "location marker" "marker")
              laundry.id #("laundry") sink.id #("sink")}
    :fixtures [marker.id shelf patch ledge sheet bundle]
    :open-holders {shelf "on" patch "on" ledge "on"}
    :answers {"where is the welcome sheet" sheet-place
              "where is the wash sink marker" marker-place
              "what happened to the paper monster" joke-state
              "what is the welcome plan" welcome-state
              "what did eva do with the marker" marker-state
              "what happened when osman arrived" arrival-state}
    :village v))

(setv sheet-question "where is the welcome sheet"
      marker-question "where is the wash sink marker"
      common #("hear the welcome idea from ott"
               "where is the welcome sheet"
               "catch the paper monster with ott"
               "where is the welcome sheet"
               "where is the wash sink marker"
               "ask eva about the cream marker"
               "where is the wash sink marker"
               "compare the marker with eva"
               "where is the wash sink marker"
               "ask eva to return the marker"
               "where is the wash sink marker"
               "watch the laundry door with eva"
               "trace the scuff with ott"
               "where is the welcome sheet"
               "lift the welcome with ott"
               "where is the welcome sheet"
               "weigh the welcome options with osman")
      window-route #("choose the window welcome with ott"
                     "where is the welcome sheet"
                     "set the welcome on the ledge with eva"
                     "where is the welcome sheet"
                     "smooth the window welcome with ott"
                     "finish the window welcome with osman")
      hand-route #("choose the folded welcome with ott"
                   "where is the welcome sheet"
                   "fold the welcome with ott"
                   "where is the welcome sheet"
                   "hand the folded welcome to osman"
                   "where is the welcome sheet"
                   "finish the folded welcome with eva")
      walkthroughs {"window-end" (+ common window-route)
                    "hand-end" (+ common hand-route)}
      optional-common #("hear the welcome idea from ott"
                        "ask ott about the big word"
                        "where is the welcome sheet"
                        "catch the paper monster with ott"
                        "where is the welcome sheet"
                        "ask ott about the monster voice"
                        "where is the wash sink marker"
                        "ask eva about the cream marker"
                        "where is the wash sink marker"
                        "compare the marker with eva"
                        "ask eva about the plain oval"
                        "where is the wash sink marker"
                        "ask eva to return the marker"
                        "where is the wash sink marker"
                        "watch the laundry door with eva"
                        "ask osman about the late bundle"
                        "study the window edge with eva"
                        "trace the scuff with ott"
                        "what happened to the paper monster"
                        "where is the welcome sheet"
                        "lift the welcome with ott"
                        "where is the welcome sheet"
                        "weigh the welcome options with osman")
      optional-walkthroughs {"window-end" (+ optional-common window-route)
                             "hand-end" (+ optional-common hand-route)})
