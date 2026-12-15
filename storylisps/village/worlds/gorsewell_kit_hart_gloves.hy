"Kit finds that a familiar place does not keep everything still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "kit-hart-gloves")
      kit (v.fact "kit-hart")
      lou (v.fact "lou-hart")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-21-gorse-way")
      road (v.fact "gorse-way")
      tray "kit-glove-slide-tray"
      paper "kit-glove-slide-paper"
      cloth "kit-glove-slide-cloth"
      stone "kit-glove-slide-stone")

(assert (= (gloves.one "owner") kit.id))
(assert (= (gloves.attribute "base") "wool"))
(assert (and (gloves.allowed? "shift" kit.id) (gloves.allowed? "lend" kit.id)))
(assert (and (= (get kit.fields "pronouns") "he") (= (get lou.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in usha.id (lou.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("kit-hart-gloves" "kit-hart" "lou-hart"
                     "gorsewell-21-gorse-way" "gorse-way" "usha-patel"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn paper-place [w]
  (at-item w paper))

(defn prediction [w]
  (cond
    (in "test-paper" w.story)
      "You predicted that the paper would stay on the tray. It slid off when Usha let go."
    (in "predict-paper" w.story)
      "You predicted that the paper would stay on the tray. Usha has not let go yet."
    True "You haven't made a prediction about the paper yet."))

(defn glove-plan [w]
  (cond
    (in "tray-gloves" w.story)
      "Kit put his gloves on the tray and set the stone across their cuffs."
    (in "carry-gloves" w.story)
      "Kit picked up his gloves and is holding them."
    (in "choose-tray" w.story)
      "Kit chose the tray and stone. His gloves are still on the cloth."
    (in "choose-hand" w.story)
      "Kit chose to carry his gloves. They are still on the cloth."
    (in "rescue-gloves" w.story)
      "Kit put his gloves on the cloth while he considered what to do."
    (in "lay-gloves" w.story)
      "Kit put his gloves on the tray."
    (in "fetch-gloves" w.story)
      "Kit brought his gloves outside."
    True "Kit hasn't brought his gloves outside yet."))

(defn what-slid [w]
  (if (in "test-paper" w.story)
    "Usha's paper slid off the tray. The gloves did not slide off with it."
    "Nothing has been tested on the tray yet."))

(setv story-type
 (connected-story
  "The Tray That Tilted"
  road.id
  "A sheet of paper jumps from a tray and catches against Kit's boot—or so he thinks. It is only the tray's loose corner of cloth. Kit laughs, then stops: he has left his gloves inside. Lou is waiting on Gorse Way, and Usha has a sheet of paper in her hand. The tray rocks on the paving."
  "Help Kit find a place for his gloves after a small test goes wrong."
  {"hand-end" #("gloves-in-hand" "Kit keeps the gloves in his hand as he joins Lou.")
   "tray-end" #("gloves-on-tray" "The gloves rest on the tray, with the stone across their cuffs.")}
  #(
    (Beat "call-kit" "call-kit" kit.id
      "Kit bends to catch the corner, then sees it is part of the cloth under the tray. ‘I thought that was paper,’ he says, and gives it a little tug. The tray rocks. ‘Oh. My gloves are still on the hook.’ He wants warm hands, but he also wants to show you something before he puts them on."
      "Kit noticed his missing gloves."
      :pattern "ask ?thing about his hands")
    (Beat "fetch-gloves" "fetch-gloves" kit.id
      "Kit goes to his family's door and comes back with his small tan gloves. Their gray trim shows against his coat, and the wool has a faint smell of wood. ‘They were on the hook, where I left them,’ he says. Lou waits outside with you. Kit keeps the gloves in his own hand as he returns to the tray."
      "Kit brought his gloves from the house."
      :after #("call-kit") :reveal #(#(gloves.id kit.id))
      :pattern "invite ?thing to fetch his gloves")
    (Beat "lay-gloves" "lay-gloves" kit.id
      "Kit lays his gloves together on the tray. ‘I always put things here for a moment,’ he says. Lou bends to pull the cloth out from under one corner, but Kit says the tray looks level enough. Usha sets her paper beside the gloves. One end of the tray is a little higher than the other."
      "Kit placed his gloves and Usha placed her paper on the tray."
      :after #("fetch-gloves") :reveal #(#(gloves.id tray) #(paper tray))
      :pattern "watch ?thing set out the gloves")
    (Beat "predict-paper" "predict-paper" lou.id
      "Lou points at the paper without touching it. ‘Will that stay if Usha lets go?’ You predict that it will. Kit agrees at once: ‘The gloves stayed.’ Usha keeps one finger on the paper's edge and looks from the higher end of the tray to the lower end. ‘Let's see,’ she says."
      "You predicted that the paper would stay on the tray."
      :after #("lay-gloves") :pattern "predict the paper will stay with ?thing")
    (Beat "test-paper" "test-paper" usha.id
      "Usha lifts her finger. The paper slips down the tray, catches a little air, and lands by Kit's boot. The gloves remain where Kit put them. ‘I was wrong about the paper,’ you say. Kit watches the loose sheet rather than reaching for it. Usha smiles. ‘That was a useful guess,’ she says."
      "The paper slid from the tray onto the street."
      :after #("predict-paper") :reveal #(#(paper road.id))
      :pattern "ask ?thing to release the paper")
    (Beat "notice-tilt" "notice-tilt" kit.id
      "Kit crouches until his eyes are near the tray. ‘That corner is up,’ he says. ‘I looked at the gloves, not the tray.’ Lou presses the raised edge lightly; it rocks against the folded cloth. Kit had thought his usual place was ready. Now he can see why the paper moved, although the gloves stayed put."
      "Kit noticed the raised corner beneath the tray."
      :after #("test-paper") :pattern "show the raised corner to ?thing")
    (Beat "rescue-gloves" "rescue-gloves" kit.id
      "Kit picks up both gloves and sets them on the dry cloth beside the tray. The wool makes a soft sound against the cotton. ‘They didn't fall,’ he says, ‘but I don't want to guess again while I decide.’ Lou lets the tray settle. Usha leaves her paper where it landed for the moment."
      "Kit moved his gloves from the tray to the cloth."
      :after #("notice-tilt") :reveal #(#(gloves.id cloth))
      :pattern "suggest a pause to ?thing")
    (Beat "compare-plans" "compare-plans" kit.id
      "Kit holds up his empty hands. ‘I could carry them until we're ready. Or I could use the tray with that stone across the cuffs.’ Lou says the stone is small enough for Kit to lift. Usha watches the tray's high corner. Kit asks you which plan to try; the gloves remain on the cloth."
      "Kit offered two ways to keep his gloves nearby."
      :after #("rescue-gloves") :pattern "compare the plans with ?thing")
    (Beat "choose-hand" "choose-hand" kit.id
      "‘Carry them,’ you suggest. Kit nods. ‘Then I can feel them in my hand, even when I'm looking at something else.’ Lou says they can wait while he picks them up. Kit points at the gloves on the cloth; he has chosen what to do, but he has not moved them yet."
      "Kit chose to carry his gloves."
      :after #("compare-plans") :group "glove-plan"
      :pattern "choose carrying with ?thing")
    (Beat "carry-gloves" "carry-gloves" kit.id
      "Kit gathers the gloves from the cloth, one over the other, and holds their cuffs together. He lifts his hand to show Lou that neither glove is left behind. The cloth snaps flat again. ‘They feel light,’ he says. Usha's paper is still on the paving, a short step from his boot."
      "Kit picked up and holds his gloves."
      :after #("choose-hand") :reveal #(#(gloves.id kit.id))
      :pattern "ask ?thing to carry the gloves")
    (Beat "hand-check" "hand-check" lou.id
      "Lou asks Kit to take a slow step with the gloves in his hand. He does, and the two cuffs stay together. ‘Good,’ he says, though he keeps watching them. Lou moves alongside him. They want to set off with Kit, not hurry him while he is still checking his grip."
      "Kit checked his grip on the gloves."
      :after #("carry-gloves") :pattern "check the grip with ?thing")
    (Beat "hand-end" "hand-end" kit.id
      "Kit curls his fingers around the cuffs and joins Lou. ‘I can put them on when my hands get cold,’ he says. For now he holds the pair himself. Usha reaches down toward her paper, and Lou gives her room. The tray is empty of gloves, and the cloth lies beside it."
      "Kit leaves the gloves in his hand."
      :after #("hand-check") :pattern "finish the carrying plan with ?thing")
    (Beat "choose-tray" "choose-tray" kit.id
      "‘Try the stone,’ you suggest. Kit studies the tray, then nods. ‘I want my hands free for a bit.’ Usha points to the middle of the stone, where it can lie across both cuffs. Kit has chosen the tray plan; his gloves are still on the cloth and the stone is still on the paving."
      "Kit chose the tray and stone."
      :after #("compare-plans") :group "glove-plan"
      :pattern "choose the stone with ?thing")
    (Beat "tray-gloves" "tray-gloves" kit.id
      "Kit lifts the gloves from the cloth and lays them side by side on the tray. Then he places the small stone across both cuffs. It settles with a dull tap. The higher corner is still raised, but the gloves stay beneath the stone. ‘Now I can see both of them,’ Kit says."
      "Kit placed his gloves on the tray under the stone."
      :after #("choose-tray") :reveal #(#(gloves.id tray) #(stone tray))
      :pattern "ask ?thing to set the stone")
    (Beat "tray-check" "tray-check" usha.id
      "Usha looks along the tray without touching Kit's gloves. Both cuffs show on either side of the stone. ‘I can see the pair,’ she says. Kit leans down beside her and checks too. Lou gives the raised corner a glance but leaves it alone; the tray, stone, and gloves remain where Kit set them."
      "Kit and Usha checked the visible cuffs."
      :after #("tray-gloves") :pattern "check the cuffs with ?thing")
    (Beat "tray-end" "tray-end" kit.id
      "Kit opens and closes his free hands. ‘I'll put them on in a moment,’ he says. For now the tan gloves stay on the tray with the stone across their gray cuffs. Lou stands beside him while Usha reaches toward her paper. Kit can see the gloves without having to hold them."
      "Kit leaves the gloves on the tray beneath the stone."
      :after #("tray-check") :pattern "finish the tray plan with ?thing")
    (Beat "paper-story" "paper-story" usha.id
      "‘I held the paper at the high end,’ Usha says. ‘Once I let go, it went down before the air caught it.’ She gives a low laugh. ‘I thought it might move, but I didn't know how far.’ She points to the paving where it landed, distinguishing that moment from wherever the paper may be now."
      "Usha described how the paper moved."
      :after #("test-paper") :pattern "ask ?thing about the sliding paper")
    (Beat "hook-story" "hook-story" lou.id
      "Lou recalls Kit coming back through the door with the gloves. ‘He found them on his hook,’ they say. ‘He knows where to look there. This tray is another matter.’ Kit gives them a quick smile. Lou does not say the gloves are still on the hook, or guess where Kit will choose to leave them."
      "Lou remembered where Kit found his gloves."
      :after #("fetch-gloves") :pattern "ask ?thing about the hook")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {kit.id road.id lou.id road.id usha.id road.id}
  :props {gloves.id home.id tray road.id paper None cloth road.id stone road.id}
  :local {tray (Entity "feature" "the small tray" #("tray")
                  "A small tray rests over a corner of cotton cloth.")
          paper (Entity "feature" "Usha's paper" #("paper" "sheet")
                   "A light sheet of paper belonging to Usha.")
          cloth (Entity "feature" "the cotton cloth" #("cloth")
                   "A piece of cotton cloth beside the tray.")
          stone (Entity "feature" "the small stone" #("stone")
                   "A small, flat stone.")}
  :details {gloves.id "Small tan wool gloves with gray trim."
            road.id "The paved way runs past Kit and Lou's home."}
  :aliases {kit.id #("kit") lou.id #("lou") usha.id #("usha")
            gloves.id #("gloves")}
  :fixtures [gloves.id tray paper cloth stone]
  :open-holders {tray "on" cloth "on"}
  :answers {"where are kits gloves" glove-place
            "where is ushas paper" paper-place
            "what did i predict" prediction
            "what is kits plan" glove-plan
            "what slid off the tray" what-slid}
  :village v))

(setv common
  #("ask kit about his hands"
    "invite kit to fetch his gloves"
    "watch kit set out the gloves"
    "predict the paper will stay with lou"
    "ask usha to release the paper"
    "show the raised corner to kit"
    "suggest a pause to kit"
    "compare the plans with kit"))

(setv walkthroughs
  {"hand-end" (+ common
     #("choose carrying with kit"
       "ask kit to carry the gloves"
       "check the grip with lou"
       "finish the carrying plan with kit"))
   "tray-end" (+ common
     #("choose the stone with kit"
       "ask kit to set the stone"
       "check the cuffs with usha"
       "finish the tray plan with kit"))})

(setv optional-walkthroughs
  {"hand-end" (+ common
     #("ask lou about the hook"
       "ask usha about the sliding paper"
       "choose carrying with kit"
       "ask kit to carry the gloves"
       "check the grip with lou"
       "finish the carrying plan with kit"))
   "tray-end" (+ common
     #("ask lou about the hook"
       "choose the stone with kit"
       "ask kit to set the stone"
       "ask usha about the sliding paper"
       "check the cuffs with usha"
       "finish the tray plan with kit"))})
