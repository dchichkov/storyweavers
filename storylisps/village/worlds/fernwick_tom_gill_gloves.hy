"A game with a missing middle on School Brae."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "tom-gill-gloves")
      tom (v.fact "tom-gill")
      beth (v.fact "beth-knox")
      mara (v.fact "mara-gill")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      tom-pronouns (get tom.fields "pronouns")
      beth-pronouns (get beth.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      board "glove-game-board"
      chalk "glove-game-chalk"
      counter "glove-game-counter"
      card "glove-game-card"
      scuff "glove-game-scuff"
      arc "glove-game-arc"
      square "glove-game-square")

(assert (and (= (gloves.one "owner") tom.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (gloves.allowed? "take" tom.id)
             (gloves.allowed? "lend" tom.id)
             (gloves.allowed? "shift" tom.id)))
(assert (and (= home-access "family")
             (= (get gloves.fields "slot") "hook")
             (= (gloves.one "kept-at") home.id)))
(assert (and (= tom-pronouns "he") (= beth-pronouns "she")
             (in beth.id (mara.targets "neighbor"))))
(assert (and (= street-access "open")
             (= (tom.one "home") home.id)
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("tom-gill-gloves" "tom-gill" "fernwick-25-school-brae"
                     "beth-knox" "school-brae" "mara-gill"))

(defn gloves-place [w] (at-item w gloves.id))
(defn counter-place [w] (at-item w counter))
(defn chalk-place [w] (at-item w chalk))
(defn card-place [w] (at-item w card))

(defn game-choice [w]
  (cond
    (in "trace-arc" w.story)
      "Beth chose the old turn. The counter has moved onto the curve."
    (in "choose-recall" w.story)
      "Beth chose to try the old middle. The counter is still at the start."
    (in "roll-square" w.story)
      "Tom chose a new middle. The counter has moved into the waiting square."
    (in "choose-new" w.story)
      "Tom chose a new middle with a waiting square. The counter is still at the start."
    (in "compare" w.story)
      "Beth and Tom have two ideas, but neither has been chosen."
    True
      "The middle of the game has not yet been settled."))

(defn beth-memory [w]
  (cond
    (in "turn-card" w.story)
      "The rubbed curve on the back of the card helped Beth remember a turn that could pause. She cannot remember every old word."
    (in "hear-gap" w.story)
      "Beth remembers the start and finish, but not the middle. She first thought a turn could not stop."
    True
      "Beth has not yet told you which part of the game she remembers."))

(defn mark-state [w]
  (if (in "try-gloves" w.story)
    "Tom's chalk slipped and left a short mark on the board. Beth first took it for part of the old game."
    "There is no new chalk mark from Tom's attempt yet."))

(defn game-surface [w]
  (+ (counter-place w) " " (gloves-place w) " " (chalk-place w)))

(setv story-type
  (connected-story
    "Beth's Missing Turn"
    street.id
    "A piece of chalk rolls toward the curb on School Brae. Tom reaches for it, but Beth calls, ‘Catch it before it goes over!’ A low board stands beside them, with a round counter on top. Beth remembers a game she played when she was younger, except for the middle. Tom wants a turn before the light goes. His gloves are still at home."
    "Catch the chalk and help Beth and Tom make a middle for their game."
    {"recall-end" #("old-turn" "The counter rests on the old curve, and Tom's gloves lie on the board.")
     "new-end" #("waiting-turn" "The counter rests in the new waiting square, and Tom keeps his gloves on.")}
    #(
      (Beat "catch-chalk" "catch-chalk" tom.id
        "You stop the chalk just short of the curb and set it on the low board. It leaves a white line across your thumb. ‘That was close,’ Tom says, with a quick smile. Beth steadies the board with one hand. The round counter is still at its starting spot. ‘Now,’ she says, ‘I only have to remember what comes after that.’"
        "You caught the chalk and set it on the board."
        :reveal #(#(chalk board))
        :pattern "catch the chalk with ?thing")

      (Beat "hear-gap" "hear-gap" beth.id
        "Beth points to the counter, then to the far edge of the board. ‘We started here and finished there. I can see that much. But between them?’ She makes a small circle in the air and stops. ‘I think you had to keep going once you began.’ Tom looks at the distance. ‘All at once? That doesn't leave much time to think.’"
        "Beth remembered the ends but not the middle."
        :after #("catch-chalk")
        :pattern "hear the missing turn from ?thing")

      (Beat "bring-gloves" "bring-gloves" tom.id
        "Tom rubs his hands. ‘Wait for me. I know where my gloves are.’ He goes to the house and comes back with the small tan wool pair from their hook. He pulls them on and holds up his hands, turning the gray trim toward Beth. ‘Much better. They're mine,’ he says. ‘I'll keep them on while we try the game.’"
        "Tom brought his own gloves outside and put them on."
        :after #("hear-gap")
        :reveal #(#(gloves.id tom.id))
        :pattern "invite ?thing to get warm")

      (Beat "try-gloves" "try-gloves" tom.id
        "Tom picks up the chalk with a gloved hand. The thick wool catches on the board; the chalk slips and leaves a short white mark. Beth leans close. ‘That's it! That must be the line you couldn't stop on.’ Tom sets the chalk down and frowns. ‘I only made it just now.’ Beth blinks, then laughs at herself. The mark isn't an old clue."
        "Tom made a fresh mark that Beth first thought was an old clue."
        :after #("bring-gloves")
        :reveal #(#(scuff board))
        :pattern "try a chalk turn with ?thing")

      (Beat "find-card" "find-card" beth.id
        "Beth looks through her pocket and brings out a small card. ‘I wrote down the start and the finish a long time ago. I hoped the rest would come back when I saw them.’ She lays the card on the board beside the chalk. One side has two short lines, with a space between them. Tom peers at the space. ‘That's the bit we need.’"
        "Beth brought out her card and placed it on the board."
        :after #("try-gloves")
        :reveal #(#(card board))
        :pattern "invite ?thing to find the card")

      (Beat "compare" "compare" beth.id
        "You compare the fresh mark with the card. The mark stops well before the far edge, and the card doesn't say that a turn must be continuous. Beth presses her lips together. ‘I could try to remember the old way, if we look at the other side.’ Tom taps the board. ‘Or we could make a waiting place. I'd like to play today.’"
        "Beth offered to search her memory; Tom offered a new waiting place."
        :after #("find-card")
        :pattern "compare the two ideas with ?thing")

      (Beat "choose-recall" "choose-recall" beth.id
        "‘Let's try your old way,’ you tell Beth. She smiles, though she still looks unsure. ‘Thank you. I don't mind if we find I was wrong; I'd like to know what I can remember.’ Tom agrees to give her a little time. He keeps his gloved hands beside the board. The card, chalk and counter remain where they were."
        "Beth chose to try to recover the old middle."
        :after #("compare")
        :group "middle-choice"
        :pattern "choose the old turn with ?thing")

      (Beat "turn-card" "turn-card" card
        "You turn the card over on the board. A faint curve has been rubbed into the back, with a small break near its middle. Beth bends down until her hair almost touches it. ‘Oh! We stopped there to let the next person have a turn. I was wrong about going all the way at once.’ She traces the break in the air, without moving the counter."
        "The back of the card helped Beth remember a pause in the old turn."
        :after #("choose-recall")
        :pattern "turn over ?thing")

      (Beat "trace-arc" "trace-arc" counter
        "You draw a curve on the board, leaving a break where Beth points, and move the counter onto it. The chalk gives a dry little squeak; you set it back beside the card. Beth watches the counter pass the break and says, ‘There. That's the way I remember it moving.’ Tom leans in to see. The counter rests on the curve."
        "You drew the old curve and moved the counter onto it."
        :after #("turn-card")
        :reveal #(#(arc board) #(counter arc))
        :pattern "trace the old curve with ?thing")

      (Beat "rest-gloves" "rest-gloves" tom.id
        "Tom tries to follow the narrow curve with a wool finger. ‘I can't feel the edge very well.’ He pulls off his gloves and lays the pair on the board, away from the chalk. With one bare finger he finds the little break at once. Beth offers him the next turn. ‘You can put them back on whenever you want,’ she says."
        "Tom placed his gloves on the board to feel the narrow curve."
        :after #("trace-arc")
        :reveal #(#(gloves.id board))
        :pattern "follow the narrow curve with ?thing")

      (Beat "recall-end" "recall-end" beth.id
        "Beth takes a turn in the air, stopping her finger above the break. ‘I remember waiting for the next player, not racing them to the edge.’ Tom grins and shows her the break with his bare finger. His gloves stay on the board beside the card. Beth cannot supply every old word, but she is ready to play the turn she has recovered."
        "Beth recovered a turn with a pause; Tom left his gloves on the board."
        :after #("rest-gloves")
        :pattern "finish the remembered turn with ?thing")

      (Beat "choose-new" "choose-new" tom.id
        "‘Let's make your waiting place,’ you tell Tom. He nods at Beth. ‘We can still look for the old way another day.’ Beth studies the open part of the board. ‘A bigger place than my little line, perhaps. I could see that from here.’ Tom keeps his hands warm inside his gloves. Nothing on the board has moved yet."
        "Tom chose to make a new middle for the game."
        :after #("compare")
        :group "middle-choice"
        :pattern "choose a new turn with ?thing")

      (Beat "draw-square" "draw-square" chalk
        "You take the chalk from the board, draw a square in the open space, and set the chalk back down. The square is wide enough for the counter, with room to spare. ‘That's a good waiting place,’ Tom says. Beth looks from the square to the far edge. ‘The turn will take longer if we stop there.’ She does not sound sure that longer is better."
        "You drew a waiting square and returned the chalk to the board."
        :after #("choose-new")
        :reveal #(#(square board))
        :pattern "draw a waiting square with ?thing")

      (Beat "roll-square" "roll-square" counter
        "You roll the counter into the square. It takes a crooked course and comes to rest well inside the chalk lines. Tom reaches after it with a gloved hand and stops. ‘I can see where it is without feeling for a tiny edge.’ Beth notices that the square gives her time to follow the move. The counter stays in the new waiting place."
        "You moved the counter into the waiting square."
        :after #("draw-square")
        :reveal #(#(counter square))
        :pattern "roll into the waiting place with ?thing")

      (Beat "share-turn" "share-turn" beth.id
        "Beth picks up the chalk and holds it while Tom studies the counter. ‘I thought a longer turn would be worse,’ she says. ‘But I can see the whole move, and you can keep your hands warm.’ Tom lifts one gloved hand in a small wave. Beth smiles back. She keeps the chalk in her hand; the counter remains in the square."
        "Beth took the chalk and saw a benefit in the slower turn."
        :after #("roll-square")
        :reveal #(#(chalk beth.id))
        :pattern "offer the next turn to ?thing")

      (Beat "new-end" "new-end" tom.id
        "Tom holds his hands over the board, then lets Beth take her time looking at the square. ‘I thought we'd have to hurry,’ he says. ‘We don't, do we?’ Beth shakes her head. The counter waits inside the broad lines, and Tom keeps his gloves on. They are ready for the next move, even though the old middle is still unknown."
        "Tom kept his gloves on and the new waiting square held the counter."
        :after #("share-turn")
        :pattern "finish the waiting turn with ?thing")

      (Beat "old-memory" "old-memory" beth.id
        "Beth rubs a thumb along the edge of the board. ‘I played it when I was younger. I remember being very pleased whenever the counter reached the far side.’ She gives Tom a shy smile. ‘I don't remember who won that day. It's the shape of the move I keep trying to see, not a score I'd like to get back.’"
        "Beth described what she remembered from playing when she was younger."
        :after #("hear-gap")
        :pattern "ask ?thing about the old game")

      (Beat "warm-hands" "warm-hands" tom.id
        "‘My hands get cold when I stay still,’ Tom says. ‘The wool helps. The gloves aren't as good for feeling a thin chalk line, though.’ He describes how the soft tips bend when he bends his fingers. ‘They're small because they're mine. If somebody else wants to use them, they can ask me first.’ Beth nods and leaves the decision with him."
        "Tom explained why warmth and feeling the line both matter to him."
        :after #("bring-gloves")
        :pattern "ask ?thing about warm hands")

      (Beat "feel-mark" "feel-mark" scuff
        "You run a fingertip beside the short mark. It feels rough beside the smooth board, and a little chalk comes away on your fingertip. Tom watches. ‘That's the one I made by mistake,’ he says. Beth looks again and gives a quiet laugh. ‘I was so ready to find the answer that I nearly made your mark into something from a long time ago.’"
        "You felt the fresh chalk mark and heard Beth think about it again."
        :after #("try-gloves")
        :pattern "feel the fresh ?thing")

      (Beat "card-story" "card-story" beth.id
        "‘I kept that card because I liked the game,’ Beth says. ‘I wrote the parts I thought I might forget. As it happens, I left the middle out.’ She lifts one shoulder. ‘Perhaps I thought it was too easy to need writing down.’ Tom laughs softly. ‘That's the part I'd have written larger than the rest.’ Beth agrees that he might have been right."
        "Beth explained why the card has a space in the middle."
        :after #("find-card")
        :pattern "ask ?thing about writing the card")

      (Beat "waiting-idea" "waiting-idea" tom.id
        "Tom looks across the board. ‘When I'm waiting, I can see what the other person is doing. If I have to move at once, I might miss it.’ He thinks for a moment. ‘And a big place would be easier to find with my gloves on.’ Beth says she likes being able to see the other person's turn too."
        "Tom explained what a waiting place could offer both players."
        :after #("compare")
        :pattern "ask ?thing about waiting")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id beth.id street.id}
    :props {gloves.id home.id
            board street.id
            chalk street.id
            counter board
            card beth.id
            scuff None
            arc None
            square None}
    :local {board (Entity "feature" "the game board" #("board")
                    "A low board with room for a small game.")
            chalk (Entity "feature" "the chalk" #("chalk")
                    "A short piece of white chalk.")
            counter (Entity "feature" "the round counter" #("counter")
                      "A small round counter for the game.")
            card (Entity "feature" "the game card" #("card")
                   "A small card with writing on one side.")
            scuff (Entity "feature" "the chalk mark" #("mark" "scuff")
                    "A short mark made in white chalk.")
            arc (Entity "feature" "the chalk curve" #("curve")
                  "A chalk curve with a small break.")
            square (Entity "feature" "the waiting square" #("square")
                     "A broad square drawn in chalk.")}
    :fixtures [gloves.id board chalk counter card scuff arc square]
    :open-holders {board "on" arc "on" square "in"}
    :aliases {tom.id #("tom") beth.id #("beth") gloves.id #("gloves")}
    :details {gloves.id "Tom's small tan wool gloves have gray trim."
              tom.id "Tom speaks softly and has a quick smile."
              beth.id "Beth watches the board carefully."
              street.id "The paved walk runs along School Brae, beside a low curb."}
    :answers {"where are toms gloves" gloves-place
              "where is the counter" counter-place
              "where is the chalk" chalk-place
              "where is the card" card-place
              "what did they choose" game-choice
              "what does beth remember" beth-memory
              "what happened to the mark" mark-state
              "what is on the board" game-surface}
    :village v))

(setv common
  #("catch the chalk with tom"
    "where are toms gloves"
    "hear the missing turn from beth"
    "where are toms gloves"
    "invite tom to get warm"
    "where are toms gloves"
    "try a chalk turn with tom"
    "where are toms gloves"
    "invite beth to find the card"
    "where are toms gloves"
    "compare the two ideas with beth"
    "where are toms gloves"))

(setv recall-tail
  #("choose the old turn with beth"
    "where are toms gloves"
    "turn over card"
    "where are toms gloves"
    "trace the old curve with counter"
    "where are toms gloves"
    "follow the narrow curve with tom"
    "where are toms gloves"
    "finish the remembered turn with beth"))

(setv new-tail
  #("choose a new turn with tom"
    "where are toms gloves"
    "draw a waiting square with chalk"
    "where are toms gloves"
    "roll into the waiting place with counter"
    "where are toms gloves"
    "offer the next turn to beth"
    "where are toms gloves"
    "finish the waiting turn with tom"))

(setv walkthroughs
  {"recall-end" (+ common recall-tail)
   "new-end" (+ common new-tail)})

(setv optional-common
  #("catch the chalk with tom"
    "where are toms gloves"
    "hear the missing turn from beth"
    "ask beth about the old game"
    "invite tom to get warm"
    "where are toms gloves"
    "ask tom about warm hands"
    "try a chalk turn with tom"
    "feel the fresh mark"
    "invite beth to find the card"
    "where are toms gloves"
    "ask beth about writing the card"
    "compare the two ideas with beth"
    "ask tom about waiting"
    "where are toms gloves"))

(setv optional-walkthroughs
  {"recall-end" (+ optional-common recall-tail)
   "new-end" (+ optional-common new-tail)})
