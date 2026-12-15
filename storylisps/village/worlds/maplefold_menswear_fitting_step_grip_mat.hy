"A card waits for a turn in the road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-menswear-fitting-step-grip-mat")
      shop (v.fact "maplefold-menswear")
      step (v.fact "maplefold-menswear-fitting-step")
      road (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      shelf "turn-card-high-shelf"
      paving "turn-card-paving"
      counter "turn-card-counter"
      tray "turn-card-tray"
      card "turn-card-card"
      chalk "turn-card-chalk"
      arrow "turn-card-arrow")

(assert (= (mat.attribute "base") "rubber"))
(assert (= (mat.one "owner") shop.id))
(assert (mat.allowed? "shift" tom.id))
(assert (= (get moss.fields "pronouns") "they"))
(assert (and (= (get step.fields "setting") "outside")
             (= (step.one "street") road.id)
             (in "red-sill" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("maplefold-menswear-fitting-step-grip-mat"
                     "maplefold-menswear" "maplefold-menswear-fitting-step"
                     "maple-drive" "tom-soto" "moss-dan"))

(defn mat-place [w]
  (at-item w mat.id))

(defn card-place [w]
  (at-item w card))

(defn route-state [w]
  (cond
    (or (in "draw-counter" w.story) (in "draw-tray" w.story))
    "The card has an arrow toward Red Sill as well as the address 42 Red Sill."
    (in "read-card" w.story)
    "The card says 42 Red Sill. It does not have the new arrow yet."
    True
    "Moss has a card, but you have not read its address yet."))

(defn hearing-state [w]
  (cond
    (in "miss-turn" w.story)
    "Moss heard left when Tom said shelf. The card fell as they turned."
    (in "call-moss" w.story)
    "The passing noise swallowed your call. Moss has not had a useful reply yet."
    True
    "Tom and Moss are trying to hear one another across a noisy stretch of Maple Drive."))

(defn plan-state [w]
  (cond
    (in "place-counter" w.story)
    "Tom set the mat on one corner of the card on the counter."
    (in "place-tray" w.story)
    "Tom set the mat under the tray on the paving; the card is in the tray."
    (in "choose-counter" w.story)
    "The counter is the choice. The card and mat have not moved there yet."
    (in "choose-tray" w.story)
    "The tray is the choice. The card and mat have not moved there yet."
    (in "compare" w.story)
    "Moss has offered the counter or the tray. Neither has been chosen yet."
    True
    "No place has been chosen for the card."))

(setv story-type
  (connected-story
    "Moss and the Card at the Turn"
    road.id
    "A card jumps from Moss Dan's fingers as traffic rattles along Maple Drive. They catch it against their coat, but their question is lost in the noise. Tom Soto is outside Maplefold Menswear, trying to answer. Moss wants to find Acorn Woodshop on Red Sill; Tom wants the shop's grip mat ready for the Fitting Step. The card has room for a clearer direction."
    "Help Moss get a direction they can read, and settle the card against the moving air."
    {"counter-end" #("card-on-counter"
                     "The card stays on the counter under the corner of the mat while Moss reads the arrow.")
     "tray-end" #("card-in-tray"
                  "The card stays in the tray, with the mat underneath it, while Moss reads the arrow.")}
    #(
      (Beat "call-moss" "call-moss" moss.id
        "You call to Moss, but traffic makes a long rattle just as you speak. They turn an ear toward you and shake their head. Tom raises a hand from outside the shop. ‘I can see you both, but I can't make out the question,’ he says. The sound passes, leaving a short quiet space and the card still in Moss's hand."
        "The first call was lost in the noise."
        :pattern "call to ?thing")

      (Beat "suggest-shouting" "suggest-shouting" tom.id
        "You suggest shouting the address. Tom gives a quick smile, then shakes his head. ‘More traffic could cover the important bit. Let's have something Moss can see as well.’ He points to the card in their hand and the counter outside the shop. Moss calls back, ‘I know the number. It's the turn I keep missing.’ A fresh clatter begins farther along the road."
        "Tom preferred a visible direction to a louder call."
        :after #("call-moss")
        :pattern "suggest shouting to ?thing")

      (Beat "miss-turn" "miss-turn" moss.id
        "Tom starts to say that the mat is on a shelf, but the next rattle covers most of the word. ‘Left?’ Moss asks. They turn too quickly, and the card slips from their fingers onto the paving. ‘Oh, that was the wrong sort of turn,’ they say. Tom waits for the sound to pass rather than calling another word into it."
        "Moss heard shelf as left and dropped the card."
        :after #("suggest-shouting")
        :reveal #(#(card paving))
        :pattern "watch ?thing miss the turn")

      (Beat "read-card" "read-card" moss.id
        "Moss bends beside you and turns the card so you can read it. ‘Forty two Red Sill,’ they say. ‘I wrote the address, not the way from here.’ They pass you a short piece of chalk. ‘Could you add an arrow? My hands are cold, and I'd rather you made a big one.’ The card remains on the paving for now."
        "Moss showed the address and gave you the chalk."
        :after #("miss-turn")
        :reveal #(#(chalk "pack"))
        :pattern "read the card with ?thing")

      (Beat "trace-route" "trace-route" moss.id
        "You and Moss look along the road to the junction. Tom points out where Maple Drive joins Red Sill; Acorn Woodshop is at number forty two on Red Sill. ‘That's the road, not a promise about which door will be open,’ Moss says. They want an arrow toward the junction they can read before they walk, rather than another call across traffic."
        "Moss identified the junction and wants an arrow toward it."
        :after #("read-card")
        :pattern "trace the route with ?thing")

      (Beat "request-mat" "request-mat" tom.id
        "Tom looks at the card on the paving and then at the counter. ‘The shop has a small grip mat,’ he says. ‘I can shift it for a little while. It belongs at the Fitting Step, so I'll be the one to fetch it and put it back afterward.’ Moss likes the idea of keeping the card still, but asks to see the mat first."
        "Tom agreed to fetch and handle the shop's mat."
        :after #("trace-route")
        :pattern "request the mat from ?thing")

      (Beat "fetch-mat" "fetch-mat" tom.id
        "Tom goes into the shop and comes back with the mat from its high shelf. It is small, brown and oval, with a plain face and a gray edge. He bends the light rubber a little and lets it settle flat in his hand. ‘Firm grip,’ he says. ‘I don't want it lost under a passing boot, though.’ Moss looks from the mat to the paving."
        "Tom fetched the mat and holds it."
        :after #("request-mat")
        :reveal #(#(mat.id tom.id))
        :pattern "fetch the mat with ?thing")

      (Beat "compare" "compare" moss.id
        "Moss points to the counter. ‘The mat could hold a corner of the card there, with the writing showing.’ Then they point to the shallow tray on the paving. ‘Or Tom could put the mat under that, and the card inside. The tray has a low edge to keep the card from sliding away.’ Tom says either is worth trying. Nothing has moved yet."
        "Moss offered a counter plan and a tray plan."
        :after #("fetch-mat")
        :pattern "compare the places with ?thing")

      (Beat "choose-counter" "choose-counter" moss.id
        "You choose the counter. Moss nods. ‘Up where I can read it without bending again. Leave enough of the card showing for a good big arrow.’ Tom takes a look at the clear surface and keeps the mat in his hand. The card is still on the paving. He waits for you to give him room before he moves either thing."
        "The counter was chosen; nothing moved yet."
        :after #("compare") :group "card-place-choice"
        :pattern "choose the counter with ?thing")

      (Beat "place-counter" "place-counter" tom.id
        "Tom picks up the card and sets it on the counter. He lays the mat across one corner, leaving the address and a broad blank space visible. Moss leans closer. ‘That looks like a place to write,’ they say. Tom gives the mat a light press, then lifts his hand away. The card stays on the counter with the mat resting on its corner."
        "Tom put the card and mat on the counter."
        :after #("choose-counter")
        :reveal #(#(card counter) #(mat.id counter))
        :pattern "settle the card on the counter with ?thing")

      (Beat "draw-counter" "draw-counter" moss.id
        "With the chalk Moss gave you, you draw a broad arrow in the clear space, pointing toward the Red Sill junction. A little chalk dust catches the soft light. Moss follows the line with one finger, stopping before the point. ‘I can see that from here,’ they say. The mat holds the corner; the address remains clear beside your new mark."
        "You drew the junction arrow on the card at the counter."
        :after #("place-counter") :carry #(chalk)
        :reveal #(#(arrow card))
        :pattern "draw the counter arrow with ?thing")

      (Beat "test-counter" "test-counter" tom.id
        "Tom taps the counter beside the card. The free edge lifts a little in the air, but the corner stays under the mat. Moss steps back and reads the address and the arrow without touching either. ‘That's much better than my guess,’ they say. Tom leaves the mat where it is for this short stop; he has not put it back on its shelf yet."
        "The card stayed under the mat during the counter test."
        :after #("draw-counter")
        :pattern "test the counter corner with ?thing")

      (Beat "counter-end" "counter-end" moss.id
        "Moss looks once along the arrow and then toward the junction. ‘Red Sill first. I can do that,’ they say. They leave the card on the counter for another moment while they work out where they are. Tom stands beside it, ready to return the shop's mat when they are finished. Traffic passes, and neither of them has to call over it."
        "Moss read the direction while the card stayed on the counter."
        :after #("test-counter")
        :pattern "finish at the counter with ?thing")

      (Beat "choose-tray" "choose-tray" moss.id
        "You choose the tray. Moss crouches to look at its low edge. ‘I can read the card in there, and it won't slide straight off the paving.’ Tom holds the mat above it without putting it down. The card remains where it fell. ‘Let's get the mat under the tray first,’ he says, ‘then we can see if the tray stays still.’"
        "The tray was chosen; nothing moved yet."
        :after #("compare") :group "card-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "place-tray" "place-tray" tom.id
        "Tom lifts the shallow tray, lays the rubber mat on the paving and sets the tray on top. Then he picks up the card and places it inside, face up. The tray's edge stands around the card without hiding the address. Moss watches the free corner settle. ‘Now there's room for the arrow,’ they say, and make space for your hand."
        "Tom put the mat under the tray and the card inside it."
        :after #("choose-tray")
        :reveal #(#(mat.id paving) #(tray mat.id) #(card tray))
        :pattern "settle the card in the tray with ?thing")

      (Beat "draw-tray" "draw-tray" moss.id
        "You crouch beside Moss and use their chalk to draw a broad arrow in the blank space on the card. Its point faces the Red Sill junction. Moss reads the address, then follows the arrow with their finger above the paper. ‘That's the bit I needed,’ they say. The card lies inside the tray, and the mat shows around the tray's edge."
        "You drew the junction arrow on the card in the tray."
        :after #("place-tray") :carry #(chalk)
        :reveal #(#(arrow card))
        :pattern "draw the tray arrow with ?thing")

      (Beat "test-tray" "test-tray" tom.id
        "Tom gives the side of the tray a small push. It shifts a little, then stops against the grip of the mat. The card stays inside. Moss reads the arrow from their crouch and smiles. ‘I was ready to walk the wrong way because I heard one word,’ they say. Tom leaves the tray on the mat so they can look as long as they need."
        "The tray stopped on the mat and kept the card inside."
        :after #("draw-tray")
        :pattern "test the tray grip with ?thing")

      (Beat "tray-end" "tray-end" moss.id
        "Moss stands and looks from the card to the junction. ‘Red Sill first,’ they say. They leave the card in the tray for a moment while they work out where they are. Tom stays beside the tray; when Moss is done, he can return the mat to its shelf. Traffic rattles by, but the arrow is still there when the sound has gone."
        "Moss read the direction while the card stayed in the tray."
        :after #("test-tray")
        :pattern "finish at the tray with ?thing")

      (Beat "recall-turn" "recall-turn" moss.id
        "Moss laughs at their own quick turn. ‘I heard left, and I thought Tom was telling me which way to go. He was talking about a shelf!’ They rub a hand over their coat where they first caught the card. ‘I should have asked again before moving. I didn't know the rest of his sentence had gone missing in the noise.’"
        "Moss explained how they heard shelf as left."
        :after #("miss-turn")
        :pattern "ask ?thing about the missed word")

      (Beat "mat-history" "mat-history" tom.id
        "Tom says the mat is the shop's, and he brought it from the high shelf at the Fitting Step. ‘It's for grip, not for writing on,’ he says. ‘The rubber makes it useful here for a little while. When Moss has finished with the card, I'll put it back where I found it.’ He keeps his attention on the card as he speaks."
        "Tom explained the usual place and use of the mat."
        :after #("fetch-mat")
        :pattern "ask ?thing about the mat")

      (Beat "recall-call" "recall-call" tom.id
        "‘I saw your mouth move,’ Tom says, ‘but that rattle took the words away. Moss didn't hear them either.’ He cups a hand beside his ear, then lets it fall. ‘A louder voice might have worked for a moment. I wanted something Moss could read when more traffic came along, too.’ He gives you a quick, rather shy smile."
        "Tom described why the first call failed."
        :after #("call-moss")
        :pattern "ask ?thing about the first call")

      (Beat "woodshop-way" "woodshop-way" moss.id
        "Moss says they are looking for Acorn Woodshop at forty two Red Sill. ‘I know the name and the number. It was the road joining this one that I wanted to find.’ They glance toward the junction. ‘An arrow to the road will help me get started. Once I'm there I can look for the number instead of guessing at another turn.’"
        "Moss explained what the arrow needs to show."
        :after #("trace-route")
        :pattern "ask ?thing about the woodshop")
    )
    :rooms [road.id]
    :cast {tom.id road.id moss.id road.id}
    :props {mat.id shelf
            shelf None
            paving road.id
            counter road.id
            tray paving
            card moss.id
            chalk moss.id
            arrow None}
    :local {
      shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "The keeper's high shelf at the Fitting Step.")
      paving (Entity "feature" "the paving" #("paving")
                     "A firm patch of paving outside the shop.")
      counter (Entity "feature" "the outside counter" #("counter")
                      "A clear counter by the Fitting Step.")
      tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low edge.")
      card (Entity "feature" "Moss's card" #("card")
                   "A small card with space for a direction.")
      chalk (Entity "item" "the short chalk" #("chalk")
                    "A short piece of chalk from Moss.")
      arrow (Entity "feature" "the chalk arrow" #("arrow")
                    "A broad chalk arrow toward the Red Sill junction.")}
    :fixtures [mat.id shelf paving counter tray card arrow]
    :open-holders {paving "on" counter "on" mat.id "on" tray "in" card "on"}
    :aliases {tom.id #("tom") moss.id #("moss") mat.id #("mat" "grip mat")}
    :answers {
      "where is the grip mat" mat-place
      "where is the card" card-place
      "what is on the card" route-state
      "what did moss hear" hearing-state
      "what is the plan for the card" plan-state}
    :village v))

(setv common #("call to moss"
               "suggest shouting to tom"
               "watch moss miss the turn"
               "read the card with moss"
               "trace the route with moss"
               "request the mat from tom"
               "fetch the mat with tom"
               "compare the places with moss")
      counter-route #("choose the counter with moss"
                      "settle the card on the counter with tom"
                      "draw the counter arrow with moss"
                      "test the counter corner with tom"
                      "finish at the counter with moss")
      tray-route #("choose the tray with moss"
                   "settle the card in the tray with tom"
                   "draw the tray arrow with moss"
                   "test the tray grip with tom"
                   "finish at the tray with moss"))

(setv walkthroughs {
  "counter-end" (+ common counter-route)
  "tray-end" (+ common tray-route)})

(setv optional-walkthroughs {
  "counter-end" (+ common
    #("ask moss about the missed word"
      "ask tom about the mat"
      "ask tom about the first call"
      "ask moss about the woodshop")
    counter-route)
  "tray-end" (+ common
    #("ask tom about the first call"
      "ask moss about the woodshop"
      "ask moss about the missed word"
      "ask tom about the mat")
    tray-route)})
