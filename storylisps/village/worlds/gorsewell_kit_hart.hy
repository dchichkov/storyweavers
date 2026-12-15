"A sudden shower gives Kit's kite a place of its own."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      kit (v.fact "kit-hart")
      lou (v.fact "lou-hart")
      usha (v.fact "usha-patel")
      road (v.fact "gorse-way")
      home (v.fact "gorsewell-21-gorse-way"))

(assert (and (= (get kit.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")
             (= (get usha.fields "pronouns") "she")))
(assert (in lou.id (kit.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (in usha.id (lou.targets "neighbor")))

(setv entry-room road.id
      anchor-facts #("kit-hart" "lou-hart" "usha-patel" "gorse-way"
                     "gorsewell-21-gorse-way")
      shelter "kit-shower-shelter"
      cart "kit-shower-cart"
      table "kit-shower-table"
      box "kit-shower-box"
      side "kit-shower-side"
      ledge "kit-shower-ledge"
      tray "kit-shower-tray"
      kite "kit-shower-kite"
      umbrella "kit-shower-umbrella")

(defn kite-place [w]
  (+ (at-item w kite) " " (at-item w tray)))

(defn table-place [w]
  (at-item w table))

(defn box-place [w]
  (at-item w box))

(defn shower-place [w]
  (cond
    (in "box-enter" w.story)
      "Kit and Lou are under the canvas. The tray is on the box, and the folded table is on the cart."
    (in "side-enter" w.story)
      "Kit and Lou are under the canvas. The tray is on the table at the side, and the box is on the cart."
    (in "fold-table" w.story)
      "The folded table is on the cart. There is room under the canvas, but Kit and Lou haven't stepped in yet."
    (in "shift-table" w.story)
      "The table is at the side. There is room under the canvas, but Kit and Lou haven't stepped in yet."
    (in "choose-box" w.story)
      "Kit chose to use the box for the tray. The choice itself didn't move anything."
    (in "choose-side" w.story)
      "Kit chose to keep the tray on the table. The choice itself didn't move anything."
    True
      "The table and box are under the canvas. They leave too little room for Kit and Lou together."))

(defn kite-weather [w]
  (cond
    (in "rescue-tray" w.story)
      "A few drops caught the edge of Kit's kite when the tray was on the ledge. The tray has since been moved back under the canvas."
    (in "notice-drops" w.story)
      "Usha saw drops on the edge of Kit's kite. The tray is still on the exposed ledge."
    (in "try-ledge" w.story)
      "Kit moved the tray to the ledge, and rain reached the kite's edge."
    True
      "Kit's paper kite is on a tray under the canvas. Rain has just begun."))

(defn kit-plan [w]
  (cond
    (in "choose-box" w.story)
      "Kit chose the box for the tray, so the table can be folded away."
    (in "choose-side" w.story)
      "Kit chose to keep the tray on the table and make room by moving the box."
    (in "weigh-space" w.story)
      "Kit has heard both plans, but hasn't chosen one."
    True
      "Kit hasn't chosen how to make room under the canvas."))

(setv story-type
  (connected-story
    "Kit and the Rain at the Edge"
    road.id
    "A drop lands on the paper kite belonging to Kit Hart. Then a whole line of rain hits the pavement. Kit and Lou have stopped beside a small cart on Gorse Way; its canvas gives some cover, but a low table and a box fill the space beneath it. Usha stands nearby under her umbrella. Kit wants to keep the kite's thin paper out of the rain. Lou wants room for both of them."
    "Help Kit and Lou make room beneath the canvas without leaving the kite in the rain."
    {"box-end" #("kite-on-box" "Rain taps on the canvas above the three neighbors.")
     "side-end" #("kite-on-table" "Rain taps on the canvas above the three neighbors.")}
    #(
      (Beat "hear-kit" "hear-kit" kit.id
        "Kit holds up one hand as another drop hits the pavement. ‘The kite isn't ready for water,’ he says. On the tray, thin paper is folded over a light frame. He made it to show Lou how high a tail could go. He looks from the kite to the rain, then at the crowded space under the canvas. ‘Can you help us find room?’"
        "Kit asked for help with his paper kite and the crowded shelter."
        :pattern "listen to ?thing")

      (Beat "shelter-talk" "shelter-talk" lou.id
        "Lou pulls the canvas edge a little lower against the rain. ‘Kit and I can stand under here together, but not with everything where it is.’ They point to the low table and the box beside it. Usha keeps her umbrella over her own head and looks along the wet street. ‘There's time to think,’ she says, ‘but not a lot of dry time.’"
        "Lou pointed out the table and box beneath the canvas."
        :after #("hear-kit") :pattern "ask ?thing about the shelter")

      (Beat "try-ledge" "try-ledge" kit.id
        "Kit sees a narrow ledge at the end of the cart. ‘The tray might fit there,’ he says. Before anyone can answer, he slides the tray onto it. It fits, but the ledge is beyond the canvas. Rain hits the paper edge. Kit draws his hand back. ‘Oh. I only looked at the width.’ The tray is still on the ledge."
        "Kit moved the tray to the exposed ledge; rain reached the kite."
        :after #("shelter-talk") :reveal #(#(tray ledge))
        :pattern "try the ledge with ?thing")

      (Beat "notice-drops" "notice-drops" usha.id
        "Usha leans out from under her umbrella and points. ‘There, on the left edge. I saw three drops.’ The paper has a dark little patch; the frame is still on the tray. Kit's face falls, but Usha speaks in her low voice. ‘We can bring it back first. Then we can see what room we have.’ Lou holds the canvas up for you."
        "Usha noticed drops on the kite and suggested bringing the tray back."
        :after #("try-ledge") :pattern "ask ?thing about the drops")

      (Beat "rescue-tray" "rescue-tray" tray
        "You slide the tray off the ledge and back onto the low table. The kite travels with it, its wet edge still resting flat. Kit watches without touching the paper. ‘I thought the ledge was part of the cover,’ he says. Lou shakes rain from their sleeve and leaves the canvas raised until your hands are clear. The tray is back beneath it."
        "The visitor returned the tray and kite to the table."
        :after #("notice-drops") :reveal #(#(tray table))
        :pattern "slide ?thing back")

      (Beat "weigh-space" "weigh-space" lou.id
        "Lou points beneath the canvas. ‘We could slide the tray onto the box and fold the table onto the cart. Or we could lift the box onto the cart and shift the table to the side, with the tray still on it.’ Kit studies both spaces. Usha tips her umbrella away from the canvas so it doesn't drip on them. ‘Which would you like, Kit?’"
        "Lou offered two ways to make space without leaving the kite exposed."
        :after #("rescue-tray") :pattern "weigh the spaces with ?thing")

      (Beat "choose-box" "choose-box" kit.id
        "Kit points to the box. ‘There. The tray can sit on that, and the table can go away.’ He likes the broad, flat top; he can see the kite without lifting the paper. Lou checks that the box stands steady. Nothing has moved yet. Usha holds her umbrella still while you find a place to stand beside the tray."
        "Kit chose the box as a support for the tray."
        :after #("weigh-space") :group "shelter-choice"
        :pattern "choose the box with ?thing")

      (Beat "tray-to-box" "tray-to-box" tray
        "You take the tray by its two short edges and slide it from the table onto the box. The kite stays flat on the tray. Kit follows the movement with his eyes, ready to speak if its tail catches, but the tail comes across neatly. ‘It's clear,’ he says. Lou can now reach the empty table without moving the kite again."
        "The visitor moved the tray and kite from the table to the box."
        :after #("choose-box") :reveal #(#(tray box))
        :pattern "slide ?thing onto the box")

      (Beat "fold-table" "fold-table" table
        "You fold the low table and lift it onto the cart. Its legs give a small clack as they settle. Lou catches one end so it doesn't swing against the box. There is a clear space beneath the canvas now, with the tray still on the box beside it. Kit puts his boots at the edge of the space and waits for Lou."
        "The visitor folded the empty table onto the cart."
        :after #("tray-to-box") :reveal #(#(table cart))
        :pattern "fold ?thing onto the cart")

      (Beat "box-enter" "box-enter" kit.id
        "Kit steps into the clear space and Lou comes in beside him. Their shoulders fit under the canvas without touching the tray. Usha turns her umbrella to see the kite; from there she can see the dark edge, but she doesn't reach across it. Kit bends to look at the paper. ‘I can let it dry on the tray,’ he says."
        "Kit and Lou stepped beneath the canvas beside the box."
        :after #("fold-table") :reveal #(#(kit.id shelter) #(lou.id shelter))
        :pattern "step under the canvas with ?thing")

      (Beat "box-end" "box-end" kit.id
        "Kit watches a drop run down the outside of the canvas instead of onto his kite. Lou keeps a hand near the box while a gust passes, and Usha smiles from beneath her umbrella. Kit looks at the folded table on the cart. In a very quiet voice he says, ‘It wanted to get out of the rain too. It brought its legs.’"
        "Kit and Lou sheltered beside the kite on its box."
        :after #("box-enter") :pattern "finish beside the box with ?thing")

      (Beat "choose-side" "choose-side" kit.id
        "Kit puts a finger near the table, careful not to touch the tray. ‘I'd rather leave the kite here. Can we move the box instead?’ Lou looks at the side of the canvas and nods. The box and table are still where they were; Kit has only chosen a plan. Usha moves her umbrella out of your way."
        "Kit chose to leave the tray on the table and move the box."
        :after #("weigh-space") :group "shelter-choice"
        :pattern "choose the table with ?thing")

      (Beat "lift-box" "lift-box" box
        "You lift the box from beneath the canvas and set it on the cart. It is light enough to carry without tipping. Lou steadies the cart while you lower it, and Kit watches the tray remain on the table. The box is out of the shelter, but the table still takes up the middle. There is one more move to make."
        "The visitor moved the box from the shelter onto the cart."
        :after #("choose-side") :reveal #(#(box cart))
        :pattern "lift ?thing onto the cart")

      (Beat "shift-table" "shift-table" table
        "With Lou holding the far end, you slide the low table to the side beneath the canvas. The tray and kite move with it; neither needs to be lifted. Kit watches the tail pass the canvas edge and tells you when it is clear. The middle is open now. Lou lets go of the table and looks at the space beside Kit."
        "The visitor and Lou shifted the table and tray to the side."
        :after #("lift-box") :reveal #(#(table side))
        :pattern "shift ?thing to the side")

      (Beat "side-enter" "side-enter" kit.id
        "Kit steps into the open middle and Lou follows him beneath the canvas. The table is beside them, with the kite still on its tray. Usha angles her umbrella to look in. ‘That edge caught a little rain,’ she says, ‘but it stayed flat.’ Kit nods. He can watch the paper without leaning over the table or crowding Lou."
        "Kit and Lou stepped beneath the canvas beside the table."
        :after #("shift-table") :reveal #(#(kit.id shelter) #(lou.id shelter))
        :pattern "join the dry space with ?thing")

      (Beat "side-end" "side-end" kit.id
        "Rain drums on the canvas while Kit studies the kite. Lou stands close enough to see the tail, and Usha stays just outside with her umbrella. The box sits on the cart, away from the little paper frame. Kit glances at the table tucked beside them. In a very quiet voice he says, ‘It came in without wiping its feet.’"
        "Kit and Lou sheltered beside the kite on its table."
        :after #("side-enter") :pattern "finish beside the table with ?thing")

      (Beat "kite-story" "kite-story" kit.id
        "Kit tells you about making the kite. ‘I wanted a tail longer than the frame,’ he says. ‘The first one pulled to one side, so I folded this one again.’ He shows you the direction of the fold with an empty hand rather than touching the paper. ‘I haven't tried it in a strong wind. I just wanted Lou to see it today.’"
        "Kit described making the kite and its long tail."
        :pattern "ask ?thing about making the kite")

      (Beat "canvas-story" "canvas-story" lou.id
        "Lou looks up at the canvas on the cart. ‘It gives a little cover when we stop,’ they say. ‘I didn't expect all this rain at once.’ They lift their hand to show where the edge ends, without pulling it about. Usha says the sound makes the shower seem bigger than it looks. Lou listens for a moment. ‘I hope you're right.’"
        "Lou described the canvas and its edge."
        :pattern "ask ?thing about the canvas")

      (Beat "witness-story" "witness-story" usha.id
        "Usha tells you what she saw when Kit tried the ledge. ‘The tray fitted across it. The paper was the part I watched, because the canvas ended before the ledge did.’ She gives Kit a small smile. ‘I might have looked at the width first too.’ She is talking about that earlier moment, not saying where the tray is now."
        "Usha described the earlier move onto the exposed ledge."
        :after #("try-ledge") :pattern "ask ?thing what she saw")

      (Beat "fold-story" "fold-story" kit.id
        "Kit shows you with his fingers how he made the kite's narrow fold. ‘I pressed it along the table with my thumb. Lou held the frame still for me.’ He looks at the rain beyond the canvas. ‘I didn't think about a wet edge then.’ He keeps his hands to himself; showing the fold in the air is enough."
        "Kit described the kite's fold and remembered the wet edge."
        :after #("rescue-tray") :pattern "ask ?thing about the fold")

      (Beat "cart-story" "cart-story" lou.id
        "Lou taps the side of the cart. ‘It can hold the box or the folded table,’ they say. ‘It's the space under the canvas that matters to Kit and me.’ Usha watches a drop slide off her umbrella. ‘And the space above the kite,’ she adds. Lou grins. ‘Yes. I nearly counted only the space below it.’"
        "Lou and Usha discussed the cart and the space above the kite."
        :pattern "ask ?thing about the cart")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {kit.id road.id lou.id road.id usha.id road.id}
    :props {shelter road.id cart road.id table shelter box shelter
            side shelter ledge cart tray table kite tray umbrella usha.id}
    :local {
      shelter (Entity "feature" "the canvas shelter" #("canvas" "shelter")
        "Canvas stretched from the cart gives a small space cover from the rain.")
      cart (Entity "feature" "the small cart" #("cart")
        "A small cart beside the canvas, with room for the box or folded table.")
      table (Entity "feature" "the low table" #("table")
        "A low folding table with a flat top.")
      box (Entity "feature" "the broad box" #("box")
        "A light box with a broad, flat top.")
      side (Entity "feature" "the sheltered side" #("side")
        "The side beneath the canvas, away from the middle.")
      ledge (Entity "feature" "the exposed ledge" #("ledge")
        "A narrow ledge at the end of the cart, beyond the canvas.")
      tray (Entity "feature" "the kite tray" #("tray")
        "A flat tray large enough for Kit's paper kite.")
      kite (Entity "feature" "the paper kite" #("kite")
        "Kit's thin paper kite has a light frame and a long folded tail.")
      umbrella (Entity "feature" "Usha's umbrella" #("umbrella")
        "Usha holds her umbrella above her head.")
    }
    :fixtures [shelter cart table box side ledge tray kite umbrella]
    :open-holders {shelter "in" cart "on" table "on" box "on"
                   side "in" ledge "on" tray "on"}
    :aliases {kit.id #("kit") lou.id #("lou") usha.id #("usha")}
    :answers {
      "where is the kite" kite-place
      "where is the table" table-place
      "where is the box" box-place
      "who has room under the canvas" shower-place
      "what happened to the kite" kite-weather
      "what did kit choose" kit-plan
      "where is the tray" (fn [w] (at-item w tray))
    }
    :village v))

(setv common
  #("listen to kit"
    "ask lou about the shelter"
    "try the ledge with kit"
    "ask usha about the drops"
    "slide tray back"
    "weigh the spaces with lou"))

(setv box-route
  #("choose the box with kit"
    "slide tray onto the box"
    "fold table onto the cart"
    "step under the canvas with kit"
    "finish beside the box with kit"))

(setv side-route
  #("choose the table with kit"
    "lift box onto the cart"
    "shift table to the side"
    "join the dry space with kit"
    "finish beside the table with kit"))

(setv walkthroughs
  {"box-end" (+ common box-route)
   "side-end" (+ common side-route)})

(setv optional-common
  #("listen to kit"
    "ask kit about making the kite"
    "ask lou about the canvas"
    "ask lou about the shelter"
    "try the ledge with kit"
    "ask usha what she saw"
    "ask usha about the drops"
    "slide tray back"
    "ask kit about the fold"
    "ask lou about the cart"
    "weigh the spaces with lou"))

(setv optional-walkthroughs
  {"box-end" (+ optional-common box-route)
   "side-end" (+ optional-common side-route)})
