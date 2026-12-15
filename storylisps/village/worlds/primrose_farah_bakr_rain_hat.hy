"Farah's hat becomes a roof or a ferry on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "farah-bakr-rain-hat")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow")
      ticket "rain-game-fare-ticket"
      patch "rain-game-paved-patch"
      tray "rain-game-ferry-tray"
      box "rain-game-shop-box")

(assert (and (= (hat.one "owner") farah.id)
             (hat.allowed? "shift" farah.id)))
(assert (= (hat.attribute "base") "nylon"))
(assert (and (in farah.id (tariq.targets "parent"))
             (= (get tariq.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("farah-bakr-rain-hat" "farah-bakr" "tariq-bakr"
                     "primrose-23-low-meadow" "low-meadow"))

(defn hat-place [w]
  (at-item w hat.id))

(defn ticket-place [w]
  (at-item w ticket))

(defn game-choice [w]
  (cond
    (in "choose-ferry" w.story)
      "You chose the ferry. Farah agreed to set her hat on the tray."
    (in "choose-shop" w.story)
      "You chose the shop. Farah agreed to set her hat on the box."
    (in "draw-route" w.story)
      "Tariq has offered a ferry and a shop. You haven't chosen either."
    True
      "Tariq hasn't explained the two games yet."))

(defn ticket-fall [w]
  (if (in "slip" w.story)
    "Tariq tried to balance the ticket on the hat. It slipped onto the paving."
    "Tariq hasn't tried to balance the ticket on the hat."))

(defn hat-agreement [w]
  (if (in "hat-plan" w.story)
    "Farah agreed to move her own hat for either game. She hasn't lent it."
    "Farah hasn't yet agreed to use her hat in the game."))

(defn ticket-work [w]
  (cond
    (in "load-ferry" w.story)
      "The ticket was placed on the ferry tray as a passenger."
    (in "stock-shop" w.story)
      "The ticket was placed on the shop box as the first thing for sale."
    (in "draw-route" w.story)
      "Tariq offered the ticket a part in either game, but it hasn't been set out for one yet."
    True
      "Tariq has made a paper ticket, but hasn't given it a part in a game yet."))

(setv story-type
  (connected-story
    "The Rain Inspector's Ferry"
    street.id
    "‘Your hat owes me six drops of rain!’ Tariq calls. He has put a paper ticket against Farah's boot and is trying not to laugh. Farah holds her tan rain hat in one hand and looks up at a perfectly dry sky. A tray and a small box stand beside them on the paving. Tariq pulls the ticket away before Farah can catch it."
    "Join Tariq's game, recover the ticket, and decide what Farah's hat will become."
    {"ferry-end" #("hat-ferry" "Farah's hat rests on the ferry tray, ready for another crossing.")
     "shop-end" #("hat-shop" "Farah's hat rests on the shop box, making a little roof.")}
    #(
      (Beat "join-joke" "join-joke" tariq.id
        "Tariq gives you a low bow. ‘I'm the rain inspector. That hat has been out without paying for its weather.’ Farah opens her free hand as if she expects a price. ‘Six drops? I only asked for a little shade.’ Tariq grins and offers you the job of deciding where the hat must go after the inspection. First, he wants to display his ticket."
        "Tariq invited you to help decide the hat's part."
        :pattern "join the inspection with ?thing")

      (Beat "slip" "slip" tariq.id
        "Tariq tries to balance the ticket on the hat while Farah holds it out. The paper slides over the smooth nylon and flutters onto the paving. ‘That's not what I meant it to do,’ he says. Farah catches the hat before he can try again. A small breeze lifts one corner of the ticket, but the paper stays on the clear patch."
        "Tariq's ticket slipped from the hat onto the patch."
        :after #("join-joke")
        :reveal #(#(ticket patch))
        :pattern "watch the inspection with ?thing")

      (Beat "notice-slip" "notice-slip" farah.id
        "Farah turns the hat in her hand. ‘The edge is round, and the paper is light. I thought it would stay too.’ Tariq bends to see where the ticket fell. ‘My fine nearly went floating without me.’ Farah laughs, but keeps her hat in her own hand. The visitor can reach the ticket without going near the road."
        "Farah noticed why the ticket slipped."
        :after #("slip")
        :pattern "discuss the slip with ?thing")

      (Beat "rescue-ticket" "rescue-ticket" ticket
        "You lift the ticket. It is a small piece of paper with six uneven drops drawn on it. Tariq leans close enough to count them and then counts once more. ‘Good. All the rain is still there.’ He asks you to keep the ticket for the moment. Farah holds her hat still, and the breeze has nothing left to catch."
        "You took the ticket for Tariq's game."
        :after #("notice-slip")
        :reveal #(#(ticket "pack"))
        :pattern "rescue ?thing")

      (Beat "draw-route" "draw-route" tariq.id
        "Tariq points along an imaginary river between the tray and the box. ‘We could make a ferry. The ticket would be its passenger.’ Then he turns the other way. ‘Or the box could be a shop, and the ticket could be the first thing for sale.’ Farah likes the shop voice he gives her. Tariq likes the sound of the crossing. He leaves the choice to you."
        "Tariq offered a ferry or a shop."
        :after #("rescue-ticket")
        :pattern "trace the game with ?thing")

      (Beat "hat-plan" "hat-plan" farah.id
        "Farah holds up the hat. Its tan nylon has a gray trim and a round edge. ‘It's mine, and I'll set it where it needs to go,’ she says. ‘I can make it a boat on the tray, or a roof on the box. You can choose.’ Tariq is ready with a sound for either place. The hat remains in Farah's hand."
        "Farah agreed to position her own hat for the chosen game."
        :after #("draw-route")
        :pattern "settle the hat plan with ?thing")

      (Beat "choose-ferry" "choose-ferry" tariq.id
        "You choose the ferry. Tariq gives a soft, long ‘Toot!’ and points to the tray. ‘The passenger can cross without getting a single drop wet.’ Farah smiles at his sound and looks at the tray. She has not set the hat down yet. Tariq asks you to bring the ticket aboard once she has made the boat."
        "You chose the ferry; the hat has not moved."
        :after #("hat-plan") :group "rain-game-choice"
        :pattern "choose the ferry with ?thing")

      (Beat "launch-ferry" "launch-ferry" farah.id
        "Farah lowers her hat onto the ferry tray, open side up. The gray trim makes a little edge around the tan nylon. Tariq crouches beside the tray and gives a much quieter toot. ‘The river is very shallow today,’ he says. The tray stays on the paving; it is the hat, not the tray, that Farah has moved."
        "Farah placed her hat on the ferry tray."
        :after #("choose-ferry")
        :reveal #(#(hat.id tray))
        :pattern "ask ?thing to launch the ferry")

      (Beat "load-ferry" "load-ferry" ticket
        "You slide the ticket onto the tray beside the hat. Tariq watches its corner settle. ‘One passenger, six drops, no boots,’ he says, in a voice too low to be a very good call. Farah answers with a bright little bell sound. The paper does not need to balance on the curved hat this time; it has a flat place beside the boat."
        "You placed the ticket on the ferry tray."
        :after #("launch-ferry") :carry #(ticket)
        :reveal #(#(ticket tray))
        :pattern "slide ?thing aboard")

      (Beat "ferry-sound" "ferry-sound" tariq.id
        "Tariq makes the ferry sound again, then stops halfway through. ‘Would a ferry call twice if it couldn't see the other side?’ Farah says she'd ring a bell as well. He tries both sounds together and gets a laugh out of her. They can see the whole imaginary river from here, but Tariq decides a little low cloud is better for the game."
        "Tariq gave the ferry a sound for imaginary low cloud."
        :after #("load-ferry")
        :pattern "sound the crossing with ?thing")

      (Beat "ferry-end" "ferry-end" tariq.id
        "You call the far side of the river, and Tariq answers, ‘Land ahead!’ He makes his last toot so softly that Farah has to lean toward him. ‘That's a very careful ferry,’ she says. Her hat stays open side up on the tray. Tariq looks at the space between tray and box and starts to imagine a longer river."
        "The ferry game ended with the hat on the tray."
        :after #("ferry-sound")
        :pattern "finish the crossing with ?thing")

      (Beat "choose-shop" "choose-shop" tariq.id
        "You choose the shop. Tariq stands a little more upright. ‘Welcome! We sell weather, but only the kind you can draw.’ Farah asks whether the shop has a roof. He points to her hat and then to the box, without touching either. Farah is still holding the hat. You can help arrange the first thing for sale after she makes the roof."
        "You chose the shop; the hat has not moved."
        :after #("hat-plan") :group "rain-game-choice"
        :pattern "choose the shop with ?thing")

      (Beat "raise-roof" "raise-roof" farah.id
        "Farah sets her hat on top of the shop box, with its round edge over the side. ‘A small roof for a small shop,’ she says. Tariq peers beneath the edge as if he is looking through a window. ‘I can just see the shop owner.’ The box stays where it was on the paving; Farah has moved only her hat."
        "Farah placed her hat on the shop box."
        :after #("choose-shop")
        :reveal #(#(hat.id box))
        :pattern "ask ?thing to raise the shop roof")

      (Beat "stock-shop" "stock-shop" ticket
        "You place the ticket on the box beside the hat. Tariq reads the six drawn drops as if each one has a different price. ‘This drop is for a garden. This one is for a very small puddle.’ Farah asks for the puddle. ‘Sorry,’ he says, ‘a duck has just bought that one.’ She gives him a surprised look."
        "You placed the ticket on the shop box."
        :after #("raise-roof") :carry #(ticket)
        :reveal #(#(ticket box))
        :pattern "display ?thing for sale")

      (Beat "shop-voice" "shop-voice" farah.id
        "Farah tries her own shop voice. ‘Have you got a dry afternoon in stock?’ Tariq considers this for a long time. ‘Only if you bring your own sky.’ She laughs and asks whether the duck bought that too. He says the duck is still choosing. For a moment neither can say anything else without starting to laugh again."
        "Farah and Tariq gave the imaginary shop its first customer."
        :after #("stock-shop")
        :pattern "try the shop voice with ?thing")

      (Beat "shop-end" "shop-end" tariq.id
        "Tariq gives you a little bow from behind the box. ‘Thank you for shopping. Please come back when it rains on paper.’ Farah tells him that his duck knows how to get a good price. Her hat remains on the box as the shop roof. Tariq looks at the tray and wonders aloud whether a second shop might sell boats."
        "The shop game ended with the hat on the box."
        :after #("shop-voice")
        :pattern "close the game with ?thing")

      (Beat "inspector-voice" "inspector-voice" tariq.id
        "Tariq tells you the rain inspector has a very important voice. He demonstrates it: ‘Oh. Drops must be counted one at a time.’ The last word comes out as a laugh. Farah says a real inspector would need a much bigger hat. Tariq looks at her and says the inspector is not allowed to wear the evidence."
        "Tariq demonstrated his inspector voice."
        :after #("join-joke")
        :pattern "hear the inspector from ?thing")

      (Beat "paper-story" "paper-story" tariq.id
        "‘I thought the paper would stay there,’ Tariq says of his first try. He holds his hands apart to show how he expected it to balance. ‘Then it went over the edge before I could count to two.’ Farah says she was surprised as well. Tariq likes that answer better than being told he should have known what would happen."
        "Tariq described his mistaken attempt."
        :after #("slip")
        :pattern "ask ?thing about the slipping paper")

      (Beat "real-shop" "real-shop" farah.id
        "Farah says she works at the milk kiosk on Rose Bend. ‘A shop needs more than a good voice,’ she says, then gives Tariq a look. He answers, ‘Our shop offers rain on paper. We don't need milk.’ She agrees that his shop has its own ideas. She seems pleased by the difference rather than ready to correct him."
        "Farah compared her work with Tariq's imagined shop."
        :after #("join-joke")
        :pattern "ask ?thing about her work")

      (Beat "river-story" "river-story" tariq.id
        "Tariq says his river has no name yet. ‘If we call it Low Meadow, people might think it's the street. If we call it the Six Drops, they'll know exactly how much water there is.’ Farah suggests a river can have more than six drops. ‘Not this one,’ he says. ‘The inspector counted every one.’"
        "Tariq imagined a river named for the drawn drops."
        :after #("draw-route")
        :pattern "ask ?thing about the river")

      (Beat "hat-story" "hat-story" farah.id
        "Farah says the hat is light enough to carry when the sky can't make up its mind. ‘I like the gray edge,’ she adds. Tariq says that edge would make a fine line for a boat or a shop roof. Farah tells him he can give it either name in the game, though it is still her rain hat."
        "Farah described what she likes about her hat."
        :after #("hat-plan")
        :pattern "ask ?thing about the gray edge")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {farah.id street.id tariq.id street.id}
    :props {hat.id farah.id
            ticket tariq.id
            patch street.id
            tray street.id
            box street.id}
    :local {ticket (Entity "item" "fare ticket" #("ticket")
                     "A small paper ticket with six drawn drops.")
            patch (Entity "feature" "paved patch" #("patch")
                    "A clear patch of paving beside the tray and box.")
            tray (Entity "feature" "ferry tray" #("tray")
                   "A shallow tray with a flat space beside the paving.")
            box (Entity "feature" "shop box" #("box")
                  "A small box with a flat top.")}
    :fixtures [hat.id patch tray box]
    :open-holders {patch "on" tray "on" box "on"}
    :aliases {farah.id #("farah") tariq.id #("tariq") hat.id #("rain hat" "hat")}
    :answers {"where is farahs rain hat" hat-place
              "where is the fare ticket" ticket-place
              "which game did we choose" game-choice
              "what happened to the ticket" ticket-fall
              "what did farah agree" hat-agreement
              "what is the ticket for" ticket-work}
    :village v))

(setv common
  #("join the inspection with tariq"
    "where is farahs rain hat"
    "where is the fare ticket"
    "watch the inspection with tariq"
    "where is farahs rain hat"
    "where is the fare ticket"
    "discuss the slip with farah"
    "where is farahs rain hat"
    "where is the fare ticket"
    "rescue fare ticket"
    "where is farahs rain hat"
    "where is the fare ticket"
    "trace the game with tariq"
    "settle the hat plan with farah"
    "where is farahs rain hat"
    "where is the fare ticket"))

(setv ferry-route
  #("choose the ferry with tariq"
    "where is farahs rain hat"
    "where is the fare ticket"
    "ask farah to launch the ferry"
    "where is farahs rain hat"
    "where is the fare ticket"
    "slide fare ticket aboard"
    "where is farahs rain hat"
    "where is the fare ticket"
    "sound the crossing with tariq"
    "finish the crossing with tariq"))

(setv shop-route
  #("choose the shop with tariq"
    "where is farahs rain hat"
    "where is the fare ticket"
    "ask farah to raise the shop roof"
    "where is farahs rain hat"
    "where is the fare ticket"
    "display fare ticket for sale"
    "where is farahs rain hat"
    "where is the fare ticket"
    "try the shop voice with farah"
    "close the game with tariq"))

(setv extra
  #("hear the inspector from tariq"
    "ask tariq about the slipping paper"
    "ask farah about her work"
    "ask tariq about the river"
    "ask farah about the gray edge"
    "what happened to the ticket"
    "what did farah agree"
    "what is the ticket for"))

(setv walkthroughs
  {"ferry-end" (+ common ferry-route)
   "shop-end" (+ common shop-route)})

(setv optional-walkthroughs
  {"ferry-end" (+ common extra ferry-route)
   "shop-end" (+ common extra shop-route)})
