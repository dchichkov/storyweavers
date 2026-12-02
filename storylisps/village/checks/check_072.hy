"Two Doors on the Round. Jem and Ned agree how to begin their grocery round."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      jem-mat (village.fact "eastgate-29-east-avenue-doormat")
      ruler (village.fact "jem-nash-pocket-ruler")
      jem-keys (village.fact "jem-nash-key-ring")
      bag (village.fact "jem-nash-cloth-bag")
      gloves (village.fact "jem-nash-gloves")
      ned-mat (village.fact "eastgate-31-market-walk-doormat")
      case (village.fact "ned-lloyd-needle-case")
      ned-keys (village.fact "ned-lloyd-key-ring")
      pencil (village.fact "ned-lloyd-pencil")
      notebook (village.fact "ned-lloyd-notebook")
      jem (village.one ruler.id "owner")
      ned (village.one case.id "owner")
      shop-home (village.one jem.id "home")
      ned-home (village.one ned.id "home")
      avenue (village.one shop-home.id "street")
      walk (village.one ned-home.id "street")
      period "autumn-dusk"
      mat-hue (jem-mat.attribute "hue" period)
      first-address (get shop-home.fields "address")
      second-address (get ned-home.fields "address")
      jem-hook "jem-front-hook"
      ned-hook "ned-front-hook"
      shelf "ned-front-shelf"
      desk "ned-writing-desk"
      strip "door-loop-pattern"
      loop-piece "two-door-bag-loop"
      plan "round-card")

(assert (in ned.id (jem.targets "neighbor")))
(assert (= (get jem.fields "role") "grocer"))
(assert (in walk.id (avenue.targets "joins")))
(assert (= (jem-mat.attribute "hue" period) (ned-mat.attribute "hue" period)))
(for [[item owner building slot] [[jem-mat shop-home shop-home "floor"] [ruler jem shop-home "hook"]
                                  [jem-keys jem shop-home "hook"] [bag jem shop-home "hook"]
                                  [gloves jem shop-home "hook"] [ned-mat ned-home ned-home "floor"]
                                  [case ned ned-home "shelf"] [ned-keys ned ned-home "hook"]
                                  [pencil ned ned-home "desk"] [notebook ned ned-home "desk"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot))))
(for [mat [jem-mat ned-mat]]
  (assert (not (mat.allowed? "shift" jem.id)))
  (assert (not (mat.allowed? "shift" ned.id))))
(for [item [case ned-keys pencil notebook]]
  (assert (item.allowed? "shift" ned.id))
  (assert (not (item.allowed? "take" jem.id))))

(defn round-answer [world]
  (setv where (.get world.positions plan))
  (cond
    (= where notebook.id) f"Start at {second-address}. Ned will put the cloth bag by his door when the list is ready."
    (= where jem-hook) f"Start at {first-address} with the bag. Call at {second-address} on the way back."
    True "Jem and Ned still have two possible places to start."))

(defn mats-answer [world]
  (if (in "compare-neds-door" world.story)
    f"Both mats are {mat-hue}. The numbers say {first-address} and {second-address}."
    "You've only checked the mat on East Avenue so far."))

