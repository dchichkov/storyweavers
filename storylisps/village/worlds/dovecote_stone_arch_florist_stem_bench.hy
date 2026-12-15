"An outdoor welcome for Em, with a card that won't quite fit."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bench (v.fact "stone-arch-florist-stem-bench")
      road (v.fact "pear-tree-row")
      shop (v.fact "stone-arch-florist")
      nell (v.fact "nell-reed")
      ivo (v.fact "ivo-daw")
      em (v.fact "em-daw")
      box "welcome-card-box"
      easel "welcome-card-easel"
      card "welcome-card-folded-card"
      ribbon "welcome-card-ribbon"
      stems "welcome-card-stems"
      turn "welcome-card-far-turn")

(assert (and (= (get bench.fields "access") "public")
             (= (get bench.fields "setting") "inside")
             (= (bench.attribute "ground") "tile")))
(assert (and (= (bench.one "street") road.id)
             (= (bench.one "building") shop.id)
             (in bench.id (road.targets "places"))))
(assert (= (road.attribute "access") "open"))
(assert (and (in nell.id (shop.targets "workers"))
             (in em.id (shop.targets "stewards"))
             (in em.id (ivo.targets "parent"))))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("stone-arch-florist-stem-bench" "pear-tree-row"
                     "stone-arch-florist" "nell-reed" "ivo-daw" "em-daw"))

(defn card-place [w]
  (at-item w card))

(defn gap-state [w]
  (cond
    (in "clear-card" w.story)
    "The card stood on the paving during the test. Em had to step around it; the card is off the paving now."
    (in "test-gap" w.story)
    "The card is on the paving where Ivo tested the gap. Em stepped around it."
    (in "predict-gap" w.story)
    "You predicted that the card would leave enough room on the paving. Ivo hasn't tested that yet."
    True
    "Ivo is wondering whether the card will fit on the paving. No one has tested it yet."))

(defn welcome-state [w]
  (cond
    (in "hand-end" w.story)
    "Em has the card and Ivo has the ribbon. The welcome is in Em's hands."
    (in "easel-end" w.story)
    "The open card and ribbon are on the easel, where Em can read them."
    (in "give-card" w.story)
    "Em has the open card. The ribbon is still on the box."
    (in "stand-card" w.story)
    "The open card is on the easel. The ribbon is still on the box."
    (in "choose-hand" w.story)
    "You chose to give Em the card, but it is still on the box."
    (in "choose-easel" w.story)
    "You chose the easel, but the card is still on the box."
    (in "open-card" w.story)
    "Em has seen the message. The open card is on the box while you consider where it should go."
    (in "greet-em" w.story)
    "Em has arrived, but the message is still folded inside the card."
    True
    "Nell and Ivo are preparing a welcome for Em."))

(defn arrival-state [w]
  (cond
    (in "greet-em" w.story)
    "Em arrived while Ivo was testing the card. They have only a little time and would like to see the welcome now."
    (in "test-gap" w.story)
    "Em came around the turn during the test. They stepped around the card and haven't yet seen the message."
    True
    "Em hasn't arrived at the box yet."))

(defn flower-place [w]
  (at-item w stems))

(defn message-state [w]
  (if (in "open-card" w.story)
    "The card is open to the words Welcome Em, with flowers drawn around them."
    "The message is folded inside the card."))

