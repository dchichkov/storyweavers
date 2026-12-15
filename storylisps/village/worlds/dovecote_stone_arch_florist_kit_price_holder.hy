"Em, Nell, and the Turning Card."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "stone-arch-florist-kit-price-holder")
      shop (v.fact "stone-arch-florist")
      road (v.fact "pear-tree-row")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      ground "turning-card-ground"
      stand "turning-card-stand"
      card "turning-card-price-card"
      stone "turning-card-flat-stone")

(assert (= (holder.attribute "base") "steel"))
(assert (and (= (holder.one "owner") shop.id)
             (holder.allowed? "lend" em.id)
             (holder.allowed? "shift" em.id)))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (in shop.id (nell.targets "works-at"))))
(assert (and (= (road.attribute "access") "open")
             (in "church-spinney" (road.targets "joins"))))
(assert (= (shop.one "street") road.id))

(setv entry-room road.id
      anchor-facts #("stone-arch-florist-kit-price-holder"
                     "stone-arch-florist" "pear-tree-row" "em-daw" "nell-reed"))

(defn holder-place [w] (at-item w holder.id))
(defn card-place [w] (at-item w card))
(defn stone-place [w] (at-item w stone))

(defn price-answer [w]
  (cond
    (in "hear-price" w.story)
      "Nell told you the price is six. The nine is on the other face of the card."
    (in "wrong-price" w.story)
      "Em heard nine, but Nell has not yet given you the price."
    (in "hear-call" w.story)
      "Em thinks Nell called nine. You have not yet heard Nell's answer yourself."
    True "Nell's call was lost in the noise. You have not yet heard the price."))

(defn card-answer [w]
  (cond
    (in "clip-end" w.story)
      "The six faces up on the stand, held by the price holder."
    (in "stone-card" w.story)
      "The six faces up on the stand, with the flat stone holding the card."
    (in "loan-card" w.story)
      "The six faces up on the stand. It is not clipped yet."
    (in "weight-card" w.story)
      "The six faces up on the stand. Em has not put the stone on it yet."
    (in "card-slips" w.story)
      "The card slipped from the stand. Its two faces still say six and nine."
    (in "wrong-price" w.story)
      "Em set the card on the stand with the nine facing up."
    True "The card is off the stand. One face says six and the other says nine."))

(defn plan-answer [w]
  (cond
    (in "clip-end" w.story)
      "You used the lent holder on Nell's card; the holder remains on the stand."
    (in "hand-end" w.story)
      "Em handed the holder to Nell. The stone holds the card on the stand."
    (in "choose-loan" w.story)
      "Em agreed to lend you the holder for the card."
    (in "choose-hand" w.story)
      "Em plans to use the stone on the card and give the holder to Nell."
    (in "carry-answer" w.story)
      "Em knows the price is six. There are two ways to settle the card and holder."
    True "No way of settling the card and holder has been chosen yet."))

(defn noise-answer [w]
  (cond
    (in "carry-answer" w.story)
      "You brought Nell's answer to Em: six, not nine."
    (in "hear-price" w.story)
      "Nell told you six. Em has not yet heard your answer."
    (in "card-slips" w.story)
      "Em heard nine over the cart. The card then slipped off the stand."
    (in "wrong-price" w.story)
      "Em heard nine over the cart and set that face up."
    (in "hear-call" w.story)
      "Em heard nine over the cart, but Nell has not yet confirmed it."
    True "A cart made Nell's call hard to hear."))

