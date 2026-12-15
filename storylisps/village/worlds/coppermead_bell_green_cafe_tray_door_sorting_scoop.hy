"Rain at the Cafe Porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "bell-green-cafe-tray-door-sorting-scoop")
      cafe (v.fact "bell-green-cafe")
      door (v.fact "bell-green-cafe-tray-door")
      road (v.fact "copper-way")
      ravi (v.fact "ravi-kaur")
      zaki (v.fact "zaki-ames")
      porch "porch-rain-shelter"
      landing "porch-rain-landing"
      patch "porch-rain-patch"
      upright "porch-rain-upright-place"
      shelf "porch-rain-shelf"
      crate "porch-rain-crate"
      tray "porch-rain-tray"
      box "porch-rain-box"
      paper "porch-rain-paper")

(assert (= (scoop.attribute "base") "wood"))
(assert (and (= (scoop.one "owner") cafe.id)
             (= (scoop.one "kept-at") door.id)))
(assert (and (scoop.allowed? "shift" ravi.id)
             (scoop.allowed? "lend" ravi.id)))
(assert (and (= (get (get door.slots "shelf") "access") "keeper")
             (in zaki.id (cafe.targets "workers"))))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get zaki.fields "pronouns") "he")
             (in "bell-green" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("bell-green-cafe-tray-door-sorting-scoop"
                     "bell-green-cafe" "bell-green-cafe-tray-door"
                     "copper-way" "ravi-kaur" "zaki-ames" "bell-green"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn paper-place [w]
  (at-item w paper))

(defn crate-place [w]
  (at-item w crate))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Ravi remembered that Zaki promised to ask him before borrowing the sorting scoop. Ravi can shift or lend it; he has not offered it to the visitor."
    "Ravi and Zaki haven't yet spoken to you about their promise."))

(defn plan-state [w]
  (cond
    (in "box-end" w.story) "The crate stands on end under the porch, and the paper is in the box on it."
    (in "tray-end" w.story) "The crate is on the landing, and the paper is on the tray under the porch."
    (in "box-paper" w.story) "Ravi put the paper in the box on the upright crate."
    (in "tray-paper" w.story) "Ravi put the paper back on the tray."
    (in "stand-crate" w.story) "The crate stands on end under the porch; the paper is still on the patch."
    (in "slide-crate" w.story) "The crate is on the landing; the paper is still on the patch."
    (in "choose-box" w.story) "You chose to stand the crate on end. It hasn't moved yet."
    (in "choose-tray" w.story) "You chose to slide the crate out. It hasn't moved yet."
    True "No plan has been chosen yet."))

