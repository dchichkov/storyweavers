"Two throws, one retry, and a bowl on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "maplefold-nip-hay-bowl")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-21-maple-drive")
      drive (v.fact "maple-drive")
      red (v.fact "red-sill"))

(assert (and (= (bowl.one "owner") tom.id)
             (= (bowl.one "used-with") "maplefold-nip")
             (bowl.allowed? "shift" tom.id)
             (= (bowl.attribute "base") "clay")))
(assert (and (= (get ray.fields "pronouns") "he")
             (= (get rin.fields "pronouns") "they")
             (< (get rin.fields "age") (get ray.fields "age"))))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (bowl.one "kept-at") home.id)
             (= (get home.fields "access") "family")))
(assert (and (= (drive.attribute "access") "open")
             (in red.id (drive.targets "joins"))))
(assert (= (home.one "street") drive.id))

(setv entry-room drive.id
      anchor-facts #("maplefold-nip-hay-bowl" "tom-soto" "ray-soto"
                     "rin-dan" "maplefold-21-maple-drive" "maple-drive"
                     "red-sill")
      mat "nip-game-mat"
      tray "nip-game-tray"
      miss "nip-game-missed-spot"
      middle "nip-game-centre"
      scuff "nip-game-scuff"
      stone "nip-game-stone"
      ribbon "nip-game-ribbon"
      waiting "nip-game-waiting-place"
      ray-place "nip-game-ray-place"
      rin-place "nip-game-rin-place")

(defn bowl-place [w]
  (at-item w bowl.id))

(defn stone-place [w]
  (at-item w stone))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn rule-answer [w]
  (cond
    (in "choose-first" w.story)
      "For this finish, the first two throws count. Ray's retry is not a throw that scores."
    (in "choose-retry" w.story)
      "For this finish, a retry after a miss replaces the missed throw. Ray's retry counts."
    (in "weigh-rule" w.story)
      "The old rule allows one retry after a miss. Rin has proposed counting only the first two throws instead. The choice is still open."
    (in "correct-count" w.story)
      "The old rule allows one retry after a miss. The retry replaces the miss; it is not an extra turn that scores."
    True
      "Ray and Rin have been playing two throws each, with one retry allowed after a miss. They have not yet settled this turn."))

(defn score-answer [w]
  (cond
    (in "award-rin" w.story)
      "Rin wins, two points to one. The first two throws count, so Ray's retry does not score."
    (in "award-ray" w.story)
      "Ray wins, three points to two. His center retry replaces his miss and scores two."
    (in "choose-first" w.story)
      "Under the chosen first two throws rule, Rin has two points and Ray has one. The ribbon has not yet been given."
    (in "choose-retry" w.story)
      "Under the chosen retry rule, Ray has three points and Rin has two. The ribbon has not yet been given."
    (in "retry" w.story)
      "Rin has two points. Ray has one from his first throw; the center retry would give him two more if it counts."
    (in "hear-miss" w.story)
      "Rin has two points and Ray has one. Ray's second throw missed; his retry has not happened yet."
    True
      "Rin has two points and Ray has one from their earlier throws. Ray's second throw has just missed."))

(defn miss-answer [w]
  (cond
    (in "restore-miss" w.story)
      "Ray's stone first stopped outside the circle. After the retry, you moved it back to the missed spot to show the throw that now counts."
    (in "retry" w.story)
      "Ray's stone first stopped outside the circle. He then sent it again into the center. The scuff shows where the first attempt stopped."
    (in "trace-line" w.story)
      "Ray's stone stopped outside the circle. You drew a line along the scuff beside it; the stone has not been sent across again."
    True
      "Ray's second throw stopped outside the circle, beside Nip's bowl. No retry has happened yet."))

