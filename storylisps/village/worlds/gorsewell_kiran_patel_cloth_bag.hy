"Osman's missing middle and Kiran's blue bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "kiran-patel-cloth-bag")
      kiran (v.fact "kiran-patel")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      cafe (v.fact "haw-lane-lunch-room")
      patch "patel-middle-patch"
      tray "patel-middle-tray"
      pebble "patel-middle-pebble"
      circle "patel-middle-circle"
      chalk "patel-middle-chalk"
      card "patel-middle-card")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.one "owner") kiran.id)))
(assert (and (bag.allowed? "shift" kiran.id)
             (bag.allowed? "lend" kiran.id)))
(assert (and (= (get kiran.fields "pronouns") "they")
             (= (get osman.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "haw-lane" (street.targets "joins"))
             (= (get cafe.fields "access") "public")))

(setv entry-room street.id
      anchor-facts #("kiran-patel-cloth-bag" "kiran-patel" "osman-yildiz"
                     "gorsewell-23-well-steps" "well-steps"
                     "haw-lane-lunch-room"))

(defn bag-place [w]
  (at-item w bag.id))

(defn pebble-place [w]
  (setv place (.get w.positions pebble))
  (cond
    (= place bag.id)
      "The pebble is inside Kiran's bag. Kiran is holding the bag, so the pebble can't be seen."
    (= place tray)
      "The pebble is on the tray, under Kiran's bag. You know where it is, but you can't see it through the cloth."
    (= place circle)
      "The pebble is visible in the chalk circle on the patch."
    (= place patch)
      "The pebble is visible on the patch beside the path."
    True
      "The flat pebble is on Well Steps, just beside the patch."))

(defn middle-state [w]
  (cond
    (in "old-show" w.story)
      "Osman guessed, and Kiran lifted the bag to show him. They covered the pebble again."
    (in "old-hide" w.story)
      "Kiran has put the pebble under the bag for Osman's remembered game."
    (in "old-choice" w.story)
      "Osman wants to try the middle he remembers. Kiran hasn't hidden the pebble yet."
    (in "new-slide" w.story)
      "The pebble is in the circle for the new game."
    (in "new-draw" w.story)
      "The new circle is ready, but the pebble hasn't been slid into it."
    (in "new-choice" w.story)
      "Kiran wants a new middle. They haven't drawn the circle yet."
    (in "compare" w.story)
      "Osman has a little of his old game back. Kiran also has an idea for a new one."
    True
      "Osman hasn't found the middle of his game yet."))

(defn memory-state [w]
  (cond
    (in "old-choice" w.story)
      "Osman remembers a bag covering a pebble, followed by a tap and a guess. He says it is his memory, not a record of every old turn."
    (in "compare" w.story)
      "The soft sound helped Osman remember a cover and a guess, but he hasn't settled on playing that middle."
    (in "first-part" w.story)
      "Osman remembers starting with a flat pebble and ending with a guess. The middle is still missing."
    True
      "Osman knows a game has slipped away from him, but hasn't yet told you what he remembers."))

(defn mistake-state [w]
  (cond
    (in "spill" w.story)
      "Kiran tried turning the bag to make a sound. The pebble slipped out of the opening; it wasn't a hole in the cloth."
    (in "try-middle" w.story)
      "Kiran has put the pebble in the bag to try a sound. The opening is still loose."
    True
      "Kiran hasn't tried the bag as part of the game yet."))

(defn card-place [w]
  (if (in "set-card" w.story)
    (at-item w card)
    "Osman hasn't brought out his little card."))

