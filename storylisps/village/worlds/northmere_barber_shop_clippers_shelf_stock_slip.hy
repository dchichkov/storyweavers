"Three Counters by the Barber Shop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "northmere-barber-shop-clippers-shelf-stock-slip")
      shop (v.fact "northmere-barber-shop")
      shelf (v.fact "northmere-barber-shop-clippers-shelf")
      lane (v.fact "northmere-lane")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      tray "pond-counter-tray"
      patch "pond-counter-patch"
      board "pond-counter-board"
      tin "pond-counter-tin"
      red "pond-counter-red"
      blue "pond-counter-blue"
      yellow "pond-counter-yellow"
      stand "pond-counter-stand")

(assert (and (= (slip.one "owner") shop.id)
             (= (slip.one "kept-at") shelf.id)))
(assert (and (= (slip.attribute "base") "paper")
             (= (get slip.fields "count") 3)
             (= (get slip.fields "unit") "item")))
(assert (and (slip.allowed? "shift" aled.id)
             (slip.allowed? "lend" aled.id)
             (= (get (get shelf.slots "shelf") "access") "keeper")))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")
             (in luka.id (aled.targets "child"))))
(assert (and (= (lane.attribute "access") "open")
             (= (shop.one "street") lane.id)
             (in shop.id (lane.targets "buildings"))
             (in aled.id (shop.targets "stewards"))))

(setv entry-room lane.id
      anchor-facts #("northmere-barber-shop-clippers-shelf-stock-slip"
                     "northmere-barber-shop"
                     "northmere-barber-shop-clippers-shelf"
                     "northmere-lane"
                     "aled-pond"
                     "luka-pond"))

(defn tower-answer [w]
  (if (in "try-tower" w.story)
    "Luka tried to balance the red counter on the blue one. It slipped onto the patch. He stopped it from rolling farther; the yellow counter was still on the tray."
    "Luka has not tried his stack yet. The three counters are on the tray."))

(defn game-answer [w]
  (cond
    (in "tin-end" w.story)
    "Luka made a sound game with the three counters in the tin."
    (in "row-end" w.story)
    "Luka made a row of three counters on the board."
    (in "choose-tin" w.story)
    "Luka chose the tin game. He and the visitor can move the counters into the tin."
    (in "choose-row" w.story)
    "Luka chose the row game. He and the visitor can move the counters onto the board."
    (in "discuss-games" w.story)
    "Luka has two ideas: a row on the board or a sound game in the tin. He has not chosen between them."
    True
    "Luka wants to make a game with his counters. He has not settled on a new game yet."))

(defn slip-answer [w]
  (cond
    (in "set-slip" w.story)
    "Aled brought the slip out and set it on the stand. It is the shop's slip, not one of Luka's counters."
    (in "fetch-slip" w.story)
    "Aled brought the slip out and holds it. It is the shop's slip, not one of Luka's counters."
    True
    "The shop's slip is kept at the Clippers Shelf. Aled has not brought it out."))

(defn red-answer [w] (at-item w red))
(defn blue-answer [w] (at-item w blue))
(defn yellow-answer [w] (at-item w yellow))
(defn slip-place [w] (at-item w slip.id))