(setv story-type
  (connected-story
    "Rain at the Cafe Porch" road.id
    "Rain hits the pavement outside Bell Green Cafe. Zaki catches a tray of thin paper flowers as a gust lifts one corner. Ravi reaches the little porch with him, but a broad crate fills the dry space. Zaki and Ravi want shelter; the paper flowers need it too."
    "Make room under the porch and protect the paper flowers."
    {"tray-end" #("flowers-on-tray" "The flowers rest on their tray under the porch; the crate is out on the landing.")
     "box-end" #("flowers-in-box" "The flowers rest in their box under the porch; the crate stands on end.")}
    #((Beat "hear-zaki" "hear-zaki" zaki.id
       "Zaki holds the tray level as another drop spots its edge. ‘These are for the cafe window,’ he says. ‘I cut them this morning, and the wet will make them stick together.’ Ravi looks at the crate under the porch. ‘There's room for both of us if we can deal with that,’ he says."
       "Zaki wants to keep his paper flowers dry."
       :pattern "hear the problem from ?thing")

      (Beat "remember-promise" "remember-promise" ravi.id
       "Ravi points through the cafe window toward the Tray Door. ‘There's a small wooden sorting scoop on the high shelf,’ he says. Zaki nods. ‘I promised to ask you before borrowing it. I nearly forgot.’ Ravi smiles. ‘Ask, and I'll see to it. First let's keep those flowers from blowing away.’"
       "Ravi and Zaki remembered their promise about the scoop."
       :after #("hear-zaki")
       :pattern "ask ?thing about the scoop")

      (Beat "spill-flowers" "spill-flowers" zaki.id
       "Zaki tries to turn the tray away from the rain. He tips it too far. The flowers slide together and fall onto a patch beside the porch; a few drops mark the pavement close by. ‘Oh, that's worse,’ he says. Ravi stops him from sweeping a hand over the thin paper and bending it."
       "Zaki tipped the tray and the flowers fell."
       :after #("remember-promise")
       :reveal #(#(paper patch))
       :pattern "steady the tray with ?thing")

      (Beat "bring-scoop" "bring-scoop" ravi.id
       "‘May we use the scoop?’ Zaki asks. Ravi goes inside to the high shelf and returns with it. The green wood is light, with a round edge. ‘I'll shift it and lift the flowers,’ he says. Zaki steps back to make room. The flowers are still on the patch, and the crate still fills the porch."
       "Ravi brought the scoop and will use it himself."
       :after #("spill-flowers")
       :reveal #(#(scoop.id ravi.id))
       :pattern "ask ?thing to bring the scoop")

      (Beat "weigh-plans" "weigh-plans" zaki.id
       "Zaki points to the clear landing beside the porch. ‘We could slide the crate out there and bring the tray in.’ Ravi touches the box on the crate. ‘Or stand the crate on end and use the box for the flowers.’ Zaki looks at you. ‘Either way, please help us make the room first.’"
       "Ravi and Zaki offered two ways to make room."
       :after #("bring-scoop")
       :pattern "weigh the plans with ?thing")

      (Beat "choose-tray" "choose-tray" zaki.id
       "You choose the landing and the tray. Zaki sets his hand on the tray to keep it level. ‘I'll bring this under the porch once there's room,’ he says. Ravi holds the scoop ready and watches the paper on the patch. The crate has not moved; you can see the landing beside it."
       "The landing and tray plan was chosen."
       :after #("weigh-plans") :group "porch-choice"
       :pattern "choose the tray plan with ?thing")

      (Beat "slide-crate" "slide-crate" crate
       "You slide the broad crate from the porch onto the landing. Its wooden base makes a low scrape on the paving. The box stays on top. Zaki steps into the space you have cleared, then backs out again with a smile. ‘There's room for two,’ he says. The flowers remain on the patch."
       "The crate was slid onto the landing."
       :after #("choose-tray")
       :reveal #(#(crate landing))
       :pattern "slide ?thing to the landing")

      (Beat "tray-paper" "tray-paper" ravi.id
       "Ravi slips the round edge of the scoop under the paper flowers. Zaki holds the tray close while Ravi lifts the flowers onto it, a little at a time. One has a wet mark, but its thin points are still there. Ravi lays the scoop on the tray beside the flowers, where both Zaki and Ravi can see it."
       "Ravi returned the flowers to the tray and set down the scoop."
       :after #("slide-crate")
       :reveal #(#(paper tray) #(scoop.id tray))
       :pattern "lift the flowers to the tray with ?thing")

      (Beat "tray-end" "tray-end" zaki.id
       "Zaki carries the tray under the porch and sets it down. Ravi and Zaki step in beside it, out of the rain. The crate and its box stay on the landing. ‘I'll leave the wet flower apart from the others,’ Zaki says. Ravi watches a drop run off the porch edge instead of onto the paper."
       "The tray, Zaki and Ravi reached the porch."
       :after #("tray-paper")
       :reveal #(#(tray porch) #(ravi.id porch) #(zaki.id porch))
       :pattern "shelter the tray with ?thing")

      (Beat "choose-box" "choose-box" ravi.id
       "You choose to stand the crate on end and use the box. Ravi studies the space above it. ‘That leaves the landing clear,’ he says. Zaki agrees to keep the box steady while you turn the crate. Ravi holds the scoop ready. The crate is still broadside under the porch; nobody has turned it yet."
       "The upright crate and box plan was chosen."
       :after #("weigh-plans") :group "porch-choice"
       :pattern "choose the box plan with ?thing")

      (Beat "stand-crate" "stand-crate" crate
       "Zaki lifts the empty box clear. You turn the crate onto its end at the side of the porch, and he puts the box back on top. Its narrow side takes up less of the dry space. ‘Good,’ Zaki says, pressing the box flat. The landing stays clear, and the flowers remain on the patch."
       "The crate was stood on end under the porch."
       :after #("choose-box")
       :reveal #(#(crate upright))
       :pattern "stand ?thing on end")

      (Beat "box-paper" "box-paper" ravi.id
       "Ravi slips the scoop under the flowers while Zaki holds the box near the patch. The round wooden edge lifts the thin paper without a hand pressing down on it. Ravi tips the flowers into the box; Zaki returns it to the crate. Ravi sets the scoop on the empty tray beside the porch."
       "Ravi put the flowers in the box and set the scoop on the tray."
       :after #("stand-crate")
       :reveal #(#(paper box) #(scoop.id tray))
       :pattern "lift the flowers to the box with ?thing")

      (Beat "box-end" "box-end" zaki.id
       "Zaki steps under the porch beside Ravi and looks into the box on the upright crate. The paper flowers sit below its rim, out of the rain. The tray and scoop remain outside, beside the clear landing. ‘I can sort the flowers here,’ he says. Ravi makes room for his elbow, and Zaki smiles."
       "Zaki and Ravi reached the porch; the flowers remain in the box."
       :after #("box-paper")
       :reveal #(#(ravi.id porch) #(zaki.id porch))
       :pattern "shelter the box with ?thing")

      (Beat "promise-detail" "promise-detail" ravi.id
       "Ravi remembers when Zaki first asked about the sorting scoop. ‘He didn't want to reach up to the shelf and find he'd taken something I needed,’ Ravi says. ‘So he promised to ask me first.’ He speaks quietly, but Zaki hears and calls back, ‘I did, and I'm glad you remembered.’"
       "Ravi explained the remembered promise."
       :after #("remember-promise")
       :pattern "ask ?thing about the promise")

      (Beat "flower-detail" "flower-detail" zaki.id
       "‘I cut each flower from a folded piece of paper,’ Zaki says. ‘If the points get wet and pressed together, the window won't look the way I planned.’ He shows you the little shape he makes with his fingers. ‘I thought turning the tray would help. I didn't allow for the slope.’"
       "Zaki described the flowers and his mistake."
       :after #("spill-flowers")
       :pattern "ask ?thing about the flowers")

      (Beat "scoop-detail" "scoop-detail" ravi.id
       "Ravi describes the sorting scoop: small, green, and made of wood, with a round edge. ‘It was ready on the high shelf at the Tray Door,’ he says. ‘I thought the edge might lift the paper without pressing the points flat.’ Zaki says he had been about to use his whole hand."
       "Ravi explained why he brought the scoop."
       :after #("bring-scoop")
       :pattern "ask ?thing why the scoop helps")

      (Beat "rain-detail" "rain-detail" zaki.id
       "Zaki looks toward the cafe window. ‘I wanted the flowers there before anyone came in,’ he says. ‘I brought them out to see their color in the light, and then the rain started.’ He laughs at his own timing. ‘Ravi only wanted a dry place to stand, and I gave him a puzzle.’"
       "Zaki explained why the flowers came outside."
       :after #("hear-zaki")
       :pattern "ask ?thing about the rain"))
    :rooms [road.id "bell-green"]
    :cast {ravi.id road.id zaki.id road.id}
    :props {scoop.id shelf porch road.id landing road.id patch road.id
            upright porch shelf None crate porch tray road.id box crate paper tray}
    :local {porch (Entity "feature" "the cafe porch" #("porch")
                          "A small porch outside Bell Green Cafe.")
            landing (Entity "feature" "the landing" #("landing")
                            "A clear place beside the porch.")
            patch (Entity "feature" "the patch" #("patch")
                          "A patch of pavement beside the porch.")
            upright (Entity "feature" "the upright place" #("upright place")
                            "A narrow space at the side of the porch.")
            shelf (Entity "feature" "the high shelf" #("shelf")
                          "The high shelf at the Tray Door.")
            crate (Entity "feature" "the crate" #("crate")
                          "A broad wooden crate.")
            tray (Entity "feature" "the flower tray" #("tray" "flower tray")
                         "A flat tray for the paper flowers.")
            box (Entity "feature" "the flower box" #("box" "flower box")
                        "A box with a low rim.")
            paper (Entity "feature" "the paper flowers" #("flowers" "paper flowers")
                          "Thin paper flowers with folded points.")}
    :fixtures [scoop.id porch landing patch upright shelf crate tray box paper]
    :open-holders {porch "in" landing "on" patch "on" upright "in"
                   crate "on" tray "on" box "in"}
    :aliases {ravi.id #("ravi") zaki.id #("zaki") scoop.id #("scoop")}
    :answers {"where is the scoop" scoop-place
              "where are the flowers" paper-place
              "where is the crate" crate-place
              "what was the promise" promise-state
              "what is the plan" plan-state}
    :village v))

(setv common #("hear the problem from zaki"
               "ask ravi about the scoop"
               "steady the tray with zaki"
               "ask ravi to bring the scoop"
               "weigh the plans with zaki")
      tray-route #("choose the tray plan with zaki"
                   "slide crate to the landing"
                   "lift the flowers to the tray with ravi"
                   "shelter the tray with zaki")
      box-route #("choose the box plan with ravi"
                  "stand crate on end"
                  "lift the flowers to the box with ravi"
                  "shelter the box with zaki"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "box-end" (+ common box-route)})

(setv optional-common
  #("hear the problem from zaki"
    "ask zaki about the rain"
    "ask ravi about the scoop"
    "ask ravi about the promise"
    "steady the tray with zaki"
    "ask zaki about the flowers"
    "ask ravi to bring the scoop"
    "ask ravi why the scoop helps"
    "weigh the plans with zaki"))

(setv optional-walkthroughs
  {"tray-end" (+ optional-common tray-route)
   "box-end" (+ optional-common box-route)})
