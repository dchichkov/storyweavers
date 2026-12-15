"Two new rules for a turn they disagree about on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rope (v.fact "aki-kish-jump-rope")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      board "rope-turn-board"
      card "rope-turn-card"
      counter "rope-turn-counter"
      aki-side "rope-turn-aki-side"
      hana-side "rope-turn-hana-side")

(assert (= (rope.attribute "base") "cotton"))
(assert (= (rope.one "owner") aki.id))
(assert (rope.allowed? "lend" aki.id))
(assert (= (get aki.fields "pronouns") "they"))
(assert (= (get home.fields "access") "family"))

(setv entry-room road.id
      anchor-facts #("aki-kish-jump-rope" "aki-kish" "hana-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(defn rope-place [w]
  (+ (at-item w rope.id)
     (cond
       (= (.get w.positions rope.id) hana.id)
       " Aki has lent it to Hana for this game."
       (= (.get w.positions rope.id) aki-side)
       " Aki placed it there after the game."
       (= (.get w.positions rope.id) hana-side)
       " Aki agreed that it could rest there after the game."
       True " It belongs to Aki; a loan needs their agreement.")))

(defn disputed-turn [w]
  (if (in "hear-hana" w.story)
    "Aki said their fourth landing came before the rope caught. Hana saw the boot and rope meet so close together that she called the turn over at three. Both saw the catch; they disagree about that landing."
    "Aki says the fourth landing came before the catch. Hana has not yet told you what she saw."))

(defn rule-state [w]
  (cond
    (in "choose-landing" w.story)
    "The new landing rule counts a landing when the boot and rope meet together. A tie is decided by one short run each."
    (in "choose-retry" w.story)
    "The extra run rule keeps the old count for the turn they disagree about, then gives each player one more run. Each player's higher run counts."
    (in "offer-rules" w.story)
    "The choices are to count a simultaneous landing and break a tie, or to keep the old count and give each player one extra run. No rule has been chosen yet."
    True
    "The old rule ends a run when the rope catches; a swing with a catch does not count. The children have not yet agreed on a replacement."))

(defn score-state [w]
  (cond
    (in "landing-end" w.story)
    "The landing rule made the first score four each. In the tie break Hana landed one and Aki landed two, so Aki won."
    (in "landing-aki" w.story)
    "The landing rule made the first score four each. Hana's tie break was one and Aki's was two; the winner has not yet been marked."
    (in "landing-hana" w.story)
    "The landing rule made the first score four each. Hana has landed one in the tie break; Aki has not yet taken their tie-break run."
    (in "choose-landing" w.story)
    "The landing rule makes the first score four each. Neither tie-break run has been completed."
    (in "retry-end" w.story)
    "With the extra run rule Aki's better run was three and Hana's was five, so Hana won."
    (in "retry-hana" w.story)
    "Aki's extra run was two, leaving their better run at three. Hana's extra run was five, better than her first four; the winner has not yet been marked."
    (in "retry-aki" w.story)
    "Aki's extra run was two, leaving their better run at three. Hana's first run was four; she has not yet completed her extra run."
    (in "choose-retry" w.story)
    "The first score still stands at three for Aki and four for Hana. Neither extra run has been completed."
    True
    "Under the old rule the score they disagree about is Aki three, Hana four. Aki does not agree that three describes their landing."))

(defn card-state [w]
  (if (in "mark-turn" w.story)
    (+ "The card is on the score board. " (score-state w))
    "Hana has the card. It is not on the score board yet."))

(defn winner-state [w]
  (cond
    (in "landing-end" w.story)
    "Aki won the tie break. The counter and rope are on Aki's side."
    (in "retry-end" w.story)
    "Hana won on her higher extra run. The counter and rope are on Hana's side."
    True
    "No winner has been marked for the new game yet."))

(defn counter-place [w]
  (+ (at-item w counter)
     " The counter is the small marker for the winner, not the score itself."))

