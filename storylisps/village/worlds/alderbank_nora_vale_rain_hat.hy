"A leaf in Nora's rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "nora-vale-rain-hat")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      tray "hat-leaf-tray"
      board "hat-leaf-board"
      block "hat-leaf-block"
      cloth "hat-leaf-cloth"
      leaf "hat-leaf-piece"
      grate "hat-leaf-grate")

(assert (= (hat.one "owner") nora.id))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "blue")
             (hat.allowed? "shift" nora.id)
             (hat.allowed? "lend" nora.id)))
(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")))
(assert (in nora.id (kit.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("nora-vale-rain-hat" "nora-vale" "kit-vale"
                     "four-wren-lane" "wren-lane"))

(defn hat-place [w] (at-item w hat.id))
(defn leaf-place [w] (at-item w leaf))
(defn block-place [w] (at-item w block))
(defn cloth-place [w] (at-item w cloth))

(defn leaf-story [w]
  (cond
    (in "turn-leaf" w.story)
    "Nora lifted the leaf out while you held the cap open."
    (in "support-leaf" w.story)
    "You lifted the leaf out while Nora held the cap on the support."
    (in "shake" w.story)
    "Kit's quick shake failed. The leaf went farther into the seam."
    True
    "Nora has noticed something caught inside the cap, but has not shown it to you yet."))

(defn plan-story [w]
  (cond
    (in "support-finish" w.story)
    "The support is finished. Nora left her cap on the cloth for a moment."
    (in "turn-finish" w.story)
    "The turns are finished. Nora has her cap back."
    (in "return-cap" w.story)
    "Nora has her cap back after you held it open."
    (in "turn-leaf" w.story)
    "The leaf is out. Nora still needs her cap back."
    (in "lend-cap" w.story)
    "Nora lent you the cap so you can hold it open for her."
    (in "set-cap" w.story)
    "Nora set the cap on the cloth support."
    (in "spread-cloth" w.story)
    "The cloth is over the block; the cap has not been set on it."
    (in "place-block" w.story)
    "The block is on the tray; the cloth has not been spread over it."
    (in "choose-support" w.story)
    "You chose to make a support. Nothing has been moved for it yet."
    (in "choose-turns" w.story)
    "You chose to take turns. Nora has not lent the cap yet."
    (in "compare" w.story)
    "You can take turns holding the cap or make a support for it."
    True
    "Nora wants the leaf out without pulling at the seam."))

(setv story-type
 (connected-story
  "Nora's Hat and the Stubborn Leaf"
  street.id
  "A small leaf darts out of Nora's blue rain hat and lands at Kit's boot. Another bit is caught inside, close to the seam. Nora has brought the cap out from 4 Wren Lane and holds it in both hands. Kit has a tray, a small block and a cloth on the public path. A drain cover is only a short step away."
  "Help Nora get the leaf out of her rain hat, either by taking turns or by making a support."
  {"turn-finish" #("hat-back-with-nora"
                    "Nora has her cap back, and the leaf is on the tray.")
   "support-finish" #("hat-on-support"
                       "The cap rests on the cloth support, and the leaf is on the tray.")}
  #(
    (Beat "show" "show-cap" nora.id
     "Nora turns the cap so you can see its plain blue outside and gray trim. ‘I thought a quick wipe would do,’ she says in a low voice. ‘But there's something in the seam, and I don't want to pull the thread.’ Kit points to the tray. ‘We can use that. It has a good edge.’ Nora keeps hold of her hat."
     "Nora showed you the cap and the place that needs attention."
     :pattern "ask ?thing to show the cap")

    (Beat "shake" "try-shake" kit.id
     "‘Give it one good shake,’ Kit suggests. Nora tries, holding the cap over the tray. A dry leaf rattles, but instead of falling out, it slides farther into the seam. ‘Oh,’ Kit says. ‘I thought it was loose.’ Nora sets the cap on the tray and points to the leaf now showing at the edge. It hasn't come free."
     "The shake failed; Nora set the cap on the tray."
     :after #("show")
     :reveal #(#(hat.id tray) #(leaf hat.id))
     :pattern "try a quick shake with ?thing")

    (Beat "reach" "test-reach" nora.id
     "Nora spreads one side of the cap with her fingers. The leaf shows, then slips from sight when she reaches for it with the same hand. ‘I need one hand to keep this open and another to lift the leaf,’ she says. From the other side of the tray, you can reach the opening without leaning over the drain cover."
     "Nora found she needs another hand at the cap."
     :after #("shake")
     :pattern "test the reach with ?thing")

    (Beat "compare" "compare-ways" kit.id
     "Kit puts a finger beside the block, not on the cap. ‘You could hold the cap while Mum takes the leaf out. Then she can take it back.’ He touches the cloth. ‘Or we could put this over the block and rest the cap there. Then you could lift the leaf.’ Nora likes both ideas and asks you to choose."
     "Kit offered turns or a cloth support."
     :after #("reach")
     :pattern "compare the two ways with ?thing")

    (Beat "notice-grate" "notice-grate" kit.id
     "Kit crouches beside the tray and points along the path. The drain cover is close enough for a light leaf to reach if a gust takes it. ‘I didn't see that when I said to shake it,’ he admits. The tray has a raised edge on that side. He likes having somewhere for the leaf to land once it is free."
     "Kit noticed the drain cover and the tray's raised edge."
     :after #("shake")
     :pattern "study the grate with ?thing")

    (Beat "test-pad" "test-pad" kit.id
     "Kit folds his sleeve over his knuckles and presses it gently. ‘A soft top would stop the block pressing a hard line into the cap,’ he says. He opens his hand again. The sleeve snaps back, and he grins. He isn't using it as the support; the little cloth is there for that if you decide to make one."
     "Kit showed why a soft top could help."
     :after #("reach")
     :pattern "test a soft fold with ?thing")

    (Beat "hat-detail" "hear-hat" nora.id
     "‘It's light nylon,’ Nora says. ‘I wear it when rain is on the way. A wipe is enough for an ordinary mark.’ She runs a finger along her own sleeve to show the small movement she means. ‘I don't need a hard brush on the seam.’ Kit says the blue is easy to see against his pale cloth."
     "Nora described the cap and how she cares for it."
     :after #("show")
     :pattern "hear about the cap from ?thing")

    (Beat "mistake-detail" "hear-mistake" kit.id
     "Kit looks at his boots. ‘I heard the leaf move, so I thought shaking would send it straight out.’ He makes a little turn with his hand. ‘Instead it went the other way. I couldn't see the seam from where I stood.’ Nora answers, ‘You told us what you thought. Now we've seen what happened.’ Kit gives a short nod."
     "Kit explained why he suggested the shake."
     :after #("shake")
     :pattern "hear what surprised ?thing")

    (Beat "turns-detail" "hear-turns" nora.id
     "Nora shows you how wide she would like the edge held, using her fingers in the air. ‘Just enough for me to see the leaf. I'll do the lifting while you hold it, and then you can give the cap back.’ She smiles at Kit. ‘That way neither of us has to reach from the far side of the tray.’"
     "Nora described how taking turns could work."
     :after #("compare")
     :pattern "hear the holding idea from ?thing")

    (Beat "support-detail" "hear-support" kit.id
     "Kit holds his hands a little way apart. ‘The block could go at this end of the tray. The cloth could go over it, and the cap could sit on top.’ He turns his hands sideways. ‘The tray would catch the leaf. It doesn't need to stay on the block forever.’ Nora says the cloth feels soft enough."
     "Kit described the small support he has in mind."
     :after #("compare")
     :pattern "hear the support idea from ?thing")

    (Beat "choose-turns" "choose-turns" nora.id
     "You choose to take turns. Nora nods. ‘I'll lend you the cap, and you can hold the edge open while I work.’ Kit moves around to watch from the end of the tray. The cap is still where Nora set it; choosing the plan hasn't moved it. Nora waits for you to ask for the handover."
     "You chose to take turns; the cap remains on the tray."
     :after #("compare") :group "hat-plan"
     :pattern "choose turns with ?thing")

    (Beat "lend-cap" "lend-cap" nora.id
     "Nora picks up her cap from the tray and lends it to you. The nylon is light in your hands, and the round edge has a firm grip. ‘Keep it over the tray, please,’ she says. Kit watches the opening from the side, ready to tell you if he sees the leaf move. Nora keeps her own hands free."
     "Nora lent you her cap."
     :after #("choose-turns")
     :reveal #(#(hat.id "pack"))
     :pattern "ask ?thing to lend the cap")

    (Beat "turn-leaf" "hold-open" nora.id
     "You hold the cap open over the tray. Nora reaches into the seam with her fingertips, catches the leaf by its edge and lifts it clear. It lands with a tiny tick against the tray. Kit leans in. ‘It was folded in half!’ Nora lets the seam settle and waits for you to give her the cap back."
     "You held the cap while Nora lifted the leaf out."
     :after #("lend-cap") :carry #(hat.id)
     :reveal #(#(leaf tray))
     :pattern "hold the cap open for ?thing")

    (Beat "return-cap" "return-cap" nora.id
     "You hand the cap back. Nora takes it by the edge and turns it toward the light. The seam lies flat again, and the blue nylon makes a soft sound as she moves it. ‘That's better,’ she says. Kit points at the leaf on the tray. This time nobody has to guess whether it has come out."
     "You returned the cap to Nora."
     :after #("turn-leaf") :carry #(hat.id)
     :reveal #(#(hat.id nora.id))
     :pattern "return the cap to ?thing")

    (Beat "turn-finish" "finish-turns" kit.id
     "Kit holds the tray steady while Nora looks once more at the cap in her hand. ‘I like the bit where you held it and Mum had both hands free,’ he says. Nora gives him a quick smile. She keeps the cap with her; the little leaf remains on the tray, away from the drain cover."
     "Nora kept her cap after the turns."
     :after #("return-cap")
     :pattern "finish the turns with ?thing")

    (Beat "choose-support" "choose-support" kit.id
     "You choose to make the support. Kit smiles. ‘The block first, then the cloth,’ he says. Nora is willing to set her cap on it once it is ready. For now the cap stays on the tray, the block stays on the board, and the cloth stays beside it. Kit leaves the next move to you."
     "You chose to make a support; its pieces have not moved."
     :after #("compare") :group "hat-plan"
     :pattern "choose a support with ?thing")

    (Beat "place-block" "place-block" kit.id
     "You lift the small block from the board and set it at one end of the tray. There is room at the other end for Nora's cap. Kit presses the block with a fingertip; it stays flat instead of rocking. ‘Good,’ he says. ‘Now the hard edge needs its soft top.’ The cloth is still on the board."
     "You placed the block on the tray."
     :after #("choose-support")
     :reveal #(#(block tray))
     :pattern "set the block beside ?thing")

    (Beat "spread-cloth" "spread-cloth" kit.id
     "You lift the cloth from the board and spread it over the block. Kit smooths a fold at one end, leaving a soft place on top. ‘The cap won't have to sit against the wood,’ he says. The block stays on the tray, and Nora's cap remains beside it while she looks at the little support."
     "You spread the cloth over the block."
     :after #("place-block")
     :reveal #(#(cloth block))
     :pattern "spread the cloth with ?thing")

    (Beat "set-cap" "set-cap" nora.id
     "Nora picks up her cap and sets it on the cloth, opening upward. The block holds it above the tray, and the cloth keeps the firm edge from sliding on the wood. She steadies one side with her fingers. ‘Now you can reach the leaf from there,’ she says. Kit watches from the end without covering your light."
     "Nora set her cap on the cloth support."
     :after #("spread-cloth")
     :reveal #(#(hat.id cloth))
     :pattern "ask ?thing to set the cap")

    (Beat "support-leaf" "ease-leaf" kit.id
     "Nora holds the edge open while you ease the folded leaf from the seam. Kit points to a corner you can grip. The leaf comes free and drops onto the tray with a dry tick. ‘There it is,’ he says. You leave the cap on its soft support; Nora lets go once its edge has settled."
     "You lifted the leaf out while Nora held the supported cap."
     :after #("set-cap")
     :reveal #(#(leaf tray))
     :pattern "ease the leaf free with ?thing")

    (Beat "support-finish" "finish-support" nora.id
     "Nora leans close to the supported cap and looks along the seam. ‘I'll leave it here for a moment,’ she says. Kit sets his hands on his waist and looks at the block under the cloth. The leaf is still on the tray. The cap rests on the soft top, where Nora can pick it up when she is ready."
     "Nora left the cap on the support for a moment."
     :after #("support-leaf")
     :pattern "finish the support with ?thing")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {nora.id street.id kit.id street.id}
  :props {hat.id nora.id
          tray street.id
          board street.id
          block board
          cloth board
          leaf None
          grate street.id}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                      "A shallow tray with a raised edge.")
          board (Entity "feature" "the small board" #("board")
                       "A small board beside the tray.")
          block (Entity "feature" "the wooden block" #("block")
                       "A small, flat wooden block.")
          cloth (Entity "feature" "the soft cloth" #("cloth")
                       "A pale cloth, soft enough to fold.")
          leaf (Entity "feature" "the folded leaf" #("leaf")
                      "A small, dry leaf, folded in half.")
          grate (Entity "feature" "the drain grate" #("grate")
                       "A drain cover in the paved edge of the lane.")}
  :fixtures [hat.id tray board block cloth leaf grate]
  :open-holders {tray "on" board "on" block "on" cloth "on" hat.id "in"}
  :aliases {nora.id #("nora") kit.id #("kit") hat.id #("rain hat" "cap")}
  :answers {"where is the rain hat" hat-place
            "where is the leaf" leaf-place
            "where is the block" block-place
            "where is the cloth" cloth-place
            "what happened to the leaf" leaf-story
            "what is the plan" plan-story}
  :village v))

