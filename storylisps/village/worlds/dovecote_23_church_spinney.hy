"A message for Ivo above the rattle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      nell (v.fact "nell-reed")
      shop (v.fact "stone-arch-florist"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (in em.id (home.targets "residents"))
             (in ivo.id (home.targets "residents"))
             (= (get em.fields "pronouns") "they")))
(assert (and (= (get ivo.fields "pronouns") "he")
             (= (ivo.one "home") home.id)))
(assert (and (= (get nell.fields "pronouns") "she")
             (in em.id (nell.targets "neighbor"))
             (in shop.id (nell.targets "works-at"))))

(setv entry-room street.id
      anchor-facts #("dovecote-23-church-spinney" "church-spinney"
                     "em-daw" "ivo-daw" "nell-reed" "stone-arch-florist")
      card "porch-rattle-card"
      curb "porch-rattle-curb"
      board "porch-rattle-board"
      tray "porch-rattle-tray"
      pencil "porch-rattle-pencil")

(defn card-place [w]
  (at-item w card))

(defn heard-state [w]
  (cond
    (in "show-note" w.story)
      "Ivo read PORCH on the card. Earlier, he heard corner when Em called porch."
    (in "show-signal" w.story)
      "Ivo saw the visitor point to the porch. Earlier, he heard corner when Em called porch."
    (in "test-call" w.story)
      "Em called porch, but Ivo heard corner. He has not yet received a clear reply."
    (in "hear-ivo" w.story)
      "Ivo thinks he heard corner. Em's first reply was lost under the rattle."
    True "Em's first reply was lost under the rattle."))

(defn prediction-state [w]
  (cond
    (in "test-call" w.story)
      "You thought Ivo would hear porch if Em called again. He heard corner instead."
    (in "predict-call" w.story)
      "You predicted that Ivo would hear porch if Em called again. The call has not been tried."
    True "You have not made a prediction about another call."))

(defn message-state [w]
  (cond
    (in "show-note" w.story)
      "Ivo read PORCH on the card on the tray."
    (in "write-note" w.story)
      "Em wrote PORCH and set the card on the tray. Ivo has not read it yet."
    (in "bring-card" w.story)
      "Em has the card and can write the reply; Ivo has not read it."
    (in "choose-note" w.story)
      "You chose a written reply. The card is still on the curb."
    (in "show-signal" w.story)
      "Ivo saw the point to the porch and understood where to wait."
    (in "ready-signal" w.story)
      "Em and the visitor are ready to point to the porch; Ivo has not seen the signal yet."
    (in "lift-card" w.story)
      "The blue card is on the board. Ivo has not seen the point to the porch yet."
    (in "choose-signal" w.story)
      "You chose a signal. The card is still on the curb."
    (in "clarify" w.story)
      "Em wants Ivo to wait by the porch, but the reply has not reached him clearly."
    True "The reply has not reached Ivo clearly."))

(defn card-state [w]
  (cond
    (in "write-note" w.story)
      (+ "PORCH is written on the white side. " (card-place w))
    (in "lift-card" w.story)
      (+ "The blue side is up. " (card-place w))
    (in "set-card" w.story)
      (+ "Ivo set the card down with the blue side up. " (card-place w))
    True (+ "Nell gave Ivo a card with one blue side and one white side. " (card-place w))))

(defn waiting-state [w]
  (cond
    (in "note-end" w.story)
      "Ivo is waiting outside by the porch after reading the card."
    (in "signal-end" w.story)
      "Ivo is waiting outside by the porch after seeing the point."
    (or (in "show-note" w.story) (in "show-signal" w.story))
      "Ivo knows Em wants him by the porch; he has not moved over to wait yet."
    (in "hear-ivo" w.story)
      "Ivo is still near Nell. He thought Em meant the corner."
    True "Ivo is near Nell, trying to hear Em."))

