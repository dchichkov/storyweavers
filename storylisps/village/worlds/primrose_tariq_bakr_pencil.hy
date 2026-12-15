"An outside listening game on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "tariq-bakr-pencil")
      tariq (v.fact "tariq-bakr")
      farah (v.fact "farah-bakr")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow")
      circle "tariq-round-circle"
      square "tariq-round-square"
      counter "tariq-round-counter"
      card "tariq-round-card"
      slate "tariq-round-slate"
      mark "tariq-round-mark")

(assert (= (pencil.one "owner") tariq.id))
(assert (and (pencil.allowed? "lend" tariq.id)
             (pencil.allowed? "shift" tariq.id)))
(assert (and (= (get tariq.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in sacha.id (farah.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("tariq-bakr-pencil" "tariq-bakr" "farah-bakr"
                     "sacha-noel" "primrose-23-low-meadow" "low-meadow"))

(defn pencil-place [w] (at-item w pencil.id))
(defn counter-place [w] (at-item w counter))
(defn mark-place [w] (at-item w mark))

(defn listener [w]
  (cond
    (in "change-listener" w.story)
      "Sacha is calling now. You are the listener for the second half."
    (in "begin-round" w.story)
      "Sacha is listening with their back to the game. Tariq is making the sounds."
    True
      "Sacha has offered to listen first; the round has not started."))

(defn promise [w]
  (cond
    (in "change-listener" w.story)
      "Sacha said they were ready to change roles. They are calling now."
    (in "set-rules" w.story)
      "The listener gets to say when the roles change. Sacha has not said so yet."
    True
      "The players have not yet made a promise about changing roles."))

(defn pencil-plan [w]
  (cond
    (in "trace-visitor" w.story)
      "You used Tariq's pencil on the card and left it there."
    (in "trace-sacha" w.story)
      "Sacha used Tariq's pencil on the slate and left it there."
    (in "lend-visitor" w.story)
      "Tariq lent you his pencil to make the answer on the card."
    (in "lend-sacha" w.story)
      "Tariq lent his pencil to Sacha to make the answer on the slate."
    (in "choose-visitor" w.story)
      "You chose the card, but Tariq has not lent you the pencil yet."
    (in "choose-sacha" w.story)
      "You chose the slate, but Tariq has not lent Sacha the pencil yet."
    True
      "Tariq owns the pencil. He has not lent it for this answer."))

(defn first-sound [w]
  (cond
    (in "spot-pencil" w.story)
      "Farah saw Tariq tap once and drop his pencil. Sacha heard two sounds and first guessed two taps."
    (in "guess-two" w.story)
      "Sacha heard two sounds and guessed two taps. The players have not yet found out what made both sounds."
    (in "make-sound" w.story)
      "Two sounds came close together. Sacha has not made a guess yet."
    True
      "Tariq has not made the first sound yet."))

(setv story-type
 (connected-story
  "Tariq's Tap and the Falling Pencil"
  street.id
  "A sharp tap comes from Tariq's hand, followed by a small thump. ‘That wasn't the start!’ he says, catching his pencil before it can roll away. On the pavement, a wooden counter waits in a chalk circle. Sacha stands with their back to it, ready to play by sound. Farah holds a blank card and a small slate. ‘Let's find out what we can hear,’ she says."
  "Play the listening round, let its listener choose when to change roles, and make an answer with Tariq's pencil."
  {"visitor-end" #("card-answer" "The pencil and the new mark remain on the card.")
   "sacha-end" #("slate-answer" "The pencil and the new mark remain on the slate.")}
  #(
   (Beat "catch-tap" "catch-tap" tariq.id
    "Tariq turns the cream pencil in his fingers. ‘I nearly started before everyone was ready,’ he says. ‘That was a practice tap, and the pencil slipped against my hand.’ His quick smile gives way to a look at Sacha, still facing the hedge. ‘This time I want someone who can't see the move to tell us what happened. Will you help us play?’"
    "Tariq invited you into the listening game."
    :pattern "join the listening game with ?thing")

   (Beat "set-rules" "set-rules" sacha.id
    "Sacha keeps their back to the counter. ‘I'll listen first. Tariq can tap, and I'll move the counter to the circle for one tap or the square for two.’ They pause. ‘Please let the listener say when we change roles. I don't want the answer called over me.’ Farah agrees. Tariq says he will wait for Sacha's word, even if he thinks the game is stuck."
    "The listener must say when the roles change."
    :after #("catch-tap") :pattern "agree on the listening promise with ?thing")

   (Beat "begin-round" "begin-round" farah.id
    "Farah lays the card and the slate on a clear patch of pavement, a little way from the chalk shapes. The card has a rough edge; the slate is cool and smooth. ‘Two places for an answer later,’ she says. ‘For now, listen to Tariq.’ Sacha holds one hand near the counter without turning around. Tariq lifts his free hand above the pavement."
    "Farah set out two surfaces and the first half began."
    :after #("set-rules") :pattern "start the round beside ?thing")

   (Beat "make-sound" "make-sound" tariq.id
    "Tariq taps the pavement once with a fingertip. At almost the same moment his pencil slips from his other hand and hits the ground: tap, thump. He looks down, surprised, and leaves it where it fell. Sacha's head turns toward the sounds, but they do not look back. Farah opens her mouth, then waits for Sacha to make a guess."
    "Tariq tapped once and dropped his pencil."
    :after #("begin-round") :reveal #(#(pencil.id street.id))
    :pattern "hear the first sound from ?thing")

   (Beat "guess-two" "guess-two" sacha.id
    "‘Two,’ Sacha says. Their hand finds the wooden counter and slides it from the circle into the square. It gives a little scrape on the pavement. ‘The second was softer, but I heard it.’ Tariq starts to answer, then stops. Farah watches the counter settle and glances at the pencil by Tariq's boot. Sacha is still facing away from the shapes."
    "Sacha guessed two taps and moved the counter to the square."
    :after #("make-sound") :reveal #(#(counter square))
    :pattern "hear the guess from ?thing")

   (Beat "spot-pencil" "spot-pencil" farah.id
    "‘I saw one finger tap,’ Farah says gently. ‘The other sound was the pencil falling.’ Tariq nods. ‘I didn't mean to add it. I thought I had a better grip.’ Sacha laughs once, then asks, ‘So I heard two things, but only one was a tap?’ Farah says yes. She points out that the counter is in the square, where a guess of two belongs."
    "Farah identified the second sound as the falling pencil."
    :after #("guess-two") :pattern "ask ?thing about the second sound")

   (Beat "reset-counter" "reset-counter" sacha.id
    "Sacha reaches back and feels for the counter. ‘Then one belongs in the circle.’ They slide it out of the square and into the circle, following Farah's spoken directions. The scrape is longer this time. ‘I was sure about two taps,’ they say, ‘and I was wrong about what made one sound.’ Tariq waits beside his pencil rather than beginning again."
    "Sacha moved the counter back to the circle."
    :after #("spot-pencil") :reveal #(#(counter circle))
    :pattern "correct the counter with ?thing")

   (Beat "remember-promise" "remember-promise" tariq.id
    "Tariq picks up his pencil and brushes it with his thumb. ‘I was about to tell Sacha to turn around,’ he admits. ‘But I said the listener could choose when to change.’ He keeps the pencil in his own hand. Sacha takes a breath, still facing the hedge. Farah waits without calling another sound; the first half belongs to Sacha until they are ready."
    "Tariq recovered his pencil and remembered the promise."
    :after #("reset-counter") :reveal #(#(pencil.id tariq.id))
    :pattern "remind ?thing of the promise")

   (Beat "change-listener" "change-listener" sacha.id
    "‘I'm ready now,’ Sacha says. They turn, take a moment to see the counter in the circle, and come to stand beside Farah. You face the hedge in their place. ‘My turn to call, yours to listen,’ they say. Tariq starts to lift a hand, then lets Sacha speak first. The pencil stays with him; changing the players has not moved it."
    "Sacha chose to change roles; you are now the listener."
    :after #("remember-promise") :pattern "change the listener with ?thing")

   (Beat "offer-surfaces" "offer-surfaces" tariq.id
    "Tariq speaks so you can hear him without turning. ‘For the answer, you could use my pencil on Farah's card. Or you could tell Sacha what you heard and let them write it on the slate.’ He wants to know which use to lend it for. Farah adds, ‘Choose by sound now. You can turn when it's time to make the mark.’"
    "Tariq offered two ways to record the answer."
    :after #("change-listener") :pattern "consider the answer with ?thing")

   (Beat "choose-visitor" "choose-visitor" tariq.id
    "You choose to make the answer on the card yourself. ‘All right,’ Tariq says. ‘I'll put my pencil beside the card when I lend it to you. Listen to Sacha first, though; don't turn yet.’ Farah moves her hand away from the card, leaving its rough edge clear. Tariq still holds the pencil. A choice is not the same as a handoff."
    "You chose to write on the card."
    :after #("offer-surfaces") :group "answer-choice"
    :pattern "choose the card with ?thing")

   (Beat "lend-visitor" "lend-visitor" tariq.id
    "‘You can use it for the card,’ Tariq says. He lays his pencil across the blank card, where you will be able to reach it after the sound. Its cream wood is pale against the paper. ‘I want it back when we're done, but the answer can stay there.’ You keep facing away. Sacha waits until Tariq's hand is clear before calling."
    "Tariq lent the pencil for your card answer."
    :after #("choose-visitor") :reveal #(#(pencil.id card))
    :pattern "ask ?thing to lend the pencil for the card")

   (Beat "hear-cue" "hear-cue" sacha.id
    "Sacha taps twice, with a small pause between the sounds. ‘That's my call,’ they say, keeping their voice soft. You hear a bird from the hedge after the second tap, but no third tap follows. Farah does not tell you the answer. Tariq waits by the card. Sacha asks you to say the number before turning, so the answer comes from what you heard."
    "Sacha made two taps for you to hear."
    :after #("lend-visitor") :pattern "listen to the card call from ?thing")

   (Beat "trace-visitor" "trace-visitor" tariq.id
    "‘Two,’ you say, and turn. Tariq points to the blank card without touching the pencil. You use it to draw two short lines, then lay it across the card again. The gray marks are close together but separate. Farah leans in. ‘I can see both,’ she says. Sacha taps twice again, matching the marks to the sound you heard."
    "You drew two lines on the card and left the pencil there."
    :after #("hear-cue") :reveal #(#(mark card) #(pencil.id card))
    :pattern "draw the card answer beside ?thing")

   (Beat "visitor-end" "visitor-end" sacha.id
    "Sacha looks from the two lines to you. ‘You got the pause as well as the taps,’ they say. Tariq grins at the small marks and does not pick up his pencil yet. Farah lifts one corner of the card, then lets it rest again so the pencil stays in place. The counter remains in its circle, beside the empty square."
    "The card holds your answer and Tariq's pencil."
    :after #("trace-visitor") :pattern "finish the card round with ?thing")

   (Beat "choose-sacha" "choose-sacha" tariq.id
    "You choose to tell Sacha the answer and let them write it on the slate. ‘That gives me the sound and the pencil,’ Sacha says, pleased. Tariq raises a finger. ‘Only after I lend it to you.’ He smiles, but he keeps the pencil in his hand. Farah says she will leave the slate clear. No mark has been made yet."
    "You chose Sacha to write on the slate."
    :after #("offer-surfaces") :group "answer-choice"
    :pattern "choose the slate with ?thing")

   (Beat "lend-sacha" "lend-sacha" tariq.id
    "Tariq passes his pencil to Sacha. ‘For the slate,’ he says. Sacha takes it carefully and holds it while you face the hedge. ‘I'll call with my free hand,’ they say. Farah shifts her feet so the slate is easy for Sacha to reach. The card stays blank. Tariq watches the pencil change hands, then nods for the game to continue."
    "Tariq lent his pencil to Sacha for the slate."
    :after #("choose-sacha") :reveal #(#(pencil.id sacha.id))
    :pattern "ask ?thing to lend the pencil for the slate")

   (Beat "guide-sacha" "guide-sacha" sacha.id
    "Sacha taps twice, with a little pause in between. You hear the two taps and say, ‘Two short lines, please.’ ‘Two, not one long line?’ Sacha asks. You repeat your answer. They keep hold of Tariq's pencil and wait for your direction to finish; nothing has been drawn yet. Farah stays quiet, letting you give the answer from the sounds."
    "You heard two taps and directed Sacha to make two lines."
    :after #("lend-sacha") :pattern "guide the slate answer with ?thing")

   (Beat "trace-sacha" "trace-sacha" sacha.id
    "‘Go ahead,’ you say. Sacha draws two short lines on the slate with Tariq's pencil, then lays the pencil beside them on the slate. Farah taps twice on the pavement, and you turn to see what Sacha made. The lines are a little uneven, but there are plainly two. Tariq bends to look without taking the pencil away."
    "Sacha drew two lines on the slate and left the pencil there."
    :after #("guide-sacha") :reveal #(#(mark slate) #(pencil.id slate))
    :pattern "invite the slate marks from ?thing")

   (Beat "sacha-end" "sacha-end" farah.id
    "Farah turns the slate a little so Sacha can see the lines beside the pencil. ‘You called and wrote; our listener gave you the answer,’ she says. Sacha smiles at you. Tariq checks that his pencil is not rolling, then lets it rest on the flat slate. The card is still blank, and the wooden counter remains in its circle."
    "The slate holds Sacha's marks and Tariq's pencil."
    :after #("trace-sacha") :pattern "finish the slate round with ?thing")

   (Beat "ear-detail" "ear-detail" sacha.id
    "‘I like the pause between sounds,’ Sacha says. ‘It gives me time to count without someone telling me the number.’ They explain that facing away was their choice for this game. A sound can still come from more than one thing, and they like being able to ask what the others saw. Their voice is soft, but each word reaches you clearly."
    "Sacha explained what they enjoy about listening."
    :after #("set-rules") :pattern "ask ?thing about listening")

   (Beat "pencil-detail" "pencil-detail" tariq.id
    "‘It's a wooden pencil, and it writes,’ Tariq says. ‘I keep it at my desk at home, but I brought it outside for our game.’ He likes its firm grip and the plain cream wood. ‘Please ask me before using it. I can lend it for an answer, but I want to know who is writing and where it will be left.’"
    "Tariq described his pencil and how he lends it."
    :after #("catch-tap") :pattern "ask ?thing about his pencil")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {tariq.id street.id farah.id street.id sacha.id street.id}
  :props {pencil.id tariq.id
          circle street.id square street.id counter circle
          card street.id slate street.id mark None}
  :local {circle (Entity "feature" "chalk circle" #("circle")
                   "A chalk circle on the pavement marks an answer of one.")
          square (Entity "feature" "chalk square" #("square")
                   "A chalk square on the pavement marks an answer of two.")
          counter (Entity "feature" "wooden counter" #("counter")
                    "A small wooden counter, smooth enough to slide.")
          card (Entity "feature" "blank card" #("card")
                 "A card with a rough edge, set out for an answer.")
          slate (Entity "feature" "small slate" #("slate")
                  "A small, smooth slate, set out for an answer.")
          mark (Entity "feature" "pencil marks" #("marks" "lines")
                 "Two short gray lines, close together but separate.")}
  :fixtures [pencil.id circle square counter card slate mark]
  :open-holders {circle "on" square "on" card "on" slate "on"}
  :aliases {tariq.id #("tariq") farah.id #("farah") sacha.id #("sacha")
            pencil.id #("pencil")}
  :answers {"where is the pencil" pencil-place
            "where is the counter" counter-place
            "where are the marks" mark-place
            "who is listening" listener
            "what was the promise" promise
            "who may use the pencil" pencil-plan
            "what was the second sound" first-sound}
  :village v))

(setv common
 #("join the listening game with tariq"
   "agree on the listening promise with sacha"
   "start the round beside farah"
   "where is the pencil"
   "hear the first sound from tariq"
   "where is the pencil"
   "where is the counter"
   "hear the guess from sacha"
   "where is the counter"
   "ask farah about the second sound"
   "where is the counter"
   "correct the counter with sacha"
   "where is the counter"
   "where is the pencil"
   "remind tariq of the promise"
   "where is the pencil"
   "who is listening"
   "change the listener with sacha"
   "who is listening"
   "consider the answer with tariq"))

(setv card-route
 #("who may use the pencil"
   "choose the card with tariq"
   "who may use the pencil"
   "where is the pencil"
   "ask tariq to lend the pencil for the card"
   "where is the pencil"
   "listen to the card call from sacha"
   "where are the marks"
   "where is the pencil"
   "draw the card answer beside tariq"
   "where are the marks"
   "where is the pencil"
   "finish the card round with sacha"))

(setv slate-route
 #("who may use the pencil"
   "choose the slate with tariq"
   "who may use the pencil"
   "where is the pencil"
   "ask tariq to lend the pencil for the slate"
   "where is the pencil"
   "guide the slate answer with sacha"
   "where are the marks"
   "where is the pencil"
   "invite the slate marks from sacha"
   "where are the marks"
   "where is the pencil"
   "finish the slate round with farah"))

(setv walkthroughs
 {"visitor-end" (+ common card-route)
  "sacha-end" (+ common slate-route)})

(setv optional-walkthroughs
 {"visitor-end" (+ common
                   #("ask sacha about listening"
                     "ask tariq about his pencil"
                     "what was the second sound"
                     "what was the promise")
                   card-route)
  "sacha-end" (+ common
                 #("ask tariq about his pencil"
                   "ask sacha about listening"
                   "what was the second sound"
                   "what was the promise")
                 slate-route)})
