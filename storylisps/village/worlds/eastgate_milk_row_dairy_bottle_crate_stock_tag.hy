"Enzo's Missing Turn at Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "milk-row-dairy-bottle-crate-stock-tag")
      dairy (v.fact "milk-row-dairy")
      crate (v.fact "milk-row-dairy-bottle-crate")
      road (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane"))

(assert (and (= (tag.attribute "base") "wood")
             (= (tag.one "owner") dairy.id)
             (= (tag.one "kept-at") crate.id)))
(assert (and (= (get crate.fields "setting") "inside")
             (= (get (get crate.slots "shelf") "access") "keeper")
             (= (get (get crate.slots "shelf") "height") "high")))
(assert (and (tag.allowed? "shift" lia.id)
             (not (tag.allowed? "take" lia.id))))
(assert (and (= (road.attribute "access") "open")
             (in "market-walk" (road.targets "joins"))))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get enzo.fields "pronouns") "he")
             (in enzo.id (lia.targets "neighbor"))
             (> (get enzo.fields "age") (get lia.fields "age"))))

(setv entry-room road.id
      anchor-facts #("milk-row-dairy-bottle-crate-stock-tag"
                     "milk-row-dairy" "milk-row-dairy-bottle-crate"
                     "milk-row" "lia-kent" "mel-kent" "enzo-lane")
      board "turn-game-board"
      patch "turn-pavement-patch"
      paper "turn-game-paper"
      tail "turn-paper-tail")

(defn paper-place [w]
  (at-item w paper))

(defn tag-place [w]
  (at-item w tag.id))

(defn tail-place [w]
  (at-item w tail))

(defn middle-state [w]
  (cond
    (in "old-play" w.story)
      "Enzo has played the recovered middle: one turn between the tap and the clap."
    (in "read-fold" w.story)
      "The fold says turn once. Enzo thinks that may be the missing middle."
    (in "wrong-try" w.story)
      "Mel tried two claps, but that left out the turn Enzo remembers. The middle is still uncertain."
    (in "remember-ends" w.story)
      "Enzo remembers a tap at the start and a clap at the end, but not the middle."
    True
      "Enzo has not yet said what he remembers of the game."))

(defn game-state [w]
  (cond
    (in "new-play" w.story)
      "The new game has been played: two taps and a point."
    (in "old-play" w.story)
      "The old game has been played with one turn in the middle."
    (in "choose-new" w.story)
      "Mel chose a new game, but the first round is not finished."
    (in "choose-old" w.story)
      "Enzo chose to recover the old game, but the first round is not finished."
    (in "compare-games" w.story)
      "Enzo and Mel have two ideas. Neither has been chosen."
    True
      "Enzo is trying to remember a game; no version has been chosen."))

(defn paper-state [w]
  (cond
    (in "fit-tail" w.story)
      "The paper split at its fold. The loose tail is beside the larger piece, not joined to it."
    (in "lift-tail" w.story)
      "The paper split at its fold. You are holding the loose tail."
    (in "split-fold" w.story)
      "The paper split at its fold. The loose tail and the larger piece are on the board."
    (in "read-fold" w.story)
      "The paper is still in one piece. A few words can be read at the fold."
    True
      "The game paper is folded; nobody has read the words inside the fold yet."))

