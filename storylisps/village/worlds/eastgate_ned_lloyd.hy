"Two Hands for Ned's Sign."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      reem (v.fact "reem-moss")
      road (v.fact "market-walk")
      home (v.fact "eastgate-31-market-walk")
      sheet "ned-sign-sheet"
      board "ned-sign-board"
      patch "ned-sign-patch"
      card "ned-sign-card")

(assert (= (get ned.fields "pronouns") "he"))
(assert (= (get jem.fields "pronouns") "they"))
(assert (= (get reem.fields "pronouns") "she"))
(assert (= (road.attribute "access") "open"))
(assert (and (in jem.id (ned.targets "neighbor"))
             (in reem.id (ned.targets "neighbor"))
             (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))

(setv entry-room road.id
      anchor-facts #("ned-lloyd" "jem-nash" "reem-moss" "market-walk"
                     "eastgate-31-market-walk"))

(defn sheet-place [w]
  (at-item w sheet))

(defn card-place [w]
  (at-item w card))

(defn sheet-holder [w]
  (setv place (.get w.positions sheet))
  (cond
    (= place "pack") "You're holding the sheet."
    (= place ned.id) "Ned is holding the sheet."
    (= place board) "The sheet rests on the board. Nobody is holding it."
    (= place patch) "The sheet is on the paving. Nobody is holding it."
    True (at-item w sheet)))

(defn sign-words [w]
  (cond
    (or (in "second-word" w.story) (in "both-words" w.story))
      "The clean side says SPARE SEEDS."
    (in "first-word" w.story)
      "The clean side says SPARE. The second word has not been added."
    (in "turn-sheet" w.story)
      "The clean side is blank. Ned's smudged attempt is on the other side."
    (in "test-edge" w.story)
      "Ned's attempt at SEEDS is smudged."
    True "The sheet is blank."))

(defn first-attempt [w]
  (if (in "test-edge" w.story)
    "Ned tried to write SEEDS while holding one edge. The other edge rolled, and the word smudged."
    "Ned hasn't tried the first word yet."))

(defn chosen-plan [w]
  (cond
    (in "choose-turns" w.story)
      "Ned chose to take turns holding the sheet and writing."
    (in "choose-support" w.story)
      "Reem and Ned chose to make a card support."
    (in "offer-plans" w.story)
      "Ned has heard both plans, but hasn't chosen one."
    True "No plan has been chosen."))

(defn support-state [w]
  (cond
    (in "set-support" w.story)
      "The folded card rests across the edge of the sheet on the board."
    (in "fold-card" w.story)
      "You've folded the card and are holding it. It isn't on the sheet yet."
    (in "offer-plans" w.story)
      "Reem's card is on the paving. It hasn't been folded."
    True "Reem has a piece of card. No support has been made."))

