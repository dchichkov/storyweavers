"Farah lends a real ring to a very unlikely mayor."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "farah-bakr-key-ring")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      home (v.fact "primrose-23-low-meadow")
      road (v.fact "low-meadow")
      next-road (v.fact "primrose-road")
      board "loaf-story-board"
      tray "loaf-story-tray"
      stone "loaf-story-stone"
      crown "loaf-story-crown")

(assert (and (= (ring.one "owner") farah.id)
             (ring.allowed? "lend" farah.id)
             (= (ring.attribute "base") "steel")))
(assert (and (= (get farah.fields "pronouns") "she")
             (= (get tariq.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (in farah.id (tariq.targets "parent")))
(assert (in next-road.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("farah-bakr-key-ring" "farah-bakr" "tariq-bakr"
                     "primrose-23-low-meadow" "low-meadow" "primrose-road"))

(defn ring-place [w]
  (at-item w ring.id))

(defn crown-place [w]
  (at-item w crown))

(defn loan-state [w]
  (cond
    (in "give-tariq" w.story)
      "Farah lent the ring for the story, and you passed it to Tariq with her agreement."
    (in "give-farah" w.story)
      "Farah lent the ring for the story, and you handed it back to her."
    (in "borrow-ring" w.story)
      "Farah lent the ring to you for this story and agreed that you could pass it to Tariq instead of returning it to her."
    True
      "Farah has not yet lent the ring for the story."))

(defn choice-state [w]
  (cond
    (in "crown-stone" w.story)
      "In the story the baker has the key, and the paper crown is on the stone."
    (in "crown-board" w.story)
      "In the story the guard has the key, and the paper crown is back on the board."
    (in "give-tariq" w.story)
      "Tariq has the real ring. The baker in the story has the key, but the crown has not yet been moved for the ending."
    (in "give-farah" w.story)
      "Farah has the real ring. The guard in the story has the key, but the crown has not yet been moved for the ending."
    (in "choose-tariq" w.story)
      "You chose the ending with the baker. The choice itself did not move the ring or the crown."
    (in "choose-farah" w.story)
      "You chose the ending with the guard. The choice itself did not move the ring or the crown."
    (in "raise-ring" w.story)
      "The story is waiting for you to choose who gets the key."
    True
      "The story has not yet reached its choice of endings."))

(defn fall-state [w]
  (cond
    (in "test-crown" w.story)
      "Tariq first thought the paper crown would stand on the board. When you tested it, it slipped into the tray."
    True
      "Tariq thinks the paper crown will stand on the board. It has not yet been tested."))

(defn story-state [w]
  (cond
    (in "baker-end" w.story)
      "The baker has the key in the story, and the loaf has gone out wearing its crown."
    (in "guard-end" w.story)
      "The guard has the key in the story, and the loaf is mayor of a very small village."
    (in "tell-story" w.story)
      "A loaf has become mayor, and a guard and a baker both want the key. The ending is still being made."
    (in "start-tale" w.story)
      "Tariq has begun a story about a loaf wearing a crown."
    True
      "Tariq has not yet begun his story."))

(setv story-type
  (connected-story
    "Farah and the Mayor Made of Bread"
    road.id
    "A paper crown tips on a board beside Low Meadow. Tariq catches the board before it falls, but the crown is still leaning. ‘The mayor is a loaf,’ he says. Farah laughs and closes her hand around her key ring. Tariq wants to tell a story with an ending you can change. Farah wants the loaf to stay in one piece. Neither of them knows yet who will get the key."
    "Help Tariq tell his story, then choose who receives the key and give the paper crown a place in the ending."
    {"guard-end" #("guard-ending" "The guard has the key, and the loaf is mayor of a village on a board.")
     "baker-end" #("baker-ending" "The baker has the key, and the loaf is mayor of the open road.")}
    #(
      (Beat "start-tale" "start-tale" tariq.id
        "‘Stop,’ you say, just as Tariq gives the loaf a very loud voice. He stops so suddenly that Farah laughs again. ‘Good,’ he says. ‘A mayor needs an audience.’ He points to the paper crown leaning on the board. It is only a crown, not a loaf; he wants you to imagine the rest. Farah asks whether a loaf can make a speech without dropping crumbs."
        "Tariq began his story and asked you to imagine the loaf."
        :pattern "stop the story with ?thing")

      (Beat "hear-farah" "hear-farah" farah.id
        "Farah speaks in a deep, slow voice. ‘As your mayor, I promise bread for everyone, except the people who eat the mayor.’ Tariq puts a hand over his mouth. Farah says she would rather keep this particular loaf in one piece. She points out that the crown is leaning, and asks you to give the board a little test before the mayor makes another speech."
        "Farah gave the mayor a voice and noticed the leaning crown."
        :after #("start-tale")
        :pattern "hear the mayor through ?thing")

      (Beat "test-crown" "test-crown" crown
        "You touch the edge of the paper crown. Tariq said it would stand, but the board tips a little and the crown slides straight into the tray below. It lands with a soft scrape. ‘The mayor has fallen out of office,’ Farah says. Tariq tries not to laugh, then gives up. The crown is in the tray, still whole, and the board is clear."
        "The test sent the paper crown from the board into the tray."
        :after #("hear-farah")
        :reveal #(#(crown tray))
        :pattern "test the balance of ?thing")

      (Beat "admit-slip" "admit-slip" tariq.id
        "Tariq bends to see the crown in the tray. ‘I thought the folded edge would hold it up,’ he says. ‘I didn't notice the board was tilted.’ He looks at Farah. ‘The mayor can fall down in the story too. That makes it better.’ Farah agrees, provided the loaf does not fall into anybody's mouth. Tariq gives her a very firm nod."
        "Tariq noticed why his crown slipped and made the fall part of the story."
        :after #("test-crown")
        :pattern "hear the mistake from ?thing")

      (Beat "tell-story" "tell-story" tariq.id
        "Tariq begins again. ‘Once a loaf was made mayor. It wore a paper crown and spoke only in crumbs. A guard kept the key to its little village, and a baker wanted the key so the mayor could go out.’ Farah asks who made the loaf mayor. ‘The other bread,’ Tariq says. ‘They were tired of being told to stand in a row.’"
        "Tariq told the story up to the question of who gets the key."
        :after #("admit-slip")
        :pattern "invite the tale from ?thing")

      (Beat "borrow-ring" "borrow-ring" farah.id
        "Farah opens her hand and offers you her real key ring. ‘This can be the story key for a moment,’ she says. You accept it. She agrees that, at the end, you may hand it back to her as the guard or pass it to Tariq as the baker. ‘It's still mine,’ she adds with a smile. No real lock is part of the game."
        "Farah lent her ring for the story and agreed to either handoff."
        :after #("tell-story")
        :reveal #(#(ring.id "pack"))
        :pattern "borrow the ring from ?thing")

      (Beat "raise-ring" "raise-ring" tariq.id
        "You raise the ring where Tariq can see it. He makes a small clink with his tongue. ‘The guard says, “A mayor should stay where a mayor can be found.” The baker says, “A mayor should see the road.”’ Farah plays the guard with her hand on an imaginary door. Tariq holds out an imaginary basket. Both wait for your decision."
        "The guard and baker offered different endings for the loaf."
        :after #("borrow-ring")
        :carry #(ring.id)
        :pattern "show the story key to ?thing")

      (Beat "choose-farah" "choose-farah" farah.id
        "You choose the ending with the guard. Farah draws herself up and gives a small bow. ‘The mayor shall have a village,’ she says, ‘even if it's a very small one.’ Tariq asks whether the village can have a bakery. ‘Of course,’ Farah says. For now you have only made the choice: you have not handed over the ring or moved the crown."
        "You chose to give the story key to the guard."
        :after #("raise-ring")
        :carry #(ring.id)
        :group "ending-choice"
        :pattern "choose the guard with ?thing")

      (Beat "give-farah" "give-farah" farah.id
        "You place the real ring in Farah's hand. She closes her fingers around it and becomes the guard again. ‘The key is back,’ she says, ‘and the mayor may stay here as long as the mayor likes.’ Tariq gives a low shout for the village. Farah keeps her own ring; the paper crown is still where it landed after the test."
        "You handed Farah her ring for the ending with the guard."
        :after #("choose-farah")
        :carry #(ring.id)
        :reveal #(#(ring.id farah.id))
        :pattern "hand the ring back to ?thing")

      (Beat "crown-board" "crown-board" farah.id
        "At your request, Farah lifts the paper crown from the tray and sets it back on the board. This time she lays it flat instead of trying to make it stand. ‘There,’ she says. ‘A village with a very low roof.’ Tariq leans close and announces that the loaf has made the tray its public garden. Farah's ring stays in her hand."
        "Farah put the crown flat on the board for the ending with the guard."
        :after #("give-farah")
        :reveal #(#(crown board))
        :pattern "settle the crown on the board with ?thing")

      (Beat "guard-end" "guard-end" tariq.id
        "Tariq gives the loaf one last speech. ‘My people, you may stand in a row if you want to. You may also sit.’ Farah, still holding her ring, makes a little bow to the flat paper crown. Tariq looks at the board and laughs. ‘That's a very small village.’ ‘A very quiet one,’ Farah says, ‘until the mayor starts again.’"
        "The loaf stayed mayor of a little village; Farah kept the ring."
        :after #("crown-board")
        :pattern "finish the guard tale with ?thing")

      (Beat "choose-tariq" "choose-tariq" tariq.id
        "You choose the ending with the baker. Tariq makes the basket in his arms enormous, then tries to fit an enormous loaf into it. Farah's guard asks whether the mayor has a hat. ‘A crown,’ Tariq says. ‘Much better.’ You have only chosen the ending so far: the ring has not changed hands and the crown has not moved."
        "You chose to give the story key to the baker."
        :after #("raise-ring")
        :carry #(ring.id)
        :group "ending-choice"
        :pattern "choose the baker with ?thing")

      (Beat "give-tariq" "give-tariq" tariq.id
        "With Farah's agreement, you place her real ring in Tariq's hand. He holds it carefully and speaks as the baker. ‘The door is open, Mayor. Please don't eat the basket.’ Farah's guard steps aside with a laugh. Tariq has the ring for this moment; it is still Farah's. The paper crown is still in the tray where it landed after the test."
        "You passed Farah's ring to Tariq for the ending with the baker."
        :after #("choose-tariq")
        :carry #(ring.id)
        :reveal #(#(ring.id tariq.id))
        :pattern "pass the ring to ?thing")

      (Beat "crown-stone" "crown-stone" tariq.id
        "You ask Tariq to give the mayor a place on the road. With his free hand he lifts the paper crown out of the tray and lays it on a flat stone beside the board. ‘The mayor has walked a whole street,’ he says. Farah looks at the short distance and says, ‘A long walk for a loaf.’ Tariq keeps the ring in his other hand."
        "Tariq put the crown on the stone for the ending with the baker."
        :after #("give-tariq")
        :reveal #(#(crown stone))
        :pattern "set the crown by the road with ?thing")

      (Beat "baker-end" "baker-end" farah.id
        "Farah gives the loaf a last speech, rather out of breath. ‘My people, the road is wider than the bread tin!’ Tariq holds up his empty arm as if the mayor were waving from the basket. His other hand holds Farah's ring, which she agreed he could have for the story. Farah looks at the crown on the stone. ‘That mayor gets about,’ she says."
        "The loaf went out with the baker; Tariq holds Farah's ring."
        :after #("crown-stone")
        :pattern "finish the baker tale with ?thing")

      (Beat "mayor-detail" "mayor-detail" tariq.id
        "‘The other bread chose the loaf because it was round,’ Tariq says. ‘They thought a round mayor would never get stuck in a corner.’ Farah asks what happened when it met a hill. Tariq considers this. ‘The guard had to stand at the bottom and say, “Your turn, Mayor.”’ Farah tries the voice and makes him laugh."
        "Tariq explained why the bread chose its mayor."
        :after #("tell-story")
        :pattern "ask ?thing why the loaf was mayor")

      (Beat "ring-detail" "ring-detail" farah.id
        "Farah says the ring is hers. She usually keeps it on the hook at home, and brought it outside herself. ‘It has a real use, so I wouldn't want it to become a crumb,’ she says. Tariq says a steel crumb would be hard to eat. Farah gives him a look. ‘You don't have to test every part of a story.’"
        "Farah described her ring and where she usually keeps it."
        :after #("hear-farah")
        :pattern "ask ?thing about the real ring")

      (Beat "fall-detail" "fall-detail" tariq.id
        "Tariq holds his hands apart to show how the crown slid. ‘I thought that fold was enough to make it stand. Then you touched it and I saw the board move.’ He tips his hands, and Farah makes a quiet scraping sound. ‘That was the mayor going out of office,’ she says. Tariq says he may use that line again."
        "Tariq described what he saw when the crown slipped."
        :after #("test-crown")
        :pattern "ask ?thing about the slipping crown")

      (Beat "crown-detail" "crown-detail" farah.id
        "Farah says she likes the paper crown because it is large enough for an imaginary loaf and small enough to carry in one hand. ‘It doesn't need a head to be a crown,’ she says. Tariq asks if that is also true of a hat. Farah considers him. ‘That depends on whether the hat is making a speech.’"
        "Farah gave the paper crown a place in the game."
        :after #("admit-slip")
        :pattern "ask ?thing about the paper crown")

      (Beat "ending-detail" "ending-detail" tariq.id
        "Tariq says he likes a story that gives someone else a turn. ‘I can tell you what the baker wants, but I don't have to decide for you.’ Farah says she likes giving the loaf a village. Tariq says he likes giving it a road. They both agree that a loaf with a crown is funny enough to deserve more than one ending."
        "Tariq explained why he offered a choice of endings."
        :after #("raise-ring")
        :pattern "ask ?thing why the ending can change")

      (Beat "loan-detail" "loan-detail" farah.id
        "Farah remembers offering the ring for the game. ‘I said you could hand it back to me or pass it to Tariq,’ she says. ‘Either way, it stays mine. We can use our hands to tell the story without pretending the real ring has turned into bread.’ Tariq says that is a disappointment. Farah asks how many steel crumbs he wants for lunch."
        "Farah recalled the terms of her offer without claiming where the ring is now."
        :after #("borrow-ring")
        :pattern "ask ?thing what she offered")
    )
    :rooms [road.id next-road.id home.id]
    :closed [home.id]
    :cast {farah.id road.id tariq.id road.id}
    :props {ring.id farah.id board road.id tray road.id stone road.id crown board}
    :local {
      board (Entity "feature" "the story board" #("board")
        "A small board with a slightly tilted surface.")
      tray (Entity "feature" "the story tray" #("tray")
        "A shallow tray below the edge of the board.")
      stone (Entity "feature" "the flat stone" #("stone")
        "A flat stone beside the board, with room for a paper crown.")
      crown (Entity "feature" "the paper crown" #("crown")
        "A folded paper crown, large enough for an imaginary loaf.")
    }
    :details {ring.id "A small, dull steel key ring. Farah owns it."}
    :aliases {farah.id #("farah") tariq.id #("tariq") ring.id #("ring" "key ring")}
    :fixtures [board tray stone crown]
    :open-holders {board "on" tray "in" stone "on"}
    :answers {
      "where is farahs key ring" ring-place
      "where is the paper crown" crown-place
      "what did farah lend" loan-state
      "which ending was chosen" choice-state
      "what happened to the crown" fall-state
      "what is the story about" story-state
    }
    :village v))

(setv common
  #("stop the story with tariq"
    "hear the mayor through farah"
    "where is the paper crown"
    "test the balance of the paper crown"
    "where is the paper crown"
    "hear the mistake from tariq"
    "invite the tale from tariq"
    "where is farahs key ring"
    "borrow the ring from farah"
    "where is farahs key ring"
    "show the story key to tariq"))

(setv guard-route
  #("choose the guard with farah"
    "where is farahs key ring"
    "hand the ring back to farah"
    "where is farahs key ring"
    "where is the paper crown"
    "settle the crown on the board with farah"
    "where is the paper crown"
    "finish the guard tale with tariq"))

(setv baker-route
  #("choose the baker with tariq"
    "where is farahs key ring"
    "pass the ring to tariq"
    "where is farahs key ring"
    "where is the paper crown"
    "set the crown by the road with tariq"
    "where is the paper crown"
    "finish the baker tale with farah"))

(setv walkthroughs
  {"guard-end" (+ common guard-route)
   "baker-end" (+ common baker-route)})

(setv optional-commands
  #("ask tariq why the loaf was mayor"
    "ask farah about the real ring"
    "ask tariq about the slipping crown"
    "ask farah about the paper crown"
    "ask tariq why the ending can change"
    "ask farah what she offered"
    "what did farah lend"
    "what is the story about"))

(setv optional-walkthroughs
  {"guard-end" (+ common optional-commands guard-route)
   "baker-end" (+ common optional-commands baker-route)})
