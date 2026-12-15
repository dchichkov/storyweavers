"Frost's Box at the Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "northmere-frost-brush")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      frost (v.fact "northmere-frost")
      home (v.fact "northmere-23-mirror-turn")
      shop (v.fact "mirror-embroidery-shop")
      road (v.fact "mirror-turn")
      dock (v.fact "dock-leaf"))

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "shape") "oval")
             (= (brush.one "owner") bryn.id)))
(assert (and (= (brush.one "used-with") frost.id)
             (brush.allowed? "shift" bryn.id)))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get shop.fields "access") "staff")))
(assert (and (in dock.id (road.targets "joins"))
             (= (road.attribute "access") "open")
             (in nell.id (bryn.targets "child"))))

(setv entry-room road.id
      anchor-facts #("northmere-frost-brush" "bryn-lake" "nell-lake"
                     "pavel-cruz" "northmere-frost" "northmere-23-mirror-turn"
                     "mirror-embroidery-shop" "mirror-turn" "dock-leaf")
      mat "frost-gift-mat"
      stool "frost-gift-stool"
      box "frost-gift-box"
      card "frost-gift-card"
      rail "frost-gift-rail"
      ribbon "frost-gift-ribbon")

(defn brush-place [w] (at-item w brush.id))
(defn box-place [w] (at-item w box))
(defn card-place [w] (at-item w card))
(defn ribbon-place [w] (at-item w ribbon))

(defn box-history [w]
  (cond
    (in "restore-box" w.story)
      "Nell and Pavel's lift let one side bend. Pavel set the box back on the mat; the bend is still there."
    (in "try-box" w.story)
      "Nell and Pavel tried lifting the box. One side bent, and the box is on the paving."
    True
      "The box has not been lifted for the trip."))

(defn travellers [w]
  (cond
    (in "carry-box" w.story)
      "Bryn, Pavel and Nell went to Dock Leaf with the box."
    (in "send-bryn" w.story)
      "Bryn went to Dock Leaf. Nell stayed with Pavel on Mirror Turn."
    (in "choose-carry" w.story)
      "Bryn and Pavel plan to carry the box together. Nobody has set off yet."
    (in "choose-ribbon" w.story)
      "Bryn plans to fetch the ribbon. Nobody has set off yet."
    True
      "Bryn, Nell and Pavel are together on Mirror Turn."))

(defn drawing [w]
  (cond
    (in "trace-brush" w.story)
      "The brush gave the card its oval. Nell added ears, and you put the card on the box."
    (in "bring-brush" w.story)
      "Bryn has set the brush beside the blank card. The drawing is not made yet."
    True
      "Nell wants an oval for her drawing, but the card is still blank."))

