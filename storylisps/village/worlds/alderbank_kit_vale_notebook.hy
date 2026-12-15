"Kit's Ticket Has Two Stops."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "kit-vale-notebook")
      kit (v.fact "kit-vale")
      mei (v.fact "mei-vale")
      nora (v.fact "nora-vale")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      ticket "kit-ticket-paper"
      board "kit-ticket-board"
      patch "kit-ticket-patch"
      shop "kit-ticket-shop-box"
      journey "kit-ticket-journey-box")

(assert (and (= (notebook.one "owner") kit.id)
             (notebook.allowed? "shift" kit.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (get notebook.fields "use") "record")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get kit.fields "pronouns") "he")
             (= (get mei.fields "pronouns") "she")
             (< (get kit.fields "age") (get mei.fields "age"))))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("kit-vale-notebook" "kit-vale" "mei-vale"
                     "nora-vale" "four-wren-lane" "wren-lane"))

(defn ticket-place [w]
  (at-item w ticket))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn ticket-meaning [w]
  (cond
    (in "correct-guess" w.story)
      "Kit says the paper is a pretend ticket for a passenger, not a page for sale."
    (in "nora-guess" w.story)
      "Nora has guessed that the paper is a page for sale. Kit has not answered her guess yet."
    True
      "Kit has not yet explained what the paper is for."))

(defn nora-memory [w]
  (cond
    (in "ticket-slip" w.story)
      "Nora guessed that the paper was for sale. Later, when she tested the board, the ticket slipped onto the chalk patch."
    (in "correct-guess" w.story)
      "Nora guessed that the paper was for sale. Kit told her it was a ticket for a passenger."
    (in "nora-guess" w.story)
      "Nora has guessed that the paper is for sale; Kit has not answered yet."
    True
      "Nora has not yet made her guess."))

(defn chosen-stop [w]
  (cond
    (in "choose-journey" w.story)
      "You chose the journey stop. Kit wants the passenger to have a place to go."
    (in "choose-shop" w.story)
      "You chose the ticket shop. Mei wants a place to sort the tickets."
    (in "compare-stops" w.story)
      "The journey stop and the ticket shop are both ready to choose. Nothing has been moved by that suggestion."
    True
      "You have not yet been offered the two stops."))

(defn kit-plan [w]
  (cond
    (in "journey-book" w.story)
      "Kit has taken his notebook back from the board for the journey."
    (in "shop-book" w.story)
      "Kit has moved his notebook from the board to the shop box."
    (in "set-book" w.story)
      "Kit put his notebook on the game board so the others could see his record."
    (in "hear-kit" w.story)
      "Kit wants to use his notebook to keep a record of the game. He has it in his hand."
    True
      "Kit has brought his notebook outside for his game."))

