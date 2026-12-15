"An edge on Pear Tree Row changes a game."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "cora-yu-notebook")
      cora (v.fact "cora-yu")
      ivo (v.fact "ivo-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      street (v.fact "pear-tree-row")
      table "edge-game-table"
      line "edge-game-line"
      blue "edge-game-blue-square"
      yellow "edge-game-yellow-square"
      stone "edge-game-match-stone"
      counter "edge-game-test-counter")

(assert (and (= (notebook.one "owner") cora.id)
             (notebook.allowed? "shift" cora.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (= (get cora.fields "pronouns") "she"))
(assert (= (get ivo.fields "pronouns") "he"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("cora-yu-notebook" "cora-yu" "ivo-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn stone-place [w]
  (at-item w stone))

(defn game-rule [w]
  (cond
    (in "choose-touch" w.story)
      "Cora and Ivo chose the new rule: a stone touching the line scores. They agreed to use it for the turn in question too."
    (in "choose-inside" w.story)
      "Cora and Ivo chose the old rule: the whole stone must be inside the line. They agreed to use it for the turn in question."
    True
      "The old rule asks for the whole stone inside the line. The children haven't chosen whether to change it for this turn."))

(defn game-score [w]
  (cond
    (in "move-touch" w.story)
      "The turn in question scores two under the new rule: Cora has three and Ivo has two. Cora wins."
    (in "move-inside" w.story)
      "The turn in question scores nothing under the old rule: Cora has one and Ivo has two. Ivo wins."
    True
      "Before the turn in question Cora had one and Ivo had two. The two possible points haven't been counted yet."))

(defn test-result [w]
  (if (in "test-edge" w.story)
    "The test counter touched the line without fitting inside it. Ivo saw that the two rules give different answers."
    "The children haven't tried the test counter yet."))

(defn page-record [w]
  (cond
    (in "write-touch" w.story)
      "Cora wrote that the line counts and that she won three to two."
    (in "write-inside" w.story)
      "Cora wrote that the whole stone had to be inside and that Ivo won two to one."
    True
      "Cora hasn't written the result of this turn yet."))

(setv story-type
 (connected-story
  "Cora and Ivo at the Edge"
  street.id
  "A stone clicks against a chalk line on Pear Tree Row and stays there, half inside and half out. ‘Two points!’ Cora says. ‘None!’ says Ivo. A breeze lifts the page of Cora's small gray notebook as she holds it open. The game is almost over, and the last turn could change the winner. Both children look at you."
  "Help Cora and Ivo settle the turn in question, then see what their choice changes."
  {"inside-end" #("ivo-wins" "Ivo has won under the inside rule. The match stone rests on the blue square.")
   "touch-end" #("cora-wins" "Cora has won under the new touch rule. The match stone rests on the yellow square.")}
  #(
    (Beat "steady-page" "steady-page" cora.id
     "You catch the lifting page before it folds over. Cora sets her notebook on the little table and holds one corner while you smooth the other. ‘I brought it to keep the score,’ she says softly. The paper smells a little of wood. The stone still rests across the chalk line; neither child has moved it or counted the last turn."
     "Cora placed her notebook on the table."
     :reveal #(#(notebook.id table))
     :pattern "steady the page with ?thing")

    (Beat "trace-edge" "trace-edge" ivo.id
     "Ivo crouches, then stops short of touching the stone. ‘The old rule says all of it has to be inside,’ he says. You trace the chalk in the air with a finger. One edge of the stone is over the line, and the other is inside. Ivo grins. ‘Then I win, don't I?’ Cora folds her arms and looks at the page."
     "Ivo showed why the stone in question is not entirely inside."
     :after #("steady-page")
     :pattern "trace the edge with ?thing")

    (Beat "hear-cora" "hear-cora" cora.id
     "‘I thought touching counted,’ Cora says. ‘You said to aim for the line.’ Ivo opens his mouth, then shuts it. He did say that, but he meant the space inside it. Cora points to her earlier score: one. Ivo has two. This turn is worth two points if it counts, so the answer would put her ahead."
     "Cora explained what she understood and the two possible points."
     :after #("trace-edge")
     :pattern "hear the turn from ?thing")

    (Beat "test-edge" "test-edge" ivo.id
     "You set a small test counter on the line, beside the match stone. It touches chalk but is not all the way inside. ‘That counts,’ Ivo says quickly. Then he sees where your finger points. ‘Oh. I was looking at the middle, not the whole thing.’ He laughs once, surprised at himself. The match stone has not been touched."
     "The test counter exposed Ivo's mistake without moving the match stone."
     :after #("hear-cora")
     :reveal #(#(counter line))
     :pattern "test the line with ?thing")

    (Beat "compare-rules" "compare-rules" cora.id
     "Cora holds her finger beside the test counter. ‘Under the old rule, no points. If a touch counts, two points.’ Ivo looks from the counter to the match stone. ‘Same answer for both,’ he says. Cora nods, but doesn't rub out either score. The test has made the difference clear; it hasn't chosen which rule to use."
     "The children compared the two rules on the same edge."
     :after #("test-edge")
     :pattern "compare the rules with ?thing")

    (Beat "offer-choice" "offer-choice" ivo.id
     "Ivo wants the win, but he also wants to play again. ‘I said aim for the line. I can see why Cora did.’ Cora wants the touch to count and says so. They ask you to choose: keep the old rule for this turn, or change it so touching scores, including this turn. Both agree to accept your choice."
     "The children gave the visitor the choice of rule."
     :after #("compare-rules")
     :pattern "settle the choice with ?thing")

    (Beat "choose-inside" "choose-inside" cora.id
     "You choose the old rule: the whole stone must be inside. Cora presses her lips together, then nods. ‘I wanted those points. Next time say inside, not just aim for the line.’ Ivo repeats the words carefully. The match stone is still on the line, and the score has not yet been entered. Cora waits for you to move it."
     "The old inside rule was chosen; the stone has not moved."
     :after #("offer-choice") :group "edge-rule"
     :pattern "choose inside with ?thing")

    (Beat "move-inside" "move-inside" ivo.id
     "At Ivo's nod, you slide the match stone from the line to the blue square, the place for a turn that scores nothing. It makes a dry scrape. The chalk line is clear of that stone now, though the test counter remains. ‘Two to one,’ Ivo says, trying not to sound too pleased. Cora checks the marks before she answers."
     "The visitor moved the match stone to blue; Ivo wins two to one."
     :after #("choose-inside")
     :reveal #(#(stone blue))
     :pattern "slide the stone to blue with ?thing")

    (Beat "write-inside" "write-inside" cora.id
     "Cora writes the result in her notebook: Ivo two, Cora one. Beside it she writes, ‘Whole stone inside.’ She makes the last word dark enough to read, then turns the notebook so Ivo can see. ‘There. You won this one.’ He stops trying to hide his smile. The stone stays on blue while the writing dries."
     "Cora recorded Ivo's win and the inside rule."
     :after #("move-inside")
     :pattern "record the inside result with ?thing")

    (Beat "inside-end" "inside-end" ivo.id
     "Ivo gives a little bow that nearly makes Cora laugh. ‘Again?’ he asks. ‘Yes, but say the whole rule first,’ she replies. He points inside the chalk without moving the test counter. The smaller space for points will be harder for both of them, but now each can aim for the same thing. Cora leaves the page open."
     "Ivo won; the children are ready to use the stated inside rule."
     :after #("write-inside")
     :pattern "finish the inside game with ?thing")

    (Beat "choose-touch" "choose-touch" cora.id
     "You choose the new rule: a stone touching the line scores. Cora's face lights up. Ivo takes a breath and says, ‘All right. We said this turn too.’ Cora does not move the match stone yet. She points to the yellow square for a turn that scores and waits for you to put the stone there, with Ivo watching."
     "The touch rule was chosen; the stone has not moved."
     :after #("offer-choice") :group "edge-rule"
     :pattern "choose touching with ?thing")

    (Beat "move-touch" "move-touch" ivo.id
     "You slide the match stone from the line to the yellow square. Ivo watches it scrape over the paving, then counts on his fingers. ‘Cora has three. I still have two.’ He had been ready to claim the game, and now he has lost it. Cora lets out a small happy shout. The test counter remains on the chalk line."
     "The visitor moved the match stone to yellow; Cora wins three to two."
     :after #("choose-touch")
     :reveal #(#(stone yellow))
     :pattern "slide the stone to yellow with ?thing")

    (Beat "write-touch" "write-touch" cora.id
     "Cora writes three beside her name and two beside Ivo's. Under the numbers she writes, ‘Touching the line counts.’ Ivo leans over the table. ‘Even if it's only a little bit?’ ‘A little bit,’ she says, and adds those words. He points to the test counter. It is easy to see what they mean without moving the match stone again."
     "Cora recorded her win and the new touch rule."
     :after #("move-touch")
     :pattern "record the touching result with ?thing")

    (Beat "touch-end" "touch-end" ivo.id
     "‘I lost,’ Ivo says, looking at the yellow square. Then he points at the outer edge of the chalk. ‘But next time I can score there too.’ Cora offers him the first turn in another game. He accepts, and asks her to leave the new words where they can both read them. Her notebook stays open on the table."
     "Cora won; Ivo can use the larger space for points next time."
     :after #("write-touch")
     :pattern "finish the touching game with ?thing")

    (Beat "ask-aim" "ask-aim" cora.id
     "Cora says she aimed for the line because she heard Ivo use those words before her throw. ‘I wasn't trying to stop halfway over it. It just did.’ She holds her finger a little above the chalk to show the direction she meant. She remembers what she heard then; she doesn't claim that Ivo meant the same thing."
     "Cora described what she heard before her throw."
     :after #("trace-edge")
     :pattern "ask ?thing about her aim")

    (Beat "ask-score" "ask-score" ivo.id
     "Ivo taps the table twice, then once. ‘Those were our scores before Cora's last turn: two for me and one for her.’ He explains that they had agreed a last turn could be worth two points. ‘I liked that when I thought I was ahead. It makes the last throw worth watching, even if it can turn the game around.’"
     "Ivo explained the earlier scores and the last turn."
     :after #("compare-rules")
     :pattern "ask ?thing about the earlier score")

    (Beat "ask-page" "ask-page" cora.id
     "‘I like writing the rule next to the score,’ Cora says. ‘Then we can see what the numbers mean when we come back to the game.’ She points at a clear space on the page. Her writing is small but firm. She keeps the notebook for her own records; she hasn't asked you to take it away."
     "Cora explained why the rule belongs beside the score."
     :after #("steady-page")
     :pattern "ask ?thing about the page")

    (Beat "ask-test" "ask-test" ivo.id
     "Ivo holds a finger over the test counter without shifting it. ‘I saw the middle inside and said it counted. Then I saw the bit outside.’ He gives you a quick smile. ‘That's not the same as checking the whole counter. I was in a hurry to be right.’ He can still use the counter to show the difference."
     "Ivo admitted that he had checked the middle, not the whole counter."
     :after #("test-edge")
     :pattern "ask ?thing about his mistake")

    (Beat "ask-book" "ask-book" cora.id
     "Cora turns the gray cover just enough to show you its rounded edge. ‘It's mine. I brought it from my desk because I wanted to keep the scores together.’ She lets the cover rest again. ‘You can help me read the marks, but I'll do the writing.’ Ivo waits for her to finish rather than reaching for it."
     "Cora explained that the notebook is hers and she does the writing."
     :after #("steady-page")
     :pattern "ask ?thing about the notebook")

    (Beat "ask-space" "ask-space" ivo.id
     "Ivo spreads his hands. ‘If touching counts, there's more space where either of us can score. If the whole stone has to fit, it's harder for both of us.’ He draws neither line nor stone away. ‘I like to win, but I like getting close too. Next game I might be the one with a stone on the edge.’"
     "Ivo saw that the new rule would also give him more space for points."
     :after #("offer-choice")
     :pattern "ask ?thing about the scoring space")

    (Beat "ask-words" "ask-words" ivo.id
     "‘I should have said what I meant before Cora made her throw,’ Ivo says. ‘I said aim for the line, and she did.’ He looks at Cora. ‘Sorry. I wasn't trying to catch you out.’ She gives a short nod. ‘I should have asked what you meant.’ Neither needs to make another throw to remember those words."
     "Ivo said sorry for his unclear words before the throw."
     :after #("trace-edge")
     :pattern "ask ?thing about his words")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {cora.id street.id ivo.id street.id}
  :props {notebook.id cora.id
          table street.id line street.id blue street.id yellow street.id
          stone line counter None}
  :local {
    table (Entity "feature" "the little table" #("table")
                  "A small table beside the game has room for Cora's notebook.")
    line (Entity "feature" "the chalk line" #("line")
                 "A chalk line marks the edge of the space for points.")
    blue (Entity "feature" "the blue square" #("blue square")
                 "The blue square is the place for a turn that scores nothing.")
    yellow (Entity "feature" "the yellow square" #("yellow square")
                   "The yellow square is the place for a turn that scores.")
    stone (Entity "feature" "the match stone" #("match stone" "stone")
                  "A small, flat stone used for the last turn.")
    counter (Entity "feature" "the test counter" #("test counter" "counter")
                    "A small counter used to compare the two rules.")}
  :fixtures [notebook.id table line blue yellow stone counter]
  :open-holders {table "on" line "on" blue "on" yellow "on"}
  :aliases {cora.id #("cora") ivo.id #("ivo") notebook.id #("notebook")}
  :answers {
    "where is coras notebook" notebook-place
    "where is the match stone" stone-place
    "what is the rule" game-rule
    "who wins" game-score
    "what did the test show" test-result
    "what is written on the page" page-record
    "where is the test counter" (fn [w] (at-item w counter))}
  :village v))

(setv common
  #("steady the page with cora"
    "trace the edge with ivo"
    "hear the turn from cora"
    "test the line with ivo"
    "compare the rules with cora"
    "settle the choice with ivo"))

(setv walkthroughs
  {"inside-end"
   (+ common
      #("choose inside with cora"
        "slide the stone to blue with ivo"
        "record the inside result with cora"
        "finish the inside game with ivo"))
   "touch-end"
   (+ common
      #("choose touching with cora"
        "slide the stone to yellow with ivo"
        "record the touching result with cora"
        "finish the touching game with ivo"))})

(setv optional-walkthroughs
  {"touch-end"
   (+ common
      #("where is coras notebook"
        "where is the match stone"
        "what is the rule"
        "who wins"
        "what did the test show"
        "what is written on the page"
        "where is the test counter"
        "ask cora yu about her aim"
        "ask ivo daw about the earlier score"
        "ask cora about the page"
        "ask ivo about his mistake"
        "ask cora about the notebook"
        "ask ivo about the scoring space"
        "ask ivo about his words"
        "choose touching with cora"
        "what is the rule"
        "who wins"
        "slide the stone to yellow with ivo"
        "where is the match stone"
        "who wins"
        "record the touching result with cora"
        "what is written on the page"
        "finish the touching game with ivo"))})
