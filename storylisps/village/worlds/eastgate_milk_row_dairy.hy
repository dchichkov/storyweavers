"Mel's paper hat gives a walking bottle two possible endings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      dairy (v.fact "milk-row-dairy")
      street (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      crate (v.fact "milk-row-dairy-bottle-crate")
      board "hat-story-board"
      patch "hat-story-patch"
      hat "hat-story-paper-hat")

(assert (= (get dairy.fields "access") "public"))
(assert (dairy.allowed? "manage" lia.id))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (in lia.id (mel.targets "parent"))))
(assert (and (= (dairy.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get crate.fields "setting") "inside")
             (= (crate.one "building") dairy.id)))

(setv entry-room street.id
      anchor-facts #("milk-row-dairy" "milk-row" "lia-kent" "mel-kent"
                     "milk-row-dairy-bottle-crate"))

(defn hat-place [w]
  (at-item w hat))

(defn hat-fall [w]
  (cond
    (in "rescue-hat" w.story)
      "Mel knocked the hat off the board. You set it back before the story continued."
    (in "bump-board" w.story)
      "Mel knocked the hat off the board. It landed on the clear patch."
    True
      "Mel hasn't knocked the hat off the board."))

(defn story-ending [w]
  (cond
    (in "cow-voice" w.story)
      "Mel gave the cow a voice: the cow asks the milk to return her hat."
    (in "milk-voice" w.story)
      "Lia gave the milk a voice: the milk offers the cow a job as its driver."
    (in "hand-cow" w.story)
      "Mel has the hat for the cow's ending, but hasn't given the cow its last line."
    (in "hand-milk" w.story)
      "Lia has the hat for the milk's ending, but hasn't given the milk its last line."
    (in "choose-cow" w.story)
      "You chose the cow's ending. The hat hasn't changed hands for it yet."
    (in "choose-milk" w.story)
      "You chose the milk's ending. The hat hasn't changed hands for it yet."
    (in "test-ending" w.story)
      "The cow and the milk both want the hat. You can choose whose ending to try."
    True
      "The story hasn't reached its choice of endings."))

(defn lia-mistake [w]
  (if (in "notice-fall" w.story)
    "Lia first thought the paper hat had blown away. Mel showed her it had fallen beside the board."
    "Lia hasn't mistaken the fallen hat for something blown away."))

(defn story-progress [w]
  (cond
    (in "continue-story" w.story)
      "The milk has borrowed the cow's boots and reached the dairy window. The cow wants her hat back."
    (in "begin-story" w.story)
      "Mel has begun a story about a cow, a bottle of milk and a hat."
    True
      "Mel is waiting to begin a story."))

