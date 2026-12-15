"Osman and Sena try two ways to keep a line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "osman-yildiz-pocket-tin")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      home (v.fact "gorsewell-25-haw-lane")
      lane (v.fact "haw-lane")
      whitepath (v.fact "whitepath")
      tray "tin-line-tray"
      card "tin-line-card"
      line "tin-line-pencil-line"
      stone "tin-line-stone"
      arrow "tin-line-arrow")

(assert (= (tin.one "owner") osman.id))
(assert (tin.allowed? "shift" osman.id))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (in whitepath.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("osman-yildiz-pocket-tin" "osman-yildiz"
                     "sena-yildiz" "gorsewell-25-haw-lane"
                     "haw-lane" "whitepath")
      p1 #("hear-phrase")
      p2 (+ p1 #("try-on"))
      p3 (+ p2 #("find-hidden"))
      p4 (+ p3 #("try-beside"))
      p5 (+ p4 #("rescue-card"))
      p6 (+ p5 #("learn-reason"))
      p7 (+ p6 #("test-stone")))

(defn tin-place [w]
  (at-item w tin.id))

(defn card-place [w]
  (at-item w card))

(defn line-visible [w]
  (if (= (.get w.positions tin.id) card)
    "The tin covers the pencil line on the card."
    "The pencil line on the card is visible."))

(defn card-weight [w]
  (cond
    (= (.get w.positions tin.id) card)
      "The tin is on the card, over the line."
    (= (.get w.positions stone) card)
      "The stone is on a corner of the card, clear of the line."
    True
      "Neither the tin nor the stone is on the card."))

(defn sena-meaning [w]
  (cond
    (in "learn-reason" w.story)
      "Sena first meant beside the line, so the line could be seen. After the card slid, she saw a reason to put the tin on it instead."
    (in "find-hidden" w.story)
      "Sena says she meant beside the line, not over it. She has not yet seen what the breeze will do to the card."
    (in "hear-phrase" w.story)
      "Sena said to keep the tin by the line. She has not yet explained which side of the line she meant."
    True
      "Sena has not yet explained her instruction."))

(defn wind-history [w]
  (if (in "try-beside" w.story)
    "When the tin was beside the card, a breeze lifted the card and sent it onto the pavement."
    "The card has not yet slid in the breeze."))

(setv story-type
  (connected-story
    "Sena's Line and Osman's Tin"
    lane.id
    "A card lifts at one corner on a tray outside 25 Haw Lane. Sena presses it down. ‘Keep the tin by the line,’ she tells Osman. He starts to lower his cream pocket tin, but pauses with it in his hand. A pencil line crosses the card. The breeze has a little more to say."
    "Try both readings of Sena's instruction, then help her and Osman leave the card and tin as they choose."
    {"cover-end" #("line-covered" "The tin rests over the line; a separate arrow remains in view.")
     "clear-end" #("line-clear" "The stone holds the card and the tin rests beside the visible line.")}
    #(
      (Beat "hear-phrase" "hear-phrase" sena.id
        "Sena keeps one finger on the card. ‘I drew a line for a little game,’ she says. ‘Dad has the tin. I said, keep it by the line, and he heard something I didn't mean.’ Osman raises his eyebrows. ‘I haven't put it anywhere yet.’ Sena asks you to watch what he does, rather than settle the question for them."
        "Sena asked the visitor to watch the two readings."
        :pattern "hear the phrase from ?thing")

      (Beat "try-on" "try-on" osman.id
        "‘By the line,’ Osman says quietly, ‘could mean right on it.’ He sets his own tin across the pencil stroke. The little oval box presses the card against the tray, and the lifted corner settles. He takes his hand away. ‘That will hold it,’ he says, pleased. Sena leans forward, then makes a small sound between a laugh and a cough."
        "Osman put his tin on the line."
        :after p1 :reveal #(#(tin.id card))
        :pattern "try the first reading with ?thing")

      (Beat "find-hidden" "find-hidden" sena.id
        "Sena points at the edge of the tin. ‘But where's my line?’ The box covers the stroke from one end to the other. She had meant the tin to sit beside it, leaving the line clear for the game. Osman bends to look. ‘Oh. I thought you wanted the card held down.’ He gives the tray a gentle tap; the card stays still."
        "Sena explained that she wanted the line visible."
        :after p2 :pattern "find the line with ?thing")

      (Beat "try-beside" "try-beside" osman.id
        "At your suggestion Osman lifts his tin and sets it on the tray beside the card. The whole line appears. ‘There,’ says Sena. Before she can point along it, a breeze catches the card. It slides off the tray and lands on the pavement. Osman reaches too late. ‘I was pleased with myself a moment ago,’ he says, looking down."
        "The line came into view, but the card slid onto the pavement."
        :after p3 :reveal #(#(tin.id tray) #(card lane.id))
        :pattern "try the other reading with ?thing")

      (Beat "rescue-card" "rescue-card" card
        "You pick up the card from the pavement and lay it flat on the tray again. The pencil stroke is still there. Osman lifts his tin from the tray and keeps it in his hand while you settle the card. Sena catches the corner with one finger. ‘I didn't expect it to go quite so quickly,’ she says, brushing a little grit away."
        "The visitor returned the card; Osman picked up his tin."
        :after p4 :reveal #(#(card tray) #(tin.id osman.id))
        :pattern "rescue ?thing from the pavement")

      (Beat "learn-reason" "learn-reason" sena.id
        "‘The line is where we aim,’ Sena says. She traces a little way above it without touching the card. ‘I wanted Dad to see all of it before we start.’ She glances at the corner under her finger. ‘But I don't want to chase the card down Haw Lane. Maybe his way was better than I thought.’ Osman smiles, but waits for her to finish."
        "Sena thought the visible line important but changed her mind about the wind."
        :after p5 :pattern "uncover the reason with ?thing")

      (Beat "test-stone" "test-stone" stone
        "You lift the small stone from the pavement and try its weight in your palm. It is not much larger than the end of your thumb. You set it back where it was. Sena studies the corner of the card. ‘That might hold just the edge,’ she says. Osman turns his tin in his hand. ‘And we could still put this beside it.’"
        "The visitor found a possible weight for the card."
        :after p6 :pattern "test the weight of ?thing")

      (Beat "cover-choice" "cover-choice" sena.id
        "‘Let's use Dad's way,’ Sena says. ‘The tin can hold the middle. We can make another arrow to show where the line points.’ Osman nods and brings his hand toward the tray, but waits. The tin is still in his hand and the card is still under Sena's finger. She wants to see the new arrow before the game begins."
        "Sena chose the tin over the line, with a separate arrow."
        :after p7 :group "tin-line-choice"
        :pattern "choose the covered line with ?thing")

      (Beat "cover-place" "cover-place" osman.id
        "Osman lowers the tin onto the card, across the line, and Sena takes her finger away. The card stays flat on the tray. The breeze moves a loose edge of her sleeve but not the card. ‘Now we've lost the line again,’ he says. ‘I know,’ Sena replies. ‘Give me a moment with the spare strip.’ The cream top of the tin catches the soft light."
        "Osman placed his tin over the line again."
        :after (+ p7 #("cover-choice"))
        :reveal #(#(tin.id card))
        :pattern "set the tin across with ?thing")

      (Beat "cover-arrow" "cover-arrow" sena.id
        "Sena takes a spare strip of paper and draws an arrow on it. She places it on the rim of the tray, pointing the way the covered line runs. You stand back and follow it with your eye. ‘Not as long as my line,’ she says, ‘but we can see which way to aim.’ Osman turns the tray a little so they can both see the arrow."
        "Sena made a separate arrow on the tray."
        :after (+ p7 #("cover-choice" "cover-place"))
        :reveal #(#(arrow tray))
        :pattern "make the spare arrow with ?thing")

      (Beat "cover-end" "cover-end" osman.id
        "Osman looks along the little arrow, then makes a great show of closing one eye. Sena laughs. ‘You don't have to be that exact.’ He opens both eyes and shifts his boots instead of touching the tray. The card stays under the tin, and the arrow points from the rim. ‘All right,’ he says. ‘You start, and I'll watch where you aim.’"
        "The covered card and separate arrow are ready for the game."
        :after (+ p7 #("cover-choice" "cover-place" "cover-arrow"))
        :pattern "start from the arrow with ?thing")

      (Beat "clear-choice" "clear-choice" sena.id
        "Sena looks from the stone to the line. ‘Let's keep the whole line,’ she says. ‘If the stone holds the corner, Dad's tin can go beside it.’ Osman agrees to place his tin when the card is ready. Neither the stone nor the tin has moved yet. Sena keeps her finger on the card and asks you to try the corner first."
        "Sena chose the visible line and a stone on the corner."
        :after p7 :group "tin-line-choice"
        :pattern "choose the clear line with ?thing")

      (Beat "clear-weight" "clear-weight" stone
        "You lift the stone again and place it on the near corner of the card. Sena slowly takes her finger away. The corner rises a little against the stone, then settles; the pencil line remains clear. ‘That's a better job than my finger,’ she says. Osman keeps the tin in his hand while you both watch the card through another breath of air."
        "The visitor placed the stone on the card's corner."
        :after (+ p7 #("clear-choice"))
        :reveal #(#(stone card))
        :pattern "weight the corner with ?thing")

      (Beat "clear-place" "clear-place" osman.id
        "Osman sets his tin on the tray beside the card, leaving a narrow space between the cream box and the paper. The stone stays on the corner, and the line is visible from end to end. He points along it without moving the tin. ‘This time the card has a friend of its own,’ he says. Sena gives the stone a pleased little nod."
        "Osman set his tin beside the weighted card."
        :after (+ p7 #("clear-choice" "clear-weight"))
        :reveal #(#(tin.id tray))
        :pattern "set the tin beside with ?thing")

      (Beat "clear-end" "clear-end" sena.id
        "Sena looks along her pencil line and puts one boot behind the other. ‘There. I can see the whole way.’ Osman steps aside to give her room, and she makes a small practice movement with her hand. The stone remains on the corner; the tin is beside the card. ‘Your turn after mine,’ she tells him. He answers, ‘I'll be watching.’"
        "The weighted card and visible line are ready for the game."
        :after (+ p7 #("clear-choice" "clear-weight" "clear-place"))
        :pattern "start along the line with ?thing")

      (Beat "osman-wish" "osman-wish" osman.id
        "‘I wanted to help before the card blew away,’ Osman says. ‘Sena had her hands full, and that little tin has a good weight for its size.’ He gives a quick smile. ‘I can be too quick to think I've understood. Ask me for a place and I'll often see one before I've asked what you need it for.’"
        "Osman explained why he wanted to help quickly."
        :after p1 :pattern "hear the first thought of ?thing")

      (Beat "tin-story" "tin-story" osman.id
        "Osman says the pocket tin is his. Its plain cream top has no mark to show which way it faces, and its round edge fits neatly in his hand. He usually keeps it on a shelf at home. ‘If you want to borrow it, ask me,’ he says. ‘For this game I'm happy to be the one who moves it.’"
        "Osman described his tin and offered to move it himself."
        :after p1 :pattern "hear the tin story from ?thing")

      (Beat "line-purpose" "line-purpose" sena.id
        "Sena holds out a hand and points along an imaginary stroke in the air. ‘The game is to aim the same way twice. If I can see the line, I don't have to guess which way it goes.’ She grins at Osman. ‘He says he can remember it after one look. I want to see if he really can.’"
        "Sena explained the line's part in her game."
        :after p6 :pattern "hear the game from ?thing")

      (Beat "wind-memory" "wind-memory" sena.id
        "‘That was a quick little trip,’ Sena says, remembering the card sliding from the tray. She moves two fingers through the air to show its path, ending at the pavement. ‘I was watching the line appear and didn't see the corner lift until it was too late.’ Osman says he saw the corner first, but couldn't catch it in time."
        "Sena described the earlier slide."
        :after p4 :pattern "trace the slide with ?thing")

      (Beat "edge-talk" "edge-talk" osman.id
        "Osman holds his thumb and finger a short way apart. ‘A corner only needs a little weight,’ he says. ‘The middle needs more room, but it gives the card less chance to lift.’ He looks at Sena. ‘You drew the line, so tell me which part you want to see.’ She says she likes having more than one way to make it work."
        "Osman compared the corner and the middle."
        :after p7 :pattern "compare the edges with ?thing")

      (Beat "arrow-talk" "arrow-talk" sena.id
        "‘An arrow doesn't have to be on the line to point the same way,’ Sena says. She points along the edge of the tray, then along the pavement beside it. ‘See? Those go the same way, even with a space between them.’ Osman tries the same gesture with both hands and makes the directions cross. Sena laughs and shows him again."
        "Sena showed how a separate arrow could point along the line."
        :after p6 :pattern "talk about an arrow with ?thing")
      )
    :rooms [lane.id whitepath.id home.id]
    :closed [home.id]
    :cast {osman.id lane.id sena.id lane.id}
    :props {tin.id osman.id
            tray lane.id
            card tray
            line card
            stone lane.id
            arrow None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray rests on the pavement.")
            card (Entity "feature" "the game card" #("card")
                   "A thin card has a pencil line across it.")
            line (Entity "feature" "the pencil line" #("line")
                   "A straight pencil line crosses the card.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, smooth stone fits in your palm.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "An arrow is drawn on a spare strip of paper.")}
    :fixtures [tin.id tray card line stone arrow]
    :open-holders {tray "on" card "on"}
    :holder-covers {card tin.id}
    :aliases {osman.id #("osman") sena.id #("sena")
              tin.id #("tin" "pocket tin")}
    :answers {"where is the tin" tin-place
              "where is the card" card-place
              "is the line visible" line-visible
              "what is holding the card" card-weight
              "what did sena mean" sena-meaning
              "what did the wind do" wind-history}
    :village v))

(setv q #("where is the tin" "where is the card"
          "is the line visible" "what is holding the card")
      common
      (+ #("hear the phrase from sena")
         q
         #("try the first reading with osman")
         q
         #("find the line with sena"
           "try the other reading with osman")
         q
         #("rescue card from the pavement")
         q
         #("uncover the reason with sena"
           "test the weight of stone"))
      cover-route
      (+ #("choose the covered line with sena")
         q
         #("set the tin across with osman")
         q
         #("make the spare arrow with sena"
           "start from the arrow with osman"))
      clear-route
      (+ #("choose the clear line with sena")
         q
         #("weight the corner with stone")
         q
         #("set the tin beside with osman")
         q
         #("start along the line with sena")))

(setv walkthroughs
  {"cover-end" (+ common cover-route)
   "clear-end" (+ common clear-route)}
  optional-walkthroughs
  {"cover-end"
    (+ common
       #("hear the first thought of osman"
         "hear the tin story from osman"
         "hear the game from sena"
         "trace the slide with sena"
         "compare the edges with osman"
         "talk about an arrow with sena"
         "go to whitepath"
         "go to haw lane")
       cover-route)})
