"The Pocket Labels, a Faris and Rana episode about two kinds of animal attention."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      faris (village.fact "faris-moss")
      rana (village.fact "rana-moss")
      reem (village.one faris.id "parent")
      home (village.one faris.id "home")
      satchel (village.fact "faris-moss-satchel")
      gloves (village.fact "faris-moss-gloves")
      hat (village.fact "faris-moss-rain-hat")
      labels (village.fact "rana-moss-plant-labels")
      little-hat (village.fact "rana-moss-rain-hat")
      tin (village.fact "rana-moss-pocket-tin")
      little-bag (village.fact "rana-moss-satchel")
      clack (village.fact "eastgate-clack")
      scoop (village.fact "eastgate-clack-feed-scoop")
      wolf (village.fact "eastgate-wolf")
      enzo (village.one clack.id "owner")
      lane (village.one enzo.id "home")
      avenue (village.one home.id "street")
      market (village.one lane.id "street")
      gate "lane-path-gate"
      run "lane-covered-run"
      dog-mat "lane-dog-mat"
      planter "lane-herb-planter"
      moss-pots "moss-herb-pots"
      step "moss-front-step")

(assert (= home.id (rana.one "home")))
(assert (in reem.id (rana.targets "parent")))
(for [[owner things] [[faris [satchel gloves hat]] [rana [labels little-hat tin little-bag]]]
      thing things]
  (assert (= home.id (get (village.initial-placement thing.id) 0)))
  (assert (= owner.id (thing.one "owner")))
  (assert (thing.allowed? "shift" owner.id)))
