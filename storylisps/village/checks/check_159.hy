"The Last Turn to Primrose. Gita uses a walk or a dry corner to decide when to pack a cloth."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      needles (village.fact "gita-sen-needle-case")
      gloves (village.fact "gita-sen-gloves")
      bag (village.fact "gita-sen-cloth-bag")
      satchel (village.fact "gita-sen-satchel")
      primrose (village.fact "primrose-road")
      meadow (village.fact "low-meadow")
      violet (village.fact "violet-row")
      rose (village.fact "rose-bend")
      noel-home (village.fact "primrose-21-primrose-road")
      sacha (village.fact "sacha-noel")
      gita (village.one needles.id "owner")
      origin (village.one gita.id "home")
      mirror (village.one origin.id "street")
      lane (village.fact "northmere-lane")
      basin (village.fact "basin-edge")
      shelf "noel-dry-cloth-shelf"
      line "noel-courtyard-airing-line"
      porch "primrose-porch-table"
      rest "rose-bend-dry-wall"
      original "noel-original-apron"
      spare "noel-dry-spare-apron"
      reminder "rose-pause-note"
      flag "aired-cloth-check-tag"
      checks "gita-loop-tally")

(assert (= (get gita.fields "age") 70))
(assert (= (sacha.one "home") noel-home.id))
(assert (= (noel-home.one "street") primrose.id))
(assert (= basin.district "northmere"))
(assert (= primrose.district meadow.district violet.district rose.district "primrose"))
(for [[left right] [[mirror lane] [lane basin] [basin primrose] [primrose meadow]
                   [meadow violet] [violet rose] [rose primrose]]]
  (assert (in right.id (left.targets "joins")))
  (assert (in left.id (right.targets "joins"))))
