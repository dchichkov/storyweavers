"An oval, a fold, and a board that is due back."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-21-maple-drive-doormat")
      home (v.fact "maplefold-21-maple-drive")
      street (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      ray (v.fact "ray-soto"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (= (mat.attribute "mark") "none")))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (not (mat.allowed? "shift" tom.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")
             (= (get ray.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("maplefold-21-maple-drive-doormat"
                     "maplefold-21-maple-drive"
                     "maple-drive"
                     "tom-soto"
                     "moss-dan"
                     "ray-soto")
      board "oval-board-borrowed-board"
      sheet "oval-board-paper-sheet"
      paving "oval-board-clear-paving"
      card "oval-board-stiff-card"
      crate "oval-board-low-crate"
      arc "oval-board-pencil-curve"
      dot "oval-board-chalk-dot")

(defn board-place [w]
  (at-item w board))

(defn sheet-place [w]
  (at-item w sheet))

(defn dot-state [w]
  (cond
    (= (.get w.positions dot) sheet)
      "A chalk dot is visible on the turned edge of the sheet."
    (in "flatten" w.story)
      (if (in "read-dot" w.story)
        "You saw a chalk dot on the back of the sheet. That side is hidden now."
        "The back of the sheet is hidden now. Ray saw a chalk dot there earlier.")
    True "No chalk dot is visible on the sheet."))

(defn curve-state [w]
  (cond
    (in "board-draw" w.story)
      "Tom has drawn the new curve with the sheet on the board."
    (in "card-draw" w.story)
      "Tom has drawn the new curve with the sheet on the stiff card."
    (in "flatten" w.story)
      "The first pencil curve is visible, but the fold has put it out of line."
    (in "fold" w.story)
      "The first pencil curve is under the folded part of the sheet."
    (in "trace" w.story)
      "The first pencil curve is visible on the sheet."
    True "Ray has not drawn a curve yet."))

(defn loan-state [w]
  (cond
    (in "renew" w.story)
      "Moss has agreed to lend the board a little longer. The board is on the crate."
    (in "return-board" w.story)
      "Moss has the board back for their seed trays."
    (in "choose-renew" w.story)
      "Ray wants to ask for more time. Moss has not agreed yet."
    (in "choose-return" w.story)
      "Ray wants to return the board. Moss does not have it back yet."
    (in "deadline" w.story)
      "The board is due back now; Moss wants it for seed trays."
    True "Moss lent the board for the paper pattern."))

(defn fold-state [w]
  (cond
    (in "flatten" w.story)
      "Ray folded the sheet and then opened it. The first curve no longer meets itself."
    (in "fold" w.story)
      "Ray has folded the sheet; the first curve is hidden under the fold."
    (in "trace" w.story)
      "Ray has drawn a first curve and has not folded the sheet."
    True "Ray has not drawn or folded the sheet."))

(setv story-type
  (connected-story
    "Ray and the Board Due Back"
    street.id
    "A sheet of paper skips across Maple Drive and catches against Ray's boot. His pencil rolls after it. Tom reaches for the sheet, while Moss puts a hand on a broad board beside the curb. ‘I need that board back now,’ they say. At the open front path, the cream oval doormat lies where it belongs, its plain face in the soft light."
    "Help Ray and Tom finish a paper pattern while Moss gets a fair say about the borrowed board."
    {"card-end" #("pattern-on-card"
                  "The paper stays on the card, and Moss has the board for their seed trays.")
     "board-end" #("pattern-on-board"
                   "The paper stays on the borrowed board for a little longer, by Moss's agreement.")}
    #((Beat "steady" "steady-sheet" tom.id
       "Tom catches the pencil, but the paper is already lifting at the corner. You press the sheet against the board, and Ray puts his palm beside yours. The board is broad enough for the paper to lie flat. ‘Thanks,’ Tom says, with a quick smile. ‘Ray wants a pattern of our mat, not a pattern of the wind.’"
       "The sheet is on the borrowed board."
       :reveal #(#(sheet board))
       :pattern "steady the sheet with ?thing")

      (Beat "trace" "trace-curve" ray.id
       "Ray looks from the board toward the open front path. ‘It's round at both ends,’ he says. He draws a long curve, pauses, and draws the other end. Tom, a tailor, suggests keeping the pencil upright. Ray does, though his line is still a little uneven. The cream coir mat stays at the door; the paper and pencil do the work out here."
       "Ray drew a first curve on the sheet."
       :after #("steady")
       :reveal #(#(arc sheet))
       :pattern "trace the curve with ?thing")

      (Beat "fold" "fold-sheet" ray.id
       "Ray folds one end of the sheet over. ‘If the ends meet, it must be right,’ he says. The pencil curve vanishes under the fold. On the turned edge, a small chalk dot shows on the back of the paper. Ray presses the crease with his thumb, then stops: the two sides of his line do not meet where he expected."
       "Ray folded the sheet and exposed a chalk dot."
       :after #("trace")
       :reveal #(#(arc None) #(dot sheet))
       :pattern "test the fold with ?thing")

      (Beat "read-dot" "read-chalk" dot
       "The little chalk dot sits close to the crease on the back of the sheet. Ray leans in beside you. ‘I put that there before we started,’ he says. ‘It was the middle of the short edge, not a place for the pencil line.’ The dot is not a mark on the doormat. On this turned edge it is easy to see."
       "You saw Ray's chalk dot on the turned edge."
       :after #("fold")
       :pattern "read ?thing")

      (Beat "flatten" "flatten-sheet" ray.id
       "You hold one corner while Ray opens the fold and smooths the sheet against the board. The chalk dot goes underneath, out of sight, and the pencil curve shows again. One end of the curve is higher than the other. Ray makes a face. ‘I thought folding would prove it. I folded it crooked instead.’ Tom nods at the uneven line."
       "The sheet is flat; the dot is hidden and the curve shows."
       :after #("fold")
       :reveal #(#(dot None) #(arc sheet))
       :pattern "flatten the sheet with ?thing")

      (Beat "compare" "compare-ends" tom.id
       "Tom holds two fingers over the ends of Ray's curve without touching the paper. ‘See the gap? We can draw it again. We don't need to move the mat.’ Ray looks along Tom's fingers and nods. He wants the new line to fit both ends, not just look round from one side. The old pencil line remains on the sheet for now."
       "Tom showed Ray the gap in the first curve."
       :after #("flatten")
       :pattern "compare the ends with ?thing")

      (Beat "deadline" "count-time" moss.id
       "Moss taps the board with one finger. ‘I lent it until now. I want to set my seed trays on it before I carry them.’ They glance at the sheet, then at the stiff card and low crate beside the paving. ‘You can give the board back, or ask me for a little more time. Please don't decide for me.’"
       "Moss needs the borrowed board for seed trays."
       :after #("compare")
       :pattern "count the time with ?thing")

      (Beat "options" "weigh-options" ray.id
       "Ray presses the loose corner again. ‘The card might hold it if we keep the middle flat. But the board is easier to draw on.’ Tom turns the card over; it is stiff, though not as broad as the board. Moss waits with their hand out. Ray looks at you. ‘Which should we try? We can ask Moss first if we want the board longer.’"
       "Ray compared the card with asking to keep the board longer."
       :after #("deadline")
       :pattern "weigh the options with ?thing")

      (Beat "choose-return" "choose-return" ray.id
       "‘Let's give it back,’ Ray says. He points to the stiff card. ‘We can put that under the sheet instead.’ Moss lowers their hand toward the board, but waits for the paper to be moved first. The choice has not shifted either thing yet. Tom puts his pencil behind his ear and gets ready to help with the loose corners."
       "Ray chose to return the board and try the card."
       :after #("options")
       :group "board-choice"
       :pattern "choose the card with ?thing")

      (Beat "return-board" "return-board" moss.id
       "You and Tom lift the sheet onto the clear paving, with the pencil curve on top. Moss takes their board and holds it against their side. ‘Good. My trays can go on this,’ they say. Ray keeps one hand on the paper. A breeze lifts the free corner, and he catches it before it can fold over the line again."
       "Moss has the board; the sheet is on the paving."
       :after #("choose-return")
       :reveal #(#(sheet paving) #(board moss.id))
       :pattern "return the board with ?thing")

      (Beat "card-support" "support-card" ray.id
       "Ray slides the stiff card beside the sheet. You hold the near corners while he draws the paper onto it. The card is narrower than the sheet, so a little paper hangs over each side, but the part with the curve has a firm back. Ray presses the middle. ‘That will do if I don't lean on the edges,’ he says."
       "The sheet is on the stiff card."
       :after #("return-board")
       :reveal #(#(sheet card))
       :pattern "support the sheet with ?thing")

      (Beat "card-draw" "draw-on-card" tom.id
       "Tom holds the card still while you keep the paper from slipping. Ray follows Tom's finger with the pencil and draws a fresh curve beside the first. This time the two ends come together at the fold. ‘There,’ Ray says, and lifts the pencil instead of his hand from the paper. Tom looks along the line and gives him a bright smile."
       "Ray drew a new curve with the sheet on the card."
       :after #("card-support")
       :pattern "draw on the card with ?thing")

      (Beat "card-end" "finish-card" ray.id
       "Ray leaves the paper on the card and puts the pencil across its middle. ‘I can cut it when we're ready,’ he says. Moss has their board at their side and is free to use it for the seed trays. Tom picks up the corner of the card, not the paper. Ray takes the other side, and the new curve stays in view."
       "The new pattern remains on the card; Moss has the board."
       :after #("card-draw")
       :pattern "finish the card pattern with ?thing")

      (Beat "choose-renew" "choose-renew" ray.id
       "‘I'd rather keep the wide board if Moss can wait,’ Ray says. He looks at Moss, not just at the paper. Tom sets the pencil down and lets him make the request himself. The board is still on the paving and the sheet is still on the board. Moss has not yet said whether a longer loan will work."
       "Ray chose to ask Moss for more time."
       :after #("options")
       :group "board-choice"
       :pattern "choose to ask for time with ?thing")

      (Beat "renew" "renew-board" moss.id
       "Ray asks for a little more time. Moss looks at the low crate. ‘All right. Set the board on that, and finish the line while I get the trays ready. Then I want it back.’ You and Tom lift the board onto the crate with the sheet still on it. Moss keeps one hand on the far edge until it is steady."
       "Moss agreed to more time; the board is on the crate."
       :after #("choose-renew")
       :reveal #(#(board crate))
       :pattern "arrange more time with ?thing")

      (Beat "board-draw" "draw-on-board" tom.id
       "The board gives the whole sheet room. Tom holds one edge while you point to the gap between the ends of the first curve. Ray draws a new line, lifting the pencil once to look toward the mat. He joins the ends more carefully this time. ‘Much better,’ he says. Moss watches the pencil stop, then takes their hand off the board."
       "Ray drew a new curve with the sheet on the board."
       :after #("renew")
       :pattern "draw on the board with ?thing")

      (Beat "board-end" "finish-board" tom.id
       "Tom leaves the sheet on the board and puts the pencil beside the new line. ‘We can cut it when we're ready,’ he says. Moss points toward their waiting trays. ‘And then the board comes back to me.’ Ray gives the board a gentle tap. The sheet lies flat on its broad surface, with no paper hanging over the edge."
       "The new pattern remains on the board by Moss's agreement."
       :after #("board-draw")
       :pattern "finish the board pattern with ?thing")

      (Beat "mat-detail" "ask-about-mat" tom.id
       "Tom looks toward the front path. ‘The mat is cream, with a gray trim. It's coir, and the edge is round. The face is plain, so Ray can see the shape without a picture getting in his way.’ He makes an oval in the air with one finger. ‘The mat can stay right where it is. We only need the shape on paper.’"
       "Tom described the mat without moving it."
       :pattern "ask ?thing about the mat")

      (Beat "tray-detail" "ask-about-trays" moss.id
       "‘The trays need a flat place while I carry them,’ Moss says. ‘My board is broad enough to support them together. I lent it for the paper because Ray asked, but I had a use for it too.’ They hold their hands apart to show the width. ‘A little time can make a difference when two jobs need the same thing.’"
       "Moss explained their use for the board."
       :pattern "ask ?thing about the trays")

      (Beat "fold-detail" "ask-about-fold" ray.id
       "Ray runs a finger along his sleeve. ‘I pressed the fold before I checked that the edges were even. That made my test a bad one.’ He looks at the pencil, then up at you. ‘I can draw a new curve. I don't have to make the old one right by saying it is.’ Tom gives him a small nod."
       "Ray explained why his first fold did not give a good test."
       :after #("flatten")
       :pattern "ask ?thing about the fold")

      (Beat "paper-detail" "ask-about-paper" tom.id
       "‘The paper gives us something to cut and check,’ Tom says. ‘Ray wants a piece the shape of the mat for muddy boots to stand on beside it. The paper is only a pattern, not the finished piece.’ He holds his hands an oval apart. ‘A good line now will make the next bit easier, whatever we use under the sheet.’"
       "Tom explained what the paper pattern is for."
       :pattern "ask ?thing about the paper")

      (Beat "purpose-detail" "ask-about-pattern" ray.id
       "Ray points toward the mat, then keeps his hand well away from the paper. ‘I want to make a place for muddy boots beside it. I thought an oval would look good next to the mat.’ He smiles at Tom. ‘Mine can be a little uneven. I just don't want one end going off in a different direction.’"
       "Ray explained the shape he wants."
       :pattern "ask ?thing about the pattern"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id moss.id street.id ray.id street.id}
    :props {mat.id home.id
            board paving
            sheet paving
            paving street.id
            card street.id
            crate street.id
            arc None
            dot None}
    :local {board (Entity "feature" "the borrowed board" #("board")
                    "A broad, flat board that Moss lent for the paper pattern.")
            sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A sheet of paper for Ray's oval pattern.")
            paving (Entity "feature" "the clear paving" #("paving")
                     "A clear patch of paving beside the curb.")
            card (Entity "feature" "the stiff card" #("card")
                   "A stiff piece of card, narrower than the sheet.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low crate with a flat top.")
            arc (Entity "feature" "the pencil curve" #("curve")
                  "A pencil line on the paper, drawn by Ray.")
            dot (Entity "feature" "the chalk dot" #("dot")
                  "A small chalk dot on the back of the paper, near the fold.")}
    :fixtures [mat.id board sheet paving card crate arc dot]
    :open-holders {paving "on" board "on" sheet "on" card "on" crate "on"}
    :aliases {tom.id #("tom") moss.id #("moss") ray.id #("ray")
              mat.id #("doormat" "mat")}
    :answers {"where is the board" board-place
              "where is the sheet" sheet-place
              "where is the chalk dot" dot-state
              "what happened to the curve" curve-state
              "what did moss agree" loan-state
              "what happened to the fold" fold-state}
    :village v))

(setv common
  #("steady the sheet with tom"
    "where is the sheet"
    "trace the curve with ray"
    "test the fold with ray"
    "where is the chalk dot"
    "flatten the sheet with ray"
    "where is the chalk dot"
    "compare the ends with tom"
    "count the time with moss"
    "weigh the options with ray"))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose the card with ray"
        "where is the board"
        "where is the sheet"
        "return the board with moss"
        "where is the board"
        "where is the sheet"
        "support the sheet with ray"
        "where is the sheet"
        "draw on the card with tom"
        "finish the card pattern with ray"))
   "board-end"
   (+ common
      #("choose to ask for time with ray"
        "where is the board"
        "where is the sheet"
        "arrange more time with moss"
        "where is the board"
        "where is the sheet"
        "draw on the board with tom"
        "finish the board pattern with tom"))})

(setv optional-walkthroughs
  {"card-end"
   #("steady the sheet with tom"
     "ask tom about the mat"
     "ask moss about the trays"
     "ask ray about the pattern"
     "trace the curve with ray"
     "test the fold with ray"
     "read chalk dot"
     "flatten the sheet with ray"
     "ask ray about the fold"
     "compare the ends with tom"
     "ask tom about the paper"
     "count the time with moss"
     "weigh the options with ray"
     "choose the card with ray"
     "return the board with moss"
     "support the sheet with ray"
     "draw on the card with tom"
     "finish the card pattern with ray")
   "board-end"
   #("steady the sheet with tom"
     "ask ray about the pattern"
     "trace the curve with ray"
     "test the fold with ray"
     "read chalk dot"
     "flatten the sheet with ray"
     "compare the ends with tom"
     "count the time with moss"
     "weigh the options with ray"
     "choose to ask for time with ray"
     "arrange more time with moss"
     "draw on the board with tom"
     "ask tom about the mat"
     "ask moss about the trays"
     "ask ray about the fold"
     "ask tom about the paper"
     "finish the board pattern with tom")})
