"Aki gives a lesson with Pio's pocket ruler."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "pio-kish-pocket-ruler")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      board "pio-ruler-joke-board"
      paper "pio-ruler-joke-paper"
      pebble "pio-ruler-joke-pebble"
      patch "pio-ruler-joke-patch"
      tray "pio-ruler-joke-tray")

(assert (= (ruler.one "owner") pio.id))
(assert (and (= (ruler.attribute "base") "wood")
             (ruler.allowed? "lend" pio.id)))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("pio-kish-pocket-ruler" "pio-kish" "aki-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn paper-place [w]
  (at-item w paper))

(defn pebble-place [w]
  (at-item w pebble))

(defn joke-state [w]
  (if (in "open-joke" w.story)
    "Aki opened the paper. It says it is a ruler long enough for the whole road, but it is only a paper strip."
    "A folded paper tongue has jumped up from the board. Aki hasn't opened it all the way yet."))

(defn first-try [w]
  (cond
    (in "thumb-try" w.story)
      "You guessed with your thumb and set a pebble on the board. Aki made the gap in that guess the start of the lesson."
    (in "side-try" w.story)
      "You held the ruler across the paper and moved the paper to the patch. Aki made the difference between width and length the start of the lesson."
    True
      "You haven't tried the test yet. Aki wants you to choose how to start."))

(defn paper-state [w]
  (cond
    (in "thumb-fold" w.story)
      "Aki folded the paper at the place you found and left it on the tray."
    (in "side-try" w.story)
      "The paper is open on the clear patch."
    (in "open-joke" w.story)
      "The paper is open on the board."
    True
      "The paper is folded on the board, with one end standing up."))

(defn lesson-state [w]
  (cond
    (in "thumb-fold" w.story)
      "Aki showed you how to use the ruler end to end, then folded the paper at the place you found."
    (in "side-mark" w.story)
      "Aki showed you how to turn the ruler along the long edge and compare the rest of the paper."
    (in "thumb-return" w.story)
      "Aki showed you where to start the next ruler length without leaving a gap."
    (in "side-align" w.story)
      "Aki showed you where the first ruler length ends on the long edge."
    (in "thumb-notice" w.story)
      "Aki noticed that the thumb guess left a gap and wants to try the ruler from the paper's end."
    (in "side-notice" w.story)
      "Aki noticed that the ruler was across the paper, not along its long edge."
    (in "set-test" w.story)
      "Aki has asked you to find out whether the paper is longer than the pocket ruler."
    (in "invite-aki" w.story)
      "Aki has agreed to teach, but hasn't set the test yet."
    True
      "Aki hasn't been asked to teach yet."))

