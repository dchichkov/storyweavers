"Arno's clue catches Farah instead of Tariq."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      book (v.fact "tariq-bakr-puzzle-book")
      tariq (v.fact "tariq-bakr")
      farah (v.fact "farah-bakr")
      arno (v.fact "arno-noel")
      home (v.fact "primrose-23-low-meadow")
      road (v.fact "low-meadow")
      card "bakr-trick-clue-card"
      tray "bakr-trick-small-tray"
      ledge "bakr-trick-low-ledge"
      box "bakr-trick-wooden-box")

(assert (= (book.one "owner") tariq.id))
(assert (= (book.attribute "base") "paper"))
(assert (and (book.allowed? "lend" tariq.id) (book.allowed? "shift" tariq.id)))
(assert (and (= (get tariq.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")
             (= (get arno.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (< (get arno.fields "age") (get tariq.fields "age"))
             (< (get tariq.fields "age") (get farah.fields "age"))))

(setv entry-room road.id
      anchor-facts #("tariq-bakr-puzzle-book" "tariq-bakr" "farah-bakr"
                     "arno-noel" "primrose-23-low-meadow" "low-meadow"))

(defn book-place [w] (at-item w book.id))
(defn card-place [w] (at-item w card))

(defn intended-person [w]
  (if (in "intended" w.story)
    "Arno meant Tariq to turn the card. Farah turned it first."
    "Farah turned the card, but Arno hasn't yet said who was meant to find it."))

(defn return-plan [w]
  (cond
    (in "open-solve" w.story)
      "Arno found the red oval from the open clue. The clue is on the tray."
    (in "fold-solve" w.story)
      "Arno opened the folded clue and found the red oval on the ledge."
    (in "open-write" w.story)
      "Farah wrote an open clue for Arno; he hasn't answered it yet."
    (in "fold-write" w.story)
      "The folded clue is on the box; Arno hasn't opened it yet."
    (in "choose-open" w.story)
      "Farah and the visitor chose an open clue, but haven't placed it yet."
    (in "choose-fold" w.story)
      "Farah and the visitor chose a folded clue, but haven't placed it yet."
    (in "propose" w.story)
      "Farah wants to make a return trick for Arno. Its shape isn't settled."
    True "Farah hasn't proposed a return trick yet."))

(defn correction [w]
  (if (in "correct" w.story)
    "Farah called the book round. Arno pointed out that its shape is oval."
    "Farah hasn't offered her clue about the book's shape yet."))

(defn book-agreement [w]
  (cond
    (in "open-return" w.story)
      "Tariq has picked up his book after lending its cover to the game."
    (in "fold-move" w.story)
      "Tariq moved his book to the ledge for the folded clue."
    (in "spread" w.story)
      "Tariq agreed to let the others use his book's cover and placed it on the tray."
    True "Tariq hasn't yet offered his book's cover for the return trick."))

(setv story-type
  (connected-story
    "Farah Turns Arno's Card"
    road.id
    "Farah turns a card on a small tray and reads, ‘Ask Tariq.’ Tariq is holding his red puzzle book, and Arno has both hands over his mouth. ‘That was quick,’ Farah says. Arno's laugh comes out anyway. A low ledge and a wooden box stand beside the tray on Low Meadow; the three have stopped there in the soft afternoon light."
    "Find out who Arno meant to catch, then help Farah make a return trick he can enjoy."
    {"open-end" #("open-clue" "The open card stays on the tray while Tariq holds his book.")
     "fold-end" #("folded-clue" "The folded card stays on the box and the book rests on the ledge.")}
    #(
      (Beat "unfold" "lift-arno-fold" arno.id
        "Arno asks you to lift the card from the tray and open its fold on the low ledge. Inside are the words, ‘Ask Tariq.’ You do it, and the paper makes a small dry sound against the wood. Farah puts a hand on her chest. ‘I thought it would tell me the answer!’ Tariq's smile begins behind his book."
        "The visitor opened Arno's card on the ledge."
        :reveal #(#(card ledge)) :pattern "lift the fold with ?thing")

      (Beat "intended" "find-arno-target" arno.id
        "‘It was for Tariq,’ Arno says, his voice soft now. ‘I thought he'd read it and then have to ask himself.’ He points at Tariq, who gives a low laugh. Farah had reached the tray first and turned the card before either boy spoke. ‘So I did your work for you,’ she says. Arno nods, looking pleased and a little surprised."
        "Arno meant the card for Tariq, but Farah found it."
        :after #("unfold") :pattern "ask ?thing who the clue was for")

      (Beat "propose" "invite-farah-reply" farah.id
        "Farah taps the edge of the tray. ‘I want a turn. Not a trick that makes him feel small; one he can answer and laugh at.’ Arno lifts his head. ‘I can hear you,’ he says. ‘Good,’ says Farah. ‘You'll know there's a trick, just not how it works.’ She asks you to help make it, and Arno agrees to play."
        "Farah proposed a return trick and Arno agreed to play."
        :after #("intended") :pattern "invite ?thing to answer back")

      (Beat "spread" "offer-tariq-cover" tariq.id
        "Tariq turns his book in his hands. ‘You can use the cover for a clue,’ he says. He puts the actual book on the small tray, its red cover facing up, and leaves it there for now. The dull paper looks soft beside the wood. ‘It's still my book,’ he adds, with a smile. ‘I want it back when we've finished with it.’"
        "Tariq offered his book's cover and placed the book on the tray."
        :after #("propose") :reveal #(#(book.id tray))
        :pattern "ask ?thing to offer the cover")

      (Beat "correct" "check-arno-shape" arno.id
        "Farah points at the book. ‘We could ask him to find the red round thing.’ Arno leans close, then draws a long shape in the air. ‘It's oval, not round. See? It's longer this way.’ Farah looks again. ‘You're right. My clue would send you looking for a circle.’ Tariq grins. ‘He's already better at this than we are.’"
        "Arno corrected Farah: the book is oval rather than round."
        :after #("spread") :pattern "check the shape with ?thing")

      (Beat "test-ways" "test-tariq-ways" tariq.id
        "Tariq suggests two ways to use the card. Farah could write an open clue and leave it beside the book, then ask Arno to find the red oval. Or she could fold a clue and leave it on the box, with the book somewhere else nearby. ‘Either way, he gets to answer,’ Tariq says. Arno closes his eyes for a moment. ‘Choose quickly!’"
        "Tariq suggested an open clue or a folded clue."
        :after #("correct") :pattern "test the two ways with ?thing")

      (Beat "choose-open" "choose-farah-open" farah.id
        "You suggest the open clue. Farah likes the idea of giving Arno the words at once and letting him decide what they mean. ‘No hiding the answer inside the paper this time,’ she says. The card is still on the ledge and the book is still on the tray. Arno keeps his eyes closed, though one hand is beginning to fall."
        "Farah chose an open clue; neither object moved."
        :after #("test-ways") :group "clue-choice"
        :pattern "choose an open clue with ?thing")

      (Beat "open-write" "slide-farah-open" farah.id
        "Farah writes, ‘Find the red oval,’ on the card. At her nod, you slide it from the ledge onto the tray beside the book. The paper catches a little on the edge, then lies flat. ‘He'll see the words and the cover together,’ she says. Tariq watches the card settle without touching his book. Arno waits with his eyes shut."
        "Farah wrote the open clue; the visitor moved the card to the tray."
        :after #("choose-open") :reveal #(#(card tray))
        :pattern "slide the open clue with ?thing")

      (Beat "open-solve" "show-arno-open" arno.id
        "You tell Arno he can look. He reads the card aloud, then points straight at the book. ‘Red and oval. There!’ Farah gives a little bow. ‘You didn't ask Tariq first.’ Arno laughs. ‘I didn't need to. You put the clue right beside it.’ Tariq says that seeing the answer didn't make the words any less worth reading."
        "Arno read the open clue and found the book."
        :after #("open-write") :pattern "show the open clue to ?thing")

      (Beat "open-return" "return-tariq-book" tariq.id
        "Tariq picks up his book from the tray and holds it against his side. The card stays where you placed it, its words still open to the light. ‘I like that you could see both at once,’ he says to Arno. ‘I was going to make the clue harder,’ Farah admits. ‘Then I remembered who had corrected my shape.’"
        "Tariq picked up his book; the open card remains on the tray."
        :after #("open-solve") :reveal #(#(book.id tariq.id))
        :pattern "return the book with ?thing")

      (Beat "open-end" "finish-arno-open" arno.id
        "Arno reads the card once more and points at the empty space beside it. ‘The answer has moved!’ Tariq lifts his book a little, and Arno points again. Farah laughs, a warm, quick sound. She lets the card stay open on the tray while Arno tells you that a clue can be easy and still make a good joke."
        "Arno enjoyed the open clue after Tariq recovered his book."
        :after #("open-return") :pattern "finish the open game with ?thing")

      (Beat "choose-fold" "choose-farah-fold" farah.id
        "You suggest the folded clue. Farah smiles at Arno. ‘You'll have to open this one before you can answer.’ She looks from the ledge to the box, making a place for the little surprise in her mind. Nothing has moved yet: the card remains on the ledge, and Tariq's book remains on the tray. Arno keeps his eyes closed."
        "Farah chose a folded clue; neither object moved."
        :after #("test-ways") :group "clue-choice"
        :pattern "choose a folded clue with ?thing")

      (Beat "fold-write" "fold-farah-clue" farah.id
        "Farah writes inside the card, ‘Where does the red oval wait?’ You fold it and set it on the wooden box. The crease makes a crisp sound under your thumb. ‘It's waiting for him now,’ Farah says, but she doesn't call Arno over yet. Tariq glances from the box to his book and sees room for another move."
        "Farah wrote the clue; the visitor folded the card onto the box."
        :after #("choose-fold") :reveal #(#(card box))
        :pattern "fold the clue with ?thing")

      (Beat "fold-move" "shift-tariq-book" tariq.id
        "Tariq lifts his book from the tray and puts it on the low ledge, with the red cover facing up. The card on the box and the book on the ledge can both be seen from the street. ‘Now he has to look from one to the other,’ Tariq says. Farah steps aside so Arno will have a clear view."
        "Tariq moved his book from the tray to the ledge."
        :after #("fold-write") :reveal #(#(book.id ledge))
        :pattern "shift the book with ?thing")

      (Beat "fold-solve" "invite-arno-fold" arno.id
        "Arno opens his eyes. You invite him to read the folded card on the box. He opens it in place, reads quietly, then turns toward the ledge. ‘There. The book is waiting!’ Farah claps once. ‘And did you ask Tariq?’ ‘No,’ says Arno, ‘but he moved it for you, didn't he?’ Tariq can't keep his smile hidden."
        "Arno opened the folded clue and found the book on the ledge."
        :after #("fold-move") :pattern "invite ?thing to read the fold")

      (Beat "fold-end" "finish-farah-fold" farah.id
        "Farah folds the card again and leaves it on the box. Arno points out that he can still see where the answer is. ‘That's all right,’ she says. ‘The trick was the question, not keeping the book hidden.’ Tariq leaves his book on the ledge for the moment and asks Arno if he has another question ready."
        "Farah left the folded card on the box; Tariq left his book on the ledge."
        :after #("fold-solve") :pattern "finish the folded game with ?thing")

      (Beat "arno-idea" "ask-arno-idea" arno.id
        "‘I wanted Tariq to stop and think before he asked anyone,’ Arno says. ‘Then he'd see that the card was asking him to ask himself.’ He gives Farah a quick look. ‘I didn't know you'd get there first.’ Farah says she likes being surprised, even when she has to wait to find out what the surprise was for."
        "Arno explained the idea behind his first card."
        :after #("intended") :pattern "ask ?thing about his idea")

      (Beat "farah-surprise" "ask-farah-surprise" farah.id
        "Farah says she saw the card on the tray and thought someone had left an answer inside it. ‘I didn't see Arno put it there. I just turned it over and read.’ She laughs at her own hurry. ‘The best part was Tariq trying not to smile while I waited for him to explain.’"
        "Farah described what she saw when she found the card."
        :after #("propose") :pattern "ask ?thing about her surprise")

      (Beat "tariq-cover" "ask-tariq-cover" tariq.id
        "Tariq describes his book's cover: red, dull and oval, with a gray edge. ‘I brought it because I wanted something to solve,’ he says. ‘I didn't expect the cover to become part of a game.’ He runs a finger around an oval in the air rather than pointing at the book, and asks whether a circle would have made the clue easier."
        "Tariq described the book's cover and his wish for a puzzle."
        :after #("spread") :pattern "ask ?thing about the cover")

      (Beat "arno-fair" "ask-arno-fair" arno.id
        "Arno says he doesn't mind knowing that Farah is making a trick for him. ‘I want to find the answer myself,’ he says, ‘and I want there to be an answer.’ He presses his lips together, then adds, ‘It can be funny too.’ Farah says that gives her something useful to work with."
        "Arno said he wants a funny clue he can answer himself."
        :after #("correct") :pattern "ask ?thing what makes a good trick")

      (Beat "farah-shape" "ask-farah-shape" farah.id
        "‘I was so ready with my clue that I didn't look properly,’ Farah says. She makes a circle with one hand, then stretches the shape with both. ‘Arno saw the difference at once.’ She asks him whether he often notices shapes before words. ‘Not always,’ he says. ‘This one was right in front of me.’"
        "Farah spoke about Arno's correction."
        :after #("correct") :pattern "ask ?thing about the shape")
     )
    :rooms [road.id]
    :cast {tariq.id road.id farah.id road.id arno.id road.id}
    :props {book.id tariq.id card tray tray road.id ledge road.id box road.id}
    :local {card (Entity "feature" "the clue card" #("card" "clue")
                         "A small paper card with room for words on both sides.")
            tray (Entity "feature" "the small tray" #("tray")
                         "A small tray resting beside the public path.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                          "A low wooden ledge with a flat top.")
            box (Entity "feature" "the wooden box" #("box")
                        "A wooden box with a flat top.")}
    :fixtures [book.id card tray ledge box]
    :open-holders {tray "on" ledge "on" box "on"}
    :aliases {tariq.id #("tariq") farah.id #("farah") arno.id #("arno")
              book.id #("puzzle book" "book")}
    :answers {"where is the puzzle book" book-place
              "where is the clue card" card-place
              "who was the trick for" intended-person
              "what is the return trick" return-plan
              "what did arno correct" correction
              "what did tariq agree" book-agreement}
    :village v))

(setv common
  #("lift the fold with arno"
    "where is the clue card"
    "where is the puzzle book"
    "ask arno who the clue was for"
    "invite farah to answer back"
    "what did tariq agree"
    "ask tariq to offer the cover"
    "where is the puzzle book"
    "what did tariq agree"
    "check the shape with arno"
    "test the two ways with tariq"))

(setv open-route
  #("choose an open clue with farah"
    "where is the clue card"
    "slide the open clue with farah"
    "where is the clue card"
    "show the open clue to arno"
    "where is the puzzle book"
    "return the book with tariq"
    "where is the puzzle book"
    "finish the open game with arno"))

(setv fold-route
  #("choose a folded clue with farah"
    "where is the clue card"
    "fold the clue with farah"
    "where is the clue card"
    "where is the puzzle book"
    "shift the book with tariq"
    "where is the puzzle book"
    "invite arno to read the fold"
    "finish the folded game with farah"))

(setv walkthroughs
  {"open-end" (+ common open-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"open-end"
   (+ common
      #("ask arno about his idea"
        "ask farah about her surprise"
        "ask tariq about the cover"
        "ask arno what makes a good trick"
        "ask farah about the shape"
        "who was the trick for"
        "what did arno correct")
      open-route)
   "fold-end"
   (+ common
      #("ask arno about his idea"
        "ask farah about her surprise"
        "ask tariq about the cover"
        "ask arno what makes a good trick"
        "ask farah about the shape"
        "what is the return trick")
      fold-route)})
