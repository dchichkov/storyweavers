"Three Taps and Two Cards"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "selma-kaur-cloth-bag")
      selma (v.fact "selma-kaur")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      mat "three-taps-mat"
      line "three-taps-line"
      red "three-taps-red-card"
      blue "three-taps-blue-card")

(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (bag.one "owner") selma.id)
             (bag.allowed? "shift" selma.id)
             (= (bag.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (= (get selma.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")))
(assert (in nila.id (mira.targets "sibling")))

(setv entry-room street.id
      anchor-facts #("selma-kaur-cloth-bag" "selma-kaur" "mira-kaur"
                     "nila-kaur" "coppermead-21-copper-way" "copper-way"))

(defn bag-place [w]
  (at-item w bag.id))

(defn card-places [w]
  (+ (at-item w red) " " (at-item w blue)))

(defn chosen-rule [w]
  (cond
    (in "choose-cards" w.story)
      "The final round counts cards: each card moved to the line counts once."
    (in "choose-sounds" w.story)
      "The final round counts taps: each sound counts, even when the same thing is tapped again."
    (in "set-choice" w.story)
      "Both players are ready to choose either a card count or a tap count. Neither rule has been chosen yet."
    True
      "There is no agreed rule for the final round yet."))

(defn count-state [w]
  (cond
    (in "sound-round" w.story)
      "The tap round came to three sounds. That is not a count of cards."
    (in "add-red" w.story)
      "The card round came to two: the blue card and the red card each counted once."
    (in "slide-blue" w.story)
      "The blue card has counted once. The red card has not yet been counted in this round."
    (in "false-count" w.story)
      "Mira first said three cards, but she had counted three taps on two cards. The final round has not yet produced a count."
    (in "hear-taps" w.story)
      "Mira made three taps. Nobody has settled the card count yet."
    True
      "The players have not yet shown you the taps."))

(defn waiting-state [w]
  (cond
    (in "slip-blue" w.story)
      "Both cards are in Selma's bag. She wants to clear them out before she uses it for shopping."
    (in "slip-red" w.story)
      "The red card is in Selma's bag. She will need to clear the game things out before shopping."
    (in "choose-sounds" w.story)
      "Selma agreed to the tap round, but the cards have not both gone into her bag yet."
    (in "return-bag" w.story)
      "Selma has her bag back; the cards stayed on the count line."
    True
      "Selma wants her bag for shopping after the game. She has not agreed to leave game things in it."))

(defn mistake-state [w]
  (cond
    (in "trace-tap" w.story)
      "Nila showed that the blue card was tapped twice. Mira's three was a count of taps, not three separate cards."
    (in "false-count" w.story)
      "Mira said three cards. Nila has asked to show her something about the taps."
    (in "hear-taps" w.story)
      "Three taps have sounded, but the players have not yet checked what the taps counted."
    True
      "The players have not yet shown you the count."))

(setv story-type
  (connected-story
    "Selma's Bag and the Third Tap"
    street.id
    "Tap, tap, tap. Mira calls, ‘Three!’ Nila says, ‘Only two!’ On a small mat on Copper Way lie a red card and a blue card. Selma has her brown cloth bag in her hand and wants to go shopping after the game. The sisters want one last round, but first they need to agree what the round will count."
    "Help the players find the mistake, agree a rule, and play the final round."
    {"card-end" #("cards-on-line" "The two cards remain on the line, and Selma has her bag.")
     "sound-end" #("cards-in-bag" "The two cards remain in Selma's bag on the mat.")}

    #((Beat "hear-taps" "hear-taps" mira.id
       "Mira taps the blue card twice with one finger, then taps the red card once. The quick sounds carry across the paving. ‘Three!’ she says again, pleased with the speed of it. Nila holds up two fingers. Selma smiles, but she doesn't say which answer is right. Mira asks you to count what she just did."
       "Mira made three taps on the two cards."
       :pattern "hear the taps from ?thing")

      (Beat "false-count" "false-count" mira.id
       "You try to count the cards by following Mira's finger. ‘One, two, three,’ she says with you. Nila bends close to the mat. ‘That can't be three cards. There are only two here.’ Mira looks at her hand, then at the cards. Your first attempt has counted the sounds instead of the cards; neither card has moved."
       "The first card count failed because it followed the taps."
       :after #("hear-taps")
       :pattern "count the cards with ?thing")

      (Beat "trace-tap" "trace-tap" nila.id
       "You point to the blue card for the first sound, then point to that same card for the second. Nila points to the red card for the third. ‘See? One of them got counted twice.’ Mira presses her lips together, then laughs. ‘My finger was faster than my eyes.’ Selma asks whether they want a last round with a clearer rule."
       "Nila showed why three taps did not mean three cards."
       :after #("false-count")
       :pattern "trace the repeated tap with ?thing")

      (Beat "try-line" "try-line" blue
       "You try to slide the blue card onto the pale count line beside the mat. Nila puts a finger lightly on its edge. ‘Wait. Are we counting cards this time, or sounds?’ You stop before the card crosses the line. Mira wants to start at once, but she can't answer Nila's question yet. The blue card remains on the mat."
       "The first move to the line failed before a rule was agreed."
       :after #("trace-tap")
       :pattern "try to slide ?thing to the line")

      (Beat "ask-bag" "ask-bag" selma.id
       "Selma listens to both sisters, then sets her own brown cloth bag on the mat, clear of the cards. ‘I can spare it for one round,’ she says. ‘I'd like it back for the shop afterward.’ The soft bag makes a useful edge between the cards and the line. Mira looks at it as if it might have another use too."
       "Selma placed her bag on the mat for the game."
       :after #("try-line")
       :reveal #(#(bag.id mat))
       :pattern "ask ?thing to lend the bag")

      (Beat "test-sound" "test-sound" mira.id
       "At Mira's request you tap the cloth bag once. It answers with a soft sound, quite different from the sharp tap of a finger on a card. Mira taps the bag twice more and grins. ‘Those were three sounds too.’ Nila agrees, but points out that a sound doesn't tell them how many cards are nearby. The bag stays on the mat."
       "The players heard that the bag can make a tap sound too."
       :after #("ask-bag")
       :pattern "test the soft sound with ?thing")

      (Beat "discuss-rules" "discuss-rules" nila.id
       "Nila wants each card counted only once, with the counted cards moved to the line. Mira likes the quick sound game and wants each tap counted, even when it lands on the same thing. ‘Those are two good games,’ Selma says, ‘but not the same game.’ Nila agrees to either one if everyone knows which count they are making."
       "Nila and Mira described two different final rounds."
       :after #("test-sound")
       :pattern "compare the two counts with ?thing")

      (Beat "set-choice" "set-choice" selma.id
       "Selma asks you to help the sisters settle on one rule before another count begins. For cards, move each card to the line once. For sounds, keep the cards in her bag and count three taps on its soft side. ‘Please choose with the players,’ she says. Mira and Nila each nod. The cards and bag stay where they are."
       "The players are ready to choose a rule without moving anything yet."
       :after #("discuss-rules")
       :pattern "settle the final choice with ?thing")

      (Beat "choose-cards" "choose-cards" nila.id
       "‘Cards, then,’ says Nila. ‘One move for each one, and we stop at the line.’ Mira agrees to watch the cards instead of following the tapping finger. Selma draws her hand back from the mat so you have room. The choice has not moved either card or the bag. Nila waits for you to begin with the blue card."
       "The players chose to count separate cards."
       :after #("set-choice")
       :group "final-rule"
       :pattern "choose cards with ?thing")

      (Beat "slide-blue" "slide-blue" blue
       "You slide the blue card from the mat to the pale count line. Its edge makes a faint scrape on the paving. ‘One card,’ Nila says, keeping her finger away this time. Mira points at the empty place it left on the mat and then at the line. ‘It doesn't get another turn just because I can tap it again.’"
       "The blue card moved to the line and counted once."
       :after #("choose-cards")
       :reveal #(#(blue line))
       :pattern "slide ?thing to the count line")

      (Beat "add-red" "add-red" red
       "You move the red card beside the blue one on the line. Mira says, ‘Two cards,’ and Nila says it with her. Mira taps the red card twice, then catches herself and laughs; both cards stay where you placed them. The extra taps make extra sounds, but they don't add another card to this round. Selma reaches toward her bag."
       "The red card joined the blue card; the card count is two."
       :after #("slide-blue")
       :reveal #(#(red line))
       :pattern "add ?thing beside the blue card")

      (Beat "return-bag" "return-bag" selma.id
       "Selma lifts her bag from the mat and takes it in her hand. No cards went inside it in this round. ‘Now I can go straight to the shop,’ she says. Nila leaves the two counted cards on the line so Mira can see them side by side. Mira looks from one card to the other and says, ‘Two, even if I tap all afternoon.’"
       "Selma took her bag back; both cards remain on the line."
       :after #("add-red")
       :reveal #(#(bag.id selma.id))
       :pattern "return the game bag to ?thing")

      (Beat "card-end" "card-end" mira.id
       "Mira gives the paving beside the line one last quiet tap. ‘That one doesn't count as a card either.’ Nila offers her the job of collecting the cards later, and Mira accepts. For now the red and blue cards remain side by side. Selma lifts her free hand in a little wave, ready to take her empty game bag shopping."
       "The card round ended with two cards visible on the line."
       :after #("return-bag")
       :pattern "finish the card round with ?thing")

      (Beat "choose-sounds" "choose-sounds" mira.id
       "‘Sounds!’ Mira says, and Nila agrees. They will count each tap, not the number of cards. Selma lets them use her bag to hold the cards while they tap its soft side; she still wants it for the shop afterward. Mira points to the opening, but nobody puts a card inside yet. She asks you to start with the red one."
       "The players chose a round counting taps."
       :after #("set-choice")
       :group "final-rule"
       :pattern "choose sounds with ?thing")

      (Beat "slip-red" "slip-red" red
       "You slip the red card into the open cloth bag. Its red edge shows against the brown cloth. Selma steadies the bag on the mat while you let go. ‘It won't slide away when we tap,’ Mira says. Nila starts to count, then stops herself. ‘Not yet. That was a card going in, not one of our taps.’"
       "The red card moved from the mat into Selma's bag."
       :after #("choose-sounds")
       :reveal #(#(red bag.id))
       :pattern "slip ?thing into the game bag")

      (Beat "slip-blue" "slip-blue" blue
       "You slide the blue card into the bag beside the red one. Both edges show at the opening. Selma starts to lift the bag, then stops. ‘Oh! I need that space for my shopping.’ Mira hadn't thought of that. Selma sets her hand beside the bag instead; she will have to clear the cards out before she goes to the shop."
       "Both cards are in the bag; Selma must clear it before shopping."
       :after #("slip-red")
       :reveal #(#(blue bag.id))
       :pattern "tuck ?thing beside the red card")

      (Beat "sound-round" "sound-round" nila.id
       "Nila taps the side of the bag once, and Mira taps it twice. ‘Three sounds,’ they say together. The cloth gives a soft thump each time, and neither card leaves the bag. Mira looks at Selma. ‘I wanted the quick game. I didn't think about your shopping.’ Selma smiles. ‘I can wait a little, but the cards need to come out.’"
       "The final tap count was three; the cards stayed in the bag."
       :after #("slip-blue")
       :pattern "play the tap round with ?thing")

      (Beat "sound-end" "sound-end" selma.id
       "Selma leaves the bag on the mat for the moment, with the two card edges still showing. Mira offers to help take them out before the shopping trip. Nila offers to hold the bag open. ‘That's a good next job,’ Selma says, ‘but first I want to hear Mira do those three taps again.’ Mira raises a finger and waits for her."
       "The tap round ended with the cards still in Selma's bag."
       :after #("sound-round")
       :pattern "finish the tap round with ?thing")

      (Beat "mira-speed" "mira-speed" mira.id
       "Mira drums her fingers against her own sleeve, slowly this time. ‘I like the quick bit,’ she says. ‘I thought a big number meant I'd done well. I didn't notice that my finger came back to the blue card.’ She tries the rhythm again without touching either card. ‘I can still be quick if we call it a sound game.’"
       "Mira explained why the first count pleased her."
       :after #("trace-tap")
       :pattern "ask ?thing about the quick count")

      (Beat "nila-proof" "nila-proof" nila.id
       "Nila holds up two fingers and folds one down, then the other. ‘I want to be able to show where each count came from,’ she says. ‘A card on the line can count once. A tap can count too, if that's what we said we were counting.’ She opens her hand again. ‘I don't mind which game, as long as we know.’"
       "Nila explained what she wants from the count."
       :after #("discuss-rules")
       :pattern "ask ?thing about showing the count")

      (Beat "selma-bag" "selma-bag" selma.id
       "Selma rubs a thumb against her sleeve. ‘The bag is mine. I use it for shopping, and it's light enough for my hand.’ She says she was happy to lend it for this round, not to give it away. ‘A game can fit into a day of errands,’ she adds, ‘though I sometimes forget how long a good game takes.’"
       "Selma explained why her bag matters to her."
       :after #("ask-bag")
       :pattern "ask ?thing why the bag matters")

      (Beat "mira-mistake" "mira-mistake" mira.id
       "‘I really did hear three,’ Mira says. ‘Nila was right about the cards, though.’ She counts silently on her fingers, then turns her hand so you can see two fingers up. ‘It's funny that we could both see the same cards and still say different numbers.’ She smiles at Nila. ‘Next time I'll say what I'm counting first.’"
       "Mira described what she heard and what Nila showed her."
       :after #("trace-tap")
       :pattern "ask ?thing about the mistake"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {selma.id street.id mira.id street.id nila.id street.id}
    :props {bag.id selma.id mat street.id line street.id red mat blue mat}
    :local {mat (Entity "feature" "the game mat" #("mat")
                  "A small mat lies on the paving.")
            line (Entity "feature" "the count line" #("line")
                   "A pale line beside the mat has room for two cards.")
            red (Entity "feature" "the red card" #("red card")
                  "A small red card for the game.")
            blue (Entity "feature" "the blue card" #("blue card")
                   "A small blue card for the game.")}
    :fixtures [bag.id mat line red blue]
    :open-holders {mat "on" line "on" bag.id "in"}
    :aliases {selma.id #("selma") mira.id #("mira") nila.id #("nila")
              bag.id #("cloth bag" "game bag")}
    :answers {"where is selmas bag" bag-place
              "where are the cards" card-places
              "what rule did they choose" chosen-rule
              "what is the count" count-state
              "why is selma waiting" waiting-state
              "what went wrong" mistake-state}
    :village v))

(setv check-places #("where is selmas bag" "where are the cards")
      common
      (+ #("hear the taps from mira"
           "count the cards with mira"
           "trace the repeated tap with nila")
         check-places
         #("try to slide blue card to the line")
         check-places
         #("ask selma to lend the bag")
         check-places
         #("test the soft sound with mira"
           "compare the two counts with nila"
           "settle the final choice with selma"
           "what rule did they choose")))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose cards with nila"
        "what rule did they choose")
      check-places
      #("slide blue card to the count line")
      check-places
      #("add red card beside the blue card")
      check-places
      #("what is the count"
        "return the game bag to selma")
      check-places
      #("finish the card round with mira"))

   "sound-end"
   (+ common
      #("choose sounds with mira"
        "what rule did they choose")
      check-places
      #("slip red card into the game bag")
      check-places
      #("tuck blue card beside the red card")
      check-places
      #("why is selma waiting"
        "play the tap round with nila"
        "what is the count"
        "finish the tap round with selma"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask mira about the quick count"
        "ask nila about showing the count"
        "ask selma why the bag matters"
        "ask mira about the mistake"
        "choose cards with nila")
      check-places
      #("slide blue card to the count line")
      check-places
      #("add red card beside the blue card")
      check-places
      #("return the game bag to selma")
      check-places
      #("finish the card round with mira"))})
