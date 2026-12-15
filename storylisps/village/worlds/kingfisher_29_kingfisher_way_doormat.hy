"An unexpected boot on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-29-kingfisher-way-doormat")
      home (v.fact "kingfisher-29-kingfisher-way")
      road (v.fact "kingfisher-way")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      sue (v.fact "sue-hale"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get mat.fields "portable") False)
             (not (mat.allowed? "shift" niall.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")))
(assert (and (in zora.id (niall.targets "neighbor"))
             (in sue.id (niall.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-29-kingfisher-way-doormat"
                     "kingfisher-29-kingfisher-way"
                     "kingfisher-way"
                     "niall-price"
                     "zora-fay"
                     "sue-hale")
      patch "boot-joke-patch"
      board "boot-joke-board"
      tray "boot-joke-tray"
      first-card "boot-joke-first-card"
      clue "boot-joke-name-slip"
      mark "boot-joke-boot-mark"
      return-card "boot-joke-return-card")

(defn clue-place [w]
  (at-item w clue))

(defn first-card-place [w]
  (at-item w first-card))

(defn return-card-place [w]
  (at-item w return-card))

(defn mark-state [w]
  (if (in "boot-print" w.story)
    "Niall's blue boot print is on the patch of pavement. It is a print, not a mark on his doormat."
    "Niall has blue chalk on his boot, but he has not made a print on the patch."))

(defn intended-person [w]
  (if (in "open-slip" w.story)
    "The slip named Sue. Zora had meant the first card for her, not for Niall."
    "The name inside the card has not been seen yet."))

(defn return-plan [w]
  (cond
    (in "board-end" w.story)
      "Niall's card is on the board. Its words sent Zora round to find him making a bow."
    (in "tray-end" w.story)
      "Niall's folded card is on the tray. Zora has found her new title inside."
    (in "board-writing" w.story)
      "The board card says turn round. Zora has not yet been called back to read it."
    (in "tray-fold" w.story)
      "The folded card is on the tray. Its title is inside; Zora has not yet been called back."
    (in "board-place" w.story)
      "The blank return card is on the board. Niall wants to write a direction on it."
    (in "tray-place" w.story)
      "The return card is on the tray. Niall wants to fold a title inside it."
    (in "choose-board" w.story)
      "The board plan is chosen. The return card has not yet been moved there."
    (in "choose-tray" w.story)
      "The tray plan is chosen. The return card has not yet been moved there."
    (in "invite-game" w.story)
      "Niall has offered a direction on the board or a folded title on the tray. Neither has been chosen."
    True
      "Niall has not yet offered a return trick."))

(setv story-type
  (connected-story
    "Niall's Unexpected Boot"
    road.id
    "A blue boot comes down with a soft crackle on Kingfisher Way. Niall lifts his foot from a blue card, and Zora makes a small, surprised sound. Sue stops beside them. The card says WIPE HERE. It is on a clear patch of pavement, not on the doormat at Niall's home. A board and a shallow tray stand nearby."
    "Find out who the card was for, then help Niall make a return trick for Zora."
    {"board-end" #("turn-round" "The return card stays on the board as Zora turns back to look at it again.")
     "tray-end" #("new-title" "The folded return card stays on the tray, with its new title inside.")}

    #((Beat "notice-boot" "notice-boot" niall.id
       "Niall looks down at his boot, then at Zora. ‘I thought that was for me. It was outside my home, and it said wipe.’ Blue chalk has caught in the lines on the bottom of his boot. Sue presses her teeth to her lip, then laughs. Zora's face has gone pink. ‘Oh,’ she says. ‘I didn't think you'd be first.’"
       "Niall stepped on the card before its intended reader arrived."
       :pattern "greet ?thing about the blue boot")

      (Beat "boot-print" "boot-print" niall.id
       "You point to a clear bit of the patch. Niall presses his boot down once and lifts it. A blue print remains, with a broken line where the bottom of the boot bends. ‘Well, that's mine,’ he says. Sue crouches to look, keeping her own shoes clear. The first card is still on the pavement; no one has opened it."
       "Niall made a blue print on the pavement."
       :after #("notice-boot")
       :reveal #(#(mark patch))
       :pattern "make a print with ?thing")

      (Beat "open-slip" "open-slip" zora.id
       "Zora agrees to let you open the card. You lift it onto the board and turn back a fold. A small slip falls out beside it. SUE is written on the slip. ‘There,’ says Zora. ‘You can see who I meant.’ Sue leans close, and Niall reads it over her shoulder. Zora asks for the slip back when you have looked."
       "The name slip is briefly visible on the board."
       :after #("boot-print")
       :reveal #(#(first-card board) #(clue board))
       :pattern "open the blue card with ?thing")

      (Beat "tuck-slip" "tuck-slip" zora.id
       "You pass the slip to Zora. She folds it into the blue card and holds both in her hand. The board is clear again. ‘I don't want the name to blow away,’ she says. Sue remembers the letters she saw, but the slip itself is no longer lying open for anyone to inspect."
       "Zora holds the closed card and the name slip."
       :after #("open-slip")
       :reveal #(#(clue zora.id) #(first-card zora.id))
       :pattern "return the slip to ?thing")

      (Beat "own-mistake" "own-mistake" zora.id
       "‘I meant Sue to find the card and get blue chalk on the bottom of her shoe,’ Zora says. ‘I thought she'd see me standing here and know it was a game. I put it too close to Niall's way home.’ Niall looks at his boot. ‘I saw the words, not you.’ Sue grins. ‘I might have wiped my shoe too.’"
       "Zora admitted that Niall was not the intended reader."
       :after #("tuck-slip")
       :pattern "hear the mistake from ?thing")

      (Beat "invite-game" "invite-game" niall.id
       "Niall rubs his chin. ‘May we make one for you, Zora? You can turn away until it's ready.’ She agrees, and faces the other way. Niall brings out a blank card and lays it on the patch. ‘A direction on the board, or a folded title on the tray,’ he says. ‘You choose. I'll help make it.’"
       "Niall offered two ideas for a trick in return, and Zora agreed to the game."
       :after #("own-mistake")
       :reveal #(#(return-card patch))
       :pattern "plan a return with ?thing")

      (Beat "choose-board" "choose-board" niall.id
       "You choose Niall's direction on the board. He smiles. ‘We'll write TURN ROUND. When she reads it, I'll be behind her and give a very deep bow.’ Sue presses her lips together to keep from calling out. The blank card is still on the patch; choosing the plan has not moved it."
       "The board plan is chosen, with the card still on the patch."
       :after #("invite-game") :group "return-choice"
       :pattern "choose the direction with ?thing")

      (Beat "board-place" "board-place" niall.id
       "You lift the blank card from the patch and set it on the board. Niall holds the board steady at its edge while you get the card straight. The pale card is easy to see against the dark surface. ‘Good,’ he says. ‘Now she can read it without having to pick it up.’"
       "The return card moved from the patch to the board."
       :after #("choose-board")
       :reveal #(#(return-card board))
       :pattern "set the card on the board with ?thing")

      (Beat "board-writing" "board-writing" niall.id
       "Niall lends you a piece of blue chalk. You write TURN ROUND in large letters on the card, and he gives the letters room by shifting the chalk aside. Sue tries reading them from Zora's place. ‘Clear as day,’ she says. Niall steps behind Zora, ready to bow. The card remains on the board."
       "The board card now carries Niall's direction."
       :after #("board-place")
       :pattern "write the direction with ?thing")

      (Beat "board-end" "board-end" niall.id
       "At your signal, Zora turns to the board and reads. ‘Turn round?’ She does, and finds Niall making a bow so low that his blue boot sticks out behind him. Sue laughs first. Zora gives a bow just as low. ‘That was better than my card,’ she says. Niall straightens, and the card stays where she can read it."
       "Zora followed the direction and found Niall's bow."
       :after #("board-writing")
       :pattern "call zora back with ?thing")

      (Beat "choose-tray" "choose-tray" niall.id
       "You choose the folded title on the tray. ‘We'll make her the Mat Inspector,’ Niall says. ‘She can open it and give my boot a very careful inspection.’ Sue tries the title aloud in an important voice, then covers her mouth. The blank card remains on the patch until someone moves it."
       "The tray plan is chosen, with the card still on the patch."
       :after #("invite-game") :group "return-choice"
       :pattern "choose the title with ?thing")

      (Beat "tray-place" "tray-place" niall.id
       "You lift the blank card from the patch and place it in the shallow tray. Niall turns the tray so the card faces the way Zora will come. Sue steadies one corner with a fingertip. ‘She'll have to open this one,’ Niall says. There is room in the tray for the card to stand when folded."
       "The return card moved from the patch to the tray."
       :after #("choose-tray")
       :reveal #(#(return-card tray))
       :pattern "set the card in the tray with ?thing")

      (Beat "tray-fold" "tray-fold" niall.id
       "You fold the card into a small tent. Niall writes MAT INSPECTOR inside, then sets it upright in the tray with the words hidden. Sue reads the title before he closes it. ‘I'll stand by for the result,’ she says. Zora is still facing away, and the folded card remains in the tray."
       "The tray holds a folded card with the title inside."
       :after #("tray-place")
       :pattern "fold the title with ?thing")

      (Beat "tray-end" "tray-end" niall.id
       "At your signal, Zora turns back. She opens the card in the tray and reads her title aloud. Niall presents his blue boot for inspection. She bends close, squints, and says, ‘A very good print. But I seem to have found the wrong foot.’ Sue gives a little clap. Zora leaves the folded card in the tray."
       "Zora found her title and checked Niall's boot."
       :after #("tray-fold")
       :pattern "present the title with ?thing")

      (Beat "mat-memory" "mat-memory" niall.id
       "Niall explains why the blue card caught his eye. ‘My doormat is blue too, though it's oval and made of coir. It has a gray edge and no writing.’ He holds his hands apart to show its size. ‘I know it belongs at home. I didn't think this card was the mat; I only read the invitation.’"
       "Niall described his plain coir doormat from memory."
       :after #("notice-boot")
       :pattern "ask ?thing about his doormat")

      (Beat "sue-print" "sue-print" sue.id
       "Sue studies the blue print and points to its broken line. ‘That bit is where his boot bends. Mine would have a different mark.’ She sounds almost disappointed. ‘I'd have liked to see it, but I wouldn't have liked a mark on the doormat at his door. The pavement was a better place for a game.’"
       "Sue noticed the shape of Niall's print."
       :after #("boot-print")
       :pattern "compare the print with ?thing")

      (Beat "niall-first" "niall-first" niall.id
       "‘I was looking at the words when I came along,’ Niall says. ‘I heard Zora make a sound only after my boot came down.’ He taps his other boot against the pavement. ‘I could have looked up first. Still, I don't mind blue on the bottom of my boot. It's made the walk home rather more interesting.’"
       "Niall recalled what he noticed before and after stepping."
       :after #("boot-print")
       :pattern "ask ?thing what he noticed")

      (Beat "sue-name" "sue-name" sue.id
       "Sue remembers seeing her name on the little slip when the card was open. ‘Zora knows I like a joke,’ she says. ‘I also like knowing when it's over.’ She gives Zora an easy smile. ‘Next time, stand where I can see your face. Then I might know to look for a surprise.’"
       "Sue explained what she saw and what she would like next time."
       :after #("tuck-slip")
       :pattern "ask ?thing about the name")

      (Beat "zora-idea" "zora-idea" zora.id
       "‘The chalk was my idea,’ Zora says. ‘I wanted Sue to leave a blue print and then find her name. I didn't want to mark Niall's own mat.’ She laughs at herself. ‘I looked away for a moment, and he got to the card first. I should have thought about who else might read it.’"
       "Zora explained the intended chalk trick."
       :after #("own-mistake")
       :pattern "ask ?thing about her idea")

      (Beat "zora-game" "zora-game" zora.id
       "Zora keeps her face turned away. ‘I can hear you all, you know,’ she says. ‘I agreed to a surprise, not to being sent all the way down the street.’ Niall tells her she will not have to go far. ‘Good. I want to see what you've made, even if Sue is trying not to laugh.’"
       "Zora agreed to a nearby surprise and is waiting for it."
       :after #("invite-game")
       :pattern "listen to ?thing waiting")

      (Beat "sue-help" "sue-help" sue.id
       "Sue offers to keep an eye on the card while you and Niall work. ‘I can see Zora from here,’ she whispers. ‘She isn't looking.’ She folds her hands behind her back. ‘Don't tell me to keep a straight face, though. I can help with a card much better than I can help with that.’"
       "Sue offered to watch while the return trick is made."
       :after #("invite-game")
       :pattern "ask ?thing to help quietly"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {niall.id road.id zora.id road.id sue.id road.id}
    :props {mat.id home.id
            patch road.id
            board road.id
            tray road.id
            first-card patch
            clue None
            mark None
            return-card None}
    :local {patch (Entity "feature" "the pavement patch" #("patch")
                    "A clear patch of pavement beside the public way.")
            board (Entity "feature" "the dark board" #("board")
                    "A dark board beside the patch, with a flat surface.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the board.")
            first-card (Entity "feature" "the blue card" #("blue card")
                         "A blue card with WIPE HERE written on its face.")
            clue (Entity "feature" "the name slip" #("slip" "clue")
                   "The little slip says SUE.")
            mark (Entity "feature" "the blue boot print" #("print" "boot print")
                   "A blue print with a broken line where the bottom of the boot bends.")
            return-card (Entity "feature" "the return card" #("return card")
                          "Niall's card for the return game.")}
    :fixtures [mat.id patch board tray first-card clue mark return-card]
    :open-holders {patch "on" board "on" tray "in"}
    :aliases {niall.id #("niall") zora.id #("zora") sue.id #("sue")
              mat.id #("doormat")}
    :answers {"where is the clue" clue-place
              "where is the blue card" first-card-place
              "where is the return card" return-card-place
              "what happened to the boot" mark-state
              "who was the card for" intended-person
              "what is the return plan" return-plan}
    :village v))

(setv common
  #("greet niall about the blue boot"
    "what happened to the boot"
    "make a print with niall"
    "what happened to the boot"
    "where is the clue"
    "open the blue card with zora"
    "where is the clue"
    "examine clue"
    "who was the card for"
    "return the slip to zora"
    "where is the clue"
    "hear the mistake from zora"
    "where is the return card"
    "plan a return with niall"
    "where is the return card"))

(setv board-route
  #("what is the return plan"
    "choose the direction with niall"
    "where is the return card"
    "what is the return plan"
    "set the card on the board with niall"
    "where is the return card"
    "write the direction with niall"
    "what is the return plan"
    "call zora back with niall"))

(setv tray-route
  #("what is the return plan"
    "choose the title with niall"
    "where is the return card"
    "what is the return plan"
    "set the card in the tray with niall"
    "where is the return card"
    "fold the title with niall"
    "what is the return plan"
    "present the title with niall"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask niall about his doormat"
        "compare the print with sue"
        "ask niall what he noticed"
        "ask sue about the name"
        "ask zora about her idea"
        "listen to zora waiting"
        "ask sue to help quietly")
      board-route)})
