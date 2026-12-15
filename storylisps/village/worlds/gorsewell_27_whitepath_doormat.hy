"Two Boots and One Cloth"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-27-whitepath-doormat")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      cloth "two-boots-cloth"
      tray "two-boots-tray"
      board "two-boots-board"
      book "two-boots-book"
      spill "two-boots-spill")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (not (mat.allowed? "shift" eva.id))))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")
             (in eva.id (ott.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in "gorse-way" (street.targets "joins"))))
(assert (and (= (get mat.fields "use") "wipe")
             (= (mat.attribute "shape") "oval")))

(setv entry-room street.id
      anchor-facts #("gorsewell-27-whitepath-doormat"
                     "gorsewell-27-whitepath"
                     "whitepath"
                     "eva-piper"
                     "ott-piper"))

(defn cloth-place [w]
  (at-item w cloth))

(defn book-state [w]
  (if (in "blot-book" w.story)
    "Ott pressed a cloth against the wet corner of the book cover. He has not said that every page is dry."
    "The corner of the book cover is wet. Ott has not yet pressed a cloth against it."))

(defn promise-state [w]
  (cond
    (or (in "wipe-in-hand" w.story) (in "wipe-on-tray" w.story))
      "Ott used the cloth on his book first, and Eva used it on her boot afterward. You kept both parts of the promise."
    (in "blot-book" w.story)
      "Ott has used the cloth on his book. Eva has not yet used it on her boot."
    (in "promise" w.story)
      "You promised Ott the cloth first and Eva the same cloth afterward. Neither has used it yet."
    True
      "You have not yet promised the cloth to both of them."))

(defn boot-state [w]
  (cond
    (in "wipe-in-hand" w.story)
      "Eva wiped her boot with the cloth in her hand."
    (in "wipe-on-tray" w.story)
      "Eva wiped her boot on the cloth spread on the tray."
    True
      "Eva's boot is still wet from the spill."))

(defn choice-state [w]
  (cond
    (in "choose-hand" w.story)
      "Eva chose to use the cloth in her hand. The choice alone did not move it."
    (in "choose-tray" w.story)
      "Eva chose to use the cloth on the tray. The choice alone did not move it."
    True
      "Eva has not chosen how to use the cloth."))

(defn spill-state [w]
  (if (in "hear-spill" w.story)
    "Ott says he tipped the water while trying to save his book. The water is still on the paving."
    "Water is on the paving, but Ott has not yet told you how it got there."))