(setv story-type
 (connected-story
  "Enzo's Missing Turn at Milk Row"
  road.id
  "A folded paper glides across Milk Row and stops against your boot. Enzo reaches after it too late. ‘That's the game, or what I wrote of it. I can't remember the middle!’ His neighbor Lia has the dairy's small red stock tag in her hand; she has just brought it from the Bottle Crate shelf. Mel is already tapping a rhythm on a little board. Enzo wants his old game back. Mel wants to make a new one."
  "Catch the game paper and help Enzo and Mel play either the remembered game or a new one."
  {"old-end" #("old-game" "The two pieces of the game paper rest beside each other on the board.")
   "new-end" #("new-game" "The game paper and the red stock tag remain on the board.")}
  #(
    (Beat "catch-paper" "catch-paper" enzo.id
     "You stop the paper with your boot before it reaches the curb, then lift it onto the little board. Enzo lets out a breath. ‘I thought I could catch it with one hand,’ he says. ‘I forgot about the breeze.’ The paper has a blue line on it and a deep fold. Mel holds the board steady while you let go."
     "You moved Enzo's game paper from the pavement to the board."
     :reveal #(#(paper board))
     :pattern "rescue the paper with ?thing")

    (Beat "remember-ends" "remember-ends" enzo.id
     "Enzo taps the board once with a finger. ‘It started like that. And it ended with a clap.’ He brings his hands together, then waits and frowns at the space between the sounds. ‘There was something in the middle. I can almost feel it.’ Mel watches his hands. Lia smiles, but doesn't supply a word for him."
     "Enzo remembered the first tap and the last clap."
     :after #("catch-paper")
     :pattern "hear the ends from ?thing")

    (Beat "wrong-try" "wrong-try" mel.id
     "‘Two claps!’ Mel says. They tap, clap twice and finish with a third clap. Enzo tries it, but his feet stay still. ‘That sounds good, but I remember turning. I don't think I stood in one place.’ Mel stops, then laughs. ‘I made it into a different game before we even chose.’ They offer Enzo another try rather than insist."
     "Mel's guess produced no turn, which helped Enzo remember one."
     :after #("remember-ends")
     :pattern "try the missing beat with ?thing")

    (Beat "read-fold" "read-fold" enzo.id
     "You hold the edge of the paper down while Enzo peers into the fold. Between the blue line and a crease are the words ‘turn once’. He had written them small, and the fold nearly hid them. ‘That could be it,’ he says. He doesn't pull the paper flat yet. Mel traces a turn in the air with one finger."
     "You and Enzo found the words turn once inside the fold."
     :after #("catch-paper")
     :pattern "read the fold with ?thing")

    (Beat "compare-games" "compare-games" mel.id
     "Mel taps the board. ‘We could try your tap, turn and clap. Or we could have two taps and a point, and call that ours.’ Enzo likes the sound of his old turn. Lia likes that the new game has room for a quiet point as well as a noise. The paper stays where you placed it while they wait for your suggestion."
     "The group has an old game and a new game to choose between."
     :after #("wrong-try" "read-fold")
     :pattern "weigh the games with ?thing")

    (Beat "choose-old" "choose-old" enzo.id
     "‘Let's find your old turn,’ you say. Enzo grins at Mel. ‘Will you try it with me, even if I'm slow?’ ‘Only if you let me be slow too,’ they answer. He looks again at the folded paper, because he wants to see the whole line before they begin. Nobody moves the paper yet; the choice is a plan, not a move."
     "Enzo chose to try the old game."
     :after #("compare-games") :group "game-choice"
     :pattern "choose the old game with ?thing")

    (Beat "split-fold" "split-fold" enzo.id
     "Enzo presses the fold flat with his thumb. A dry tearing sound cuts across the quiet street. The narrow end of the paper has come away in his hand. ‘Oh! I thought that fold would hold.’ He puts the loose tail beside the larger piece on the board. The words are still there, but now they run across two pieces instead of one."
     "Enzo's attempt to flatten the paper split off its tail."
     :after #("choose-old") :reveal #(#(tail board))
     :pattern "flatten the fold with ?thing")

    (Beat "lift-tail" "lift-tail" enzo.id
     "You lift the loose tail by its corner. A little blue line runs right to its torn edge. Enzo bends close without taking it from you. ‘I was so busy trying to see all the words that I pressed too hard,’ he says. The larger piece stays on the board. You hold the tail up to the light and find the rest of the line."
     "You lifted the torn tail; the larger piece remains on the board."
     :after #("split-fold") :reveal #(#(tail "pack"))
     :pattern "lift the torn tail with ?thing")

    (Beat "fit-tail" "fit-tail" enzo.id
     "You set the tail beside the larger piece and bring the blue lines together. The edges fit, though they will not hold themselves joined. Enzo reads, ‘Tap, turn once, clap.’ Mel follows each word with a finger, then draws their hand away so the little tail stays in place. ‘We can play it,’ Enzo says, ‘even with the paper in two pieces.’"
     "You matched the two loose pieces and Enzo read the old sequence."
     :after #("lift-tail") :carry #(tail) :reveal #(#(tail board))
     :pattern "fit the torn edge with ?thing")

    (Beat "old-play" "old-play" enzo.id
     "Enzo taps the board, turns once and claps. Mel follows him, turning the other way and arriving at the clap a moment later. Lia tries it with them; their three claps sound like a small falling stack. Enzo laughs so hard he has to start again. This time he keeps his hands away from the paper, leaving both loose pieces where you matched them."
     "Enzo and Mel played the recovered tap, turn and clap."
     :after #("fit-tail")
     :pattern "play the old turn with ?thing")

    (Beat "old-end" "old-end" enzo.id
     "‘There it is,’ Enzo says, and makes one more turn without looking down. He is pleased with the game and sorry about the paper. Mel points to the two matched edges. ‘We can still read it. Just don't blow on it.’ Enzo cups a hand near the board while the breeze passes, without picking up either piece."
     "The old game was recovered, but its paper remains torn."
     :after #("old-play")
     :pattern "finish the old game with ?thing")

    (Beat "choose-new" "choose-new" mel.id
     "‘Let's make the new one,’ you say. Mel taps twice in the air and points at Enzo, who points back with an uncertain smile. ‘Those are the moves,’ they say, ‘but we need a place to point to when nobody wants to be the target.’ Lia glances at the board and considers the small red tag in her hand. Nothing has moved yet."
     "Mel chose the new game; the tag is still with Lia."
     :after #("compare-games") :group "game-choice"
     :pattern "choose the new game with ?thing")

    (Beat "shift-tag" "shift-tag" lia.id
     "Lia sets the dairy's red stock tag on the board. ‘I'll shift it here for a moment. It can mark where to point, and I'll take it back for the Bottle Crate afterward.’ The oval wood lands with a soft knock. She keeps the decision about the dairy's tag in her own hands; Mel points near it, not at Lia."
     "Lia shifted the stock tag from her hand to the board."
     :after #("choose-new") :reveal #(#(tag.id board))
     :pattern "ask ?thing to shift the tag")

    (Beat "raise-paper" "raise-paper" mel.id
     "You lift the folded game paper from the board so there is room around the tag. Mel taps the clear wood twice, then points at the red oval. ‘No turn at all,’ they say, pleased. Enzo tries to add one anyway and points behind himself by mistake. Mel waits for him to face the board again before they start the count."
     "You lifted the paper while Mel tried the new moves."
     :after #("shift-tag") :reveal #(#(paper "pack"))
     :pattern "raise the paper with ?thing")

    (Beat "new-play" "new-play" mel.id
     "You set the folded paper back at the edge of the board. Mel calls, ‘Tap, tap, point!’ Enzo taps too quickly the first time, then matches their pace. Lia points at the tag with a soft ‘There!’ and Mel answers, ‘Exactly there.’ The paper stays whole, and the red oval remains visible beside it as they play another round."
     "You returned the paper, and the group played the new game."
     :after #("raise-paper") :carry #(paper)
     :reveal #(#(paper board))
     :pattern "call the new rhythm with ?thing")

    (Beat "new-end" "new-end" mel.id
     "Mel offers Enzo the first call. He takes a breath, taps twice and points so carefully that Mel nearly laughs before their turn. ‘It's not my old game,’ he says, ‘but I can remember this one.’ Lia leaves the tag on the board for the moment. The folded paper lies beside it, ready for Enzo to take when they are done."
     "The new game was played; the paper and tag remain on the board."
     :after #("new-play")
     :pattern "finish the new game with ?thing")

    (Beat "enzo-sound" "enzo-sound" enzo.id
     "‘The clap is the part I could hear first,’ Enzo says. He makes a small one against his palm. ‘A great loud clap would be fun, but a small one still counts. I don't want anyone to have to make a noise they don't like.’ He offers Mel his open palm, and they answer with a tap of one finger."
     "Enzo described the sound he remembered."
     :after #("remember-ends")
     :pattern "ask ?thing about the last sound")

    (Beat "mel-idea" "mel-idea" mel.id
     "Mel holds up two fingers. ‘I like a game you can change. If someone can't turn, a point could be their turn instead.’ They curl the fingers back into a fist. ‘But I was wrong to say the two claps were what Enzo remembered. That was my idea.’ Enzo nods. He seems glad they have given the idea a name of its own."
     "Mel separated their new idea from Enzo's memory."
     :after #("wrong-try")
     :pattern "ask ?thing about changing a move")

    (Beat "lia-tag" "lia-tag" lia.id
     "‘The tag belongs to the dairy,’ Lia says. ‘I brought it from the high shelf at the Bottle Crate. It is for marking stock, so I need it back there when we're done.’ She describes its plain red face and round edge. Mel asks if it has a picture on the back. ‘No picture,’ Lia says, ‘just plain wood there too.’"
     "Lia explained the stock tag and where she brought it from."
     :pattern "ask ?thing about the red tag")

    (Beat "enzo-line" "enzo-line" enzo.id
     "Enzo describes writing the blue line beside the game. ‘I wanted my eye to find the first word. Then I folded it and put the middle under the fold.’ He gives the line a disappointed look. ‘A fine way to help myself remember!’ Mel says the line did help them find the words, even if it didn't do the whole job."
     "Enzo explained why he drew the blue line."
     :after #("read-fold")
     :pattern "ask ?thing about the blue line")

    (Beat "mel-point" "mel-point" mel.id
     "‘A point can be tiny,’ Mel says, moving one finger no farther than the edge of the board. ‘Or it can be as big as this.’ They stretch their arm out and nearly touch Enzo's shoulder. ‘Sorry! I like the tiny one better when we stand close.’ Enzo steps aside and gives them a very small point in return."
     "Mel showed two sizes of point."
     :after #("compare-games")
     :pattern "ask ?thing to show a point")

    (Beat "lia-space" "lia-space" lia.id
     "Lia takes a step back from the board and opens her arms to measure the space. ‘If we turn, we can give each other a little room. If we point, we can keep the point low.’ Enzo tries a slow turn without touching her. Mel watches his feet and makes room for a second person beside him."
     "Lia found room beside the board for a turn or a point."
     :after #("compare-games")
     :pattern "find turning space with ?thing")
   )
  :rooms [road.id]
  :cast {lia.id road.id mel.id road.id enzo.id road.id}
  :props {tag.id lia.id
          board road.id
          patch road.id
          paper patch
          tail None}
  :local {
    board (Entity "feature" "the game board" #("board")
            "A small wooden board with room for a paper and a tag.")
    patch (Entity "feature" "the pavement patch" #("patch")
            "A clear patch of pavement beside the curb.")
    paper (Entity "item" "the game paper" #("paper")
            "A piece of game paper with a blue line and a deep fold.")
    tail (Entity "item" "the paper tail" #("tail")
           "The narrow end of the game paper, with a blue line at its edge.")}
  :fixtures [tag.id board patch paper tail]
  :open-holders {board "on" patch "on"}
  :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")
            tag.id #("stock tag" "red tag" "tag")}
  :answers {"where is the game paper" paper-place
            "where is the stock tag" tag-place
            "where is the paper tail" tail-place
            "what is the missing middle" middle-state
            "what game are we playing" game-state
            "what happened to the paper" paper-state}
  :village v))