(setv story-type
  (connected-story
    "Frost's Box at the Bend"
    road.id
    "A broad cardboard box opens with a little bang on Mirror Turn. Nell catches a flap before it folds over her head. ‘It's for Frost!’ she says. Bryn and Pavel reach for the other sides. The plan was to take the box to Bryn's shop for a ribbon, but the box is much wider than Nell's arms. A blank card waits on a stool."
    "Help Nell make her card, try the box, and find a way to finish Frost's gift."
    {"shop-end" #("box-at-dock" "The gift waits on Dock Leaf, with Nell's card and the ribbon on the box.")
     "home-end" #("box-at-bend" "The gift waits on Mirror Turn, with Nell's card and the ribbon on the box.")}
    #(
      (Beat "hear-nell" "hear-nell" nell.id
        "Nell holds the flap up with both hands. ‘A box for Frost to sit in. A big one!’ She peers through her glasses at the blank card. She wants to draw Frost on it, but the face she makes in the air keeps going long and thin. ‘An egg face,’ she says. ‘Not a long face. Can you help me find one?’"
        "Nell wants an oval face on her card."
        :pattern "listen to ?thing at the corner")

      (Beat "bring-brush" "bring-brush" bryn.id
        "Bryn smiles. ‘Frost's brush is a little oval. I'll get it.’ They go to the house and return with the small wooden brush, setting it on the stool beside the card. Its plain back is just the shape Nell wanted. ‘We can draw around it and then I'll take it home again. The brush is for Frost, not part of the present.’"
        "Bryn brought Frost's brush outside."
        :after #("hear-nell")
        :reveal #(#(brush.id stool))
        :pattern "ask ?thing to bring the brush")

      (Beat "trace-brush" "trace-brush" brush.id
        "You hold the card still and draw around the oval back of the brush. Nell adds two pointed ears and a long tail, then stands on her toes to see. ‘That's Frost!’ she says, very low, as if the cat might hear. You set the card on the broad top of the box. The brush stays on the stool; its wooden back has no pencil on it."
        "The card has an oval cat and rests on the box."
        :after #("bring-brush")
        :reveal #(#(card box))
        :pattern "trace around ?thing")

      (Beat "try-box" "try-box" nell.id
        "Nell takes one end of the box and Pavel takes the other. ‘I've got it,’ she says. They lift, but her end tips before they have taken a step. The long side bends with a dry crackle, and they lower the box onto the paving. Nell's mouth opens. ‘I thought it was light enough.’ Pavel crouches beside the bent side. The card is still on top."
        "Nell and Pavel's lift bent a side of the box."
        :after #("trace-brush")
        :reveal #(#(box road.id))
        :pattern "try lifting the box with ?thing")

      (Beat "restore-box" "restore-box" pavel.id
        "Pavel presses the bent side gently from inside while you hold the opposite flap. The side stands again, though a pale crease remains. He lifts the box back onto the mat, with the card still on top. ‘Light isn't the same as easy to carry,’ he says. Nell touches the crease. ‘It looks like a folded ear.’ She doesn't seem quite so worried."
        "Pavel set the creased box back on the mat."
        :after #("try-box")
        :reveal #(#(box mat))
        :pattern "straighten the box with ?thing")

      (Beat "compare-plans" "compare-plans" pavel.id
        "Pavel holds his arms wide beside the box. ‘Bryn and I could carry it between us to the shop. Nell can walk with us.’ Bryn looks toward Dock Leaf. ‘Or I could go for the ribbon, and you could bring it back here. Then the box wouldn't have to travel at all.’ Nell considers the crease. ‘I want Frost to have room inside,’ she says."
        "Pavel and Bryn offered two ways to finish the gift."
        :after #("restore-box")
        :pattern "weigh the two plans with ?thing")

      (Beat "ask-ears" "ask-ears" nell.id
        "Nell points to her drawing. ‘The ears are the best bit. I made one a little bigger because Frost was looking at me when I thought of it.’ She curls a finger into a tail and makes it swing. ‘I didn't draw a mouth. Frost can have any mouth it likes.’ She asks you which ear you saw first, then laughs at your answer."
        "Nell chose the ears for her drawing."
        :after #("trace-brush")
        :pattern "ask ?thing about the ears")

      (Beat "ask-crease" "ask-crease" pavel.id
        "Pavel makes a line across his palm. ‘That was where the side gave when Nell and I lifted. I was watching my end and didn't see hers tip soon enough.’ He gives Nell a small smile. ‘You told me you had it, and I took that to mean the whole end was steady. Next time I'll look before we take the weight.’"
        "Pavel noticed his part in the failed lift."
        :after #("try-box")
        :pattern "ask ?thing about the crease")

      (Beat "ask-brush" "ask-brush" bryn.id
        "‘The brush is mine, and I use it for Frost,’ Bryn says. ‘The back is a good size for Nell's picture. It has a round edge, too, so a pencil can go all the way around.’ They rub a thumb across their palm, remembering the shape. ‘I like that she found a use for it without needing to change it.’"
        "Bryn explained why the brush was suitable for the drawing."
        :after #("bring-brush")
        :pattern "ask ?thing about the oval")

      (Beat "ask-card" "ask-card" pavel.id
        "Pavel holds his hands apart as if making a frame around a small picture. ‘I saw Nell put those ears on after the oval was drawn. She took longer over the tail than both ears together.’ He smiles. ‘A gardener has to pay attention to the little things. A big box needs looking at carefully too, particularly if two people are going to lift it.’"
        "Pavel watched Nell finish the drawing."
        :after #("trace-brush")
        :pattern "ask ?thing about the drawing")

      (Beat "ask-gift" "ask-gift" nell.id
        "‘I want Frost to go in and turn around,’ Nell says. She turns around herself, boots making a little scrape on the paving. ‘And I want the card on the outside, so I can see it.’ She stops with her arms out. ‘Maybe Frost will look at the card too. Or maybe it will only look at the box.’"
        "Nell wants room inside and her card outside."
        :after #("restore-box")
        :pattern "ask ?thing about the gift")

      (Beat "choose-carry" "choose-carry" pavel.id
        "‘Let's take it together,’ you suggest. Pavel looks to Bryn, who nods. Each adult can hold one end, and Nell will walk alongside rather than carry. The box stays on its mat while they get ready. ‘I can see both ends now,’ Pavel says as he stretches his arms and smiles at Nell. She offers to watch the card so it doesn't slide."
        "Bryn and Pavel chose to carry the box together."
        :after #("compare-plans")
        :group "gift-route"
        :pattern "choose the shared carry with ?thing")

      (Beat "choose-ribbon" "choose-ribbon" bryn.id
        "‘The ribbon can come to the box,’ you suggest. Bryn looks at the crease and nods. They can fetch ribbon from the shop while Nell stays with Pavel; you can bring it back to the bend. The box stays on its mat. Nell pats its top. ‘Then it can rest right here,’ she says. Pavel agrees to wait with her."
        "Bryn chose to fetch ribbon instead of moving the box."
        :after #("compare-plans")
        :group "gift-route"
        :pattern "choose the ribbon trip with ?thing")

      (Beat "carry-box" "carry-box" pavel.id
        "Bryn first takes the brush back into the house. Then they and Pavel lift an end each. Nell walks beside them, keeping an eye on her card. The adults carry the box around the bend to Dock Leaf and set it on a low rail outside the shop. The card stays on top. ‘Two ends, two people,’ Pavel says, breathing a little harder."
        "Bryn and Pavel carried the box to Dock Leaf."
        :after #("choose-carry")
        :reveal #(#(brush.id home.id) #(bryn.id dock.id)
                  #(pavel.id dock.id) #(nell.id dock.id) #(box rail))
        :pattern "carry the box to dock with ?thing")

      (Beat "shop-ribbon" "shop-ribbon" bryn.id
        "Bryn slips into the shop and comes back with a long gray ribbon. They lay it across the box beside Nell's card. ‘I thought the box would fit on my arm,’ they admit. ‘I was looking at the ribbon, not the box.’ Nell holds the end of the ribbon up to the light. Pavel rests his hands on the rail and lets out a long breath."
        "Bryn brought ribbon out and laid it on the box."
        :after #("carry-box")
        :reveal #(#(ribbon box))
        :pattern "ask ?thing for ribbon at the shop")

      (Beat "tie-at-dock" "tie-at-dock" nell.id
        "Nell holds a loop while you draw the other end through. The ribbon is long enough to go around the box without pressing the card flat. Bryn steadies the broad side, and Pavel watches the other end. ‘It looks like a present now,’ Nell says. She gives the loop a gentle pull, then leaves it alone when the knot holds."
        "Nell and the visitor tied the ribbon on the box."
        :after #("shop-ribbon")
        :pattern "tie the ribbon with ?thing")

      (Beat "shop-end" "shop-end" nell.id
        "Nell steps back from the rail and looks at her card, then at the broad opening under the ribbon. ‘Frost can still get in,’ she says. Bryn bends to see the opening too. Pavel points out that the box will need another shared carry home; for now it stays where they set it. Nell touches the loop once and smiles."
        "The box with its decoration remains on the rail at Dock Leaf."
        :after #("tie-at-dock")
        :pattern "show the dock gift to ?thing")

      (Beat "send-bryn" "send-bryn" bryn.id
        "Bryn picks up Frost's brush and returns it to the house before setting off for Dock Leaf. Nell stays by the mat with Pavel, who offers her his hand; she takes it. ‘I'll meet you outside the shop,’ Bryn tells you. Their boots sound on the paving as they round the bend. The box and its card remain at the corner."
        "Bryn returned the brush and went to Dock Leaf."
        :after #("choose-ribbon")
        :reveal #(#(brush.id home.id) #(bryn.id dock.id))
        :pattern "send ?thing for the ribbon")

      (Beat "fetch-ribbon" "fetch-ribbon" bryn.id
        "Bryn goes into the shop and returns with a long gray ribbon. They set it on the low rail outside for you. ‘Will you take this to Nell? I'm going to stay here a little while.’ They hold up their empty hands. ‘Much easier to carry than that box, even if the trip is more modest.’ From here the bend is out of sight."
        "Bryn left ribbon on the rail for the visitor."
        :after #("send-bryn")
        :reveal #(#(ribbon rail))
        :pattern "ask ?thing to fetch the ribbon")

      (Beat "dress-box" "dress-box" box
        "You bring the ribbon back and lay it across the box. Nell holds one end while you loop the other underneath the broad side. Pavel keeps the box steady on the mat. The card stays in view above the knot. ‘It's like a handle that doesn't have to hold anything,’ Nell says, giving the loose end a little wave before you tie it."
        "The visitor brought the ribbon and tied it on the box."
        :after #("fetch-ribbon")
        :carry #(ribbon)
        :reveal #(#(ribbon box))
        :pattern "dress ?thing with ribbon")

      (Beat "home-end" "home-end" pavel.id
        "Pavel looks at the crease, then at the space inside the box. ‘It didn't need another lift after all.’ Nell leans over to check the card. ‘And it didn't get any more folded ears,’ she says. The box is still on the mat outside, ready for Bryn and Nell to take home later. Pavel sits beside Nell while she studies her drawing."
        "The box with its decoration remains on the mat at Mirror Turn."
        :after #("dress-box")
        :pattern "finish at the bend with ?thing")
    )
    :rooms [road.id dock.id home.id shop.id]
    :closed [home.id shop.id]
    :cast {bryn.id road.id nell.id road.id pavel.id road.id}
    :props {brush.id home.id
            mat road.id stool road.id box mat card stool
            rail dock.id ribbon None}
    :local {
      mat (Entity "feature" "the flat mat" #("mat")
            "A flat mat beside the public path.")
      stool (Entity "feature" "the little stool" #("stool")
              "A low stool with a smooth top.")
      box (Entity "feature" "the gift box" #("box" "gift")
            "A broad cardboard box with flaps and room inside.")
      card (Entity "feature" "the drawing card" #("card")
             "A small card for Nell's drawing.")
      rail (Entity "feature" "the low rail" #("rail")
             "A low rail outside the shop, with a broad top.")
      ribbon (Entity "item" "the gray ribbon" #("ribbon")
               "A long gray ribbon.")}
    :fixtures [brush.id mat stool box card rail]
    :open-holders {mat "on" stool "on" box "on" rail "on"}
    :aliases {bryn.id #("bryn") nell.id #("nell") pavel.id #("pavel")
              brush.id #("brush" "frost brush")}
    :answers {"where is frosts brush" brush-place
              "where is the gift" box-place
              "where is the card" card-place
              "where is the ribbon" ribbon-place
              "what happened to the box" box-history
              "who is travelling" travellers
              "what is on the card" drawing}
    :village v))

(setv common
  #("listen to nell at the corner"
    "where is frosts brush"
    "what is on the card"
    "ask bryn to bring the brush"
    "where is frosts brush"
    "what is on the card"
    "where is the card"
    "trace around brush"
    "where is the card"
    "what is on the card"
    "where is the gift"
    "what happened to the box"
    "try lifting the box with nell"
    "where is the gift"
    "what happened to the box"
    "straighten the box with pavel"
    "where is the gift"
    "what happened to the box"
    "weigh the two plans with pavel"))

