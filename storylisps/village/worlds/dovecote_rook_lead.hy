"An unexpected toll for Rook's walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "dovecote-rook-lead")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      rook (v.fact "dovecote-rook")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      ticket "rook-toll-paper-ticket"
      board "rook-toll-ticket-board"
      patch "rook-toll-paving-patch"
      tray "rook-toll-ticket-tray")

(assert (= (lead.attribute "base") "nylon"))
(assert (and (= (lead.one "owner") em.id)
             (lead.allowed? "shift" em.id)))
(assert (and (= (lead.one "used-with") rook.id)
             (= (rook.one "owner") em.id)))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (= (get rook.fields "pronouns") "it")
             (in em.id (ivo.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("dovecote-rook-lead" "em-daw" "ivo-daw"
                     "dovecote-rook" "dovecote-23-church-spinney"
                     "church-spinney"))

(defn ticket-place [w]
  (at-item w ticket))

(defn lead-place [w]
  (at-item w lead.id))

(defn game-plan [w]
  (cond
    (in "hand-choice" w.story)
    "You chose to give the ticket to Em. Ivo's customer can keep it."
    (in "tray-choice" w.story)
    "You chose the tray. Ivo can leave the ticket out for another customer."
    (in "offer-routes" w.story)
    "Ivo offers two ways to use the ticket: leave it on the tray or give it to Em."
    True
    "Ivo is playing at a ticket shop. He hasn't offered you the two routes yet."))

(defn ticket-history [w]
  (cond
    (in "hand-move" w.story)
    "Ivo saw the ticket fall when he folded it. You later gave it to Em."
    (in "tray-move" w.story)
    "Ivo saw the ticket fall when he folded it. You later set it on the tray."
    (in "fold-ticket" w.story)
    "Ivo saw the ticket slip from the board onto the paving."
    True
    "Ivo's paper ticket is on the board. It hasn't fallen."))

(defn lead-agreement [w]
  (if (in "lead-talk" w.story)
    "Em said the green lead is for Rook's walk, not a shop counter. They kept it in their own hand."
    "Em is holding Rook's green lead. You haven't spoken about using it in the game."))

(defn em-wish [w]
  (cond
    (in "hand-move" w.story)
    "Em wanted a little time for the game and a walk with Rook. They have the ticket you gave them."
    (in "tray-move" w.story)
    "Em wanted a little time for the game and a walk with Rook. The ticket is available on the tray."
    True
    "Em wants a little time for Ivo's game, then a walk with Rook."))

(setv story-type
  (connected-story
    "Ivo's Bark Toll"
    street.id
    "A loud bark comes from beside the paving, but Rook's mouth is shut. Ivo grins. ‘One bark to pass my ticket shop!’ On a little board lies a paper ticket with a green circle. Em holds Rook's green lead and stops in surprise. Rook turns its head toward Ivo; its tail moves once."
    "Help Ivo's ticket shop make a real choice about its one paper ticket."
    {"tray-end" #("ticket-on-tray" "The ticket is on Ivo's tray, ready for another customer.")
     "hand-end" #("ticket-with-em" "Em has the ticket for their walk with Rook.")}
    #(
      (Beat "hear-toll" "hear-toll" ivo.id
        "Ivo makes the bark again, this time with his hands around his mouth. ‘You both stopped!’ he says, and gives you a quick bow. Em laughs at the sound of it, while Rook looks from Ivo to the ticket board. Ivo points at the green circle. ‘This is a ticket for a very long journey. You can be my helper.’"
        "Ivo invited the visitor into his ticket shop."
        :pattern "greet the toll keeper ?thing")

      (Beat "join-game" "join-game" ivo.id
        "You ask where the journey goes. ‘Past the bend, past the moon, and back for tea,’ Ivo says. He taps the board beside the ticket without lifting it. ‘The price is one good bark. Mine was only to make you stop; it doesn't count for you.’ Em gives a small, careful bark. Ivo tries not to laugh and fails."
        "Ivo described the journey and took Em's bark for it."
        :after #("hear-toll")
        :pattern "join the journey with ?thing")

      (Beat "lead-talk" "lead-talk" em.id
        "Em lifts their hand a little, showing the green strap. ‘Ivo asked if the lead could be the shop counter,’ they say. ‘I'd rather keep it for Rook's walk.’ The dog stands beside them, its blue collar bright against its short coat. Ivo accepts the board as his counter. ‘It doesn't even need a bell,’ he says. ‘I've got a voice.’"
        "Em kept Rook's lead for the walk; Ivo uses the board."
        :after #("join-game")
        :pattern "discuss the green strap with ?thing")

      (Beat "fold-ticket" "fold-ticket" ivo.id
        "Ivo tries to fold the ticket so it will stand up like a little sign. The paper flips open under his thumb, slips off the board and lands on the paving. ‘Oh. I thought it would stay there.’ He crouches to see the circle, then looks at you. Em waits with Rook while a small breeze moves the edge of the paper."
        "Ivo's fold slipped; the ticket fell onto the paving."
        :after #("lead-talk")
        :reveal #(#(ticket patch))
        :pattern "watch the fold with ?thing")

      (Beat "read-ticket" "read-ticket" ticket
        "You crouch beside the paper. The green circle is still clear, though one edge has a new crease. Ivo has written ‘there and back’ in large, uneven letters. He peers over your shoulder. ‘I meant to put a date too, but then you might have to come back on the wrong day.’ Em says that would be a very long journey."
        "The fallen ticket says there and back."
        :after #("fold-ticket")
        :pattern "read the writing on ?thing")

      (Beat "offer-routes" "offer-routes" ivo.id
        "Ivo points first to the shallow tray beside his board. ‘The ticket could stay there for the next customer. The sides will stop it sliding off.’ Then he points to Em. ‘Or it could be theirs, because they paid the bark.’ He looks at you. ‘You're my helper. You decide which sort of shop this is.’ The ticket remains on the paving."
        "Ivo offered the tray or a ticket for Em."
        :after #("read-ticket")
        :pattern "hear the two routes from ?thing")

      (Beat "take-role" "take-role" em.id
        "Em bends to see the ticket without reaching for it. ‘I like a reminder of the journey,’ they say, ‘but Ivo might like another customer too. I'll be happy either way.’ Rook sniffs the air beside their boot. Ivo holds his breath for a moment, then says, ‘You can make the choice, helper. I won't move it until you do.’"
        "Em left the choice to the visitor."
        :after #("offer-routes")
        :pattern "accept the helper job with ?thing")

      (Beat "tray-choice" "tray-choice" ivo.id
        "You choose to leave the ticket for another customer, on the shallow tray. Ivo makes a little ringing sound. ‘The shop stays open!’ He looks at the paper on the paving and then at the tray. ‘You can set it there, helper. I'll keep my hands ready for the next customer.’ Em smiles but does not claim the ticket."
        "The visitor chose the tray; the ticket is still on the paving."
        :after #("take-role") :group "ticket-choice"
        :pattern "choose the open shop with ?thing")

      (Beat "tray-move" "tray-move" ticket
        "You lift the paper by its creased edge and set it flat in the tray. The sides of the tray rise above the ticket, and the green circle is easy to see. Ivo leans over it. ‘Now the next customer can find it without asking me where it went.’ The patch of paving where the ticket fell is clear."
        "The visitor moved the ticket from the paving to the tray."
        :after #("tray-choice")
        :reveal #(#(ticket tray))
        :pattern "set ?thing on the tray")

      (Beat "tray-call" "tray-call" ivo.id
        "Ivo stands behind the board and calls, ‘Tickets for there and back! One bark each!’ He makes a very small bark to show how it is done. Em answers with an even smaller one. Ivo considers this. ‘That's enough for a short journey,’ he says. He leaves the ticket in the tray and makes space for a customer to see it."
        "Ivo called for another customer and left the ticket on display."
        :after #("tray-move")
        :pattern "call for customers with ?thing")

      (Beat "tray-end" "tray-end" em.id
        "Em gives Ivo a small bow. ‘I'll come back when I have a bigger bark,’ they say. Ivo opens his mouth to answer, then makes a sound so soft that Em has to lean closer. ‘The shop will be here,’ he whispers. Rook steps beside Em, and the paper ticket remains in the tray with its green circle showing."
        "Ivo kept his ticket on the tray for another customer."
        :after #("tray-call")
        :pattern "finish the open shop with ?thing")

      (Beat "hand-choice" "hand-choice" ivo.id
        "You choose to give the ticket to Em for the journey. Ivo gives a quick nod. ‘A ticket ought to travel once or more,’ he says. He points to the paper, still on the paving. ‘Please give it to my customer, helper. I want to see if Em remembers the way back from the moon.’ Em holds out their free hand."
        "The visitor chose Em's hand; the ticket is still on the paving."
        :after #("take-role") :group "ticket-choice"
        :pattern "choose the travelling ticket with ?thing")

      (Beat "hand-move" "hand-move" ticket
        "You pick up the paper by its creased edge and place it in Em's free hand. Their fingers close around it while their other hand keeps the lead. Ivo watches the ticket leave the paving. ‘There it goes,’ he says, as if it has already reached the moon. The patch where it fell is clear, and the tray is empty."
        "The visitor gave the ticket from the paving to Em."
        :after #("hand-choice")
        :reveal #(#(ticket em.id))
        :pattern "give ?thing to em")

      (Beat "hand-fare" "hand-fare" em.id
        "Em lifts the hand holding the ticket for Ivo to see, then closes their fingers around it again. ‘Does this ticket include the way home?’ they ask. Ivo puts on a deep voice. ‘Every time. Even if you stop for tea on the moon.’ Em says that is an excellent price for a bark, and Rook watches their moving hand."
        "Em asked about the return journey while holding the ticket."
        :after #("hand-move")
        :pattern "ask about the fare with ?thing")

      (Beat "hand-end" "hand-end" ivo.id
        "Ivo steps aside and points down the street. ‘Your journey starts there. Mind the moon,’ he says. Em answers, ‘I'll be back for tea,’ and gives him a bright smile. The paper is in Em's hand, not on the shop tray. Rook stands close at their side while Ivo makes one last, very quiet bark for the customer leaving."
        "Em kept the ticket for their journey with Rook."
        :after #("hand-fare")
        :pattern "send the customer off with ?thing")

      (Beat "prank-story" "prank-story" ivo.id
        "‘I was going to say the shop had hats for sale,’ Ivo tells you. ‘Then I saw the green lead and thought of a journey instead. The bark was the best bit, though.’ He gives a sound halfway between a bark and a cough and puts a hand over his mouth. ‘Don't tell Em I practiced that one.’ His eyes are bright with fun."
        "Ivo explained how he thought of the joke."
        :after #("hear-toll")
        :pattern "ask about the surprise from ?thing")

      (Beat "rook-sound" "rook-sound" em.id
        "Em smiles toward Rook. ‘I heard Ivo before I saw him. For a moment I thought Rook had found a very odd voice.’ Rook's ears hang beside its face as it watches the street. ‘The two sounds aren't much alike when you know who's making them,’ Em adds. Ivo makes a tiny noise from behind the board, as if Em's words bothered him."
        "Em described mistaking Ivo's bark for Rook's."
        :after #("hear-toll")
        :pattern "compare the barks with ?thing")

      (Beat "circle-story" "circle-story" ivo.id
        "Ivo draws a circle in the air with one finger. ‘Green means you can go. It doesn't say where, so the customer gets to decide that part.’ He admits he first meant the circle to be a picture of a moon, but it came out too green. ‘A green moon might be good too. Perhaps it tastes of peas.’"
        "Ivo explained the green circle on his ticket."
        :after #("read-ticket")
        :pattern "ask about the circle from ?thing")

      (Beat "fare-story" "fare-story" ivo.id
        "‘A bark is better than coins for this shop,’ Ivo says. ‘If someone can't bark, a good whisper will do.’ He tries a whisper that is almost as loud as his first bark. Em looks surprised. Ivo tries again, much more quietly, and grins when Em has to ask what he said. ‘That one was for a very small journey.’"
        "Ivo described the price of an imaginary journey."
        :after #("offer-routes")
        :pattern "ask about the price from ?thing")

      (Beat "moon-story" "moon-story" ivo.id
        "You ask what the moon looks like on Ivo's route. ‘It has a big round door and a shop for tea,’ he says. ‘You can bring Rook, but it has to wait outside the tea shop with someone it knows.’ He thinks for a moment. ‘And there are no steps to the moon. You get there by taking one very long walk.’"
        "Ivo described the imagined moon on his route."
        :after #("offer-routes")
        :pattern "ask about the moon from ?thing")

      (Beat "customer-story" "customer-story" em.id
        "‘Ivo makes a good keeper of the shop,’ Em says quietly. ‘He notices when a customer stops, even when he is trying not to laugh.’ They glance toward him. Ivo is busy practising a voice for the next person who might pass. Em tries the voice too, and he turns at once. ‘No, no,’ he says. ‘You're the customer. That's my best voice.’"
        "Em and Ivo played at being customer and keeper of the shop."
        :after #("take-role")
        :pattern "share a shop voice with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {em.id street.id ivo.id street.id rook.id street.id}
    :props {lead.id em.id
            board street.id
            patch street.id
            tray street.id
            ticket board}
    :local {board (Entity "feature" "the ticket board" #("board")
                    "A small board serves as Ivo's shop counter.")
            patch (Entity "feature" "the paving patch" #("patch")
                    "A clear patch of paving beside Ivo's board.")
            tray (Entity "feature" "the ticket tray" #("tray")
                   "A shallow tray stands beside the board.")
            ticket (Entity "item" "paper ticket" #("ticket")
                     "A paper ticket has a green circle and uneven writing.")}
    :fixtures [lead.id rook.id board patch tray ticket]
    :open-holders {board "on" patch "on" tray "in"}
    :aliases {em.id #("em") ivo.id #("ivo") rook.id #("rook")
              lead.id #("lead")}
    :answers {"where is the ticket" ticket-place
              "where is rooks lead" lead-place
              "what is ivo planning" game-plan
              "what happened to the ticket" ticket-history
              "what did em say about the lead" lead-agreement
              "what does em want" em-wish}
    :village v))

(setv common
  #("greet the toll keeper ivo"
    "where is the ticket"
    "join the journey with ivo"
    "discuss the green strap with em"
    "what did em say about the lead"
    "where is the ticket"
    "watch the fold with ivo"
    "where is the ticket"
    "what happened to the ticket"
    "read the writing on paper ticket"
    "hear the two routes from ivo"
    "accept the helper job with em"))

(setv walkthroughs
  {"tray-end"
   (+ common #("choose the open shop with ivo"
               "what is ivo planning"
               "where is the ticket"
               "set paper ticket on the tray"
               "where is the ticket"
               "what happened to the ticket"
               "call for customers with ivo"
               "finish the open shop with em"))
   "hand-end"
   (+ common #("choose the travelling ticket with ivo"
               "what is ivo planning"
               "where is the ticket"
               "give paper ticket to em"
               "where is the ticket"
               "what happened to the ticket"
               "ask about the fare with em"
               "send the customer off with ivo"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("ask about the surprise from ivo"
               "compare the barks with em"
               "ask about the circle from ivo"
               "ask about the price from ivo"
               "ask about the moon from ivo"
               "choose the open shop with ivo"
               "where is the ticket"
               "set paper ticket on the tray"
               "where is the ticket"
               "share a shop voice with em"
               "call for customers with ivo"
               "finish the open shop with em"))
   "hand-end"
   (+ common #("ask about the surprise from ivo"
               "compare the barks with em"
               "ask about the circle from ivo"
               "ask about the price from ivo"
               "ask about the moon from ivo"
               "choose the travelling ticket with ivo"
               "where is the ticket"
               "give paper ticket to em"
               "where is the ticket"
               "share a shop voice with em"
               "ask about the fare with em"
               "send the customer off with ivo"))})
