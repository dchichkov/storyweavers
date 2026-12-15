"Two dots and a quiet bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "osman-yildiz-cloth-bag")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-25-haw-lane")
      road (v.fact "haw-lane")
      red "dots-red-counter"
      blue "dots-blue-counter"
      tray "dots-small-tray"
      circle "dots-chalk-circle"
      stand "dots-bag-stand"
      card "dots-score-card")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.one "owner") osman.id)
             (bag.allowed? "shift" osman.id)))
(assert (and (= (bag.one "kept-at") home.id)
             (= (get home.fields "access") "family")))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get usha.fields "pronouns") "she")))
(assert (and (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in "well-steps" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("osman-yildiz-cloth-bag" "osman-yildiz"
                     "gorsewell-25-haw-lane" "sena-yildiz"
                     "usha-patel" "haw-lane" "well-steps"))

(defn bag-place [w] (at-item w bag.id))
(defn red-place [w] (at-item w red))
(defn blue-place [w] (at-item w blue))
(defn card-place [w] (at-item w card))

(defn patch-state [w]
  (setv r (= (.get w.positions red) circle)
        b (= (.get w.positions blue) circle))
  (cond
    (and r b) "The red counter and the blue counter are in the chalk circle."
    r "The red counter is in the chalk circle. The blue counter isn't there."
    b "The blue counter is in the chalk circle. The red counter isn't there."
    True "Neither counter is in the chalk circle."))

(defn rule-state [w]
  (cond
    (in "choose-pieces" w.story)
      "The final round counts whole counters in the circle. Each is worth one."
    (in "choose-dots" w.story)
      "The final round counts dots on counters in the circle. The red counter has two; the blue has none."
    (in "make-bargain" w.story)
      "The players have offered two rules: count whole counters, or count their dots. The visitor hasn't chosen one yet."
    True "The players haven't settled on a rule for the final round."))

(defn score-state [w]
  (setv r (= (.get w.positions red) circle)
        b (= (.get w.positions blue) circle))
  (cond
    (in "choose-pieces" w.story)
      (cond
        (and r b) "The final round has two whole counters in the circle, so the score is two."
        (or r b) "The final round has one whole counter in the circle, so the score is one."
        True "The final round has no counters in the circle, so the score is zero.")
    (in "choose-dots" w.story)
      (if r
        "The red counter is in the circle; its two dots make the score two."
        "The red counter isn't in the circle, so the dot score is zero.")
    True "There isn't a final score yet. The players haven't chosen what to count."))

(defn usha-state [w]
  (cond
    (in "reconsider" w.story)
      "Usha remembers seeing two dots in the earlier round. The trial showed her that two dots can belong to one counter, so she no longer calls that sight two counters."
    (in "recall" w.story)
      "Usha says she saw two dots in the earlier round and called the result two counters."
    True "Usha hasn't yet explained how she made her call."))

(setv story-type
  (connected-story
    "Osman's Bag and the Two Dots"
    road.id
    "‘Two!’ Usha calls. ‘One,’ says Sena. Both point at the empty chalk circle on Haw Lane. Osman has already swept the counters into his brown cloth bag, and now he stops with his hand on its opening. The last round is still to come, but the players can't agree what Usha counted in the round just past."
    "Find out what Usha saw, then help the players settle a rule and play the final round."
    {"pieces-end" #("two-counters" "Two counters stay in the circle, with a score of two.")
     "dots-end" #("two-dots" "The red counter stays in the circle, with two dots showing.")}

    #((Beat "challenge" "challenge-score" sena.id
        "Sena holds up one finger. ‘I saw one counter land in the circle. Usha called two before Dad swept it up.’ Her voice is quiet, but she keeps her finger there. ‘I want a call we can both understand before we play the last round.’ Usha looks at the circle, then at Osman's bag. ‘I did see two,’ she says."
        "Sena questioned the earlier call."
        :pattern "challenge the score with ?thing")

      (Beat "recall" "recall-dots" usha.id
        "Usha taps two spots on her palm. ‘Two red dots, close together. I called two counters. I was looking from this side, and Osman gathered them before I came round.’ Sena lowers her hand. ‘The red one has two dots on it,’ she says. Usha frowns. ‘Then show me. I don't want a point for something I didn't see.’"
        "Usha explained what she saw."
        :after #("challenge")
        :pattern "ask ?thing what she saw")

      (Beat "lay-pieces" "lay-pieces" osman.id
        "Osman opens his cloth bag and tips two counters onto the small tray. They click against the wood. One is red with two dark dots; the other is blue and has a plain face. ‘I brought the bag for the shop,’ he says, ‘and found it useful for these too.’ He keeps the bag in his hand and leaves both counters on the tray."
        "Osman set out the two counters."
        :after #("recall")
        :reveal #(#(red tray) #(blue tray))
        :pattern "ask ?thing to set out the counters")

      (Beat "trial-red" "trial-red" red
        "You slide the red counter from the tray into the chalk circle. Its two dark dots sit side by side on the same red face. Sena crouches, her finger near the edge but not touching it. ‘That's what I meant,’ she says. Usha comes closer and looks straight down. The blue counter remains on the tray, a short distance from the circle."
        "The red counter is in the circle for a trial."
        :after #("lay-pieces")
        :reveal #(#(red circle))
        :pattern "slide ?thing into the trial circle")

      (Beat "compare-blue" "compare-blue" blue
        "You point from the plain blue counter to the two dots on the red one. There are two counters in all, but only the red one is in the circle. Usha leans over the tray. ‘I thought those two spots were two pieces,’ she says. Sena turns the blue counter just enough to show its edge, then leaves it where it was."
        "The players compared the two counters."
        :after #("trial-red")
        :pattern "compare ?thing with the red dots")

      (Beat "reconsider" "reconsider-call" usha.id
        "Usha looks at the red face again. ‘I was wrong to call those spots two counters. I saw two dots; I didn't see two separate edges.’ She gives Sena a quick smile. ‘I still like counting dots. It makes a different game, though, and I should have said so.’ Sena smiles back. Osman lets out a breath and rests his bag against his leg."
        "Usha changed her call after the trial."
        :after #("compare-blue")
        :pattern "invite ?thing to reconsider")

      (Beat "reset" "reset-counter" red
        "You slide the red counter back onto the tray beside the blue one. A little chalk comes away on your finger. The circle is empty again, and the two counters lie apart so their edges are easy to see. ‘Good,’ says Osman. ‘Now the last round can start from the same place for either rule.’ Sena brushes the chalk from your finger."
        "The red counter returned to the tray."
        :after #("reconsider")
        :reveal #(#(red tray))
        :pattern "return ?thing beside the blue counter")

      (Beat "make-bargain" "make-bargain" sena.id
        "‘Let's try for a score of two together,’ Sena says. ‘If we count whole counters, both need to go in. If we count dots, only the red one needs to go in.’ Usha agrees to either game, provided the rule comes first. They ask you to choose the rule and move the counters. Neither counter moves while they wait for your answer."
        "The players offered two final-round rules."
        :after #("reset")
        :pattern "settle the bargain with ?thing")

      (Beat "choose-pieces" "choose-pieces" sena.id
        "‘Count the whole counters,’ you say. Sena nods. ‘One for each counter in the circle, even if its face is plain.’ Usha points at the blue one. ‘Then that one matters as much as the red one.’ Osman moves his hand away from the tray to give you room. Both counters are still on the tray; the circle is empty."
        "The players chose to count whole counters."
        :after #("make-bargain")
        :group "final-rule"
        :pattern "choose whole counters with ?thing")

      (Beat "place-blue" "place-blue" blue
        "You slide the blue counter across the paving and into the circle. It stops with its plain face up. ‘One,’ says Sena, and Usha calls the same number after her. The red counter is still on the tray. A faint line of chalk clings to the blue edge; there is room beside it for another counter without one covering the other."
        "The blue counter entered the circle."
        :after #("choose-pieces")
        :reveal #(#(blue circle))
        :pattern "slide ?thing into the scoring circle")

      (Beat "place-red-piece" "place-red-piece" red
        "You slide the red counter beside the blue one. The two edges stay apart. Usha points to each in turn: ‘One, two.’ She doesn't count the dots this time. Sena repeats the count, touching the paving beside each counter rather than their faces. The tray is empty now, and two whole counters are visible inside the chalk line."
        "Both counters are in the circle."
        :after #("place-blue")
        :reveal #(#(red circle))
        :pattern "slide ?thing beside the blue counter")

      (Beat "pieces-end" "finish-pieces" sena.id
        "Sena holds up two fingers again, this time with a smile. ‘Two counters. We did it.’ Usha laughs and points at the red dots. ‘And those don't add anything today.’ Osman keeps his bag in his hand unless he has already set it on the stand. The red and blue counters stay in the circle for the players to see."
        "The whole-counter round reached two."
        :after #("place-red-piece")
        :pattern "finish the counter round with ?thing")

      (Beat "choose-dots" "choose-dots" usha.id
        "‘Count the dots,’ you say. Usha's smile comes quickly. ‘Only dots on counters inside the circle. The blue face has none, so it won't add to the score.’ Sena agrees and points to the red face on the tray. ‘We can make two with that one.’ The counters haven't moved; the players wait for you to play the round."
        "The players chose to count dots."
        :after #("make-bargain")
        :group "final-rule"
        :pattern "choose the dots with ?thing")

      (Beat "place-red-dots" "place-red-dots" red
        "You slide the red counter from the tray into the chalk circle. Its two dots face up. Usha counts them slowly, ‘One, two,’ while Sena watches the edge of the counter rather than the dots. The blue counter stays on the tray. This time everyone knew which marks would count before the red counter crossed the chalk line."
        "The red counter entered the circle for the dot round."
        :after #("choose-dots")
        :reveal #(#(red circle))
        :pattern "send ?thing into the dot circle")

      (Beat "leave-blue" "leave-blue" usha.id
        "Usha points at the blue counter on the tray. ‘No dots there. We don't need it for two.’ Sena nods, then points to the two marks on the red face. ‘And we don't need to call them two counters.’ Osman gives a quiet laugh. Nobody moves the blue counter; its plain face remains visible on the tray."
        "The blue counter remains on the tray."
        :after #("place-red-dots")
        :pattern "check the plain counter with ?thing")

      (Beat "dots-end" "finish-dots" usha.id
        "Usha calls, ‘Two dots!’ Sena calls it with her, and Osman gives them a small bow. The red counter stays inside the circle, its two marks visible; the blue one stays on the tray. Usha touches her own palm where she first showed the spots. ‘That's the call I meant to make,’ she says, ‘only this time I said it first.’"
        "The dot round reached two."
        :after #("leave-blue")
        :pattern "finish the dot round with ?thing")

      (Beat "bag-story" "bag-story" osman.id
        "Osman rubs the gray trim of his brown bag between finger and thumb. ‘It's my shop bag. I took it from home when I came out, and the counters went in as well.’ He smiles at Sena. ‘They made a good deal less noise in cloth than they do on that tray.’ He doesn't offer the bag to anyone."
        "Osman explained why he brought his bag."
        :after #("lay-pieces")
        :pattern "ask ?thing about his cloth bag")

      (Beat "hang-bag" "hang-bag" osman.id
        "Osman lifts the bag onto the little stand beside the tray. The brown cloth hangs clear of the paving, its gray trim against the wood. ‘My hand was getting warm,’ he says. He lets go and opens his fingers. The bag is now visible on the stand rather than held against his leg; the counters stay wherever the game has left them."
        "Osman set his bag on the stand."
        :after #("lay-pieces")
        :reveal #(#(bag.id stand))
        :pattern "ask ?thing to rest the bag")

      (Beat "recover-bag" "recover-bag" osman.id
        "Osman lifts his bag off the stand by its firm grip. The stand is bare again. He gives the cloth a small shake, then folds the opening together in his hand. ‘Ready for the shop,’ he says. He doesn't gather the counters into it: the game is still in view, and the bag remains with him."
        "Osman took his bag back from the stand."
        :after #("hang-bag")
        :reveal #(#(bag.id osman.id))
        :pattern "ask ?thing to recover his bag")

      (Beat "make-card" "make-card" sena.id
        "Sena finds a small card and sets it on the paving beside the tray. She draws a circle on it, then a short line beside the circle. ‘I can use this to remember where to look,’ she says. ‘The call still has to say what we're counting.’ The card stays beside the tray; it doesn't cover either counter or change the game."
        "Sena made a card beside the tray."
        :after #("lay-pieces")
        :reveal #(#(card road.id))
        :pattern "make a score card with ?thing")

      (Beat "hear-memory" "hear-memory" osman.id
        "Osman looks along the paving from the place where Usha stood earlier. ‘From here I can see why two dark spots might look like two little pieces,’ he says. ‘I gathered the counters too quickly for her to check.’ He points to his own boots, then steps aside. He is talking about the earlier round, not making a new count."
        "Osman described the earlier view."
        :after #("reconsider")
        :pattern "ask ?thing about the earlier view"))

    :rooms [road.id "well-steps" home.id]
    :closed [home.id]
    :cast {osman.id road.id sena.id road.id usha.id road.id}
    :props {bag.id osman.id
            red bag.id blue bag.id
            tray road.id circle road.id stand road.id card None}
    :local
      {red (Entity "feature" "the red counter" #("red counter")
             "A red counter with two dark dots on its face.")
       blue (Entity "feature" "the blue counter" #("blue counter")
              "A blue counter with a plain face and no dots.")
       tray (Entity "feature" "the small tray" #("tray")
              "A small wooden tray beside the chalk circle.")
       circle (Entity "feature" "the chalk circle" #("circle")
                "A chalk circle on the paving, large enough for both counters.")
       stand (Entity "feature" "the bag stand" #("stand")
               "A little wooden stand beside the tray.")
       card (Entity "feature" "the score card" #("card")
              "A small card with a circle and a short line drawn on it.")}
    :fixtures [bag.id red blue tray circle stand card]
    :open-holders {bag.id "in" tray "on" circle "in" stand "on"}
    :aliases {osman.id #("osman") sena.id #("sena") usha.id #("usha")
              bag.id #("bag" "cloth bag" "osmans bag")}
    :answers {"where is osmans bag" bag-place
              "where is the red counter" red-place
              "where is the blue counter" blue-place
              "where is the score card" card-place
              "what is on the patch" patch-state
              "what is the rule" rule-state
              "what is the score" score-state
              "what did usha see" usha-state}
    :village v))

(setv q "what is on the patch"
      common #("challenge the score with sena"
               "ask usha what she saw"
               "what did usha see"
               "what is on the patch"
               "ask osman to set out the counters"
               "what is on the patch"
               "slide red counter into the trial circle"
               "what is on the patch"
               "compare blue counter with the red dots"
               "invite usha to reconsider"
               "what did usha see"
               "what is on the patch"
               "return red counter beside the blue counter"
               "what is on the patch"
               "settle the bargain with sena"
               "what is the rule"))

(setv walkthroughs
  {"pieces-end"
    (+ common
       #("choose whole counters with sena"
         "what is the score"
         "what is on the patch"
         "slide blue counter into the scoring circle"
         "what is on the patch"
         "what is the score"
         "slide red counter beside the blue counter"
         "what is on the patch"
         "what is the score"
         "finish the counter round with sena"))
   "dots-end"
    (+ common
       #("choose the dots with usha"
         "what is the score"
         "what is on the patch"
         "send red counter into the dot circle"
         "what is on the patch"
         "what is the score"
         "check the plain counter with usha"
         "finish the dot round with usha"))})

(setv optional-walkthroughs
  {"pieces-end"
    (+ common
       #("ask osman about his cloth bag"
         "where is osmans bag"
         "ask osman to rest the bag"
         "where is osmans bag"
         "make a score card with sena"
         "where is the score card"
         "ask osman about the earlier view"
         "ask osman to recover his bag"
         "where is osmans bag"
         "choose whole counters with sena"
         "what is on the patch"
         "slide blue counter into the scoring circle"
         "what is on the patch"
         "slide red counter beside the blue counter"
         "what is on the patch"
         "finish the counter round with sena"))})
