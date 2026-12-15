"A small shop and a journey on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ivo-daw-satchel")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      patch "ivo-shop-patch"
      stand "ivo-shop-stand"
      slope "ivo-shop-slope"
      ticket "ivo-shop-ticket"
      ribbon "ivo-shop-ribbon"
      sun "ivo-shop-sun")

(assert (= (satchel.one "owner") ivo.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (satchel.allowed? "shift" ivo.id)
             (satchel.allowed? "lend" ivo.id)))
(assert (and (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "pear-tree-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ivo-daw-satchel" "ivo-daw" "em-daw"
                     "dovecote-23-church-spinney" "church-spinney"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn ticket-place [w]
  (at-item w ticket))

(defn game-choice [w]
  (cond
    (in "journey-end" w.story)
      "Ivo's satchel is the travel bag in the game; Em has it. The ticket is on the stand."
    (in "shop-end" w.story)
      "Ivo's satchel is the shop in the game; it is on the stand with the ticket inside."
    (in "choose-journey" w.story)
      "You chose the journey. Ivo wanted his satchel to travel with Em in the game."
    (in "choose-shop" w.story)
      "You chose the shop. Ivo wanted his satchel to stand on the little shop stand."
    (in "offer-choice" w.story)
      "Ivo has offered you a choice: make the satchel a shop or send it on a journey."
    True
      "Ivo hasn't offered you a choice yet."))

(defn slope-story [w]
  (cond
    (in "rescue-satchel" w.story)
      "Ivo tried the sloping card and his satchel slid onto the patch. He picked it up again."
    (in "test-slope" w.story)
      "Ivo tried the sloping card and his satchel slid onto the patch. He hasn't picked it up again yet."
    True
      "Ivo hasn't tried the sloping card with his satchel yet."))

(defn ticket-story [w]
  (cond
    (in "ticket-in-shop" w.story)
      (+ "You put the ticket inside the satchel for the shop game. " (at-item w ticket))
    (in "ticket-at-stop" w.story)
      (+ "You put the ticket on the stand for the journey game. " (at-item w ticket))
    (in "catch-ticket" w.story)
      (+ "You caught the ticket for Ivo. " (at-item w ticket))
    True
      (+ "The ticket slipped away from Ivo. " (at-item w ticket))))

(defn sun-place [w]
  (at-item w sun))

(setv story-type
  (connected-story
    "Ivo's Shop on the Move"
    street.id
    "A paper ticket slides across the paving and stops at your boot. Ivo is trying to make a shop from his small gray satchel, but the ticket won't stay where he wants it. Em stands beside him with a little stand and a sloping card. ‘Quick,’ Ivo says, ‘that's the only ticket to my shop!’"
    "Catch the ticket, help Ivo test his idea, and choose what his satchel will become in the game."
    {"shop-end" #("satchel-shop" "The little shop is ready for its next customer.")
     "journey-end" #("satchel-journey" "The little journey is ready for its next stop.")}
    #(
      (Beat "catch-ticket" "catch-ticket" ticket
        "You catch the paper ticket before the breeze can lift it again. It has a blue door drawn on one side and a crooked arrow on the other. Ivo gives a quick laugh. ‘That's the way in, or the way out. I haven't decided which.’ He keeps his gray satchel in his hand and waits to see which side you like."
        "You caught Ivo's ticket."
        :reveal #(#(ticket "pack"))
        :pattern "catch ?thing before it goes")

      (Beat "hear-game" "hear-game" ivo.id
        "‘My shop is where you buy places,’ Ivo says. ‘Not the real places. You buy a ticket and then you say where you want to go.’ He points at the blue door on the paper. ‘That could be the shop door. Or it could be the door of a boat. I want both, but I've only got one satchel.’ Em asks what a place costs. ‘One good idea,’ Ivo says."
        "Ivo explained his game."
        :after #("catch-ticket")
        :pattern "invite ?thing to explain the game")

      (Beat "welcome-customer" "welcome-customer" em.id
        "Em bends close to the ticket in your hand. ‘I'd like a place where I can sit and listen to rain,’ they say. Ivo considers this very carefully, then points at the stand. ‘You can sit there in the game. But the stand has to be the shop first.’ Em smiles. ‘Then we'd better find out if your shop can stand up.’"
        "Em asked for a place in Ivo's game."
        :after #("hear-game")
        :pattern "welcome ?thing as a customer")

      (Beat "test-slope" "test-slope" ivo.id
        "Ivo sets his satchel on the sloping card, sure that it will make a fine shop roof. For a moment the gray cloth stays still. Then the bag slides down the card and lands on the clear patch with a soft thump. ‘Oh!’ he says. ‘I thought the round edge would hold it.’ Em turns the card over, looking at its smooth face."
        "Ivo tried the slope; his satchel slid onto the patch."
        :after #("welcome-customer")
        :reveal #(#(satchel.id patch))
        :pattern "test the slope with ?thing")

      (Beat "rescue-satchel" "rescue-satchel" ivo.id
        "Ivo picks his satchel up from the patch and brushes the cloth with his palm. He turns the round edge toward you. ‘It wasn't a good foot for a shop,’ he says. ‘I still like the card as a roof, but I won't put the whole bag on it again.’ Em steadies the little stand with one finger. Its top is flat."
        "Ivo picked up his satchel after the slide."
        :after #("test-slope")
        :reveal #(#(satchel.id ivo.id))
        :pattern "help ?thing recover his satchel")

      (Beat "offer-choice" "offer-choice" ivo.id
        "Ivo looks from the flat stand to Em. ‘You can decide,’ he tells you. ‘The satchel can be the shop on the stand, and the ticket can go inside. Or Em can take the satchel on a journey, and the ticket can wait at the stop.’ He holds the bag against his side. Neither plan has happened yet, and he waits for your answer."
        "Ivo offered you two plans."
        :after #("rescue-satchel")
        :pattern "hear the two plans from ?thing")

      (Beat "choose-shop" "choose-shop" ivo.id
        "‘A shop, please,’ you say. Ivo's face lights up. ‘Then I can be the keeper of the shop. You can put the ticket through the door when I've made one.’ He points to the flat top of the stand, not the sloping card. Em offers to be the first customer. Ivo is still holding his satchel while he works out where to set it."
        "You chose the satchel shop."
        :after #("offer-choice")
        :group "satchel-plan"
        :pattern "make the satchel the shop with ?thing")

      (Beat "set-shop" "set-shop" ivo.id
        "Ivo places his satchel on the flat stand, with the opening facing you. He takes his hand away slowly. This time it stays where he put it. ‘There's the shop,’ he says. He points to the partly open top. ‘That's the door. A customer can send a ticket in that way.’ Em leans down to see without moving the stand."
        "Ivo placed his satchel on the stand."
        :after #("choose-shop")
        :reveal #(#(satchel.id stand))
        :pattern "set up the shop with ?thing")

      (Beat "ticket-in-shop" "ticket-in-shop" ivo.id
        "You slide the ticket through the partly open top of the satchel. Ivo peers in after it. ‘The blue door is inside the shop now,’ he says. ‘That means it can be a door to anywhere.’ Em asks for their place with rain again. Ivo puts a hand to his ear as though listening for rain, then taps a quiet rhythm on the stand."
        "You put the ticket in Ivo's satchel."
        :after #("set-shop")
        :carry #(ticket)
        :reveal #(#(ticket satchel.id))
        :pattern "send the ticket into the shop with ?thing")

      (Beat "shop-sale" "shop-sale" em.id
        "Em holds out an empty hand. ‘I've got my good idea,’ they say. ‘The rain can sound like fingers on a roof, but nobody gets wet.’ Ivo accepts the idea with a nod and a straight face. He taps the stand again, softer this time. Em shuts their eyes for one short moment, then opens them. ‘That's just the place I wanted.’"
        "Em bought an imagined place with rain."
        :after #("ticket-in-shop")
        :pattern "trade a rainy place with ?thing")

      (Beat "shop-end" "shop-end" ivo.id
        "Ivo gives you a little bow. ‘You're my door keeper. The next customer can tell us where to go.’ He leaves his satchel on the stand, with the ticket inside. Em makes one last rain sound with their fingertips and steps back from the shop. Ivo has room to welcome someone else, though he hasn't decided who that will be."
        "The satchel shop is open."
        :after #("shop-sale")
        :pattern "open the little shop with ?thing")

      (Beat "choose-journey" "choose-journey" ivo.id
        "‘A journey,’ you say. Ivo swings the satchel gently by its handle. ‘Then Em can take the bag, and the stand can be the stop. I'll be the person who calls out where it goes.’ Em gives a small bow as if ready to board a boat. Ivo is still holding his satchel; he hasn't passed it over yet."
        "You chose the satchel journey."
        :after #("offer-choice")
        :group "satchel-plan"
        :pattern "send the satchel on a journey with ?thing")

      (Beat "lend-satchel" "lend-satchel" ivo.id
        "Ivo offers the handle to Em. ‘You can carry it for this journey,’ he says. Em takes his satchel and holds it beside them. ‘Is there room for a place with rain in here?’ they ask. ‘There's room for three,’ Ivo says, ‘but you have to tell me when we get to the right one.’ The little stand waits beside the path."
        "Ivo lent his satchel to Em for the game."
        :after #("choose-journey")
        :reveal #(#(satchel.id em.id))
        :pattern "lend the journey bag through ?thing")

      (Beat "ticket-at-stop" "ticket-at-stop" ivo.id
        "You set the ticket on the flat stand, blue door facing up. Ivo looks at it and calls, ‘Next stop, the blue door!’ Em shifts their feet as if the paving has become the floor of a boat. ‘I hope this boat has a roof,’ they say. ‘It does when it rains,’ Ivo answers, and makes a roof with his hands."
        "You placed the ticket at the imagined stop."
        :after #("lend-satchel")
        :carry #(ticket)
        :reveal #(#(ticket stand))
        :pattern "place the ticket at the stop with ?thing")

      (Beat "journey-stop" "journey-stop" em.id
        "Em rocks once on their heels, still holding the satchel. ‘I can hear rain on the roof,’ they say. Ivo taps his fingers together, then changes the sound to a gentle patter. Em points to the ticket on the stand. ‘This is my stop.’ Ivo calls out the name again, louder, and Em gives the imagined boat a careful little bow."
        "Em reached the imagined stop with rain."
        :after #("ticket-at-stop")
        :pattern "arrive at the rainy stop with ?thing")

      (Beat "journey-end" "journey-end" ivo.id
        "‘The boat can wait here for its next trip,’ Ivo says. He asks Em to keep holding his satchel for the moment. The ticket stays on the stand, ready for another passenger to read. Em looks at the blue door and asks whether the boat can go uphill next time. Ivo thinks for a beat. ‘Only if it has wheels.’"
        "The imagined journey has reached its stop."
        :after #("journey-stop")
        :pattern "finish the boat journey with ?thing")

      (Beat "ticket-tale" "ticket-tale" ivo.id
        "Ivo tells you how he drew the ticket. ‘The door came first. I wanted it to be very straight, but the paper kept moving.’ He traces the shape in the air instead of reaching for the ticket. ‘Then I made the arrow point both ways in my head. That part doesn't show, so you have to tell people.’ He grins at his own rule."
        "Ivo explained the drawing on his ticket."
        :after #("hear-game")
        :pattern "ask ?thing about the blue door")

      (Beat "rain-idea" "rain-idea" em.id
        "‘A place with rain doesn't have to make you feel bad,’ Em says. ‘I like the sound when I'm under a roof and there's time to listen.’ They tap two fingers against their sleeve, then stop and listen to the real street. A few steps sound on the paving. ‘That could be part of it too,’ they say, and let Ivo decide what the steps mean."
        "Em described their imagined place with rain."
        :after #("welcome-customer")
        :pattern "ask ?thing about the rain")

      (Beat "flat-idea" "flat-idea" ivo.id
        "Ivo holds his hands flat, then tilts one. ‘I thought the bag would stay on the card because I wanted it to,’ he says. ‘That wasn't enough.’ He makes one hand slide off the other and catches it with a laugh. ‘The flat stand is better for a shop. For a boat, a little rocking is good, but I can do that myself.’"
        "Ivo described what the slide taught him."
        :after #("rescue-satchel")
        :pattern "ask ?thing about the sliding bag")

      (Beat "ribbon-sign" "ribbon-sign" ivo.id
        "You pick up the loose ribbon from the patch and tie it around one leg of the stand. Ivo pulls one end straight while you hold the other. ‘That's the flag,’ he says. ‘It can mean the shop is open, or that the boat has a stop here.’ The ribbon hangs down beside the stand and moves a little in the breeze."
        "You tied the ribbon to the stand."
        :after #("offer-choice")
        :reveal #(#(ribbon stand))
        :pattern "tie the flag with ?thing")

      (Beat "make-sun" "make-sun" em.id
        "Em takes a small yellow card from their pocket and folds it into a simple sun. You hold the corners while they press the middle flat, then they set it on the stand. ‘Even a place with rain can have a sun waiting behind it,’ they say. Ivo turns his face up to the real sky. ‘That one doesn't fit in the shop,’ he says."
        "Em made a paper sun for the stand."
        :after #("welcome-customer")
        :reveal #(#(sun stand))
        :pattern "fold a paper sun with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ivo.id street.id em.id street.id}
    :props {satchel.id ivo.id
            patch street.id
            stand street.id
            slope street.id
            ticket patch
            ribbon patch
            sun None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of paving beside the path.")
      stand (Entity "feature" "the little stand" #("stand")
              "A low stand with a flat top and room for a small bag.")
      slope (Entity "feature" "the sloping card" #("card" "slope")
              "A smooth card propped at an angle beside the stand.")
      ticket (Entity "item" "the paper ticket" #("ticket")
              "A paper ticket with a blue door on one side and an arrow on the other.")
      ribbon (Entity "feature" "the loose ribbon" #("ribbon" "flag")
              "A narrow ribbon, light enough to move in a breeze.")
      sun (Entity "feature" "the paper sun" #("sun")
              "A little sun folded from yellow card.")}
    :details {street.id "The paving bends past the Daw home. A little stand and a sloping card are beside the public path."
              home.id "The Daw home stands beside Church Spinney."
              ivo.id "Ivo has a quick smile and a bright voice."
              em.id "Em watches Ivo's game with a quick smile."
              satchel.id "Ivo's small gray cloth satchel has a firm handle, a round edge and a partly covered opening."}
    :aliases {ivo.id #("ivo") em.id #("em") satchel.id #("satchel")}
    :fixtures [satchel.id patch stand slope ribbon sun]
    :open-holders {patch "on" stand "on" satchel.id "in"}
    :answers {"where is ivos satchel" satchel-place
              "where is the ticket" ticket-place
              "what happened to the ticket" ticket-story
              "what did ivo choose" game-choice
              "what happened on the slope" slope-story
              "where is the paper sun" sun-place}
    :village v))

(setv common #("catch the paper ticket before it goes"
               "invite ivo to explain the game"
               "welcome em as a customer"
               "test the slope with ivo"
               "help ivo recover his satchel"
               "hear the two plans from ivo"))

(setv shop-route #("make the satchel the shop with ivo"
                   "set up the shop with ivo"
                   "send the ticket into the shop with ivo"
                   "trade a rainy place with em"
                   "open the little shop with ivo"))

(setv journey-route #("send the satchel on a journey with ivo"
                      "lend the journey bag through ivo"
                      "place the ticket at the stop with ivo"
                      "arrive at the rainy stop with em"
                      "finish the boat journey with ivo"))

(setv walkthroughs
  {"shop-end" (+ common shop-route)
   "journey-end" (+ common journey-route)})

(setv optional-walkthroughs
  {"shop-end" (+ common
                  #("ask ivo about the blue door"
                    "ask em about the rain"
                    "ask ivo about the sliding bag"
                    "tie the flag with ivo"
                    "fold a paper sun with em")
                  shop-route)
   "journey-end" (+ common
                     #("ask ivo about the blue door"
                       "ask em about the rain"
                       "ask ivo about the sliding bag"
                       "tie the flag with ivo"
                       "fold a paper sun with em")
                     journey-route)})
