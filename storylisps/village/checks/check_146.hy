"The Errand in Two Voices, a Northmere trip for a basket that still has a job to do."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      nell (village.fact "nell-lake")
      finn-home (village.fact "northmere-25-dock-leaf")
      orla (village.fact "orla-finn")
      asha (village.fact "asha-finn")
      pond-home (village.fact "northmere-27-basin-edge")
      aled (village.fact "aled-pond")
      irma (village.fact "irma-pond")
      luka (village.fact "luka-pond")
      ross-home (village.fact "northmere-29-northmere-lane")
      kim (village.fact "kim-ross")
      mirror (village.one (nell.one "home") "street")
      dock (village.one finn-home.id "street")
      basin (village.one pond-home.id "street")
      lane (village.one ross-home.id "street")
      basket "irma-handle-basket"
      handle "kim-new-basket-handle"
      gauge "luka-paper-width-gauge"
      tray "kim-loan-carry-tray"
      pond-bench "pond-front-bench"
      kim-table "ross-gate-worktop")

(assert (= orla.id (asha.one "parent")))
(assert (= aled.id (luka.one "parent")))
(assert (= irma.id (aled.one "parent") (luka.one "grandparent")))
(assert (= [4 8 14] (lfor person [nell luka asha] (get person.fields "age"))))
(assert (= "postman" (get aled.fields "role")))
(assert (= "turner" (get kim.fields "role")))
(for [[house residents] [[finn-home [orla asha]] [pond-home [aled irma luka]] [ross-home [kim]]]
      person residents]
  (assert (= house.id (person.one "home")))
  (assert (in person.id (house.targets "residents"))))
(for [[street next-street] [[basin dock] [dock mirror] [mirror lane] [lane basin]]]
  (assert (in next-street.id (street.targets "joins"))))

(defn errand-answer [world]
  (cond
    (and (= (.get world.positions handle) basket) (= (.get world.positions basket) irma.id))
      "Kim fitted the new handle to Irma's basket. Luka tested it, and Asha carried it back with him."
    (= (.get world.positions tray) irma.id)
      "Kim lent Irma a tray. Luka left his gauge with Kim, so Irma could keep her basket working at home until the handle is ready."
    True "Luka is finding out what to bring so Kim can help."))

