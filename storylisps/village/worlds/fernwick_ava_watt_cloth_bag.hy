"Joan's duck sign makes way for a different welcome."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "ava-watt-cloth-bag")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      joan (v.fact "joan-fox")
      home (v.fact "fernwick-29-fern-road")
      road (v.fact "fern-road")
      kiosk (v.fact "school-brae-kiosk")
      paving "duck-welcome-paving"
      crate "duck-welcome-crate"
      sign "duck-welcome-sign"
      card "duck-welcome-card")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "hue") "blue")
             (= (get bag.fields "use") "shop")))
(assert (and (= (bag.one "owner") ava.id)
             (bag.allowed? "shift" ava.id)
             (bag.allowed? "lend" ava.id)))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in beth.id (ava.targets "neighbor"))
             (in joan.id (ava.targets "neighbor"))
             (in ava.id (kiosk.targets "stewards"))))

(setv entry-room road.id
      anchor-facts #("ava-watt-cloth-bag" "ava-watt" "beth-knox" "joan-fox"
                     "fernwick-29-fern-road" "fern-road" "school-brae-kiosk"))

(defn sign-place [w] (at-item w sign))
(defn card-place [w] (at-item w card))
(defn bag-place [w] (at-item w bag.id))

(defn passage-state [w]
  (cond
    (in "test-clear" w.story)
      "The visitor tested the clear way after the sign was moved. The sign is no longer on the paving."
    (in "clear-paving" w.story)
      "The sign has been moved off the paving, but the visitor has not tested the way again."
    (in "try-passage" w.story)
      "The visitor tried to pass; the sign left too little room. It is still on the paving."
    True
      "Joan's sign stands on the paving. Nobody has tested the way past it yet."))

(defn arrival-state [w]
  (if (in "ava-arrives" w.story)
    "Ava arrived late with her blue cloth bag. She has a little time before going to the kiosk."
    "Ava has not arrived yet. Beth and Joan are preparing a welcome on Fern Road."))

(defn welcome-state [w]
  (cond
    (in "bag-end" w.story)
      "Ava has her bag back, with the welcome card inside."
    (in "return-bag" w.story)
      "The card is inside the bag, and Ava has the bag back."
    (in "slip-card" w.story)
      "The card is in Ava's bag; the visitor still has the bag."
    (in "borrow-bag" w.story)
      "Ava lent her bag to the visitor. The card has not been slipped inside."
    (in "choose-bag" w.story)
      "Ava agreed to lend her bag for the card. She has not handed it over yet."
    (in "crate-end" w.story)
      "The welcome card is on the crate. Joan has the sign."
    (in "lift-sign" w.story)
      "The card is on the crate, and Joan has lifted the sign away."
    (in "display-card" w.story)
      "The card is on the crate beside the sign."
    (in "choose-crate" w.story)
      "Beth and Ava chose the crate for the card. It has not been placed there yet."
    (in "discuss-welcome" w.story)
      "Ava has seen the sign. The card could go in her bag or be displayed on the crate."
    (in "write-card" w.story)
      "The visitor has written a welcome card, but Ava has not seen it."
    True
      "Beth and Joan want to welcome Ava; the card has not been written yet."))

