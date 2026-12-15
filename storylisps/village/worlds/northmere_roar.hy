"Roar and the Fourteen Centimetre Paw."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      roar (v.fact "northmere-roar")
      kim (v.fact "kim-ross")
      luka (v.fact "luka-pond")
      aled (v.fact "aled-pond")
      lane (v.fact "northmere-lane")
      tray "roar-measure-tray"
      scale "roar-measure-scale"
      sheet "roar-measure-sheet"
      stone "roar-measure-stone"
      patch "roar-measure-patch"
      board "roar-measure-board")

(assert (and (= (roar.one "owner") kim.id)
             (= (roar.attribute "size") "small")))
(assert (= (get kim.fields "pronouns") "they"))
(assert (and (= (get luka.fields "pronouns") "he")
             (< (get luka.fields "age") (get kim.fields "age"))))
(assert (in aled.id (luka.targets "parent")))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("northmere-roar" "kim-ross" "luka-pond" "aled-pond" "northmere-lane"))

(defn sheet-place [w] (at-item w sheet))
(defn scale-place [w] (at-item w scale))
(defn stone-place [w] (at-item w stone))

(defn measurement [w]
  (cond
    (in "correct-measure" w.story)
      "The marks run from ten to fourteen. The difference is four centimetres, not fourteen."
    (in "hear-correction" w.story)
      "Luka noticed that the scale starts at ten. Kim hasn't measured the difference yet."
    (in "repeat-reading" w.story)
      "The same setup gives fourteen again, but Luka is looking at the other end of the scale."
    (in "lay-scale" w.story)
      "The scale is on the sheet, ready for the reading to be tried again."
    True
      "Kim's first reading was fourteen centimetres. It doesn't look right for Roar's small paw."))

(defn choice-state [w]
  (cond
    (in "finish-card" w.story)
      "The folded paw card is on the patch, held by the stone."
    (in "press-card" w.story)
      "The folded card is on the patch under the stone; Kim and Luka haven't finished with it yet."
    (in "fold-card" w.story)
      "The sheet is folded on the patch. The stone is still on the tray."
    (in "choose-card" w.story)
      "Luka chose a paw card. The sheet hasn't been moved for it yet."
    (in "finish-guide" w.story)
      "The folded bowl guide is on the board, held by the stone."
    (in "weight-guide" w.story)
      "The guide is on the board under the stone; Kim and Luka haven't finished with it yet."
    (in "shape-guide" w.story)
      "The folded guide is on the board. The stone is still on the tray."
    (in "choose-guide" w.story)
      "Luka chose a bowl guide. The sheet hasn't been moved for it yet."
    (in "compare-plans" w.story)
      "Luka is choosing between a paw card and a bowl guide. The sheet is still on the tray."
    True
      "No one has chosen what to make from the sheet."))

(defn dog-state [w]
  (cond
    (in "finish-card" w.story)
      "Roar is beside Kim. The paw card is on the patch, not on the dog."
    (in "finish-guide" w.story)
      "Roar is beside Kim. The guide is on the board; no bowl has been placed against it."
    (in "hear-correction" w.story)
      "Roar is beside Kim. Earlier, it lifted a paw while Luka pointed out the start of the scale."
    True
      "Roar is beside Kim on Northmere Lane. Kim is keeping a hand near its blue collar."))

(defn mistake-state [w]
  (cond
    (in "correct-measure" w.story)
      "Kim first read the end mark as the whole width. After Luka's correction, they counted from ten to fourteen."
    (in "hear-correction" w.story)
      "Luka has pointed out the start at ten; Kim hasn't counted the gap yet."
    (in "repeat-reading" w.story)
      "Kim has repeated the reading of fourteen. The starting mark still needs attention."
    True
      "Kim has a surprising first reading, but hasn't yet repeated the setup with you."))

