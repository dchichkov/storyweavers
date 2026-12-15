"A small hat and a sign on Cress Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "lake-flint-rain-hat")
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      street (v.one home.id "street")
      card "flint-rain-direction-card"
      rail "flint-rain-rail"
      board "flint-rain-board"
      stand "flint-rain-covered-stand")

(assert (= (hat.one "owner") lake.id))
(assert (and (hat.allowed? "lend" lake.id)
             (= (hat.attribute "base") "nylon")))
(assert (= (get lake.fields "pronouns") "they"))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in "school-brae" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("lake-flint-rain-hat" "lake-flint" "sam-flint"
                     "hal-amin" "fernwick-23-cress-lane" "cress-lane"))

(defn hat-place [w]
  (at-item w hat.id))

(defn card-place [w]
  (at-item w card))

(defn board-place [w]
  (at-item w board))

(defn promise-state [w]
  (cond
    (in "extend-choice" w.story)
      "Lake has agreed that Hal may keep the hat until he has finished the arrow and walked to the library door."
    (in "return-hat" w.story)
      "Lake asked for the hat back, and Hal returned it to them."
    (in "return-choice" w.story)
      "Lake has asked for the hat back. Hal has not returned it yet."
    (in "promise" w.story)
      "Lake lent Hal the hat until they came back to Cress Lane. They have come back, and the old loan is due."
    True
      "Lake and Hal have not yet explained their promise to you."))

(defn arrow-state [w]
  (cond
    (in "board-end" w.story)
      "Sam has drawn the arrow on the card while it rests on the board."
    (in "draw-arrow" w.story)
      "Hal has drawn the arrow on the card at the covered stand."
    (in "read-card" w.story)
      "You saw the word LIBRARY on the card. At that time the arrow was still missing."
    True
      "You have not yet read the card."))

(defn rain-state [w]
  (cond
    (in "test-edge" w.story)
      "Sam saw a drop reach the edge of the card. The mark it left showed that the rail did not keep that edge dry."
    (in "catch-card" w.story)
      "The card is resting on the rail, but Sam has not yet tested its edge."
    True
      "Sam has not yet set the card on the rail."))

