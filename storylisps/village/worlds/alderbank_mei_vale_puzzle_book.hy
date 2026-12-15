"A private answer and a public invitation meet on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      book (v.fact "mei-vale-puzzle-book")
      mei (v.fact "mei-vale")
      kit (v.fact "kit-vale")
      ida (v.fact "ida-vale")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      close (v.fact "alder-close")
      board (v.fact "alderbank-notice-board")
      ledge "puzzle-call-ledge"
      draft "puzzle-call-draft"
      rail "puzzle-call-rail"
      card "puzzle-call-card")

(assert (= (book.one "owner") mei.id))
(assert (and (book.allowed? "lend" mei.id)
             (book.allowed? "shift" mei.id)))
(assert (= (book.attribute "base") "paper"))
(assert (and (= (get home.fields "access") "family")
             (= (get mei.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")))
(assert (in close.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("mei-vale-puzzle-book" "mei-vale" "kit-vale"
                     "ida-vale" "four-wren-lane" "wren-lane"
                     "alder-close" "alderbank-notice-board"))

(defn book-place [w]
  (at-item w book.id))

(defn draft-place [w]
  (at-item w draft))

(defn card-place [w]
  (at-item w card))

(defn kit-wish [w]
  (if (in "hear-kit" w.story)
    "Kit wants to try the puzzle before anyone tells him its answer. He agreed that you could tell Ida."
    "You haven't asked Kit what he wants from the puzzle."))

(defn ida-plan [w]
  (cond
    (in "post-public" w.story)
      "Ida has posted an invitation without the answer."
    (in "prepare-public" w.story)
      "Ida has written an invitation without the answer, but hasn't posted it yet."
    (in "choose-public" w.story)
      "Ida is going to make a public invitation without the answer."
    (in "choose-private" w.story)
      "Ida has agreed not to announce it in public; Kit will have a private look at the book's cover."
    (in "tell-ida" w.story)
      "Ida has changed her mind about calling out the answer. She is waiting for Mei to choose what happens next."
    True
      "Ida wants to call out an invitation, and her first draft includes the answer."))

(defn draft-knowledge [w]
  (cond
    (in "shelter-draft" w.story)
      "Mei took the draft before Kit read it. Ida saw the answer when she wrote it; Kit has not been told it."
    (in "show-draft" w.story)
      "Ida put her draft face down on the ledge. She knows the answer; Kit has not read the draft."
    True
      "Ida has a draft in her hand. Kit has not read it."))

(setv story-type
  (connected-story
    "The Answer Under Ida's Hand"
    street.id
    "Ida draws breath to call an invitation down Wren Lane. Mei puts a hand up. ‘Wait! That's my answer!’ Kit stops beside the curb, looking from Ida to Mei's small brown puzzle book. Ida has a paper in her hand and a good loud voice ready. The lane is quiet enough for everyone to hear her."
    "Help Mei decide who should hear an invitation, without giving away her answer."
    {"private-end" #("private-invitation"
                     "Kit has seen the cover, Mei holds her book, and the answer has not been called down the lane.")
     "public-end" #("public-invitation"
                    "A public invitation is on the board. Its words leave the answer for Kit to find.")}

    #((Beat "greet-mei" "greet-mei" mei.id
       "Mei holds her small brown book against her coat. ‘I found the answer to one last night,’ she says, a quick smile coming and going. ‘Ida wants to invite Kit to try it. But she wrote the answer in her invitation.’ Kit leans forward. Mei turns the book a little away from him. ‘I want him to have a chance first.’"
       "Mei wants Kit to have a chance to solve the puzzle."
       :pattern "ask ?thing about the book")

      (Beat "show-draft" "show-draft" ida.id
       "Ida lowers her voice and places her draft face down on the little ledge beside the lane. ‘I thought the answer would make the invitation clear,’ she says. A corner lifts in the breeze; the word seven shows for a moment. Kit is looking at Mei, not the paper. Ida presses the corner flat again."
       "Ida placed her draft on the ledge."
       :after #("greet-mei")
       :reveal #(#(draft ledge))
       :pattern "ask ?thing to show the draft")

      (Beat "shelter-draft" "shelter-draft" mei.id
       "At your suggestion, Mei reaches for Ida's draft and folds it with the writing inside. She keeps it in her hand. ‘Seven is the answer,’ she says quietly to you and Ida. ‘Please don't call it out.’ Kit has not read the paper. Ida looks surprised; she had been ready to speak before asking him."
       "Mei folded and holds the draft before Kit read it."
       :after #("show-draft")
       :reveal #(#(draft mei.id))
       :pattern "ask ?thing to shelter the draft")

      (Beat "hear-kit" "hear-kit" kit.id
       "Kit rocks back on his heels. ‘I'd like to try it myself. If I hear the answer first, I can't forget it just to play.’ He looks at Ida and then at you. ‘You can tell her that. You don't have to tell her anything else I might write down when I try.’ His voice is quiet but firm."
       "Kit wants to solve it without hearing the answer."
       :after #("shelter-draft")
       :pattern "ask ?thing what he wants")

      (Beat "hear-mei" "hear-mei" mei.id
       "Mei runs her thumb along the round edge of the book. ‘I can show Kit the cover without opening it,’ she says. ‘Or Ida could invite people to ask about a puzzle, with no answer on the notice.’ She wants the book back in her own hand afterward. ‘I'd like to choose before anyone moves it.’"
       "Mei offered two ways to invite interest."
       :after #("shelter-draft")
       :pattern "ask ?thing about an invitation")

      (Beat "tell-ida" "tell-ida" ida.id
       "You tell Ida what Kit said and what Mei offered. Ida looks at Kit. ‘Oh. I thought knowing the answer would make you want to see how it works.’ He shakes his head. ‘I want to find it.’ Ida smiles at him. ‘Then I won't call it out. Mei, which invitation would you like?’"
       "Ida changed her mind after hearing Kit's wish."
       :after #("hear-kit" "hear-mei")
       :pattern "tell ?thing what kit wants")

      (Beat "choose-private" "choose-private" mei.id
       "You ask Mei to choose the private invitation. ‘Just Kit, then,’ she says. ‘He can see the cover here, and ask me for the book when he's ready.’ Ida puts her hands in her coat pockets instead of raising her voice. Mei still holds both the book and the folded draft; nothing has been placed on the ledge yet."
       "Mei chose a private invitation for Kit."
       :after #("tell-ida")
       :group "invitation-choice"
       :pattern "choose a private invitation with ?thing")

      (Beat "place-book" "place-book" mei.id
       "Mei places her actual puzzle book, cover up, on the ledge. The brown cover is plain, with a gray edge. She keeps the folded draft in her hand and stands beside the book. ‘You can see it from there, Kit,’ she says. ‘I haven't opened it. When you're ready, ask me about borrowing it.’"
       "Mei placed her book cover up on the ledge."
       :after #("choose-private")
       :reveal #(#(book.id ledge))
       :pattern "ask ?thing to set out the book")

      (Beat "invite-kit" "invite-kit" kit.id
       "You invite Kit to look at the cover. He comes closer and bends his head, leaving his hands at his sides. ‘It doesn't give anything away,’ he says. ‘Good.’ Mei tells him the book has puzzles inside and that this is one she has found the answer to. He asks her not to open it yet; he wants to come back ready."
       "Kit looked at the cover without seeing the answer."
       :after #("place-book")
       :pattern "invite ?thing to see the cover")

      (Beat "recover-book" "recover-book" mei.id
       "Mei lifts her book from the ledge and holds it against her coat again. The ledge is clear. ‘I'll keep it until you ask,’ she tells Kit. He nods, still looking at the plain cover. Ida watches his face rather than calling to anyone in the lane. The folded draft remains in Mei's other hand."
       "Mei took her book back from the ledge."
       :after #("invite-kit")
       :reveal #(#(book.id mei.id))
       :pattern "ask ?thing to recover her book")

      (Beat "private-end" "private-end" kit.id
       "Kit takes one step down the lane, then turns back. ‘I do want to try it,’ he says. ‘Just not with the answer already in my head.’ Mei gives him a quick smile. ‘Ask me when you're ready.’ Ida lets out the breath she had been holding and laughs softly. No public notice goes up."
       "Kit can ask Mei about the book when he is ready."
       :after #("recover-book")
       :pattern "finish the private invitation with ?thing")

      (Beat "choose-public" "choose-public" mei.id
       "You ask Mei to choose the public invitation. ‘A notice is all right if it doesn't tell the answer,’ she says. She keeps the book and the folded draft in her hands. Ida agrees to write a fresh card, then walks to the notice board. ‘A few words will do,’ she says. ‘Come and tell me what you think.’"
       "Mei chose a public invitation without the answer."
       :after #("tell-ida")
       :group "invitation-choice"
       :reveal #(#(ida.id board.id))
       :pattern "choose a public invitation with ?thing")

      (Beat "prepare-public" "prepare-public" ida.id
       "At the board, Ida writes on a fresh card: ‘Want to try a puzzle? Ask Mei about her book.’ She holds the card out for you to read. ‘No number this time,’ she says. The old draft is still with Mei on the lane. Ida has not put the new card on the board yet."
       "Ida wrote a fresh invitation without the answer."
       :after #("choose-public")
       :reveal #(#(card ida.id))
       :pattern "ask ?thing to write an invitation")

      (Beat "post-public" "post-public" ida.id
       "You agree that the words invite a question without giving away the answer. Ida places the new card on the open end of the board. Its edge lifts once, then settles under the rail. ‘There,’ she says. ‘Anyone who wants to know more can ask Mei.’ The small card is visible from the public side."
       "Ida posted the new invitation on the board."
       :after #("prepare-public")
       :reveal #(#(card rail))
       :pattern "ask ?thing to post the invitation")

      (Beat "check-public" "check-public" ida.id
       "Ida steps back with you and reads the card again. ‘It doesn't say who has tried the puzzle, or what the answer is,’ she says. From here she cannot see what Mei is doing down the lane. She remembers that Mei kept the book and folded draft when Ida came to the board."
       "Ida checked the words on the public card."
       :after #("post-public")
       :pattern "read the posted words with ?thing")

      (Beat "public-end" "public-end" ida.id
       "A passerby slows to read the card. Ida points to Mei's name rather than calling an answer across the lane. ‘You can ask her,’ she says. The passerby nods and walks on. Ida gives the rail a light tap; the card stays where she placed it, with its invitation facing outward."
       "The answer-free invitation remains on the board."
       :after #("check-public")
       :pattern "finish the public invitation with ?thing")

      (Beat "reading-wish" "reading-wish" kit.id
       "Kit smiles when you ask how he likes to read a puzzle. ‘Slowly, the first time. I like to look at all the words before I decide what they mean.’ He makes a little square in the air with his hands. ‘Then I can go back to the bit that made me stop.’"
       "Kit likes to read a puzzle slowly."
       :after #("shelter-draft")
       :pattern "ask ?thing about reading"))

    :rooms [street.id close.id board.id home.id]
    :closed [home.id]
    :cast {mei.id street.id kit.id street.id ida.id street.id}
    :props {book.id mei.id draft ida.id ledge street.id
            rail board.id card None}
    :local {ledge (Entity "feature" "the little ledge" #("ledge")
                          "A low, dry ledge beside the lane.")
            draft (Entity "feature" "Ida's draft" #("draft")
                          "A paper with Ida's first invitation on it.")
            rail (Entity "feature" "the open end rail" #("rail")
                         "The rail at the public board's open end.")
            card (Entity "feature" "the invitation card" #("card")
                         "A small card inviting people to ask Mei about her book.")}
    :details {book.id "A small, light brown book with a plain face and a gray edge."}
    :aliases {mei.id #("mei") kit.id #("kit") ida.id #("ida")
              book.id #("puzzle book" "book")
              board.id #("notice board" "board")}
    :fixtures [book.id draft ledge rail card]
    :open-holders {ledge "on" rail "on"}
    :answers {"where is the puzzle book" book-place
              "where is idas draft" draft-place
              "where is the invitation card" card-place
              "what does kit want" kit-wish
              "what will ida announce" ida-plan
              "who saw the answer" draft-knowledge}
    :village v))

(setv common
  #("ask mei about the book"
    "ask ida to show the draft"
    "ask mei to shelter the draft"
    "ask kit what he wants"
    "ask mei about an invitation"
    "tell ida what kit wants"))

(setv private-tail
  #("choose a private invitation with mei"
    "ask mei to set out the book"
    "invite kit to see the cover"
    "ask mei to recover her book"
    "finish the private invitation with kit"))

(setv public-tail
  #("choose a public invitation with mei"
    "go to alderbank notice board"
    "ask ida to write an invitation"
    "ask ida to post the invitation"
    "read the posted words with ida"
    "finish the public invitation with ida"))

(setv walkthroughs
  {"private-end" (+ common private-tail)
   "public-end" (+ common public-tail)})

(setv optional-walkthroughs
  {"private-end" (+ common #("ask kit about reading") private-tail)
   "public-end" (+ common #("ask kit about reading") public-tail)})
