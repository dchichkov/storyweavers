"Ren and Mika have one bell before two errands come due."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ren-tan-gloves")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      home (v.fact "coppermead-29-copper-way")
      road (v.fact "copper-way")
      patch "ren-bell-patch"
      tray "ren-bell-tray"
      board "ren-bell-board"
      sheet "ren-bell-sheet"
      cards "ren-bell-cards"
      stone "ren-bell-stone")

(assert (and (= (gloves.attribute "base") "wool")
             (= (get gloves.fields "use") "warm")))
(assert (and (= (gloves.one "owner") ren.id)
             (gloves.allowed? "shift" ren.id)))
(assert (and (= (get ren.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")
             (= (get mika.fields "role") "clerk")))
(assert (and (in mika.id (ren.targets "neighbor"))
             (= (get home.fields "access") "family")
             (= (gloves.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in "nettle-end" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("ren-tan-gloves" "ren-tan" "mika-north"
                     "coppermead-29-copper-way" "copper-way"))

(defn sheet-place [w]
  (at-item w sheet))

(defn cards-place [w]
  (at-item w cards))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn sheet-face [w]
  (cond
    (in "show-sheet" w.story)
      "The written side of the delivery sheet faces up on the board."
    (in "peek-sheet" w.story)
      "You saw the writing under one corner. The sheet is still face down on the tray."
    True
      "The delivery sheet has fallen with its blank side up."))

(defn card-order [w]
  (cond
    (in "check-order" w.story)
      "Mika checked the order of the cards on the board."
    (in "arrange-cards" w.story)
      "You arranged the cards on the board, but Mika has not checked them yet."
    (in "spread-cards" w.story)
      "The cards are on the board, ready to be put in order."
    (in "gather-cards" w.story)
      "The cards are back on the tray, still out of order."
    (in "fumble-cards" w.story)
      "Ren's attempt sent the cards onto the patch."
    True
      "The cards are on the tray. Mika has not put them in order."))

(defn bell-state [w]
  (cond
    (in "sign-end" w.story)
      "The bell has sounded. The delivery sheet was ready for it; the cards must wait."
    (in "cards-end" w.story)
      "The bell has sounded. The cards were ready for it; the delivery sheet must wait."
    True
      "The bell has not sounded yet. There is time for one of the two jobs."))

(defn chosen-job [w]
  (cond
    (in "choose-sign" w.story)
      "You chose to make the delivery sheet visible first."
    (in "choose-cards" w.story)
      "You chose to put Mika's cards in order first."
    (in "weigh-jobs" w.story)
      "Both jobs are ready for a choice; neither has been chosen."
    True
      "You have not yet compared the two jobs."))

(setv story-type
 (connected-story
  "The Bell and Ren's Blank Sheet" road.id
  "A sheet slides across Copper Way and stops against your boot, blank side up. Ren reaches for it; Mika catches a tray before its small cards follow. ‘That's my delivery sheet,’ Ren says softly. ‘The bell is close, and I still need to show the writing.’ Mika looks at the cards. ‘I need these in order by that same bell.’"
  "Catch the sheet, discover what the two jobs need, and choose which one can be ready at the bell."
  {"sign-end" #("sheet-ready" "The written sheet stays on the board. Mika's cards wait on the tray.")
   "cards-end" #("cards-ready" "The ordered cards stay on the board. Ren's sheet waits on the tray.")}
  #((Beat "pin-sheet" "pin-sheet" sheet
     "You put your hand on the sheet before the breeze can lift it again. Its edge scrapes against the paving. Ren brings the tray close, and you slide the sheet onto it, blank side up. ‘Thank you,’ he says. Mika holds the tray level with both hands. The little cards have stayed aboard, though their corners are no longer in a neat stack."
     "You caught the sheet and moved it to the tray."
     :reveal #(#(sheet tray))
     :pattern "pin ?thing against the paving")

    (Beat "hear-cards" "hear-cards" mika.id
     "Mika touches the edge of the scattered stack. ‘These are the numbers I need for my errand. I can read them, but I want them in order before the bell, so I don't have to stop and search later.’ They look at Ren's sheet and then at the small board. ‘There's room to work on the board, but not much time for both jobs.’"
     "Mika needs the number cards ordered before the bell."
     :after #("pin-sheet")
     :pattern "hear about the numbers from ?thing")

    (Beat "peek-sheet" "peek-sheet" sheet
     "You lift one corner of the sheet. Thick dark letters show underneath: DELIVERY HERE, with an arrow toward the clear side of the street. The rest stays against the tray. Ren gives a quick smile. ‘I put it down the wrong way when I ran after it. If the writing faces up on the board, it can be read from the path.’"
     "You found the writing under the sheet."
     :after #("hear-cards")
     :pattern "peek under ?thing")

    (Beat "fetch-gloves" "fetch-gloves" ren.id
     "Ren rubs his hands. ‘They're too cold to feel that edge properly. I'll fetch my gloves.’ He goes to his door and returns with his own small brown wool gloves, gray at the trim. He pulls them on and bends his fingers. ‘Better for the cold,’ he says. Mika shifts the tray toward him while you keep a hand near the sheet."
     "Ren fetched and put on his own gloves."
     :after #("peek-sheet")
     :reveal #(#(gloves.id ren.id))
     :pattern "ask ?thing to fetch his gloves")

    (Beat "fumble-cards" "fumble-cards" ren.id
     "Ren tries to press the cards into a stack with his gloved fingers. One catches on another and the whole little pile slides over the tray's edge onto the clear patch. ‘Oh! I thought I had all of them,’ he says. Mika crouches to see where they fell. The sheet remains on the tray, its blank side still facing up."
     "Ren's attempt sent the cards onto the patch."
     :after #("fetch-gloves")
     :reveal #(#(cards patch))
     :pattern "watch ?thing steady the cards")

    (Beat "gather-cards" "gather-cards" cards
     "You gather the cards from the patch and lay them back on the tray. Mika counts them as you pass them over. ‘All here,’ they say, tapping the last one. ‘But that isn't the order I need.’ Ren holds his hands away from the pile. His gloves have warmed them; he has found that the small cards need a lighter touch."
     "You returned the scattered cards to the tray."
     :after #("fumble-cards")
     :reveal #(#(cards tray))
     :pattern "gather ?thing from the patch")

    (Beat "weigh-jobs" "weigh-jobs" mika.id
     "Mika sets the tray beside the low board. ‘The cards need spreading out and reading in number order. Ren's sheet needs turning over and holding down, so the writing can be seen.’ Ren listens for the bell. ‘We can get one ready before it sounds,’ he says. ‘Tell us which should wait. I won't move either one just yet.’"
     "Mika and Ren made the two jobs clear."
     :after #("gather-cards")
     :pattern "weigh the two jobs with ?thing")

    (Beat "choose-sign" "choose-sign" ren.id
     "‘Let's show the delivery sheet first,’ you say. Ren nods toward the board. ‘Then I can see the arrow from the path before the bell.’ Mika draws their hand back from the cards. They would rather have the numbers ready, but they agree to let them wait. The sheet and the cards are both still on the tray."
     "You chose the sheet; neither job has moved yet."
     :after #("weigh-jobs") :group "bell-choice"
     :pattern "choose the delivery sheet with ?thing")

    (Beat "show-sheet" "show-sheet" sheet
     "You lift the sheet, turn the writing upward, and lay it across the board. The arrow points along the clear side of Copper Way. Ren takes a few steps back and reads the words aloud in his soft voice. ‘That's the side I wanted people to see.’ A corner lifts in the breeze, then settles again. The cards remain on the tray."
     "You moved the sheet to the board with its writing up."
     :after #("choose-sign")
     :reveal #(#(sheet board))
     :pattern "show the writing on ?thing")

    (Beat "weight-sheet" "weight-sheet" stone
     "You set the smooth stone on the lifting corner of the sheet. It holds the paper against the board without covering the arrow. Ren watches the edge rise a little and fall back. ‘That will do for the bell,’ he says. Mika reads the words from beside the tray, then turns the tray so the waiting cards are clear of the board."
     "You moved the stone onto the sheet."
     :after #("show-sheet")
     :reveal #(#(stone sheet))
     :pattern "weight the sheet with ?thing")

    (Beat "read-sign" "read-sign" mika.id
     "Mika walks a little way along the path and reads the sheet back to Ren. They point in the direction of the arrow. ‘I can see it from here.’ Ren follows their finger, then smiles. ‘That's where I meant it to point.’ Mika returns to the tray, leaving their cards where they are. There is not time to order them before the bell."
     "Mika read the visible sheet and followed its arrow."
     :after #("weight-sheet")
     :pattern "read the arrow with ?thing")

    (Beat "sign-end" "sign-end" ren.id
     "The bell sounds while Ren stands beside the board. The sheet stays put, writing up, with the stone on its corner. Ren lifts one gloved hand in thanks. Mika picks up the tray by its edge but leaves it beside the board for now. ‘I'll sort my cards after the bell,’ they say. Ren makes room for them on the path."
     "The sheet was ready at the bell; the cards must wait."
     :after #("read-sign")
     :pattern "meet the bell beside ?thing")

    (Beat "choose-cards" "choose-cards" mika.id
     "‘Let's put the cards in order first,’ you say. Mika lets out a breath. ‘Good. I can use the numbers without searching for each one.’ Ren looks at his sheet, then at the board. ‘My writing can wait until after the bell.’ He leaves the sheet on the tray. The cards have not been moved or ordered yet."
     "You chose the cards; neither job has moved yet."
     :after #("weigh-jobs") :group "bell-choice"
     :pattern "choose the number cards with ?thing")

    (Beat "spread-cards" "spread-cards" cards
     "You carry the little group of cards to the board and spread them face up, leaving room between the numbers. Mika leans close enough to read without touching them. ‘There are the ones I kept losing in the stack,’ they say. The sheet stays blank side up on the tray. Ren keeps a gloved hand near its edge as the air moves."
     "You moved the cards to the board and spread them out."
     :after #("choose-cards")
     :reveal #(#(cards board))
     :pattern "spread ?thing across the board")

    (Beat "arrange-cards" "arrange-cards" cards
     "You compare the numbers and slide the cards into a row, smallest at one end. One has turned across its neighbor; you straighten it so both numbers show. Mika watches your finger move from card to card. ‘I nearly put that one in the wrong place myself,’ they say. Ren waits beside the tray, keeping the sheet from lifting."
     "You arranged the cards in a number row."
     :after #("spread-cards")
     :pattern "arrange ?thing by number")

    (Beat "check-order" "check-order" mika.id
     "Mika reads the row from one end to the other, then goes back once to check the card that had turned sideways. ‘That's right,’ they say. They leave the cards on the board, where the whole row is visible. Ren glances at the blank side of his sheet. ‘I'll turn mine over after the bell. The numbers need the board now.’"
     "Mika checked the card order."
     :after #("arrange-cards")
     :pattern "check the number row with ?thing")

    (Beat "cards-end" "cards-end" mika.id
     "The bell sounds as Mika finishes reading the last number. The cards remain in their row on the board. Mika smiles at Ren. ‘I can start without stopping to search.’ Ren taps the blank side of the sheet on the tray. ‘And I know what I'm doing next.’ He keeps his gloves on and waits for Mika to finish with the board."
     "The cards were ready at the bell; the sheet must wait."
     :after #("check-order")
     :pattern "hear the bell with ?thing")

    (Beat "glove-talk" "glove-talk" ren.id
     "Ren turns one gloved hand over. ‘The wool feels good now. I was in so much of a hurry I thought warm hands would make every part of the job easier.’ He smiles at Mika. ‘I know better about those little cards now.’ He keeps the gloves on; he has not offered them to anyone. Mika gives him a quick nod."
     "Ren described what he learned from the cards."
     :after #("fumble-cards")
     :pattern "discuss the wool with ?thing")

    (Beat "number-talk" "number-talk" mika.id
     "Mika holds up a finger as if following an imaginary row. ‘When the numbers are mixed, I keep looking at the same one twice. If I can read along a row, I know where I am.’ They make a small space between their hands. ‘That's why I wanted the board. I don't need Ren to do the reading for me.’"
     "Mika explained why the card order matters."
     :after #("hear-cards")
     :pattern "ask ?thing why the numbers matter")

    (Beat "stone-talk" "stone-talk" stone
     "You study the stone. One side is broad and quite flat; the other is round enough to roll if it is set the wrong way. Ren points to the broad side. ‘I'd use that side against the paper,’ he says. Mika looks at the open path. ‘And leave the arrow clear, or I won't know which way it points.’"
     "You found the broad side of the stone."
     :after #("weigh-jobs")
     :pattern "study the shape of ?thing")

    (Beat "corner-talk" "corner-talk" ren.id
     "Ren laughs quietly when you mention the blank side of the sheet. ‘I saw you lift the corner and find the writing. Before that, I was ready to put the whole thing up just as it was.’ He traces a little arrow in the air. ‘A blank sheet wouldn't have told anyone where to go, no matter how neatly I set it down.’"
     "Ren remembered discovering the hidden writing."
     :after #("peek-sheet")
     :pattern "recall the hidden writing with ?thing"))
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {ren.id road.id mika.id road.id}
  :props {gloves.id home.id patch road.id tray road.id board road.id
          sheet patch cards tray stone tray}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                 "A clear patch of paving beside the path.")
          tray (Entity "feature" "the low tray" #("tray")
                "A low tray with room for a sheet and some small cards.")
          board (Entity "feature" "the low board" #("board")
                 "A low board with a broad, flat top.")
          sheet (Entity "feature" "the delivery sheet" #("sheet")
                 "A paper sheet with writing on one side and a blank other side.")
          cards (Entity "feature" "the number cards" #("cards")
                 "A group of small cards, each with a number.")
          stone (Entity "feature" "the smooth stone" #("stone")
                 "A smooth stone with one broad side.")}
  :fixtures [gloves.id patch tray board sheet cards stone]
  :open-holders {patch "on" tray "on" board "on" sheet "on"}
  :aliases {ren.id #("ren") mika.id #("mika") gloves.id #("gloves")}
  :answers {"where is the delivery sheet" sheet-place
            "where are the number cards" cards-place
            "where are rens gloves" gloves-place
            "which side of the sheet is up" sheet-face
            "what order are the cards in" card-order
            "has the bell sounded" bell-state
            "which job was chosen" chosen-job}
  :village v))

(setv common
 #("pin sheet against the paving"
   "hear about the numbers from mika"
   "peek under sheet"
   "ask ren to fetch his gloves"
   "watch ren steady the cards"
   "gather cards from the patch"
   "weigh the two jobs with mika"))

(setv walkthroughs
 {"sign-end"
  (+ common #("choose the delivery sheet with ren"
              "show the writing on sheet"
              "weight the sheet with stone"
              "read the arrow with mika"
              "meet the bell beside ren"))
  "cards-end"
  (+ common #("choose the number cards with mika"
              "spread cards across the board"
              "arrange cards by number"
              "check the number row with mika"
              "hear the bell with mika"))})

(setv optional-walkthroughs
 {"sign-end"
  (+ common #("discuss the wool with ren"
              "ask mika why the numbers matter"
              "study the shape of stone"
              "recall the hidden writing with ren"
              "choose the delivery sheet with ren"
              "show the writing on sheet"
              "weight the sheet with stone"
              "read the arrow with mika"
              "meet the bell beside ren"))
  "cards-end"
  (+ common #("discuss the wool with ren"
              "ask mika why the numbers matter"
              "study the shape of stone"
              "recall the hidden writing with ren"
              "choose the number cards with mika"
              "spread cards across the board"
              "arrange cards by number"
              "check the number row with mika"
              "hear the bell with mika"))})
