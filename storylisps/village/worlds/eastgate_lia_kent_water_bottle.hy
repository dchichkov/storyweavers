"Two Taps on Milk Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "lia-kent-water-bottle")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      enzo (v.fact "enzo-lane")
      home (v.fact "eastgate-25-milk-row")
      road (v.fact "milk-row")
      tray "lia-cue-tray"
      screen "lia-cue-screen"
      stand "lia-cue-stand"
      card "lia-cue-card"
      board "lia-cue-board"
      tapper "lia-cue-tapper")

(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "sound") "none")))
(assert (and (= (bottle.one "owner") lia.id)
             (bottle.allowed? "lend" lia.id)
             (bottle.allowed? "shift" lia.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (in enzo.id (lia.targets "neighbor"))
             (in "market-walk" (road.targets "joins"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("lia-kent-water-bottle" "lia-kent" "mel-kent"
                     "enzo-lane" "eastgate-25-milk-row" "milk-row"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn card-place [w]
  (at-item w card))

(defn tapper-place [w]
  (at-item w tapper))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story)
      "Mel chose the raised card. The choice itself did not move it."
    (in "choose-sound" w.story)
      "Enzo and Mel chose the slower taps. The choice itself did not move the tapper."
    (in "compare-cues" w.story)
      "The raised card and the slower taps are both possible. Nobody has chosen yet."
    True
      "Nobody has chosen a new cue yet."))

(defn missed-sound [w]
  (cond
    (in "try-taps" w.story)
      "Earlier, Enzo's two quick taps were lost under a passing cart. Mel did not hear them."
    (in "notice-miss" w.story)
      "Mel missed Lia's familiar two taps when a cart passed."
    True
      "The familiar two taps have just been lost under the sound of a passing cart."))

(defn loan-plan [w]
  (cond
    (in "sound-end" w.story)
      "Lia lent her bottle to you for this walk. The bottle may be in a different place now."
    (in "sight-end" w.story)
      "Lia gave Mel her bottle to carry. The bottle may be in a different place now."
    (in "offer-carry" w.story)
      "Lia offered two ways to carry her bottle; neither offer moved it."
    True
      "Lia has not yet made an offer about carrying her bottle."))

(setv story-type
  (connected-story
    "Lia and the Lost Two Taps"
    road.id
    "A cart rattles past on Milk Row, and Mel keeps looking down the street. Lia has already given their familiar two taps on Enzo's small board, but Mel hasn't heard them. Enzo lifts a hand. ‘I heard the cart,’ he says, ‘not the taps.’ The cart goes on. Lia wants to bring her water bottle along; Mel wants a cue they can notice before the three of them walk together."
    "Help Mel and Lia find a cue, then settle who will carry Lia's bottle."
    {"sight-end" #("card-and-mel" "The raised card catches Mel's eye, and Mel carries Lia's bottle.")
     "sound-end" #("taps-and-visitor" "The slower taps reach Mel, and you carry Lia's lent bottle.")}
    #(
      (Beat "notice-miss" "notice-miss" mel.id
        "Mel turns when you speak, then looks back at the little board. ‘I was waiting for two taps. Did Lia already do them?’ Lia nods from the front path, her gray hair against her light coat. The cart has gone, leaving a thin smell of dust. Enzo says, ‘I missed them too. Let's find out what got in the way.’"
        "Mel discovered that they missed Lia's familiar signal."
        :pattern "tell ?thing the taps were missed")

      (Beat "fetch-bottle" "fetch-bottle" lia.id
        "Lia asks you to wait on the street and goes back inside. She returns with her small brown water bottle from its shelf, its steel base cool in her hand. ‘I want this on our walk,’ she says. Mel makes room for her beside the board. Enzo lifts his little wooden tapper, ready to try the familiar sound again."
        "Lia brought her own bottle outside."
        :after #("notice-miss")
        :reveal #(#(bottle.id lia.id))
        :pattern "invite ?thing to bring her bottle")

      (Beat "try-taps" "try-taps" enzo.id
        "Enzo taps the board twice quickly and leaves the tapper on it. A second cart rattles over the road just then. Mel sees his arm move but misses the first tap and isn't sure about the second. ‘I thought doing it harder would be enough,’ Enzo says. He listens to the cart go away, then gives the board a doubtful look."
        "Enzo's quick taps were covered by the sound of a passing cart."
        :after #("fetch-bottle")
        :reveal #(#(tapper board))
        :pattern "invite ?thing to try two taps")

      (Beat "low-card" "low-card" mel.id
        "Mel has another idea. They lift a white card from the tray and set it low behind the little screen, thinking its bright edge will show. From your side of the board, the screen hides it completely. ‘Oh,’ Mel says, moving their head to see for themselves. ‘I knew where I put it. That isn't the same as seeing it from here.’"
        "Mel placed the card behind the screen and found it hidden."
        :after #("try-taps")
        :reveal #(#(card screen))
        :pattern "follow the card idea with ?thing")

      (Beat "lift-card" "lift-card" mel.id
        "You point to the empty view above the screen. Mel reaches behind it, finds the card by touch, and puts it back on the tray. Its white face is visible again. ‘Higher, perhaps,’ they say. Lia smiles. ‘And where you can see it from the place you'll actually be standing.’ Mel walks a few steps away to try that view."
        "Mel returned the hidden card to the visible tray."
        :after #("low-card")
        :reveal #(#(card tray))
        :pattern "help ?thing find the hidden card")

      (Beat "compare-cues" "compare-cues" enzo.id
        "Enzo points to the small stand above the screen. ‘The card could go there.’ Then he taps his own palm slowly: tap, wait, tap. ‘Or we could leave more time between sounds and listen from closer by.’ Mel tries the pause on their knee. Lia wants the cue to be easy to notice, but she lets Mel decide which one to try."
        "Enzo offered a raised card or slower taps as a cue."
        :after #("lift-card")
        :pattern "compare the two cues with ?thing")

      (Beat "offer-carry" "offer-carry" lia.id
        "Lia turns the bottle in her hand. ‘If Mel chooses the card, I'll give them my bottle to carry. If we try the taps, I can lend it to you for the walk, if you agree.’ Mel likes having a hand free for the card; Enzo likes the sound of a good clear tap. Lia waits. Her bottle stays in her own hand."
        "Lia offered a different bottle handoff for each cue."
        :after #("compare-cues")
        :pattern "hear the carrying offer from ?thing")

      (Beat "choose-sight" "choose-sight" mel.id
        "Mel looks from the board to the stand. ‘The card, please. I want to see it without having to guess which sound was ours.’ Enzo starts to reach for it, but Mel holds up a hand. ‘Let me show you the height I mean.’ The card remains on the tray while Mel finds their place across the path."
        "Mel chose the raised card without moving it."
        :after #("offer-carry")
        :group "cue-choice"
        :pattern "choose the raised card with ?thing")

      (Beat "raise-card" "raise-card" mel.id
        "At Mel's direction, you lift the white card from the tray and slide it into the stand above the screen. It stays upright, with its broad face toward the path. Mel walks back to the spot where they missed the taps. ‘There! I can see the whole white side.’ Enzo moves his head from side to side and sees it too."
        "The visitor moved the card from the tray to the raised stand."
        :after #("choose-sight")
        :reveal #(#(card stand))
        :pattern "raise the white card for ?thing")

      (Beat "sight-test" "sight-test" enzo.id
        "Enzo stands beside the screen while Mel looks along the path. He holds up an empty hand, then points to the raised card. Mel spots it without coming closer. ‘That white is easy to pick out against the screen,’ they say. Enzo grins. ‘My board gets to stand still for once.’ The card stays in its stand throughout the test."
        "Mel noticed the raised card from their place on the path."
        :after #("raise-card")
        :pattern "test the raised view with ?thing")

      (Beat "sight-ready" "sight-ready" lia.id
        "Lia asks Mel to open a hand before she passes the bottle. Mel holds it out and shifts their feet so they can still see the card. ‘I can carry it by the middle,’ they say. Lia keeps her grip for the moment. She asks you to tell her when Mel is ready, rather than passing it while their attention is elsewhere."
        "Lia and Mel prepared for the bottle handoff."
        :after #("sight-test")
        :pattern "ready the bottle handoff with ?thing")

      (Beat "sight-end" "finish-sight" lia.id
        "You tell Lia that Mel is ready. She puts the bottle into Mel's waiting hand and lets go. Mel curls their fingers around its oval middle, then glances up at the white card above the screen. ‘I have both,’ they say. Enzo leaves the tapper on the board. Lia walks beside Mel as they start along the open path."
        "Lia gave her bottle to Mel; the card remains raised."
        :after #("sight-ready")
        :reveal #(#(bottle.id mel.id))
        :pattern "signal the handoff to ?thing")

      (Beat "choose-sound" "choose-sound" enzo.id
        "Mel taps their knee again, slowly this time. ‘I'd like to hear it once more, with that space in the middle.’ Enzo nods. ‘Two taps, not a race.’ He looks at the wooden tapper still resting on the board. Lia keeps her bottle in her hand while you agree to try the sound and carry it if she lends it to you."
        "Mel chose the slower sound without moving the tapper."
        :after #("offer-carry")
        :group "cue-choice"
        :pattern "choose the slower taps with ?thing")

      (Beat "ready-tapper" "ready-tapper" enzo.id
        "Enzo picks the wooden tapper up from the board. He holds it near the end and waits while Mel takes a few steps along the path. ‘Not too far,’ Mel calls. ‘I want to know what it sounds like from here.’ Enzo lifts the tapper but doesn't strike yet. The white card remains flat on the tray beside the screen."
        "Enzo picked up the tapper for the slower signal."
        :after #("choose-sound")
        :reveal #(#(tapper enzo.id))
        :pattern "ready the wooden tapper with ?thing")

      (Beat "sound-test" "sound-test" mel.id
        "Enzo gives one clear tap, waits, and gives another. The road is quiet for the moment. Mel turns at the first sound and raises a hand at the second. ‘That time I heard the space as well,’ they say. Enzo keeps the tapper in his hand. He admits that the passing cart made the earlier quick test not a good one."
        "Mel heard the two spaced taps during a quiet moment."
        :after #("ready-tapper")
        :pattern "listen for the spaced taps with ?thing")

      (Beat "sound-ready" "sound-ready" lia.id
        "Lia offers you the bottle, still holding it while you make room in your pack. ‘It's mine, and I'd like it back after the walk,’ she says. You agree to carry it for her. Mel waits with Enzo near the board, and Enzo gives the tapper a small turn in his hand. No one has passed the bottle yet."
        "Lia agreed to lend her bottle to the visitor for the walk."
        :after #("sound-test")
        :pattern "agree to carry the bottle for ?thing")

      (Beat "sound-end" "finish-sound" lia.id
        "You hold out your hand. Lia passes you the brown bottle, and you put it in your pack for the walk. Enzo gives the board one more tap, then waits before the next. Mel turns toward him and smiles. ‘That's the gap I heard.’ Lia falls into step beside you, leaving Enzo with the tapper and the card on the tray."
        "Lia lent her bottle to the visitor; Enzo keeps the tapper."
        :after #("sound-ready")
        :reveal #(#(bottle.id "pack"))
        :pattern "accept the bottle from ?thing")

      (Beat "first-call" "recall-first-call" mel.id
        "Mel looks toward the bend where the first cart went. ‘I usually hear Lia's two taps and turn around. This time I heard the wheels and thought she hadn't called yet.’ They brush a little dust off their sleeve. ‘I wasn't watching her hand, either.’ Lia says she had thought Mel was looking away on purpose, and is glad they asked."
        "Mel described missing Lia's first call."
        :after #("notice-miss")
        :pattern "ask ?thing about the first call")

      (Beat "wood-talk" "discuss-wood" enzo.id
        "Enzo rubs a finger along the edge of his small board. ‘I like a sound with a clean beginning,’ he says. ‘But I was too quick to say a harder tap would do it.’ He points down the road where the second cart passed during his test. ‘I heard my own arm move more clearly than I heard the first tap.’"
        "Enzo reconsidered his first sound test."
        :after #("try-taps")
        :pattern "ask ?thing about the wooden board")

      (Beat "bottle-talk" "discuss-bottle" lia.id
        "Lia describes the bottle she brought from her shelf: small, brown and plain, with a steel base. ‘It fits my hand well,’ she says. ‘I brought it for a drink on the walk, not to make a noise with.’ Mel says they had wanted to suggest tapping it. Lia laughs softly. ‘Let's use Enzo's board for that instead.’"
        "Lia described her bottle and its intended use."
        :after #("fetch-bottle")
        :pattern "ask ?thing about her water bottle")

      (Beat "view-talk" "discuss-view" mel.id
        "Mel stands where the screen hid the card earlier. ‘From behind it, I knew just where the card was,’ they say. ‘From here, I couldn't see it at all.’ They point above the screen, then toward the path. ‘I want to test a view from the place I'm actually using, not just from the place where I set something down.’"
        "Mel described the difference between placing and seeing the card."
        :after #("lift-card")
        :pattern "ask ?thing about the hidden view")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lia.id road.id mel.id road.id enzo.id road.id}
    :props {bottle.id home.id
            tray road.id screen road.id stand road.id
            card tray board road.id tapper enzo.id}
    :local {
      tray (Entity "feature" "the card tray" #("tray")
             "A small tray beside the screen.")
      screen (Entity "feature" "the low screen" #("screen")
               "A low screen beside Enzo's board.")
      stand (Entity "feature" "the raised stand" #("stand")
              "A small stand above the screen, facing the path.")
      card (Entity "feature" "the white card" #("card")
            "A plain white card with a broad face.")
      board (Entity "feature" "Enzo's small board" #("board")
             "A small wooden board on the street, with room for a tapper.")
      tapper (Entity "feature" "the wooden tapper" #("tapper")
              "A short wooden tapper for striking the board.")}
    :fixtures [bottle.id tray screen stand card board tapper]
    :open-holders {tray "on" stand "in" board "on"}
    :aliases {lia.id #("lia") mel.id #("mel") enzo.id #("enzo")
              bottle.id #("water bottle" "bottle")}
    :answers {
      "where is lias bottle" bottle-place
      "where is the white card" card-place
      "where is the wooden tapper" tapper-place
      "which cue was chosen" cue-choice
      "what sound did mel miss" missed-sound
      "what did lia offer" loan-plan}
    :village v))

(setv common
  #("tell mel the taps were missed"
    "where is lias bottle"
    "invite lia to bring her bottle"
    "where is lias bottle"
    "where is the wooden tapper"
    "invite enzo to try two taps"
    "where is the wooden tapper"
    "where is the white card"
    "follow the card idea with mel"
    "where is the white card"
    "help mel find the hidden card"
    "where is the white card"
    "compare the two cues with enzo"
    "hear the carrying offer from lia"))

(setv sight-route
  #("choose the raised card with mel"
    "where is the white card"
    "raise the white card for mel"
    "where is the white card"
    "test the raised view with enzo"
    "ready the bottle handoff with lia"
    "where is lias bottle"
    "signal the handoff to lia"))

(setv sound-route
  #("choose the slower taps with enzo"
    "where is the wooden tapper"
    "ready the wooden tapper with enzo"
    "where is the wooden tapper"
    "listen for the spaced taps with mel"
    "agree to carry the bottle for lia"
    "where is lias bottle"
    "accept the bottle from lia"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
    (+ common #("ask mel about the first call"
                "ask enzo about the wooden board"
                "ask lia about her water bottle"
                "ask mel about the hidden view")
       sight-route)
   "sound-end"
    (+ common #("ask mel about the first call"
                "ask enzo about the wooden board"
                "ask lia about her water bottle"
                "ask mel about the hidden view")
       sound-route)})