(assert (= enzo.id (wolf.one "owner") (scoop.one "owner")))
(assert (= lane.id (wolf.one "home") (clack.one "home")))
(assert (= clack.id (scoop.one "used-with")))
(assert (= (village.initial-placement scoop.id) #(lane.id "shelf")))
(assert (scoop.allowed? "shift" enzo.id))
(assert (= "rattle" (clack.attribute "cue" "baseline")))
(assert (= "sit" (wolf.attribute "cue" "baseline")))
(assert (in market.id (avenue.targets "joins")))

(defn plan-answer [world]
  (cond
    (= (.get world.positions labels.id) planter)
      "The labels name the herbs at Enzo's gate. Clack is feeding and Wolf is waiting on its mat."
    (= (.get world.positions labels.id) moss-pots)
      "Rana labeled her own pots on East Avenue. Enzo and Wolf joined you there after Clack was fed."
    True "The labels have not gone into the pots yet."))

(setv PocketLabels
  (connected-story
    "The Pocket Labels" home.id
    "You are Faris Moss. Your sister Rana has left her red wooden plant labels beside your bigger satchel. Two of Enzo's herb pots need names, and Reem says you can go over together to see how to tell them apart. Rain is running off the side of the step. Rana says she needs her hat because the labels need theirs."
    "Help Rana keep her labels dry, then find somewhere she can put them out without making either of Enzo's animals rush the gate."
    {"label-lane-pots" #("names-at-the-gate" "The rain dots the letters Rana chose. Enzo stands back so she can look at both names in the pots together.")
     "label-moss-pots" #("names-on-east-avenue" "Rana reads her labels to Wolf. The dog looks first at one hand and then the other until Enzo says sit.")}
    #((Beat "kit-on" "prepare-outside" reem.id
         "You put on your own rain hat and tuck your wool gloves into the big satchel until you need them. Reem helps Rana find the front of her hat while Rana puts her own smaller satchel on backwards. “I can see it this way,” Rana says. Reem leaves it like that."
         "Faris is wearing his hat and carrying his gloves. Rana has her own hat and bag."
         :reveal #(#(hat.id "pack") #(satchel.id "pack") #(gloves.id satchel.id)
                   #(little-hat.id rana.id) #(little-bag.id rana.id))
         :pattern "get ready to go out with ?thing")
      (Beat "labels-in-tin" "pack-labels" rana.id
         "You hold the little satchel open so Rana can put her labels away. She presses the two wooden ends into her pocket tin and snaps it shut. “Hats on,” she tells it. The labels click as the tin goes down into the bag."
         "Rana packed her plant labels in her pocket tin inside her small satchel."
         :after #("kit-on") :reveal #(#(labels.id tin.id) #(tin.id little-bag.id))
         :pattern "help ?thing pack the labels")
      (Beat "heard-clack" "check-rattle" enzo.id
         "At 23 Market Walk, Rana shakes her bag to show Enzo which pocket the labels are in. Clack takes a quick step toward the gate. Enzo holds up the old tin scoop. “I rattle a bit of grain in this when I want Clack to come into the covered run. You've got nearly the same noise there.” He keeps hold of the scoop while the hen watches."
         "Rana's loose labels sound like Clack's feeding cue. Enzo is holding the scoop."
         :after #("labels-in-tin")
         :reveal #(#(scoop.id enzo.id) #(reem.id market.id) #(rana.id market.id) #(clack.id gate))
         :pattern "ask ?thing why clack came over")
      (Beat "saw-wolf-wait" "quiet-the-tin" gate
         "Wolf comes to the other side of the gate. Enzo says sit once. The dog looks up at his face and sits, still looking. You fold your gloves around the pocket tin in Rana's satchel and ask her to shake it again. There is hardly a tap. “Can we plant them where the dog can see?” Rana asks. Enzo can feed Clack now and settle Wolf on its mat while you label his pots, or you can label the pots at home until he finishes and comes over with Wolf."
         "Faris muffled the tin with his own gloves. Clack follows the rattle and Wolf follows Enzo's sit cue."
         :after #("heard-clack") :reveal #(#(gloves.id little-bag.id) #(wolf.id gate))
         :pattern "try the muffled tin at ?thing")
      (Beat "ready-by-run" "ask-to-stay" enzo.id
         "Enzo draws Clack into the run with the scoop, closes its gate and shakes a little grain into the feed pan. He sends Wolf back to the mat inside. “I'll stay by the gate,” he says. “You can push the labels into those pots from there.” Reem takes the tin out of the little bag for Rana to open against the top of the planter."
         "Enzo fed Clack in the covered run and settled Wolf on its mat."
         :after #("saw-wolf-wait") :group "label-place"
         :reveal #(#(clack.id run) #(wolf.id dog-mat) #(scoop.id lane.id) #(tin.id planter))
         :pattern "ask ?thing to feed clack while you stay")
      (Beat "label-lane-pots" "plant-labels" planter
         "Rana pushes the first label in upside down. You hand her the second with the writing toward her, and she puts it in and straightens the first to match. Clack scratches once in the covered run. Rana clips the tin shut, waits, and smiles when the hen goes on scratching."
         "Rana labeled the Market Walk pots. Enzo put the scoop back and the tin is back in Rana's bag."
         :after #("ready-by-run") :reveal #(#(labels.id planter) #(tin.id little-bag.id))
         :pattern "put the labels in ?thing")
      (Beat "take-the-quiet-way" "head-home" enzo.id
         "You say you'll put the labels in your own pots while Enzo feeds Clack. He settles the hen in the covered run, rinses the scoop, and sets it back on the shelf. “I'll bring Wolf round later. Leave the little tin closed till you get there.” Reem walks back with you and Rana to the wider part of East Avenue."
         "Clack was fed at home. Reem and Rana took the quieter tin back to East Avenue."
         :after #("saw-wolf-wait") :group "label-place"
         :reveal #(#(clack.id run) #(scoop.id lane.id) #(reem.id avenue.id) #(rana.id avenue.id) #(wolf.id dog-mat))
         :pattern "ask ?thing to come round after feeding")
      (Beat "label-moss-pots" "plant-labels" moss-pots
         "At your own pots you take the damp gloves out and hang them over the side of your satchel. Rana matches one short label to each pot. Enzo comes up with Wolf, holding the dog at his heel while she points out the name she likes. The tin sits open on the step. No one expects anything to come running when she closes it."
         "Rana labeled the East Avenue pots. Enzo came for a short visit with Wolf after feeding Clack."
         :after #("take-the-quiet-way")
         :reveal #(#(labels.id moss-pots) #(tin.id step) #(gloves.id satchel.id)
                   #(enzo.id avenue.id) #(wolf.id enzo.id))
         :pattern "put the labels in ?thing"))
    :rooms [home.id lane.id avenue.id market.id]
    :cast {reem.id home.id rana.id home.id enzo.id market.id}
    :props {satchel.id None gloves.id None hat.id None labels.id None little-hat.id None tin.id None little-bag.id None
            clack.id lane.id wolf.id lane.id scoop.id None gate market.id run lane.id dog-mat lane.id
            planter market.id moss-pots avenue.id step avenue.id}
    :local {gate (Entity "feature" "the Lane path gate" #("gate") "You can see both animals from outside the gate.")
            run (Entity "feature" "the covered run" #("run") "Enzo can feed Clack inside it.")
            dog-mat (Entity "feature" "Wolf's mat" #("mat") "The dog's usual waiting place just inside.")
            planter (Entity "feature" "the Market Walk herb pots" #("Lane pots") "Two spots of bare earth beside the herbs.")
            moss-pots (Entity "feature" "the East Avenue herb pots" #("Moss pots") "Two pots under the Mosses' front window.")
            step (Entity "feature" "the Moss front step" #("step") "Dry nearest the door.")}
    :aliases {reem.id #("reem") rana.id #("rana") enzo.id #("enzo")}
    :fixtures [satchel.id gloves.id hat.id labels.id little-hat.id tin.id little-bag.id scoop.id]
    :closed [lane.id]
    :open-holders {planter "in" moss-pots "in" step "on" run "in" dog-mat "on" satchel.id "in" little-bag.id "in"}
    :answers {"what did rana decide" plan-answer
              "where are the labels" (fn [world] (at-item world labels.id True))
              "where is the tin" (fn [world] (at-item world tin.id))
              "where is clack" (fn [world] (at-item world clack.id))
              "where is wolf" (fn [world]
                (if (= (.get world.positions wolf.id) enzo.id)
                  "Wolf is with Enzo Lane on East Avenue."
                  (at-item world wolf.id)))
              "where is the scoop" (fn [world] (at-item world scoop.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PocketLabels
    {"label-lane-pots" [["What did Rana decide?" "labels name the herbs at Enzo's gate"]
                        ["Where are the labels?" "in the Market Walk herb pots"]
                        ["Where is the tin?" "in Rana's satchel"]
                        ["Where is Clack?" "in the covered run"]
                        ["Where is Wolf?" "on Wolf's mat"]
                        ["Where is the scoop?" "at 23 Market Walk"]]
     "label-moss-pots" [["What did Rana decide?" "labeled her own pots on East Avenue"]
                        ["Where are the labels?" "in the East Avenue herb pots"]
                        ["Where is the tin?" "on the Moss front step"]
                        ["Where is Clack?" "in the covered run"]
                        ["Where is Wolf?" "with Enzo Lane on East Avenue"]
                        ["Where is the scoop?" "at 23 Market Walk"]]}))
