"Orla and Asha make a show of a fold on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      weight (v.fact "dock-leaf-food-store-donation-scale-check-weight")
      store (v.fact "dock-leaf-food-store")
      scale (v.fact "dock-leaf-food-store-donation-scale")
      road (v.fact "basin-edge")
      dock (v.fact "dock-leaf")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn"))

(assert (and (= (weight.one "owner") store.id)
             (= (weight.one "kept-at") scale.id)
             (= (weight.attribute "base") "steel")
             (= (weight.attribute "mark") "none")))
(assert (and (weight.allowed? "take" orla.id)
             (weight.allowed? "lend" orla.id)
             (weight.allowed? "shift" orla.id)))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")))
(assert (and (= (get store.fields "access") "staff")
             (= (get scale.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (in dock.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("dock-leaf-food-store-donation-scale-check-weight"
                     "dock-leaf-food-store"
                     "dock-leaf-food-store-donation-scale"
                     "basin-edge" "dock-leaf" "orla-finn" "asha-finn")
      table "fold-show-table"
      tray "fold-show-tray"
      rail "fold-show-rail"
      card "fold-show-card"
      flap "fold-show-flap"
      pattern "fold-show-pattern"
      scissors "fold-show-scissors"
      scrap "fold-show-ribbon-scrap")

(defn weight-place [w] (at-item w weight.id))
(defn card-place [w] (at-item w card))
(defn scrap-place [w] (at-item w scrap))
(defn pattern-state [w]
  (cond
    (in "fold-card" w.story)
      "The fold covers the pattern again. The plain side is visible."
    (in "open-card" w.story)
      "The card is open and the blue pattern is visible."
    True "The card is folded. The blue pattern is covered."))
(defn show-state [w]
  (cond
    (in "fold-end" w.story)
      "The folded card is on the rail for a show of its plain side."
    (in "open-end" w.story)
      "The open card is on the table, with the check weight on it."
    (in "choose-fold" w.story)
      "Asha chose the folded show; the choice itself did not move the card."
    (in "choose-open" w.story)
      "Asha chose the open show; the choice itself did not move the weight."
    True "Asha has not chosen how to show the card."))
(defn ribbon-state [w]
  (if (in "cut-strip" w.story)
    "Asha cut a strip from the ribbon. The ribbon is too short to tie around the card, and the strip is on the table."
    "The ribbon has not been cut. It is long enough to tie around the card."))
(defn weight-plan [w]
  (cond
    (in "set-weight" w.story)
      "Orla moved the check weight onto the open card."
    (in "bring-weight" w.story)
      "Orla brought the check weight outside and set it on the tray."
    True
      "The check weight is at the Donation Scale. Orla can bring and shift it herself."))
(defn earlier-fold [w]
  (if (in "trace-fold" w.story)
    "Asha found that she had folded the blue pattern inside the card."
    "Asha saw her pattern disappear when she folded the card, but has not followed the fold with you yet."))

(setv story-type
 (connected-story
  "Asha's Vanishing Blue"
  road.id
  "‘It's gone!’ Asha holds up a folded card on a small table outside Dock Leaf Food Store. A moment ago she could see its blue pattern. Now the side facing her is plain. Orla, beside her, smiles but doesn't answer for her. A ribbon, a tray and a pair of scissors lie ready on the table. Asha wants a little show, not a lost pattern."
  "Help Asha find the pattern and make a show of the difference."
  {"fold-end" #("folded-show" "The folded card waits on the rail, its blue pattern hidden.")
   "open-end" #("open-show" "The open card stays on the table under Orla's check weight.")}
  #(
   (Beat "catch-corner" "catch-corner" asha.id
    "A breeze lifts one corner of the card. You hold it against the table before it can slide away. Asha lets out a breath. ‘I was going to show the blue, and now there's only white.’ Orla leans closer, her voice soft. ‘It didn't have far to go. Let's see what your hands did.’ Asha points to the fold."
    "You stopped the card sliding and Asha pointed out the fold."
    :pattern "catch the corner with ?thing")
   (Beat "trace-fold" "trace-fold" asha.id
    "You trace the fold with a finger while Asha watches. She follows the edge to the other side, then stops. ‘Oh. I folded the blue in, not out.’ She had wanted the pattern on the outside for her show. Orla doesn't open the card for her. Asha presses the plain flap lightly and asks you to help."
    "Asha found that her fold put the pattern inside."
    :after #("catch-corner") :pattern "trace the fold with ?thing")
   (Beat "open-card" "open-card" asha.id
    "You lift the flap and open the card flat. Blue dots and a short blue line appear together in the middle. Asha laughs. ‘There you are!’ The paper makes a dry sound against the table. She looks at the plain side of the flap, then back at the blue. The pattern wasn't rubbed off; the fold had covered it."
    "You opened the card and uncovered the pattern."
    :after #("trace-fold") :reveal #(#(flap None))
    :pattern "open the card with ?thing")
   (Beat "compare-sides" "compare-sides" asha.id
    "Asha points to the blue dots, then to the plain flap. ‘One turn of the paper, and people see something else.’ She wants the show to make that change a surprise. You compare the two sides without folding the card again. Orla asks what could stay the same while the card changes. Asha looks at the empty tray."
    "Asha noticed the difference between the sides with and without a pattern."
    :after #("open-card") :pattern "compare both sides with ?thing")
   (Beat "ask-weight" "ask-weight" orla.id
    "Orla says the store has a check weight kept at its Donation Scale. ‘It's plain, and it's steel. I can bring it out for a short while.’ Asha likes the idea of a thing that doesn't have a blue side hidden underneath. Orla wants to handle the weight herself; she asks you to leave a clear place on the tray."
    "Orla offered to bring the store's check weight outside."
    :after #("compare-sides") :pattern "ask ?thing about the check weight")
   (Beat "bring-weight" "bring-weight" orla.id
    "Orla goes inside and returns with the check weight. She sets it on the tray outside, where you and Asha can see it. Its gray surface is plain in the soft light. ‘This is for the scale,’ she says, ‘so I'll take care of it.’ Asha bends close, then holds her hands behind her back to let Orla turn it."
    "Orla brought the check weight from the scale to the tray."
    :after #("ask-weight") :reveal #(#(weight.id tray))
    :pattern "bring the check weight with ?thing")
   (Beat "compare-weight" "compare-weight" orla.id
    "Orla turns the weight in her hand over the tray and sets it back in the same place. Asha looks for a dot or a line. ‘Still plain!’ she says. Orla smiles. ‘This one has no mark to find.’ You can compare the open card and the weight without saying that either one has changed its own surface."
    "Orla turned the plain weight and set it back on the tray."
    :after #("bring-weight") :pattern "compare the plain weight with ?thing")
   (Beat "plan-show" "plan-show" asha.id
    "Asha looks from the blue card to the gray weight. ‘We could show the plain fold on the rail and let people guess what's inside. Or leave the card open, with the weight on it, so they see blue and gray together.’ Orla says she'll move the weight if Asha chooses that. Asha waits for you to help her decide."
    "Asha proposed a folded show or an open show."
    :after #("compare-weight") :pattern "plan the show with ?thing")

   (Beat "choose-fold" "choose-fold" asha.id
    "‘Let's make them guess,’ Asha says when you point to the rail. She wants the plain side facing out first, with the blue hidden inside. The card stays open on the table for now; choosing the show hasn't folded it. Orla leaves the check weight on its tray. Asha reaches for the edge of the card and waits for your help."
    "Asha chose a show with the card folded."
    :after #("plan-show") :group "show-choice"
    :pattern "choose the folded show with ?thing")
   (Beat "fold-card" "fold-card" asha.id
    "You hold the card steady while Asha brings the flap across. The blue dots and line disappear under it, and the plain side faces up again. ‘Now I know where they went,’ she says. The folded card is still on the table. Asha lays the ribbon across it, ready to tie it before it goes on the rail."
    "Asha folded the flap over the blue pattern."
    :after #("choose-fold") :reveal #(#(flap card))
    :pattern "fold the card with ?thing")
   (Beat "cut-strip" "cut-strip" asha.id
    "Asha cuts a narrow strip from the ribbon to make a little tag. The scissors make a crisp sound, and the strip falls onto the table. Then she tries the remaining ribbon around the card. Its ends won't meet. ‘Oh. I wanted both,’ she says. You help her lay the short ribbon across the fold instead of tying it."
    "Asha cut a strip, leaving the ribbon too short to tie."
    :after #("fold-card") :reveal #(#(scrap table))
    :pattern "cut the ribbon with ?thing")
   (Beat "set-folded" "set-folded" asha.id
    "You carry the folded card the short distance to the low rail while Asha keeps the short ribbon across it. Together you set the card on the rail, plain side out. The blue remains under the flap. The cut strip stays on the table beside the scissors. Orla leaves the check weight on its tray and comes over to see."
    "You and Asha moved the folded card to the rail."
    :after #("cut-strip") :reveal #(#(card rail))
    :pattern "set the folded card with ?thing")
   (Beat "fold-end" "fold-end" asha.id
    "Asha stands beside the rail and asks Orla, ‘What do you think is on the other side?’ Orla looks at the plain fold and gives a guess with lots of detail: ‘A very small blue boat?’ Asha grins. She doesn't open the card yet. The short ribbon rests across it, and the cut strip is still on the table."
    "Asha began her guessing show at the rail."
    :after #("set-folded") :pattern "start the guessing show with ?thing")

   (Beat "choose-open" "choose-open" asha.id
    "Asha studies the blue dots. ‘I don't want to hide them this time. Let's put the gray weight beside the line and show both at once.’ Orla agrees to place it on the card. The card and weight remain where they are while they talk. Asha points to a clear corner, away from the blue marks."
    "Asha chose to show the open card with the weight."
    :after #("plan-show") :group "show-choice"
    :pattern "choose the open show with ?thing")
   (Beat "set-weight" "set-weight" orla.id
    "Orla lifts the check weight from the tray and sets it on the clear corner of the open card. The paper settles against the table. The blue dots and line remain visible beside the gray steel. Asha watches the corner rather than reaching for the weight. ‘It can hold the card while I point,’ she says."
    "Orla moved the check weight from the tray to the card."
    :after #("choose-open") :reveal #(#(weight.id card))
    :pattern "set the weight with ?thing")
   (Beat "turn-weight" "turn-weight" orla.id
    "Orla turns the weight in place on the clear corner, keeping it away from the blue marks. Asha bends down to see the other side. It is plain too. ‘The card gives us a surprise, but this doesn't,’ she says. Orla lets go of the weight, leaving it on the card. Asha tests a pointing gesture above the dots."
    "Orla turned the weight and left it on the card."
    :after #("set-weight") :pattern "turn the weight with ?thing")
   (Beat "open-end" "open-end" asha.id
    "Asha points first to the blue dots and then to the plain gray weight. ‘One has a pattern to hide. One doesn't,’ she says. Orla turns her head from one to the other as if seeing them for the first time, and Asha laughs. The card stays open under the weight; the ribbon is still long enough to tie."
    "Asha began her show of the open pattern and plain weight."
    :after #("turn-weight") :pattern "start the blue show with ?thing")

   (Beat "ask-fold" "ask-fold" asha.id
    "‘I meant to fold the blue out,’ Asha says. ‘I was watching the edge, not the dots, and I turned it the wrong way.’ She smiles at the thought of her own surprise. She says she saw the pattern before the first fold, then saw a plain side. She didn't see the blue disappear from the paper itself."
    "Asha described her earlier mistake."
    :after #("trace-fold") :pattern "ask ?thing about the first fold")
   (Beat "ask-pattern" "ask-pattern" asha.id
    "Asha draws the shape in the air: a short line and a row of dots. ‘I wanted something people could notice from a little way off,’ she says. The blue is not writing, and the dots aren't a count of anything in the store. She likes how the line gives her finger somewhere to start when she shows it."
    "Asha described the blue line and dots."
    :after #("open-card") :pattern "ask ?thing about the blue marks")
   (Beat "ask-shelf" "ask-shelf" orla.id
    "Orla describes the place of the check weight at the Donation Scale. Before she brought it out, it was kept on a high shelf there. She uses it for weighing, not as a decoration for the store. ‘I wanted Asha to see a plain thing next to her pattern,’ she says, ‘so I brought the actual weight for a little while.’"
    "Orla described where the weight had been kept."
    :after #("bring-weight") :pattern "ask ?thing about the high shelf")
   (Beat "ask-guess" "ask-guess" orla.id
    "Orla says she first thought the blue might have rubbed off when Asha called out. ‘I hadn't seen her make the fold,’ she admits. Once the card was opened, she saw the marks inside. Asha gives her a quick smile. ‘You guessed wrong too!’ Orla answers, ‘That's why I like your idea of a guessing show.’"
    "Orla described what she thought before the card was opened."
    :after #("compare-sides") :pattern "ask ?thing what she first thought")
  )
  :rooms [road.id dock.id store.id scale.id]
  :closed [store.id scale.id]
  :cast {orla.id road.id asha.id road.id}
  :props {weight.id scale.id
          table road.id tray table rail road.id card table flap card
          pattern card scissors table scrap None}
  :local {
    table (Entity "feature" "the small table" #("table")
      "A small table outside the store, with room for a card and a tray.")
    tray (Entity "feature" "the gray tray" #("tray")
      "A shallow tray on the table.")
    rail (Entity "feature" "the low rail" #("rail")
      "A low rail beside the table, with a flat top.")
    card (Entity "feature" "Asha's card" #("card")
      "A card with a fold and a ribbon for Asha's show.")
    flap (Entity "feature" "the plain flap" #("flap")
      "The plain side of a fold in Asha's card.")
    pattern (Entity "feature" "the blue pattern" #("pattern" "blue marks")
      "Blue dots and a short blue line on Asha's card.")
    scissors (Entity "feature" "the scissors" #("scissors")
      "A pair of scissors on the table.")
    scrap (Entity "feature" "the ribbon strip" #("strip")
      "A narrow strip cut from the ribbon.")
  }
  :fixtures [weight.id table tray rail card flap pattern scissors scrap]
  :open-holders {table "on" tray "on" rail "on" card "on"}
  :holder-covers {card flap}
  :aliases {orla.id #("orla") asha.id #("asha") weight.id #("check weight" "weight")}
  :answers {"where is the check weight" weight-place
            "where is the card" card-place
            "where is the ribbon strip" scrap-place
            "is the pattern visible" pattern-state
            "what show did asha choose" show-state
            "what happened to the ribbon" ribbon-state
            "what did orla do with the weight" weight-plan
            "what happened at the first fold" earlier-fold}
  :village v))

(setv common
 #("catch the corner with asha"
   "trace the fold with asha"
   "is the pattern visible"
   "open the card with asha"
   "is the pattern visible"
   "compare both sides with asha"
   "ask orla about the check weight"
   "where is the check weight"
   "bring the check weight with orla"
   "where is the check weight"
   "compare the plain weight with orla"
   "plan the show with asha"))

(setv folded
 #("choose the folded show with asha"
   "is the pattern visible"
   "fold the card with asha"
   "is the pattern visible"
   "where is the ribbon strip"
   "cut the ribbon with asha"
   "where is the ribbon strip"
   "where is the card"
   "set the folded card with asha"
   "where is the card"
   "start the guessing show with asha"))

(setv opened
 #("choose the open show with asha"
   "where is the check weight"
   "set the weight with orla"
   "where is the check weight"
   "turn the weight with orla"
   "start the blue show with asha"))

(setv walkthroughs
 {"fold-end" (+ common folded)
  "open-end" (+ common opened)})

(setv optional-walkthroughs
 {"fold-end"
  (+ common
     #("ask asha about the first fold"
       "ask asha about the blue marks"
       "ask orla about the high shelf"
       "ask orla what she first thought")
     folded)
  "open-end"
  (+ common
     #("ask asha about the first fold"
       "ask asha about the blue marks"
       "ask orla about the high shelf"
       "ask orla what she first thought")
     opened)})
