"A paper test outside the Maple First Aid Room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "maple-first-aid-room-basin-shelf-stock-slip")
      aid (v.fact "maple-first-aid-room")
      shelf (v.fact "maple-first-aid-room-basin-shelf")
      road (v.fact "maple-drive")
      elm (v.fact "elm-turn")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park"))

(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")))
(assert (and (= (slip.one "owner") aid.id)
             (= (slip.one "kept-at") shelf.id)
             (= (get shelf.fields "setting") "inside")))
(assert (and (slip.allowed? "shift" sami.id)
             (slip.allowed? "lend" sami.id)))
(assert (and (= (slip.attribute "base") "paper")
             (= (slip.attribute "count") "one")
             (= (get slip.fields "count") 5)))
(assert (and (= (road.attribute "access") "open")
             (in elm.id (road.targets "joins"))
             (= (aid.one "street") road.id)
             (in aid.id (sami.targets "works-at"))))

(setv entry-room road.id
      anchor-facts #("maple-first-aid-room-basin-shelf-stock-slip"
                     "maple-first-aid-room"
                     "maple-first-aid-room-basin-shelf"
                     "maple-drive"
                     "sami-park"
                     "tao-park"
                     "elm-turn")
      strip "edge-test-strip"
      board "edge-test-board"
      saucer "edge-test-saucer"
      tray "edge-test-tray")

(defn slip-place [w]
  (at-item w slip.id))

(defn strip-place [w]
  (at-item w strip))

(defn test-state [w]
  (cond
    (in "wet-trial" w.story)
    "On the dry board the strip slid with a breath. At the wet edge it held; the wet edge changed this test. That does not tell you what every piece of paper will do."
    (in "dry-trial" w.story)
    "The strip slid across the dry board with a breath. The wet edge has not been tested yet."
    (in "catch-strip" w.story)
    "Tao has the test strip. The two surfaces have not been compared yet."
    True
    "The strip is at the edge of the board. Nobody has compared the two surfaces yet."))

(defn plan-state [w]
  (cond
    (in "choose-loan" w.story)
    (+ "Sami and Tao chose a short loan to the visitor. " (slip-place w))
    (in "choose-tray" w.story)
    (+ "Sami and Tao chose the tray. " (slip-place w))
    (in "weigh-plans" w.story)
    (+ "A short loan and a place on the tray are both possible; neither has been chosen. " (slip-place w))
    True
    (+ "No plan has been chosen. " (slip-place w))))

(defn count-state [w]
  (if (in "read-count" w.story)
    "The slip records a count of five items. It is one slip, not five slips; Tao has read the count."
    "The slip records a count of five items. It is one slip, not five slips."))

(defn witness-state [w]
  (cond
    (in "wet-trial" w.story)
    "Tao saw the strip slide on the dry board and hold at the wet edge. Ask where the strip is to find its position now."
    (in "dry-trial" w.story)
    "Tao saw the strip slide on the dry board. He has not seen the wet-edge test yet."
    (in "catch-strip" w.story)
    "Tao saw the strip start toward the edge. He has not seen either test yet."
    True
    "Tao is trying to catch the strip before it reaches the wet edge."))

