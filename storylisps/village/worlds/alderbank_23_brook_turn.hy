"Rafi's mouse and the words on the board."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "alderbank-23-brook-turn")
      street (v.fact "brook-turn")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      shed (v.fact "brook-cycle-shed")
      card "penn-mouse-card"
      board "penn-mouse-board"
      bag "penn-mouse-bag"
      patch "penn-mouse-patch")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")))
(assert (and (in rafi.id (home.targets "residents"))
             (in jules.id (rafi.targets "parent"))))
(assert (and (= (get shed.fields "access") "staff")
             (in jules.id (shed.targets "workers"))
             (= (get jules.fields "role") "mechanic")))

(setv entry-room street.id
      anchor-facts #("alderbank-23-brook-turn" "brook-turn" "jules-penn"
                     "rafi-penn" "brook-cycle-shed"))

(defn card-place [w]
  (at-item w card))

(defn bag-place [w]
  (at-item w bag))

(defn mouse-state [w]
  (cond
    (in "flatten-card" w.story)
      "The mouse was a folded card. You opened it, and the bicycle picture and note came into view."
    (in "release-mouse" w.story)
      "Rafi set the folded card on the patch. It still looks like a little mouse."
    True
      "Rafi has the folded card. He made it look like a mouse."))

(defn words-state [w]
  (cond
    (in "hear-words" w.story)
      "Jules said, 'Put the card by the bag on the board.' The words can place the card on the board or on the ground beside the bag."
    True
      "Jules hasn't given his instruction yet."))

(defn reading-state [w]
  (cond
    (in "choose-meaning" w.story)
      "You chose the board reading with Rafi. It puts the note where he can see it from above; choosing the meaning didn't move the card."
    (in "compare-readings" w.story)
      "Both readings have been tried. Jules wants the note easy for Rafi to see, but you haven't chosen a reading yet."
    (in "ground-reading" w.story)
      "The card has been tried on the board and on the ground. Rafi saw that the note was harder to see on the ground."
    (in "board-reading" w.story)
      "You tried the card on the board. The other reading hasn't been tried yet."
    True
      "The two readings haven't both been tried."))

(defn note-state [w]
  (if (in "flatten-card" w.story)
      "The note says, 'Take the bag home.' A bicycle picture is on the other side."
      "The card is folded. You haven't opened it to read the note."))

(defn plan-state [w]
  (cond
    (in "board-finish" w.story)
      "The card is on the board, with the bag resting on one corner."
    (in "weight-card" w.story)
      "The bag rests on a corner of the card on the board."
    (in "return-board" w.story)
      "The card is back on the board; the bag has not yet been moved onto its corner."
    (in "board-plan" w.story)
      "Rafi chose to leave the note on the board. The choice itself did not move it."
    (in "hand-finish" w.story)
      "Rafi has the card and intends to take it with the bag."
    (in "give-card" w.story)
      "Rafi has the card in his hand."
    (in "hand-plan" w.story)
      "Rafi chose to hold the note. The choice itself did not move it."
    (in "choose-meaning" w.story)
      "The board reading was chosen, but Rafi hasn't chosen where the note will stay."
    True
      "Rafi hasn't chosen where the note will stay."))

