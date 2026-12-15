"An outdoor listening round with Dian, Zo, Abel and a small wooden scoop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "violet-watchmaker-tiny-spring-tray-sorting-scoop")
      shop (v.fact "violet-watchmaker")
      spring-tray (v.fact "violet-watchmaker-tiny-spring-tray")
      street (v.fact "violet-row")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      abel (v.fact "abel-nunn"))

(assert (= (scoop.attribute "base") "wood"))
(assert (and (= (scoop.one "owner") shop.id)
             (= (scoop.one "kept-at") spring-tray.id)))
(assert (and (scoop.allowed? "shift" dian.id)
             (scoop.allowed? "lend" dian.id)))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")
             (= (get abel.fields "pronouns") "he")))
(assert (and (= (abel.one "works-at") shop.id)
             (= (street.attribute "access") "open")
             (in "rose-bend" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("violet-watchmaker-tiny-spring-tray-sorting-scoop"
                     "violet-watchmaker" "violet-watchmaker-tiny-spring-tray"
                     "violet-row" "dian-webb" "zo-webb" "abel-nunn")
      board "spring-game-board"
      mat "spring-game-mat"
      cup "spring-game-cup"
      strip "spring-game-strip"
      red "spring-game-red-counter"
      blue "spring-game-blue-counter")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn red-place [w]
  (at-item w red))

(defn blue-place [w]
  (at-item w blue))

(defn listener-state [w]
  (if (in "switch-roles" w.story)
    "In the second half of the round, Zo calls and you listen. Zo can look at the board now."
    "In the first half of the round, Zo listens with their back to the board. They have not changed places with you yet."))

(defn mistake-state [w]
  (cond
    (in "correct-mix" w.story)
      "Earlier, Dian moved the blue counter into the cup after Zo was mistaken about the sound. You returned it to the mat before the roles changed."
    (in "guess-sound" w.story)
      "Zo was mistaken about the sound, and Dian moved the blue counter into the cup. It has not been returned to the mat."
    (in "mixed-taps" w.story)
      "Dian's two taps ran together. Zo has not yet made a guess about them."
    True
      "Dian has not yet made the two taps for Zo to guess."))

(defn finish-state [w]
  (cond
    (in "cup-end" w.story)
      "The round ended with both counters in the cup and the scoop on the board."
    (in "line-end" w.story)
      "The round ended with both counters on the strip and Dian holding the scoop."
    (in "choose-cup" w.story)
      (+ "The cup was chosen. " (red-place w) " " (blue-place w))
    (in "choose-line" w.story)
      (+ "The strip was chosen. " (red-place w) " " (blue-place w))
    (in "finish-talk" w.story)
      "Zo and Abel have suggested different finishes. Neither has been chosen."
    True
      "The finish has not been discussed yet."))

(setv story-type
  (connected-story
    "Zo and the Bell That Wasn't"
    street.id
    "A bell rings outside Violet Watchmaker. Then Abel opens his mouth and rings it again: ‘Clink!’ There is no bell in his hand. Zo, who has their back to the board, laughs and calls him a cheat. Dian has brought the small sorting scoop outside from the Tiny Spring Tray. On a board are two counters, a mat, a cup and a strip. Zo wants a round in which they can play by listening. Abel wants a finish with a good sound."
    "Play the round, change who listens halfway through, and make a finish with the scoop."
    {"cup-end" #("counters-in-cup"
                 "The counters stay in the cup, and the scoop rests on the board.")
     "line-end" #("counters-on-strip"
                  "The counters stay on the strip, and Dian holds the scoop.")}
    #(
      (Beat "joke" "hear-joke" zo.id
        "‘I thought that was a real bell,’ Zo says, still facing away from the board. Abel gives another clear ‘clink’ and then a very bad little ‘clunk’. Zo laughs. ‘Keep the bad one. I can tell it's you.’ They want to listen for the first half of one round, without looking, and then change jobs with you."
        "Zo chose to listen first."
        :pattern "ask ?thing about the bell")

      (Beat "sound-demo" "sound-demo" abel.id
        "Abel taps the board once with a finger, then makes his bell sound again. The tap is short; his voice lasts longer. ‘There. Two sounds, two jobs,’ he says. He wants the round to end with a good clatter in the cup. Zo asks him not to give away a counter's place by pointing. Abel puts both hands at his sides."
        "Abel showed Zo the difference between his voice and a tap."
        :after #("joke") :pattern "invite ?thing to show the sounds")

      (Beat "mixed-taps" "mixed-taps" dian.id
        "Dian taps beside each counter, trying to make two separate sounds. Her second finger comes down too soon. The taps run together as one sharp click. ‘Oh,’ she says. ‘I meant you to hear two.’ Zo holds up one finger and waits for a question. Abel starts to speak, then closes his mouth and lets Dian ask it."
        "Dian's taps ran together."
        :after #("sound-demo") :pattern "test the taps with ?thing")

      (Beat "guess-sound" "guess-sound" zo.id
        "Dian asks how many taps Zo heard. ‘One,’ they say, quite sure. Dian takes that to mean the blue counter should go into the cup and slides it there. It makes a small click against the bottom. Zo turns their head at the new sound but keeps facing away. ‘Was that part of it?’ they ask. Dian looks at Abel."
        "Zo heard one sound; Dian moved the blue counter into the cup."
        :after #("mixed-taps") :reveal #(#(blue cup))
        :pattern "answer the taps with ?thing")

      (Beat "lend-scoop" "lend-scoop" dian.id
        "‘I made the taps too close,’ Dian says. ‘That was my mistake, not yours, Zo.’ She offers you the actual wooden scoop she brought from the sorting tray. Its round edge fits under a counter. ‘Will you put the blue one back on the mat? I'm lending you the scoop for this round.’ You take it by its firm handle."
        "Dian lent the scoop to the visitor."
        :after #("guess-sound") :reveal #(#(scoop.id "pack"))
        :pattern "ask ?thing to lend the scoop")

      (Beat "correct-mix" "correct-mix" abel.id
        "Abel describes the cup's place at the near side of the board. You slide the scoop under the blue counter, lift it out and set it back on the mat beside the red one. Wood gives a soft scrape against the cup. ‘Now try two taps with a space between,’ Abel says. Dian does, and Zo hears both."
        "The visitor returned the blue counter to the mat."
        :after #("lend-scoop") :carry #(scoop.id)
        :reveal #(#(blue mat))
        :pattern "correct the mix with ?thing")

      (Beat "switch-roles" "switch-roles" zo.id
        "‘Halfway,’ Zo says. They turn toward the board at last, and you turn away from it. Zo can see both counters on the mat; you still have the scoop. ‘I'll call now. You get the listening job.’ Their voice is warm, but they mean every word. Abel has to put a hand over his mouth to keep another bell from coming out."
        "Zo became the caller and the visitor became the listener."
        :after #("correct-mix") :pattern "change places in the round with ?thing")

      (Beat "first-call" "first-call" zo.id
        "Zo taps once near the mat. ‘The red counter is nearer your left hand. Feel the little notch at its edge before you lift it.’ You find the notch with a fingertip while the scoop stays in your other hand. Zo waits until you say you have it. ‘Good. I won't say which finish to use yet. Abel has an idea too.’"
        "Zo gave the first spoken clue."
        :after #("switch-roles") :carry #(scoop.id)
        :pattern "hear the first clue from ?thing")

      (Beat "finish-talk" "finish-talk" zo.id
        "‘A line on the strip,’ Zo suggests. ‘Then I can see both counters when we turn around.’ Abel likes the cup: ‘Two little clicks and a proper clatter at the end.’ Dian says there is room for either. Zo asks you to choose, because you will be moving the counters by their spoken directions. Both counters are still on the mat."
        "Zo proposed a line; Abel proposed the cup."
        :after #("first-call") :pattern "discuss the finish with ?thing")

      (Beat "choose-cup" "choose-cup" zo.id
        "You choose Abel's cup. Zo gives the side of it a gentle tap so you can hear where it is. ‘One counter at a time,’ they say, ‘and I'll tell you when the scoop is over the opening.’ Abel grins at the sound he hopes to hear. No counter moves yet; your hand is still beside the mat."
        "The visitor chose the cup without moving a counter."
        :after #("finish-talk") :group "spring-game-finish"
        :pattern "choose the cup with ?thing")

      (Beat "cup-red" "cup-red" zo.id
        "Zo guides your hand to the nicked red counter. You slide the scoop beneath it and lift. ‘A little to your right,’ they say. ‘Now over the cup.’ You tip the scoop. The counter drops with a clear click, and Zo tells you it is inside. Abel makes an almost silent ‘ding’ in approval. The blue counter remains on the mat."
        "The visitor moved the red counter into the cup."
        :after #("choose-cup") :carry #(scoop.id)
        :reveal #(#(red cup))
        :pattern "send the red counter to the cup with ?thing")

      (Beat "cup-blue" "cup-blue" zo.id
        "The blue counter has a smooth edge. Zo taps beside it and waits while you find it, then calls the way back to the cup. This time you tip the scoop more slowly. The second counter lands against the first with a bright double click. ‘That's the sound I wanted,’ Abel says. Zo laughs. ‘You nearly rang along with it.’"
        "The visitor moved the blue counter into the cup."
        :after #("cup-red") :carry #(scoop.id)
        :reveal #(#(blue cup))
        :pattern "send the blue counter to the cup with ?thing")

      (Beat "cup-end" "cup-end" dian.id
        "Dian taps the open part of the board and guides you to rest the scoop there. You turn around. Both counters are in the cup, and the little brown scoop lies beside it. Abel gives the cup one gentle tap, then catches himself before adding a bell. ‘No, that was a good enough ending,’ he says. Zo gives him a look."
        "The scoop rests on the board beside the cup."
        :after #("cup-blue") :carry #(scoop.id)
        :reveal #(#(scoop.id board))
        :pattern "finish the cup round with ?thing")

      (Beat "choose-line" "choose-line" zo.id
        "You choose Zo's strip. They tap its near end and then its far end, leaving a space between the sounds. ‘The nicked one first, near me. The smooth one next to it,’ they say. Abel listens to the two taps and admits that a line can have a good sound too. The counters have not moved from the mat."
        "The visitor chose the strip without moving a counter."
        :after #("finish-talk") :group "spring-game-finish"
        :pattern "choose the line with ?thing")

      (Beat "line-red" "line-red" zo.id
        "You find the nicked counter and slide the scoop underneath. Zo calls you toward the first tap, then says, ‘Stop. Lower it there.’ The red counter settles on the near end of the strip with a soft wooden knock. Zo does not move it for you. ‘There's room for the other one beside it,’ they say. The blue counter is still on the mat."
        "The visitor moved the red counter onto the strip."
        :after #("choose-line") :carry #(scoop.id)
        :reveal #(#(red strip))
        :pattern "send the red counter to the strip with ?thing")

      (Beat "line-blue" "line-blue" zo.id
        "Zo taps the open part of the strip. You lift the smooth blue counter on the scoop and follow their voice. ‘A little farther. Now down.’ The counter settles beside the red one without covering it. Zo draws in a pleased breath. Abel taps the board twice, slowly this time. The taps stay separate, and Zo answers each with a quiet ‘clink’."
        "The visitor moved the blue counter onto the strip."
        :after #("line-red") :carry #(scoop.id)
        :reveal #(#(blue strip))
        :pattern "send the blue counter to the strip with ?thing")

      (Beat "line-end" "line-end" dian.id
        "Dian offers her hand, and you return the scoop to her. You turn toward the board and see the red and blue counters side by side on the strip. Zo puts a finger beside the little notch, pleased that you found it by touch. ‘My turn to make the bell now,’ they say. Abel lowers his head for the first note."
        "Dian holds the scoop; both counters remain on the strip."
        :after #("line-blue") :carry #(scoop.id)
        :reveal #(#(scoop.id dian.id))
        :pattern "finish the line round with ?thing")

      (Beat "edge-talk" "edge-talk" abel.id
        "Abel holds his thumb and finger in an oval. ‘The scoop has a round edge. That's useful when you're trying to get under a small piece without a sharp point catching it.’ He works at the watchmaker and knows the sorting place inside. ‘Here we're using counters for a game,’ he adds. ‘They're much easier to hear than a tiny spring.’"
        "Abel described the scoop's round edge."
        :after #("sound-demo") :pattern "ask ?thing about the round edge")

      (Beat "shelf-talk" "shelf-talk" dian.id
        "Dian says the scoop's place is at the Tiny Spring Tray, on a high shelf inside the watchmaker. She brought it outside before the game began. ‘It's light, but it has a good grip,’ she says. ‘I thought we could use it to move these counters without anyone having to see every step.’ She smiles at Zo's listening idea."
        "Dian described where the scoop is kept."
        :after #("joke") :pattern "ask ?thing about the high shelf")

      (Beat "joke-talk" "joke-talk" zo.id
        "Zo remembers the first bell sound and laughs again. ‘I was ready to say someone was at the door. Then Abel did it a second time and I heard his breath.’ They try a very low ‘clunk’ of their own. Abel answers with a high ‘clink’. ‘That one doesn't count as a counter sound,’ Zo tells him. ‘It's just you being funny.’"
        "Zo described how they recognized Abel's joke."
        :after #("joke") :pattern "ask ?thing how the joke sounded")

      (Beat "tap-talk" "tap-talk" abel.id
        "‘Earlier, I nearly answered for Zo when those taps ran together,’ Abel says. ‘I'm glad I stopped. One sound was what they actually heard.’ He taps the air with two fingers, leaving a long space between them. ‘Dian meant two. It took another try for the sounds to match what she meant.’ He gives Zo an open hand for a high five."
        "Abel recalled the two taps and Zo's answer."
        :after #("correct-mix") :pattern "ask ?thing about the mixed taps")
    )
    :rooms [street.id]
    :cast {dian.id street.id zo.id street.id abel.id street.id}
    :props {scoop.id dian.id
            board street.id mat board cup board strip board red mat blue mat}
    :local {
      board (Entity "feature" "the game board" #("board")
              "A small board set on the public path for the round.")
      mat (Entity "feature" "the game mat" #("mat")
            "A small mat on the board.")
      cup (Entity "feature" "the game cup" #("cup")
            "A cup with a hard bottom, on the board.")
      strip (Entity "feature" "the game strip" #("strip")
              "A narrow strip on the board, long enough for two counters.")
      red (Entity "feature" "the red counter" #("red counter")
            "A red counter with a little notch at its edge.")
      blue (Entity "feature" "the blue counter" #("blue counter")
             "A blue counter with a smooth edge.")}
    :fixtures [scoop.id board mat cup strip red blue]
    :open-holders {board "on" mat "on" cup "in" strip "on"}
    :aliases {dian.id #("dian") zo.id #("zo") abel.id #("abel")
              scoop.id #("scoop" "sorting scoop")}
    :answers {"where is the scoop" scoop-place
              "where is the red counter" red-place
              "where is the blue counter" blue-place
              "who is listening" listener-state
              "what happened to the taps" mistake-state
              "what finish was chosen" finish-state}
    :village v))

(setv common
  #("ask zo about the bell"
    "where is the scoop"
    "invite abel to show the sounds"
    "where is the scoop"
    "test the taps with dian"
    "where is the scoop"
    "answer the taps with zo"
    "where is the scoop"
    "ask dian to lend the scoop"
    "where is the scoop"
    "correct the mix with abel"
    "where is the scoop"
    "change places in the round with zo"
    "where is the scoop"
    "hear the first clue from zo"
    "where is the scoop"
    "discuss the finish with zo"
    "where is the scoop"))

(setv cup-route
  #("choose the cup with zo"
    "where is the scoop"
    "send the red counter to the cup with zo"
    "where is the scoop"
    "send the blue counter to the cup with zo"
    "where is the scoop"
    "finish the cup round with dian"))

(setv line-route
  #("choose the line with zo"
    "where is the scoop"
    "send the red counter to the strip with zo"
    "where is the scoop"
    "send the blue counter to the strip with zo"
    "where is the scoop"
    "finish the line round with dian"))

(setv walkthroughs
  {"cup-end" (+ common cup-route)
   "line-end" (+ common line-route)})

(setv optional-walkthroughs
  {"cup-end"
   (+ common
      #("ask abel about the round edge"
        "where is the scoop"
        "ask dian about the high shelf"
        "where is the scoop"
        "ask zo how the joke sounded"
        "where is the scoop"
        "ask abel about the mixed taps"
        "where is the scoop")
      cup-route)
   "line-end"
   (+ common
      #("ask zo how the joke sounded"
        "where is the scoop"
        "ask dian about the high shelf"
        "where is the scoop"
        "ask abel about the round edge"
        "where is the scoop"
        "ask abel about the mixed taps"
        "where is the scoop")
      line-route)})
