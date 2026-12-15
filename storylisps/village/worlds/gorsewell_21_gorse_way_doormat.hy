"A paper strip makes Lou's mat plan much too long."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-21-gorse-way-doormat")
      home (v.fact "gorsewell-21-gorse-way")
      street (v.fact "gorse-way")
      road (v.fact "well-steps")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      board "mat-paper-board"
      strip "mat-paper-strip"
      zero "mat-paper-start-line"
      sheet "mat-paper-sheet"
      oval-spot "mat-paper-oval-spot"
      fold-spot "mat-paper-fold-spot"
      tray "mat-paper-tray"
      scraps "mat-paper-scraps")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (= (mat.attribute "face") "plain")))
(assert (= (mat.one "owner") home.id))
(assert (and (= (get home.fields "access") "family")
             (= (get mat.fields "slot") "floor")
             (not (mat.allowed? "shift" lou.id))))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (< (get kit.fields "age") (get lou.fields "age"))
             (in kit.id (lou.targets "child"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-21-gorse-way-doormat"
                     "gorsewell-21-gorse-way"
                     "gorse-way"
                     "lou-hart"
                     "kit-hart"
                     "well-steps"))

(defn reading-state [w]
  (cond
    (in "work-length" w.story)
      "The strip runs from five to fifty five. That makes fifty centimetres, not fifty five metres."
    (in "find-start" w.story)
      "Kit found the five at the starting end. Lou's reading used fifty five as if the strip began at zero, and called centimetres metres."
    (in "repeat-reading" w.story)
      "Lou repeated the reading: fifty five metres. Kit has not yet shown them the starting mark."
    True
      "Lou has called the strip fifty five metres long. Nobody has repeated the reading yet."))

(defn choice-state [w]
  (cond
    (in "choose-oval" w.story)
      "Lou chose an oval paper pattern. The choice itself did not move the sheet."
    (in "choose-guide" w.story)
      "Kit chose a folded measuring guide. The choice itself did not move the sheet."
    True
      "The sheet is not yet promised to either idea."))

(defn paper-state [w]
  (cond
    (in "fold-guide" w.story)
      "The sheet is folded into a guide on the folding spot."
    (in "cut-oval" w.story)
      "The sheet is cut into an oval on the oval spot. Its scraps are separate."
    (in "draw-oval" w.story)
      "An oval is drawn on the sheet, but the sheet has not been cut."
    True
      "The sheet is still whole and flat."))

(defn scrap-state [w]
  (if (in "cut-oval" w.story)
      (at-item w scraps)
      "There are no scraps from the sheet yet."))

(defn mat-state [w]
  "The plain coir mat is kept on the floor at 21 Gorse Way. Nobody has moved it for this paper work.")

