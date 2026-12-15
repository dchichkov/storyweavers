"A final round outside the Market Repair Shed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "market-repair-shed-kit-bench-key")
      shed (v.fact "market-repair-shed")
      street (v.fact "market-walk")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-23-market-walk")
      board "key-round-board"
      near "key-round-near-side"
      far "key-round-far-side"
      red "key-round-red-tile"
      blue "key-round-blue-tile"
      white "key-round-white-tile"
      card "key-round-score-card")

(assert (= (key.attribute "base") "steel"))
(assert (and (= (key.one "owner") shed.id)
             (key.allowed? "take" enzo.id)
             (key.allowed? "shift" enzo.id)
             (key.allowed? "lend" enzo.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (get home.fields "access") "family")))
(assert (and (= (street.attribute "access") "open")
             (= (shed.one "street") street.id)
             (= (home.one "street") street.id)))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("market-repair-shed-kit-bench-key"
                     "market-repair-shed"
                     "market-walk"
                     "enzo-lane"
                     "ciro-lane"
                     "reem-moss"
                     "eastgate-23-market-walk"))

(defn score-answer [w]
  (cond
    (.get w.story "count-crossings")
      "In the final round Ciro made one crossing and Reem made two."
    (.get w.story "count-touches")
      "In the final round Ciro touched two different tiles and Reem touched one."
    (.get w.story "choose-crossings")
      "The final round counts crossings; the players haven't finished counting it yet."
    (.get w.story "choose-touches")
      "The final round counts different tiles touched; the players haven't finished counting it yet."
    (.get w.story "correct-count")
      "In the earlier round Ciro touched one different tile and Reem touched two."
    (.get w.story "trace-taps")
      "Ciro's three taps were all on one tile. Reem touched two different tiles."
    (.get w.story "claim-score")
      "Ciro claimed three to two, but Reem stopped the claim before it was accepted."
    True
      "Ciro has called the earlier round three to two. Reem hasn't accepted the result."))

(defn rule-answer [w]
  (cond
    (.get w.story "choose-touches")
      "The final round counts the number of different tiles each player touches."
    (.get w.story "choose-crossings")
      "The final round counts each complete crossing of the line, including a crossing back."
    (.get w.story "settle-options")
      "The players have offered two rules for the final round, but neither has been chosen."
    True
      "The earlier round was meant to count different tiles, not the number of taps. No final rule has been chosen."))

(defn key-answer [w]
  (at-item w key.id))

(defn red-answer [w]
  (at-item w red))

(defn white-answer [w]
  (at-item w white))

(defn card-answer [w]
  (if (.get w.story "make-card")
    (+ (at-item w card) " It records the earlier round, not the final score.")
    "The card for the earlier round hasn't been placed on the board."))

