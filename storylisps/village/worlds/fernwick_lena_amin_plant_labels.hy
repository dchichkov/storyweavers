"An outdoor joke gives Lena's plant labels a new job."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      labels (v.fact "lena-amin-plant-labels")
      lena (v.fact "lena-amin")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road"))

(assert (= (labels.one "owner") lena.id))
(assert (and (= (labels.attribute "base") "wood")
             (= (labels.attribute "form") "set")
             (= (labels.attribute "loan") "ask")))
(assert (and (labels.allowed? "lend" lena.id)
             (labels.allowed? "shift" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")
             (in sam.id (hal.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in "cress-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("lena-amin-plant-labels" "lena-amin" "sam-flint"
                     "hal-amin" "fernwick-21-fern-road" "fern-road")
      tray "labels-prank-tray"
      left "labels-prank-left"
      right "labels-prank-right"
      mat "labels-prank-mat"
      box "labels-prank-box"
      small "labels-prank-small"
      large "labels-prank-large"
      sign "labels-prank-sign")

(defn labels-place [w] (at-item w labels.id))

(defn washers-place [w]
  (+ (at-item w small) " " (at-item w large)))

(defn mistake-state [w]
  (if (in "tumble" w.story)
    "Sam tipped the tray with a laugh. The two sets of washers slid together into the left side; Sam noticed that they had mixed them."
    "Sam has not tipped the tray. The two sets of washers are still in separate sides."))

(defn loan-state [w]
  (cond
    (in "lend" w.story)
    "Lena lent the labels for this job outside. She wants them back clean when Sam has finished."
    (in "ask-loan" w.story)
    "Lena is willing to lend the labels for this job, but she has not set them out yet."
    True
    "Lena has not yet agreed to lend her labels."))

(defn test-state [w]
  (if (in "test-labels" w.story)
    "The labels stood together across the tray when Lena tried them. Their rounded edges did not catch on the tray."
    "Lena has not yet tried the labels against the tray."))

(defn plan-state [w]
  (cond
    (in "sort-box" w.story)
    "The larger washers are on the labels on the box. The smaller washers remain in the tray."
    (in "set-box" w.story)
    "The labels are on the box, ready to hold the larger washers. The washers have not yet been separated."
    (in "choose-box" w.story)
    "Sam and Lena chose the box as a raised place; the labels have not yet been moved there."
    (in "sort-tray" w.story)
    "The two sets are in separate sides of the tray, with the labels between them."
    (in "set-divider" w.story)
    "The labels are in the tray as a divider. The washers have not yet been separated."
    (in "choose-tray" w.story)
    "Sam and Lena chose a divider in the tray; the labels have not yet been moved there."
    True
    "No plan has been chosen."))

(setv story-type
  (connected-story
    "The Wheel Soup Surprise"
    road.id
    "A paper sign on Sam's sorting tray says WHEEL SOUP. Lena is trying not to laugh. Sam stops beside the tray, where two sets of small metal washers wait on opposite sides. Hal watches from the pavement. The air smells of dry wood, and Lena has brought her plant labels from their shelf at home."
    "Help Sam separate the washers, using Lena's labels in a way she agrees to."
    {"tray-end" #("tray-divider" "The washers stay in the tray, with Lena's labels between the two sets.")
     "box-end" #("raised-set" "The larger washers stay on Lena's labels on the box; the smaller set stays in the tray.")}
    #((Beat "joke" "read-joke" lena.id
       "You read the sign aloud. Lena's quick smile gives her away. ‘I wanted Sam to think I'd made lunch for a bicycle,’ she says. Sam bends close to the tray and gives a great laugh. ‘I was ready for tea, but I don't think I can eat that.’ Hal hides a smile behind his hand."
       "Lena's sign made Sam laugh."
       :pattern "read the joke with ?thing")
      (Beat "tumble" "tip-tray" sam.id
       "Sam laughs as they lift one edge of the tray to read the sign. The larger washers slide across into the smaller ones with a bright clink. ‘Oh! I thought that side was clear,’ they say. Lena's smile disappears for a moment. Sam sets the tray flat; both sets are now together on its left side."
       "Sam tipped the tray and mixed the washers."
       :after #("joke") :reveal #(#(large left))
       :pattern "watch the tray with ?thing")
      (Beat "identify" "check-sizes" sam.id
       "Sam holds a washer against another and turns them toward the light. ‘These two are nearly the same, but one is wider. I need the sets apart before I carry on.’ They set the washers back with the others. ‘I can tell them by the edges, but I don't want to sort the same pile twice.’"
       "Sam found a way to tell the sizes apart."
       :after #("tumble") :pattern "compare the washers with ?thing")
      (Beat "ask-loan" "request-loan" lena.id
       "Lena looks at the little wooden labels she brought outside. ‘They're for naming plants, but they're plain at the moment. Could they help?’ You ask if Sam may use them. ‘Yes, for this job,’ she says. ‘Please keep them dry and give them back clean when you've finished.’ She still holds the set."
       "Lena agreed to lend the labels for Sam's job."
       :after #("identify") :pattern "ask ?thing to lend the labels")
      (Beat "lend" "offer-labels" lena.id
       "Lena places her labels on the dry mat beside the tray. The small brown pieces have rounded edges and a plain face. ‘You can try them here,’ she says. Sam leans down to see. ‘Wood instead of another bit of metal. I can see where that begins and the washers end.’"
       "Lena set the labels on the mat for the job."
       :after #("ask-loan") :reveal #(#(labels.id mat))
       :pattern "invite ?thing to set out the labels")
      (Beat "test-labels" "test-width" lena.id
       "With Lena's help, you try the labels together across the tray, then return them to the mat. Their rounded edges slide against the sides without catching. Sam peers at the gap. ‘That could keep the sets apart. Or we could use the labels as a raised place for one set.’ Lena likes having two ideas."
       "The labels fit across the tray."
       :after #("lend") :pattern "test the labels with ?thing")
      (Beat "discuss" "weigh-plans" sam.id
       "Sam points first at the tray, then at the small box beside the mat. ‘A divider would keep both sets close. A raised place would make the wider washers easy to see from here.’ Lena runs a finger along a label. ‘Either is all right with me. I want the wood back after the job.’"
       "Sam and Lena considered two uses for the labels."
       :after #("test-labels") :pattern "weigh the plans with ?thing")
      (Beat "choose-tray" "choose-divider" sam.id
       "You suggest keeping both sets in the tray. Sam nods. ‘I can reach them without turning around.’ Lena agrees to the labels standing between the sides, provided they are returned after Sam's work. She points to the middle of the tray. Nothing has been moved yet; the labels remain on the mat."
       "The group chose a divider in the tray."
       :after #("discuss") :group "label-plan"
       :pattern "choose the divider with ?thing")
      (Beat "set-divider" "slide-divider" labels.id
       "You slide the labels from the mat into the tray and stand the set across its middle. Lena steadies one end until it rests against the side. Sam taps the tray lightly; the wood stays in place. The mixed washers remain together on the left. ‘Now I can give each size its own side,’ they say."
       "The labels stand across the tray."
       :after #("choose-tray") :reveal #(#(labels.id tray))
       :pattern "slide ?thing into the tray")
      (Beat "sort-tray" "sort-to-right" sam.id
       "You and Sam compare the edges, moving each wider washer to the right side of the tray. The smaller ones stay on the left. A last clink sounds against the wood, not against the other set. Lena crouches for a better look. ‘It isn't a plant name,’ she says, ‘but it does make a good wall.’"
       "The two sets were separated in the tray."
       :after #("set-divider") :reveal #(#(large right))
       :pattern "separate the washers with ?thing")
      (Beat "inspect-tray" "check-divider" lena.id
       "Lena looks along the little wooden wall while Sam checks the edges of the two sets once more. None of the wider washers has been left among the smaller ones. ‘I thought the round ends might leave too much space,’ Lena says. Sam gently tilts the tray toward her; the sets remain apart."
       "Lena and Sam checked the divider."
       :after #("sort-tray") :pattern "check the divider with ?thing")
      (Beat "tray-end" "finish-divider" sam.id
       "Sam sets the tray flat again. ‘That saves me sorting them all over again,’ they say. Lena grins at the sign. ‘Does wheel soup come with a wooden spoon?’ Sam offers her the paper sign instead. The labels stay in the tray for the job; Sam will return them clean to Lena afterward."
       "Sam can work from the divided tray."
       :after #("inspect-tray") :pattern "finish the tray plan with ?thing")
      (Beat "choose-box" "choose-raised" lena.id
       "You suggest giving the wider washers a raised place of their own. Lena looks from the labels to the box. ‘Then Sam can see them even with the tray down low.’ Sam likes the clear space between the sets. Lena agrees to the plan. The labels are still on the mat; the choice has not moved them."
       "The group chose the raised box."
       :after #("discuss") :group "label-plan"
       :pattern "choose the raised place with ?thing")
      (Beat "set-box" "raise-labels" labels.id
       "You lift the set of labels from the mat and lay it flat on the small box. Lena touches the edge to see that it rests on the top, not over it. Sam looks down from standing height. ‘I can see that brown wood at once,’ they say. The washers are still together in the tray."
       "The labels rest on the box."
       :after #("choose-box") :reveal #(#(labels.id box))
       :pattern "rest ?thing on the box")
      (Beat "sort-box" "sort-to-labels" sam.id
       "You and Sam compare the edges and place the wider washers on the labels, leaving the smaller ones in the tray. Sam sets the last wide one down with a soft click. From above, the wood makes the little metal rings easy to see. Lena looks pleased. ‘My plants have never had a view from that high.’"
       "The wider washers were placed on the labels."
       :after #("set-box") :reveal #(#(large labels.id))
       :pattern "raise the wider washers with ?thing")
      (Beat "inspect-box" "check-raised" sam.id
       "Sam checks the edges of the washers on the box, then those remaining in the tray. ‘That's the two sizes apart,’ they say. Lena looks at the labels under the metal. The washers rest inside their edges rather than hanging over. Sam can reach either set without moving the other one."
       "Sam checked the two separated sets."
       :after #("sort-box") :pattern "check the raised set with ?thing")
      (Beat "box-end" "finish-raised" lena.id
       "Lena reads her sign again. ‘Perhaps wheel soup needs a bowl up high,’ she says. Sam laughs, keeping their hands clear of the box this time. The wider washers remain on the labels for the job. Lena asks for the wood back when Sam is done, and Sam says they will wipe it before returning it."
       "Sam can work from the tray and the raised labels."
       :after #("inspect-box") :pattern "finish the box plan with ?thing")
      (Beat "hal-story" "hear-hal" hal.id
       "Hal says, ‘I saw the washers slide together when Sam lifted the tray. I nearly offered my hand, but Sam had already set it flat.’ He looks at Lena's sign and smiles. ‘I think your soup has rather too much metal in it.’ Lena asks whether he would like a spoon. ‘Not today,’ he says."
       "Hal described what he saw when the washers slid."
       :after #("identify") :pattern "hear what happened from ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lena.id road.id sam.id road.id hal.id road.id}
    :props {labels.id lena.id
            tray road.id left tray right tray mat road.id box road.id
            small left large right sign tray}
    :local {tray (Entity "feature" "the sorting tray" #("tray")
                         "A shallow tray with two sides for Sam's work.")
            left (Entity "feature" "the left side" #("left side")
                         "The left side of the sorting tray.")
            right (Entity "feature" "the right side" #("right side")
                          "The right side of the sorting tray.")
            mat (Entity "feature" "the dry mat" #("mat")
                        "A small dry mat beside the tray.")
            box (Entity "feature" "the small box" #("box")
                        "A small box with a flat top.")
            small (Entity "feature" "the smaller washers" #("smaller washers")
                          "A set of small metal washers.")
            large (Entity "feature" "the wider washers" #("wider washers")
                          "A set of metal washers with slightly wider edges.")
            sign (Entity "feature" "the paper sign" #("sign")
                         "The sign says WHEEL SOUP.")}
    :fixtures [labels.id tray left right mat box small large sign]
    :open-holders {tray "in" left "in" right "in" mat "on" box "on" labels.id "on"}
    :aliases {lena.id #("lena") sam.id #("sam") hal.id #("hal")
              labels.id #("plant labels" "labels")}
    :answers {"where are the labels" labels-place
              "where are the washers" washers-place
              "what happened to the washers" mistake-state
              "what did lena lend" loan-state
              "what did the test show" test-state
              "what is the plan" plan-state}
    :village v))

(setv questions #("where are the labels" "where are the washers")
      common (+ #("read the joke with lena")
                questions
                #("watch the tray with sam")
                questions
                #("compare the washers with sam"
                  "ask lena to lend the labels"
                  "invite lena to set out the labels")
                questions
                #("test the labels with lena"
                  "weigh the plans with sam"))
      tray-route (+ #("choose the divider with sam")
                    questions
                    #("slide plant labels into the tray")
                    questions
                    #("separate the washers with sam")
                    questions
                    #("check the divider with lena"
                      "finish the tray plan with sam"))
      box-route (+ #("choose the raised place with lena")
                   questions
                   #("rest plant labels on the box")
                   questions
                   #("raise the wider washers with sam")
                   questions
                   #("check the raised set with sam"
                     "finish the box plan with lena")))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "box-end" (+ common box-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common #("hear what happened from hal") tray-route)
   "box-end" (+ common #("hear what happened from hal") box-route)})
