"The Second Launch. Kiran decides how to show their boat going backward."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ruler (village.fact "dev-patel-pocket-ruler")
      bag (village.fact "dev-patel-cloth-bag")
      keys (village.fact "dev-patel-key-ring")
      hat (village.fact "dev-patel-rain-hat")
      chalk (village.fact "meera-patel-chalk-box")
      meera-book (village.fact "meera-patel-notebook")
      pencil (village.fact "meera-patel-pencil")
      gloves (village.fact "meera-patel-gloves")
      boat (village.fact "kiran-patel-toy-boat")
      kiran-book (village.fact "kiran-patel-notebook")
      dev (village.one ruler.id "owner")
      meera (village.one chalk.id "owner")
      kiran (village.one boat.id "owner")
      home (village.one kiran.id "home")
      period "autumn-afternoon"
      hook "patel-back-hook"
      shelf "patel-project-shelf"
      desk "patel-notebook-desk"
      tray "shallow-water-tray"
      towel "boat-drying-towel"
      dry-edge "table-dry-edge"
      old-line "the-unexplained-first-run"
      markings "patel-paired-chalk-marks"
      quiet-one "first-controlled-entry"
      quiet-two "second-controlled-entry"
      paddle "patel-water-paddle"
      arrows "patel-two-ripple-arrows"
      demo-entry "patel-demo-entry")

