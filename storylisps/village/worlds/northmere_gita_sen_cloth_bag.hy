"A game changes direction on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "gita-sen-cloth-bag")
      gita (v.fact "gita-sen")
      kim (v.fact "kim-ross")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-31-mirror-turn")
      road (v.fact "mirror-turn"))

(assert (and (= (bag.attribute "base") "cloth")
             (get bag.fields "portable")
             (= (bag.one "owner") gita.id)
             (bag.allowed? "shift" gita.id)
             (bag.allowed? "lend" gita.id)))
(assert (and (= (get gita.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (in kim.id (gita.targets "neighbor"))
             (in pavel.id (gita.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (bag.one "kept-at") home.id)
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "northmere-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gita-sen-cloth-bag" "gita-sen" "kim-ross"
                     "pavel-cruz" "northmere-31-mirror-turn" "mirror-turn")
      slate "sen-game-slate"
      stone "sen-game-stone"
      patch "sen-game-patch"
      tray "sen-game-tray"
      card "sen-game-card"
      strip "sen-game-strip")

(defn stone-place [w] (at-item w stone))
(defn bag-place [w] (at-item w bag.id))
(defn card-place [w] (at-item w card))
(defn strip-place [w] (at-item w strip))

(defn tried-middle [w]
  (if (.get w.story "try-middle")
    "Gita tried sliding the stone straight across. It went off the slate onto the patch."
    "Gita has not tried the middle yet. She is unsure what comes after the first pass."))

(defn middle-state [w]
  (cond
    (.get w.story "read-card")
      "The card says to lift the stone, tap twice, and turn back. Gita recognizes that middle."
    (.get w.story "play-new")
      "In the new game, the middle is a turn from the slate to the tray."
    (.get w.story "choose-new")
      "Gita chose a new game. The old middle is still uncertain."
    (.get w.story "choose-old")
      "Gita chose to look for the old middle; she has not read the card yet."
    (.get w.story "try-middle")
      "The straight slide did not work. Gita can look for the old middle or make a new one."
    True
      "Gita remembers the first pass, but not the middle."))

(defn strip-in-bag [w]
  (if (= (.get w.positions strip) bag.id)
    "The strip for the new game is in Gita's cloth bag."
    "The strip for the new game is not in Gita's cloth bag."))

(setv story-type
  (connected-story
    "Gita's Turn Back"
    road.id
    "A wooden stone jumps under Gita's hand. She catches it at the edge of a small slate before it can fall onto Mirror Turn. ‘That's the start,’ she says, then stops. ‘What came in the middle?’ Kim and Pavel stand beside her. Gita has brought her cream cloth bag outside, and the three neighbors have a little time for a game."
    "Help Gita find the old middle or make a new one, then see her lend her bag."
    {"old-end" #("old-middle" "Kim goes on with Gita's bag for the shop, while the old game waits on the slate.")
     "new-end" #("new-middle" "Pavel takes Gita's bag for the shop, with the new game's strip inside.")}

    #((Beat "steady-slate" "steady-slate" kim.id
       "Kim sets a hand beside the slate, not on the stone. ‘It rocks a little,’ they say. You press the low side until it sits flat on the paving. Gita gives the stone a careful push around the edge. Pavel watches its path, one finger raised as if he is about to add something, but he lets her finish the first pass."
       "You and Kim steadied the slate."
       :pattern "steady the slate with ?thing")

      (Beat "try-middle" "try-middle" gita.id
       "‘Across, I think,’ Gita says. At your invitation she slides the stone straight through the middle. It runs faster than she expects, clicks against the far edge and falls onto the clear patch. Pavel starts to reach for it, then stops. Gita looks at the empty slate. ‘Oh. That can't be what kept it in the game.’"
       "Gita's straight slide sent the stone off the slate."
       :after #("steady-slate") :reveal #(#(stone patch))
       :pattern "try the middle with ?thing")

      (Beat "trace-roll" "trace-roll" kim.id
       "Kim follows the path of the stone with a finger above the slate. ‘I heard the click at this edge,’ they say. ‘It didn't turn there. It went right over.’ They touch the flat side of the slate and make a small sound with a boot against the paving. Gita nods. The sound was not the two light taps she half remembers."
       "Kim noticed where the straight slide went wrong."
       :after #("try-middle") :pattern "trace the roll with ?thing")

      (Beat "hear-start" "hear-start" gita.id
       "Gita holds out her empty hand as if the stone were still in it. ‘We passed it around the edge first. Then there was something in the middle, and after that it came back the other way.’ She smiles at her own hand. ‘I remember being pleased when it came back. I don't want to pretend I know the bit between.’"
       "Gita recalled the start and the return, but not the middle."
       :after #("trace-roll") :pattern "hear the start from ?thing")

      (Beat "offer-fresh" "offer-fresh" pavel.id
       "Pavel crouches beside the patch. ‘We could make a middle of our own,’ he says. ‘A turn onto the tray, perhaps. It would be a different game, and we could say so.’ Gita likes the sound of the turn but glances at her bag. She thinks a folded card might be inside it, with something about the old game."
       "Pavel proposed a new middle; Gita thought of a card."
       :after #("hear-start") :pattern "offer a fresh turn to ?thing")

      (Beat "frame-choice" "frame-choice" gita.id
       "You ask Gita which game she wants today. Kim would like to see whether the old card can help; Pavel would enjoy trying his new turn. Gita looks from one neighbor to the other. ‘Let me choose before anyone moves that stone,’ she says. The stone stays on the patch while she considers the old game and the new one."
       "Gita can choose the old game or a new one."
       :after #("offer-fresh") :pattern "weigh the two games with ?thing")

      (Beat "choose-old" "choose-old" gita.id
       "‘Let's look for the old middle,’ Gita says. ‘If the card doesn't help, we'll still have had a look.’ Kim smiles and points toward the tray as a place to set the stone while they search. Pavel shifts back to give you room. Nothing has been lifted yet, and Gita still has her bag in her hand."
       "Gita chose to look for the old middle."
       :after #("frame-choice") :group "game-choice"
       :pattern "choose the old game with ?thing")

      (Beat "lift-old" "lift-old" kim.id
       "You pick up the wooden stone from the patch and set it on the tray beside the slate. Kim watches its round edge settle. ‘That gives us a clear place to read,’ they say. A little grit remains where the stone fell, but the stone itself is clean. Gita opens her bag and feels carefully along one side."
       "You moved the stone from the patch to the tray."
       :after #("choose-old") :reveal #(#(stone tray))
       :pattern "lift the stone with ?thing")

      (Beat "find-card" "find-card" gita.id
       "Gita draws a small folded card from her cloth bag. ‘I thought I'd kept it,’ she says, and lays it beside the stone on the tray. The card has a dark edge and a soft crease. Kim leans close, but waits for Gita to open it. Pavel holds the tray steady while the breeze lifts one corner of the card."
       "Gita placed the folded card on the tray."
       :after #("lift-old") :reveal #(#(card tray))
       :pattern "find the card with ?thing")

      (Beat "read-card" "read-card" kim.id
       "Gita opens the card and Kim reads the small writing aloud: ‘Lift, tap twice, turn back.’ Gita repeats it, first slowly, then with a quick smile. ‘That's it! I was trying to slide when I should have lifted.’ Kim folds the card again and leaves it on the tray. Pavel gives two quiet taps on his knee."
       "The card helped Gita recognize the old middle."
       :after #("find-card") :pattern "read the card with ?thing")

      (Beat "play-old" "play-old" gita.id
       "At your cue Gita lifts the stone from the tray, taps it twice on the slate and sends it back around the edge. This time it stays on top. ‘There,’ she says, letting it rest on the slate. Kim makes the two taps in the air with a finger. Pavel laughs. ‘I was waiting for it to jump again.’"
       "Gita played the remembered middle and left the stone on the slate."
       :after #("read-card") :reveal #(#(stone slate))
       :pattern "play the old middle with ?thing")

      (Beat "old-end" "old-end" gita.id
       "Kim says they are going to the shop and asks whether Gita still wants anything. She does, and offers them her cream cloth bag for the trip. You hold out a hand for the list she tells you, while Gita passes the bag to Kim. ‘Bring it back when you're done,’ she says. Kim takes the handles and nods."
       "Gita lent her cloth bag to Kim for the shop."
       :after #("play-old") :reveal #(#(bag.id kim.id))
       :pattern "lend the bag to kim with ?thing")

      (Beat "choose-new" "choose-new" gita.id
       "‘Let's make a new middle,’ Gita says. She likes the old game's return, but wants to see what Pavel's turn will do. Kim agrees to try it without calling it the old rule. Pavel points to the slate and the tray, then keeps his hands to himself. The stone remains on the patch until someone actually lifts it."
       "Gita chose to make a new middle."
       :after #("frame-choice") :group "game-choice"
       :pattern "choose a new game with ?thing")

      (Beat "lift-new" "lift-new" pavel.id
       "You lift the stone from the patch and set it back on the slate. Pavel places a finger by the tray. ‘This is where it can turn,’ he says. Kim watches the space between the two surfaces and asks for a clear mark. Gita agrees; she wants to be able to find this new turn again without guessing."
       "You moved the stone from the patch to the slate."
       :after #("choose-new") :reveal #(#(stone slate))
       :pattern "return the stone with ?thing")

      (Beat "mark-new" "mark-new" pavel.id
       "Pavel takes a short paper strip from his pocket. He draws an arrow with a pencil, then gives you the strip. You lay it on the slate, pointing toward the tray. ‘Not a copy of the old rule,’ Kim says, looking at the arrow. ‘Just our way across today.’ Gita turns the slate slightly so everyone can see it."
       "You placed Pavel's arrow strip on the slate."
       :after #("lift-new") :reveal #(#(strip slate))
       :pattern "mark the new turn with ?thing")

      (Beat "play-new" "play-new" gita.id
       "Gita follows the arrow with one finger, then lifts the stone and sets it on the tray. ‘A turn, not a race,’ she says. Pavel tries the words in a low voice and Kim gives the stone a careful look from the side. It has reached the tray without sliding off an edge. Gita leaves it there for the next player."
       "Gita played the new turn, moving the stone to the tray."
       :after #("mark-new") :reveal #(#(stone tray))
       :pattern "play the new middle with ?thing")

      (Beat "fold-new" "fold-new" pavel.id
       "Pavel asks if the arrow can go in Gita's bag for another day. She opens the bag for him. You lift the strip from the slate, fold it once and give it to Pavel; he slips it inside. ‘The arrow points to the tray,’ he says. Gita closes her hand around the handles, pleased that the little mark has a place."
       "Pavel put the new game's strip in Gita's bag."
       :after #("play-new") :reveal #(#(strip bag.id))
       :pattern "save the arrow with ?thing")

      (Beat "new-end" "new-end" gita.id
       "Pavel says he is going to the shop and can bring Gita what she needs. She offers him her cloth bag for the trip, with the folded game strip still inside. You hold the slate while she passes him the handles. ‘I'll bring it back,’ he says. The stone waits on the tray, ready for another new turn."
       "Gita lent her cloth bag, with the strip inside, to Pavel."
       :after #("fold-new") :reveal #(#(bag.id pavel.id))
       :pattern "lend the bag to pavel with ?thing")

      (Beat "bag-talk" "bag-talk" gita.id
       "Gita touches the edge of her coat. ‘My cloth bag is light, but it holds a good deal for a shop trip,’ she says. ‘I like the firm handles.’ She remembers the hook where she keeps it at home, and the soft sound the cloth makes when she lifts it. ‘If someone wants to borrow it, they can ask me.’"
       "Gita described her cloth bag and how she lends it."
       :pattern "ask ?thing about her cloth bag")

      (Beat "sound-talk" "sound-talk" kim.id
       "‘The sound gave me the edge,’ Kim says. They tap a finger once against the paving to show you. ‘When Gita tried that straight slide, I heard one click and then the stone fell. I didn't hear a pair of taps on the slate.’ They pause. ‘I was watching the far edge, not the inside of her bag.’"
       "Kim described the sound they heard during the failed slide."
       :after #("trace-roll") :pattern "ask ?thing about the click")

      (Beat "memory-talk" "memory-talk" gita.id
       "Gita holds up two fingers, then lowers them. ‘Before we tried, I had the start and the way back, but the middle wouldn't come. It was like hearing the first and last words of a song.’ She raises her shoulders a little. ‘I'd rather say what I remember than make the rest sound certain just because everyone is waiting.’"
       "Gita described what she remembered before the attempt."
       :after #("hear-start") :pattern "ask ?thing about remembering")

      (Beat "new-talk" "new-talk" pavel.id
       "Pavel draws a small turn in the air. ‘For my idea, the stone goes from one place to the other instead of racing across,’ he says. ‘The arrow shows which way. We can call it our new middle, so nobody has to say it was always played that way.’ He grins at Kim. ‘You can still count the taps if you like.’"
       "Pavel explained his idea for a new middle."
       :after #("offer-fresh") :pattern "ask ?thing about his turn"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {gita.id road.id kim.id road.id pavel.id road.id}
    :props {bag.id gita.id slate road.id stone slate patch road.id
            tray road.id card None strip None}
    :local {slate (Entity "feature" "the game slate" #("slate")
                    "A small slate with room for a wooden stone and a paper strip.")
            stone (Entity "feature" "the wooden stone" #("stone")
                    "A small round wooden stone, smooth at the edge.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the slate.")
            tray (Entity "feature" "the game tray" #("tray")
                   "A shallow tray beside the slate.")
            card (Entity "feature" "the folded card" #("card")
                   "A small card with a dark edge and a soft crease.")
            strip (Entity "feature" "the arrow strip" #("strip")
                    "A short paper strip with an arrow on it.")}
    :fixtures [bag.id slate stone patch tray card strip]
    :open-holders {slate "on" patch "on" tray "on" bag.id "in"}
    :aliases {gita.id #("gita") kim.id #("kim") pavel.id #("pavel")
              bag.id #("cloth bag" "bag")}
    :answers {"where is the stone" stone-place
              "where is gitas bag" bag-place
              "where is the card" card-place
              "where is the strip" strip-place
              "what did gita try" tried-middle
              "what is the middle" middle-state
              "what is in the bag" strip-in-bag}
    :village v))

(setv common
  #("steady the slate with kim"
    "where is the stone"
    "try the middle with gita"
    "where is the stone"
    "trace the roll with kim"
    "hear the start from gita"
    "offer a fresh turn to pavel"
    "weigh the two games with gita"))

(setv old-route
  #("choose the old game with gita"
    "where is the stone"
    "lift the stone with kim"
    "where is the stone"
    "where is the card"
    "find the card with gita"
    "where is the card"
    "read the card with kim"
    "where is the stone"
    "play the old middle with gita"
    "where is the stone"
    "where is gitas bag"
    "lend the bag to kim with gita"
    "where is gitas bag"))

(setv new-route
  #("choose a new game with gita"
    "where is the stone"
    "return the stone with pavel"
    "where is the stone"
    "where is the strip"
    "mark the new turn with pavel"
    "where is the strip"
    "where is the stone"
    "play the new middle with gita"
    "where is the stone"
    "where is the strip"
    "save the arrow with pavel"
    "where is the strip"
    "where is gitas bag"
    "lend the bag to pavel with gita"
    "where is gitas bag"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end" (+ common
                #("ask gita about her cloth bag"
                  "ask kim about the click"
                  "ask gita about remembering"
                  "ask pavel about his turn")
                old-route)
   "new-end" (+ common
                #("ask gita about her cloth bag"
                  "ask kim about the click"
                  "ask gita about remembering"
                  "ask pavel about his turn")
                new-route)})
