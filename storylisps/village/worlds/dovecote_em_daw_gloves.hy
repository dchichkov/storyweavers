"Em's gloves start a game with an unexpected winner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "em-daw-gloves")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      jo (v.fact "jo-reed")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney"))

(assert (= (gloves.one "owner") em.id))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "red")
             (gloves.allowed? "lend" em.id)
             (gloves.allowed? "shift" em.id)))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (= (get jo.fields "pronouns") "they")))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (ivo.one "parent") em.id)))

(setv entry-room street.id
      anchor-facts #("em-daw-gloves" "em-daw" "ivo-daw" "jo-reed"
                     "dovecote-23-church-spinney" "church-spinney")
      board "glove-game-board"
      ivo-box "glove-game-ivo-box"
      jo-box "glove-game-jo-box"
      ivo-square "glove-game-ivo-square"
      jo-square "glove-game-jo-square"
      start-pad "glove-game-start-pad"
      disc "glove-game-disc"
      marker "glove-game-marker"
      counter "glove-game-counter")

(defn glove-place [w] (at-item w gloves.id))
(defn disc-place [w] (at-item w disc))
(defn marker-place [w] (at-item w marker))
(defn counter-place [w] (at-item w counter))

(defn rule-state [w]
  (cond
    (in "choose-replay" w.story)
      "The new rule counts first touch on a replay of the disputed throw."
    (in "choose-first" w.story)
      "The new rule counts the first square touched, including on the disputed throw."
    (in "compare" w.story)
      "The old rule counts where the disc stops. The players are thinking about first touch, either for this throw or for a replay."
    (in "ivo-rules" w.story)
      "The old rule counts the square where the disc stops."
    True
      "The players haven't explained their rule yet."))

(defn winner-state [w]
  (cond
    (in "award-replay" w.story)
      "Jo has the point from the replay that wins the game. The counter is in Jo's box."
    (in "award-first" w.story)
      "Ivo has the point from the first touch that wins the game. The counter is in Ivo's box."
    (in "choose-replay" w.story)
      "The players chose a replay, but no point to win the game has been marked."
    (in "choose-first" w.story)
      "The players chose to count the first touch, but no point to win the game has been marked."
    (in "toss" w.story)
      "The old stopping rule would give Jo the point, but the players disagree with that result."
    True
      "The game is tied. The last throw hasn't happened yet."))

(defn throw-state [w]
  (cond
    (in "replay-toss" w.story)
      "Jo's replay first touched and stopped in Jo's square. The earlier throw first touched Ivo's square and stopped in Jo's."
    (in "reset-disc" w.story)
      "The disc is back at the throwing place. The earlier throw first touched Ivo's square and stopped in Jo's."
    (in "toss" w.story)
      "The disputed throw first touched Ivo's square, then slid to a stop in Jo's."
    True
      "The last throw hasn't happened yet."))