(for [[item slot use] [[needles "shelf" "store"] [gloves "hook" "warm"]
                       [bag "hook" "shop"] [satchel "hook" "carry"]]]
  (assert (= (item.one "owner") gita.id))
  (assert (= (village.initial-placement item.id) #(origin.id slot)))
  (assert (= (get item.fields "use") use)))

(defn apron-answer [world]
  (cond
    (and (= (.get world.positions original) bag.id)
         (= (.get world.positions reminder) porch)
         (= (.get world.positions checks) satchel.id))
      "Gita and Sacha completed the loop, paused at Rose Bend and checked the dry hem. Gita packed the original apron."
    (and (= (.get world.positions spare) bag.id)
         (= (.get world.positions original) line)
         (= (.get world.positions flag) original))
      "Gita took the dry spare. The first apron stays open on the line with a tag asking Sacha to check inside the hem."
    True "The original apron is still airing and Gita hasn't decided what to take."))

(defn border-answer [world]
  (if (in "feel-the-first-hem" world.story)
    "Basin Edge in Northmere joins Primrose Road. Low Meadow and Violet Row take you round to Rose Bend, which joins Primrose Road again."
    "Gita hasn't gone through the Primrose turn yet."))

(setv LastTurnToPrimrose
  (connected-story
    "The Last Turn to Primrose" origin.id
    "You're Gita Sen. You left the apron you mended at Sacha's last night. They've washed it and told you to bring it home once the hem dries. It's the better one for your cooking this evening. There is a dry spare if you have to be quick."
    "Cross into Primrose and decide how to tell when the mended apron is ready to carry."
    {"carry-the-air-dried-apron" #("the-pause-at-rose-bend" "You can fold the apron without making that dark line on the hem. Sacha puts a finger on your note where the walk came to a stop. “We nearly walked straight past the dry bit.”")
     "carry-the-dry-spare" #("check-the-hem-first" "Sacha changes which side of the tag faces you. You can read CHECK INSIDE from the step. The spare has a short hem of its own. You try it through the bag, just to know how a dry corner feels.")}
    #((Beat "pack-for-the-apron" "bring-the-two-bags" satchel.id
        "You put your needle back in its case and take the closed case in your satchel in case Sacha finds a loose end. The cloth shopping bag stays empty for the apron. You put on your gloves, then tuck a small strip of paper into the satchel for noting where you stop."
        "Gita packed her needle case and a timing slip in the satchel, leaving the shopping bag free for the apron."
        :reveal #(#(needles.id satchel.id) #(satchel.id "pack") #(bag.id "pack")
                   #(gloves.id "pack") #(checks satchel.id))
        :pattern "get the apron kit into ?thing")
      (Beat "cross-into-primrose" "check-the-primrose-junction" basin.id
        "Basin Edge drops away on one side. You stop at the sign that points to Primrose Road. From the Northmere side you can see the first Primrose door, but you take the turn before you call out. There's no point asking somebody in the wrong district how their washing is getting on."
        "Gita reached the actual Basin Edge junction before going onto Primrose Road."
        :after #("pack-for-the-apron") :carry #(satchel.id)
        :pattern "check the border at ?thing")
      (Beat "feel-the-first-hem" "ask-what-ready-feels-like" sacha.id
        "At number 21 Sacha shows you the apron on the line. They pinch the hem where the old seam had opened. The outside feels dry and the inside is still cool and damp. The spare lies dry on the shelf. “You can wait one loop if you want yours. I can show you the last turn, and we'll check it on the way in.”"
        "Sacha showed Gita why the hem itself has to be checked and offered a dry spare."
        :after #("cross-into-primrose") :carry #(bag.id)
        :reveal #(#(original line) #(sacha.id meadow.id))
        :pattern "ask ?thing how to check the apron")
      (Beat "try-the-low-meadow-pace" "ask-when-the-walk-starts" sacha.id
        "Along Low Meadow you and Sacha find that you walk at different speeds when you don't have to look at a hem. You stop by the rise and mark the first corner on your slip. “If we mean the time it takes to go round, count the stopping too,” you say. They wait until your gloves are back on properly before starting again."
        "Gita and Sacha marked the first leg and noticed that a walking estimate depends on pace and stops."
        :after #("feel-the-first-hem")
        :reveal #(#(sacha.id violet.id))
        :pattern "compare the walking pace with ?thing")
      (Beat "decide-on-a-repeatable-check" "ask-what-comes-before-rose" sacha.id
        "At Violet Row, Sacha points round the corner. “That's Rose Bend. The wall there is dry enough to stop at. We can make the stop part of the loop, or head straight back and see which apron will do now.” You take the strip out for one more mark. “Either way I want to feel the inside before I fold it.”"
        "Sacha and Gita identified a measured pause or a direct return with a physical readiness check."
        :after #("try-the-low-meadow-pace")
        :pattern "ask ?thing when to make the next check")
      (Beat "take-the-pause" "finish-the-loop-with-a-stop" sacha.id
        "“Let's finish the loop and stop where we can both sit.” Sacha goes ahead to the dry wall at Rose Bend. You meet them there and sit for a little while. You put a short mark by the last turn on your slip. Even with no one else walking beside you, you could remember where to stop next time."
        "Gita added a deliberate pause at Rose Bend to the loop before returning to the original apron."
        :after #("decide-on-a-repeatable-check") :group "airing-choice"
        :reveal #(#(reminder "pack") #(sacha.id rose.id))
        :pattern "stop to finish the loop with ?thing")
      (Beat "finish-the-airing-walk" "note-the-lasting-pause" sacha.id
        "You read the mark once before you leave the wall. Then you go back the last stretch with Sacha. They wait at number 21 for you to feel the apron again. The hem has had the walk and the pause to air."
        "Gita carried the logged pause back along the Rose Bend connection to Primrose Road."
        :after #("take-the-pause") :carry #(reminder)
        :reveal #(#(sacha.id noel-home.id))
        :pattern "walk the last turn beside ?thing")
      (Beat "carry-the-air-dried-apron" "check-and-pack-the-original" sacha.id
        "At the line the inside of the hem feels dry this time. Sacha lets you fold the mended apron into your bag. You set the pause note on their porch table so they can try the same walk before checking the next load. Your own timing strip stays in your satchel."
        "Gita verified the hem after waiting and packed the original apron."
        :after #("finish-the-airing-walk") :carry #(reminder bag.id)
        :reveal #(#(original bag.id) #(reminder porch))
        :pattern "pack the dry mended apron with ?thing")
      (Beat "go-straight-back" "skip-the-long-stop" sacha.id
        "“Let's go straight back. I'd use the spare today if the hem still feels wet.” You keep the paper for your own notes and follow Sacha round Rose Bend without sitting at the wall. They tell you where the turn drops back onto Primrose Road, then go on to get the spare ready."
        "Gita chose a direct return and an actual hem test over waiting a set time."
        :after #("decide-on-a-repeatable-check") :group "airing-choice"
        :reveal #(#(sacha.id rose.id))
        :pattern "leave the long pause out with ?thing")
      (Beat "mark-a-hem-check" "ask-for-a-readiness-tag" sacha.id
        "At the last turn you tell Sacha which part of the hem held the damp. They say they'll hang a check tag there until the inside feels dry. You ask for two words big enough to read from the step. They promise to get it ready at number 21."
        "Gita and Sacha arranged a visible cue to check inside the hem again later."
        :after #("go-straight-back")
        :reveal #(#(sacha.id noel-home.id) #(flag porch))
        :pattern "ask ?thing for a hem tag")
      (Beat "carry-the-dry-spare" "check-the-hem-and-use-the-spare" sacha.id
        "Sacha holds the first apron open. You pinch the hem again and feel the damp inside. They hang the check tag on that corner. You take the dry spare from the shelf and fold it into your bag now. Sacha leaves the mended apron open until it is ready."
        "Gita checked the still-damp original and took the dry spare while Sacha marked the apron to air longer."
        :after #("mark-a-hem-check") :carry #(bag.id)
        :reveal #(#(flag original) #(spare bag.id))
        :pattern "pack the spare apron with ?thing"))
    :rooms [origin.id mirror.id lane.id basin.id primrose.id noel-home.id meadow.id violet.id rose.id]
    :cast {sacha.id noel-home.id}
    :props {needles.id None gloves.id None bag.id None satchel.id None shelf noel-home.id line noel-home.id
            porch noel-home.id rest rose.id original line spare shelf reminder None flag None checks None}
    :local {shelf (Entity "feature" "the dry apron shelf" #("shelf") "Sacha keeps a dry spare here.")
            line (Entity "feature" "the airing line" #("line") "A damp hem can hang open here.")
            porch (Entity "feature" "the porch table" #("table") "A small note will stay out of the weather.")
            rest (Entity "feature" "the dry Rose Bend wall" #("wall") "There is room for Gita and Sacha to pause.")
            original (Entity "item" "the mended apron" #("apron") "The doubled hem is the thickest part.")
            spare (Entity "item" "the spare apron" #("spare") "Its shorter hem is already dry.")
            reminder (Entity "item" "the Rose Bend pause note" #("pause") "Make the stop before you come back to test the hem.")
            flag (Entity "item" "the hem check tag" #("tag") "CHECK INSIDE, in letters you can read from the step.")
            checks (Entity "item" "Gita's walking slip" #("slip") "A mark for starting and a mark for stopping.")}
    :open-holders {shelf "on" line "on" porch "on" rest "on" original "on" bag.id "in" satchel.id "in"}
    :fixtures [needles.id gloves.id bag.id satchel.id original spare reminder flag checks]
    :details {basin.id "Basin Edge meets Primrose Road at the Northmere border."
              primrose.id "Primrose Road has a turn on either side toward the loop."
              noel-home.id "Sacha has invited you in at 21 Primrose Road to check the apron."
              rose.id "Rose Bend leads back to Primrose Road."}
    :answers {"what happened to the aprons" apron-answer
              "how does the loop get back to primrose" border-answer
              "where is the needle case" (fn [world] (at-item world needles.id))
              "where is the mended apron" (fn [world] (at-item world original))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LastTurnToPrimrose
    {"carry-the-air-dried-apron" [["What happened to the aprons?" "paused at Rose Bend and checked the dry hem"]
                                  ["How does the loop get back to Primrose?" "Basin Edge in Northmere joins Primrose Road"]
                                  ["Where is the needle case?" "in Gita's satchel"]
                                  ["Where is the mended apron?" "in Gita's cloth bag"]]
     "carry-the-dry-spare" [["What happened to the aprons?" "The first apron stays open on the line"]
                            ["How does the loop get back to Primrose?" "Rose Bend, which joins Primrose Road again"]
                            ["Where is the needle case?" "in Gita's satchel"]
                            ["Where is the mended apron?" "on the airing line"]]}))
