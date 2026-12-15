"The Envelope Across Dust's Brush"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "primrose-dust-brush")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      dust (v.fact "primrose-dust")
      road (v.fact "primrose-road")
      bend (v.fact "rose-bend")
      tray "primrose-memory-tray"
      envelope "primrose-memory-envelope"
      note "primrose-memory-note"
      board "primrose-memory-board"
      door-card "primrose-memory-door-card"
      box-card "primrose-memory-box-card")

(assert (= #((get abel.fields "pronouns") (get tari.fields "pronouns")
             (get blythe.fields "pronouns") (get dust.fields "pronouns"))
           #("he" "he" "she" "it")))
(assert (and (= (brush.one "owner") abel.id)
             (= (brush.one "used-with") dust.id)
             (= (brush.one "kept-at") "primrose-29-primrose-road")))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "shape") "oval")
             (= (brush.attribute "face") "plain")))
(assert (and (brush.allowed? "take" abel.id)
             (brush.allowed? "lend" abel.id)
             (brush.allowed? "shift" abel.id)))
(assert (and (= (road.attribute "access") "open")
             (in bend.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("primrose-dust-brush" "abel-nunn" "tari-day"
                     "blythe-pope" "primrose-dust" "primrose-road" "rose-bend"))

(defn brush-place [w]
  (at-item w brush.id))

(defn note-place [w]
  (if (in "uncover" w.story)
    "The envelope is on the paving, and Abel's note is visible on the tray."
    "The envelope is on the tray. Abel says his note is underneath it."))

(defn note-evidence [w]
  (if (in "uncover" w.story)
    "The note says Tari held the door and Dust got into the empty box. It does not say which happened first."
    "Abel says he wrote a note yesterday. Its words are still covered."))

(defn tari-mistake [w]
  (cond
    (in "compare" w.story)
      "Tari thought Abel had written only about the door. He saw both the door and the box on the note."
    (in "tari-memory" w.story)
      "Tari thinks Abel wrote only about the door. He has not yet read the note today."
    True "Tari has not yet said what he thinks Abel wrote."))

(defn telling [w]
  (cond
    (in "door-end" w.story) "Blythe has heard about Tari holding the door."
    (in "box-end" w.story) "Blythe has heard about Dust climbing the box."
    (in "give-door" w.story) "Blythe has the door card, but has not yet heard the account."
    (in "display-box" w.story) "The box card is on Blythe's board, but she has not yet heard the account."
    (in "write-door" w.story) "The door card is written; Blythe has not received it."
    (in "write-box" w.story) "The box card is written; Blythe has not received it."
    (in "choose-door" w.story) "You chose the door, but have not written a card."
    (in "choose-box" w.story) "You chose the box, but have not written a card."
    True "No part has been chosen to tell Blythe yet."))

(defn card-place [w]
  (cond
    (in "write-door" w.story) (at-item w door-card)
    (in "write-box" w.story) (at-item w box-card)
    True "Neither card has been written yet."))

(setv story-type
 (connected-story
  "The Envelope Across Dust's Brush"
  road.id
  "An envelope lands across a tray on Primrose Road. Beside it, Dust's small cream brush lies on the paving. Abel reaches for the envelope at the same moment as Tari, and both stop. ‘Don't let it blow away,’ says Tari. ‘Don't cover the writing,’ says Abel. Blythe is waiting on Rose Bend for one good detail from yesterday afternoon. Abel is Tari's friend, but they can't agree what came first."
  "Find out what the note can show, then choose one part of the afternoon to tell Blythe."
  {"door-end" #("door-told" "Blythe keeps the door card in her hand.")
   "box-end" #("box-told" "The box card remains visible on Blythe's board.")}
  #((Beat "notice" "call-abel" abel.id
     "‘That's Dust's brush,’ Abel says, in his quiet voice. He set it down while he caught the tray. He brought it out from home to show Tari its round wooden back, not to lend it. The cat stayed at home. Abel points at the envelope. ‘My note is under that. I wrote it after we stood by the door yesterday.’"
     "Abel identified the brush and the covered note."
     :pattern "call ?thing over the envelope")

    (Beat "tari-memory" "hear-tari" tari.id
     "Tari gives the envelope a careful tap. ‘The door was shut when Dust got into the box. I held it afterward. That's what you wrote, isn't it?’ Abel shakes his head. He remembers Tari holding the door open before the cat got in. Tari grins. ‘Your note will settle it. You only wrote about me holding the door.’ Abel isn't so sure."
     "Tari remembered a different order and guessed what the note said."
     :after #("notice") :pattern "hear ?thing remember the afternoon")

    (Beat "prepare" "ready-abel" abel.id
     "Abel puts a hand beside the tray, ready to keep it steady. The envelope has stopped moving, but it covers the note. ‘Lift the envelope, please, and leave it on the paving,’ he says. Tari watches the edge of the paper. He had pressed the envelope down to stop it blowing away and hadn't noticed that it hid the writing."
     "Abel made the tray ready for the envelope to be lifted."
     :after #("tari-memory") :pattern "ready the tray with ?thing")

    (Beat "uncover" "uncover-note" abel.id
     "You lift the envelope and lay it on the paving. Abel holds the tray steady. A small folded note is visible underneath, with dark writing on its upper face. Tari leans closer, then stops himself from touching it. ‘I was trying to save the paper,’ he says. ‘I managed to hide it instead.’ Abel's quick smile comes and goes."
     "The envelope moved to the paving, leaving the note visible."
     :after #("prepare") :reveal #(#(envelope road.id))
     :pattern "lift the envelope with ?thing")

    (Beat "read-note" "read-with-abel" abel.id
     "You read the note aloud: ‘Tari held the door. Dust got into the empty box.’ The two short lines sit one above the other. There is no word saying which happened first. Abel turns the note on the tray to see whether anything is written on the back; there isn't. He puts it back with the writing visible. Tari reads it again."
     "The note recorded both events but did not give their order."
     :after #("uncover") :pattern "read the note with ?thing")

    (Beat "compare" "compare-tari" tari.id
     "‘I was wrong about the note,’ Tari says. ‘You did write about the box.’ He puts a finger beside each line without covering either. ‘But I still remember the door shut.’ Abel remembers it open. The writing has changed Tari's mind about what Abel wrote, not about what Tari saw. Abel agrees that his two lines cannot decide the order."
     "Tari corrected his guess about the note without changing his memory."
     :after #("read-note") :pattern "compare the lines with ?thing")

    (Beat "brush-detail" "study-brush" abel.id
     "Abel lifts Dust's brush for you to see, then sets it back on the paving beside the tray. Its cream face is plain, its wooden back round and smooth. ‘I had it in my hand yesterday,’ he says. ‘I remember putting it away later, but I didn't write down when.’ He keeps the brush with him; the note says nothing about it."
     "Abel showed the brush and returned it to the paving."
     :after #("compare") :pattern "study the brush with ?thing")

    (Beat "decide" "weigh-abel" abel.id
     "Blythe asked for one detail to add to her own account of the afternoon. Abel says she wasn't there to see the door or the box. ‘Tell her about Tari holding the door, or about Dust climbing the box,’ he says. Tari wants the cat to get its share of the story. Abel would like Blythe to hear that Tari helped. Neither asks you to settle the order."
     "Abel and Tari offered two details for Blythe."
     :after #("brush-detail") :pattern "weigh the two details with ?thing")

    (Beat "choose-door" "choose-door-detail" abel.id
     "You choose the door. Abel nods toward Tari. ‘He stood there holding it for me, whatever we remember about the box.’ Tari gives a little bow. The note is still on the tray, and no card has been written. Abel finds a blank card in his pocket and offers it for you to write on. He waits while you make room beside the tray."
     "The door detail was chosen; no card moved."
     :after #("decide") :group "detail-choice"
     :pattern "choose the door detail with ?thing")

    (Beat "write-door" "write-door-card" abel.id
     "You write ‘Tari held the door’ on Abel's blank card. Abel reads the words over your shoulder. ‘That much is on the note,’ he says. You put the card in your pack to carry it to Blythe. The original note remains visible on the tray. Tari asks you not to make him sound as if he held the door all afternoon."
     "The door card was written and placed in your pack."
     :after #("choose-door") :reveal #(#(door-card "pack"))
     :pattern "write the door card with ?thing")

    (Beat "give-door" "give-door-card" blythe.id
     "On Rose Bend, you hand Blythe the card. She holds it close to her glasses and reads it once. ‘A door,’ she says. ‘I can see why Abel thought that mattered.’ She keeps the card in her hand rather than putting it on her small board. She looks up at you, waiting to hear the part that fits around those four words."
     "Blythe took and read the door card."
     :after #("write-door") :carry #(door-card)
     :reveal #(#(door-card blythe.id))
     :pattern "hand the door card to ?thing")

    (Beat "door-end" "tell-door" blythe.id
     "You tell Blythe that Tari held the door for Abel yesterday afternoon. You add that Abel and Tari remember the order differently, and that the note doesn't settle it. She nods and keeps the card in her hand. ‘Good,’ she says softly. ‘I'll leave room for the door to be either open or shut. It may enjoy the choice.’"
     "Blythe heard the door detail and its uncertain order."
     :after #("give-door") :pattern "tell the door detail to ?thing")

    (Beat "choose-box" "choose-box-detail" tari.id
     "You choose the box. Tari's smile returns. ‘Dust got all the way up without asking either of us to lift it,’ he says. Abel points out that the note calls the box empty, not tall. The note stays on the tray, and no card has been written. Tari offers you a blank card from his pocket and asks you to make the letters large."
     "The box detail was chosen; no card moved."
     :after #("decide") :group "detail-choice"
     :pattern "choose the box detail with ?thing")

    (Beat "write-box" "write-box-card" tari.id
     "You write ‘Dust got into the empty box’ in large letters on Tari's card. Tari reads it and is about to add ‘very tall,’ then looks at Abel and leaves the words alone. You put the card in your pack for the walk to Blythe. The original note remains visible on the tray, with both its short lines unchanged."
     "The box card was written and placed in your pack."
     :after #("choose-box") :reveal #(#(box-card "pack"))
     :pattern "write the box card with ?thing")

    (Beat "display-box" "display-box-card" blythe.id
     "Blythe brings her small board level while you take out the card. You lay it on the board, writing up. She reads it through her glasses, then holds the board so that you can see the words too. ‘An empty box,’ she says. ‘That leaves a little room for the cat.’ She waits for you to tell her what happened."
     "The box card was placed visibly on Blythe's board."
     :after #("write-box") :carry #(box-card)
     :reveal #(#(box-card board))
     :pattern "lay the box card beside ?thing")

    (Beat "box-end" "tell-box" blythe.id
     "You tell Blythe that Dust got into the empty box yesterday afternoon. You add that Abel and Tari remember the order differently, and that the note doesn't settle it. Blythe leaves the card on her board and looks at the space above the words. ‘I'll tell the box it was very tall,’ she says quietly. ‘It won't mind being asked.’"
     "Blythe heard the box detail and its uncertain order."
     :after #("display-box") :pattern "tell the box detail to ?thing")

    (Beat "tari-door" "ask-door-memory" tari.id
     "Tari holds out one arm as if a door were against his hand. ‘I remember the weight of it,’ he says. ‘I remember looking down at Dust, too. I thought the cat was already on the box when I opened the door.’ He lowers his arm. ‘That's my memory. Abel was there as well, and his is different.’"
     "Tari described his memory of the door."
     :after #("tari-memory") :pattern "ask ?thing about the door")

    (Beat "abel-writing" "ask-writing" abel.id
     "‘I wrote quickly,’ Abel says. ‘The two things seemed worth remembering. I didn't know we'd want their order today.’ He traces two short lines in the air, not touching the note. ‘A line above another can be a list. I can't say now that I meant it as a clock.’ Tari gives him a look. ‘A watchmaker saying that!’"
     "Abel explained why his lines do not establish an order."
     :after #("read-note") :pattern "ask ?thing about his writing")

    (Beat "tari-box" "ask-box-memory" tari.id
     "‘It was an empty box,’ Tari says. ‘Dust put its front feet up first, then got in. I remember the little sound when it landed.’ He makes a soft tap on the side of his boot. ‘I wanted to tell Blythe that bit because she likes cats. I wasn't watching a clock, and I don't have a time written down.’"
     "Tari described the box and the sound he remembers."
     :after #("compare") :pattern "ask ?thing about the box")

    (Beat "abel-brush" "ask-brush-care" abel.id
     "Abel says the brush is for grooming Dust. ‘It usually has its place on a hook at home. I wipe it when it needs it.’ He rubs a thumb against his own sleeve instead of touching the brush again. ‘Yesterday I had it in my hand. I can't use that to prove when the door opened, much as I'd like to.’"
     "Abel described the brush and its usual place."
     :after #("brush-detail") :pattern "ask ?thing about brush care")

    (Beat "blythe-wish" "ask-blythe" blythe.id
     "Blythe rests a hand on her small board. ‘I asked for one detail, not a whole afternoon,’ she says. ‘Leave me room to write it in my own words.’ She wasn't there when Dust got into the box or when Tari held the door. ‘If there's something they don't know, you can tell me that too. A little space on the page will be fine.’"
     "Blythe explained what she wanted and what she did not witness."
     :pattern "ask ?thing what she wants")

    (Beat "tari-envelope" "ask-envelope" tari.id
     "Tari points to the place where the envelope had covered the note. ‘The wind caught its edge, so I pressed it down. Then I saw Abel looking at me as if I'd shut a book he was reading.’ He laughs at himself. ‘I meant to keep the writing from flying off. I didn't mean to keep everyone from seeing it.’"
     "Tari explained why he covered the note."
     :after #("uncover") :pattern "ask ?thing about the envelope"))

  :rooms [road.id bend.id]
  :cast {abel.id road.id tari.id road.id blythe.id bend.id}
  :props {brush.id road.id tray road.id envelope tray note tray
          board bend.id door-card None box-card None}
  :local
  {tray (Entity "feature" "the small tray" #("tray")
         "A small tray Abel brought outside. It has room for his note.")
   envelope (Entity "feature" "the envelope" #("envelope")
             "An envelope with a folded edge.")
   note (Entity "feature" "Abel's note" #("note")
         "The note reads: Tari held the door. Dust got into the empty box.")
   board (Entity "feature" "Blythe's board" #("board")
          "Blythe's small board has a flat place for a card.")
   door-card (Entity "item" "the door card" #("door card")
              "The card reads: Tari held the door.")
   box-card (Entity "item" "the box card" #("box card")
             "The card reads: Dust got into the empty box.")}
  :details {brush.id "Dust's small cream brush has a plain face and a round wooden back."}
  :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")
            brush.id #("brush" "dusts brush")}
  :fixtures [brush.id tray envelope note board]
  :open-holders {tray "on" board "on"}
  :holder-covers {tray envelope}
  :answers {"where is dusts brush" brush-place
            "where is abels note" note-place
            "what does the note prove" note-evidence
            "what did tari get wrong" tari-mistake
            "which part is being told" telling
            "where is the chosen card" card-place}
  :village v))

(setv common
  #("call abel over the envelope"
    "hear tari remember the afternoon"
    "ready the tray with abel"
    "where is abels note"
    "lift the envelope with abel"
    "where is abels note"
    "read the note with abel"
    "compare the lines with tari"
    "study the brush with abel"
    "weigh the two details with abel"))

(setv walkthroughs
  {"door-end"
   (+ common
      #("choose the door detail with abel"
        "where is the chosen card"
        "write the door card with abel"
        "where is the chosen card"
        "go to rose bend"
        "hand the door card to blythe"
        "where is the chosen card"
        "tell the door detail to blythe"))
   "box-end"
   (+ common
      #("choose the box detail with tari"
        "where is the chosen card"
        "write the box card with tari"
        "where is the chosen card"
        "go to rose bend"
        "lay the box card beside blythe"
        "where is the chosen card"
        "tell the box detail to blythe"))})

(setv optional-walkthroughs
  {"door-end"
   (+ common
      #("ask tari about the door"
        "ask abel about his writing"
        "ask tari about the box"
        "ask abel about brush care"
        "ask tari about the envelope"
        "choose the door detail with abel"
        "write the door card with abel"
        "go to rose bend"
        "ask blythe what she wants"
        "hand the door card to blythe"
        "tell the door detail to blythe"))
   "box-end"
   (+ common
      #("ask tari about the door"
        "ask abel about his writing"
        "ask tari about the box"
        "ask abel about brush care"
        "ask tari about the envelope"
        "choose the box detail with tari"
        "write the box card with tari"
        "go to rose bend"
        "ask blythe what she wants"
        "lay the box card beside blythe"
        "tell the box detail to blythe"))})
