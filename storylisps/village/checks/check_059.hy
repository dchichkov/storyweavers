"The Eastgate Plan, a small delivery round with one copy of the afternoon plan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      moss (village.fact "eastgate-21-east-avenue")
      lane (village.fact "eastgate-23-market-walk")
      kent (village.fact "eastgate-25-milk-row")
      reem (village.fact "reem-moss")
      faris (village.fact "faris-moss")
      rana (village.fact "rana-moss")
      enzo (village.fact "enzo-lane")
      ciro (village.fact "ciro-lane")
      lia (village.fact "lia-kent")
      mel (village.fact "mel-kent")
      avenue (village.one moss.id "street")
      market (village.one lane.id "street")
      milk (village.one kent.id "street")
      plan "faris-afternoon-plan"
      box "extra-snack-box"
      sleeves "snack-sleeves"
      table "moss-path-table"
      lane-step "lane-front-step"
      kent-step "kent-front-step")

(for [[house grown children] [[moss reem [faris rana]] [lane enzo [ciro]] [kent lia [mel]]]]
  (assert (= house.id (grown.one "home")))
  (assert (= "family" (get house.fields "access")))
  (for [child children]
    (assert (= house.id (child.one "home")))
    (assert (in grown.id (child.targets "parent")))
    (assert (in child.id (house.targets "residents")))))
(assert (= [7 3 15 13] (lfor child [faris rana ciro mel] (get child.fields "age"))))
(assert (= "nurse" (get lia.fields "role")))
(assert (and (in market.id (avenue.targets "joins")) (in milk.id (market.targets "joins"))))

(defn plan-answer [world]
  (cond
    (= (.get world.positions plan) table)
      "The neighbors can stop by 21 East Avenue together. The big snack box is on the path table."
    (= (.get world.positions plan) mel.id)
      "Mel has the plan for a shorter hand-delivery round. The big snack box went to Lia for her shift."
    True "Faris is still deciding how to run the snack round."))