(setv story-type
  (connected-story
    "The Landing and the Catch" road.id
    "‘Four!’ says Aki. ‘Three,’ says Hana, at exactly the same time. The gray rope has caught against Aki's boot on the paved edge of Long Paddock. Aki holds both handles, looking at the spot where they landed. Hana holds a small score card. She saw the rope touch the boot; Aki says the landing came first. Under their old rule a caught swing does not count, so Hana has four and Aki has three. Aki wants that landing recognized. Hana wants a rule both of them can use without having to guess which sound came first. They ask you to listen, mark the score they disagree about, and choose a new rule before they play it out. There is room beside the grass verge for their short game."
    "Help Aki and Hana settle on a new rule, play under it, and mark its winner."
    {"landing-end" #("landing-winner"
                      "The counter rests on Aki's side after the tie break.")
     "retry-end" #("retry-winner"
                    "The counter rests on Hana's side after the extra runs.")}
    #(
      (Beat "listen-aki" "listen-aki" aki.id
        "Aki holds the rope still, its gray cotton slack between their boots. ‘My foot was down. Then it caught,’ they say softly. They tap the paving once with a toe, then look at Hana. ‘If the landing counts, we're even. I don't want a point just because I say so; I want you to know what I thought happened.’"
        "Aki described the landing they disagree about."
        :pattern "listen to ?thing about the landing")

      (Beat "hear-hana" "hear-hana" hana.id
        "Hana presses the card against her palm. ‘I heard one sound, not two. I called it a catch,’ she says in a low voice. ‘That leaves me ahead, but I can't tell you which touched first.’ She bends to show the narrow space between boot and rope. Aki watches her fingers and nods; neither changes the score yet."
        "Hana described why she called the catch."
        :after #("listen-aki")
        :pattern "hear ?thing describe the catch")

      (Beat "test-sound" "test-sound" board
        "You tap the edge of the board and the paving almost together. The two little sounds seem to join, even when Hana watches your hands. She tries next, and Aki guesses the wrong order. ‘That won't settle what happened before,’ Aki says, with a quick smile. ‘But it might help us decide what to do when it's that close.’"
        "The sound test made the close timing hard to distinguish."
        :after #("hear-hana")
        :pattern "test the sounds beside ?thing")

      (Beat "mark-turn" "mark-turn" hana.id
        "Hana offers you the score card. You write Aki's three and Hana's four under the old rule, with a small circle around Aki's fourth landing, which they disagree about, then set the card on the board. Hana keeps the pencil. ‘There,’ she says. ‘We can see the count and the question at once.’ Aki reads it without rubbing the circle out."
        "The visitor marked the score they disagree about and placed the card on the board."
        :after #("test-sound")
        :reveal #(#(card board))
        :pattern "mark the disputed score with ?thing")

      (Beat "offer-rules" "offer-rules" aki.id
        "Aki suggests counting a landing when boot and rope meet together; if the score is tied, each person gets a short run to break the tie. Hana suggests keeping the old count but giving each person one extra run, with the better run counting. ‘You choose,’ she tells you. Aki agrees. The card and counter stay where they are while you decide."
        "Aki and Hana offered two new rules and accepted the visitor's choice."
        :after #("mark-turn")
        :pattern "compare the new rules with ?thing")

      (Beat "choose-landing" "choose-landing" aki.id
        "You choose Aki's landing rule. A simultaneous landing counts, so Aki's circled landing becomes four and the first score is level with Hana's four. Hana adds the count to the card. ‘Then we need the tie break,’ she says. Aki agrees that each will have one short run. Nobody has moved the rope or the counter for that run yet."
        "The visitor chose the landing rule, making the first score a tie."
        :after #("offer-rules") :group "rope-turn-rule"
        :pattern "choose the landing rule with ?thing")

      (Beat "landing-lend" "landing-lend" aki.id
        "Aki offers Hana the handles for the first run to break the tie. ‘Just for this game,’ they say. Hana accepts the loan and draws the cotton cord into a shallow curve on the paving. Its light gray line lies clear of the card. You stand beside the board, ready to count each landing rather than the sound of the rope."
        "Aki lent the rope to Hana for her tie-break run."
        :after #("choose-landing")
        :reveal #(#(rope.id hana.id))
        :pattern "arrange the tie break with ?thing")

      (Beat "landing-hana" "landing-hana" hana.id
        "Hana swings once and lands. On the next swing the rope catches before her boot reaches the paving, so that second swing cannot count even under the new rule. ‘One,’ you call. She laughs at her own quick start and offers the handles back to Aki. Hana adds her one to the card before Aki takes a turn."
        "Hana landed one in the tie break and returned the rope to Aki."
        :after #("landing-lend")
        :reveal #(#(rope.id aki.id))
        :pattern "count the tie break for ?thing")

      (Beat "landing-aki" "landing-aki" aki.id
        "Aki turns the rope carefully. One landing, then another: the handles stop with the cotton cord behind their boots. ‘Two,’ you call, and Hana writes it next to her one. Aki's quick smile returns. The tie is broken, although the counter has not been placed on either side yet. Aki keeps hold of their rope."
        "Aki landed two in the tie break, ahead of Hana's one."
        :after #("landing-hana")
        :pattern "count the landing run for ?thing")

      (Beat "landing-end" "landing-end" board
        "You slide the counter from the board onto Aki's side. Aki lays the rope beside it, its handles together, and Hana reads the card aloud: ‘Four each, then one and two. Aki wins.’ Aki points at the circled landing. ‘That little bit made the tie,’ they say. Hana grins. ‘And your two made the difference after it.’"
        "Aki won under the landing rule; the counter and rope rest on Aki's side."
        :after #("landing-aki")
        :reveal #(#(counter aki-side) #(rope.id aki-side))
        :pattern "award the landing game at ?thing")

      (Beat "choose-retry" "choose-retry" hana.id
        "You choose Hana's extra run rule. The old count stays at Aki three and Hana four, but each player gets one more run and keeps the higher result. Hana writes a space for each extra run on the card. ‘Even if mine is worse?’ Aki asks. ‘Even then,’ she says. The rope and counter have not moved for the extra runs yet."
        "The visitor chose the extra run rule; the old score remains for comparison."
        :after #("offer-rules") :group "rope-turn-rule"
        :pattern "choose the retry rule with ?thing")

      (Beat "retry-aki" "retry-aki" aki.id
        "Aki starts with the rope already in their hands. They land twice, then the cord catches before the next landing. ‘Two, not three,’ you say. Aki makes a face, but Hana points to the first column: their higher run is still three. She writes the two in the extra run space. Aki keeps the handles while she finishes writing."
        "Aki's extra run was two, so their better run remains three."
        :after #("choose-retry")
        :pattern "count the retry for ?thing")

      (Beat "retry-lend" "retry-lend" aki.id
        "Aki offers the handles to Hana. ‘Your turn, and you can use my rope for it,’ they say. Hana accepts the loan and gives the gray cord a gentle shake; it settles in a curve on the paving. She looks at the four already on the card. ‘I want five,’ she says, then waits for your count."
        "Aki lent the rope to Hana for her extra run."
        :after #("retry-aki")
        :reveal #(#(rope.id hana.id))
        :pattern "arrange the retry with ?thing")

      (Beat "retry-hana" "retry-hana" hana.id
        "Hana swings steadily: one, two, three, four. Aki calls the fifth landing with you, and Hana stops the rope before another swing. ‘Five!’ she says, a little out of breath. She writes it on the card beside her first four. Her better run is five; Aki's is three. Hana still holds the borrowed handles."
        "Hana's extra run was five, making her better run higher than Aki's."
        :after #("retry-lend")
        :pattern "count the second run for ?thing")

      (Beat "retry-end" "retry-end" board
        "You slide the counter from the board onto Hana's side. Aki says the rope may rest there beside it; Hana lays the handles down and leaves the cord in a loose curve. ‘Three and five,’ she reads from the card. ‘Hana wins,’ Aki says, then points to their own two. ‘I'm glad the better run was the one we kept.’"
        "Hana won under the extra run rule; the counter and rope rest on Hana's side."
        :after #("retry-hana")
        :reveal #(#(counter hana-side) #(rope.id hana-side))
        :pattern "award the retry game at ?thing")

      (Beat "ask-ownership" "ask-ownership" aki.id
        "Aki points to the gray cord. ‘It's mine. I brought it outside, and I can lend it for the game,’ they say. ‘Please ask me rather than taking it.’ Hana says she is happy to use it when Aki offers. Aki adds that the cotton is light enough for them to carry, and shows you one round handle."
        "Aki explained that the rope is theirs to lend."
        :after #("listen-aki")
        :pattern "ask ?thing about lending the rope")

      (Beat "ask-witness" "ask-witness" hana.id
        "Hana remembers the turn they disagree about by the sound: one short tap, too close for her to separate the boot from the rope. ‘I called three straight away,’ she says. ‘Aki called four. I thought my call was the only possible one until they told me what they felt.’ She touches the circle on the card, leaving the writing clear."
        "Hana recalled her first call and Aki's different account."
        :after #("mark-turn")
        :pattern "ask ?thing about her first call")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {aki.id road.id hana.id road.id}
    :props {rope.id aki.id
            board road.id
            card hana.id
            counter board
            aki-side road.id
            hana-side road.id}
    :local {board (Entity "feature" "the score board" #("score board" "board")
                         "A small board lies beside the grass verge, with room for a card and a counter.")
            card (Entity "feature" "the score card" #("score card" "card")
                        "A small card for the counts for the players and the landing they disagree about.")
            counter (Entity "feature" "the winner counter" #("winner counter" "counter")
                           "A small wooden counter, used to mark the winner.")
            aki-side (Entity "feature" "Aki's side" #("aki side")
                            "A clear patch beside the board, marked for Aki.")
            hana-side (Entity "feature" "Hana's side" #("hana side")
                             "A clear patch beside the board, marked for Hana.")}
    :fixtures [rope.id board card counter aki-side hana-side]
    :open-holders {board "on" aki-side "on" hana-side "on"}
    :aliases {aki.id #("aki") hana.id #("hana") rope.id #("rope" "jump rope")}
    :answers {"where is akis rope" rope-place
              "what happened on the disputed turn" disputed-turn
              "what is the rule" rule-state
              "what is the score" score-state
              "what is on the score card" card-state
              "who won" winner-state
              "where is the counter" counter-place}
    :village v))