(setv story-type
  (connected-story
    "The Ducks on Fern Road"
    road.id
    "A sign stands in the middle of Fern Road's paving: CLOSED FOR UNSEEN DUCKS. Joan Fox is trying not to laugh. Beth Knox, beside her, looks at the narrow space left for anyone passing. They had meant to surprise their neighbour Ava with a welcome, but Ava is late, and Joan's joke has arrived first."
    "Clear the way and help Beth and Joan make a welcome that suits Ava when she arrives."
    {"bag-end" #("welcome-in-bag" "Ava carries the welcome away inside her own bag.")
     "crate-end" #("welcome-on-crate" "The welcome stays in view on the crate while Ava is here.")}
    #(
      (Beat "duck-joke" "hear-ducks" joan.id
        "Joan puts a hand over her mouth. ‘There aren't any ducks. I thought Beth might try to find them before she saw the other side.’ Beth gives her a long look, then smiles despite herself. The cardboard sign stands on the paving between them. ‘I wanted Ava to have a laugh when she gets back,’ Joan says. ‘She's later than I expected.’"
        "Joan explained her duck joke." :pattern "ask ?thing about the ducks")

      (Beat "try-passage" "try-passage" beth.id
        "You try to step past the sign on the narrow side. Your boot catches its edge before you can get through, and the sign rocks. Beth catches it. ‘I thought there was room,’ she says, looking down at your feet. ‘There isn't, not with that in the middle.’ She sets it upright in the same place. The attempt has not cleared a way."
        "The first attempt to pass failed; the sign remains on the paving."
        :after #("duck-joke") :pattern "try the narrow way with ?thing")

      (Beat "clear-paving" "clear-paving" joan.id
        "‘All right,’ says Joan. ‘The ducks can move.’ At your suggestion she holds the empty crate steady while you lift the sign off the paving and set it on top. Its duck side still faces the road. A breeze rattles the cardboard against the wood, but it stays there. The space where your boot caught the sign is clear."
        "The visitor moved the sign from the paving to the crate."
        :after #("try-passage") :reveal #(#(sign crate))
        :pattern "clear the paving with ?thing")

      (Beat "test-clear" "test-clear" beth.id
        "Beth asks you to try the same way again. This time you can walk through without brushing the crate or turning sideways. She follows, her steps quiet on the paving. ‘That's better,’ she says. ‘I was looking at the sign, not at the space beside it.’ Joan gives the unseen ducks a bow and moves out of Beth's way."
        "The visitor and Beth tested the space after moving the sign."
        :after #("clear-paving") :pattern "test the clear way with ?thing")

      (Beat "turn-sign" "turn-sign" beth.id
        "You turn the sign over on the crate. On the back, Beth has written WELCOME, AVA in broad blue letters. Joan's ducks have left a faint line through the cardboard, but the words are easy to read. Beth smooths one corner with her palm. ‘I wanted her to see it all at once,’ she says. ‘I didn't want anyone to trip over it first.’"
        "The welcome side of the sign faces out on the crate."
        :after #("test-clear") :pattern "turn the sign with ?thing")

      (Beat "write-card" "write-card" joan.id
        "Joan brings a small blank card from her pocket and offers it to you. ‘Something Ava can keep, perhaps?’ With Joan's pencil you write, WELCOME BACK, AVA. WE'RE GLAD TO SEE YOU. Joan reads it, then hands you the card. ‘That's better than a duck,’ she says, though she sounds only partly sure. Beth watches the road for Ava."
        "The visitor wrote and now holds the welcome card."
        :after #("turn-sign") :reveal #(#(card "pack"))
        :pattern "write a welcome with ?thing")

      (Beat "ava-arrives" "watch-arrival" beth.id
        "Beth lifts a hand. Ava comes quickly along the road with her blue cloth bag in her left hand. ‘Sorry I'm late,’ she says softly. ‘I had to stop at home for my shop bag. I've only a little time before I go to the kiosk.’ She sees the welcome sign and stops. Joan's surprise has become a welcome in plain sight."
        "Ava arrived late with her bag and saw the sign."
        :after #("write-card") :reveal #(#(ava.id road.id) #(bag.id ava.id))
        :pattern "watch for ava with ?thing")

      (Beat "discuss-welcome" "discuss-welcome" ava.id
        "Ava's quick smile appears when Joan turns the sign just enough to show her the ducks. ‘I nearly missed them,’ Ava says. You show her the card without giving it up yet. She could take it in her bag, or leave it on the crate to enjoy while she stays. ‘Both sound nice,’ she says. ‘I don't need a big show.’"
        "Ava saw the card and considered two ways to keep the welcome."
        :after #("ava-arrives") :pattern "discuss the welcome with ?thing")

      (Beat "joan-joke" "recall-ducks" joan.id
        "Joan tells you how she wrote the duck side first, then asked Beth to letter the welcome on the back. ‘I thought the joke could wait in the road until Ava came,’ she admits. ‘It was a bad place to wait.’ She makes a small duck with her hand. ‘This one can fly, though. It doesn't need the paving.’"
        "Joan recalled making the joke and noticing its bad position."
        :after #("test-clear") :pattern "ask ?thing how the ducks began")

      (Beat "beth-letters" "hear-letters" beth.id
        "Beth describes the broad blue letters she made for Ava. ‘I wanted her to read them without having to come close,’ she says. ‘She's often moving when I see her, and she talks so softly that I sometimes miss her hello.’ Beth smiles. ‘Today I thought we could let the words do some of the calling for us.’"
        "Beth explained why she made the welcome letters broad."
        :after #("turn-sign") :pattern "ask ?thing about the letters")

      (Beat "ava-bag" "hear-bag" ava.id
        "‘It's my shop bag,’ Ava says. ‘Blue cloth, gray trim. I keep it at home when I'm not using it.’ She tells you it is light even when folded, and that she likes its firm grip. ‘I came back for it because I knew I'd want it today.’ She speaks softly, but her smile is easy to see."
        "Ava described her blue cloth shop bag."
        :after #("ava-arrives") :pattern "ask ?thing about her shop bag")

      (Beat "joan-words" "hear-words" joan.id
        "Joan says she wanted the card to be something Ava could keep after the moment on the road had passed. ‘I can make a duck out of almost anything,’ she says. ‘But I wanted the words to be clear, too.’ She looks pleased with the small card. ‘You wrote what I meant, without making Ava stand through a long speech.’"
        "Joan explained why she wanted a card."
        :after #("write-card") :pattern "ask ?thing about the card")

      (Beat "choose-bag" "choose-bag" ava.id
        "Ava touches the blue cloth bag. ‘I'd like the card in here,’ she says. ‘Then I can find it again when I get to the kiosk.’ She offers to lend you the bag for a moment so you can slip the card inside. She still holds it; you have not taken it or moved the card. Beth folds her hands and waits."
        "Ava chose the bag and agreed to lend it; neither object has moved."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose the bag with ?thing")

      (Beat "borrow-bag" "borrow-bag" ava.id
        "Ava opens her hand and lends you her bag. The blue cloth is light against your arm, and the gray trim runs around its opening. ‘Please give it back before I go,’ she says. You have the card as well, but it is still outside the bag. Joan watches your hands and keeps her own little duck quiet."
        "Ava lent the actual cloth bag to the visitor."
        :after #("choose-bag") :reveal #(#(bag.id "pack"))
        :pattern "borrow the bag from ?thing")

      (Beat "slip-card" "slip-card" bag.id
        "You open the blue bag and slip the card inside, with the words facing up. The card rests flat against the cloth. Ava leans near enough to see where it went, then steps back. ‘I'll read it again later,’ she says. You still hold her bag. The sign remains on the crate, and the paving is clear beside it."
        "The visitor placed the card inside Ava's bag."
        :after #("borrow-bag") :carry #(bag.id card)
        :reveal #(#(card bag.id)) :pattern "slip the card into ?thing")

      (Beat "return-bag" "return-bag" ava.id
        "You return the bag to Ava, who takes its firm grip in her left hand. The welcome card goes with it, inside the bag; it is no longer lying out where a passerby can read it. Ava gives the bag a small lift. ‘There,’ she says. ‘I'll have your words with me when I open it at the kiosk.’"
        "The visitor returned the bag, with the card inside, to Ava."
        :after #("slip-card") :carry #(bag.id) :reveal #(#(bag.id ava.id))
        :pattern "return the bag to ?thing")

      (Beat "bag-end" "finish-bag" ava.id
        "Ava looks from Joan to Beth. ‘I was sorry to be late,’ she says, ‘but I'm glad you waited.’ Beth points out the welcome letters, and Joan gives the unseen ducks one last wave. Ava laughs softly. She holds her bag close, with the card inside, and has time for a quiet hello before her walk to the kiosk."
        "Ava kept the card in her bag for later."
        :after #("return-bag") :pattern "finish the bag welcome with ?thing")

      (Beat "choose-crate" "choose-crate" beth.id
        "Beth suggests leaving the card on the crate for the time Ava can stay. ‘Then she can see it with the sign,’ she says. Ava likes that idea; she keeps her bag in her hand. You still hold the card, and the sign is still on the crate. Joan points to a clear space beside it, without moving either thing."
        "Ava and Beth chose the crate; the card and sign have not moved."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose the crate with ?thing")

      (Beat "display-card" "display-card" crate
        "You lay the card on the crate beside the sign. The small words face up, while Beth's broad letters stand behind them. Ava bends to read your welcome. ‘I'm glad to see you, too,’ she says. A corner of the card lifts in the breeze, so she presses it flat with one finger. Her blue bag stays in her other hand."
        "The visitor placed the welcome card on the crate."
        :after #("choose-crate") :carry #(card) :reveal #(#(card crate))
        :pattern "display the card on ?thing")

      (Beat "lift-sign" "lift-sign" joan.id
        "Joan lifts the sign off the crate and holds it against her side. ‘The card should have a turn on its own,’ she says. With the sign gone, Ava can see the whole card without leaning around the cardboard. Beth places a finger near the card's edge until the breeze drops. The crate remains beside the clear paving."
        "Joan lifted the sign from the crate and holds it."
        :after #("display-card") :reveal #(#(sign joan.id))
        :pattern "give the card room with ?thing")

      (Beat "crate-end" "finish-crate" ava.id
        "Ava reads the card once more and lets her hand rest beside it. ‘I like seeing it here,’ she says. Beth stands at the side of the crate, and Joan holds the sign with the ducks facing herself. Ava keeps her own bag in her hand. For this little while, the card stays in view, and the road remains open."
        "The card remains visible on the crate while Ava stays."
        :after #("lift-sign") :pattern "finish the crate welcome with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ava.id home.id beth.id road.id joan.id road.id}
    :props {bag.id home.id paving road.id crate road.id sign paving card joan.id}
    :local {paving (Entity "feature" "the paving" #("paving")
                    "A part of the public paving beside the road.")
            crate (Entity "feature" "the welcome crate" #("crate")
                    "A small wooden crate beside the paving.")
            sign (Entity "feature" "the duck sign" #("sign")
                   "A cardboard sign with ducks on one side and a welcome on the other.")
            card (Entity "item" "the welcome card" #("card")
                   "A small card for Ava.")}
    :details {road.id "The paved road is open, with a gravel verge beside it."
              home.id "Ava's home stands on Fern Road."
              bag.id "A blue cloth bag, neither large nor small, with gray trim and a firm grip."}
    :aliases {ava.id #("ava") beth.id #("beth") joan.id #("joan")
              bag.id #("bag" "blue bag" "cloth bag")}
    :fixtures [paving crate sign]
    :open-holders {paving "on" crate "on" bag.id "in"}
    :answers {"where is the duck sign" sign-place
              "where is the welcome card" card-place
              "where is avas bag" bag-place
              "what happened on the paving" passage-state
              "has ava arrived" arrival-state
              "what is the welcome plan" welcome-state}
    :village v))

(setv common
  #("ask joan about the ducks"
    "try the narrow way with beth"
    "what happened on the paving"
    "where is the duck sign"
    "clear the paving with joan"
    "where is the duck sign"
    "test the clear way with beth"
    "turn the sign with beth"
    "where is the welcome card"
    "write a welcome with joan"
    "where is the welcome card"
    "where is avas bag"
    "has ava arrived"
    "watch for ava with beth"
    "has ava arrived"
    "where is avas bag"
    "discuss the welcome with ava"))

(setv bag-route
  #("choose the bag with ava"
    "what is the welcome plan"
    "where is avas bag"
    "borrow the bag from ava"
    "where is avas bag"
    "where is the welcome card"
    "slip the card into blue bag"
    "where is the welcome card"
    "where is avas bag"
    "return the bag to ava"
    "where is avas bag"
    "where is the welcome card"
    "finish the bag welcome with ava"))

(setv crate-route
  #("choose the crate with beth"
    "what is the welcome plan"
    "where is the welcome card"
    "display the card on crate"
    "where is the welcome card"
    "where is the duck sign"
    "give the card room with joan"
    "where is the duck sign"
    "finish the crate welcome with ava"))

(setv walkthroughs
  {"bag-end" (+ common bag-route)
   "crate-end" (+ common crate-route)})

(setv optional-walkthroughs
  {"bag-end"
    (+ common
       #("ask joan how the ducks began"
         "ask beth about the letters"
         "ask ava about her shop bag"
         "ask joan about the card")
       bag-route)})