(setv story-type
  (connected-story
    "The Porch Above the Rattle"
    street.id
    "A cart rattles over the paving outside 23 Church Spinney. Ivo calls across the road, ‘The porch or the corner?’ Em answers, but the sound is lost in the clatter. Ivo lifts a blue card and starts to turn toward the corner. Nell catches his eye. ‘I didn't hear it either,’ she says. ‘Let's find out before you go.’"
    "Find out what Em meant and get a useful reply to Ivo."
    {"signal-end" #("porch-by-signal"
                    "The blue card remains on the board, and Ivo waits by the porch.")
     "note-end" #("porch-by-note"
                  "The written card remains on the tray, and Ivo waits by the porch.")}
    #(
      (Beat "hear-ivo" "hear-ivo" ivo.id
        "Ivo stops with one boot turned toward the corner. ‘I think Em said corner,’ he says, though he doesn't sound sure. Nell gave him the blue and white card to use while they wait for Em. He holds it against his coat as the cart rattles by. ‘I want to be where they can find me, not halfway down the wrong road.’"
        "Ivo thinks he heard corner but is uncertain."
        :pattern "ask ?thing what he heard")

      (Beat "predict-call" "predict-call" nell.id
        "You tell Nell you think Ivo will hear porch if Em calls it again. Nell tips her head toward the cart. ‘Perhaps. I heard Ivo, but I couldn't make out Em's answer.’ She doesn't tell Ivo to move. Instead she asks you to watch his face when Em calls, so you can find out what actually reaches him."
        "You predicted that another call would reach Ivo."
        :after #("hear-ivo")
        :pattern "predict another call with ?thing")

      (Beat "test-call" "test-call" em.id
        "You ask Em to try the word porch. Their bright voice rises over a clack, then the cart gives a long rattle. Ivo calls back, ‘Corner!’ Em's hand stops in the air. Nell gives you a small, surprised smile. Your prediction hasn't worked this time; calling the same word again hasn't given Ivo the place Em meant."
        "Em called porch; Ivo heard corner."
        :after #("predict-call")
        :pattern "test the call with ?thing")

      (Beat "set-card" "set-card" ivo.id
        "Ivo points down the street to show you the corner he has in mind. As he turns, the card slips from his hand and lands blue side up on the curb. ‘Oh! I was so sure that was what they said.’ He looks back at Em rather than following his first guess. The card stays where it fell, clear of his boots."
        "Ivo showed his mistaken turn and dropped the card on the curb."
        :after #("test-call")
        :reveal #(#(card curb))
        :pattern "trace the turn with ?thing")

      (Beat "clarify" "clarify" em.id
        "You go close enough to hear Em and ask which place they meant. ‘The porch, please. I can find Ivo there, and he can wait outside while I speak to Nell.’ Em points to the deep porch of their home. They had seen him start toward the corner and called out, but hadn't known what he thought he heard."
        "Em explained that Ivo should wait outside by the porch."
        :after #("set-card")
        :pattern "confirm the place with ?thing")

      (Beat "consider" "consider" nell.id
        "Nell looks from Ivo to the blue card on the curb. ‘He can see us even when he can't hear us,’ she says. You could lift the card onto her little board to catch his eye, then point to the porch. Or Em could write PORCH on the white side and set it on Nell's tray for him to read. Neither plan has moved the card yet."
        "Nell offered a visible signal or a written reply."
        :after #("clarify")
        :pattern "consider a reply with ?thing")

      (Beat "choose-signal" "choose-signal" nell.id
        "You choose the signal. ‘All right,’ Nell says. ‘The blue side will stand out against my board. Wait until Ivo is looking, then point to the porch, not just down the street.’ Em comes near enough to see the plan. The card is still blue side up on the curb; choosing the signal hasn't lifted it."
        "You chose a signal; the card remains on the curb."
        :after #("consider")
        :group "reply-choice"
        :pattern "choose the signal with ?thing")

      (Beat "lift-card" "lift-card" card
        "You lift the card from the curb and set it blue side up on Nell's board. The board is propped beside the public path, and the blue is clear against its pale wood. Nell steps back so Ivo can see it. He looks over at the movement, but nobody has pointed out the porch to him yet."
        "You moved the blue card from the curb to the board."
        :after #("choose-signal")
        :reveal #(#(card board))
        :pattern "lift ?thing onto the board")

      (Beat "ready-signal" "ready-signal" em.id
        "Em stands beside you and points out their porch, checking that you both mean the same place. ‘That one, with the wood rail,’ they say. The blue card waits on the board where Ivo can see it. Nell calls his name, but the cart is still clattering; you wait for his eyes rather than counting on him to hear."
        "Em showed you the porch for the signal."
        :after #("lift-card")
        :pattern "prepare the point with ?thing")

      (Beat "show-signal" "show-signal" ivo.id
        "Ivo looks at the blue card. You point from it toward the porch, and Em points there too. Ivo follows your hands with his eyes. ‘The porch, not the corner!’ he calls. Nell nods, and he points back at the same place. The card stays on the board, blue side up, while the cart goes on rattling."
        "Ivo saw the point and identified the porch."
        :after #("ready-signal")
        :pattern "show the porch to ?thing")

      (Beat "signal-end" "signal-end" ivo.id
        "Ivo walks over to the porch and waits outside, still in sight of Em and Nell. He gives the wood rail a light tap. ‘This is much nearer than the corner,’ he says. Em laughs and comes over to speak with Nell. The blue card is still on the board, where the visitor set it for Ivo to see."
        "Ivo waited by the porch after seeing the signal."
        :after #("show-signal")
        :pattern "join the porch wait with ?thing")

      (Beat "choose-note" "choose-note" nell.id
        "You choose the written reply. Nell sets her pencil beside the tray and tells Em there is room for a large word on the white side of the card. ‘Ivo can read it without trying to catch a sound,’ she says. Ivo watches from where he is. The card is still on the curb; no one has carried it to Em yet."
        "You chose a written reply; the card remains on the curb."
        :after #("consider")
        :group "reply-choice"
        :pattern "choose the note with ?thing")

      (Beat "bring-card" "bring-card" card
        "You pick up the card from the curb and bring it to Em, who takes it in their hand. The blue side turns away from you as they look for the white side. Nell holds out her pencil. ‘One big word,’ Em says. Ivo can see the three of you together, but he can't yet see a reply on the card."
        "You carried the card from the curb to Em."
        :after #("choose-note")
        :reveal #(#(card em.id))
        :pattern "bring ?thing to em")

      (Beat "write-note" "write-note" em.id
        "Em takes Nell's pencil and writes PORCH in large letters on the white side. They set the card on Nell's tray with the word facing up and give the pencil back. The pencil makes a soft tap against the tray. ‘There,’ Em says, ‘that's the place I meant.’ Ivo hasn't come over to read it yet."
        "Em wrote PORCH and set the card on the tray."
        :after #("bring-card")
        :reveal #(#(card tray))
        :pattern "invite ?thing to write the reply")

      (Beat "show-note" "show-note" ivo.id
        "You call Ivo's attention to the tray, and Nell waves him over to it. He bends close enough to read the large letters. ‘PORCH,’ he says, then looks up at Em. They point to it, and he points to the same place. The card stays on the tray, white side up, with the word visible to anyone beside it."
        "Ivo read the written reply and identified the porch."
        :after #("write-note")
        :pattern "show the written word to ?thing")

      (Beat "note-end" "note-end" ivo.id
        "Ivo walks over to the porch and waits outside. ‘I nearly went all the way to the corner,’ he says, shaking his head. Em comes over to speak with Nell and smiles at him. On the tray, the card still shows PORCH in large letters. Nell picks up her pencil, leaving the card where Ivo can find it again."
        "Ivo waited by the porch after reading the note."
        :after #("show-note")
        :pattern "settle at the porch with ?thing")

      (Beat "nell-witness" "nell-witness" nell.id
        "‘I heard Ivo say corner,’ Nell tells you. ‘I didn't hear Em's first answer clearly enough to repeat it.’ She touches one ear and smiles. ‘That's why I wanted to stop him before he went. When Em tried porch again, Ivo still called back corner. It was a useful try, even if it wasn't the answer we wanted.’"
        "Nell described what she heard during the calls."
        :after #("test-call")
        :pattern "ask ?thing what she heard")

      (Beat "ivo-card" "ivo-card" ivo.id
        "‘Nell gave me the card while we waited,’ Ivo says. ‘I liked the blue side. I thought I might use it to make a little picture later.’ He shows you with his hands how it slipped when he pointed. ‘I didn't mean to drop it. I was too busy thinking about which way the corner was.’"
        "Ivo explained how he came to drop the card."
        :after #("set-card")
        :pattern "ask ?thing about the card")

      (Beat "em-porch" "em-porch" em.id
        "Em looks toward the low eaves and the deep porch. ‘I meant the place right outside our home,’ they say. ‘Ivo knows it, and I can see him there while I talk with Nell.’ They rub a thumb against their coat cuff. ‘I thought my first answer had reached him. I was wrong about that.’"
        "Em explained why they named the porch."
        :after #("clarify")
        :pattern "ask ?thing why the porch")

      (Beat "nell-work" "nell-work" nell.id
        "Nell tells you she works at Stone Arch Florist on Pear Tree Row. ‘I like a clear bit of color,’ she says. ‘It can catch your eye when everything around it is moving.’ She looks at her pale board, then at the street. ‘A color doesn't tell you which place someone means, though. You still need the rest of the message.’"
        "Nell spoke about color and a clear message."
        :after #("consider")
        :pattern "ask ?thing about color")

      (Beat "ivo-test" "ivo-test" ivo.id
        "Ivo laughs at himself, then shakes his head. ‘I really did hear corner when Em said porch. I wasn't trying to be funny.’ He repeats the two words slowly, making the different sounds clear now that he isn't trying to hear them over that first clatter. ‘Next time I don't know, I'll ask what the other person meant.’"
        "Ivo described hearing the wrong word during the test."
        :after #("test-call")
        :pattern "ask ?thing about the test")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {em.id street.id ivo.id street.id nell.id street.id}
    :props {card ivo.id curb street.id board street.id tray street.id pencil tray}
    :local {card (Entity "feature" "the blue and white card" #("card")
                   "A small card with a blue side and a white side.")
            curb (Entity "feature" "the clear curb" #("curb")
                   "A clear part of the curb beside the paved street.")
            board (Entity "feature" "Nell's pale board" #("board" "pale board")
                    "A little pale wood board, propped beside the public path.")
            tray (Entity "feature" "Nell's tray" #("tray")
                   "A shallow tray beside Nell's board.")
            pencil (Entity "feature" "Nell's pencil" #("pencil")
                     "A pencil Nell brought with her tray.")}
    :fixtures [card curb board tray pencil]
    :open-holders {curb "on" board "on" tray "on"}
    :aliases {em.id #("em") ivo.id #("ivo") nell.id #("nell")}
    :answers {"where is the card" card-place
              "what is on the card" card-state
              "what did ivo hear" heard-state
              "what happened to the prediction" prediction-state
              "how will ivo know" message-state
              "where is ivo waiting" waiting-state}
    :village v))

(setv common
  #("ask ivo what he heard"
    "predict another call with nell"
    "test the call with em"
    "trace the turn with ivo"
    "confirm the place with em"
    "consider a reply with nell"))

(setv signal-route
  #("choose the signal with nell"
    "lift card onto the board"
    "prepare the point with em"
    "show the porch to ivo"
    "join the porch wait with ivo"))

(setv note-route
  #("choose the note with nell"
    "bring card to em"
    "invite em to write the reply"
    "show the written word to ivo"
    "settle at the porch with ivo"))

(setv walkthroughs
  {"signal-end" (+ common signal-route)
   "note-end" (+ common note-route)})

(setv optional-walkthroughs
  {"signal-end"
    (+ common
       #("ask nell what she heard"
         "ask ivo about the card"
         "ask em why the porch"
         "ask nell about color"
         "ask ivo about the test")
       signal-route)
   "note-end"
    (+ common
       #("ask nell about color"
         "ask em why the porch"
         "choose the note with nell"
         "bring card to em"
         "invite em to write the reply"
         "ask nell what she heard"
         "ask ivo about the card"
         "ask ivo about the test"
         "show the written word to ivo"
         "settle at the porch with ivo"))})