(setv story-type
  (connected-story
    "The Red Glove and the Sliding Disc"
    street.id
    "A red wool hand pops up behind a little score board on the grass verge of Church Spinney. It waves at Jo, then points at Ivo. Jo jumps; Ivo laughs with a shout. Em reaches for the waving hand and finds their own glove, with Ivo inside it. A small game is waiting beside them, tied at one point each."
    "Help the players settle a disputed throw and give the last point under a rule they choose."
    {"first-end" #("first-touch-wins" "Ivo has the point. The disc remains in Jo's square, beside the mark of its first touch.")
     "replay-end" #("replay-wins" "Jo has the point from the replay. The disc rests in Jo's square, and the earlier first-touch mark remains visible.")}
    #((Beat "glove-joke" "return-glove" em.id
       "Em lifts the glove off Ivo's hand. ‘I lent you both for the joke, not for the whole game,’ they say, holding the red pair together. Ivo grins. ‘Jo nearly jumped over the board.’ Jo gives him a long look, then laughs too. Em tucks the gloves into their own hand, and the little wooden disc comes into view in Jo's hand."
       "Em took back the gloves they lent Ivo."
       :reveal #(#(gloves.id em.id))
       :pattern "return the gloves to ?thing")

      (Beat "ivo-rules" "hear-rules" ivo.id
       "Ivo points at the two squares on the grass. ‘We each have one point. Jo throws the last disc, and whoever has the square it stops in gets the point.’ He taps his square with a boot. ‘So if it stops here, I win.’ The score board has a box for each name and a loose counter waiting between them."
       "Ivo explained the stopping rule and the tied score."
       :after #("glove-joke")
       :pattern "hear the game rules from ?thing")

      (Beat "jo-turn" "invite-throw" jo.id
       "Jo weighs the disc in their hand. ‘I get the last throw because Ivo had the one before,’ they say. ‘It's my turn, but it doesn't have to be my point.’ They set a boot beside the throwing place and hold the disc flat. Em watches from the edge of the grass, with the gloves still in their hand."
       "Jo prepared to take the last throw."
       :after #("ivo-rules")
       :pattern "invite the last throw from ?thing")

      (Beat "toss" "watch-throw" jo.id
       "Jo sends the disc low. It taps Ivo's square first, slides lightly across the grass and stops in Jo's square. ‘Mine!’ says Jo. ‘It stopped there.’ Ivo points to the other square. ‘But it landed here!’ Em saw the first tap too. Jo picks up neither disc nor point; they stare at the little space between the squares."
       "The disc first touched Ivo's square and stopped in Jo's."
       :after #("jo-turn")
       :reveal #(#(disc jo-square))
       :pattern "watch the throw from ?thing")

      (Beat "mark-touch" "mark-touch" ivo.id
       "You set a small wooden marker where the disc first touched Ivo's square. It stands apart from the disc, which is still in Jo's square. Ivo crouches beside the marker. ‘That's the tap I meant.’ Jo nods. ‘I saw it slide, but I thought the stop was all that counted.’ The two marks now make the difference easy to see."
       "The visitor marked the first touch in Ivo's square."
       :after #("toss")
       :reveal #(#(marker ivo-square))
       :pattern "mark the first touch with ?thing")

      (Beat "dispute" "discuss-turn" jo.id
       "Jo folds their arms. ‘We said where it stops. That would be my point.’ Ivo answers, ‘But the first bit was mine. I didn't know a slide could take it away.’ Em turns the counter over between the boxes without moving it. ‘You can keep that rule, or agree on a new one. What would you both accept for this throw?’"
       "The players disputed whether the slide should decide the point."
       :after #("mark-touch")
       :pattern "discuss the disputed turn with ?thing")

      (Beat "compare" "compare-rules" em.id
       "Em points first to the marker, then to the disc. ‘You both saw the same throw. You could count its first touch, so Ivo gets the point. Or you could replay it, with first touch counting on the new throw.’ Jo wants the replay; Ivo wants the first touch already marked. Both agree to let you choose between those two changes."
       "The players offered two ways to use a first-touch rule."
       :after #("dispute")
       :pattern "compare the new rules with ?thing")

      (Beat "wool-detail" "ask-wool" em.id
       "Em rubs a thumb over the gray trim of their red wool gloves. ‘Warm hands were the idea. A waving hand was Ivo's idea.’ They smile at him. ‘I said he could borrow the pair for a moment.’ A little grass has caught on one cuff. Em brushes it away and keeps the gloves together in their own hand."
       "Em explained the borrowed gloves."
       :after #("glove-joke")
       :pattern "ask ?thing about the wool")

      (Beat "ivo-wish" "hear-ivo-wish" ivo.id
       "Ivo puts his hands behind his back, then brings one out to point at his square. ‘I want the first touch to count. I saw that tap, and it was a good surprise.’ He looks at Jo. ‘I know the rule we said was about the stop. That's why I want to change it, not just say I won already.’"
       "Ivo explained why he wants the first touch counted."
       :after #("dispute")
       :pattern "hear what ?thing wants counted")

      (Beat "jo-wish" "hear-jo-wish" jo.id
       "Jo turns a blade of grass between their fingers. ‘I want another throw if we're changing the rule. I aimed for a stop, not for a first touch.’ They glance at Ivo. ‘I'm not saying you imagined the tap. I just want a turn knowing what we're counting before I let go.’ Their voice is quiet, but Ivo listens."
       "Jo explained why they want a replay."
       :after #("dispute")
       :pattern "hear why ?thing wants another throw")

      (Beat "em-saw" "hear-witness" em.id
       "‘I watched the edge touch Ivo's square first,’ Em says. ‘Then it slid into Jo's. I could see both from here.’ They hold up a finger. ‘That tells us what happened on that throw. It doesn't tell us which rule you should use, or what another throw might do.’ Ivo looks from the first-touch marker to the score board."
       "Em described the disputed throw without predicting another."
       :after #("toss")
       :pattern "hear what ?thing saw")

      (Beat "choose-first" "choose-first" ivo.id
       "You choose to count the first touch on the throw already made. Ivo lets out a breath. Jo looks at the marker and gives a small nod. ‘All right. It touched there first.’ Em keeps the counter between the boxes for now. The disc stays where it stopped; choosing the rule hasn't moved it or marked the point."
       "The players chose first touch for the disputed throw."
       :after #("compare")
       :group "rule-choice"
       :pattern "choose the first touch with ?thing")

      (Beat "award-first" "award-first" ivo.id
       "You move the counter for the winner into Ivo's box. He reaches toward it, then stops himself and gives Jo a quick smile. ‘That's my second point.’ Jo looks down at the disc in their square. Under the old stopping rule it would have been theirs; under the new rule the first tap gives the point to Ivo."
       "The visitor placed the counter for the winner in Ivo's box."
       :after #("choose-first")
       :reveal #(#(counter ivo-box))
       :pattern "award the first touch point with ?thing")

      (Beat "jo-accepts" "hear-jo-accept" jo.id
       "Jo crouches beside their square without picking up the disc. ‘I still like the stopping rule,’ they say. ‘But I said you could choose, and I saw the first touch.’ Ivo offers them a hand up. Jo takes it, then points at the marker. ‘Next time let's say which bit counts before anybody throws.’"
       "Jo accepted the result of the chosen rule."
       :after #("award-first")
       :pattern "hear how ?thing takes the result")

      (Beat "ivo-response" "hear-ivo-response" ivo.id
       "Ivo looks at the counter in his box. ‘I thought the disc had to stay where it landed,’ he says. ‘I didn't know it could slide that far.’ He points to Jo's square, not to his own. ‘You did get it all the way there.’ Jo gives him a little bow, and he returns it with a much bigger one."
       "Ivo recognized how far the disc slid."
       :after #("jo-accepts")
       :pattern "hear what ?thing learned from the slide")

      (Beat "first-end" "finish-first" em.id
       "Em holds their gloves up like two small red flags. ‘One for the first tap,’ they say, and Ivo gives a happy shout. Jo nudges his boot with theirs. The counter for the winner stays in Ivo's box. On the grass, the marker still shows the first touch and the disc still shows where that throw stopped."
       "Ivo won by the first touch on the disputed throw."
       :after #("ivo-response")
       :pattern "finish the first touch game with ?thing")

      (Beat "choose-replay" "choose-replay" jo.id
       "You choose a replay, with the first square touched on the new throw to receive the point. Jo's shoulders drop. ‘Now I know what to aim for.’ Ivo looks at the marker and takes a moment before he nods. The first disc and the counter remain where they are; nobody has taken the new throw yet."
       "The players chose to replay under the first-touch rule."
       :after #("compare")
       :group "rule-choice"
       :pattern "choose the replay with ?thing")

      (Beat "reset-disc" "reset-disc" jo.id
       "You lift the disc from Jo's square and set it at the throwing place. The marker remains in Ivo's square, showing the first touch on the earlier throw. Jo bends to study the disc. ‘I'll try to land it where I want the point,’ they say. Ivo steps to one side so he can see the first tap."
       "The visitor moved the disc to the throwing place."
       :after #("choose-replay")
       :reveal #(#(disc start-pad))
       :pattern "reset the disc with ?thing")

      (Beat "replay-toss" "watch-replay" jo.id
       "Jo picks up the disc and sends it out again, a little higher this time. It drops straight into Jo's square and stays there. Ivo watches its edge. ‘First touch there,’ he says, pointing. The marker in his own square still belongs to the earlier throw. Jo keeps their hands at their sides while you look at the board."
       "Jo's replay first touched and stopped in Jo's square."
       :after #("reset-disc")
       :reveal #(#(disc jo-square))
       :pattern "watch the replay from ?thing")

      (Beat "award-replay" "award-replay" jo.id
       "You set the winner's counter in Jo's box. Jo makes a tiny, careful bow to Ivo. ‘Second point,’ they say. Ivo pulls a face, then bows back. ‘That one didn't even slide.’ Em laughs. The disc is in Jo's square, while the separate marker still shows where the first, disputed throw touched."
       "The visitor placed the counter for the winner in Jo's box."
       :after #("replay-toss")
       :reveal #(#(counter jo-box))
       :pattern "award the replay point with ?thing")

      (Beat "replay-end" "finish-replay" em.id
       "Em waves the red gloves once more, this time in plain sight. ‘A new throw and a new rule,’ they say. Jo smiles at the counter in their box. Ivo taps the old marker with a finger but leaves it standing. ‘I want another game,’ he says. ‘And I want to know the rule before the first throw.’"
       "Jo won by the first touch on the replay."
       :after #("award-replay")
       :pattern "finish the replay game with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {em.id street.id ivo.id street.id jo.id street.id}
    :props {gloves.id ivo.id
            board street.id
            ivo-box street.id
            jo-box street.id
            ivo-square street.id
            jo-square street.id
            start-pad street.id
            disc jo.id
            marker None
            counter board}
    :local {board (Entity "feature" "the score board" #("board")
                   "A little board has a place for each player's counter for a win.")
            ivo-box (Entity "feature" "Ivo's box" #("ivo box")
                     "The box for Ivo's counter for a win.")
            jo-box (Entity "feature" "Jo's box" #("jo box")
                    "The box for Jo's counter for a win.")
            ivo-square (Entity "feature" "Ivo's square" #("ivo square")
                        "A small square marked out on the grass for Ivo.")
            jo-square (Entity "feature" "Jo's square" #("jo square")
                       "A small square marked out on the grass for Jo.")
            start-pad (Entity "feature" "the throwing place" #("throwing place")
                       "A flat place on the grass from which Jo can throw.")
            disc (Entity "feature" "the wooden disc" #("disc")
                  "A small flat wooden disc used for the last throw.")
            marker (Entity "feature" "the first touch marker" #("marker")
                    "A small wooden marker for the first touch of the disputed throw.")
            counter (Entity "feature" "the winning counter" #("counter")
                     "A loose counter for marking the winner on the score board.")}
    :fixtures [gloves.id board ivo-box jo-box ivo-square jo-square start-pad
               disc marker counter]
    :open-holders {board "on" ivo-box "in" jo-box "in"
                   ivo-square "on" jo-square "on" start-pad "on"}
    :aliases {em.id #("em") ivo.id #("ivo") jo.id #("jo")
              gloves.id #("gloves")}
    :answers {"where are ems gloves" glove-place
              "where is the disc" disc-place
              "where is the first touch marker" marker-place
              "where is the winning counter" counter-place
              "what is the rule" rule-state
              "who wins" winner-state
              "what happened on the throw" throw-state}
    :village v))

(setv common
  #("return the gloves to em"
    "hear the game rules from ivo"
    "invite the last throw from jo"
    "watch the throw from jo"
    "mark the first touch with ivo"
    "discuss the disputed turn with jo"
    "compare the new rules with em"))

(setv first-route
  #("choose the first touch with ivo"
    "award the first touch point with ivo"
    "hear how jo takes the result"
    "hear what ivo learned from the slide"
    "finish the first touch game with em"))

(setv replay-route
  #("choose the replay with jo"
    "reset the disc with jo"
    "watch the replay from jo"
    "award the replay point with jo"
    "finish the replay game with em"))

(setv extra
  #("ask em about the wool"
    "hear what ivo wants counted"
    "hear why jo wants another throw"
    "hear what em saw"))

(setv walkthroughs
  {"first-end" (+ common first-route)
   "replay-end" (+ common replay-route)})

(setv optional-walkthroughs
  {"first-end" (+ common extra first-route)
   "replay-end" (+ common extra replay-route)})
