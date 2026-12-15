"An answer has to get around the corner on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pio (v.fact "pio-kish")
      deniz (v.fact "deniz-lowe")
      huw (v.fact "huw-lang")
      lodge (v.fact "paddock-lodge")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      lane "clock-lane"
      card "pio-reply-card"
      parcel "pio-reply-parcel"
      patch "pio-reply-patch"
      stand "pio-reply-stand"
      tray "pio-reply-tray")

(assert (= (get pio.fields "pronouns") "he"))
(assert (= (get deniz.fields "pronouns") "they"))
(assert (and (in huw.id (pio.targets "neighbor"))
             (in deniz.id (pio.targets "neighbor"))))
(assert (lodge.allowed? "manage" pio.id))
(assert (in lane (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("pio-kish" "deniz-lowe" "huw-lang" "paddock-lodge"
                     "hazelcross-25-long-paddock" "long-paddock" "clock-lane"))

(defn card-place [w]
  (at-item w card))

(defn parcel-place [w]
  (at-item w parcel))

(defn reply-state [w]
  (cond
    (in "voice-reply" w.story)
      "Huw agreed to bring the parcel himself. That was his reply on Clock Lane."
    (in "card-reply" w.story)
      "Huw agreed that you could carry the parcel to Pio. That was his reply on Clock Lane."
    True
      "Huw hasn't given either reply yet."))

(defn plan-state [w]
  (cond
    (in "voice-choice" w.story)
      "You chose to tell Huw in person. The choice alone didn't move the card."
    (in "card-choice" w.story)
      "You chose to show Huw the card. The choice alone didn't hand it to him."
    (in "agree-reply" w.story)
      "Pio wants Huw to know that the parcel is needed on Long Paddock; no route has been chosen."
    True
      "Pio hasn't settled the message for Huw yet."))

(defn mistake-state [w]
  (if (in "mistake" w.story)
    "Pio thought he heard Huw say seat. Huw had called street; Deniz heard the rest, but the noise broke the call."
    "Pio has a card in his hand. The call hasn't been tried yet."))

(defn noise-state [w]
  (if (in "call-test" w.story)
    "Deniz tried the call and heard only part of Pio's reply through the clatter of the cart."
    "Deniz hasn't tested a reply across the noisy stretch yet."))

(defn arrival-state [w]
  (cond
    (in "parcel-tray" w.story)
      "The visitor set the parcel on the tray on Long Paddock."
    (in "huw-walk" w.story)
      "Huw came to Long Paddock with the parcel in his hand."
    (in "parcel-lent" w.story)
      "Huw handed the parcel to the visitor on Clock Lane."
    True
      "The parcel hasn't been brought to Long Paddock."))

(setv story-type
  (connected-story
    "Pio and the Lost Word"
    road.id
    "A cart rattles over the paving just as Huw calls from the turn into Clock Lane. Pio catches one word, waves a small card, and starts toward the curb. Deniz lifts a hand: ‘Wait. Was that seat or street?’ Huw has a parcel for Pio, but he has gone round the turn. The card in Pio's hand is already bending in the breeze."
    "Get a useful reply from Huw and bring the parcel to Pio on Long Paddock."
    {"card-end" #("parcel-on-tray" "The parcel rests on the tray, where Pio can reach it.")
     "voice-end" #("parcel-with-huw" "Huw stands beside Pio with the parcel in his hand.")}
    #(
      (Beat "mistake" "catch-mistake" pio.id
        "‘Seat,’ Pio says, and points toward the lodge. Deniz shakes their head. ‘I heard street.’ Pio turns to look back at the corner; the breeze catches his card and carries it out of his hand. It lands face down on a dry patch beside the path. ‘Oh,’ he says. ‘I was so busy hearing the word I wanted.’"
        "Pio got the word wrong and lost his card onto the patch."
        :reveal #(#(card patch))
        :pattern "catch the mistake with ?thing")

      (Beat "read-fall" "read-fall" deniz.id
        "Deniz crouches by the patch without lifting the card. A corner has turned up, enough to show Pio's large arrow and the word STREET. ‘That was his plan before the cart came,’ they say. ‘Huw called something about the parcel. I heard street, then the wheels covered the rest.’ Pio looks toward the turn, but Huw is no longer in sight."
        "Deniz saw the word on the fallen card and heard part of Huw's call."
        :after #("mistake")
        :pattern "read the fallen card with ?thing")

      (Beat "lift-card" "lift-card" pio.id
        "Pio asks you to lift the card for him and take it along if it will help. You pick it up by the dry corner; there is a little grit on the back but the arrow is clear. He holds out his palm against another gust while you turn it over. ‘It says where I need the parcel, not who should carry it,’ he says."
        "The visitor picked up Pio's card with his agreement."
        :after #("read-fall")
        :reveal #(#(card "pack"))
        :pattern "lift the card for ?thing")

      (Beat "call-test" "test-call" deniz.id
        "Deniz walks a few steps toward the turn and calls, ‘Who can bring it?’ Pio answers, but another cart clatters past. Deniz comes back with a disappointed smile. ‘I got “bring,” and then I got wheels.’ Pio tries a wave; from here it could mean almost anything. Neither of them can hear a useful answer by calling over the road."
        "A test call lost part of Pio's answer in the cart noise."
        :after #("lift-card")
        :pattern "test the call with ?thing")

      (Beat "agree-reply" "settle-message" pio.id
        "Pio holds his hand flat like the card. ‘Huw needs to know I want the parcel here on Long Paddock. Then please ask who can bring it.’ He points out a small tray he has set beside the path. ‘It can rest there if you carry it. Or Huw can bring it himself. I need an answer, not another guess.’"
        "Pio settled the message and the question for Huw."
        :after #("call-test")
        :pattern "settle the message with ?thing")

      (Beat "card-choice" "choose-card-route" pio.id
        "You offer to show Huw the card and ask whether you may carry the parcel back. Pio nods. ‘The arrow is easy to see, and you can tell him what the question is.’ He does not take the card from you. Deniz points along the paving toward the turn, where Clock Lane meets Long Paddock. The parcel is still with Huw."
        "The visitor chose to show Huw the card."
        :after #("agree-reply")
        :carry #(card)
        :group "reply-route"
        :pattern "choose the card route with ?thing")

      (Beat "offer-card" "show-card" huw.id
        "Huw stands on Clock Lane with a brown parcel under one arm. You show him Pio's card and pass it into his free hand. He turns the arrow toward the light and reads STREET. ‘Good. I called street, but that cart had a louder voice than I do.’ He keeps the card while you explain that Pio is waiting on Long Paddock."
        "Huw received and read Pio's card."
        :after #("card-choice")
        :carry #(card)
        :reveal #(#(card huw.id))
        :pattern "show the card to ?thing")

      (Beat "card-reply" "request-carry" huw.id
        "You ask whether you may carry the parcel back. Huw studies the folded ends, then nods. ‘Yes, please. Keep this side up; the paper inside is loose.’ He taps the upper face with one finger, careful not to cover the fold. The parcel is still under his arm. His answer is clear now that there is no cart between you."
        "Huw agreed that the visitor may carry the parcel."
        :after #("offer-card")
        :pattern "request the parcel from ?thing")

      (Beat "parcel-lent" "receive-parcel" huw.id
        "Huw brings the parcel out from under his arm and puts it in your hands, with the folded side up. It is light, but the contents shift when you tilt it. ‘There,’ he says. ‘A flat hand is better than a tight grip.’ He keeps Pio's card in his other hand. The way back follows Clock Lane to Long Paddock."
        "Huw handed the parcel to the visitor."
        :after #("card-reply")
        :reveal #(#(parcel "pack"))
        :pattern "receive the parcel from ?thing")

      (Beat "parcel-tray" "rest-parcel" pio.id
        "Back on Long Paddock, you lower the parcel onto Pio's tray, folded side up. The tray gives a small wooden knock, and the parcel settles without sliding. Pio bends to see the fold rather than opening it at once. ‘Huw said you could bring it? Good. I can work here for a moment before I take it on.’"
        "The visitor placed the parcel on Pio's tray."
        :after #("parcel-lent")
        :carry #(parcel)
        :reveal #(#(parcel tray))
        :pattern "rest the parcel beside ?thing")

      (Beat "card-end" "finish-card-route" pio.id
        "You tell Pio that Huw read the card and agreed to let you carry the parcel. Pio touches the edge of the tray and smiles at Deniz. ‘I nearly sent everyone to a seat that wasn't wanted.’ He lowers his voice. ‘The road will have to find its own chair.’ Deniz laughs, and the parcel stays on the tray."
        "Pio received Huw's reply; the parcel remains on the tray."
        :after #("parcel-tray")
        :pattern "finish the card route with ?thing")

      (Beat "voice-choice" "choose-voice-route" pio.id
        "You suggest leaving the card here and asking Huw in person to bring the parcel. Pio considers the turn, then agrees. ‘Tell him exactly where I am. I won't shout another answer at him.’ Deniz offers the little stand beside the path as a place for the card. You still hold it; nobody has set it down yet."
        "The visitor chose to ask Huw to bring the parcel."
        :after #("agree-reply")
        :carry #(card)
        :group "reply-route"
        :pattern "choose the voice route with ?thing")

      (Beat "park-card" "rest-card" deniz.id
        "You lay the card on the small stand, arrow upward. Deniz places a finger on its edge until you have it flat; the stand has a low lip and the card stays in place when they let go. Pio can see the word STREET from beside the tray. ‘I'll remember the right word this time,’ he says, watching you head for the turn."
        "The visitor left Pio's card face up on the stand."
        :after #("voice-choice")
        :carry #(card)
        :reveal #(#(card stand))
        :pattern "rest the card with ?thing")

      (Beat "voice-reply" "ask-huw-bring" huw.id
        "On Clock Lane, Huw has the parcel under one arm. You tell him Pio needs it on Long Paddock and ask if he can bring it himself. ‘Yes, I can,’ he says. ‘I thought the call had gone through, but I couldn't hear Pio answer.’ He shifts the parcel against his side and waits while you tell him where Pio is standing."
        "Huw agreed to bring the parcel himself."
        :after #("park-card")
        :pattern "ask ?thing to bring the parcel")

      (Beat "confirm-turn" "confirm-turn" huw.id
        "You point back toward the junction and describe Pio's tray beside the path. Huw repeats, ‘Long Paddock, by the tray,’ and gives a quick smile. ‘Not the lodge seat. I did say street.’ He keeps the parcel level against his side. You can both see the turn from here; the clatter has moved farther along the road."
        "Huw repeated the place and kept hold of the parcel."
        :after #("voice-reply")
        :pattern "confirm the turn with ?thing")

      (Beat "huw-walk" "send-huw-ahead" huw.id
        "Huw sets off around the corner toward Pio, carrying the parcel himself. You give him room at the turn and follow at your own pace. He keeps the folded side on top as he walks. From Clock Lane you can see him reach Long Paddock and stop beside Pio; he has not put the parcel on the tray."
        "Huw walked to Long Paddock with the parcel."
        :after #("confirm-turn")
        :reveal #(#(huw.id road.id))
        :pattern "send ?thing ahead")

      (Beat "voice-end" "finish-voice-route" pio.id
        "On Long Paddock, Huw holds out the parcel for Pio to see but keeps it in his own hands. You tell Pio what Huw said at the turn. Pio looks at the card on the stand and smiles. ‘I nearly sent everyone to a seat that wasn't wanted.’ He adds quietly, ‘The road will have to find its own chair.’"
        "Pio received Huw's reply; Huw still holds the parcel."
        :after #("huw-walk")
        :pattern "finish the voice route with ?thing")

      (Beat "lodge-detail" "ask-lodge" pio.id
        "Pio glances toward Paddock Lodge. ‘I help look after the place,’ he says. ‘Huw has a parcel of loose paper for me, and I wanted it out here where I can get at it.’ He smiles at the card in his hand. ‘I made an arrow so I wouldn't have to explain the place from the other end of the road.’"
        "Pio explained why he wants the parcel outside the lodge."
        :pattern "ask ?thing about the lodge")

      (Beat "noise-detail" "ask-noise" deniz.id
        "Deniz makes a small clattering sound with their tongue, then gives up and laughs. ‘The cart was much better at it. I heard street in Huw's first call, but not the words after it.’ They are careful to say what they heard then, not what Huw might be saying now. ‘That's why I stopped Pio from going after a seat.’"
        "Deniz described what they heard during Huw's first call."
        :after #("mistake")
        :pattern "ask ?thing about the noise")

      (Beat "stand-detail" "ask-stand" deniz.id
        "Deniz shows you the low lip on the little stand. ‘A flat card can rest here without covering the path,’ they say. They run a finger along the wood, stopping at the corner. ‘It won't answer a question, though. Someone still has to go round the turn and hear Huw.’ Their voice is warm, but the point is quite firm."
        "Deniz described the stand and the limit of a written arrow."
        :pattern "ask ?thing about the stand")

      (Beat "fold-detail" "ask-fold" huw.id
        "Huw shows you a fold with his hands, pressing an imaginary edge between finger and thumb. ‘I bind books,’ he says. ‘A good fold can hold papers together, but this parcel isn't a book yet.’ He lets his hands fall and looks toward the junction. ‘I wanted Pio to get the papers before the breeze had a chance to sort them.’"
        "Huw explained why the parcel is folded."
        :pattern "ask ?thing about the fold")

      (Beat "turn-detail" "ask-turn" pio.id
        "Pio points along Long Paddock to the junction. ‘Clock Lane joins us there. Once someone is round the turn, I can't count on seeing their face from here.’ He gives the paving an interested look. ‘I heard one word and made a whole plan around it. Next time I'll ask for the rest before I start walking.’"
        "Pio described the turn and his mistaken plan."
        :after #("mistake")
        :pattern "ask ?thing about the turn")
    )
    :rooms [road.id lane lodge.id home.id]
    :closed (if (= (get home.fields "access") "family") [home.id] [])
    :cast {pio.id road.id deniz.id road.id huw.id lane}
    :props {card pio.id parcel huw.id patch road.id stand road.id tray road.id}
    :local {card (Entity "item" "the arrow card" #("card" "arrow card")
                   "A small card with STREET and a large arrow on its face.")
            parcel (Entity "item" "the brown parcel" #("parcel" "brown parcel")
                     "A light parcel with folded paper at its ends.")
            patch (Entity "feature" "the dry patch" #("patch" "dry patch")
                    "A dry patch beside the paved path.")
            stand (Entity "feature" "the little stand" #("stand" "little stand")
                    "A small wooden stand with a low lip.")
            tray (Entity "feature" "the wooden tray" #("tray" "wooden tray")
                   "A shallow wooden tray beside the path.")}
    :fixtures [card parcel patch stand tray]
    :open-holders {patch "on" stand "on" tray "on"}
    :details {pio.id "Pio Kish has a warm voice and a quick smile."
              deniz.id "Deniz Lowe has a warm voice and a quick smile."
              huw.id "Huw Lang speaks in a low voice."
              road.id "Long Paddock is paved. Clock Lane meets it at the turn."
              lane "Clock Lane meets Long Paddock at the turn."}
    :aliases {pio.id #("pio") deniz.id #("deniz") huw.id #("huw")}
    :answers {"where is the card" card-place
              "where is the parcel" parcel-place
              "what did huw say" reply-state
              "what is the plan" plan-state
              "what did pio mistake" mistake-state
              "what did deniz hear" noise-state
              "how did the parcel arrive" arrival-state}
    :village v))

(defn observed [commands]
  (tuple (sum (lfor command commands
                    [command "where is the card" "where is the parcel"])
              [])))

(setv common
  (+ #("ask pio about the lodge" "where is the card" "where is the parcel")
     (observed #("catch the mistake with pio"
                 "read the fallen card with deniz"
                 "lift the card for pio"
                 "test the call with deniz"
                 "settle the message with pio"))))

(setv walkthroughs
  {"card-end"
   (+ common
      (observed #("choose the card route with pio"
                  "go to clock lane"
                  "show the card to huw"
                  "request the parcel from huw"
                  "receive the parcel from huw"
                  "go to long paddock"
                  "rest the parcel beside pio"
                  "finish the card route with pio")))
   "voice-end"
   (+ common
      (observed #("choose the voice route with pio"
                  "rest the card with deniz"
                  "go to clock lane"
                  "ask huw to bring the parcel"
                  "confirm the turn with huw"
                  "send huw ahead"
                  "go to long paddock"
                  "finish the voice route with pio")))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      (observed #("ask deniz about the noise"
                  "ask deniz about the stand"
                  "ask pio about the turn"
                  "choose the card route with pio"
                  "go to clock lane"
                  "ask huw about the fold"
                  "show the card to huw"
                  "request the parcel from huw"
                  "receive the parcel from huw"
                  "go to long paddock"
                  "rest the parcel beside pio"
                  "finish the card route with pio")))})
