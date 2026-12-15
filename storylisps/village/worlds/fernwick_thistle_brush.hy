"An unfinished announcement on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "fernwick-thistle-brush")
      hal (v.fact "hal-amin")
      lena (v.fact "lena-amin")
      sam (v.fact "sam-flint")
      thistle (v.fact "fernwick-thistle")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      lane "cress-lane"
      tray "thistle-news-tray"
      board "thistle-news-board"
      stand "thistle-news-stand"
      sheet "thistle-news-sheet"
      notice "thistle-news-notice")

(assert (and (= (brush.one "owner") hal.id)
             (= (brush.one "used-with") thistle.id)
             (brush.allowed? "shift" hal.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "form") "comb")))
(assert (and (= (get home.fields "access") "family")
             (= (thistle.one "owner") hal.id)))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get lena.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")
             (= (get thistle.fields "pronouns") "it")))
(assert (and (= (road.attribute "access") "open")
             (in lane (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("fernwick-thistle-brush" "hal-amin" "lena-amin"
                     "sam-flint" "fernwick-thistle" "fernwick-21-fern-road"
                     "fern-road" "cress-lane"))

(defn brush-place [w]
  (at-item w brush.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn hal-place [w]
  (at-item w hal.id))

(defn notice-state [w]
  (cond
    (in "post-notice" w.story)
    "The small notice is on the stand. It says BRUSH, with no name or picture."
    (in "make-notice" w.story)
    "The small notice says BRUSH. It is not on the stand yet."
    True
    "There is no small notice yet."))

(defn hal-news [w]
  (cond
    (in "speak-quietly" w.story)
    "You told Hal that his brush was on Fern Road. You did not tell him about Lena's picture."
    (in "signal-hal" w.story)
    "Hal saw the word on the notice and came to see the brush. He was not told about Lena's picture."
    True
    "Hal has not been told about the brush by you, and he has not seen Lena's picture."))

(defn sam-memory [w]
  (cond
    (in "test-call" w.story)
    "Sam started to turn the large sheet toward the road and saw the picture through the paper. They stopped before telling the road about it."
    (in "share-picture" w.story)
    "Lena showed Sam and you the picture, away from Hal."
    True
    "Sam has not been shown the picture."))

(setv story-type
  (connected-story
    "Hal's Brush and Lena's Other Side"
    road.id
    "A sheet jumps in the breeze beside a tray on Fern Road. Under one corner is a tan wooden brush. Sam reaches for the paper; Lena reaches too. Across the junction, Hal is on Cress Lane, fetching a cloth. Lena says, much too quickly, ‘Don't read the other side!’ The paper lifts again."
    "Help the brush reach Hal without giving away Lena's picture."
    {"hand-end" #("brush-in-hals-hand"
                  "Hal holds the brush. Lena has her drawing, and Sam has taken the little notice away.")
     "stand-end" #("brush-on-the-stand"
                   "The brush and the small notice are on the stand. Lena's folded drawing stays on the board.")}

    #((Beat "catch-sheet" "catch-sheet" lena.id
       "You catch the sheet before the breeze can take it into the road. Lena takes it from you with both hands, keeping its other side toward her coat. On the tray underneath is a small tan brush. ‘That's Hal's,’ she says. Sam bends for a better look, then stops when Lena gives the paper another quick turn."
       "Lena holds the sheet; the brush is uncovered."
       :reveal #(#(sheet lena.id))
       :pattern "catch the sheet with ?thing")

      (Beat "share-picture" "share-picture" lena.id
       "Lena brings you and Sam close and turns the sheet just enough for you to see. On the back is her drawing of Thistle, with a very long tail and a brush beside it. ‘It's for Hal,’ she whispers. ‘I haven't given it to him yet.’ Sam smiles, then looks across the junction to make sure Hal is still on Cress Lane."
       "Lena showed the surprise drawing to you and Sam."
       :after #("catch-sheet")
       :pattern "hear the secret from ?thing")

      (Beat "test-call" "test-call" sam.id
       "Sam takes the sheet to make a call about the brush. ‘Found a brush, and there's a picture of—’ They lift the paper toward the road, and the light shows the cat through it. Lena's hand darts up. Sam stops in the middle of the word. ‘Oh. I thought the back was blank. That would have given it away.’"
       "Sam nearly called out the private picture after mistaking the back for blank."
       :after #("share-picture")
       :reveal #(#(sheet sam.id))
       :pattern "test the call with ?thing")

      (Beat "rest-sheet" "rest-sheet" sam.id
       "You help Sam fold the sheet with the drawing inside. They set it on the low board beside the tray, not over the brush. The fold stays shut, though one corner lifts and settles in the breeze. ‘I can ask before I use a piece of paper next time,’ Sam says. Lena gives the corner a small, firm press."
       "The folded drawing is on the board; the brush remains on the tray."
       :after #("test-call")
       :reveal #(#(sheet board))
       :pattern "fold the sheet with ?thing")

      (Beat "consider-ways" "consider-ways" sam.id
       "Sam looks from the brush to the junction. ‘We could tell Hal quietly. He'd know just where to come.’ Lena points at a little stand facing the corner. A short notice there could catch Hal's eye instead. Sam nods. ‘Only the word we need, then. No cat, no name, and no drawing.’ Hal is still across the junction."
       "Sam and Lena found a quiet message and a short notice as options."
       :after #("rest-sheet")
       :pattern "weigh the ways with ?thing")

      (Beat "make-notice" "make-notice" lena.id
       "Lena gives you a small blank card and a pencil. You print BRUSH in broad letters while she holds the card against the board. The word can be read without opening her folded sheet. Sam stands at the corner and squints back. ‘That will do,’ they say. The card stays on the board while you decide whether to use it."
       "A card marked BRUSH is ready on the board."
       :after #("consider-ways")
       :reveal #(#(notice board))
       :pattern "letter the card with ?thing")

      (Beat "choose-quiet" "choose-quiet" sam.id
       "‘I'll tell Hal myself,’ you say. Sam lowers their voice to match yours and points toward Cress Lane. ‘He's just beyond the corner. Tell him about the brush, not the paper.’ Lena keeps one hand near her folded drawing. Nobody picks up the brush or the card as a result of the choice; both are still where they were."
       "You chose a private message; nothing was moved by the choice."
       :after #("make-notice") :group "message-choice"
       :pattern "choose a quiet word with ?thing")

      (Beat "speak-quietly" "speak-quietly" hal.id
       "On Cress Lane you find Hal with a cloth in his hand. You tell him in a low voice that his brush is on a tray on Fern Road. ‘I set it there while I went for this,’ he says, lifting the cloth. He thought he would be back before the breeze got up. You say nothing about Lena's drawing."
       "Hal heard privately where his brush is."
       :after #("choose-quiet")
       :pattern "tell the brush news to ?thing")

      (Beat "invite-hal" "invite-hal" hal.id
       "You ask Hal to come back to the tray. ‘I'm happy to,’ he says, and folds the cloth over his arm. He walks ahead around the corner to Fern Road, where Sam and Lena are waiting. You can follow him there. The brush has not moved yet; Hal has only heard where it is and gone to find it."
       "Hal returned to Fern Road; the brush is still on the tray."
       :after #("speak-quietly")
       :reveal #(#(hal.id road.id))
       :pattern "invite ?thing back to the tray")

      (Beat "hand-brush" "hand-brush" hal.id
       "Hal recognizes the brush at once. He lifts it from the tray and holds it by its wooden back, with the cloth ready in his other hand. ‘There you are,’ he says, more to the brush than to anyone else. Sam tells him the breeze nearly carried a sheet away. Lena keeps the other side of the folded drawing out of sight."
       "Hal picked up and holds his brush."
       :after #("invite-hal")
       :reveal #(#(brush.id hal.id))
       :pattern "recover the brush with ?thing")

      (Beat "save-drawing" "save-drawing" lena.id
       "While Hal looks at the brush, you give Lena a little space by the board. She picks up her folded drawing and holds it against her coat. ‘I'll give it to him when I'm ready,’ she whispers. The small BRUSH card is still on the board; it did not have to call anyone after all. Hal has the brush in his hand."
       "Lena picked up her folded drawing."
       :after #("hand-brush")
       :reveal #(#(sheet lena.id))
       :pattern "save the drawing with ?thing")

      (Beat "hand-end" "hand-finish" sam.id
       "Sam picks up the small card and slips it into their pocket. ‘A quiet word did the job,’ they say, not quite as quietly as before. Hal starts wiping the wooden brush with his cloth. Lena watches for a moment and smiles at something on the inside of her folded paper, then asks Hal if he can wait for her."
       "Sam put away the unused card while Hal held the brush."
       :after #("save-drawing")
       :reveal #(#(notice sam.id))
       :pattern "finish the quiet visit with ?thing")

      (Beat "choose-notice" "choose-notice" lena.id
       "You point to the stand and choose the short notice. Lena traces the word BRUSH in the air without touching the card. ‘He can see that, but not my picture,’ she says. Sam turns toward the stand, ready to help. The card is still on the board, and the brush is still on the tray; choosing has not moved either one."
       "You chose the short notice; nothing was moved by the choice."
       :after #("make-notice") :group "message-choice"
       :pattern "choose the short notice with ?thing")

      (Beat "post-notice" "post-notice" sam.id
       "You carry the little card to the stand with Sam and set it against the frame. The broad word faces the junction. Sam puts a finger beside the card while you settle its lower edge so the breeze cannot lift it away. ‘One word,’ they say. ‘That's much less than I was about to call.’ The drawing remains folded on the board."
       "The BRUSH notice is on the stand."
       :after #("choose-notice")
       :reveal #(#(notice stand))
       :pattern "post the card with ?thing")

      (Beat "turn-notice" "turn-notice" sam.id
       "From the corner, Sam tests the view and shakes their head. You turn the card a little on its support until the letters face Cress Lane instead of the empty stretch of Fern Road. ‘Now I can read it,’ Sam calls. Lena peers from beside them and gives you a thumbs up. The brush is still on the tray."
       "The notice faces the Cress Lane corner."
       :after #("post-notice")
       :pattern "angle the card with ?thing")

      (Beat "signal-hal" "signal-hal" hal.id
       "At the Cress Lane corner you point back toward the stand. Hal follows your finger and reads the large word. ‘Brush? I left mine on Fern Road,’ he says. He has a cloth over his arm and walks around the corner to see whether the one on the tray is his. You have not shown him the folded drawing."
       "Hal read the notice and returned to Fern Road."
       :after #("turn-notice")
       :reveal #(#(hal.id road.id))
       :pattern "point out the notice to ?thing")

      (Beat "stand-brush" "stand-brush" hal.id
       "Hal lifts his brush from the tray and sets it on the lower part of the stand, under the little notice. ‘I came out to wipe it,’ he says, showing you the cloth. ‘There's a better light here.’ The tan wooden back is easy to see beside the white card. Lena's folded sheet remains on the separate board."
       "Hal moved his brush onto the stand."
       :after #("signal-hal")
       :reveal #(#(brush.id stand))
       :pattern "set the brush by the notice with ?thing")

      (Beat "stand-end" "stand-finish" lena.id
       "Lena presses the fold of her drawing once more and leaves the sheet on the board for the moment. Hal begins to wipe the brush where it rests on the stand. Sam reads the small notice again and laughs. ‘I nearly needed the whole road to hear me. That little word was enough.’ Lena looks pleased but keeps her surprise shut."
       "The brush remains on the stand and Lena's drawing stays on the board."
       :after #("stand-brush")
       :pattern "finish beside the notice with ?thing")

      (Beat "drawing-detail" "drawing-detail" lena.id
       "‘The tail is longer than Thistle's real one,’ Lena tells you. ‘I wanted Hal to know it was my drawing without me writing my name across the top.’ She makes a long curve in the air with her finger. ‘It's a surprise for him, not a secret forever. I'll choose when to show him the other side.’"
       "Lena explained the long tail and her surprise."
       :after #("share-picture")
       :pattern "ask ?thing about the drawing")

      (Beat "mistake-detail" "mistake-detail" sam.id
       "Sam rubs the back of their neck. ‘I saw the writing on one side and thought I knew the whole sheet. Then the light came through it.’ They make a small square with their hands. ‘I stopped because Lena stopped me. I hadn't called out the picture, but I was close. A smaller message gives us less to give away.’"
       "Sam described their earlier mistake with the sheet."
       :after #("test-call")
       :pattern "ask ?thing about the light")

      (Beat "brush-detail" "brush-detail" hal.id
       "Hal shows you the cloth he brought. ‘Thistle's brush has a wooden back and a round edge,’ he says. ‘I use it to groom Thistle, and I was going to wipe it.’ He smiles at the cloth. ‘I managed to remember this part of the job.’ Thistle is at home; the cat is not out on the road."
       "Hal described his brush and the cloth."
       :after #("rest-sheet")
       :pattern "ask ?thing about thistles brush"))

    :rooms [road.id lane home.id]
    :closed [home.id]
    :cast {hal.id lane lena.id road.id sam.id road.id}
    :props {brush.id tray sheet tray notice None
            tray road.id board road.id stand road.id}
    :local {tray (Entity "feature" "the low tray" #("tray")
                         "A low tray beside the public path.")
            board (Entity "feature" "the low board" #("board")
                          "A flat board beside the tray.")
            stand (Entity "feature" "the notice stand" #("stand")
                          "A small stand with a frame and a lower support.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
                          "A sheet of paper with a drawing on one side.")
            notice (Entity "feature" "the small notice" #("notice" "card")
                           "A small card with broad lettering.")}
    :fixtures [brush.id sheet notice tray board stand]
    :open-holders {tray "on" board "on" stand "on"}
    :holder-covers {tray sheet}
    :aliases {hal.id #("hal") lena.id #("lena") sam.id #("sam")
              brush.id #("brush" "thistle brush")}
    :answers {"where is thistles brush" brush-place
              "where is lenas drawing" sheet-place
              "where is hal" hal-place
              "what is on the notice" notice-state
              "what does hal know" hal-news
              "what did sam see" sam-memory}
    :village v))

(setv q "where is thistles brush?"
      common #("catch the sheet with lena" q
               "hear the secret from lena" q
               "test the call with sam" q
               "fold the sheet with sam" q
               "weigh the ways with sam" q
               "letter the card with lena" q)
      quiet-route #("choose a quiet word with sam" q
                    "go to cress lane" q
                    "tell the brush news to hal" q
                    "invite hal back to the tray" q
                    "go to fern road" q
                    "recover the brush with hal" q
                    "save the drawing with lena" q
                    "finish the quiet visit with sam" q)
      notice-route #("choose the short notice with lena" q
                     "post the card with sam" q
                     "angle the card with sam" q
                     "go to cress lane" q
                     "point out the notice to hal" q
                     "go to fern road" q
                     "set the brush by the notice with hal" q
                     "finish beside the notice with lena" q))

(setv walkthroughs
  {"hand-end" (+ common quiet-route)
   "stand-end" (+ common notice-route)})

(setv optional-walkthroughs
  {"hand-end"
   (+ common
      #("ask lena amin about the drawing" q
        "ask sam flint about the light" q
        "choose a quiet word with sam" q
        "go to cress lane" q
        "ask hal amin about thistles brush" q
        "tell the brush news to hal" q
        "invite hal back to the tray" q
        "go to fern road" q
        "recover the brush with hal" q
        "save the drawing with lena" q
        "finish the quiet visit with sam" q))})