(setv story-type
 (connected-story
  "Em and the Card at the Curb"
  road.id
  "A folded card tips toward the curb. Ivo catches it by one corner and sets it back on a small box beside Nell's flowers. ‘That was nearly the surprise,’ he says. Nell, who works at Stone Arch Florist, wants to welcome Em without taking up the paved way. The Stem Bench is inside; today she has brought a few stems outside. Em is expected later."
  "Help Nell and Ivo welcome Em while keeping the public way clear."
  {"easel-end" #("welcome-on-easel" "The card stays open on the easel, beside the ribbon.")
   "hand-end" #("welcome-in-hand" "Em takes the card with them; Ivo keeps the ribbon.")}
  #(
    (Beat "signal-start" "signal-start" nell.id
     "You catch Nell's eye before the card can tip again. She steadies the box with her boot. ‘Ivo made the card. I brought the stems from the shop, but I don't want our welcome in anyone's way.’ Ivo holds his hands apart. ‘It needs to be big enough for Em to see from the turn. A little card won't do!’"
     "Nell and Ivo began arranging the welcome."
     :pattern "signal ?thing about the welcome")

    (Beat "predict-gap" "predict-gap" ivo.id
     "Ivo points to the paving in front of the box. You predict that his folded card will stand there with enough room to pass. He squints at the gap, then grins. ‘That's what I thought. Let's see, not just guess.’ Nell stays by the box, watching the open way rather than moving the flowers into it."
     "You predicted that the card would leave room to pass."
     :after #("signal-start") :pattern "predict the gap with ?thing")

    (Beat "test-gap" "test-gap" ivo.id
     "Ivo sets the card on the paving, its blank back toward the turn. It stands for a moment. Then Em comes around the corner sooner than expected and steps out around it. ‘Oh! Is this a new sign?’ they ask. Ivo's smile slips. The card stayed upright, but your prediction about the room to pass was wrong."
     "Ivo put the card on the paving; Em arrived and stepped around it."
     :after #("predict-gap") :reveal #(#(card road.id) #(em.id road.id))
     :pattern "test the gap with ?thing")

    (Beat "greet-em" "greet-em" em.id
     "Em looks from the blank card to Ivo. ‘I've only a little time, but I can stop for a welcome.’ Ivo presses his lips together, then laughs. ‘You weren't meant to be here yet.’ Nell smiles at Em. The words are still folded inside; the card remains where Ivo set it, between the box and the open way."
     "Em can stop briefly and has not yet seen the message."
     :after #("test-gap") :pattern "greet ?thing at the turn")

    (Beat "clear-card" "clear-card" ivo.id
     "You lift the card from the paving and set it on the box. Ivo holds a corner while you turn it away from the edge. The space where Em stepped around it is clear again. ‘I thought standing up was the hard part,’ he says. Nell touches the box, not the card. ‘You found out something else too.’"
     "You moved the card from the paving back onto the box."
     :after #("greet-em") :reveal #(#(card box))
     :pattern "clear the paving with ?thing")

    (Beat "open-card" "open-card" nell.id
     "You open the card on the box. Inside, Ivo has written WELCOME EM in tall, uneven letters, with a flower at each end. Em leans close and reads without stepping into the way. ‘You kept that quiet!’ they say. Ivo's ears turn pink. Nell slides the loose stems together on the box; the card stays where you opened it."
     "You opened the card and Em saw the message."
     :after #("clear-card") :pattern "open the welcome with ?thing")

    (Beat "compare-places" "compare-places" em.id
     "Em runs a finger above a drawn flower without touching the ink. ‘I'd like to keep this. But I could read it here first if you want it to stand for a little while.’ Nell points out the small easel behind the box. Ivo likes both ideas: a card people can see, or a card Em can carry away."
     "Em offered to hold the card or read it on the easel."
     :after #("open-card") :pattern "compare the places with ?thing")

    (Beat "notice-ribbon" "notice-ribbon" ivo.id
     "Ivo lifts one end of the ribbon and lets it fall back on the box. ‘I brought this for the card, but it keeps sliding off.’ The ribbon is long enough to loop over the easel. He could also keep it himself if Em takes the card. Nell asks you to choose; neither the card nor the ribbon moves yet."
     "Ivo showed how the ribbon could be used."
     :after #("compare-places") :pattern "consider the ribbon with ?thing")

    (Beat "choose-easel" "choose-easel" nell.id
     "You choose the easel. Nell looks pleased. ‘Then the flowers can stay here and the card can stand behind them. Em can read it from this side of the box.’ Em agrees to stay for that. Ivo reaches for the card, then waits for you; choosing a place has not moved it from the box."
     "You chose to display the card on the easel."
     :after #("notice-ribbon") :group "card-place-choice"
     :pattern "choose the easel with ?thing")

    (Beat "stand-card" "stand-card" nell.id
     "You lift the open card from the box and stand it on the easel behind the flowers. Nell holds the little frame steady until you let go. The letters face Em, and the card no longer rests on the box. Ivo bends to see it from Em's side. ‘It's still big,’ he says, ‘even back there.’"
     "You moved the open card onto the easel."
     :after #("choose-easel") :reveal #(#(card easel))
     :pattern "stand the card with ?thing")

    (Beat "loop-ribbon" "loop-ribbon" ivo.id
     "You take the ribbon from the box and loop it over the top of the easel. Ivo catches the other end before it slides down, then lays it across the frame. The ribbon stays there beside the card. Em moves their head to read between the ends. ‘That flower looks like it has very long leaves,’ they say."
     "You and Ivo put the ribbon on the easel."
     :after #("stand-card") :reveal #(#(ribbon easel))
     :pattern "loop the ribbon with ?thing")

    (Beat "easel-end" "finish-easel" em.id
     "Em reads the card once more, slowly this time. Ivo points out that the flower on the left has an extra petal. ‘That's the best one,’ Em says, and he gives a little bow. Nell takes a stem from the bunch to show them its pale tip. The card and ribbon remain on the easel behind the box."
     "Em enjoyed the welcome displayed on the easel."
     :after #("loop-ribbon") :pattern "finish the easel welcome with ?thing")

    (Beat "choose-hand" "choose-hand" em.id
     "You choose to give Em the card. Their face lights up. ‘Then I can keep it with me. I'd like another look before I go.’ Ivo nods, though he glances once at the little easel. Nell tells him the flowers are still there for the moment. The open card remains on the box until someone actually lifts it."
     "You chose to give the card to Em."
     :after #("notice-ribbon") :group "card-place-choice"
     :pattern "choose the card for ?thing")

    (Beat "give-card" "give-card" em.id
     "You lift the open card from the box and pass it to Em. They take it by both edges and hold it close enough to read the small flower petal shapes. The box is left with the stems and ribbon. Ivo stands on his toes. ‘The tall letters took a long time,’ he says. ‘I can tell,’ Em replies."
     "You transferred the card from the box to Em."
     :after #("choose-hand") :reveal #(#(card em.id))
     :pattern "give the card to ?thing")

    (Beat "save-ribbon" "save-ribbon" ivo.id
     "You lift the ribbon from the box and offer it to Ivo. He takes it and wraps it loosely around his hand. ‘I can use it another day,’ he says. Em keeps hold of the card; the ribbon hasn't been tied around it. Nell arranges the stems in a small bunch on the box, where their pale ends show."
     "You gave the ribbon to Ivo."
     :after #("give-card") :reveal #(#(ribbon ivo.id))
     :pattern "save the ribbon with ?thing")

    (Beat "hand-end" "finish-hand" em.id
     "Em folds the card carefully, still holding it. ‘A welcome I can take with me,’ they say. Ivo shows them the ribbon around his hand and promises to find another use for it. Nell offers a stem to smell, and Em leans in with a quick smile. The card does not go back on the box."
     "Em kept the card in their hands."
     :after #("save-ribbon") :pattern "finish the carried welcome with ?thing")

    (Beat "bench-story" "hear-bench" nell.id
     "Nell points toward the florist. ‘The Stem Bench is the name of a place inside. It's for sweeping, not sitting. There's tile underfoot and a clear sign there.’ She brought these stems out earlier because Ivo wanted Em to see the welcome on arrival. ‘I like the quiet light inside, but Ivo had other ideas today.’"
     "Nell described the Stem Bench and why she brought stems outside."
     :after #("signal-start") :pattern "hear the bench story from ?thing")

    (Beat "ivo-letters" "hear-letters" ivo.id
     "Ivo traces a tall letter in the air. ‘I made the first one too narrow, so the next one had to be wider. Then I liked them that way.’ He laughs at his own uneven writing. He wanted Em to see the welcome without having to search for tiny words. Nell says she likes the flowers at the ends."
     "Ivo described making the card's letters."
     :after #("open-card") :pattern "hear about the letters from ?thing")

    (Beat "nell-flowers" "smell-flowers" nell.id
     "Nell holds the ends of the stems together on the box so you can smell them. Their smell is light, with a little grass in it. ‘I didn't want a great armful,’ she says. ‘Just enough to make Ivo's card look like a welcome from both of us.’ She leaves the bunch on the box."
     "Nell shared the smell of the stems."
     :after #("signal-start") :pattern "smell the stems with ?thing")

    (Beat "em-turn" "hear-turn" em.id
     "Em points back toward the turn. ‘I saw the blank side first. I thought Ivo had made a sign for the shop.’ They laugh. ‘Then I saw his face and knew I'd come at the wrong time for a surprise.’ Ivo says there was no wrong time to arrive, only a very awkward place for a card."
     "Em described what they saw on arriving."
     :after #("greet-em") :pattern "hear about the turn from ?thing")

    (Beat "ivo-gap" "hear-gap" ivo.id
     "Ivo holds his hands apart again, then makes the gap between them wider. ‘I measured it with my eyes, and I forgot a person has to fit past, not just the card.’ He looks toward Em. ‘You had to step around it.’ Em nods. ‘I did. I'm glad you tried it while someone could see what happened.’"
     "Ivo explained what he learned from the test."
     :after #("clear-card") :pattern "hear about the gap from ?thing")
    )
  :rooms [road.id]
  :cast {nell.id road.id ivo.id road.id em.id turn}
  :props {box road.id easel road.id card box ribbon box stems box turn None}
  :local {box (Entity "feature" "the small box" #("box")
                "A small box beside the curb, with room on top.")
          easel (Entity "feature" "the little easel" #("easel")
                  "A little frame behind the box, made to hold a card.")
          card (Entity "feature" "the folded card" #("card")
                 "Ivo's card has a blank back and a message inside.")
          ribbon (Entity "feature" "the ribbon" #("ribbon")
                   "A long ribbon with two loose ends.")
          stems (Entity "feature" "the flower stems" #("stems" "flowers")
                  "A small bunch of pale-tipped stems.")
          turn (Entity "feature" "the far turn" #("far turn")
                 "The turn beyond the box.")}
  :fixtures [box easel card ribbon stems turn]
  :open-holders {box "on" easel "on"}
  :aliases {nell.id #("nell") ivo.id #("ivo") em.id #("em")}
  :answers {"where is the card" card-place
            "what happened to the gap" gap-state
            "what is the welcome plan" welcome-state
            "where is em" arrival-state
            "where are the flowers" flower-place
            "what does the card say" message-state}
  :village v))

(setv common
 #("signal nell about the welcome"
   "where is the card"
   "predict the gap with ivo"
   "where is the card"
   "test the gap with ivo"
   "where is the card"
   "greet em at the turn"
   "where is the card"
   "clear the paving with ivo"
   "where is the card"
   "open the welcome with nell"
   "compare the places with em"
   "consider the ribbon with ivo"
   "where is the card"))

(setv easel-route
 #("choose the easel with nell"
   "where is the card"
   "stand the card with nell"
   "where is the card"
   "loop the ribbon with ivo"
   "where is the card"
   "finish the easel welcome with em"))

(setv hand-route
 #("choose the card for em"
   "where is the card"
   "give the card to em"
   "where is the card"
   "save the ribbon with ivo"
   "where is the card"
   "finish the carried welcome with em"))

(setv walkthroughs
 {"easel-end" (+ common easel-route)
  "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
 {"easel-end"
  (+ common
     #("hear the bench story from nell"
       "smell the stems with nell"
       "hear about the letters from ivo"
       "hear about the turn from em"
       "hear about the gap from ivo")
     easel-route)
  "hand-end"
  (+ common
     #("hear about the turn from em"
       "hear about the gap from ivo"
       "hear the bench story from nell"
       "smell the stems with nell"
       "hear about the letters from ivo")
     hand-route)})