(setv story-type
  (connected-story
    "Three Counters by the Barber Shop"
    lane.id
    "A little tin spins across the paving and bumps Aled's boot. Luka runs after it, then stops and grins. Three wooden counters wait on a tray beside a small board. ‘I was going to make a stack,’ he says. Aled catches the tin before it can roll again. The barber shop door is shut; the two of them have stopped outside on Northmere Lane."
    "Give Luka room to try his own game, then help him make the one he chooses."
    {"row-end" #("counter-row" "The three counters stay in a row on the board.")
     "tin-end" #("counter-tin" "The three counters stay together in the tin.")}
    #(
      (Beat "try-tower" "try-tower" luka.id
        "Luka sets the red counter on the blue one. For a moment it stays. He reaches for the yellow, but the red counter slips, drops onto the paving patch and rolls toward the kerb. Luka stops it with his boot. ‘Oh! I thought it was flat enough.’ The blue and yellow counters are still on the tray; the stack did not work."
        "Luka's first stack failed and the red counter rolled onto the patch."
        :reveal #(#(red patch))
        :pattern "try the tower with ?thing")

      (Beat "offer-stack" "offer-stack" luka.id
        "You offer to stack the counters for Luka. He shakes his head. ‘Please don't. I want to make it myself, even if it falls.’ Aled starts to reach down, then puts his hand back in his pocket. Luka gives him a quick smile. ‘You can help me think,’ he tells you, ‘but I want to do some of the moving.’"
        "Luka declined a stack made for him and asked to move some counters himself."
        :after #("try-tower")
        :pattern "offer to stack for ?thing")

      (Beat "ask-count" "ask-count" aled.id
        "Aled looks from the counters to the shop window. ‘Three,’ he says quietly. ‘That brings the stock slip to mind. It's for a count of three items, though it isn't a picture of them.’ Luka asks if the slip is another counter. ‘No. It belongs to the shop. I can bring it out and show you both what I mean.’"
        "Aled remembered the shop slip connected with a count of three items."
        :after #("offer-stack")
        :pattern "ask ?thing about the count")

      (Beat "fetch-slip" "fetch-slip" aled.id
        "Aled unlocks the shop, goes inside and lifts the slip from the high shelf. He closes the shop again and comes back with it in his hand. The small blue paper has a plain face and a plain back. ‘This is the slip for the count of three,’ he says. ‘There aren't three slips, and I haven't brought the stock out.’"
        "Aled brought the shop's stock slip from the shelf and holds it."
        :after #("ask-count")
        :reveal #(#(slip.id aled.id))
        :pattern "invite ?thing to bring the slip")

      (Beat "compare-three" "compare-three" luka.id
        "Luka points to each counter in turn: red, blue, yellow. ‘Three things here,’ he says. Aled nods. ‘And the slip is for a count of three items at the shop. The things don't have to look alike for the count to be the same.’ Luka laughs. ‘Good. I don't want a game with three bits of paper.’"
        "Luka counted his three counters and compared that count with the shop count."
        :after #("fetch-slip")
        :pattern "compare the three with ?thing")

      (Beat "discuss-games" "discuss-games" luka.id
        "Luka studies the board and then taps the side of the tin. ‘A row could be a little road,’ he says. ‘Or the tin could be a sound game. We could put the counters in one at a time and listen.’ Aled likes the road. Luka looks at you. ‘You can move one counter for me, if I get to do the others.’"
        "Luka proposed a row game and a tin game, with a part for the visitor."
        :after #("compare-three")
        :pattern "discuss games with ?thing")

      (Beat "choose-row" "choose-row" luka.id
        "‘The road,’ Luka decides. He points along the board, leaving room between his fingers. ‘Red first, then blue, then yellow. You can slide the red one to the start. I'll make the rest of the road.’ Aled agrees to watch the spaces rather than reach in. Nobody has moved a counter for the new game yet."
        "Luka chose the row game; the counters have not moved for it yet."
        :after #("discuss-games")
        :group "counter-game"
        :pattern "choose the road with ?thing")

      (Beat "row-red" "row-red" luka.id
        "At Luka's direction, you slide the red counter from the patch onto one end of the board. It makes a soft scrape against the wood. ‘A little farther,’ he says, and you stop where he points. He puts a finger beside it to show the space he wants for the next counter. The blue and yellow ones remain on the tray."
        "The visitor slid the red counter from the patch onto the board."
        :after #("choose-row")
        :reveal #(#(red board))
        :pattern "slide the red counter for ?thing")

      (Beat "row-blue" "row-blue" luka.id
        "Luka picks up the blue counter from the tray and sets it on the board beside the red one. At first he puts it close enough to touch. He draws it back a little and peers along the gap. ‘That's a place to cross,’ he says. Aled bends to see the road from Luka's side, keeping his hands clear."
        "Luka moved the blue counter from the tray onto the board."
        :after #("row-red")
        :reveal #(#(blue board))
        :pattern "make the blue crossing with ?thing")

      (Beat "row-yellow" "row-yellow" luka.id
        "Luka takes the yellow counter and puts it beyond the blue one. He leaves a wider gap this time, then presses each counter with one finger. None of them rolls. ‘The wide bit can be the turn,’ he says. He walks two fingers along the board, stopping at each counter while Aled follows the little journey with his eyes."
        "Luka moved the yellow counter from the tray onto the board."
        :after #("row-blue")
        :reveal #(#(yellow board))
        :pattern "finish the road with ?thing")

      (Beat "row-end" "row-end" luka.id
        "Luka sends his fingers back along the road, this time making a quiet clatter at the wide turn. ‘You moved the first one where I asked,’ he says. ‘I made the two spaces.’ Aled tries the journey with a single finger when Luka invites him. The red, blue and yellow counters remain on the board."
        "Luka's road remains on the board."
        :after #("row-yellow")
        :pattern "travel the counter road with ?thing")

      (Beat "choose-tin" "choose-tin" luka.id
        "‘The sound game,’ Luka decides. He points to the open tin. ‘Red first. You can send it in, and I'll do blue and yellow. We can hear whether the sound changes.’ Aled puts his ear a little closer, then laughs at himself and sits back. The choice is made, but the counters have not moved for the game yet."
        "Luka chose the tin game; the counters have not moved for it yet."
        :after #("discuss-games")
        :group "counter-game"
        :pattern "choose the sound game with ?thing")

      (Beat "tin-red" "tin-red" luka.id
        "You slide the red counter from the patch to the tin and tip it over the rim. It lands with one sharp clink. Luka holds up a finger. ‘One. Don't shake it yet; I want to hear the next one by itself.’ He leans close to the tin, ready with his other hand. Blue and yellow remain on the tray."
        "The visitor moved the red counter from the patch into the tin."
        :after #("choose-tin")
        :reveal #(#(red tin))
        :pattern "send the red counter to ?thing")

      (Beat "tin-blue" "tin-blue" luka.id
        "Luka lifts the blue counter from the tray and drops it into the tin. It clicks against the red counter before it reaches the bottom. ‘That was two sounds,’ he says. Aled says he heard the click as well as the clink. Luka smiles and holds up two fingers, then looks toward the yellow counter for the last turn."
        "Luka moved the blue counter from the tray into the tin."
        :after #("tin-red")
        :reveal #(#(blue tin))
        :pattern "add the blue sound with ?thing")

      (Beat "tin-yellow" "tin-yellow" luka.id
        "Luka takes the yellow counter and lets it fall into the tin. The three pieces make a short, bright clatter. He waits until the sound stops, then puts both hands around the tin without lifting it. ‘That one had more sounds than I could count,’ he says. Aled grins. ‘I heard three counters, though.’ Luka nods and checks them with his eyes."
        "Luka moved the yellow counter from the tray into the tin."
        :after #("tin-blue")
        :reveal #(#(yellow tin))
        :pattern "add the yellow sound with ?thing")

      (Beat "tin-end" "tin-end" luka.id
        "Luka taps the rim once. The counters answer with a faint rattle. ‘That can be the end of the game,’ he says, and lifts his hands away. Aled taps the paving beside the tin, making a much softer sound. Luka tries that too, then points inside. All three counters are together in the tin, ready for another game later."
        "Luka's three counters remain together in the tin."
        :after #("tin-yellow")
        :pattern "hear the last sound with ?thing")

      (Beat "tap-tin" "tap-tin" luka.id
        "You tap the rim of the little tin with a fingernail. Luka listens, then taps the paving with his own nail. ‘That one's much quieter,’ he says. He tries the rim again and makes a bright note. Aled smiles at the sound. Luka leaves the tin where it is; he seems pleased that a thing so small can be heard."
        "The visitor and Luka compared the sound of the tin with the paving."
        :pattern "tap the tin with ?thing")

      (Beat "ask-hands" "ask-hands" luka.id
        "‘I can pick the counters up, and I can move them,’ Luka says. He spreads his fingers and brings them together again. ‘The stack was harder than I thought. I don't mind you helping if I can say where your bit goes.’ Aled listens without answering for him. Luka gives you a firm nod, as if that settles an important part of the game."
        "Luka described what he can do and how he wants help."
        :after #("try-tower")
        :pattern "ask ?thing about his hands")

      (Beat "ask-slip" "ask-slip" aled.id
        "Aled explains that the blue slip is paper, with a plain face and back and a rounded edge. ‘It is kept at the Clippers Shelf,’ he says. ‘The shop owns it, and I can shift it or lend it. Today I brought it to show you the count, not to make it part of Luka's game.’ Luka nods at the distinction."
        "Aled described the shop's slip and his permission to shift or lend it."
        :after #("fetch-slip")
        :pattern "ask ?thing about the slip")

      (Beat "set-slip" "set-slip" aled.id
        "You point to the small stand beside Aled and ask whether the slip could rest there. He lays the actual blue slip on its flat top. The paper is light, but the air is still and it stays where he places it. ‘There,’ he says. ‘You can see it without my hand over it.’ Luka looks at the plain face without touching it."
        "Aled placed the shop slip on the stand."
        :after #("fetch-slip")
        :reveal #(#(slip.id stand))
        :pattern "ask ?thing to set the slip")

      (Beat "ask-miss" "ask-miss" luka.id
        "‘I saw the red one tilt before it fell,’ Luka says. He holds one hand at an angle to show you. ‘I was already reaching for yellow, so I didn't catch it with my hand. My boot stopped it instead.’ Aled says he had thought the stack might stay up too. Luka laughs. ‘Then we both got a surprise.’"
        "Luka described the failed stack as an earlier event."
        :after #("try-tower")
        :pattern "ask ?thing about the fall")
      )
    :rooms [lane.id shop.id shelf.id]
    :closed [shop.id shelf.id]
    :cast {aled.id lane.id luka.id lane.id}
    :props {slip.id shelf.id
            tray lane.id
            patch lane.id
            board lane.id
            tin lane.id
            red tray
            blue tray
            yellow tray
            stand lane.id}
    :local
    {tray (Entity "feature" "the counter tray" #("tray")
            "A shallow tray for Luka's wooden counters.")
     patch (Entity "feature" "the paving patch" #("patch")
             "A clear patch of paving beside the tray.")
     board (Entity "feature" "the game board" #("board")
             "A small, flat wooden board with room for a row of counters.")
     tin (Entity "feature" "the little tin" #("tin")
           "An open tin with a hard rim and room for the three counters.")
     red (Entity "feature" "the red counter" #("red counter")
           "A small red wooden counter.")
     blue (Entity "feature" "the blue counter" #("blue counter")
            "A small blue wooden counter.")
     yellow (Entity "feature" "the yellow counter" #("yellow counter")
              "A small yellow wooden counter.")
     stand (Entity "feature" "the small stand" #("stand")
             "A small stand with a flat top beside Aled.")}
    :details
    {slip.id "A small blue paper slip with a plain face and back and a rounded edge. It is the shop's slip for a count of three items."
     lane.id "Paving runs past the shut barber shop. Luka's tray and board are beside a clear patch."
     shop.id "The barber shop is shut while Aled and Luka are outside."
     shelf.id "The Clippers Shelf is inside the shop."}
    :aliases {aled.id #("aled")
              luka.id #("luka")
              slip.id #("stock slip" "slip")}
    :fixtures [slip.id tray patch board tin red blue yellow stand]
    :open-holders {tray "on" patch "on" board "on" tin "in" stand "on"}
    :answers
    {"where is the red counter" red-answer
     "where is the blue counter" blue-answer
     "where is the yellow counter" yellow-answer
     "where is the stock slip" slip-place
     "what happened to the tower" tower-answer
     "what game is luka making" game-answer
     "what is aled doing with the slip" slip-answer}
    :village v))

(setv common
  #("tap the tin with luka"
    "where is the red counter"
    "try the tower with luka"
    "where is the red counter"
    "offer to stack for luka"
    "ask aled about the count"
    "where is the stock slip"
    "invite aled to bring the slip"
    "where is the stock slip"
    "compare the three with luka"
    "discuss games with luka"))

