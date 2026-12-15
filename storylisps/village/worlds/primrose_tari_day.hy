"An outdoor paper bridge gives Tari an unexpected result."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tari (v.fact "tari-day")
      will (v.fact "will-day")
      farah (v.fact "farah-bakr")
      kiosk (v.fact "rose-bend-milk-kiosk")
      street (v.fact "rose-bend")
      home (v.fact "primrose-27-rose-bend")
      table "tari-bridge-table"
      tray "tari-bridge-tray"
      board "tari-bridge-board"
      wide "tari-bridge-wide-mark"
      near "tari-bridge-near-mark"
      support "tari-bridge-support"
      sheet "tari-bridge-sheet"
      block "tari-bridge-block")

(assert (and (= (get tari.fields "pronouns") "he")
             (= (get will.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (get tari.fields "role") "baker")
             (= (tari.one "works-at") "primrose-cake-shop")))
(assert (and (kiosk.allowed? "manage" tari.id)
             (= (farah.one "works-at") kiosk.id)))
(assert (and (= (street.attribute "access") "open")
             (in "primrose-road" (street.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (= (tari.one "home") home.id)
             (= (will.one "home") home.id)))

(setv entry-room street.id
      anchor-facts #("tari-day" "will-day" "farah-bakr"
                     "rose-bend-milk-kiosk" "rose-bend"
                     "primrose-27-rose-bend"))

(defn sheet-place [w]
  (at-item w sheet))

(defn block-place [w]
  (at-item w block))

(defn support-place [w]
  (at-item w support))

(defn sheet-shape [w]
  (cond
    (in "crease-sheet" w.story)
      "The sheet has a lengthwise fold. Will agreed to that fold before you made it."
    (in "slip-block" w.story)
      "The sheet is flat, with a dip from the first test. It has not been folded."
    (in "load-wide" w.story)
      "The flat sheet is dipping under the block."
    True
      "The sheet is flat. Its blue paint mark is on one end."))

(defn promise-state [w]
  (cond
    (in "fold-permission" w.story)
      "Will agreed to one lengthwise fold in his sheet. You may make that fold."
    (in "remember-promise" w.story)
      "Tari promised to ask Will before folding the sheet. Will has not agreed to a fold yet."
    True
      "Will has not yet told you about Tari's promise."))

(defn prediction-state [w]
  (cond
    (in "slip-block" w.story)
      "You predicted that the flat sheet would hold the block. On the first wide test, the block slid off."
    (in "load-wide" w.story)
      "You predicted that the flat sheet would hold the block. It is dipping, but the block has not slid off yet."
    (in "predict-wide" w.story)
      "You predicted that the flat sheet would hold the block. The test has not happened yet."
    True
      "You have not made a prediction yet."))

(defn test-state [w]
  (cond
    (in "test-close" w.story)
      (+ "On the closer supports, the flat sheet held the block. " (block-place w))
    (in "bridge-fold" w.story)
      (+ "On the wide supports, the folded sheet held the block. " (block-place w))
    (in "slip-block" w.story)
      (+ "The first flat, wide sheet sagged and the block slid off. " (block-place w))
    (in "load-wide" w.story)
      (+ "The first flat sheet is sagging under the block. " (block-place w))
    True
      (+ "The block has not yet been tested on the sheet. " (block-place w))))

(setv story-type
 (connected-story
  "Tari and the Falling Bridge"
  street.id
  "A sheet with a blue paint mark slips sideways on Rose Bend. Tari reaches for it, but Will calls, ‘Don't fold it!’ Farah has a small block ready beside an outdoor table. A paper bridge was meant to hold the block across two supports; now one end of the sheet is sliding toward a tray."
  "Catch the sheet, make a prediction, and find a different way to hold the block."
  {"fold-end" #("folded-bridge"
                "The folded sheet holds the block across the wide gap.")
   "close-end" #("closer-bridge"
                 "The flat sheet holds the block across the shorter gap.")}
  #(
    (Beat "catch-sheet" "catch-sheet" will.id
      "You catch the sheet just before it reaches the paving and lay it flat in the tray. The blue paint at one end is dry, but Will still reaches out as if it might run. ‘Thanks. That's my paint sample,’ he says. Tari lets out a breath. Farah sets a small wooden block beside the tray and grins. ‘Our bridge hasn't even had its first load.’"
      "You caught Will's sheet and laid it in the tray."
      :reveal #(#(sheet tray))
      :pattern "catch the sheet with ?thing")

    (Beat "predict-wide" "predict-wide" tari.id
      "Tari points to the two supports on the table. ‘They're a good way apart. I think the flat sheet can carry that little block.’ You agree to predict the same result before anyone tries it. Farah looks doubtful. ‘It's a small block, but the middle has nothing under it.’ Will asks you to keep the blue end in view."
      "You predicted that the flat sheet would hold the block across the wide gap."
      :after #("catch-sheet")
      :pattern "predict the result with ?thing")

    (Beat "set-wide" "set-wide" tari.id
      "You lift the sheet from the tray by its edges and lay it across the supports. Its right end rests on the movable support at the wide mark; the blue end reaches the other side. Tari looks along the top. ‘Flat as a board,’ he says. Will leans close, then steps back to give you room for the block."
      "You placed the flat sheet across the wide supports."
      :after #("predict-wide")
      :reveal #(#(sheet support))
      :pattern "set the wide bridge with ?thing")

    (Beat "load-wide" "load-wide" farah.id
      "You set the wooden block in the middle of the sheet. At first it stays there. Then the paper dips, slowly enough for Tari to point at it. ‘It can't be that heavy!’ he says. Farah crouches so her eyes are level with the table. The block is still on the sheet, but one edge has begun to turn down."
      "You placed the block on the sheet; the sheet dipped."
      :after #("set-wide")
      :reveal #(#(block sheet))
      :pattern "load the bridge with ?thing")

    (Beat "slip-block" "slip-block" farah.id
      "The block slides down the dip and taps into the tray. Tari blinks at the little knock. ‘I was sure it would stay.’ Farah smiles without looking away from the sheet. ‘I thought it might dip, but I didn't expect the block to travel so far.’ Will checks the blue paint mark. The sheet is still across the wide supports."
      "The block slid from the dipping sheet into the tray."
      :after #("load-wide")
      :reveal #(#(block tray))
      :pattern "watch the block with ?thing")

    (Beat "remember-promise" "remember-promise" will.id
      "Tari reaches toward the sheet, then stops. ‘I promised to ask you before folding your paint sample, Will. I nearly forgot.’ Will nods. ‘I want the blue end kept clear. Ask me about the fold first, and I'll tell you whether it's all right.’ Farah keeps her hands beside the tray. The sheet stays where it is."
      "Tari remembered his promise to ask Will before folding the sheet."
      :after #("slip-block")
      :pattern "recall the promise with ?thing")

    (Beat "compare-tests" "compare-tests" tari.id
      "Tari points first along the sheet, then at the movable support. ‘We could fold the paper lengthwise and try the wide gap again. Or we could leave it flat and bring the supports closer.’ Farah likes the second idea: she wants to see what the gap changes. Will is curious about the fold, provided he is asked before anyone makes it."
      "Tari offered a folded wide test or a flat test on closer supports."
      :after #("remember-promise")
      :pattern "compare the tests with ?thing")

    (Beat "choose-fold" "choose-fold" tari.id
      "You choose the fold and the wide gap. Tari traces a line in the air, not on Will's sheet. ‘Along its length, so the fold can run between the supports,’ he says. Farah moves her face to the side of the table for a better view. Nobody moves the sheet or the block; Will has not yet been asked about the fold."
      "You chose the folded-sheet test without moving the sheet."
      :after #("compare-tests") :group "bridge-choice"
      :pattern "choose the fold with ?thing")

    (Beat "fold-permission" "fold-permission" will.id
      "Will looks at the blue end of the sheet. ‘One lengthwise fold is fine. Please keep the paint on the outside so I can still see it.’ He offers you the use of the small board beside the tray. Tari lowers his hand. ‘I said I'd ask, and I did.’ Will smiles. ‘Now let's see if that makes a bridge.’"
      "Will agreed to one lengthwise fold, with the paint visible."
      :after #("choose-fold")
      :pattern "ask ?thing about the fold")

    (Beat "sheet-board" "sheet-board" will.id
      "You lift the sheet from the supports and lay it on the small board, blue end up. The block stays in the tray. Will holds the board steady with one hand while you line up the long edges. ‘That's the way,’ he says. The paper is still flat; there is room to make the fold without pressing on the blue mark."
      "You moved the flat sheet onto the board."
      :after #("fold-permission")
      :reveal #(#(sheet board))
      :pattern "lay the sheet on the board with ?thing")

    (Beat "crease-sheet" "crease-sheet" will.id
      "You bring the long edges together and press a crease along the sheet. The blue mark remains visible on the outside. Will lifts his hand from the board and peers along the fold. ‘That looks closer to straight than the line I painted,’ he says. Tari laughs. The folded sheet remains on the board, and the block remains in the tray."
      "You folded the sheet lengthwise with Will's agreement."
      :after #("sheet-board")
      :pattern "fold the sheet with ?thing")

    (Beat "bridge-fold" "bridge-fold" tari.id
      "You set the folded sheet across the wide supports, then place the block in its middle. The fold stands up along the gap. This time the block stays above the tray. Tari bends until his gray eyes are level with the paper. ‘The same block, the same gap,’ he says. ‘I wouldn't have guessed a fold could make that difference.’"
      "You placed the folded sheet across the wide gap; it held the block."
      :after #("crease-sheet")
      :reveal #(#(sheet support) #(block sheet))
      :pattern "test the folded bridge with ?thing")

    (Beat "fold-end" "finish-fold" will.id
      "Will studies the blue mark at the end of the folded bridge. ‘I can still see the color, and now I've got a crease to remember the test by.’ Farah gives the table a close look without touching it. The block remains on the folded sheet. Tari offers Will the board for later, and Will says he will take it when they clear the table."
      "The folded sheet and block remain across the wide gap."
      :after #("bridge-fold")
      :pattern "finish the folded test with ?thing")

    (Beat "choose-close" "choose-close" tari.id
      "You choose to leave the sheet flat and make the gap shorter. Tari puts a finger beside the near mark on the table. ‘We can move the right support here,’ he says. Farah nods. ‘Then we'll have changed the gap, not the paper.’ The support, sheet and block remain where they are while you look at the two marks."
      "You chose the shorter-gap test without moving the support."
      :after #("compare-tests") :group "bridge-choice"
      :pattern "choose the shorter gap with ?thing")

    (Beat "clear-sheet" "clear-sheet" farah.id
      "You lift the flat sheet off the supports and lay it in the tray beside the block. Farah points to the right support, now clear. ‘That one can slide. The other stays where it is.’ Will checks that the blue end of the sheet is not under the block. Tari holds his hand above the near mark, ready to show you where it goes."
      "You moved the flat sheet into the tray to clear the support."
      :after #("choose-close")
      :reveal #(#(sheet tray))
      :pattern "clear the support with ?thing")

    (Beat "shift-support" "shift-support" tari.id
      "You slide the right support from the wide mark to the near mark. Its wooden base makes a short scrape across the table. Tari watches the space between the supports shrink. ‘That's a lot less for the middle to cross,’ he says. The sheet and block remain in the tray, and the other support stays at the far end of the table."
      "You moved the right support to the near mark."
      :after #("clear-sheet")
      :reveal #(#(support near))
      :pattern "slide the support with ?thing")

    (Beat "set-close" "set-close" farah.id
      "You lift the flat sheet from the tray and lay it across the closer supports. More paper now rests beyond each end. Farah points to the middle. ‘Same sheet, still flat. Let's put the block where we put it before.’ Will looks at the blue mark and gives a small nod. The block is still in the tray."
      "You placed the flat sheet across the closer supports."
      :after #("shift-support")
      :reveal #(#(sheet support))
      :pattern "set the shorter bridge with ?thing")

    (Beat "test-close" "test-close" farah.id
      "You place the block in the middle of the flat sheet again. The paper dips a little, but the block stays put. Farah crouches beside the table and counts slowly to five. ‘Still there,’ she says. Tari checks from the other side. ‘I thought the block was at fault. Perhaps I should have looked at the gap.’ Will keeps his hands in his pockets."
      "On the closer supports, the flat sheet held the block."
      :after #("set-close")
      :reveal #(#(block sheet))
      :pattern "test the shorter bridge with ?thing")

    (Beat "close-end" "finish-close" farah.id
      "Farah points from the near mark to the wide mark. ‘That little move was enough for this block.’ Tari looks again at the flat sheet, then smiles at Will. ‘Your paint sample hasn't even got a fold in it.’ The block remains in the middle. Will says he wants to leave it there a little longer while he looks at the blue paint."
      "The flat sheet and block remain across the shorter gap."
      :after #("test-close")
      :pattern "finish the shorter test with ?thing")

    (Beat "farah-witness" "hear-farah" farah.id
      "Farah describes the first test with one hand held level. ‘The middle went down first. Then the block began to turn, and only after that did it slide into the tray.’ She had expected some dip, but not the quick little trip at the end. ‘If I'd closed my eyes at the wrong time, I might only have heard the tap.’"
      "Farah described what she saw in the first test."
      :after #("slip-block")
      :pattern "hear the first test from ?thing")

    (Beat "will-paint" "hear-will" will.id
      "Will says he painted the blue mark to see how the color looked on paper. He wanted to keep that end clear enough to compare it with another sample later. ‘A fold isn't the end of the world,’ he says, ‘but I wanted to decide where it went.’ He taps the edge of the board rather than touching the sheet."
      "Will explained why he wanted to be asked about his sample."
      :after #("remember-promise")
      :pattern "hear about the paint from ?thing")

    (Beat "tari-guess" "hear-tari" tari.id
      "Tari remembers why he made his first guess. ‘The block looked so small beside the sheet. I thought small meant the paper would hardly notice it.’ He holds his hands apart to show the original wide gap. ‘I didn't think enough about what was underneath the middle.’ Farah says she noticed the gap but still missed how far the block would slide."
      "Tari explained his earlier guess about the block."
      :after #("slip-block")
      :pattern "hear the guess from ?thing")
   )
  :rooms [street.id]
  :cast {tari.id street.id will.id street.id farah.id street.id}
  :props {table street.id
          tray table
          board table
          wide table
          near table
          support wide
          sheet support
          block tray}
  :local {table (Entity "feature" "the outdoor table" #("table")
                  "A small table beside the public path.")
          tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray beside the paper bridge.")
          board (Entity "feature" "the small board" #("board")
                  "A smooth board with room for the sheet.")
          wide (Entity "feature" "the wide mark" #("wide mark")
                 "A mark for the right support at the wide gap.")
          near (Entity "feature" "the near mark" #("near mark")
                 "A mark closer to the other end of the bridge.")
          support (Entity "feature" "the right support" #("support" "right support")
                    "A movable wooden support for one end of the sheet.")
          sheet (Entity "feature" "the paint sheet" #("sheet" "paint sheet")
                  "Will's paper sheet has a blue paint mark at one end.")
          block (Entity "feature" "the wooden block" #("block" "wooden block")
                  "A small wooden block for the bridge test.")}
  :fixtures [table tray board wide near support sheet block]
  :open-holders {table "on" tray "in" board "on" wide "on" near "on"
                 support "on" sheet "on"}
  :aliases {tari.id #("tari") will.id #("will") farah.id #("farah")}
  :answers {"where is the sheet" sheet-place
            "where is the block" block-place
            "where is the support" support-place
            "what shape is the sheet" sheet-shape
            "what was the promise" promise-state
            "what did i predict" prediction-state
            "what happened in the test" test-state}
  :village v))

(setv common #("catch the sheet with will"
               "predict the result with tari"
               "set the wide bridge with tari"
               "load the bridge with farah"
               "watch the block with farah"
               "recall the promise with will"
               "compare the tests with tari")
      fold-route #("choose the fold with tari"
                   "ask will about the fold"
                   "lay the sheet on the board with will"
                   "fold the sheet with will"
                   "test the folded bridge with tari"
                   "finish the folded test with will")
      close-route #("choose the shorter gap with tari"
                    "clear the support with farah"
                    "slide the support with tari"
                    "set the shorter bridge with farah"
                    "test the shorter bridge with farah"
                    "finish the shorter test with farah")
      extra #("hear the first test from farah"
              "hear about the paint from will"
              "hear the guess from tari"))

(setv walkthroughs
  {"fold-end" (+ common fold-route)
   "close-end" (+ common close-route)})

(setv optional-walkthroughs
  {"fold-end" (+ common extra fold-route)
   "close-end" (+ common extra close-route)})
