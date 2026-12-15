"An edge on Fern Road gives Lena and Ivy a new game."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "lena-amin-pocket-tin")
      lena (v.fact "lena-amin")
      ivy (v.fact "ivy-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      yard (v.fact "fernwick-school-annex-stone-yard"))

(assert (= (tin.attribute "base") "tin"))
(assert (and (= (tin.one "owner") lena.id)
             (tin.allowed? "shift" lena.id)
             (tin.allowed? "lend" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get ivy.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (= (get yard.fields "access") "public")
             (= (get yard.fields "setting") "outside")
             (= (yard.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("lena-amin-pocket-tin" "lena-amin" "ivy-amin"
                     "fernwick-21-fern-road" "fern-road"
                     "fernwick-school-annex-stone-yard")
      mat "tin-game-mat"
      ledge "tin-game-ledge"
      center "tin-game-center"
      edge "tin-game-edge"
      outside "tin-game-outside"
      lena-place "tin-game-lena-place"
      ivy-place "tin-game-ivy-place"
      lena-stone "tin-game-lena-stone"
      ivy-stone "tin-game-ivy-stone"
      sun "tin-game-sun-card")

(defn tin-place [w] (at-item w tin.id))
(defn ivy-stone-place [w] (at-item w ivy-stone))
(defn sun-place [w] (at-item w sun))

(defn game-rule [w]
  (cond
    (in "choose-edge" w.story)
      "The agreed rule counts an edge as a hit and gives the edge the win when both players hit."
    (in "choose-retry" w.story)
      "The agreed rule gives an edge one more throw. If both players then hit, the stone nearer the middle wins."
    (in "dispute" w.story)
      "The old rule says a stone touching the line is a miss. The players have not agreed on a new rule yet."
    (in "set-tin" w.story)
      "Lena and Ivy are using their old rule: a stone touching the line is a miss."
    True
      "Lena and Ivy have not started their game."))

(defn game-winner [w]
  (cond
    (in "edge-card" w.story) "Ivy won under the edge rule. The sun card marks her win."
    (in "retry-card" w.story) "Lena won under the extra throw rule. The sun card marks her win."
    (in "retry-throw" w.story) "Ivy's extra throw missed. Lena has the hit that wins, but the sun card has not moved yet."
    (in "trace-edge" w.story) "Both stones count as hits, and the edge wins their tie. The sun card has not moved yet."
    (in "choose-edge" w.story) "They have chosen the edge rule but have not counted the throws under it yet."
    (in "choose-retry" w.story) "They have chosen an extra throw, but Ivy has not made it yet."
    (in "dispute" w.story) "Under the old rule Lena would win. The players are deciding whether to change the rule for this round."
    True "The round has not been settled."))

(defn line-history [w]
  (cond
    (in "retry-throw" w.story)
      "Ivy's first throw touched the line. Her extra throw went outside it."
    (in "ivy-throw" w.story)
      "Ivy's first throw stopped touching the line; Lena's stopped inside."
    (in "lena-throw" w.story)
      "Lena's throw stopped inside. Ivy has not taken her turn yet."
    True "Neither player has made a throw in the round yet."))

(defn joke-history [w]
  (if (in "joke" w.story)
    "Lena made the tin sound as if it could talk. She tipped out a little stone to show how she did it."
    "Lena's tin has just made a surprising sound; she has not shown you what made it."))

(setv story-type
  (connected-story
    "Lena's Talking Tin"
    road.id
    "‘Help! I'm in a tin!’ says a small voice. Lena Amin holds her tan pocket tin beside the footway on Fern Road, and Ivy Amin looks hard at it. The tin rattles. Lena's mouth is pressed very tight, but her eyes seem to laugh. Ivy has a chalk circle and a sun card ready for a game; she wants to know whether the tin gets a turn too."
    "Find out about the talking tin, then help Lena and Ivy settle a turn they disagree about."
    {"edge-end" #("edge-wins" "The sun card stays at Ivy's place. Lena's tin rests on the ledge.")
     "retry-end" #("retry-wins" "The sun card stays at Lena's place. Ivy's stone rests outside the circle.")}
    #(
      (Beat "joke" "uncover-joke" lena.id
        "‘Let it out!’ Ivy says. Lena shakes the tin once more, then opens it. A little stone rolls onto the mat with a dry click. ‘It was me talking,’ Lena admits, in her ordinary low voice. Ivy bends close to the stone. ‘It can't talk at all?’ Lena tries a tiny voice again; Ivy laughs and tells her to stop."
        "Lena showed Ivy the stone from the talking tin."
        :reveal #(#(ivy-stone mat))
        :pattern "uncover the joke with ?thing")

      (Beat "set-tin" "set-tin" lena.id
        "Lena sets her open tin on the low ledge beside the game. The tan oval catches a little soft light. ‘It can watch,’ she says. Ivy puts her finger on the chalk circle. They each get one stone and one throw. A stone inside is a hit; a stone touching the line is a miss. The sun card will mark the place of the winner."
        "Lena set her tin on the ledge and explained the old rule."
        :after #("joke")
        :reveal #(#(tin.id ledge) #(lena-stone mat))
        :pattern "set the tin with ?thing")

      (Beat "lena-throw" "cast-lena" lena.id
        "Lena crouches at the mat and flicks her stone. It taps the paving, turns once and stops well inside the chalk circle. ‘One hit,’ she says. Ivy puts her face near the line to check, keeping her hands in her lap. ‘It's in,’ she says. Lena sits back on her heels and leaves the stone where it stopped."
        "Lena's first throw landed inside the circle."
        :after #("set-tin")
        :reveal #(#(lena-stone center))
        :pattern "watch ?thing cast")

      (Beat "ivy-throw" "flick-ivy" ivy.id
        "Ivy takes the little stone from the mat and gives it a careful flick. It rolls across the chalk and stops with one edge on the white line. Ivy lifts both hands. ‘In!’ Lena leans forward. ‘On the line. That's a miss.’ Ivy's smile disappears. Neither of them moves the stone; you can see the pale chalk beside its dark edge."
        "Ivy's first throw stopped on the line."
        :after #("lena-throw")
        :reveal #(#(ivy-stone edge))
        :pattern "watch ?thing flick")

      (Beat "dispute" "settle-turn" ivy.id
        "‘I didn't say it had to be all in,’ Ivy says. Lena opens her mouth, then looks at the stone again. ‘I did say the line was a miss. But I said it fast.’ Ivy presses a finger to the mat, away from the stone. ‘I want another way.’ They ask you to help them decide before anyone moves the sun card."
        "Ivy questioned the line rule; both players paused the round."
        :after #("ivy-throw")
        :pattern "settle the turn with ?thing")

      (Beat "compare" "compare-rules" lena.id
        "You lay out two ideas. They could count the line as a hit and let an edge win a tie; that would make Ivy's throw the winner. Or an edge could mean an extra throw, with the nearer stone the winner if both hit. ‘The second one might still be a miss,’ Ivy says. Lena nods. Both agree to use the chosen rule for this round."
        "The players agreed to use either new rule for the round in question."
        :after #("dispute")
        :pattern "compare the rules with ?thing")

      (Beat "sound-detail" "remember-sound" lena.id
        "Lena puts on the tiny voice again. ‘It's dark in here!’ Then she breaks into a smile. ‘I thought Ivy would hear me at once. The stone made a better sound than I expected.’ Ivy tells her the stone sounded like a very small person knocking. Lena tries a soft knock with one finger and asks if that is better. Ivy says it is much worse."
        "Lena explained how she made the tin seem to talk."
        :after #("joke")
        :pattern "ask ?thing about the voice")

      (Beat "tin-detail" "remember-tin" lena.id
        "‘It's my pocket tin,’ Lena says. ‘I brought it from home. I keep things in it, and I asked it to be an actor today.’ She runs a finger around an oval in the air. ‘The edge is round, so it feels nice in my hand.’ Ivy says a good actor should get a bow. Lena gives the tin a small bow without moving it."
        "Lena described her own tin and its part in the joke."
        :after #("set-tin")
        :pattern "ask ?thing about her tin")

      (Beat "line-detail" "remember-line" ivy.id
        "Ivy holds up one finger. ‘I saw white right by my stone. I thought that meant it had reached the circle.’ She spreads her hands as wide as the circle. ‘I didn't think the white was outside.’ Lena says she had meant the whole stone to be past the white. Ivy gives the line a long look, then says, ‘That's a very thin outside.’"
        "Ivy explained what she thought the chalk line meant."
        :after #("dispute")
        :pattern "ask ?thing about the white line")

      (Beat "ivy-wish" "hear-ivy-wish" ivy.id
        "‘I wanted the sun,’ Ivy says, pointing to the card. ‘Not a little sun. That one.’ She says she also wanted Lena to see how close the stone came. Lena says she did see it; she just counted it differently. Ivy looks pleased for a moment, then asks whether close can count. Lena says that is the part they have to decide."
        "Ivy said she wanted the sun card and wanted Lena to notice her throw."
        :after #("dispute")
        :pattern "hear what ?thing wanted")

      (Beat "lena-wish" "hear-lena-wish" lena.id
        "Lena rubs a little chalk from her thumb. ‘I wanted us to know who won without measuring every bit,’ she says. ‘Inside or outside sounded easy when I said it.’ She admits she had not thought about a stone stopping across the line. ‘I like to win too,’ she adds, with a quick smile. ‘I just don't like Ivy thinking I changed the words on her.’"
        "Lena wanted a clear rule as well as a chance to win."
        :after #("dispute")
        :pattern "hear why ?thing chose the line")

      (Beat "edge-test" "test-chalk" ivy.id
        "You point to the two sides of the chalk without touching either stone. Ivy follows your finger from the clear middle to the paving outside. ‘This bit is both,’ she says when you reach the line. Lena looks from your finger to Ivy's face. ‘I thought I could tell you which side,’ she says. ‘I didn't think about the bit between.’"
        "The players noticed that the line itself made a different kind of landing."
        :after #("dispute")
        :pattern "test the chalk with ?thing")

      (Beat "old-rule-detail" "remember-old-rule" lena.id
        "‘I said the line was a miss before Ivy made her throw,’ Lena says. ‘That was the rule I had in my head, not a trick I made up after her turn.’ She pauses. ‘But I can see why she heard something else.’ Ivy says she heard the word inside and watched the stone reach the white. Lena lets her finish without saying no."
        "Lena recalled giving the old rule before Ivy's throw."
        :after #("dispute")
        :pattern "ask ?thing when she said the rule")

      (Beat "sun-detail" "remember-sun" ivy.id
        "The sun card has a broad yellow circle and a short white edge. Ivy says they use it to show who won, not to keep forever. ‘Then we can play again and move it again,’ she says. Lena points out a small bend in one corner from an earlier game. Ivy smooths the corner with her fingertip, leaving the card where it is."
        "Ivy explained that the sun card can mark a different winner in another round."
        :after #("set-tin")
        :pattern "ask ?thing about the sun")

      (Beat "choose-edge" "choose-edge" ivy.id
        "You suggest counting the line as a hit and giving the edge the win when both players hit. Ivy says yes at once. Lena looks at her own stone, then at the line. ‘All right. We said we'd use the new rule for this round.’ She does not move either stone or the card. Ivy waits for you to count the throws with her."
        "The players chose the edge rule; nothing moved."
        :after #("compare")
        :group "tin-game-rule-choice"
        :pattern "count the edge with ?thing")

      (Beat "trace-edge" "trace-edge" ivy.id
        "You trace the chalk beside Ivy's stone with a finger, leaving the stone alone. Lena's stone is inside, so it is a hit. Ivy's touches the line, so under the new rule it is a hit too. ‘And the edge wins the tie,’ Lena says. Ivy lets out a loud breath. The sun card still lies between their places, waiting to be moved."
        "The new edge rule made Ivy the winner of the tied hits."
        :after #("choose-edge")
        :pattern "trace the edge with ?thing")

      (Beat "edge-card" "slide-ivy-sun" ivy.id
        "Ivy points to her place and you slide the sun card across the mat to it. The card catches on a little bit of chalk, then comes free. ‘Mine for this round!’ Ivy says. Lena watches the yellow circle stop beside Ivy's place. The stones stay where they landed, one inside and one on the line, so both players can still see the throws."
        "The visitor moved the sun card to Ivy's place."
        :after #("trace-edge")
        :reveal #(#(sun ivy-place))
        :pattern "slide the sun to ?thing")

      (Beat "edge-end" "finish-edge" lena.id
        "Lena gives Ivy a small bow, just as Ivy asked her to bow to the tin. ‘You beat me with the line I thought would beat you.’ Ivy gives a bow back, nearly putting her nose on the mat. Lena laughs. She leaves her tin on the ledge and asks Ivy to think of a new voice for it before their next game."
        "Ivy won the round under the edge rule."
        :after #("edge-card")
        :pattern "finish the edge round with ?thing")

      (Beat "choose-retry" "choose-retry" lena.id
        "You suggest giving a stone on the line one more throw. If both players then have a hit, the one nearer the middle wins. Lena agrees. Ivy looks at her stone and says, ‘I could miss.’ ‘Yes,’ Lena says, ‘or you could get closer than me.’ Ivy chooses to try. The stone and the sun card stay where they are for now."
        "The players chose the extra throw rule; nothing moved."
        :after #("compare")
        :group "tin-game-rule-choice"
        :pattern "offer a retry to ?thing")

      (Beat "retry-throw" "retry-ivy" ivy.id
        "Ivy picks up her stone and flicks it again. This time it skips across the circle, passes over the far line and stops outside. ‘Oh,’ she says. She had aimed harder because she wanted to reach the middle, but the stone went too far. Lena's stone is still inside. Under their new rule Lena has the only hit and wins."
        "Ivy's extra throw landed outside, leaving Lena with the hit that wins."
        :after #("choose-retry")
        :reveal #(#(ivy-stone outside))
        :pattern "watch ?thing retry")

      (Beat "retry-card" "slide-lena-sun" lena.id
        "Lena points to her place and you slide the sun card across the mat to it. Ivy watches the yellow circle stop. ‘I wanted to hit the middle,’ she says. ‘I know,’ Lena answers. ‘You can try that again in the next round.’ Ivy's stone remains outside the circle, and Lena's remains inside, where the two throws can still be seen."
        "The visitor moved the sun card to Lena's place."
        :after #("retry-throw")
        :reveal #(#(sun lena-place))
        :pattern "slide the sun toward ?thing")

      (Beat "retry-end" "finish-retry" ivy.id
        "Ivy studies the stone beyond the chalk, then makes the tiny voice from Lena's joke. ‘Help! I've gone too far!’ Lena laughs so hard she has to sit down. ‘I'll give you a turn at being the tin next time,’ she says. Ivy shakes her head. ‘I'll be the stone. The stone gets to go out.’"
        "Lena won after Ivy's extra throw missed."
        :after #("retry-card")
        :pattern "finish the retry round with ?thing")
      )
    :rooms [road.id yard.id home.id]
    :closed [home.id]
    :cast {lena.id road.id ivy.id road.id}
    :props {tin.id lena.id
            mat road.id ledge road.id center road.id edge road.id
            outside road.id lena-place road.id ivy-place road.id
            lena-stone None ivy-stone None sun mat}
    :local {mat (Entity "feature" "the game mat" #("mat")
                        "A small mat lies beside the footway.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                          "A low, flat ledge stands beside the game.")
            center (Entity "feature" "the circle middle" #("middle")
                           "The paving inside the chalk circle.")
            edge (Entity "feature" "the chalk line" #("line")
                         "A white chalk line goes around the circle.")
            outside (Entity "feature" "the outside paving" #("outside")
                            "Paving beyond the chalk circle.")
            lena-place (Entity "feature" "Lena's place" #("lena place")
                               "A place at one side of the mat.")
            ivy-place (Entity "feature" "Ivy's place" #("ivy place")
                              "A place at the other side of the mat.")
            lena-stone (Entity "item" "Lena's stone" #("lena stone")
                               "A small stone for Lena's throw.")
            ivy-stone (Entity "item" "Ivy's stone" #("ivy stone" "little stone")
                              "A little dark stone, small enough to rattle in the tin.")
            sun (Entity "item" "the sun card" #("sun card" "sun")
                        "A card with a broad yellow sun and one bent corner.")}
    :fixtures [tin.id mat ledge center edge outside lena-place ivy-place
               lena-stone ivy-stone sun]
    :open-holders {mat "on" ledge "on" center "on" edge "on"
                   outside "on" lena-place "on" ivy-place "on"}
    :aliases {lena.id #("lena") ivy.id #("ivy") tin.id #("tin" "pocket tin")}
    :answers {"where is lenas tin" tin-place
              "where is ivys stone" ivy-stone-place
              "where is the sun card" sun-place
              "what is the rule" game-rule
              "who wins" game-winner
              "what happened on the line" line-history
              "how did the tin talk" joke-history}
    :village v))

(setv common
  #("uncover the joke with lena"
    "set the tin with lena"
    "watch lena cast"
    "watch ivy flick"
    "settle the turn with ivy"
    "compare the rules with lena"))

(setv walkthroughs
  {"edge-end"
     (+ common #("count the edge with ivy"
                 "trace the edge with ivy"
                 "slide the sun to ivy"
                 "finish the edge round with lena"))
   "retry-end"
     (+ common #("offer a retry to lena"
                 "watch ivy retry"
                 "slide the sun toward lena"
                 "finish the retry round with ivy"))})

(setv longer
  #("uncover the joke with lena"
    "ask lena about the voice"
    "set the tin with lena"
    "ask lena about her tin"
    "ask ivy about the sun"
    "watch lena cast"
    "watch ivy flick"
    "settle the turn with ivy"
    "ask ivy about the white line"
    "hear what ivy wanted"
    "hear why lena chose the line"
    "test the chalk with ivy"
    "ask lena when she said the rule"
    "compare the rules with lena"))

(setv optional-walkthroughs
  {"edge-end"
     (+ longer #("count the edge with ivy"
                 "trace the edge with ivy"
                 "slide the sun to ivy"
                 "finish the edge round with lena"))
   "retry-end"
     (+ longer #("offer a retry to lena"
                 "watch ivy retry"
                 "slide the sun toward lena"
                 "finish the retry round with ivy"))})
