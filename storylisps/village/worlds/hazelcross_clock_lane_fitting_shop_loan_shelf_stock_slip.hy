"Rosa's green slip and Femi's turning sheet."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "clock-lane-fitting-shop-loan-shelf-stock-slip")
      shop (v.fact "clock-lane-fitting-shop")
      shelf (v.fact "clock-lane-fitting-shop-loan-shelf")
      road (v.fact "clock-lane")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega"))

(assert (and (= (get slip.fields "count") 8)
             (= (slip.attribute "base") "paper")))
(assert (and (= (slip.one "owner") shop.id)
             (= (slip.one "kept-at") shelf.id)))
(assert (and (slip.allowed? "shift" rosa.id)
             (in rosa.id (shop.targets "stewards"))))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (shop.one "street") road.id)
             (= (shelf.one "building") shop.id)
             (in femi.id (rosa.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("clock-lane-fitting-shop-loan-shelf-stock-slip"
                     "clock-lane-fitting-shop"
                     "clock-lane-fitting-shop-loan-shelf"
                     "clock-lane"
                     "rosa-dale"
                     "femi-blake"
                     "inez-vega")
      board "loan-turn-board"
      patch "loan-turn-patch"
      tray "loan-turn-tray"
      sheet "loan-turn-sheet"
      bundle "loan-turn-bundle")

(defn slip-place [w] (at-item w slip.id))
(defn sheet-place [w] (at-item w sheet))
(defn bundle-place [w] (at-item w bundle))

(defn mistake-state [w]
  (cond
    (in "turn-sheet" w.story)
      "Femi first took the back of the sheet for the front. Turning it showed the arrow on the other side."
    (in "notice-arrow" w.story)
      "Inez noticed that the arrow Femi expected was not on the side they could see."
    (in "catch-sheet" w.story)
      "The sheet slipped to the patch. Femi still thinks the side he saw is the front."
    True "Femi has not yet had a chance to show you the side he thinks is the front."))

(defn waiting-state [w]
  (cond
    (in "count-end" w.story)
      "The count was finished before the clock sounded. Inez's test of the sheet has to wait."
    (in "sheet-end" w.story)
      "Inez tested the sheet before the clock sounded. Rosa's count has to wait."
    (in "choose-count" w.story)
      "Rosa's count comes first; Inez's test will wait. The choice itself has not moved either paper."
    (in "choose-sheet" w.story)
      "Inez's test comes first; Rosa's count will wait. The choice itself has not moved either paper."
    True "Neither errand has been chosen to go first."))

(defn count-state [w]
  (cond
    (in "count-parts" w.story)
      "Rosa counted eight items in the bundle against the eight on the slip."
    (in "bring-bundle" w.story)
      "Rosa has set out the bundle, but has not counted it with you yet."
    (in "weigh-errands" w.story)
      "The slip says eight. Rosa has not yet checked the bundle against it."
    True "The slip records eight items. No count has been made in this visit."))

(defn test-state [w]
  (cond
    (in "test-corner" w.story)
      "Inez tested the sheet at the tray and found the arrow on the side she needs."
    (in "turn-sheet" w.story)
      "The arrow has been found, but Inez has not tested the sheet at the tray."
    True "Inez has not tested the sheet."))

(setv story-type
  (connected-story
    "The Green Slip and the Turning Sheet"
    road.id
    "A gust lifts the corner of Femi's paper sheet on Clock Lane. He catches one edge, but the other slides toward the curb. Inez reaches for it and stops. Rosa stands by the fitting shop with a green stock slip and a bundle. The clock will sound soon, and both errands need a little of the same short time."
    "Help the three neighbors discover what is wrong with the sheet, then choose which errand can be finished before the clock sounds."
    {"count-end" #("count-first" "The eight items have been checked; Inez's test must wait.")
     "sheet-end" #("sheet-first" "Inez has tested her sheet; Rosa's count must wait.")}
    #(
      (Beat "meet-rosa" "meet-rosa" rosa.id
        "Rosa braces the bundle against her coat. ‘That sheet is going,’ she says softly. Femi has one finger on a corner and looks as if he would rather have another hand than advice. Inez holds her own hands clear. ‘I need to see which way it faces,’ she says. The green slip rests in Rosa's hand beside the bundle."
        "Rosa drew attention to the slipping sheet."
        :pattern "hear the gust with ?thing")

      (Beat "catch-sheet" "catch-sheet" femi.id
        "You catch the loose edge with Femi, but a gust lifts the other side. Together you guide the sheet down onto a clear patch beside the path. It lands flat, without a tear. ‘That's the front,’ Femi says, pointing at the upper side. Inez bends to see it. A little grit has caught along one edge, but the corner is still square."
        "The sheet moved from the board to the patch."
        :after #("meet-rosa")
        :reveal #(#(sheet patch))
        :pattern "catch the sheet with ?thing")

      (Beat "notice-arrow" "notice-arrow" inez.id
        "Inez follows the edge with a finger, then stops. ‘Where's the arrow you told me about?’ Femi looks down. The side he called the front has a faint fold but no arrow. He gives a short laugh. ‘I was so sure. I may have turned it over when I brought it out.’ Inez asks him not to guess which side she should use."
        "Inez found that the visible side had no arrow."
        :after #("catch-sheet")
        :pattern "find the arrow with ?thing")

      (Beat "turn-sheet" "turn-sheet" femi.id
        "You and Femi lift the sheet by opposite corners, turn it, and set it on the board. A dark arrow now points toward the square corner. ‘There it is,’ he says. He rubs a little grit from his thumb rather than from the paper. Inez smiles, but keeps her hands at her sides. Finding the arrow is not the same as testing the sheet."
        "The sheet was turned and moved onto the board."
        :after #("notice-arrow")
        :reveal #(#(sheet board))
        :pattern "turn the sheet with ?thing")

      (Beat "hear-deadline" "hear-deadline" inez.id
        "Inez points along the lane. ‘When the clock sounds, I have to leave for an appointment. I'd like to try that corner before I go.’ She has a piece of cloth to work on later and wants the paper as a guide. Femi says he can wait with the sheet if he has to, but he would like to know whether it helps her."
        "Inez explained why she wants to test the sheet soon."
        :after #("turn-sheet")
        :pattern "hear the appointment from ?thing")

      (Beat "weigh-errands" "weigh-errands" rosa.id
        "Rosa opens her hand enough to show the green slip. ‘It says eight items. I brought the shelf bundle out to count against it, and I need to finish before the clock sounds too.’ She looks from the board to Inez. ‘I can't give both jobs the time they need now. Will you help us decide which one waits?’ The papers stay where they are."
        "Rosa asked the visitor to choose which errand comes first."
        :after #("hear-deadline")
        :pattern "weigh the errands with ?thing")

      (Beat "choose-count" "choose-count" rosa.id
        "You choose the count. Rosa nods, though she looks across at Inez before she speaks. ‘All right. Let's find out whether these agree while there's time.’ Inez folds her arms loosely. She will have to try the sheet after her appointment. Femi offers to stay with it. Rosa has not put down the slip or opened the bundle yet."
        "The count was chosen first; no object moved."
        :after #("weigh-errands") :group "errand-choice"
        :pattern "choose the count with ?thing")

      (Beat "lay-slip" "lay-slip" rosa.id
        "Rosa sets the green stock slip on a clear end of the board, beside Femi's sheet. Its rounded edge lies flat against the wood. ‘Eight,’ she reads, touching the board just below the paper. ‘That's the number to compare, not a count we've done today.’ You can see both the slip and the sheet without taking either from anyone."
        "Rosa placed the actual stock slip on the board."
        :after #("choose-count")
        :reveal #(#(slip.id board))
        :pattern "lay the slip with ?thing")

      (Beat "bring-bundle" "bring-bundle" rosa.id
        "Rosa lowers the bundle onto the shallow tray. There is a soft wooden clatter as she opens it and spreads the pieces far enough apart to see their ends. ‘I brought these from the Loan Shelf for the count,’ she says. She leaves the green slip on the board, where you can both read it, and asks you to point as she counts."
        "Rosa set the bundle on the tray."
        :after #("lay-slip")
        :reveal #(#(bundle tray))
        :pattern "spread the bundle with ?thing")

      (Beat "count-parts" "count-parts" rosa.id
        "You point to the pieces one by one as Rosa counts aloud. At seven she stops, smiles, and checks the piece under her sleeve. ‘Eight. I nearly counted that end twice.’ The bundle has eight items, matching the number on the slip. She leaves the pieces spread on the tray for a moment, so you can see how she reached the number."
        "Rosa counted eight items against the slip."
        :after #("bring-bundle")
        :pattern "count the pieces with ?thing")

      (Beat "count-end" "count-end" inez.id
        "The clock sounds as Rosa finishes. Inez picks up her bag, not the sheet. ‘I'll try it after my appointment,’ she tells Femi. He stays beside the board, where the arrow and the green slip are both visible. Rosa can see the counted pieces on the tray. Inez looks back once at the square corner. ‘We found the right side, anyway.’"
        "The count finished before the clock; the sheet test waits."
        :after #("count-parts")
        :pattern "send the count ahead with ?thing")

      (Beat "choose-sheet" "choose-sheet" inez.id
        "You choose Inez's test. She lets out a breath. ‘Good. I'd rather find a wrong corner now than cut my cloth by it later.’ Rosa closes her hand around the slip. She can count the bundle after the clock sounds. Femi does not move the sheet yet; he asks Inez where she would like to try it."
        "The sheet test was chosen first; no object moved."
        :after #("weigh-errands") :group "errand-choice"
        :pattern "choose the sheet with ?thing")

      (Beat "place-sheet" "place-sheet" femi.id
        "At Inez's request, you and Femi move the sheet from the board to the shallow tray. You keep the arrow side up. The tray's edge holds one corner against the breeze, while the square corner stays in clear view. Femi draws his hand away. ‘Try it without me turning it again,’ he says. Inez reaches toward the corner."
        "The sheet moved from the board to the tray."
        :after #("choose-sheet")
        :reveal #(#(sheet tray))
        :pattern "set the sheet with ?thing")

      (Beat "test-corner" "test-corner" inez.id
        "Inez lays her cloth beside the sheet and follows the arrow to the square corner. She folds the cloth against the paper, then opens it again. ‘That gives me the line I wanted.’ Femi grins at the tray. The side he first called the front would have sent her looking the wrong way; turning it before this test saved her a guess."
        "Inez tested the arrow and corner at the tray."
        :after #("place-sheet")
        :pattern "test the corner with ?thing")

      (Beat "mark-fold" "mark-fold" femi.id
        "Femi makes a small pencil mark on the cloth where Inez asks, while she keeps its edge against the paper. He lifts the pencil and lets her check the mark. ‘There,’ she says. ‘I can use that when I get back.’ The sheet remains on the tray, arrow up. Rosa watches with the slip and bundle still in her hands."
        "Femi marked Inez's cloth at her direction."
        :after #("test-corner")
        :pattern "mark the fold with ?thing")

      (Beat "sheet-end" "sheet-end" rosa.id
        "The clock sounds. Inez gathers her cloth for her appointment, leaving the sheet on the tray with Femi. Rosa opens her hand and looks at the green slip. ‘The count can wait until she gets back,’ she says. ‘Now we know her line works before she cuts.’ Femi rests one hand on the tray's edge, clear of the arrow."
        "Inez tested the sheet before the clock; Rosa's count waits."
        :after #("mark-fold")
        :pattern "leave the count waiting with ?thing")

      (Beat "slip-detail" "slip-detail" rosa.id
        "Rosa describes the slip she brought from the Loan Shelf: small, green paper, with a plain face and a rounded edge. ‘The shop owns it. I'm allowed to shift it, and I brought it out so we could compare the number with the bundle.’ She gives you a quick smile. ‘A number on paper is useful, but it doesn't count the pieces for us.’"
        "Rosa explained the slip and why she brought it out."
        :after #("weigh-errands")
        :pattern "hear the slip story from ?thing")

      (Beat "mistake-detail" "mistake-detail" femi.id
        "Femi looks a little uncomfortable. ‘I saw the fold and thought I knew which side I was looking at. I didn't look for the arrow first.’ He holds up his empty hands. ‘Inez was right to ask. A square corner can look much the same from either side.’ His laugh is warm, and Inez gives him a small nod."
        "Femi explained his earlier mistake."
        :after #("notice-arrow")
        :pattern "hear the mistake from ?thing")

      (Beat "appointment-detail" "appointment-detail" inez.id
        "‘I don't want to arrive with my mind still on a piece of cloth,’ Inez says. ‘I'd like to know whether the paper gives me the line I need.’ She smooths her sleeve. ‘If there isn't time, Femi can keep the sheet until I come back. It won't be lost, but I won't be able to try it before I leave.’"
        "Inez explained what waiting would mean to her."
        :after #("hear-deadline")
        :pattern "hear the waiting plan from ?thing")

      (Beat "number-detail" "number-detail" rosa.id
        "‘The slip is for the shelf count,’ Rosa says. ‘It says eight items. I want to compare that number with the bundle, not change the number because I like the sound of it.’ She taps her boot lightly on the paving. ‘If the count has to wait, the bundle can wait with me. I can do the work when there's time.’"
        "Rosa explained the purpose of the count."
        :after #("weigh-errands")
        :pattern "hear the number from ?thing")

      (Beat "corner-detail" "corner-detail" femi.id
        "Femi holds his thumb and finger at a right angle. ‘I made the paper corner square so Inez could set an edge against it. The arrow tells her which way I meant it to face.’ He lowers his hand. ‘A good mark doesn't help much if I tell her to use the back. I'm glad she asked me to show her.’"
        "Femi explained the arrow and square corner."
        :after #("notice-arrow")
        :pattern "hear the corner story from ?thing")

      (Beat "cloth-detail" "cloth-detail" inez.id
        "Inez lifts an edge of her cloth. ‘I want a line I can find again after I fold this. I don't need Femi to cut it for me.’ She lets the edge fall. ‘He knows how to make a square corner, and I know where I want it on the cloth. That's why I asked for his paper guide.’"
        "Inez explained what she wants from the guide."
        :after #("turn-sheet")
        :pattern "hear the cloth plan from ?thing")
      )
    :rooms [road.id shop.id]
    :cast {rosa.id road.id femi.id road.id inez.id road.id}
    :props {slip.id rosa.id
            board road.id patch road.id tray road.id
            sheet board bundle rosa.id}
    :local {board (Entity "feature" "the low board" #("board")
                    "A low wooden board with room for papers.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low edge.")
            sheet (Entity "feature" "Femi's paper sheet" #("sheet" "paper sheet")
                    "A paper guide with a square corner and an arrow on one side.")
            bundle (Entity "feature" "the shelf bundle" #("bundle" "pieces")
                     "A bundle of small wooden items brought out for the shelf count.")}
    :fixtures [slip.id board patch tray sheet bundle]
    :open-holders {board "on" patch "on" tray "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")
              slip.id #("stock slip" "green slip")}
    :answers {"where is the stock slip" slip-place
              "where is the sheet" sheet-place
              "where is the bundle" bundle-place
              "what did femi mistake" mistake-state
              "which errand waits" waiting-state
              "what has rosa counted" count-state
              "what has inez tested" test-state}
    :village v))

(setv common
  #("hear the gust with rosa"
    "where is the sheet"
    "where is the stock slip"
    "where is the bundle"
    "what did femi mistake"
    "which errand waits"
    "catch the sheet with femi"
    "where is the sheet"
    "what did femi mistake"
    "find the arrow with inez"
    "what did femi mistake"
    "where is the sheet"
    "turn the sheet with femi"
    "where is the sheet"
    "what did femi mistake"
    "hear the appointment from inez"
    "weigh the errands with rosa"
    "which errand waits"
    "what has rosa counted"
    "what has inez tested"))

