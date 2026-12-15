"A measurement on East Avenue gives Nia an idea and Meg a surprise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "eastgate-needle-room-kit-bench-key")
      room (v.fact "eastgate-needle-room")
      road (v.fact "east-avenue")
      meg (v.fact "meg-gray")
      nia (v.fact "nia-gray"))

(assert (and (= (key.attribute "base") "steel")
             (= (key.one "owner") room.id)))
(assert (and (key.allowed? "shift" meg.id)
             (key.allowed? "lend" meg.id)))
(assert (and (= (get room.fields "access") "staff")
             (in meg.id (room.targets "stewards"))))
(assert (and (= (road.attribute "access") "open")
             (in "gravel-cross" (road.targets "joins"))
             (= (room.one "street") road.id)))
(assert (and (= (get meg.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")
             (in meg.id (nia.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("eastgate-needle-room-kit-bench-key"
                     "eastgate-needle-room"
                     "east-avenue"
                     "meg-gray"
                     "nia-gray")
      table "needle-reading-table"
      board "needle-reading-board"
      frame "needle-reading-frame"
      stop "needle-reading-stop"
      tape "needle-reading-tape"
      cloth "needle-reading-cloth"
      tray "needle-reading-tray"
      offcut "needle-reading-offcut"
      card "needle-reading-card")

(defn reading [w]
  (cond
    (in "check-length" w.story)
      "Nia's first reading was thirty at the far end. The two ends are at ten and thirty, so the length between them is twenty."
    (in "find-start" w.story)
      "Nia read thirty at the far end. Meg has found the ten at the near end; they have not yet worked out the length between the marks."
    (in "repeat-reading" w.story)
      "Nia has repeated her reading of thirty. The tape is on the board, but they have not yet checked its starting mark."
    (in "show-reading" w.story)
      "Nia saw thirty at the far end and thought the cloth was thirty centimetres long."
    True
      "Nia has called out thirty, but she has not yet shown you the marks."))

(defn guide-state [w]
  (cond
    (in "adjust-guide" w.story)
      "Meg used the bench key to adjust the guide and set the loose stop against it."
    (in "fetch-key" w.story)
      "Meg has brought the key out, but she has not adjusted the guide."
    True
      "The stop is loose and the guide has not been adjusted."))

(defn made-state [w]
  (cond
    (in "fold-pocket" w.story)
      "The blue cloth is folded as a small pocket on the table. The cut strip is still on the board."
    (in "cut-pocket" w.story)
      "Meg has cut a strip from the cloth. The cloth and strip are on the board; the pocket has not yet been folded."
    (in "choose-pocket" w.story)
      "Nia chose a pocket. The cloth has not been cut or folded for it yet."
    (in "fold-wrap" w.story)
      "The blue cloth is folded as a long flower wrap on the tray. It took the whole piece, so there is no strip left for a pocket."
    (in "spread-wrap" w.story)
      "The cloth is spread on the table for a wrap; it has not yet been folded."
    (in "choose-wrap" w.story)
      "Meg chose a long flower wrap. The cloth has not been moved for it yet."
    True
      "Neither a pocket nor a wrap has been chosen."))

(defn strip-state [w]
  (if (in "cut-pocket" w.story)
      (at-item w offcut)
      "No strip has been cut from the cloth."))

(setv story-type
  (connected-story
    "Nia's Thirty on the Tape"
    road.id
    "‘Thirty!’ Nia calls. Meg holds up a blue piece of cotton on East Avenue and blinks at the tape. She expected twenty centimetres; thirty would make it much too long for the little frame. On a table outside the Needle Room, the end stop has come loose. Nia wants to make a pocket. Meg has a use for a long flower wrap. First, someone needs to find out what the tape is really saying."
    "Find the length, help Meg adjust the guide, and make something from the cloth."
    {"wrap-end" #("flower-wrap" "The long wrap rests on the tray outside the Needle Room.")
     "pocket-end" #("small-pocket" "The small pocket rests on the table, with a strip left on the board.")}
    #(
      (Beat "show-reading" "show-reading" nia.id
        "Nia puts a finger at the far end of the blue cotton. ‘There. Thirty. I know that number.’ Meg leans close, then looks at the little frame. ‘I measured this piece before, and I thought it was twenty.’ The cotton smells a little of clean linen. Nia is not ready to give up her thirty; she asks you to try the same reading."
        "Nia showed the thirty at the far end."
        :pattern "ask ?thing to show the reading")

      (Beat "repeat-reading" "repeat-reading" nia.id
        "You and Nia move the tape from the table onto the reading board. Nia lays it beside the cotton again, keeping the same end of the tape at the near edge. ‘Thirty again,’ she says, with a pleased smile. Meg looks less pleased. You have reproduced Nia's reading, but you have not yet checked what number is at the other edge."
        "The tape is on the board and the thirty reading has been repeated."
        :after #("show-reading")
        :reveal #(#(tape board))
        :pattern "repeat the reading with ?thing")

      (Beat "find-start" "find-start" meg.id
        "Meg bends until her glasses are nearly over the near edge. ‘Oh. We started at ten, not zero.’ Nia turns the tape toward the light and finds the small ten beside her thumb. ‘I saw the other end and stopped looking,’ she says. Meg smiles. ‘So did I, the first time you showed me. Let's see how much is between them.’"
        "Meg found ten at the near edge."
        :after #("repeat-reading")
        :pattern "find the starting mark with ?thing")

      (Beat "check-length" "check-length" nia.id
        "Nia counts from ten to twenty, then from twenty to thirty, tapping the board at each number. ‘Twenty between them,’ she says. ‘The end says thirty, but the cloth isn't thirty long.’ Meg holds the two edges still while you check with Nia. This time the result fits the frame. Nia laughs at the extra ten she had given the cotton."
        "The length between ten and thirty is twenty centimetres."
        :after #("find-start")
        :pattern "count between the marks with ?thing")

      (Beat "fetch-key" "fetch-key" meg.id
        "Meg touches the loose stop. ‘The guide needs its adjuster before we use it.’ She goes into the Needle Room and returns with its small green bench key, keeping it in her own hand. ‘This lives on the hook inside,’ she says. Nia clears a space near the frame while you steady the board. The key has not yet been used on the guide."
        "Meg brought the Needle Room key outside and holds it."
        :after #("check-length")
        :reveal #(#(key.id meg.id))
        :pattern "ask ?thing for the bench key")

      (Beat "adjust-guide" "adjust-guide" meg.id
        "At your signal Meg turns the adjuster with the key. The wooden guide shifts a little, then holds straight. She takes the loose stop from the table and sets it against the guide. ‘There. Now the end has somewhere to rest.’ Nia presses the stop with one fingertip; it stays in place. Meg keeps the key in her hand."
        "Meg adjusted the guide and set the stop against it."
        :after #("fetch-key")
        :reveal #(#(stop frame))
        :pattern "adjust the guide with ?thing")

      (Beat "lay-cloth" "lay-cloth" nia.id
        "You lift the blue cotton from the table and lay it on the board with Nia. She sets an edge against the stop; the other edge reaches the twenty-centimeter point. ‘Now can we make the pocket?’ she asks. Meg has been turning the cloth over in her mind. ‘Or a wrap for flower stems. There's enough length for one good wrap.’"
        "The cloth is on the board, ready for either plan."
        :after #("adjust-guide")
        :reveal #(#(cloth board))
        :pattern "lay the cloth with ?thing")

      (Beat "choose-wrap" "choose-wrap" meg.id
        "You suggest the flower wrap. Meg's face lights up. ‘A long one, then. I can use it around stems without the ends sticking out.’ Nia runs a finger along the cotton. She would still like a pocket, but she agrees to help try the wrap. Nobody has moved, folded, or cut the cloth for the new plan yet."
        "Meg chose the long wrap; the cloth is still on the board."
        :after #("lay-cloth") :group "cloth-choice"
        :pattern "choose a flower wrap with ?thing")

      (Beat "spread-wrap" "spread-wrap" cloth
        "You slide the blue cotton off the board and spread it on the table. Meg holds one corner while Nia smooths a curl out of the other. The guide and tape stay where they are. ‘It's longer than it looks when it's folded,’ Nia says. Meg points along the length, showing where she wants the first fold to go."
        "The cloth is spread on the table for the wrap."
        :after #("choose-wrap")
        :reveal #(#(cloth table))
        :pattern "spread ?thing for the wrap")

      (Beat "fold-wrap" "fold-wrap" nia.id
        "You fold the cotton lengthwise with Nia and set the long wrap on the tray. Meg tests it around her empty hand as if her fingers were flower stems. Then Nia reaches for a spare bit. There isn't one: the wrap needed the whole piece. ‘Oh,’ she says. ‘My pocket will have to wait for different cloth.’ Meg hadn't expected that either."
        "The whole cloth became a wrap on the tray; no pocket strip remains."
        :after #("spread-wrap")
        :reveal #(#(cloth tray))
        :pattern "fold the long wrap with ?thing")

      (Beat "wrap-end" "wrap-end" meg.id
        "Meg leaves the wrap on the tray and takes the key back inside to its hook. When she comes out, Nia is holding her hand beside the wrap, measuring its length without touching it. ‘I still want a pocket,’ Nia says. ‘I know,’ Meg replies. ‘We'll need another piece.’ A breeze lifts one end of the wrap, then lets it fall."
        "The wrap remains on the tray and the key is back inside."
        :after #("fold-wrap")
        :reveal #(#(key.id room.id))
        :pattern "finish the flower wrap with ?thing")

      (Beat "choose-pocket" "choose-pocket" nia.id
        "You suggest Nia's pocket. She cups her hands to show the size she has in mind. ‘Small enough for a note, please.’ Meg studies the cloth and nods. ‘We can cut a strip off first. The rest will fold into your pocket, but it won't be a long flower wrap.’ The cloth is still on the board, uncut."
        "Nia chose the pocket; the cloth is still whole on the board."
        :after #("lay-cloth") :group "cloth-choice"
        :pattern "choose a small pocket with ?thing")

      (Beat "cut-pocket" "cut-pocket" meg.id
        "You hold the edge steady while Meg cuts a narrow strip from the blue cotton. The scissors make a short, crisp sound. She lays the strip beside the remaining cloth on the board. Nia picks out the two pieces with her eyes. ‘That's a real strip now, not just the place where we might cut,’ she says. Meg puts the scissors away."
        "Meg cut a strip, leaving it and the remaining cloth on the board."
        :after #("choose-pocket")
        :reveal #(#(offcut board))
        :pattern "cut the pocket piece with ?thing")

      (Beat "fold-pocket" "fold-pocket" nia.id
        "Nia folds the larger piece over your finger, then you help her tuck the sides in. Together you move the small folded pocket onto the table. The narrow strip stays on the board. ‘A note could go in there,’ she says, easing your finger out. Meg tries the fold once with her own hand and gives it a small, careful press."
        "The folded pocket is on the table; the cut strip remains on the board."
        :after #("cut-pocket")
        :reveal #(#(cloth table))
        :pattern "fold the small pocket with ?thing")

      (Beat "pocket-end" "pocket-end" meg.id
        "Meg returns the key to its hook inside the Needle Room and comes out again. Nia has kept the pocket on the table so its folds do not open. The strip lies on the board beside the tape. ‘I can find another wrap for the flowers,’ Meg says. Nia smiles down at her pocket and asks whether a very small note would fit."
        "The pocket remains on the table, the strip on the board, and the key inside."
        :after #("fold-pocket")
        :reveal #(#(key.id room.id))
        :pattern "finish the small pocket with ?thing")

      (Beat "key-detail" "key-detail" meg.id
        "Meg describes the Needle Room key: small, green, and made of steel, with a plain face. ‘It's for an adjustment,’ she says, making a little turning motion with her hand. Its home is a hook inside the room. She is one of the people allowed to shift or lend it. ‘I can take care of it while we work.’"
        "Meg explained the key and her permission to handle it."
        :pattern "ask ?thing about the green key")

      (Beat "reading-detail" "reading-detail" nia.id
        "‘I was so pleased to see a number I knew,’ Nia says, remembering her first look at the tape. ‘I didn't ask what was at the other end.’ She puts her hands apart to show two edges. ‘If the numbers don't start at zero, I have to count the space between them.’ She makes a little tapping sound with each finger."
        "Nia described what she missed on her first reading."
        :after #("find-start")
        :pattern "ask ?thing about her first reading")

      (Beat "guide-detail" "guide-detail" meg.id
        "Meg points out the wooden guide and its adjuster. ‘The stop gives the cloth an edge to meet. If the guide is not straight, the end can sit in the wrong place.’ She holds her hands at a small angle to show you what she means. Nia tries the same shape with her hands and makes the angle much too large."
        "Meg explained what the guide and stop do."
        :pattern "ask ?thing about the guide")

      (Beat "wish-detail" "wish-detail" nia.id
        "‘I wanted a pocket for a note,’ Nia says. She shows you a fold with the edge of her sleeve, then lets the sleeve fall. ‘A big pocket would be all right, but a little one would be funny.’ She knows Meg has a different use in mind for the cotton. ‘Flowers don't write notes, though,’ she adds, with a smile at Meg."
        "Nia described her idea for a note pocket."
        :pattern "ask ?thing about the note pocket")

      (Beat "make-card" "make-card" meg.id
        "You write ten and thirty on a small card, then add twenty between them. Meg places the card on the reading board where both numbers can be seen. ‘The thirty is a place on the tape,’ she says. ‘The twenty is the distance from our ten to that place.’ Nia reads the card aloud, stopping at each number this time."
        "A card showing ten, thirty, and the distance twenty is on the board."
        :after #("check-length")
        :reveal #(#(card board))
        :pattern "write the numbers with ?thing")

      (Beat "cut-detail" "cut-detail" meg.id
        "Meg traces a short line in the air. ‘A cut gives us two pieces, but it changes what the larger piece can do. A fold is easier to open again.’ She does not ask you to choose just because she has explained it. Nia makes her hands into a pair of scissors, then opens them wide like the covers of a book."
        "Meg explained the difference between cutting and folding."
        :after #("check-length")
        :pattern "ask ?thing about a cut")
    )
    :rooms [road.id room.id]
    :closed [room.id]
    :cast {meg.id road.id nia.id road.id}
    :props {key.id room.id
            table road.id board table frame table stop table tape table
            cloth table tray road.id offcut None card None}
    :local {table (Entity "feature" "the outside table" #("table")
                    "A small table standing outside the Needle Room.")
            board (Entity "feature" "the reading board" #("board")
                    "A flat board with room for cloth and a tape.")
            frame (Entity "feature" "the measuring frame" #("frame" "guide")
                    "A small wooden frame with a guide and an adjuster.")
            stop (Entity "feature" "the end stop" #("stop")
                    "A small wooden stop for the guide.")
            tape (Entity "feature" "the measuring tape" #("tape")
                    "A tape with numbered centimeter marks.")
            cloth (Entity "feature" "the blue cloth" #("cloth" "cotton")
                    "A piece of blue cotton.")
            tray (Entity "feature" "the long tray" #("tray")
                    "A shallow tray with room for a long fold of cloth.")
            offcut (Entity "feature" "the blue strip" #("strip" "offcut")
                    "A narrow strip of blue cotton.")
            card (Entity "feature" "the number card" #("card")
                    "The card shows ten, thirty, and a distance of twenty.")}
    :details {key.id "A small, dull green steel key with a plain face and a firm grip."}
    :aliases {meg.id #("meg") nia.id #("nia") key.id #("bench key" "green key")}
    :fixtures [key.id table board frame stop tape cloth tray offcut card]
    :open-holders {table "on" board "on" frame "on" tray "on"}
    :answers {"where is the bench key" (fn [w] (at-item w key.id))
              "where is the cloth" (fn [w] (at-item w cloth))
              "where is the tape" (fn [w] (at-item w tape))
              "where is the stop" (fn [w] (at-item w stop))
              "where is the strip" strip-state
              "what did nia read" reading
              "what happened to the guide" guide-state
              "what has been made" made-state
              "where is the number card" (fn [w] (at-item w card))}
    :village v))

(setv q "where is the cloth"
      common #("ask nia to show the reading"
               "where is the tape"
               "repeat the reading with nia"
               "where is the tape"
               "find the starting mark with meg"
               "what did nia read"
               "count between the marks with nia"
               "where is the bench key"
               "ask meg for the bench key"
               "where is the bench key"
               "where is the stop"
               "adjust the guide with meg"
               "where is the stop"
               q
               "lay the cloth with nia"
               q)
      walkthroughs
      {"wrap-end"
       (+ common #("choose a flower wrap with meg"
                   q
                   "spread blue cloth for the wrap"
                   q
                   "fold the long wrap with nia"
                   q
                   "what has been made"
                   "finish the flower wrap with meg"))
       "pocket-end"
       (+ common #("choose a small pocket with nia"
                   "where is the strip"
                   "cut the pocket piece with meg"
                   "where is the strip"
                   q
                   "fold the small pocket with nia"
                   q
                   "what has been made"
                   "finish the small pocket with meg"))}
      optional-walkthroughs
      {"wrap-end"
       (+ common #("ask meg about the green key"
                   "ask nia about her first reading"
                   "ask meg about the guide"
                   "ask nia about the note pocket"
                   "ask meg about a cut"
                   "where is the number card"
                   "write the numbers with meg"
                   "where is the number card"
                   "choose a flower wrap with meg"
                   q
                   "spread blue cloth for the wrap"
                   q
                   "fold the long wrap with nia"
                   q
                   "what has been made"
                   "finish the flower wrap with meg"))
       "pocket-end"
       (+ common #("ask meg about the green key"
                   "ask nia about her first reading"
                   "ask meg about the guide"
                   "ask nia about the note pocket"
                   "ask meg about a cut"
                   "where is the number card"
                   "write the numbers with meg"
                   "where is the number card"
                   "choose a small pocket with nia"
                   "where is the strip"
                   "cut the pocket piece with meg"
                   "where is the strip"
                   q
                   "fold the small pocket with nia"
                   q
                   "what has been made"
                   "finish the small pocket with meg"))})
