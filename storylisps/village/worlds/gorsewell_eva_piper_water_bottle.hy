"An evening of listening on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "eva-piper-water-bottle")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      home (v.fact "gorsewell-27-whitepath")
      road (v.fact "whitepath")
      screen "piper-echo-screen"
      board "piper-echo-board"
      curb "piper-echo-curb"
      stand "piper-echo-stand"
      tray "piper-echo-tray"
      cloth "piper-echo-cloth"
      counter "piper-echo-counter")

(assert (= (bottle.one "owner") eva.id))
(assert (bottle.allowed? "shift" eva.id))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("eva-piper-water-bottle" "eva-piper" "ott-piper"
                     "gorsewell-27-whitepath" "whitepath"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn counter-place [w]
  (at-item w counter))

(defn cloth-place [w]
  (at-item w cloth))

(defn first-guess [w]
  (cond
    (in "board-guess" w.story)
      "Ott first guessed the curb and missed. Later he named the board after hearing another tap and your clue."
    (in "curb-try" w.story)
      "Ott guessed the curb, but Eva still had the bottle in her hand."
    True
      "Ott has heard one tap but has not yet made his first guess."))

(defn listening-role [w]
  (cond
    (or (in "soft-end" w.story) (in "bright-end" w.story))
      "The round is over. You have turned back, and Ott can see the result with you."
    (in "swap" w.story)
      "Ott is making the sounds. You have turned away and are listening rather than watching."
    (in "board-guess" w.story)
      "Ott's listening half is over. He can turn back; the next role has not yet been agreed."
    True
      "Ott has turned away for his listening half. Eva and you can see what is happening."))

(defn sound-choice [w]
  (cond
    (in "choose-soft" w.story)
      "You chose Ott's soft sound. The choice itself did not move the bottle."
    (in "choose-bright" w.story)
      "You chose Ott's bright sound. The choice itself did not move the bottle."
    True
      "You have not chosen a sound for Ott to make."))

(defn bright-cost [w]
  (cond
    (in "bright-end" w.story)
      "The bottle is on the tray. The cloth beside it picked up dust when Eva wiped the bottle."
    (in "wipe" w.story)
      "Eva wiped the bottle after it reached the curb. The cloth picked up dust; Eva is holding both."
    (in "bright-fall" w.story)
      "The bottle slipped to the curb. Eva has not wiped it yet."
    (in "choose-bright" w.story)
      "Ott has agreed to try the bright sound, but he has not set the bottle down."
    (in "choose-soft" w.story)
      "You chose the soft sound instead of the bright one."
    True
      "No sound has been chosen for Ott's half."))

(defn tap-memory [w]
  (cond
    (in "board-tap" w.story)
      "Eva set the steel base on the board and tapped it. Ott heard that tap while he was turned away."
    (in "curb-try" w.story)
      "For the first tap, Eva held the bottle. She has not yet made the board tap."
    True
      "Eva made the first tap while holding her bottle; Ott has not guessed yet."))