(setv story-type
  (connected-story
    "Kit and the Fifty Five Metres"
    street.id
    "‘Fifty five metres!’ Lou says. Kit looks from the strip in their hand to the length of Gorse Way. The strip is no longer than his arm. On a board beside them lies one large sheet of paper. Lou wants a paper pattern for their oval doormat; Kit wants a little guide for reading a measuring strip. First, somebody has to make sense of that enormous number."
    "Find out how Lou got the number, then use the sheet for one of the two ideas."
    {"oval-end" #("oval-pattern" "The paper oval rests on the board, with its scraps in the tray.")
     "guide-end" #("folded-guide" "The folded guide rests on the board, ready for Kit to use.")}
    #(
      (Beat "notice-ends" "notice-ends" kit.id
        "Kit holds his arms out, then brings them in until his hands are about as far apart as the ends of the strip. ‘Fifty five metres?’ he asks quietly. Lou follows his hands with their eyes and begins to laugh. ‘That would reach a long way down the street.’ Kit does not laugh yet. He wants to know where the number came from."
        "Kit noticed that the spoken length does not fit the strip."
        :pattern "notice the ends with ?thing")

      (Beat "hear-number" "hear-number" lou.id
        "Lou sets the strip on the board beside the paper. ‘I saw fifty five at the far end and said metres. I was thinking about a big piece of paper, not looking at the words.’ They point at the fine marks. ‘I want a paper oval to take inside and compare with our mat, but not one that reaches the next street.’"
        "Lou explained the reading and wants a paper oval."
        :after #("notice-ends")
        :reveal #(#(strip board))
        :pattern "hear the big number from ?thing")

      (Beat "repeat-reading" "repeat-reading" lou.id
        "You ask Lou to do it again. They follow the strip from its first end to the other, stop at fifty five and say, ‘Fifty five metres.’ The little word by the numbers is centimetres. Lou sees it when you point, but still thinks the strip is fifty five centimetres long. Kit bends close to its first end."
        "Lou reproduced the wrong reading."
        :after #("hear-number")
        :pattern "repeat the reading with ?thing")

      (Beat "find-start" "find-start" kit.id
        "‘It starts at five,’ Kit says. He keeps one finger beside the first number and points with the other at fifty five. ‘You can't count those first five. They aren't on this bit.’ Lou opens their mouth, stops, and looks again. ‘You're right. I read the last number, not the length between the ends.’ Kit's quiet smile gets wider."
        "Kit found the five at the starting end."
        :after #("repeat-reading")
        :pattern "find the starting mark with ?thing")

      (Beat "slide-strip" "slide-strip" kit.id
        "Kit asks you to slide the strip onto the start line on the board. You move it so that its five sits at the line. Kit holds one end while Lou follows the marks to fifty five. The strip hasn't grown; the line simply makes its starting place easy to see. ‘Now count from here,’ Kit says."
        "The visitor slid the strip onto the start line."
        :after #("find-start")
        :reveal #(#(strip zero))
        :pattern "slide the strip with ?thing")

      (Beat "work-length" "work-length" lou.id
        "Lou counts on from five. ‘Ten, twenty, thirty, forty, fifty. That makes fifty centimetres from end to end.’ They tap the little word by the numbers. ‘And centimetres, not metres. Two mistakes in one breath!’ Kit says he nearly missed the word too. Lou thanks him for looking at the starting end instead of accepting their answer."
        "Lou counted the actual fifty centimetres."
        :after #("slide-strip")
        :pattern "work out the length with ?thing")

      (Beat "compare-ideas" "compare-ideas" kit.id
        "Kit folds his hands to show a small guide that could fit in a pocket. It could have a start line and a reminder to count the space between two marks. Lou spreads their hands for an oval pattern instead. ‘I can compare it with the mat inside,’ they say. There is only one large sheet. Both wait for your suggestion."
        "Kit and Lou offered two uses for the one sheet."
        :after #("work-length")
        :pattern "compare the ideas with ?thing")

      (Beat "choose-oval" "choose-oval" lou.id
        "You suggest the oval. Lou nods, pleased. ‘A paper pattern first, then I can see how close it is to the mat. I won't know that just by looking at the paper out here.’ Kit offers to watch the marks while Lou draws. The sheet stays flat where it is; nobody has drawn or cut it yet."
        "Lou chose the oval; the sheet is still whole."
        :after #("compare-ideas")
        :group "paper-choice"
        :pattern "choose the oval with ?thing")

      (Beat "draw-oval" "draw-oval" sheet
        "You hold the sheet flat while Lou makes light pencil marks. They use the strip to help space the marks, then join them in a broad oval. Kit points out a place where the curve goes a little flat. Lou rubs that part away and draws it again. The line is only a first shape; the paper is still whole."
        "Lou drew an oval on the sheet."
        :after #("choose-oval")
        :pattern "draw the oval on ?thing")

      (Beat "cut-oval" "cut-oval" lou.id
        "Lou takes scissors from their satchel and cuts along the pencil line while you keep the paper from sliding. Kit catches the loose edges. Lou lays the same sheet, now an oval, on the oval spot; Kit puts the cut scraps in the tray. The scissors make one last little cut. ‘That curve is better,’ Kit says, touching the air above it."
        "Lou cut the sheet into an oval; the scraps went into the tray."
        :after #("draw-oval")
        :reveal #(#(sheet oval-spot) #(scraps tray))
        :pattern "cut the oval with ?thing")

      (Beat "compare-oval" "compare-oval" kit.id
        "Kit holds the strip beside the paper oval without moving either away from the board. He counts the spaces between the marks rather than calling out the last number. Lou checks his count and finds the same length. ‘The mat may not be just like my drawing,’ they say. ‘I'll compare it inside before I use this as a pattern.’"
        "Kit and Lou compared the paper oval with the strip."
        :after #("cut-oval")
        :pattern "compare the oval with ?thing")

      (Beat "oval-end" "oval-end" lou.id
        "Lou lets the paper oval rest on the board for a moment. They look toward home, then at Kit. ‘I nearly made a pattern for a mat as long as the street.’ Kit gives the tray a little tap. ‘You'd have needed more paper.’ Lou laughs and leaves the scraps beside the oval while they put their scissors away."
        "The oval pattern remains on the board."
        :after #("compare-oval")
        :pattern "finish the oval with ?thing")

      (Beat "choose-guide" "choose-guide" kit.id
        "You suggest Kit's guide. He grins and shows Lou how small he hopes to fold it. ‘A line for the start, and a place to write the two numbers.’ Lou turns the idea over in their mind. ‘I could use that myself,’ they say. The sheet remains flat on the board; Kit has not folded it yet."
        "Kit chose the guide; the sheet is still whole."
        :after #("compare-ideas")
        :group "paper-choice"
        :pattern "choose the guide with ?thing")

      (Beat "fold-guide" "fold-guide" kit.id
        "You hold one edge of the sheet while Kit brings the other across. He presses the fold with his palm, then folds it again until the paper is small enough for his pocket. He sets the folded sheet on the folding spot. Lou runs a finger along the crease. No paper has been cut away, and the tray remains empty."
        "Kit folded the sheet and set it on the folding spot."
        :after #("choose-guide")
        :reveal #(#(sheet fold-spot))
        :pattern "fold the guide with ?thing")

      (Beat "mark-guide" "mark-guide" lou.id
        "Lou draws a short start line on the folded paper. Kit asks for two spaces beside it, one for each end number, and Lou adds them. ‘Don't write fifty five metres in both,’ he says. Lou pretends to hide the pencil, then writes five and fifty five in the spaces. Beneath them they write fifty centimetres."
        "Lou marked the folded guide with the two ends and their difference."
        :after #("fold-guide")
        :pattern "mark the guide with ?thing")

      (Beat "test-guide" "test-guide" kit.id
        "Kit points at the start line on the guide, then at the five on the strip. He reads the two numbers Lou wrote and counts the length between them. ‘Fifty centimetres.’ Lou tries from the far end this time and gets the same answer. The folded paper stays on its spot while Kit presses down a corner that wants to open."
        "Kit tested the guide against the strip."
        :after #("mark-guide")
        :pattern "test the guide with ?thing")

      (Beat "guide-end" "guide-end" kit.id
        "Kit leaves the guide folded on the board and slips a finger under its top edge to show Lou where it opens. ‘Next time, start here,’ he says. Lou gives him the pencil so he can add a small arrow. It points to the start line, not the last number. The large sheet has become a little guide without losing a scrap."
        "The folded guide remains on the board."
        :after #("test-guide")
        :pattern "finish the guide with ?thing")

      (Beat "mat-detail" "mat-detail" lou.id
        "Lou describes the mat they have in mind. ‘It's oval, and the face is plain. The coir is good for wiping boots.’ They hold their hands apart, then bring them a little closer. ‘I don't trust my hands to tell me its exact size. If we make a paper oval, I'll compare it with the mat rather than guess that it fits.’"
        "Lou described the plain oval coir mat."
        :pattern "ask ?thing about the mat")

      (Beat "guide-detail" "guide-detail" kit.id
        "Kit draws an imaginary line in the air with one finger. ‘I want a place to put the first number, not just the last one. Then I can see what to count between.’ He tucks his hands into his pockets and adds, ‘Small would be good. A big sheet gets in the way when I want to keep something with me.’"
        "Kit explained what he wants from a guide."
        :pattern "ask ?thing about the guide")

      (Beat "scrap-detail" "scrap-detail" lou.id
        "Lou points to the tray beside the board. ‘If we cut a shape, the bits can go there instead of blowing along the pavement.’ They lift the tray a little and set it back. ‘A small bit might be useful for trying a pencil first. I don't need to throw every bit away as soon as it comes off the sheet.’"
        "Lou found a place for any paper scraps."
        :pattern "ask ?thing about the tray")

      (Beat "number-detail" "number-detail" kit.id
        "Kit says a number at the end of a strip can tell you where you are without telling you how far you came. He points to his boot. ‘If I start at the curb and walk to the board, I don't count the bit behind the curb.’ Lou watches his finger travel through the air and says, ‘That's a good way to show it.’"
        "Kit explained why the starting place matters."
        :pattern "ask ?thing about the numbers")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {lou.id street.id kit.id street.id}
    :props {mat.id home.id
            board street.id
            strip board
            zero board
            sheet board
            oval-spot board
            fold-spot board
            tray street.id
            scraps None}
    :local {
      board (Entity "feature" "paper board" #("board")
        "A flat board beside the public path holds the paper work.")
      strip (Entity "feature" "measuring strip" #("strip")
        "A paper strip has a five at one end and fifty five at the other. Its marks are in centimetres.")
      zero (Entity "feature" "start line" #("line")
        "A line on the board gives the strip a place to start.")
      sheet (Entity "feature" "paper sheet" #("sheet" "paper")
        "The sheet is the paper Lou and Kit are using.")
      oval-spot (Entity "feature" "oval spot" #("oval spot")
        "A clear part of the board has room for a paper oval.")
      fold-spot (Entity "feature" "folding spot" #("folding spot")
        "A clear part of the board has room for folded paper.")
      tray (Entity "feature" "paper tray" #("tray")
        "A shallow tray stands beside the board.")
      scraps (Entity "feature" "paper scraps" #("scraps")
        "The scraps are the edges cut from the paper sheet.")}
    :details {
      street.id "Gorse Way has a paved walk and a low curb. The paper board stands beside the path."
      road.id "Well Steps joins Gorse Way."
      home.id "The Hart home stands off Gorse Way."
      mat.id "The plain oval doormat is made of coir."
      lou.id "Lou has a warm voice and a quick smile."
      kit.id "Kit speaks quietly and watches the ends of the strip."}
    :aliases {lou.id #("lou")
              kit.id #("kit")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id board strip zero sheet oval-spot fold-spot tray scraps]
    :open-holders {board "on" zero "on" oval-spot "on" fold-spot "on" tray "in"}
    :answers {
      "what was wrong with the reading" reading-state
      "what have they chosen" choice-state
      "what is on the paper" paper-state
      "where is the paper" (fn [w] (at-item w sheet))
      "where is the strip" (fn [w] (at-item w strip))
      "where are the scraps" scrap-state
      "where is the mat" mat-state}
    :village v))

(setv common
  #("notice the ends with kit"
    "hear the big number from lou"
    "what was wrong with the reading"
    "repeat the reading with lou"
    "find the starting mark with kit"
    "where is the strip"
    "slide the strip with kit"
    "where is the strip"
    "work out the length with lou"
    "what was wrong with the reading"
    "compare the ideas with kit"
    "what have they chosen"))

(setv walkthroughs
  {"oval-end"
    (+ common
      #("choose the oval with lou"
        "what have they chosen"
        "where is the paper"
        "draw the oval on sheet"
        "what is on the paper"
        "where is the paper"
        "where are the scraps"
        "cut the oval with lou"
        "where is the paper"
        "where are the scraps"
        "compare the oval with kit"
        "finish the oval with lou"))
   "guide-end"
    (+ common
      #("choose the guide with kit"
        "what have they chosen"
        "where is the paper"
        "fold the guide with kit"
        "where is the paper"
        "mark the guide with lou"
        "what is on the paper"
        "test the guide with kit"
        "finish the guide with kit"))})

(setv optional-walkthroughs
  {"oval-end"
    (+ common
      #("ask lou about the mat"
        "ask kit about the guide"
        "go to well steps"
        "go to gorse way"
        "ask lou about the tray"
        "ask kit about the numbers"
        "choose the oval with lou"
        "draw the oval on sheet"
        "cut the oval with lou"
        "where are the scraps"
        "compare the oval with kit"
        "finish the oval with lou"))})
