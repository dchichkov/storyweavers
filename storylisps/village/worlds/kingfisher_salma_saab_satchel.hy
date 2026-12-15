"A line on Kingfisher Way gives Fia and Rami a new way to settle a turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "salma-saab-satchel")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab")
      rami (v.fact "rami-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      line "saab-turn-chalk-line"
      bench "saab-turn-bench"
      fia-card "saab-turn-fia-card"
      rami-card "saab-turn-rami-card"
      outside "saab-turn-outside"
      pebble "saab-turn-line-pebble"
      test-pebble "saab-turn-test-pebble"
      ribbon "saab-turn-ribbon")

(assert (and (= (satchel.one "owner") salma.id)
             (satchel.allowed? "lend" salma.id)
             (satchel.allowed? "shift" salma.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get fia.fields "pronouns") "she")
             (= (get rami.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (street.targets "joins"))
             (in street.id (road.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("salma-saab-satchel" "salma-saab" "fia-saab"
                     "rami-saab" "kingfisher-21-kingfisher-way"
                     "kingfisher-way" "leat-road"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn test-place [w]
  (at-item w test-pebble))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn rule-state [w]
  (cond
    (in "choose-inside" w.story)
      "The line counts as inside. Fia's line pebble will count as her second point."
    (in "choose-outside" w.story)
      "The line counts as outside. A tie goes to the player who first landed inside."
    (in "offer-rules" w.story)
      "The players have offered two rules, but you haven't chosen one."
    True
      "There is no agreed rule yet for a pebble resting on the line."))

(defn score-state [w]
  (cond
    (in "fia-award" w.story)
      "Fia has two points to Rami's one. The ribbon is on Fia's card."
    (in "rami-award" w.story)
      "Fia and Rami have one point each. Rami landed inside first, and the ribbon is on his card."
    (in "count-line" w.story)
      "Fia has two points to Rami's one. The ribbon hasn't been given yet."
    (in "clear-line" w.story)
      "Fia and Rami have one point each. Rami landed inside first; the ribbon hasn't been given yet."
    True
      "Each has one clear point. Fia's line pebble hasn't been counted or set outside."))

(defn promise-state [w]
  (cond
    (in "return-satchel" w.story)
      "Salma invited you to carry her satchel to her, and you have passed it to her."
    (in "lend-satchel" w.story)
      "Salma has invited you to take her satchel from the bench and bring it to her."
    (in "remember-promise" w.story)
      "You remembered promising Salma you would ask before handling her satchel. She hasn't invited you yet."
    True
      "Salma hasn't invited you to handle her satchel."))

(defn test-state [w]
  (if (in "roll-test" w.story)
    "Fia rolled a second pebble across the chalk. It stopped on the line; the earlier line pebble was already there."
    "Fia hasn't rolled the second pebble across the chalk."))

(setv story-type
  (connected-story
    "Fia's Pebble on the Chalk"
    street.id
    "‘That's mine!’ Fia's pebble has stopped right on the chalk line. Rami says it isn't inside; Fia says the line ought to count. As she turns to point, her boot brushes Salma's tan satchel. Salma catches it by the handle. The game is on the paved edge of Kingfisher Way, outside the family home, and nobody has agreed what to do with a line."
    "Help the players settle the turn in question and put the ribbon for the winner on the right card."
    {"fia-end" #("fia-wins" "The ribbon stays on Fia's card, with her line pebble beside it.")
     "rami-end" #("rami-wins" "The ribbon stays on Rami's card. Fia's line pebble rests outside.")}
    #(
      (Beat "notice-turn" "notice-turn" fia.id
        "Fia crouches beside the chalk, her short yellow hair bright in the soft light. ‘My first pebble was inside. This was my second.’ She points to the pebble on the line without touching it. ‘I thought the white was part of the space.’ Her voice is warm, but her finger stays quite still. She wants that point."
        "Fia identified her second pebble in question."
        :pattern "notice the disputed turn with ?thing")

      (Beat "hear-order" "hear-order" rami.id
        "Rami pushes his glasses up. ‘I landed inside first, before either of Fia's throws. My second went beyond the chalk.’ He speaks softly, as if the order itself might settle it. Fia nods: she remembers the same order. Each has one clear point. The question is what to do with her second pebble, not who made the throw."
        "Rami and Fia agreed on the order of the throws."
        :after #("notice-turn")
        :pattern "trace the throws with ?thing")

      (Beat "remember-promise" "remember-promise" salma.id
        "Salma draws the satchel close as Fia steps back. You remember promising to ask before handling it. ‘You did say that,’ Salma says, with a quick smile. ‘Thank you for remembering.’ She has not offered it to you now. The handle is in her hand, and the children need a little room beside the chalk."
        "The visitor remembered the promise to ask Salma first."
        :after #("notice-turn")
        :pattern "recall the promise with ?thing")

      (Beat "roll-test" "roll-test" fia.id
        "‘The line is thin,’ Fia says. She rolls a second pebble across it to show you. It stops with chalk under its middle. Fia blinks. ‘Oh. It isn't a gap at all.’ The test pebble lies on the line beside the earlier one. Rami points out that the test cannot change where her first pebble landed."
        "Fia's test pebble stopped on the chalk."
        :after #("hear-order")
        :reveal #(#(test-pebble line))
        :pattern "roll a test pebble with ?thing")

      (Beat "lend-satchel" "lend-satchel" salma.id
        "Salma sets her satchel on the small bench while she steps clear of the chalk. ‘Please take it from there and bring it to me,’ she says. ‘I want to hold it away from the game.’ She waits on the other side of the bench. The children leave the two pebbles alone while you have a clear way to the handle."
        "Salma invited the visitor to carry her satchel to her."
        :after #("remember-promise" "roll-test")
        :reveal #(#(satchel.id bench))
        :pattern "ask ?thing to lend the satchel")

      (Beat "return-satchel" "return-satchel" salma.id
        "You bring the satchel from the bench and pass it to Salma. Its cloth is light in your hand, and she takes the firm handle herself. ‘There we are,’ she says, moving the bag close to her side. Fia can now stand back from the chalk without brushing it. Salma leaves the decision about the game to the players and you."
        "The visitor passed the satchel back to Salma."
        :after #("lend-satchel")
        :carry #(satchel.id)
        :reveal #(#(satchel.id salma.id))
        :pattern "carry the satchel to ?thing")

      (Beat "offer-rules" "offer-rules" fia.id
        "Fia puts her hands behind her back. ‘We didn't say what a line means. Can you choose a rule for this game?’ Rami offers two: count the line as inside, or count it as outside and give a tie to whoever first landed inside. Fia agrees to either before hearing your choice. Rami agrees too, though he watches the pebble."
        "The players offered two rules and asked the visitor to choose."
        :after #("return-satchel" "hear-order")
        :pattern "weigh the line rules with ?thing")

      (Beat "choose-inside" "choose-inside" fia.id
        "‘Count the line as inside,’ you say. Fia lets out a breath and looks at Rami rather than reaching for the pebble. He presses his lips together, then nods. They asked you to choose before they knew which rule you would pick. The pebble remains on the chalk; you have not moved it or given the ribbon yet."
        "The visitor chose to count the line as inside."
        :after #("offer-rules")
        :group "line-rule"
        :pattern "choose the inside rule with ?thing")

      (Beat "count-line" "count-line" fia.id
        "At Fia's invitation, you lift her line pebble and set it on her card. A little chalk comes away on your fingers. ‘Two for me,’ she says, holding up two fingers. Rami points to his own card: one clear point. The test pebble is still on the line, so they can see what made the decision difficult."
        "The visitor placed Fia's line pebble on her card as a point."
        :after #("choose-inside")
        :reveal #(#(pebble fia-card))
        :pattern "count the line pebble with ?thing")

      (Beat "fia-award" "fia-award" rami.id
        "Rami looks from the pebble on Fia's card to the ribbon. ‘Two beats one. It's yours.’ At his nod, you lay the ribbon beside her pebble. Fia's smile comes quickly; Rami's takes a little longer. He taps the edge of his own card. ‘Next time let's say what the line does before we throw.’"
        "The visitor placed the ribbon for the winner on Fia's card."
        :after #("count-line")
        :reveal #(#(ribbon fia-card))
        :pattern "award the ribbon with ?thing")

      (Beat "fia-end" "fia-end" fia.id
        "Fia leans down to see the ribbon beside her pebble. ‘I nearly called it mine before we had a rule,’ she says. Rami answers, ‘You did call it yours.’ She laughs, and he does too. Salma holds her satchel by the handle while the children leave the cards where they are for one more look."
        "Fia won under the inside rule."
        :after #("fia-award")
        :pattern "finish the inside game with ?thing")

      (Beat "choose-outside" "choose-outside" rami.id
        "‘Count the line as outside,’ you say, ‘and give a tie to the first player who landed inside.’ Rami looks surprised, then glances at Fia. She nods once. They offered that rule before you chose it. Her pebble is still on the chalk, and the ribbon remains where it was; neither has moved just because you spoke."
        "The visitor chose the outside rule and the first-inside tie rule."
        :after #("offer-rules")
        :group "line-rule"
        :pattern "choose the outside rule with ?thing")

      (Beat "clear-line" "clear-line" fia.id
        "Fia watches as you lift her pebble from the chalk and set it on the patch outside the game. ‘One each, then,’ she says. Her voice is small for a moment. The test pebble stays on the line. Rami points toward his card and reminds her that his clear point came first; she remembers and doesn't disagree."
        "The visitor moved Fia's line pebble to the outside patch."
        :after #("choose-outside")
        :reveal #(#(pebble outside))
        :pattern "set the line pebble outside with ?thing")

      (Beat "rami-award" "rami-award" fia.id
        "Fia picks up the ribbon and offers it to you. ‘Put it by Rami's card, please.’ You lay it there. Rami's one clear point came before hers, so the tie rule gives him the game. He looks pleased, though he doesn't reach for the ribbon. ‘That was close,’ he says. Fia studies the pebble outside the chalk."
        "The visitor placed the ribbon for the winner on Rami's card."
        :after #("clear-line")
        :reveal #(#(ribbon rami-card))
        :pattern "place the winners ribbon with ?thing")

      (Beat "rami-end" "rami-end" rami.id
        "Rami bends over his card, the ribbon bright against it. ‘I thought the order didn't matter,’ he says. ‘It did this time.’ Fia points to the line and asks for another game later, with the rule settled first. He grins. Salma keeps her satchel close as the children look at the two pebbles in their different places."
        "Rami won the tied game under the first-inside rule."
        :after #("rami-award")
        :pattern "finish the outside game with ?thing")

      (Beat "fia-first" "fia-first" fia.id
        "‘My first one was well inside,’ Fia says. She spreads her hands to show the space she remembers between that pebble and the chalk. ‘I was so pleased I made my next throw too quickly.’ She is talking about the earlier throw, not a pebble she can see now. Rami says he remembers it landing inside too."
        "Fia described her earlier clear point."
        :after #("notice-turn")
        :pattern "ask ?thing about her first throw")

      (Beat "rami-first" "rami-first" rami.id
        "Rami remembers his first throw landing inside before Fia had thrown either pebble. ‘I wanted to be quick,’ he says, ‘but the next one went too far.’ He makes a small arc with his hand and stops it beyond the chalk. He doesn't pretend that his miss was a point, even though he would like to win."
        "Rami described his earlier point and miss."
        :after #("hear-order")
        :pattern "ask ?thing about his first throw")

      (Beat "bag-detail" "bag-detail" salma.id
        "Salma shows you the satchel's plain tan cloth and gray trim. ‘It's light, but it carries what I need,’ she says. The round edge is soft where her fingers press it. She owns the bag and can decide when to lend it. She says this as an answer to your question, not as a request for anyone to move it."
        "Salma described her satchel and her choice about lending it."
        :pattern "ask ?thing about the tan bag")

      (Beat "promise-detail" "promise-detail" fia.id
        "Fia remembers hearing you make the promise to Salma. ‘I thought asking would take a long time,’ she admits. ‘But you can ask in one breath.’ She cups her hands around her mouth and tries a very quiet ‘Please?’ Salma smiles. Fia is talking about the promise she heard earlier, not saying whether the bag has since moved."
        "Fia remembered hearing the visitor's promise."
        :after #("remember-promise")
        :pattern "ask ?thing about the promise")

      (Beat "salma-work" "salma-work" salma.id
        "Salma says she cooks at the Dock Tea Stall. ‘When I'm working, I like to know where my things are,’ she says. ‘At home too, really.’ Her quiet voice carries over the scrape of Fia's boot on the paving. Rami asks if there will be tea later. ‘Perhaps,’ Salma says, and gives him a quick smile."
        "Salma spoke about her work and her things."
        :pattern "ask ?thing about her work")

      (Beat "test-detail" "test-detail" rami.id
        "Rami points to where Fia's test pebble stopped. ‘I saw her roll that one after the argument began,’ he says. ‘It wasn't either of the pebbles we used for our throws for points.’ He had thought the test might settle the whole game. Now he says it only showed that a pebble could rest on the chalk, not how to count it."
        "Rami separated the later test from the throws for points."
        :after #("roll-test")
        :pattern "ask ?thing about the test")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {salma.id street.id fia.id street.id rami.id street.id}
    :props {satchel.id salma.id
            line street.id bench street.id fia-card street.id
            rami-card street.id outside street.id
            pebble line test-pebble fia.id ribbon street.id}
    :local {line (Entity "feature" "the chalk line" #("line" "chalk")
                         "A white chalk line marks the edge of the game.")
            bench (Entity "feature" "the small bench" #("bench")
                          "A small bench stands beside the game.")
            fia-card (Entity "feature" "Fia card" #("fia card")
                             "A card for Fia's points and the ribbon.")
            rami-card (Entity "feature" "Rami card" #("rami card")
                              "A card for Rami's points and the ribbon.")
            outside (Entity "feature" "the outside patch" #("outside patch" "patch")
                            "A clear patch beyond the chalk.")
            pebble (Entity "feature" "the line pebble" #("line pebble")
                           "Fia's second pebble for points, pale and round.")
            test-pebble (Entity "feature" "the test pebble" #("test pebble")
                                "A small pebble Fia uses to test the chalk line.")
            ribbon (Entity "feature" "the winners ribbon" #("ribbon" "winners ribbon")
                           "A short bright ribbon for the card that belongs to the winner.")}
    :details {satchel.id "Salma's light tan cloth satchel has gray trim and a firm handle."
              street.id "Paving runs along Kingfisher Way. Chalk marks a small game beside the path."
              road.id "Leat Road bends away from Kingfisher Way."}
    :aliases {salma.id #("salma")
              fia.id #("fia")
              rami.id #("rami")
              satchel.id #("satchel")}
    :fixtures [line bench fia-card rami-card outside pebble test-pebble ribbon]
    :open-holders {line "on" bench "on" fia-card "on" rami-card "on" outside "on"}
    :answers {"where is the satchel" satchel-place
              "where is the line pebble" pebble-place
              "where is the test pebble" test-place
              "where is the ribbon" ribbon-place
              "which rule is in use" rule-state
              "what is the score" score-state
              "what happened to the promise" promise-state
              "what did the test show" test-state}
    :village v))

(setv common
  #("notice the disputed turn with fia"
    "trace the throws with rami"
    "recall the promise with salma"
    "where is the test pebble"
    "roll a test pebble with fia"
    "where is the test pebble"
    "where is the satchel"
    "ask salma to lend the satchel"
    "where is the satchel"
    "take satchel"
    "where is the satchel"
    "carry the satchel to salma"
    "where is the satchel"
    "weigh the line rules with fia"))

(setv inside-route
  #("which rule is in use"
    "choose the inside rule with fia"
    "which rule is in use"
    "where is the line pebble"
    "count the line pebble with fia"
    "where is the line pebble"
    "where is the ribbon"
    "award the ribbon with rami"
    "where is the ribbon"
    "finish the inside game with fia"))

(setv outside-route
  #("which rule is in use"
    "choose the outside rule with rami"
    "which rule is in use"
    "where is the line pebble"
    "set the line pebble outside with fia"
    "where is the line pebble"
    "where is the ribbon"
    "place the winners ribbon with fia"
    "where is the ribbon"
    "finish the outside game with rami"))

(setv walkthroughs
  {"fia-end" (+ common inside-route)
   "rami-end" (+ common outside-route)})

(setv optional-prefix
  (+ common
     #("go to leat road"
       "go to kingfisher way"
       "ask fia about her first throw"
       "ask rami about his first throw"
       "ask salma about the tan bag"
       "ask fia about the promise"
       "ask salma about her work"
       "ask rami about the test")))

(setv optional-walkthroughs
  {"fia-end" (+ optional-prefix inside-route)
   "rami-end" (+ optional-prefix outside-route)})