(setv story-type
  (connected-story
    "Tao's Breath and the Wet Edge"
    road.id
    "A gray slip is in Sami's hand, but another piece of paper is sliding toward a wet saucer. ‘It's the wind!’ Tao says, reaching too late. The saucer sits beside a dry board on Maple Drive, outside the Maple First Aid Room. Sami brought the Basin Shelf stock slip out to compare it with Tao's test paper. He wants the count to stay readable; Tao wants to show him what made the paper move."
    "Catch the test strip, compare the two surfaces, and help Sami choose where the stock slip should go."
    {"hand-end" #("slip-with-sami" "Sami holds the stock slip again. The test strip rests on the board.")
     "tray-end" #("slip-on-tray" "The stock slip rests in the dry tray. The test strip remains on the board.")}

    #((Beat "catch-strip" "catch-strip" strip
       "You catch the strip by one corner before it reaches the saucer. Tao takes it from your fingers and holds it up, his glasses slipping down his nose. ‘See? Wind,’ he says. Sami keeps the gray stock slip in his own hand. ‘Maybe,’ he answers. ‘Let's give that other paper a chance to tell us more.’"
       "The visitor caught the test strip; Tao holds it."
       :reveal #(#(strip tao.id))
       :pattern "rescue ?thing from the edge")

      (Beat "dry-trial" "dry-trial" tao.id
       "Tao lays the strip on the dry board and gives it a small breath. It slides a finger's width. ‘There,’ he says, pleased. Sami asks him to stop before it reaches the saucer again. You can see both ends of the strip on the board. A breath can move it here, but the other surface has not had its turn."
       "A breath moved the strip on the dry board."
       :after #("catch-strip")
       :reveal #(#(strip board))
       :pattern "try a dry breath with ?thing")

      (Beat "wet-trial" "wet-trial" strip
       "You press one end of the test strip onto the wet edge of the saucer. Tao gives it a breath like the first one. This time the end stays where you placed it, while the free end lifts and settles. ‘Oh,’ he says. ‘I thought the wind did all of it.’ Sami bends to see the dark line of water under the paper."
       "The wet edge held the test strip during the breath."
       :after #("dry-trial")
       :reveal #(#(strip saucer))
       :pattern "press ?thing to the wet edge")

      (Beat "lift-strip" "lift-strip" strip
       "You lift the strip by its dry end and lay it back on the board. A little dark mark remains at its other end. Tao leans close but doesn't rub it. ‘The water held it there,’ he says. ‘I was watching the bit that moved, not the bit that stayed.’ Sami turns his hand so the stock slip is farther from the saucer."
       "The visitor returned the test strip to the board."
       :after #("wet-trial")
       :reveal #(#(strip board))
       :pattern "lift ?thing from the wet edge")

      (Beat "weigh-plans" "weigh-plans" sami.id
       "Sami looks from the damp mark to his gray slip. ‘I'd like Tao to read the count without putting this on that wet edge,’ he says. Tao points to the dry tray, then offers another idea: Sami could lend the slip to you briefly, and you could hold it up. Sami considers both. The slip stays in his hand while you decide together."
       "Sami and Tao considered a loan or the dry tray."
       :after #("lift-strip")
       :pattern "weigh the two plans with ?thing")

      (Beat "choose-loan" "choose-loan" sami.id
       "You suggest the short loan. Sami nods. ‘All right. I'll lend it to you so Tao can see, then I'd like it back.’ Tao moves beside you, leaving the board and saucer where they are. Sami still has the slip; he has only agreed to the loan, and he waits for you to ask him to pass it over."
       "Sami chose a short loan; he still holds the slip."
       :after #("weigh-plans") :group "slip-plan"
       :pattern "choose the loan with ?thing")

      (Beat "lend-slip" "lend-slip" sami.id
       "Sami places the small oval slip in your hand. Its gray paper is light, and the edge feels smooth against your thumb. He keeps his hand clear while you bring it up for Tao to see. The damp test strip is still on the board; the stock slip has not touched either the board or the saucer."
       "Sami lent the stock slip to the visitor."
       :after #("choose-loan")
       :reveal #(#(slip.id "pack"))
       :pattern "ask ?thing to lend the slip")

      (Beat "read-hand" "read-hand" tao.id
       "You hold the slip up and Tao reads the count. ‘Five items,’ he says, then points to the one piece of gray paper in your hand. ‘One slip, five items. I nearly said five slips.’ Sami laughs. ‘That would make a very short shelf look crowded.’ Tao checks the count once more without touching the paper."
       "Tao read the count from the borrowed slip."
       :after #("lend-slip") :carry #(slip.id)
       :pattern "show the count to ?thing")

      (Beat "return-slip" "return-slip" sami.id
       "You pass the slip back to Sami. He takes it by the edge and holds it away from the saucer. Tao watches his hand rather than reaching across it. ‘Thanks for the loan,’ you say. ‘And for the test,’ Sami answers. The slip is no longer in your hand; Sami has it while Tao thinks about what to do with the test paper."
       "The visitor returned the slip to Sami."
       :after #("read-hand") :carry #(slip.id)
       :reveal #(#(slip.id sami.id))
       :pattern "return the slip to ?thing")

      (Beat "hand-end" "hand-end" tao.id
       "Tao looks at the little dark mark on the test strip. ‘I was right about a breath moving it on the board,’ he says, ‘but I missed the water holding it on the saucer.’ Sami lifts the hand holding the slip. ‘And I can still read this.’ Tao grins and leaves the test strip where it is."
       "Tao finished the hand-held comparison."
       :after #("return-slip")
       :pattern "finish the hand test with ?thing")

      (Beat "choose-tray" "choose-tray" sami.id
       "You point to the dry tray. Tao likes that he can read without anyone holding the slip in the air. Sami agrees to put it there himself, but first he wants a clear place to look at it beside the test strip. He still holds the stock slip. The choice has not moved it onto the board or the tray."
       "Sami chose the tray; he still holds the slip."
       :after #("weigh-plans") :group "slip-plan"
       :pattern "choose the tray with ?thing")

      (Beat "place-board" "place-board" sami.id
       "Sami lays the stock slip on the dry end of the board, well away from the saucer. The gray oval and the narrow test strip sit side by side without touching. Tao puts his hands behind his back and bends down to look. ‘The wet mark is only on our test paper,’ he says. Sami points out the count on the slip."
       "Sami placed the stock slip on the dry board."
       :after #("choose-tray")
       :reveal #(#(slip.id board))
       :pattern "set the slip on the board with ?thing")

      (Beat "read-count" "read-count" tao.id
       "Tao follows Sami's finger with his eyes. ‘Five items,’ he reads. Then he looks at the single gray oval. ‘Not five slips. I nearly counted the paper as the things on it.’ Sami smiles. ‘That's why I wanted another pair of eyes.’ Tao reads the number again, quietly this time, with his hands still behind him."
       "Tao read the count while the slip was on the board."
       :after #("place-board")
       :pattern "read the board with ?thing")

      (Beat "move-tray" "move-tray" sami.id
       "Sami lifts the slip from the board and sets it in the dry tray. Its gray edge lies flat against the pale bottom. The test strip stays on the board, and the saucer stays beside it. Tao looks between the two pieces of paper. ‘Now I can see which is which without moving either one,’ he says."
       "Sami moved the stock slip from the board to the tray."
       :after #("read-count")
       :reveal #(#(slip.id tray))
       :pattern "ask ?thing to place the slip in the tray")

      (Beat "tray-end" "tray-end" tao.id
       "Tao rests his chin on his hand, looking at the tray. ‘The paper on the board moved when I blew,’ he says. ‘The end on the wet saucer didn't. I wouldn't have guessed that from the first look.’ Sami leaves the slip in the tray for the moment. Tao gives the board a little room and smiles at him."
       "Tao finished the tray comparison."
       :after #("move-tray")
       :pattern "finish the tray test with ?thing")

      (Beat "shelf-story" "shelf-story" sami.id
       "‘The slip belongs with the Basin Shelf inside,’ Sami says. ‘I brought it out for this little comparison. The shelf is high, and the slip tells me a count of five items.’ He taps his own sleeve rather than the paper. ‘One small slip can tell you about more than one thing. That's useful, as long as we read it closely.’"
       "Sami explained where the slip is kept and what it counts."
       :pattern "ask ?thing about the basin shelf")

      (Beat "tao-guess" "tao-guess" tao.id
       "Tao pushes his glasses up. ‘I saw the strip start to go toward the saucer and thought it was the wind. I didn't look at the edge of the saucer first.’ He makes a little breath against his palm. ‘A breath can move paper, so it sounded right to me. But an idea that sounds right still needs testing.’"
       "Tao explained his first guess."
       :after #("catch-strip")
       :pattern "ask ?thing about the first guess")

      (Beat "saucer-edge" "saucer-edge" saucer
       "You trace the outside of the saucer with one finger, keeping clear of the paper. A thin line of water shines along the edge nearest the board. Tao says he had set the saucer down after a little water spilled from his cup. ‘I saw the paper coming,’ he says, ‘but I didn't notice that line until Sami pointed it out.’"
       "The visitor found the line of water on the saucer."
       :after #("catch-strip")
       :pattern "trace the wet line on ?thing")

      (Beat "sami-paper" "sami-paper" sami.id
       "Sami holds a finger and thumb a little apart. ‘The stock slip is light paper. I don't need it to be heavy; I need to be able to read it when I count.’ He glances toward the saucer. ‘Your test strip can get a mark on it. I'd rather not use the stock slip to find out what water does.’"
       "Sami explained why he wanted a separate test strip."
       :pattern "ask ?thing about the paper")

      (Beat "tao-breath" "tao-breath" tao.id
       "Tao shows you the small breath he used, holding his palm in front of his mouth. ‘Not a great big blow,’ he says. ‘I wanted to see a little move, not send the paper across the street.’ He tries the same breath again against his hand. His hair hardly moves, and he laughs at the straight face Sami makes."
       "Tao showed the kind of breath he used."
       :after #("dry-trial")
       :pattern "ask ?thing about the small breath")

      (Beat "tao-difference" "tao-difference" tao.id
       "‘The board and the saucer aren't the same,’ Tao says. ‘The strip was on dry wood for one breath and at a wet edge for the other.’ He holds his hands apart to show the two places. ‘I can't tell you everything about the wind from that. I can tell you what I saw in those two tries.’ Sami gives him a quick smile."
       "Tao compared the two trials."
       :after #("wet-trial")
       :pattern "compare the two tries with ?thing"))

    :rooms [road.id elm.id]
    :cast {sami.id road.id tao.id road.id}
    :props {slip.id sami.id
            strip board
            board road.id
            saucer road.id
            tray road.id}
    :local {strip (Entity "feature" "test strip" #("strip" "paper strip")
                    "A narrow piece of test paper, separate from the gray stock slip.")
            board (Entity "feature" "dry board" #("board")
                    "A small board with a dry surface beside the saucer.")
            saucer (Entity "feature" "wet saucer" #("saucer")
                     "A saucer with a thin line of water along its edge.")
            tray (Entity "feature" "dry tray" #("tray")
                   "A shallow dry tray beside the board.")}
    :fixtures [slip.id strip board saucer tray]
    :open-holders {board "on" saucer "on" tray "in"}
    :aliases {sami.id #("sami") tao.id #("tao")
              slip.id #("stock slip" "slip")}
    :answers {"where is the stock slip" slip-place
              "where is the test strip" strip-place
              "what did the test show" test-state
              "what is the plan" plan-state
              "what does the slip count" count-state
              "what did tao see" witness-state}
    :village v))

