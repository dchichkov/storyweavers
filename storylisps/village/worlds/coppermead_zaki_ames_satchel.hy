"An afternoon game on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "zaki-ames-satchel")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      home (v.fact "coppermead-25-pond-walk")
      road (v.fact "pond-walk")
      key-box (v.fact "copper-key-box")
      crate "ames-game-crate"
      cloth "ames-game-cloth"
      ticket "ames-game-ticket")

(assert (= (satchel.one "owner") zaki.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "green")
             (= (satchel.one "kept-at") home.id)))
(assert (and (satchel.allowed? "shift" zaki.id)
             (satchel.allowed? "lend" zaki.id)))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (in safa.id (zaki.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (get key-box.fields "access") "staff")
             (= (road.attribute "access") "open")
             (in "bell-green" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("zaki-ames-satchel" "zaki-ames" "safa-ames"
                     "coppermead-25-pond-walk" "pond-walk" "copper-key-box"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn ticket-place [w]
  (at-item w ticket))

(defn game-choice [w]
  (cond
    (in "choose-sail" w.story)
      "You chose the boat game with Safa. The satchel is to be the boat."
    (in "choose-shop" w.story)
      "You chose the shop game with Safa. The satchel is to be the shop."
    (in "weigh-games" w.story)
      "Safa has offered a boat game and a shop game. You haven't chosen either one."
    True
      "Safa is making up a game, but she hasn't offered you the two parts yet."))

(defn card-trial [w]
  (cond
    (in "smooth-ticket" w.story)
      "The ticket fell when you tried to stand it. You smoothed it and set it on the crate."
    (in "stand-ticket" w.story)
      "The ticket fell onto the blue cloth when you tried to stand it."
    (in "join-game" w.story)
      "You suggested standing the ticket. Safa doesn't think it will stay up; you haven't tried it yet."
    True
      "The ticket is a flat piece of card. You haven't tried to stand it."))

(defn satchel-plan [w]
  (cond
    (in "bring-satchel" w.story)
      "Zaki brought his satchel outside. He agreed to move it for the game, but he hasn't lent it to you."
    (in "hear-journey" w.story)
      "Safa wants to ask Zaki whether his satchel can be part of the game. He hasn't agreed yet."
    True
      "Zaki's satchel belongs to him. He hasn't been asked to bring it into this game."))

(defn ticket-role [w]
  (cond
    (in "load-ticket" w.story)
      "You loaded the ticket into the satchel as a passenger for the boat game."
    (in "display-ticket" w.story)
      "You placed the ticket on the blue cloth as the shop's sign."
    (in "choose-sail" w.story)
      "The ticket is to be a passenger, but you haven't loaded it."
    (in "choose-shop" w.story)
      "The ticket is to be a sign, but you haven't placed it for the shop."
    True
      "The ticket has no chosen part in either game yet."))

(setv story-type
  (connected-story
    "Safa and the Ticket That Wouldn't Stand"
    road.id
    "A small card sails off Safa's hand and lands flat on a wooden crate. ‘It was flying,’ she says, and she means it. A blue cloth lies beside the crate on the pavement, and Zaki is watching with a smile. Safa wants you to help make a game before the card has to fly again. The house and the key box stand farther along Pond Walk."
    "Help Safa make a game, then choose what the ticket and Zaki's satchel will become."
    {"sail-end" #("ticket-voyage" "The ticket has sailed in the satchel, with the blue cloth beneath the boat.")
     "shop-end" #("cloth-shop" "The satchel is the shop on the crate, with the ticket displayed on the blue cloth.")}
    #(
      (Beat "join-game" "join-game" safa.id
        "Safa points at the card. ‘It needs a job. You can be the one who gives it a job.’ You suggest standing it on its edge so everyone can see it. She puts a hand on each hip. ‘That won't stay up. It's too thin.’ Zaki grins but doesn't settle the question. The card is still flat on the crate, waiting for your trial."
        "You suggested standing the ticket; Safa didn't agree."
        :pattern "join the game with ?thing")

      (Beat "stand-ticket" "stand-ticket" safa.id
        "You balance the card on its narrow edge. For a moment Safa's eyes grow round. Then a breath of air tips it, and it falls onto the blue cloth with a soft thump. ‘I told you,’ she says, and then laughs at the sound. Zaki crouches to see where it landed. The card is flat again, not standing as you had hoped."
        "The attempt failed and the ticket fell onto the cloth."
        :after #("join-game")
        :reveal #(#(ticket cloth))
        :pattern "stand the ticket with ?thing")

      (Beat "smooth-ticket" "smooth-ticket" safa.id
        "You lift one corner of the card and smooth it with your palm. There is a small bend but no tear. Safa holds the crate steady while you lay the ticket flat on top. ‘Now it can see the sky,’ she says. Zaki asks if that is necessary for a ticket. ‘Only for this one,’ Safa answers, and gives the card a little wave."
        "You smoothed the fallen ticket and placed it on the crate."
        :after #("stand-ticket")
        :reveal #(#(ticket crate))
        :pattern "smooth the ticket with ?thing")

      (Beat "hear-journey" "hear-journey" safa.id
        "‘It's a ticket for a journey,’ Safa says. She traces a wide curve in the air, from the crate to the blue cloth. ‘Or it could be a sign at a shop. A shop can be on a journey too.’ She looks toward Zaki. His green satchel would make a good boat, she thinks, or a shop with a roof that opens."
        "Safa imagined a journey and a shop for the ticket."
        :after #("smooth-ticket")
        :pattern "hear the journey from ?thing")

      (Beat "bring-satchel" "bring-satchel" zaki.id
        "Zaki listens to Safa's idea and goes into his home for his satchel. When he returns, he holds the small green cloth bag by its firm grip. ‘I'll move it where we need it,’ he says. ‘I haven't lent it away.’ Safa reaches toward it, then stops and asks whether the boat can have a door. ‘It can open,’ Zaki says."
        "Zaki brought his satchel outside and kept hold of it."
        :after #("hear-journey")
        :reveal #(#(satchel.id zaki.id))
        :pattern "request the satchel from ?thing")

      (Beat "weigh-games" "weigh-games" zaki.id
        "Zaki holds the satchel while Safa points out two possible games. On the blue cloth, it could be a boat carrying the ticket. On the crate, it could be a shop, with the ticket on the cloth as a sign. ‘You decide which game we play now,’ Safa tells you. Zaki nods. Neither the satchel nor the ticket moves while you consider."
        "Safa offered two games and gave you the choice."
        :after #("bring-satchel")
        :pattern "weigh the two games with ?thing")

      (Beat "choose-sail" "choose-sail" safa.id
        "You choose the boat game. Safa gives a long, low boat sound and points to the blue cloth. ‘That's the water. The ticket wants to get across without getting wet.’ Zaki looks surprised at the dry pavement but keeps the satchel in his hand. Safa asks him to wait for the signal from the captain. Nothing has been loaded or launched yet."
        "You chose the boat game; the objects have not moved."
        :after #("weigh-games")
        :group "game-choice"
        :pattern "choose the sailing game with ?thing")

      (Beat "launch-boat" "launch-boat" zaki.id
        "At your signal, Zaki lowers his satchel onto the blue cloth and opens it. The green sides settle into a round shape. Safa crouches beside it. ‘A very small boat,’ she says, ‘but it has room for one ticket.’ Zaki keeps a hand near the grip while she looks inside. The ticket is still on the crate; the boat has no passenger yet."
        "Zaki placed and opened the satchel on the cloth."
        :after #("choose-sail")
        :reveal #(#(satchel.id cloth))
        :pattern "launch the satchel with ?thing")

      (Beat "load-ticket" "load-ticket" safa.id
        "You lift the ticket from the crate and set it inside the open satchel. Safa leans close enough to look in. ‘Ticket, are you ready?’ she asks. She waits a full moment, then answers in a tiny voice, ‘Yes, captain.’ Zaki holds the bag steady by its grip while you finish. The crate is clear, and the ticket is visible inside the boat."
        "You moved the ticket from the crate into the satchel."
        :after #("launch-boat")
        :reveal #(#(ticket satchel.id))
        :pattern "load the ticket with ?thing")

      (Beat "sail-crossing" "sail-crossing" safa.id
        "Safa puts two fingers beside the cloth and walks them slowly along its edge. ‘The water is too deep for me,’ she says. ‘You'll have to call the way.’ You call left, then right. Her fingers make a crooked course while Zaki gives the open satchel a gentle push without taking it off the cloth. The ticket stays inside through the crossing."
        "You guided Safa's pretend crossing with the ticket aboard."
        :after #("load-ticket")
        :pattern "guide the crossing with ?thing")

      (Beat "sail-end" "sail-end" zaki.id
        "‘Land!’ Safa calls, though the boat has never left the blue cloth. Zaki rests its grip against the side so everyone can see the ticket inside. Safa gives you a slow nod. ‘You knew the way, captain.’ Then she breaks into a smile and asks the ticket whether it enjoyed the trip. Zaki answers for it: ‘Very much. No water at all.’"
        "The boat rests on the cloth with the ticket inside."
        :after #("sail-crossing")
        :pattern "welcome the boat with ?thing")

      (Beat "choose-shop" "choose-shop" safa.id
        "You choose the shop game. Safa holds out an empty hand. ‘One ticket, please. I have exactly one pretend coin.’ She waits while Zaki considers the crate. He still has the satchel, and the ticket is still lying flat. ‘A shop needs a sign,’ she adds, pointing to the blue cloth. She has not placed it there; the choice is only a beginning."
        "You chose the shop game; the objects have not moved."
        :after #("weigh-games")
        :group "game-choice"
        :pattern "choose the shop game with ?thing")

      (Beat "raise-shop" "raise-shop" zaki.id
        "Zaki lifts his satchel onto the crate beside the ticket and opens it. ‘Here's the shop,’ he says, turning the opening toward Safa. The green cloth makes a soft roof, though it won't stand tall by itself. Safa peers in. ‘It has nothing to sell yet.’ Zaki points at her empty hand. ‘You have a coin. We can start with that.’"
        "Zaki placed and opened his satchel on the crate."
        :after #("choose-shop")
        :reveal #(#(satchel.id crate))
        :pattern "raise the shop with ?thing")

      (Beat "display-ticket" "display-ticket" safa.id
        "You pick up the ticket from beside the satchel and lay it flat on the blue cloth. ‘A sign for the shop,’ you say. Safa steps back to read the blank card, moving her lips very slowly. ‘It says tickets for sale,’ she says. Zaki looks from the card to the open bag. ‘Then this shop has a good sign,’ he says."
        "You moved the ticket onto the cloth as a shop sign."
        :after #("raise-shop")
        :reveal #(#(ticket cloth))
        :pattern "display the ticket with ?thing")

      (Beat "serve-customer" "serve-customer" safa.id
        "Safa approaches the crate again, walking with very proud, slow steps. ‘I'd like a ticket to the sea,’ she says. You offer her an imaginary one from the open shop. She gives you the pretend coin and holds the pretend ticket high. ‘Does it go all the way?’ Zaki asks. ‘Only if the person running the shop says so,’ she replies, looking at you."
        "You served Safa an imaginary ticket while the sign stayed outside."
        :after #("display-ticket")
        :pattern "serve the customer with ?thing")

      (Beat "shop-end" "shop-end" zaki.id
        "You tell Safa that her ticket goes all the way to the sea. She puts it carefully in an imaginary pocket and steps over the edge of the blue cloth. Zaki makes the sound of a shop bell with his tongue. The real ticket remains flat on the cloth, and his open satchel stays on the crate. ‘I'll come back tomorrow,’ Safa promises."
        "The shop remains on the crate and its sign on the cloth."
        :after #("serve-customer")
        :pattern "close the sale with ?thing")

      (Beat "wind-talk" "wind-talk" safa.id
        "Safa holds up one finger to feel the air. ‘I thought the card would fall because it was thin,’ she says. ‘I didn't know the wind would help it.’ She points out how the blue cloth lies flat while its loose corner lifts. ‘Maybe the ticket could fly on purpose next time. But then we'd have to find where it went.’"
        "Safa explained what she noticed about the fallen ticket."
        :after #("stand-ticket")
        :pattern "ask ?thing about the wind")

      (Beat "cloth-talk" "cloth-talk" zaki.id
        "Zaki rubs a finger and thumb together. ‘The satchel is cloth, not wood,’ he says. ‘It can be a boat in a game, but I wouldn't put it on real water.’ Safa says her boat can sail on blue cloth instead. ‘That's a sea I can manage,’ he answers. He asks you what sound a cloth sea makes, and listens to your answer."
        "Zaki described his cloth satchel and joined the imagined sea."
        :after #("bring-satchel")
        :pattern "ask ?thing about the cloth")

      (Beat "crate-tap" "crate-tap" safa.id
        "You tap the side of the wooden crate. It gives a hollow little knock. Safa taps twice in reply, then three times. ‘That's the bell for the boat,’ she says. A moment later she changes her mind. ‘No, it can be the shop bell too. The customer has to knock if the person running the shop is asleep.’ Zaki closes his eyes and breathes loudly once as if asleep."
        "You and Safa gave the crate a sound for either game."
        :after #("join-game")
        :pattern "tap the crate with ?thing")

      (Beat "customer-talk" "customer-talk" zaki.id
        "‘I work at a cafe,’ Zaki says, ‘and customers don't always know what they want when they come in.’ He gives you a warm smile. ‘In this shop, perhaps a customer could ask for a ticket to somewhere that doesn't have a name yet.’ Safa likes that. ‘Then the person running the shop has to make one up before the customer can go.’"
        "Zaki offered an idea for an imaginary customer."
        :after #("weigh-games")
        :pattern "ask ?thing about a customer")

      (Beat "shore-talk" "shore-talk" safa.id
        "Safa draws a line in the air over the pavement. ‘This side is the shore with the shop. The other side is the shore with the sea.’ Zaki asks which shore is which. She looks at him, then at you. ‘It can change. The ticket won't mind.’ She makes a tiny wave with her hand, and her curls move as she laughs."
        "Safa described parts of the shore that can change in her game."
        :after #("hear-journey")
        :pattern "ask ?thing about the shore")
    )
    :rooms [road.id home.id key-box.id]
    :closed [home.id key-box.id]
    :cast {zaki.id road.id safa.id road.id}
    :props {satchel.id home.id
            crate road.id
            cloth road.id
            ticket crate}
    :local {crate (Entity "feature" "wooden crate" #("crate")
                    "A small wooden crate with a flat top and a hollow sound.")
            cloth (Entity "feature" "blue cloth" #("cloth")
                    "A blue cloth spread on the pavement beside the crate.")
            ticket (Entity "feature" "paper ticket" #("ticket" "card")
                     "A small, thin piece of card, blank on both sides.")}
    :fixtures [satchel.id crate cloth ticket]
    :open-holders {crate "on" cloth "on" satchel.id "in"}
    :aliases {zaki.id #("zaki")
              safa.id #("safa")
              satchel.id #("satchel")}
    :answers {"where is zakis satchel" satchel-place
              "where is the ticket" ticket-place
              "which game did we choose" game-choice
              "what happened when the ticket stood" card-trial
              "what did zaki agree" satchel-plan
              "what is the ticket for" ticket-role}
    :village v))

(setv common
  #("join the game with safa"
    "where is the ticket"
    "where is zakis satchel"
    "stand the ticket with safa"
    "where is the ticket"
    "what happened when the ticket stood"
    "smooth the ticket with safa"
    "where is the ticket"
    "hear the journey from safa"
    "where is zakis satchel"
    "request the satchel from zaki"
    "where is zakis satchel"
    "weigh the two games with zaki"))

(setv sail-route
  #("choose the sailing game with safa"
    "which game did we choose"
    "where is zakis satchel"
    "where is the ticket"
    "launch the satchel with zaki"
    "where is zakis satchel"
    "where is the ticket"
    "load the ticket with safa"
    "where is zakis satchel"
    "where is the ticket"
    "what is the ticket for"
    "guide the crossing with safa"
    "welcome the boat with zaki"))

(setv shop-route
  #("choose the shop game with safa"
    "which game did we choose"
    "where is zakis satchel"
    "where is the ticket"
    "raise the shop with zaki"
    "where is zakis satchel"
    "where is the ticket"
    "display the ticket with safa"
    "where is zakis satchel"
    "where is the ticket"
    "what is the ticket for"
    "serve the customer with safa"
    "close the sale with zaki"))

(setv extra-talk
  #("ask safa about the wind"
    "ask zaki about the cloth"
    "tap the crate with safa"
    "ask zaki about a customer"
    "ask safa about the shore"
    "what did zaki agree"))

(setv walkthroughs
  {"sail-end" (+ common sail-route)
   "shop-end" (+ common shop-route)})

(setv optional-walkthroughs
  {"sail-end" (+ common extra-talk sail-route)
   "shop-end" (+ common extra-talk shop-route)})