(assert (in dev.id (kiran.targets "parent")))
(assert (in meera.id (kiran.targets "sibling")))
(assert (= (get dev.fields "role") "engineer"))
(for [[item owner slot] [[ruler dev "hook"] [bag dev "hook"] [keys dev "hook"] [hat dev "hook"]
                         [chalk meera "shelf"] [meera-book meera "desk"] [pencil meera "desk"]
                         [gloves meera "hook"] [boat kiran "shelf"] [kiran-book kiran "desk"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (item.allowed? "shift" owner.id))
  (when (!= owner.id kiran.id)
    (assert (not (item.allowed? "take" kiran.id)))))

(defn record-answer [world]
  (cond
    (and (= (.get world.positions old-line) kiran-book.id)
         (= (.get world.positions quiet-one) kiran-book.id)
         (= (.get world.positions quiet-two) kiran-book.id))
      "Your first launch is still written down. Neither of the two still-water repeats crossed a chalk line."
    (and (= (.get world.positions old-line) kiran-book.id)
         (= (.get world.positions demo-entry) kiran-book.id)
         (= (.get world.positions arrows) tray))
      "Your first launch is still written down. The ripple demonstration shows how to make the boat move both ways."
    (= (.get world.positions old-line) kiran-book.id)
      "The first launch is in your book. You saw the stern cross both lines."
    True "You haven't recorded the first launch yet."))

(defn evidence-answer [world]
  (cond
    (in "enter-the-second-repeat" world.story)
      "You saw no line crossed in still water. The first movement might have been a touch or unsettled water."
    (in "show-both-ripple-directions" world.story)
      "A ripple can move the boat. The demonstration leaves the cause of your first launch open."
    True "Dev thinks the water was still moving. Meera thinks a finger brushed the stern."))

(setv SecondLaunch
  (connected-story
    "The Second Launch" home.id
    "You're Kiran Patel. Before lunch you put your boat in the tray, let it go, and watched it travel backward past two marks. Meera saw your finger go right by the back end. Dad says the water was still moving when he set the tray down. Neither of them seems to think the thing you saw is the important part. You've left a page in your notebook for what the boat did."
    "Write down the surprise and choose what a second launch should show."
    {"enter-the-second-repeat" #("the-first-run-stays-in-the-book" "Meera reads the page aloud, including the first line. At the word backward she looks up, and you both look at the tray even though it's empty.")
     "show-both-ripple-directions" #("a-demonstration-with-two-arrows" "Dad asks which end to try first. You turn the arrow around and let him find out by looking at the water. You can leave the first line of your notebook the way it is.")}
    #((Beat "get-the-tray-ready" "ask-dad-for-the-back-step" dev.id
        (+ "Dad takes the keys and pulls his " (hat.attribute "hue" period) " cap down. He opens the back door, carries out the folded cloth in his "
           (bag.attribute "hue" period) " shopping bag, and sets it by the tray. You take the tray onto the table yourself. "
           "Dad puts the keys back while the small waves go on knocking at the ends.")
        "Dev unlocked the back step and Kiran set the tray out."
        :reveal #(#(hat.id dev.id) #(bag.id dry-edge) #(towel dry-edge) #(keys.id hook))
        :pattern "ask ?thing to open the back door for the tray")
      (Beat "ask-for-the-marks" "borrow-a-pencil-for-the-first-run" meera.id
        (+ "Meera slides her " (gloves.attribute "hue" period) " gloves off and opens the chalk box. She finds two pale old marks on the tray's dry rim and goes over them. "
           "Using her own notebook, she sketches where your hand was. “I saw it through the handle,” she says. “I didn't see whether you touched.” She gives you her pencil.")
        "Meera restored the old chalk marks, drew what she saw and lent Kiran the pencil."
        :after #("get-the-tray-ready") :reveal #(#(markings tray) #(gloves.id hook) #(pencil.id "pack"))
        :pattern "ask ?thing to show the old marks")
      (Beat "hear-dads-version" "check-the-starting-gap" dev.id
        (+ "Dad takes his " (ruler.attribute "base" period) " pocket ruler and lays it along the outside of the tray. “I moved this after you put your boat there. "
           "It was enough to make the water go along the side.” He points out where the bow can start clear of the rim. He lets you keep the ruler as long as it stays out of the water.")
        "Dev explained his moving-water theory and loaned Kiran the ruler for a constant start."
        :after #("ask-for-the-marks") :reveal #(#(ruler.id "pack"))
        :pattern "ask ?thing how to check the starting gap")
      (Beat "write-what-you-saw" "record-the-original-run" kiran-book.id
        "You bring the boat from the shelf and open your notebook. You start to write Meera's name, then move it down. First you write that the stern went past both lines. Under it you put the two things Meera and Dad think might have happened. “Leave the first line where it is,” Meera says over your shoulder."
        "Kiran recorded the observed first launch separately from the competing explanations."
        :after #("hear-dads-version") :carry #(pencil.id)
        :reveal #(#(boat.id "pack") #(old-line kiran-book.id))
        :pattern "record what the stern did in ?thing")
      (Beat "choose-a-still-water-repeat" "quiet-the-tray" tray
        "You ask Dad to stop leaning on the table and use the ruler outside the tray to find your starting mark again. Meera waits until the reflection looks still. You lower the boat with both hands and lift straight up. This time it turns a little without crossing the closest mark. Meera says the last bit twice so you can get it down."
        "The first still-water repeat kept the boat inside the chalk marks."
        :after #("write-what-you-saw") :group "kind-of-launch" :carry #(boat.id ruler.id pencil.id)
        :reveal #(#(boat.id tray) #(quiet-one kiran-book.id))
        :pattern "repeat the launch in still water in ?thing")
      (Beat "enter-the-second-repeat" "try-the-same-start-again" tray
        "You wait for the surface to go still a second time. Meera checks the chalk lines while Dad watches your hands. The boat stays inside again. You put the two results beside each other in your book, with room for another day underneath. Dad takes his ruler back and you rest the boat on the dry cloth."
        "Two still-water repeats stayed inside the marks. Kiran left the original observation open."
        :after #("choose-a-still-water-repeat") :carry #(ruler.id pencil.id)
        :reveal #(#(quiet-two kiran-book.id) #(boat.id towel) #(ruler.id hook) #(pencil.id desk))
        :pattern "record a second still launch at ?thing")
      (Beat "choose-the-ripple-demo" "make-a-wave-on-purpose" meera.id
        "“I want to be able to show you what you missed,” you tell Meera. She puts the boat at the same mark while you leave your hands on the table. Dad finds a flat bit of wood to move water from one end. Meera draws an arrow outside the tray so she can remember which end he dipped into."
        "Kiran set up a deliberate ripple that could show motion without touching the boat."
        :after #("write-what-you-saw") :group "kind-of-launch" :carry #(boat.id)
        :reveal #(#(boat.id tray) #(paddle tray) #(arrows tray))
        :pattern "ask ?thing to set up a ripple demonstration")
      (Beat "show-both-ripple-directions" "show-the-boat-moving-both-ways" tray
        "You dip the wood at the front, then wait and make the next ripple from the other end. The boat goes back once and forward once. Meera puts a second arrow beside the first. In your book you write how to show it again. You leave the paddle by the tray and give back the things you borrowed."
        "Kiran recorded a demonstration of both directions, separate from the unexplained run."
        :after #("choose-the-ripple-demo") :carry #(pencil.id ruler.id)
        :reveal #(#(demo-entry kiran-book.id) #(ruler.id hook) #(pencil.id desk))
        :pattern "show the two ripple directions in ?thing"))
    :rooms [home.id]
    :cast {dev.id home.id meera.id home.id}
    :props {ruler.id hook bag.id hook keys.id hook hat.id hook chalk.id shelf meera-book.id desk
            pencil.id desk gloves.id hook boat.id shelf kiran-book.id desk hook home.id shelf home.id
            desk home.id tray home.id dry-edge home.id towel None old-line None markings None quiet-one None
            quiet-two None paddle None arrows None demo-entry None}
    :local {hook (Entity "feature" "the back hook" #("hook") "The outdoor things hang by the back door.")
            shelf (Entity "feature" "the project shelf" #("shelf") "There's a clear spot for the boat and Meera's chalk.")
            desk (Entity "feature" "the family desk" #("desk") "You and Meera can each leave a notebook open.")
            tray (Entity "feature" "the shallow tray" #("tray") "Two old marks are visible on the rim.")
            dry-edge (Entity "feature" "the dry edge of the table" #() "A place beside the tray where a bag can sit.")
            towel (Entity "feature" "the dry cloth" #("cloth") "The boat can drain here without wetting the books.")
            old-line (Entity "item" "the first observation" #() "The stern passed two marks.")
            markings (Entity "feature" "the two chalk marks" #("marks") "They show how far the stern went before.")
            quiet-one (Entity "item" "still-water result one" #() "No chalk line crossed.")
            quiet-two (Entity "item" "still-water result two" #() "No chalk line crossed.")
            paddle (Entity "feature" "the flat wooden paddle" #("paddle") "A small piece of scrap can move the water from either end.")
            arrows (Entity "feature" "the two ripple arrows" #("arrows") "The two directions are marked outside the water.")
            demo-entry (Entity "item" "the ripple directions" #() "Dip from either end, waiting for the water to settle between turns.")}
    :fixtures [ruler.id bag.id keys.id hat.id chalk.id meera-book.id pencil.id gloves.id boat.id kiran-book.id
               old-line quiet-one quiet-two demo-entry]
    :open-holders {hook "on" shelf "on" desk "on" tray "in" dry-edge "on" towel "on" kiran-book.id "in"}
    :answers {"what did we record" record-answer
              "why did the boat go backward" evidence-answer
              "where is the pocket ruler" (fn [world] (at-item world ruler.id))
              "where is my boat" (fn [world] (at-item world boat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SecondLaunch
    {"enter-the-second-repeat" [["What did we record?" "Neither of the two still-water repeats"]
                                ["Why did the boat go backward?" "might have been a touch"]
                                ["Where is the pocket ruler?" "on the back hook"]
                                ["Where is my boat?" "on the dry cloth"]]
     "show-both-ripple-directions" [["What did we record?" "make the boat move both ways"]
                                    ["Why did the boat go backward?" "leaves the cause of your first launch open"]
                                    ["Where is the pocket ruler?" "on the back hook"]
                                    ["Where is my boat?" "in the shallow tray"]]}))
