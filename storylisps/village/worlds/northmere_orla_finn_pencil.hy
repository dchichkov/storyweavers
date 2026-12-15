"Orla's pencil helps a gift find a different way to travel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "orla-finn-pencil")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      bryn (v.fact "bryn-lake")
      home (v.fact "northmere-25-dock-leaf")
      dock (v.fact "dock-leaf")
      mirror (v.fact "mirror-turn"))

(assert (= (pencil.one "owner") orla.id))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (pencil.allowed? "lend" orla.id)
             (pencil.allowed? "shift" orla.id)))
(assert (= #((get orla.fields "pronouns")
             (get asha.fields "pronouns")
             (get bryn.fields "pronouns"))
           #("she" "she" "they")))
(assert (and (= (get home.fields "access") "family")
             (= (dock.attribute "access") "open")
             (in mirror.id (dock.targets "joins"))))

(setv entry-room dock.id
      anchor-facts #("orla-finn-pencil" "orla-finn" "asha-finn" "bryn-lake"
                     "northmere-25-dock-leaf" "dock-leaf" "mirror-turn")
      board "finn-gift-board"
      ribbon "finn-gift-ribbon"
      rack "finn-gift-rack"
      blocks "finn-gift-blocks"
      patch "finn-gift-patch"
      tray "finn-gift-tray"
      card "finn-gift-card"
      bench "finn-gift-bench")

(defn pencil-place [w] (at-item w pencil.id))
(defn board-place [w] (at-item w board))
(defn ribbon-place [w] (at-item w ribbon))
(defn card-place [w] (at-item w card))

(defn lift-history [w]
  (if (in "steady-board" w.story)
    "Asha tried to carry the board alone. It tipped, and you helped her settle it on the blocks."
    "Asha is trying to lift the board from the rack; no one has settled it on the blocks yet."))

(defn plan-state [w]
  (cond
    (in "visit-end" w.story)
      "Bryn came to Dock Leaf to see the gift."
    (in "walk-with-bryn" w.story)
      "Bryn has walked to Dock Leaf; Asha is waiting there."
    (in "carry-board" w.story)
      "Orla and Asha carried the board to Mirror Turn. Its ribbon came loose on Dock Leaf."
    (in "choose-visit" w.story)
      "Asha chose to invite Bryn over. The choice itself did not move the board."
    (in "choose-carry" w.story)
      "Asha chose the long carry. The choice itself did not move the board."
    (in "compare-plans" w.story)
      "Asha can choose the long carry or invite Bryn to come and see the board."
    True
      "Asha has not yet compared the two plans."))

(defn ribbon-history [w]
  (if (in "carry-board" w.story)
    "The ribbon came off during the carry and was left on Dock Leaf."
    "The ribbon has not come off during a carry."))