(setv count-route
  #("choose the count with rosa"
    "which errand waits"
    "where is the stock slip"
    "where is the sheet"
    "lay the slip with rosa"
    "where is the stock slip"
    "where is the bundle"
    "spread the bundle with rosa"
    "where is the bundle"
    "what has rosa counted"
    "count the pieces with rosa"
    "what has rosa counted"
    "send the count ahead with inez"))

(setv sheet-route
  #("choose the sheet with inez"
    "which errand waits"
    "where is the sheet"
    "where is the stock slip"
    "set the sheet with femi"
    "where is the sheet"
    "what has inez tested"
    "test the corner with inez"
    "what has inez tested"
    "mark the fold with femi"
    "leave the count waiting with rosa"))

(setv walkthroughs
  {"count-end" (+ common count-route)
   "sheet-end" (+ common sheet-route)})

(setv optional-walkthroughs
  {"count-end"
    (+ common
       #("go to clock lane fitting shop"
         "go to clock lane"
         "hear the slip story from rosa"
         "hear the mistake from femi"
         "hear the waiting plan from inez"
         "hear the number from rosa"
         "hear the corner story from femi"
         "hear the cloth plan from inez")
       count-route)
   "sheet-end"
    (+ common
       #("hear the waiting plan from inez"
         "hear the corner story from femi"
         "hear the cloth plan from inez")
       #("choose the sheet with inez"
         "which errand waits"
         "where is the sheet"
         "set the sheet with femi"
         "where is the sheet"
         "test the corner with inez"
         "what has inez tested"
         "hear the slip story from rosa"
         "hear the mistake from femi"
         "hear the number from rosa"
         "mark the fold with femi"
         "leave the count waiting with rosa"))})
