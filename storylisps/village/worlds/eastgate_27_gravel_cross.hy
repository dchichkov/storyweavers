"Jem's Missing Middle"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-27-gravel-cross")
      road (v.fact "gravel-cross")
      bina (v.fact "bina-gray")
      nia (v.fact "nia-gray")
      jem (v.fact "jem-nash"))

(assert (= (home.one "street") road.id))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (in nia.id (home.targets "residents")))
(assert (and (in jem.id (bina.targets "neighbor"))
             (= (get jem.fields "pronouns") "they")
             (= (get nia.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("eastgate-27-gravel-cross" "gravel-cross"
                     "bina-gray" "nia-gray" "jem-nash")
      button "middle-game-button"
      slate "middle-game-slate"
      strip "middle-game-strip"
      cup "middle-game-cup"
      card "middle-game-card")

(defn button-place [w]
  (at-item w button))

(defn game-choice [w]
  (cond
    (in "old-choice" w.story)
      "Jem and Nia chose to try the remembered middle. They do not know for certain that it is the old one."
    (in "new-choice" w.story)
      "Nia and Jem chose a new middle, with the cup and two words."
    (in "offer" w.story)
      "Jem has offered a possible remembered middle; Nia has offered a new one. Neither has been chosen."
    True "No middle has been chosen yet."))

(defn jem-attempt [w]
  (cond
    (in "gap" w.story)
      "Jem put the button on the strip too soon. Nia pointed out that her turn had been missed, and Jem accepted that something was missing."
    (in "mistake" w.story)
      "Jem put the button on the strip and called it the end. Nia has not yet explained what bothered her."
    True "Jem has not yet tried to show the end of the game."))

(defn nia-turn [w]
  (cond
    (in "new-end" w.story)
      "Nia has received her button after the new middle."
    (in "old-end" w.story)
      "Nia said the two words in the remembered version; Jem has received the button."
    (in "old-words" w.story)
      "Nia has said the two words in the remembered version. The button has not yet been passed to Jem."
    (in "new-count" w.story)
      "Nia has counted the two words in the new version. The button has not yet been passed to her."
    (in "gap" w.story)
      "Nia said that Jem's first attempt missed her turn."
    True "Nia has not yet said what was missing from the turn."))

(defn middle-clue [w]
  (cond
    (in "offer" w.story)
      "The card says one, two and pass, with space between the words. Jem remembers a pause, but cannot prove what filled the space."
    (in "read-card" w.story)
      "The card says one, two and pass, with space between the words. It does not say what happens in the space."
    (in "memory" w.story)
      "Jem remembers a pause before a pass, but not what happened during it."
    True "Jem has not yet described a middle."))

(defn first-change [w]
  (cond
    (in "mistake" w.story)
      "Nia first set her button on the slate. Jem later moved it to the strip."
    (in "set-button" w.story)
      "Nia set her button on the slate."
    True "Nia has not yet set down her button."))

(setv story-type
  (connected-story
    "Jem's Missing Middle"
    road.id
    "‘That's the end!’ Jem says, before anyone has begun. Nia opens her hand just enough to show a button, then closes it again. Bina laughs, but Nia looks at the slate on the pavement. ‘You missed my turn.’ Outside 27 Gravel Cross, a card, a wooden strip and a little cup wait beside the slate. Jem wants to remember the game; Nia wants a turn that counts."
    "Find a middle for the game, then pass Nia's button at the right moment."
    {"old-end" #("remembered-middle" "Jem has the button after the middle they tried to remember.")
     "new-end" #("new-middle" "Nia has her button after the new middle she helped make.")}
    #((Beat "hear-jem" "hear-jem" jem.id
       "Jem points at the wooden strip. ‘I remember the end. The button goes there, and then someone gets it.’ They look at Nia, waiting for her to agree. She keeps her hand closed. ‘You said that last time too,’ she says. Bina crouches beside the slate. ‘Start with what you can show us,’ she suggests, in her quiet voice."
       "Jem remembered an end but not a complete turn."
       :pattern "hear the end from ?thing")
      (Beat "set-button" "set-button" nia.id
       "Nia opens her hand. A brown button lies in her palm, its two holes bright with light. She sets it on the flat slate beside the card. ‘It's mine,’ she says, ‘but you can help us play with it.’ The button makes a small click. Jem leans closer, and Bina keeps a hand near the card so the breeze cannot lift it."
       "Nia placed her button on the slate."
       :after #("hear-jem")
       :reveal #(#(button slate))
       :pattern "start the button with ?thing")
      (Beat "mistake" "mistake" jem.id
       "Jem picks up the button and sets it on the wooden strip. ‘There! Now it can go to the next person.’ Nia's smile goes away. She has not touched the button or said a word since it was on the slate. Bina looks from her to Jem. Jem's hand stays above the strip for a moment, then draws back."
       "Jem moved the button to the strip before Nia had a turn."
       :after #("set-button")
       :reveal #(#(button strip))
       :pattern "try the end with ?thing")
      (Beat "gap" "gap" bina.id
       "‘Wait,’ Bina says. ‘Nia was going to have a turn between the slate and the pass.’ Nia nods hard. Jem looks at the button on the strip. ‘I went straight to the end, didn't I?’ they say. ‘Sorry, Nia.’ She points at the space between the slate and the strip. ‘There was something there. I just can't remember what.’"
       "Nia noticed that Jem's attempt skipped her turn."
       :after #("mistake")
       :pattern "show the missed turn to ?thing")
      (Beat "memory" "memory" jem.id
       "Jem rubs a thumb over the edge of the wooden strip, leaving the button where it is. ‘There was a pause before the pass,’ they say. ‘I remember waiting for someone, but I don't remember what they did.’ Nia asks if it was a song. Jem gives a low laugh. ‘It might have been. I won't say yes just to make it fit.’"
       "Jem recalled a pause but not what happened during it."
       :after #("gap")
       :pattern "ask ?thing about the pause")
      (Beat "try-pause" "try-pause" nia.id
       "Nia holds up one finger, then two. ‘One, two,’ she says, and waits. Jem waits too. A step sounds farther along the pavement, and Bina smiles at the long silence. ‘That could be a turn,’ Nia says. ‘But I don't know if it was the turn.’ She lowers her hand without moving the button from the strip."
       "Nia tried two words without claiming they were the missing middle."
       :after #("memory")
       :pattern "try two words with ?thing")
      (Beat "read-card" "read-card" bina.id
       "Bina points to the card on the slate. In large letters it says ‘one’, then ‘two’, then ‘pass’, with a space between each word. ‘I can read the words,’ she says, ‘but the spaces don't tell us who did what.’ Jem bends down for a closer look. Nia traces the air above the first space, careful not to touch the card."
       "The card supplied three words but not a complete order of play."
       :after #("try-pause")
       :pattern "read the game card with ?thing")
      (Beat "offer" "offer" jem.id
       "Jem points from the slate to Nia. ‘We could put it back, let you say one and two, then move it to the strip and pass it to me. That feels like the game I remember.’ Nia points at the cup instead. ‘Or make a new middle: in the cup, count, back to the slate, then give it to me.’ Both wait for you."
       "Jem and Nia offered different middles without moving the button."
       :after #("read-card")
       :pattern "compare the middles with ?thing")
      (Beat "old-choice" "old-choice" jem.id
       "You choose Jem's possible remembered middle. Jem nods, but does not reach for the button yet. ‘We'll call it our best try, not the answer,’ they say. Nia agrees, provided she gets to say the two words before the pass. Bina looks at the button on the strip. ‘Then first it needs to go back to the slate.’"
       "The group chose to try Jem's remembered middle."
       :after #("offer") :group "middle-choice"
       :pattern "choose the remembered middle with ?thing")
      (Beat "old-return" "old-return" jem.id
       "You lift Nia's button from the strip and set it back on the slate. It lands beside the card with its brown side up. Jem watches your hand, then draws a little space around the slate with a finger, without marking the pavement. ‘That's where I should have started waiting,’ they say. Nia puts both hands behind her back, ready to speak."
       "The button returned from the strip to the slate."
       :after #("old-choice")
       :reveal #(#(button slate))
       :pattern "return the button with ?thing")
      (Beat "old-words" "old-words" nia.id
       "Nia says ‘one’ in a small voice. She looks at Jem, then says ‘two’ much louder. Jem starts to laugh and catches the laugh halfway through. ‘I remember waiting for that second word,’ they say. ‘I still can't say whether it was exactly like this.’ The button stays on the slate while Nia finishes her turn."
       "Nia said the two words before the button moved."
       :after #("old-return")
       :pattern "say the two words with ?thing")
      (Beat "old-strip" "old-strip" bina.id
       "At Bina's nod, you lift the button onto the wooden strip. Nia watches it land. This time Jem does not call the game finished as soon as the button arrives. ‘Now there's the pass,’ Bina says. Jem holds out an open hand toward you. Nia looks at the hand and nods; she is ready to lend Jem her button for the end."
       "The button moved to the strip after Nia's words."
       :after #("old-words")
       :reveal #(#(button strip))
       :pattern "move the button to the strip with ?thing")
      (Beat "old-end" "old-end" jem.id
       "You lift the button from the strip and place it in Jem's open hand. Their fingers close gently around it. ‘That wait felt right,’ they say. Nia grins. ‘And I got my turn.’ Jem promises to give the button back when they play again, and asks Nia if she will say the words in that loud voice next time."
       "Jem received Nia's button at the end of the remembered version."
       :after #("old-strip")
       :reveal #(#(button jem.id))
       :pattern "give the button to ?thing")
      (Beat "new-choice" "new-choice" nia.id
       "You choose Nia's new middle. ‘Good,’ she says. ‘The cup can be the waiting place.’ Jem considers it, then turns the cup so its opening faces up. They do not touch the button. Bina asks Nia who will get it at the end. ‘I will, this time,’ Nia says. ‘Then Jem can have the first turn if we play again.’"
       "The group chose Nia's new middle; the button remained on the strip."
       :after #("offer") :group "middle-choice"
       :pattern "choose the new middle with ?thing")
      (Beat "new-cup" "new-cup" nia.id
       "You pick the button up from the strip and lower it into the little cup. It makes a sharp tap against the bottom. Nia bends to see it there. ‘That's the waiting sound,’ she says. Jem listens as she gives the cup a very small tap with one finger. The button stays inside; nobody has counted yet."
       "The button moved from the strip into the cup."
       :after #("new-choice")
       :reveal #(#(button cup))
       :pattern "settle the button in the cup with ?thing")
      (Beat "new-count" "new-count" jem.id
       "Jem holds up a finger for Nia. She says ‘one’. They hold up another, and she says ‘two’. The cup keeps the button in sight between them. ‘I like being the one who waits,’ Jem says. ‘I nearly missed the second word when I was trying to remember everything.’ Nia taps the slate. ‘That's where it goes next.’"
       "Nia counted while the button waited in the cup."
       :after #("new-cup")
       :pattern "count the waiting words with ?thing")
      (Beat "new-slate" "new-slate" bina.id
       "You lift the button out of the cup and place it on the slate beside the card. Bina points to the last word on the card. ‘Pass,’ she reads. Nia puts out her hand, palm up. Jem keeps their hands at their sides. The cup is empty now, and the button is ready for its last move in this new game."
       "The button moved from the cup to the slate."
       :after #("new-count")
       :reveal #(#(button slate))
       :pattern "lift the button back with ?thing")
      (Beat "new-end" "new-end" nia.id
       "You pick up the button and put it into Nia's open hand. She closes her fingers around it, then holds her hand out toward Jem. ‘Next game, you can start,’ she says. Jem smiles. ‘I'll try not to finish before you count.’ Bina turns the empty cup upright beside the slate, ready for another round when they want one."
       "Nia received her button at the end of the new version."
       :after #("new-slate")
       :reveal #(#(button nia.id))
       :pattern "pass the button home to ?thing")
      (Beat "button-story" "button-story" nia.id
       "‘I picked the button for this game because it makes a good sound,’ Nia says. ‘Listen to it on the slate and then on the wood. They're different.’ She holds her hands apart to show the two places. ‘It's still my button, even when somebody else has a turn with it. I want it back when we're done playing.’"
       "Nia explained why she chose her button and wants it returned after play."
       :after #("set-button")
       :pattern "ask ?thing why the button")
      (Beat "start-story" "start-story" jem.id
       "Jem says they remember Nia putting the button on the slate at the start. ‘I saw it there, and my head went straight to the strip. I thought I was helping by showing the end.’ They shake their head. ‘I didn't notice that Nia hadn't had a turn until Bina spoke.’ Jem's voice is low, and Nia listens without interrupting."
       "Jem described what they saw before their mistake."
       :after #("gap")
       :pattern "hear what happened from ?thing")
      (Beat "card-space" "card-space" bina.id
       "Bina holds a finger over the space between the first two words on the card. ‘It isn't a picture of a button or a cup,’ she says. ‘It's just space.’ Nia leans close, then laughs at herself for looking so hard. Bina smiles. ‘We can use the words without pretending the card tells us more than it does.’"
       "Bina distinguished the words on the card from the blank spaces."
       :after #("read-card")
       :pattern "study the card spaces with ?thing")
      (Beat "new-idea" "new-idea" jem.id
       "‘A new game can keep a bit of the old one,’ Jem says. ‘The words are still on the card, and Nia's button can still make that good click.’ They look at the little cup. ‘I hadn't thought of listening for it in there. Nia has a good ear.’ Nia asks if Jem can hear a button from inside a pocket. ‘Only if it sings,’ they answer."
       "Jem welcomed the possibility of a new game."
       :after #("offer")
       :pattern "ask ?thing about making a game"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {bina.id road.id nia.id road.id jem.id road.id}
    :props {button nia.id slate road.id strip road.id cup road.id card slate}
    :local {button (Entity "feature" "Nia's button" #("button")
                    "A brown button with two holes. Nia brought it for the game.")
            slate (Entity "feature" "the flat slate" #("slate")
                   "A flat piece of slate beside the pavement.")
            strip (Entity "feature" "the wooden strip" #("strip")
                   "A short wooden strip beside the slate.")
            cup (Entity "feature" "the little cup" #("cup")
                 "A little cup with room for a button.")
            card (Entity "feature" "the game card" #("card")
                  "The card says one, two and pass, with a space between each word.")}
    :fixtures [button slate strip cup card]
    :open-holders {slate "on" strip "on" cup "in"}
    :aliases {bina.id #("bina") nia.id #("nia") jem.id #("jem")}
    :answers {"where is the button" button-place
              "which middle was chosen" game-choice
              "what did jem try" jem-attempt
              "what has nia done" nia-turn
              "what is the middle clue" middle-clue
              "what was the first change" first-change
              "where is the game card" (fn [w] (at-item w card))}
    :village v))

(setv common
  #("hear the end from jem"
    "where is the button"
    "start the button with nia"
    "where is the button"
    "try the end with jem"
    "where is the button"
    "show the missed turn to bina"
    "ask jem about the pause"
    "try two words with nia"
    "read the game card with bina"
    "compare the middles with jem"))

(setv old-route
  #("choose the remembered middle with jem"
    "where is the button"
    "return the button with jem"
    "where is the button"
    "say the two words with nia"
    "move the button to the strip with bina"
    "where is the button"
    "give the button to jem"
    "where is the button"))

(setv new-route
  #("choose the new middle with nia"
    "where is the button"
    "settle the button in the cup with nia"
    "where is the button"
    "count the waiting words with jem"
    "lift the button back with bina"
    "where is the button"
    "pass the button home to nia"
    "where is the button"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-common
  #("hear the end from jem"
    "where is the button"
    "start the button with nia"
    "where is the button"
    "ask nia why the button"
    "try the end with jem"
    "where is the button"
    "show the missed turn to bina"
    "hear what happened from jem"
    "what did jem try"
    "ask jem about the pause"
    "try two words with nia"
    "read the game card with bina"
    "study the card spaces with bina"
    "what is the middle clue"
    "compare the middles with jem"
    "ask jem about making a game"))

(setv optional-walkthroughs
  {"old-end" (+ optional-common old-route)
   "new-end" (+ optional-common new-route)})
