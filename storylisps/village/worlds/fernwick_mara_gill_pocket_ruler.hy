"A game on School Brae waits for the right turn."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "mara-gill-pocket-ruler")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      lane (v.fact "cress-lane")
      board "ruler-turn-board"
      flap "ruler-turn-flap"
      patch "ruler-turn-patch"
      start-square "ruler-turn-start"
      middle-square "ruler-turn-middle"
      end-square "ruler-turn-end"
      counter "ruler-turn-counter")

(assert (and (= (ruler.one "owner") mara.id)
             (= (ruler.one "kept-at") home.id)
             (ruler.allowed? "lend" mara.id)
             (= (ruler.attribute "base") "wood")))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (< (get lake.fields "age") (get tom.fields "age"))))
(assert (= (get home.fields "access") "family"))
(assert (and (in lane.id (street.targets "joins"))
             (= (street.attribute "access") "open")))
(assert (and (in mara.id (sam.targets "neighbor"))
             (in sam.id (lake.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("mara-gill-pocket-ruler" "mara-gill" "tom-gill"
                     "sam-flint" "lake-flint" "fernwick-25-school-brae"
                     "school-brae" "cress-lane"))

(defn counter-place [w]
  (at-item w counter))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn interrupted-turn [w]
  (cond
    (in "resume-play" w.story)
      "Tom finished the interrupted turn by moving the counter to the end square. Lake is next."
    (in "restart-play" w.story)
      "Tom made the first move of the new game. Lake is next."
    (in "lake-corrects" w.story)
      "Tom's turn was interrupted before he moved. Lake was waiting for their turn after his."
    (in "hear-tom" w.story)
      "Tom remembers reaching for a move, but Sam and Lake have not yet agreed about the turn."
    True
      "Sam thinks it was Lake's turn. The players have not yet told you what they remember."))

(defn lake-choice [w]
  (cond
    (in "restart-play" w.story)
      "Lake chose a new game. Tom has moved the counter from the start to the middle."
    (in "restart-place" w.story)
      "Lake chose a new game. The counter is on the start square, ready for Tom."
    (in "choose-restart" w.story)
      "Lake chose a new game. The counter is still on the patch."
    (in "resume-play" w.story)
      "Lake chose to resume. Tom has moved the counter from the middle to the end."
    (in "resume-place" w.story)
      "Lake chose to resume. The counter is on the middle square, ready for Tom."
    (in "choose-resume" w.story)
      "Lake chose to resume. The counter is still on the patch."
    (in "offer-choice" w.story)
      "Lake can choose to resume Tom's interrupted turn or start a new game."
    True
      "Lake has not chosen how the game will continue."))

(defn clue-state [w]
  (cond
    (in "lake-shows" w.story)
      "Lake showed you the pale line at the middle square and remembered Tom's hand there before the wind."
    (in "fold-flap" w.story)
      "The loose flap is off the board. A pale line can be seen beside the middle square."
    (in "lake-corrects" w.story)
      "Lake remembers Tom reaching over the middle square. The flap still covers the board."
    True
      "The flap covers the board; you have not yet heard Lake's account."))

(defn sam-memory [w]
  (cond
    (in "sam-admits" w.story)
      "Sam heard the flap and saw the counter fall. They did not see whose hand was over the board."
    (in "hear-sam" w.story)
      "Sam heard the flap and saw the counter fall. They guessed that Lake had been playing."
    True
      "Sam is beside the game. You have not yet asked what they saw."))

(setv story-type
  (connected-story
    "Lake and the Flying Square"
    street.id
    "A blue counter darts off a cardboard board and taps the curb on School Brae. A loose paper flap has fallen over the squares. ‘Lake's turn!’ Sam says, reaching toward the counter. ‘Wait,’ says Lake. Tom keeps his hand in the air. Mara has a small ruler in her pocket, and the wind is still stirring the paper."
    "Find out whose turn was interrupted, then help Lake choose how the game will continue."
    {"resume-end" #("turn-resumed" "The blue counter rests at the end of the board.")
     "restart-end" #("game-restarted" "The blue counter rests at the middle of the board.")}
    #(
      (Beat "hear-sam" "hear-sam" sam.id
        "Sam catches the flap before it can blow farther, but lets it settle over the board. ‘I heard the paper go and saw the counter fall,’ they say. ‘I thought Lake had just moved it. I nearly put it at the end for them.’ Lake shakes their head. Tom looks at his raised hand, then at the covered squares."
        "Sam guessed it was Lake's turn after seeing the counter fall."
        :pattern "hear the fall from ?thing")

      (Beat "hear-tom" "hear-tom" tom.id
        "Tom lowers his hand slowly. ‘I was reaching for the counter,’ he says. ‘I wanted to get it to the last square, but the paper came up before I touched it.’ He speaks softly, and the scrape of a boot almost covers his words. Sam stops reaching for the counter. ‘Then I may have got that wrong,’ they say."
        "Tom remembers reaching for the counter before the wind."
        :after #("hear-sam") :pattern "hear the reaching from ?thing")

      (Beat "lake-corrects" "lake-corrects" lake.id
        "‘It was Tom's turn, Sam,’ Lake says. ‘Mine comes after his. He was pointing at the middle square, and I was waiting.’ They point at the flap, not at the counter on the pavement. Sam looks from Lake to Tom. ‘I heard the noise and guessed too fast.’ Lake wants Tom to have a chance to play, but has not yet chosen how."
        "Lake corrected Sam: Tom's turn was interrupted."
        :after #("hear-tom") :pattern "hear the correction from ?thing")

      (Beat "fold-flap" "fold-flap" board
        "You lift the loose flap off the board and fold it back onto the clear patch beside the curb. The three squares appear. A pale line runs beside the middle one; the end square is clean. The counter is still on the patch, a little way from the paper. Lake crouches to look at the line, while Sam holds the edge of the board."
        "The flap is on the patch, exposing the squares and pale line."
        :after #("lake-corrects") :reveal #(#(flap patch))
        :pattern "fold the flap from ?thing")

      (Beat "lake-shows" "lake-shows" lake.id
        "Lake puts a finger beside the pale line. ‘Tom's sleeve brushed that bit. I saw his hand here, and the counter was here too, before the wind took it.’ Tom nods. ‘I was going to move it one square, to the end.’ Lake lifts their finger clear. The line helps them remember where the counter was; it is not a new mark."
        "Lake connected the pale line with the counter's earlier place."
        :after #("fold-flap") :pattern "follow the line with ?thing")

      (Beat "sam-admits" "sam-admits" sam.id
        "Sam bends to see the line from Lake's side. ‘I only saw the counter after it fell,’ they say. ‘I shouldn't have put it at the end. That would have made a move for Tom, and I hadn't seen him make one.’ Lake gives them a quick smile. Tom looks less worried. The blue counter remains on the patch, within reach of everyone."
        "Sam separated what they saw from their mistaken guess."
        :after #("lake-shows") :pattern "compare the memory with ?thing")

      (Beat "ask-ruler" "ask-ruler" mara.id
        "Mara takes her small wooden ruler from her pocket and holds it across her palm. ‘I brought it from home to measure these squares,’ she says. ‘The middle and end looked much the same when the flap went over them.’ Tom asks whether you can help compare them. Mara turns the plain, rounded ruler over once, studying the little board."
        "Mara has her own ruler and considers lending it."
        :after #("sam-admits") :pattern "ask ?thing about the ruler")

      (Beat "lend-ruler" "lend-ruler" mara.id
        "‘Yes, you may borrow it,’ Mara says. She lays the ruler on the exposed board, clear of the pale line, for you to take. ‘Its face is plain, but the edge will do for comparing the squares.’ Lake watches the ruler settle. Sam keeps a hand beside the board so the breeze cannot lift it while you reach for the tool."
        "Mara lent her ruler and placed it on the board."
        :after #("ask-ruler") :reveal #(#(ruler.id board))
        :pattern "borrow the ruler from ?thing")

      (Beat "measure-board" "measure-board" board
        "You lay the edge of the ruler along the middle square, keeping one rounded end at the corner, then compare it with the end square. The squares are the same width. The pale line is beside the middle one, not a line dividing a larger square. ‘So I wasn't pointing at the finish already,’ Tom says. Lake taps the clear end square once."
        "The ruler helped distinguish the middle square from the end."
        :after #("lend-ruler") :carry #(ruler.id)
        :pattern "measure the squares on ?thing")

      (Beat "offer-choice" "offer-choice" lake.id
        "Lake studies the counter on the patch. ‘We could put it back in the middle and let Tom finish that turn,’ they say. ‘Or we could start a new game. Tom would go first, from the start square.’ Tom likes the thought of reaching the end, but says he will accept either. Lake asks you to help with the choice they make."
        "Lake can choose to continue the turn or start a new game."
        :after #("measure-board") :pattern "offer the choice to ?thing")

      (Beat "choose-resume" "choose-resume" lake.id
        "‘Let's finish the old turn,’ Lake says. ‘I was waiting, and I can wait for one move more.’ Tom grins at the clean end square. Lake points first to the counter and then to the middle square, but does not touch either. Sam lifts their hand away from the board. The counter is still on the patch beside the folded flap."
        "Lake chose to resume; the counter has not moved."
        :after #("offer-choice") :group "lake-choice"
        :pattern "invite a resumed turn with ?thing")

      (Beat "resume-place" "resume-place" counter
        "You lift the blue counter from the patch and set it on the middle square, beside the pale line. It makes a small tap against the cardboard. Lake checks the line from where they crouch. ‘That's where it was,’ they say. Tom holds his hand back until you have moved yours. The folded flap stays on the patch, away from the board."
        "The visitor returned the counter to the middle square."
        :after #("choose-resume") :reveal #(#(counter middle-square))
        :pattern "restore the middle with ?thing")

      (Beat "resume-play" "resume-play" tom.id
        "Tom reaches again, this time without a gust under the paper. He slides the counter from the middle square to the end and takes his hand away. ‘That was the move I wanted,’ he says. Lake leans close to see it resting there, then gives the board a little clap with one hand. Sam laughs. ‘I saw that one,’ they say."
        "Tom completed the interrupted move to the end square."
        :after #("resume-place") :reveal #(#(counter end-square))
        :pattern "let the old turn finish with ?thing")

      (Beat "resume-end" "resume-end" lake.id
        "Lake points at the counter on the end square. ‘Now it's my turn,’ they say, ‘and I want a little time to think.’ Tom sits back on his heels. Mara smiles at the two of them, and Sam leaves the board steady on the pavement. Lake's finger follows the edge of the next square without moving the blue counter."
        "Lake has the next turn after Tom's completed move."
        :after #("resume-play") :pattern "leave the next turn to ?thing")

      (Beat "choose-restart" "choose-restart" lake.id
        "Lake looks at Tom, then at the start square. ‘A new game,’ they decide. ‘You can go first, Tom. I want to see if I can catch up this time.’ Tom would have liked to finish the old move, but he nods. Lake points to the start without touching the counter. It remains on the patch beside the folded flap."
        "Lake chose a new game; the counter has not moved."
        :after #("offer-choice") :group "lake-choice"
        :pattern "invite a new game with ?thing")

      (Beat "restart-place" "restart-place" counter
        "You lift the blue counter from the patch and set it on the start square. It makes a small tap against the cardboard. Lake checks that it is inside the square, then draws their hand back. ‘All right, Tom. From here.’ The pale line is still beside the middle square, and the folded flap stays on the patch."
        "The visitor placed the counter on the start square."
        :after #("choose-restart") :reveal #(#(counter start-square))
        :pattern "set the start with ?thing")

      (Beat "restart-play" "restart-play" tom.id
        "Tom moves the counter one square, from the start to the middle. He holds his finger above it for a moment, then pulls away. ‘Not at the end yet,’ he says, ‘but now you get a turn too.’ Lake smiles and studies the board. Sam watches without reaching in. The pale line is beside the counter again, just as it was before the wind."
        "Tom made the first move of the new game."
        :after #("restart-place") :reveal #(#(counter middle-square))
        :pattern "begin the new game with ?thing")

      (Beat "restart-end" "restart-end" lake.id
        "Lake rests their hands on their knees. ‘My turn now. I said I'd catch up, so let me think.’ Tom gives them room beside the board. Mara smiles, and Sam keeps the folded flap from lifting at its edge. The blue counter stays in the middle square while Lake looks from it to the clean square at the end."
        "Lake has the next turn in the new game."
        :after #("restart-play") :pattern "leave the new turn to ?thing")

      (Beat "wind-memory" "wind-memory" sam.id
        "‘The sound gave me the wrong idea,’ Sam says. ‘I heard the paper first and looked down just in time to see the blue counter fall. Lake was nearest to me, so I thought it must have been their move.’ They rub a thumb along the edge of the board. ‘Lake was right to stop my hand. I hadn't seen the move at all.’"
        "Sam described how the sound led to their mistake."
        :after #("sam-admits") :pattern "ask ?thing about the wind")

      (Beat "ruler-story" "ruler-story" mara.id
        "‘It lives on a hook at home when I'm not using it,’ Mara says of her ruler. ‘I brought it out because the children were making a board with squares, and I wanted to see whether the spaces matched.’ She holds her hands a square's width apart. ‘The rounded edge is easy to hold. The face is plain, so we compare rather than read numbers.’"
        "Mara explained where she keeps the ruler and why she brought it."
        :after #("ask-ruler") :pattern "ask ?thing about the wooden edge")

      (Beat "game-memory" "game-memory" tom.id
        "‘We take turns moving the counter one square,’ Tom says. ‘Lake wanted to see how many turns it would take us to reach the end together. I was reaching for it when the wind came.’ He smiles at Lake. ‘You saw my hand when I thought nobody was looking.’ Lake says, ‘I was looking because I was waiting for you.’"
        "Tom explained the game and remembered Lake watching."
        :after #("lake-corrects") :pattern "ask ?thing about the game")
    )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {mara.id street.id tom.id street.id sam.id street.id lake.id street.id}
    :props {ruler.id mara.id
            board street.id flap board patch street.id
            start-square board middle-square board end-square board
            counter patch}
    :local {
      board (Entity "feature" "the game board" #("board")
        "A small cardboard board for a game of turns.")
      flap (Entity "feature" "the paper flap" #("flap")
        "A loose paper flap, light enough for a breeze to lift.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of pavement beside the curb.")
      start-square (Entity "feature" "the start square" #("start square")
        "The first square on the game board.")
      middle-square (Entity "feature" "the middle square" #("middle square")
        "The middle square has a pale line beside it.")
      end-square (Entity "feature" "the end square" #("end square")
        "The clean square at the end of the board.")
      counter (Entity "feature" "the blue counter" #("counter")
        "A small blue counter for the game.")}
    :fixtures [board flap patch start-square middle-square end-square counter]
    :open-holders {board "on" patch "on" start-square "on"
                   middle-square "on" end-square "on"}
    :holder-covers {board flap}
    :aliases {mara.id #("mara") tom.id #("tom") sam.id #("sam")
              lake.id #("lake") ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the counter" counter-place
              "where is the ruler" ruler-place
              "whose turn is it" interrupted-turn
              "what has lake chosen" lake-choice
              "what is the clue" clue-state
              "what did sam see" sam-memory}
    :village v))

(setv common
  #("hear the fall from sam"
    "where is the counter"
    "hear the reaching from tom"
    "hear the correction from lake"
    "whose turn is it"
    "fold the flap from board"
    "where is the counter"
    "follow the line with lake"
    "compare the memory with sam"
    "ask mara about the ruler"
    "where is the ruler"
    "borrow the ruler from mara"
    "where is the ruler"
    "take pocket ruler"
    "where is the ruler"
    "measure the squares on board"
    "offer the choice to lake"
    "what has lake chosen"))

(setv resume-route
  #("invite a resumed turn with lake"
    "where is the counter"
    "what has lake chosen"
    "restore the middle with counter"
    "where is the counter"
    "let the old turn finish with tom"
    "where is the counter"
    "leave the next turn to lake"))

(setv restart-route
  #("invite a new game with lake"
    "where is the counter"
    "what has lake chosen"
    "set the start with counter"
    "where is the counter"
    "begin the new game with tom"
    "where is the counter"
    "leave the new turn to lake"))

(setv walkthroughs
  {"resume-end" (+ common resume-route)
   "restart-end" (+ common restart-route)})

(setv optional-common
  (+ common #("ask sam about the wind"
              "ask mara about the wooden edge"
              "ask tom about the game"
              "what did sam see"
              "what is the clue")))

(setv optional-walkthroughs
  {"resume-end" (+ optional-common resume-route)
   "restart-end" (+ optional-common restart-route)})