(setv story-type
  (connected-story
    "Roar and the Fourteen Centimetre Paw"
    lane.id
    "‘Fourteen centimetres!’ Kim says, looking from a paper mark to Roar's little tan paw. ‘That can't be right.’ Roar gives a short bark. Luka laughs, then stops when Kim turns the paper toward him. Aled steadies a tray on the paving while the sheet lifts in the breeze. Kim wants to find the mistake before anyone makes something from that number."
    "Help Kim repeat the measurement, listen to Luka, and make something useful from the corrected width."
    {"finish-card" #("paw-card" "The folded paw card stays on the patch under the stone.")
     "finish-guide" #("bowl-guide" "The folded bowl guide stays on the board under the stone.")}
    #(
      (Beat "notice-number" "notice-number" kim.id
        "Kim holds up four fingers beside Roar's paw, then looks again at the number on the paper. ‘I've measured plenty of small things. I still managed to get fourteen.’ Their quick smile gives way to a frown. Luka bends to see the marks, and Aled keeps the tray level. Kim asks you to help them try the same setup again."
        "Kim wants to repeat the surprising reading."
        :pattern "notice the number with ?thing")

      (Beat "lay-scale" "lay-scale" kim.id
        "You lay the short paper scale across the sheet where Kim points. Its left end is at the first paw mark and its right end reaches the second. The scale doesn't begin at zero: its first printed number is ten. Kim is watching the far end, though, and hasn't noticed that yet. Roar stands close to their boots."
        "The scale is on the marked sheet."
        :after #("notice-number")
        :reveal #(#(scale sheet))
        :pattern "lay the scale with ?thing")

      (Beat "repeat-reading" "repeat-reading" kim.id
        "Kim follows the scale to the second mark. ‘Fourteen again,’ they say. Aled puts his hand beside the marks and spreads his fingers. ‘That's nearly my hand, not a little paw.’ Kim checks the end a second time and gets the same number. Luka is looking at the other end; he presses his lips together, waiting for a space to speak."
        "The same setup gives the same wrong reading."
        :after #("lay-scale")
        :pattern "repeat the reading with ?thing")

      (Beat "hear-correction" "hear-correction" luka.id
        "‘It starts at ten,’ Luka says. He points to the first mark, not the end Kim has been reading. Roar lifts a tan paw, and Luka grins. ‘It hasn't got a huge foot after all.’ Kim leans close, then laughs at their own mistake. ‘You saw what I missed. Let's count the space between the marks, not just read the last number.’"
        "Luka showed Kim the starting mark."
        :after #("repeat-reading")
        :pattern "hear the correction from ?thing")

      (Beat "correct-measure" "correct-measure" kim.id
        "You count with Kim: ten to eleven, twelve, thirteen, fourteen. Four centimetres. Kim returns the scale to the tray so the paper marks can be seen without it. ‘That looks much more like Roar,’ they say. Luka holds his fingers apart to show the small width. Aled nods, and Roar noses toward Kim's hand."
        "Kim counted the four centimetre gap and returned the scale to the tray."
        :after #("hear-correction")
        :reveal #(#(scale tray))
        :pattern "count the gap with ?thing")

      (Beat "compare-plans" "compare-plans" luka.id
        "Luka has two ideas for the marked sheet. He could fold it into a small paw card to keep the four centimetre marks together. Or he could fold a low guide for the edge of Roar's bowl and try it on the board. Kim likes having a guide; Luka likes the card too. They ask you which they should make today."
        "Luka offered two uses for the marked sheet."
        :after #("correct-measure")
        :pattern "compare the plans with ?thing")

      (Beat "choose-card" "choose-card" luka.id
        "‘The card,’ Luka says when you point to his first idea. ‘Then I can show the two marks without saying fourteen is the width.’ Kim agrees and turns toward the sheet so Luka can show where he wants the fold. Nobody has folded or moved it yet. Aled keeps his hand near the tray as the breeze picks up."
        "Luka chose a paw card; the sheet remains on the tray."
        :after #("compare-plans") :group "sheet-choice"
        :pattern "choose the paw card with ?thing")

      (Beat "fold-card" "fold-card" luka.id
        "You fold the sheet with Luka, leaving the two paw marks on the outside. He presses the crease with a finger, then you place the folded card on the clear patch beside the tray. ‘Four, not fourteen,’ he says, holding his fingers apart again. The breeze lifts one corner, but the marks are still easy to see."
        "The sheet is folded as a card on the patch."
        :after #("choose-card")
        :reveal #(#(sheet patch))
        :pattern "fold the paw card with ?thing")

      (Beat "press-card" "press-card" luka.id
        "Luka points to the loose corner. You take the small stone from the tray and set it on the folded card, clear of the marks. The corner settles. ‘Now it won't turn over while I show Dad,’ Luka says. Aled bends closer and reads the space between the marks rather than the number at the end."
        "The stone holds the card on the patch."
        :after #("fold-card")
        :reveal #(#(stone sheet))
        :pattern "hold the card with ?thing")

      (Beat "finish-card" "finish-card" kim.id
        "Kim looks down at the card and gives Luka a quick smile. ‘You can show me the start as well as the end next time.’ Luka points to each mark in turn while Aled counts the four spaces. Roar settles beside Kim's boots. The card remains under the stone, its marks visible from where the three of them stand."
        "The visible paw card remains on the patch."
        :after #("press-card")
        :pattern "finish the paw card with ?thing")

      (Beat "choose-guide" "choose-guide" luka.id
        "Luka points to the board. ‘Let's make the bowl guide. I want to see if a low fold will stand up.’ Kim likes that idea and shows him where the paper can be folded without covering the marks. The sheet is still on the tray; choosing the guide hasn't shaped it. Aled clears a little space beside the board with his boot."
        "Luka chose a bowl guide; the sheet remains on the tray."
        :after #("compare-plans") :group "sheet-choice"
        :pattern "choose the bowl guide with ?thing")

      (Beat "shape-guide" "shape-guide" luka.id
        "You fold the sheet with Luka into a low standing edge, using the gap between the marks to set the width of its foot. Together you place it on the board. Kim crouches to see whether the fold stands without a hand. It does, though the breeze makes it shake. There is no bowl on the board yet."
        "The sheet is folded as a guide on the board."
        :after #("choose-guide")
        :reveal #(#(sheet board))
        :pattern "shape the bowl guide with ?thing")

      (Beat "weight-guide" "weight-guide" kim.id
        "Kim suggests using the little stone, and you set it on the flat foot of the guide. The standing edge stops shaking. ‘That might help me see where to set the bowl,’ they say. ‘I still need to try it with the bowl itself.’ Luka peers along the edge; the stone isn't covering either paw mark."
        "The stone holds the guide on the board."
        :after #("shape-guide")
        :reveal #(#(stone sheet))
        :pattern "weight the guide with ?thing")

      (Beat "finish-guide" "finish-guide" luka.id
        "Luka runs a finger along the board beside the standing edge without pushing it. ‘It's still up!’ Kim says they'll try the guide with Roar's bowl later. Aled looks at the marks and asks Luka to show him where the four centimetres begin. The guide remains on the board under the stone; the bowl hasn't been brought out."
        "The standing guide remains on the board."
        :after #("weight-guide")
        :pattern "finish the bowl guide with ?thing")

      (Beat "watch-roar" "watch-roar" kim.id
        "Roar gives another short bark as a sheet edge rustles. Kim turns toward it, a hand close to the blue collar. ‘Easy, Roar. We're right here.’ The little dog looks at Kim, then at the paper. Luka waits rather than reaching for its paw. Kim says the marks are already on the sheet; Roar doesn't need to stand still for another one."
        "Kim and Luka give Roar room beside the paper."
        :after #("notice-number")
        :pattern "watch roar with ?thing")

      (Beat "ask-aled" "ask-aled" aled.id
        "Aled holds his hand beside the paper, without touching the marks. ‘I know my hand isn't a ruler,’ he says quietly. ‘But that first number made me stop and look.’ He smiles at Luka. ‘Sometimes a wrong answer is useful because it's so wrong you can't leave it alone.’ He points to the small space between the paw marks."
        "Aled described why the first number caught his attention."
        :after #("notice-number")
        :pattern "ask ?thing about the first number")

      (Beat "scale-detail" "scale-detail" kim.id
        "Kim explains that the paper scale is a short piece with numbers already on it. ‘I looked at the number at one end and treated it as if the other end were zero.’ They hold up a finger for each end. ‘The two marks tell us which part to count. The number printed at the end isn't the size by itself.’"
        "Kim explained the two ends of the scale."
        :after #("correct-measure")
        :pattern "ask ?thing about the scale")

      (Beat "luka-saw" "luka-saw" luka.id
        "‘I saw the ten before I said anything,’ Luka tells you. ‘Kim was looking at fourteen, and Dad was looking at his hand. I thought maybe I was missing something.’ He smiles at Kim. ‘Then I tried counting from ten in my head.’ Kim says they are glad he spoke; they hadn't seen the starting number at all."
        "Luka described what he saw before he spoke."
        :after #("hear-correction")
        :pattern "ask ?thing what he noticed")

      (Beat "paper-detail" "paper-detail" kim.id
        "Kim rubs a finger along the edge of the tray. ‘The sheet is only paper, so whatever we make may not last long. We can still learn from it.’ They glance at Luka. ‘One sheet means we can't make both ideas today.’ Aled says he likes a plan that leaves the marks where someone can see them."
        "Kim discussed what the single sheet can do."
        :after #("compare-plans")
        :pattern "ask ?thing about the paper")

      (Beat "four-spaces" "four-spaces" luka.id
        "Luka taps four times on his own knee. ‘Ten to eleven is one. Then twelve, thirteen and fourteen make four.’ He stops and looks at you. ‘I nearly counted ten as one as well. Dad says the spaces are what we want, not the number of marks we can point at.’ Aled gives him an approving nod."
        "Luka counted the spaces between the marks."
        :after #("correct-measure")
        :pattern "count the spaces with ?thing")

      (Beat "ask-about-roar" "ask-about-roar" kim.id
        "‘Roar likes to be close to us,’ Kim says, looking at the dog. Its long tail moves slowly beside their boots. ‘That first bark was for the rustling paper, I think, but I can't be sure.’ They smile at Luka. ‘We already have the paw marks, so it can stay beside me while we work with the sheet.’"
        "Kim described Roar and the earlier bark."
        :after #("notice-number")
        :pattern "ask ?thing about roar")
    )
    :rooms [lane.id]
    :cast {kim.id lane.id luka.id lane.id aled.id lane.id roar.id lane.id}
    :props {tray lane.id scale tray sheet tray stone tray patch lane.id board lane.id}
    :local {
      tray (Entity "feature" "the low tray" #("tray")
        "A low tray brought out onto the paving, with room for paper and a small stone.")
      scale (Entity "feature" "the paper scale" #("scale")
        "A short paper scale whose printed numbers begin at ten.")
      sheet (Entity "feature" "the marked sheet" #("sheet" "paper")
        "A sheet with two small paw marks, one for each side of Roar's paw.")
      stone (Entity "feature" "the small stone" #("stone")
        "A small smooth stone, useful for holding down paper.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the tray.")
      board (Entity "feature" "the small board" #("board")
        "A small flat board brought out beside the tray.")
    }
    :fixtures [roar.id tray scale sheet stone patch board]
    :open-holders {tray "on" sheet "on" patch "on" board "on"}
    :aliases {kim.id #("kim") luka.id #("luka") aled.id #("aled") roar.id #("roar")}
    :answers {
      "where is the sheet" sheet-place
      "where is the scale" scale-place
      "where is the stone" stone-place
      "what is the measurement" measurement
      "what did luka choose" choice-state
      "where is roar" dog-state
      "what was the mistake" mistake-state
    }
    :village v))

(setv opening-commands #("notice the number with kim"))

(setv common
  (+ opening-commands
    #("where is the scale"
      "where is the sheet"
      "lay the scale with kim"
      "where is the scale"
      "repeat the reading with kim"
      "hear the correction from luka"
      "what is the measurement"
      "count the gap with kim"
      "where is the scale"
      "what is the measurement"
      "compare the plans with luka")))

(setv walkthroughs {
  "finish-card"
    (+ common
      #("choose the paw card with luka"
        "where is the sheet"
        "fold the paw card with luka"
        "where is the sheet"
        "where is the stone"
        "hold the card with luka"
        "where is the stone"
        "finish the paw card with kim"))
  "finish-guide"
    (+ common
      #("choose the bowl guide with luka"
        "where is the sheet"
        "shape the bowl guide with luka"
        "where is the sheet"
        "where is the stone"
        "weight the guide with kim"
        "where is the stone"
        "finish the bowl guide with luka"))
})

(setv optional-walkthroughs {
  "finish-card"
    (+ opening-commands
      #("watch roar with kim"
        "ask aled about the first number"
        "ask kim about roar"
        "lay the scale with kim"
        "repeat the reading with kim"
        "hear the correction from luka"
        "count the gap with kim"
        "compare the plans with luka"
        "choose the paw card with luka"
        "fold the paw card with luka"
        "hold the card with luka"
        "ask kim about the scale"
        "ask luka what he noticed"
        "ask kim about the paper"
        "count the spaces with luka"
        "finish the paw card with kim"))
  "finish-guide"
    (+ opening-commands
      #("ask aled about the first number"
        "lay the scale with kim"
        "repeat the reading with kim"
        "hear the correction from luka"
        "count the gap with kim"
        "compare the plans with luka"
        "choose the bowl guide with luka"
        "shape the bowl guide with luka"
        "weight the guide with kim"
        "watch roar with kim"
        "ask kim about roar"
        "ask kim about the scale"
        "ask luka what he noticed"
        "ask kim about the paper"
        "count the spaces with luka"
        "finish the bowl guide with luka"))
})
