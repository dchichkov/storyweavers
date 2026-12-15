"An answer nearly lost at the bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "inez-vega-pencil")
      inez (v.fact "inez-vega")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      crescent (v.fact "hazel-crescent")
      lane (v.fact "clock-lane")
      square "bend-square"
      dish "bend-dish"
      reply "bend-reply"
      board "bend-board"
      packet "bend-packet"
      tray "bend-tray"
      ledge "bend-ledge")

(assert (= (pencil.one "owner") inez.id))
(assert (and (= (pencil.attribute "base") "wood")
             (pencil.allowed? "shift" inez.id)
             (pencil.allowed? "lend" inez.id)))
(assert (and (= (get inez.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (in huw.id (inez.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (get bindery.fields "access") "staff")))
(assert (in lane.id (crescent.targets "joins")))

(setv entry-room crescent.id
      anchor-facts #("inez-vega-pencil" "inez-vega" "huw-lang"
                     "hazelcross-21-hazel-crescent" "clock-lane-bookbindery"
                     "hazel-crescent" "clock-lane"))

(defn things-place [w]
  (+ (at-item w square) " " (at-item w reply) " " (at-item w packet)))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn reply-state [w]
  (cond
    (in "show-reply" w.story)
      "Huw has read the reply in the visitor's hand and taken the slip."
    (in "read-board" w.story)
      "Huw has read the reply on the board and taken the slip."
    (in "post-reply" w.story)
      "Inez put the written reply on the board. Huw has not read it yet."
    (in "lend-reply" w.story)
      "Inez gave the written reply to the visitor. Huw has not read it yet."
    (in "write-reply" w.story)
      "Inez wrote the reply and kept the slip. Huw has not read it yet."
    True
      "Inez has not written the reply yet."))

(defn hearing-state [w]
  (cond
    (or (in "show-reply" w.story) (in "read-board" w.story))
      "Huw first heard blue; he has now read that Inez wants brown."
    (in "try-voice" w.story)
      "The visitor tried calling brown, but Huw answered blue again."
    True
      "Huw called back blue when Inez meant brown."))

(defn square-state [w]
  (cond
    (in "write-reply" w.story)
      "Inez took the square back after the visitor read it."
    (in "hear-error" w.story)
      "Inez's square is face up on the dish: the mark is by brown, not blue."
    True
      "Inez has not put the square out yet."))

(defn plan-state [w]
  (cond
    (in "walk-end" w.story)
      "The brown packet is on the tray in Clock Lane."
    (in "board-end" w.story)
      "The brown packet is on the ledge in Hazel Crescent."
    (in "set-tray" w.story)
      "Huw set the brown packet on the Clock Lane tray."
    (in "set-ledge" w.story)
      "Huw set the brown packet on the Hazel Crescent ledge."
    (in "choose-walk" w.story)
      "Inez chose to send the reply with the visitor."
    (in "choose-board" w.story)
      "Inez chose the board and will ask Huw to come to it."
    True
      "Inez has not chosen how to get the reply to Huw."))

(setv story-type
  (connected-story
    "Inez and the Brown Square"
    crescent.id
    "A cart rattles round the bend just as Huw calls, ‘Blue?’ from Clock Lane. Inez lifts a hand. ‘Brown!’ she says, but the wheels make her soft voice impossible to hear. She has a small gray pencil and a square of paper. Huw is waiting with a packet of brown paper; he wants to know where Inez wants him to leave it."
    "Get Inez's answer to Huw and help them settle the packet in one of two places."
    {"walk-end" #("packet-on-tray" "The brown packet waits on the tray in Clock Lane.")
     "board-end" #("packet-on-ledge" "The brown packet waits on the ledge in Hazel Crescent.")}
    #(
      (Beat "hear-error" "hear-error" inez.id
        "Inez gives a little laugh, then stops when Huw calls ‘Blue?’ a second time. ‘I want the brown paper, and I want him to know where to leave it.’ She puts a small square face up in the dish beside her. Two colored patches show on it. One has a pencil mark; the other is clean."
        "Inez put her marked square face up in the dish."
        :reveal #(#(square dish))
        :pattern "hear the wrong color with ?thing")

      (Beat "read-square" "read-square" square
        "The mark is beside brown. Blue is the clean patch. Inez leans close enough to see it with you. ‘That was my little test,’ she says. ‘I put the two bits of paper together so I could choose in this light. I don't want Huw to bring the blue by mistake.’ A wheel clatters over the paving at the bend."
        "The visitor read the mark beside brown."
        :after #("hear-error")
        :pattern "read the square for ?thing")

      (Beat "write-reply" "write-reply" inez.id
        "Inez picks up the square and slips it into her pocket. With her own gray pencil she writes on a fresh slip: ‘Brown, please. Wait for the place.’ She holds the slip up for you to read, then keeps it in her hand. ‘I nearly called the color once more,’ she says. ‘That wouldn't tell him where to leave it.’"
        "Inez put away the square and wrote a reply."
        :after #("read-square")
        :reveal #(#(square inez.id) #(reply inez.id))
        :pattern "ask ?thing to write the reply")

      (Beat "try-voice" "try-voice" inez.id
        "At Inez's request you call, ‘Brown!’ toward the bend. A cart rattles past; Huw calls back, ‘Blue, then!’ Inez puts her hand to her mouth, not quite hiding a smile. ‘He heard something, anyway. But it wasn't the thing you said.’ She looks at the slip in her hand. The wheels fade, then another set begins to clatter."
        "The spoken try left Huw hearing blue again."
        :after #("write-reply")
        :pattern "try the call beside ?thing")

      (Beat "weigh-ways" "weigh-ways" inez.id
        "‘You could take my slip round the bend,’ Inez says. ‘Then Huw could leave the packet on the tray there for me to collect.’ She points to a little board by the path. ‘Or I could put it there and ask him to come here. Then he could leave the packet on this ledge.’ Her pencil rests in her hand while she waits."
        "Inez offered two places for the packet."
        :after #("try-voice")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-walk" "choose-walk" inez.id
        "You offer to go round the bend. Inez nods. ‘The tray in Clock Lane, then. I'll come for the brown paper later.’ She adds ‘Clock Lane tray’ to the slip, holding it against the board while she writes. She keeps the slip for the moment and looks toward the sound of the wheels. The packet is still with Huw."
        "Inez chose the Clock Lane tray and added it to the reply."
        :after #("weigh-ways") :group "reply-way"
        :pattern "choose the walk with ?thing")

      (Beat "lend-reply" "lend-reply" inez.id
        "Inez hands you the slip, with the writing facing you. ‘Please show him the words. I don't want another color going round the bend by itself.’ The paper is light in your hand, and her pencil goes back into her pocket. You can reach Clock Lane along the public street; Inez stays by the board."
        "Inez gave the written slip to the visitor."
        :after #("choose-walk") :reveal #(#(reply "pack"))
        :pattern "receive the reply from ?thing")

      (Beat "show-reply" "show-reply" huw.id
        "You show Huw the slip. He reads it once, then again, moving a finger under ‘brown.’ ‘I was sure you called blue,’ he says. He takes the slip from you and gives a short, awkward laugh. ‘The wheels got the better of me.’ He still has the brown packet; the tray beside the path is empty."
        "Huw read and took the slip."
        :after #("lend-reply") :carry #(reply)
        :reveal #(#(reply huw.id))
        :pattern "show the reply to ?thing")

      (Beat "set-tray" "set-tray" huw.id
        "Huw puts the brown packet on the Clock Lane tray. The string gives a small scrape against the wood. He moves the packet back from the edge with one finger, leaving the writing on the slip in his other hand. ‘She can collect it here,’ he says. ‘I was about to go looking for blue paper instead.’"
        "Huw placed the brown packet on the Clock Lane tray."
        :after #("show-reply") :reveal #(#(packet tray))
        :pattern "settle the packet with ?thing")

      (Beat "walk-end" "walk-end" huw.id
        "Huw looks from the slip to the packet and folds the slip into his pocket. ‘Brown, and the tray. I have it now.’ He gives you a quick smile. From the bend comes the sound of wheels again, but there is nothing more he needs to call across them. Inez can come along the street when she is ready."
        "Huw will leave the packet on the Clock Lane tray."
        :after #("set-tray")
        :pattern "leave the tray with ?thing")

      (Beat "choose-board" "choose-board" inez.id
        "You point to the board. Inez considers it, then nods. ‘He'll have to come close enough to read, but he can leave the packet here for me.’ She adds ‘Hazel Crescent ledge’ to the slip, using the board to steady her hand. She keeps the slip while she puts her pencil away. Huw still has the packet."
        "Inez chose the Hazel Crescent ledge and added it to the reply."
        :after #("weigh-ways") :group "reply-way"
        :pattern "choose the board with ?thing")

      (Beat "post-reply" "post-reply" inez.id
        "Inez slides the slip under a clip on the board. The words face the path: ‘Brown, please. Hazel Crescent ledge.’ She taps the clip to make sure it holds. The paper lifts a little in the air but stays on the board. ‘Now he needs to come and read it,’ she says. She waves toward the bend."
        "Inez placed the written slip on the board."
        :after #("choose-board") :reveal #(#(reply board))
        :pattern "post the reply with ?thing")

      (Beat "call-huw" "call-huw" inez.id
        "You wave with Inez. Huw sees the two hands and comes round the bend with his packet, looking from one of you to the other. ‘I heard blue,’ he says. ‘Then I heard it again. Is that right?’ Inez points to the board rather than trying to call over the next cart. Huw steps up to it."
        "Huw came to the board with the packet."
        :after #("post-reply") :reveal #(#(huw.id crescent.id))
        :pattern "wave to huw with ?thing")

      (Beat "read-board" "read-board" huw.id
        "Huw reads the slip and looks surprised. ‘Brown! I had blue in my head.’ He takes the slip from under the clip and reads the place as well. Inez grins. ‘I did say brown, but I don't think you had much chance of hearing it.’ Huw keeps the slip in one hand and the packet in the other."
        "Huw read and took the slip from the board."
        :after #("call-huw") :reveal #(#(reply huw.id))
        :pattern "read the board with ?thing")

      (Beat "set-ledge" "set-ledge" huw.id
        "Huw sets the brown packet on the ledge beside Inez. She touches the string and looks at the brown paper under it. ‘That's the one I chose.’ Huw lets go and steps back. The board is empty now, apart from its clip, and the packet is within Inez's reach when she wants to take it."
        "Huw placed the brown packet on the Hazel Crescent ledge."
        :after #("read-board") :reveal #(#(packet ledge))
        :pattern "place the packet beside ?thing")

      (Beat "board-end" "board-end" inez.id
        "Inez pats the ledge beside the packet. ‘I'll take it from here in a moment.’ Huw folds the slip and puts it away. He starts to say something else, waits for a cart to pass, and tries again: ‘Next time I'll come round the bend sooner.’ Inez smiles. ‘I may have my pencil ready sooner, too.’"
        "Inez will take the packet from the Hazel Crescent ledge."
        :after #("set-ledge")
        :pattern "finish beside the ledge with ?thing")

      (Beat "pencil-talk" "pencil-talk" inez.id
        "Inez turns the little gray pencil between her fingers. ‘It's mine. I brought it out because I thought I might need to write the place down.’ The wood looks dull rather than bright in the soft light. She likes a pencil for a change of mind: ‘A mark can be small. It doesn't have to fill the whole page.’"
        "Inez described her own pencil."
        :after #("hear-error")
        :pattern "ask ?thing about her pencil")

      (Beat "square-talk" "square-talk" inez.id
        "‘I put the mark by brown before Huw called,’ Inez says. ‘The blue looked fine too, but not with the other paper I have in mind.’ She holds her hands a little way apart to show the size she wants. ‘I made the square for myself. I didn't think it would have to answer for me as well.’"
        "Inez explained her earlier mark."
        :after #("read-square")
        :pattern "ask ?thing about the patches")

      (Beat "noise-talk" "noise-talk" inez.id
        "Inez listens to a cart pass before she speaks. ‘My voice is soft, and the bend doesn't help. I thought a short word would get through.’ She shakes her head at her own guess. ‘You called it too, and he still answered blue. Let's give him words he can see instead of making the same noise again.’"
        "Inez considered why the call failed."
        :after #("try-voice")
        :pattern "ask ?thing about the wheels")

      (Beat "mistake-talk" "mistake-talk" huw.id
        "Huw rubs a finger along the edge of his sleeve. ‘I heard blue and thought I was helping by saying it back. When I heard the second call, I thought it was blue again.’ He looks toward the bend. ‘Those wheels were loud enough to make a word into almost anything. I should have come closer.’"
        "Huw described what he thought he heard."
        :after #("try-voice")
        :pattern "ask ?thing about his mistake")

      (Beat "place-talk" "place-talk" inez.id
        "‘Either place will do for me,’ Inez says. ‘If the packet is on the tray, I'll walk round the bend for it. If it comes to the ledge, I'll take it from there.’ She points out the two directions, then lets her hand fall. ‘What matters is that Huw knows which place we settled on.’"
        "Inez explained why either place could work."
        :after #("weigh-ways")
        :pattern "ask ?thing about the places")
      )
    :rooms [crescent.id lane.id home.id bindery.id]
    :closed [home.id bindery.id]
    :cast {inez.id crescent.id huw.id lane.id}
    :props {pencil.id inez.id
            square None dish crescent.id reply None board crescent.id
            packet huw.id tray lane.id ledge crescent.id}
    :local {
      square (Entity "feature" "the color square" #("square" "color square")
        "A small square with brown and blue patches. A pencil mark is beside brown.")
      dish (Entity "feature" "the shallow dish" #("dish")
        "A shallow dish beside the path.")
      reply (Entity "feature" "the reply slip" #("reply" "slip" "reply slip")
        "Inez's written reply asks for brown paper and names the chosen place.")
      board (Entity "feature" "the path board" #("board" "path board")
        "A small board with a clip, beside the public path.")
      packet (Entity "feature" "the brown packet" #("packet" "brown packet")
        "A packet of brown paper tied with string.")
      tray (Entity "feature" "the lane tray" #("tray" "lane tray")
        "A wooden tray beside the path in Clock Lane.")
      ledge (Entity "feature" "the crescent ledge" #("ledge" "crescent ledge")
        "A low ledge beside the path in Hazel Crescent.")}
    :fixtures [pencil.id square dish reply board packet tray ledge]
    :open-holders {dish "in" board "on" tray "on" ledge "on"}
    :aliases {inez.id #("inez") huw.id #("huw") pencil.id #("pencil")}
    :answers {"where are the things" things-place
              "where is the pencil" pencil-place
              "what happened to the reply" reply-state
              "what did huw hear" hearing-state
              "what happened to the square" square-state
              "where will the packet go" plan-state}
    :village v))

(setv q "where are the things?"
      common #("hear the wrong color with inez"
               "where are the things?"
               "read the square for square"
               "where are the things?"
               "ask inez to write the reply"
               "where are the things?"
               "try the call beside inez"
               "where are the things?"
               "weigh the two ways with inez"
               "where are the things?"))

(setv walkthroughs
  {"walk-end"
    (+ common #("choose the walk with inez" "where are the things?"
                "receive the reply from inez" "where are the things?"
                "go to clock lane" "where are the things?"
                "show the reply to huw" "where are the things?"
                "settle the packet with huw" "where are the things?"
                "leave the tray with huw"))
   "board-end"
    (+ common #("choose the board with inez" "where are the things?"
                "post the reply with inez" "where are the things?"
                "wave to huw with inez" "where are the things?"
                "read the board with huw" "where are the things?"
                "place the packet beside huw" "where are the things?"
                "finish beside the ledge with inez"))})

(setv optional-walkthroughs
  {"walk-end"
    (+ common #("ask inez about her pencil"
                "ask inez about the patches"
                "ask inez about the wheels"
                "ask inez about the places"
                "choose the walk with inez" "where are the things?"
                "receive the reply from inez" "where are the things?"
                "go to clock lane" "where are the things?"
                "ask huw about his mistake"
                "show the reply to huw" "where are the things?"
                "settle the packet with huw" "where are the things?"
                "leave the tray with huw"))
   "board-end"
    (+ common #("ask inez about her pencil"
                "ask inez about the patches"
                "ask inez about the wheels"
                "ask inez about the places"
                "choose the board with inez" "where are the things?"
                "post the reply with inez" "where are the things?"
                "wave to huw with inez" "where are the things?"
                "read the board with huw" "where are the things?"
                "ask huw about his mistake"
                "place the packet beside huw" "where are the things?"
                "finish beside the ledge with inez"))})
