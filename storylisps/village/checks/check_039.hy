"The Quiet End, a Coppermead story about making two ordinary routines fit."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story])

(setv village (Village)
      period "autumn-afternoon"
      pencil (village.fact "nila-kaur-pencil")
      gloves (village.fact "nila-kaur-gloves")
      bag (village.fact "nila-kaur-cloth-bag")
      oat (village.fact "coppermead-oat")
      lead (village.fact "coppermead-oat-lead")
      skip (village.fact "coppermead-skip")
      bowl (village.fact "coppermead-skip-hay-bowl")
      mat (village.fact "coppermead-23-bell-green-doormat")
      ruler (village.fact "june-cope-pocket-ruler")
      tin (village.fact "june-cope-pocket-tin")
      nila (village.one pencil.id "owner")
      june (village.one oat.id "owner")
      nila-home (village.one nila.id "home")
      june-home (village.one june.id "home")
      copper (village.one nila-home.id "street")
      green (village.one june-home.id "street")
      selma (village.one nila.id "grandparent")
      hook "front-lead-hook"
      keeper-hook "june-inside-hook"
      keeper-shelf "june-inside-shelf"
      feed-mat "skip-feeding-mat"
      side-nook "quiet-covered-nook"
      yard "oat-side-yard"
      dog-gate "inside-dog-gate"
      board "step-writing-board"
      note "path-card")