(setv story-type
  (connected-story
    "Two Hands for Ned's Sign"
    road.id
    "A broad sheet of paper rolls across Market Walk and catches against your boot. Ned Lloyd gives a quick, surprised laugh, then reaches for it too late. A board lies on the paving beside him. His neighbors Jem and Reem have stopped nearby. Ned wanted to make a sign for the spare seeds in his satchel, but the paper has other ideas."
    "Help Ned get his sign written, either by taking turns or by making a support."
    {"turns-end" #("sign-in-hand" "Ned holds the finished sign while Jem reads it.")
     "support-end" #("sign-on-board" "The finished sign rests on the board under the folded card.")}
    #(
      (Beat "catch-sheet" "catch-sheet" sheet
        "You catch the rolling sheet before it can reach the curb. Ned brings the board close, and you lay the paper across its broad face. One end curls up at once, making a soft crackle. ‘It was flat when I brought it out,’ he says in a low voice. Jem grins. ‘Perhaps it was only waiting for an audience.’"
        "The visitor caught the sheet and laid it on the board."
        :reveal #(#(sheet board))
        :pattern "catch ?thing before it rolls")

      (Beat "test-edge" "test-edge" ned.id
        "Ned presses the curled end with his left hand and starts writing SEEDS with his pencil. He reaches the last letter just as the other end rolls toward him. The pencil slides, leaving a dark streak through the word. He lifts his hand and looks at the word. ‘I thought one hand would be enough.’ The paper settles back on the board."
        "Ned's one-handed attempt left a smudged word."
        :after #("catch-sheet")
        :pattern "try the first word with ?thing")

      (Beat "notice-slip" "notice-slip" jem.id
        "Jem bends to read the dark streak. ‘I saw the far edge move first,’ they say. ‘Your hand stayed still, Ned. The paper didn't.’ They trace the air above the edge without touching it. Ned leans in beside them and sees where the last letter ran into the streak. ‘Oh. I was watching the pencil, not that end.’"
        "Jem showed Ned where the paper first moved."
        :after #("test-edge")
        :pattern "trace the slip with ?thing")

      (Beat "turn-sheet" "turn-sheet" sheet
        "You lift the sheet by its corners and turn it over on the board. The clean side faces up, though both ends still curl. Ned tests a corner with one fingertip and smiles at the empty space. ‘There's room for another try.’ The first word is still on the other side; turning the sheet hasn't rubbed out the streak."
        "The visitor turned the clean side of the sheet upward."
        :after #("notice-slip")
        :reveal #(#(sheet board))
        :pattern "turn ?thing to the clean side")

      (Beat "offer-plans" "offer-plans" reem.id
        "Reem takes a piece of stiff card from her pouch and lays it on a clear patch of paving. ‘We could fold this to hold the edge,’ she says. Jem has another idea: you and Ned could take turns holding the paper and writing. Ned considers both, pencil ready. The sheet remains on the board; the card is still flat."
        "Reem offered card, and Jem suggested taking turns."
        :after #("turn-sheet")
        :reveal #(#(card patch))
        :pattern "compare the plans with ?thing")

      (Beat "choose-turns" "choose-turns" ned.id
        "Ned looks from the card to your hands. ‘Let's take turns. I want to write some of it myself, and I'd like you to help with the rest.’ Jem offers to read the words when they are done. Reem leaves her card on the paving for now. Ned's choice hasn't moved the sheet: it is still on the board."
        "Ned chose to take turns holding and writing."
        :after #("offer-plans") :group "sign-plan"
        :pattern "choose turns with ?thing")

      (Beat "lift-sheet" "lift-sheet" sheet
        "You lift the sheet just above the board and hold its two ends apart. The paper gives a little tug against your fingers, then opens out. Ned moves close enough to write without reaching across your hands. ‘A bit lower, please,’ he says. You lower it toward the board, keeping hold of both ends while he sets his pencil to the clean side."
        "The visitor lifted and holds the sheet for Ned."
        :after #("choose-turns")
        :reveal #(#(sheet "pack"))
        :pattern "lift ?thing for the first word")

      (Beat "first-word" "first-word" ned.id
        "Ned writes SPARE in large letters while you hold the sheet. He pauses after the second letter, waiting for a little movement in the paper to stop, and then finishes the word. Jem sounds it out softly from the side. Ned lifts his pencil. ‘Your turn to write. I'll hold it, if you'll show me where to put my hands.’"
        "Ned wrote SPARE while the visitor held the sheet."
        :after #("lift-sheet") :carry #(sheet)
        :pattern "write the first word with ?thing")

      (Beat "trade-sheet" "trade-sheet" ned.id
        "You show Ned where your fingers have been, then pass him the sheet. He takes an end in each hand and holds it open above the board. His pencil is free for you to use. ‘Tell me if it starts to roll,’ he says. Jem moves to one side so you can reach the blank space after Ned's word."
        "The visitor passed the sheet to Ned."
        :after #("first-word") :carry #(sheet)
        :reveal #(#(sheet ned.id))
        :pattern "trade the sheet with ?thing")

      (Beat "second-word" "second-word" ned.id
        "Ned keeps the paper open while you write SEEDS after his word. The first letter starts a little large, so you make the other letters large too. Jem laughs. ‘Good. I can read that from here.’ Ned turns his head to see without letting go. He gives a quick smile when you finish and return his pencil."
        "The visitor wrote SEEDS while Ned held the sheet."
        :after #("trade-sheet")
        :pattern "write the second word with ?thing")

      (Beat "turns-end" "turns-end" ned.id
        "Ned keeps the sign in his hands and turns it toward Jem. They step back and read both words aloud: ‘Spare seeds.’ Reem points to the space between the words and says it is easy to see. Ned looks pleased with the large letters. ‘I'll hold it up while I ask who wants some,’ he says, and shifts his satchel forward."
        "Ned holds the finished sign."
        :after #("second-word")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-support" "choose-support" reem.id
        "Ned looks at the card and nods. ‘I'd like to see that work. Then perhaps the sign can stay on the board while I open my satchel.’ Reem points to the card. ‘A fold here, and another here. It needs a foot on the paper as well as one against the board.’ Nobody has moved the sheet or card yet."
        "Ned chose the folded card plan."
        :after #("offer-plans") :group "sign-plan"
        :pattern "choose a support with ?thing")

      (Beat "fold-card" "fold-card" card
        "You pick up Reem's card and fold it along the lines she showed you. The first fold opens again, so you press it firmly with your thumb. The second makes a low triangle with a broad foot. Reem turns her head to see the ends. ‘That gives it a little height,’ she says. You still have the folded card in your hands."
        "The visitor folded and holds the card support."
        :after #("choose-support")
        :reveal #(#(card "pack"))
        :pattern "fold ?thing into a support")

      (Beat "set-support" "set-support" card
        "You set the folded card across the curled edge of the sheet. One foot rests on the paper; the other reaches the board just beyond it. The little triangle holds the edge down without covering the middle. Ned lets the paper go, and this time it stays open. Reem taps the board beside the card. ‘There's your second pair of hands.’"
        "The folded card now holds an edge of the sheet on the board."
        :after #("fold-card") :carry #(card)
        :reveal #(#(card sheet))
        :pattern "set ?thing on the sheet")

      (Beat "both-words" "both-words" ned.id
        "Ned kneels beside the board and writes SPARE SEEDS on the clean side. You keep an eye on the card while he works. The paper lifts a little at the far corner, but the supported edge stays in place and his pencil makes two clear words. He sits back on his heels. ‘I didn't have to chase the last letter this time.’"
        "Ned wrote both words with the card holding the sheet."
        :after #("set-support")
        :pattern "write both words with ?thing")

      (Beat "support-read" "support-read" jem.id
        "Jem steps back along the paving and reads the sign from there. ‘Spare seeds,’ they call, with a little lift on the last word. Ned asks if the card covers any letters. Jem comes nearer, checks, and shakes their head. Reem points out the card's broad foot: it lies across the edge, clear of the writing."
        "Jem read both words and saw that the card leaves them clear."
        :after #("both-words")
        :pattern "read the supported sign with ?thing")

      (Beat "support-end" "support-end" reem.id
        "Reem leaves the folded card where it is, and Ned opens his satchel beside the board. The sign stays on the board with its words facing up. Jem comes back for a closer look at the seeds. ‘That card can stay there while we talk,’ Ned says. He offers Jem the first look inside the satchel, then makes room for you."
        "The sign remains on the board under the card support."
        :after #("support-read")
        :pattern "leave the sign on the board with ?thing")

      (Beat "ned-wish" "ned-wish" ned.id
        "Ned touches the side of his satchel. ‘I have more seeds than I need, and I thought a sign might save me from calling out to everyone who passes.’ His voice is low, but his smile is quick. ‘I'd like people to be able to read it for themselves. Then they can ask me about the seeds if they want to.’"
        "Ned explained why he wants the sign."
        :pattern "ask ?thing about the sign")

      (Beat "jem-slip" "jem-slip" jem.id
        "‘I was looking at the far edge when Ned tried the first word,’ Jem says. ‘It rolled toward the pencil, and then the pencil made that streak.’ They hold their hands apart to show which edge they mean. ‘I nearly told him his hand had slipped. It hadn't; I saw the paper move.’ Jem gives Ned a broad smile in apology."
        "Jem recalled seeing the paper move during the first attempt."
        :after #("test-edge")
        :pattern "ask ?thing about the slip")

      (Beat "reem-fold" "reem-fold" reem.id
        "Reem describes the fold with her hands, bringing her fingertips together to make a low triangle. ‘The point gives the card some height. A broad foot can sit on the paper, and the other can reach the board.’ She spreads her hands again. ‘It doesn't need to be tall. It only needs to hold that curl out of Ned's way.’"
        "Reem explained the shape of a card support."
        :after #("offer-plans")
        :pattern "ask ?thing about folding")

      (Beat "jem-words" "jem-words" jem.id
        "Jem says, ‘SPARE SEEDS is short enough for a passerby to read without stopping in the middle of the walk.’ They pause, then add, ‘Of course, if someone wants to know what kind, they'll still have to ask Ned.’ Ned pats his satchel. ‘I'm happy to talk about them. I just don't want to shout about them.’"
        "Jem explained why the sign needs only two words."
        :after #("offer-plans")
        :pattern "ask ?thing about the words")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ned.id road.id jem.id road.id reem.id road.id}
    :props {sheet patch board road.id patch road.id card reem.id}
    :local {sheet (Entity "feature" "the sheet" #("sheet" "paper")
                    "A broad sheet of pale paper, with two sides.")
            board (Entity "feature" "the board" #("board")
                    "A flat board with a broad face and square corners.")
            patch (Entity "feature" "the clear patch" #("patch" "paving")
                    "A clear patch of paving beside the board.")
            card (Entity "feature" "the card" #("card")
                    "A piece of stiff, pale card.")}
    :fixtures [sheet board patch card]
    :open-holders {board "on" patch "on" sheet "on"}
    :aliases {ned.id #("ned") jem.id #("jem") reem.id #("reem")}
    :answers {"where is the sheet" sheet-place
              "where is the card" card-place
              "who has the sheet" sheet-holder
              "what is written on the sheet" sign-words
              "what happened to the first word" first-attempt
              "what plan did they choose" chosen-plan
              "what is the support" support-state}
    :village v))

(setv q "where is the sheet"
      common #("catch sheet before it rolls"
               "where is the sheet"
               "try the first word with ned"
               "where is the sheet"
               "trace the slip with jem"
               "where is the sheet"
               "turn sheet to the clean side"
               "where is the sheet"
               "compare the plans with reem"
               "where is the sheet"))

(setv walkthroughs
  {"turns-end"
    (+ common #("choose turns with ned" q
                "lift sheet for the first word" q
                "write the first word with ned" q
                "trade the sheet with ned" q
                "write the second word with ned" q
                "finish the hand plan with ned" q))
   "support-end"
    (+ common #("choose a support with reem" q
                "fold card into a support" q
                "set card on the sheet" q
                "write both words with ned" q
                "read the supported sign with jem" q
                "leave the sign on the board with reem" q))})

(setv optional-walkthroughs
  {"turns-end"
    (+ common #("ask ned about the sign"
                "ask jem about the slip"
                "ask reem about folding"
                "ask jem about the words"
                "choose turns with ned" q
                "lift sheet for the first word" q
                "write the first word with ned" q
                "what is written on the sheet"
                "trade the sheet with ned" q
                "write the second word with ned" q
                "finish the hand plan with ned" q))
   "support-end"
    (+ common #("ask ned about the sign"
                "ask jem about the slip"
                "choose a support with reem" q
                "fold card into a support" q
                "set card on the sheet" q
                "what is the support"
                "write both words with ned" q
                "ask reem about folding"
                "ask jem about the words"
                "read the supported sign with jem" q
                "leave the sign on the board with reem" q))})
