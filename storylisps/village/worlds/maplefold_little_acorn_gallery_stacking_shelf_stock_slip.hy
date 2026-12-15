"Ron teaches a count on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "little-acorn-gallery-stacking-shelf-stock-slip")
      gallery (v.fact "little-acorn-gallery")
      shelf (v.fact "little-acorn-gallery-stacking-shelf")
      street (v.fact "red-sill")
      erin (v.fact "erin-muir")
      ron (v.fact "ron-ford"))

(assert (and (= (get slip.fields "count") 5)
             (= (get slip.fields "unit") "item")
             (= (slip.attribute "base") "paper")
             (= (slip.one "owner") gallery.id)))
(assert (and (= (get shelf.fields "access") "public")
             (= (get shelf.fields "setting") "inside")
             (= (slip.one "kept-at") shelf.id)
             (= (get gallery.fields "access") "public")))
(assert (and (slip.allowed? "shift" erin.id)
             (slip.allowed? "lend" erin.id)))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get ron.fields "pronouns") "he")
             (= (ron.attribute "voice") "quiet")))
(assert (and (= (street.attribute "access") "open")
             (= (gallery.one "street") street.id)
             (= (shelf.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("little-acorn-gallery-stacking-shelf-stock-slip"
                     "little-acorn-gallery-stacking-shelf"
                     "little-acorn-gallery"
                     "red-sill"
                     "erin-muir"
                     "ron-ford")
      tray "acorn-count-tray"
      board "acorn-count-board"
      tower "acorn-count-stack-place"
      row "acorn-count-row-strip"
      pairs "acorn-count-pair-mat"
      single "acorn-count-single-square"
      card "acorn-count-folded-card"
      four "acorn-count-four-blocks"
      last-block "acorn-count-last-block")

(defn slip-place [w]
  (at-item w slip.id))

(defn card-place [w]
  (at-item w card))

(defn last-place [w]
  (at-item w last-block))

(defn blocks-state [w]
  (cond
    (in "make-pairs" w.story)
    "The four blocks are in two pairs on the mat. The last block is on the separate square."
    (in "make-row" w.story)
    "The four blocks and the last block are on the row strip."
    (in "try-stack" w.story)
    "The four blocks are stacked at the stack place."
    True
    "Four blocks are on the tray. No one has stacked them yet."))

(defn teacher-state [w]
  (cond
    (in "show-fifth" w.story)
    "Erin has changed her mind and asked Ron to lead the count. He is teaching the visitor."
    (in "invite-ron" w.story)
    "Ron has begun to show the visitor what he noticed. Erin still wants a quick count."
    (in "compare-slip" w.story)
    "Erin wants to count again quickly. Ron would like time to show the visitor something."
    True
    "Ron is ready to help the visitor try. Erin wants the shelf count settled."))

(defn erin-state [w]
  (cond
    (in "show-fifth" w.story)
    "Erin saw the fifth block when the visitor showed it to her. She changed her mind about letting Ron lead."
    (in "lift-card" w.story)
    "Erin wanted to count again quickly. The visitor has found another block, but has not yet shown it to her."
    (in "compare-slip" w.story)
    "Erin saw that the slip says five and the first stack has four. She wanted to repeat the count."
    True
    "Erin wants to settle the count; she has not yet compared the slip with the stack."))

(defn first-try [w]
  (if (in "try-stack" w.story)
    "The visitor first stacked four blocks. That left Ron asking where a count should begin and end."
    "The visitor has not yet tried stacking the blocks."))

(setv story-type
  (connected-story
    "Ron's Fifth Block"
    street.id
    "A wooden block clatters against a tray on Red Sill. Erin catches the tray before it tips; Ron catches a folded card. Four small blocks are in sight. ‘I was sure there were five,’ Erin says. Ron sets the card back on the tray and looks at you. ‘Would you like to try?’ The gallery door is nearby, but the little lesson can happen outside."
    "Try the blocks, discover what changed the count, and learn a way to set all five out."
    {"row-end" #("row-of-five" "The five blocks remain in a row, with the slip on the board.")
     "pair-end" #("two-pairs-and-one" "Two pairs and one separate block remain outside, with the slip on the board.")}
    #(
      (Beat "try-stack" "try-stack" ron.id
        "You stack the four visible blocks at the little stack place. They make a narrow stack, and the top one wobbles before settling. ‘Four,’ you say. Ron watches your hand rather than the top of the stack. ‘You stopped when there was nothing else in sight,’ he says quietly. Erin nods, though she is still thinking about the number she expected."
        "The visitor stacked the four visible blocks."
        :reveal #(#(four tower))
        :pattern "try a stack with ?thing")

      (Beat "bring-slip" "bring-slip" erin.id
        "Erin goes inside to the Stacking Shelf and brings its stock slip out to the board. The brown paper has a plain face and a gray edge. She points to the count: five items. ‘That isn't what you just counted,’ she says. She leaves the slip flat where everyone can see it, instead of asking you to reach for the high shelf."
        "Erin brought the stock slip out and laid it on the board."
        :after #("try-stack")
        :reveal #(#(slip.id board))
        :pattern "ask ?thing to bring the slip")

      (Beat "compare-slip" "compare-slip" erin.id
        "You compare the slip with the stack. Erin touches the board beside the paper, then looks at the four blocks. ‘Let's count those again, quickly,’ she says. Ron starts to speak, but she is already lifting a finger toward the stack. He lowers his hand and waits. The slip says five; another count of the same stack might still end at four."
        "Erin wanted a quick repeat after seeing the different counts."
        :after #("bring-slip")
        :pattern "compare the count with ?thing")

      (Beat "invite-ron" "invite-ron" ron.id
        "You ask Ron to show you what he was going to say. His voice is soft enough that Erin stops pointing and leans closer. ‘Your stack was a good try,’ he says. ‘Now look at the place you took the blocks from. A count has a place to start and a place to stop. What was in the way of seeing the tray?’"
        "Ron began teaching from the visitor's first attempt."
        :after #("compare-slip")
        :pattern "invite ?thing to teach")

      (Beat "lift-card" "lift-card" ron.id
        "You lift the folded card from the tray and lay it on the board beside the slip. A fifth block comes into view where the card had stood. Ron lets you find it without saying the number first. ‘Oh,’ he says, with a small smile. The stack has not moved. Erin is looking at the slip and has not yet seen the block."
        "The visitor moved the card and found the fifth block."
        :after #("invite-ron")
        :reveal #(#(card board) #(last-block tray))
        :pattern "lift the card with ?thing")

      (Beat "show-fifth" "show-fifth" erin.id
        "You point out the block on the tray. Erin bends to see it, then looks at Ron. ‘I wanted you to count the stack again,’ she says. ‘That would have left this one out again. Ron, will you lead?’ He agrees, and she steps back from the board. The block stays on the tray; pointing has not added it to the stack."
        "Erin saw the hidden block and asked Ron to lead."
        :after #("lift-card")
        :pattern "show the fifth block to ?thing")

      (Beat "plan-count" "plan-count" ron.id
        "Ron sets a long strip and a small mat beside the tray, with a square by the mat. ‘You can make one row and touch each block as you say its number,’ he says. ‘Or make two pairs and give the one left over its own place.’ Erin asks which is faster. Ron smiles. ‘Let's let our learner choose what can be seen.’"
        "Ron offered a row or two pairs and one separate block."
        :after #("show-fifth")
        :pattern "plan the count with ?thing")

      (Beat "choose-row" "choose-row" ron.id
        "You choose the long strip. ‘A row, then,’ Ron says. He points along it from one end to the other. ‘You can see where you began without holding the number in your head while you turn a stack around.’ Erin makes room beside the strip. The four blocks are still stacked, and the fifth is still on the tray."
        "The visitor chose a row; the blocks have not moved."
        :after #("plan-count")
        :group "count-layout"
        :pattern "choose a row with ?thing")

      (Beat "make-row" "make-row" ron.id
        "You take the stack apart and set its four blocks along the strip. Then you bring the fifth block from the tray and set it at the end. The wood makes five little taps. Ron keeps his hands clear so you can arrange them yourself. Erin looks from the line to the slip, but waits for you to do the counting."
        "The visitor moved all five blocks onto the row strip."
        :after #("choose-row")
        :reveal #(#(four row) #(last-block row))
        :pattern "line up the blocks with ?thing")

      (Beat "count-row" "count-row" ron.id
        "Starting at the end you chose, you touch each block once: one, two, three, four, five. Ron follows your finger. ‘I can see which ones you've touched,’ he says. Erin tries it in the other direction and arrives at five too. Nothing has to be stacked up to make the count visible; the blocks stay where you set them."
        "The visitor counted the row by touching each block."
        :after #("make-row")
        :pattern "count along the row with ?thing")

      (Beat "row-end" "row-end" erin.id
        "Erin bends until her eyes are level with the row. ‘I like that I can see every one,’ she says. Ron points to the end where you started and asks you to show him once more, without touching anything. You do. Erin leaves the row in place for the next person to see, and Ron gives you a quick, pleased smile."
        "The row remains visible beside the stock slip."
        :after #("count-row")
        :pattern "leave the row with ?thing")

      (Beat "choose-pairs" "choose-pairs" ron.id
        "You choose the mat and the little square. Ron holds up two fingers, then another two. ‘A pair here, a pair beside it, and a place for the one left over,’ he says. Erin looks at the square with interest. The choice has not shifted any wood: four blocks remain stacked and the last one remains on the tray."
        "The visitor chose pairs and a separate place; nothing moved yet."
        :after #("plan-count")
        :group "count-layout"
        :pattern "choose pairs with ?thing")

      (Beat "make-pairs" "make-pairs" ron.id
        "You take down the stack and arrange its four blocks in two pairs on the mat. The fifth goes on the square beside them. Ron turns the square a little so you can see the space between it and the mat; the block stays on top. ‘Two, two, and one,’ you say. Erin leans in to follow the spaces."
        "The visitor made two pairs and set the last block apart."
        :after #("choose-pairs")
        :reveal #(#(four pairs) #(last-block single))
        :pattern "make the pairs with ?thing")

      (Beat "count-pairs" "count-pairs" ron.id
        "You point to the first pair, then the second, then the single block. ‘Two, four, five.’ Ron asks you to begin with the single block instead. ‘One, three, five,’ you say, and laugh at the different sound of it. Erin traces the same route in the air. The pairs stay together, and the single block keeps its own square."
        "The visitor counted the pairs and the single in two orders."
        :after #("make-pairs")
        :pattern "count the pairs with ?thing")

      (Beat "pair-end" "pair-end" erin.id
        "Erin points at the single square. ‘That one nearly stayed out of our count,’ she says. Ron asks you to show her the two pairs without moving them. You point, and she follows. She leaves the blocks as you arranged them; the empty space around the single block makes its place easy to see. Ron nods at your answer."
        "The two pairs and single block remain visible."
        :after #("count-pairs")
        :pattern "leave the pairs with ?thing")

      (Beat "ron-voice" "ron-voice" ron.id
        "Ron says he often waits for a space in a conversation. ‘It isn't that I have nothing to say,’ he tells you. ‘I like to see what a person tries before I start talking.’ He taps his own sleeve, not the blocks. ‘Your stack showed me that seeing the whole tray was the part we needed to look at together.’"
        "Ron explained why he waited and what the first try showed him."
        :after #("invite-ron")
        :pattern "ask ?thing about waiting")

      (Beat "slip-detail" "slip-detail" erin.id
        "Erin tells you the slip belongs to the gallery and is kept at the Stacking Shelf. She is allowed to shift or lend it. ‘I brought it out so we could see the count together,’ she says. Its plain paper is light, with a rounded edge. She does not write another number on it; the count on the slip is still five."
        "Erin explained where the slip belongs and why she brought it."
        :after #("bring-slip")
        :pattern "ask ?thing about the slip")

      (Beat "ron-saw" "ron-saw" ron.id
        "Ron remembers seeing the folded card standing at the back of the tray before you lifted it. ‘I couldn't see the block through it,’ he says. ‘I did see that you hadn't looked behind it before you made the stack.’ He had a reason to ask you to look again, not a second sight through the card."
        "Ron described what he had seen before the card moved."
        :after #("lift-card")
        :pattern "ask ?thing what he noticed")

      (Beat "erin-change" "erin-change" erin.id
        "‘I thought another quick count would settle it,’ Erin says. ‘Then you showed me the block behind the card. Ron had waited for you to find what your first count left out.’ She gives him a warm look. ‘I can teach a count, but I didn't see that. I'm glad he had a turn to show us.’"
        "Erin explained why she asked Ron to lead."
        :after #("show-fifth")
        :pattern "ask ?thing why she changed her mind")

      (Beat "ron-start" "ron-start" ron.id
        "Ron draws a short line in the air with his finger. ‘Pick an end before you start. Then you know where you've been,’ he says. ‘If you use pairs, leave enough space to see each pair. If you use a row, follow it all the way to the other end.’ He leaves the choice of arrangement to you."
        "Ron explained how a visible starting place helps."
        :after #("plan-count")
        :pattern "ask ?thing about a starting place")

      (Beat "erin-paper" "erin-paper" erin.id
        "Erin holds her finger beside the slip without covering its face. ‘Five is the count on the paper,’ she says. ‘The paper doesn't tell us where to start looking on a tray.’ She likes having both the written number and the blocks to compare. A little breeze lifts one rounded edge before it settles against the board again."
        "Erin distinguished the written count from looking at the blocks."
        :after #("bring-slip")
        :pattern "ask ?thing about the paper")
    )
    :rooms [street.id gallery.id shelf.id]
    :cast {erin.id street.id ron.id street.id}
    :props {slip.id shelf.id
            tray street.id board street.id tower street.id
            row street.id pairs street.id single street.id
            card tray four tray last-block None}
    :local
    {tray (Entity "feature" "the wooden tray" #("tray")
            "A wooden tray with a low edge.")
     board (Entity "feature" "the gray board" #("board")
             "A flat gray board beside the tray.")
     tower (Entity "feature" "the stack place" #("stack place")
             "A small clear place beside the tray for a stack.")
     row (Entity "feature" "the row strip" #("strip" "row strip")
           "A long strip with room for blocks in a row.")
     pairs (Entity "feature" "the pair mat" #("mat" "pair mat")
             "A small mat with room for two pairs of blocks.")
     single (Entity "feature" "the single square" #("square" "single square")
              "A little square beside the pair mat.")
     card (Entity "feature" "the folded card" #("card" "folded card")
            "A plain card with a fold through its middle.")
     four (Entity "feature" "the four blocks" #("four blocks" "blocks")
            "Four small wooden blocks, used together for the count.")
     last-block (Entity "feature" "the last block" #("last block" "fifth block")
                  "A small wooden block like the other four.")}
    :fixtures [slip.id tray board tower row pairs single card four last-block]
    :open-holders {tray "on" board "on" tower "on" row "on" pairs "on" single "on"}
    :aliases {erin.id #("erin") ron.id #("ron") slip.id #("stock slip" "slip")}
    :answers {"where is the slip" slip-place
              "where is the card" card-place
              "where is the last block" last-place
              "where are the blocks" blocks-state
              "who is teaching" teacher-state
              "what did erin think" erin-state
              "what did the visitor try" first-try}
    :village v))

(setv common
  #("try a stack with ron"
    "where is the slip"
    "ask erin to bring the slip"
    "where is the slip"
    "compare the count with erin"
    "invite ron to teach"
    "where is the card"
    "where is the last block"
    "lift the card with ron"
    "where is the card"
    "where is the last block"
    "show the fifth block to erin"
    "plan the count with ron"))

(setv walkthroughs
  {"row-end"
   (+ common
      #("choose a row with ron"
        "where are the blocks"
        "line up the blocks with ron"
        "where are the blocks"
        "count along the row with ron"
        "leave the row with erin"))
   "pair-end"
   (+ common
      #("choose pairs with ron"
        "where are the blocks"
        "make the pairs with ron"
        "where are the blocks"
        "count the pairs with ron"
        "leave the pairs with erin"))})

(setv optional-walkthroughs
  {"row-end"
   (+ common
      #("ask ron about waiting"
        "ask erin about the slip"
        "ask ron what he noticed"
        "ask erin why she changed her mind"
        "ask ron about a starting place"
        "ask erin about the paper"
        "choose a row with ron"
        "line up the blocks with ron"
        "count along the row with ron"
        "leave the row with erin"))})
