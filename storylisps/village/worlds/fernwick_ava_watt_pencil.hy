"A card, a pencil and a question across Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ava-watt-pencil")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      joan (v.fact "joan-fox")
      home (v.fact "fernwick-29-fern-road")
      road (v.fact "fern-road")
      lane (v.fact "cress-lane")
      kiosk (v.fact "school-brae-kiosk")
      card "ava-road-reply-card"
      patch "ava-road-clear-patch"
      board "ava-road-display-board"
      ledge "ava-road-lane-ledge")

(assert (= (pencil.one "owner") ava.id))
(assert (and (pencil.allowed? "lend" ava.id)
             (= (pencil.attribute "base") "wood")
             (= (get pencil.fields "slot") "desk")))
(assert (= #((get ava.fields "pronouns")
             (get beth.fields "pronouns")
             (get joan.fields "pronouns"))
           #("she" "she" "she")))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)
             (in joan.id (ava.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in lane.id (road.targets "joins"))
             (= (kiosk.one "street") lane.id)))

(setv entry-room road.id
      anchor-facts #("ava-watt-pencil" "ava-watt" "beth-knox" "joan-fox"
                     "fernwick-29-fern-road" "fern-road" "cress-lane"
                     "school-brae-kiosk"))

(defn card-place [w]
  (at-item w card))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn card-writing [w]
  (if (in "write-reply" w.story)
    "Joan's question is on one side. On the other, the visitor wrote KIOSK with Ava's pencil."
    "Joan's question is on one side. There is no reply on the other side yet."))

(defn prediction [w]
  (cond
    (in "test-call" w.story)
      "You predicted that Beth's call would reach Joan. The sound was lost, and Joan called back to ask which place."
    (in "predict-call" w.story)
      "You predicted that Beth's call would reach Joan. It hasn't been tested yet."
    True
      "You haven't made a prediction about Beth's call yet."))

(defn joan-news [w]
  (cond
    (in "confirm-sign" w.story)
      "Joan read KIOSK on the card and confirmed the meeting place."
    (in "deliver-card" w.story)
      "Joan read KIOSK when you handed her the card."
    (in "wave-card" w.story)
      "Joan gave a nod toward the displayed card, but she hasn't yet said what she read."
    True
      "Joan hasn't confirmed Ava's reply yet."))

(defn call-result [w]
  (cond
    (in "test-call" w.story)
      "Beth called KIOSK. A passing engine covered the word, and Joan called back, 'Which?'"
    (in "hear-beth" w.story)
      "Beth thought she heard only CORNER. She hasn't tested a reply to Joan yet."
    True
      "Joan's question was lost in the noise before Beth could make out all of it."))

(defn chosen-way [w]
  (cond
    (in "choose-sign" w.story)
      "You chose to display the reply on Fern Road. The card's present position can be checked separately."
    (in "choose-handoff" w.story)
      "You chose to bring the reply to Joan. The card's present position can be checked separately."
    True
      "You haven't chosen how to get the written reply to Joan."))

