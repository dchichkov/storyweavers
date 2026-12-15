"An unlikely brush length on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "primrose-potting-house-sowing-bench-bench-brush")
      house (v.fact "primrose-potting-house")
      bench (v.fact "primrose-potting-house-sowing-bench")
      street (v.fact "low-meadow")
      road (v.fact "primrose-road")
      abel (v.fact "abel-nunn")
      blythe (v.fact "blythe-pope")
      table "primrose-brush-length-table"
      tray "primrose-brush-length-tray"
      rail "primrose-brush-length-rail"
      card "primrose-brush-length-card"
      scale "primrose-brush-length-scale"
      pencil "primrose-brush-length-pencil")

(assert (= (brush.attribute "base") "wood"))
(assert (and (= (brush.one "owner") house.id)
             (= (brush.one "kept-at") bench.id)
             (brush.allowed? "shift" abel.id)))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (= (get house.fields "access") "staff")
             (= (get bench.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("primrose-potting-house-sowing-bench-bench-brush"
                     "primrose-potting-house" "primrose-potting-house-sowing-bench"
                     "low-meadow" "abel-nunn" "blythe-pope" "primrose-road"))

(defn brush-place [w] (at-item w brush.id))
(defn scale-place [w] (at-item w scale))
(defn card-place [w] (at-item w card))

(defn measurement [w]
  (cond
    (.get w.story "subtract") "The ends were at thirty and thirty eight. The difference is eight centimeters."
    (.get w.story "repeat-reading") "The repeated reading was thirty eight, but Blythe has noticed that the scale did not start at zero."
    (.get w.story "read-scale") "The visible scale starts at thirty, not zero. The first reading has not yet been repeated."
    (.get w.story "show-brush") "Abel's first reading was thirty eight centimeters. Nobody has repeated it yet."
    True "Abel has called out thirty eight centimeters, but the brush is still in his hand."))

(defn card-purpose [w]
  (cond
    (.get w.story "rest-end") "The folded card is a rest on the tray, with the brush on it."
    (.get w.story "settle-brush") "The folded card is on the tray and the brush rests on it."
    (.get w.story "slide-rest") "The folded card is on the tray; the brush is not on it yet."
    (.get w.story "fold-rest") "The card has been folded for a rest. It is still on the table."
    (.get w.story "choose-rest") "Blythe chose a folded rest. The card has not been folded or moved yet."
    (.get w.story "gauge-end") "The marked card is on the rail as a length gauge."
    (.get w.story "mount-gauge") "The marked card is on the rail as a length gauge."
    (.get w.story "mark-gauge") "The card is marked for an eight centimeter gauge. It is still on the table."
    (.get w.story "choose-gauge") "Blythe chose a length gauge. The card has not been marked or moved yet."
    (.get w.story "consider") "Blythe can make a folded rest or a marked gauge from the card. She has not chosen."
    True "The card is on the table. Blythe has not decided what to make with it."))

(defn clue-state [w]
  (cond
    (.get w.story "repeat-reading") "You saw thirty at one end and thirty eight at the other. Abel has since folded the strip and holds it."
    (.get w.story "read-scale") "The strip is visible on the table: its end marks are thirty and thirty eight."
    (.get w.story "lay-scale") "Abel has laid the strip on the table. Its marks are visible."
    True "The strip has not been laid out yet."))

(setv story-type
  (connected-story
    "Blythe and the Thirty Eight Centimeter Brush"
    street.id
    "‘Thirty eight centimeters!’ Abel says. The small brush in his hand is nothing like that long. Blythe laughs, then stops: she has already begun planning a piece of card around his number. Outside the Potting House, a little table stands in the soft light. The two neighbors invite you to find out where the number came from."
    "Repeat the odd measurement, then help Blythe make something useful from her card."
    {"rest-end" #("brush-on-rest" "The brush rests on Blythe's folded card.")
     "gauge-end" #("card-on-rail" "Blythe's length gauge stands on the rail.")}
    #(
      (Beat "notice" "notice-number" blythe.id
        "Blythe holds her hands apart to show thirty eight centimeters. Her eyebrows rise above her glasses. ‘That would be a brush for a very large hand,’ she says. Abel gives a quiet laugh, but he is still looking at the number he called out. Blythe wants to use her card today. She asks you to help her find a number she can trust."
        "Blythe wants a useful length for her card."
        :pattern "consider the number with ?thing")

      (Beat "show-brush" "show-brush" abel.id
        "Abel sets the brush on the outdoor table. Its small, plain wooden back is warm tan, and the gray trim catches a little light. ‘I brought it out from the Sowing Bench,’ he says. ‘I meant to sweep, then Blythe asked how long it was.’ He turns the brush so both ends can be seen. It still looks far shorter than his answer."
        "Abel set the brush on the table."
        :after #("notice")
        :reveal #(#(brush.id table))
        :pattern "ask ?thing to show the brush")

      (Beat "hear-reading" "hear-reading" blythe.id
        "Blythe taps the card with one finger. ‘I heard thirty eight. I was going to make a long rest for it, but the card isn't even that long.’ She lays her finger beside the brush instead. Abel says he read a scale rather than guessing. ‘Then let's see the scale,’ she says. ‘I don't want to cut anything on a guess.’"
        "Blythe explains why the first number matters."
        :after #("show-brush")
        :pattern "ask ?thing about the first number")

      (Beat "lay-scale" "lay-scale" abel.id
        "Abel takes a narrow strip from his pocket and lays it beside the brush. It is a piece from a longer paper scale, with numbers at both ends. A breeze lifts one corner, and he presses it flat with a fingertip. ‘This is what I used,’ he says. ‘Read both ends before I fold it again. The paper is thin.’"
        "Abel laid out the scale strip."
        :after #("hear-reading")
        :reveal #(#(scale table))
        :pattern "ask ?thing to lay out the scale")

      (Beat "read-scale" "read-scale" scale
        "The left end of the strip is marked thirty. The right end is marked thirty eight, with eight equal centimeter spaces between them. The end of the paper is not a zero. Blythe bends close enough for her glasses to catch the light. ‘I can see both numbers now,’ she says. Abel keeps his finger on the corner while you read."
        "The strip runs from thirty to thirty eight."
        :after #("lay-scale")
        :pattern "read ?thing closely")

      (Beat "repeat-reading" "repeat-reading" abel.id
        "You help Abel line the left end of the strip up with one end of the brush. The other end reaches thirty eight again. ‘There it is,’ he says, then Blythe points at the thirty under his finger. His smile changes. He folds the thin strip and takes it into his hand before the breeze can lift it away. The brush stays on the table."
        "The same reading was repeated; Abel took the strip."
        :after #("read-scale")
        :reveal #(#(scale abel.id))
        :pattern "repeat the reading with ?thing")

      (Beat "subtract" "subtract-length" blythe.id
        "‘You read the end, not the length,’ Blythe says, gently. She counts the spaces she saw: from thirty to thirty eight is eight centimeters. Abel spreads his hands as she did earlier, then brings them much closer together. ‘I saw the big number and stopped,’ he admits. Blythe smiles. ‘Good. My little card may be enough after all.’"
        "Blythe found the eight centimeter difference."
        :after #("repeat-reading")
        :pattern "work out the difference with ?thing")

      (Beat "consider" "consider-card" blythe.id
        "Blythe turns the card between her fingers without taking it off the table. ‘We could fold it into a little rest, so the brush has a place to sit while Abel works outside. Or mark eight centimeters on it and stand it on the rail as a gauge.’ Abel likes having the brush near him. Blythe likes a number she can see. She asks you to choose with her."
        "Blythe offers a rest or a gauge."
        :after #("subtract")
        :pattern "weigh the card ideas with ?thing")

      (Beat "choose-rest" "choose-rest" blythe.id
        "‘A rest, then,’ Blythe says. She points to the shallow tray beside the table. A fold at each end of the card could hold the brush above the tray, and Abel could lift it when he needs it. She leaves the card flat for now. ‘Let's make the folds first. Choosing a shape doesn't make it stand up by itself.’"
        "Blythe chose a folded rest."
        :after #("consider") :group "card-choice"
        :pattern "choose the rest with ?thing")

      (Beat "fold-rest" "fold-rest" blythe.id
        "You hold the card steady while Blythe folds up its two short ends. Her thumbs press each crease, and the card makes a crisp little sound. She tries the shape against the eight centimeters she counted. ‘There should be room for the brush between these,’ she says. The folded card is still on the table; the tray beside it is empty."
        "Blythe folded the card into a rest."
        :after #("choose-rest")
        :pattern "fold the rest with ?thing")

      (Beat "slide-rest" "slide-rest" blythe.id
        "At Blythe's request, you slide the folded card from the table onto the shallow tray. One end catches on the rim. She lifts it just enough to clear the edge, and you settle it in the middle. The folds stay upright. ‘It looks ready,’ she says, ‘but we haven't tried the brush on it yet.’ Abel watches the small card with interest."
        "The folded card moved onto the tray."
        :after #("fold-rest")
        :reveal #(#(card tray))
        :pattern "slide the rest with ?thing")

      (Beat "settle-brush" "settle-brush" abel.id
        "Abel picks up the brush from the table and places it across the folded card on the tray. The wooden back sits between the raised ends. One end of the card bends a little, but it holds. Blythe presses the crease once more without lifting the brush. ‘That's better,’ she says. Abel can see and reach the brush from his side of the table."
        "Abel placed the brush on the folded rest."
        :after #("slide-rest")
        :reveal #(#(brush.id card))
        :pattern "ask ?thing to settle the brush")

      (Beat "rest-end" "finish-rest" blythe.id
        "Blythe gives the tray a small turn so Abel can reach the brush by its firm grip. The brush stays on the card. ‘Eight was enough,’ she says, and Abel answers, ‘Much better than a rest for thirty eight.’ He runs a finger along the edge of the tray, pleased with the space beside it. Blythe keeps the pencil for another piece of card."
        "The brush remains on the folded rest."
        :after #("settle-brush")
        :pattern "finish the rest with ?thing")

      (Beat "choose-gauge" "choose-gauge" blythe.id
        "‘A gauge,’ Blythe says. ‘I want to see the actual length, not just remember the number.’ She points to the low rail beside the table, where the card could stand in a narrow slot. Abel agrees to compare the brush with her marks. The card is still flat on the table, without either mark; no one has moved it to the rail."
        "Blythe chose a marked gauge."
        :after #("consider") :group "card-choice"
        :pattern "choose the gauge with ?thing")

      (Beat "mark-gauge" "mark-gauge" blythe.id
        "You steady the card while Blythe uses the pencil to make two clear marks eight centimeters apart. She adds a small eight beside them. ‘Not thirty eight,’ she says, with a look at Abel. He lowers his head and laughs. The card remains on the table while the pencil rolls against its edge. The marks are ready to be compared with the brush."
        "Blythe marked an eight centimeter gauge."
        :after #("choose-gauge")
        :pattern "mark the gauge with ?thing")

      (Beat "mount-gauge" "mount-gauge" blythe.id
        "You lift the marked card and slide its lower edge into the slot on the rail. Blythe steadies the rail while you straighten it. The two pencil marks face the table and are easy to see. A breath of air moves the top of the card, but the lower edge stays in place. The brush remains on the table, apart from the new gauge."
        "The marked card moved to the rail."
        :after #("mark-gauge")
        :reveal #(#(card rail))
        :pattern "mount the gauge with ?thing")

      (Beat "compare-brush" "compare-brush" abel.id
        "Abel lifts the brush from the table and holds its wooden back beside the two marks. The ends match the short space, not the length of the whole card. Blythe leans in, then nods. ‘That's the number I wanted to see.’ Abel keeps the brush in his hand after the comparison. The marked card remains upright in the rail."
        "Abel lifted the brush and compared it with the gauge."
        :after #("mount-gauge")
        :reveal #(#(brush.id abel.id))
        :pattern "compare the brush with ?thing")

      (Beat "gauge-end" "finish-gauge" abel.id
        "Abel sets the brush back on the table below the rail. The marked card stays upright, and its two pencil lines can still be seen from the table. ‘Next time I'll look at both ends,’ he says. Blythe taps the little eight on the card. ‘And I'll have this to look at while you do.’ Abel gives her a quick smile."
        "The brush is on the table and the gauge is on the rail."
        :after #("compare-brush")
        :reveal #(#(brush.id table))
        :pattern "finish the gauge with ?thing")

      (Beat "brush-story" "brush-story" abel.id
        "Abel describes the brush in his quiet voice. It is the small one kept at the Sowing Bench, with a plain back and a firm grip. ‘It's for sweeping,’ he says. ‘I brought it outside myself today.’ He likes the light wooden back because he can see where his hand is. Blythe says it is a much easier size to use than thirty eight centimeters."
        "Abel described the brush and why he brought it."
        :after #("show-brush")
        :pattern "ask ?thing about the brush")

      (Beat "blythe-spaces" "blythe-spaces" blythe.id
        "Blythe holds up two fingers. ‘A number on a line tells you where you are on that line. For a length, I want the spaces between two places.’ She moves one finger closer to the other. ‘If the line doesn't begin at zero, I can't just read the far end.’ She grins at Abel. ‘You may remind me of that when I forget.’"
        "Blythe explained why she counts the spaces."
        :after #("subtract")
        :pattern "ask ?thing about counting spaces")

      (Beat "abel-mistake" "abel-mistake" abel.id
        "‘I was so sure I had read it properly,’ Abel says. ‘The number was clear. I just didn't ask what it was a number of.’ He rubs his thumb along a crease in the paper strip in his hand. Blythe says she was ready to use his answer too. He gives her a quick smile. ‘I'm glad you wanted to see the brush first.’"
        "Abel recalled how the clear number led him in the wrong direction."
        :after #("repeat-reading")
        :pattern "ask ?thing about his mistake")
      )
    :rooms [street.id road.id house.id bench.id]
    :closed [house.id bench.id]
    :cast {abel.id street.id blythe.id street.id}
    :props {brush.id abel.id table street.id tray street.id rail street.id
            card table scale None pencil table}
    :local {
      table (Entity "feature" "the outdoor table" #("table")
        "A small table outside the Potting House.")
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray beside the outdoor table.")
      rail (Entity "feature" "the low rail" #("rail")
        "A low rail beside the table has a narrow slot.")
      card (Entity "feature" "the plain card" #("card")
        "A small piece of card, useful for a fold or a mark.")
      scale (Entity "feature" "the scale strip" #("scale" "strip")
        "A narrow paper scale marked from thirty to thirty eight centimeters.")
      pencil (Entity "feature" "the pencil" #("pencil")
        "A pencil for making a clear mark.")
      }
    :details {brush.id "A small tan brush with a plain wooden back and a firm grip."}
    :aliases {abel.id #("abel") blythe.id #("blythe") brush.id #("brush")}
    :fixtures [brush.id table tray rail card scale pencil]
    :open-holders {table "on" tray "on" rail "in" card "on"}
    :answers {"where is the brush" brush-place
              "where is the scale" scale-place
              "where is the card" card-place
              "what is the measurement" measurement
              "what is the card for" card-purpose
              "what was on the strip" clue-state}
    :village v))

(setv common
  #("consider the number with blythe"
    "where is the brush"
    "ask abel to show the brush"
    "where is the brush"
    "ask blythe about the first number"
    "where is the scale"
    "ask abel to lay out the scale"
    "where is the scale"
    "what was on the strip"
    "read the scale closely"
    "what was on the strip"
    "repeat the reading with abel"
    "where is the scale"
    "what was on the strip"
    "work out the difference with blythe"
    "what is the measurement"
    "weigh the card ideas with blythe"
    "what is the card for"))

(setv rest-route
  #("choose the rest with blythe"
    "what is the card for"
    "fold the rest with blythe"
    "what is the card for"
    "where is the card"
    "slide the rest with blythe"
    "where is the card"
    "where is the brush"
    "ask abel to settle the brush"
    "where is the brush"
    "what is the card for"
    "finish the rest with blythe"))

(setv gauge-route
  #("choose the gauge with blythe"
    "what is the card for"
    "mark the gauge with blythe"
    "what is the card for"
    "where is the card"
    "mount the gauge with blythe"
    "where is the card"
    "where is the brush"
    "compare the brush with abel"
    "where is the brush"
    "finish the gauge with abel"))

(setv walkthroughs
  {"rest-end" (+ common rest-route)
   "gauge-end" (+ common gauge-route)})

(setv optional-walkthroughs
  {"rest-end" (+ common
                  #("ask abel about the brush"
                    "ask blythe about counting spaces"
                    "ask abel about his mistake")
                  rest-route)
   "gauge-end" (+ common
                   #("ask abel about the brush"
                     "ask blythe about counting spaces"
                     "ask abel about his mistake")
                   gauge-route)})