(setv story-type
 (connected-story
  "Em, Nell, and the Turning Card"
  road.id
  "A cart clatters along Pear Tree Row just as Nell calls across the road. Em cups an ear and answers, ‘Nine?’ A price card has fallen beside a small stand, and Em has the florist's gray holder in their hand. Nell waves from the other side. The cart goes on, but Em is already bending toward the card."
  "Get Nell's answer to Em, then settle the card and the holder."
  {"clip-end" #("card-clipped" "The six stays visible beneath the gray clip.")
   "hand-end" #("holder-to-nell" "Nell has the holder; the stone keeps the six in view.")}
  #(
   (Beat "hear-call" "hear-call" em.id
    "The wheels of the cart clack over the paving. Em calls back, ‘Nine, was it?’ Nell's mouth moves, but the last rattle eats her reply. Em looks at the card beside the stand and holds up the gray clip. ‘I can set this out for her,’ they say. They are certain they caught a number, though not quite certain which voice said it."
    "Em thought they heard nine." :pattern "listen to ?thing over the road")

   (Beat "wrong-price" "wrong-price" em.id
    "Em picks up the card and sets it on the stand with nine facing up. ‘There,’ they say, and smile toward Nell. The holder stays in their hand; they have not clipped it on. Nell raises both arms. Em takes the gesture for thanks until a breeze lifts one corner of the card and Nell calls again."
    "Em set the nine face up." :after #("hear-call")
    :reveal #(#(card stand)) :pattern "try the price with ?thing")

   (Beat "card-slips" "card-slips" nell.id
    "The card slides off the stand and lands beside the flat stone on the paving. Nell lets out a short laugh, then shakes her head. ‘That wasn't what I said!’ The cart is beyond the bend now, but she and Em are still calling from opposite sides. She waves you closer, holding up six fingers before lowering her hands."
    "The card, not held in place, slipped to the ground." :after #("wrong-price")
    :reveal #(#(card ground)) :pattern "watch the card with ?thing")

   (Beat "hear-price" "hear-price" nell.id
    "You come close enough to hear Nell's quiet voice. ‘Six, please. The nine is for another bunch, another day.’ She points to the two faces of the card, then toward Em. ‘I saw them put the wrong side up. I couldn't make myself heard over those wheels.’ She wants the six visible to anyone passing the stand."
    "Nell gave you the price six." :after #("card-slips")
    :pattern "learn the price from ?thing")

   (Beat "carry-answer" "carry-answer" em.id
    "You bring Nell's answer across: ‘Six, not nine.’ Em repeats it, then presses a hand to their forehead. ‘I was so ready to help that I made her sign say the wrong thing.’ They look at the card and the stone. ‘Shall I lend you the holder for the stand, or use the stone and give Nell her holder?’"
    "Em heard Nell's answer from you." :after #("hear-price")
    :pattern "carry the answer to ?thing")

   (Beat "choose-loan" "choose-loan" em.id
    "You suggest using the holder on the stand. Em turns the gray clip in their fingers. ‘All right. I'll lend it to you for Nell's card,’ they say. ‘That will leave the stone where it is.’ They have not handed the holder over yet, and the card is still where it fell. Nell waits for your answer across the road."
    "Em agreed to lend the holder." :after #("carry-answer")
    :group "holder-plan" :pattern "choose the clip with ?thing")

   (Beat "lend-holder" "lend-holder" em.id
    "Em places the holder in your hand. It is light, with a firm grip and a round edge; its plain gray face catches very little light. ‘It's the shop's,’ they say. ‘You can use it for this card.’ The clip opens under your fingers and closes again with a small movement. Em keeps watching Nell for a reply."
    "Em lent you the actual holder." :after #("choose-loan")
    :reveal #(#(holder.id "pack")) :pattern "borrow the holder from ?thing")

   (Beat "loan-card" "loan-card" nell.id
    "You lift the card from the paving and turn the six upward on the stand. Nell comes nearer and reads it from the side. ‘That's the one,’ she says. A corner lifts again, so you keep a finger there for a moment. The holder is still in your other hand; the card is not clipped yet."
    "You placed the six face up." :after #("lend-holder") :carry #(holder.id)
    :reveal #(#(card stand)) :pattern "set the six with ?thing")

   (Beat "loan-angle" "loan-angle" nell.id
    "Nell steps back a little and asks you to turn the card toward the path. You ease it around beneath your finger. ‘Now I can read it without leaning over the stand,’ she says. Em tries from farther along the paving and gives a bright nod. The clip has not moved from your hand, and Nell leaves its use to you."
    "Nell found a readable angle." :after #("loan-card") :carry #(holder.id)
    :pattern "find the reading angle with ?thing")

   (Beat "clip-end" "clip-end" nell.id
    "You open the holder and clip the card to the stand. The six remains in view when you take your finger away. Nell bends close, then straightens with a smile. ‘That will do. Thank you for bringing me the answer I couldn't send.’ Em gives a small bow toward the card. The holder is visible on the stand, doing its work."
    "The lent holder now secures the card." :after #("loan-angle") :carry #(holder.id)
    :reveal #(#(holder.id stand)) :pattern "secure the card with ?thing")

   (Beat "choose-hand" "choose-hand" em.id
    "You suggest the flat stone for the card, leaving the holder free for Nell. Em weighs that idea and nods. ‘She may want the clip herself. I'll use the stone and then give it to her.’ They still have the holder in their hand. Neither the stone nor the card has moved as a result of the choice."
    "Em chose the stone and a handover." :after #("carry-answer")
    :group "holder-plan" :pattern "choose the stone with ?thing")

   (Beat "weight-card" "weight-card" em.id
    "Em lifts the card, turns it over and sets the six face up on the stand. This time they read it aloud before moving their hand away. ‘Six. I can manage one small word,’ they say, and Nell laughs from the other side. The card is not held yet. Em keeps the gray holder in their other hand."
    "Em placed the six face up." :after #("choose-hand")
    :reveal #(#(card stand)) :pattern "turn the card with ?thing")

   (Beat "stone-card" "stone-card" em.id
    "Em picks up the flat stone and rests it on the edge of the card, clear of the six. The corner stops lifting. You read the number from the path, and Nell reads it too. ‘Much better than my first try,’ Em says. They still hold the clip; the stone, rather than the clip, is keeping the card in place."
    "Em weighted the card with the stone." :after #("weight-card")
    :reveal #(#(stone stand)) :pattern "weight the card with ?thing")

   (Beat "hand-ready" "hand-ready" nell.id
    "Nell comes over to the stand and studies the card. She moves her head from side to side, making sure the stone does not cover the number. ‘I can use the holder for another card later,’ she tells Em. ‘May I have it back now?’ Em opens their hand to show her the gray clip, but has not passed it yet."
    "Nell asked Em for the holder." :after #("stone-card")
    :pattern "offer the holder to ?thing")

   (Beat "hand-end" "hand-end" em.id
    "Em puts the holder into Nell's hand. She closes her fingers around it and thanks them. The stone remains on the stand, holding the six in view; the gray clip is no longer in Em's hand or on the stand. ‘Next time I'll wait for the whole answer,’ Em says. Nell grins. ‘Or come close enough to hear it.’"
    "Em handed the holder to Nell." :after #("hand-ready")
    :reveal #(#(holder.id nell.id)) :pattern "pass the holder with ?thing")

   (Beat "holder-detail" "holder-detail" em.id
    "Em tells you they brought the holder out from the florist's shop. ‘It belongs to the shop, not to me. I can lend it or shift it, though, and Nell knows it well.’ They rub a thumb along its rounded edge as they describe it. ‘The grip is firm. It doesn't need to be bright to hold a card.’"
    "Em explained the shop holder." :after #("hear-call")
    :pattern "ask ?thing about the holder")

   (Beat "mistake-detail" "mistake-detail" em.id
    "‘I heard the end of a word and filled in the rest,’ Em says. ‘Nell waved, so I thought I'd guessed right. Then the card went off the stand and she shook her head.’ They give you a quick smile, looking sorry. ‘I'm glad you went close enough to ask her. My first guess wasn't much use to anyone.’"
    "Em described their mistaken guess." :after #("carry-answer")
    :pattern "ask ?thing about the guess")

   (Beat "card-detail" "card-detail" nell.id
    "Nell explains why the card has two numbers. ‘I use one face for a bunch at six and the other for a bunch at nine. Today it's the six.’ She traces the shape of the number in the air. ‘If I turn the card, I have to remember which bunch is out. A visitor shouldn't have to guess what I meant.’"
    "Nell explained the two faces." :after #("hear-price")
    :pattern "ask ?thing about the two numbers")

   (Beat "wind-detail" "wind-detail" nell.id
    "‘I saw the corner lift before it went,’ Nell says. ‘I thought I had time to call, but the wheels were louder than I was.’ She spreads her fingers to show how little of the card the breeze caught. ‘A grip at the edge would help. So would a weight, as long as it didn't sit on the number.’"
    "Nell described the lifted corner." :after #("card-slips")
    :pattern "ask ?thing about the breeze")

   (Beat "signal-detail" "signal-detail" em.id
    "You try a quiet signal with Em: six fingers held up, then a point toward the card. They copy it and look toward Nell. She returns the six with a smile. ‘That would have helped when the cart was passing,’ Em says. ‘But I might still have needed to ask what the six was for.’ You lower your hands together."
    "You and Em tried a visible signal." :after #("carry-answer")
    :pattern "try a quiet signal with ?thing")

   (Beat "reading-detail" "reading-detail" nell.id
    "Nell invites you to stand where a passer might pause. From there the stand is low, and the two sides of the card would give very different answers. ‘I want people to see the price without picking it up,’ she says. She steps beside you for a moment, then points out the open space between the stand and the path."
    "Nell showed you the reading place." :after #("hear-price")
    :pattern "find the reading place with ?thing")
   )
  :rooms [road.id]
  :cast {em.id road.id nell.id road.id}
  :props {holder.id em.id ground road.id stand road.id card ground stone ground}
  :local {ground (Entity "feature" "the paving patch" #("patch")
                         "A clear patch of paving beside the stand.")
          stand (Entity "feature" "the small stand" #("stand")
                        "A low stand by the path, with room for a price card.")
          card (Entity "feature" "the price card" #("card")
                       "A card with six on one face and nine on the other.")
          stone (Entity "feature" "the flat stone" #("stone")
                        "A small flat stone, broad enough to hold a card's edge.")}
  :fixtures [ground stand card stone]
  :open-holders {ground "on" stand "on"}
  :aliases {em.id #("em") nell.id #("nell") holder.id #("price holder" "holder")}
  :answers {"where is the price holder" holder-place
            "where is the price card" card-place
            "where is the flat stone" stone-place
            "what is the price" price-answer
            "which way is the card" card-answer
            "what is the plan" plan-answer
            "what happened across the road" noise-answer}
  :village v))

(setv common
 #("listen to em over the road"
   "where is the price card"
   "where is the price holder"
   "try the price with em"
   "where is the price card"
   "where is the price holder"
   "watch the card with nell"
   "where is the price card"
   "where is the price holder"
   "learn the price from nell"
   "carry the answer to em"))

(setv loan-route
 #("choose the clip with em"
   "where is the price holder"
   "borrow the holder from em"
   "where is the price holder"
   "where is the price card"
   "set the six with nell"
   "where is the price card"
   "find the reading angle with nell"
   "where is the price holder"
   "secure the card with nell"
   "where is the price holder"
   "where is the price card"))

(setv hand-route
 #("choose the stone with em"
   "where is the price card"
   "turn the card with em"
   "where is the price card"
   "where is the flat stone"
   "weight the card with em"
   "where is the flat stone"
   "offer the holder to nell"
   "where is the price holder"
   "pass the holder with em"
   "where is the price holder"
   "where is the price card"))

(setv optional-route
 #("ask em about the holder"
   "ask em about the guess"
   "ask nell about the two numbers"
   "ask nell about the breeze"
   "try a quiet signal with em"
   "find the reading place with nell"
   "what is the price"
   "what is the plan"))

(setv walkthroughs
 {"clip-end" (+ common loan-route)
  "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
 {"clip-end" (+ common optional-route loan-route)
  "hand-end" (+ common optional-route hand-route)})