(setv story-type
  (connected-story
    "Three Taps at the Shed"
    street.id
    "‘Three to two! I win!’ Ciro's hand stops over a red tile. Reem's hand is over a blue one, and she looks up sharply. Outside the Market Repair Shed, three tiles rest on a board. Enzo stands beside them with the small bench key in his hand. He brought it out from its hook for a moment. Reem says Ciro has counted something, but she isn't sure it was the right thing."
    "Find what the first score counted, then help the players agree on and play a final round."
    {"lend-ciro" #("ciro-borrows-key" "Ciro holds the borrowed bench key. The tiles remain on the near side of the board.")
     "lend-reem" #("reem-borrows-key" "Reem holds the borrowed bench key. The red tile remains across the line.")}
    #(
      (Beat "claim-score" "press-claim" ciro.id
        "You point to Ciro and try to call him the winner. Reem puts a finger beside the board. ‘Wait. What did we say we were counting?’ Ciro's smile stays for a moment, then disappears. Enzo doesn't hand over the key. The call has failed, but the tiles are still where the players left them, and both players can show you what they did."
        "Reem stopped the first claim before a winner was accepted."
        :pattern "press the winning claim with ?thing")

      (Beat "trace-taps" "trace-taps" ciro.id
        "Ciro points at the red tile. ‘I went one, two, three, like this.’ He taps the air over the same tile three times without touching it again. You trace the three places with him; each is the same place. The blue and white tiles haven't moved. ‘Oh,’ he says quietly. ‘I counted my finger, not the different tiles.’"
        "Ciro showed that his three earlier taps were on one tile."
        :after #("claim-score")
        :pattern "trace the three taps with ?thing")

      (Beat "hear-reem" "hear-reem" reem.id
        "Reem points first to red, then to blue. ‘I touched each of those once. I didn't touch the white one.’ Her voice is soft, but she leaves time between the two points so Ciro can follow them. He nods and looks at the board again. Reem isn't asking for another tap now; she is showing you what she remembers from the earlier round."
        "Reem identified the two different tiles she touched earlier."
        :after #("trace-taps")
        :pattern "hear the other count from ?thing")

      (Beat "correct-count" "correct-count" ciro.id
        "You count the different tiles with Ciro: one for him, two for Reem. He lets out a breath. ‘Then Reem won that round. I was so pleased with three that I didn't check what three meant.’ Reem smiles. ‘I nearly accepted it too.’ Enzo turns the small key in his fingers while they decide whether they want another round."
        "The earlier round is corrected to one different tile for Ciro and two for Reem."
        :after #("hear-reem")
        :pattern "correct the first count with ?thing")

      (Beat "offer-key" "offer-key" enzo.id
        "Enzo raises the little steel key so the others can see it. ‘I can lend this to the winner of one final round,’ he says. ‘Just to hold, then give back to me. It belongs at the shed.’ Ciro likes the sound of a final. Reem asks what will be counted this time. Enzo closes his fingers around the key and waits for their answer."
        "Enzo offered a brief loan of the shed key to the final winner."
        :after #("correct-count")
        :pattern "hear the key offer from ?thing")

      (Beat "set-round" "set-round" ciro.id
        "Ciro sets his hands at his sides. ‘I'd like to count different tiles again. Then I can show I understand it.’ Reem would rather make the tiles move. ‘A crossing is something I can see from here,’ she says. Enzo suggests that each player have a turn under the same rule. The three tiles wait together on the near side of the line."
        "Ciro proposed counting different tiles; Reem proposed counting crossings."
        :after #("offer-key")
        :pattern "plan the final round with ?thing")

      (Beat "settle-options" "settle-options" reem.id
        "Reem draws a finger along the line without shifting a tile. ‘For crossings, over is one, and back over is another. A touch that doesn't cross is none.’ Ciro considers it. ‘For different tiles, the same tile only counts once for each player.’ Both agree that you may choose either rule. Their turns haven't started, and the tiles haven't moved."
        "The players agreed to let the visitor choose between two defined rules."
        :after #("set-round")
        :pattern "settle the two rules with ?thing")

      (Beat "choose-touches" "choose-touches" reem.id
        "You choose to count different tiles touched. Reem nods. ‘One tile, one point for a player, even if that player taps it again.’ Ciro gives the red and blue tiles a long look. Enzo keeps the key in his hand; choosing a rule hasn't moved it. Reem agrees to play after Ciro, and both keep their hands off the board until their turns."
        "The final round will count different tiles touched."
        :after #("settle-options")
        :group "final-rule"
        :pattern "choose different tiles with ?thing")

      (Beat "touch-pair" "touch-pair" ciro.id
        "Ciro touches the red tile, then the blue. He holds his finger over red once more, but draws it back. ‘I already have that one.’ Neither tile slides. You point to the two different colors, and he counts them once each. Reem watches the space between his hand and the board, ready for her own turn when he says he is finished."
        "Ciro touched two different tiles without moving them."
        :after #("choose-touches")
        :pattern "play the two touches with ?thing")

      (Beat "touch-single" "touch-single" reem.id
        "Reem taps the white tile, then taps it a second time. The little sound is the same both times. ‘Still one different tile,’ she says, and lifts her hand away. She doesn't reach for red or blue. Ciro looks ready to call two points for the taps, then catches himself and grins. All three tiles remain on the near side."
        "Reem touched one different tile, twice, without moving it."
        :after #("touch-pair")
        :pattern "play the white tile with ?thing")

      (Beat "count-touches" "count-touches" ciro.id
        "You ask Ciro to count the tiles rather than the sounds. He names red and blue for himself, then white for Reem. ‘Two to one.’ Reem agrees, and gives the white tile a light nod as if it could hear her. Ciro doesn't take the key: Enzo has offered to lend it, and Ciro waits for him to make the handoff."
        "Ciro won the different-tile round by two to one."
        :after #("touch-single")
        :pattern "count the different tiles with ?thing")

      (Beat "lend-ciro" "lend-ciro" enzo.id
        "Enzo opens his hand and places the small, dull key in Ciro's palm. Ciro closes his fingers around it, then opens them again to look at the plain face. ‘I'll give it back to you,’ he says. Reem watches the key change hands. ‘This time I know what the two meant.’ The red, blue and white tiles are still on the near side."
        "Enzo lent the actual bench key to Ciro."
        :after #("count-touches")
        :reveal #(#(key.id ciro.id))
        :pattern "lend the key to ciro with ?thing")

      (Beat "choose-crossings" "choose-crossings" reem.id
        "You choose crossings. Reem smiles at Ciro. ‘A whole tile has to get over the line. Coming back counts as another crossing.’ Ciro agrees, though he would have liked to count different tiles. He puts a finger near red without moving it yet. Enzo still holds the key. The rule is settled, but neither player has taken a turn."
        "The final round will count complete crossings in either direction."
        :after #("settle-options")
        :group "final-rule"
        :pattern "choose crossings with ?thing")

      (Beat "slide-red" "slide-red" ciro.id
        "Ciro pushes the red tile across the line until all of it is on the far side. It makes a short scrape against the board. ‘One crossing,’ you say. He reaches toward blue, then stops. ‘I'll leave it at one. I want to see Reem's turn.’ Blue and white remain on the near side, and the red tile stays where he pushed it."
        "Ciro moved the red tile across the line once."
        :after #("choose-crossings")
        :reveal #(#(red far))
        :pattern "slide the red tile with ?thing")

      (Beat "slide-white-out" "slide-white-out" reem.id
        "Reem pushes the white tile over the line. It stops beside the red one, entirely on the far side. ‘That's one for me,’ she says. Ciro leans in, counting under his breath. Reem keeps her finger on the white tile but doesn't bring it back yet. The blue tile is still on the near side, clear of both players' hands."
        "Reem moved the white tile across the line for her first crossing."
        :after #("slide-red")
        :reveal #(#(white far))
        :pattern "send the white tile across with ?thing")

      (Beat "slide-white-back" "slide-white-back" reem.id
        "Reem pulls the white tile all the way back over the line. ‘And that's two.’ Ciro starts to point at the single white tile, then looks at the line instead. He follows its return with his finger in the air. Red remains on the far side; white is back beside blue. Reem lifts her hand so everyone can see where it stopped."
        "Reem returned the white tile across the line for her second crossing."
        :after #("slide-white-out")
        :reveal #(#(white near))
        :pattern "bring the white tile back with ?thing")

      (Beat "count-crossings" "count-crossings" ciro.id
        "Ciro traces red's one way across, then the way the white tile went out and back. ‘One for me, two for Reem.’ He pauses. ‘It was only one white tile, but it crossed twice.’ Reem nods, pleased that he has followed the rule she wanted. Enzo holds the key out where they can see it, but keeps it until Reem is ready to receive it."
        "Reem won the crossing round by two to one."
        :after #("slide-white-back")
        :pattern "count the crossings with ?thing")

      (Beat "lend-reem" "lend-reem" enzo.id
        "Reem holds out her hand, and Enzo places the small steel key in it. She turns it once, feeling the rounded edge. ‘I'll hand it straight back to you after this,’ she says. Ciro points to the red tile across the line. ‘Mine stayed there. Yours got home again.’ Reem laughs and closes her hand around the borrowed key."
        "Enzo lent the actual bench key to Reem."
        :after #("count-crossings")
        :reveal #(#(key.id reem.id))
        :pattern "lend the key to reem with ?thing")

      (Beat "make-card" "make-card" ciro.id
        "You make a small card for the earlier round and place it on the board. With Ciro beside you, you mark one different tile for him and two for Reem. He adds a small dot beside the one. ‘For the red tile, not for each tap.’ The card sits clear of the tiles and the line. It doesn't give a score for the final round."
        "A card recording the corrected earlier score is on the board."
        :after #("correct-count")
        :reveal #(#(card board))
        :pattern "make the earlier score card with ?thing")

      (Beat "key-detail" "key-detail" enzo.id
        "Enzo turns his hand so you can see the key again. It is small and plain, with a rounded edge. ‘I use it to adjust things at the shed,’ he says. ‘I'm lending it for a moment, not giving the shed away.’ He folds his fingers over it again. He wants the winner to enjoy the loan and then hand the key back to him."
        "Enzo explained the brief loan and kept the key in his hand."
        :after #("offer-key")
        :pattern "ask ?thing about the bench key")

      (Beat "remember-reem" "remember-reem" reem.id
        "Reem remembers the first round with a little shake of her head. ‘I heard three taps and thought, that's more than my two. Then I remembered what we'd agreed to count.’ She holds up two fingers for the different tiles she touched earlier. She doesn't say those fingers show the final score; they are only her account of the round already played."
        "Reem recalled why she questioned the earlier claim."
        :after #("hear-reem")
        :pattern "ask ?thing about the first round")

      (Beat "hear-wish" "hear-wish" ciro.id
        "Ciro looks at the board, then at Enzo's closed hand. ‘I do want to hold the key. I also want to know why the winner won.’ He admits that he likes the different-tile rule because it gives him another chance to count that way. He is willing to use the crossing rule too, now that Reem has explained a return crossing."
        "Ciro explained why he likes one rule but accepts either."
        :after #("settle-options")
        :pattern "ask ?thing what he hopes")
      )
    :rooms [street.id shed.id home.id]
    :closed [shed.id home.id]
    :cast {enzo.id street.id ciro.id street.id reem.id street.id}
    :props {key.id enzo.id
            board street.id
            near board
            far board
            red near
            blue near
            white near
            card None}
    :local {board (Entity "feature" "the game board" #("board")
                    "A small board with a line across it, set outside on Market Walk.")
            near (Entity "feature" "the near side" #("near side")
                   "The side of the line where the tiles begin.")
            far (Entity "feature" "the far side" #("far side")
                  "The other side of the line on the game board.")
            red (Entity "feature" "the red tile" #("red tile")
                  "A small red tile for the game.")
            blue (Entity "feature" "the blue tile" #("blue tile")
                   "A small blue tile for the game.")
            white (Entity "feature" "the white tile" #("white tile")
                    "A small white tile for the game.")
            card (Entity "feature" "the earlier score card" #("score card" "card")
                   "A small card for the corrected score of the earlier round.")}
    :fixtures [key.id board near far red blue white card]
    :open-holders {board "on" near "on" far "on"}
    :aliases {enzo.id #("enzo")
              ciro.id #("ciro")
              reem.id #("reem")
              key.id #("bench key")}
    :answers {"what is the score" score-answer
              "what rule is in play" rule-answer
              "where is the bench key" key-answer
              "where is the red tile" red-answer
              "where is the white tile" white-answer
              "where is the score card" card-answer}
    :village v))

(setv common
  #("press the winning claim with ciro"
    "what is the score"
    "trace the three taps with ciro"
    "what is the score"
    "hear the other count from reem"
    "correct the first count with ciro"
    "what is the score"
    "offer the key with enzo"))