(setv story-type
  (connected-story
    "Two Boots and One Cloth"
    street.id
    "A splash jumps across Whitepath. Ott has a wet book cover, Eva has a wet boot, and one clean cloth lies on a small tray. Ott wants the cloth for the book before the water reaches the pages. Eva wants it afterward, before she walks over the coir mat at home. The open door gives a view of the mat, but the family home is not part of this visit."
    "Keep the cloth for Ott first and Eva afterward, then help Eva use it in one of two ways."
    {"hand-end" #("cloth-in-hand"
                  "Eva has the folded cloth in her hand.")
     "tray-end" #("cloth-on-tray"
                  "The cloth lies open on the tray.")}
    #(
      (Beat "listen-ott" "listen-splash" ott.id
        "Ott holds his book open on a low board, with one finger keeping the pages clear of the wet cover. ‘It was only going to be a little water,’ he says. A bead runs along the edge. He catches it with his sleeve, then looks at the clean cloth. ‘Could I have that first? I don't want the pages to stick.’"
        "Ott asked to use the cloth on his book first."
        :pattern "listen to ?thing about the splash")

      (Beat "promise" "promise-turns" eva.id
        "Eva looks from the book to her boot. ‘Let Ott use the cloth first,’ she says in her low voice. ‘Then I'd like that same cloth for my boot. A little clean water on it won't matter.’ You promise both turns. She gives a quick smile, but neither of them moves the cloth; it is still wherever it was."
        "You promised the cloth to Ott first and Eva afterward."
        :after #("listen-ott")
        :pattern "promise the turns to ?thing")

      (Beat "blot-book" "pass-cloth" ott.id
        "You pass the cloth to Ott. He presses a corner against the wet cover, lifts it, and presses again. The bead disappears before it can run between the pages. ‘There,’ he says, holding the cloth in both hands. He checks the edge of the paper with one finger. He has pressed the cloth against the cover; he doesn't claim to have checked every page."
        "Ott used the cloth to blot his book cover."
        :after #("promise")
        :carry #(cloth)
        :reveal #(#(cloth ott.id))
        :pattern "pass the cloth to ?thing")

      (Beat "return-cloth" "return-cloth" ott.id
        "Ott holds the cloth up. One corner is damp from the book cover, but there is no ink on it. At your request he lays it on the tray rather than keeping it in his hands. ‘Eva's turn,’ he says. The book stays open on its board, its pages lifted clear of the wet patch on the paving."
        "Ott returned the cloth to the tray for Eva's turn."
        :after #("blot-book")
        :reveal #(#(cloth tray))
        :pattern "ask ?thing to return the cloth")

      (Beat "discuss-boot" "discuss-boot" eva.id
        "Eva lifts the wet boot a little and looks at the bottom. ‘I could wipe it with the cloth in my hand,’ she says. ‘Or spread the cloth on the tray and rub the boot there.’ She points to the tray, then puts her foot back down. She wants to leave the mat where it belongs. Neither plan moves the cloth yet."
        "Eva described two ways to use the cloth on her boot."
        :after #("return-cloth")
        :pattern "discuss the boot with ?thing")

      (Beat "choose-hand" "choose-hand" eva.id
        "Eva bends her knee and tests how easily she can reach the boot. ‘In my hand, please. I can get the edge as well as the bottom.’ Ott watches her try, then offers to hold the tray steady if she needs it. She thanks him. This is only a choice: the cloth has not moved because of it."
        "Eva chose to wipe the boot with the cloth in her hand."
        :after #("discuss-boot")
        :group "cloth-choice"
        :pattern "choose the hand method with ?thing")

      (Beat "hand-cloth" "hand-cloth" eva.id
        "You hand Eva the cloth. She takes it by a dry edge and folds the damp corner inward, leaving a clean part outside. Ott keeps his fingers on the tray, though she doesn't need it for this way of wiping. ‘I've got it,’ she says. Her boot is still wet; she has not wiped it yet."
        "Eva received the cloth for the hand method."
        :after #("choose-hand")
        :carry #(cloth)
        :reveal #(#(cloth eva.id))
        :pattern "hand the cloth to ?thing")

      (Beat "wipe-in-hand" "wipe-in-hand" eva.id
        "Eva lifts her boot and wipes the bottom, then the wet edge, with the cloth in her hand. A dark patch appears on the cotton. She turns the cloth once and checks the heel with her thumb. ‘That will do,’ she says. The cloth stays in her hand, folded around the damp part; the mat has not been touched or moved."
        "Eva wiped her boot and kept the cloth in her hand."
        :after #("hand-cloth")
        :pattern "watch the hand wipe with ?thing")

      (Beat "hand-end" "finish-hand" ott.id
        "Ott closes his book gently and watches Eva lower her foot. She still has the folded cloth. The tray is clear, and the water on the paving catches a little light. He holds his book against his chest and speaks so softly that Eva has to lean closer. ‘My other boot wants a turn. It says it can wait.’"
        "Ott finished beside Eva, who holds the cloth."
        :after #("wipe-in-hand")
        :pattern "finish the hand turn with ?thing")

      (Beat "choose-tray" "choose-tray" eva.id
        "Eva tests her balance beside the low tray. ‘Spread it there, please. I can keep both hands free and rub the bottom of the boot across it.’ Ott puts a hand near the tray, ready to steady it. Eva points to the middle, where the cloth will have room to lie flat. The choice itself has not moved anything."
        "Eva chose to wipe the boot on the cloth on the tray."
        :after #("discuss-boot")
        :group "cloth-choice"
        :pattern "choose the tray method with ?thing")

      (Beat "spread-cloth" "spread-cloth" eva.id
        "You spread the cloth on the tray, opening the folded corner so Eva has a broad place for her boot. Ott holds the edge of the tray while you smooth the cotton. Eva sets her foot beside it, not on it yet. ‘That gives me room,’ she says. The cloth is on the tray, and her boot is still wet."
        "The cloth is spread on the tray for Eva's boot."
        :after #("choose-tray")
        :carry #(cloth)
        :reveal #(#(cloth tray))
        :pattern "spread the cloth for ?thing")

      (Beat "wipe-on-tray" "wipe-on-tray" eva.id
        "Eva puts her boot on the cloth and draws the bottom across it. Ott steadies the tray with both hands. She turns her foot to wipe the wet edge, then lifts it away. A dark mark shows on the spread cotton. ‘That did it,’ she says. The cloth remains open on the tray rather than folded in her hand."
        "Eva wiped her boot on the cloth and left it on the tray."
        :after #("spread-cloth")
        :pattern "watch the tray wipe with ?thing")

      (Beat "tray-end" "finish-tray" ott.id
        "Ott lets go of the tray and closes his book gently. The cloth stays spread out, with the dark boot mark easy to see. Eva lowers her foot beside him; the water on the paving catches a little light. He speaks so softly that she has to lean closer. ‘My other boot wants a turn. It says it can wait.’"
        "Ott finished beside the cloth spread on the tray."
        :after #("wipe-on-tray")
        :pattern "finish the tray turn with ?thing")

      (Beat "hear-spill" "hear-spill" ott.id
        "Ott points to the water on the paving. ‘I saw the pot tip and tried to lift my book away. I put the corner right in it instead.’ He makes a small face. ‘I thought the board was farther over.’ Eva doesn't laugh at him. She asks him to show you the edge he meant, and he points to the dry side."
        "Ott explained how his attempt to save the book made its cover wet."
        :after #("listen-ott")
        :pattern "ask ?thing how the water fell")

      (Beat "see-mat" "see-mat" eva.id
        "Eva points through the open door at the tan oval just inside. Its gray trim lies flat against the floor. ‘That's our mat,’ she says. ‘It stays there. I don't want to bring the wet from my boot over it.’ The coir has a plain face, without a mark. From outside, you can see it without stepping into the family home."
        "Eva showed you the mat from outside."
        :pattern "ask ?thing about the mat")

      (Beat "hear-weaving" "hear-weaving" eva.id
        "Eva rubs a thumb against her sleeve. ‘When I weave, I notice little bits that catch,’ she says. ‘The wet bottom of a boot can pick up a surprising amount on its way across a floor.’ Her voice is quiet, but she smiles at Ott. ‘And today we have a book to think about as well.’ Ott presses his lips together as if counting."
        "Eva explained why she notices what a boot can pick up."
        :pattern "ask ?thing about weaving")

      (Beat "hear-puzzle" "hear-puzzle" ott.id
        "Ott points to a line of small squares in his book. ‘I like the ones where you can try a way and find out it's wrong,’ he says. ‘Then you can try another way.’ He turns the book just enough for you to see the squares. Eva asks whether he has found the end. ‘Not yet,’ he says, pleased."
        "Ott showed you the kind of puzzle he likes."
        :pattern "ask ?thing about the puzzle")

      (Beat "check-board" "check-board" ott.id
        "You crouch beside the board with Ott. Its near edge is dry, and there is room to keep the book clear of the water on the paving. Ott puts a finger beside the edge without touching the pages. ‘I missed that bit when the pot tipped,’ he says. From this low down, the difference between board and paving is easy to see."
        "You and Ott found the dry edge of the board."
        :pattern "check the board with ?thing")

      (Beat "hear-cover" "hear-cover" ott.id
        "Ott shows you the corner of the cover he pressed with the cloth. The paper inside is not the same thing as the cover, he says, and he doesn't want to pull at the pages just to prove a point. Eva nods. He closes the cover a little, then opens it again, careful to keep the book on the dry board."
        "Ott distinguished the cover he pressed with the cloth from the pages inside."
        :after #("blot-book")
        :pattern "ask ?thing about the cover")

      (Beat "hear-edge" "hear-edge" eva.id
        "Eva traces the edge of her boot in the air with one finger. ‘The bottom isn't the only wet bit. The water came up this side too.’ She shows you where she means. ‘If I use the tray, I'll have to turn my foot. If I use my hand, I can reach around it.’ Ott tries the turn himself and nearly loses his balance."
        "Eva showed where the water reached her boot."
        :after #("return-cloth")
        :pattern "ask ?thing about the boot edge")

      (Beat "hear-time" "hear-time" eva.id
        "Eva looks at Ott's book and then at the open doorway. ‘I'm glad we aren't trying to do both things at once,’ she says. ‘A hand can only hold the cloth in one place at a time.’ Ott holds up one hand and counts its fingers. ‘Five places,’ he says. Eva answers, ‘Five fingers. Still one hand.’"
        "Eva and Ott spoke about taking turns."
        :pattern "ask ?thing about taking turns")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {eva.id street.id ott.id street.id}
    :props {mat.id home.id
            cloth tray
            tray street.id
            board street.id
            book board
            spill street.id}
    :local {cloth (Entity "item" "shared cloth" #("cloth")
                    "A small cotton cloth for Ott and Eva to use in turn.")
            tray (Entity "feature" "small tray" #("tray")
                   "A low tray with room for the cloth.")
            board (Entity "feature" "low board" #("board")
                    "A board beside the water, with a dry edge.")
            book (Entity "feature" "puzzle book" #("book")
                   "Ott's book has a cover and pages of small squares.")
            spill (Entity "feature" "water patch" #("water" "patch")
                    "Clean water has spread over a patch of paving.")}
    :details {mat.id "A plain tan coir mat with gray trim, kept at 27 Whitepath."
              street.id "The paved street runs past the open door of 27 Whitepath."}
    :aliases {eva.id #("eva")
              ott.id #("ott")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id tray board book spill]
    :open-holders {tray "on" board "on"}
    :answers {"where is the cloth" cloth-place
              "what happened to the book" book-state
              "what did i promise" promise-state
              "what happened to evas boot" boot-state
              "what did eva choose" choice-state
              "how did the water fall" spill-state
              "where is the mat" (fn [w] (at-item w mat.id))}
    :village v))