(setv common
 #("ask nora to show the cap"
   "where is the rain hat"
   "where is the leaf"
   "try a quick shake with kit"
   "where is the rain hat"
   "where is the leaf"
   "test the reach with nora"
   "compare the two ways with kit"
   "what is the plan"))

(setv turns
 #("choose turns with nora"
   "where is the rain hat"
   "what is the plan"
   "ask nora to lend the cap"
   "where is the rain hat"
   "where is the leaf"
   "hold the cap open for nora"
   "where is the leaf"
   "where is the rain hat"
   "return the cap to nora"
   "where is the rain hat"
   "finish the turns with kit"))

(setv support
 #("choose a support with kit"
   "where is the rain hat"
   "what is the plan"
   "where is the block"
   "set the block beside kit"
   "where is the block"
   "where is the cloth"
   "spread the cloth with kit"
   "where is the cloth"
   "where is the rain hat"
   "ask nora to set the cap"
   "where is the rain hat"
   "where is the leaf"
   "ease the leaf free with kit"
   "where is the leaf"
   "where is the rain hat"
   "finish the support with nora"))

(setv walkthroughs
 {"turn-finish" (+ common turns)
  "support-finish" (+ common support)})

(setv optional-walkthroughs
 {"turn-finish"
  (+ common
     #("study the grate with kit"
       "test a soft fold with kit"
       "hear about the cap from nora"
       "hear what surprised kit"
       "hear the holding idea from nora"
       "hear the support idea from kit")
     turns)
  "support-finish"
  (+ common
     #("hear about the cap from nora"
       "hear what surprised kit"
       "study the grate with kit"
       "test a soft fold with kit"
       "hear the holding idea from nora"
       "hear the support idea from kit")
     support)})
