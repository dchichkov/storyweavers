"Kit's Hat and the Slipped Corner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "kit-vale-rain-hat")
      kit (v.fact "kit-vale")
      nora (v.fact "nora-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      lip "hat-corner-lip"
      gutter "hat-corner-gutter"
      stone "hat-corner-stone"
      tray "hat-corner-tray"
      drawing "hat-corner-drawing"
      leaf "hat-corner-leaf")

(assert (and (= (hat.one "owner") kit.id)
             (hat.allowed? "shift" kit.id)
             (hat.allowed? "lend" kit.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "green")
             (= (hat.attribute "store") "hook")))
(assert (and (= (get kit.fields "pronouns") "he")
             (= (get kit.fields "age") 9)
             (= (get nora.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)
             (= (kit.one "home") home.id)))
(assert (and (= (lane.attribute "access") "open")
             (= (get lane.fields "surface") "paved")
             (in kit.id (nora.targets "child"))))

(setv entry-room lane.id
      anchor-facts #("kit-vale-rain-hat" "kit-vale" "nora-vale"
                     "four-wren-lane" "wren-lane"))

(defn hat-place [w]
  (at-item w hat.id))

(defn drawing-place [w]
  (at-item w drawing))

(defn curb-story [w]
  (cond
    (in "free-corner" w.story)
      "Nora's tap sent the drawing into the shallow gutter. You freed its caught corner and lifted it out."
    (in "nudge-corner" w.story)
      "Nora tapped the curb. The drawing slipped into the shallow gutter, with one corner caught."
    True
      "The drawing is at the curb. Nora thinks a tap will bring its corner within reach."))

(defn kit-observation [w]
  (cond
    (in "free-corner" w.story)
      "Kit saw that the corner was caught under the edge. You followed his suggestion and slid it sideways before lifting."
    (in "hear-kit" w.story)
      "Kit saw that the corner was caught under the edge. He suggested sliding it sideways, not pulling it up."
    (in "nudge-corner" w.story)
      "Kit is looking closely at the corner in the gutter; he has not yet explained what he sees."
    True
      "Kit has not yet had a chance to see what a tap at the curb will do."))

(defn kit-choice [w]
  (cond
    (in "choose-wear" w.story)
      "Kit chose to wear his hat. He wants you to carry the drawing to Nora."
    (in "choose-cover" w.story)
      "Kit chose to use his hat to cover the drawing on the tray."
    (in "weigh-choices" w.story)
      "Kit has named two plans, but he has not chosen one."
    True
      "Kit has not yet chosen what to do with his hat."))

(defn rain-sign [w]
  (if (in "catch-drop" w.story)
    "You caught a drop on a leaf. Its dark spot showed that the rain had begun."
    "You have not yet caught a drop on the leaf."))