(setv EastgatePlan
  (connected-story
    "The Eastgate Plan" moss.id
    "You are Faris Moss, seven, and you made the plan with the big numbers. You want the neighbors to bring whatever they would eat for their own afternoon snack, then have a little of yours if they like. Reem helped you pack the apple pieces and the crackers. Rana has counted the crackers through the lid twice. According to your plan, everyone is supposed to eat at the same time."
    "Find somewhere to put the snack box. Decide what to do about the people who need to eat at a different time."
    {"run-table" #("a-table-on-east-avenue" "Rana puts one crumb neatly in the middle of her own plate. Mel sets their bag down and finally takes both arms out of the straps.")
     "run-round" #("snacks-at-the-steps" "The house numbers are bigger than the ones on your plan. From the pavement, you can still watch Mel follow the arrows you drew.")}
    #((Beat "planned-the-round" "check-plan" reem.id
         "Reem runs her finger along your plan. “You can show that to the others. Let's ask where they really have room. We'll walk together and I'll watch Rana if you want to go up to a step.” She puts the snack box in a bag she can carry to the door after you've decided."
         "Reem agreed to accompany Faris. The snack box awaits a choice of delivery."
         :reveal #(#(plan "pack") #(box reem.id)) :pattern "go through the plan with ?thing")
      (Beat "heard-rana" "point-out-share" rana.id
         "Rana presses a small palm flat on your plan. “I got a plate. This plate.” She points at the circle you drew for the table. You add four small lines to make it look more like her plate with the ridged edge, then fold that bit of the plan out where she can see it."
         "Rana wants a place at mealtime. Faris marked her plate."
         :after #("planned-the-round") :carry #(plan) :pattern "show ?thing her place")
      (Beat "checked-lane" "ask-front-space" enzo.id
         "Enzo comes to the front step at 23 Market Walk with one shoe on. He looks past you at the gate. “I'm wheeling my bike out in five minutes,” he says. “If you set a table in here, I'll brush everything off it with my sleeve on the way past. I could come to your table after, or take something from your hand now.”"
         "Enzo needs a clear path at 23 Market Walk. He can come later or take a small hand delivery."
         :after #("heard-rana") :reveal #(#(reem.id market.id) #(rana.id market.id))
         :pattern "ask ?thing about a table")
      (Beat "heard-ciro" "ask-small-help" ciro.id
         "Ciro appears behind him. “I've got part of a talk to practice before I eat. I can cut the extra paper into sleeves for you. That'd make one cracker a lot easier to carry than a plate.” He folds up a handful and shows you how to keep a cracker in the first one for Rana."
         "Ciro prepared paper sleeves for small portions without having to join at a fixed time."
         :after #("checked-lane") :reveal #(#(sleeves "pack"))
         :pattern "ask ?thing about wrapping the crackers")
      (Beat "heard-lia" "ask-shift" lia.id
         "At 25 Milk Row, Lia is flattening her work bag against her leg to check whether there's room. “I can put a box in this and eat on my break. At half past, when you'd have your table out, I'll be on my way in.” She shows you the flat space between her bag and the slim stripe along one side, about the width of your snack box."
         "Lia can carry the large snack box for her shift, and cannot come to a table this afternoon."
         :after #("heard-ciro") :reveal #(#(reem.id milk.id) #(rana.id milk.id))
         :pattern "ask ?thing when she can eat")
      (Beat "heard-mel" "ask-mel-plan" mel.id
         "Mel sets their bag on the step. “I can do the round with your drawing if you leave names on it. If we're having it all together, can I actually sit down first?” You can take the tray home and let whoever can come have second helpings, or give Lia the packed box and send the rest round in Ciro's paper sleeves."
         "Mel offered to help deliver the small portions or sit with the people who can attend."
         :after #("heard-lia") :carry #(plan) :pattern "show ?thing the two plans")
      (Beat "bring-group-home" "choose-table" mel.id
         "You tell Mel to come over after they drop their bag indoors. Reem waits at the end of the road with Rana and the box. “We can tuck that little table against our side wall,” she says. You leave Lia a folded sleeve with her name on it before heading home."
         "Mel will join the table later. Lia has one small share to take to work."
         :after #("heard-mel") :group "snack-setup"
         :reveal #(#(mel.id avenue.id) #(reem.id avenue.id) #(rana.id avenue.id))
         :pattern "ask ?thing to come to the table")
      (Beat "run-table" "put-out-box" table
         "Reem fits the table against the wall at 21 East Avenue with enough room for someone to walk by. You put your plan out beside the big box. Rana takes her place before the apple pieces reach the table. Enzo comes up and says he can stay for one cracker, then takes another and talks to Mel for longer than that."
         "The box and plan are at the shared table. Mel, Enzo, and Rana have places together."
         :after #("bring-group-home") :carry #(plan)
         :reveal #(#(plan table) #(box table) #(sleeves table) #(enzo.id avenue.id))
         :pattern "set up the afternoon snack at ?thing")
      (Beat "pack-for-lia" "choose-round" lia.id
         "You ask Lia to take the big box. Reem hands it over by the path. Lia fits it flat into the space she showed you and thanks you for finding something she can eat whenever her break comes. On your plan you draw round the number 25 so you remember whose box to ask for tomorrow."
         "Lia has the large box for later. Reem kept a few small wrapped portions available for the steps."
         :after #("heard-mel") :group "snack-setup" :reveal #(#(box lia.id))
         :pattern "give the big box to ?thing")
      (Beat "run-round" "hand-off-plan" mel.id
         "You write Enzo's name next to number 23, where there's enough room to hand him a sleeve without waiting at the gate. Mel takes the plan and the small sleeves. Reem opens Ciro's first fold for Rana. “Mine is going to my mouth,” Rana says, and you tell Mel to cross her off the list."
         "Mel has the hand-delivery plan. Lia keeps the big box and Rana ate her share at the step."
         :after #("pack-for-lia") :carry #(plan sleeves) :reveal #(#(plan mel.id) #(sleeves mel.id))
         :pattern "give the delivery plan to ?thing"))
    :rooms [moss.id lane.id kent.id avenue.id market.id milk.id]
    :cast {reem.id moss.id rana.id moss.id enzo.id market.id ciro.id market.id lia.id milk.id mel.id milk.id}
    :props {plan None box None sleeves None table avenue.id lane-step market.id kent-step milk.id}
    :local {plan (Entity "item" "the snack plan" #("plan") "A drawing with three street names, big numbers, and one particularly important plate.")
            box (Entity "item" "the big snack box" #("box") "A box of apple pieces and crackers with room under its lid.")
            sleeves (Entity "item" "the stack of paper sleeves" #("sleeves") "Ciro folded each one at the bottom to catch crumbs.")
            table (Entity "feature" "the Moss path table" #("table") "A small table set right back from the pavement.")
            lane-step (Entity "feature" "the step at 23 Market Walk" #("Lane step") "At the gate you can leave enough room for Enzo's bike.")
            kent-step (Entity "feature" "the step at 25 Milk Row" #("Kent step") "A dry spot inside the gate where Mel can leave the bag for a minute.")}
    :details {avenue.id "The moss on the wall ends at number 21. A little table can stand against the wall there."
              market.id "Enzo and Ciro have come forward to the gate at 23 Market Walk."
              milk.id "Lia and Mel are near the front step at 25 Milk Row."}
    :aliases {reem.id #("reem") rana.id #("rana") enzo.id #("enzo") ciro.id #("ciro") lia.id #("lia") mel.id #("mel")}
    :fixtures [box]
    :closed [lane.id kent.id]
    :open-holders {table "on"}
    :answers {"what is the plan now" plan-answer
              "where is the box" (fn [world] (at-item world box))
              "where is the plan" (fn [world] (at-item world plan))
              "where are the sleeves" (fn [world] (at-item world sleeves))
              "where is rana" (fn [world] (at-item world rana.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check EastgatePlan
    {"run-table" [["What is the plan now?" "stop by 21 East Avenue together"]
                  ["Where is the box?" "on the Moss path table"]
                  ["Where is the plan?" "on the Moss path table"]
                  ["Where are the sleeves?" "on the Moss path table"]
                  ["Where is Rana?" "at East Avenue"]]
     "run-round" [["What is the plan now?" "shorter hand-delivery round"]
                  ["Where is the box?" "Lia Kent has"]
                  ["Where is the plan?" "Mel Kent has"]
                  ["Where are the sleeves?" "Mel Kent has"]
                  ["Where is Rana?" "at Milk Row"]]}))
