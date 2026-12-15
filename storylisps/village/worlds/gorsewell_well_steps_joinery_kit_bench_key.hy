"Two Settings for Jemal and Dev."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "well-steps-joinery-kit-bench-key")
      shop (v.fact "well-steps-joinery")
      lane (v.fact "haw-lane")
      dev (v.fact "dev-patel")
      jemal (v.fact "jemal-kade"))

(assert (and (= (key.one "owner") shop.id)
             (= (key.one "kept-at") shop.id)
             (= (key.attribute "base") "steel")))
(assert (and (key.allowed? "take" dev.id)
             (key.allowed? "lend" dev.id)
             (key.allowed? "shift" dev.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (lane.attribute "access") "open")
             (in lane.id (shop.targets "street"))))
(assert (and (in jemal.id (shop.targets "workers"))
             (in shop.id (jemal.targets "works-at"))))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get jemal.fields "pronouns") "he")))

(setv entry-room lane.id
      anchor-facts #("well-steps-joinery-kit-bench-key"
                     "well-steps-joinery" "haw-lane"
                     "dev-patel" "jemal-kade")
      bench "settings-outdoor-bench"
      board "settings-board"
      patch "settings-patch"
      stop "settings-stop"
      narrow "settings-narrow-mark"
      wide "settings-wide-mark")

(defn key-place [w]
  (at-item w key.id))

(defn board-place [w]
  (at-item w board))

(defn stop-place [w]
  (at-item w stop))

(defn order-state [w]
  (cond
    (in "jemal-end" w.story)
      "Jemal used the key first and passed it to Dev, who can make his adjustment next."
    (in "dev-end" w.story)
      "Dev used the key first and passed it to Jemal, who can make his adjustment next."
    (in "jemal-first" w.story)
      "Jemal is to use the key first; Dev is to have it afterward."
    (in "dev-first" w.story)
      "Dev is to use the key first; Jemal is to have it afterward."
    (in "promise" w.story)
      "You promised that Jemal and Dev would both get a turn. They haven't chosen who goes first."
    True
      "Nobody has settled an order for the key."))

(defn fall-state [w]
  (cond
    (in "lift-board" w.story)
      "The board fell when Jemal tried the stop. You helped him lift it back onto the bench."
    (in "board-falls" w.story)
      "The board slipped off the bench and landed on the patch beside it."
    True
      "Jemal caught the tipping board at the edge of the bench."))

(defn test-state [w]
  (cond
    (in "dev-test" w.story)
      "Dev tried the board at the wide setting and found a gap."
    (in "jemal-test" w.story)
      "Jemal tried the board at the narrow setting and found it snug against the stop."
    (in "compare" w.story)
      "Dev wants to try the wide setting; Jemal wants the narrow setting."
    True
      "Dev hasn't yet compared the two settings with Jemal."))