(setv common
  #("listen to ott about the splash"
    "what did i promise"
    "where is the cloth"
    "promise the turns to eva"
    "what did i promise"
    "take shared cloth"
    "where is the cloth"
    "what happened to the book"
    "pass the cloth to ott"
    "where is the cloth"
    "what happened to the book"
    "what did i promise"
    "ask ott to return the cloth"
    "where is the cloth"
    "discuss the boot with eva"))

(setv walkthroughs
  {"hand-end"
   (+ common
      #("what did eva choose"
        "choose the hand method with eva"
        "what did eva choose"
        "where is the cloth"
        "take shared cloth"
        "where is the cloth"
        "what happened to evas boot"
        "hand the cloth to eva"
        "where is the cloth"
        "watch the hand wipe with eva"
        "what happened to evas boot"
        "what did i promise"
        "finish the hand turn with ott"))
   "tray-end"
   (+ common
      #("what did eva choose"
        "choose the tray method with eva"
        "what did eva choose"
        "where is the cloth"
        "take shared cloth"
        "where is the cloth"
        "what happened to evas boot"
        "spread the cloth for eva"
        "where is the cloth"
        "watch the tray wipe with eva"
        "what happened to evas boot"
        "what did i promise"
        "finish the tray turn with ott"))})

(setv optional-common
  #("listen to ott about the splash"
    "how did the water fall"
    "ask ott how the water fell"
    "how did the water fall"
    "ask eva about the mat"
    "where is the mat"
    "ask eva about weaving"
    "ask ott about the puzzle"
    "check the board with ott"
    "ask eva about taking turns"
    "promise the turns to eva"
    "take shared cloth"
    "pass the cloth to ott"
    "ask ott about the cover"
    "ask ott to return the cloth"
    "ask eva about the boot edge"
    "discuss the boot with eva"))

(setv optional-walkthroughs
  {"hand-end"
   (+ optional-common
      #("choose the hand method with eva"
        "take shared cloth"
        "hand the cloth to eva"
        "watch the hand wipe with eva"
        "where is the cloth"
        "what did i promise"
        "finish the hand turn with ott"))
   "tray-end"
   (+ optional-common
      #("choose the tray method with eva"
        "take shared cloth"
        "spread the cloth for eva"
        "watch the tray wipe with eva"
        "where is the cloth"
        "what did i promise"
        "finish the tray turn with ott"))})
