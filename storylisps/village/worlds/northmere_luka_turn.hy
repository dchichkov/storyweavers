"Luka's Place in the Round"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) lane (village.fact "basin-edge") luka (village.fact "luka-pond") irma (village.fact "irma-pond") aled (village.fact "aled-pond") beads (village.fact "luka-pond-tally-beads") home (village.fact "northmere-27-basin-edge") board "luka-turn-board" token "luka-turn-token" held "luka-held-turn" passed "luka-passed-turn" luka-slot "luka-turn-slot" irma-slot "irma-turn-slot" aled-slot "aled-turn-slot")
(assert (= lane.id (home.one "street")))
(assert (= irma.id (luka.one "grandparent")))
(assert (= aled.id (luka.one "parent")))
(assert (= luka.id (beads.one "owner")))
(assert (= 6 (get beads.fields "count")))
(assert (beads.allowed? "shift" luka.id))
(defn turn-answer [w] (cond (in "finish-held" w.story) "Luka returned to his saved turn; Irma took the next one." (in "finish-passed" w.story) "Luka passed his turn to Irma, then took the following one." True "Luka's turn has not yet been settled."))
(defn mark-answer [w] (cond (in "finish-held" w.story) "The board holds the saved-turn record: Luka returned, then Irma played." (in "finish-passed" w.story) "The board holds the passed-turn record: Irma played, then Luka played." True "The next turn is marked for Luka."))
(defn beads-answer [w] "Luka owns the six beads and uses one to mark whose turn comes next.")
(setv story-type (connected-story "Luka's Place in the Round" lane.id
 "Luka, Irma and Aled are playing a round of pointing games on Basin Edge. Luka marks the next turn with one of his beads. Just as his turn comes, Aled needs his help for a moment."
 "Agree what happens to Luka's turn while he steps away, then play the result."
 {"finish-held" #("finish-held" "Luka returns to his saved turn.") "finish-passed" #("finish-passed" "Irma takes Luka's turn and Luka goes next.")}
 #(
 (Beat "ask-luka" "ask-luka" luka.id
 "Luka shows the board: his name is next, then Irma's, then Aled's. A bead marks the next place. ‘I move it when a turn is finished,’ he says. Aled asks Luka to help check something at the door for a moment. Luka wants to help but does not want the others to guess what should happen to his turn. Irma says they can save it or pass it to her, if everyone agrees first."
 "Luka marks the next turn with a bead and must briefly step away." :pattern "ask ?thing about the round")
 (Beat "ask-irma" "ask-irma" irma.id
 "Irma says she can wait for Luka to return, or take the turn he offers and let him go after her. ‘Those are different plans,’ she says. ‘If I take his turn, I should not also take the next one before he plays.’ Luka agrees. Aled says the door check will be short but he cannot promise exactly how long. No one has moved the bead yet."
 "Irma can wait or take the offered turn and leave Luka the following one." :pattern "ask ?thing about the turn" :after #("ask-luka"))
 (Beat "check-board" "check-board" luka.id
 "Luka points to his place on the board and then to Irma's. The bead is beside his name. He asks you to say whose turn it marks. ‘Yours,’ you reply. Irma says that if they save it, the bead should stay there while he is away. If he passes, she will move it to her place before playing, then leave it at his place so he has a turn on return. Luka says he will choose before leaving."
 "The bead marks Luka; the choice determines whether it stays or moves." :pattern "check the board with ?thing" :after #("ask-irma"))
 (Beat "choose-held" "choose-held" luka.id
 "You suggest saving Luka's turn. Luka agrees and leaves the bead by his name. Irma says she will wait and will not play his turn while he is away. Aled takes Luka to the door for the check. The board still shows Luka next, so anyone who looks can see that the round has paused rather than moved on."
 "Luka's bead stays by his name while he helps Aled." :pattern "save the turn with ?thing" :after #("check-board") :group "choice" :reveal #(#(luka.id home.id) #(aled.id home.id) #(held board)))
 (Beat "choose-passed" "choose-passed" luka.id
 "You suggest that Luka pass the turn to Irma and play after her. Luka agrees and moves the bead to Irma's place. Irma repeats that she gets one turn, then will mark Luka next. Aled takes Luka to the door. The board now tells Irma she can play without making up the agreement on her own."
 "Luka offers Irma the turn and marks her place before leaving." :pattern "pass the turn with ?thing" :after #("check-board") :group "choice" :reveal #(#(luka.id home.id) #(aled.id home.id) #(token irma-slot)))
 (Beat "play-held" "play-held" irma.id
 "Irma waits until Luka and Aled return from the door. Luka takes his saved pointing turn; Irma shows the matching card, and Luka moves the bead to her place. Irma then takes her turn and moves it to Aled's place. ‘We waited, so the order stayed as it was,’ Luka says. The saved-turn record remains on the board for the group to check."
 "Luka played the saved turn, then Irma played." :pattern "play the saved turn with ?thing" :after #("choose-held") :reveal #(#(luka.id lane.id) #(aled.id lane.id) #(token aled-slot)))
 (Beat "play-passed" "play-passed" irma.id
 "Irma takes the offered pointing turn while Luka is away, then places the bead beside Luka's name. When Luka and Aled return, she shows him the board and says she played once. Luka takes the following turn and moves the bead to Aled's place. ‘You did not take two turns while I was gone,’ he says. Irma agrees; the passed-turn record shows the order they played."
 "Irma used the offered turn and Luka played after returning." :pattern "play the passed turn with ?thing" :after #("choose-passed") :reveal #(#(luka.id lane.id) #(aled.id lane.id) #(token aled-slot) #(passed board)))
 (Beat "finish-held" "finish-held" luka.id
 "Luka reads the saved-turn record: he returned, played, and Irma followed. The bead made the pause visible while he was at the door. Aled thanks him for helping and asks what would happen next time. Luka says they should agree again; saving worked today because Irma was willing to wait. The board and its record remain available to inspect."
 "The saved turn kept Luka first and Irma second." :pattern "finish the saved turn with ?thing" :after #("play-held") :group "ending")
 (Beat "finish-passed" "finish-passed" luka.id
 "Luka reads the passed-turn record: Irma played once while he was away, then he played on return. He says the mark told him where the round had reached without asking him to remember a silent change. Irma says she could play without taking another turn from him. Aled thanks Luka for the help, and the record remains on the board."
 "Passing let Irma play once, with Luka next on return." :pattern "finish the passed turn with ?thing" :after #("play-passed") :group "ending")
 (Beat "ask-beads" "ask-beads" luka.id
 "Luka shows his six tally beads and chooses one to mark the turn. The others stay together with him. ‘They are mine, so I will move the marker when we agree,’ he says. Irma asks if the group needs a bead for every player. Luka says no: this bead shows only whose turn is next, and the names on the board show the order. He puts it back beside his name."
 "Luka uses one of his six beads to mark the next turn." :pattern "ask ?thing about the beads" :after #("ask-luka"))
 (Beat "ask-return" "ask-return" aled.id
 "Aled explains that he needs Luka to check whether the door is shut, then they will come straight back. He does not ask Irma to enter the family home. Luka asks if the round can begin again before he returns. ‘Only if you choose to pass the turn,’ Aled says. ‘We should not make that choice for you while you are away.’ Irma agrees and waits for Luka's answer."
 "Aled and Luka will check the door and return; Luka chooses what happens while he is away." :pattern "ask ?thing about returning" :after #("ask-irma"))
 (Beat "ask-order" "ask-order" luka.id
 "Luka reads the names in order: himself, Irma, then Aled. The bead is beside his name because his turn is next. Irma asks what the bead means after someone has played. ‘Move it to the next person,’ Luka says. ‘It does not show who won the last turn.’ Aled repeats that distinction. They can use the same board whether the game is paused or someone offers a turn to another player."
 "The bead marks the next player, not the winner of the last turn." :pattern "ask ?thing about the order" :after #("ask-luka"))
 (Beat "ask-offer" "ask-offer" luka.id
 "You ask Luka whether passing the turn is required. He says no; he could ask Irma to wait. If he passes, he wants her to take one turn and then mark him next, because he still wants to play when he comes back. Irma says she is happy with either plan. Aled waits by the door while the two players settle the rule, rather than moving the bead for Luka."
 "Luka can save the turn or offer it to Irma on a clear condition." :pattern "ask ?thing about passing" :after #("ask-irma"))
 (Beat "ask-help" "ask-help" aled.id
 "Aled explains the door check without asking Luka to rush. He wants another pair of eyes to see that the door has closed, and Luka has offered to help. Irma can keep the game board where it is on the street. Luka asks whether Aled will play a turn while they are away. ‘No,’ Aled says, ‘we will come back together before I take mine.’ The bead stays beside Luka while the choice remains open."
 "Aled needs a short door check and will return before taking his own turn." :pattern "ask ?thing about the door check" :after #("ask-irma"))
 (Beat "ask-marker" "ask-marker" irma.id
 "Irma points at the bead beside Luka's name. If it remains there, she can tell the round is waiting for him. If he moves it to her name, she can take the offered turn. ‘After that I will put it back beside Luka, not beside my own name again,’ she says. Luka asks her to tell him what happened when he comes back. Irma agrees to show the board and say the order aloud."
 "The marker can show a pause or a passed turn, and Irma will explain it on return." :pattern "ask ?thing about the marker" :after #("check-board"))
 (Beat "ask-story" "ask-story" luka.id
 "Luka describes the pointing game: each player chooses a mark, then another player shows a card. They can enjoy a match without keeping a score today. The important part of this round is that each person gets a turn and knows who follows. Irma says she will show a card for Luka when he plays, whether that is immediately after his return or after her offered turn. Aled says he can join again once the two have finished."
 "The game uses pointing and cards; the board keeps the playing order clear." :pattern "ask ?thing about playing" :after #("check-board"))
 (Beat "ask-witness" "ask-witness" aled.id
 "Aled asks how he will know what happened if Irma plays while he is at the door. Irma says she will leave the marker beside Luka and tell them she took exactly one turn. Luka suggests a small record on the board as well. ‘Then I can see it before I ask,’ he says. If they save the turn, the record can say the round waited. Both plans give Aled the same chance to understand on return."
 "A record can show whether the round waited or Irma played once." :pattern "ask ?thing about the record" :after #("check-board"))
 (Beat "ask-choice" "ask-choice" irma.id
 "Irma looks at Luka rather than moving the marker herself. ‘You can decide whether to offer me your turn,’ she says. Luka asks whether she minds waiting. She says she does not, but would enjoy playing if he prefers to pass. Aled says he can wait for the decision. The group has enough information to choose without assuming they must choose the quicker plan."
 "Irma accepts either choice and leaves the offer to Luka." :pattern "ask ?thing about choosing" :after #("check-board"))
 (Beat "ask-next" "ask-next" luka.id
 "Luka traces the route from his place to Irma's and then Aled's. If they save the turn, he plays first and Irma follows; after her turn the marker goes to Aled. If he passes, Irma plays once and leaves the marker at Luka, and after his turn it goes to Aled. ‘In both plans Aled is next after we have each played,’ Luka says. Irma agrees that the order of those two turns is what changes."
 "Either plan reaches Aled next after Luka and Irma have each played once." :pattern "ask ?thing about who follows" :after #("check-board"))
 (Beat "ask-pause" "ask-pause" irma.id
 "You ask Irma what waiting would cost. She says she will have to pause the game until Luka returns, but she is happy to do so. If Luka passes, she can play sooner and he gets the next turn, so neither choice gives her two turns. Luka says he likes knowing both options are real. Aled points to the bead and asks the group to settle its place before he and Luka leave."
 "Irma can wait, or play once and leave the next turn to Luka." :pattern "ask ?thing about waiting" :after #("check-board")))
 :rooms [lane.id home.id] :closed [home.id] :cast {luka.id lane.id irma.id lane.id aled.id lane.id} :props {beads.id luka.id board lane.id token luka-slot held None passed None luka-slot board irma-slot board aled-slot board}
 :local {luka-slot (Entity "feature" "Luka turn place" #("luka place") "Luka is next when the marker is here.") irma-slot (Entity "feature" "Irma turn place" #("irma place") "Irma is next when the marker is here.") aled-slot (Entity "feature" "Aled turn place" #("aled place") "Aled is next when the marker is here.") board (Entity "feature" "turn board" #("board") "The names show the order and a marker shows the next turn.") token (Entity "feature" "turn marker" #("marker") "Luka uses one bead to mark whose turn is next.") held (Entity "item" "saved turn record" #("record") "Luka returns for his turn, then Irma plays.") passed (Entity "item" "passed turn record" #("record") "Irma plays once while Luka is away, then Luka plays.")}
 :fixtures [board token held passed beads.id] :open-holders {board "on" luka-slot "on" irma-slot "on" aled-slot "on"} :aliases {luka.id #("luka") irma.id #("irma") aled.id #("aled")}
 :answers {"turn" turn-answer "mark" mark-answer "beads" beads-answer} :village village))
(setv entry-room lane.id anchor-facts #("basin-edge" "northmere-27-basin-edge" "luka-pond" "irma-pond" "aled-pond" "luka-pond-tally-beads") walkthroughs {"finish-held" #("ask luka about the round" "ask irma about the turn" "check the board with luka" "save the turn with luka" "play the saved turn with irma" "finish the saved turn with luka") "finish-passed" #("ask luka about the round" "ask irma about the turn" "check the board with luka" "pass the turn with luka" "play the passed turn with irma" "finish the passed turn with luka")})
(setv optional-walkthroughs {"finish-held" #("ask luka about the round" "ask luka about the beads" "ask luka about the order" "ask irma about the turn" "ask aled about returning" "ask luka about passing" "ask aled about the door check" "check the board with luka" "ask irma about waiting" "ask irma about the marker" "ask luka about playing" "ask aled about the record" "ask irma about choosing" "ask luka about who follows" "save the turn with luka" "play the saved turn with irma" "finish the saved turn with luka")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