(assert (= (get nila.fields "age") 14))
(assert (in selma.id (june.targets "neighbor")))
(assert (in green.id (copper.targets "joins")))
(assert (= (village.initial-placement mat.id) #(june-home.id "floor")))
(assert (not (get mat.fields "portable")))
(assert (not (mat.allowed? "shift" june.id)))
(for [[animal kit species purpose slot]
      [[oat lead "dog" "walk" "hook"] [skip bowl "guinea" "feed" "feeding-mat"]]]
  (assert (= (animal.one "owner") (kit.one "owner") june.id))
  (assert (= (animal.one "home") june-home.id))
  (assert (= (animal.one "equipment") kit.id))
  (assert (= (kit.one "used-with") animal.id))
  (assert (= (get animal.fields "species") species))
  (assert (= (get kit.fields "use") purpose))
  (assert (= (village.initial-placement kit.id) #(june-home.id slot)))
  (assert (kit.allowed? "shift" june.id)))
(for [[item owner home purpose slot]
      [[pencil nila nila-home "write" "desk"]
       [gloves nila nila-home "warm" "hook"]
       [bag nila nila-home "shop" "hook"]
       [ruler june june-home "measure" "hook"]
       [tin june june-home "keep" "shelf"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (in item.id (owner.targets "owns")))
  (assert (= (get item.fields "use") purpose))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (item.allowed? "take" owner.id)))
(assert (and (ruler.allowed? "lend" june.id) (tin.allowed? "lend" june.id)))

(defn plan-answer [world]
  (cond
    (and (= (get world.positions bowl.id) side-nook) (= (get world.positions oat.id) yard))
      "The middle of the path stays open. Skip can eat in the quiet nook while June walks Oat through the side yard."
    (and (= (get world.positions note) board) (= (get world.positions oat.id) dog-gate))
      "Wait at the low wall until June waves. Skip has the first turn and Oat waits behind the inner gate."
    True "June is still deciding how to give both pets room."))

(defn dog-answer [world]
  (if (= (get world.positions oat.id) dog-gate)
    "Oat is behind the inner gate with June."
    (at-item world oat.id)))

(setv QuietEnd
  (connected-story
    "The Quiet End" nila-home.id
    (+ "You are Nila Kaur. June knocked while you were finishing the border of a drawing for Mira. "
       "At " june-home.name " the covered front path is the only dry patch long enough for visitors to stop on. "
       "June has been putting Skip's hay at one end and clipping on Oat's lead at the other. "
       "Today Oat's clip rattled against the bowl and Skip backed into the sleeping box. "
       "“You draw neat little maps,” June said. “Come and see what I'm trying to fit in.”")
    "Find a way for June to take Oat out and give Skip a quiet dinner without blocking the path."
    {"made-a-quiet-end" #("quiet-end-set-up"
      "You walk through the middle with your arms down. From behind the screen comes the small crackle of Skip pulling hay through its teeth. Oat is already looking at the side gate.")
     "wrote-the-order" #("path-used-in-turns"
      "You go out to the low wall and look back. The word WAIT is quite plain from there. Oat noses the inner gate once, then lies down beside June's boots.")}
    #(
      (Beat "heard-the-rattle" "hear-the-rattle" june.id
        (+ "June bends to the hook. The clip on the " (lead.attribute "hue" period)
           " lead glances off Skip's " (bowl.attribute "base" period) " bowl. Oat looks up at once. Skip backs up until its tail meets the box. "
           "“It sounds like nothing from up here,” June says. She rests a hand flat on the edge of the bowl. "
           "“Down at the floor it must sound like the roof fell in.” A visitor stops at the mat. June pulls the lead against her leg to make room. "
           "“See that? I need the middle to be free. Your gran took a basket through here yesterday and had to turn it sideways.”")
        "June showed how the clip startles Skip and why the center of the path has to stay clear."
        :carry #(pencil.id gloves.id bag.id) :pattern "ask ?thing what happened")
      (Beat "borrowed-the-tools" "borrow-the-tools" june.id
        (+ "“Could I measure the bit beside the mat?” you ask. June brings her "
           (ruler.attribute "base" period) " pocket ruler from the inside hook and sets her little "
           (tin.attribute "hue" period) " tin in your palm. There are two blank cards in it. "
           "“Write on one and keep the other clean,” she says. “The tin will hold a corner down. It blows through here even when the rain misses us.”")
        "June lent the ruler, tin, and a blank card for the plan."
        :after #("heard-the-rattle") :reveal #(#(ruler.id "pack") #(tin.id "pack") #(note "pack"))
        :pattern "ask ?thing for measuring things")
      (Beat "measured-the-edge" "measure-the-edge" mat.id
        (+ "You set your folded bag down at the wall to see how far a corner could stick out. "
           "Your fingers get cold near the floor. You slip them into your " (gloves.attribute "hue" period)
           " gloves and hold the ruler steady while June brings the bowl up beside it. "
           "The full width of the mat stays clear if the bowl goes beyond the short screen. "
           "June sets the bowl back on its mat. You draw the path as a long rectangle and the bowl as a circle, then give her back the ruler. "
           "“There's space if I use the side gate for Oat,” she says. “Or I could leave everything where I can reach it and do one job at a time.”")
        "The bowl can fit beside the path without narrowing the route across the fixed mat."
        :after #("borrowed-the-tools") :carry #(pencil.id gloves.id bag.id ruler.id note)
        :reveal #(#(ruler.id june.id))
        :pattern "measure the space beside ?thing")
      (Beat "made-a-quiet-end" "make-the-quiet-end" side-nook
        (+ "“Try the end behind the screen,” you say. June puts the bowl down there and lets Skip find it without bringing the lead near. "
           "You write QUIET END on the card and set it behind the bowl where people can see it from the step. "
           "You fold your bag on the ledge and tuck the tin into the open end, just over the card's corner. The tin settles into the cloth without a click. "
           "June opens the side gate and clips the lead on in the yard. “I can do both without your gran having to edge round me now,” she says.")
        "You gave Skip a separate eating spot and June took Oat out by the side gate."
        :after #("measured-the-edge") :carry #(note tin.id pencil.id bag.id)
        :group "path-plan"
        :reveal #(#(bowl.id side-nook) #(skip.id side-nook) #(oat.id yard) #(lead.id oat.id)
                  #(bag.id side-nook) #(tin.id bag.id) #(note side-nook))
        :pattern "make the quiet end in ?thing")
      (Beat "wrote-the-order" "write-the-order" board
        (+ "“Leave the bowl where you go looking for it,” you say. “Tell us where to stop while you finish the first job.” "
           "You write WAIT AT THE LOW WALL UNTIL JUNE WAVES. Below it you draw a little bowl on one line and a lead on the next. "
           "June reads it twice and puts the tin over the corner of the card. “I'll feed Skip first. "
           "Once Skip is settled, I'll come back for Oat, then wave people through.” "
           "She shuts the inner gate with Oat on her side and hangs up the lead. You put your gloves in your bag to keep your drawing hand free.")
        "You arranged separate turns and left visitors a clear waiting point while June feeds Skip."
        :after #("measured-the-edge") :carry #(note tin.id pencil.id bag.id gloves.id)
        :group "path-plan"
        :reveal #(#(note board) #(tin.id board) #(oat.id dog-gate) #(lead.id hook)
                  #(gloves.id bag.id))
        :pattern "post the order on ?thing"))
    :rooms [nila-home.id copper.id green.id june-home.id]
    :cast {june.id june-home.id}
    :props {pencil.id None gloves.id None bag.id None mat.id None lead.id hook
            oat.id june-home.id skip.id feed-mat bowl.id feed-mat ruler.id keeper-hook tin.id keeper-shelf
            hook june-home.id keeper-hook june-home.id keeper-shelf june-home.id
            feed-mat june-home.id side-nook june-home.id yard june-home.id
            dog-gate june-home.id board june-home.id note None}
    :local {hook (Entity "feature" "the front hook" #() "The lead's clip knocks the bowl as it comes down.")
            keeper-hook (Entity "feature" "the inside hook" #() "June keeps her ruler beyond the door.")
            keeper-shelf (Entity "feature" "the inside shelf" #() "June keeps her pocket tin on the shelf inside.")
            feed-mat (Entity "feature" "the feeding mat" #() "The mat sits next to Skip's little box.")
            side-nook (Entity "feature" "the nook by the screen" #("nook")
                        "The short screen runs along the wall, with a dry ledge just above floor level.")
            yard (Entity "feature" "the side yard" #() "The gate there opens away from the middle of the path.")
            dog-gate (Entity "feature" "the inner gate" #() "June can keep Oat behind the gate while she sets the bowl down.")
            board (Entity "feature" "the sloping board" #("board") "Visitors can read a card here from the low wall.")
            note (Entity "item" "the path card" #("card") "A stiff bit of paper cut to fit June's tin.")}
    :details {nila-home.id "Your writing things are at the desk and your gloves and bag are by the door."
              copper.id "Wind pushes dry leaves up the gutter and lets them fall back."
              green.id "The paving goes on past a low wall at the turn up to number 23."
              june-home.id (+ "You stand on the covered front path of " june-home.name ". June has left the middle of the "
                              (mat.attribute "base" period) " doormat free. There is a short screen against the wall.")
              june.id "June stands a little sideways to keep her heel off the edge of the mat."
              oat.id "Oat lifts its chin when June touches the lead. It keeps one paw hanging off the path."
              skip.id "Skip has backed into the little box but its nose still points at the hay."
              mat.id "The installed mat is the part of the entrance that every visitor uses."
              bag.id "Your cloth bag folds flat and takes the sound out of anything set on it."
              gloves.id "Your gloves are warm enough to keep your fingers steady."
              pencil.id "The pencil is short and has a clean point."}
    :aliases {june.id #("june") mat.id #("mat")}
    :fixtures [mat.id bowl.id lead.id]
    :open-holders {hook "on" feed-mat "on" side-nook "in" yard "in" board "on" bag.id "in"}
    :answers {"what did we arrange" plan-answer
              "where is oat" dog-answer
              "where is skip" (fn [world] (at-item world skip.id))
              "where is skip's bowl" (fn [world] (at-item world bowl.id))
              "where is oat's lead" (fn [world] (at-item world lead.id))
              "where is the tin" (fn [world] (at-item world tin.id))
              "where is the path card" (fn [world] (at-item world note))
              "where is the ruler" (fn [world] (at-item world ruler.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check QuietEnd
    {"made-a-quiet-end" [["What did we arrange?" "The middle of the path stays open"]
                         ["Where is Oat?" "in the side yard"]
                         ["Where is Skip?" "in the nook by the screen"]
                         ["Where is Skip's bowl?" "in the nook by the screen"]
                         ["Where is Oat's lead?" "with Oat"]
                         ["Where is the tin?" "in Nila's cloth bag"]
                         ["Where is the ruler?" "June Cope has"]]
     "wrote-the-order" [["What did we arrange?" "Wait at the low wall until June waves"]
                         ["Where is Oat?" "behind the inner gate"]
                         ["Where is Skip's bowl?" "on the feeding mat"]
                         ["Where is Oat's lead?" "on the front hook"]
                       ["Where is the tin?" "on the sloping board"]
                         ["Where is the path card?" "on the sloping board"]]}))
