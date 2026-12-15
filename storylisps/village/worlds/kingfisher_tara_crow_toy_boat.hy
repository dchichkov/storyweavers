"Liv loses the middle of a game with Tara's boat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      boat (v.fact "tara-crow-toy-boat")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster")
      vik (v.fact "vik-crow")
      home (v.fact "kingfisher-25-willow-run")
      road (v.fact "willow-run")
      basin "crow-game-basin"
      tray "crow-game-tray"
      flag "crow-game-flag")

(assert (and (= (boat.one "owner") tara.id)
             (boat.allowed? "lend" tara.id)
             (boat.allowed? "shift" tara.id)))
(assert (and (= (boat.attribute "base") "wood")
             (= (get boat.fields "slot") "shelf")
             (= (boat.one "kept-at") home.id)))
(assert (and (= (get tara.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")))
(assert (in vik.id (liv.targets "neighbor")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("tara-crow-toy-boat" "tara-crow" "liv-aster"
                     "vik-crow" "kingfisher-25-willow-run" "willow-run"))

(defn boat-place [w]
  (at-item w boat.id))

(defn flag-place [w]
  (+ (cond
       (in "place-flag" w.story)
       "Liv's first guess got the paper wet; you later placed the flag for the new game. "
       (in "lift-flag" w.story)
       "Liv's first guess got the paper wet, and she lifted the flag out. "
       (in "try-flag" w.story)
       "Liv's first guess put the paper in the water. "
       True "The paper flag has not been in the water. ")
     (at-item w flag)))

(defn liv-memory [w]
  (cond
    (in "test-turn" w.story)
    "Watching the boat turn helped Liv remember: the flag was a signal from the side, not another boat."
    (in "recall-turn" w.story)
    "Liv remembers a turn and a signal, but not how they came together."
    (in "try-flag" w.story)
    "Liv's guess about making the flag sail did not work. She has not found the middle yet."
    True
    "Liv remembers the beginning and the end, but the middle has gone."))

(defn game-choice [w]
  (cond
    (in "choose-old" w.story)
    "You chose to try the remembered game."
    (in "choose-new" w.story)
    "You chose to make a new game on the dry tray."
    True
    "The game has not been chosen yet."))

(defn loan-state [w]
  (if (in "borrow-boat" w.story)
    "Tara lent you her boat for this game. She still owns it."
    "Tara owns the boat. She has not lent it to you yet."))

(setv story-type
  (connected-story
    "The Flag That Tried to Sail" road.id
    "‘Then the flag sails across, and—oh.’ Liv sets a paper flag beside the basin and stops. Tara holds her little boat over the water, waiting for the rest. Liv is older than Tara and a neighbor of her father, Vik. She remembers how their game began and how it ended, but the middle has slipped away. The paper flag, a tray and a basin of water are on Willow Run."
    "Help Tara and Liv recover their game or make a new one."
    {"old-end" #("the-remembered-turn"
                 "The boat floats in the basin; the wet paper flag rests on the tray.")
     "new-end" #("the-dry-course"
                 "The boat rests on the tray, and the flag marks a place on the street.")}

    #((Beat "ask-game" "ask-game" liv.id
       "Liv holds up one finger. ‘The boat started here, and it came home at the end. I know that much.’ Tara watches the water move in the basin. ‘There was a bit in between,’ she says. Liv laughs. ‘A rather good bit, I think. Can you help us find it?’"
       "Liv remembers the ends of the game, but not its middle."
       :pattern "ask ?thing about the game")

      (Beat "try-flag" "try-flag" liv.id
       "You suggest trying Liv's guess. She sets the paper flag on the water beside Tara's hand. For a moment it sits there; then one edge gets wet and folds down. ‘That wasn't a boat,’ Tara says. Liv makes a face. ‘No, and I was so sure it sailed.’ The flag stays in the basin."
       "Liv's guess put the paper flag in the water."
       :after #("ask-game") :reveal #(#(flag basin))
       :pattern "try the flag with ?thing")

      (Beat "ask-tara" "ask-tara" tara.id
       "Tara bends to see the flag. ‘I remember you holding it up, Liv. I don't remember it getting wet.’ Her voice is soft, but she sounds quite sure about that part. Liv looks at the folded edge. ‘Then I put it in the wrong place. Let's get it out before we try anything else.’"
       "Tara remembers Liv holding the flag up."
       :after #("try-flag")
       :pattern "ask ?thing what she remembers")

      (Beat "lift-flag" "lift-flag" liv.id
       "Liv lifts the wet flag by its dry end and lays it on the tray. A little water shines on the paper. ‘There. It can stay flat while we think.’ Tara lowers her boat from above the basin but keeps it in her hand. She looks from the flag to Liv and begins to smile."
       "Liv lifted the flag onto the tray."
       :after #("ask-tara") :reveal #(#(flag tray))
       :pattern "lift the flag with ?thing")

      (Beat "recall-turn" "recall-turn" liv.id
       "Liv traces a small curve in the air. ‘The boat turned. And I did something with the flag, but I can't get the two bits together.’ Tara nods. ‘I remember the turn too. We could try it, or we could make up a different middle. I don't mind which, if we both get a turn.’"
       "Liv recalls a turn and a signal, but not their order."
       :after #("lift-flag")
       :pattern "recall the turn with ?thing")

      (Beat "borrow-boat" "borrow-boat" tara.id
       "You ask Tara if you may use her boat for the game. She turns its round wooden edge in her hand, then gives it to you. ‘Yes. It's light, so please hold it level. You can put it in the basin or on the tray, whichever game we choose.’ Liv makes room beside you."
       "Tara lent you her boat for the game."
       :after #("recall-turn") :reveal #(#(boat.id "pack"))
       :pattern "borrow the boat from ?thing")

      (Beat "choose-old" "choose-old" liv.id
       "You suggest trying the turn Liv remembers. ‘In the water, then,’ Liv says, and holds her hands above the basin as if she can already see the route. Tara points to the near side. ‘Start there. I want to see whether the turn helps us remember.’ You still hold the boat; nothing has been set down."
       "You chose to try the remembered game."
       :after #("borrow-boat") :group "game-choice"
       :pattern "choose the old game with ?thing")

      (Beat "float-boat" "float-boat" tara.id
       "Tara points again, and you lower the boat onto the water at the near side of the basin. It floats, its tan wood bright against the dark water. A small ripple reaches the far edge. Tara draws her hand back. ‘That's the start I remember. Now let's see what the turn does.’"
       "You placed Tara's boat in the basin."
       :after #("choose-old") :carry #(boat.id)
       :reveal #(#(boat.id basin))
       :pattern "float the boat with ?thing")

      (Beat "test-turn" "test-turn" liv.id
       "You give the boat a gentle turn in the water. Liv raises her hand, then stops. ‘The flag! I held it up when the boat turned. It wasn't meant to sail at all.’ Tara grins. ‘And I brought the boat home when you lowered it.’ Liv tries the signal with her empty hand; Tara follows it."
       "The turn helped Liv remember the flag signal."
       :after #("float-boat")
       :pattern "test the turn with ?thing")

      (Beat "old-end" "old-end" tara.id
       "Tara watches Liv lift and lower her hand once more. ‘Home,’ she says, and points to the near edge of the basin. The little boat drifts against it. Liv gives a pleased nod. ‘We found the middle without making the paper sail.’ Tara laughs and leaves her boat afloat for another turn."
       "The remembered game ends with the boat in the basin."
       :after #("test-turn")
       :pattern "finish the old game with ?thing")

      (Beat "choose-new" "choose-new" tara.id
       "You suggest making a new game instead of trying to fill the gap. Tara looks at the tray. ‘A dry boat can have a journey too. Let's make the flag the place it has to reach.’ Liv likes that idea and taps the street beside the tray. You still hold Tara's boat; the flag hasn't moved."
       "You chose to make a new dry game."
       :after #("borrow-boat") :group "game-choice"
       :pattern "choose a new game with ?thing")

      (Beat "set-boat" "set-boat" tara.id
       "You set the boat on the tray, clear of the wet flag. Tara gives the tray a careful little turn. The boat stays where you put it. ‘Good,’ she says. ‘The tray can be the shore, and we can make the boat turn before it sets out.’ Liv studies the space beside the tray."
       "You placed Tara's boat on the tray."
       :after #("choose-new") :carry #(boat.id)
       :reveal #(#(boat.id tray))
       :pattern "set the boat on the tray with ?thing")

      (Beat "place-flag" "place-flag" liv.id
       "You lift the flag by its dry end and place it on the street beside the tray. Its wet edge lies flat against the paving. Liv points between it and the boat. ‘One turn on the shore, then aim for the flag. No water needed.’ Tara tries the turn with a finger beside her boat."
       "You placed the flag on the street as a marker."
       :after #("set-boat") :reveal #(#(flag road.id))
       :pattern "place the flag with ?thing")

      (Beat "new-end" "new-end" tara.id
       "Tara moves her finger from the boat toward the flag, making a long, slow sound like wind. Liv adds a much louder gust, and Tara stops to laugh. ‘That wind nearly sent it past!’ she says. The boat stays on the tray while they decide who will make the next sound."
       "The new game ends with the boat on the tray."
       :after #("place-flag")
       :pattern "finish the new game with ?thing")

      (Beat "ask-paper" "ask-paper" liv.id
       "‘I thought the paper would sit on the water,’ Liv says. ‘I should have tried the edge first.’ She rubs a finger and thumb together, remembering the wet paper. ‘Tara saw it at once. I was watching for a little sail, so I nearly missed the edge folding down.’ She gives Tara a smile of thanks."
       "Liv explains her mistaken guess about the paper."
       :after #("lift-flag")
       :pattern "ask ?thing about the paper")

      (Beat "ask-sailing" "ask-sailing" tara.id
       "Tara smiles at the basin. ‘I like watching the boat turn slowly. If I push it too hard, it reaches the other side before I can say anything.’ She makes a small curve with one finger. ‘Liv likes giving it a big story. I like making it wait until I'm ready to hear the end.’"
       "Tara describes how she likes to play."
       :after #("ask-tara")
       :pattern "ask ?thing about sailing")

      (Beat "ask-wood" "ask-wood" tara.id
       "‘It's wood underneath the gray trim,’ Tara says. ‘The edge is round, so it's nice to hold.’ She makes a small oval with her hands. ‘I keep it on a shelf at home. When I lent it to you, I wanted you to have a turn with it, not just watch me play.’"
       "Tara describes her boat and why she lent it."
       :after #("borrow-boat")
       :pattern "ask ?thing about the wood")

      (Beat "ask-first" "ask-first" liv.id
       "Liv taps the air above the near side of the basin. ‘The first part was simple: Tara started the boat here, and I watched. Earlier I could remember that much even when the middle had gone.’ She smiles at Tara. ‘You always gave me time to make up a very long name for the place.’"
       "Liv describes the beginning she remembered."
       :after #("recall-turn")
       :pattern "ask ?thing about the first part"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tara.id road.id liv.id road.id}
    :props {boat.id tara.id basin road.id tray road.id flag tray}
    :local {basin (Entity "feature" "the water basin" #("basin")
                          "A basin of water rests beside the path.")
            tray (Entity "feature" "the small tray" #("tray")
                        "A small tray rests beside the basin.")
            flag (Entity "feature" "the paper flag" #("flag")
                        "A small paper flag has a fold at one edge.")}
    :fixtures [boat.id basin tray flag]
    :open-holders {basin "in" tray "on"}
    :aliases {tara.id #("tara") liv.id #("liv") boat.id #("boat" "toy boat")}
    :answers {"where is the boat" boat-place
              "where is the flag" flag-place
              "what does liv remember" liv-memory
              "which game did they choose" game-choice
              "who owns the boat" loan-state
              "what happened to the flag" flag-place}
    :village v))

(setv common
  #("ask liv about the game"
    "try the flag with liv"
    "ask tara what she remembers"
    "lift the flag with liv"
    "recall the turn with liv"
    "borrow the boat from tara"))

(setv walkthroughs
  {"old-end"
   (+ common #("choose the old game with liv"
               "float the boat with tara"
               "test the turn with liv"
               "finish the old game with tara"))
   "new-end"
   (+ common #("choose a new game with tara"
               "set the boat on the tray with tara"
               "place the flag with liv"
               "finish the new game with tara"))})

(setv optional-walkthroughs
  {"old-end"
   (+ common #("ask liv about the paper"
               "ask tara about sailing"
               "ask tara about the wood"
               "ask liv about the first part"
               "choose the old game with liv"
               "float the boat with tara"
               "test the turn with liv"
               "finish the old game with tara"))
   "new-end"
   (+ common #("ask liv about the paper"
               "ask tara about sailing"
               "ask tara about the wood"
               "ask liv about the first part"
               "choose a new game with tara"
               "set the boat on the tray with tara"
               "place the flag with liv"
               "finish the new game with tara"))})
