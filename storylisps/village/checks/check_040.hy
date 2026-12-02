"Before the Rain, a Coppermead doorstep lesson."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      june (village.fact "june-cope")
      lew (village.one june.id "child")
      start (village.one lew.id "home")
      green (village.one start.id "street")
      mat (village.fact "coppermead-25-pond-walk-doormat")
      step (village.one mat.id "kept-at")
      walk (village.one step.id "street")
      zaki (village.fact "zaki-ames")
      safa (village.one zaki.id "child")
      rice (village.fact "coppermead-rice")
      scoop (village.fact "coppermead-rice-seed-scoop")
      cup (village.fact "zaki-ames-measuring-cup")
      june-hat (village.fact "june-cope-rain-hat")
      satchel (village.fact "june-cope-satchel")
      chalk (village.fact "lew-cope-chalk-box")
      bag (village.fact "lew-cope-cloth-bag")
      hat (village.fact "lew-cope-rain-hat")
      bottle (village.fact "lew-cope-water-bottle")
      dry-edge "marked-edge"
      window-hook "window-hook"
      drawing "water-drawing")

(assert (= (rice.one "owner") zaki.id))
(assert (= (scoop.one "used-with") rice.id))
(assert (= (zaki.one "home") step.id))
(assert (= (mat.one "owner") step.id))
(assert (in zaki.id (june.targets "neighbor")))
(assert (= (get rice.fields "species") "finch"))
(assert (not (get mat.fields "portable")))
(for [[object owner slot use] [[june-hat june "hook" "wear"] [satchel june "hook" "carry"]
                               [chalk lew "shelf" "draw"] [bag lew "hook" "shop"]
                               [hat lew "hook" "wear"] [bottle lew "shelf" "drink"]
                               [scoop zaki "shelf" "feed"] [cup zaki "hook" "measure"]]]
  (assert (= (object.one "owner") owner.id))
  (assert (= (village.initial-placement object.id) #((owner.one "home") slot)))
  (assert (= (get object.fields "use") use))
  (assert (object.allowed? "shift" owner.id)))

(defn lesson-answer [world]
  (cond
    (in "marked-door" world.story) "The doorstep lesson is ready outside 25 Pond Walk. Zaki has the measuring cup and the chalk marks stop at the dry edge."
    (and (= (.get world.positions drawing) satchel.id)
         (= (.get world.positions satchel.id) window-hook))
      "The lesson moved to June's window. The picture shows a cup beside the sheltered pot and a cloud over the open pot."
    True "June and Zaki haven't settled where to put the lesson."))

(setv BeforeTheRain
  (connected-story
   "Before the Rain" start.id
   (+ "You are " lew.name ". A little paper stuck to the back of June's "
      (june-hat.attribute "hue" period) " rain hat says ‘SHOW SAFA THE POTS.’ Safa from "
      step.name " has been asking which pot still needs a drink when the rain comes. "
      "You know the answer. You're less sure how to show it before the drops reach the pavement.")
   "Help make a watering lesson Safa can follow. Mark it at Zaki's doorstep or draw a dry copy at June's window."
   {"marked-door" #("outside-before-the-shower"
                   "Safa spots the empty cloud you drew over the open pot. She points at the cup mark and says, “That pot won't catch any by itself.”")
    "hung-picture" #("a-lesson-in-the-window"
                    "Zaki and Safa come over as the first drops touch the pavement. Safa traces the two symbols from the other side of the glass.")}
   #((Beat "asked-june" "ask-water-lesson" june.id
       (+ "“If it rains, do we call it off?” you ask. June peels the note off her hat. "
          "“Only if you need the pavement. A picture can wait in the window and Safa can still tell us what it means. "
          "Take your chalk and see where Zaki can put the cup.”")
       "June suggested a doorstep demonstration or a drawing that can stay dry."
       :pattern "ask ?thing about the pots")
     (Beat "packed" "pack-water-kit" start.id
       (+ "You put the " (chalk.attribute "hue" period) " chalk box and the "
          (bottle.attribute "base" period) " bottle in your cloth bag. Your hat goes on top, "
          "with the brim tucked in so it won't pull the handles apart. "
          "June keeps her satchel on its hook until you know if there's a picture to hang.")
       "Lew packed the chalk, bottle and rain hat in his own cloth bag."
       :after #("asked-june") :reveal #(#(bag.id "pack") #(chalk.id bag.id) #(bottle.id bag.id) #(hat.id bag.id))
       :pattern "pack the kit at ?thing")
     (Beat "found-edge" "check-dry-edge" mat.id
       (+ "A corner of the " (mat.attribute "base" period) " mat has darkened where the roof drips. "
          "You set the bag just beyond that corner. The rest is dry enough to hold a chalk mark for a little while.")
       "The edge of the doormat showed where to keep the chalk dry."
       :after #("packed") :carry #(bag.id) :pattern "check the edge by ?thing")
     (Beat "seen-cup" "ask-zaki-water" zaki.id
       (+ "Behind the screen, Rice gives a small chirp. Zaki leaves the "
          (scoop.attribute "base" period) " scoop on its shelf and lifts his measuring cup by the handle. "
          "“That scoop is for Rice. I'll keep it back here. This cup can sit beside the sheltered pot,” he says. "
          "He holds it up just long enough for you to see the line. “One cup there. Let the rain take the other one.”")
       "Zaki separated the watering cup from Rice's seed scoop and showed the fill line."
       :after #("found-edge") :reveal #(#(cup.id zaki.id)) :pattern "ask ?thing to show the measure")
     (Beat "marked-door" "mark-water-edge" mat.id
       (+ "You draw a cup beside the dry pot and a cloud beside the one beyond the roof. "
          "When Zaki holds the cup next to the first picture, it is almost the same size. "
          "You step onto the path to check that a person can see both marks without putting muddy shoes on the mat.")
       "The spare water measure and chalk symbols are ready for the outdoor demonstration."
       :after #("seen-cup") :carry #(bag.id) :group "lesson-plan"
       :reveal #(#(dry-edge step.id))
       :pattern "chalk both marks beside ?thing")
     (Beat "drew-copy" "draw-water-picture" zaki.id
       (+ "Instead of marking the pavement, you trace the outline of Zaki's cup on a piece of wrapping paper. "
          "He slides the cup back onto its hook. You draw a cloud beside the open pot and leave a wide blank between the two signs. "
          "“That bit is the roof,” Zaki says. You leave it blank.")
       "Lew drew the watering plan on paper and Zaki put the cup away."
       :after #("seen-cup") :group "lesson-plan"
       :reveal #(#(drawing "pack") #(cup.id step.id)) :pattern "draft a window picture with ?thing")
     (Beat "hung-picture" "hang-water-picture" window-hook
       (+ "June comes to the glass holding her satchel. You ask to use its broad strap to hold the paper steady. "
          "She hangs the satchel over the hook, then folds the top of the drawing over the strap. "
          "The dry edge of the paper settles against the window. You can see the cup from the pavement.")
       "June hung the drawing on her satchel strap, inside the window."
       :after #("drew-copy") :carry #(drawing)
       :reveal #(#(satchel.id window-hook) #(drawing satchel.id) #(safa.id green.id) #(zaki.id green.id))
       :pattern "display the picture at ?thing"))
   :rooms [start.id green.id walk.id step.id]
   :cast {june.id start.id zaki.id step.id safa.id step.id}
   :props {mat.id None rice.id step.id scoop.id None cup.id None
           june-hat.id None satchel.id None chalk.id None bag.id None hat.id None bottle.id None
           dry-edge None window-hook start.id drawing None}
   :local {dry-edge (Entity "feature" "the chalk marks" #("chalk marks") "A cup and a cloud divide the two pots.")
           window-hook (Entity "feature" "the window hook" #("hook") "The hook stands high enough for a picture to be seen outside.")
           drawing (Entity "item" "the watering picture" #("picture") "A picture of the two pots and the marks that go with them.")}
   :details {start.id "June stands under the front roof by the window. The hooks and the shelf are just behind her."
             green.id "Wind goes across the Green in small gusts. The chalk will last a little while, out of the weather."
             walk.id "There are puddles in the path even though this shower hasn't begun."
             step.id "A cloth screen separates the covered step from the room where Zaki keeps Rice."
             june-hat.id (+ "A " (june-hat.attribute "hue" period) " hat hangs by June's bag. Its brim hides a folded note.")
             rice.id (+ "Rice is a " (rice.attribute "species" period) " with a tiny hop. It is quiet behind the screen.")
             mat.id (+ "The " (mat.attribute "base" period) " mat rests flat on the dry end of the step.")}
   :fixtures [mat.id scoop.id cup.id june-hat.id satchel.id]
   :open-holders {bag.id "in" window-hook "on" satchel.id "on"}
   :answers {"where can safa see the lesson" lesson-answer
             "where is the watering picture" (fn [world] (at-item world drawing))
             "where is the measuring cup" (fn [world] (at-item world cup.id))
             "where is the seed scoop" (fn [world] (at-item world scoop.id))
             "where is lew's chalk" (fn [world] (at-item world chalk.id))}
   :village village))

(setv questions
  {"marked-door" [["Where can Safa see the lesson?" "outside 25 Pond Walk"]
                  ["Where is the measuring cup?" "Zaki Ames has"]
                  ["Where is the seed scoop?" "at 25 Pond Walk"]
                  ["Where is Lew's chalk?" "in Lew's cloth bag"]]
   "hung-picture" [["Where can Safa see the lesson?" "June's window"]
                   ["Where is the watering picture?" "on June's satchel"]
                   ["Where is the measuring cup?" "at 25 Pond Walk"]
                   ["Where is the seed scoop?" "at 25 Pond Walk"]]})

(when (= __name__ "__main__") (run-story-check BeforeTheRain questions))