(setv common
  #("listen to aki about the landing"
    "hear hana describe the catch"
    "test the sounds beside board"
    "mark the disputed score with hana"
    "compare the new rules with aki"))

(setv walkthroughs
  {"landing-end"
   (+ common
      #("choose the landing rule with aki"
        "arrange the tie break with aki"
        "count the tie break for hana"
        "count the landing run for aki"
        "award the landing game at board"))
   "retry-end"
   (+ common
      #("choose the retry rule with hana"
        "count the retry for aki"
        "arrange the retry with aki"
        "count the second run for hana"
        "award the retry game at board"))})

(setv optional-walkthroughs
  {"landing-end"
   (+ #("listen to aki about the landing"
        "ask aki about lending the rope"
        "hear hana describe the catch"
        "test the sounds beside board"
        "mark the disputed score with hana"
        "ask hana about her first call"
        "compare the new rules with aki")
      #("choose the landing rule with aki"
        "arrange the tie break with aki"
        "count the tie break for hana"
        "count the landing run for aki"
        "award the landing game at board"))
   "retry-end"
   (+ #("listen to aki about the landing"
        "ask aki about lending the rope"
        "hear hana describe the catch"
        "test the sounds beside board"
        "mark the disputed score with hana"
        "compare the new rules with aki"
        "choose the retry rule with hana"
        "count the retry for aki"
        "arrange the retry with aki"
        "count the second run for hana"
        "ask hana about her first call")
      #("award the retry game at board"))})
