"A folded page and a blue pencil on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "nila-kaur-pencil")
      nila (v.fact "nila-kaur")
      mira (v.fact "mira-kaur")
      ravi (v.fact "ravi-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      board "copper-page-board"
      page "copper-page-folded"
      card "copper-page-card")

(assert (= (pencil.one "owner") nila.id))
(assert (and (pencil.allowed? "lend" nila.id)
             (pencil.allowed? "shift" nila.id)))
(assert (and (= (get nila.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")
             (= (get ravi.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in mira.id (nila.targets "sibling"))))

(setv entry-room street.id
      anchor-facts #("nila-kaur-pencil" "nila-kaur" "mira-kaur"
                     "ravi-kaur" "coppermead-21-copper-way" "copper-way"))

(defn pencil-place [w] (at-item w pencil.id))
(defn page-place [w] (at-item w page))
(defn card-place [w] (at-item w card))

(defn chosen-way [w]
  (cond
    (in "choose-public" w.story)
      "Nila chose a public card. The choice itself did not move a card."
    (in "choose-private" w.story)
      "Nila chose a private card for Ravi. The choice itself did not move a card."
    True "Nila has not chosen a card yet."))

(defn card-words [w]
  (cond
    (in "write-public" w.story)
      "The card says: Nila will read at the corner today."
    (in "write-private" w.story)
      "The card asks Ravi to give Nila time to practise before she reads."
    True "No card has been written yet."))

(defn ravi-knows [w]
  (cond
    (in "deliver-private" w.story)
      "Ravi has read Nila's request for time to practise."
    (in "stop-call" w.story)
      "Ravi knows the folded page is private, but has not been given its detail."
    True
      "Ravi thinks the folded page may be the words for a public call."))

(defn call-state [w]
  (if (in "stop-call" w.story)
    "Ravi stopped before calling the words out. Mira told him the page was not a public notice."
    "Ravi is ready to call out, but has not called the words out."))

(setv story-type
  (connected-story
    "Nila's Words at the Corner"
    street.id
    "A folded page lifts under the clip of a small board on Copper Way. Ravi takes a breath to call its words down the street. Mira's hand is up, and Nila is looking from the page to the pencil in her own hand. She brought the pencil out from her desk. The page flaps again; there is just time to ask what should happen."
    "Help Nila decide which words to share, and with whom."
    {"public-end" #("public-card" "The card stays on the board, where its short message can be read.")
     "private-end" #("private-card" "Ravi keeps the card Nila asked him to read.")}
    #(
      (Beat "try-pencil" "try-pencil" nila.id
        "You reach toward the blue pencil. Nila closes her fingers around it, not sharply, but before you can take it. ‘Wait. I haven't lent it to you,’ she says. She holds it against her coat while the folded page taps the board. Mira catches your eye and points at the lifting corner. The pencil is still in Nila's hand."
        "Nila did not lend the pencil on the first attempt."
        :pattern "try the pencil with ?thing")

      (Beat "catch-page" "catch-page" nila.id
        "You catch the folded page by its blank edge as it slides out of the clip. The wind presses it against your palm. You pass it to Nila without opening it. She holds it close, and the clip clicks against the bare board. ‘Thanks,’ she says. ‘I thought that fold would hold.’ Ravi lowers the hand he had raised to point."
        "The visitor caught the folded page and passed it to Nila."
        :after #("try-pencil")
        :reveal #(#(page nila.id))
        :pattern "catch the page with ?thing")

      (Beat "stop-call" "stop-call" ravi.id
        "‘Wait a moment,’ you tell Ravi. He lets out the breath he was going to use for a call. ‘I thought Nila wanted the page read to everyone,’ he says. Mira shakes her head. ‘Dad, that page is for you, not the street.’ Ravi's face changes. ‘I was about to read it without asking. Nila, I'm sorry.’"
        "Mira corrected Ravi before he called out the page."
        :after #("catch-page")
        :pattern "stop the call with ?thing")

      (Beat "test-distance" "test-distance" mira.id
        "Mira walks a few paces along the pavement and asks you to say ‘apple’ as if calling to her. The word carries past her easily. She comes back with a big smile, but Ravi looks at the open street. ‘I could have made the whole page that loud,’ he says. ‘I don't need to do that to tell people there will be a reading.’"
        "Mira showed Ravi how far a public call could carry."
        :after #("stop-call")
        :pattern "test the distance with ?thing")

      (Beat "settle-words" "settle-words" nila.id
        "Nila draws you a little aside. ‘I do want people to know I'll read at the corner today,’ she says quietly. ‘But I wrote that I need time to practise first. I want Dad to know that part, not everyone.’ She folds the page once more. You can help her share the short message or help her tell Ravi the private part."
        "Nila distinguished the public reading from her private request."
        :after #("test-distance")
        :pattern "settle the words with ?thing")

      (Beat "lend-pencil" "lend-pencil" nila.id
        "Nila turns the pencil in her hand and offers it to you. ‘You can use mine for the card,’ she says. ‘Please give it back when we've finished.’ The blue wood is warm from her fingers. You take the pencil; Nila keeps the folded page. Mira offers to hold a card steady when Nila has decided what she wants on it."
        "Nila lent the visitor her pencil for the card."
        :after #("settle-words")
        :reveal #(#(pencil.id "pack"))
        :pattern "borrow the pencil with ?thing")

      (Beat "weigh-ways" "weigh-ways" mira.id
        "Mira points first to the board and then to Ravi. ‘A card on the board could say when Nila will read. A card for Dad could ask for the time she needs.’ She presses her lips together. ‘They're not the same card.’ Nila nods. She wants to choose one to make now; the folded page stays with her."
        "Mira set out the two different notes."
        :after #("lend-pencil")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-public" "choose-public" nila.id
        "Nila looks at the board and makes up her mind. ‘Let's tell people about the reading. Just that I'm reading at the corner today, please.’ She doesn't ask you to put her practice request on the card. The board has not gained a card merely because she pointed at it. She reaches into her coat for a blank one."
        "Nila chose the short public message."
        :after #("weigh-ways") :group "card-choice"
        :pattern "choose the public card with ?thing")

      (Beat "write-public" "write-public" nila.id
        "Nila holds a blank card against her palm while you write with her pencil: ‘Nila will read at the corner today.’ She reads it and smiles. ‘That tells them where to come, and it doesn't say the part I wanted to keep to myself.’ She holds the written card by its corners, with the words turned toward her."
        "The visitor wrote the public message on Nila's card."
        :after #("choose-public") :carry #(pencil.id)
        :reveal #(#(card nila.id))
        :pattern "write the public card with ?thing")

      (Beat "post-public" "post-public" nila.id
        "Nila passes you the card. You lift the board's clip and slide the card under it, writing outward. The clip catches the top edge with a small click. Nila steps back to read the line from the pavement. ‘That's the bit I wanted people to see,’ she says. The folded page remains in her hand, separate from the card."
        "The visitor clipped the public card to the board."
        :after #("write-public")
        :reveal #(#(card board))
        :pattern "post the public card with ?thing")

      (Beat "return-public" "return-public" nila.id
        "You offer Nila the blue pencil. She takes it, checks the end with her thumb and slips it into her deep pocket. ‘I'll put it back on my desk later,’ she says. Mira reads the card from beside the board, then tries it from a little farther away. The letters are large enough for her to make out."
        "Nila took her pencil back after the public card was posted."
        :after #("post-public") :carry #(pencil.id)
        :reveal #(#(pencil.id nila.id))
        :pattern "return the pencil after posting to ?thing")

      (Beat "public-end" "finish-public" ravi.id
        "Ravi reads the short line on the board without raising his voice. ‘I can point people to that,’ he says. Nila agrees, and Mira puts a finger under the words as she reads them once more. A breeze lifts the free edge, but the clip holds. Ravi leaves the folded page alone; Nila still has it."
        "The public reading card remains on the board."
        :after #("return-public")
        :pattern "finish the public card with ?thing")

      (Beat "choose-private" "choose-private" nila.id
        "Nila looks at Ravi, then back at you. ‘I'd rather tell Dad what I need first,’ she says. ‘Please write him a card about the time to practise. I can tell people about the reading another way.’ Ravi has not received anything yet. Nila reaches into her coat for a blank card, keeping the folded page closed."
        "Nila chose a private request for Ravi."
        :after #("weigh-ways") :group "card-choice"
        :pattern "choose the private card with ?thing")

      (Beat "write-private" "write-private" nila.id
        "Nila holds a blank card against her palm while you write with her pencil: ‘Dad, please give me time to practise before I read.’ She reads the line and folds the card inward. ‘Yes. He needs to know that part,’ she says. She keeps the card in her hand for a moment, then turns toward you to pass it along."
        "The visitor wrote Nila's private request on a card."
        :after #("choose-private") :carry #(pencil.id)
        :reveal #(#(card nila.id))
        :pattern "write the private card with ?thing")

      (Beat "deliver-private" "deliver-private" ravi.id
        "Nila gives you the folded card, and you carry it the few steps to Ravi. He opens it with his back to the street and reads without calling the words out. ‘I can give you that time,’ he tells Nila. He folds the card again and keeps it in his hand. Mira watches his face, not the writing."
        "The visitor delivered the private card; Ravi read it."
        :after #("write-private")
        :reveal #(#(card ravi.id))
        :pattern "deliver the private card to ?thing")

      (Beat "return-private" "return-private" nila.id
        "You offer Nila the blue pencil. She takes it and runs a thumb along the smooth wood before slipping it into her deep pocket. ‘I'll put it back on my desk later,’ she says. Ravi is still holding the folded card. He asks Nila where she would like to practise, and she points down the street."
        "Nila took her pencil back after the private card was delivered."
        :after #("deliver-private") :carry #(pencil.id)
        :reveal #(#(pencil.id nila.id))
        :pattern "return the pencil after delivery to ?thing")

      (Beat "private-end" "finish-private" ravi.id
        "Ravi keeps the folded card in his hand. ‘I'll wait while you practise,’ he says. Nila takes a breath and tries the first line of her reading in a low voice; Mira leans closer to hear it. The board has no new card. Ravi does not call down the street, and Nila can choose when to tell people about the reading."
        "Ravi holds the private card, and no card was posted."
        :after #("return-private")
        :pattern "finish the private card with ?thing")

      (Beat "pencil-story" "hear-pencil-story" nila.id
        "‘It's my blue pencil,’ Nila says. ‘I keep it on my desk at home, but I brought it out because I thought I might want to write something.’ She curls her fingers as if testing the shape of a pencil. ‘Mira's pencil is hers. We don't have to guess whose is whose when we ask before borrowing.’"
        "Nila explained where she usually keeps her pencil."
        :after #("try-pencil")
        :pattern "hear the pencil story from ?thing")

      (Beat "page-memory" "hear-page-memory" mira.id
        "Mira shows you with her hands how the corner of the folded page lifted. ‘I thought it was going to fly right down Copper Way,’ she says. ‘Nila had made the fold, but the clip only caught a little bit of it.’ She remembers seeing you catch the blank edge; she did not need to read the page to see that."
        "Mira described the page lifting and being caught."
        :after #("catch-page")
        :pattern "hear the page memory from ?thing")

      (Beat "call-memory" "hear-call-memory" ravi.id
        "Ravi rubs the side of his glasses. ‘I saw the page on the board and thought that meant it was for everyone. I didn't ask Nila first.’ He gives Mira a quick smile. ‘You were right to stop me.’ Mira says, ‘You hadn't called it out yet.’ Ravi nods. ‘No. I'm glad I had time to listen.’"
        "Ravi admitted why he had mistaken the page for a public message."
        :after #("stop-call")
        :pattern "hear the call memory from ?thing")

      (Beat "reading-wish" "hear-reading-wish" nila.id
        "‘I like reading aloud when I know the words,’ Nila says. ‘The first time through, I sometimes want to stop and try a line again. That's the part I wanted Dad to understand.’ She taps a rhythm against her coat. ‘I don't want a big speech about it. I just want a little time to get the sound right.’"
        "Nila explained why time to practise matters to her."
        :after #("settle-words")
        :pattern "hear the reading wish from ?thing")

      (Beat "spare-clip" "test-spare-clip" board
        "You lift the board's spare clip and let it settle on your fingertip. It grips without a sharp edge. Mira tries it too and gives it a little pull. ‘That one holds,’ she says. The board has room for a short card, with space around the words. Testing the spare clip has not moved the folded page or written a message."
        "The visitor tested the board's spare clip."
        :after #("catch-page")
        :pattern "test the spare clip on ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {nila.id street.id mira.id street.id ravi.id street.id}
    :props {pencil.id nila.id board street.id page board card None}
    :local {board (Entity "feature" "the notice board" #("board" "notice board")
                    "A small board with two clips, standing beside the public pavement.")
            page (Entity "feature" "the folded page" #("folded page" "page")
                   "A sheet folded with its writing on the inside.")
            card (Entity "feature" "the message card" #("message card" "card")
                   "A small card with writing on one side.")}
    :fixtures [board page card]
    :open-holders {board "on"}
    :aliases {nila.id #("nila") mira.id #("mira") ravi.id #("ravi")
              pencil.id #("pencil")}
    :answers {"where is nilas pencil" pencil-place
              "where is the folded page" page-place
              "where is the message card" card-place
              "what did nila choose" chosen-way
              "what is on the card" card-words
              "what does ravi know" ravi-knows
              "what happened to the call" call-state}
    :village v))

(setv common
  #("try the pencil with nila"
    "catch the page with nila"
    "stop the call with ravi"
    "test the distance with mira"
    "settle the words with nila"
    "borrow the pencil with nila"
    "weigh the two ways with mira"))

(setv walkthroughs
  {"public-end"
    (+ common #("choose the public card with nila"
                "write the public card with nila"
                "post the public card with nila"
                "return the pencil after posting to nila"
                "finish the public card with ravi"))
   "private-end"
    (+ common #("choose the private card with nila"
                "write the private card with nila"
                "deliver the private card to ravi"
                "return the pencil after delivery to nila"
                "finish the private card with ravi"))})

(setv optional-walkthroughs
  {"public-end"
    (+ common #("hear the pencil story from nila"
                "hear the page memory from mira"
                "hear the call memory from ravi"
                "hear the reading wish from nila"
                "test the spare clip on board"
                "choose the public card with nila"
                "write the public card with nila"
                "post the public card with nila"
                "return the pencil after posting to nila"
                "finish the public card with ravi"))
   "private-end"
    (+ common #("hear the pencil story from nila"
                "hear the page memory from mira"
                "hear the call memory from ravi"
                "hear the reading wish from nila"
                "test the spare clip on board"
                "choose the private card with nila"
                "write the private card with nila"
                "deliver the private card to ravi"
                "return the pencil after delivery to nila"
                "finish the private card with ravi"))})
