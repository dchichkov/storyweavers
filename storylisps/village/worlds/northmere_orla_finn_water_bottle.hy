"Orla's bottle and a count that will not stay at two."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "orla-finn-water-bottle")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      bryn (v.fact "bryn-lake")
      home (v.fact "northmere-25-dock-leaf")
      road (v.fact "dock-leaf")
      turn (v.fact "mirror-turn"))

(assert (and (= (bottle.one "owner") orla.id)
             (bottle.allowed? "shift" orla.id)
             (bottle.allowed? "lend" orla.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (get bottle.fields "slot") "shelf")
             (= (bottle.one "kept-at") home.id)))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")
             (< (get asha.fields "age") (get orla.fields "age"))
             (< (get asha.fields "age") (get bryn.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in asha.id (orla.targets "child"))
             (in bryn.id (orla.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in turn.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("orla-finn-water-bottle" "orla-finn" "asha-finn"
                     "bryn-lake" "northmere-25-dock-leaf" "dock-leaf"
                     "mirror-turn")
      mat "bottle-count-mat"
      dish "bottle-count-dish"
      strip "bottle-count-strip"
      first "bottle-count-first-counter"
      second "bottle-count-second-counter"
      stone "bottle-count-stone")

(defn bottle-place [w]
  (at-item w bottle.id))

(defn stone-place [w]
  (at-item w stone))

(defn score-state [w]
  (setv n (len (lfor id #(first second)
                     :if (= (.get w.positions id) strip)
                     id)))
  (cond
    (= n 0) "There are no counters on the score strip."
    (= n 1) "There is one counter on the score strip."
    True "There are two counters on the score strip."))

(defn rule-state [w]
  (cond
    (in "choose-objects" w.story)
      "The final round counts different objects on the mat, once each."
    (in "choose-landings" w.story)
      "The final round counts each time a stone lands on the mat, even when the same stone lands twice."
    (in "negotiate" w.story)
      "Both rules are offered. The players have not chosen one yet."
    True
      "The earlier round was meant to count different objects. The final rule is not settled yet."))

(defn notice-state [w]
  (cond
    (in "correct-score" w.story)
      "Asha noticed that the bottle was one object, although it reached the mat twice. The extra counter has been removed."
    (in "recount" w.story)
      "Asha noticed one bottle, not two objects. Bryn has agreed that the score of two was wrong."
    (in "notice" w.story)
      "Asha says the bottle reached the mat twice, but it was still only one object."
    True
      "Asha has said the score is wrong, but has not yet explained why."))

(defn round-state [w]
  (cond
    (in "landings-end" w.story)
      "The stone landed twice. Afterward Asha returned it to the dish."
    (in "second-landing" w.story)
      "The stone has made its second landing and is on the mat."
    (in "lift-stone" w.story)
      "The stone made one landing. Asha has lifted it for another turn."
    (in "first-landing" w.story)
      "The stone has made one landing and is on the mat."
    (in "objects-end" w.story)
      "The bottle and stone remain together on the mat after the count."
    (in "count-objects" w.story)
      "Bryn has counted the bottle and stone as two different objects."
    (in "place-stone" w.story)
      "Orla's bottle and Asha's stone are both on the mat, but Bryn has not counted them yet."
    (in "place-bottle" w.story)
      "Orla has placed her bottle on the mat for the final round."
    (in "choose-landings" w.story)
      "The players chose to count each time the stone lands. The stone has not landed in the final round yet."
    (in "choose-objects" w.story)
      "The players chose different objects. Orla has not placed the bottle for that round yet."
    True
      "The final round has not started."))

(setv story-type
  (connected-story
    "The Bottle That Counted Twice"
    road.id
    "Two counters clack onto a strip on Dock Leaf. ‘Two!’ says Bryn. Asha points at the cream bottle on the little game mat. ‘But that's one!’ Orla looks from her bottle to the counters, her quick smile giving way as she frowns. The three have been playing a small contest against a score of two; a final round is still to come."
    "Find what Bryn counted, settle the score, and help the players choose and play a final round."
    {"objects-end" #("two-objects" "The bottle and stone stay side by side on the mat.")
     "landings-end" #("two-landings" "The stone is back in its dish, and Orla has her bottle.")}
    #(
      (Beat "notice" "hear-notice" asha.id
        "Asha crouches beside the mat and holds up one finger. ‘The bottle came onto the mat twice,’ she says, ‘but it's the same bottle both times. We said different things, didn't we?’ Orla's gray hair slips forward as she bends to see. Bryn looks at the two counters, then at the plain cream side of the bottle. The little stone is still in its dish."
        "Asha distinguished two arrivals from two objects."
        :pattern "ask ?thing what she noticed")

      (Beat "recount" "recount-arrivals" bryn.id
        "Bryn presses a finger to the first counter. ‘I saw it come onto the mat, then come back after Orla picked it up. I counted each time.’ They pause, and their warm voice gets quieter. ‘Asha's right. We were counting different things on the mat, not trips onto it. I put down one counter too many.’ Orla nods toward the strip."
        "Bryn admitted counting arrivals instead of different objects."
        :after #("notice")
        :pattern "ask ?thing to recall the count")

      (Beat "correct-score" "return-counter" second
        "You slide the second counter off the strip and into the dish. It clicks against the little stone. One counter remains on the strip, for the one bottle in the earlier round. ‘There,’ says Asha. Bryn looks glad rather than cross. Orla taps the mat beside her bottle. ‘Now we know what that one stands for,’ she says softly."
        "The extra counter went into the dish."
        :after #("recount")
        :reveal #(#(second dish))
        :pattern "slide ?thing to the dish")

      (Beat "reset" "reset-with-orla" orla.id
        "Orla lifts her bottle from the mat and keeps it in her hand. With her other hand she returns the remaining counter to the dish. The strip is bare and the mat is clear. ‘A fresh round,’ she says. Asha watches the counter settle beside the other one. Bryn gives the empty strip a small, careful tap."
        "Orla cleared the mat and returned the first counter."
        :after #("correct-score")
        :reveal #(#(bottle.id orla.id) #(first dish))
        :pattern "clear the game with ?thing")

      (Beat "offer" "offer-stone" bryn.id
        "Bryn points to the smooth stone in the dish. ‘We have this as well as the bottle. We could try to reach two with different things, as we meant to before.’ Asha turns the dish so that everyone can see the stone. Orla says she is willing to place her own bottle, but she would rather not throw it."
        "Bryn offered the stone for a round with different objects."
        :after #("reset")
        :pattern "hear the offer from ?thing")

      (Beat "negotiate" "negotiate-round" asha.id
        "‘Or count each time the stone lands,’ Asha says. ‘Then I can use the stone twice, and say when it's a second landing.’ Bryn likes that they would not need another object. Orla likes keeping her bottle in her hand. They agree that either rule can work if everyone knows it before the round. Asha asks you to choose which game they will play."
        "The players agreed to let the visitor choose between two clear rules."
        :after #("offer")
        :pattern "settle the rules with ?thing")

      (Beat "choose-objects" "choose-objects" asha.id
        "You choose the game with different objects. ‘One point for the bottle and one for the stone, if both are on the mat,’ Asha says. Bryn repeats, ‘Each thing only once.’ Orla agrees to place her bottle herself. Nobody has moved either object for the round yet. Asha rubs her thumb over the edge of the dish and waits."
        "The players chose to count different objects."
        :after #("negotiate") :group "final-rule"
        :pattern "choose different objects with ?thing")

      (Beat "place-bottle" "place-owned-bottle" orla.id
        "Orla lowers her cream bottle onto the mat, with its steel base toward the edge. She lets go only when it is still. ‘One possible point,’ she says. Bryn starts to reach for a counter, then pulls their hand back. ‘When we count,’ they say. Asha grins and points to the stone waiting in the dish."
        "Orla placed her bottle on the mat."
        :after #("choose-objects")
        :reveal #(#(bottle.id mat))
        :pattern "invite ?thing to place her bottle")

      (Beat "place-stone" "place-game-stone" asha.id
        "Asha lifts the stone from the dish and sets it on the mat beside the bottle. It makes a small, dry tap. ‘Two things,’ she says, holding her hands apart over them. ‘Not two bottles.’ Orla laughs. Bryn leans close enough to see the gap between the stone and the bottle, then asks if the players are ready to count."
        "Asha placed the stone beside the bottle."
        :after #("place-bottle")
        :reveal #(#(stone mat))
        :pattern "invite ?thing to place the stone")

      (Beat "count-objects" "count-distinct" bryn.id
        "Bryn puts one counter on the strip for the bottle and the other for the stone. ‘Two different things on the mat,’ they say. This time Asha points to each object as Bryn names it. Orla does not touch the bottle again; there is no need to make it arrive a second time. The two counters sit apart on the strip."
        "Bryn marked one point for each of the two objects."
        :after #("place-stone")
        :reveal #(#(first strip) #(second strip))
        :pattern "count the different things with ?thing")

      (Beat "objects-end" "finish-objects" orla.id
        "Orla looks at the two counters and gives Asha a quick smile. ‘We reached two without my bottle going anywhere twice.’ Asha points out that the stone is smaller, but still counts as one whole thing. Bryn laughs and keeps their hands off the strip. The bottle and stone remain where their players placed them, side by side on the mat."
        "The object round ended with both things on the mat."
        :after #("count-objects")
        :pattern "finish the object round with ?thing")

      (Beat "choose-landings" "choose-landings" asha.id
        "You choose the game of counting each time the stone lands. Asha holds up two fingers. ‘The stone has to leave the mat between them,’ she says. Bryn agrees to put down a counter after each landing. Orla says she will keep her bottle in her hand and watch. The stone is still in the dish; choosing the rule has not made it move."
        "The players chose to count two separate times the stone landed."
        :after #("negotiate") :group "final-rule"
        :pattern "choose stone landings with ?thing")

      (Beat "first-landing" "make-first-landing" asha.id
        "Asha takes the stone from the dish and throws it a short way, gently. It lands near the middle of the mat with a soft tap. Bryn moves the first counter from the dish to the strip. ‘One landing,’ they say, and wait. Asha looks pleased, but keeps her hand back until everyone has seen where the stone came to rest."
        "The stone landed once and Bryn marked one point."
        :after #("choose-landings")
        :reveal #(#(stone mat) #(first strip))
        :pattern "start the stone round with ?thing")

      (Beat "lift-stone" "lift-between-landings" asha.id
        "Asha picks up the stone and holds it in her palm. The place it landed is clear. ‘It has to come off before it can land again,’ she says. Bryn leaves the one counter on the strip; lifting the stone does not add a point. Orla watches Asha's hand and shifts her bottle against her side, making room for the next throw."
        "Asha lifted the stone between the two times it landed."
        :after #("first-landing")
        :reveal #(#(stone asha.id))
        :pattern "ask ?thing to lift the stone")

      (Beat "second-landing" "make-second-landing" asha.id
        "Asha throws the stone again. It touches the mat near one corner and stays there. ‘That's the second landing,’ she says, before Bryn can reach for the dish. Bryn moves the second counter onto the strip. Orla looks from the single stone to the pair of counters and nods. This time the two counters mean two separate arrivals."
        "The stone landed a second time and Bryn marked it."
        :after #("lift-stone")
        :reveal #(#(stone mat) #(second strip))
        :pattern "continue the stone round with ?thing")

      (Beat "landings-end" "finish-landings" asha.id
        "Asha picks the stone off the mat and returns it to the dish. ‘The stone landed twice, but it's just one stone,’ she says. Bryn holds up two fingers, then folds one down, and Asha laughs. Orla still has her bottle; she pats it gently. The stone rests in the dish now, while the two counters remain on the strip."
        "The landing round ended with the stone in the dish."
        :after #("second-landing")
        :reveal #(#(stone dish))
        :pattern "finish the landing round with ?thing")

      (Beat "bottle-talk" "hear-bottle-story" orla.id
        "Orla says she brought her bottle out from its shelf at home. ‘I use it for a drink. I thought its round edge might make it interesting for our little game, so I slid it onto the mat.’ She smiles at Asha. ‘I can shift it myself. If you'd like to borrow it, ask me first; it isn't a prize for the contest.’"
        "Orla explained why her bottle is outside and how to ask for it."
        :pattern "ask ?thing about her bottle")

      (Beat "bryn-memory" "hear-bryn-memory" bryn.id
        "‘The first time I saw the bottle reach the mat, I put down a counter,’ Bryn says. ‘Then Orla lifted it and sent it back. I put down another without thinking about what our rule said.’ They make a small circle in the air with a finger. ‘I remember the two arrivals. Asha remembered what we had agreed to count.’"
        "Bryn described the mistake in the earlier round."
        :after #("recount")
        :pattern "ask ?thing about the mistake")

      (Beat "orla-memory" "hear-orla-memory" orla.id
        "Orla remembers the first round with a little shake of her head. ‘I thought Bryn was quick with the counters. I didn't stop to ask what each one meant.’ She glances at Asha. ‘You did, though.’ Asha raises and lowers her shoulders, but her smile is wide. Orla says she likes a game in which someone can stop it and ask a question."
        "Orla recalled not noticing the mistaken count."
        :after #("recount")
        :pattern "ask ?thing about the earlier round")

      (Beat "asha-rules" "hear-rule-difference" asha.id
        "Asha draws two small circles in the air, then points at one fingertip twice. ‘Different things means the bottle and the stone can each count once. Counting each time the stone lands means the same stone can count again if it comes off and lands again.’ She drops her hands. ‘Those are different games. We just have to say which one we're playing.’"
        "Asha explained the difference between the two proposed rules."
        :after #("negotiate")
        :pattern "ask ?thing about the two games")

      (Beat "strip-talk" "hear-strip-plan" bryn.id
        "Bryn traces the edge of the score strip without touching a counter. ‘I like being able to see the points,’ they say. ‘But the counters don't tell us what they stand for by themselves.’ They ask you to name a thing or a landing when a counter goes down. ‘Then I can listen as well as count,’ they add."
        "Bryn described a way to make each point clear."
        :after #("correct-score")
        :pattern "discuss the strip with ?thing")
    )
    :rooms [road.id turn.id home.id]
    :closed [home.id]
    :cast {orla.id road.id asha.id road.id bryn.id road.id}
    :props {bottle.id mat
            mat road.id dish road.id strip road.id
            first strip second strip stone dish}
    :local {
      mat (Entity "feature" "the game mat" #("mat")
        "A small mat lies flat on the paving.")
      dish (Entity "feature" "the small dish" #("dish")
        "A shallow dish has room for the stone and the counters.")
      strip (Entity "feature" "the score strip" #("strip" "score strip")
        "A narrow strip gives the counters a place of their own.")
      first (Entity "feature" "the first counter" #("first counter")
        "A small counter for a point in the game.")
      second (Entity "feature" "the second counter" #("second counter")
        "A small counter for a point in the game.")
      stone (Entity "feature" "the game stone" #("stone")
        "A small, smooth stone used in the game.")}
    :fixtures [bottle.id mat dish strip first second stone]
    :open-holders {mat "on" dish "in" strip "on"}
    :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn")
              bottle.id #("bottle" "water bottle")}
    :answers {
      "where is orlas bottle" bottle-place
      "where is the stone" stone-place
      "what is on the score strip" score-state
      "what rule did they choose" rule-state
      "what did asha notice" notice-state
      "what happened in the final round" round-state}
    :village v))

(setv common
  #("ask asha finn what she noticed"
    "ask bryn to recall the count"
    "slide second counter to the dish"
    "clear the game with orla"
    "hear the offer from bryn"
    "settle the rules with asha"))

(setv object-route
  #("choose different objects with asha"
    "invite orla finn to place her bottle"
    "invite asha to place the stone"
    "count the different things with bryn"
    "finish the object round with orla"))