(setv story-type
  (connected-story
    "Lake and the Rain Hat Promise"
    street.id
    "A gust lifts a card out of Sam's hand on Cress Lane. Hal reaches for it, and the small tan hat he is holding over his head tips sideways. Lake calls, ‘That's my hat! You're back too late!’ Rain taps the paving. Sam catches one corner of the card, but the other is already slipping toward the curb."
    "Help Lake and Hal settle the hat loan and finish a sign for the library."
    {"board-end" #("hat-returned" "Lake has their hat back. The finished card rests on Sam's board.")
     "stand-end" #("loan-extended" "Hal still has the hat by Lake's agreement. The finished card rests at the covered stand.")}
    #(
      (Beat "call-sam" "call-sam" sam.id
        "‘The card first!’ Sam calls, holding one corner against the gust. Lake stops short beside them, boots on the wet paving. Hal has one hand above his head, holding the little hat by its round edge; his other hand is empty. Sam tips their head toward you. ‘Can you catch the loose side? I'll hold on until you're ready.’"
        "Sam asked you to catch the loose side of the card."
        :pattern "call to ?thing")

      (Beat "catch-card" "catch-card" sam.id
        "You catch the loose side before it reaches the curb. Sam lets go when you have a grip, and you set the card flat on the low rail beside them. Its corners lift, then settle. ‘Good catch,’ Sam says. Rain ticks against the wood. The card is in the open, but for the moment nobody has to chase it."
        "You caught the card and set it on the rail."
        :after #("call-sam")
        :reveal #(#(card rail))
        :pattern "catch the card with ?thing")

      (Beat "hal-mistake" "hal-mistake" hal.id
        "Hal lowers his free hand and gives Lake a nervous smile. ‘I thought you said I could keep the hat until I finished the sign. I haven't even drawn the arrow.’ Lake shakes their head so hard that their hair swings. ‘I said until I came back!’ Hal looks at them, then at the card. ‘Oh. I got that wrong.’"
        "Hal understood he had not remembered the loan correctly."
        :after #("catch-card")
        :pattern "hear the mistake from ?thing")

      (Beat "promise" "hear-promise" lake.id
        "‘I lent it to Hal when he came out with the card,’ Lake says. ‘I went up the lane with Sam. I said I'd want it when I came back.’ They hold out an empty hand, then let it fall. ‘I want to walk in the rain too.’ Hal nods. ‘You did say that. I should have listened better.’"
        "Lake explained when the loan was due."
        :after #("hal-mistake")
        :pattern "hear the promise from ?thing")

      (Beat "test-edge" "test-edge" sam.id
        "Sam touches the rail beside the card. ‘I thought this edge would stay dry for a minute.’ A drop slides off their finger and leaves a dark spot on a corner. Sam lifts their hand at once. ‘Well, it didn't.’ Lake leans close to see the spot. The word on the card is still clear, but the open rail is not much shelter."
        "Sam's test showed rain reaching the card."
        :after #("promise")
        :pattern "test the rail with ?thing")

      (Beat "read-card" "read-card" hal.id
        "Hal bends to read without touching the card. ‘LIBRARY,’ he says softly. ‘I was going to add an arrow for the people coming to our meeting. The door is along this side of the lane, and I don't want them passing it in the rain.’ He points to the blank space beside the word. ‘That was where I stopped to borrow the hat.’"
        "Hal showed you the blank space for the arrow."
        :after #("test-edge")
        :pattern "read the sign with ?thing")

      (Beat "discuss" "weigh-plans" lake.id
        "Lake looks from Hal to Sam. Sam says, ‘I have a board. We can make a dry place for the card and I'll draw the arrow if Hal gives the hat back.’ Hal adds, ‘Or, Lake, you could lend it to me a little longer. I could use the covered stand and draw it myself.’ Lake takes a breath. ‘I'll choose.’"
        "Lake heard a return plan and a longer-loan plan."
        :after #("read-card")
        :pattern "weigh the plans with ?thing")

      (Beat "return-choice" "choose-return" lake.id
        "‘I'd like it back now,’ Lake says. ‘I promised Sam I'd show them how far I can walk along the wet curb.’ Sam grins. ‘I can do the arrow before we go.’ Hal looks disappointed, but nods to Lake. ‘It's yours. I'll give it back.’ He still has the hat in his hand above his head; the choice has not moved it."
        "Lake chose to have the hat returned now."
        :after #("discuss")
        :group "hat-choice"
        :pattern "choose the return with ?thing")

      (Beat "return-hat" "return-hat" hal.id
        "Hal lowers the hat and offers it to Lake by the edge. They take it with both hands and settle it on their head. The tan cap sits low over their eyes until they push it back a little. ‘There,’ Lake says. Hal lets the rain touch his hair and laughs. ‘I can still point out the way from here.’"
        "Hal returned the actual hat to Lake."
        :after #("return-choice")
        :reveal #(#(hat.id lake.id))
        :pattern "return the hat with ?thing")

      (Beat "lend-board" "lift-board" sam.id
        "Sam brings out the dry board they have been holding at their side. ‘Take this end,’ they say. You lift it from them, feeling the light wood shift in your hands. There is room for the card on its flat face. Sam points to the rail. ‘Set it there with the high edge toward the rain. Then we'll have a place to write.’"
        "Sam gave you the board to set on the rail."
        :after #("return-hat")
        :reveal #(#(board "pack"))
        :pattern "lift the board with ?thing")

      (Beat "mount-board" "mount-board" sam.id
        "You set the board across the rail, turning its high edge toward the rain as Sam suggested. Sam presses one corner and finds that it does not wobble. The card is still beside it on the rail. ‘Now slide the card up here,’ Sam says. Lake peers from under the hat. ‘Can I watch the arrow go on?’"
        "You set the board on the rail."
        :after #("lend-board")
        :carry #(board)
        :reveal #(#(board rail))
        :pattern "set the board with ?thing")

      (Beat "secure-card" "secure-card" card
        "You lift the card by its dry edge and slide it onto the board. The board's lip holds the lower corners. Sam keeps a hand close while you let go, then gives the board a little tap; the card stays where it is. ‘That's better,’ they say. The dark spot is still on one corner, away from the blank space."
        "You moved the card from the rail onto the board."
        :after #("mount-board")
        :reveal #(#(card board))
        :pattern "secure ?thing on the board")

      (Beat "board-end" "finish-board" sam.id
        "Sam takes out a piece of chalk and draws a broad arrow beside LIBRARY. Hal points along the lane, and Sam gives the arrow one more short stroke in that direction. Lake leans in to see, their hat brim almost touching Sam's arm. ‘It looks like it means it,’ they say. The card stays on the board as the rain taps its raised edge."
        "Sam finished the arrow on the card on the board."
        :after #("secure-card")
        :pattern "finish the board sign with ?thing")

      (Beat "extend-choice" "choose-extension" lake.id
        "Lake watches Hal try to keep the little hat above his head with one hand. ‘All right,’ they say, ‘you can keep it a bit longer. But ask me, don't just decide.’ Hal's shoulders drop. ‘May I borrow it longer, please?’ Lake nods. The hat stays with Hal; Lake's answer changes the loan, not the hat's position."
        "Lake agreed to a longer loan."
        :after #("discuss")
        :group "hat-choice"
        :pattern "choose a longer loan with ?thing")

      (Beat "set-limit" "set-limit" lake.id
        "‘Until you've drawn the arrow and walked to the library door,’ Lake says. ‘Then give it back to me there.’ Hal repeats the end of the promise and Lake nods. Sam points to the low stand with a clear cover and an open front. ‘The card can go there. You can reach it without taking off the hat.’"
        "Lake and Hal set the end of the longer loan."
        :after #("extend-choice")
        :pattern "set the new time with ?thing")

      (Beat "shelter-card" "shelter-card" card
        "You pick up the card from the rail and slide it through the open front of the covered stand. It lies flat under the clear cover, with the blank space within reach. Rain makes tiny sounds above it. Hal bends to look. ‘I can see it and reach it,’ he says. Lake watches the card instead of the hat for a moment."
        "You moved the card from the rail to the covered stand."
        :after #("set-limit")
        :reveal #(#(card stand))
        :pattern "shelter ?thing at the stand")

      (Beat "draw-arrow" "draw-arrow" hal.id
        "Hal holds the hat above his head with one hand and reaches into the stand with the other. His chalk makes a short, pale scrape, then another. The arrow points along Cress Lane toward the library door. ‘I nearly put it the other way,’ he says. Lake points at the door. ‘That way!’ Hal adds a broad point where they indicate."
        "Hal drew the arrow on the sheltered card."
        :after #("shelter-card")
        :pattern "draw the arrow with ?thing")

      (Beat "stand-end" "finish-stand" lake.id
        "Lake reads the word and follows the arrow with one finger in the air. ‘Now people will know,’ they say. Hal keeps the hat above his head; he has not yet walked to the library door, where he promised to return it. Sam gives the stand a gentle tap. The finished card stays under its clear cover, visible from the lane."
        "The sign is finished and Hal still has the hat under the new loan."
        :after #("draw-arrow")
        :pattern "finish the covered sign with ?thing")

      (Beat "rain-memory" "recall-rain" sam.id
        "Sam holds up the finger they used to test the rail. ‘I was sure that corner would stay dry. One drop showed me I was wrong.’ They rub the finger on their sleeve and smile at Lake. ‘A small test, and a small wet spot. I'm glad I didn't wait until the whole card was wet to change my mind.’"
        "Sam recalled the wet edge of the card."
        :after #("test-edge")
        :pattern "recall the drop with ?thing")

      (Beat "hat-fit" "discuss-fit" lake.id
        "Lake makes a round shape with their hands. ‘The edge goes all the way around. I like it better than getting rain in my eyes.’ They tilt their head and look up at the sky. ‘It doesn't cover all of me, though. My boots still get wet, and that's the part I like best.’ Sam laughs at that."
        "Lake described their hat and their wish for a wet walk."
        :after #("promise")
        :pattern "discuss the fit with ?thing")

      (Beat "card-memory" "recall-card" hal.id
        "‘I wrote LIBRARY before I asked for the hat,’ Hal says. ‘There was still a space for an arrow. I remember that part because I had the chalk ready and then saw the rain.’ He smiles at Lake. ‘I should have remembered your words as well as I remembered where I left the space.’ Lake gives him a small nod."
        "Hal recalled what he had written before borrowing the hat."
        :after #("read-card")
        :pattern "recall the writing with ?thing")

      (Beat "sam-idea" "discuss-board" sam.id
        "‘A board gives the card a firm place to lie,’ Sam says, holding their palms flat. ‘The raised edge can take some of the rain. It won't make the card into a roof, but it gives us room to draw.’ They glance toward Lake. ‘If Lake wants the hat back, I can take a turn with the chalk.’"
        "Sam explained what the board could do."
        :after #("test-edge")
        :pattern "discuss the board with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lake.id street.id sam.id street.id hal.id street.id}
    :props {hat.id hal.id
            card sam.id
            rail street.id
            board sam.id
            stand street.id}
    :local {card (Entity "feature" "direction card" #("card")
                   "A small card with LIBRARY written across it.")
            rail (Entity "feature" "low rail" #("rail")
                   "A low wooden rail with room for a card or a board.")
            board (Entity "item" "dry board" #("board")
                    "A light board with a raised edge and room for a card.")
            stand (Entity "feature" "covered stand" #("stand")
                    "A low stand with a clear cover and an open front.")}
    :fixtures [hat.id card rail stand]
    :open-holders {rail "on" board "on" stand "on"}
    :aliases {lake.id #("lake")
              sam.id #("sam")
              hal.id #("hal")
              hat.id #("rain hat" "hat")}
    :answers {"where is lakes rain hat" hat-place
              "where is the card" card-place
              "where is the board" board-place
              "what was promised" promise-state
              "what is on the sign" arrow-state
              "what did sam see" rain-state}
    :village v))

(setv common
  #("call to sam"
    "where is the card"
    "catch the card with sam"
    "where is the card"
    "hear the mistake from hal"
    "hear the promise from lake"
    "what was promised"
    "test the rail with sam"
    "read the sign with hal"
    "what is on the sign"
    "weigh the plans with lake"))

(setv return-path
  #("choose the return with lake"
    "what was promised"
    "where is lakes rain hat"
    "return the hat with hal"
    "where is lakes rain hat"
    "what was promised"
    "where is the board"
    "lift the board with sam"
    "where is the board"
    "set the board with sam"
    "where is the board"
    "where is the card"
    "secure direction card on the board"
    "where is the card"
    "what is on the sign"
    "finish the board sign with sam"))

(setv extension-path
  #("choose a longer loan with lake"
    "what was promised"
    "set the new time with lake"
    "where is the card"
    "shelter direction card at the stand"
    "where is the card"
    "what is on the sign"
    "draw the arrow with hal"
    "what is on the sign"
    "where is lakes rain hat"
    "finish the covered sign with lake"))

(setv walkthroughs
  {"board-end" (+ common return-path)
   "stand-end" (+ common extension-path)})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("recall the drop with sam"
                "discuss the fit with lake"
                "recall the writing with hal"
                "discuss the board with sam")
       return-path)
   "stand-end"
    (+ common #("recall the drop with sam"
                "discuss the fit with lake"
                "recall the writing with hal"
                "discuss the board with sam")
       extension-path)})
