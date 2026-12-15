"A shape challenge at the gallery, using a visitor's own paper pieces."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) gallery (village.fact "little-acorn-gallery") rail (village.fact "little-acorn-gallery-height-rail")
      clip (village.fact "little-acorn-gallery-height-rail-spring-clip") erin (village.fact "erin-muir")
      tao (village.fact "tao-park") ray (village.fact "ray-soto") street (village.one gallery.id "street")
      board "fit-paper-board" piece "fit-long-piece" frame "fit-paper-frame" card "fit-challenge-card" strip "fit-folded-strip")
(assert (= (get gallery.fields "access") "public"))
(assert (= (get rail.fields "access") "public"))
(assert (gallery.allowed? "manage" erin.id))
(assert (= (clip.one "owner") gallery.id))
(assert (clip.allowed? "lend" erin.id))
(assert (not (clip.allowed? "take" tao.id)))
(setv entry-room street.id anchor-facts #("little-acorn-gallery" "little-acorn-gallery-height-rail" "little-acorn-gallery-height-rail-spring-clip" "erin-muir" "tao-park" "ray-soto"))
(defn result [w]
 (cond (in "fold-finished" w.story) "The long paper piece folds through the frame and opens behind it. Tao's challenge card is on the board."
       (in "turn-finished" w.story) "The long piece passes through the frame on its narrow edge. Ray's guide is on the board for the next player."
       True "The group has not yet completed a way through the frame."))
(defn fit-answer [w]
 (if (in "compare" w.story) "The long piece is wider than the opening when held flat, but its narrow edge fits. A fold can also make it narrower." "The group has not yet compared the piece with the opening."))
(setv story-type
 (connected-story "The Piece That Fits" street.id
  "At Little Acorn Gallery, Tao has a paper frame and a long paper piece. He wants the piece to pass through the opening without tearing either one. Ray thinks it will fit if turned; Tao thinks a fold will work. Erin has invited you inside to try their ideas at the public Height Rail, using a separate board rather than the gallery's fixed clip."
  "Compare the shapes, test a small version, then help one player prepare a challenge for the next visitor."
  {"fold-finished" #("folded-through" "The fold opens on the far side and a new player has a question to try.") "turn-finished" #("turned-through" "The piece passes edge first and a guide is ready for a new player.")}
  #((Beat "heard" "ask-challenge" tao.id
      "Tao holds the long piece against the frame. ‘It looks too wide, but I don't want to cut the opening bigger.’ Ray says, ‘Turn it sideways.’ Tao folds one corner in the air. ‘Or make it smaller for a moment.’ Erin says the gallery is open and offers a place at the height rail. She will keep the gallery clip in place; the group has its own paper board."
      "Tao and Ray proposed folding or turning without tearing the frame." :pattern "ask ?thing about the challenge")
    (Beat "enter" "accept-invitation" erin.id
      "Erin leads everyone inside to the public Height Rail. She sets the loose board on a low surface where both players can reach. The spring clip belongs to the gallery, and Erin is the person who can lend or shift it. She leaves it on the rail: the paper challenge does not need it. Tao places the frame on the board and Ray sets the long piece beside it."
      "Erin brought the players to the public rail and kept the gallery clip in place." :after #("heard") :reveal #(#(erin.id rail.id) #(tao.id rail.id) #(ray.id rail.id) #(board rail.id) #(frame board) #(piece board)) :pattern "accept the invitation from ?thing")
    (Beat "look-frame" "check-frame" frame
      "You trace the empty opening without bending its sides. Tao points to the short distance across it and the longer distance from top to bottom. ‘It is not a square,’ he says. Ray agrees to leave the frame in the same position for both tests. Erin asks them to put their fingers outside the opening so a hand does not make the gap look smaller."
      "The frame has a short width and a longer height; it will stay in one position." :after #("enter") :pattern "check the opening in ?thing")
    (Beat "look-piece" "check-piece" piece
      "Ray lays the piece flat beside the opening. Its broad face is wider than the short distance across the frame, but narrower than the opening is tall. Its long edge is taller than the opening. ‘It does not fit like this,’ Tao says. Erin asks whether that proves it cannot pass in any position. Ray lifts one edge. ‘Not yet. We only tried the flat face.’"
      "The flat face is too wide for the opening in its current position." :after #("look-frame") :pattern "check the width of ?thing")
    (Beat "compare" "compare" board
      "You hold the piece beside the frame without forcing it. On its narrow edge the paper is thinner than the opening. Tao gently folds a spare strip and sees that its width can also be reduced. Erin says the two ideas change different things: turning changes the direction presented to the opening; folding changes the shape for a while. Neither test requires a torn frame."
      "Turning presents a narrow edge; folding temporarily reduces width." :after #("look-piece") :reveal #(#(strip board)) :pattern "compare the shapes on ?thing")
    (Beat "test-turn" "test-edge" strip
      "Ray passes the spare strip edge first through the opening. The short edge enters, then the rest follows. He brings it back out and lays it flat. Tao asks whether this means the longer piece will fit too. ‘We have checked the edge, but we should also leave room on the other side for the length,’ Ray says. Erin clears the area behind the frame."
      "The spare strip passes edge first; the long piece needs room beyond the opening." :after #("compare") :pattern "test the edge of ?thing")
    (Beat "test-fold" "test-fold" strip
      "Tao folds the strip lengthwise, presses the fold with one finger, and passes the narrower shape through. It opens again on the far side, leaving a visible crease. ‘It fits, but it remembers the fold,’ he says. Ray likes that clue. Erin reminds them that the real piece belongs to the players; they can decide whether the crease is part of the challenge."
      "A folded strip passes and reopens with a crease." :after #("test-turn") :pattern "test the fold in ?thing")
    (Beat "ask-players" "ask-choice" tao.id
      "Tao wants a puzzle where the next visitor discovers the fold. Ray wants to show that a change of direction can work without a crease. Erin says both are fair, but they have one long piece today. The group can prepare one version now and save the other idea on the card. Tao asks Ray to describe his version before either makes the final mark."
      "Tao prefers a fold puzzle; Ray prefers an uncreased turn." :after #("test-fold") :pattern "ask ?thing which challenge he wants")
    (Beat "ask-ray" "ask-ray" ray.id
      "Ray moves his hand slowly through the air. ‘The player should see the wide face first, then notice that the edge is thin. I would leave a little arrow showing where there is room behind the frame.’ Tao says he would rather leave the arrow until after the first guess. Ray agrees: the guide can be face down until the player asks for it."
      "Ray would give players a chance to guess before revealing an edge-first guide." :after #("ask-players") :pattern "ask ?thing about his idea")
    (Beat "ask-erin" "ask-help" erin.id
      "Erin asks what a visitor should do if the first idea fails. Tao suggests letting them turn the frame as well as the piece. Ray points out that changing both at once would make the comparison hard to follow. They agree that the frame stays put for the first try, then the visitor may ask for a hint. Erin writes that rule on a card and leaves the answer side blank for now."
      "The first try keeps the frame still; a player can ask for a hint." :after #("ask-ray") :reveal #(#(card board)) :pattern "ask ?thing how to help a visitor")
    (Beat "ask-clip" "ask-clip" erin.id
      "Tao points to the gallery's spring clip and asks whether it could hold the frame. Erin says the clip belongs to the gallery and she is the one who can lend or shift it. She checks the board: the frame already stands securely in its paper slot. ‘We can leave the clip in its place and keep our hands free another way,’ she says. Tao presses the slot gently and sees it holds without touching the clip."
      "Erin kept the gallery clip in place and checked the frame's paper slot." :after #("ask-erin") :pattern "ask ?thing about the gallery clip")
    (Beat "ask-crease" "ask-crease" tao.id
      "Tao opens the spare folded strip on the board. He follows the crease with a finger and asks whether the next player should be told it was folded. Ray says the line is an honest clue, even if they do not explain it immediately. Erin adds that a crease is a real change to the paper, not a failure. Tao decides his question can invite a player to notice it rather than hide it."
      "Tao accepts the visible crease as a clue for the fold challenge." :after #("test-fold") :pattern "ask ?thing about the crease")
    (Beat "ask-space" "ask-space" ray.id
      "Ray places a finger beyond the frame to show where the long piece will emerge. The surface is clear for its length, but a card left there would stop it. He moves the card to the side of the board. Tao asks if the visitor can move around to look behind. Erin says yes, provided the path through the gallery remains clear. They mark the clear side with a small paper arrow."
      "Ray cleared space behind the frame and left the gallery path open." :after #("test-fold") :pattern "ask ?thing about the far side")
    (Beat "ask-first" "ask-first" erin.id
      "Erin asks the players how much they should reveal before the visitor tries. Tao suggests asking them to describe the opening. Ray adds that they can compare the broad face and the narrow edge without touching the paper. They agree to let the visitor look first, then touch, then ask for a hint if wanted. Erin says the player may stop at any point without having to finish the puzzle."
      "A visitor may look, touch, request a hint, or stop the challenge." :after #("ask-erin") :pattern "ask ?thing about the first try")
    (Beat "ask-history" "ask-history" tao.id
      "Tao remembers trying to push a wide piece straight through a gap and crumpling its corner. ‘I thought it was a test of how hard I could push,’ he says. Ray holds up the spare strip. ‘Now we can change the way it goes in.’ Tao smooths the old corner on his own piece but leaves the mark visible. He wants the next player to know that stopping to look is part of the game."
      "Tao wants the next player to have time to look instead of pushing." :after #("ask-erin") :pattern "ask ?thing about his first try")
    (Beat "fold-plan" "choose-fold" tao.id
      "You choose Tao's fold challenge. He marks the middle of the long piece lightly, so the fold will be even, and writes ‘Can it become narrow enough and then open again?’ on the card. Ray agrees to save his edge-first idea for a later round. Erin checks that the frame has room behind it before Tao makes the fold."
      "Tao marked the fold and prepared a question for the next player." :after #("ask-erin") :group "method" :pattern "choose the fold with ?thing")
    (Beat "fold-finished" "fold-through" piece
      "Tao folds the long piece at the mark. You hold the frame steady while he passes the narrow fold through and opens it behind the frame. The crease remains. Ray turns the card question upward, then puts the piece back beside the frame without hiding the crease. ‘A player can still work out how it got there,’ Tao says. Erin agrees to let the next visitor try with another strip."
      "The folded piece passed through and reopened; its crease is visible for the next player." :after #("fold-plan") :reveal #(#(piece board) #(card board)) :pattern "fold through ?thing")
    (Beat "turn-plan" "choose-turn" ray.id
      "You choose Ray's turning challenge. He draws a small arrow on the back of the card, pointing through the opening, and leaves it face down. Tao holds the frame while Ray makes sure there is clear room for the full length on the far side. ‘No folding for this round,’ Ray says. ‘We can show Tao's version next.’"
      "Ray prepared a hidden guide and cleared room for the long piece." :after #("ask-erin") :group "method" :pattern "choose the turn with ?thing")
    (Beat "turn-finished" "turn-through" piece
      "Ray turns the long piece so its width follows the tall side of the opening, then feeds its narrow edge through. You keep the frame steady; Tao catches the far end without pulling. The piece comes out flat, with no new crease. Ray leaves the guide face down beside the board. ‘The next player can ask for it,’ he says. Tao points to the spare folded strip and smiles. ‘And then we can show them mine.’"
      "The piece passed edge first without a new fold; Ray left a guide for a visitor." :after #("turn-plan") :reveal #(#(piece ray.id) #(card board)) :pattern "turn through ?thing"))
  :rooms [street.id gallery.id rail.id] :cast {erin.id street.id tao.id street.id ray.id street.id}
  :props {board None piece None frame None card None strip None}
  :local {board (Entity "feature" "the paper board" #("board") "A loose board for the challenge.") piece (Entity "item" "the long piece" #("piece") "A broad paper piece with a narrow edge.") frame (Entity "feature" "the paper frame" #("frame") "A frame with a rectangular opening.") card (Entity "item" "the challenge card" #("card") "A question and room for a hint.") strip (Entity "item" "the spare strip" #("strip") "A small paper strip for testing ideas.")}
  :fixtures [board piece frame card strip] :open-holders {board "on" frame "in"} :aliases {erin.id #("erin") tao.id #("tao") ray.id #("ray")}
  :answers {"how did the piece fit" result "what did the comparison show" fit-answer "where is the piece" (fn [w] (at-item w piece)) "where is the challenge card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"fold-finished" #("ask tao about the challenge" "accept the invitation from erin" "go to little acorn gallery" "go to height rail" "check the opening in frame" "check the width of piece" "compare the shapes on board" "test the edge of strip" "test the fold in strip" "ask tao which challenge he wants" "ask ray about his idea" "ask erin how to help a visitor" "choose the fold with tao" "fold through piece")
 "turn-finished" #("ask tao about the challenge" "accept the invitation from erin" "go to little acorn gallery" "go to height rail" "check the opening in frame" "check the width of piece" "compare the shapes on board" "test the edge of strip" "test the fold in strip" "ask tao which challenge he wants" "ask ray about his idea" "ask erin how to help a visitor" "choose the turn with ray" "turn through piece")})
(setv optional-walkthroughs {"fold-finished" #("ask tao about the challenge" "accept the invitation from erin" "go to little acorn gallery" "go to height rail" "check the opening in frame" "check the width of piece" "compare the shapes on board" "test the edge of strip" "test the fold in strip" "ask tao about the crease" "ask ray about the far side" "ask tao which challenge he wants" "ask ray about his idea" "ask erin how to help a visitor" "ask erin about the gallery clip" "ask erin about the first try" "ask tao about his first try" "choose the fold with tao" "fold through piece")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