(setv landing-route
  #("choose stone landings with asha"
    "start the stone round with asha"
    "ask asha to lift the stone"
    "continue the stone round with asha"
    "finish the landing round with asha"))

(setv walkthroughs
  {"objects-end" (+ common object-route)
   "landings-end" (+ common landing-route)})

(setv optional-walkthroughs
  {"objects-end"
    (+ common
       #("ask orla about her bottle"
         "ask bryn about the mistake"
         "ask orla about the earlier round"
         "ask asha about the two games"
         "discuss the strip with bryn"
         "where is orlas bottle"
         "what is on the score strip"
         "go to mirror turn"
         "go to dock leaf"
         "choose different objects with asha"
         "what rule did they choose"
         "invite orla to place her bottle"
         "where is orlas bottle"
         "invite asha to place the stone"
         "where is the stone"
         "count the different things with bryn"
         "what is on the score strip"
         "finish the object round with orla"))
   "landings-end"
    (+ common
       #("ask orla about her bottle"
         "ask bryn about the mistake"
         "ask asha about the two games"
         "discuss the strip with bryn"
         "where is the stone"
         "what is on the score strip"
         "choose stone landings with asha"
         "what rule did they choose"
         "start the stone round with asha"
         "where is the stone"
         "what is on the score strip"
         "ask asha to lift the stone"
         "where is the stone"
         "continue the stone round with asha"
         "where is the stone"
         "what is on the score strip"
         "finish the landing round with asha"))})
