"A brush, a starting mark, and two things to make."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "stone-arch-florist-stem-bench-bench-brush")
      shop (v.fact "stone-arch-florist")
      bench (v.fact "stone-arch-florist-stem-bench")
      street (v.fact "pear-tree-row")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed"))

(assert (= (brush.one "owner") shop.id))
(assert (and (= (brush.attribute "base") "wood")
             (brush.allowed? "shift" em.id)))
(assert (and (= (brush.one "kept-at") bench.id)
             (in nell.id (shop.targets "workers"))))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (= (shop.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("stone-arch-florist-stem-bench-bench-brush"
                     "stone-arch-florist" "stone-arch-florist-stem-bench"
                     "pear-tree-row" "em-daw" "nell-reed")
      table "brush-measure-table"
      four "brush-measure-four"
      zero "brush-measure-zero"
      board "brush-measure-board"
      tray "brush-measure-tray"
      card "brush-measure-card"
      outline "brush-measure-outline"
      fold "brush-measure-fold")

(defn brush-place [w] (at-item w brush.id))
(defn card-place [w] (at-item w card))

(defn reading [w]
  (cond
    (in "verify-zero" w.story)
      "At zero the far end reached ten. Starting at four and ending at fourteen also gives a length of ten."
    (in "align-zero" w.story)
      "The brush is lined up at zero. Nell has not read the far end in that position yet."
    (in "find-start" w.story)
      "The first reading began at four, not zero. Fourteen was the far end, not the length."
    (in "repeat-reading" w.story)
      "The repeated reading ended at fourteen, but the near end was at four."
    (in "set-brush" w.story)
      "Nell called the brush fourteen on the first try. The ends have not yet been checked together."
    True "Nell has just called the brush fourteen. Em thinks that number is too big for the card."))

(defn choice [w]
  (cond
    (in "choose-outline" w.story) "The choice is an outline card for the board."
    (in "choose-rest" w.story) "The choice is a folded rest for the brush."
    (in "compare-plans" w.story) "An outline card and a folded rest are both possible; neither has been chosen."
    True "No plan for the card has been chosen."))

(defn made [w]
  (cond
    (in "trace-outline" w.story) "An outline of the brush is on the card."
    (in "fold-rest" w.story) "The card has been folded into a rest."
    (in "prepare-card" w.story) "The card is ready, but it has not been made into either thing."
    True "The card has not been brought out yet."))

(defn first-reading [w]
  (cond
    (in "find-start" w.story)
      "Nell saw the far end at fourteen and then saw that the near end had started at four."
    (in "repeat-reading" w.story)
      "Nell saw fourteen at the far end again. The near end still needs attention."
    (in "set-brush" w.story)
      "Nell called out fourteen before checking the near end."
    True "Nell has called out fourteen while Em holds the brush."))

(setv story-type
  (connected-story
    "Four Before the Brush"
    street.id
    "‘Fourteen!’ Nell calls, and Em nearly drops the small blue brush. A card on the outdoor table is only twelve centimetres wide. Nell is sure the brush will not fit; Em is sure it will. The brush came from the Stem Bench shelf, and Em is holding it over a marked strip on Pear Tree Row. A breeze lifts one corner of the strip. Nell catches it with a finger. ‘Please, help us get the same reading again.’"
    "Find what went wrong with the reading, then help make either an outline card or a folded brush rest."
    {"outline-end" #("outline-made" "The outline card stays on the board; the brush rests on the tray.")
     "rest-end" #("rest-made" "The folded card and the brush stay together on the tray.")}
    #(
      (Beat "set-brush" "settle-brush" em.id
        "You hold the marked strip flat while Em lowers the blue brush onto it. The near end rests at the four mark. ‘There,’ they say, keeping their finger clear so Nell can see both ends. Nell leans over the table, black waves falling forward. ‘I got fourteen from here a moment ago. I didn't expect a little brush to be that long.’"
        "Em set the brush at the four mark."
        :reveal #(#(brush.id four))
        :pattern "help ?thing set the brush")

      (Beat "repeat-reading" "repeat-reading" nell.id
        "Nell points along the strip. ‘Fourteen again, at the far end.’ She looks pleased for a moment, then holds the twelve centimetre card above the brush without touching it. The card is plainly longer. ‘That can't be right,’ she says quietly. You follow her finger back along the marks. The near end of the brush has not moved."
        "Nell reproduced the fourteen reading."
        :after #("set-brush")
        :pattern "repeat the reading with ?thing")

      (Beat "find-start" "find-start" nell.id
        "You point to the near end instead of the far one. Nell follows your finger and goes very still. ‘Four! I started at four and read the other end as if I'd started at zero.’ Em gives a bright laugh. ‘So the brush didn't grow while I was holding it.’ Nell smiles too, but wants another way to see the answer."
        "Nell found the four at the starting end."
        :after #("repeat-reading")
        :pattern "show the starting mark to ?thing")

      (Beat "align-zero" "align-zero" em.id
        "You hold the strip while Em shifts the brush along it, setting its near end at zero. The small wooden brush makes a soft sound against the paper. ‘Now we can read straight from the other end,’ they say. Nell keeps her finger beside the zero mark, not on the brush. Neither has called out the new reading yet."
        "Em moved the brush to the zero mark."
        :after #("find-start")
        :reveal #(#(brush.id zero))
        :pattern "help ?thing line up zero")

      (Beat "verify-zero" "verify-zero" nell.id
        "Nell reads the far end. ‘Ten centimetres.’ She checks the start again, then counts from four to fourteen on the strip. ‘Ten there too. I read a position as a length.’ Em lays the twelve centimetre card beside the marks, leaving the brush where it is. This time Nell can see why the card looked longer."
        "Nell checked the length as ten centimetres."
        :after #("align-zero")
        :pattern "read the far end with ?thing")

      (Beat "compare-plans" "compare-plans" em.id
        "Em turns the card over in their hands. ‘I wanted a little rest for the brush, so it doesn't roll across the table when I'm using it.’ Nell has another idea. ‘An outline on a card would show its shape even when the brush is away.’ They look at you. There is one card, enough for one of those things."
        "Em and Nell offered two different uses for the card."
        :after #("verify-zero")
        :pattern "compare the plans with ?thing")

      (Beat "prepare-card" "prepare-card" nell.id
        "Nell sets the card on the table and smooths its corners. She puts a pencil beside it. The upright board has clips for a card, and the shallow tray has room for a folded one. ‘We can decide before we move it again,’ she says. Em keeps their hands back from the brush and waits for your choice."
        "Nell placed the card on the table."
        :after #("compare-plans")
        :reveal #(#(card table))
        :pattern "ready the card with ?thing")

      (Beat "choose-outline" "choose-outline" nell.id
        "You choose the outline. Nell touches the pencil with one finger. ‘Good. We can put the card on the board and draw around the brush there.’ Em tilts their head toward the tray. ‘Then the brush can rest there, even without a folded card.’ The card is still flat on the table; nobody has moved it to the board yet."
        "The outline plan was chosen; the card stayed on the table."
        :after #("prepare-card") :group "card-choice"
        :pattern "choose the outline with ?thing")

      (Beat "mount-card" "mount-card" nell.id
        "You lift the card to the upright board while Nell holds the clips open. They close with two small clicks. The card hangs flat, its long side across the board. Em checks that the brush is still within reach on the marked strip. ‘That looks like enough room,’ they say, holding a hand beside the card without covering it."
        "The card was clipped to the board."
        :after #("choose-outline")
        :reveal #(#(card board))
        :pattern "clip the card with ?thing")

      (Beat "trace-outline" "trace-outline" nell.id
        "Nell holds the brush against the clipped card while you draw around its oval edge. When she lifts the brush away, the pencil line remains: one small oval with room around it. She returns the brush to the zero mark. ‘I can see the shape at a glance,’ she says. Em points out the little gap where the pencil left the card."
        "An outline was drawn on the card."
        :after #("mount-card")
        :reveal #(#(outline card))
        :pattern "trace the brush with ?thing")

      (Beat "park-brush" "park-brush" em.id
        "Em shifts the brush from the strip to the shallow tray. Its blue back shows against the pale surface. You touch the tray's edge, and the brush stays where Em set it. ‘A rest would have held the sides more closely,’ they say, ‘but this will do while we look at Nell's line.’ The outline remains on the board."
        "Em moved the brush from the zero mark to the tray."
        :after #("trace-outline")
        :reveal #(#(brush.id tray))
        :pattern "settle the brush on the tray with ?thing")

      (Beat "outline-end" "finish-outline" nell.id
        "Nell closes the little gap in the pencil line. She steps back and looks from the blue brush on the tray to the outline on the board. ‘There. I won't read a number from that, but I can see the shape.’ Em laughs. ‘And I'll read both ends before I tell anyone how long it is.’ The clips hold the card flat."
        "Nell finished the outline card."
        :after #("park-brush")
        :pattern "finish the outline with ?thing")

      (Beat "choose-rest" "choose-rest" em.id
        "You choose the folded rest. Em presses the card gently at its edges, testing where it might bend without folding it yet. ‘A low side on each edge,’ they say. Nell puts the pencil down. ‘It won't give me an outline for the board, but I can see why you'd want the brush to stay in place.’ The card remains on the table."
        "The rest plan was chosen; the card stayed on the table."
        :after #("prepare-card") :group "card-choice"
        :pattern "choose the rest with ?thing")

      (Beat "fold-rest" "fold-rest" em.id
        "You carry the card the short distance to the tray. Em folds up both long edges, pressing each crease with a thumb while you hold the middle flat. The sides stay up when they let go. ‘Not too high,’ Em says. ‘I want to get a hand around the brush.’ The brush remains at zero on the strip."
        "The card was moved to the tray and folded."
        :after #("choose-rest")
        :reveal #(#(card tray) #(fold card))
        :pattern "fold the card with ?thing")

      (Beat "fit-brush" "fit-brush" em.id
        "Em lifts the brush from the marked strip and lowers it between the folded sides. Its wooden base sits on the card; the blue back is visible above the folds. You press one edge of the card flat against the tray. ‘It fits after all,’ Em says. Nell puts a finger beside the brush to show the space left at the end."
        "Em placed the brush in the folded card."
        :after #("fold-rest")
        :reveal #(#(brush.id card))
        :pattern "fit the brush with ?thing")

      (Beat "test-rest" "test-rest" nell.id
        "You give the tray a small, slow push. The brush moves with the card instead of rolling across the surface. Nell stops the tray with her palm. ‘That answers my question,’ she says. ‘I thought the folds might be too far apart.’ Em grins. ‘I thought so too, back when the brush was fourteen centimetres long.’"
        "The folded sides held the brush during a small push."
        :after #("fit-brush")
        :pattern "test the folded sides with ?thing")

      (Beat "rest-end" "finish-rest" em.id
        "Em presses one crease a little sharper, leaving the brush between the sides. Nell holds the tray steady for them. ‘I'll remember the starting mark,’ she says. ‘And I'll remember that you wanted a rest, not just a number.’ Em lifts the tray a little and sets it down again. The brush and its folded card remain together."
        "Em finished the folded brush rest."
        :after #("test-rest")
        :pattern "finish the rest with ?thing")

      (Beat "brush-story" "brush-story" em.id
        "‘The brush belongs to the florist,’ Em says. ‘I brought it out from the Stem Bench shelf for this. I'm allowed to shift it, and I asked before bringing it outside.’ They rub a thumb against their sleeve. ‘I like that the handle is wood. It's small enough to hold without reaching across the whole table.’"
        "Em explained where the brush came from and why they shifted it."
        :after #("set-brush")
        :pattern "ask ?thing about the brush")

      (Beat "wrong-number" "wrong-number" nell.id
        "Nell taps the table, thinking back. ‘I saw fourteen and said it before I looked at the other end. When we did it again, I was pleased to get the same number. That didn't make it the length.’ She gives you a quick smile. ‘You made me look at the part I'd skipped, not just the part I liked.’"
        "Nell described how she repeated her mistake."
        :after #("find-start")
        :pattern "ask ?thing about the wrong number")

      (Beat "em-wish" "em-wish" em.id
        "‘A brush on a flat surface can move when a sleeve catches it,’ Em says. ‘I wanted a place with sides that I could lift it out of easily.’ They look at Nell. ‘Your outline would be useful too. I hadn't thought of showing the shape when the brush is away.’ Nell nods, thinking about both ideas."
        "Em explained why they wanted a rest."
        :after #("compare-plans")
        :pattern "ask ?thing why a rest")

      (Beat "nell-wish" "nell-wish" nell.id
        "Nell holds her hands apart as if making a frame around a small picture. ‘An outline would give me the shape without a number at all. I'd still measure if I needed a length.’ She glances at Em. ‘Their folded sides would do a different job. The same card can't stay flat on the board and be folded around the brush at once.’"
        "Nell explained what she wanted from an outline."
        :after #("prepare-card")
        :pattern "ask ?thing why an outline")
    )
    :rooms [street.id]
    :cast {em.id street.id nell.id street.id}
    :props {brush.id em.id
            table street.id four table zero table board street.id tray table
            card None outline None fold None}
    :local {
      table (Entity "feature" "the outdoor table" #("table")
              "A low table beside the florist, with a marked strip across its top.")
      four (Entity "feature" "the four mark" #("four mark")
             "The mark for four centimetres on the strip.")
      zero (Entity "feature" "the zero mark" #("zero mark")
             "The zero mark at the end of the strip.")
      board (Entity "feature" "the upright board" #("board")
              "A small upright board with clips for a card.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A pale, shallow tray on the table.")
      card (Entity "feature" "the card" #("card")
             "A small card, twelve centimetres across.")
      outline (Entity "feature" "the pencil outline" #("outline")
                "A pencil line showing the oval shape of the brush.")
      fold (Entity "feature" "the folded sides" #("folds" "sides")
             "Two low sides folded up from the card.")
    }
    :details {brush.id "A small blue brush with a plain wooden base and a round, oval edge."}
    :aliases {em.id #("em") nell.id #("nell") brush.id #("brush")}
    :fixtures [brush.id table four zero board tray card outline fold]
    :open-holders {table "on" four "on" zero "on" board "on"
                   tray "on" card "on"}
    :answers {"where is the brush" brush-place
              "where is the card" card-place
              "what is the reading" reading
              "what is the choice" choice
              "what has been made" made
              "what did nell see" first-reading}
    :village v))

(setv common
  #("help em set the brush"
    "where is the brush"
    "repeat the reading with nell"
    "show the starting mark to nell"
    "what is the reading"
    "help em line up zero"
    "where is the brush"
    "read the far end with nell"
    "compare the plans with em"
    "ready the card with nell"
    "where is the card"))

(setv outline-route
  #("choose the outline with nell"
    "where is the card"
    "clip the card with nell"
    "where is the card"
    "trace the brush with nell"
    "where is the brush"
    "settle the brush on the tray with em"
    "where is the brush"
    "finish the outline with nell"))

(setv rest-route
  #("choose the rest with em"
    "where is the card"
    "fold the card with em"
    "where is the card"
    "where is the brush"
    "fit the brush with em"
    "where is the brush"
    "test the folded sides with nell"
    "finish the rest with em"))

(setv walkthroughs
  {"outline-end" (+ common outline-route)
   "rest-end" (+ common rest-route)})

(setv optional-talk
  #("ask em about the brush"
    "ask nell about the wrong number"
    "ask em why a rest"
    "ask nell why an outline"))

(setv optional-walkthroughs
  {"outline-end" (+ common optional-talk outline-route)
   "rest-end" (+ common optional-talk rest-route)})