(setv row-commands
  #("what game is luka making"
    "choose the road with luka"
    "what game is luka making"
    "where is the red counter"
    "slide the red counter for luka"
    "where is the red counter"
    "where is the blue counter"
    "make the blue crossing with luka"
    "where is the blue counter"
    "where is the yellow counter"
    "finish the road with luka"
    "where is the yellow counter"
    "travel the counter road with luka"))

(setv tin-commands
  #("what game is luka making"
    "choose the sound game with luka"
    "what game is luka making"
    "where is the red counter"
    "send the red counter to luka"
    "where is the red counter"
    "where is the blue counter"
    "add the blue sound with luka"
    "where is the blue counter"
    "where is the yellow counter"
    "add the yellow sound with luka"
    "where is the yellow counter"
    "hear the last sound with luka"))

(setv extra
  #("ask luka about his hands"
    "ask luka about the fall"
    "ask aled about the slip"
    "where is the stock slip"
    "ask aled to set the slip"
    "where is the stock slip"
    "what is aled doing with the slip"))

(setv walkthroughs
  {"row-end" (+ common row-commands)
   "tin-end" (+ common tin-commands)})

(setv optional-walkthroughs
  {"row-end" (+ common extra row-commands)
   "tin-end" (+ common extra tin-commands)})
