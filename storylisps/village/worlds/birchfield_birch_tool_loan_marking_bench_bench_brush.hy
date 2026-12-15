"A rumor, a folded scrap, and a brush on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "birch-tool-loan-marking-bench-bench-brush")
      loan (v.fact "birch-tool-loan")
      bench (v.fact "birch-tool-loan-marking-bench")
      kite (v.fact "kite-rise")
      birch (v.fact "birch-walk")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      edna (v.fact "edna-marsh")
      ledge "brush-rumor-street-ledge"
      scrap "brush-rumor-folded-scrap"
      board "brush-rumor-street-board"
      card "brush-rumor-correction-card")

(assert (= #((get tess.fields "pronouns") (get noel.fields "pronouns")
             (get edna.fields "pronouns")) #("she" "he" "she")))
(assert (and (= (brush.one "owner") loan.id)
             (= (brush.one "kept-at") bench.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "hue") "green")
             (= (get brush.fields "use") "sweep")))
(assert (and (brush.allowed? "shift" tess.id)
             (brush.allowed? "lend" tess.id)))
(assert (and (= (get loan.fields "access") "staff")
             (= (get bench.fields "access") "staff")
             (in birch.id (kite.targets "joins"))))

(setv entry-room kite.id
      anchor-facts #("birch-tool-loan-marking-bench-bench-brush"
                     "birch-tool-loan" "birch-tool-loan-marking-bench"
                     "kite-rise" "birch-walk" "tess-lark" "noel-kim"
                     "edna-marsh"))

(defn brush-place [w]
  (at-item w brush.id))

(defn scrap-place [w]
  (at-item w scrap))

(defn card-place [w]
  (at-item w card))

(defn noel-sight [w]
  (cond
    (in "noel-distance" w.story)
      "Noel saw Tess carrying a green shape from across the street. He did not see a handover or the shelf."
    (in "noel-words" w.story)
      "Noel says he saw a green shape in Tess's hand and then lost sight of it. He did not see anyone take a brush."
    True
      "You have not yet heard Noel's own account."))

(defn edna-words [w]
  (cond
    (in "draft-card" w.story)
      "Edna says she added the idea that someone took the brush. Her card separates that idea from what Noel saw."
    (in "noel-words" w.story)
      "Edna said someone took the brush without asking. Noel did not tell you that he saw a taking."
    (in "hear-edna" w.story)
      "Edna says Noel saw a green thing and then it was gone. She thinks someone took the brush without asking."
    True
      "Edna has not yet told you what she heard."))

(defn card-words [w]
  (if (in "draft-card" w.story)
    "The card says Noel saw a green shape in Tess's hand, not a taking. Edna added the rest."
    "There is no correction card yet."))

(defn brush-view [w]
  (if (.accessible? w brush.id)
    "The brush is visible: green, oval and plain, with a wooden base."
    "The brush is not within view here. Its color alone would not prove what Noel saw earlier."))

