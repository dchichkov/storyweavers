"A joke gives a rehearsal two ways to begin again."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      dish (v.fact "rose-bend-milk-kiosk-kit-change-dish")
      kiosk (v.fact "rose-bend-milk-kiosk")
      street (v.fact "rose-bend")
      tari (v.fact "tari-day")
      farah (v.fact "farah-bakr"))

(assert (= (dish.one "owner") kiosk.id))
(assert (and (= (dish.attribute "base") "clay")
             (= (get dish.fields "slot") "hook")))
(assert (dish.allowed? "shift" tari.id))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (kiosk.one "street") street.id)
             (= (street.attribute "access") "open")
             (in farah.id (kiosk.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("rose-bend-milk-kiosk-kit-change-dish"
                     "rose-bend-milk-kiosk" "rose-bend"
                     "tari-day" "farah-bakr")
      stand "rose-joke-low-stand"
      board "rose-joke-cue-board"
      card "rose-joke-cue-card"
      cloth "rose-joke-folded-cloth"
      lid "rose-joke-tin-lid")

(defn dish-place [w] (at-item w dish.id))
(defn card-place [w] (at-item w card))
(defn cloth-place [w] (at-item w cloth))
(defn lid-place [w] (at-item w lid))

(defn missed-line [w]
  (cond
    (in "soft-test" w.story)
      "Earlier, the sharp clink covered Farah's line. In the later test, she heard the soft tap and spoke after it."
    (in "card-test" w.story)
      "Earlier, the sharp clink covered Farah's line. In the later test, she watched the card and spoke after the cue."
    (in "hand-pause" w.story)
      "The sharp clink covered Farah's line. Afterward, a raised hand gave her time to say it."
    (in "clink" w.story)
      "The sharp clink covered the end of Farah's line. She has not tried it with a pause yet."
    True "Farah has not yet tried her line with Tari's clink."))

(defn chosen-plan [w]
  (cond
    (in "soft-end" w.story)
      "The dish rests on the cloth. Farah and Tari have tried a soft tap before her line."
    (in "card-end" w.story)
      "The card is on the cue board. Farah and Tari have tried a silent cue before her line."
    (in "shift-dish" w.story)
      "Tari has set the dish on the cloth for a soft tap."
    (in "spread-cloth" w.story)
      "The cloth is spread on the stand. Tari has not yet shifted the dish onto it."
    (in "choose-soft" w.story)
      "The visitor chose a soft tap. The cloth and dish have not been moved for it yet."
    (in "slide-card" w.story)
      "The visitor set the card on the cue board for a silent cue."
    (in "choose-card" w.story)
      "The visitor chose a silent cue. The card is still on the stand."
    (in "offer-ways" w.story)
      "A silent card and a soft tap are both possible. Neither has been chosen."
    True "Farah and Tari have not yet settled on a cue."))

(defn visitor-action [w]
  (cond
    (in "spread-cloth" w.story)
      "You spread the cloth on the stand for Tari."
    (in "slide-card" w.story)
      "You moved the cue card onto the board."
    (in "hand-pause" w.story)
      "You raised your hand to give Farah a pause."
    (in "answer-farah" w.story)
      "You told Farah what you heard."
    True "You have not yet answered Farah."))

(setv story-type
  (connected-story
    "Tari's Tin Lid and Farah's Line"
    street.id
    "A sharp rattle breaks off Farah's first line. She turns so quickly that Tari nearly laughs before he can hide his hand. ‘A cart?’ she asks. ‘On this quiet bend?’ Tari brings his hand from behind his back, but keeps the little thing in it closed. He and Farah are practising a short spoken piece outside the shut milk kiosk. Farah wants the words to carry; Tari wants an audience to have a good surprise. A cream clay dish rests on a low stand beside them. Tari brought it out from the kiosk's hook."
    "Help Farah and Tari make a cue that leaves room for Farah's line."
    {"card-end" #("silent-cue" "The card stays on the cue board, ready for another silent start.")
     "soft-end" #("soft-cue" "The dish stays on the cloth, ready for another soft start.")}
    #(
      (Beat "answer-farah" "answer-farah" farah.id
        "‘Did you hear a cart?’ Farah asks. You tell her you heard a rattle, but no wheels. She looks at Tari's closed hand. ‘Then the cart has only one hand and a very wide smile.’ Tari opens his mouth to answer, thinks better of it, and holds the hand behind him again. Farah waits for him to show what he has."
        "The visitor distinguished the rattle from a cart."
        :pattern "answer ?thing about the sound")

      (Beat "show-lid" "show-lid" tari.id
        "Tari opens his hand. A little tin lid gleams in the soft light. ‘I shook this. I thought you'd turn, and then I'd say the cart was late.’ Farah gives him a long look. He sets the lid on the low stand beside the dish and the card. ‘I did turn,’ she says. ‘I also forgot my next word.’"
        "Tari showed the lid and set it on the stand."
        :after #("answer-farah")
        :reveal #(#(lid stand))
        :pattern "ask ?thing to show the lid")

      (Beat "hear-piece" "hear-piece" farah.id
        "Farah faces the open street and tries the beginning again. Her warm voice makes the short words easy to follow: ‘Wait for me at the bend.’ Tari answers, ‘I'll be there before the milk.’ She stops and smiles despite herself. ‘That's the bit I like,’ he says. Farah wants the last words to be heard as well as the joke."
        "Farah and Tari tried the opening words."
        :after #("show-lid")
        :pattern "hear the opening with ?thing")

      (Beat "clink" "clink" tari.id
        "Tari taps the lid against the dish as Farah starts her next line. The hard little clink comes just as she says ‘at the bend’; the last word is lost. He had thought the sound would fit between their voices. Farah stops. ‘It didn't wait for me at all.’ Tari sets the lid back on the stand and looks at the dish."
        "Tari's clink covered the end of Farah's line."
        :after #("hear-piece")
        :pattern "try the clink with ?thing")

      (Beat "find-word" "find-word" farah.id
        "‘Bend,’ Farah says, slowly this time. ‘That was the word under the clink.’ She says the whole line again without a sound beside it. Tari nods, then taps his own knee rather than the dish. ‘I heard it that time. I was listening for my turn instead of yours.’ Farah asks you to help them find a little space between the two."
        "Farah named the word the clink covered."
        :after #("clink")
        :pattern "recover the word with ?thing")

      (Beat "hand-pause" "hand-pause" farah.id
        "You raise a hand and let it fall before Farah begins. She waits for the movement to finish, then says her line. Tari keeps still until she has reached ‘bend’. ‘There,’ she says. ‘I could see when to start, and you could hear the whole thing.’ Tari likes the pause, but wants a cue the two of them can use again."
        "The visitor's hand gave Farah a clear pause."
        :after #("find-word")
        :pattern "give a hand cue to ?thing")

      (Beat "offer-ways" "offer-ways" tari.id
        "Tari points to the card on the stand. ‘We could set that on the cue board. A hand can point to it without making a sound.’ Farah touches the folded cloth. ‘Or put the dish on this and try a softer tap first.’ Tari can shift the kiosk's dish himself. They ask you to choose which way to try; nothing moves yet."
        "Tari and Farah offered a silent card or a softer tap."
        :after #("hand-pause")
        :pattern "weigh the two cues with ?thing")

      (Beat "choose-card" "choose-card" farah.id
        "You choose the silent card. Farah nods toward the cue board, where she can see it without turning away from Tari. ‘Let's give the words their own space,’ she says. Tari looks a little sorry to lose his clink, but he agrees to point instead. The card remains on the stand until you move it; the dish and lid remain beside it."
        "The visitor chose the card without moving it."
        :after #("offer-ways") :group "cue-choice"
        :pattern "choose the silent cue with ?thing")

      (Beat "slide-card" "slide-card" board
        "You lift the card from the low stand and set it on the cue board. Its plain face shows clearly against the wood. Farah steps where she can see both the card and Tari's hand. Tari points, then stops himself from speaking over the gesture. ‘A whole turn just for a finger,’ he says. Farah laughs. ‘A short turn will do.’"
        "The visitor moved the card from the stand to the board."
        :after #("choose-card")
        :reveal #(#(card board))
        :pattern "slide the cue card onto ?thing")

      (Beat "card-rehearse" "card-rehearse" farah.id
        "Farah tries watching the card while Tari stands beside it. He points, lets his hand fall, and waits. She begins on the fall of his hand, not while it is still moving. Her voice reaches the end of the line. ‘I can look at you again as soon as I start,’ she says. Tari asks for one more try without speaking first."
        "Farah found a start after the pointing hand fell."
        :after #("slide-card")
        :pattern "rehearse the silent start with ?thing")

      (Beat "card-test" "card-test" tari.id
        "Tari points to the card and lowers his hand. This time he does not add a sound. Farah says, ‘Wait for me at the bend,’ and he answers only after her last word. The street stays quiet around their voices. ‘I nearly said my line too soon,’ he admits. ‘The card gave me somewhere to put my hand while I waited.’"
        "The silent cue left Farah's line clear."
        :after #("card-rehearse")
        :pattern "test the pointing hand with ?thing")

      (Beat "card-end" "card-end" farah.id
        "Farah looks from the card to Tari. ‘Once more when someone comes by,’ she says. Tari gives a small bow to the empty stretch of pavement, then catches her eye and holds his hand still. The card remains on the board; the clay dish and tin lid remain on the stand. Farah begins to find her place in the words again."
        "Farah and Tari kept the silent cue ready."
        :after #("card-test")
        :pattern "leave the silent cue ready with ?thing")

      (Beat "choose-soft" "choose-soft" tari.id
        "You choose the softer tap. Tari smiles. ‘A sound can have a turn too,’ he says. Farah agrees to listen for it before she speaks, rather than through her line. The cloth is still folded on the cue board, and the dish is still on the stand. Tari asks you to spread the cloth first; he will handle the dish himself."
        "The visitor chose a soft tap without moving anything."
        :after #("offer-ways") :group "cue-choice"
        :pattern "choose the soft cue with ?thing")

      (Beat "spread-cloth" "spread-cloth" stand
        "You lift the folded cloth from the cue board and spread it across a clear part of the low stand. One corner curls up, so you smooth it with your palm. The dish is still beside the cloth, not on it. Tari watches the edge of the stand. ‘There's room,’ he says. Farah leans close enough to see what he means."
        "The visitor spread the cloth on the stand."
        :after #("choose-soft")
        :reveal #(#(cloth stand))
        :pattern "spread the cloth on ?thing")

      (Beat "shift-dish" "shift-dish" tari.id
        "Tari lifts the small clay dish and sets it on the spread cloth. The cream edge is easy to see against the fabric. He keeps the lid on the bare part of the stand for now. ‘No need to shake it this time,’ he says. Farah asks him to tap before she begins, and to let the sound end before he answers."
        "Tari shifted the kiosk dish onto the cloth."
        :after #("spread-cloth")
        :reveal #(#(dish.id cloth))
        :pattern "ask ?thing to shift the dish")

      (Beat "soft-test" "soft-test" tari.id
        "Tari picks up the lid, touches it gently to the dish, and sets it back on the stand. The small tap is softer than his first clink. Farah waits until it ends, then speaks her whole line. ‘I heard the tap and the word bend,’ she says. Tari grins. ‘I wanted the sound to surprise you. I didn't mean to lose your word.’"
        "The soft tap ended before Farah spoke."
        :after #("shift-dish")
        :pattern "test the softer tap with ?thing")

      (Beat "soft-end" "soft-end" farah.id
        "Farah asks Tari for the same little tap when they try the piece for someone passing. ‘Then let me have the next sound,’ she says. ‘My voice.’ Tari places a finger beside the lid but does not pick it up yet. The dish stays on the cloth. Farah takes a breath, and both of them wait for a listener."
        "Farah and Tari kept the soft cue ready."
        :after #("soft-test")
        :pattern "leave the soft cue ready with ?thing")

      (Beat "dish-detail" "dish-detail" tari.id
        "Tari points out the round edge and plain cream face of the dish. ‘It belongs to the milk kiosk. I'm allowed to shift it, so I brought it out for our little rehearsal.’ He runs a finger above the edge without striking it. ‘It's light, but I don't want to send it off the stand for the sake of a joke.’"
        "Tari explained his connection to the kiosk dish."
        :after #("show-lid")
        :pattern "ask ?thing about the clay dish")

      (Beat "joke-detail" "joke-detail" tari.id
        "‘I wanted Farah to look for a cart that wasn't there,’ Tari says. ‘I didn't think she'd lose her place.’ He gives an easy lift of his shoulders, but his smile is smaller now. ‘The lid made a better cart than I expected. Next time I want her to hear the words after the surprise, not have to search for them.’"
        "Tari explained the joke and its unexpected result."
        :after #("show-lid")
        :pattern "ask ?thing why he rattled")

      (Beat "word-detail" "word-detail" farah.id
        "Farah says the lost word was ‘bend’. ‘I knew what I meant to say. The clink came over it, and I couldn't tell whether anyone else had heard it.’ She repeats the word with a quiet smile. ‘It's a very small word, but without it we're waiting somewhere else.’ She is talking about the earlier clink, not a later try."
        "Farah explained why the covered word mattered."
        :after #("find-word")
        :pattern "ask ?thing about the lost word")

      (Beat "listener-detail" "listener-detail" farah.id
        "‘A listener can't see the words in my head,’ Farah says. ‘I want someone standing over there to hear where the line ends before Tari answers.’ She points to the open pavement, then lowers her hand. ‘He can still be funny. I only want the funny part to have enough room to arrive.’ Tari gives her a quick nod."
        "Farah described what she wants a listener to hear."
        :after #("hear-piece")
        :pattern "ask ?thing about a listener")
    )
    :rooms [street.id kiosk.id]
    :closed [kiosk.id]
    :cast {tari.id street.id farah.id street.id}
    :props {dish.id stand
            stand street.id board street.id
            card stand cloth board lid tari.id}
    :local
      {stand (Entity "feature" "the low stand" #("low stand" "stand")
               "A small stand set out for the rehearsal.")
       board (Entity "feature" "the cue board" #("cue board" "board")
               "A small wooden board facing the place where Farah speaks.")
       card (Entity "feature" "the cue card" #("cue card" "card")
              "A plain card large enough for Farah to see.")
       cloth (Entity "feature" "the folded cloth" #("folded cloth" "cloth")
               "A soft cloth for the rehearsal.")
       lid (Entity "feature" "the tin lid" #("tin lid" "lid")
             "A small tin lid, bright along its edge.")}
    :fixtures [dish.id stand board card cloth lid]
    :open-holders {stand "on" board "on" cloth "on"}
    :aliases {tari.id #("tari") farah.id #("farah") dish.id #("change dish" "dish")}
    :answers {"where is the change dish" dish-place
              "where is the cue card" card-place
              "where is the cloth" cloth-place
              "where is the tin lid" lid-place
              "what did farah miss" missed-line
              "what is the plan" chosen-plan
              "what has the visitor done" visitor-action}
    :village v))

(setv dish-question #("where is the change dish")
      common
      (+ #("answer farah about the sound")
         dish-question
         #("ask tari to show the lid")
         dish-question
         #("hear the opening with farah"
           "try the clink with tari"
           "recover the word with farah"
           "give a hand cue to farah"
           "weigh the two cues with tari")))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose the silent cue with farah")
      dish-question
      #("slide the cue card onto cue board")
      dish-question
      #("rehearse the silent start with farah"
        "test the pointing hand with tari"
        "leave the silent cue ready with farah"))
   "soft-end"
   (+ common
      #("choose the soft cue with tari")
      dish-question
      #("spread the cloth on low stand")
      dish-question
      #("ask tari to shift the dish")
      dish-question
      #("test the softer tap with tari"
        "leave the soft cue ready with farah"))})

(setv optional-walkthroughs
  {"card-end"
   (+ #("answer farah about the sound")
      dish-question
      #("ask tari to show the lid")
      dish-question
      #("ask tari about the clay dish"
        "ask tari why he rattled"
        "hear the opening with farah"
        "ask farah about a listener"
        "try the clink with tari"
        "recover the word with farah"
        "ask farah about the lost word"
        "give a hand cue to farah"
        "weigh the two cues with tari"
        "choose the silent cue with farah")
      dish-question
      #("slide the cue card onto cue board")
      dish-question
      #("rehearse the silent start with farah"
        "test the pointing hand with tari"
        "leave the silent cue ready with farah"))})