(setv story-type
  (connected-story
    "The Key and the Two Settings"
    lane.id
    "A sharp clack comes from a bench outside Well Steps Joinery. Jemal catches a tipping board at the edge, but the stop has slipped. Dev stands beside him, looking at two pencil marks on the wood. ‘That's odd,’ Jemal says. ‘I was sure I'd made it tight.’"
    "Help Jemal and Dev share the bench key, and keep your promise about who gets it next."
    {"jemal-end" #("key-to-dev"
                   "Dev has the key for his turn. The board is at Jemal's narrow setting.")
     "dev-end" #("key-to-jemal"
                 "Jemal has the key for his turn. The board is at Dev's wide setting.")}
    #(
      (Beat "board-falls" "notice-slip" jemal.id
        "You point to the stop. Jemal eases his grip to show you the loose edge, and the board slides out of his hand. It lands flat on the patch beside the bench with a wooden clap. He blinks, then laughs once. ‘I thought the stop would hold it. I should have tried that before I let go.’ Dev crouches to see the board's edge."
        "Jemal's loose stop let the board fall."
        :reveal #(#(board patch))
        :pattern "notice the slip with ?thing")

      (Beat "lift-board" "lift-board" jemal.id
        "You take one end of the board while Jemal takes the other. Together you lift it from the patch and lay it across the bench. A little grit comes away on your palm. Jemal brushes the edge with his sleeve. ‘No split that I can see,’ he says. He keeps his hand on the board instead of relying on the stop."
        "The board is back on the bench."
        :after #("board-falls")
        :reveal #(#(board bench))
        :pattern "lift the board with ?thing")

      (Beat "fetch-key" "fetch-key" dev.id
        "Dev looks at the adjuster. ‘The joinery bench key will fit that. I'll bring it out.’ He goes into the workshop and returns with a small, dull gray key from its hook. He holds it in his left hand and lets Jemal see the oval end. ‘It's the shop's key,’ he says. ‘I can lend it, but let's settle what each of us needs first.’"
        "Dev brought the joinery key outside."
        :after #("lift-board")
        :reveal #(#(key.id dev.id))
        :pattern "ask ?thing for the bench key")

      (Beat "compare" "compare-needs" jemal.id
        "Jemal points to the near pencil mark. ‘I want the stop here, snug against this board. Then I can work with it held in place.’ Dev points to the other mark. ‘I want to try it wider and see how much room is left. That tells me whether the adjuster moves as I expect.’ Each wants the same key, but not the same setting."
        "Jemal wants the narrow setting; Dev wants to try the wide one."
        :after #("fetch-key")
        :pattern "compare the marks with ?thing")

      (Beat "try-marks" "try-marks" dev.id
        "At Dev's suggestion, you slide the board a little across the bench while he points to the marks. It reaches the narrow one before the wide one. ‘There,’ he says. ‘I don't need to keep my setting all day. I need one good look at the gap.’ Jemal nods. ‘And I can set it snug after that, if I have the key.’"
        "The two marks offer different things to learn."
        :after #("compare")
        :pattern "try the marks with ?thing")

      (Beat "promise" "promise-turns" jemal.id
        "You promise Jemal and Dev that both will get a turn with the key. Jemal taps the bench. ‘I'm ready to set it now, but I can wait for Dev's look.’ Dev closes his hand around the key. ‘Either order is all right with me, as long as the other person gets it next.’ Neither man moves the key or the stop."
        "Jemal and Dev are both promised a turn, but the order is not chosen."
        :after #("try-marks")
        :pattern "promise turns with ?thing")

      (Beat "jemal-first" "choose-jemal" jemal.id
        "You ask Jemal to go first. He smiles at Dev. ‘I'll bring the stop in to the narrow mark. Then the key is yours.’ Dev agrees and holds out his hand so Jemal can see the key, but waits for the actual handoff. The board remains across the bench; choosing an order hasn't adjusted anything."
        "Jemal is to use the key before Dev."
        :after #("promise")
        :group "first-turn"
        :pattern "choose jemal first with ?thing")

      (Beat "lend-jemal" "lend-jemal" dev.id
        "At your request, Dev places the little steel key in Jemal's open hand. Jemal closes his fingers around it and gives a small nod, as if he has just been passed something much larger. ‘You'll have it when I've tried the board,’ he says. Dev steps to the other end of the bench, where he can see the stop move."
        "Dev lent the key to Jemal."
        :after #("jemal-first")
        :reveal #(#(key.id jemal.id))
        :pattern "lend the key to jemal with ?thing")

      (Beat "jemal-set" "jemal-set" jemal.id
        "Jemal fits the key to the adjuster and turns it. The stop shifts across to the narrow pencil mark with a soft scrape. He turns the key again, then gives the stop a careful push. This time it stays. ‘That feels better,’ he says, ‘but a push isn't the same as trying the board.’ He keeps the key in his hand."
        "Jemal moved the stop to the narrow mark."
        :after #("lend-jemal")
        :reveal #(#(stop narrow))
        :pattern "set the narrow stop with ?thing")

      (Beat "jemal-test" "jemal-test" jemal.id
        "You slide the board toward Jemal while he guides its end. It comes snug against the stop at the narrow mark. He presses along the edge, then takes his hand away; the board stays where he placed it. ‘That's the hold I wanted,’ he says. Dev peers at the other mark. He can still try the wider setting on his own turn."
        "The board rests at the narrow mark after Jemal's test."
        :after #("jemal-set")
        :reveal #(#(board narrow))
        :pattern "seat the board with ?thing")

      (Beat "jemal-end" "pass-to-dev" jemal.id
        "You remind Jemal of the second turn. ‘Quite right,’ he says. He places the key in Dev's hand. Dev weighs it on his palm and looks from the snug board to the wide mark. ‘I'll try my gap next,’ he says. Jemal leaves the board where it is for him. The narrow setting remains visible, and Dev has the key."
        "Jemal passed the key to Dev for the promised second turn."
        :after #("jemal-test")
        :reveal #(#(key.id dev.id))
        :pattern "pass the key to dev with ?thing")

      (Beat "dev-first" "choose-dev" dev.id
        "You ask Dev to go first. ‘A quick look at the wide mark, then Jemal can have it,’ he says. Jemal agrees, though he keeps one finger near the narrow mark. Dev already has the key; he doesn't turn it yet. The stop and the board stay as they are while Jemal and Dev make room for your hand at the bench."
        "Dev is to use the key before Jemal."
        :after #("promise")
        :group "first-turn"
        :pattern "choose dev first with ?thing")

      (Beat "dev-set" "dev-set" dev.id
        "Dev puts the key into the adjuster and turns it. He draws the stop out to the wide pencil mark, then tightens it there. The steel gives a faint click. Jemal watches the space between the mark and the board. ‘More room than I need,’ he says. ‘Perhaps,’ Dev replies, ‘but now we can see how much.’"
        "Dev moved the stop to the wide mark."
        :after #("dev-first")
        :reveal #(#(stop wide))
        :pattern "set the wide stop with ?thing")

      (Beat "dev-test" "dev-test" dev.id
        "You guide the board toward the wide mark while Dev steadies the far end. A strip of bare bench remains between the board and the stop. Dev puts one finger in the gap. ‘There it is. I thought it might be smaller.’ Jemal looks along the board rather than guessing from the pencil marks. The board stays at the wide mark."
        "The board is at the wide mark with a gap at the stop."
        :after #("dev-set")
        :reveal #(#(board wide))
        :pattern "slide the board with ?thing")

      (Beat "read-gap" "read-gap" dev.id
        "Dev holds his finger beside the gap, then takes it away so you and Jemal can see the bare strip. ‘That is enough for my test,’ he says. ‘I was wrong about how little room there would be.’ Jemal grins. ‘Good. Now I know why you wanted a look.’ Dev keeps the key until you ask for the handoff."
        "Dev saw that the gap was wider than he expected."
        :after #("dev-test")
        :pattern "read the gap with ?thing")

      (Beat "dev-end" "pass-to-jemal" dev.id
        "You remind Dev of Jemal's turn. Dev puts the key into Jemal's right hand. ‘The wide setting is yours to change now,’ he says. Jemal closes his hand around the key and studies the narrow mark. The board remains at the wide mark, with the gap Dev found still visible. Jemal has what he needs for his adjustment next."
        "Dev lent the key to Jemal for the promised second turn."
        :after #("read-gap")
        :reveal #(#(key.id jemal.id))
        :pattern "pass the key to jemal with ?thing")

      (Beat "about-fall" "ask-fall" jemal.id
        "‘I heard the clack and thought the board had only caught on the edge,’ Jemal says. ‘Then I let go to show you the stop. That was when it fell.’ He rubs a little grit from his sleeve. ‘I'm glad you saw it too. I might have kept thinking the board was to blame, when the stop was what moved.’"
        "Jemal remembered how the board fell."
        :after #("board-falls")
        :pattern "ask ?thing about the fall")

      (Beat "about-key" "ask-key" dev.id
        "Dev describes the small key he brought out. ‘It's steel, with a plain oval end. The joinery keeps it on a hook, and I can lend it.’ He smiles. ‘It doesn't look like much in a hand, does it? But the adjuster needs this one, and we only have the one to share here.’"
        "Dev described the joinery key and its loan."
        :after #("fetch-key")
        :pattern "ask ?thing about the key")

      (Beat "about-narrow" "ask-narrow" jemal.id
        "Jemal points out the narrow pencil mark. ‘I want the board held close enough that it won't slide away when I work on it. I can feel along the edge to check.’ He holds up a finger. ‘A mark is a useful start, not the same thing as trying the board against the stop.’"
        "Jemal explained why he chose the narrow mark."
        :after #("compare")
        :pattern "ask ?thing about the narrow mark")

      (Beat "about-wide" "ask-wide" dev.id
        "Dev shows you the width between the pencil marks with his fingers. ‘I wanted to see the extra room, not claim it was the right working position for Jemal. If the gap is bigger than I think, that tells me something about how far the adjuster moves.’ His hands come apart a little farther. ‘Eyes first, then a guess.’"
        "Dev explained what he hoped to learn from the wide mark."
        :after #("compare")
        :pattern "ask ?thing about the wide mark")

      (Beat "about-promise" "ask-promise" jemal.id
        "Jemal says, ‘The part I liked was that neither of us had to give up a turn.’ He taps the edge of the bench. ‘One of us tries a setting, then the other gets the key. The second person can change the stop again. A promise about the key isn't a promise to leave the bench as it was.’"
        "Jemal explained the promise of two turns."
        :after #("promise")
        :pattern "ask ?thing about the promise")
      )
    :rooms [lane.id shop.id]
    :closed [shop.id]
    :cast {dev.id lane.id jemal.id lane.id}
    :props {key.id shop.id
            bench lane.id board bench patch lane.id
            stop bench narrow bench wide bench}
    :local {bench (Entity "feature" "the outdoor bench" #("bench")
                    "A wooden bench with an adjustable stop and two pencil marks.")
            board (Entity "feature" "the board" #("board")
                    "A narrow board with a pale edge.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the bench.")
            stop (Entity "feature" "the bench stop" #("stop")
                   "A wooden stop with an adjuster for the bench key.")
            narrow (Entity "feature" "the narrow mark" #("narrow mark")
                     "A pencil mark near one end of the bench.")
            wide (Entity "feature" "the wide mark" #("wide mark")
                   "A pencil mark farther along the bench.")}
    :fixtures [key.id bench board patch stop narrow wide]
    :open-holders {bench "on" patch "on" narrow "on" wide "on"}
    :aliases {dev.id #("dev") jemal.id #("jemal") key.id #("bench key" "key")}
    :answers {"where is the key" key-place
              "where is the board" board-place
              "where is the stop" stop-place
              "who gets the key next" order-state
              "what happened to the board" fall-state
              "what did dev learn" test-state}
    :village v))

(setv common
  #("notice the slip with jemal"
    "lift the board with jemal"
    "ask dev for the bench key"
    "compare the marks with jemal"
    "try the marks with dev"
    "promise turns with jemal"))

(setv jemal-route
  #("choose jemal first with jemal"
    "lend the key to jemal with dev"
    "set the narrow stop with jemal"
    "seat the board with jemal"
    "pass the key to dev with jemal"))

(setv dev-route
  #("choose dev first with dev"
    "set the wide stop with dev"
    "slide the board with dev"
    "read the gap with dev"
    "pass the key to jemal with dev"))

(setv extra
  #("ask jemal about the fall"
    "ask dev about the key"
    "ask jemal about the narrow mark"
    "ask dev about the wide mark"
    "ask jemal about the promise"))

(setv walkthroughs
  {"jemal-end" (+ common jemal-route)
   "dev-end" (+ common dev-route)})

(setv optional-walkthroughs
  {"jemal-end" (+ common extra jemal-route)
   "dev-end" (+ common extra dev-route)})