(setv story-type
  (connected-story
    "Rafi's Paper Mouse"
    street.id
    "A squeak comes from under Jules's boot on Brook Turn. He jumps; Rafi holds up a little paper mouse and gives a low, pleased laugh. It is a folded card, not a mouse at all. A small bag rests on a board nearby. Jules wants Rafi to see a note about the bag, but the words he chooses for where to put it may need a closer listen."
    "Try both readings of Jules's instruction, choose the clearer one, and help Rafi decide what to do with the note."
    {"board-finish" #("note-on-board" "The bicycle picture peeps out from beneath the bag. Rafi can see the note on the board.")
     "hand-finish" #("note-in-hand" "Rafi keeps the card in his hand and looks down at the bag on the board.")}
    #(
      (Beat "release-mouse" "release-mouse" rafi.id
        "Rafi's glasses slip down his nose as he laughs. 'I made the squeak, too!' Jules presses a hand to his chest and gives him a quick smile. Rafi sets the paper mouse on a clear patch of paving beside the board. 'You can open it,' he tells you. The little folded point lifts in the air, as if the mouse is listening."
        "Rafi set his folded card on the patch."
        :reveal #(#(card patch))
        :pattern "ask ?thing to show the mouse")

      (Beat "flatten-card" "flatten-card" card
        "You ease the folds apart and smooth the card against the paving. A bicycle picture fills one side. On the other, in large writing, are the words 'Take the bag home.' Rafi crouches beside you. 'The mouse had a secret,' he says. Jules looks at the note and then at the little bag on the board. The card lies flat."
        "The visitor opened the mouse and found a note."
        :after #("release-mouse")
        :pattern "smooth ?thing flat")

      (Beat "hear-words" "hear-words" jules.id
        "Jules speaks softly over the sound of steps on the paving. 'Put the card by the bag on the board.' Rafi points first at the board and then at the ground beside it. 'Which bit goes on the board?' he asks. Jules starts to answer, stops, and smiles. 'Try what you heard. I want the note where you can see it.'"
        "Jules gave an instruction with two possible readings."
        :after #("flatten-card")
        :pattern "hear the words from ?thing")

      (Beat "board-reading" "board-reading" card
        "You lift the card from the patch and set it on the board beside the bag, note side up. Rafi stands over it and reads the large words. 'The card is by the bag, and both are on the board,' he says. Jules nods, but waits. Rafi has another idea about the same words, and he wants to show you before anyone decides."
        "The visitor tried the reading that places the card on the board."
        :after #("hear-words")
        :reveal #(#(card board))
        :pattern "try the board reading with ?thing")

      (Beat "ground-reading" "ground-reading" card
        "At Rafi's suggestion, you move the card off the board and onto the patch beside the bag. 'The bag is on the board,' he says, 'and the card is by it.' He stands back. From there, the bag and the edge of the board hide much of the writing. A little air lifts one corner of the card, and he quickly holds it flat again."
        "The visitor tried the reading that places the card beside the board."
        :after #("board-reading")
        :reveal #(#(card patch))
        :pattern "try the ground reading with ?thing")

      (Beat "rafi-mistake" "rafi-mistake" rafi.id
        "Rafi takes his hand away from the card. 'I thought the ground was what Dad meant,' he says. He steps back to where he stood before and bends to find the words. 'Oh. I can't read them from here.' He had remembered that the bag was on the board, but had not thought about the board's edge getting in his way."
        "Rafi discovered that his reading made the note harder to see."
        :after #("ground-reading")
        :pattern "hear what ?thing discovered")

      (Beat "compare-readings" "compare-readings" jules.id
        "Jules crouches and points without moving either thing. 'You both did what my words could mean. I wanted the card on the board, beside the bag, so Rafi could read it standing up.' He glances at Rafi. 'I should have said that.' Rafi grins. 'Your words had a secret, too.' Jules laughs and asks you to choose the reading that fits his purpose."
        "Jules explained that he wanted a note readable from above."
        :after #("rafi-mistake")
        :pattern "compare the readings with ?thing")

      (Beat "choose-meaning" "choose-meaning" rafi.id
        "You point to the space on the board beside the bag. 'That reading lets you see the note,' you tell Rafi. He stands tall and looks down at the space. 'Card on the board, next to the bag,' he says. Jules repeats the clearer words. Nobody moves the card yet. Rafi has an idea about where it might stay after the game."
        "The visitor chose the board reading without moving the card."
        :after #("compare-readings")
        :pattern "choose the board meaning with ?thing")

      (Beat "board-plan" "board-plan" rafi.id
        "Rafi points to the board. 'Let's leave the note there for a little while. I can see it while we finish the game.' Jules looks at the light card and the bag. 'The bag could hold one corner,' he suggests. Rafi likes that, as long as the words still show. The card remains on the patch while they make the plan."
        "Rafi chose to leave the note on the board."
        :after #("choose-meaning")
        :group "note-place"
        :pattern "choose the board plan with ?thing")

      (Beat "return-board" "return-board" card
        "You lift the card from the patch and set it on the board again, with the note facing up beside the bag. Rafi reads it aloud in his low voice: 'Take the bag home.' He can see every word from where he stands. The card's corner lifts in the air once more. The bag is still beside the card, not on it."
        "The visitor returned the card to the board."
        :after #("board-plan")
        :reveal #(#(card board))
        :pattern "return ?thing to the board")

      (Beat "weight-card" "weight-card" bag
        "You lift the small bag just enough to rest it on one corner of the card. The bicycle picture peeps out underneath; the words on the other side of the card remain clear. Rafi blows gently across the board. The free edge moves, but the card stays where it is. 'My mouse can't run off now,' he says, and Jules smiles."
        "The visitor placed the bag on a corner of the card."
        :after #("return-board")
        :reveal #(#(bag card))
        :pattern "rest ?thing on the card")

      (Beat "board-finish" "board-finish" jules.id
        "Jules steps back with Rafi and reads the note from above the board. The bag holds its corner, and the words are not hidden. 'That will do for our game,' he says. Rafi puts his hands behind his back and makes the mouse squeak again. Jules looks at his boot this time, then catches Rafi's eye before he can jump."
        "The note remains visible on the board under the bag's corner."
        :after #("weight-card")
        :pattern "finish the board game with ?thing")

      (Beat "hand-plan" "hand-plan" rafi.id
        "Rafi points to his hand. 'I want to keep the note with me. I might make the mouse again after we take the bag home.' Jules asks him to read it before he folds it. Rafi agrees. The board reading was useful for the game, but he would rather hold the card now. The plan does not move it from the patch."
        "Rafi chose to hold the card himself."
        :after #("choose-meaning")
        :group "note-place"
        :pattern "choose the hand plan with ?thing")

      (Beat "give-card" "give-card" card
        "You pick up the card from the patch and pass it to Rafi. He takes it by the edges, with the note facing him, and holds it close enough to read. The patch beside the board is clear. The bag stays on the board. Jules waits while Rafi looks at the card; it is in Rafi's hand rather than on display."
        "The visitor gave the actual card to Rafi."
        :after #("hand-plan")
        :reveal #(#(card rafi.id))
        :pattern "give ?thing to rafi")

      (Beat "read-in-hand" "read-in-hand" rafi.id
        "Rafi reads the note in a low voice. 'Take the bag home.' He turns the card to show Jules the bicycle picture, then holds it facing himself again. 'I can remember the words now,' he says. Jules asks what he wants to do with the card. 'Keep it in my hand until we're ready,' Rafi replies, closing his fingers around an edge."
        "Rafi read the card and kept hold of it."
        :after #("give-card")
        :pattern "hear the note from ?thing")

      (Beat "hand-finish" "hand-finish" jules.id
        "Jules looks at Rafi's closed fingers, then at the bag on the board. 'Ready for one more squeak?' he asks. Rafi makes a very small one. Jules puts a hand over his heart and gives a much bigger jump than before. Rafi laughs so hard that his glasses slide down again, but he keeps hold of the card."
        "Rafi keeps the card while the bag remains on the board."
        :after #("read-in-hand")
        :pattern "finish the mouse game with ?thing")

      (Beat "mouse-story" "mouse-story" rafi.id
        "Rafi shows you with his hands how he made the mouse's pointed nose. 'I folded this bit in, then this bit over. Dad didn't see me do it.' He gives another little squeak, this time without trying to hide who made it. 'The best bit was his jump,' he says. Jules hears him and makes a face that makes Rafi laugh again."
        "Rafi explained how he made the paper mouse."
        :after #("flatten-card")
        :pattern "ask ?thing about the mouse")

      (Beat "words-story" "words-story" jules.id
        "Jules rubs his chin. 'I could hear the whole picture in my head, so I thought the words gave you the whole picture too.' He draws a short line in the air with one finger. 'I meant the card to go on the board. Saying that first would have helped.' He has spent plenty of time explaining things at the cycle shed."
        "Jules described the picture he had meant to put into words."
        :after #("hear-words")
        :pattern "ask ?thing about his words")

      (Beat "picture-story" "picture-story" rafi.id
        "Rafi holds his hands in two circles. 'The wheels are the best bit of my bicycle picture,' he says. 'One is bigger, but it still goes very fast.' He makes a soft rolling sound and follows it with his finger through the air. Jules says he likes the big wheel. Rafi adds that a paper mouse can ride it if the mouse is very small."
        "Rafi described his bicycle picture."
        :after #("flatten-card")
        :pattern "ask ?thing about the picture")

      (Beat "work-story" "work-story" jules.id
        "Jules looks along Brook Turn toward the cycle shed. 'At work I have to say which part I mean, not just point and say that one.' His voice is soft, but Rafi catches the words. 'What if there are two that ones?' the child asks. Jules lifts both hands. 'Then I have twice as much chance of being wrong.' Rafi considers this and nods."
        "Jules spoke about naming the part he means."
        :pattern "ask ?thing about his work")

      (Beat "bag-story" "bag-story" rafi.id
        "Rafi tells you why he wanted the note. 'I can get busy playing and forget the bag. Dad wrote the words big enough for me to read.' He makes a square in the air with his fingers. 'The picture was my idea, so it wouldn't be only words.' Jules says the picture was also the part that made the paper mouse possible."
        "Rafi explained why the note has words and a picture."
        :after #("flatten-card")
        :pattern "ask ?thing about the note")
    )
    :rooms [street.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {jules.id street.id rafi.id street.id}
    :props {card rafi.id board street.id bag board patch street.id}
    :local {card (Entity "item" "the card" #("card" "paper mouse")
                        "A small card with a bicycle picture and a short note.")
            board (Entity "feature" "the board" #("board")
                         "A small board with room for a bag and a card.")
            bag (Entity "item" "the small bag" #("bag" "small bag")
                       "A small cloth bag.")
            patch (Entity "feature" "the clear patch" #("patch")
                         "A clear patch of paving beside the board.")}
    :fixtures [card board bag patch]
    :open-holders {board "on" patch "on" card "on"}
    :aliases {jules.id #("jules") rafi.id #("rafi")}
    :answers {"where is the card" card-place
              "where is the bag" bag-place
              "what happened to the mouse" mouse-state
              "what did jules say" words-state
              "which reading works" reading-state
              "what does the note say" note-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("where is the card"
    "ask rafi to show the mouse"
    "where is the card"
    "smooth card flat"
    "hear the words from jules"
    "where is the card"
    "try the board reading with card"
    "where is the card"
    "try the ground reading with card"
    "where is the card"
    "hear what rafi discovered"
    "compare the readings with jules"
    "choose the board meaning with rafi"))

(setv walkthroughs
  {"board-finish"
    (+ common
       #("choose the board plan with rafi"
         "where is the card"
         "return card to the board"
         "where is the card"
         "where is the bag"
         "rest bag on the card"
         "where is the bag"
         "finish the board game with jules"))
   "hand-finish"
    (+ common
       #("choose the hand plan with rafi"
         "where is the card"
         "give card to rafi"
         "where is the card"
         "hear the note from rafi"
         "finish the mouse game with jules"))})

(setv optional-walkthroughs
  {"board-finish"
    (+ common
       #("ask rafi about the mouse"
         "ask jules about his words"
         "ask rafi about the picture"
         "ask jules about his work"
         "ask rafi about the note"
         "choose the board plan with rafi"
         "where is the card"
         "return card to the board"
         "where is the card"
         "where is the bag"
         "rest bag on the card"
         "where is the bag"
         "finish the board game with jules"))
   "hand-finish"
    (+ common
       #("ask rafi about the mouse"
         "ask jules about his words"
         "ask rafi about the picture"
         "ask jules about his work"
         "ask rafi about the note"
         "choose the hand plan with rafi"
         "where is the card"
         "give card to rafi"
         "where is the card"
         "hear the note from rafi"
         "finish the mouse game with jules"))})
