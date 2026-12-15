"An escaping card and a surprise at 23 Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-23-church-spinney-doormat")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "use") "wipe")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" ivo.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (and (in em.id (ivo.targets "parent"))
             (in nell.id (em.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (in "pear-tree-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("dovecote-23-church-spinney-doormat"
                     "dovecote-23-church-spinney"
                     "church-spinney" "ivo-daw" "em-daw" "nell-reed")
      card "spinney-card-card"
      board "spinney-card-board"
      tray "spinney-card-tray"
      stand "spinney-card-stand"
      envelope "spinney-card-envelope"
      flap "spinney-card-flap"
      pencil "spinney-card-pencil"
      ready #("catch-card" "wet-edge" "need-to-know" "lift-card" "weigh-plans"))

(defn card-place [w]
  (setv place (.get w.positions card)
        envelope-place (.get w.positions envelope))
  (cond
    (and (= place envelope) (= envelope-place em.id))
      "The card is inside the closed envelope in Em's hands."
    (and (= place envelope) (= (.get w.positions flap) envelope))
      "The card is inside the closed envelope on Church Spinney."
    (= place envelope) "The card is inside the open envelope on Church Spinney."
    True (at-item w card)))

(defn card-condition [w]
  (cond
    (in "lift-card" w.story)
      "The gray edge got wet on the board. Ivo lifted the card clear; the edge is drying."
    (in "wet-edge" w.story)
      "The gray edge is wet where Nell pressed it against the water on the board."
    (in "catch-card" w.story)
      "The card is on the dry end of the board. Water is at the other end."
    True
      "The card is on the paving, beside the board. Its gray edge has not touched the water on the board."))

(defn surprise-state [w]
  (cond
    (in "open-end" w.story)
      "Em has seen Ivo's picture of the doormat and the boots."
    (in "envelope-end" w.story)
      "Em has the closed envelope. They have not opened it in this scene."
    (in "need-to-know" w.story)
      "Ivo told Nell which side she could handle, but kept the picture for Em."
    True
      "Ivo wants Em to have a surprise. Nell does not yet know how to handle the card."))

(defn plan-state [w]
  (cond
    (in "envelope-end" w.story) "The closed envelope is with Em."
    (in "close-envelope" w.story) "The card is closed inside the envelope."
    (in "slide-card" w.story) "The card is in the envelope, but the flap is still open."
    (in "choose-envelope" w.story) "Ivo chose the envelope. The card has not been moved into it yet."
    (in "open-end" w.story) "The picture is on the stand for Em to see."
    (in "stand-card" w.story) "The picture is on the stand."
    (in "choose-open" w.story) "Ivo chose an open greeting. The card is still on the tray."
    (in "weigh-plans" w.story) "Ivo has heard both plans and has not chosen one."
    True "Ivo has not yet compared the two plans with Nell."))

(defn em-place [w]
  (if (= (.get w.positions em.id) street.id)
    "Em is on Church Spinney with Ivo and Nell."
    "Em is at home. Ivo and Nell are outside on Church Spinney."))

(defn pencil-place [w] (at-item w pencil))

(setv story-type
  (connected-story
    "Ivo's Boots on the Mat"
    street.id
    "A card slides across Church Spinney. Ivo makes a grab for it, but a breeze turns it toward the curb. Nell has a board ready; a little water from Ivo's bottle has spilled at one end. ‘Gray side down!’ he calls. ‘And please don't let Em see it yet!’ The wooden door of 23 Church Spinney is shut."
    "Catch Ivo's card, help Nell deal with its wet edge, and find a way to give Em the surprise."
    {"open-end" #("picture-on-stand" "The picture stays on the stand in the soft street light.")
     "envelope-end" #("picture-in-envelope" "The closed envelope goes home with Em.")}

    #(
      (Beat "catch-card" "catch-card" card
        "You catch the card by a corner before it reaches the curb and lay it on the dry end of Nell's board. Ivo lets out a long breath. The gray side is up, with two little pencil dots near one edge. The other end of the board has a dark patch where water from his bottle spilled."
        "The visitor caught the card and placed it on the board."
        :reveal #(#(card board))
        :pattern "catch ?thing by the corner")

      (Beat "wet-edge" "wet-edge" nell.id
        "‘Gray side down,’ Ivo says again. Nell turns the card as he asks and presses an edge against the board. The edge darkens at once. She lifts her hand. ‘Oh! The water was farther across than I thought.’ Ivo's smile goes. ‘I didn't see it either.’ The wet corner rests on the board, and neither of them pulls at it."
        "Nell followed Ivo's direction; the edge touched water."
        :after #("catch-card")
        :pattern "test the gray edge with ?thing")

      (Beat "need-to-know" "need-to-know" ivo.id
        "Ivo bends close to Nell. ‘The dots are on the back. You can touch there. Please don't turn it over for Em yet.’ Nell nods. ‘That's enough for me. I don't need to know what you've drawn; I do need to know which side I can hold.’ Ivo points to the dots, keeping his hand clear of the wet edge."
        "Ivo showed Nell where to hold without showing Em the picture."
        :after #("catch-card" "wet-edge")
        :pattern "ask ?thing what nell needs")

      (Beat "lift-card" "lift-card" card
        "You take the card at the two dots and lift it from the board. The damp corner bends, but stays whole. Nell slides a dry tray underneath, and you lower the card onto it, gray side up. Ivo watches the corner settle. ‘That's better,’ he says, very quietly. The water remains on the board, not on the tray."
        "The visitor moved the card with the wet edge onto the dry tray."
        :after #("catch-card" "wet-edge" "need-to-know")
        :reveal #(#(card tray))
        :pattern "lift ?thing onto the tray")

      (Beat "weigh-plans" "weigh-plans" nell.id
        "Nell points to a little stand and an envelope beside the tray. ‘We could set it up for Em to see at once, or close it in here for them to open later.’ Ivo considers the door. He had thought of hiding the card under the doormat, but he wants it dry, not under someone's boots. He asks you to help him choose."
        "Nell offered an open greeting or a closed envelope."
        :after #("catch-card" "wet-edge" "need-to-know" "lift-card")
        :pattern "compare the greetings with ?thing")

      (Beat "choose-open" "choose-open" ivo.id
        "‘Let's have Em see it outside,’ Ivo says. He holds his hands apart as if making a frame. ‘The stand can face us until they're ready.’ Nell moves the empty stand nearer the tray, leaving the card where it is. Ivo wants to watch Em's face when they see the picture, rather than wait while they open an envelope."
        "Ivo chose the open greeting; the card remains on the tray."
        :after ready :group "greeting-choice"
        :pattern "choose the open greeting with ?thing")

      (Beat "stand-card" "stand-card" card
        "You hold the dry part of the card and set it upright on the little stand. The picture faces Ivo and Nell, away from the door. Its damp corner hangs free instead of pressing against the wood. Ivo takes a step back, then another. ‘The boots are bigger than I meant,’ he says. Nell's mouth gives a little twitch."
        "The visitor moved the card from the tray to the stand."
        :after (+ ready #("choose-open"))
        :reveal #(#(card stand))
        :pattern "stand ?thing on the little stand")

      (Beat "angle-picture" "angle-picture" ivo.id
        "Ivo turns the card a little on its stand so the damp edge has air on both sides. He peers along the top. ‘Now the boots look as if they're going uphill.’ Nell peers too. ‘They may be in a hurry.’ Ivo grins, but leaves the card at that angle; he likes the small space it gives the wet corner."
        "Ivo set the card at an angle on the stand."
        :after (+ ready #("choose-open" "stand-card"))
        :pattern "angle the picture with ?thing")

      (Beat "call-open" "call-open" ivo.id
        "Ivo calls toward the house. The door opens, and Em comes out to join the others on Church Spinney. Ivo stands between them and the picture, his arms stretched wide. ‘Not quite yet!’ Em stops and raises both hands. ‘I'm looking at you,’ they say. Nell moves beside the stand, ready to turn it when Ivo asks."
        "Ivo called Em outside while keeping their view of the picture blocked."
        :after (+ ready #("choose-open" "stand-card" "angle-picture"))
        :reveal #(#(em.id street.id))
        :pattern "call em for the picture with ?thing")

      (Beat "open-end" "open-end" em.id
        "At your invitation, Ivo steps aside and Nell turns the stand. Em sees a cream oval with a gray edge, and two enormous boots resting on it. ‘That's our mat!’ they say. Ivo points to the tiny boat he has drawn inside each boot. Em leans close. ‘My boots have better trips than I do.’ Ivo laughs so hard he has to hold the stand."
        "Em saw the picture on the stand."
        :after (+ ready #("choose-open" "stand-card" "angle-picture" "call-open"))
        :pattern "invite ?thing to see the picture")

      (Beat "choose-envelope" "choose-envelope" ivo.id
        "Ivo picks the envelope plan. ‘I want Em to open it themselves,’ he says. ‘Then I can stand right next to them and still not give it away.’ Nell opens the empty envelope beside the tray. The card stays where it is. Ivo studies its damp corner and asks that it go in without folding the edge."
        "Ivo chose the envelope; the card remains on the tray."
        :after ready :group "greeting-choice"
        :pattern "choose the closed greeting with ?thing")

      (Beat "slide-card" "slide-card" nell.id
        "You steady the envelope while Nell lifts the card by its dry, dotted edge. Together you slide it inside without folding the wet corner. The envelope is wide enough for the card to lie flat. Ivo watches the opening until the picture is out of sight. The flap is still open, and Nell leaves her fingers clear of it."
        "Nell moved the card from the tray into the open envelope."
        :after (+ ready #("choose-envelope"))
        :reveal #(#(card envelope))
        :pattern "slide the card inside with ?thing")

      (Beat "close-envelope" "close-envelope" ivo.id
        "Ivo folds the flap over the opening and tucks its little tab into the slot. He does not press on the damp corner inside. Nell gives the envelope a small turn so the closed flap faces up. ‘No tape,’ Ivo says. ‘Em can open it without tearing anything.’ He holds it still for a moment, pleased with the neat edge."
        "Ivo closed the flap over the card."
        :after (+ ready #("choose-envelope" "slide-card"))
        :reveal #(#(flap envelope))
        :pattern "close the envelope with ?thing")

      (Beat "call-envelope" "call-envelope" ivo.id
        "Ivo calls toward the house, then puts one finger to his lips. Em comes outside and joins him on Church Spinney. ‘Is that for me?’ they ask, looking at the closed envelope. Ivo nods, but keeps his hands behind his back while Nell waits beside it. ‘You have to take it before you can find out,’ he says."
        "Ivo called Em outside to receive the closed envelope."
        :after (+ ready #("choose-envelope" "slide-card" "close-envelope"))
        :reveal #(#(em.id street.id))
        :pattern "call em for the envelope with ?thing")

      (Beat "envelope-end" "envelope-end" em.id
        "You give Em the closed envelope. They hold it by the edges and look at Ivo, who is trying not to jump. ‘It's not a request to pay,’ he says. Em gives the envelope a small, careful shake, then stops before anything inside can move much. ‘Good,’ they say. ‘My boots haven't got anything to pay with.’ Ivo puts both hands over his mouth as he laughs."
        "Em received the closed envelope; the card remains inside."
        :after (+ ready #("choose-envelope" "slide-card" "close-envelope" "call-envelope"))
        :reveal #(#(envelope em.id))
        :pattern "offer ?thing the closed envelope")

      (Beat "mat-story" "mat-story" ivo.id
        "Ivo points toward the shut door of number 23. ‘Our mat is cream, with a gray edge. It's plain, but I like the shape.’ He makes an oval in the air. ‘Em wipes their boots on it. I thought a picture of it would make them laugh.’ He glances at Nell. ‘The picture is the bit for Em.’"
        "Ivo described the mat and his idea for the picture."
        :pattern "ask ?thing about the mat")

      (Beat "spill-story" "spill-story" nell.id
        "Nell points to the dark end of the board. ‘I saw the bottle tip before you came over. I caught the bottle, but not all the water.’ She gives Ivo a quick smile. ‘It made a very small splash and a much larger face than I expected.’ Ivo opens his mouth wide to show you the face he made. Nell tries it too."
        "Nell described the spill she saw earlier."
        :pattern "ask ?thing about the spill")

      (Beat "ask-dots" "ask-dots" ivo.id
        "Ivo holds up two fingers. ‘I put the dots on the back so I'd know which way round it was without looking at the picture.’ He lowers his voice. ‘I nearly put them in a line, but then I thought two dots were enough.’ Nell counts his fingers with great care. ‘One. Two. I agree.’"
        "Ivo explained the two dots on the back of the card."
        :after #("catch-card")
        :pattern "ask ?thing about the dots")

      (Beat "ask-help" "ask-help" nell.id
        "Nell holds out her hands, palms up. ‘Tell me which part I may touch, and I can help without knowing every part of the surprise.’ She smiles at Ivo. ‘You can keep a secret from someone and still ask for help with it.’ Ivo looks at the two dots and then at her hands. ‘I can do that,’ he says."
        "Nell explained what information helps her."
        :pattern "ask ?thing how to help")

      (Beat "move-pencil" "move-pencil" pencil
        "You pick up the pencil from the paving and set it on the dry tray, away from the place where a card can rest. Ivo had dropped it when the breeze took the card. He rolls it once with a fingertip, then leaves it there. ‘It nearly went for a walk without me,’ he says. Nell watches it settle."
        "The visitor moved Ivo's pencil from the paving to the tray."
        :reveal #(#(pencil tray))
        :pattern "rescue ?thing from the paving")

      (Beat "ask-boots" "ask-boots" ivo.id
        "Ivo looks down at his own boots. ‘Mine are much smaller than Em's,’ he says. He puts them side by side and tries to make a neat oval around them with one finger in the air. ‘The mat is better at being an oval than I am.’ Nell makes an oval too; hers comes out rather like a pear."
        "Ivo compared his boots with Em's and drew an oval in the air."
        :pattern "ask ?thing about boots")
    )

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ivo.id street.id nell.id street.id em.id home.id}
    :props {mat.id home.id
            card street.id board street.id tray street.id stand street.id
            envelope street.id flap None pencil street.id}
    :local {
      card (Entity "feature" "the card" #("card")
        "Ivo's card has a picture on one side and two pencil dots on the gray back.")
      board (Entity "feature" "the board" #("board")
        "Nell's board has room at either end.")
      tray (Entity "feature" "the dry tray" #("tray" "dry tray")
        "A small tray with a flat surface.")
      stand (Entity "feature" "the little stand" #("stand" "little stand")
        "A small stand that can hold a card upright.")
      envelope (Entity "feature" "the envelope" #("envelope")
        "An envelope wide enough for Ivo's card.")
      flap (Entity "feature" "the envelope flap" #("flap" "envelope flap")
        "The envelope has a flap with a little tab.")
      pencil (Entity "feature" "the pencil" #("pencil")
        "Ivo's pencil has a blunt point.")}
    :fixtures [mat.id card board tray stand envelope flap pencil]
    :open-holders {board "on" tray "on" stand "on" envelope "in"}
    :holder-covers {envelope flap}
    :aliases {ivo.id #("ivo") em.id #("em") nell.id #("nell")
              mat.id #("doormat" "mat")}
    :answers {
      "where is the card" card-place
      "what happened to the card" card-condition
      "what is the surprise" surprise-state
      "what is the plan" plan-state
      "where is em" em-place
      "where is the pencil" pencil-place
      "where is the doormat" (fn [w] (at-item w mat.id))
      "what is the doormat like"
        (fn [w]
          "The doormat at 23 Church Spinney is a plain cream oval of coir with a gray edge. It is kept at the home and used for wiping.")
      "what does nell need"
        (fn [w]
          (if (in "need-to-know" w.story)
            "Ivo showed Nell the dots on the back, so she knows where she may hold the card."
            "Nell needs to know where she can hold the card without giving away Ivo's surprise."))}
    :village v))

(setv common
  #("ask ivo about the mat"
    "where is the card"
    "catch card by the corner"
    "where is the card"
    "test the gray edge with nell"
    "where is the card"
    "ask ivo what nell needs"
    "where is the card"
    "lift card onto the tray"
    "where is the card"
    "compare the greetings with nell"
    "where is the card"))

(setv walkthroughs
  {"open-end"
    (+ common
      #("choose the open greeting with ivo"
        "where is the card"
        "stand card on the little stand"
        "where is the card"
        "angle the picture with ivo"
        "where is the card"
        "call em for the picture with ivo"
        "where is the card"
        "invite em to see the picture"
        "where is the card"))
   "envelope-end"
    (+ common
      #("choose the closed greeting with ivo"
        "where is the card"
        "slide the card inside with nell"
        "where is the card"
        "close the envelope with ivo"
        "where is the card"
        "call em for the envelope with ivo"
        "where is the card"
        "offer em the closed envelope"
        "where is the card"))})

(setv optional-walkthroughs
  {"open-end"
    (+ #("ask ivo about the mat"
         "ask nell about the spill"
         "ask nell how to help"
         "rescue pencil from the paving"
         "where is the card"
         "catch card by the corner"
         "ask ivo about the dots"
         "test the gray edge with nell"
         "where is the card"
         "ask ivo what nell needs"
         "lift card onto the tray"
         "where is the card"
         "ask ivo about boots"
         "compare the greetings with nell")
       #("choose the open greeting with ivo"
         "where is the card"
         "stand card on the little stand"
         "where is the card"
         "angle the picture with ivo"
         "where is the card"
         "call em for the picture with ivo"
         "where is the card"
         "invite em to see the picture"
         "where is the card"))})
