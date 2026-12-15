"A loose instruction and a satchel on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "lou-hart-satchel")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      home (v.fact "gorsewell-21-gorse-way")
      pump (v.fact "gorse-pump-house")
      road (v.fact "gorse-way")
      cloth "lou-turn-cloth"
      middle "lou-turn-middle"
      edge "lou-turn-edge"
      side "lou-turn-side"
      card "lou-turn-card"
      stone "lou-turn-stone")

(assert (= (satchel.one "owner") lou.id))
(assert (satchel.allowed? "shift" lou.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (road.attribute "access") "open")))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (in lou.id (kit.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (get pump.fields "access") "staff")
             (= (home.one "street") road.id)
             (= (pump.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("lou-hart-satchel" "lou-hart" "kit-hart"
                     "gorsewell-21-gorse-way" "gorse-pump-house" "gorse-way"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (cond
    (and (= (.get w.positions card) middle)
         (= (.get w.positions satchel.id) middle))
      "The route card is under Lou's satchel, in the middle of the cloth. Kit can't see it."
    True (at-item w card)))

(defn readings [w]
  (cond
    (in "compare-readings" w.story)
      "Kit meant to shift the satchel to the edge. Lou first turned it in place. Both fit the words Kit used."
    (in "shift-edge" w.story)
      "Lou has tried turning the satchel in place and shifting it to the edge. Kit can now compare the two."
    (in "turn-middle" w.story)
      "Lou turned the satchel in place. Kit has another reading to show them."
    (in "catch-words" w.story)
      "Kit said to turn it by the edge. Lou and Kit haven't yet shown both ways to read that."
    True "Kit has just said to turn it by the edge. Lou is still holding the satchel."))

(defn plan [w]
  (cond
    (in "middle-end" w.story)
      "Lou has the satchel in the middle; Kit's card is at the side."
    (in "seat-middle" w.story)
      "Lou has put the satchel in the middle, with the card at the side."
    (in "slide-card" w.story)
      "The card is at the side. Lou hasn't moved the satchel from the edge yet."
    (in "choose-middle" w.story)
      "You proposed the middle. The satchel is still at the edge and the card is still in the middle."
    (in "edge-end" w.story)
      "Lou's satchel is at the edge, the stone is at the side, and Kit's card is in the middle."
    (in "set-stone" w.story)
      "The stone is at the side. The satchel is still at the edge and the card is in the middle."
    (in "choose-edge" w.story)
      "You proposed the edge. Nothing moved when you made the suggestion."
    (in "compare-readings" w.story)
      "Lou and Kit are ready to choose a clear instruction."
    True "They haven't chosen a final arrangement."))

(defn card-visibility [w]
  (if (and (= (.get w.positions card) middle)
           (= (.get w.positions satchel.id) middle))
      "The satchel covers the card. Kit can't see the route now."
      "The card isn't under the satchel. Kit can see the route now."))

(defn mistake [w]
  (cond
    (in "shift-edge" w.story)
      "Lou first turned the satchel in place and covered the card. They then shifted it to the edge, revealing the card."
    (in "turn-middle" w.story)
      "Lou turned the satchel in place and set it over the card. Kit can't see the route."
    True "Lou hasn't set the satchel down yet."))

(setv story-type
  (connected-story
    "Lou and Kit at the Edge"
    road.id
    "‘Turn it by the edge!’ Kit calls. Lou turns their satchel in their hands, then stops. A small route card lies on a cloth at their feet on Gorse Way; a stone rests on the paving. Kit reaches toward the card, his finger nearly under the bag. ‘Wait,’ he says. ‘That's not what I meant.’"
    "Help Lou and Kit try both readings, then give them a clear instruction for the satchel and the route card."
    {"middle-end" #("satchel-in-middle" "The satchel rests in the middle of the cloth, and the route card is at the side.")
     "edge-end" #("satchel-at-edge" "The satchel rests at the edge of the cloth, and the route card is in the middle.")}
    #(
      (Beat "catch-words" "catch-words" kit.id
        "Kit keeps his finger above the cloth and looks up at Lou. ‘I said turn it by the edge. I meant the edge of the cloth, not the edge of the bag.’ Lou holds the tan satchel still. ‘I heard a turn of the bag,’ they say. Kit asks you to stay and watch: he wants to know why his words led Lou somewhere else."
        "Kit and Lou noticed two possible readings."
        :pattern "catch ?thing at the corner")

      (Beat "hear-lou" "hear-lou" lou.id
        "Lou points to the little route card in the middle of the cloth. Kit has drawn a line toward the pump house, and they want to keep the cloth flat while he adds a turn. ‘I brought my satchel out with me,’ Lou says. ‘It's light, but it can hold a bit of cloth. Let's try what I heard before we change the words.’"
        "Lou offered to show their reading with their own satchel."
        :after #("catch-words") :pattern "hear ?thing explain the attempt")

      (Beat "turn-middle" "turn-middle" lou.id
        "At your suggestion, Lou turns the satchel in their hands and sets it in the middle of the cloth. Its broad tan side comes down over the route card. Kit makes a small noise. ‘Oh. I can't see my line.’ Lou lifts their hands away, surprised. They had expected the turn alone to leave Kit enough room to draw."
        "Lou turned the satchel and set it over the card."
        :after #("hear-lou")
        :reveal #(#(satchel.id middle))
        :pattern "show the first turn with ?thing")

      (Beat "find-hidden" "find-hidden" kit.id
        "Kit bends until his curls nearly touch the satchel. A corner of the card had been beside his finger; now he can't see the route. ‘The bag turned, but it didn't go to the cloth edge,’ he says. He doesn't pull the card out from under Lou's satchel. Instead he points to the clear strip at the edge and waits."
        "Kit noticed that the first turn covered his route."
        :after #("turn-middle") :pattern "find the missing line with ?thing")

      (Beat "shift-edge" "shift-edge" lou.id
        "Lou lifts their satchel and shifts it from the middle to the edge Kit pointed to. The card appears again, its pencilled line still where Kit left it. Lou sets the bag down without turning it over. ‘This is what you wanted to show me?’ Kit nods. The cloth gives a soft rustle, but the satchel holds that edge down."
        "Lou shifted the actual satchel to the cloth edge, revealing the card."
        :after #("find-hidden")
        :reveal #(#(satchel.id edge))
        :pattern "try the cloth edge with ?thing")

      (Beat "compare-readings" "compare-readings" kit.id
        "Kit points first to the middle, then to the edge. ‘One turn changed which way the bag faced. The other moved the bag over here. I wanted the second one.’ Lou nods, then touches the loose side of the cloth. ‘Now we know what you meant. We can choose where everything should stay and say it plainly.’"
        "Kit distinguished the two readings and identified his meaning."
        :after #("shift-edge") :pattern "compare both turns with ?thing")

      (Beat "satchel-owner" "satchel-owner" lou.id
        "Lou pats the air beside their satchel rather than reaching for it. ‘It's mine. I brought it because I knew I could shift it myself.’ Their voice is warm, but firm on that last word. ‘You can point out a place, and I'll decide whether to set it there.’ Kit says he can work with that; his drawing isn't going anywhere."
        "Lou explained that they will handle their own satchel."
        :after #("hear-lou") :pattern "ask ?thing whose satchel it is")

      (Beat "kit-wish" "kit-wish" kit.id
        "‘I want the line to fit on the card,’ Kit says. He holds his hands a little apart to show how much room he wants for the next turn. ‘And I want Lou to know which turn I mean when I say turn.’ He gives a quick smile. ‘Those are two different turns. I didn't think about that when I called out.’"
        "Kit wants room for his route and words Lou can follow."
        :after #("catch-words") :pattern "ask ?thing what he wants")

      (Beat "card-lines" "card-lines" card
        "A pencil line runs across the small card, with a bend near one end. Kit drew it to show a route toward the pump house; the card is his drawing, not a notice from the building. The pencil has left a dark, slightly rough line. There is enough clear paper beside it for another turn if he can see that part."
        "The route card has room for Kit's next pencil line."
        :after #("shift-edge") :pattern "trace the lines on ?thing")

      (Beat "cloth-detail" "cloth-detail" lou.id
        "Lou describes the cloth they spread on the paving: a light piece with enough room for Kit's card and a weight. ‘I wanted somewhere clean for his drawing,’ they say. ‘I didn't think the bag would cover so much of it.’ A breeze brushes their sleeve. Lou watches the cloth for a moment, then looks back at Kit."
        "Lou explained why they brought out the cloth."
        :after #("hear-lou") :pattern "ask ?thing about the cloth")

      (Beat "word-detail" "word-detail" lou.id
        "‘I heard the edge of the satchel,’ Lou says, showing a small turning motion with an empty hand. ‘Kit was pointing out the edge of the cloth. I was looking at the bag, so I missed his finger.’ They pause. ‘Next time, I can look where he points as well as listen. And he can name the thing he means.’"
        "Lou explained why they heard the first reading."
        :after #("compare-readings") :pattern "ask ?thing how they heard it")

      (Beat "route-detail" "route-detail" kit.id
        "Kit describes his pencil line without adding to it. ‘This bend is where I want to show the way along Gorse Way toward the pump house. I want another line beside it, so I can tell the two parts apart.’ He draws the shape in the air with one finger. ‘It doesn't need to be a special map. I just want to read it.’"
        "Kit described the route he wants to draw."
        :after #("shift-edge") :pattern "ask ?thing about his route")

      (Beat "breeze-detail" "breeze-detail" lou.id
        "Lou holds a hand near the cloth and feels the air move. ‘The bag is light, and the cloth is light too. I don't want to guess that either will stay just because I want it to.’ They point out the small stone on the paving. ‘That can hold a corner while Kit draws, if we leave room for his card.’"
        "Lou suggested the stone as another weight."
        :after #("shift-edge") :pattern "ask ?thing about the breeze")

      (Beat "clear-words" "clear-words" kit.id
        "Kit tries out two sentences, counting them on his fingers. ‘Shift the satchel to the edge of the cloth. Or set the satchel in the middle of the cloth.’ He grins at Lou. ‘I have to say where, and I have to say which thing moves.’ Lou answers, ‘That gives me something I can follow without guessing.’"
        "Kit practiced naming the object and its place."
        :after #("compare-readings") :pattern "practise clear words with ?thing")

      (Beat "choose-middle" "choose-middle" lou.id
        "You suggest a new instruction: move the card to the side, then set the satchel in the middle. Lou considers the space. ‘That keeps my bag away from the loose edge, and Kit can still reach his line.’ Kit agrees to try it. Lou doesn't move the satchel yet, and the card stays where it is while you make the plan."
        "You proposed the middle arrangement without moving anything."
        :after #("compare-readings") :group "arrangement"
        :pattern "choose the middle with ?thing")

      (Beat "slide-card" "slide-card" card
        "You slide the route card from the middle to the clear side of the cloth. The pencil line stays face up. Kit follows the card with his finger, then finds the bend again without reaching across the place Lou will use. ‘There,’ he says. ‘I can draw from here.’ The satchel is still at the edge until Lou moves it."
        "You moved Kit's route card to the side."
        :after #("choose-middle")
        :reveal #(#(card side))
        :pattern "slide ?thing to the side")

      (Beat "seat-middle" "seat-middle" lou.id
        "Lou lifts their satchel from the edge and sets it in the middle of the cloth. This time the card is clear of the bag. Lou presses a palm lightly on the satchel, then lets go. ‘The middle of the cloth, not the middle of the card,’ they say. Kit laughs and points to the empty space around his drawing."
        "Lou moved their satchel to the middle; the card remains visible at the side."
        :after #("slide-card")
        :reveal #(#(satchel.id middle))
        :pattern "settle the satchel with ?thing")

      (Beat "middle-end" "middle-end" kit.id
        "Kit bends over the card at the side and adds a short pencil line beside the first. He can see both bends. Lou's satchel holds the middle of the cloth while Kit works, and the loose edge lifts a little in the breeze. ‘I can tell you which line I mean now,’ Kit says. Lou looks over and asks him to show them."
        "Kit added his line with the card at the side and the satchel in the middle."
        :after #("seat-middle") :pattern "finish the side drawing with ?thing")

      (Beat "choose-edge" "choose-edge" lou.id
        "You suggest keeping the satchel at the edge and using the stone at the side. ‘Shift the satchel to the edge of the cloth,’ you say, ‘and set the stone on the side.’ Lou likes leaving the card in the middle. Kit can reach the whole line there. Nothing moves while they agree; the stone is still on the paving."
        "You proposed the edge arrangement without moving anything."
        :after #("compare-readings") :group "arrangement"
        :pattern "choose the edge with ?thing")

      (Beat "set-stone" "set-stone" stone
        "You pick up the small stone from the paving and set it on the clear side of the cloth. It lands with a soft tap. The route card stays in the middle, and Lou's satchel stays at the edge. Kit tests the space with his hand. ‘I can reach the bend without moving either weight,’ he says, and takes up his pencil."
        "You moved the stone onto the side of the cloth."
        :after #("choose-edge")
        :reveal #(#(stone side))
        :pattern "set ?thing on the cloth side")

      (Beat "edge-end" "edge-end" kit.id
        "Kit adds a second pencil line beside the first, working in the middle of the cloth. Lou watches the edge held by their satchel; the stone holds the other side. ‘Shift the bag to the cloth edge,’ Kit says, pleased with the words. Lou smiles. ‘I know which edge you mean now.’ Kit turns the card toward them to show the two lines."
        "Kit added his line with the card in the middle and the satchel at the edge."
        :after #("set-stone") :pattern "finish the middle drawing with ?thing")
    )
    :rooms [road.id home.id pump.id]
    :closed [home.id pump.id]
    :cast {lou.id road.id kit.id road.id}
    :props {satchel.id lou.id
            cloth road.id middle cloth edge cloth side cloth
            card middle stone road.id}
    :local {cloth (Entity "feature" "the drawing cloth" #("cloth")
                    "A light cloth spread on the paving.")
            middle (Entity "feature" "the middle of the cloth" #("middle")
                     "The middle of the drawing cloth.")
            edge (Entity "feature" "the edge of the cloth" #("edge")
                   "A strip at the edge of the drawing cloth.")
            side (Entity "feature" "the side of the cloth" #("side")
                   "A clear place at the side of the drawing cloth.")
            card (Entity "feature" "the route card" #("card")
                   "Kit's small card has a pencil route on it.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, flat stone, heavy enough to hold a little cloth.")}
    :details {satchel.id "Lou's light tan cloth satchel has a plain face and a rounded edge."
              road.id "The paved way is open to the sky. Lou and Kit have spread a cloth beside the path."}
    :aliases {lou.id #("lou") kit.id #("kit") satchel.id #("satchel")}
    :fixtures [satchel.id cloth middle edge side card stone]
    :open-holders {cloth "on" middle "on" edge "on" side "on"}
    :holder-covers {middle satchel.id}
    :answers {"where is lous satchel" satchel-place
              "where is the route card" card-place
              "what did kit mean" readings
              "what is the plan" plan
              "can kit see the card" card-visibility
              "what happened to the card" mistake}
    :village v))

(setv common
  #("catch kit at the corner"
    "hear lou explain the attempt"
    "show the first turn with lou"
    "find the missing line with kit"
    "try the cloth edge with lou"
    "compare both turns with kit"))

(setv walkthroughs
  {"middle-end"
    (+ common #("choose the middle with lou"
                "slide route card to the side"
                "settle the satchel with lou"
                "finish the side drawing with kit"))
   "edge-end"
    (+ common #("choose the edge with lou"
                "set stone on the cloth side"
                "finish the middle drawing with kit"))})

(setv optional-walkthroughs
  {"middle-end"
    (+ common #("ask lou whose satchel it is"
                "ask kit what he wants"
                "trace the lines on route card"
                "ask lou about the cloth"
                "ask lou how they heard it"
                "ask kit about his route"
                "ask lou about the breeze"
                "practise clear words with kit"
                "choose the middle with lou"
                "slide route card to the side"
                "settle the satchel with lou"
                "finish the side drawing with kit"))
   "edge-end"
    (+ common #("ask lou whose satchel it is"
                "ask kit what he wants"
                "trace the lines on route card"
                "ask lou about the cloth"
                "ask lou how they heard it"
                "ask kit about his route"
                "ask lou about the breeze"
                "practise clear words with kit"
                "choose the edge with lou"
                "set stone on the cloth side"
                "finish the middle drawing with kit"))})