(setv shop-route
  #("who is travelling"
    "choose the shared carry with pavel"
    "who is travelling"
    "where is the gift"
    "where is frosts brush"
    "carry the box to dock with pavel"
    "where is the gift"
    "where is frosts brush"
    "who is travelling"
    "go to dock leaf"
    "where is the ribbon"
    "ask bryn for ribbon at the shop"
    "where is the ribbon"
    "tie the ribbon with nell"
    "show the dock gift to nell"))

(setv home-route
  #("who is travelling"
    "choose the ribbon trip with bryn"
    "who is travelling"
    "where is the gift"
    "where is frosts brush"
    "send bryn for the ribbon"
    "where is the gift"
    "where is frosts brush"
    "who is travelling"
    "go to dock leaf"
    "where is the ribbon"
    "ask bryn to fetch the ribbon"
    "where is the ribbon"
    "take ribbon"
    "where is the ribbon"
    "go to mirror turn"
    "where is the ribbon"
    "dress box with ribbon"
    "where is the ribbon"
    "finish at the bend with pavel"))

(setv optional-talk
  #("ask nell about the ears"
    "ask pavel about the crease"
    "ask bryn about the oval"
    "ask pavel about the drawing"
    "ask nell about the gift"))

(setv walkthroughs
  {"shop-end" (+ common shop-route)
   "home-end" (+ common home-route)})

(setv optional-walkthroughs
  {"shop-end" (+ common optional-talk shop-route)
   "home-end" (+ common optional-talk home-route)})
