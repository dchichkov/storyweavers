"The Edge of the Paint, an Oded Lowe episode about marks a tool leaves behind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      oded (village.fact "oded-lowe")
      deniz (village.one oded.id "parent")
      home (village.one deniz.id "home")
      cross (village.one home.id "street")
      comb (village.fact "deniz-lowe-paint-comb")
      satchel (village.fact "deniz-lowe-satchel")
      bag (village.fact "deniz-lowe-cloth-bag")
      bottle (village.fact "deniz-lowe-water-bottle")
      chalk (village.fact "oded-lowe-chalk-box")
      hat (village.fact "oded-lowe-rain-hat")
      pencil (village.fact "oded-lowe-pencil")
      gloves (village.fact "oded-lowe-gloves")
      chickpea (village.fact "hazelcross-chickpea")
      scoop (village.fact "hazelcross-chickpea-feed-scoop")
      femi (village.one chickpea.id "owner")
      blake-home (village.one chickpea.id "home")
      hazel (village.one blake-home.id "street")
      paint-table "lowe-paint-table"
      side-bench "blake-side-bench"
      gate "blake-gate-clip"
      run "chickpea-hen-run"
      comb-print "oded-traced-comb"
      scratch-edge "oded-scratch-edge"
      strip "lowe-dry-brush-strip"
      card "oded-finished-swatch")

