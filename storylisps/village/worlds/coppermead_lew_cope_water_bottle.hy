"A game on Bell Green, with a bottle over the middle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "lew-cope-water-bottle")
      lew (v.fact "lew-cope")
      selma (v.fact "selma-kaur")
      june (v.fact "june-cope")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      board "bell-game-board"
      corner "bell-game-corner"
      card "bell-game-card"
      near "bell-game-near-square"
      far "bell-game-far-square"
      pebble "bell-game-pebble"
      cup "bell-game-cup"
      tray "bell-game-tray")

(assert (and (= (bottle.one "owner") lew.id)
             (bottle.allowed? "shift" lew.id)))
(assert (and (= (get bottle.fields "slot") "shelf")
             (= (bottle.attribute "base") "steel")
             (= (bottle.one "kept-at") home.id)))
(assert (and (= (get lew.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")
             (= (get selma.fields "age") 67)))
(assert (and (= (street.attribute "access") "open")
             (in "copper-way" (street.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (= (lew.one "home") home.id)
             (in selma.id (june.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("lew-cope-water-bottle" "lew-cope" "selma-kaur"
                     "june-cope" "coppermead-23-bell-green"
                     "bell-green" "copper-way"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn card-place [w]
  (if (in "lift-bottle" w.story)
    (at-item w card)
    "Lew says a small card is under his bottle. You can't see it yet."))

(defn middle-state [w]
  (cond
    (in "remember-taps" w.story)
      "The two bars brought it back to Selma: two taps, then a wait in the middle."
    (in "make-new-turn" w.story)
      "The old middle is still uncertain. Lew's new turn uses the cup and an arrow."
    (in "new-idea" w.story)
      "The old middle is still uncertain. Lew has suggested a new turn, but it isn't set out yet."
    (in "read-bars" w.story)
      "The card has two pale bars, but Selma hasn't made out what they mean yet."
    (in "lift-bottle" w.story)
      "The bottle is off the corner. There is a card to read."
    True
      "Selma remembers the start and the far square, but not what happens in between."))

(defn choice-state [w]
  (cond
    (in "choose-old" w.story)
      "Selma chose to try to recover the old middle."
    (in "choose-new" w.story)
      "Lew chose to make a new middle, with Selma's agreement."
    (in "offer-paths" w.story)
      "The old middle and a new turn are both possible. No one has chosen yet."
    True
      "No plan for the middle has been chosen."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "The old turn has been played: the pebble is on the far square."
    (in "new-end" w.story)
      "The new turn has been played: the pebble is in the cup, with the card as an arrow."
    (in "slide-far" w.story)
      "The pebble has reached the far square; Selma has not finished the turn aloud."
    (in "make-new-turn" w.story)
      "The pebble is in the cup and the card points toward it."
    (in "cup-pebble" w.story)
      "The pebble is in the cup; the card hasn't been turned into an arrow yet."
    (in "slide-middle" w.story)
      "The pebble is on the card at the middle."
    (in "choose-old" w.story)
      "The old game has been chosen, but the pebble is still on the near square."
    (in "choose-new" w.story)
      "A new game has been chosen, but the pebble is still on the near square."
    True
      "The pebble is on the near square, waiting for a turn."))

(setv story-type
  (connected-story
    "Lew's Bottle and the Missing Middle"
    street.id
    "A pebble clicks against a bottle on Bell Green. Selma stops with her hand in the air. ‘That's not the middle,’ she says, and laughs. ‘I can't remember the middle at all.’ Lew's brown bottle stands on a corner of their little game board, where he set it to hold down a card. June has put a tray beside them. The board is out on the public paving, with space to walk past."
    "Help Selma and Lew make a middle for their game that they can play."
    {"old-end" #("old-middle" "The pebble rests on the far square. Selma can play the turn she remembered.")
     "new-end" #("new-middle" "The pebble rests in the cup. Lew and Selma have a new turn to try again.")}

    #((Beat "notice-gap" "notice-gap" selma.id
       "Selma points to the pebble on the near square. ‘I know it starts here. I know it can end over there. But what do we do between?’ She moves her finger through the air and stops at the brown bottle. Lew says, very softly, ‘I thought the bottle could hold the card down.’ June bends to see without standing in the way."
       "Selma noticed that the middle of the game is missing."
       :pattern "hear the missing turn from ?thing")

      (Beat "test-sight" "test-sight" board
       "You crouch beside the board and follow the line from the near square with a finger. It runs behind the bottle. There is a little card under its base, but you can't read the part that matters. Lew leans the other way and finds no better view. ‘I made a good cover,’ he says. ‘Just not the kind I meant to make.’"
       "The bottle blocks the view of the card."
       :after #("notice-gap") :pattern "trace the line on ?thing")

      (Beat "lift-bottle" "lift-bottle" lew.id
       "Lew reaches for his bottle. ‘I'll move it,’ he says. He lifts the brown bottle off the corner and sets it upright on June's tray beside the board. The card stays where it was. A patch of pale ink shows now, and the line on the board no longer disappears under steel. Lew sits back on his heels and waits for you to read."
       "Lew moved his bottle from the corner to the tray."
       :after #("test-sight") :reveal #(#(bottle.id tray))
       :pattern "ask ?thing to lift the bottle")

      (Beat "read-bars" "read-bars" card
       "You turn your head to catch the soft light. Two short bars are drawn on the card; a rubbed patch follows them. ‘Two,’ says Lew. Selma looks closely and shakes her head. ‘I can see that much. I just can't tell you what we did twice.’ June taps one boot on the paving, then stops before anyone can mistake it for an answer."
       "The uncovered card shows two bars and a rubbed patch."
       :after #("lift-bottle") :pattern "read the marks on ?thing")

      (Beat "try-memory" "try-memory" selma.id
       "Selma tries the first part without touching the pebble. ‘Start near, then ... no. I used to know this bit.’ Her voice is warm, but she looks bothered by the rubbed patch. Lew offers, ‘We could make something up instead.’ She smiles at him. ‘We could. I'd also like one more chance to remember, if you don't mind waiting.’"
       "Selma wants another chance to remember; Lew suggests a new turn."
       :after #("read-bars") :pattern "listen for the middle with ?thing")

      (Beat "offer-paths" "offer-paths" june.id
       "June draws two lines in the air, one toward Selma and one toward Lew. ‘We can give the old turn a try, or make a new one. Either way, leave the pebble where it is until we've chosen.’ Lew nods. Selma puts her hands in her lap. The tray keeps the bottle off the board, and there is room for a game."
       "June offered two ways to continue without moving the pebble."
       :after #("try-memory") :pattern "weigh the two ideas with ?thing")

      (Beat "choose-old" "choose-old" selma.id
       "‘Let's give the old one a chance,’ you say. Selma's face lights up. ‘Try the bars with me, then. Don't move the pebble yet; I want to hear them first.’ Lew rests his hands on his knees. He still likes the idea of a new turn, but he is curious about the old one too. The pebble stays on its starting square."
       "Selma chose to try to recover the old middle."
       :after #("offer-paths") :group "middle-choice"
       :pattern "choose the old turn with ?thing")

      (Beat "remember-taps" "remember-taps" board
       "You tap twice beside the bars: tap, tap. Selma's hand rises again, then stays still. ‘Wait! That's it. Two taps, then the pebble waits on the card before it goes on.’ She gives a short laugh. ‘I kept trying to remember a word. It was the waiting I wanted.’ Lew taps twice himself, carefully leaving the pebble alone."
       "Two taps helped Selma remember the wait in the old middle."
       :after #("choose-old") :pattern "tap twice beside ?thing")

      (Beat "slide-middle" "slide-middle" board
       "You slide the pebble from the near square onto the card. It makes a small scraping sound over the line and stops beside the two bars. Selma counts the taps with Lew, then holds up her palm for the wait. For a moment nobody moves. June grins at the little still pebble as if it is doing very difficult work."
       "You moved the pebble from the near square to the card."
       :after #("remember-taps") :reveal #(#(pebble card))
       :pattern "slide the pebble into the middle on ?thing")

      (Beat "slide-far" "slide-far" board
       "Selma lowers her palm. You slide the pebble off the card and along the line to the far square. It clicks against the raised edge and stays there. ‘That's the end I remembered,’ Selma says. Lew makes two taps on his knee and gives the pebble a very long look. ‘The wait makes the little bit of moving feel big.’"
       "You moved the pebble from the card to the far square."
       :after #("slide-middle") :reveal #(#(pebble far))
       :pattern "slide the pebble to the far square on ?thing")

      (Beat "old-end" "old-end" selma.id
       "‘Now I want a turn without help,’ Selma says. She doesn't take the pebble yet; she points back along its path and taps twice on her palm. Lew answers with a tap that comes too soon, and they both laugh. June moves her boot out of their way. The card remains at the corner, and the pebble rests at the far end."
       "Selma finished the recovered turn with the pebble on the far square."
       :after #("slide-far") :pattern "finish the remembered turn with ?thing")

      (Beat "choose-new" "choose-new" lew.id
       "‘Let's make a new middle,’ you say. Lew looks at Selma before he answers. She nods. ‘I'd like to see what you do with it.’ Lew smiles quickly. ‘Then the far square doesn't have to be the end this time.’ He points toward the little cup but doesn't touch it. The pebble remains exactly where the game began."
       "Lew and Selma chose to make a new middle."
       :after #("offer-paths") :group "middle-choice"
       :pattern "choose a new turn with ?thing")

      (Beat "new-idea" "new-idea" lew.id
       "Lew holds a hand over the cup. ‘What if the pebble goes in here, and the card points to it? Then the next player has to find the cup before taking a turn.’ Selma tips her head. ‘A place to hide in plain sight. I like that.’ June asks where the pebble starts. Lew points to the near square, without moving it."
       "Lew proposed a cup and an arrow for the new turn."
       :after #("choose-new") :pattern "shape the new idea with ?thing")

      (Beat "cup-pebble" "cup-pebble" board
       "You lift the pebble from the near square and set it in the small cup. It lands with a bright click. Lew bends to see it over the rim; from where Selma stands, the pebble is hidden. She takes a step to the side and finds it. ‘Oh, that's good,’ she says. ‘The cup makes looking part of the game.’"
       "You moved the pebble from the near square into the cup."
       :after #("new-idea") :reveal #(#(pebble cup))
       :pattern "set the pebble in the cup on ?thing")

      (Beat "make-new-turn" "make-new-turn" card
       "You lift the card from the corner and turn it on the board so one end points to the cup. The two pale bars are still visible, but now the card is an arrow as well. Lew follows it with one finger, stops at the rim and peers in. Selma tries from farther back. She can see the arrow, not the pebble."
       "You moved the card from the corner to point at the cup."
       :after #("cup-pebble") :reveal #(#(card board))
       :pattern "aim the card at the cup with ?thing")

      (Beat "new-end" "new-end" lew.id
       "Lew invites Selma to find the pebble without reaching into the cup. She follows the card, walks to one side and sees it. ‘Found you,’ she tells the pebble. June laughs, and Lew gives a small bow. The pebble stays in the cup for the next player, while the card lies on the board with its end pointing toward it."
       "Lew finished the new turn with the pebble in the cup."
       :after #("make-new-turn") :pattern "finish the new turn with ?thing")

      (Beat "ask-owner" "ask-owner" lew.id
       "‘The bottle is mine,’ Lew says. ‘I brought it out from home. I thought its flat base would be just right for holding the card.’ He looks at the game board and gives you a quick smile. ‘I didn't think about what would happen if we needed to read under it.’ He lets you decide whether that was a very good joke."
       "Lew explained why he brought his bottle."
       :after #("notice-gap") :pattern "ask ?thing about his bottle")

      (Beat "ask-sight" "ask-sight" june.id
       "June points to the place where the bottle first stood. ‘From here I could see the line go in, but I couldn't see the marks under the base. Moving my head didn't make the base any smaller.’ She makes a little circle with her finger. ‘Lew thought of using it to hold the card. He didn't mean to hide the answer.’"
       "June described what she could see before the bottle was lifted."
       :after #("test-sight") :pattern "ask ?thing about the blocked view")

      (Beat "ask-game" "ask-game" selma.id
       "‘I like games that leave you time to talk,’ Selma says. ‘If every turn goes too fast, I miss the good bits.’ She draws a slow line in the air and lets it stop. ‘But I don't need every game to be just as it was. Lew can have an idea I never had, and I can still enjoy playing it.’"
       "Selma described what she likes about a game."
       :after #("try-memory") :pattern "ask ?thing what makes a good game")

      (Beat "ask-tray" "ask-tray" june.id
       "June taps the edge of the tray. ‘I brought this out because the paving isn't quite even here. It gives small things a flat place to rest.’ She draws her hand back and glances along the street. ‘I'd rather keep the game small enough for people to pass. We can have a good time without taking up the whole walk.’"
       "June explained why she brought the tray."
       :after #("notice-gap") :pattern "ask ?thing about the tray")

      (Beat "ask-pebble" "ask-pebble" lew.id
       "Lew studies the pebble. ‘It makes a better sound than a bit of paper,’ he says. He taps his knee with one fingertip to show you the sort of click he means. ‘That's why I picked it for a game piece. It's small enough for the cup, too.’ Selma says a pebble can be quiet when it wants to be."
       "Lew explained why he picked the pebble."
       :after #("notice-gap") :pattern "ask ?thing about the game piece"))

    :rooms [street.id "copper-way" home.id]
    :closed [home.id]
    :cast {lew.id street.id selma.id street.id june.id street.id}
    :props {bottle.id corner
            board street.id corner board card corner
            near board far board pebble near cup board tray street.id}
    :local {board (Entity "feature" "the game board" #("board")
                    "A small board with a line between two squares.")
            corner (Entity "feature" "the board corner" #("corner")
                     "A flat corner beside the line on the game board.")
            card (Entity "feature" "the little card" #("card")
                   "A small card with two pale bars and a rubbed patch.")
            near (Entity "feature" "the near square" #("near square")
                   "The square at the start of the line.")
            far (Entity "feature" "the far square" #("far square")
                  "The square at the other end of the line, with a raised edge.")
            pebble (Entity "feature" "the game pebble" #("pebble" "game piece")
                     "A small, smooth pebble that makes a click against the cup.")
            cup (Entity "feature" "the little cup" #("cup")
                  "A little cup with a rim high enough to hide the pebble from some angles.")
            tray (Entity "feature" "June's tray" #("tray")
                   "A flat tray beside the game board.")}
    :details {bottle.id "Lew's bottle is brown, with a steel base and a plain surface without a shine."
              street.id "The paving on Bell Green leaves room for a small game and for people to pass."
              home.id "The Cope home stands off Bell Green."}
    :aliases {lew.id #("lew") selma.id #("selma") june.id #("june")
              bottle.id #("bottle")}
    :fixtures [bottle.id board corner card near far pebble cup tray]
    :open-holders {board "on" corner "on" near "on" far "on"
                   card "on" cup "in" tray "on"}
    :holder-covers {corner bottle.id}
    :answers {"where is lews bottle" bottle-place
              "where is the pebble" pebble-place
              "where is the card" card-place
              "what is the missing middle" middle-state
              "what has been chosen" choice-state
              "what is happening in the game" game-state}
    :village v))

(setv common #("hear the missing turn from selma"
               "trace the line on board"
               "ask lew to lift the bottle"
               "read the marks on card"
               "listen for the middle with selma"
               "weigh the two ideas with june"))

(setv old-route #("choose the old turn with selma"
                  "tap twice beside board"
                  "slide the pebble into the middle on board"
                  "slide the pebble to the far square on board"
                  "finish the remembered turn with selma")
      new-route #("choose a new turn with lew"
                  "shape the new idea with lew"
                  "set the pebble in the cup on board"
                  "aim the card at the cup with card"
                  "finish the new turn with lew"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end" (+ common
                #("ask lew about his bottle"
                  "ask june about the blocked view"
                  "ask selma what makes a good game"
                  "ask june about the tray"
                  "ask lew about the game piece"
                  "go to copper way"
                  "go to bell green")
                old-route)
   "new-end" (+ common
                #("ask june about the blocked view"
                  "ask lew about the game piece"
                  "ask selma what makes a good game")
                new-route)})