(setv story-type
  (connected-story
    "Mel and the Milk in Boots"
    street.id
    "‘The milk has run off in the cow's boots!’ Mel calls. Outside Milk Row Dairy, they have drawn a cow on a little board and set a paper hat beside it. Lia is trying not to laugh. The dairy's wide window catches the light behind them, and the board stands on the public street. Mel wants a listener to help finish the story."
    "Listen to Mel's story and help decide who gets the paper hat."
    {"cow-end" #("cow-gets-hat" "Mel keeps the paper hat for the cow's ending.")
     "milk-end" #("milk-gets-hat" "Lia keeps the paper hat for the milk's ending.")}
    #(
      (Beat "begin-story" "begin-story" mel.id
        "Mel points at the cow. ‘Once a cow made a bottle of milk and put it by the door. The milk said, I am tired of standing still.’ They give the bottle a very small, cross voice. ‘I want a walk, and I want a hat.’ Lia folds her arms. ‘Does the milk have feet?’ Mel says, ‘That is exactly what the cow asked.’"
        "Mel began the story of a cow and a bottle of milk that wanted to move."
        :pattern "listen to ?thing begin")

      (Beat "answer-cow" "answer-cow" lia.id
        "Lia studies the cow on the board. ‘I think she has four very good boots,’ she says. Mel makes the cow lift each foot in turn, though the cow is only a drawing. ‘One, two, three, four. All mine,’ they say in a deep voice. Lia says that a bottle with no feet might find four boots a little much. Mel's quiet laugh gives away the cow."
        "Lia thought about how a bottle could use four boots."
        :after #("begin-story") :pattern "answer ?thing about the cow")

      (Beat "bump-board" "bump-board" mel.id
        "You tap the board where Mel points, to give the cow a great loud step. Mel joins in with both hands. The board jumps; the paper hat slides off and lands on the clear patch at your feet. Mel blinks. ‘That was a bigger cow than I meant.’ The little hat lies open side up, with one corner bent against the paving."
        "Mel's tap knocked the paper hat onto the patch."
        :after #("answer-cow") :reveal #(#(hat patch))
        :pattern "tap the board with ?thing")

      (Beat "notice-fall" "notice-fall" lia.id
        "Lia turns toward the street. ‘Oh no, the hat has blown away!’ Mel points down beside the board. Lia looks where they point and finds the paper corner against the paving. ‘I saw it leave the board and thought the wind had it,’ she says. ‘The cow will be pleased it didn't get far.’ Mel asks you to help before the story goes on."
        "Lia thought the hat had blown away, then saw it on the patch."
        :after #("bump-board") :pattern "show ?thing the fallen hat")

      (Beat "rescue-hat" "rescue-hat" mel.id
        "You lift the paper hat by its bent corner and set it back on the board. Mel presses the corner flat with one finger. ‘Now the cow can see it again,’ they say, and move their hand away. The hat rests beside the drawing, not on the cow's head. Lia gives the board a gentle tap; this time nothing falls."
        "You returned the paper hat to the board."
        :after #("notice-fall") :reveal #(#(hat board))
        :pattern "set the hat on the board with ?thing")

      (Beat "continue-story" "continue-story" mel.id
        "‘The milk borrowed the cow's boots,’ Mel says. ‘It put two on the bottom of the bottle and carried the other two, just in case.’ Lia makes a slow clump with her feet. Mel continues: ‘The milk walked all the way to the dairy window. Then the cow came running after it. Give me my hat, she said. I can't go out looking like a cow!’"
        "The milk reached the dairy window in the cow's boots."
        :after #("rescue-hat") :pattern "hear ?thing continue the story")

      (Beat "test-ending" "test-ending" lia.id
        "Lia tries the milk's tiny voice. ‘But I look more like a cow than you do!’ Mel laughs so hard they nearly lose their own voice. Lia points to the hat beside the drawing. ‘Someone has to get it. You could hand it to Mel for the cow, or to me for the milk. Let's hear what happens with the person you choose.’ Neither reaches for it yet."
        "Lia offered the visitor two endings, without moving the hat."
        :after #("continue-story") :pattern "test the ending with ?thing")

      (Beat "choose-cow" "choose-cow" mel.id
        "You choose an ending for the cow. Mel puts on the deep cow voice again. ‘At last, someone who understands hats.’ Lia, as the milk, takes a quick breath and asks whether the cow understands walking. Mel says the cow understands it very well and has been doing it for a long time. The paper hat is still on the board, waiting for your hand."
        "You chose the cow's ending; the hat remains on the board."
        :after #("test-ending") :group "hat-ending"
        :pattern "choose the cow with ?thing")

      (Beat "hand-cow" "hand-cow" mel.id
        "You pick up the paper hat from the board and hand it to Mel. They accept it for the cow, holding it carefully by the flat corner. ‘A fine fit,’ says the cow, though Mel hasn't put it on the drawing. Lia makes the milk give a long sigh of disappointment. Mel asks you to wait for the cow's answer before feeling too sorry for it."
        "You handed the paper hat to Mel for the cow."
        :after #("choose-cow") :reveal #(#(hat mel.id))
        :pattern "offer the hat to ?thing")

      (Beat "cow-voice" "cow-voice" mel.id
        "Mel holds the hat and speaks for the cow. ‘Thank you. Now, milk, you may keep the boots until you get home. But please bring them back before I need to go out.’ Lia makes the milk ask which way home is. Mel points to the cow. ‘That's the trouble with walking off before asking for directions,’ says the cow, very pleased with herself."
        "Mel's cow asked the milk to return the borrowed boots."
        :after #("hand-cow") :pattern "give the cow a voice with ?thing")

      (Beat "cow-end" "cow-end" lia.id
        "Lia makes the milk clump back to the cow, counting the boots in its tiny voice. ‘One on me, one on me, two under my arms. Oh. I haven't got arms.’ Mel laughs so hard that the cow's next word comes out as a squeak. Lia gives a bow to the drawing. Mel keeps the paper hat; the cow has won it without losing her boots forever."
        "The cow's story ends with Mel holding the hat."
        :after #("cow-voice") :pattern "close the cow story with ?thing")

      (Beat "choose-milk" "choose-milk" mel.id
        "You choose an ending for the milk. Mel makes the cow give a loud ‘Oh?’ Lia answers in the milk's little voice, ‘Yes, really.’ Mel says the cow has never heard a voice so small make a decision so large. Lia holds out an empty hand, ready to play the milk. The paper hat remains on the board until you move it."
        "You chose the milk's ending; the hat remains on the board."
        :after #("test-ending") :group "hat-ending"
        :pattern "choose the milk with ?thing")

      (Beat "hand-milk" "hand-milk" lia.id
        "You pick up the paper hat from the board and hand it to Lia. She accepts it for the milk, holding the bent corner between finger and thumb. ‘It is a little big,’ she says in the tiny voice. Mel makes the cow ask whether a bottle even has a head. ‘I haven't decided,’ says the milk. ‘Please don't hurry me.’"
        "You handed the paper hat to Lia for the milk."
        :after #("choose-milk") :reveal #(#(hat lia.id))
        :pattern "pass the hat to ?thing")

      (Beat "milk-voice" "milk-voice" lia.id
        "Lia speaks for the milk. ‘Cow, would you like a job driving me? I have a hat now, and a person with a hat needs a driver.’ Mel makes the cow consider this. ‘Do I get my boots back?’ The milk says yes, provided the cow can carry a bottle without letting it spill. Mel moves the cow's voice close to the board: ‘I have had some practice.’"
        "Lia's milk offered the cow a job as its driver."
        :after #("hand-milk") :pattern "give the milk a voice with ?thing")

      (Beat "milk-end" "milk-end" mel.id
        "Mel gives the cow a proud, slow walk. Lia's milk calls, ‘Faster, please!’ The cow replies, ‘Then you'll have to stop wearing my boots and give them back.’ Lia tries to make a tiny clump and a tiny apology at the same time. Mel gives a bow to her as the milk, who has given the cow a job. Lia keeps the paper hat for the milk, and the two of them laugh."
        "The milk's story ends with Lia holding the hat."
        :after #("milk-voice") :pattern "close the milk story with ?thing")

      (Beat "cow-detail" "cow-detail" mel.id
        "Mel points to the four short marks under the cow. ‘Those are boots, not feet. The cow bought them because she wanted to make a noise when she walked.’ They make four careful taps on their own leg. ‘The milk heard her coming from a long way off. That's why it had time to think of borrowing them.’ Lia says that is a very useful sort of boot."
        "Mel explained why the cow wanted noisy boots."
        :after #("begin-story") :pattern "ask ?thing about the boots")

      (Beat "window-detail" "window-detail" lia.id
        "Lia looks toward the dairy's wide window. ‘Mel wanted the milk to see itself there,’ she says. ‘A bottle in four boots would be sure to stop for a look.’ She gives the milk a tiny, proud cough. ‘I asked whether it would know itself. Mel said it would know the boots first.’ She smiles at the drawing and lets Mel supply the next part."
        "Lia explained why Mel put a window in the story."
        :after #("begin-story") :pattern "ask ?thing about the window")

      (Beat "hat-detail" "hat-detail" mel.id
        "‘I made the hat from a bit of paper,’ Mel says. ‘I wanted a real thing for the cow to ask for, not only a mark on the board.’ They show you the fold with their hands, making a small triangle in the air. ‘It didn't need to be a good hat. It only needed to be a hat that two funny people might want.’"
        "Mel explained why the story uses a paper hat."
        :after #("bump-board") :pattern "ask ?thing about making the hat")

      (Beat "wind-detail" "wind-detail" lia.id
        "‘I was ready to run after that hat,’ Lia says. ‘Then Mel pointed at the ground, and there it was.’ She gives a quick laugh. ‘I had already made up the rest: the hat crossing the street, me running, the cow looking on. I should have looked where it landed first. It was a much shorter trip than the one in my head.’"
        "Lia described the trip she imagined for the falling hat."
        :after #("notice-fall") :pattern "ask ?thing about the wind")

      (Beat "milk-detail" "milk-detail" mel.id
        "Mel says the milk isn't trying to be mean to the cow. ‘It just wants a turn at going somewhere. It has spent all morning being stood on things.’ They try the milk's voice again: ‘A shelf, a counter, a table. Never any dancing!’ Lia suggests it go dancing with the cow, and Mel says the cow may need to get her boots back first."
        "Mel explained why the milk wants to walk."
        :after #("continue-story") :pattern "ask ?thing why the milk walks")

      (Beat "voice-detail" "voice-detail" lia.id
        "Lia says the cow's deep voice was Mel's idea, but the milk's tiny voice came from her. ‘I tried a loud one first. Mel said a bottle that size could never make a noise that loud.’ Mel says a small bottle might make a great deal of noise if it fell. ‘That,’ Lia answers, ‘is a different story, and I hope we don't hear it today.’"
        "Lia and Mel described how they found the story voices."
        :after #("test-ending") :pattern "ask ?thing about the voices")
    )
    :rooms [street.id dairy.id]
    :cast {lia.id street.id mel.id street.id}
    :props {board street.id patch street.id hat board}
    :local {board (Entity "feature" "the story board" #("board")
                    "A small board with a cow drawn on it.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the board.")
            hat (Entity "feature" "the paper hat" #("hat")
                  "A little folded paper hat with one bent corner.")}
    :fixtures [board patch hat]
    :open-holders {board "on" patch "on"}
    :aliases {lia.id #("lia") mel.id #("mel")}
    :answers {"where is the paper hat" hat-place
              "what happened to the hat" hat-fall
              "what is the ending" story-ending
              "what did lia mistake" lia-mistake
              "what has happened in the story" story-progress}
    :village v))

(setv common
  #("listen to mel begin"
    "answer lia about the cow"
    "tap the board with mel"
    "show lia the fallen hat"
    "set the hat on the board with mel"
    "hear mel continue the story"
    "test the ending with lia"))

(setv cow-route
  #("choose the cow with mel"
    "offer the hat to mel"
    "give the cow a voice with mel"
    "close the cow story with lia"))

(setv milk-route
  #("choose the milk with mel"
    "pass the hat to lia"
    "give the milk a voice with lia"
    "close the milk story with mel"))

(setv extra
  #("ask mel about the boots"
    "ask lia about the window"
    "ask mel about making the hat"
    "ask lia about the wind"
    "ask mel why the milk walks"
    "ask lia about the voices"))

(setv walkthroughs
  {"cow-end" (+ common cow-route)
   "milk-end" (+ common milk-route)})

(setv optional-walkthroughs
  {"cow-end" (+ common extra cow-route)
   "milk-end" (+ common extra milk-route)})