(assert (= home.id (oded.one "home")))
(assert (= "painter" (get deniz.fields "role")))
(assert (= "clean" (get comb.fields "use")))
(assert (= blake-home.id (femi.one "home")))
(assert (= chickpea.id (scoop.one "used-with")))
(assert (= femi.id (scoop.one "owner")))
(assert (scoop.allowed? "shift" femi.id))
(assert (= (village.initial-placement scoop.id) #(blake-home.id "shelf")))
(assert (= "rattle" (chickpea.attribute "cue" "baseline")))
(assert (in femi.id (deniz.targets "neighbor")))
(assert (in hazel.id (cross.targets "joins")))
(for [[owner thing slot] [[deniz comb "hook"] [deniz satchel "hook"] [deniz bag "hook"] [deniz bottle "shelf"]
                         [oded chalk "shelf"] [oded hat "hook"] [oded pencil "desk"] [oded gloves "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn edge-answer [world]
  (cond
    (= (.get world.positions comb-print) card)
      "Oded copied the evenly spaced paint marks. The sample shows what the comb left when Deniz cleaned the brush."
    (= (.get world.positions scratch-edge) card)
      "Oded drew through the chalk edge with uneven strokes for the places Chickpea scratched."
    True "Oded hasn't chosen the edge for his finished card."))

(setv EdgeOfPaint
  (connected-story
    "The Edge of the Paint" home.id
    "You are Oded Lowe. Deniz has put several dry paint tests on the table for you to draw on. At the bottom of one strip there's a row of tiny lines. Each one stops in almost the same place. You were about to color over the scratchy bit. Then you saw a comb hanging next to the brushes."
    "Find out what made the edge and make a card you can explain to Femi."
    {"keep-even-edge" #("a-border-of-brush-marks" "Femi looks from the little gaps to the dry strip. He counts four before Oded puts his finger down to help.")
     "draw-scratch-edge" #("two-feet-in-the-chalk" "The chalk lines bunch up near one corner. Oded points to where Chickpea stopped and did the same patch again.")}
    #((Beat "noticed-edge" "look-at-paint-tests" deniz.id
         "You show Deniz the end of the paint strip. “I didn't do that bit,” you say. Deniz sets their water bottle down, takes the comb from its hook and draws it lightly through a brush over a cleaning tray. They wipe the teeth on a scrap, leaving a row of narrow streaks. “That's what I did on your strip yesterday.” They hold the two pieces beside each other so you can compare the spacing."
         "Deniz showed that regular marks came from cleaning the brush with the paint comb."
         :reveal #(#(strip paint-table) #(bottle.id paint-table) #(comb.id deniz.id))
         :pattern "ask ?thing why the edge is scratchy")
      (Beat "tried-copy" "try-chalk-border" chalk.id
         "You open your chalk box. With the side of one stick you make a band on an old card. Your pencil will push a narrow line through it, but the lines slant all over the place unless you look at where each one starts. Deniz says that kind of line could be worth keeping too, if you know what it's for."
         "Oded made a chalk band and tried changing the marks with his own pencil."
         :after #("noticed-edge") :reveal #(#(chalk.id "pack") #(pencil.id "pack") #(card "pack"))
         :pattern "try a band from ?thing")
      (Beat "packed-for-femi" "carry-samples" deniz.id
         "Deniz puts the dry paint strip in the satchel so it won't bend. The cloth bag takes the folded paper backing and their own water bottle, with nothing wet from the cleaning tray. You pull your hat on and put your gloves in your pocket. “Femi has an eye for little marks,” Deniz says. “We can ask if that spare bench is free.”"
         "Deniz packed the dry sample and clean backing for the visit. Oded brought his hat and gloves."
         :after #("tried-copy")
         :reveal #(#(strip satchel.id) #(satchel.id deniz.id) #(bag.id deniz.id) #(bottle.id bag.id)
                   #(comb.id home.id) #(hat.id "pack") #(gloves.id "pack") #(deniz.id hazel.id))
         :pattern "pack the dry samples with ?thing")
      (Beat "heard-scratches" "visit-femi" femi.id
         "You meet Femi at 29 Hazel Crescent. He rattles grain in Chickpea's own scoop and the hen comes into the covered run. From outside the rail you see one foot sweep three lines behind it, then the other foot make a shorter set. You draw two quick groups on a scrap after Femi puts the scoop away."
         "Femi fed Chickpea. Oded noticed the hen's short uneven groups of marks."
         :after #("packed-for-femi") :carry #(pencil.id)
         :reveal #(#(chickpea.id run) #(scoop.id blake-home.id)) :pattern "ask ?thing what makes those little lines")
      (Beat "compared-marks" "choose-edge" side-bench
         "Deniz lays the dry strip beside your test card on Femi's bench, well away from Chickpea's run. You put your gloves on because the bench is cold. The teeth on the paint sample made four gaps the same width. Chickpea's scratches begin wherever its foot lands. Femi offers to clip one finished card by the gate where you can show it to him when you're ready."
         "Oded has two examples for one finished card. The dry strip is at the bench."
         :after #("heard-scratches") :carry #(gloves.id card)
         :reveal #(#(strip side-bench))
         :pattern "compare the two sets of marks at ?thing")
      (Beat "made-even-card" "make-comb-card" deniz.id
         "You ask Deniz to hold the dry strip steady beside the card. You follow the spacing with your pencil, drawing one gap at a time through the chalk. You put a small mark under the one where you nearly started in the wrong place. Deniz puts the original strip back in their satchel."
         "Oded made a band with the same regular spacing as the paint comb marks."
         :after #("compared-marks") :group "kind-of-edge" :carry #(card chalk.id pencil.id)
         :reveal #(#(comb-print card) #(strip satchel.id))
         :pattern "copy the comb marks with ?thing")
      (Beat "keep-even-edge" "show-regular-card" gate
         "You clip the card where Femi can see it from the path and show him the first gap. “Deniz cleaned the brush. These were what came off,” you say. You show him where your pencil started in the same place four times. Femi puts his thumb over your little mark, then lifts it to check where you nearly went wrong."
         "Femi got a finished example of the comb's even spacing and Oded explained the mark."
         :after #("made-even-card") :carry #(card)
         :reveal #(#(card gate)) :pattern "show the even border at ?thing")
      (Beat "made-scratch-card" "make-scratch-card" femi.id
         "You turn the card over and put a fresh band of chalk on it. This time you draw two good long scratches, one short one, and a cluster that starts again before the first has finished. Femi asks you to leave the dry strip on the bench so you can still see where the marks differ."
         "Oded chose the uneven marks and drew them as he saw them in Chickpea's run."
         :after #("compared-marks") :group "kind-of-edge" :carry #(card chalk.id pencil.id)
         :reveal #(#(scratch-edge card))
         :pattern "draw the uneven marks with ?thing")
      (Beat "draw-scratch-edge" "show-uneven-card" gate
         "You clip the card up and show Femi where the longest scratch ends. “This one is from the hen. My other side looked like the teeth on the paper,” you say. Femi points to the clean space he thought you'd forgotten. You tell him Chickpea just walked there."
         "Femi got a finished picture of Chickpea's uneven scratches and Oded explained the blank beside them."
         :after #("made-scratch-card") :carry #(card)
         :reveal #(#(card gate)) :pattern "show the scratch border at ?thing"))
    :rooms [home.id cross.id hazel.id blake-home.id]
    :cast {deniz.id home.id femi.id hazel.id}
    :props {comb.id None satchel.id None bag.id None bottle.id None chalk.id None hat.id None pencil.id None
            gloves.id None chickpea.id blake-home.id scoop.id None paint-table home.id side-bench hazel.id
            gate hazel.id run blake-home.id comb-print None scratch-edge None strip None card None}
    :local {paint-table (Entity "feature" "the paint table" #("table") "Deniz keeps the dry paint samples here.")
            side-bench (Entity "feature" "Femi's side bench" #("bench") "A clean work surface set back from the gate.")
            gate (Entity "feature" "the gate clip" #("clip") "Femi can hang a dry card here where it can be seen from the path.")
            run (Entity "feature" "the covered hen run" #("run") "A place where Chickpea can scratch for grain.")
            strip (Entity "item" "the dry paint strip" #("strip") "Thin gaps repeat along one edge.")
            card (Entity "item" "Oded's chalk card" #("card") "A stiff card for comparing kinds of line.")
            comb-print (Entity "feature" "the comb border" #("comb border") "Four gaps at regular intervals.")
            scratch-edge (Entity "feature" "the scratch border" #("scratch border") "Two long strokes, a short one and a cluster.")}
    :aliases {deniz.id #("deniz") femi.id #("femi")}
    :fixtures [comb.id satchel.id bag.id bottle.id chalk.id hat.id pencil.id gloves.id scoop.id strip]
    :closed [blake-home.id]
    :open-holders {paint-table "on" side-bench "on" gate "on" run "in" satchel.id "in" bag.id "in" card "on"}
    :answers {"what kind of edge did you make" edge-answer
              "where is the chalk card" (fn [world] (at-item world card))
              "where is the dry paint strip" (fn [world] (at-item world strip))
              "where is chickpea" (fn [world] (at-item world chickpea.id))
              "where is the feed scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check EdgeOfPaint
    {"keep-even-edge" [["What kind of edge did you make?" "copied the evenly spaced paint marks"]
                       ["Where is the chalk card?" "on the gate clip"]
                       ["Where is the dry paint strip?" "in Deniz's satchel"]
                       ["Where is Chickpea?" "in the covered hen run"]
                       ["Where is the feed scoop?" "at 29 Hazel Crescent"]]
     "draw-scratch-edge" [["What kind of edge did you make?" "with uneven strokes"]
                         ["Where is the chalk card?" "on the gate clip"]
                         ["Where is the dry paint strip?" "on Femi's side bench"]
                         ["Where is Chickpea?" "in the covered hen run"]
                         ["Where is the feed scoop?" "at 29 Hazel Crescent"]]}))