(setv common
 #("rescue the paper with enzo"
   "where is the game paper"
   "hear the ends from enzo"
   "try the missing beat with mel"
   "what is the missing middle"
   "read the fold with enzo"
   "what is the missing middle"
   "weigh the games with mel"
   "what game are we playing"
   "where is the game paper"))

(setv old-route
 #("choose the old game with enzo"
   "what game are we playing"
   "where is the game paper"
   "what happened to the paper"
   "where is the paper tail"
   "flatten the fold with enzo"
   "what happened to the paper"
   "where is the paper tail"
   "lift the torn tail with enzo"
   "where is the paper tail"
   "fit the torn edge with enzo"
   "where is the paper tail"
   "play the old turn with enzo"
   "what is the missing middle"
   "finish the old game with enzo"))

(setv new-route
 #("choose the new game with mel"
   "what game are we playing"
   "where is the stock tag"
   "ask lia to shift the tag"
   "where is the stock tag"
   "where is the game paper"
   "raise the paper with mel"
   "where is the game paper"
   "call the new rhythm with mel"
   "where is the game paper"
   "where is the stock tag"
   "finish the new game with mel"))

(setv walkthroughs
 {"old-end" (+ common old-route)
  "new-end" (+ common new-route)})

(setv optional-walkthroughs
 {"old-end" (+ common
                #("ask enzo about the last sound"
                  "ask mel about changing a move"
                  "ask lia about the red tag"
                  "ask enzo about the blue line"
                  "ask mel to show a point"
                  "find turning space with lia")
                old-route)
  "new-end" (+ common
                #("ask lia about the red tag"
                  "ask enzo about the blue line"
                  "ask mel to show a point"
                  "find turning space with lia"
                  "ask mel about changing a move"
                  "ask enzo about the last sound")
                new-route)})