(setv story-type
  (connected-story
    "Edna's Three Words"
    kite.id
    "‘Someone took the brush without asking!’ Edna says, and a thin scrap lifts at the edge of the street ledge. Tess turns so quickly that her boot taps the stone. Across the road, the wide window of Birch Tool Loan catches the pale sky. Edna presses the scrap down with one finger. ‘Noel told me. Well, he told me part of it.’"
    "Find out what Noel saw, then help Edna choose how to correct what she said."
    {"board-end" #("correction-on-board"
                   "The correction stays on the street board for people passing along Kite Rise.")
     "hand-end" #("correction-in-hand"
                  "Edna holds the correction beside Noel on Birch Walk.")}
    #(
      (Beat "hear-edna" "hear-news" edna.id
        "Edna keeps her finger on the scrap. ‘Noel said there was a green thing in Tess's hand, and then it was gone. The bench brush is green, isn't it? Someone must have taken it without asking.’ Tess's quick smile disappears. ‘That's a big jump,’ she says. ‘I want to know exactly what Noel said before the story goes any farther.’"
        "Edna repeated her guess as if Noel had seen a taking."
        :pattern "hear the news from ?thing")

      (Beat "read-scrap" "read-scrap" edna.id
        "You lean over the ledge while Edna holds the little scrap flat. Three words in her writing run down the paper: ‘green’, ‘hand’, ‘gone’. The last is underlined twice. ‘I wrote them as he spoke,’ she says. ‘I didn't write who had the hand.’ A breeze lifts the free edge. Tess watches the paper rather than trying to take it."
        "The visitor read Edna's three words while the scrap was visible."
        :after #("hear-edna")
        :pattern "read the scrap with ?thing")

      (Beat "save-scrap" "save-scrap" edna.id
        "The breeze catches the scrap again. You point out its loose corner, and Edna folds it into her palm before it can blow away. ‘There. I can keep it now.’ The writing is hidden inside the fold. Tess asks her not to add any more to it yet. Edna nods, although her mouth stays set in a thin line."
        "Edna folded the scrap and holds it out of view."
        :after #("read-scrap")
        :reveal #(#(scrap edna.id))
        :pattern "save the scrap with ?thing")

      (Beat "tess-first" "ask-tess-first" tess.id
        "Tess looks toward the loan window. ‘The brush belongs to Birch Tool Loan. I can shift it when it needs a sweep, and I can lend it. That doesn't mean every green thing is our brush.’ She remembers having it in her hand not long ago, but wants Noel's account before guessing which moment he meant. ‘He's usually exact about what he sees,’ she says."
        "Tess identified the brush and wanted Noel's own account."
        :after #("save-scrap")
        :pattern "ask ?thing about the green thing")

      (Beat "noel-words" "hear-noel" noel.id
        "On Birch Walk, Noel listens without interrupting. Then he rubs his forehead. ‘I said I saw Tess with a green thing in her hand. I turned the corner, and it was gone from my view. I didn't see anybody take it, and I didn't say anybody had.’ His quiet voice gets even quieter. ‘I should have said what went out of view.’"
        "Noel described a green shape and did not report a taking."
        :after #("tess-first")
        :pattern "hear the account from ?thing")

      (Beat "noel-distance" "trace-sight" noel.id
        "Noel points back toward Kite Rise. He was across the street when he saw Tess, and the green shape was small from there. He recognized her, not the object. ‘I couldn't see a shelf, or a handover. I saw her hand and a bit of green.’ He asks you to tell Edna that his word ‘gone’ meant out of his sight."
        "Noel separated what he saw from what he could not see."
        :after #("noel-words")
        :pattern "trace the sight with ?thing")

      (Beat "tell-tess" "bring-account" tess.id
        "You bring Noel's words back to Tess and Edna. Edna opens her mouth, then closes it. Tess says, ‘That sounds like the time I swept the doorstep. I carried the brush out and brought it back in.’ Edna taps her folded scrap. ‘I thought gone meant taken. He didn't say that, did he?’ Tess shakes her head, slowly."
        "Tess recalled sweeping; Edna recognized her added guess."
        :after #("noel-distance")
        :pattern "bring the account to ?thing")

      (Beat "show-brush" "show-brush" tess.id
        "Tess goes into Birch Tool Loan and comes back with the actual bench brush. She sets it on the street ledge, clear of Edna's elbow. Its green surface is dull in the soft light, and its wooden base has a rounded edge. ‘Have a good look now,’ she says. ‘Then I'll return it to its shelf. We still can't see through Noel's eyes.’"
        "Tess brought the bench brush out and set it on the ledge."
        :after #("tell-tess")
        :reveal #(#(brush.id ledge))
        :pattern "show the brush with ?thing")

      (Beat "study-brush" "study-brush" brush.id
        "You study the brush on the ledge. It has a plain, oval wooden base, green with gray trim, and no mark or tag to name it. The wood has a faint smell. Edna bends close, then straightens. ‘That fits what he said, but it doesn't prove he saw this one.’ Tess gives a small nod. ‘That's the difference I wanted.’"
        "The visitor saw the brush but could not identify Noel's earlier view from color alone."
        :after #("show-brush")
        :pattern "study the grain of ?thing")

      (Beat "return-brush" "return-brush" tess.id
        "Tess lifts the brush from the ledge and takes it back inside. A moment later she returns alone. ‘It's on the Marking Bench shelf again,’ she says, brushing her hands together. Edna looks at the empty ledge. ‘I was ready to tell anyone who came past that a brush had been taken. I don't want that to be the last thing they hear.’"
        "Tess returned the brush to the Marking Bench shelf."
        :after #("study-brush")
        :reveal #(#(brush.id bench.id))
        :pattern "return the brush with ?thing")

      (Beat "draft-card" "draft-card" edna.id
        "Edna asks for a moment, then writes on a small card and sets it on the ledge. It says Noel saw a green shape in Tess's hand, not a taking; Edna added the rest. ‘I can leave this where people pass, or take it to Noel and tell him myself,’ she says. ‘Would you help me decide where it goes?’"
        "Edna wrote a correction and placed the card on the ledge."
        :after #("return-brush")
        :reveal #(#(card ledge))
        :pattern "write the correction with ?thing")

      (Beat "choose-board" "choose-board" edna.id
        "You suggest the street board. Edna looks along Kite Rise, where people can read a card without coming into the workshop. ‘Then it can answer me even when I'm not standing here,’ she says. She agrees that you may take this card from the ledge and set it on the board. For now it remains where she wrote it."
        "Edna chose the board; the card remains on the ledge."
        :after #("draft-card")
        :group "correction-choice"
        :pattern "choose the board with ?thing")

      (Beat "mount-card" "mount-card" board
        "You set Edna's card on the street board, with her words facing the path. The board holds it flat enough to read. Edna steps back and follows the lines with her finger in the air. Tess reads them too, without adding a claim that the green shape must have been the brush. The ledge is clear of the card."
        "The visitor placed Edna's card on the street board."
        :after #("choose-board")
        :carry #(card)
        :reveal #(#(card board))
        :pattern "display the correction on ?thing")

      (Beat "board-reading" "board-reading" edna.id
        "Edna reads the card aloud in her quiet voice. At ‘Edna added the rest’ she stops, then reads those words again, a little louder. ‘I don't like seeing my name beside a mistake,’ she says. ‘But I don't want Noel's name beside words he never said.’ Tess lets her finish before they look at the board together."
        "Edna read the correction on the board aloud."
        :after #("mount-card")
        :pattern "read the board with ?thing")

      (Beat "board-end" "finish-board" tess.id
        "Tess stands beside Edna as the breeze moves along the street. The card stays on the board, its writing facing the path. ‘That gives people something to read after we're gone,’ Tess says. Edna presses her folded scrap more firmly into her hand. ‘And next time I'll ask what gone means before I give it a pair of feet.’ Tess laughs."
        "The correction remains on the street board."
        :after #("board-reading")
        :pattern "leave the board with ?thing")

      (Beat "choose-hand" "choose-hand" edna.id
        "You suggest telling Noel directly. Edna turns the idea over. ‘He should hear it from me, not from somebody who heard me first.’ She asks you to pick up her card and hand it to her, so she can take the words with her. She has chosen the visit, but the card is still lying on the ledge."
        "Edna chose to take the correction to Noel; the card remains on the ledge."
        :after #("draft-card")
        :group "correction-choice"
        :pattern "choose the visit with ?thing")

      (Beat "hand-card" "hand-card" edna.id
        "You hand Edna the card. She takes it carefully, keeping it separate from the folded scrap already in her other hand. ‘I can tell him what I said, and show him what I wrote to put it right.’ Tess says Noel is on Birch Walk. Edna glances that way, then waits for you before she starts."
        "The visitor handed the correction card to Edna."
        :after #("choose-hand")
        :carry #(card)
        :reveal #(#(card edna.id))
        :pattern "hand the correction to ?thing")

      (Beat "walk-edna" "walk-edna" edna.id
        "You walk with Edna toward the corner. She takes the turn at her careful pace, the card in one hand and the folded scrap in the other. Noel is on Birch Walk, just where he said he would be. Edna stops near him. ‘Let me speak first,’ she says. She looks nervous, but she doesn't hide the card."
        "Edna carried the card to Noel on Birch Walk."
        :after #("hand-card")
        :reveal #(#(edna.id birch.id))
        :pattern "walk to noel with ?thing")

      (Beat "hand-end" "finish-visit" noel.id
        "Edna tells Noel what she said and shows him the card in her hand. ‘You said it went out of view. I made that into someone taking it.’ Noel reads the words and lets out a breath. ‘Thank you for telling me. I'll be clearer too.’ Edna keeps the card; the folded scrap stays in her other hand."
        "Edna told Noel directly and still holds the correction."
        :after #("walk-edna")
        :pattern "finish the visit with ?thing")

      (Beat "edna-writing" "ask-edna-writing" edna.id
        "Edna remembers writing the three words in a hurry. ‘I thought I'd remember the rest, so I left space between them. Then I filled that space in my head.’ She turns her hand over without opening the folded scrap. ‘The words were mine to write down, but that doesn't make every thought between them Noel's.’"
        "Edna explained how she added meaning to her notes."
        :after #("save-scrap")
        :pattern "ask ?thing about her writing")

      (Beat "noel-corner" "ask-noel-corner" noel.id
        "Noel shows you the corner with an open hand. ‘When I turned there, the view of Tess was cut off. I didn't wait to see where she went.’ He pauses. ‘I remember the green shape and her hand. I don't remember its edges well enough to name it.’ He seems less worried as he makes the small account smaller."
        "Noel explained where his view ended."
        :after #("noel-distance")
        :pattern "ask ?thing about the corner")

      (Beat "tess-sweep" "ask-tess-sweep" tess.id
        "Tess remembers the soft scrape at the doorstep and a little line of dust by the edge. ‘I took the brush out, swept, and brought it in again. I didn't notice Noel across the street.’ She smiles at Edna. ‘I know what I did. He knows what he saw. The two accounts can fit without either of us seeing everything.’"
        "Tess described her own earlier sweep."
        :after #("return-brush")
        :pattern "ask ?thing about the sweep")
      )
    :rooms [kite.id birch.id loan.id bench.id]
    :closed [loan.id bench.id]
    :cast {tess.id kite.id edna.id kite.id noel.id birch.id}
    :props {brush.id bench.id
            ledge kite.id
            scrap ledge
            board kite.id
            card None}
    :local {ledge (Entity "feature" "street ledge" #("ledge")
                    "A low stone ledge beside the public path.")
            scrap (Entity "feature" "word scrap" #("scrap")
                    "A small scrap with three words in Edna's writing.")
            board (Entity "feature" "street board" #("board")
                    "A board facing the public path, with room for a small card.")
            card (Entity "item" "correction card" #("card")
                   "A small card for Edna's correction.")}
    :fixtures [brush.id ledge scrap board]
    :open-holders {ledge "on" board "on"}
    :aliases {tess.id #("tess")
              noel.id #("noel")
              edna.id #("edna")
              brush.id #("brush" "bench brush")}
    :answers {"where is the brush" brush-place
              "where is the scrap" scrap-place
              "where is the card" card-place
              "what did noel see" noel-sight
              "what did edna say" edna-words
              "what is written on the card" card-words
              "what can i see on the brush" brush-view}
    :village v))

