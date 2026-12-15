"A waiting place becomes a small game with a choice of rules."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hut (village.fact "basin-sports-hut") mat (village.fact "basin-sports-hut-short-mat") mark (village.fact "basin-sports-hut-short-mat-location-marker") street (village.one hut.id "street") celia (village.fact "celia-cruz") bea (village.fact "bea-cruz") pavel (village.fact "pavel-cruz") paper "mat-game-paper" near "mat-near-mark" far "mat-far-mark")
(assert (= (get hut.fields "access") "public"))
(assert (= (get mat.fields "use") "wait"))
(assert (= (mat.one "building") hut.id))
(assert (= (mark.one "kept-at") mat.id))
(assert (mark.allowed? "shift" celia.id))
(assert (in celia.id (bea.targets "parent")))
(setv entry-room street.id anchor-facts #("basin-sports-hut-short-mat" "basin-sports-hut" "basin-sports-hut-short-mat-location-marker" "celia-cruz" "bea-cruz" "pavel-cruz" "mirror-turn"))
(defn result [w] (cond (in "near-finished" w.story) "Bea and Pavel made a shared near line. Each had a turn and they left the long game for another day." (in "far-finished" w.story) "Bea and Pavel tried the far line in pairs. They kept the longer game, and Pavel had help reaching the line." True "The waiting game has not yet been settled."))
(defn rule [w] (cond (in "choose-near" w.story) "The near line is used for each player's own turn." (in "choose-far" w.story) "The far line is used by a pair, with either player able to place the paper." True "Bea and Pavel have not chosen a rule."))
(setv story-type
 (connected-story "A Game While We Wait" street.id
  "Celia is opening the public Basin Sports Hut on Mirror Turn. Bea and Pavel are waiting to go in and would like a small paper game at the Short Mat waiting place. Bea wants a long reach. Pavel can reach a near line from where he sits, but not the far one. Celia can bring the hut's location marker to show the waiting place; she asks them to keep the path clear."
  "Try the reach, choose a rule both players can use, and leave a record of the game."
  {"near-finished" #("near-turns" "Both players have their own turn at a near line.") "far-finished" #("far-pairs" "The players share a longer game in pairs.")}
  #((Beat "invited" "ask-game" celia.id
      "Celia says the hut is open to the public and the Short Mat is a place to wait inside. ‘You can come in with us. I'll shift the hut's location marker to the shelf by the mat so anyone coming in can find the waiting place.’ Bea has paper for a game; Pavel asks that they try the reach before they set a rule. Celia invites you all inside."
      "Celia opened the hut and invited everyone to the waiting place." :reveal #(#(celia.id mat.id) #(bea.id mat.id) #(pavel.id mat.id)) :pattern "ask ?thing about the game")
    (Beat "reach" "try-reach" pavel.id
      "At the Short Mat, Pavel sits where the waiting place leaves a clear path. He reaches the near line on the paper easily but cannot reach the far line from his seat. Bea reaches both. ‘I like the long one,’ she says. Pavel replies, ‘I want to put a piece down too.’ Celia asks them to decide together."
      "Pavel can reach the near line but not the far one from his seat." :after #("invited") :reveal #(#(paper mat.id) #(mark.id mat.id)) :pattern "try the reach with ?thing")
    (Beat "detail-near" "detail-near" pavel.id
      "Pavel shows Bea where he can put a piece down without leaning out of his seat. Bea puts her own hand on the same line. “It is easy for me too,” she says, “but I was hoping for a longer reach.” Pavel says the near line would let each of them make a move without asking for help."
      "The players discussed near." :after #("reach") :pattern "ask ?thing about the near line")
    (Beat "detail-far" "detail-far" bea.id
      "Bea likes the far line because she has to stretch and aim. Pavel points out that he cannot put a piece there from his seat. Bea does not want him to miss the game. She suggests that a pair could decide together where a piece should go, even if she is the one who puts it down."
      "The players discussed far." :after #("reach") :pattern "ask ?thing about the far line")
    (Beat "detail-choice" "detail-choice" pavel.id
      "Pavel says he does not mind asking for help, but wants to choose where a piece goes. If Bea puts it in the wrong place, he wants to be able to say so and have it moved. Bea agrees that the person pointing should be able to check the final place before the turn ends."
      "The players discussed choice." :after #("reach") :pattern "ask ?thing about choosing")
    (Beat "detail-cost" "detail-cost" bea.id
      "Bea names the trade: the near line means no long reach in this round, while the far line means Pavel needs her help to place a piece there. Pavel adds that the pair rule takes time to ask and check. Neither plan gives each player everything they first wanted."
      "The players discussed cost." :after #("reach") :pattern "ask ?thing what each rule costs")
    (Beat "detail-pieces" "detail-pieces" bea.id
      "Bea folds two small paper pieces, one with a dark mark and one with a light mark. They can tell whose turn it is without keeping score. Pavel asks that a fallen piece be picked up before the next person moves, so nobody has to reach under a chair in the waiting path."
      "The players discussed pieces." :after #("reach") :pattern "ask ?thing about the pieces")
    (Beat "detail-seat" "detail-seat" pavel.id
      "Pavel shows the space beside his seat where other people can pass. He would rather stay there than move into the door to reach the far line. Celia says the waiting place must still be useful to someone who arrives during the game. Bea slides her bag under her chair."
      "The players discussed seat." :after #("reach") :pattern "ask ?thing about his seat")
    (Beat "detail-path" "detail-path" celia.id
      "Celia walks from the door past the Short Mat to check the space. The paper game can stay on the table and the chairs can stay at the side. She asks everyone to stop and make room if someone needs the path. The location marker shows the waiting place; it is not a game piece."
      "The players discussed path." :after #("reach") :pattern "ask ?thing about the path")
    (Beat "detail-marker" "detail-marker" celia.id
      "Celia manages the hut and may shift its location marker. She puts it beside the waiting place so a visitor can find it, then plans to return it when the game is done. Bea asks whether the players can take it home. Celia says no; it belongs to the hut and needs to stay here."
      "The players discussed marker." :after #("reach") :pattern "ask ?thing about the marker")
    (Beat "detail-waiting" "detail-waiting" celia.id
      "Celia says the Short Mat is for people waiting inside the hut. It is a public place, not a room Bea or Pavel can keep for themselves. If another person arrives, the game can pause while that person finds a seat. Pavel likes that no one has to ask to use the waiting place."
      "The players discussed waiting." :after #("reach") :pattern "ask ?thing about waiting")
    (Beat "detail-names" "detail-names" bea.id
      "Bea writes “near” beside the first line and “far” beside the other. Pavel asks her to leave room for the rule too. A line name tells them where a piece goes, but not whether each player places a piece alone or asks the other player to help. Bea makes space on the card."
      "The players discussed names." :after #("reach") :pattern "ask ?thing about the lines")
    (Beat "detail-first" "detail-first" pavel.id
      "Pavel offers Bea the first turn because the paper game is her idea. Bea says he should try first at whichever line they pick; then she can see whether the rule works for him. Pavel agrees as long as he gets to choose the place, not merely watch her demonstrate."
      "The players discussed first." :after #("reach") :pattern "ask ?thing about the first turn")
    (Beat "detail-point" "detail-point" pavel.id
      "Pavel points to two spaces on the paper from his seat. Bea follows his finger and says which space she thinks he means. He points again when she names the wrong one. They decide a player can ask for the piece to move before the turn is complete."
      "The players discussed point." :after #("reach") :pattern "ask ?thing how he will point")
    (Beat "detail-wrong" "detail-wrong" bea.id
      "Bea says she might put a piece in the wrong place when Pavel points. He says that is all right if they check and she is willing to move it. She tries naming a space before touching the paper. He confirms the name, and she waits for his answer instead of guessing."
      "The players discussed wrong." :after #("reach") :pattern "ask ?thing about a wrong place")
    (Beat "detail-time" "detail-time" celia.id
      "Celia has a little time while everyone waits, but not enough for a full long game under both sets of rules. They can try one rule today and keep a card for another day. Bea asks that the card say which test they actually made, so a future player will not mistake a plan for a result."
      "The players discussed time." :after #("reach") :pattern "ask ?thing about time")
    (Beat "detail-round" "detail-round" bea.id
      "Bea would like another round another day, perhaps with the other line. Pavel says he would try it if he can still choose a move. Celia suggests keeping the rule card with the paper game. There is no promise that the next round will happen today."
      "The players discussed round." :after #("reach") :pattern "ask ?thing about another round")
    (Beat "detail-own" "detail-own" pavel.id
      "Pavel says an own turn means he can decide and place the piece himself. In the near game that is possible from his seat. In the pair game he can still make a choice, but may need Bea to place it. He wants the card to say which kind of turn they actually tried."
      "The players discussed own." :after #("reach") :pattern "ask ?thing what his own turn means")
    (Beat "detail-pair" "detail-pair" bea.id
      "Bea suggests taking turns choosing the space in the pair game. When Pavel chooses a far space she can place the piece for him; when she chooses, he can place a piece within his reach. Pavel asks that the person placing repeat the chosen space. Bea agrees to wait for a yes."
      "The players discussed pair." :after #("reach") :pattern "ask ?thing about a pair turn")
    (Beat "detail-finish" "detail-finish" celia.id
      "Celia asks Bea and Pavel to fold their own paper game after they finish. She will return the hut marker to the Short Mat, because she has permission to shift it and it belongs at the waiting place. A separate card can go with one of the players as a record of the rule."
      "The players discussed finish." :after #("reach") :pattern "ask ?thing about putting things away")
    (Beat "choose-near" "choose-near" bea.id
      "Bea moves the paper game to the near line. ‘We can each place our own piece,’ she says. Pavel tries it and can reach without leaving his seat. Bea gives up the long reach she wanted for this round, but asks to try it another day. Celia keeps the location marker beside the waiting place, clear of the path."
      "The near line gives each player a turn of their own." :after #("reach") :group "rule" :reveal #(#(near mat.id)) :pattern "choose the near line with ?thing")
    (Beat "test-near" "test-near" pavel.id
      "Pavel puts a paper piece on the near line. Bea takes her turn, then Pavel takes another. A piece falls short; he can pick it up and try again without asking Bea to place it for him. ‘That turn was mine,’ he says. Bea checks that her chair is clear of the door."
      "Each player placed a piece at the near line." :after #("choose-near") :pattern "test the near game with ?thing")
    (Beat "near-finished" "finish-near" celia.id
      "Celia writes ‘near line: one turn each’ on a separate card and leaves it with Bea. Bea and Pavel fold the paper for another day. The long game was not played, but both had turns they could take themselves. Celia returns the hut's marker to its place at the Short Mat."
      "Both had independent turns at the near line." :after #("test-near") :reveal #(#(near bea.id) #(mark.id mat.id)) :pattern "finish the near game with ?thing")
    (Beat "choose-far" "choose-far" bea.id
      "Bea asks whether they can keep the far line if she and Pavel play as a pair. Pavel says yes, provided he can choose where the piece goes and ask her to place it when it is out of reach. They agree to swap who chooses on each turn. The longer reach stays, but some moves need help."
      "The far line stays and both players work as a pair." :after #("reach") :group "rule" :reveal #(#(far mat.id)) :pattern "choose the far line with ?thing")
    (Beat "test-far" "test-far" pavel.id
      "Pavel points to a spot on the far line and asks Bea to put the paper there. She puts it one space away. ‘The next space,’ he says, and she moves it where he chose. On the next turn Bea chooses and Pavel places a piece within his reach. They discover that asking and checking takes longer than each playing alone."
      "Pavel chose the far spot and Bea checked where he meant." :after #("choose-far") :pattern "test the pair game with ?thing")
    (Beat "far-finished" "finish-far" celia.id
      "Celia writes ‘far line: choose together and ask before placing’ on a separate card for Pavel. Bea folds the game while Pavel checks the path is clear. They kept the long reach, with help on some moves and time to ask where a piece should go. Celia returns the hut's marker to its place at the Short Mat."
      "The long game used a pair rule and clear requests." :after #("test-far") :reveal #(#(far pavel.id) #(mark.id mat.id)) :pattern "finish the pair game with ?thing"))
  :rooms [street.id mat.id hut.id] :cast {celia.id street.id bea.id street.id pavel.id street.id}
  :props {mark.id mat.id paper None near None far None}
  :local {paper (Entity "item" "the paper game" #("game" "paper") "A paper game with a near line and a far line.") near (Entity "item" "the near game card" #("near card") "The card records a near line and one turn each.") far (Entity "item" "the pair game card" #("pair card") "The card records a far line and the pair rule.")}
  :fixtures [mark.id paper near far] :aliases {celia.id #("celia") bea.id #("bea") pavel.id #("pavel")}
  :answers {"what game did they play" result "what rule did they choose" rule "where is the near game card" (fn [w] (at-item w near)) "where is the pair game card" (fn [w] (at-item w far))} :village village))
(setv walkthroughs {"near-finished" #("ask celia about the game" "go to basin sports hut" "go to short mat" "try the reach with pavel" "choose the near line with bea" "test the near game with pavel" "finish the near game with celia") "far-finished" #("ask celia about the game" "go to basin sports hut" "go to short mat" "try the reach with pavel" "choose the far line with bea" "test the pair game with pavel" "finish the pair game with celia")})
(setv optional-walkthroughs {"far-finished" #("ask celia about the game" "go to basin sports hut" "go to short mat" "try the reach with pavel" "ask pavel about the near line" "ask bea about the far line" "ask pavel about choosing" "ask bea what each rule costs" "ask bea about the pieces" "ask pavel about his seat" "ask celia about the path" "ask celia about the marker" "ask celia about waiting" "ask bea about the lines" "ask pavel about the first turn" "ask pavel how he will point" "ask bea about a wrong place" "ask celia about time" "ask bea about another round" "ask pavel what his own turn means" "ask bea about a pair turn" "ask celia about putting things away" "choose the far line with bea" "test the pair game with pavel" "finish the pair game with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