(setv story-type
  (connected-story
    "The Board Too Wide for Asha"
    dock.id
    "A painted board tips toward the pavement. Asha has one end in her arms, but the other is still on a low rack; the gift is much wider than she thought. Orla reaches toward her, and a red pencil shows in Orla's hand. Asha wants to give the board to Bryn on Mirror Turn. The paint is dry, the ribbon is tied, and the board is already too awkward for one person."
    "Help Asha try the board, then find a way for Bryn to receive it."
    {"carry-end" #("gift-on-mirror-turn"
                    "Bryn has the board on Mirror Turn; its ribbon is on Dock Leaf.")
     "visit-end" #("gift-on-dock-leaf"
                    "Bryn has come to the board on Dock Leaf; its ribbon is still attached.")}
    #((Beat "steady-board" "steady-board" asha.id
        "You catch the low end before it hits the paving. Asha tries a step, but the far edge swings away from her. ‘I thought I could tuck it under my arm,’ she says, breathing hard. Together you lower the board onto two blocks beside the rack. The ribbon stays tied. She lets go and looks at the wide painted water without a smile."
        "Asha failed to carry the board alone; it now rests on the blocks."
        :reveal #(#(board blocks))
        :pattern "steady the board with ?thing")
      (Beat "try-reach" "try-reach" orla.id
        "Orla takes one end while Asha puts her hands at the other. Their arms reach, but the board leaves little room between them to turn. They try the turn without lifting it from the blocks. ‘We can carry it together,’ Orla says softly, ‘but we'd need the full width of the path.’ Asha frowns at the ribbon hanging near the ground."
        "Orla and Asha tested their reach with the board still supported."
        :after #("steady-board")
        :pattern "try the reach with ?thing")
      (Beat "trace-route" "trace-route" orla.id
        "Orla points along Dock Leaf and around the turn to Mirror Turn. ‘Bryn is there today,’ she says. ‘We could take the board to them, or ask them to come here.’ Asha wants Bryn to see the whole picture at once. Orla takes out a blank card. She suggests a little route on one side and an invitation on the other."
        "Orla suggested a route card and an invitation."
        :after #("try-reach")
        :reveal #(#(card orla.id))
        :pattern "trace the route with ?thing")
      (Beat "lend-pencil" "lend-pencil" orla.id
        "Orla shows you her small red wooden pencil. ‘I brought this out from my desk. You may use it for the card, and then I'd like it back.’ She sets it on the tray. Asha holds the tray against a breeze and points to the side of the card she wants for the drawing. Orla keeps her hand clear so you can take the pencil."
        "Orla lent her pencil for the card and set it on the tray."
        :after #("trace-route")
        :reveal #(#(pencil.id tray))
        :pattern "borrow the pencil from ?thing")
      (Beat "mark-card" "mark-card" orla.id
        "Orla lays the card on the tray. You draw two short lines for Dock Leaf and Mirror Turn. On the other side you write Asha's invitation: ‘Bryn, please come and see your gift on Dock Leaf.’ Asha adds a small wave with her finger in the air, not on the card. ‘Either side might be useful,’ Orla says. The pencil is still in your hand."
        "The card now has a route and an invitation."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :reveal #(#(card tray))
        :pattern "mark the card with ?thing")
      (Beat "return-pencil" "return-pencil" orla.id
        "You give the pencil back to Orla. She runs her thumb along its smooth red side and holds it, ready to put away later. Asha studies the two sides of the card. ‘The lines look easy,’ she says. ‘The board doesn't feel easy.’ Orla glances from the little drawing to the actual wide board on its blocks."
        "Orla has her pencil back."
        :after #("mark-card")
        :carry #(pencil.id)
        :reveal #(#(pencil.id orla.id))
        :pattern "return the pencil to ?thing")
      (Beat "compare-plans" "compare-plans" asha.id
        "Asha stands by the blocks and considers both ways. Orla can help carry the board to Bryn, though the low ribbon may catch along the way. Or you can take the invitation to Bryn and ask them to walk over, leaving the board where it is. ‘I wanted to bring it to them,’ Asha says. ‘But I want them to see it even more.’"
        "Asha considered carrying the board or inviting Bryn."
        :after #("return-pencil")
        :pattern "weigh the plans with ?thing")

      (Beat "choose-carry" "choose-carry" asha.id
        "Asha decides on the long carry. ‘I made it for Bryn; I'd like to bring it to them if we can.’ Orla offers to take the far end and asks you to give them a clear start. Asha nods, then puts her hands near her end without lifting. The board remains on the blocks while the three of you get ready."
        "Asha chose the long carry; the board has not moved."
        :after #("compare-plans")
        :group "gift-plan"
        :pattern "choose the long carry with ?thing")
      (Beat "carry-board" "carry-board" orla.id
        "At your signal, Orla and Asha lift the board and carry it around to Mirror Turn. They set it on a bench near Bryn. On the way, the ribbon catches against the blocks and comes loose; it falls onto the patch by the rack. Asha sees it too late. The painted board has arrived, but the ribbon has not made the journey."
        "The board reached Mirror Turn; the ribbon fell on Dock Leaf."
        :after #("choose-carry")
        :reveal #(#(board bench) #(ribbon patch)
                  #(orla.id mirror.id) #(asha.id mirror.id))
        :pattern "signal the carry to ?thing")
      (Beat "show-board" "show-board" bryn.id
        "Bryn leans close to the painted water. ‘Those are the little white marks where the light sits,’ they say. Asha tells them she made the board for them, then admits that the ribbon caught as they started. Bryn can see the bare edge here; Asha tells them the ribbon fell back on Dock Leaf. They touch the dry paint with one careful finger."
        "Bryn saw the board and heard where the ribbon fell."
        :after #("carry-board")
        :pattern "show the painted water to ?thing")
      (Beat "carry-end" "carry-end" bryn.id
        "Bryn smiles at Asha. ‘I'd rather have the water than a perfect ribbon.’ They ask whether the board can stay on the bench while they make room for it, and Asha agrees. Orla offers to go back for the loose ribbon later. Asha stands beside Bryn, looking at the picture from the same side for the first time."
        "Bryn received the board on Mirror Turn."
        :after #("show-board")
        :pattern "leave the gift with ?thing")

      (Beat "choose-visit" "choose-visit" asha.id
        "Asha chooses to ask Bryn to come over. ‘The picture can stay still, and Bryn can do the walking.’ Orla smiles. Asha points to the invitation side of the card and asks you to take it to Bryn on Mirror Turn. She has not lifted the board; its painted face and tied ribbon remain on the blocks beside her."
        "Asha chose to invite Bryn; the board has not moved."
        :after #("compare-plans")
        :group "gift-plan"
        :pattern "choose a visit with ?thing")
      (Beat "fold-card" "fold-card" asha.id
        "You fold the card with the invitation inside and the little route on the outside. Asha presses the fold with a fingertip. ‘Please tell Bryn it isn't a long way,’ she says, then laughs. ‘They know that already. Just tell them I made something.’ You keep the folded card and leave the board supported on its blocks."
        "The visitor folded the invitation for Bryn."
        :after #("choose-visit")
        :carry #(card)
        :pattern "fold the invitation with ?thing")
      (Beat "deliver-card" "deliver-card" bryn.id
        "You find Bryn on Mirror Turn and hand them the folded card. They read the invitation, turn it over, and follow the pencil lines with a finger. ‘Asha drew me a way to a surprise?’ they ask. You tell them she made the gift, while the route was drawn with Orla's pencil. Bryn folds the card again and keeps it in their hand."
        "Bryn received Asha's invitation."
        :after #("fold-card")
        :carry #(card)
        :reveal #(#(card bryn.id))
        :pattern "deliver the invitation to ?thing")
      (Beat "walk-with-bryn" "walk-with-bryn" bryn.id
        "Bryn looks down Dock Leaf, then tucks the card into a pocket. ‘I can walk there now. I don't want Asha waiting and wondering.’ They set off along the adjoining street. You can follow at your own pace. When Bryn reaches the blocks, Asha is there with Orla; the wide board has not needed to make the turn."
        "Bryn walked from Mirror Turn to Dock Leaf."
        :after #("deliver-card")
        :reveal #(#(bryn.id dock.id))
        :pattern "invite a walk with ?thing")
      (Beat "visit-end" "visit-end" asha.id
        "Asha turns toward Bryn and points to the painted water. Bryn bends to see the small white marks and then notices the ribbon still tied around the board. ‘You brought me to the picture,’ they say. ‘That works perfectly.’ Asha's smile returns. The board remains on the blocks while Bryn looks, and Orla stands beside them with her pencil."
        "Bryn received the gift by coming to Dock Leaf."
        :after #("walk-with-bryn")
        :pattern "welcome bryn with ?thing")

      (Beat "gift-story" "gift-story" asha.id
        "Asha says she painted the board for Bryn after noticing how they stop to watch the light on the water. ‘I wanted them to have the whole bit, not just one little square.’ She holds her hands apart to show how wide she had imagined it. Then she stretches them farther and laughs. The real board needed rather more room."
        "Asha explained why she made the wide picture."
        :after #("steady-board")
        :pattern "ask ?thing about the picture")
      (Beat "pencil-story" "pencil-story" orla.id
        "Orla says the pencil is hers. Its wood is light and its red side is easy to find against a pale card. ‘I keep it at my desk at home, but I brought it out today,’ she says. She likes a pencil for a route because a line can be changed when a plan changes. She makes a little turn in the air with her finger."
        "Orla described her pencil and why she uses it."
        :after #("steady-board")
        :pattern "ask ?thing about her pencil")
      (Beat "lift-story" "lift-story" asha.id
        "Asha shows you how she first tried to get an arm around the board. Her other hand reaches out, but she stops short of touching anything. ‘I could hold my end. I just couldn't see what the other end was doing.’ She thanks you for catching it. Her face goes red for a moment, and then she shakes her head and smiles."
        "Asha recalled the first lift and its swinging end."
        :after #("steady-board")
        :pattern "ask ?thing about the first lift")
      (Beat "route-story" "route-story" orla.id
        "Orla points out the turn joining Dock Leaf to Mirror Turn. On a small card it takes only a short line; a wide board takes up rather more of the path. ‘A drawing is good for showing where,’ she says. ‘It doesn't tell you how much room your arms need.’ She spreads her hands, then brings them close together like the lines on a card."
        "Orla explained the difference between the route and the board's width."
        :after #("trace-route")
        :pattern "ask ?thing about the turn")
      (Beat "ribbon-story" "ribbon-story" asha.id
        "Asha remembers tying the ribbon around the board before the first lift. She chose it because it looked like a little line of light against the painted water. ‘I didn't think about how low it hung,’ she says. She rubs a spot of dry blue paint on her sleeve and adds, ‘I did remember to let the picture dry first.’"
        "Asha described tying the ribbon and drying the paint."
        :after #("steady-board")
        :pattern "ask ?thing about the ribbon"))
    :rooms [dock.id mirror.id home.id]
    :closed [home.id]
    :cast {orla.id dock.id asha.id dock.id bryn.id mirror.id}
    :props {pencil.id orla.id
            board rack
            ribbon board
            rack dock.id
            blocks dock.id
            patch dock.id
            tray dock.id
            card None
            bench mirror.id}
    :local {board (Entity "feature" "the gift board" #("board")
                    "A wide board painted with blue water and little white marks.")
            ribbon (Entity "feature" "the gift ribbon" #("ribbon")
                     "A long ribbon chosen by Asha for the painted board.")
            rack (Entity "feature" "the low rack" #("rack")
                   "A low support beside the public path.")
            blocks (Entity "feature" "the two blocks" #("blocks")
                     "Two low blocks, set far enough apart to support the board.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the rack.")
            tray (Entity "feature" "the writing tray" #("tray")
                   "A flat tray with room for a card and a pencil.")
            card (Entity "item" "the route card" #("card" "invitation")
                   "A card with two sides.")
            bench (Entity "feature" "the small bench" #("bench")
                    "A small bench on Mirror Turn, wide enough for the board.")}
    :fixtures [board ribbon rack blocks patch tray bench]
    :open-holders {rack "on" blocks "on" board "on" patch "on"
                   tray "on" bench "on"}
    :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn")
              pencil.id #("pencil")}
    :answers {"where is orlas pencil" pencil-place
              "where is the board" board-place
              "where is the ribbon" ribbon-place
              "where is the card" card-place
              "what happened at the first lift" lift-history
              "what is the plan" plan-state
              "what happened to the ribbon" ribbon-history}
    :village v))

(setv common
  #("steady the board with asha"
    "try the reach with orla"
    "trace the route with orla"
    "borrow the pencil from orla"
    "take pencil"
    "mark the card with orla"
    "return the pencil to orla"
    "weigh the plans with asha"))

(setv carry-route
  #("choose the long carry with asha"
    "signal the carry to orla"
    "go to mirror turn"
    "show the painted water to bryn"
    "leave the gift with bryn"))

(setv visit-route
  #("choose a visit with asha"
    "take card"
    "fold the invitation with asha"
    "go to mirror turn"
    "deliver the invitation to bryn"
    "invite a walk with bryn"
    "go to dock leaf"
    "welcome bryn with asha"))

(setv walkthroughs
  {"carry-end" (+ common carry-route)
   "visit-end" (+ common visit-route)})

(setv optional-walkthroughs
  {"carry-end"
   (+ common
      #("ask asha about the picture"
        "ask orla about her pencil"
        "ask asha about the first lift"
        "ask orla about the turn"
        "ask asha about the ribbon")
      carry-route)
   "visit-end"
   (+ common
      #("ask asha about the picture"
        "ask orla about her pencil"
        "ask asha about the first lift"
        "ask orla about the turn"
        "ask asha about the ribbon")
      visit-route)})
