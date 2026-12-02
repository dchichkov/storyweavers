"The Extra Minute. Kit keeps a promise while a group gets ready to walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      kit (village.fact "kit-hart")
      patel-home (village.fact "gorsewell-23-well-steps")
      usha (village.fact "usha-patel")
      dev (village.fact "dev-patel")
      meera (village.fact "meera-patel")
      kiran (village.fact "kiran-patel")
      yildiz-home (village.fact "gorsewell-25-haw-lane")
      osman (village.fact "osman-yildiz")
      sena (village.fact "sena-yildiz")
      white-home (village.fact "gorsewell-27-whitepath")
      kit-home (village.one kit.id "home")
      gorse (village.one kit-home.id "street")
      steps (village.one patel-home.id "street")
      haw (village.one yildiz-home.id "street")
      white (village.one white-home.id "street")
      period "autumn-dusk"
      porch "patel-porch"
      turn "haw-turning-corner"
      step "whitepath-high-step")

(assert (< (get kit.fields "age") (get kiran.fields "age") (get meera.fields "age")))
(assert (= (set (kiran.targets "parent")) #{usha.id dev.id}))
(assert (in meera.id (kiran.targets "sibling")))
(assert (= (sena.one "parent") osman.id))
(for [[person home] [[usha patel-home] [dev patel-home] [meera patel-home] [kiran patel-home]
                     [osman yildiz-home] [sena yildiz-home]]]
  (assert (= (person.one "home") home.id))
  (assert (in person.id (home.targets "residents"))))
(for [[street next-street] [[gorse steps] [steps haw] [haw white]]]
  (assert (in next-street.id (street.targets "joins"))))

(defn meeting-answer [world]
  (cond
    (and (in "arrive-together" world.story)
         (all (gfor person [kiran meera sena osman usha dev]
                  (= (.get world.positions person.id) white-home.id))))
      "Everyone arrived together. Kit made the calls and Kiran answered from beside him."
    (and (in "arrive-with-kiran-leading" world.story)
         (all (gfor person [kiran meera sena] (= (.get world.positions person.id) white-home.id)))
         (all (gfor person [osman usha dev] (= (.get world.positions person.id) white.id))))
      "Kiran led the children to the doorstep. The grownups came just behind and waited on Whitepath."
    True "The group hasn't finished its practice walk yet."))

(defn minute-answer [world]
  (cond
    (in "wait-a-minute-at-the-porch" world.story)
      "At 23 Well Steps, so Kiran could practice saying the first turn before everyone left."
    (in "give-kiran-the-corner" world.story)
      "At the Haw Lane turn, so Kiran could choose a landmark and lead the second part."
    True "Kit and Kiran haven't spent the promised minute yet."))

(setv ExtraMinute
  (connected-story
    "The Extra Minute" kit-home.id
    "You're Kit Hart. Tomorrow the neighbors want a short walk that Ott can help lead. Today you're trying it out. You promised Kiran one extra minute to think of something to say on the route. When you said it, you thought a minute could go anywhere. The grownups keep using the word ready as if it was one thing."
    "Rehearse the route to 27 Whitepath and keep the minute you promised Kiran."
    {"arrive-together" #("the-whole-line-at-the-step" "You say the last street name and wait for Kiran's answer. It comes back at the same volume you said it. Nobody has to guess whether to go on.")
     "arrive-with-kiran-leading" #("kiran-calls-the-last-turn" "Kiran taps the step with their toe. “This is as far as the green sign gets you,” they tell Sena. “The last bit has a number.” You wait while they practice it again for Ott.")}
    #((Beat "say-you-will-wait" "promise-a-minute" kit-home.id
        "At your own gate you practice the promise. One extra minute, wherever it helps. If you say it loud enough for Kiran to hear the second half, they won't have to ask whether you mean before everyone goes or when you get there."
        "Kit practiced making room for a minute without deciding its place."
        :pattern "practice the promise at ?thing")
      (Beat "hear-what-ready-means" "ask-before-leaving" dev.id
        "At 23 Well Steps Dev wants to hear the street names in order. Usha says she's ready when she's seen everybody who's meant to be there. Meera says the first turn is easy as long as everybody knows who's going to say it. Kiran puts both hands on the porch rail. “I can say it once. I don't know if I can say it when all those people are waiting.”"
        "Dev asked for a known route, Usha counted the group and Meera asked for a named caller."
        :after #("say-you-will-wait") :pattern "ask ?thing what ready means")
      (Beat "make-a-game-of-the-minute" "count-before-a-turn" kiran.id
        "“One call and one answer,” you tell Kiran. You say Well Steps, and they say Haw Lane a little louder than they meant to. Meera says she'll count the minute as long as she can count it quietly. Kiran tries it again without looking at her to see whether it was right. This time you hear the whole street name."
        "Kit, Kiran and Meera made a call-and-answer game that could be used at either stop."
        :after #("hear-what-ready-means") :pattern "try the street game with ?thing")
      (Beat "wait-a-minute-at-the-porch" "spend-the-minute-before-leaving" porch
        "You ask everyone to stay by the rail for one minute. Meera counts to herself. Kiran calls Haw Lane as if they can already see it. You answer, then ask Usha to count people one more time. “That's ready,” says Usha. You agree to make the calls with Kiran right beside you."
        "Kit spent the minute on a full-group rehearsal at the Patel porch."
        :after #("make-a-game-of-the-minute") :group "minute-place"
        :reveal #(#(kiran.id yildiz-home.id) #(meera.id yildiz-home.id) #(usha.id yildiz-home.id) #(dev.id yildiz-home.id))
        :pattern "wait one minute by ?thing")
      (Beat "agree-to-go-as-one" "get-both-families-together" osman.id
        "At 25 Haw Lane you say the next turn and Kiran echoes it from beside the door. Osman has been ready since he could see out of his front window, but he waits to hear both voices. “If I stop to shut the gate, you count me again.” Sena holds it while he checks the latch himself."
        "Both households agreed to stay together and answer Kit at the turns."
        :after #("wait-a-minute-at-the-porch")
        :reveal #(#(kiran.id white-home.id) #(meera.id white-home.id) #(usha.id white-home.id)
                  #(dev.id white-home.id) #(osman.id white-home.id) #(sena.id white-home.id))
        :pattern "ask ?thing to join the whole line")
      (Beat "arrive-together" "finish-the-group-walk" step
        "You slow down at the high doorstep and call Whitepath before anybody tries to move round you. When Kiran answers, Usha names all six people she can see. Dev says you got the turns in the right order. Meera asks if they heard the bit in between, when no one had to call twice."
        "Everyone reached the Whitepath doorstep together with Kit calling the route."
        :after #("agree-to-go-as-one") :pattern "finish the group walk at ?thing")
      (Beat "keep-the-minute-for-the-turn" "bring-the-promise-along" meera.id
        "“I won't spend it before you need it,” you tell Kiran. Meera says she can count when you get to the corner. Usha and Dev follow you to 25 Haw Lane. Dev waits until you point to the turn and then looks where your finger is pointing."
        "Kit saved the minute for Haw Lane and the Patels walked to the Yildiz doorstep."
        :after #("make-a-game-of-the-minute") :group "minute-place"
        :reveal #(#(meera.id haw.id) #(kiran.id haw.id) #(usha.id yildiz-home.id) #(dev.id yildiz-home.id))
        :pattern "save the minute and walk with ?thing")
      (Beat "agree-to-try-a-small-group" "let-the-adults-follow" sena.id
        "Sena asks her dad where he would stand if the children gave the directions. “The back,” Osman says, “where I can hear whether anyone's gone quiet.” They agree to give Kiran and Kit one corner to themselves with Sena and Meera nearby. The grownups can follow without calling out first."
        "Osman and Sena agreed that Kiran could practice as the caller for the smaller group."
        :after #("keep-the-minute-for-the-turn")
        :reveal #(#(sena.id haw.id)) :pattern "make two groups with ?thing")
      (Beat "give-kiran-the-corner" "let-kiran-choose-a-landmark" turn
        (+ "Meera counts quietly. Kiran turns their head until they find the "
           (white.attribute "sign" period) " sign just beyond Haw Lane. “Tell them to look for that first,” they say. "
           "When it comes time to move, you let them say it. Sena follows with Meera, leaving room for Osman and the others behind.")
        "Kiran spent the promised minute finding a landmark and led the children to Whitepath."
        :after #("agree-to-try-a-small-group")
        :reveal #(#(kiran.id white-home.id) #(meera.id white-home.id) #(sena.id white-home.id)
                  #(osman.id white.id) #(usha.id white.id) #(dev.id white.id))
        :pattern "give kiran a minute at ?thing")
      (Beat "arrive-with-kiran-leading" "listen-to-kirans-last-call" step
        "You count the paving stones up to 27 without saying their number out loud. Kiran says it first. Meera and Sena step aside and let them ask if you got there all right. Below you on Whitepath, Osman lifts a hand to show that he heard."
        "Kiran completed the last call and the grownups waited at the pavement."
        :after #("give-kiran-the-corner") :pattern "hear the last directions at ?thing"))
    :rooms [kit-home.id gorse.id steps.id patel-home.id haw.id yildiz-home.id white.id white-home.id]
    :cast {kiran.id patel-home.id meera.id patel-home.id usha.id patel-home.id dev.id patel-home.id
           osman.id yildiz-home.id sena.id yildiz-home.id}
    :props {porch patel-home.id turn haw.id step white-home.id}
    :local {porch (Entity "feature" "the Patel porch rail" #("rail") "The group can stop here without holding anyone up.")
            turn (Entity "feature" "the Haw Lane turn" #("turn") "You can see the sign for Whitepath beyond the bend.")
            step (Entity "feature" "the high Whitepath step" #("step") "The step outside number 27 is higher than the others on the practice route.")}
    :aliases {kiran.id #("kiran") meera.id #("meera") dev.id #("dev") sena.id #("sena") osman.id #("osman")}
    :details {patel-home.id "You are on the covered doorstep at 23 Well Steps."
              yildiz-home.id "You are at the doorstep of 25 Haw Lane."
              white-home.id "The high step outside number 27 gives you a view of Whitepath."}
    :answers {"where did we spend the extra minute" minute-answer
              "how did we finish the walk" meeting-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ExtraMinute
    {"arrive-together" [["Where did we spend the extra minute?" "At 23 Well Steps"]
                        ["How did we finish the walk?" "Everyone arrived together"]]
     "arrive-with-kiran-leading" [["Where did we spend the extra minute?" "At the Haw Lane turn"]
                                  ["How did we finish the walk?" "Kiran led the children"]]}))