(setv common
  #("hear the news from edna"
    "where is the scrap"
    "read the scrap with edna"
    "save the scrap with edna"
    "where is the scrap"
    "ask tess about the green thing"
    "go to birch walk"
    "hear the account from noel"
    "trace the sight with noel"
    "what did noel see"
    "go to kite rise"
    "bring the account to tess"
    "where is the brush"
    "show the brush with tess"
    "where is the brush"
    "study the grain of brush"
    "where is the brush"
    "return the brush with tess"
    "where is the brush"
    "where is the card"
    "write the correction with edna"
    "where is the card"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("choose the board with edna"
         "where is the card"
         "take correction card"
         "where is the card"
         "display the correction on board"
         "where is the card"
         "read the board with edna"
         "leave the board with tess"))
   "hand-end"
    (+ common
       #("choose the visit with edna"
         "where is the card"
         "take correction card"
         "where is the card"
         "hand the correction to edna"
         "where is the card"
         "walk to noel with edna"
         "go to birch walk"
         "finish the visit with noel"))})

(setv optional-walkthroughs
  {"board-end"
    #("hear the news from edna"
      "where is the scrap"
      "read the scrap with edna"
      "save the scrap with edna"
      "where is the scrap"
      "ask edna about her writing"
      "ask tess about the green thing"
      "go to birch walk"
      "hear the account from noel"
      "trace the sight with noel"
      "ask noel about the corner"
      "go to kite rise"
      "bring the account to tess"
      "where is the brush"
      "show the brush with tess"
      "where is the brush"
      "what can i see on the brush"
      "study the grain of brush"
      "where is the brush"
      "return the brush with tess"
      "where is the brush"
      "ask tess about the sweep"
      "where is the card"
      "write the correction with edna"
      "where is the card"
      "what is written on the card"
      "choose the board with edna"
      "where is the card"
      "take correction card"
      "where is the card"
      "display the correction on board"
      "where is the card"
      "read the board with edna"
      "leave the board with tess")})