(setv story-type
  (connected-story
    "Rin and the Retry"
    drive.id
    "Clack! A stone skips past a chalk circle on Maple Drive and taps Nip's hay bowl. Ray's mouth falls open. Rin points at the stone, then at Ray. Tom crouches beside the bowl, which he brought outside to wipe. The small clay bowl is on a mat, and the stone has stopped just outside the circle. A ribbon waits beside the game."
    "Help Ray and Rin settle the turn they disagree about, then make the chosen rule visible."
    {"first-end" #("first-throws-win" "Rin's ribbon rests by their place. Ray's stone marks the miss that counts.")
     "retry-end" #("retry-wins" "Ray's ribbon rests by his place. His stone remains in the center.")}
    #(
      (Beat "hear-miss" "hear-miss" ray.id
        "Ray holds both hands out. ‘I missed the circle, not the bowl!’ The bowl gives a last little wobble and settles on its mat. Ray explains that his first throw landed in the outer ring for one point. Rin has two points from two outer-ring throws. His second throw has just missed, and he wants to use the retry they allowed."
        "Ray explained the scores and asked for his retry."
        :pattern "hear the miss with ?thing")

      (Beat "correct-count" "correct-count" rin.id
        "Ray says, ‘Then I get three throws to count.’ Rin shakes their head. ‘No. The new throw takes the miss away. Not three.’ Ray opens his mouth, then shuts it. ‘Oh. Two scores, even with a retry.’ Rin draws two short lines in the air with a finger. Tom smiles, but lets the players finish their own argument."
        "Rin corrected Ray: a retry replaces a miss."
        :after #("hear-miss")
        :pattern "listen to the correction from ?thing")

      (Beat "trace-line" "trace-line" miss
        "You follow the pale scrape from the edge of the circle to the stone. With a bit of chalk already beside the game, you trace a short line at the place where it stopped. The line is outside the rings where throws score, not under the bowl. Ray bends to see it. ‘All right,’ he says. ‘That was a miss.’"
        "The line along the scuff makes the missed stopping place visible."
        :after #("correct-count")
        :reveal #(#(scuff miss))
        :pattern "trace the line at ?thing")

      (Beat "retry" "retry" ray.id
        "You offer Ray the retry. He picks up the game stone from the missed spot, takes a breath and sends it across the chalk. It stops in the center. ‘Two!’ he cries, and his boots come together with a hop. Rin watches the stone rather than the hop. The marked scuff remains outside the circle where everyone can see it."
        "Ray's retry landed in the center."
        :after #("trace-line")
        :reveal #(#(stone middle))
        :pattern "offer the retry to ?thing")

      (Beat "count-rin" "count-rin" rin.id
        "Rin holds up one finger, then another. ‘Mine were here. And here.’ They point to the outer ring twice. Each outer throw is worth one, so their two throws make two points. The center is worth two points in a single throw. Ray's first outer throw gave him one, and his center retry would bring him to three."
        "Rin showed how the two scores are counted."
        :after #("retry")
        :pattern "count the outer throws with ?thing")

      (Beat "bowl-talk" "bowl-talk" tom.id
        "Tom touches the rim of Nip's bowl. ‘No crack that I can see. I brought it out to wipe, not to play with.’ He owns the bowl and will move it himself. He can hold it while the game finishes or set it on the little tray beside the mat. The bowl stays where it is while the players decide."
        "Tom offered two places for the bowl without moving it."
        :after #("count-rin")
        :pattern "ask ?thing about the bowl")

      (Beat "weigh-rule" "weigh-rule" ray.id
        "Rin looks at the marked miss. ‘I want first two throws. No retry.’ Ray frowns. ‘But we said I could have one.’ Tom asks you to help them decide how to finish this game: keep the agreed retry, or change the rule and count the first two throws. Ray's stone stays in the center while the choice is made."
        "Rin proposed a first two throws rule; the players wait for a choice."
        :after #("bowl-talk")
        :pattern "weigh the rule with ?thing")

      (Beat "choose-first" "choose-first" rin.id
        "You choose Rin's suggestion: count each player's first two throws, with no retry counting in this finish. Ray looks at the center stone and lets out a long breath. ‘Then my second one is the miss.’ Rin nods. Neither player moves the stone or the ribbon yet. Tom waits with the bowl still on its mat."
        "The players chose to count the first two throws."
        :after #("weigh-rule")
        :group "nip-game-rule-choice"
        :pattern "choose first throws with ?thing")

      (Beat "restore-miss" "restore-miss" stone
        "You lift the game stone from the center and set it beside the marked scuff, where Ray's first attempt at his second throw stopped. ‘That's the one we're counting,’ Rin says. The center is empty now, although everyone saw the retry land there. Ray checks the line with his toe and agrees that the stone is outside the circle."
        "The game stone now marks Ray's counted miss."
        :after #("choose-first")
        :reveal #(#(stone miss))
        :pattern "restore the miss with ?thing")

      (Beat "tray-bowl" "tray-bowl" tom.id
        "Tom lifts Nip's bowl from the mat and sets it on the small tray, away from the chalk circle. The clay makes a soft sound against the tray. He turns the round edge toward himself and wipes it with his cloth. ‘There. I can carry it in after the game.’ The bowl stays visible on the tray."
        "Tom moved Nip's bowl onto the tray."
        :after #("restore-miss")
        :reveal #(#(bowl.id tray))
        :pattern "set the bowl on the tray with ?thing")

      (Beat "award-rin" "award-rin" rin.id
        "You slide the ribbon from its waiting place to Rin's chalk place. Rin touches the end but leaves the ribbon where it can be seen. Their two outer throws are worth two; Ray's first outer throw is worth one, and his counted second throw missed. ‘I won?’ they ask. Ray looks at the stone by the scuff. ‘You did.’"
        "The ribbon marks Rin's two-to-one win."
        :after #("tray-bowl")
        :reveal #(#(ribbon rin-place))
        :pattern "place the ribbon for ?thing")

      (Beat "first-end" "first-end" ray.id
        "Ray takes a step toward the empty center, then stops. ‘I liked that throw,’ he says. ‘It still happened,’ Rin answers. ‘It just doesn't count now.’ Ray gives them a quick smile and asks for another game later. Tom lifts his cloth from the bowl, leaving it on the tray. Rin's ribbon makes the edge of the chalk brighter."
        "Ray accepted Rin's win under the changed rule."
        :after #("award-rin")
        :pattern "finish the first throws game with ?thing")

      (Beat "choose-retry" "choose-retry" ray.id
        "You choose to keep the retry rule the players had agreed before the throw. Ray's shoulders drop. Rin looks at the scuff and then at the stone in the center. ‘Next game, first two?’ they ask. ‘Let's ask before we start,’ Ray says. For now neither the stone nor the ribbon moves; the choice is about which throw counts."
        "The players chose to keep the retry for this finish."
        :after #("weigh-rule")
        :group "nip-game-rule-choice"
        :pattern "choose the retry with ?thing")

      (Beat "hand-bowl" "hand-bowl" tom.id
        "Tom picks Nip's bowl up from the mat and holds it against his side. He wipes the rim with his cloth, turning the bowl in his own hands. ‘I'll take this back to Nip in a moment,’ he says. The mat is clear, and the game stone remains in the center. Tom keeps the bowl while the players count."
        "Tom lifted and holds Nip's bowl."
        :after #("choose-retry")
        :reveal #(#(bowl.id tom.id))
        :pattern "lift the bowl with ?thing")

      (Beat "confirm-retry" "confirm-retry" ray.id
        "Ray points first to the outer ring, then to the center. ‘One and two. That's three.’ He points to Rin's two outer marks. ‘And that's two.’ Rin follows his finger and gives a small nod. The first miss is still marked by the scuff, but the retry replaced that throw under the rule they kept."
        "Ray counted three points against Rin's two."
        :after #("hand-bowl")
        :pattern "confirm the retry score with ?thing")

      (Beat "award-ray" "award-ray" ray.id
        "You slide the ribbon from its waiting place to Ray's chalk place. He reaches for it, then leaves it there for Rin to see. ‘Three to two,’ he says, much more quietly than before. Rin taps their own two marks and asks whether the next game can start with a different rule. Ray says yes, if they both agree."
        "The ribbon marks Ray's three-to-two win."
        :after #("confirm-retry")
        :reveal #(#(ribbon ray-place))
        :pattern "slide the ribbon toward ?thing")

      (Beat "retry-end" "retry-end" rin.id
        "Rin stands by the outer ring, looking from the ribbon to Ray's center stone. ‘Next time, two throws,’ they say. Ray offers a hand. ‘We'll decide together first.’ Rin takes it, then points at the scuff as if it were another tiny path. Tom holds Nip's bowl close and waits while the two players make room for him."
        "Rin and Ray finished with the retry counting."
        :after #("award-ray")
        :pattern "finish the retry game with ?thing")

      (Beat "first-story" "first-story" ray.id
        "Ray shows you how he held the stone for his first throw, with his thumb tucked against its flat side. ‘That one reached the outer ring,’ he says. ‘I thought the middle would be easy after that.’ He makes a throwing motion without a stone and laughs at himself. His hand stops well short of the chalk."
        "Ray described his first throw that gave him points."
        :after #("hear-miss")
        :pattern "recall the first throw with ?thing")

      (Beat "ring-story" "ring-story" rin.id
        "Rin crouches and follows the outer chalk ring with a finger, taking care not to rub it away. ‘One here,’ they say. Then they point to the center. ‘Two there.’ They spread two fingers and smile. Ray says the center looks bigger when Rin points at it. Rin moves their hand away so he can see the small space again."
        "Rin showed the different values of the two rings."
        :after #("correct-count")
        :pattern "ask ?thing about the rings")

      (Beat "nip-story" "nip-story" tom.id
        "Tom folds the edge of his cloth over one finger. ‘Nip eats hay from that bowl. It's small and light, but it's clay, so I don't want a stone striking it again.’ He says Nip is at home, not playing in the street. Rin makes a little squeak, and Tom answers with a smile rather than another squeak."
        "Tom explained why Nip's bowl matters to him."
        :pattern "ask ?thing about nip")

      (Beat "tray-story" "tray-story" tom.id
        "You run a finger along the edge of the little tray. It is wide enough for the bowl and has a low lip. Tom says he brought it out with his cloth so he would have somewhere clean to rest the bowl. ‘The lip keeps the bowl from sliding off too easily,’ he says, pointing to the raised edge."
        "Tom explained why he brought the tray outside."
        :after #("bowl-talk")
        :pattern "feel the tray with ?thing")
    )
    :rooms [drive.id red.id home.id]
    :closed [home.id]
    :cast {tom.id drive.id ray.id drive.id rin.id drive.id}
    :props {bowl.id mat
            mat drive.id
            tray drive.id
            miss drive.id
            middle drive.id
            scuff None
            stone miss
            ribbon waiting
            waiting drive.id
            ray-place drive.id
            rin-place drive.id}
    :local {
      mat (Entity "feature" "the bowl mat" #("mat")
            "A small mat beside the chalk game.")
      tray (Entity "feature" "the small tray" #("tray")
             "A clean tray with a low lip.")
      miss (Entity "feature" "the missed spot" #("missed spot")
             "A spot outside the chalk circle.")
      middle (Entity "feature" "the centre" #("centre" "center")
               "The small center of the chalk circle is worth two points.")
      scuff (Entity "feature" "the traced scuff" #("scuff")
              "A short chalk line beside the place where Ray's throw stopped.")
      stone (Entity "feature" "the game stone" #("game stone" "stone")
              "A small, flat stone used for the game.")
      ribbon (Entity "feature" "the game ribbon" #("game ribbon" "ribbon")
               "A bright ribbon for the winner of this game.")
      waiting (Entity "feature" "the ribbon waiting place" #("waiting place")
                "A clear place beside the chalk circle.")
      ray-place (Entity "feature" "Ray's chalk place" #("ray place")
                  "A chalk place for Ray's ribbon.")
      rin-place (Entity "feature" "Rin's chalk place" #("rin place")
                  "A chalk place for Rin's ribbon.")}
    :fixtures [bowl.id mat tray miss middle scuff stone ribbon waiting ray-place rin-place]
    :open-holders {mat "on" tray "on" miss "on" middle "on"
                   waiting "on" ray-place "on" rin-place "on"}
    :aliases {tom.id #("tom") ray.id #("ray") rin.id #("rin")
              bowl.id #("hay bowl" "bowl")}
    :details {drive.id "A paved public street with a low curb. Chalk rings mark a small game beside the path."
              red.id "Red Sill joins Maple Drive."
              home.id "The family home at 21 Maple Drive."
              bowl.id "Nip's small, brown clay hay bowl has a round edge."}
    :answers {"where is nips hay bowl" bowl-place
              "where is the game stone" stone-place
              "where is the ribbon" ribbon-place
              "what is the rule" rule-answer
              "who is winning" score-answer
              "what happened to the miss" miss-answer}
    :village v))

(setv common
  #("hear the miss with ray"
    "where is the game stone"
    "what happened to the miss"
    "listen to the correction from rin"
    "trace the line at missed spot"
    "what happened to the miss"
    "offer the retry to ray"
    "where is the game stone"
    "what happened to the miss"
    "count the outer throws with rin"
    "who is winning"
    "ask tom about the bowl"
    "where is nips hay bowl"
    "weigh the rule with ray"
    "what is the rule"))

