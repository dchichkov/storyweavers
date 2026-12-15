"An outstretched stick changes a lesson on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "alda-daw-rain-hat")
      alda (v.fact "alda-daw")
      ivo (v.fact "ivo-daw")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      box "rain-lesson-box"
      board "rain-lesson-board"
      mat "rain-lesson-mat"
      stick "rain-lesson-stick")

(assert (and (= (hat.one "owner") alda.id)
             (hat.allowed? "shift" alda.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "size") "small")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in alda.id (ivo.targets "sibling"))
             (= (get alda.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")))
(assert (= (nell.attribute "voice") "quiet"))

(setv entry-room street.id
      anchor-facts #("alda-daw-rain-hat" "alda-daw" "ivo-daw"
                     "nell-reed" "dovecote-23-church-spinney"
                     "church-spinney"))

(defn hat-place [w]
  (if (= (.get w.positions board) box)
    "Alda's hat is under the board in the box. You can't see it yet."
    (at-item w hat.id)))

(defn first-try [w]
  (if (in "hear-ivo" w.story)
    "Ivo said he pushed at the board with a stick from too far away. The board fell over the hat."
    "Ivo has pushed at the board with a stick. It has fallen over the hat; you haven't asked him why."))

(defn lesson-state [w]
  (cond
    (in "hand-end" w.story)
      "Nell showed Ivo how to come near and wait for Alda. Alda is holding her hat."
    (in "mat-end" w.story)
      "Nell showed Ivo how to come near and wait for Alda. Alda put her hat on the mat."
    (in "near-try" w.story)
      "Nell asked Ivo to come near enough to see the edge, and to wait for Alda before the hat moves."
    (in "invite-nell" w.story)
      "Nell wants Ivo to look at what is in his way before he reaches."
    True "Nell has not yet been asked to teach."))

(defn alda-choice [w]
  (cond
    (in "choose-hand" w.story)
      "Alda pointed to her hand. She chose to hold the hat."
    (in "choose-mat" w.story)
      "Alda pointed to the mat. She chose to put the hat there."
    True "Alda has not yet chosen where to put her hat."))

(setv story-type
  (connected-story
    "The Board Over the Hat"
    street.id
    "Clack! A small board falls across a box on Church Spinney. Alda's tan rain hat has disappeared under it. Ivo stands a little way off with a stick; Alda gives a low, sharp ‘Oh!’ Nell, their quiet neighbour, kneels beside the box. The hat was brought outside from its hook at home for a little game."
    "Help Nell teach Ivo to see what is in his way, then let Alda choose what happens to her hat."
    {"mat-end" #("hat-on-mat" "Alda's hat rests on the mat, where she can see it.")
     "hand-end" #("hat-in-hand" "Alda holds her hat while Ivo puts the stick aside.")}
    #((Beat "hear-ivo" "hear-ivo" ivo.id
       "Ivo looks from the stick to the box. ‘I thought I could move the board from here,’ he says. He pushed its edge, but the far side tipped down over Alda's hat. ‘I couldn't see the other edge at all.’ Alda puts a hand on the box and says, ‘Hat.’ Ivo lets the end of the stick rest on the paving."
       "Ivo explained how his first try covered the hat."
       :pattern "ask ?thing about the clack")

      (Beat "invite-nell" "invite-nell" nell.id
       "Nell speaks so quietly that Ivo comes closer to hear. ‘Let me show you something. You reached from a long way off, and the board was between you and the hat.’ She points to the near edge without lifting it. ‘Can you tell which way that edge will go?’ Ivo looks instead of giving her a quick answer."
       "Nell offered to teach Ivo about the blocked view."
       :after #("hear-ivo")
       :pattern "invite ?thing to teach")

      (Beat "hear-alda" "hear-alda" alda.id
       "Alda pats the box again. ‘Mine,’ she says, then looks at Nell. Nell nods. ‘Your hat. We'll get the board out of your way, and you can decide what to do with it.’ Ivo draws his stick back from the box. Alda watches its end cross the paving and gives it room."
       "Alda identified the hat as hers."
       :after #("invite-nell")
       :pattern "ask ?thing about her hat")

      (Beat "clear-board" "clear-board" nell.id
       "At Nell's suggestion, you come beside the box and lift the board straight up by its near edge. You set it on the paving. The little tan hat is in the box, its gray trim against the side. ‘There,’ Nell says. ‘Now we can see both edges.’ Alda leans forward, but the hat stays where it is."
       "The visitor moved the board off the box."
       :after #("hear-alda")
       :reveal #(#(board street.id))
       :pattern "lift the board with ?thing")

      (Beat "near-try" "near-try" ivo.id
       "Nell asks Ivo to stand beside the box and show her where the hat's edge is. He points without touching it. ‘I can see it now,’ he says. ‘The stick only moved the board.’ Nell smiles. ‘And this is Alda's hat. We can ask her where she wants it before she moves it.’ Alda looks up at him."
       "Ivo tried again from nearby without moving the hat."
       :after #("clear-board")
       :pattern "practice the near view with ?thing")

      (Beat "choose-mat" "choose-mat" alda.id
       "You point out the small mat beside the box, then hold out your empty hand to show the other choice. Alda taps the mat. ‘There,’ she says. Nell asks, ‘On the mat?’ Alda taps it again. Ivo starts to reach into the box, then stops himself. The hat remains in the box while Alda gets ready."
       "Alda chose the mat; the hat has not moved."
       :after #("near-try") :group "hat-choice"
       :pattern "offer the mat to ?thing")

      (Beat "move-mat" "move-mat" alda.id
       "Alda reaches into the box and takes her hat by its round edge. The light nylon folds a little in her hand. She lowers it onto the mat, gray trim on top, and opens her fingers. Ivo watches from beside her. ‘You can see it all now,’ he says. Alda pats the mat beside the hat."
       "Alda moved her hat from the box onto the mat."
       :after #("choose-mat")
       :reveal #(#(hat.id mat))
       :pattern "watch the mat choice with ?thing")

      (Beat "mat-lesson" "mat-lesson" nell.id
       "Nell asks Ivo what made the second view better. ‘I came near, and the board was gone,’ he says. She points to the hat on the mat, then to the empty box. ‘You could see where to point without pushing at either one.’ Ivo tries pointing again, keeping the stick down. Alda watches his finger."
       "Ivo described the clear view of the hat on the mat."
       :after #("move-mat")
       :pattern "compare the views with ?thing")

      (Beat "mat-end" "mat-end" ivo.id
       "Ivo sets the stick on the paving beside the board. ‘Next time I'll come and look first,’ he says. Alda sits near her hat and touches its gray trim. Nell gives Ivo a quick smile. The hat stays on the mat; nobody needs to move it again to finish the little lesson."
       "The hat remains on the mat after Ivo sets the stick aside."
       :after #("mat-lesson")
       :pattern "finish the mat lesson with ?thing")

      (Beat "choose-hand" "choose-hand" alda.id
       "You point out the small mat beside the box, then hold out your empty hand to show the other choice. Alda holds up her own hand. ‘Mine,’ she says. Nell asks, ‘You want to hold it?’ Alda opens and closes her fingers. Ivo waits beside the box. The hat is still inside while Alda gets ready."
       "Alda chose to hold the hat; it has not moved."
       :after #("near-try") :group "hat-choice"
       :pattern "offer the hand choice to ?thing")

      (Beat "move-hand" "move-hand" alda.id
       "Alda reaches into the box and takes her hat by its round edge. The light nylon folds a little in her hand. She lifts it against her coat and keeps hold of it. Ivo watches from beside her. ‘It's yours,’ he says. Alda looks at him over the top of the small tan hat."
       "Alda moved her hat from the box into her hand."
       :after #("choose-hand")
       :reveal #(#(hat.id alda.id))
       :pattern "watch the hand choice with ?thing")

      (Beat "hand-lesson" "hand-lesson" nell.id
       "Nell asks Ivo what made the second view better. ‘I came near, and the board was gone,’ he says. She points to the empty box, then lets Alda keep the hat close. ‘You could see where to point without pushing at it.’ Ivo tries pointing at the box again, keeping the stick down. Alda watches his finger."
       "Ivo described the clear view and left Alda holding her hat."
       :after #("move-hand")
       :pattern "discuss the clear view with ?thing")

      (Beat "hand-end" "hand-end" ivo.id
       "Ivo sets the stick on the paving beside the board. ‘Next time I'll come and look first,’ he says. Alda keeps her hat against her coat and gives him a quick smile. Nell smiles too. The box is empty, and Alda has the hat she chose to hold; Ivo leaves it with her."
       "The box is empty and Alda holds her hat."
       :after #("hand-lesson")
       :pattern "finish the hand lesson with ?thing")

      (Beat "ask-stick" "ask-stick" ivo.id
       "‘I thought the stick would make my arm longer,’ Ivo says. He shows you how he held his hand at one end. ‘But I couldn't see the far edge of the board. When I pushed, it tipped the wrong way.’ He looks at Nell. ‘Coming closer was better than having a longer arm.’"
       "Ivo explained why the stick did not help him see."
       :after #("near-try")
       :pattern "ask ?thing about the stick")

      (Beat "ask-teacher" "ask-teacher" nell.id
       "Nell smiles when you ask how she knew where to start. ‘I watched his first try,’ she says. ‘He was looking at the near edge and couldn't see the other side.’ Her voice is low, but Ivo listens. ‘Once the board was out of the way, he could show me what he saw for himself.’"
       "Nell explained how Ivo's first try changed her lesson."
       :after #("near-try")
       :pattern "ask ?thing about her lesson")

      (Beat "ask-hat" "ask-hat" alda.id
       "Alda touches her head and says, ‘Hat.’ Nell says the small hat is Alda's, and that Alda brought it out for their game. Ivo tells you he likes its gray edge. Alda points to the edge of her coat, then looks up at him. ‘Gray,’ he says, and she gives a quick smile."
       "Alda and Ivo noticed the hat's gray trim."
       :after #("hear-alda")
       :pattern "ask ?thing about gray")

      (Beat "ask-view" "ask-view" nell.id
       "Nell holds one hand in front of the other. ‘When the board fell, it covered the hat from our view,’ she says. She lowers the first hand. ‘Moving the board let us see the hat without moving the hat itself.’ Ivo puts his hands the same way, then lowers one and looks through the space."
       "Nell showed the difference between exposing and moving."
       :after #("clear-board")
       :pattern "ask ?thing about the board"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {alda.id street.id ivo.id street.id nell.id street.id}
    :props {hat.id box box street.id board box mat street.id stick street.id}
    :local {box (Entity "feature" "the small box" #("box")
                  "A shallow box brought outside for the game.")
            board (Entity "feature" "the small board" #("board")
                    "A small board with two broad sides and a straight edge.")
            mat (Entity "feature" "the small mat" #("mat")
                  "A small mat beside the box.")
            stick (Entity "feature" "the stick" #("stick")
                    "A light stick with a blunt end.")}
    :fixtures [hat.id box board mat stick]
    :open-holders {box "in" mat "on"}
    :holder-covers {box board}
    :aliases {alda.id #("alda") ivo.id #("ivo") nell.id #("nell")
              hat.id #("hat" "rain hat")}
    :answers {"where is aldas hat" hat-place
              "what did ivo try" first-try
              "what did nell teach" lesson-state
              "what did alda choose" alda-choice}
    :village v))

(setv common
  #("ask ivo about the clack"
    "invite nell to teach"
    "ask alda about her hat"
    "lift the board with nell"
    "practice the near view with ivo"))

(setv walkthroughs
  {"mat-end"
   (+ common #("offer the mat to alda"
               "watch the mat choice with alda"
               "compare the views with nell"
               "finish the mat lesson with ivo"))
   "hand-end"
   (+ common #("offer the hand choice to alda"
               "watch the hand choice with alda"
               "discuss the clear view with nell"
               "finish the hand lesson with ivo"))})

(setv optional-walkthroughs
  {"mat-end"
   (+ common #("ask ivo about the stick"
               "ask nell about her lesson"
               "ask alda about gray"
               "ask nell about the board"
               "offer the mat to alda"
               "watch the mat choice with alda"
               "compare the views with nell"
               "finish the mat lesson with ivo"))})