(setv story-type
 (connected-story
  "Ott and the Two Kinds of Clack" road.id
  "Clack! Ott points at the curb, then stops with his finger in the air. He has turned his back for a listening game, and Eva is holding her small tan water bottle. A board and a tray wait behind a low screen on the public path. ‘Don't tell me yet,’ Ott says. Eva gives you a quick smile. ‘He wants to work it out by the sound.’"
  "Help Ott finish his listening half, then change places and listen to the sound he chooses with you."
  {"soft-end" #("bottle-on-stand" "The bottle rests on the stand, and the cloth is still behind the screen.")
   "bright-end" #("bottle-on-tray" "The bottle and the dusty cloth rest side by side on the tray.")}
  #(
   (Beat "curb-try" "try-curb" ott.id
    "‘The curb!’ Ott says, and reaches toward it without turning around. His hand finds only air. Eva opens her hand enough to show you the bottle: she has held it all the time. ‘Oh,’ says Ott. He puts his little counter on the stand for a missed guess. He wants another sound, not the answer called over his shoulder."
    "Ott missed his first guess and put the counter on the stand."
    :reveal #(#(counter stand))
    :pattern "try the curb with ?thing")

   (Beat "board-tap" "sound-board" eva.id
    "Eva carries her bottle behind the low screen and sets its steel base on the wooden board. She taps the side once. The sound is short and low, with a little hollow knock underneath. Ott keeps facing the grass. ‘That one is different,’ he says. Eva leaves the bottle on the board and gives you room to offer him a clue."
    "Eva placed the bottle on the board and made a low tap."
    :after #("curb-try") :reveal #(#(bottle.id board))
    :pattern "sound the board with ?thing")

   (Beat "offer-clue" "give-clue" ott.id
    "You tell Ott that the second sound had wood under it, not stone. He holds a hand beside his ear and waits rather than turning to check. ‘Wood can be a door,’ he says. You point out that this knock was close to the ground. His foot makes a quiet scrape as he thinks about the things set out for the game."
    "You gave Ott a clue about the second sound."
    :after #("board-tap")
    :pattern "give a sound clue to ?thing")

   (Beat "board-guess" "name-board" ott.id
    "‘The board behind the screen,’ Ott says. Eva taps the wood with one finger so he can hear it once more, then tells him he has it. He turns at last and sees where she left the bottle. His smile comes quickly. ‘I thought the first sound was farther away. I was sure of it.’ He leaves the counter where he put it."
    "Ott named the board, then turned to see it."
    :after #("offer-clue")
    :pattern "hear the board answer from ?thing")

   (Beat "swap" "change-listener" eva.id
    "‘Your turn to listen,’ Eva says. She lifts her bottle from the board and lends it to Ott for the next half. He takes it in both hands, pleased to be the one making the sound. You turn toward the grass, away from the screen. Eva stays beside Ott. He can offer a soft sound or a bright one; he has not made either yet."
    "Eva lent the bottle to Ott and the visitor became the listener."
    :after #("board-guess") :reveal #(#(bottle.id ott.id))
    :pattern "change the listener with ?thing")

   (Beat "choose-soft" "choose-soft" ott.id
    "Ott holds the bottle and waits for your choice. You ask for the soft sound. ‘I can use the cloth on the board,’ he says. Eva has a small cloth ready and agrees to let him use it. You hear his boots turn toward her, but nothing has been set down yet. He asks you to keep facing the grass until you have answered."
    "The visitor chose the soft sound; Ott still holds the bottle."
    :after #("swap") :group "sound-choice"
    :pattern "choose the soft sound with ?thing")

   (Beat "soft-set" "make-soft" ott.id
    "There is a rustle, then a small, dull knock. Behind you, Ott spreads Eva's cloth on the board and sets the bottle on it. The cloth stays between the steel base and the wood. ‘That was me,’ he says, keeping the answer to himself. The bottle is no longer in his hands, though you cannot see the board while you face away."
    "Ott placed the cloth and bottle on the board."
    :after #("choose-soft") :reveal #(#(cloth board) #(bottle.id board))
    :pattern "make the soft sound with ?thing")

   (Beat "soft-answer" "answer-soft" ott.id
    "‘The cloth made it soft,’ you say. Ott gives a pleased little laugh. ‘Yes! I thought you might say my sleeve.’ He taps the board beside the cloth, and this time the bare wood gives a sharper knock. You stay turned away while he makes the comparison. Eva asks him what he would like to do with the bottle next."
    "The visitor recognized the cloth under the bottle."
    :after #("soft-set")
    :pattern "answer the soft sound to ?thing")

   (Beat "soft-end" "finish-soft" eva.id
    "Eva lifts her bottle from the cloth and sets it on the stand beside the screen. ‘You can turn now,’ she says. Ott shows you the cloth still spread on the board. He makes the two knocks again with his fingertips, one on wood and one on cloth. The bottle stays in view on the stand, ready for Eva when she wants it."
    "Eva placed the bottle on the stand after the soft sound."
    :after #("soft-answer") :reveal #(#(bottle.id stand))
    :pattern "finish the soft round with ?thing")

   (Beat "choose-bright" "choose-bright" ott.id
    "Ott holds the bottle and waits for your choice. You ask for the bright sound. ‘The tray will make a good clack,’ he says, and Eva agrees that he can try it. You hear the light clink as he touches the tray with a finger. The bottle is still in his hands. He asks you not to turn until you have answered."
    "The visitor chose the bright sound; Ott still holds the bottle."
    :after #("swap") :group "sound-choice"
    :pattern "choose the bright sound with ?thing")

   (Beat "bright-fall" "make-bright" ott.id
    "A clear clack is followed by a scrape and a little thump. Ott meant to set the bottle in the tray, but its round base tilted at the edge. It slipped off and came to rest by the curb behind the screen. ‘That wasn't the sound I meant!’ he says. You are still facing away; Eva can see where the bottle stopped."
    "The bottle slipped from the tray to the curb."
    :after #("choose-bright") :reveal #(#(bottle.id curb))
    :pattern "make the bright sound with ?thing")

   (Beat "bright-answer" "answer-bright" ott.id
    "‘I heard a clack, then something slid,’ you say. Ott lets out a breath. ‘It was meant to stay in the tray.’ Eva tells you that the bottle reached the curb, not the road. A little dust has caught on its side. Ott is quiet for a moment, then asks if the round can go on. Eva says she wants to wipe the bottle first."
    "The visitor heard the slip; Eva noticed dust on the bottle."
    :after #("bright-fall")
    :pattern "answer the bright sound to ?thing")

   (Beat "wipe" "wipe-bottle" eva.id
    "Eva picks up her bottle and wipes the dusty side with her cloth. She turns it in her hand to check the steel base as well. Ott watches, his fingers tucked into his sleeves. ‘I can hold the tray still next time,’ he says. The cloth has picked up the dust, so Eva won't use it for the soft sound now."
    "Eva recovered and wiped the bottle; the cloth is dusty."
    :after #("bright-answer") :reveal #(#(bottle.id eva.id))
    :pattern "ask ?thing to wipe the bottle")

   (Beat "bright-end" "finish-bright" eva.id
    "Eva sets the wiped bottle in the middle of the tray, and Ott holds the tray steady until she lets go. She lays the dusty cloth beside it. ‘You can turn around,’ she tells you. Ott taps the tray with a finger: a bright little clack, without the scrape this time. The bottle and cloth are both in sight."
    "Eva placed the bottle and dusty cloth on the tray."
    :after #("wipe") :reveal #(#(bottle.id tray) #(cloth tray))
    :pattern "finish the bright round with ?thing")

   (Beat "bottle-story" "ask-bottle" eva.id
    "‘It's mine,’ Eva says, when you ask about the bottle. She describes its plain tan sides and gray trim, and the steel base that made Ott's game possible. ‘I brought it out because I wanted a drink later. Ott asked about the sound first.’ She smiles at him. The bottle is small enough for her to hold in one hand."
    "Eva explained why she brought her bottle."
    :pattern "ask ?thing about her bottle")

   (Beat "ott-wish" "ask-wish" ott.id
    "‘I want to know if I can tell where a sound comes from,’ Ott says. ‘Not just what made it.’ He points toward the screen, then puts his hand down. He likes the clack, but he wants to make one for somebody else too. Eva says there is room for both halves of the game if everyone takes a turn."
    "Ott wants both to guess and to make a sound."
    :pattern "ask ?thing about his game")

   (Beat "wood-memory" "ask-wood" eva.id
    "Eva remembers the tap she made with the bottle on the board. ‘The wood gave it that hollow sound,’ she says. She knocks once with a knuckle on the edge of the screen, then stops so Ott can hear the difference. The two pieces of wood do not sound quite alike. She is talking about her earlier tap, not claiming the bottle is still there."
    "Eva compared her earlier board tap with the screen."
    :after #("board-tap")
    :pattern "ask ?thing about the wood")

   (Beat "guess-memory" "ask-guess" ott.id
    "Ott says he was certain about the curb until Eva told him where the first sound came from. ‘I thought loud meant close to the ground,’ he says. The board tap made him listen for something other than loudness. He grins at the memory of reaching into the air. ‘You didn't tell me straight away. I liked having another try.’"
    "Ott described what changed his mind about the sound."
    :after #("board-guess")
    :pattern "ask ?thing about his first guess")

   (Beat "roles-memory" "ask-roles" eva.id
    "‘He listened first, and then you took the listening place,’ Eva says. ‘Ott wanted to make the sound himself.’ She is glad to let him try with her bottle while she stays nearby. Ott adds that he likes being the one who knows the answer. Eva laughs softly. ‘That part is rather good, isn't it?’"
    "Eva and Ott described the change of roles."
    :after #("swap")
    :pattern "ask ?thing about the change")

   (Beat "counter-lift" "lift-counter" ott.id
    "Ott picks his little counter up from the stand. He rubs a thumb over its smooth face and closes his hand around it. ‘One wrong guess doesn't mean I have to keep looking at it,’ he says. The space where it lay is clear. He is keeping the counter, not using it to stand for the bottle or for the cloth."
    "Ott took his counter from the stand and holds it."
    :after #("curb-try") :reveal #(#(counter ott.id))
    :pattern "lift the counter with ?thing")

   (Beat "cloth-talk" "ask-cloth" eva.id
    "Eva says the cloth is for wiping her bottle, though a folded piece of cloth can also change a sound. ‘It takes the hard edge off the knock,’ she says. Ott makes a soft thump against his own sleeve to show what she means. Eva listens and nods. She does not say the sleeve and the cloth will sound exactly the same."
    "Eva explained two uses for her cloth."
    :pattern "ask ?thing about the cloth")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {eva.id road.id ott.id road.id}
  :props {bottle.id eva.id
          screen road.id board road.id curb road.id stand road.id tray road.id
          cloth eva.id counter ott.id}
  :local {
    screen (Entity "feature" "the low screen" #("screen")
             "A low screen hides the board and the patch of curb behind it.")
    board (Entity "feature" "the sound board" #("board")
            "A wooden board rests behind the low screen.")
    curb (Entity "feature" "the screened curb" #("curb")
           "A short patch of curb lies behind the screen.")
    stand (Entity "feature" "the small stand" #("stand")
            "A small stand beside the screen has a flat top.")
    tray (Entity "feature" "the metal tray" #("tray")
           "A shallow metal tray can make a bright clack.")
    cloth (Entity "feature" "Eva's cloth" #("cloth")
            "A small cloth for wiping Eva's bottle.")
    counter (Entity "feature" "Ott's counter" #("counter")
              "A little counter with a smooth face.")}
  :fixtures [bottle.id screen board curb stand tray cloth counter]
  :open-holders {stand "on" tray "on"}
  :aliases {eva.id #("eva") ott.id #("ott") bottle.id #("bottle")}
  :answers {
    "where is evas water bottle" bottle-place
    "where is otts counter" counter-place
    "where is evas cloth" cloth-place
    "what happened to otts first guess" first-guess
    "who is listening" listening-role
    "which sound was chosen" sound-choice
    "what did the bright sound cost" bright-cost
    "what did eva tap" tap-memory}
  :village v))

(setv common
 #("try the curb with ott"
   "where is otts counter"
   "where is evas water bottle"
   "sound the board with eva"
   "where is evas water bottle"
   "give a sound clue to ott"
   "hear the board answer from ott"
   "who is listening"
   "where is evas water bottle"
   "change the listener with eva"
   "where is evas water bottle"
   "who is listening"))

(setv walkthroughs
 {"soft-end"
  (+ common
   #("choose the soft sound with ott"
     "which sound was chosen"
     "where is evas water bottle"
     "make the soft sound with ott"
     "where is evas water bottle"
     "where is evas cloth"
     "answer the soft sound to ott"
     "where is evas water bottle"
     "finish the soft round with eva"))
  "bright-end"
  (+ common
   #("choose the bright sound with ott"
     "which sound was chosen"
     "where is evas water bottle"
     "make the bright sound with ott"
     "where is evas water bottle"
     "what did the bright sound cost"
     "answer the bright sound to ott"
     "where is evas water bottle"
     "ask eva to wipe the bottle"
     "where is evas water bottle"
     "what did the bright sound cost"
     "finish the bright round with eva"))})

(setv optional-walkthroughs
 {"bright-end"
  (+ common
   #("ask eva about her bottle"
     "ask ott about his game"
     "ask eva about the wood"
     "ask ott about his first guess"
     "ask eva about the change"
     "where is otts counter"
     "lift the counter with ott"
     "where is otts counter"
     "ask eva about the cloth"
     "choose the bright sound with ott"
     "where is evas water bottle"
     "make the bright sound with ott"
     "where is evas water bottle"
     "answer the bright sound to ott"
     "ask eva to wipe the bottle"
     "where is evas water bottle"
     "finish the bright round with eva"))})