(setv ErrandTwoVoices
  (connected-story
    "The Errand in Two Voices" pond-home.id
    "You are Luka Pond at 27 Basin Edge. Irma's basket has a handle that twists when you pick it up. Kim can help at number 29. Irma also needs the basket while she sorts the cloths she brought in off the line. Aled says you could ask for a handle without being able to explain what kind, or you could take something along that shows the width."
    "Listen to both of them. Go with Asha and find out how to help Irma carry her cloths."
    {"test-new-handle" #("the-basket-back-in-one-piece" "Irma opens one hand against the new handle. It sits the way Luka said it would when the basket is level.")
     "test-loan-tray" #("the-width-stays-with-kim" "You carry one layer of cloths in the loan tray. Irma turns the old basket to reach the rest without lifting it.")}
    #((Beat "heard-aled" "ask-for-clear-errand" aled.id
         "Aled says the number twice, the way he does when a house name is easy to mix up. “Tell Kim the handle twists at the rim. If we take the whole basket, they'll see it. If it stays here, we need to take the distance between the two ends, not just a piece of paper that says 'loose'.”"
         "Aled told Luka to give the address and carry either the basket or a measurement that Kim could use."
         :pattern "ask ?thing what to tell kim")
      (Beat "heard-irma" "ask-what-must-stay" irma.id
         "Irma rests the basket on the bench and turns it until the loose side faces you. “I need somewhere to set the cloths while they cool off. I can leave them here a little while if the basket comes straight back. If Kim has to keep it, ask whether I can borrow something shallow.”"
         "Irma can spare the basket for a short fitting. She needs a shallow carrier if the work takes longer."
         :after #("heard-aled") :reveal #(#(basket pond-bench)) :pattern "ask ?thing how long the basket can go")
      (Beat "asked-orla" "arrange-company" orla.id
         "At 25 Dock Leaf, Orla says Asha can walk with you round the loop. “Go as far as each person's gate before you explain what you want. If the basket's awkward when you bring it back, ask Asha to take the other side. She doesn't need to answer for you.”"
         "Orla agreed to lend Asha's company. Luka will explain the problem."
         :after #("heard-irma") :reveal #(#(asha.id pond-home.id)) :pattern "ask ?thing about walking the errand")
      (Beat "got-a-gauge" "learn-fit-mark" asha.id
         "Asha meets you at Irma's bench with a strip of stiff scrap. You set one end against one place the handle meets the rim. She holds the strip still while you fold the other end at the far place. “Now you've got the width even if the basket stays with Irma.” She waits while you check the fold a second time."
         "Luka folded a gauge for the distance between the two ends of the handle."
         :after #("asked-orla") :reveal #(#(gauge "pack") #(asha.id mirror.id))
         :pattern "make a width gauge with ?thing")
      (Beat "heard-nell" "check-child-grip" nell.id
         "At Mirror Turn, Nell stands beside Bryn's gate and hears you say 'handle'. She makes her hands wide apart in the air. “Can I use two hands?” You tell her how one end tips. She puts both imaginary hands under her imaginary basket. Asha says two hands under the base would work if Kim lends a tray."
         "Nell suggested supporting the short load from underneath, a way Luka could carry a tray."
         :after #("got-a-gauge") :reveal #(#(asha.id lane.id)) :pattern "show ?thing how the basket tips")
      (Beat "heard-kim" "ask-for-fit" kim.id
         "At 29 Northmere Lane, you tell Kim where the handle twists. They open your folded gauge to check which end is which. “That will give me a width for later. Bring the basket back here and I can see if a spare handle fits it now. Or I can keep this strip and lend Irma the shallow tray while I make a handle to the marks.”"
         "Kim can fit a spare handle to the basket or keep the gauge and lend a tray while making one later."
         :after #("heard-nell") :carry #(gauge) :pattern "show the two handle marks to ?thing")
      (Beat "fetched-basket" "choose-basket" irma.id
         "You go back for the basket. Irma lays the cloths straight across the bench while you and Asha take one side each. “Right there and back,” Asha says. You tell Irma you're going to ask Kim how to check it with an empty load first."
         "Irma let the basket go for an immediate fitting. Luka and Asha took it empty."
         :after #("heard-kim") :group "errand-method" :reveal #(#(basket "pack") #(asha.id lane.id))
         :pattern "ask ?thing to spare the basket")
      (Beat "fitted-handle" "fit-basket" kim.id
         "Kim tries the spare handle against the rim and fits it into the two places on the basket. They ask you to lift it just off the worktop. It tips when you grip too close to one end, then settles when you move to the middle. Asha brings her hands back to the sides for the walk home."
         "Kim fitted the handle and showed Luka how to test the empty basket's balance."
         :after #("fetched-basket") :carry #(basket) :reveal #(#(handle basket))
         :pattern "test the fitted handle with ?thing")
      (Beat "test-new-handle" "bring-repaired-basket" irma.id
         "Back at Basin Edge, you set the basket where Irma can reach it and show her where you held the handle. She puts in one folded cloth, tries it, and then puts in the rest. Asha says the basket stayed level all the way back. You fold the paper gauge the way it was when you checked it."
         "Irma has her repaired basket and Luka can show the balanced grip."
         :after #("fitted-handle") :carry #(basket) :reveal #(#(basket irma.id) #(asha.id basin.id))
         :pattern "bring the fitted basket to ?thing")
      (Beat "borrowed-shallow-tray" "choose-tray" kim.id
         "You give Kim the gauge and take the shallow tray. They show you where each hand goes under its short ends. Asha leaves the tray in your hands and walks beside you. Back at the turn, you're the one who says to stop before changing your grip."
         "Kim kept the gauge to make a handle later. Luka learned to grip and carry the loan tray."
         :after #("heard-kim") :group "errand-method" :carry #(gauge)
         :reveal #(#(gauge kim.id) #(tray "pack")) :pattern "ask ?thing for the shallow tray")
      (Beat "test-loan-tray" "use-loan-tray" irma.id
         "You set the tray down beside Irma's basket and show her that you can lift it from both short ends. She moves one layer of cloths onto it. You carry that layer without having to pull on the loose handle. Irma leaves the basket on the bench for sorting while Kim has the gauge."
         "The loan tray carries cloths right away. Irma keeps the basket at home until the handle is ready."
         :after #("borrowed-shallow-tray") :carry #(tray)
         :reveal #(#(tray irma.id) #(asha.id basin.id)) :pattern "show the tray to ?thing"))
    :rooms [pond-home.id basin.id dock.id mirror.id lane.id finn-home.id ross-home.id]
    :cast {aled.id pond-home.id irma.id pond-home.id orla.id dock.id asha.id dock.id nell.id mirror.id kim.id lane.id}
    :props {basket None gauge None tray None handle None pond-bench pond-home.id kim-table lane.id}
    :local {basket (Entity "item" "Irma's basket" #("basket") "The basket holds folded cloths, with or without the handle.")
            gauge (Entity "item" "the folded width gauge" #("gauge") "A paper strip whose folds show where the handle meets the rim.")
            tray (Entity "item" "Kim's shallow tray" #("tray") "A small tray that Luka can hold from both ends.")
            handle (Entity "item" "the new handle" #("handle") "A spare handle that fits Irma's basket.")
            pond-bench (Entity "feature" "Irma's bench" #("bench") "A steady place to keep the basket while sorting cloths.")
            kim-table (Entity "feature" "Kim's gate worktop" #("worktop") "A clean surface where Kim can fit the handle at the gate.")}
    :aliases {aled.id #("aled") irma.id #("irma") orla.id #("orla") asha.id #("asha") nell.id #("nell") kim.id #("kim")}
    :fixtures [basket handle tray]
    :closed [finn-home.id ross-home.id]
    :open-holders {pond-bench "on" kim-table "on" basket "on"}
    :answers {"how did the basket errand finish" errand-answer
              "where is the basket" (fn [world] (at-item world basket))
              "where is the handle" (fn [world] (at-item world handle))
              "where is the gauge" (fn [world] (at-item world gauge))
              "where is the tray" (fn [world] (at-item world tray))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ErrandTwoVoices
    {"test-new-handle" [["How did the basket errand finish?" "Kim fitted the new handle"]
                        ["Where is the basket?" "Irma Pond has"]
                        ["Where is the handle?" "on Irma's basket"]
                        ["Where is the gauge?" "You're carrying"]
                        ["Where is the tray?" "haven't found"]]
     "test-loan-tray" [["How did the basket errand finish?" "Luka left his gauge with Kim"]
                       ["Where is the basket?" "on Irma's bench"]
                       ["Where is the handle?" "haven't found"]
                       ["Where is the gauge?" "Kim Ross has"]
                       ["Where is the tray?" "Irma Pond has"]]}))