(setv TwoDoorsOnTheRound
  (connected-story
    "Two Doors on the Round" shop-home.id
    "You're Jem Nash. On your way to open the shop you sometimes call for Ned's list. Coming back, you leave whatever he asked for. Yesterday he put his head out twice thinking you'd gone past. You told him the cloth bag could have a regular home and the two of you could agree on one time to knock. He said he'd sew a loop, if you could tell him where it ought to hang."
    "Fit the cloth bag to both doors and agree when Ned should expect the next knock."
    {"leave-the-bag" #("first-knock-on-market-walk" "Ned tries to get the bag back on the peg the way it'll go in the morning. He gets it on at the second try. “Leave me to do that part,” he says, looking up as you reach for it.")
     "bring-the-bag-home" #("last-knock-on-market-walk" "You can see the top of the card when you pick up the bag. You leave it like that. There's a place on tomorrow's round where you know you'll stop.")}
    #((Beat "pack-for-ned" "pack-the-cloth-bag" bag.id
        (+ "You take your " (gloves.attribute "base" period) " gloves and the pocket ruler from their hook. "
           "The ruler goes in your coat pocket with the key ring. You turn the cloth bag right side out at the door. "
           "There's a crease the size of a bread loaf across the bottom.")
        "Jem packed their own ruler, bag, keys and gloves for the visit."
        :reveal #(#(ruler.id "pack") #(jem-keys.id "pack") #(gloves.id "pack") #(bag.id "pack"))
        :pattern "pack ?thing for the visit")
      (Beat "compare-jems-door" "measure-the-first-hook" jem-mat.id
        (+ "You set the bag behind the " (jem-mat.attribute "hue" period) " mat and measure how far the peg sticks out from the frame. "
           "It'll take a loop the width of two fingers. You fold a strip of paper at that width and put it in your pocket next to the ruler.")
        "Jem measured the East Avenue peg and kept a folded width pattern."
        :after #("pack-for-ned") :carry #(ruler.id bag.id)
        :reveal #(#(strip "pack")) :pattern "measure the door peg beside ?thing")
      (Beat "compare-neds-door" "measure-the-second-hook" ned-mat.id
        (+ "Ned opens number 31 after a soft turn of his keys. They go back on their hook. “Same mat as yours,” he says as you wipe your shoes; "
           "the two are the same " (ned-mat.attribute "hue" period) " even in this light. "
           "He tries the fold in your paper on his peg. It's a narrow fit. You open the fold a little and Ned checks again, this time with his sleeve over one thumb.")
        "Jem measured the Market Walk peg and widened the pattern to fit both doors."
        :after #("compare-jems-door") :carry #(strip) :reveal #(#(ned-keys.id ned-hook))
        :pattern "check the second door peg beside ?thing")
      (Beat "stitch-the-loop" "fit-the-bag-loop" ned.id
        (+ "Ned takes the needle out of its " (case.attribute "base" period) " case and pulls the chair beside the lamp. "
           "You hold the bag at the edge of the table while he sews the loop to its corner. “Don't move it when I look up,” he says. "
           "“That only means I'm counting.” He puts the needle away and hands you back the bag by its new loop.")
        "Ned sewed a loop to fit both doors and returned his needle case to the shelf."
        :after #("compare-neds-door") :carry #(bag.id strip)
        :reveal #(#(strip desk) #(case.id shelf) #(loop-piece bag.id)) :pattern "ask ?thing to fit the loop")
      (Beat "compare-the-times" "put-two-times-on-paper" ned.id
        (+ "Ned takes his " (pencil.attribute "hue" period) " pencil off the desk and opens his "
           (notebook.attribute "hue" period) " notebook. First knock means he puts his list in before breakfast. Last knock means he leaves the whole morning clear, and you come to the door on the way back. "
           "“Write the address too,” he says. “Blue mat sends you to two houses.” You copy both ideas onto a card and give him the pencil back.")
        "Jem and Ned wrote down the two options and used street addresses to tell the blue mats apart."
        :after #("stitch-the-loop") :reveal #(#(plan "pack") #(pencil.id desk))
        :pattern "write both times with ?thing")
      (Beat "leave-the-bag" "make-market-walk-first" ned.id
        "“I'd like to be first, if you're sure you'd stop,” Ned says. You put the loop over his peg and show him how far it opens. When the list is in, he can put the bag beside his mat for you. You underline 31 Market Walk on the card and tuck it in the notebook at the page for tomorrow."
        "The shared cloth bag stayed on Ned's peg, with a first-call plan in his notebook."
        :after #("compare-the-times") :carry #(bag.id plan) :group "round-time"
        :reveal #(#(bag.id ned-hook) #(plan notebook.id)) :pattern "leave the bag for the first knock with ?thing")
      (Beat "make-the-late-call" "plan-the-return-knock" ned.id
        "You offer to make one knock after you close up instead. Ned looks back at the two times on his notebook page. “Then I'll have something to tell you when you come,” he says. He writes a small cross by the later time and leaves his paper list to finish in the morning. You take the bag with you."
        "Ned planned to keep his list beside his notebook until Jem's call on the way back."
        :after #("compare-the-times") :carry #(bag.id plan) :group "round-time"
        :pattern "arrange the knock after closing with ?thing")
      (Beat "bring-the-bag-home" "hang-it-by-your-key-ring" shop-home.id
        "You unlock your door and drop the keys back on their hook. The new loop slides onto the East Avenue peg on the first try. You tuck the card behind it with 31 Market Walk on the side facing the room. When you put the ruler away the cloth still lies flat against the door."
        "Jem brought the bag home and hung it with a reminder to knock on the return leg."
        :after #("make-the-late-call") :carry #(bag.id plan jem-keys.id)
        :reveal #(#(bag.id jem-hook) #(plan jem-hook) #(jem-keys.id jem-hook) #(ruler.id jem-hook))
        :pattern "hang the bag at ?thing"))
    :rooms [shop-home.id avenue.id walk.id ned-home.id]
    :cast {ned.id ned-home.id}
    :props {jem-mat.id None ruler.id jem-hook jem-keys.id jem-hook bag.id jem-hook gloves.id jem-hook
            ned-mat.id None case.id shelf ned-keys.id ned-hook pencil.id desk notebook.id desk
            jem-hook shop-home.id ned-hook ned-home.id shelf ned-home.id desk ned-home.id
            strip None plan None loop-piece None}
    :local {jem-hook (Entity "feature" "the East Avenue peg" #("first peg") "A short peg on the inside of Jem's door.")
            ned-hook (Entity "feature" "the Market Walk peg" #("second peg") "There is room here for Ned's keys and the cloth bag.")
            shelf (Entity "feature" "Ned's needle shelf" #("shelf") "A short shelf by the lamp.")
            desk (Entity "feature" "Ned's desk" #("desk") "An open place to set out a thread and a notebook.")
            strip (Entity "item" "the paper loop pattern" #("pattern") "It has a second fold so the loop can go on either peg.")
            loop-piece (Entity "feature" "the sewn loop" #("loop") "A strip of cloth wide enough for either peg.")
            plan (Entity "item" "the round card" #("card") "Two addresses and an agreement about when to knock.")}
    :aliases {ned.id #("ned") jem-mat.id #("east avenue mat") ned-mat.id #("market walk mat")
              bag.id #("cloth bag")}
    :details {shop-home.id "At home on East Avenue, the peg is just inside the door."
              ned-home.id "Ned is at his door on Market Walk. His notebook is open beside the lamp."}
    :fixtures [jem-mat.id ruler.id jem-keys.id bag.id gloves.id ned-mat.id case.id ned-keys.id pencil.id notebook.id strip plan]
    :open-holders {jem-hook "on" ned-hook "on" shelf "on" desk "on" notebook.id "in" bag.id "on"}
    :answers {"when do we knock at ned's" round-answer
              "can i tell the two doors apart by the mats" mats-answer
              "where is the cloth bag" (fn [world] (at-item world bag.id))
              "where is the round card" (fn [world] (at-item world plan))
              "where is ned's needle case" (fn [world] (at-item world case.id))
              "where is the sewn loop" (fn [world] (at-item world loop-piece))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TwoDoorsOnTheRound
    {"leave-the-bag" [["When do we knock at Ned's?" "Start at 31 Market Walk"]
                      ["Can I tell the two doors apart by the mats?" "Both mats are blue"]
                      ["Where is the cloth bag?" "on the Market Walk peg"]
                      ["Where is the round card?" "in Ned's notebook"]
                      ["Where is Ned's needle case?" "on Ned's needle shelf"]
                      ["Where is the sewn loop?" "on Jem's cloth bag"]]
     "bring-the-bag-home" [["When do we knock at Ned's?" "Start at 29 East Avenue"]
                            ["Can I tell the two doors apart by the mats?" "Both mats are blue"]
                            ["Where is the cloth bag?" "on the East Avenue peg"]
                            ["Where is the round card?" "on the East Avenue peg"]
                            ["Where is Ned's needle case?" "on Ned's needle shelf"]
                            ["Where is the sewn loop?" "on Jem's cloth bag"]]}))