(setv story-type
  (connected-story
    "Kit's Hat and the Slipped Corner"
    lane.id
    "A folded drawing slides across Wren Lane and catches at the curb. Kit Vale has his green rain hat in his hand; Nora has a small tray for the drawing. A drop lands on her sleeve. ‘One little tap,’ she says, bending toward the curb. Kit watches the corner, which has disappeared beneath the edge."
    "Help Kit save his drawing, then let him decide whether his hat goes on his head or over the paper."
    {"wear-end" #("hat-worn" "Kit has his hat on, and Nora holds the drawing.")
     "cover-end" #("drawing-covered" "Kit's hat rests on the drawing on the tray.")}
    #(
      (Beat "nudge-corner" "nudge-corner" nora.id
        "You signal Nora to try her tap. Her finger knocks the curb with a light click. Instead of coming free, the drawing slips into the shallow gutter, and its folded corner catches under the edge. A dark line of water touches the paper. ‘Oh,’ Nora says. ‘I thought it was loose.’ Kit crouches beside her, his hat still in his hand."
        "Nora's tap sent the drawing into the gutter."
        :reveal #(#(drawing gutter))
        :pattern "nudge the corner with ?thing")

      (Beat "hear-kit" "hear-kit" kit.id
        "Kit points, his voice quiet but clear. ‘It isn't just stuck against the curb. That corner is under it.’ Nora leans closer. He shows her the small gap at one side. ‘If we pull up, it'll tear. Slide it that way first.’ Nora draws back her hand. ‘You're right. I only saw the part on top.’"
        "Kit noticed the caught corner and suggested sliding it sideways."
        :after #("nudge-corner")
        :pattern "listen to ?thing at the curb")

      (Beat "free-corner" "free-corner" gutter
        "You reach into the shallow gutter and slide the paper toward the gap Kit found. The corner comes out without a tear. You lift the drawing onto a flat paving stone; a little water shines along one fold. ‘There,’ Kit says, breathing out. Nora offers the tray, but he wants to see the lines before moving the paper again."
        "You freed the corner and moved the drawing onto the stone."
        :after #("hear-kit")
        :reveal #(#(drawing stone))
        :pattern "free the corner at ?thing")

      (Beat "read-lines" "read-lines" drawing
        "You follow the pencil lines without rubbing them. There is a bend in the lane, a door, and a small arrow. The damp fold has gone gray, but the arrow is still clear. Kit smiles. ‘That's the way I wanted to show Ida.’ Nora looks at the mark from beside you. ‘I can see it now,’ she says."
        "The arrow stayed intact through the wet fold."
        :after #("free-corner")
        :pattern "read the lines on ?thing")

      (Beat "rest-hat" "rest-hat" kit.id
        "Kit sets his hat on Nora's empty tray. The green cap makes a soft sound against the wood. He wants both hands free while he considers the damp fold, but he doesn't press it flat. Nora holds the tray steady on the pavement. ‘The hat can wait there,’ Kit says. ‘I haven't decided what to do with it yet.’"
        "Kit set his hat on the tray."
        :after #("read-lines")
        :reveal #(#(hat.id tray))
        :pattern "rest the hat with ?thing")

      (Beat "weigh-choices" "weigh-choices" kit.id
        "Another drop lands on Kit's sleeve. He looks from his hat to the drawing. ‘I could wear it, and you could carry the paper to Mum. Or I could put the paper on the tray and use the hat to cover it.’ Nora wants to keep the arrow clear; Kit wants to keep both the drawing and his hat. He asks you which plan to try."
        "Kit offered a wearing plan and a covering plan."
        :after #("rest-hat")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-wear" "choose-wear" kit.id
        "You suggest wearing the hat and carrying the drawing to Nora. Kit nods. ‘My head first, then the paper,’ he says. Nora opens her hands, ready to receive it without rubbing the fold. The hat remains on the tray, and the drawing remains where you freed it. Kit reaches toward the cap but waits for you to be ready."
        "Kit chose to wear the hat; nothing has moved yet."
        :after #("weigh-choices") :group "hat-plan"
        :pattern "choose to wear the hat with ?thing")

      (Beat "wear-hat" "wear-hat" kit.id
        "Kit lifts the green cap from the tray and puts it on his head. He settles the round edge with both hands, then tips his face up to feel a drop strike the nylon. ‘That's better,’ he says. Nora smiles at him, but keeps her hands clear of the drawing. It is still on the paving stone, waiting for you."
        "Kit moved his hat from the tray onto his head."
        :after #("choose-wear")
        :reveal #(#(hat.id kit.id))
        :pattern "wear the hat with ?thing")

      (Beat "lift-drawing" "lift-drawing" drawing
        "You lift the drawing by its dry edges. The damp fold hangs between your hands rather than bending over your fingers. Kit walks close enough to see the arrow, and Nora brings her hands underneath the paper. ‘Don't smooth it for me,’ Kit says. ‘I like the bend.’ You hold the drawing ready for Nora to take."
        "You lifted and hold the drawing."
        :after #("wear-hat")
        :reveal #(#(drawing "pack"))
        :pattern "lift ?thing by the edges")

      (Beat "give-drawing" "give-drawing" nora.id
        "Nora takes the drawing from your hands by its dry sides. She keeps the damp fold open between them. ‘I can carry it like this,’ she says. Kit checks that the arrow faces up and gives her a quick nod. The tray stays empty on the pavement. The paper is no longer on the stone or in your hands."
        "Nora received and holds the drawing."
        :after #("lift-drawing") :carry #(drawing)
        :reveal #(#(drawing nora.id))
        :pattern "give the drawing to ?thing")

      (Beat "wear-end" "wear-end" kit.id
        "Kit gives the edge of his hat one last tug. Nora holds the drawing out where he can see the arrow, and he points along its pencil line. ‘We can show Ida this way,’ he says. She follows his finger to the bend and laughs. They stay beside you on the lane for a moment, with the tray still empty."
        "Kit wears his hat while Nora holds the drawing."
        :after #("give-drawing")
        :pattern "say ready to ?thing")

      (Beat "choose-cover" "choose-cover" kit.id
        "You suggest the tray and hat. Kit considers the sky, then nods. ‘The drawing can have the hat for a bit,’ he says. Nora moves her hand away from the empty tray so there is room for the paper. Kit's hat is still on the tray, and the drawing is still on the stone. Choosing has not moved either one."
        "Kit chose to cover the drawing; nothing has moved yet."
        :after #("weigh-choices") :group "hat-plan"
        :pattern "choose to cover the drawing with ?thing")

      (Beat "slide-drawing" "slide-drawing" drawing
        "Kit lifts his hat for a moment while you carry the drawing to the tray. You lay the paper on the wood with its damp fold open and the arrow facing up. Kit keeps the hat in his hand just long enough to clear the space, then rests it beside the paper on the tray. Nora steadies the tray against the pavement."
        "You moved the drawing from the stone onto the tray."
        :after #("choose-cover")
        :reveal #(#(drawing tray))
        :pattern "slide ?thing onto the tray")

      (Beat "cover-drawing" "cover-drawing" kit.id
        "Kit lifts his hat again and sets it gently over the drawing. The cap covers the damp fold, while a little of the pencil line shows at one side. He leaves the round edge clear of the arrow. Nora bends to see. ‘That will keep the next drop off the wet bit,’ she says. Kit keeps his head bare."
        "Kit moved his hat from the tray onto the drawing."
        :after #("slide-drawing")
        :reveal #(#(hat.id drawing))
        :pattern "cover the drawing with ?thing")

      (Beat "test-cover" "test-cover" kit.id
        "You point to the strip of paper showing beside the hat. Kit looks along the edge instead of lifting the cap. ‘The arrow is there, and the wet fold is underneath,’ he says. Nora sees the strip too. A drop hits the nylon and stays round for a moment. No one moves the hat or presses the drawing."
        "Kit checked the visible strip and the covered fold."
        :after #("cover-drawing")
        :pattern "test the covered corner with ?thing")

      (Beat "cover-end" "cover-end" kit.id
        "Kit leaves his hat over the drawing on the tray. He touches his bare hair and grins at Nora. ‘The paper got the hat today.’ Nora keeps the tray steady while he points out the bit of pencil line that still shows. The stone where you first laid the drawing is clear; the cap remains on the paper."
        "Kit left his hat on the drawing on the tray."
        :after #("test-cover")
        :pattern "leave the drawing with ?thing")

      (Beat "hat-detail" "hat-detail" kit.id
        "‘It's mine,’ Kit says when you ask about the cap. ‘It's light, and I can wipe it if it gets a mark.’ He traces a little oval in the air with his finger. Nora says he usually keeps it on a hook at home. Kit adds, ‘Please ask me before you borrow it. I might have a plan for it.’"
        "Kit described his hat and asked to be consulted."
        :pattern "ask ?thing about the green hat")

      (Beat "nora-witness" "nora-witness" nora.id
        "Nora taps her own knee, not the curb. ‘I saw the paper on top and thought the corner was free. I gave it a tap, and down it went.’ She glances at Kit. ‘He saw the gap from lower down.’ Kit says he saw it after the paper slipped, not before. Nora nods. ‘That's right. Afterward.’"
        "Nora and Kit separated what each saw at the curb."
        :after #("nudge-corner")
        :pattern "ask ?thing what she saw")

      (Beat "tray-detail" "tray-detail" nora.id
        "Nora points to the little wooden tray. ‘I brought it for the drawing. Kit wanted to show Ida his way along the lane, and I thought a flat place would help him hold the paper.’ She turns her palms up. ‘I didn't expect to use it on the pavement.’ Kit says the tray has more room than his two hands."
        "Nora explained why she brought the tray."
        :pattern "ask ?thing about the tray")

      (Beat "drawing-detail" "drawing-detail" kit.id
        "Kit draws a bend in the air. ‘That's Wren Lane. I made the arrow big so Ida could see which way I meant.’ He says the door is only a mark for where to start, not a picture of every part of the house. Nora asks whether the small line is a path. ‘Yes,’ he says, pleased she noticed."
        "Kit explained the arrow and the path in his drawing."
        :pattern "ask ?thing about the arrow")

      (Beat "catch-drop" "catch-drop" stone
        "You catch a falling drop on a small leaf and set the leaf on the stone. A dark spot spreads across its green surface. Kit holds out his hand for another drop, but it misses his palm. Nora says, ‘That one was enough for me.’ The leaf stays on the stone, separate from the drawing and the hat."
        "A drop made a dark spot on the leaf."
        :after #("nudge-corner")
        :reveal #(#(leaf stone))
        :pattern "catch a drop beside ?thing")
    )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {kit.id lane.id nora.id lane.id}
    :props {hat.id kit.id
            lip lane.id
            gutter lane.id
            stone lane.id
            tray lane.id
            drawing lip
            leaf None}
    :local {lip (Entity "feature" "the curb edge" #("curb edge" "edge")
                       "The edge of the curb has a small gap at one side.")
            gutter (Entity "feature" "the shallow gutter" #("gutter")
                          "A shallow channel runs beside the curb.")
            stone (Entity "feature" "the paving stone" #("stone")
                         "A flat stone lies beside the gutter.")
            tray (Entity "feature" "the wooden tray" #("tray")
                        "A small wooden tray has room for a folded drawing.")
            drawing (Entity "feature" "the drawing" #("drawing" "paper")
                           "A folded sheet has pencil lines and a large arrow.")
            leaf (Entity "feature" "the spotted leaf" #("leaf")
                        "A drop has made a dark spot on the leaf.")}
    :fixtures [hat.id lip gutter stone tray drawing leaf]
    :open-holders {lip "on" gutter "in" stone "on" tray "on" drawing "on"}
    :aliases {kit.id #("kit") nora.id #("nora") hat.id #("rain hat" "hat")}
    :answers {"where is kits rain hat" hat-place
              "where is the drawing" drawing-place
              "what happened at the curb" curb-story
              "what did kit notice" kit-observation
              "what has kit chosen" kit-choice
              "what did the rain show" rain-sign}
    :village v))

(setv questions #("where is kits rain hat" "where is the drawing")
      common
        (+ questions
           #("nudge the corner with nora")
           questions
           #("listen to kit at the curb")
           questions
           #("free the corner at gutter")
           questions
           #("read the lines on drawing")
           questions
           #("rest the hat with kit")
           questions
           #("weigh the choices with kit"))
      wear-route
        (+ #("choose to wear the hat with kit"
             "what has kit chosen")
           questions
           #("wear the hat with kit")
           questions
           #("lift drawing by the edges")
           questions
           #("give the drawing to nora")
           questions
           #("say ready to kit"))
      cover-route
        (+ #("choose to cover the drawing with kit"
             "what has kit chosen")
           questions
           #("slide drawing onto the tray")
           questions
           #("cover the drawing with kit")
           questions
           #("test the covered corner with kit"
             "leave the drawing with kit"))
      extra
        (+ #("ask kit about the green hat"
             "ask nora what she saw"
             "ask nora about the tray"
             "ask kit about the arrow")
           questions
           #("catch a drop beside stone")
           questions
           #("what did the rain show")))

(setv walkthroughs
  {"wear-end" (+ common wear-route)
   "cover-end" (+ common cover-route)}
  optional-walkthroughs
  {"wear-end" (+ common extra wear-route)
   "cover-end" (+ common extra cover-route)})
