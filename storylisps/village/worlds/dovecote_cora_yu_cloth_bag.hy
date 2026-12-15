"An awning, a paper arch, and Cora's red bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "cora-yu-cloth-bag")
      cora (v.fact "cora-yu")
      home (v.fact "dovecote-25-pear-tree-row")
      road (v.fact "pear-tree-row")
      em (v.fact "em-daw")
      anna (v.fact "anna-yu"))

(assert (= (bag.one "owner") cora.id))
(assert (and (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" cora.id)))
(assert (and (= (get home.fields "access") "family")
             (= (bag.one "kept-at") home.id)
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "stone-arch" (road.targets "joins"))))
(assert (and (= (get cora.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (in anna.id (em.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("cora-yu-cloth-bag" "cora-yu"
                     "dovecote-25-pear-tree-row" "pear-tree-row"
                     "em-daw" "anna-yu")
      awning "arch-rain-awning"
      passage "arch-rain-passage"
      wet "arch-rain-wet-patch"
      bench "arch-rain-bench"
      ledge "arch-rain-ledge"
      crate "arch-rain-crate"
      board "arch-rain-board"
      arch "arch-rain-paper-arch")

(defn bag-place [w]
  (at-item w bag.id))

(defn arch-place [w]
  (at-item w arch))

(defn crate-place [w]
  (at-item w crate))

(defn board-place [w]
  (at-item w board))

(defn shelter-state [w]
  (cond
    (or (in "enter-crate" w.story) (in "enter-board" w.story))
    "Cora and Em are both under the awning."
    (in "squeeze" w.story)
    "Cora and Em tested the space from outside. They have not gone under the awning yet."
    True
    "Cora and Em are outside the awning."))

(defn drip-state [w]
  (cond
    (in "notice-drip" w.story)
    "You pointed out the drip after Em moved the board. It was falling toward the open bag."
    (in "em-board" w.story)
    "Em moved the board to the bench. Nobody has pointed out the drip yet."
    True
    "Em has not moved the board."))

(defn plan-state [w]
  (cond
    (in "enter-crate" w.story)
    "The crate is out in the rain, and Cora has brought her bag under the awning."
    (in "save-bag" w.story)
    "The crate is out in the rain. Cora has moved her bag under the awning; the two have not stepped in yet."
    (in "slide-crate" w.story)
    "The crate is out in the rain, with Cora's bag on it."
    (in "choose-crate" w.story)
    "Cora chose to move the crate into the rain. It has not moved yet."
    (in "enter-board" w.story)
    "The board is out in the rain, and the crate is on the bench under the awning."
    (in "shift-crate" w.story)
    "The board is out in the rain, and the crate is on the bench. The two have not stepped in yet."
    (in "slide-board" w.story)
    "The board is out in the rain. The crate is still in the passage."
    (in "choose-board" w.story)
    "Cora chose to move the board and use the bench for the crate. Nothing has moved yet."
    (in "compare" w.story)
    "Cora and Em have considered both ways to make room, but Cora has not chosen."
    True
    "There is no agreed plan yet."))

(setv story-type
  (connected-story
    "Cora's Arch Under the Awning"
    road.id
    "A sudden shower drums on the paving. Cora and Em hurry toward a small awning on Pear Tree Row, but a crate and a long board crowd its narrow shelter. Cora has her red cloth bag in her hand. ‘My paper arch is in here,’ she says. ‘Please don't let it get wet.’ Em looks at the space and says, ‘There ought to be room for two of us.’"
    "Help Cora and Em make room under the awning while protecting the paper arch."
    {"crate-end" #("crate-in-rain" "The crate stays out in the rain while Cora and Em share the shelter.")
     "board-end" #("board-in-rain" "The board stays out in the rain while Cora and Em share the shelter.")}
    #(
      (Beat "cora-bag" "settle-bag" cora.id
        "Cora sets her red cloth bag on the crate and opens its mouth. Inside is a small paper arch, with a narrow strip standing across its top. ‘I made it at school,’ she says softly. ‘It can stand, but only if nothing presses on it.’ Rain ticks on the awning. Em holds one hand out to feel where the shelter begins."
        "Cora set her open bag on the crate."
        :reveal #(#(bag.id crate))
        :pattern "settle the bag with ?thing")

      (Beat "em-board" "shift-board-first" em.id
        "‘I'll make a little room,’ Em says. They lift the long board from the crate and slide it onto the bench under the awning. There is a dry scrape, then a plip. A drop from the edge of the awning lands on the crate, close to Cora's open bag. Em has been watching the board and hasn't noticed the drop."
        "Em moved the board to the bench."
        :after #("cora-bag")
        :reveal #(#(board bench))
        :pattern "watch the board with ?thing")

      (Beat "notice-drip" "point-drip" em.id
        "You point to the water gathering at the edge. Another drop falls beside the bag. Em follows your finger and catches the next drop on their hand. ‘Oh. I made a space and found a leak at the same time.’ Cora draws a breath through her teeth. She can see the paper arch through the open mouth of her bag."
        "You showed Em the drip beside the bag."
        :after #("em-board")
        :pattern "point out the drip to ?thing")

      (Beat "lift-arch" "shelter-arch" cora.id
        "Cora reaches into her bag with both hands and lifts out the paper arch. She carries it to a narrow dry ledge at the back of the awning and sets it there. The strip across the top shakes, then stays up. ‘There,’ she says. ‘It's not flat.’ Em leans back to give her a clear way past the bench."
        "Cora put the paper arch on the dry ledge."
        :after #("notice-drip")
        :reveal #(#(arch ledge))
        :pattern "shelter the arch with ?thing")

      (Beat "squeeze" "test-shelter" em.id
        "Em stands at the mouth of the awning and holds out both arms. Cora comes beside them, but the crate takes up too much of the passage. She can put one foot in; Em would have to stand in the rain. They both step back. ‘That was a very small two,’ Em says. Cora smiles, though she keeps looking at the ledge."
        "Cora and Em found the passage too narrow for both."
        :after #("lift-arch")
        :pattern "test the space with ?thing")

      (Beat "compare" "compare-space" cora.id
        "Cora points first to the wet paving. ‘The crate could go out there. My bag would need to come off it.’ Then she points to the bench. If the board goes outside instead, the crate can sit on the bench with the bag still on top. Em looks from one place to the other. Neither has moved anything for either plan yet."
        "Cora compared two ways to clear the passage."
        :after #("squeeze")
        :pattern "compare the spaces with ?thing")

      (Beat "choose-crate" "choose-wet-crate" cora.id
        "‘Let's move the crate out,’ Cora says. She wants the bench and board left as they are, away from her paper arch. Em offers to make a place for the bag after the crate is clear. Cora nods toward the wet patch beyond the awning. The crate and bag are still in the passage; the choice alone hasn't moved them."
        "Cora chose to move the crate into the rain."
        :after #("compare") :group "space-choice"
        :pattern "choose the crate route with ?thing")

      (Beat "slide-crate" "send-crate-out" crate
        "You push the crate across the paving to the wet patch. Its wooden bottom scrapes, and Cora's bag sits on top. Rain spots the red cloth at once. The passage is clear, but the bag will get even more wet if it stays there. Cora follows it with her eyes rather than rushing after it. Em keeps a hand near the awning edge."
        "You moved the crate, with the bag on it, into the rain."
        :after #("choose-crate")
        :reveal #(#(crate wet))
        :pattern "slide ?thing into the rain")

      (Beat "save-bag" "bring-bag-in" cora.id
        "Cora picks up her bag from the wet crate and carries it under the awning. She sets it on a dry part of the ground, well below the ledge, and wipes the few drops off the cloth with her sleeve. ‘The arch isn't in it now,’ she says. She checks the ledge with a glance, without reaching up and touching the paper."
        "Cora moved her bag from the wet crate to the shelter."
        :after #("slide-crate")
        :reveal #(#(bag.id awning))
        :pattern "bring the bag in with ?thing")

      (Beat "enter-crate" "share-cleared-space" em.id
        "You hold the edge of the awning aside while Cora and Em step into the space the crate had blocked. Cora stands beside her bag; Em stands on the other side. They both fit without touching the paper arch. Outside, rain taps the crate. The board remains on the bench, and the ledge is high enough to leave their shoulders clear."
        "Cora and Em stepped under the awning."
        :after #("save-bag")
        :reveal #(#(cora.id awning) #(em.id awning))
        :pattern "share the cleared space with ?thing")

      (Beat "crate-end" "finish-crate-shelter" cora.id
        "Cora looks out at the crate, then up at her arch. The paper strip is still standing. She can reach her bag without brushing it, and Em has room to turn toward the street. The rain makes a low steady sound on the wood outside. ‘The crate wanted a wash,’ Cora says quietly. ‘It didn't say so, but I could tell.’"
        "Cora and Em shelter with the crate outside."
        :after #("enter-crate")
        :pattern "finish the crate shelter with ?thing")

      (Beat "choose-board" "choose-wet-board" cora.id
        "‘Let's use the bench for the crate,’ Cora says. ‘The board can go out instead.’ Em agrees that the crate will fit at the back of the bench once the board is gone. Cora wants her bag to stay on the crate, away from the paper on the ledge. For now, the board is still on the bench and the crate blocks the passage."
        "Cora chose to move the board and put the crate on the bench."
        :after #("compare") :group "space-choice"
        :pattern "choose the board route with ?thing")

      (Beat "slide-board" "send-board-out" board
        "You lift one end of the board, turn it clear of the ledge, and slide it onto the wet patch. Rain darkens the wood in little spots. The bench is now free, but the crate and Cora's bag still stand in the passage. Em steadies the bench with one hand as you move the board, then lets go and looks at the empty top."
        "You moved the board from the bench into the rain."
        :after #("choose-board")
        :reveal #(#(board wet))
        :pattern "slide ?thing onto wet paving")

      (Beat "shift-crate" "raise-crate" crate
        "You lift the crate onto the back of the bench with Em's help. Cora keeps a hand near her bag as it sits on top, then checks that it is not near the ledge. The crate sits flat. There is a clear way into the awning now, with the board outside and the paper arch still standing at the back."
        "You and Em moved the crate and its bag onto the bench."
        :after #("slide-board")
        :reveal #(#(crate bench))
        :pattern "raise ?thing onto the bench")

      (Beat "enter-board" "share-bench-space" em.id
        "You hold the awning edge while Em and Cora step past the bench. The crate is up at the back, so they can stand side by side without crowding it. Cora's bag is within her reach, and the paper arch has its own narrow ledge. Em looks down at the board in the rain. ‘That made rather more room than my first idea,’ they say."
        "Cora and Em stepped under the awning."
        :after #("shift-crate")
        :reveal #(#(cora.id awning) #(em.id awning))
        :pattern "share the bench space with ?thing")

      (Beat "board-end" "finish-board-shelter" cora.id
        "Cora looks from her bag on the crate to the paper arch on the ledge. She leaves the arch where it is, clear of hands and sleeves. Em has enough space to turn and look out at the rain. The board lies on the wet paving. ‘The board is very quiet,’ Cora says. ‘I think it's trying not to get any more wet.’"
        "Cora and Em shelter with the board outside."
        :after #("enter-board")
        :pattern "finish the board shelter with ?thing")

      (Beat "arch-story" "hear-arch-story" cora.id
        "‘It was a bridge first,’ Cora says. ‘Then I stood it up and it became an arch. The top kept falling off until I folded the ends over.’ She holds her fingers apart to show you the folds, without touching the paper. ‘I wanted to show Mum that it could stand by itself. I didn't want to bring home a flat bridge.’"
        "Cora told you how she made the paper arch."
        :after #("lift-arch")
        :pattern "hear the arch story from ?thing")

      (Beat "em-mistake" "recall-first-shift" em.id
        "Em makes a small face. ‘I saw the board taking up space, so I moved it. I didn't look up until you pointed.’ They hold a finger beneath an imaginary drop and let it fall onto their palm. ‘That was a quick answer to the wrong bit of the problem.’ Their voice stays bright, but they don't pretend the drip was there to begin with."
        "Em recalled missing the drip while moving the board."
        :after #("notice-drip")
        :pattern "ask ?thing about the first shift")

      (Beat "bag-story" "hear-bag-story" cora.id
        "Cora says her cloth bag usually hangs on a hook at home, ready for a shop visit. She likes its firm grip and the gray trim against the red cloth. ‘I put the arch in carefully, with the top facing up,’ she says. ‘The bag isn't a box, so I can't pile things on it.’ She asks you to leave handling the bag to her."
        "Cora explained how she uses and handles her bag."
        :after #("lift-arch")
        :pattern "hear the bag story from ?thing")

      (Beat "ledge-study" "study-ledge" ledge
        "You look along the narrow ledge without touching the arch. The back is dry, and the folded paper feet stand apart. From below, you can see the little strip across the top, with a fold at each end. It is a good place to see the arch, but there is not much room there for anything else. Cora notices what you're looking at and smiles."
        "You saw the folds and the narrow dry ledge."
        :after #("lift-arch")
        :pattern "study the folds on ?thing")

      (Beat "em-space" "hear-space-idea" em.id
        "‘A place can be wide enough for one and still be wrong for two,’ Em says. They hold their hands a little apart, then make the gap wider. ‘Cora needs room for her shoulders, and I need room for mine. The paper needs its own place as well.’ They glance at you. ‘I was only counting the board when I began.’"
        "Em described the space the people and paper need."
        :after #("squeeze")
        :pattern "hear the space idea from ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {cora.id road.id em.id road.id}
    :props {bag.id cora.id
            awning road.id passage road.id wet road.id
            bench awning ledge awning crate passage board crate arch bag.id}
    :local {awning (Entity "feature" "the small awning" #("awning")
                     "A small awning with a narrow dry space beneath it.")
            passage (Entity "feature" "the shelter passage" #("passage")
                      "The way into the space beneath the awning.")
            wet (Entity "feature" "the wet patch" #("wet patch")
                  "A patch of paving beyond the awning.")
            bench (Entity "feature" "the shelter bench" #("bench")
                    "A low wooden bench at the back of the shelter.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A narrow ledge at the back of the awning.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate with a flat top.")
            board (Entity "feature" "the long board" #("board")
                    "A long wooden board.")
            arch (Entity "feature" "the paper arch" #("arch")
                   "A small paper arch with a narrow strip across its top.")}
    :fixtures [bag.id awning passage wet bench ledge crate board arch]
    :open-holders {awning "in" passage "on" wet "on" bench "on"
                   ledge "on" crate "on" bag.id "in"}
    :aliases {cora.id #("cora") em.id #("em") bag.id #("cloth bag" "bag")}
    :answers {"where is coras bag" bag-place
              "where is the paper arch" arch-place
              "where is the crate" crate-place
              "where is the board" board-place
              "who is under the awning" shelter-state
              "what did em notice" drip-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("settle the bag with cora"
    "where is coras bag"
    "where is the board"
    "watch the board with em"
    "where is the board"
    "what did em notice"
    "point out the drip to em"
    "what did em notice"
    "where is the paper arch"
    "shelter the arch with cora"
    "where is the paper arch"
    "test the space with em"
    "who is under the awning"
    "compare the spaces with cora"))

(setv crate-route
  #("what is the plan"
    "choose the crate route with cora"
    "what is the plan"
    "where is the crate"
    "slide crate into the rain"
    "where is the crate"
    "where is coras bag"
    "what is the plan"
    "bring the bag in with cora"
    "where is coras bag"
    "who is under the awning"
    "share the cleared space with em"
    "who is under the awning"
    "finish the crate shelter with cora"))

(setv board-route
  #("what is the plan"
    "choose the board route with cora"
    "what is the plan"
    "where is the board"
    "slide board onto wet paving"
    "where is the board"
    "where is the crate"
    "raise crate onto the bench"
    "where is the crate"
    "where is coras bag"
    "who is under the awning"
    "share the bench space with em"
    "who is under the awning"
    "finish the board shelter with cora"))

(setv walkthroughs
  {"crate-end" (+ common crate-route)
   "board-end" (+ common board-route)})

(setv optional-walkthroughs
  {"crate-end"
   (+ common
      #("hear the arch story from cora"
        "ask em about the first shift"
        "hear the bag story from cora"
        "study the folds on ledge"
        "hear the space idea from em")
      crate-route)
   "board-end"
   (+ common
      #("hear the space idea from em"
        "study the folds on ledge"
        "hear the bag story from cora"
        "ask em about the first shift"
        "hear the arch story from cora")
      board-route)})