(setv story-type
 (connected-story
  "Aki's Road Long Ruler"
  road.id
  "A paper tongue jumps up from a small board on Long Paddock. Pio jumps, and Aki's quick smile gives the joke away. On the paper, in large letters, are the words ROAD LONG RULER. The rest is still folded. Pio laughs, but Aki has a question for you: can you tell how long the paper really is?"
  "Let Aki teach you to compare the joke paper with Pio's pocket ruler."
  {"thumb-end" #("folded-paper" "The folded paper rests on the tray. Pio has his ruler back.")
   "side-end" #("open-paper" "The open paper lies on the clear patch. Pio has his ruler back.")}
  #(
    (Beat "open-joke" "open-joke" aki.id
      "You invite Aki to open the rest. They lift one fold, then another, and the paper runs across the board with a soft crackle. ‘Road long,’ Pio reads. ‘That's a short road.’ Aki laughs. The strip is longer than the board, but not nearly the length of Long Paddock. Aki keeps one end from curling back over the words."
      "Aki opened the joke paper on the board."
      :pattern "open the joke with ?thing")

    (Beat "invite-aki" "invite-aki" aki.id
      "Pio reaches toward the strip, ready to explain. You ask Aki instead. They look up, surprised, and then hold the paper flat with both hands. ‘All right. I'll be the teacher. You can try first, though.’ Pio takes his hand away and smiles. ‘I'll be quiet,’ he says, with a look that makes Aki laugh again."
      "Aki agreed to teach the visitor."
      :after #("open-joke")
      :pattern "invite ?thing to teach")

    (Beat "borrow-ruler" "borrow-ruler" pio.id
      "Pio goes to his home and comes back with his small wooden pocket ruler. He places it in your hand. Its rounded edge feels smooth, and both faces are plain. ‘You may borrow it for Aki's test,’ he says. ‘I'd like it back when you're done.’ Aki looks at the ruler, then at the paper, and starts to make a plan."
      "Pio lent his pocket ruler to the visitor."
      :after #("invite-aki") :reveal #(#(ruler.id "pack"))
      :pattern "borrow the ruler from ?thing")

    (Beat "set-test" "set-test" aki.id
      "Aki points along the paper's long edge. ‘Is it longer than that ruler? Don't tell me what the joke says. Show me how you know.’ They put a small tray beside the board and leave you room to work. Pio watches with his hands in his pockets. You could guess with your thumb first, or try the ruler across the paper."
      "Aki set a test about the paper's long edge."
      :after #("borrow-ruler")
      :pattern "set the test with ?thing")

    (Beat "thumb-try" "thumb-try" aki.id
      "You hold your thumb against the paper and guess where a ruler length would end. Aki finds a smooth pebble at the edge of the path, and you set it on the board beside your guess. ‘There,’ you say. Aki doesn't move the pebble. They look from your thumb to the wooden ruler and ask how you might check."
      "The visitor marked a thumb guess with a pebble."
      :after #("set-test") :carry #(ruler.id) :group "first-attempt"
      :reveal #(#(pebble board))
      :pattern "try thumb spans with ?thing")

    (Beat "thumb-notice" "thumb-notice" aki.id
      "You hold the ruler along the paper without moving the pebble. Its far end comes past your guess. ‘My thumb was too small,’ you say. ‘And we don't know the length of the ruler in thumbs yet,’ Aki adds softly. Pio starts to speak, catches Aki's eye, and closes his mouth. Aki points to the very end of the paper."
      "The thumb guess fell short of a ruler length."
      :after #("thumb-try") :carry #(ruler.id)
      :pattern "compare the thumb guess with ?thing")

    (Beat "thumb-place" "thumb-place" aki.id
      "At Aki's direction, you bring one end of the ruler to the end of the paper. You keep the ruler in your hand and line its edge up with the long edge of the strip. The pebble is still beside the old guess. ‘Start together,’ Aki says. ‘Otherwise the bit before the ruler gets left out.’ Pio gives a small nod."
      "The visitor aligned the ruler with the paper's end."
      :after #("thumb-notice") :carry #(ruler.id)
      :pattern "align the first length with ?thing")

    (Beat "thumb-return" "thumb-return" aki.id
      "You move the pebble onto the paper at the far end of the ruler. Then you lift the ruler and start its near end at the pebble. The paper ends before the ruler does. ‘One ruler and a bit,’ you say. Aki smiles. ‘Yes. Now we know why the thumb guess wasn't enough.’ The pebble holds the place between the two lengths."
      "The visitor used the pebble to join two ruler lengths."
      :after #("thumb-place") :carry #(ruler.id)
      :reveal #(#(pebble paper))
      :pattern "join the lengths with ?thing")

    (Beat "thumb-fold" "thumb-fold" aki.id
      "Aki lifts the pebble off the paper and sets it on the board. You hold the place it marked while they fold the strip there. The short part lies over the longer part. Aki puts the folded paper on the tray, where the fold stays visible. ‘That bend shows where the first ruler ended,’ they say. Pio leans in to see it."
      "Aki folded the paper at the first ruler length and placed it on the tray."
      :after #("thumb-return") :carry #(ruler.id)
      :reveal #(#(pebble board) #(paper tray))
      :pattern "fold at the pebble with ?thing")

    (Beat "thumb-end" "thumb-end" pio.id
      "You hand the pocket ruler back to Pio. He turns it over in his hand and looks at the fold on the tray. ‘I nearly told you both what to do,’ he says. Aki gives him a long look. ‘Nearly?’ Pio laughs. ‘All right, I started to. You can make the next joke too, if I get a turn at guessing.’"
      "Pio has his ruler; Aki's folded paper remains on the tray."
      :after #("thumb-fold") :carry #(ruler.id)
      :reveal #(#(ruler.id pio.id))
      :pattern "return the ruler after folding to ?thing")

    (Beat "side-try" "side-try" aki.id
      "You hold the ruler across the paper. The paper curls, so you slide it off the board onto the clear patch beside it and hold the ruler over the strip. ‘The ruler is longer,’ you say. Aki crouches beside you. They don't say yes or no. Instead, they point from the short edge of the paper to its long edge."
      "The visitor moved the paper to the patch and tried the ruler across it."
      :after #("set-test") :carry #(ruler.id) :group "first-attempt"
      :reveal #(#(paper patch))
      :pattern "try across the paper with ?thing")

    (Beat "side-notice" "side-notice" aki.id
      "You look again. The ruler reaches across the narrow part, but that isn't what Aki asked about. ‘I measured the wrong way,’ you say. ‘You compared the wrong way,’ Aki says. ‘Turn it and we can see the long edge.’ Pio crouches on the other side of the patch, careful not to put his boot on the paper."
      "Aki noticed that the first comparison was across the short edge."
      :after #("side-try") :carry #(ruler.id)
      :pattern "check the direction with ?thing")

    (Beat "side-align" "side-align" aki.id
      "You turn the ruler and line one end up with the end of the paper. Aki finds a smooth pebble at the edge of the path. You place it on the paper at the far end of the ruler, then lift the ruler again. The strip reaches past the pebble. ‘So it is longer than the ruler,’ you say. ‘Now see how much more,’ Aki replies."
      "The pebble marks the end of one ruler length on the open paper."
      :after #("side-notice") :carry #(ruler.id)
      :reveal #(#(pebble paper))
      :pattern "mark the first length with ?thing")

    (Beat "side-mark" "side-mark" aki.id
      "You start the ruler at the pebble and find that the rest of the paper is shorter than another ruler length. Aki lifts the pebble off the strip and sets it beside the paper on the patch. ‘One ruler and a bit,’ they say. The paper stays open and flat enough for Pio to see the whole long edge."
      "The visitor compared the remaining paper; Aki set the pebble beside it."
      :after #("side-align") :carry #(ruler.id)
      :reveal #(#(pebble patch))
      :pattern "compare the remaining edge with ?thing")

    (Beat "side-end" "side-end" pio.id
      "You give Pio his pocket ruler. He holds it beside the open paper without covering Aki's writing. ‘Not quite road long,’ he says. Aki grins. ‘You can still walk along it with one finger.’ Pio does, slowly, and stops at the end with a little bow. The paper remains open on the patch, with the pebble beside it."
      "Pio has his ruler; the open paper and pebble remain on the patch."
      :after #("side-mark") :carry #(ruler.id)
      :reveal #(#(ruler.id pio.id))
      :pattern "return the ruler after comparing to ?thing")

    (Beat "joke-secret" "joke-secret" aki.id
      "‘I wanted the end to jump up when Pio came close,’ Aki says. They show you how the first fold was tucked under the next one. ‘I thought he'd shout. He only jumped a little.’ Pio says that a little jump is still a jump. Aki tries not to smile, but their eyes give them away before their mouth does."
      "Aki explained how the paper joke was set."
      :after #("open-joke")
      :pattern "ask ?thing about the jump")

    (Beat "pio-work" "pio-work" pio.id
      "Pio taps his own sleeve. ‘As an inspector, I like to see where someone starts and what they compare. A number on its own doesn't show me that.’ He glances at Aki. ‘Today I'm watching instead of giving the directions.’ Aki says that watching can be hard work too. Pio agrees with a very straight face, which makes them laugh."
      "Pio described what he looks for when someone compares things."
      :after #("open-joke")
      :pattern "ask ?thing about watching")

    (Beat "ruler-wood" "ruler-wood" pio.id
      "‘It's wood,’ Pio says. ‘Small enough for my pocket, and the edge is round.’ He explains that he keeps it at home on a hook when he isn't using it. ‘The two faces are plain. For this test you can use its whole length rather than look for little marks.’ Aki says that makes the pebble a useful way to keep a place."
      "Pio described his wooden pocket ruler and its usual hook."
      :after #("borrow-ruler")
      :pattern "ask ?thing about the wood")

    (Beat "aki-ends" "aki-ends" aki.id
      "Aki holds two fingertips close together. ‘If the ends don't meet, a gap can get counted as paper. If they overlap, a bit can get counted twice.’ They draw their fingers apart, then bring them together again. ‘The pebble can show where to start the next length. It doesn't have to be a number for us to keep our place.’"
      "Aki explained why the ends need to meet."
      :after #("set-test")
      :pattern "ask ?thing about meeting ends")

    (Beat "aki-folds" "aki-folds" aki.id
      "‘A fold can keep a place too,’ Aki says. They make a little bend in the air with their hands. ‘But a fold changes the paper. A pebble can be lifted away, and the strip can stay flat.’ Pio asks which Aki likes better. ‘It depends what I want to show,’ they answer. He lets them finish before he speaks again."
      "Aki compared a fold with a removable pebble."
      :after #("set-test")
      :pattern "ask ?thing about a fold")

    (Beat "thumb-question" "thumb-question" aki.id
      "‘My thumb seemed handy,’ you say. ‘It is handy,’ Aki replies, holding up their own. ‘But mine and yours aren't the same size. We can use a thumb to guess; then we can use the same ruler all the way along to check.’ Pio holds up his thumb as well. Aki laughs. ‘Three thumbs won't make the ruler any longer.’"
      "Aki explained why a thumb guess needed a check."
      :after #("thumb-notice")
      :pattern "ask ?thing about thumbs")

    (Beat "side-question" "side-question" aki.id
      "Aki holds their hands apart, first across and then along an imaginary strip. ‘Both ways are real,’ they say. ‘I asked about the long way, though. When you tried across, I could see I hadn't pointed clearly enough.’ You point along the air with them. Pio says he understood the difference once he watched both hands move."
      "Aki used the first crosswise try to explain direction."
      :after #("side-notice")
      :pattern "ask ?thing about directions")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {pio.id road.id aki.id road.id}
  :props {ruler.id home.id board road.id paper board pebble None
          patch road.id tray road.id}
  :local {board (Entity "feature" "the joke board" #("board")
                  "A small board beside the public path.")
          paper (Entity "feature" "the joke paper" #("paper" "strip")
                  "A paper strip with ROAD LONG RULER written on it.")
          pebble (Entity "feature" "the smooth pebble" #("pebble")
                   "A small smooth pebble, useful for keeping a place.")
          patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch beside the board.")
          tray (Entity "feature" "the small tray" #("tray")
                 "A small tray beside the board.")}
  :fixtures [board paper pebble patch tray]
  :open-holders {board "on" paper "on" patch "on" tray "on"}
  :aliases {pio.id #("pio") aki.id #("aki") ruler.id #("ruler" "pocket ruler")}
  :answers {"where is the ruler" ruler-place
            "where is the paper" paper-place
            "where is the pebble" pebble-place
            "what is the joke" joke-state
            "what did i try first" first-try
            "what shape is the paper" paper-state
            "what is aki teaching" lesson-state}
  :village v))

(setv common
  #("open the joke with aki"
    "invite aki to teach"
    "borrow the ruler from pio"
    "set the test with aki"))

(setv walkthroughs
  {"thumb-end"
   (+ common #("try thumb spans with aki"
               "compare the thumb guess with aki"
               "align the first length with aki"
               "join the lengths with aki"
               "fold at the pebble with aki"
               "return the ruler after folding to pio"))
   "side-end"
   (+ common #("try across the paper with aki"
               "check the direction with aki"
               "mark the first length with aki"
               "compare the remaining edge with aki"
               "return the ruler after comparing to pio"))})

(setv optional-walkthroughs
  {"thumb-end"
   (+ common #("ask aki about the jump"
               "ask pio about watching"
               "ask pio about the wood"
               "ask aki about meeting ends"
               "ask aki about a fold"
               "try thumb spans with aki"
               "what did i try first"
               "compare the thumb guess with aki"
               "ask aki about thumbs"
               "align the first length with aki"
               "join the lengths with aki"
               "fold at the pebble with aki"
               "where is the paper"
               "return the ruler after folding to pio"))
   "side-end"
   (+ common #("ask aki about the jump"
               "ask pio about watching"
               "ask pio about the wood"
               "try across the paper with aki"
               "what did i try first"
               "check the direction with aki"
               "ask aki about directions"
               "ask aki about meeting ends"
               "mark the first length with aki"
               "ask aki about a fold"
               "compare the remaining edge with aki"
               "where is the paper"
               "return the ruler after comparing to pio"))})