(setv story-type
  (connected-story
    "Ava's Pencil and the Lost Word"
    road.id
    "A van clatters past just as Joan calls from Cress Lane. Ava catches only the end of the question. Beside her, Beth puts a hand to her ear. Ava has a small card in her hand, but the breeze is lifting one corner. Joan waits where the kiosk can be seen; she needs an answer before she goes on."
    "Find out what Joan needs to know and get Ava's reply to her."
    {"handoff-end" #("card-at-the-ledge" "Joan has the reply at the lane ledge, and Ava has her pencil back.")
     "display-end" #("card-on-display" "Joan has read the reply from the display, and Ava has her pencil back.")}
    #(
      (Beat "hear-question" "hear-question" ava.id
        "Ava raises the card before the breeze can take it. ‘Joan asked where to meet me,’ she says. ‘I heard “kiosk,” but I didn't hear the rest.’ Her voice is soft against the last rattle of the van. Beth looks toward Cress Lane. Joan is waiting there, with one hand raised, but she is too far away for an easy conversation."
        "Ava heard part of Joan's question."
        :pattern "hear the question with ?thing")

      (Beat "follow-card" "follow-card" beth.id
        "A gust turns the card in Ava's fingers. Beth reaches for the edge, misses, and follows it with you as it glides down onto a clear patch of paving. The card lies open rather than disappearing under the curb. ‘I nearly had it,’ Beth says, with a quick smile. Ava asks you both to leave it there while she reads the question."
        "The card fell from Ava's hand onto the patch."
        :after #("hear-question")
        :reveal #(#(card patch))
        :pattern "follow the card with ?thing")

      (Beat "hear-beth" "hear-beth" beth.id
        "Beth bends to read Joan's writing: KIOSK OR CORNER? ‘I thought she only said corner,’ she admits. ‘I was ready to send Ava there.’ Ava lets out a breath. She wants to meet at the kiosk instead; she is going that way as part of her courier work. Beth looks across the road again. ‘Then let's make sure Joan gets that word.’"
        "Beth discovered that her first hearing missed an alternative."
        :after #("follow-card")
        :pattern "compare the words with ?thing")

      (Beat "predict-call" "predict-call" beth.id
        "Beth offers to call the answer. You predict that Joan will hear the single word if Beth speaks clearly. ‘Only one word,’ Beth says. She stands where she can see Joan and takes a breath. Ava watches Joan rather than the traffic. The card remains on the paving; a prediction has not carried the answer or moved the card."
        "You predicted that Beth's call would reach Joan."
        :after #("hear-beth")
        :pattern "predict a clear call with ?thing")

      (Beat "test-call" "test-call" beth.id
        "‘Kiosk!’ Beth calls. At that instant another engine rattles past, and Joan cups her ear. ‘Which?’ comes back from Cress Lane. Beth's warm voice reached across, but the useful word did not. Your prediction was wrong this time. Ava smiles at Beth. ‘You said it clearly. I saw your mouth. I don't think Joan got it, though.’"
        "The engine covered Beth's word; Joan asked which place."
        :after #("predict-call")
        :pattern "test the call with ?thing")

      (Beat "lend-pencil" "lend-pencil" ava.id
        "‘I have a pencil at home,’ Ava says. She goes to her nearby door and returns with the small cream pencil from her desk. Its wood is smooth and its gray trim catches little light. ‘You can use it for the reply,’ she says, placing it in your hand. ‘I'd like it back when we're finished.’ Beth holds the card still with one finger."
        "Ava lent you her pencil."
        :after #("test-call")
        :reveal #(#(pencil.id "pack"))
        :pattern "ask ?thing to lend the pencil")

      (Beat "write-reply" "write-reply" ava.id
        "With Ava's pencil, you write KIOSK on the blank side of the card. Beth lifts her finger when you reach the edge, then lets the card settle on the patch again. Ava reads the large letters. ‘That is the place,’ she says. ‘Joan can use that answer.’ The pencil is still in your hand, and the card is still on the paving."
        "You wrote Ava's reply on the card."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :pattern "write the reply with ?thing")

      (Beat "choose-handoff" "choose-handoff" ava.id
        "You suggest taking the card to Joan. Ava looks along the road toward her neighbour. ‘She can read it close up, and she can keep it while we talk,’ she says. Beth likes that there will be no need to guess what a nod means. Ava agrees to the handoff. For now the card remains exactly where you wrote on it."
        "You chose to carry the reply to Joan."
        :after #("write-reply")
        :group "reply-way"
        :pattern "choose the handoff with ?thing")

      (Beat "collect-card" "collect-card" ava.id
        "Ava lifts the card by its edge and gives it to you. The large word is on top, away from your palm. ‘Please show Joan that side,’ she says. Beth points out Cress Lane at the end of Fern Road. You have the actual card now, not another copy, and the clear patch is empty. Ava waits with Beth on Fern Road."
        "Ava gave you the card for Joan."
        :after #("choose-handoff")
        :reveal #(#(card "pack"))
        :pattern "collect the reply with ?thing")

      (Beat "deliver-card" "deliver-card" joan.id
        "You give Joan the card. She brings it close, reads the large word, and laughs. ‘Kiosk! I asked because I couldn't tell which way Ava was going.’ She turns the card over to see her own question, then looks back along the road. ‘Tell her I'll meet her there.’ Joan holds the card rather than handing it straight back."
        "Joan received and read the card."
        :after #("collect-card")
        :carry #(card)
        :reveal #(#(card joan.id))
        :pattern "deliver the reply to ?thing")

      (Beat "leave-at-ledge" "leave-at-ledge" joan.id
        "Joan sets the card on the low ledge beside her, reply side up. She presses a corner flat with her hand, then lets go when it stays. ‘I can see it from here while I wait,’ she says. The word is visible again, and her hands are free. She asks you to thank Ava for making the answer so easy to read."
        "Joan placed the card on the lane ledge."
        :after #("deliver-card")
        :reveal #(#(card ledge))
        :pattern "settle the card with ?thing")

      (Beat "handoff-end" "handoff-end" ava.id
        "Back on Fern Road, you tell Ava that Joan read the card and plans to meet her at the kiosk. You put the pencil back into Ava's hand. ‘Good,’ she says. ‘I thought my voice might have to do all the work.’ Beth grins. ‘Mine tried. The engine had other ideas.’ Ava slips the pencil away for her return home."
        "Ava got her pencil back after the handoff."
        :after #("leave-at-ledge")
        :carry #(pencil.id)
        :reveal #(#(pencil.id ava.id))
        :pattern "return the pencil after the handoff to ?thing")

      (Beat "choose-sign" "choose-sign" ava.id
        "You suggest showing the word from Fern Road instead of carrying it to Joan. There is a small display board facing the open view toward Cress Lane. ‘Let's try it,’ Ava says. Beth squints at the distance, then nods. No one moves the card yet. The choice is to display it, and Joan will still need to tell you what she read."
        "You chose to display the reply toward Cress Lane."
        :after #("write-reply")
        :group "reply-way"
        :pattern "choose the display with ?thing")

      (Beat "display-card" "display-card" ava.id
        "Ava lifts the card from the patch and holds it while you set it on the display board, with KIOSK facing Cress Lane. The card rests against the board's low edge. Beth steps aside so her shoulder does not cover the letters. From here the word looks large and dark, though you cannot yet know what Joan can make out."
        "You and Ava placed the card on the display board."
        :after #("choose-sign")
        :reveal #(#(card board))
        :pattern "display the reply with ?thing")

      (Beat "wave-card" "wave-card" beth.id
        "Beth raises her arm and waits until Joan looks her way. You point to the card; Joan turns toward the board and nods. ‘That looks promising,’ Beth says, but she stops herself from adding that Joan has read the word. A nod is visible from here; its exact meaning is not. The card stays on the board, facing the lane."
        "Joan looked toward the display and gave a nod."
        :after #("display-card")
        :pattern "signal the display with ?thing")

      (Beat "confirm-sign" "confirm-sign" joan.id
        "You walk to Joan and ask what she saw. ‘Kiosk,’ she says. ‘The letters were big enough, once Beth moved out of the way.’ She had given a nod because she understood the place, not just because she had seen a card. ‘I'll meet Ava there.’ From Cress Lane you can still see the pale card on its board across the open view."
        "Joan confirmed that she read the displayed reply."
        :after #("wave-card")
        :pattern "confirm the display with ?thing")

      (Beat "display-end" "display-end" ava.id
        "You return to Ava with Joan's answer and give the pencil back. Ava holds it up between finger and thumb. ‘A small thing made a big word,’ she says. Beth turns to look at the card on the board. ‘And I nearly stood in front of it.’ Ava laughs. The card remains on display while she gets ready to meet Joan."
        "Ava got her pencil back after Joan read the display."
        :after #("confirm-sign")
        :carry #(pencil.id)
        :reveal #(#(pencil.id ava.id))
        :pattern "return the pencil after the display to ?thing")

      (Beat "ava-work" "ava-work" ava.id
        "Ava says she is a courier and likes knowing where a meeting will happen before she sets off. ‘I can walk quickly,’ she says, ‘but that doesn't help if I walk to the wrong place.’ She points toward the kiosk and then toward the corner. They are close enough to name in one question, but not the same place to wait."
        "Ava explained why the meeting place matters."
        :after #("hear-question")
        :pattern "ask ?thing about her work")

      (Beat "beth-hearing" "beth-hearing" beth.id
        "‘I heard corner and filled in the rest,’ Beth says. ‘That was my mistake. Joan had given us two places to choose from.’ She rubs an ear and smiles at you. ‘I wasn't trying to make up an answer for Ava. I was too quick to think I'd heard the whole question.’ Her account is about what she heard earlier."
        "Beth described her mistaken first hearing."
        :after #("hear-beth")
        :pattern "ask ?thing about the first word")

      (Beat "ava-pencil" "ava-pencil" ava.id
        "Ava says the pencil is hers, and that she uses it for writing. ‘It usually stays at my desk,’ she says. ‘I like the firm grip. It doesn't need to be a special thing to make a word people can read.’ She holds her fingers apart to show its small size, then looks toward the open stretch of road."
        "Ava described her pencil and its usual place."
        :after #("hear-question")
        :pattern "ask ?thing about her pencil")

      (Beat "beth-view" "beth-view" beth.id
        "Beth studies the view between Fern Road and Cress Lane. ‘I can see Joan from here,’ she says. ‘That isn't quite the same as knowing what she can see from there.’ She shifts a step and points out how her own shoulder can hide a small object. ‘If we show her something, we can ask her afterward what it said.’"
        "Beth distinguished a clear view from a confirmed reading."
        :after #("hear-question")
        :pattern "ask ?thing about the view")

      (Beat "joan-question" "joan-question" joan.id
        "Joan tells you what she asked earlier. ‘Kiosk or corner? I had written it down too, in case Ava wanted to think before answering.’ She looks back toward Fern Road. ‘I heard Beth call, but the engine took the word away from me. That's why I called “which?”’ She smiles. ‘A short question can still need a clear answer.’"
        "Joan described her earlier question and the lost call."
        :after #("test-call")
        :pattern "ask ?thing what she asked")
    )
    :rooms [road.id lane.id home.id]
    :closed [home.id]
    :cast {ava.id road.id beth.id road.id joan.id lane.id}
    :props {pencil.id home.id card ava.id patch road.id board road.id ledge lane.id}
    :local {card (Entity "item" "the reply card" #("card" "reply card")
                        "A small folded card with writing on one side.")
            patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                          "A clear patch of paving beside the road.")
            board (Entity "feature" "the display board" #("board" "display board")
                          "A small board with a low edge, facing toward Cress Lane.")
            ledge (Entity "feature" "the lane ledge" #("ledge" "lane ledge")
                          "A low ledge beside the public lane.")}
    :fixtures [card patch board ledge]
    :open-holders {patch "on" board "on" ledge "on"}
    :aliases {ava.id #("ava") beth.id #("beth") joan.id #("joan")
              pencil.id #("pencil")}
    :answers {"where is the reply card" card-place
              "where is avas pencil" pencil-place
              "what is written on the card" card-writing
              "what did you predict" prediction
              "what did joan learn" joan-news
              "what happened to the call" call-result
              "which way did you choose" chosen-way}
    :village v))

