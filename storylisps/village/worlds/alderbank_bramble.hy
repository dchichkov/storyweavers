"A paper ticket takes two very different trips."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bramble (v.fact "bramble")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      mei (v.fact "mei-vale")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      road (v.fact "alder-close"))

(assert (= (bramble.one "owner") nora.id))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")
             (= (get mei.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("bramble" "nora-vale" "kit-vale" "mei-vale"
                     "four-wren-lane" "wren-lane" "alder-close")
      basin "bramble-shop-basin"
      tray "bramble-shop-tray"
      boat "bramble-shop-boat"
      ticket "bramble-shop-ticket"
      cloth "bramble-shop-cloth"
      card "bramble-shop-card"
      flag "bramble-shop-flag")

(defn ticket-place [w] (at-item w ticket))
(defn boat-place [w] (at-item w boat))

(defn shop-plan [w]
  (cond
    (in "float-choice" w.story)
    "You chose the floating shop. That choice alone did not move the ticket or the boat."
    (in "dry-choice" w.story)
    "You chose the dry shop. That choice alone did not move the ticket or the boat."
    (in "compare-plans" w.story)
    "Kit has offered you the choice: send the ticket on the boat, or keep it dry and try to read it."
    True "Kit has not yet offered you a choice of shops."))

(defn ink-state [w]
  (cond
    (in "blot-ticket" w.story)
    "Mei can read Wren Lane on the smudged ticket. The rest of the blue writing is still a blur."
    (in "test-ticket" w.story)
    "Kit rubbed the wet writing. Mei saw the blue ink spread; she has not read the route."
    True "The writing fell in the water before Mei could read it."))

(defn dog-state [w]
  (if (in "watch-bramble" w.story)
    "Nora agreed to keep Bramble beside her while the shop is open. She holds his red lead."
    "Bramble is beside Nora, who holds his red lead. She has not yet been asked to watch the shop."))

(defn card-state [w]
  (cond
    (in "set-card" w.story) "Mei's new route card is on the paper boat."
    (in "copy-route" w.story) "Mei's new route card is on the tray."
    True "Mei has not made a new route card."))

(setv story-type
  (connected-story
    "Bramble and the Ticket Shop"
    street.id
    "A paper ticket flies past Bramble's nose and lands in a blue basin of water on Wren Lane. Kit gives a small sound. His paper boat is on the paving, ready for the journey shop he has made up. Mei reaches toward the basin, then stops. Beside them Nora holds Bramble's red lead; the little dog watches the water. Kit looks at you. ‘You were going to be my first customer.’"
    "Help Kit decide what kind of journey his wet ticket can have."
    {"float-end" #("floating-ticket" "The ticket has a place on Kit's floating boat.")
     "dry-end" #("readable-ticket" "The ticket stays on the tray, and Mei's route card is on the dry boat.")}
    #((Beat "hear-call" "hear-call" kit.id
       "Kit lifts his hands as if he is still behind a counter. ‘Journey tickets for sale! One ticket each, and you get to choose where it goes.’ His quiet voice rises on the last word. Then he sees the ticket in the basin again. ‘Oh. I wanted you to have the first one.’ Bramble gives the basin a long look, but stays beside Nora."
       "Kit invited the visitor to play customer."
       :pattern "hear the shop call from ?thing")
      (Beat "test-ticket" "test-ticket" kit.id
       "Kit crouches and touches a corner of the ticket. ‘I can rub the water off,’ he says. His thumb moves across a blue word. The ink spreads at once, and he pulls his hand back. Mei leans close. ‘That was the writing, not just water.’ Kit's face falls. He looks at you instead of rubbing again. The ticket still floats in the basin."
       "Kit rubbed the wet writing and saw the ink spread."
       :after #("hear-call")
       :pattern "test the wet writing with ?thing")
      (Beat "lift-ticket" "lift-ticket" kit.id
       "At Kit's nod, you slide your fingers under the ticket and lift it from the basin. It bends in the middle, so you support both ends and lay it flat on the tray beside the water. A bead of water runs onto the tray. Kit lets out his breath. ‘It's out,’ he says. ‘But I don't know what it says anymore.’"
       "The visitor lifted the ticket from the basin onto the tray."
       :after #("test-ticket")
       :reveal #(#(ticket tray))
       :pattern "lift the ticket with ?thing")
      (Beat "hear-mei" "hear-mei" mei.id
       "Mei bends over the tray without touching the paper. ‘I wanted to see where the ticket was for,’ she says. ‘If the writing dries, we might still find a word. If it goes back on the water, the boat gets its journey now.’ She looks at Kit. ‘I'm not saying the journey is wrong. I just want to know what was written.’"
       "Mei wants to recover a word from the ticket."
       :after #("lift-ticket")
       :pattern "hear the reading idea from ?thing")
      (Beat "watch-bramble" "watch-bramble" nora.id
       "Nora draws Bramble a little closer to her boots and keeps the red lead in her hand. ‘I'll be the customer who waits,’ she says in her low voice. Bramble's brown eyes follow Kit's hand toward the boat. Nora smiles. ‘You may have to tell me what a journey costs. I seem to have come out without anything to pretend to pay with.’"
       "Nora agreed to keep Bramble beside her during the game."
       :after #("hear-call")
       :pattern "invite ?thing to watch the shop")
      (Beat "compare-plans" "compare-plans" kit.id
       "Kit sets his hands on either side of the tray, not quite touching the ticket. ‘You can send it on my boat,’ he tells you. ‘Or you can leave it here for Mei to dry. The boat won't get its water journey then.’ He looks from the basin to the tray. ‘You're the customer. Which shop do you want today?’"
       "Kit gave the visitor the choice between floating and drying."
       :after #("hear-mei" "watch-bramble")
       :pattern "compare the two shops with ?thing")

      (Beat "float-choice" "float-choice" kit.id
       "‘The floating shop,’ you say. Kit's quick smile comes back. ‘Then this ticket can go farther than my counter.’ Mei looks at the wet writing once more, but nods. ‘I may not get to read it.’ The ticket remains on the tray and the boat remains on the paving. Kit points to the basin, waiting for you to start the journey."
       "The visitor chose the floating shop; nothing moved yet."
       :after #("compare-plans") :group "shop-choice"
       :pattern "choose the floating shop with ?thing")
      (Beat "launch-boat" "launch-boat" kit.id
       "You lift the paper boat from the paving and set it in the basin. Its folded bottom touches the water; for a moment one side dips, then the boat sits level. Kit puts his hands behind his back. ‘It's afloat! The customer hasn't come aboard yet, though.’ The ticket is still on the tray, close enough for you to reach."
       "The visitor set the paper boat in the basin."
       :after #("float-choice")
       :reveal #(#(boat basin))
       :pattern "launch the boat with ?thing")
      (Beat "board-ticket" "board-ticket" kit.id
       "You lift the damp ticket from the tray and lay it across the boat. The paper boat tilts under it. Kit holds his breath until the boat settles again, with one end of the ticket hanging over the side. ‘That's a very big passenger,’ Nora says. Kit grins. Mei can see the blue blur, but the writing is still too wet to read."
       "The visitor moved the ticket from the tray onto the floating boat."
       :after #("launch-boat")
       :reveal #(#(ticket boat))
       :pattern "board the ticket with ?thing")
      (Beat "raise-flag" "raise-flag" kit.id
       "Kit takes a little paper flag from his pocket. He offers it to you, and you tuck it into a fold at the end of the boat, away from the ticket. ‘Now everyone can see the shop is open,’ he says. The boat rocks in its small basin. Bramble's ears lift at Kit's voice; Nora keeps her hand on the lead."
       "The visitor set Kit's flag on the floating boat."
       :after #("board-ticket")
       :reveal #(#(flag boat))
       :pattern "raise the shop flag with ?thing")
      (Beat "float-end" "float-end" kit.id
       "Kit gives a quiet call across the basin. ‘Next stop, the moon!’ Nora answers in a grand low voice, ‘One journey, please.’ Mei laughs and watches the boat instead of trying to read the ticket. The flag stands in its fold, and the ticket travels across the boat. Kit cups his hands around his mouth and calls the next stop."
       "The floating shop opened with the ticket aboard."
       :after #("raise-flag")
       :pattern "open the floating shop with ?thing")

      (Beat "dry-choice" "dry-choice" kit.id
       "‘The dry shop,’ you say. Kit looks at the basin and makes a small face. ‘So the boat doesn't get its water journey.’ Mei says, ‘Not today. But we might find out where the ticket was going.’ Kit considers that, then gives her room beside the tray. The ticket stays where it is, and the boat stays on the paving."
       "The visitor chose the dry shop; nothing moved yet."
       :after #("compare-plans") :group "shop-choice"
       :pattern "choose the dry shop with ?thing")
      (Beat "blot-ticket" "blot-ticket" mei.id
       "Mei brings a small cloth from her pocket. You press it gently against the ticket, then lift it rather than rubbing. A blue mark comes away on the cloth, but two words remain on the paper. ‘Wren Lane,’ Mei reads. The rest is still a blur. She puts the cloth beside the ticket on the tray. Kit peers over her shoulder."
       "The visitor pressed the ticket to dry it; Mei read Wren Lane."
       :after #("dry-choice")
       :reveal #(#(cloth tray))
       :pattern "blot the ticket with ?thing")
      (Beat "copy-route" "copy-route" mei.id
       "Mei takes a small blank card and writes Wren Lane on it, leaving a space after the words. She places the card on the tray beside the old ticket. ‘We can't copy what we can't read,’ she says. Kit studies the space. ‘Then the customer can choose the rest.’ He sounds pleased by that, though his eyes go back to the basin."
       "Mei made a route card with the words she could read."
       :after #("blot-ticket")
       :reveal #(#(card tray))
       :pattern "copy the route with ?thing")
      (Beat "set-card" "set-card" kit.id
       "You pick up Mei's card and set it across the paper boat on the paving. Kit finds a fold that holds one corner. The boat stays dry, and the card stands where a customer can see it. ‘Wren Lane to anywhere,’ he reads, adding the last word himself. Mei points to the blank space. ‘Anywhere can go there when someone chooses.’"
       "The visitor set the new route card on the dry boat."
       :after #("copy-route")
       :reveal #(#(card boat))
       :pattern "set the route card with ?thing")
      (Beat "dry-end" "dry-end" kit.id
       "Kit turns the boat so Nora can see the card. ‘A journey from Wren Lane,’ he says. ‘Where would you like to go?’ Nora looks down at Bramble. ‘Somewhere with a good long walk, I think.’ Mei laughs and asks her for a more exact answer. The old ticket and the cloth remain on the tray, and the boat waits on the paving."
       "The dry shop opened with a readable starting place."
       :after #("set-card")
       :pattern "open the dry shop with ?thing")

      (Beat "shop-story" "shop-story" kit.id
       "Kit tells you how the shop began. ‘I folded a boat, and then I thought it needed passengers. Then passengers needed tickets.’ He holds up one finger for each part. ‘Then I needed a customer who could choose a journey. That was you.’ He says the last part as if it is very important, then gives you a quick smile when you pretend to bow."
       "Kit explained how he invented the shop."
       :after #("hear-call")
       :pattern "ask ?thing how the shop began")
      (Beat "ink-memory" "ink-memory" mei.id
       "‘I saw the blue spread when Kit rubbed it,’ Mei says. She makes a little circle in the air with her finger. ‘He thought he was taking water away. I thought so too, until the word went with it.’ She gives Kit a sideways smile. ‘Next time I want to touch wet writing, I'll remember what his thumb did.’"
       "Mei described the mistake she saw."
       :after #("test-ticket")
       :pattern "ask ?thing about the blue mark")
      (Beat "dog-story" "dog-story" nora.id
       "Nora looks down at Bramble. ‘He likes to be near us,’ she says. His long tail moves at the sound of her voice. ‘And he has very good ears. Kit could call his shop from the other end of the lane and I think Bramble would still hear him.’ Kit gives a soft call. Bramble turns his head toward him."
       "Nora described Bramble's company and hearing."
       :after #("hear-call")
       :pattern "ask ?thing about bramble")
      (Beat "boat-story" "boat-story" kit.id
       "‘I folded it twice, then opened this bit out,’ Kit says, showing you the shape with his hands rather than touching the boat. ‘At first it looked like a hat. Mei said it was a very small hat, so I made it a boat instead.’ Mei says she would still like to see him wear it. Kit shakes his head with a laugh."
       "Kit described making the paper boat."
       :after #("hear-call")
       :pattern "ask ?thing how he made the boat")
      (Beat "wait-story" "wait-story" mei.id
       "Mei holds up two fingers. ‘A journey on water is good because it happens here, where we can see it. A dry ticket is good because we can give the writing a chance.’ She lowers one finger, then the other. ‘I like finding things out. Kit likes the boat. That doesn't mean either of us has to like only one part.’"
       "Mei explained what she values about the two possibilities."
       :after #("compare-plans")
       :pattern "ask ?thing about the two journeys"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {bramble.id street.id nora.id street.id kit.id street.id mei.id street.id}
    :props {basin street.id tray street.id boat street.id ticket basin
            cloth None card None flag None}
    :local {basin (Entity "feature" "the blue basin" #("basin")
                     "A blue basin with water in it.")
            tray (Entity "feature" "the tray" #("tray")
                    "A flat tray beside the basin.")
            boat (Entity "feature" "the paper boat" #("boat")
                    "A small boat folded from paper.")
            ticket (Entity "item" "the ticket" #("ticket" "paper ticket")
                      "A paper ticket with a blue line and blue writing.")
            cloth (Entity "feature" "the cloth" #("cloth")
                     "A small cloth.")
            card (Entity "feature" "the route card" #("route card")
                    "A small card with room for a route.")
            flag (Entity "feature" "the shop flag" #("flag" "shop flag")
                    "A little paper flag.")}
    :fixtures [bramble.id basin tray boat ticket cloth card flag]
    :open-holders {basin "in" tray "on" boat "on"}
    :aliases {bramble.id #("bramble")
              nora.id #("nora")
              kit.id #("kit")
              mei.id #("mei")}
    :answers {"where is the ticket" ticket-place
              "where is the paper boat" boat-place
              "what shop did i choose" shop-plan
              "what can mei read" ink-state
              "what is bramble doing" dog-state
              "where is the route card" card-state}
    :village v))

(setv common
  #("hear the shop call from kit"
    "where is the ticket"
    "test the wet writing with kit"
    "what can mei read"
    "lift the ticket with kit"
    "where is the ticket"
    "go to alder close"
    "go to wren lane"
    "hear the reading idea from mei"
    "invite nora to watch the shop"
    "compare the two shops with kit"))

(setv floating
  #("choose the floating shop with kit"
    "what shop did i choose"
    "where is the paper boat"
    "launch the boat with kit"
    "where is the paper boat"
    "where is the ticket"
    "board the ticket with kit"
    "where is the ticket"
    "raise the shop flag with kit"
    "where is the ticket"
    "open the floating shop with kit"))

(setv drying
  #("choose the dry shop with kit"
    "what shop did i choose"
    "where is the ticket"
    "blot the ticket with mei"
    "what can mei read"
    "where is the route card"
    "copy the route with mei"
    "where is the route card"
    "set the route card with kit"
    "where is the route card"
    "open the dry shop with kit"))

(setv walkthroughs
  {"float-end" (+ common floating)
   "dry-end" (+ common drying)})

(setv extra
  #("ask kit how the shop began"
    "ask mei about the blue mark"
    "ask nora about bramble"
    "ask kit how he made the boat"
    "ask mei about the two journeys"
    "what is bramble doing"))

(setv optional-walkthroughs
  {"float-end" (+ common extra floating)
   "dry-end" (+ common extra drying)})
