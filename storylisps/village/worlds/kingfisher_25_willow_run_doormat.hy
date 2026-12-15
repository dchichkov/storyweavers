"A wet sign and a choice of hands on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-25-willow-run-doormat")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      sheet "willow-sign-sheet"
      tray "willow-sign-tray"
      patch "willow-sign-patch"
      cloth "willow-sign-cloth"
      board "willow-sign-board"
      wedge "willow-sign-wedge")

(assert (and (= (mat.attribute "base") "coir")
             (not (mat.allowed? "shift" vik.id))))
(assert (and (= (mat.one "owner") home.id)
             (not (get mat.fields "portable"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (in vik.id (tara.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("kingfisher-25-willow-run-doormat"
                     "kingfisher-25-willow-run"
                     "willow-run"
                     "vik-crow"
                     "tara-crow"))

(defn sheet-place [w]
  (at-item w sheet))

(defn mat-place [w]
  (at-item w mat.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn board-place [w]
  (at-item w board))

(defn plan-state [w]
  (cond
    (in "support-finish" w.story)
      "The sheet is on the raised board. The board rests on the folded card."
    (in "raise-sheet" w.story)
      "The sheet is on the raised board; Tara and Vik haven't finished yet."
    (in "brace-board" w.story)
      "The board rests on the folded card. The sheet hasn't been raised onto it."
    (in "set-wedge" w.story)
      "The folded card is on the street. The board hasn't been set on it."
    (in "choose-support" w.story)
      "Tara chose the support. Nothing has been moved for it yet."
    (in "turn-finish" w.story)
      "The sheet lies flat on the tray after passing between Vik and Tara."
    (in "lower-sheet" w.story)
      "The sheet is on the tray; Tara and Vik haven't finished yet."
    (in "pass-sheet" w.story)
      "Tara has the sheet. She hasn't lowered it onto the tray."
    (in "lift-sheet" w.story)
      "Vik has the sheet. Tara hasn't taken her turn yet."
    (in "choose-turns" w.story)
      "Tara chose to take turns. The sheet hasn't been lifted yet."
    (in "compare" w.story)
      "Tara has heard both ideas and hasn't chosen either."
    True
      "Tara hasn't chosen a way to move the sheet."))

(defn slip-state [w]
  (cond
    (in "catch-sheet" w.story)
      "Tara tipped the tray by mistake. You caught the sliding sheet and brought it down to the clear patch."
    (in "call-tara" w.story)
      "Tara has steadied the tray, but the loose corner is still lifting."
    True
      "A corner of the sheet is lifting from the tray."))

(defn cloth-state [w]
  (cond
    (in "lay-cloth" w.story)
      "Vik pressed his cloth against the water and laid it on the street."
    (in "blot-water" w.story)
      "Vik pressed his cloth against the water and still has the cloth."
    True
      "Vik hasn't brought out his cloth."))

(setv story-type
  (connected-story
    "Tara's Sign in the Wind"
    street.id
    "A wet sheet lifts at one corner of a tray on Willow Run. Tara catches the tray before it tips, but the sheet begins to slide. Vik is beside her, holding a board. They brought the sign outside so its wet paint would stay clear of the doormat at home. Tara wants the sign to dry where she can see it; Vik wants to keep the wet side from folding onto itself."
    "Catch the sheet, then help Tara choose and carry out a way to leave it to dry."
    {"turn-finish" #("sheet-on-tray" "The painted sheet lies flat on the tray.")
     "support-finish" #("sheet-on-board" "The painted sheet rests on the raised board.")}

    #((Beat "call-tara" "call-tara" tara.id
       "‘Tara, the corner!’ you say. She grips the tray with both hands. A blue line shines on the paper, and a small bead of water runs toward the edge. ‘I thought I could lift it by myself,’ she says. ‘Then the tray tipped.’ Vik lowers the board beside them. The sheet is still on the tray, but one corner moves in the air."
       "Tara steadied the tray while the sheet remained on it."
       :pattern "call ?thing about the corner")

      (Beat "catch-sheet" "catch-sheet" tara.id
       "You catch the near edge as Tara lowers the tray. The sheet slides free without folding, and together you bring it down onto a clear patch of paving. The wet blue letters face up. Tara lets out a breath. ‘I pulled the tray instead of the paper,’ she says. The tray is empty now, and the sheet lies where you can reach it."
       "The sliding sheet came off the tray onto the clear patch."
       :after #("call-tara")
       :reveal #(#(sheet patch))
       :pattern "catch the sheet with ?thing")

      (Beat "blot-water" "blot-water" vik.id
       "A drop has landed beside the sheet. Vik takes a cloth from his pocket, folds it over his finger and presses it against the water before it can run under the paper. ‘There,’ he says in his low voice. He keeps the cloth in his hand, away from the blue letters. Tara watches the mark on the paving grow smaller without rubbing at it."
       "Vik brought out his cloth and pressed it against the water."
       :after #("catch-sheet")
       :reveal #(#(cloth vik.id))
       :pattern "blot the water with ?thing")

      (Beat "lay-cloth" "lay-cloth" vik.id
       "You point out a dry spot beside the tray. Vik lays the folded cloth there, with its wet side up. ‘Now I have both hands,’ he says. Tara bends to read the sign without touching the paint. A breeze comes along the paved street and lifts a strand of her hair. The sheet stays flat for the moment."
       "Vik laid his cloth beside the tray."
       :after #("blot-water")
       :reveal #(#(cloth street.id))
       :pattern "clear the cloth with ?thing")

      (Beat "read-sheet" "read-sheet" sheet
       "You crouch beside the sheet and read the blue words: WIPE BOOTS. Tara has given each letter a broad edge, and the last one still has a bright wet patch. ‘I want it near the door when it's dry,’ she says. Vik points to a corner without touching it. There is enough plain paper there for a careful hand."
       "The visitor read Tara's wet sign and found a plain corner."
       :after #("catch-sheet")
       :pattern "read the words on ?thing")

      (Beat "compare" "compare" tara.id
       "Tara holds up a folded piece of card. ‘We could make the board stand a little way up, then rest the sign on it.’ Vik considers the flat tray. ‘Or we could take turns holding the paper while we get it back there.’ You test the board's edge with a finger. Both ideas need another pair of hands, but in different places."
       "Tara and Vik offered two ways to move the sign."
       :after #("lay-cloth" "read-sheet")
       :pattern "compare the ideas with ?thing")

      (Beat "choose-turns" "choose-turns" tara.id
       "‘Let's take turns,’ Tara says. She points to the plain corners and then to the empty tray. Vik offers to hold the first edge while you help lift; Tara will take the other turn before the paper goes down. The sheet is still on the patch. She bends her knees and waits for you rather than reaching across it."
       "Tara chose to take turns; the sheet stayed on the patch."
       :after #("compare")
       :group "sign-choice"
       :pattern "choose taking turns with ?thing")

      (Beat "lift-sheet" "lift-sheet" vik.id
       "You lift one plain corner while Vik takes the other. The paper gives a little in the middle, so you raise it slowly and keep the wet words facing up. Vik takes its weight between his hands. ‘I've got this end,’ he says. You let go once he has the whole sheet; Tara comes around to face him."
       "Vik took the sheet from the patch and holds it."
       :after #("choose-turns")
       :reveal #(#(sheet vik.id))
       :pattern "lift the sheet with ?thing")

      (Beat "pass-sheet" "pass-sheet" tara.id
       "Tara puts her hands beneath the plain edges. You watch the middle while Vik eases his fingers away, and she takes the sheet from him without letting the painted side fold. ‘My turn,’ she says with a smile, looking over its top. Vik moves the empty tray within her reach. He keeps his hands clear until she asks for help lowering the paper."
       "Tara took the sheet from Vik."
       :after #("lift-sheet")
       :reveal #(#(sheet tara.id))
       :pattern "pass the sheet to ?thing")

      (Beat "lower-sheet" "lower-sheet" tara.id
       "You guide the near corner while Tara lowers the sheet onto the tray. Its edges settle flat, and the blue words face the sky again. She releases her side only after yours is down. ‘That was much easier when I knew whose turn it was,’ she says. The clear patch is empty, and the sign can be seen on the tray."
       "The sheet moved from Tara's hands to the tray."
       :after #("pass-sheet")
       :reveal #(#(sheet tray))
       :pattern "settle the sheet with ?thing")

      (Beat "turn-finish" "turn-finish" vik.id
       "Vik bends beside the tray and reads the words without touching them. ‘I can see the last letter shine,’ he says. ‘Let's leave it a little longer.’ Tara sits back on her heels, pleased with the broad blue writing. You have given each other room to change hands, and the sign now has a flat place to dry."
       "The sheet was left flat on the tray."
       :after #("lower-sheet")
       :pattern "leave the flat sign with ?thing")

      (Beat "choose-support" "choose-support" tara.id
       "‘Let's make the support,’ Tara says. She holds up the folded card, then measures its height against the board with her fingers. Vik offers to steady the card while you set the board over it. The sheet remains on the patch. Tara keeps the card in her hand for now; choosing the idea hasn't put any part of it in place."
       "Tara chose the support; its parts stayed where they were."
       :after #("compare")
       :group "sign-choice"
       :pattern "choose a support with ?thing")

      (Beat "set-wedge" "set-wedge" tara.id
       "Tara passes you the folded card. You set it on the paving with its broad folded edge down, and Vik holds it there with one finger. The two sides make a low, firm shape. ‘Not too high,’ Tara says. ‘I don't want the sign to slide again.’ The card is on the street, and the board is still beside it."
       "The folded card moved from Tara's hand to the street."
       :after #("choose-support")
       :reveal #(#(wedge street.id))
       :pattern "set the folded card with ?thing")

      (Beat "brace-board" "brace-board" vik.id
       "While Vik steadies the card, you set one end of the board on it. The other end rests on the paving. The board makes a gentle slope rather than a tall stand. You press its edge lightly; it stays in place. Tara leans close to see the gap beneath it. ‘That gives the wet side some air,’ she says."
       "The board moved onto the folded-card support."
       :after #("set-wedge")
       :reveal #(#(board wedge))
       :pattern "brace the board with ?thing")

      (Beat "raise-sheet" "raise-sheet" tara.id
       "You lift the plain near corner of the sheet and Tara takes the far one. Together you bring it from the patch to the board, keeping the blue side up. Vik steadies the board until the paper is down. Its lower edge rests against the board's small lip. Tara lets go, then waits to see whether the sheet will move."
       "The sheet moved from the patch onto the raised board."
       :after #("brace-board")
       :reveal #(#(sheet board))
       :pattern "raise the sheet with ?thing")

      (Beat "support-finish" "support-finish" vik.id
       "Vik takes his finger from the board. It stays on the folded card, and the sheet stays against the low lip. Tara steps to one side to read the blue words at their new angle. ‘It looks like a sign already,’ she says. The tray remains empty. The board and card give the paper a raised place to dry."
       "The sheet was left on the board above the folded card."
       :after #("raise-sheet")
       :pattern "leave the raised sign with ?thing")

      (Beat "ask-slip" "ask-slip" tara.id
       "‘I pulled at the edge of the tray because I thought it was the paper,’ Tara says. She shows you the shape her hands made, one above the other. ‘The paper moved when the tray tipped. You caught it before it folded.’ She laughs at the mix of her hands, then opens them wide. ‘Next time I'll look before I pull.’"
       "Tara described how she tipped the tray."
       :after #("catch-sheet")
       :pattern "ask ?thing about the slip")

      (Beat "ask-mat" "ask-mat" vik.id
       "‘The mat is inside at home,’ Vik says. ‘It's the tan coir one, with a gray edge. It was dry when I came out.’ He rubs his boot on the paving, then stops. ‘It does a good job for boots. Wet blue paint is another matter, so we brought the sign outside to dry.’ He has not brought the mat out."
       "Vik described the mat he saw before coming outside."
       :after #("call-tara")
       :pattern "ask ?thing about the mat")

      (Beat "ask-letters" "ask-letters" tara.id
       "Tara traces a large S in the air, keeping her finger away from the sign. ‘I wanted the words big enough to read before someone reached the door,’ she says. ‘Vik said my first letters were too small, so I made these.’ Her voice is soft, but she sounds pleased. ‘The last S took the most paint. It kept getting wider.’"
       "Tara explained the large blue letters."
       :after #("read-sheet")
       :pattern "ask ?thing about the letters")

      (Beat "ask-timing" "ask-timing" vik.id
       "Vik holds his hands a little way apart. ‘When two people share a piece of paper, it helps to say when you're letting go,’ he says. ‘I can hold an edge, but I can't see what the other pair of hands is doing from underneath.’ Tara answers, ‘I can say when I've got it.’ Vik smiles at her. ‘That will do.’"
       "Vik explained how he would coordinate a handoff."
       :after #("compare")
       :pattern "ask ?thing about timing")

      (Beat "ask-board" "ask-board" tara.id
       "‘The board has a little lip on one edge,’ Tara says. She draws a short line in the air with one finger. ‘That edge can keep a sheet from sliding down a gentle slope.’ She presses her palms together and then opens them like a folded card. ‘The card makes the other end higher. It doesn't need to be very high.’"
       "Tara described the board's lip and the folded-card support."
       :after #("compare")
       :pattern "ask ?thing about the board"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {vik.id street.id tara.id street.id}
    :props {mat.id home.id
            sheet tray
            tray street.id
            patch street.id
            cloth None
            board street.id
            wedge tara.id}
    :local {sheet (Entity "feature" "the painted sheet" #("sheet" "sign")
                    "A sheet with broad blue words and plain paper at its corners.")
            tray (Entity "feature" "the flat tray" #("tray")
                   "A flat tray with room for the sheet.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the tray.")
            cloth (Entity "feature" "Vik's cloth" #("cloth")
                    "A small cloth, folded over.")
            board (Entity "feature" "the sign board" #("board")
                    "A light board with a small lip along one edge.")
            wedge (Entity "feature" "the folded card" #("card")
                    "A piece of card folded into a low support.")}
    :fixtures [mat.id sheet tray patch cloth board wedge]
    :open-holders {tray "on" patch "on" board "on" wedge "on"}
    :aliases {vik.id #("vik") tara.id #("tara") mat.id #("doormat" "mat")}
    :answers {"where is the sheet" sheet-place
              "where is the doormat" mat-place
              "where is the cloth" cloth-place
              "where is the board" board-place
              "what is the plan" plan-state
              "what happened to the sheet" slip-state
              "what happened to the water" cloth-state}
    :village v))

(setv common
  #("call tara about the corner"
    "where is the sheet"
    "catch the sheet with tara"
    "where is the sheet"
    "blot the water with vik"
    "where is the sheet"
    "clear the cloth with vik"
    "where is the sheet"
    "read the words on sheet"
    "compare the ideas with tara"
    "where is the sheet"))

(setv turns
  #("choose taking turns with tara"
    "where is the sheet"
    "lift the sheet with vik"
    "where is the sheet"
    "pass the sheet to tara"
    "where is the sheet"
    "settle the sheet with tara"
    "where is the sheet"
    "leave the flat sign with vik"))

(setv support
  #("choose a support with tara"
    "where is the sheet"
    "set the folded card with tara"
    "where is the sheet"
    "brace the board with vik"
    "where is the sheet"
    "raise the sheet with tara"
    "where is the sheet"
    "leave the raised sign with vik"))

(setv walkthroughs
  {"turn-finish" (+ common turns)
   "support-finish" (+ common support)})

(setv optional-walkthroughs
  {"turn-finish"
    (+ common
       #("ask tara about the slip"
         "ask vik about the mat"
         "ask tara about the letters"
         "ask vik about timing"
         "ask tara about the board"
         "where is the doormat"
         "what is the plan")
       turns)
   "support-finish"
    (+ common
       #("ask tara about the slip"
         "ask vik about the mat"
         "ask tara about the letters"
         "ask vik about timing"
         "ask tara about the board"
         "where is the board"
         "what happened to the water")
       support)})
