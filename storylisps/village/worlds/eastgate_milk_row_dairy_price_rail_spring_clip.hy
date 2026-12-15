"An unexpected choice on Milk Row changes the next try."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      clip (v.fact "milk-row-dairy-price-rail-spring-clip")
      dairy (v.fact "milk-row-dairy")
      rail (v.fact "milk-row-dairy-price-rail")
      road (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      cob (v.fact "eastgate-cob")
      shelf "cob-clip-high-shelf"
      paper "cob-clip-paper"
      cloth "cob-clip-cloth"
      mat "cob-clip-mat"
      tray "cob-clip-tray"
      stand "cob-clip-stand"
      board "cob-clip-board")

(assert (and (= (clip.one "owner") dairy.id)
             (= (clip.one "kept-at") rail.id)
             (= (clip.attribute "base") "steel")))
(assert (and (clip.allowed? "shift" lia.id)
             (clip.allowed? "lend" lia.id)))
(assert (and (= (get rail.fields "setting") "inside")
             (= (get (get rail.slots "shelf") "access") "keeper")))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (in cob.id (lia.targets "pets"))))
(assert (and (= (road.attribute "access") "open")
             (= (dairy.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("milk-row-dairy-price-rail-spring-clip"
                     "milk-row-dairy-price-rail"
                     "milk-row-dairy"
                     "milk-row"
                     "lia-kent"
                     "mel-kent"
                     "eastgate-cob"))

(defn clip-place [w]
  (at-item w clip.id))

(defn paper-place [w]
  (at-item w paper))

(defn cloth-place [w]
  (at-item w cloth))

(defn cob-choice [w]
  (cond
    (in "mistake" w.story)
      "Cob chose the cloth rather than the paper. When Mel lifted the paper, Cob let the cloth fall."
    (in "cob-choice" w.story)
      "Cob chose the cloth rather than the paper and has it now."
    (in "slip" w.story)
      "The paper has fallen. Cob hasn't made a choice between it and the cloth yet."
    True
      "Cob hasn't had a chance to choose between the paper and the cloth."))

(defn next-try [w]
  (cond
    (in "high-end" w.story)
      "The paper is on the stand, and Lia has lent the clip to Mel for it."
    (in "low-end" w.story)
      "The paper is on the low board, and Lia has lent the clip to you for it."
    (in "high-adjust" w.story)
      "The paper is on the stand. Mel is ready for the clip, but Lia hasn't handed it over yet."
    (in "high-lift" w.story)
      "The paper is on the stand. Mel wants to fit it there before Lia lends the clip."
    (in "low-fold" w.story)
      "The paper is on the board and the cloth is on the tray. Lia hasn't handed the clip over yet."
    (in "low-spread" w.story)
      "The paper is on the board. The cloth is still on the mat."
    (in "choose-high" w.story)
      "You and Mel chose the stand. The paper is still on the tray."
    (in "choose-low" w.story)
      "You and Mel chose the low board. The paper is still on the tray."
    (in "settle" w.story)
      "The paper is on the tray. No place for the next try has been chosen."
    True
      "The next try hasn't been prepared yet."))

(defn mistake-state [w]
  (if (in "mistake" w.story)
    "Mel lifted the paper to draw Cob away. The paper caught on the tray and its edge was torn; Cob let the cloth fall."
    "Mel hasn't tried lifting the paper to draw Cob away."))

(setv story-type
  (connected-story
    "Cob Chooses the Cloth"
    road.id
    "A sheet of paper flaps in Mel's hand outside Milk Row Dairy. Cob turns at the sound, and Mel catches at a corner that is already slipping. Lia has brought a small tray and a cloth outside. She wants to help Mel make a place for the paper; Mel wants Cob to stay near them while they work."
    "Help Lia and Mel change their next try, then see who receives the dairy clip."
    {"high-end" #("clip-to-mel" "Mel has the clip beside the paper on the stand.")
     "low-end" #("clip-to-visitor" "You have the clip beside the paper on the low board.")}
    #(
      (Beat "slip" "follow-slip" mel.id
        "Mel reaches for the loose corner, but the sheet slides out of their hand. It lands on the mat beside the cloth with a dry little clap. ‘Oh! I thought I had both sides,’ they say. Cob looks down at the two pale things. Lia stops the tray from rocking with one hand and leaves the other free."
        "Mel's paper fell onto the mat."
        :reveal #(#(paper mat))
        :pattern "follow the paper with ?thing")

      (Beat "cob-choice" "watch-choice" mel.id
        "Mel expects Cob to go for the paper. Instead Cob noses past it, takes the soft cloth and draws it off the mat. ‘That wasn't the one I meant,’ Mel says with a half laugh. The sheet stays where it fell. Lia watches Cob rather than reaching for the cloth, and asks Mel what they want to do next."
        "Cob chose the cloth and took it from the mat."
        :after #("slip")
        :reveal #(#(cloth cob.id))
        :pattern "watch cobs choice with ?thing")

      (Beat "mistake" "try-paper" mel.id
        "Mel lifts the paper, hoping its rustle will draw Cob away from the cloth. The sheet catches on the edge of the tray with a tearing sound. A small tear opens at one side. Cob lets the cloth fall back on the mat, but Mel looks hard at the paper. ‘I should have watched the tray,’ they say. Lia holds it still."
        "Mel lifted the paper; its edge was torn and Cob released the cloth."
        :after #("cob-choice")
        :reveal #(#(paper mel.id) #(cloth mat))
        :pattern "try the paper with ?thing")

      (Beat "settle" "settle-paper" mel.id
        "Mel lays the sheet on the tray, torn edge up, and smooths it with their palm. The tear is short, but a loose corner rises whenever the air moves. ‘I still want to use it,’ they say. Lia nods. Cob stays close to the mat, where the cloth lies within sight; nobody has taken the sheet away."
        "Mel placed the torn sheet on the tray."
        :after #("mistake")
        :reveal #(#(paper tray))
        :pattern "settle the sheet with ?thing")

      (Beat "consider" "consider-clip" lia.id
        "Lia points through the dairy window. ‘There's a spring clip at the Price Rail. I can bring it out and lend it for this.’ Mel looks from the tray to Cob. ‘The cloth was more interesting than my paper. Can we make the next try different?’ Lia suggests either a little stand or a low board, both already beside them."
        "Lia offered to fetch the dairy clip; Mel wants a different setup."
        :after #("settle")
        :pattern "consider the clip with ?thing")

      (Beat "fetch" "fetch-clip" lia.id
        "Lia goes into the dairy and comes back with the small blue clip from its high shelf at the Price Rail. Its steel spring gives a firm click in her hand. ‘I'll lend it when we've chosen where it goes,’ she says. Mel peers at the round edge. The paper remains on the tray, with the tear facing up."
        "Lia brought the dairy clip outside and holds it."
        :after #("consider")
        :reveal #(#(clip.id lia.id))
        :pattern "ask ?thing to fetch the clip")

      (Beat "choose-high" "choose-stand" mel.id
        "Mel points to the little stand. ‘Let's raise the paper. Cob can still see the cloth down here, and I can see the torn edge without bending over it.’ Lia keeps the clip in her hand. The sheet has not moved from the tray. Mel asks you to help lift it by the side that isn't torn."
        "Mel chose the stand; the paper remains on the tray."
        :after #("fetch")
        :group "next-place"
        :pattern "choose the stand with ?thing")

      (Beat "high-lift" "raise-sheet" stand
        "You lift the paper from the tray by its sound edge and set it against the stand. Mel supports the other side with two fingers, so the tear doesn't catch. The sheet rests there, but its top corner still curls forward. Cob stays beside the mat. ‘Higher than the cloth,’ Mel says, looking from one to the other."
        "You moved the paper from the tray to the stand."
        :after #("choose-high")
        :reveal #(#(paper stand))
        :pattern "raise the sheet on ?thing")

      (Beat "high-test" "test-height" mel.id
        "Mel steps back to see the paper from Cob's side. The stand gives the sheet a little height, but the curled corner makes a patch of shadow across it. ‘I can flatten that without pulling the tear,’ they say. Lia holds the clip ready, not yet passing it over. The cloth remains low on the mat, apart from the stand."
        "Mel saw the curled corner on the raised paper."
        :after #("high-lift")
        :pattern "test the height with ?thing")

      (Beat "high-adjust" "smooth-corner" mel.id
        "Mel presses the curled corner against the stand and lets it go. It rises a little but doesn't catch on the tear. ‘There. I know where the clip can grip without covering the split,’ they say. They hold out an open hand to Lia. Cob watches the moving fingers for a moment, then turns toward the cloth again."
        "Mel found a place for the clip on the raised paper."
        :after #("high-test")
        :pattern "smooth the corner with ?thing")

      (Beat "high-end" "lend-mel" lia.id
        "Lia puts the spring clip into Mel's waiting hand. Mel feels its weight and smiles. ‘I'll fasten it at the good corner,’ they say, holding it above the sheet rather than closing it yet. The paper rests on the stand, and the cloth stays on the mat. Lia lets Mel make the next small move in their own time."
        "Lia lent the clip to Mel."
        :after #("high-adjust")
        :reveal #(#(clip.id mel.id))
        :pattern "ask ?thing to lend the clip to mel")

      (Beat "choose-low" "choose-board" mel.id
        "Mel points to the flat board beside the mat. ‘Let's keep the paper low, but give the cloth a place of its own. I want to see what Cob does when they're not side by side.’ Lia keeps the clip in her hand. The sheet is still on the tray; choosing the board has not moved it."
        "Mel chose the low board; the paper remains on the tray."
        :after #("fetch")
        :group "next-place"
        :pattern "choose the board with ?thing")

      (Beat "low-spread" "spread-sheet" board
        "You lift the sheet from the tray and spread it on the low board. Mel holds one edge while you ease the torn side flat. The board gives it a firm surface, though the corner can still lift. Cob noses toward the mat. ‘Now the cloth needs its own place,’ Mel says, watching the space between board and mat."
        "You moved the paper from the tray to the low board."
        :after #("choose-low")
        :reveal #(#(paper board))
        :pattern "spread the sheet on ?thing")

      (Beat "low-fold" "fold-cloth" cloth
        "You pick up the cloth from the mat, fold it once and place it on the empty tray. Its soft edge hangs a little over the side. Cob follows the cloth with a turn of the head. Mel keeps a finger near the paper, not on the tear. ‘That's easier to see,’ they say. The mat is clear."
        "You moved the folded cloth from the mat to the tray."
        :after #("low-spread")
        :reveal #(#(cloth tray))
        :pattern "fold ?thing onto the tray")

      (Beat "low-test" "test-space" mel.id
        "Mel crouches beside the board and looks toward the tray. Cob can approach the folded cloth without crossing the paper, though a moving corner still needs a grip. ‘I like being able to see both,’ they say. Lia opens and closes the clip once. ‘Would you like to place it?’ she asks you, keeping it in her hand for now."
        "Mel checked the space between the paper and cloth."
        :after #("low-fold")
        :pattern "test the space with ?thing")

      (Beat "low-end" "lend-visitor" lia.id
        "Lia places the blue spring clip in your hand. It is light, with a firm grip when you press it. ‘Use the sound corner,’ Mel says, pointing to the sheet on the board. The folded cloth rests on the tray, and Cob is looking that way. You can feel the cool steel as Lia lets go."
        "Lia lent the clip to the visitor."
        :after #("low-test")
        :reveal #(#(clip.id "pack"))
        :pattern "ask ?thing to lend you the clip")

      (Beat "remember-cob" "recall-choice" mel.id
        "‘I was so sure Cob would want the noisy thing,’ Mel says. ‘I didn't even look at the cloth until Cob had it.’ They make a little rustling sound with their fingers, then laugh at themselves. ‘Next time I'll look at everything that's there, not just what I put down.’ Lia says the cloth must have felt good to Cob."
        "Mel recalled being surprised by Cob's choice."
        :after #("mistake")
        :pattern "recall cobs choice with ?thing")

      (Beat "ask-tear" "discuss-tear" mel.id
        "Mel shows you the size of the tear with a finger and thumb. ‘It made a much bigger sound than I expected. I thought the whole sheet had gone.’ They pause. ‘It was the tray edge. I pulled before I saw where the paper was caught.’ Lia says there is still plenty of paper to use."
        "Mel explained how the sheet caught on the tray."
        :after #("mistake")
        :pattern "discuss the tear with ?thing")

      (Beat "ask-spring" "discuss-spring" lia.id
        "‘The spring is firm,’ Lia says. She presses finger and thumb together to show you the motion. ‘A little squeeze opens it; letting go closes it. It belongs to the dairy, and I can lend it for this try.’ Mel asks whether the round edge will catch the paper. ‘Let's choose a sound corner,’ Lia says."
        "Lia explained the dairy clip and its spring."
        :after #("fetch")
        :pattern "discuss the spring with ?thing")

      (Beat "ask-wish" "hear-wish" mel.id
        "Mel draws a line in the air between the board and the stand. ‘I want Cob near enough to see what we're doing,’ they say. ‘I don't need Cob to choose the paper. I just want a way to work when the cloth is more interesting.’ Lia smiles. ‘And I want that sheet to stay in one piece from now on.’"
        "Mel wants to work near Cob without depending on the paper being chosen."
        :after #("consider")
        :pattern "hear the wish from ?thing")

      (Beat "ask-tray" "discuss-tray" lia.id
        "Lia runs a finger along the tray's edge. ‘I brought it out to give Mel a flat place to work. I didn't notice the paper catching there until I heard it tear.’ She turns her hand over. ‘The edge isn't sharp, but a sheet can still catch if it's pulled across it.’ Mel nods without looking away from Cob."
        "Lia noticed the tray edge after the paper was torn."
        :after #("mistake")
        :pattern "discuss the tray with ?thing")
      )
    :rooms [road.id dairy.id rail.id]
    :cast {lia.id road.id mel.id road.id cob.id road.id}
    :props {clip.id shelf
            shelf rail.id
            paper mel.id
            cloth mat
            mat road.id
            tray road.id
            stand road.id
            board road.id}
    :local {shelf (Entity "feature" "the high shelf" #("shelf")
                    "A high shelf at the Price Rail.")
            paper (Entity "feature" "Mel's paper" #("paper" "sheet")
                    "A pale sheet of paper with a fold in it.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A pale, soft cloth.")
            mat (Entity "feature" "the small mat" #("mat")
                    "A small mat beside the dairy.")
            tray (Entity "feature" "the small tray" #("tray")
                    "A shallow tray with a raised edge.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand for a sheet of paper.")
            board (Entity "feature" "the low board" #("board")
                    "A flat board close to the ground.")}
    :fixtures [clip.id shelf paper cloth mat tray stand board]
    :open-holders {shelf "on" mat "on" tray "on" stand "on" board "on"}
    :aliases {lia.id #("lia") mel.id #("mel") cob.id #("cob")
              clip.id #("clip" "spring clip")}
    :answers {"where is the clip" clip-place
              "where is the paper" paper-place
              "where is the cloth" cloth-place
              "what did cob choose" cob-choice
              "what is the next try" next-try
              "what happened to the paper" mistake-state}
    :village v))

(setv common
  #("follow the paper with mel"
    "watch cobs choice with mel"
    "try the paper with mel"
    "settle the sheet with mel"
    "consider the clip with lia"
    "ask lia to fetch the clip"))

(setv high-route
  #("choose the stand with mel"
    "raise the sheet on stand"
    "test the height with mel"
    "smooth the corner with mel"
    "ask lia to lend the clip to mel"))

(setv low-route
  #("choose the board with mel"
    "spread the sheet on board"
    "fold cloth onto the tray"
    "test the space with mel"
    "ask lia to lend you the clip"))

(setv walkthroughs
  {"high-end" (+ common high-route)
   "low-end" (+ common low-route)})

(setv optional-common
  (+ common
     #("recall cobs choice with mel"
       "discuss the tear with mel"
       "discuss the spring with lia"
       "hear the wish from mel"
       "discuss the tray with lia")))

(setv optional-walkthroughs
  {"high-end" (+ optional-common high-route)
   "low-end" (+ optional-common low-route)})