(setv common
  #("rescue test strip from the edge"
    "where is the test strip"
    "try a dry breath with tao"
    "where is the test strip"
    "press test strip to the wet edge"
    "where is the test strip"
    "what did the test show"
    "lift test strip from the wet edge"
    "where is the test strip"
    "weigh the two plans with sami"
    "where is the stock slip"))

(setv walkthroughs
  {"hand-end"
   (+ common
      #("choose the loan with sami"
        "what is the plan"
        "where is the stock slip"
        "ask sami to lend the slip"
        "where is the stock slip"
        "show the count to tao"
        "where is the stock slip"
        "return the slip to sami"
        "where is the stock slip"
        "finish the hand test with tao"))
   "tray-end"
   (+ common
      #("choose the tray with sami"
        "what is the plan"
        "where is the stock slip"
        "set the slip on the board with sami"
        "where is the stock slip"
        "read the board with tao"
        "where is the stock slip"
        "ask sami to place the slip in the tray"
        "where is the stock slip"
        "finish the tray test with tao"))})

(setv optional-common
  #("rescue test strip from the edge"
    "ask sami about the basin shelf"
    "ask sami about the paper"
    "ask tao about the first guess"
    "trace the wet line on wet saucer"
    "go to elm turn"
    "go to maple drive"
    "where is the test strip"
    "try a dry breath with tao"
    "ask tao about the small breath"
    "where is the test strip"
    "press test strip to the wet edge"
    "where is the test strip"
    "compare the two tries with tao"
    "what did tao see"
    "lift test strip from the wet edge"
    "where is the test strip"
    "weigh the two plans with sami"
    "what does the slip count"
    "where is the stock slip"))

(setv optional-walkthroughs
  {"hand-end"
   (+ optional-common
      #("choose the loan with sami"
        "what is the plan"
        "ask sami to lend the slip"
        "where is the stock slip"
        "show the count to tao"
        "return the slip to sami"
        "where is the stock slip"
        "finish the hand test with tao"))
   "tray-end"
   (+ optional-common
      #("choose the tray with sami"
        "what is the plan"
        "set the slip on the board with sami"
        "where is the stock slip"
        "read the board with tao"
        "what does the slip count"
        "ask sami to place the slip in the tray"
        "where is the stock slip"
        "finish the tray test with tao"))})