(setv common
  #("hear the question with ava"
    "where is the reply card"
    "follow the card with beth"
    "where is the reply card"
    "compare the words with beth"
    "predict a clear call with beth"
    "what did you predict"
    "test the call with beth"
    "what did you predict"
    "where is avas pencil"
    "ask ava to lend the pencil"
    "where is avas pencil"
    "what is written on the card"
    "write the reply with ava"
    "what is written on the card"))

(setv handoff-tail
  #("choose the handoff with ava"
    "where is the reply card"
    "collect the reply with ava"
    "where is the reply card"
    "go to cress lane"
    "what did joan learn"
    "where is the reply card"
    "deliver the reply to joan"
    "where is the reply card"
    "what did joan learn"
    "where is the reply card"
    "settle the card with joan"
    "where is the reply card"
    "go to fern road"
    "where is avas pencil"
    "return the pencil after the handoff to ava"
    "where is avas pencil"))

(setv display-tail
  #("choose the display with ava"
    "where is the reply card"
    "display the reply with ava"
    "where is the reply card"
    "what did joan learn"
    "signal the display with beth"
    "what did joan learn"
    "go to cress lane"
    "confirm the display with joan"
    "what did joan learn"
    "go to fern road"
    "where is avas pencil"
    "return the pencil after the display to ava"
    "where is avas pencil"))

(setv walkthroughs
  {"handoff-end" (+ common handoff-tail)
   "display-end" (+ common display-tail)})

(setv optional-walkthroughs
  {"handoff-end"
    (+ common
       #("ask ava about her work"
         "ask beth about the first word"
         "ask ava about her pencil"
         "ask beth about the view"
         "go to cress lane"
         "ask joan what she asked"
         "go to fern road")
       handoff-tail)
   "display-end"
    (+ common
       #("ask ava about her work"
         "ask beth about the first word"
         "ask ava about her pencil"
         "ask beth about the view"
         "go to cress lane"
         "ask joan what she asked"
         "go to fern road")
       display-tail)})