(setv story-type
  (connected-story
    "The Pebble Under Kiran's Bag"
    street.id
    "A flat pebble spins across Well Steps, and Osman gives a small sound of surprise. Kiran stops beside him, holding a blue cloth bag. ‘That was the start of a game,’ Osman says. ‘I know how it ends, too. But where did the middle go?’ The pebble is making for a clear patch by the path."
    "Help Osman and Kiran find a middle worth playing."
    {"old-end" #("remembered-middle" "The bag covers the pebble on the tray, ready for another guess.")
     "new-end" #("new-middle" "The pebble rests in the chalk circle, and Kiran holds their bag again.")}
    #(
      (Beat "opening" "hear-the-trouble" osman.id
        "Osman makes a grab at the air and misses the pebble. ‘I was going to show Kiran a game I played a long time ago,’ he says. ‘I sent the pebble off before I remembered what came next.’ Kiran laughs, then points at the clear patch. ‘Let's catch it before it finds a better game without us.’"
        "Osman wants to recover a game he only partly remembers."
        :pattern "ask ?thing about the rolling stone")

      (Beat "catch" "catch-the-pebble" pebble
        "You put your hand ahead of the rolling pebble and stop it on the clear patch. It is flat on one side and round on the other; a thin line of dust shows where it rolled. ‘Good catch,’ says Kiran. Osman bends to see it, holding his hands behind his back so he doesn't send it off again."
        "You stopped the pebble on the patch."
        :after #("opening") :reveal #(#(pebble patch))
        :pattern "catch ?thing beside the patch")

      (Beat "first-part" "hear-the-first-part" osman.id
        "‘I remember the start,’ Osman says. ‘A flat pebble, a bit of clear ground, and two people who don't mind waiting for each other.’ He taps his boot against the paving. ‘At the end somebody makes a guess. I can't see what comes between.’ Kiran crouches beside the patch. ‘A guess about the pebble, perhaps?’"
        "Osman remembers a pebble at the start and a guess at the end."
        :after #("catch") :pattern "ask ?thing for the first part")

      (Beat "bag-talk" "hear-about-the-bag" kiran.id
        "Kiran lifts the small blue bag. Its gray trim rests against their fingers. ‘I use it when I shop,’ they say. ‘It was on the hook at home before I came out. We can use it in the game if I get to handle it.’ Osman nods. ‘A bag might make a good sound. I wish I could remember why.’"
        "Kiran offered to use their own bag while keeping control of it."
        :after #("first-part") :pattern "ask ?thing about the blue bag")

      (Beat "try-middle" "try-a-bag-sound" kiran.id
        "‘Perhaps you put the pebble in and turn the bag,’ Kiran says. At your suggestion they pick up the pebble and slip it inside. They hold the bag by its edge, with the opening loose. A dull little knock comes through the cloth. Osman listens with his head on one side. ‘That's close to something. Try it again.’"
        "Kiran put the pebble in their bag to try a sound."
        :after #("bag-talk") :reveal #(#(pebble bag.id))
        :pattern "try the middle with ?thing")

      (Beat "spill" "hear-the-spill" osman.id
        "Kiran turns the bag over for a second knock. Instead the pebble slips through the loose opening and lands on the patch with a sharp click. ‘Oh!’ Kiran checks the cloth. ‘I thought it would stay in. The bag isn't torn; I left the top open.’ Osman looks down. ‘That click isn't the sound I was trying to remember.’"
        "The pebble fell out through the bag's loose opening."
        :after #("try-middle") :reveal #(#(pebble patch))
        :pattern "listen for the spill with ?thing")

      (Beat "compare" "compare-the-sounds" kiran.id
        "Kiran sets their bag on a small tray beside the patch, then taps the cloth with one finger. The sound is soft beside the pebble's sharp click. Osman closes his eyes. ‘Something was covered. Then there was a tap, and someone guessed.’ Kiran tilts their head. ‘Or we could make our own middle, with a circle.’"
        "The soft tap suggested two different middles."
        :after #("spill") :reveal #(#(bag.id tray))
        :pattern "compare the sounds with ?thing")

      (Beat "old-choice" "choose-the-remembered-middle" osman.id
        "‘Let's try what I remember,’ Osman says. He points to the tray without touching Kiran's bag. ‘The pebble went under a cover. One person tapped, and the other guessed where it was.’ Kiran agrees to handle their bag for that game. The pebble is still on the patch; agreeing hasn't hidden it."
        "Osman chose to try his remembered middle."
        :after #("compare") :group "middle-choice"
        :pattern "choose the remembered middle with ?thing")

      (Beat "old-hide" "hide-the-pebble" kiran.id
        "Kiran lifts their bag from the tray. You place the pebble near one end of the tray, and Kiran lowers the blue cloth over it. The pebble disappears beneath the bag; the gray trim lies across the tray's edge. ‘No fair looking while I tap,’ Osman says. Kiran gives him a quick smile. ‘No fair moving it while I guess.’"
        "The pebble is hidden under Kiran's bag on the tray."
        :after #("old-choice") :reveal #(#(pebble tray))
        :pattern "hide the pebble with ?thing")

      (Beat "old-tap" "tap-for-the-old-game" osman.id
        "Osman taps the cloth first near one end and then near the other. One tap makes a faint, hard click. He draws his hand back at once, pleased with the sound. ‘That's it. I remember listening for that.’ Kiran watches his hand, not the covered pebble. ‘I think I know which end,’ they say, ‘but let me have a moment.’"
        "Osman tapped the cloth for Kiran to hear."
        :after #("old-hide") :pattern "tap the cloth with ?thing")

      (Beat "old-show" "show-the-old-guess" kiran.id
        "You point to the end where the second tap sounded. Kiran makes the same guess, then lifts their bag just high enough to show the pebble. It is there. Osman lets out a quiet laugh. Kiran lowers the bag over it again, ready for another turn. ‘I remember the sound better than any win,’ Osman says."
        "Kiran showed the pebble and covered it again."
        :after #("old-tap") :pattern "show the guess with ?thing")

      (Beat "old-end" "finish-the-remembered-game" osman.id
        "Osman offers Kiran the next tap. They hold a finger above the blue cloth and wait while he turns his head away. The bag and its hidden pebble stay on the tray. ‘I can't say we played every part just as we used to,’ he says. Then, very quietly: ‘But the pebble seems to know its part.’"
        "Osman and Kiran can continue the remembered game."
        :after #("old-show") :pattern "finish the remembered game with ?thing")

      (Beat "new-choice" "choose-the-new-middle" kiran.id
        "‘I'd like to make a new one,’ Kiran says. ‘The old game can wait if the rest comes back.’ They suggest a chalk circle and a pebble slid toward it. Osman considers the patch. ‘Then the guess could be whether it stops inside.’ They agree on the idea; neither the circle nor the slide has happened yet."
        "Kiran chose a new middle with a circle and a slide."
        :after #("compare") :group "middle-choice"
        :pattern "choose the new middle with ?thing")

      (Beat "new-draw" "draw-the-new-circle" kiran.id
        "Kiran takes out a short piece of chalk and offers it to you. You draw a circle on the clear patch, wide enough for the flat pebble but not much wider. The chalk leaves a pale line over the dark paving. Kiran sets the chalk beside it. Osman bends closer. ‘That's a small place to ask a pebble to stop.’"
        "You drew the circle and left the chalk beside it."
        :after #("new-choice") :reveal #(#(circle patch) #(chalk patch))
        :pattern "draw a circle with ?thing")

      (Beat "new-slide" "slide-the-pebble" pebble
        "You set a finger behind the flat pebble. Osman guesses it will stop short; Kiran says it will go right through. Your push sends it across the paving with a dry scrape. It slows, turns once, and comes to rest inside the chalk circle. Kiran gives a happy shout. Osman studies the space between the pebble and the line."
        "You slid the pebble into the new circle."
        :after #("new-draw") :reveal #(#(pebble circle))
        :pattern "slide ?thing into the circle")

      (Beat "new-count" "count-the-new-turn" osman.id
        "‘Neither of us guessed that,’ Osman says. Kiran decides that a pebble inside the circle counts as one point for the person who slid it, even if nobody guessed. They pick their bag up from the tray and hold it by the edge. ‘Your turn to slide next,’ they tell Osman. The pebble stays in the circle for now."
        "The visitor won a point, and Kiran picked up their bag."
        :after #("new-slide") :reveal #(#(bag.id kiran.id))
        :pattern "count the new turn with ?thing")

      (Beat "new-end" "finish-the-new-game" kiran.id
        "Kiran points to a place just outside the circle where Osman can begin his turn. The pebble remains inside the line, and they keep the blue bag in their hand. Osman bends his knees, then pauses to consider the little target. ‘I used to be good at guessing,’ he says softly. ‘The pebble has grown more difficult.’"
        "Kiran and Osman can continue the new game."
        :after #("new-count") :pattern "finish the new game with ?thing")

      (Beat "remember-start" "hear-more-of-the-start" osman.id
        "Osman rubs a little dust between his fingers. ‘I remember choosing a flat pebble because it didn't roll far when we wanted it to stay still. I seem to have forgotten that it can roll quite well on its edge.’ He gives the patch a careful look. ‘The start is clear to me. It's the bit after that which went missing.’"
        "Osman explained why the flat pebble belonged at the start."
        :after #("first-part") :pattern "ask ?thing why the pebble is flat")

      (Beat "set-card" "mark-the-starting-place" osman.id
        "Osman finds a small card in his pocket and hands it to you. You lay it at the edge of the patch, away from the tray, to mark a place for a player to start. ‘There,’ he says. ‘Now I can have an argument about my aim from a fixed place.’ Kiran grins. ‘You can have an argument about it from anywhere.’"
        "You placed Osman's card at the edge of the patch."
        :after #("compare") :reveal #(#(card patch))
        :pattern "mark the starting place with ?thing")

      (Beat "guess-talk" "discuss-a-fair-guess" kiran.id
        "‘A guess is more fun if you say it before you see the answer,’ Kiran says. They hold up one finger, as if stopping a turn halfway through. ‘But you should be allowed to listen or look at the line first. Otherwise you're just closing your eyes and hoping.’ Osman says he has plenty of practice at hoping."
        "Kiran described what would make a guess fair."
        :after #("spill") :pattern "discuss a fair guess with ?thing")

      (Beat "feel-cloth" "feel-the-cloth" kiran.id
        "Kiran lets you touch their bag with one finger while they keep control of it. The cloth is soft, with a firmer seam at the edge. ‘It doesn't make much noise by itself,’ they say. You tap lightly, and Osman leans in to hear. ‘That's the sort of sound that made me stop and think,’ he says."
        "Kiran let you feel and tap the cloth."
        :after #("compare") :pattern "feel the cloth with ?thing")
    )
    :rooms [street.id home.id cafe.id]
    :closed [home.id]
    :cast {kiran.id street.id osman.id street.id}
    :props {bag.id kiran.id patch street.id tray street.id pebble street.id
            circle None chalk None card None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray beside the clear patch.")
            pebble (Entity "feature" "the flat pebble" #("pebble" "stone")
                     "A small pebble, flat on one side and round on the other.")
            circle (Entity "feature" "the chalk circle" #("circle")
                     "A pale chalk circle just wide enough for the pebble.")
            chalk (Entity "feature" "the short chalk" #("chalk")
                    "A short piece of pale chalk.")
            card (Entity "feature" "the starting card" #("card")
                   "A small card marking a place to start.")}
    :fixtures [bag.id patch tray pebble circle chalk card]
    :open-holders {patch "on" tray "on" circle "on" bag.id "in"}
    :holder-covers {tray bag.id}
    :aliases {kiran.id #("kiran") osman.id #("osman") bag.id #("bag" "blue bag")}
    :answers {"where is kirans bag" bag-place
              "where is the pebble" pebble-place
              "what is the middle" middle-state
              "what does osman remember" memory-state
              "what happened to the pebble" mistake-state
              "where is the starting card" card-place
              "who handles the bag" (fn [w] "Kiran owns the bag and handles it for this game.")}
    :village v))

(defn watched [commands]
  (sum (gfor command commands #(command "where is the pebble")) #()))

(setv common
  (+ #("ask osman about the rolling stone" "where is the pebble")
     (watched #("catch pebble beside the patch"
                "ask osman for the first part"
                "ask kiran about the blue bag"
                "try the middle with kiran"
                "listen for the spill with osman"
                "compare the sounds with kiran"))))

(setv old-route
  (watched #("choose the remembered middle with osman"
             "hide the pebble with kiran"
             "tap the cloth with osman"
             "show the guess with kiran"))
      new-route
  (watched #("choose the new middle with kiran"
             "draw a circle with kiran"
             "slide pebble into the circle"
             "count the new turn with osman")))

(setv walkthroughs
  {"old-end" (+ common old-route #("finish the remembered game with osman"))
   "new-end" (+ common new-route #("finish the new game with kiran"))})

(setv extras
  (watched #("ask osman why the pebble is flat"
             "mark the starting place with osman"
             "discuss a fair guess with kiran"
             "feel the cloth with kiran")))

(setv optional-walkthroughs
  {"old-end" (+ common extras old-route #("finish the remembered game with osman"))
   "new-end" (+ common extras new-route #("finish the new game with kiran"))})
