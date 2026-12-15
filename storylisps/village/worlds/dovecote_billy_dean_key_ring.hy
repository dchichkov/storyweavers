"A turn on the pavement outside 27 Stone Arch is in question."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "billy-dean-key-ring")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      cora (v.fact "cora-yu")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      road (v.fact "dove-street")
      line "arch-turn-line"
      ledge "arch-turn-ledge"
      counter "arch-turn-counter"
      strip "arch-turn-strip"
      waiting "arch-turn-waiting-square"
      scoring "arch-turn-scoring-square")

(assert (and (= (key.attribute "base") "steel")
             (= (key.one "owner") billy.id)
             (= (get key.fields "slot") "hook")
             (key.allowed? "shift" billy.id)))
(assert (= (get home.fields "access") "family"))
(assert (in billy.id (tim.targets "parent")))
(assert (in road.id (street.targets "joins")))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (= (get cora.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("billy-dean-key-ring" "billy-dean" "tim-dean"
                     "cora-yu" "dovecote-27-stone-arch" "stone-arch"
                     "dove-street"))

(defn key-place [w]
  (at-item w key.id))

(defn counter-place [w]
  (at-item w counter))

(defn strip-place [w]
  (at-item w strip))

(defn chosen-rule [w]
  (cond
    (in "choose-touch" w.story)
    "For this round, a counter touching the square counts. Cora's turn is worth two points."
    (in "choose-whole" w.story)
    "For this round, the whole counter must be inside the square. Cora's turn is worth no points."
    (in "billy-reconsiders" w.story)
    "Billy has stopped saying his first call must stand. The players have not chosen a rule for this round yet."
    True
    "Billy's first call uses the rule that the whole counter must be inside. The turn in question has not been settled."))

(defn round-score [w]
  (cond
    (in "count-touch" w.story) "Tim has two points. Cora has three."
    (in "count-whole" w.story) "Tim has two points. Cora has one."
    (in "choose-touch" w.story)
    "The earlier score is Tim two, Cora one. Under the chosen rule Cora's turn in question will add two."
    (in "choose-whole" w.story)
    "The earlier score is Tim two, Cora one. Under the chosen rule the turn in question will add nothing."
    True
    "Before the turn in question, Tim had two points and Cora had one. The turn has not been counted."))

(defn billy-sight [w]
  (cond
    (in "billy-reconsiders" w.story)
    "Billy first thought he could see the whole edge of the counter. The ring and the paper strip showed him how much a hand can cover."
    (in "slide-strip" w.story)
    "Billy has seen the paper strip cover the chalk. He has not yet said what that means for his call."
    (in "lift-ring" w.story)
    "Billy saw chalk appear when he lifted his ring. He has not yet tried the paper strip."
    (in "set-ring" w.story)
    "Billy has set his ring on the ledge. He has not yet lifted it to show the chalk beneath."
    (in "billy-call" w.story)
    "Billy said he thought he saw the whole edge of the counter when it stopped."
    True
    "Billy has not yet explained what he thought he saw."))

(setv story-type
 (connected-story
  "Billy's Ring and the Blue Counter"
  street.id
  "A blue counter stops on a chalk line, and Tim says, ‘That's out!’ Cora drops to her knees. ‘It's touching!’ Billy, standing outside 27 Stone Arch with his key ring in his hand, says he saw the edge. The three have been playing on the pavement. Nobody has moved the counter. Cora looks up at you: ‘Will you help us see what happened?’"
  "Help the players settle the turn in question and carry out their choice."
  {"whole-end" #("whole-counter" "The blue counter remains in the waiting square. Tim has won this round.")
   "touch-end" #("touching-counter" "The blue counter remains in the score square. Cora has won this round.")}
  #(
   (Beat "hear-tim" "hear-tim" tim.id
    "Tim points at the counter without touching it. ‘The whole thing has to be inside. That's how we started.’ His voice is quiet, but he keeps his finger steady. He wants the turn to be worth nothing; he has two points already. Cora says the counter is still touching the square. Billy looks from one child to the other and folds his free hand."
    "Tim stated the starting rule and his claim."
    :pattern "hear ?thing explain the line")

   (Beat "hear-cora" "hear-cora" cora.id
    "Cora holds her hands above her knees. ‘I aimed for the blue square. The line's thick, and some of it has rubbed away. I thought touching it would count.’ Tim opens his mouth, then waits. She says the square was the two point square, so this turn could put her ahead. She wants someone to listen before the counter is moved."
    "Cora explained her aim and why the turn matters."
    :after #("hear-tim") :pattern "hear ?thing explain her turn")

   (Beat "billy-call" "billy-call" billy.id
    "‘I called it out,’ Billy says in his low voice. ‘I thought I could see the whole edge when it stopped.’ He points toward the chalk, then stops short of the counter. Tim nods. Cora asks whether Billy could really see beneath his own hand. Billy looks at his hand as if it has surprised him. ‘We could try something,’ he says."
    "Billy described his first call and agreed to a test."
    :after #("hear-cora") :pattern "ask ?thing about his call")

   (Beat "set-ring" "set-ring" billy.id
    "Billy places his own small steel key ring on a chalk mark on the low ledge beside the game. Its dull gray oval covers a little of the white. ‘I won't use the counter for this,’ he says. ‘It needs to stay where it landed.’ He keeps his hand near the ring. Cora leans forward, and Tim moves aside so you can see."
    "Billy set his key ring on the ledge for a test."
    :after #("billy-call") :reveal #(#(key.id ledge))
    :pattern "ask ?thing to set down his ring")

   (Beat "lift-ring" "lift-ring" billy.id
    "You point to the chalk at the edge of the ring. Billy lifts his ring himself and takes it back into his hand. A short white mark appears where the steel lay. ‘I couldn't see that bit while it was covered,’ he says. Cora smiles, then waits. The test shows what the ring covered, not exactly where Billy's hand was during her turn."
    "Billy lifted his ring and saw chalk beneath it."
    :after #("set-ring") :reveal #(#(key.id billy.id))
    :pattern "point out the chalk to ?thing")

   (Beat "first-points" "first-points" tim.id
    "Tim draws two little marks in the air. ‘I got one point for each of my first two turns. Both counters were well inside the one point square.’ He holds his hands apart to show the space he remembers. ‘Cora got one on her first turn. This one was aimed at the two point square.’ Billy agrees that those are the earlier points."
    "Tim described the earlier points that no one questioned."
    :after #("lift-ring") :pattern "ask ?thing about the first points")

   (Beat "slide-strip" "slide-strip" tim.id
    "Tim offers you a narrow paper strip from his hand. Together you slide it onto an empty bit of the chalk line, away from the blue counter. The white disappears beneath the paper, then shows at each end. ‘A hand can hide a bit like that,’ Tim says. He leaves the strip on the line. The counter in question has not moved."
    "The visitor and Tim placed a strip over part of the chalk."
    :after #("first-points") :reveal #(#(strip line))
    :pattern "slide the paper with ?thing")

   (Beat "cora-view" "cora-view" cora.id
    "Cora points to the space between the strip and the counter. ‘When it stopped, Billy's hand came down near it. I saw blue against white, but I couldn't see every bit either.’ She had sounded sure before; now she makes a smaller circle with her finger. ‘I still think touching should count. I just can't say what was under his hand.’"
    "Cora separated what she saw from what Billy's hand covered."
    :after #("slide-strip") :pattern "ask ?thing what she could see")

   (Beat "billy-reconsiders" "billy-reconsiders" billy.id
    "Billy bends to the chalk, his key ring still in his hand. ‘I was too sure. My hand may have covered the edge, just as the paper covers that line.’ He looks at Cora. ‘I don't want my quick call to be the only answer.’ He is willing to use a touching rule for this round, if both players accept it, or keep the rule they started with."
    "Billy changed his mind about making his first call stand."
    :after #("cora-view") :pattern "ask ?thing to reconsider")

   (Beat "players-agree" "players-agree" tim.id
    "Tim studies the counter for a moment. ‘I still like the whole counter rule,’ he says. ‘But I can see why Cora thought the line should count.’ Cora admits she knew Tim had said inside at the start. They agree to let you choose which rule to use for this round, and to accept its result. Neither reaches for the counter."
    "The players agreed to let the visitor choose the rule for this round."
    :after #("billy-reconsiders") :pattern "settle the choice with ?thing")

   (Beat "choose-whole" "choose-whole" billy.id
    "You choose the rule they started with: the whole counter must be inside. Billy repeats it so both players can hear. Cora presses her lips together, but nods; she agreed to the choice. Tim lets out a breath. The counter still rests on the chalk, partly across the edge. Billy points to the waiting square for turns that do not score."
    "The visitor chose the whole counter rule."
    :after #("players-agree") :group "round-rule"
    :pattern "choose the whole rule with ?thing")

   (Beat "lift-whole" "lift-whole" counter
    "You lift the blue counter carefully from the chalk. A pale line crosses the place where it rested. Cora watches the empty space, and Tim keeps his hands at his sides. ‘It did touch,’ he says. ‘It just wasn't all inside.’ You hold the counter for the moment; nobody has counted another point, and the waiting square is still empty."
    "The visitor lifted the counter under the whole rule."
    :after #("choose-whole") :reveal #(#(counter "pack"))
    :pattern "lift ?thing for the whole rule")

   (Beat "park-whole" "park-whole" waiting
    "You set the counter in the waiting square, away from the playing line. The blue stands out against the pale chalk. Cora follows it with her eyes. ‘I wanted that two,’ she says. Billy answers, ‘I know.’ Tim does not give a happy shout yet. The counter is visible in its new place, and the paper strip remains over the other bit of line."
    "The visitor placed the counter in the waiting square."
    :after #("lift-whole") :carry #(counter) :reveal #(#(counter waiting))
    :pattern "place the counter at ?thing")

   (Beat "count-whole" "count-whole" tim.id
    "Tim counts on his fingers. ‘Two for me, one for Cora, and nothing for that turn.’ He points at the counter in the waiting square rather than picking it up. Cora checks the count, then gives a small nod. ‘Next time I want us to say what happens on the line before we start.’ Tim says he would like that too."
    "The players counted the turn as zero: Tim two, Cora one."
    :after #("park-whole") :pattern "count the whole rule with ?thing")

   (Beat "whole-end" "whole-end" tim.id
    "‘You won,’ Cora tells Tim. He smiles at her, then looks at the empty playing line. ‘That was close. Shall we make the line wider next time?’ Cora says she would rather make the words clearer. Billy laughs softly. The blue counter stays in the waiting square; Cora reaches for the paper strip but waits for another game to begin."
    "Tim won with two points under the whole counter rule."
    :after #("count-whole") :pattern "finish the whole round with ?thing")

   (Beat "choose-touch" "choose-touch" cora.id
    "You choose a new rule for this round: a counter touching the square counts. Cora repeats the words, making sure Tim hears the change. He looks disappointed, but nods; he agreed to the choice. Billy points to the score square where the counter will go. For now it still rests across the chalk line, and no one has added the points."
    "The visitor chose the touching rule for this round."
    :after #("players-agree") :group "round-rule"
    :pattern "choose the touching rule with ?thing")

   (Beat "lift-touch" "lift-touch" counter
    "You lift the blue counter from the line. The white mark beneath it is uneven, with a clear patch where chalk has rubbed away. ‘I couldn't see that bit before,’ Cora says. Tim looks at it too. You hold the counter in your hand, leaving the playing line clear. The score square is still empty; the points have not yet been counted."
    "The visitor lifted the counter under the touching rule."
    :after #("choose-touch") :reveal #(#(counter "pack"))
    :pattern "lift ?thing for the touching rule")

   (Beat "park-touch" "park-touch" scoring
    "You set the counter in the score square. It lands with a small click on the pavement, inside the chalk. Cora follows it with one finger in the air but does not move it again. Tim looks at the two marks beside the square. ‘That was the two point turn,’ he says. The paper strip remains across the other bit of line."
    "The visitor placed the counter in the score square."
    :after #("lift-touch") :carry #(counter) :reveal #(#(counter scoring))
    :pattern "place the counter inside ?thing")

   (Beat "count-touch" "count-touch" cora.id
    "Cora counts slowly. ‘One I had, and two for touching. That's three.’ Tim counts his own two again, then looks at her. ‘So you win by one.’ He sounds less pleased than she does, but he says it clearly. Billy points at the blue counter in the score square. This time there is no need to guess where it rests."
    "The players counted the turn as two: Cora three, Tim two."
    :after #("park-touch") :pattern "count the touching rule with ?thing")

   (Beat "touch-end" "touch-end" cora.id
    "Cora gives a quick, surprised laugh. ‘I thought I'd lost that one.’ Tim nudges her shoulder gently. ‘You nearly did. I want another round.’ She agrees, provided they say the line rule first. Billy closes his hand around his key ring and smiles. The blue counter remains in the score square, where both players can see the turn that changed the result."
    "Cora won with three points under the touching rule."
    :after #("count-touch") :pattern "finish the touching round with ?thing")

   (Beat "key-story" "key-story" billy.id
    "Billy turns his hand palm up for a moment. ‘I brought my keys out with me. The ring usually has its place on a hook at home.’ He closes his fingers again. ‘It's a handy way to show how a little bit of a mark can disappear. It doesn't tell us what was under my hand earlier, though.’ He lets the children keep talking."
    "Billy explained why the ring was useful for the test."
    :after #("billy-call") :pattern "ask ?thing about his ring")

   (Beat "tim-memory" "tim-memory" tim.id
    "Tim shows you with his hands how far inside the line his earlier counters landed. ‘Those were easy to call,’ he says. ‘I didn't have to lean over either one.’ He remembers Cora's first point too, in the one point square. He does not claim that those earlier turns tell him exactly what Billy could see when the blue counter stopped."
    "Tim described the earlier turns without claiming to see under Billy's hand."
    :after #("first-points") :pattern "ask ?thing about his earlier turns")

   (Beat "cora-aim" "cora-aim" cora.id
    "Cora makes a small sliding motion with her hand. ‘I aimed for the two point square because one point wasn't enough to get ahead.’ She grins at Tim. ‘I didn't mean to land on the line at all.’ She says her aim is not proof of the landing. The uneven chalk made the edge hard for her to judge from where she played."
    "Cora explained her aim without treating it as proof of the landing."
    :after #("hear-cora") :pattern "ask ?thing about her aim")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {billy.id street.id tim.id street.id cora.id street.id}
  :props {key.id billy.id line street.id ledge street.id counter line
          strip tim.id waiting street.id scoring street.id}
  :local {line (Entity "feature" "the chalk line" #("line")
                 "A pale, uneven chalk line marks the edge of the playing square.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low ledge beside the pavement has a little chalk on it.")
          counter (Entity "item" "the blue counter" #("counter")
                    "A small blue counter from the pavement game.")
          strip (Entity "feature" "the paper strip" #("strip")
                  "A narrow strip of paper, pale against the pavement.")
          waiting (Entity "feature" "the waiting square" #("waiting square")
                    "A chalk square for a turn that does not score.")
          scoring (Entity "feature" "the scoring square" #("scoring square")
                    "A chalk square for a turn that scores. Two marks are beside it.")}
  :details {key.id "Billy's small, dull gray steel key ring is oval."
            street.id "The paved walk on Stone Arch has room for a small chalk game."}
  :aliases {billy.id #("billy") tim.id #("tim") cora.id #("cora")
            key.id #("key ring")}
  :fixtures [key.id line ledge counter strip waiting scoring]
  :open-holders {line "on" ledge "on" waiting "in" scoring "in"}
  :answers {"where is billys key ring" key-place
            "where is the blue counter" counter-place
            "where is the paper strip" strip-place
            "which rule is chosen" chosen-rule
            "what is the score" round-score
            "what did billy see" billy-sight}
  :village v))

(setv common
 #("hear tim explain the line"
   "hear cora explain her turn"
   "ask billy about his call"
   "where is billys key ring"
   "ask billy to set down his ring"
   "where is billys key ring"
   "what did billy see"
   "point out the chalk to billy"
   "where is billys key ring"
   "ask tim about the first points"
   "where is the paper strip"
   "slide the paper with tim"
   "where is the paper strip"
   "ask cora what she could see"
   "ask billy to reconsider"
   "what did billy see"
   "settle the choice with tim"
   "where is the blue counter"
   "which rule is chosen"))

(setv whole-route
 #("choose the whole rule with billy"
   "which rule is chosen"
   "where is the blue counter"
   "lift blue counter for the whole rule"
   "where is the blue counter"
   "place the counter at waiting square"
   "where is the blue counter"
   "count the whole rule with tim"
   "what is the score"
   "finish the whole round with tim"))

(setv touch-route
 #("choose the touching rule with cora"
   "which rule is chosen"
   "where is the blue counter"
   "lift blue counter for the touching rule"
   "where is the blue counter"
   "place the counter inside scoring square"
   "where is the blue counter"
   "count the touching rule with cora"
   "what is the score"
   "finish the touching round with cora"))

(setv walkthroughs
 {"whole-end" (+ common whole-route)
  "touch-end" (+ common touch-route)})

(setv optional-walkthroughs
 {"touch-end"
  (+ common
     #("go to dove street"
       "go to stone arch"
       "ask billy about his ring"
       "ask tim about his earlier turns"
       "ask cora about her aim")
     touch-route)})
