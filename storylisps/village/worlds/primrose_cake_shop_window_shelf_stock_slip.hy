"A gift too wide for a small stool."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "primrose-cake-shop-window-shelf-stock-slip")
      shop (v.fact "primrose-cake-shop")
      shelf (v.fact "primrose-cake-shop-window-shelf")
      road (v.fact "primrose-road")
      sacha (v.fact "sacha-noel")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope"))

(assert (and (= (get slip.fields "count") 8)
             (= (get slip.fields "commodity") "rolls")
             (= (slip.attribute "base") "paper")
             (= (slip.one "owner") shop.id)))
(assert (and (= (slip.one "kept-at") shelf.id)
             (slip.allowed? "shift" sacha.id)
             (slip.allowed? "lend" sacha.id)
             (not (slip.allowed? "take" sacha.id))))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (= (shop.attribute "step") "high")
             (= (shop.attribute "ramp") "none")
             (= (road.attribute "access") "open")
             (in "rose-bend" (road.targets "joins"))))
(assert (and (= (shelf.one "building") shop.id)
             (= (tari.one "works-at") shop.id)
             (in blythe.id (sacha.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("primrose-cake-shop-window-shelf-stock-slip"
                     "primrose-cake-shop" "primrose-cake-shop-window-shelf"
                     "primrose-road" "sacha-noel" "tari-day" "blythe-pope")
      pad "gift-step-pad"
      stool "gift-step-stool"
      trolley "gift-step-trolley"
      stand "gift-step-stand"
      box "gift-step-box"
      lid "gift-step-lid")

(defn slip-place [w] (at-item w slip.id))
(defn box-place [w] (at-item w box))
(defn lid-place [w] (at-item w lid))
(defn blythe-place [w] (at-item w blythe.id))

(defn test-answer [w]
  (cond
    (in "lower-box" w.story)
      "The box hung over the edge of the stool. Sacha and Tari brought it back down; the stool was too small for it."
    (in "test-stool" w.story)
      "The box is on the stool, with its sides hanging over the edges. Sacha and Tari are holding it steady."
    True
      "The stool has not been tried under the box."))

(defn plan-answer [w]
  (cond
    (in "outside-end" w.story)
      "Blythe has her gift outside. The box rests on the trolley."
    (in "inside-end" w.story)
      "Blythe has her gift at the Window Shelf. The lid is back on the box."
    (in "invite-blythe" w.story)
      "Blythe has come outside to the trolley."
    (in "move-box-in" w.story)
      (if (in "bring-lid-in" w.story)
        "Sacha and Tari brought the box inside. Tari has brought the lid beside it."
        "Sacha and Tari have brought the box inside. The lid still needs to follow it.")
    (in "cart-box" w.story)
      "The box is on the trolley outside. Blythe has not been invited out yet."
    (in "lift-lid" w.story)
      "The lid is off the box. Sacha and Tari mean to carry the box inside together."
    (in "choose-outside" w.story)
      "Sacha chose to bring Blythe outside. The box has not been moved to the trolley yet."
    (in "choose-inside" w.story)
      "Sacha chose to bring the gift inside in two pieces. The lid is still on the box."
    True
      "Sacha has not chosen where to give Blythe the gift."))

(defn stock-answer [w]
  (cond
    (in "read-slip" w.story)
      "The slip recorded eight rolls on the Window Shelf. That was a stock count, not a count of presents."
    (in "bring-slip" w.story)
      "Sacha brought the slip out, but you have not read its count with Tari yet."
    True
      "The Window Shelf slip has not been brought out for you to read."))

(setv story-type
 (connected-story
  "Blythe's Box and the High Step"
  road.id
  "A wide wooden box starts to slide off a small stool outside Primrose Cake Shop. Sacha catches one end and Tari catches the other. They lower it onto a clear pad beside the path. ‘That's for Blythe,’ Sacha says softly. Through the window, Blythe is at the Window Shelf. The box is too awkward for one person to carry, and the shop has a high step."
  "Help Sacha find a way to give Blythe the box."
  {"outside-end" #("gift-outside" "Blythe has her gift beside the shop, with the box on the trolley.")
   "inside-end" #("gift-inside" "Blythe has her gift at the Window Shelf, with its lid on the box.")}
  #((Beat "notice-box" "notice-box" sacha.id
     "Sacha keeps a hand near the wide box. ‘I made it for Blythe to keep her sewing in. I thought the stool would hold it while I went to find her.’ They look at the little seat and smile, but do not look very happy. ‘It nearly slid before I could even turn round. Will you help me try something that stays where we leave it?’"
     "Sacha wants to give Blythe the box." :pattern "ask ?thing why the box stopped")

    (Beat "hear-tari" "hear-tari" tari.id
     "Tari wipes his hands on a cloth. ‘I'll help. I need to get back to the shop, though, and I don't want to leave the stock slip out in the wind.’ He points through the glass toward the Window Shelf. ‘Sacha can shift the slip. Let's see what it says before we move all this about, then put it back where it belongs.’"
     "Tari wants the stock slip returned to the shelf." :after #("notice-box")
     :pattern "ask ?thing about the window")

    (Beat "bring-slip" "bring-slip" sacha.id
     "Sacha goes into the shop and comes back with the gray paper slip. They lay it on the small stand by the window, holding one corner until it lies flat. The light catches its plain face; the paper has a faint smell of wood. ‘We can read it here,’ they say. Tari keeps an eye on the box while you lean closer."
     "Sacha shifted the slip onto the stand." :after #("hear-tari")
     :reveal #(#(slip.id stand)) :pattern "ask ?thing to bring the slip")

    (Beat "read-slip" "read-slip" tari.id
     "Tari points to the count on the oval slip. ‘Eight rolls, on the shelf. That's the stock count I wanted.’ He looks from the paper to the box and laughs. ‘Not eight boxes, and not eight things in Blythe's gift. I nearly said the wrong thing when I saw that big lid.’ The slip stays flat on the stand."
     "Tari read the count of eight rolls." :after #("bring-slip")
     :pattern "read the stock count with ?thing")

    (Beat "return-slip" "return-slip" sacha.id
     "Sacha lifts the slip by its rounded edge and takes it back to the Window Shelf. A moment later they return to the road with empty hands. Tari peers through the glass and nods. ‘There it is. Now I won't go looking for it on the floor.’ Sacha turns the little stool with one boot, studying its narrow top."
     "Sacha returned the stock slip to the Window Shelf." :after #("read-slip")
     :reveal #(#(slip.id shelf.id)) :pattern "ask ?thing to return the slip")

    (Beat "test-stool" "test-stool" sacha.id
     "At your suggestion, Sacha and Tari lift the box onto the stool again, keeping a hand at each end. The wooden sides stretch well past the seat. Sacha lets the weight settle for a moment; the box tips toward Tari, who catches it with a sharp ‘Oh!’ Neither lets go. The stool creaks, and the lid gives a small clack."
     "The box hangs over the edge of the stool and must be held." :after #("return-slip")
     :reveal #(#(box stool)) :pattern "try the stool with ?thing")

    (Beat "lower-box" "lower-box" tari.id
     "You hold the stool still while Tari and Sacha lower the box to the pad. This time both ends reach the ground together. Tari lets out his breath. ‘I thought the middle would be enough. It wasn't.’ Sacha presses the lid gently back into place; it has not come off. The stool stands empty beside the pad."
     "Sacha and Tari lowered the box from the stool." :after #("test-stool")
     :reveal #(#(box pad)) :pattern "steady the stool for ?thing")

    (Beat "discuss-ways" "discuss-ways" sacha.id
     "Sacha looks at the trolley, then at the shop door. ‘We could set the box on that and ask Blythe to come out. Or Tari and I could lift the box inside, if we carry the lid separately.’ Tari points to the high step. ‘The trolley won't roll up that. We can lift the two pieces, but we must do the box together.’"
     "Sacha and Tari found two ways to reach Blythe." :after #("lower-box")
     :pattern "weigh the two ways with ?thing")

    (Beat "choose-outside" "choose-outside" sacha.id
     "‘Let's ask Blythe to come outside,’ Sacha says. ‘She can see the box in the daylight, and we won't have to lift it over the step.’ Tari sets his hands near the trolley handle but waits for you to help make room. The box is still on the pad, with its lid on. Blythe is still at the Window Shelf."
     "Sacha chose to invite Blythe outside." :after #("discuss-ways")
     :group "gift-way" :pattern "choose the outside gift with ?thing")

    (Beat "cart-box" "cart-box" tari.id
     "You hold the trolley steady while Tari and Sacha lift the box onto it. The trolley top is wide enough for the box to rest flat. Tari eases his hands away, then yours can come away too. The lid remains on top. ‘That's better than the stool,’ he says, giving the handle a small push and stopping it beside the window."
     "The box is on the trolley outside." :after #("choose-outside")
     :reveal #(#(box trolley)) :pattern "steady the trolley for ?thing")

    (Beat "invite-blythe" "invite-blythe" sacha.id
     "Sacha goes to the doorway and calls to Blythe. ‘Would you come out for a moment? There's something I'd like to show you.’ She appears at the high step, takes her time coming down, and joins you by the trolley. ‘You all look very pleased,’ she says. The lid is still closed, and Sacha waits for you to stand beside them."
     "Blythe came outside to the trolley." :after #("cart-box")
     :reveal #(#(blythe.id road.id)) :pattern "ask ?thing to invite blythe")

    (Beat "outside-end" "outside-end" blythe.id
     "You invite Blythe to see the box. Sacha lifts one corner of the lid for her to look inside, then settles it back. ‘For my sewing?’ she asks. Her hand follows the smooth wooden edge. ‘There's room for the big pieces as well as the little ones.’ Tari grins. The box stays on the trolley while Blythe looks at it in the daylight."
     "Blythe saw her gift outside." :after #("invite-blythe")
     :pattern "show the outside gift to ?thing")

    (Beat "choose-inside" "choose-inside" sacha.id
     "‘Let's take it in to Blythe,’ Sacha says. ‘The lid comes off, so Tari and I can get a better grip on the box itself.’ Tari looks at the high step and nods. ‘We'll lift, not try to roll the trolley over it.’ Nothing has been moved yet. Sacha waits for you to hold the lid while they loosen it."
     "Sacha chose to bring the gift inside in two pieces." :after #("discuss-ways")
     :group "gift-way" :pattern "choose the inside gift with ?thing")

    (Beat "lift-lid" "lift-lid" sacha.id
     "You hold the lid while Sacha lifts it clear of the box. Together you set it on the pad beside the box. Without the lid, the upper edges give Sacha and Tari places for their hands. The box itself has not moved. Tari tests his grip and says, ‘I can hold this end. Sacha, tell me when you're ready.’"
     "The lid is on the pad beside the box." :after #("choose-inside")
     :reveal #(#(lid pad)) :pattern "lift the lid with ?thing")

    (Beat "move-box-in" "move-box-in" tari.id
     "You hold the door while Tari and Sacha lift the box together. They pause at the high step, raise it over the edge, and carry it to the Window Shelf. Blythe moves aside to give them room. Tari sets his end down with a soft thump. The lid remains outside on the pad; Sacha waves you in to join them."
     "Sacha and Tari carried the box to the Window Shelf." :after #("lift-lid")
     :reveal #(#(box shelf.id) #(tari.id shelf.id) #(sacha.id shelf.id))
     :pattern "hold the door for ?thing")

    (Beat "bring-lid-in" "bring-lid-in" tari.id
     "Tari goes back outside for the lid. It is light enough for him to carry on its own, and he brings it over the step to the Window Shelf. He sets it beside the box rather than closing it. ‘There. The small piece had the easy journey.’ Blythe bends to look into the open box while Sacha watches her face."
     "Tari brought the lid to the Window Shelf." :after #("move-box-in")
     :reveal #(#(lid shelf.id)) :pattern "ask ?thing to fetch the lid")

    (Beat "inside-end" "inside-end" blythe.id
     "You invite Blythe to see the box. ‘For my sewing?’ she asks, looking into the wide space. Sacha shows her how the lid rests on the edge, and together they set it in place. Blythe runs a hand along the smooth wood. ‘Even my big pieces will fit.’ Tari smiles at Sacha; the box and its lid remain beside Blythe at the Window Shelf."
     "Blythe saw her gift inside, and its lid is on." :after #("bring-lid-in")
     :reveal #(#(lid box)) :pattern "show the inside gift to ?thing")

    (Beat "remember-count" "remember-count" tari.id
     "‘Eight rolls,’ Tari says, tapping his own finger as if the paper were still in front of him. ‘I nearly mixed that up with the gift because I was looking at both at once.’ He smiles at the mistake. ‘The slip tells me about the rolls on the shelf. It doesn't tell me what's in a wooden box.’"
     "Tari remembered what the stock count was for." :after #("read-slip")
     :pattern "ask ?thing what the count meant")

    (Beat "remember-tilt" "remember-tilt" sacha.id
     "Sacha holds their hands apart to show how far the ends reached beyond the little seat. ‘I saw the box tip toward Tari. I thought the middle would sit still if we were careful, but he had to catch his end.’ They glance at you. ‘Holding the stool while we lowered it gave us both a hand for the box.’"
     "Sacha described the earlier tilt." :after #("lower-box")
     :pattern "ask ?thing about the tilt")

    (Beat "hear-lid" "hear-lid" sacha.id
     "‘The lid isn't fixed to the box,’ Sacha says. ‘I wanted Blythe to be able to lift it right off when she has a large piece of sewing to fold.’ They spread their hands to show the width. ‘I made it light, but the box is awkward. Two pairs of hands are much better for that.’"
     "Sacha explained why the lid comes off." :after #("lower-box")
     :pattern "ask ?thing about the lid")

    (Beat "hear-blythe" "hear-blythe" blythe.id
     "Blythe smiles when you ask about her sewing. ‘I like to keep the little pieces with the big ones. Otherwise I spend half my time looking for the one I need.’ She makes a little square with her fingers, then a much wider one. ‘And I like smooth wood. Cloth catches on a rough edge, you know.’"
     "Blythe described what she likes for her sewing." :pattern "ask ?thing about sewing")

    (Beat "hear-step" "hear-step" tari.id
     "Tari points out the shop's high step. ‘The trolley rolls well on the road, but there's no ramp here. We'd have to lift the box rather than wheel it into the shop.’ He curls his hands as if holding its edges. ‘I'd rather have Sacha at the other end than try to manage all that width alone.’"
     "Tari explained why the step changes the journey." :after #("lower-box")
     :pattern "ask ?thing about the step"))
  :rooms [road.id shop.id shelf.id]
  :cast {sacha.id road.id tari.id road.id blythe.id shelf.id}
  :props {slip.id shelf.id
          pad road.id stool road.id trolley road.id stand road.id
          box pad lid box}
  :local {pad (Entity "feature" "the clear pad" #("pad")
                "A clear pad beside the public path.")
          stool (Entity "feature" "the small stool" #("stool")
                  "A wooden stool with a narrow seat.")
          trolley (Entity "feature" "the wide trolley" #("trolley")
                    "A low trolley with a wide, flat top.")
          stand (Entity "feature" "the window stand" #("stand")
                  "A small stand beside the shop window.")
          box (Entity "feature" "the gift box" #("box" "gift")
                "A wide wooden box made for Blythe's sewing.")
          lid (Entity "feature" "the box lid" #("lid")
                "A light wooden lid, made to lift off the box.")}
  :fixtures [slip.id pad stool trolley stand box lid]
  :open-holders {pad "on" stool "on" trolley "on" stand "on" box "on"}
  :aliases {sacha.id #("sacha") tari.id #("tari") blythe.id #("blythe")
            slip.id #("stock slip" "slip")}
  :answers {"where is the stock slip" slip-place
            "where is the gift box" box-place
            "where is the box lid" lid-place
            "where is blythe" blythe-place
            "what did the stool test show" test-answer
            "what is the gift plan" plan-answer
            "what did the stock slip say" stock-answer}
  :village v))

(setv common
 #("ask sacha why the box stopped"
   "ask tari about the window"
   "where is the stock slip"
   "ask sacha to bring the slip"
   "where is the stock slip"
   "read the stock count with tari"
   "ask sacha to return the slip"
   "where is the stock slip"
   "where is the gift box"
   "try the stool with sacha"
   "where is the gift box"
   "steady the stool for tari"
   "where is the gift box"
   "weigh the two ways with sacha"))

(setv outside-route
 #("choose the outside gift with sacha"
   "where is the gift box"
   "steady the trolley for tari"
   "where is the gift box"
   "where is blythe"
   "ask sacha to invite blythe"
   "where is blythe"
   "show the outside gift to blythe"))

(setv inside-route
 #("choose the inside gift with sacha"
   "where is the box lid"
   "lift the lid with sacha"
   "where is the box lid"
   "where is the gift box"
   "hold the door for tari"
   "where is the gift box"
   "go to primrose cake shop"
   "go to window shelf"
   "where is the box lid"
   "ask tari to fetch the lid"
   "where is the box lid"
   "show the inside gift to blythe"))

(setv walkthroughs
 {"outside-end" (+ common outside-route)
  "inside-end" (+ common inside-route)})

(setv optional-walkthroughs
 {"outside-end"
   (+ common
      #("ask tari what the count meant"
        "ask sacha about the tilt"
        "ask sacha about the lid"
        "ask tari about the step"
        "what did the stool test show"
        "what did the stock slip say")
      #("choose the outside gift with sacha"
        "steady the trolley for tari"
        "ask sacha to invite blythe"
        "ask blythe about sewing"
        "what is the gift plan"
        "show the outside gift to blythe"))
  "inside-end"
   (+ common
      #("ask tari what the count meant"
        "ask sacha about the tilt"
        "ask tari about the step"
        "choose the inside gift with sacha"
        "lift the lid with sacha"
        "hold the door for tari"
        "go to primrose cake shop"
        "go to window shelf"
        "ask blythe about sewing"
        "ask sacha about the lid"
        "ask tari to fetch the lid"
        "what is the gift plan"
        "show the inside gift to blythe"))})
