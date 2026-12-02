"The Chalk and the Shuttle. Cora wants to show how Anna makes a turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-afternoon"
      hen (village.fact "dovecote-sweeper")
      scoop (village.fact "dovecote-sweeper-feed-scoop")
      rabbit (village.fact "dovecote-wink")
      basket (village.fact "dovecote-wink-hay-basket")
      mat (village.fact "dovecote-25-pear-tree-row-doormat")
      shuttle (village.fact "anna-yu-thread-shuttle")
      bag (village.fact "anna-yu-cloth-bag")
      satchel (village.fact "anna-yu-satchel")
      pencil (village.fact "anna-yu-pencil")
      chalk (village.fact "cora-yu-chalk-box")
      anna (village.one shuttle.id "owner")
      cora (village.one chalk.id "owner")
      home (village.one mat.id "kept-at")
      row (village.one home.id "street")
      shelf "yu-care-shelf"
      hook "yu-shuttle-hook"
      window "yu-path-window"
      board "yu-low-slate"
      swatch "yu-woven-swatch"
      diagram "yu-drawn-diagram"
      coop "yu-coop"
      hutch "yu-hutch")

(assert (= (hen.one "home") (rabbit.one "home") (cora.one "home") home.id))
(assert (= (hen.one "owner") (rabbit.one "owner") anna.id))
(assert (= (get hen.fields "species") "hen"))
(assert (= (get rabbit.fields "species") "rabbit"))
(assert (= (scoop.one "used-with") hen.id))
(assert (= (basket.one "used-with") rabbit.id))
(assert (in cora.id (anna.targets "child")))
(for [[item slot use] [[scoop "shelf" "feed"] [basket "shelf" "feed"] [shuttle "hook" "weave"]
                       [bag "hook" "shop"] [satchel "hook" "carry"] [pencil "desk" "write"]]]
  (assert (= (item.one "owner") anna.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))
(assert (= (village.initial-placement chalk.id) #(home.id "shelf")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))

(defn plan-answer [world]
  (cond
    (= (.get world.positions swatch) window)
      "The woven turn is in the window. Visitors can trace the chalk copy without touching the cloth."
    (= (.get world.positions swatch) satchel.id)
      "Anna is taking the woven turn along in her satchel. Cora's paper drawing is in the window."
    True "Cora and Anna are still choosing how to show the turn."))

(defn pets-answer [world]
  (if (and (= (.get world.positions hen.id) coop)
           (= (.get world.positions rabbit.id) hutch)
           (= (.get world.positions scoop.id) shelf)
           (= (.get world.positions basket.id) shelf))
    "Sweeper is in the yard and Wink is in the hutch. Their scoop and basket still have their place on the shelf."
    "The animals have their usual places by the door."))

(setv ChalkAndShuttle
  (connected-story
    "The Chalk and the Shuttle" home.id
    (+ "You're Cora Yu. Anna's weaving makes a little turn at the edge. From your place on the "
       (mat.attribute "base" period) " mat you can see it best when the cloth is held against the window. "
       "Yesterday you told the children on Pear Tree Row they could have a go. This morning you remembered you only have one good piece of cloth.")
    "Work out what neighbors may try at the window and what Anna needs to take with her."
    {"show-the-cloth" #("a-turn-in-the-window" "A child puts a chalk thumb on the loose copy and your mother points out the real turn through the glass.")
     "show-the-drawing" #("the-turn-goes-with-anna" "Anna checks the satchel buckle with her thumb. Your drawing is big enough to read from the other side of the mat.")}
    #((Beat "hear-the-problem" "ask-about-the-turn" anna.id
        "“They'll want to pull this bit,” you say. Anna holds the shuttle flat so you can see the path the thread takes around its end. “I need this piece whole if I take it to show someone else. Could you make them something to try with their hands?”"
        "Anna showed Cora how the edge turns and asked for a way to share it safely."
        :pattern "ask ?thing about the turn")
      (Beat "settle-front-step" "keep-path-clear" anna.id
        (+ "Sweeper scratches by the yard gate and Wink pulls one stem through the hutch bars. Anna takes the "
           (scoop.attribute "base" period) " scoop and the " (basket.attribute "hue" period)
           " hay basket off the shelf to feed each animal in its own place. She puts both away. “Keep your chalk clear of this mat. We still have to get in.”")
        "The feeding gear went back to the shelf and the doorstep is clear for the work."
        :after #("hear-the-problem") :reveal #(#(hen.id coop) #(rabbit.id hutch))
        :pattern "ask ?thing to settle the animals")
      (Beat "make-copy" "trace-the-loop" board
        (+ "You trace the shuttle's path with chalk. The turn comes out a little wide. Anna hangs her "
           (bag.attribute "hue" period) " cloth bag on the end of the table, where it can hold the chalk if you move things to the sill. "
           "She makes a smaller copy of the turn with her pencil. “This one is for a window where chalk won't show.”")
        "Cora drew a traceable turn and Anna made a separate paper drawing."
        :after #("settle-front-step") :carry #(chalk.id)
        :reveal #(#(diagram board)) :pattern "trace the turn on ?thing")
      (Beat "show-the-cloth" "set-out-swatch" window
        "You choose to let people see the thread itself. Anna slides the good piece behind the glass and sets the slate underneath, on the side slab beside the mat. You put the chalk in her cloth bag so the next child can reach in without dragging the slate out of place."
        "The real swatch stays inside the window while children can trace the slate outside."
        :after #("make-copy") :group "window-plan"
        :reveal #(#(swatch window) #(board window) #(bag.id window) #(chalk.id bag.id))
        :pattern "show the woven turn at ?thing")
      (Beat "show-the-drawing" "leave-paper-copy" anna.id
        "“Take the real turn with you,” you say. You pin the paper drawing behind the glass. Anna puts the cloth in her satchel without folding its edge. You tuck your chalk back on the shelf. The step is clear again, and someone can still come by to see where your line turns."
        "Anna can show the cloth elsewhere and the window keeps a drawing for the neighbors."
        :after #("make-copy") :group "window-plan"
        :reveal #(#(swatch satchel.id) #(satchel.id anna.id) #(diagram window) #(chalk.id shelf))
        :pattern "give ?thing the swatch to carry"))
    :rooms [home.id row.id]
    :cast {anna.id home.id hen.id home.id rabbit.id home.id}
    :props {scoop.id shelf basket.id shelf mat.id None shuttle.id hook bag.id None satchel.id None pencil.id None
            chalk.id None shelf home.id hook home.id window home.id board home.id swatch home.id diagram None coop home.id hutch home.id}
    :local {shelf (Entity "feature" "the household shelf" #("shelf") "The feeding things sit apart on the shelf.")
            hook (Entity "feature" "the craft hook" #("hook") "Anna loops her shuttle here when she finishes.")
            window (Entity "feature" "the front window" #("window") "There is a dry sill with a side slab under it.")
            board (Entity "feature" "the low slate" #("slate") "Big enough for someone to follow the edge with a finger.")
            swatch (Entity "item" "the woven sample" #("swatch") "A single thread turns around the edge.")
            diagram (Entity "feature" "the paper drawing" #("drawing") "A pencil line comes around the edge in one turn.")
            coop (Entity "feature" "the hen yard" #() "Loose dirt for scratching.")
            hutch (Entity "feature" "the rabbit hutch" #() "Wink can reach the hay from inside.")}
    :open-holders {shelf "on" hook "on" window "on" board "on" bag.id "in"}
    :fixtures [scoop.id basket.id mat.id shuttle.id bag.id satchel.id pencil.id swatch]
    :details {home.id "At 25 Pear Tree Row the worktable has a dry corner. The mat stays in the doorway."}
    :answers {"what can visitors try" plan-answer "where are the animals" pets-answer
              "where is the chalk" (fn [world] (at-item world chalk.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ChalkAndShuttle
    {"show-the-cloth" [["What can visitors try?" "trace the chalk copy"]
                       ["Where is the chalk?" "in Anna's cloth bag"]
                       ["Where are the animals?" "scoop and basket still have their place on the shelf"]]
     "show-the-drawing" [["What can visitors try?" "in her satchel"]
                         ["Where is the chalk?" "on the household shelf"]
                         ["Where are the animals?" "Wink is in the hutch"]]}))