;; The offer is spoken by Enzo; keep its playable wording in the shared route.
(setv common
  #("press the winning claim with ciro"
    "what is the score"
    "trace the three taps with ciro"
    "what is the score"
    "hear the other count from reem"
    "correct the first count with ciro"
    "what is the score"
    "hear the key offer from enzo"
    "where is the bench key"
    "plan the final round with ciro"
    "settle the two rules with reem"
    "what rule is in play"))

(setv walkthroughs
  {"lend-ciro"
    (+ common
       #("choose different tiles with reem"
         "what rule is in play"
         "play the two touches with ciro"
         "play the white tile with reem"
         "count the different tiles with ciro"
         "what is the score"
         "where is the bench key"
         "lend the key to ciro with enzo"
         "where is the bench key"))
   "lend-reem"
    (+ common
       #("choose crossings with reem"
         "what rule is in play"
         "where is the red tile"
         "slide the red tile with ciro"
         "where is the red tile"
         "where is the white tile"
         "send the white tile across with reem"
         "where is the white tile"
         "bring the white tile back with reem"
         "where is the white tile"
         "count the crossings with ciro"
         "what is the score"
         "where is the bench key"
         "lend the key to reem with enzo"
         "where is the bench key"))})

(setv optional-walkthroughs
  {"lend-ciro"
    #("press the winning claim with ciro"
      "trace the three taps with ciro"
      "hear the other count from reem"
      "ask reem about the first round"
      "correct the first count with ciro"
      "where is the score card"
      "make the earlier score card with ciro"
      "where is the score card"
      "hear the key offer from enzo"
      "ask enzo about the bench key"
      "plan the final round with ciro"
      "settle the two rules with reem"
      "ask ciro what he hopes"
      "choose different tiles with reem"
      "play the two touches with ciro"
      "play the white tile with reem"
      "count the different tiles with ciro"
      "where is the bench key"
      "lend the key to ciro with enzo"
      "where is the bench key")})