(setv story-type
  (connected-story
    "Kit's Ticket Has Two Stops"
    street.id
    "A paper ticket tips at the edge of a board on Wren Lane. Kit Vale catches his breath, but the paper stays where it is. He has brought his cream notebook outside and holds it close. Mei stands beside two small boxes, and Nora bends to see what the children have made. Kit wants you to be their first passenger. There is a shop to start, and a journey to make."
    "Help Kit and Mei decide where their first ticket goes, then take part in their game."
    {"journey-end" #("ticket-at-journey" "The first passenger has a ticket at the journey stop, and Kit carries his notebook.")
     "shop-end" #("ticket-at-shop" "The first ticket rests at the shop, with Kit's notebook beside it.")}
    #(
      (Beat "hear-kit" "hear-kit" kit.id
        "Kit points at the paper with one finger, keeping his notebook against his side. ‘You came just in time. There is one ticket, and you're the first passenger.’ His voice is quiet, but his smile is quick. ‘We haven't made the whole journey yet. You can help decide where it starts.’ Mei turns a box so its broad side faces you."
        "Kit invited the visitor to play the first passenger."
        :pattern "hear ?thing call")

      (Beat "nora-guess" "nora-guess" nora.id
        "Nora studies the cream notebook, then the smaller piece of paper on the board. ‘Is that a page from the book, Kit? Are you offering pages for sale in your shop?’ She speaks as if she has already begun to count them. Mei opens her mouth, then looks at Kit. He puts a hand over the closed cover and shakes his head."
        "Nora guessed that the ticket was a page for sale."
        :after #("hear-kit") :pattern "guess the paper with ?thing")

      (Beat "correct-guess" "correct-guess" kit.id
        "‘No, Mum. The book is still whole,’ Kit says. ‘That's a ticket for a passenger. The shop offers the ticket for sale, not the book.’ He points out the little line Mei drew on the paper. Nora looks again and laughs. ‘I was counting before I knew what I was counting.’ Kit grins. ‘You can be the person who asks for a ticket.’"
        "Kit corrected Nora's guess and gave her a part."
        :after #("nora-guess") :pattern "hear ?thing correct the guess")

      (Beat "ticket-slip" "ticket-slip" nora.id
        "Nora tries to turn the board toward the first passenger. One edge rises, and the ticket slides off onto the chalk patch below. ‘Oh! I thought it would stay,’ she says, holding the board still at last. Kit watches the paper land; he doesn't reach across her. Mei points at the patch. ‘Our passenger can rescue that before anyone steps on it.’"
        "Nora tipped the board and the ticket slipped onto the patch."
        :after #("correct-guess") :reveal #(#(ticket patch))
        :pattern "watch ?thing turn the board")

      (Beat "rescue-ticket" "rescue-ticket" kit.id
        "You lift the ticket from the chalk patch and set it flat on the board. A little white dust stays on your finger. Kit leans close to check the line; it is still easy to see. ‘Good,’ he says. ‘That is the ticket for our first passenger again.’ Nora keeps the board level this time, and Mei draws a little box in the air with her finger."
        "The visitor returned the ticket to the board."
        :after #("ticket-slip") :reveal #(#(ticket board))
        :pattern "rescue the ticket with ?thing")

      (Beat "set-book" "set-book" kit.id
        "Kit opens his notebook and lays it on the game board beside the ticket. The cream cover has gray trim, and the paper makes a soft sound as he turns a page. ‘I want to write what happens, so we can play it again,’ he says. He keeps a finger on his place. Nora lets go of the level board and gives him room."
        "Kit placed his notebook on the board to use as a record."
        :after #("rescue-ticket") :reveal #(#(notebook.id board))
        :pattern "set the notebook with ?thing")

      (Beat "compare-stops" "compare-stops" mei.id
        "Mei points to one box, then the other. ‘This can be the ticket shop. I can sort the tickets there when we make more.’ Kit taps the other box. ‘That can be the journey stop. The passenger can arrive there first, and we can make up where it is.’ Nora asks which the first passenger wants. The ticket stays on the board while you decide."
        "Mei and Kit offered the visitor two different first stops."
        :after #("set-book") :pattern "compare the stops with ?thing")

      (Beat "choose-journey" "choose-journey" kit.id
        "You choose the journey stop. Kit's face lights up. ‘Then you're already on your way. The ticket tells us you can get off when we reach the box.’ Mei says she can still make a shop later; for now she wants to be the person at the stop. The ticket is still on the board, waiting for you to carry it."
        "The visitor chose the journey stop without moving the ticket."
        :after #("compare-stops") :group "first-stop"
        :pattern "choose the journey with ?thing")

      (Beat "journey-carry" "journey-carry" kit.id
        "You pick up the paper ticket from the board. Kit holds his hand out as if to check it, then pulls back with a smile. ‘Not yet. I check it when you arrive.’ Mei takes her place beside the journey box and calls, ‘Next stop!’ Nora makes a low sound like a bell, and Kit asks her to do it again."
        "The visitor picked up the ticket for the journey."
        :after #("choose-journey") :reveal #(#(ticket "pack"))
        :pattern "carry the journey ticket with ?thing")

      (Beat "journey-deliver" "journey-deliver" mei.id
        "You set the ticket on the journey box. Mei presses one corner flat and gives it a careful look. ‘One passenger, arrived,’ she says. Kit makes the bell sound this time, much louder than Nora did, and Mei laughs. She leaves the ticket on the box where the passenger can see it. The game board no longer holds the ticket."
        "The visitor placed the ticket on the journey box."
        :after #("journey-carry") :carry #(ticket)
        :reveal #(#(ticket journey))
        :pattern "arrive at the stop with ?thing")

      (Beat "journey-book" "journey-book" kit.id
        "Kit lifts his open notebook from the board and holds it in both hands. ‘I can carry the record on the journey,’ he says. He tells you that the box is a place with a wide sky and a very small bell. Mei adds that every passenger may make the bell sound once. Nora waits with her hands at her sides."
        "Kit took his notebook from the board to carry on the journey."
        :after #("journey-deliver") :reveal #(#(notebook.id kit.id))
        :pattern "carry the journey record with ?thing")

      (Beat "journey-end" "journey-end" mei.id
        "Mei invites you to make the bell sound for your arrival. You give a bright little ring, and Kit answers with a low one. ‘That was a long way,’ Nora says, though nobody has left the lane. Kit looks from his notebook to the ticket on the box. ‘Next time,’ he says, ‘we can find out what is past this stop.’"
        "The passenger arrived and the journey game can continue."
        :after #("journey-book") :pattern "ring at the stop with ?thing")

      (Beat "choose-shop" "choose-shop" mei.id
        "You choose the ticket shop. Mei smiles and points to the box that will be her counter. ‘Then I can put the first ticket where a customer can find it.’ Kit says the passenger can make a journey after the shop is ready. He doesn't move the ticket yet; it remains on the board while Mei makes space at the counter."
        "The visitor chose the ticket shop without moving the ticket."
        :after #("compare-stops") :group "first-stop"
        :pattern "choose the shop with ?thing")

      (Beat "shop-carry" "shop-carry" mei.id
        "You pick up the ticket from the board and carry it toward Mei's shop box. Mei stands on the other side, with her hands ready but not reaching for it. ‘I'm the person who has tickets for sale,’ she says. ‘You can be the customer who brings the first one in.’ Nora asks the price, and Mei says, ‘One good bell sound.’"
        "The visitor picked up the ticket for the shop."
        :after #("choose-shop") :reveal #(#(ticket "pack"))
        :pattern "carry the shop ticket with ?thing")

      (Beat "shop-deliver" "shop-deliver" mei.id
        "You lay the ticket on the shop box. Mei turns it so its line faces the customer side and lets go. ‘Now I know where the first one belongs,’ she says. Nora gives a little ring for the price, and Mei pretends to hand her a ticket without taking the real paper away. Kit watches from the board and asks if he can keep the record nearby."
        "The visitor placed the ticket on the shop box."
        :after #("shop-carry") :carry #(ticket)
        :reveal #(#(ticket shop))
        :pattern "stock the shop with ?thing")

      (Beat "shop-book" "shop-book" kit.id
        "Kit lifts his notebook from the board and sets it on the shop box beside the ticket. He leaves it open to his place. ‘The record can stay here while I'm in charge of the shop,’ he says. Mei shifts to make room for him. Nora asks for a ticket to a place with a bell, and Kit says that sounds like a very good first journey."
        "Kit moved his notebook from the board to the shop box."
        :after #("shop-deliver") :reveal #(#(notebook.id shop))
        :pattern "set the shop record with ?thing")

      (Beat "shop-end" "shop-end" nora.id
        "Nora leans toward the box. ‘One ticket, please. I'd like to go somewhere with a bell.’ Kit points to the paper and tells her the price is one good bell sound. She gives a low ring, and Mei gives a high one over the top of it. Kit laughs so hard he has to wait before answering his first customer."
        "Nora became the first customer at the ticket shop."
        :after #("shop-book") :pattern "open the ticket shop with ?thing")

      (Beat "mei-line" "mei-line" mei.id
        "Mei explains the line she drew on the ticket. ‘It's where I can tell one ticket from another when we make more. This one has one line because it came first.’ She traces the shape in the air rather than reaching for the paper. ‘Kit says the passenger can choose where to go. I like making a place for the tickets to wait.’"
        "Mei explained the line on the first ticket."
        :after #("correct-guess") :pattern "ask ?thing about the line")

      (Beat "nora-count" "nora-count" nora.id
        "‘I saw a book and a bit of paper and thought of pages,’ Nora says. ‘Kit saw a passenger.’ She smiles at him. ‘I do like a count, but I can wait until someone tells me what the things are.’ Kit says she can count bell sounds instead. Nora tries one, and Mei says it sounds more like a clock that's ready for sleep."
        "Nora described her earlier guess and accepted Kit's correction."
        :after #("correct-guess") :pattern "ask ?thing about the guess")

      (Beat "kit-record" "kit-record" kit.id
        "‘A record doesn't have to tell the whole story at once,’ Kit says. ‘I can write the first stop, then add the next one when we know it.’ He rubs a little chalk from his finger onto his clothes. ‘It's my notebook. If you want to write in it, ask me first. You can still tell me what you think should happen.’"
        "Kit explained how he wants to use his own notebook."
        :after #("set-book") :pattern "ask ?thing about the record")

      (Beat "mei-bell" "mei-bell" mei.id
        "Mei makes a tiny bell sound, then a great ringing one. ‘One is for a customer and one is for a stop,’ she says. Kit tries to guess which is which and gets it wrong. ‘They can change,’ Mei tells him with a laugh. Nora says that makes counting them difficult. ‘Good,’ says Mei. ‘You have to listen each time.’"
        "Mei gave the game two bell sounds that could change."
        :after #("compare-stops") :pattern "practise the bell with ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {kit.id street.id mei.id street.id nora.id street.id}
    :props {notebook.id kit.id ticket board board street.id patch street.id
            shop street.id journey street.id}
    :local {ticket (Entity "item" "paper ticket" #("ticket" "game ticket")
                     "A small paper ticket with one line drawn on it.")
            board (Entity "feature" "game board" #("board")
                    "A level board for the ticket game.")
            patch (Entity "feature" "chalk patch" #("patch")
                    "A small chalk patch on the paved lane.")
            shop (Entity "feature" "shop box" #("shop box" "counter")
                   "A small box for the pretend ticket shop.")
            journey (Entity "feature" "journey box" #("journey box" "stop")
                      "A small box for the pretend journey stop.")}
    :fixtures [notebook.id ticket board patch shop journey]
    :open-holders {board "on" patch "on" shop "on" journey "on"}
    :aliases {kit.id #("kit") mei.id #("mei") nora.id #("nora")
              notebook.id #("notebook")}
    :answers {"where is the ticket" ticket-place
              "where is kits notebook" notebook-place
              "what is the ticket for" ticket-meaning
              "what did nora guess" nora-memory
              "which stop was chosen" chosen-stop
              "what is kits plan" kit-plan}
    :village v))

(setv common
  #("hear kit call"
    "guess the paper with nora"
    "hear kit correct the guess"
    "where is the ticket"
    "watch nora turn the board"
    "where is the ticket"
    "rescue the ticket with kit"
    "where is the ticket"
    "where is kits notebook"
    "set the notebook with kit"
    "where is kits notebook"
    "compare the stops with mei"))

(setv journey-route
  #("where is the ticket"
    "which stop was chosen"
    "choose the journey with kit"
    "which stop was chosen"
    "where is the ticket"
    "carry the journey ticket with kit"
    "where is the ticket"
    "arrive at the stop with mei"
    "where is the ticket"
    "where is kits notebook"
    "carry the journey record with kit"
    "where is kits notebook"
    "ring at the stop with mei"))

(setv shop-route
  #("where is the ticket"
    "which stop was chosen"
    "choose the shop with mei"
    "which stop was chosen"
    "where is the ticket"
    "carry the shop ticket with mei"
    "where is the ticket"
    "stock the shop with mei"
    "where is the ticket"
    "where is kits notebook"
    "set the shop record with kit"
    "where is kits notebook"
    "open the ticket shop with nora"))

(setv walkthroughs
  {"journey-end" (+ common journey-route)
   "shop-end" (+ common shop-route)})

(setv extra
  #("ask mei about the line"
    "ask nora about the guess"
    "ask kit about the record"
    "practise the bell with mei"
    "what is the ticket for"
    "what did nora guess"
    "what is kits plan"))

(setv optional-walkthroughs
  {"journey-end" (+ common extra journey-route)
   "shop-end" (+ common extra shop-route)})