(setv walkthroughs
  {"first-end"
    (+ common
       #("choose first throws with rin"
         "what is the rule"
         "where is the game stone"
         "restore the miss with game stone"
         "where is the game stone"
         "what happened to the miss"
         "where is nips hay bowl"
         "set the bowl on the tray with tom"
         "where is nips hay bowl"
         "where is the ribbon"
         "place the ribbon for rin"
         "where is the ribbon"
         "who is winning"
         "finish the first throws game with ray"))
   "retry-end"
    (+ common
       #("choose the retry with ray"
         "what is the rule"
         "where is nips hay bowl"
         "lift the bowl with tom"
         "where is nips hay bowl"
         "where is the game stone"
         "confirm the retry score with ray"
         "where is the ribbon"
         "slide the ribbon toward ray"
         "where is the ribbon"
         "who is winning"
         "finish the retry game with rin"))})

(setv optional-walkthroughs
  {"first-end"
    (+ common
       #("recall the first throw with ray"
         "ask rin about the rings"
         "ask tom about nip"
         "feel the tray with tom"
         "go to red sill"
         "go to maple drive"
         "choose first throws with rin"
         "restore the miss with game stone"
         "set the bowl on the tray with tom"
         "place the ribbon for rin"
         "finish the first throws game with ray"))
   "retry-end"
    (+ common
       #("choose the retry with ray"
         "lift the bowl with tom"
         "confirm the retry score with ray"
         "recall the first throw with ray"
         "ask rin about the rings"
         "ask tom about nip"
         "feel the tray with tom"
         "slide the ribbon toward ray"
         "finish the retry game with rin"))})
