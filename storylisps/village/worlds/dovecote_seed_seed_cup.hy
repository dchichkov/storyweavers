"An outside round with Seed's cup."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "dovecote-seed-seed-cup")
      tari (v.fact "tari-okoro")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      seed (v.fact "dovecote-seed")
      home (v.fact "dovecote-29-dove-street")
      street (v.fact "dove-street")
      tari-pronoun (get tari.fields "pronouns")
      tim-pronoun (get tim.fields "pronouns")
      tray "seed-round-tray"
      stone "seed-round-stone"
      cloth "seed-round-cloth"
      board "seed-round-board")

(assert (and (= (cup.one "owner") tari.id)
             (= (cup.one "used-with") seed.id)
             (= (cup.attribute "base") "clay")))
(assert (and (cup.allowed? "shift" tari.id)
             (cup.allowed? "lend" tari.id)))
(assert (in billy.id (tim.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (and (= tari-pronoun "she") (= tim-pronoun "he")))

(setv entry-room street.id
      anchor-facts #("dovecote-seed-seed-cup" "tari-okoro" "tim-dean"
                     "billy-dean" "dovecote-seed" "dovecote-29-dove-street"
                     "dove-street"))

(defn cup-place [w]
  (at-item w cup.id))

(defn round-role [w]
  (cond
    (in "switch" w.story)
      "Tim is the caller now. You are listening, and he can tell you what he sees."
    (in "listen" w.story)
      "Tim is listening with his eyes closed. You can tell him what you see."
    True
      "The round has not started. Tim has asked to be the listener first."))

(defn cup-promise [w]
  (cond
    (in "receive" w.story)
      "Tari lent you the cup for this round and said you could move it to the cloth."
    (in "lend-choice" w.story)
      "Tari has agreed to lend the cup, but she has not handed it over yet."
    (in "promise" w.story)
      "Tari asked everyone to leave the cup to her unless she lends it."
    True
      "Tari has not yet told you her promise about the cup."))

(defn tim-guess [w]
  (cond
    (in "correction" w.story)
      "Tim thought the cup had rolled. Tari showed him it was still in her hand; the stone made the sound."
    (in "guess" w.story)
      "Tim guessed that the cup had rolled. He has not yet checked."
    True
      "Tim has not made his guess yet."))

(defn stone-place [w]
  (at-item w stone))

(defn round-result [w]
  (cond
    (in "cloth-end" w.story)
      "The round ended with the cup on the cloth."
    (in "board-end" w.story)
      "The round ended with the cup on the board."
    (in "cloth-move" w.story)
      "You set the cup on the cloth. The round has not ended yet."
    (in "board-move" w.story)
      "Tari set the cup on the board. The round has not ended yet."
    (in "lend-choice" w.story)
      "Tari agreed to lend the cup for the cloth, but that choice did not move it."
    (in "keep-choice" w.story)
      "Tari agreed to keep hold of the cup for the board, but that choice did not move it."
    (in "switch" w.story)
      "Tim has become the caller. The cup has not yet been placed for his turn."
    True
      "The round is still on Tim's listening turn."))

(setv story-type
  (connected-story
    "The Sound That Wasn't Seed's Cup"
    street.id
    "Clink! Tim opens his eyes and reaches toward a green cup that has not moved. Tari has it in her hand; a small stone is still turning on the tray. Billy catches the tray before it tips. ‘I heard it roll,’ Tim says. ‘I didn't say I saw it.’ He wants another round, with the sound and the sight kept apart."
    "Help Tim and Tari change roles halfway through their sound game, and decide where the cup will rest."
    {"cloth-end" #("cup-on-cloth" "The green cup rests on the cloth after its short loan.")
     "board-end" #("cup-on-board" "The green cup rests on the board after Tari places it.")}
    #((Beat "listen" "begin-listening" tim.id
       "Tim closes his eyes again. ‘That was meant to be my listening turn,’ he says. His voice is quiet, but he wants to make another guess before anyone tells him the answer. Billy steadies the tray with one broad hand. Tari keeps the green cup in her own hand, and you stand where Tim can hear you speak."
       "Tim begins as the listener."
       :pattern "begin the sound round with ?thing")
      (Beat "promise" "remember-promise" tari.id
       "Tari holds the cup up to the light. ‘I promised to ask before lending Seed's cup,’ she says. ‘It's mine to look after, so please let me move it unless I lend it to you.’ Her voice is soft, but Tim opens one eye to make sure he heard. ‘All right,’ he says, and closes it again."
       "Tari asks the others to leave the cup to her unless she lends it."
       :after #("listen") :pattern "remember the cup promise with ?thing")
      (Beat "guess" "hear-guess" tim.id
       "‘The cup rolled across the tray,’ Tim says. He points toward the sound without opening his eyes. Billy's mouth opens, then he waits. The stone has stopped, and Tari has not put the cup down. You can see the answer, but Tim wants to hear what made the noise before he looks for himself."
       "Tim guesses that the cup rolled."
       :after #("promise") :pattern "hear the guess from ?thing")
      (Beat "correction" "explain-sound" tim.id
       "You tell Tim that the sound came from the stone, not the cup. He opens his eyes and sees the cup in Tari's hand. ‘I was sure it was clay,’ he says, then laughs at himself. Tari taps the stone lightly against the tray. The clear little clink is close enough to make Billy look surprised."
       "Tim discovers that the stone made the sound."
       :after #("guess") :pattern "explain the sound to ?thing")
      (Beat "stone-set" "settle-stone" billy.id
       "Billy lifts the stone from the edge where it stopped and sets it in the middle of the tray. It clicks once, then stays still. ‘There,’ he says. ‘That one won't roll away while we talk.’ Tim leans close to see the stone. Tari keeps the cup in her hand, well away from the tray."
       "Billy moves the stone to the middle of the tray."
       :after #("correction") :reveal #(#(stone tray))
       :pattern "settle the stone with ?thing")
      (Beat "listen-detail" "compare-sounds" tim.id
       "Tim taps the tray beside the stone with one finger. ‘That sounds different from when it was rolling,’ he says. Billy tries a slower tap, and Tim hears the difference at once. Tari smiles. ‘You got a sound right, even if the first guess was wrong.’ Tim asks if the next caller can describe the space as well as the noise."
       "Tim compares a tap with the rolling sound."
       :after #("stone-set") :pattern "compare the sounds with ?thing")
      (Beat "switch" "change-caller" tim.id
       "Tim straightens. ‘My turn to be the caller. You close your eyes this time, if you like.’ You agree to listen while he tells you what he can see. Billy moves his hand away from the tray. Tari waits with the cup. Tim takes a breath, ready to give you enough words to make a choice rather than a guess."
       "Tim becomes the caller and the visitor becomes the listener."
       :after #("listen-detail") :pattern "change the caller with ?thing")
      (Beat "narrate" "hear-space" tim.id
       "‘The tray is in front of me,’ Tim says. ‘The stone is in the middle. There's a cloth on one side and a board on the other. Tari is holding the cup.’ He stops, then adds, ‘I can see all of that now. I only heard the first roll.’ You ask him to keep talking while you decide."
       "Tim describes the present space to the listener."
       :after #("switch") :pattern "hear the space from ?thing")
      (Beat "ways" "consider-places" tari.id
       "Tari describes two places for the cup. She can lend it to you for a move onto the soft cloth, with Tim guiding you by voice. Or she can keep it and follow your directions to the board, where it will make a clearer sound. ‘Either is fine with me,’ she says. ‘Tell me which before anyone moves it.’"
       "Tari offers a loan to the cloth or her own move to the board."
       :after #("narrate") :pattern "consider the places with ?thing")
      (Beat "lend-choice" "choose-loan" tari.id
       "‘The cloth, please,’ you say. Tari agrees to lend you the cup for that move. ‘I'll put it into your hand when you're ready,’ she says. Tim offers to tell you where the cloth begins and where its middle is. The cup remains in Tari's hand while he gets ready to guide you."
       "Tari agrees to a short loan; she still holds the cup."
       :after #("ways") :group "cup-route"
       :pattern "choose the cloth with ?thing")
      (Beat "receive" "receive-loan" tari.id
       "Tari places the small clay cup in your hands. Its round edge is smooth, and the firm grip makes it easy to hold. ‘You can set it on the cloth,’ she says. Tim waits until you tell him you have it. Billy keeps quiet, though you can hear him shift his feet on the paving."
       "Tari lends the actual cup to the visitor."
       :after #("lend-choice") :reveal #(#(cup.id "pack"))
       :pattern "receive the cup from ?thing")
      (Beat "cloth-move" "follow-cloth" tim.id
       "‘A little to your left,’ Tim says. You follow his voice and feel the cloth under your hand. ‘That's the edge. The middle is just ahead.’ You lower the cup there. The clay makes a soft sound against the cloth. Tim tells you when your hands are clear, and Tari thanks him for waiting until you were ready."
       "The visitor places the lent cup on the cloth."
       :after #("receive") :carry #(cup.id) :reveal #(#(cup.id cloth))
       :pattern "follow the cloth directions from ?thing")
      (Beat "cloth-end" "finish-cloth" tari.id
       "You open your eyes. The green cup sits on the cloth, with the stone still in the tray beside it. ‘I thought I'd have to point,’ Tim says, pleased. Tari looks at the cup and then at him. ‘Your words were enough.’ She leaves it there for the moment, and Billy lets out the breath he was holding."
       "The round ends with the cup on the cloth."
       :after #("cloth-move") :pattern "finish the cloth round with ?thing")
      (Beat "keep-choice" "choose-board" tari.id
       "‘The board,’ you say. ‘Will you move the cup, Tari?’ She agrees and keeps it in her hand. Tim looks from the board to Tari, ready to describe the distance to you. Billy folds his arms so he won't reach in before anyone asks. The choice is made, but the cup has not moved."
       "Tari agrees to place the cup herself; she still holds it."
       :after #("ways") :group "cup-route"
       :pattern "choose the board with ?thing")
      (Beat "board-move" "guide-board" tari.id
       "Tim tells you where Tari's hand is and where the board lies. You ask her to move a little to the right, then lower the cup. It makes a clear, short sound on the wood. ‘In the middle,’ Tim says. Tari lets go. You can hear Billy's quiet laugh when you point to the sound without opening your eyes."
       "Tari places the cup on the board under the visitor's direction."
       :after #("keep-choice") :reveal #(#(cup.id board))
       :pattern "guide the cup to the board with ?thing")
      (Beat "board-sound" "locate-sound" tim.id
       "Tim asks where you think the cup is. You point toward the short sound on the board. ‘Yes,’ he says, ‘and the stone is still on the tray, a little farther away.’ Billy taps the edge of the board once with a finger. You hear a lower note and turn toward it; Tim tells you that you have found the board."
       "The visitor finds the board by sound with Tim's help."
       :after #("board-move") :pattern "locate the board sound with ?thing")
      (Beat "board-end" "finish-board" tari.id
       "You open your eyes to find the cup standing on the board. Tim grins at the place where you pointed. ‘I nearly told you too soon,’ he says. ‘But you got there.’ Tari rests a hand beside the board without moving the cup. Billy gives its edge one last gentle tap, and the low note grows faint."
       "The round ends with the cup on the board."
       :after #("board-sound") :pattern "finish the board round with ?thing")
      (Beat "cup-detail" "hear-cup-detail" tari.id
       "Tari says she likes the cup's plain green face and gray trim. ‘The clay is light, but I still know when I've got it in my hand.’ Its edge is round, and its oval shape fits her grip. She made no claim that a sound alone would tell Tim which object was moving."
       "Tari describes the cup and its feel."
       :after #("promise") :pattern "hear the cup detail from ?thing")
      (Beat "first-sound" "recall-first-sound" billy.id
       "‘I heard the clink and saw the stone turn,’ Billy says. ‘Tim had his eyes shut, so he had less to go on than I did.’ He remembers catching the tray before it tipped. ‘I nearly called out at once. He wanted time for a guess, though, and I was glad I waited.’"
       "Billy recalls what he saw during the first sound."
       :after #("correction") :pattern "recall the first sound with ?thing")
      (Beat "caller-detail" "ask-caller" tim.id
       "Tim says a useful caller can give the listener a little time. ‘If I say everything at once, you might miss the bit you need. You can ask me to say it again, too.’ Billy nods. Tim gives him a quick look. ‘You can ask, but don't answer for the listener.’ Billy pretends to zip his mouth."
       "Tim explains how he wants to help as caller."
       :after #("switch") :pattern "ask about calling with ?thing")
      (Beat "seed-detail" "ask-seed" tari.id
       "‘Seed is my canary,’ Tari says. ‘This is its feeding cup. I brought the empty cup outside with me, and I'll take it home when we're done.’ Tim asks whether Seed heard the stone. Tari smiles. ‘I don't know. Seed is at home, and we were out here making all that noise.’"
       "Tari identifies Seed and the empty feeding cup."
       :after #("promise") :pattern "ask about seed with ?thing"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tari.id street.id tim.id street.id billy.id street.id}
    :props {cup.id tari.id tray street.id stone street.id
            cloth street.id board street.id}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a wide middle and a low edge.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small smooth stone.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A folded cloth with room for a small cup.")
            board (Entity "feature" "the wooden board" #("board")
                    "A flat wooden board with a clear middle.")}
    :fixtures [cup.id tray stone cloth board]
    :open-holders {tray "on" cloth "on" board "on"}
    :aliases {tari.id #("tari") tim.id #("tim") billy.id #("billy")
              cup.id #("cup" "seed cup")}
    :answers {"where is the cup" cup-place
              "who is listening" round-role
              "what is the promise" cup-promise
              "what did tim guess" tim-guess
              "where is the stone" stone-place
              "what happened in the round" round-result}
    :village v))

(setv common
  #("begin the sound round with tim"
    "remember the cup promise with tari"
    "hear the guess from tim"
    "explain the sound to tim"
    "settle the stone with billy"
    "compare the sounds with tim"
    "change the caller with tim"
    "hear the space from tim"
    "consider the places with tari"))

(setv walkthroughs
  {"cloth-end"
   (+ common #("choose the cloth with tari"
               "receive the cup from tari"
               "follow the cloth directions from tim"
               "finish the cloth round with tari"))
   "board-end"
   (+ common #("choose the board with tari"
               "guide the cup to the board with tari"
               "locate the board sound with tim"
               "finish the board round with tari"))})

(setv optional-walkthroughs
  {"cloth-end"
   (+ common #("hear the cup detail from tari"
               "recall the first sound with billy"
               "ask about calling with tim"
               "ask about seed with tari"
               "choose the cloth with tari"
               "receive the cup from tari"
               "follow the cloth directions from tim"
               "finish the cloth round with tari"))
   "board-end"
   (+ common #("hear the cup detail from tari"
               "recall the first sound with billy"
               "ask about calling with tim"
               "ask about seed with tari"
               "choose the board with tari"
               "guide the cup to the board with tari"
               "locate the board sound with tim"
               "finish the board round with tari"))})
