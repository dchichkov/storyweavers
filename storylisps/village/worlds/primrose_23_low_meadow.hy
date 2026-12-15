"An afternoon game catches on a wet edge outside 23 Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow")
      farah (v.fact "farah-bakr")
      tariq (v.fact "tariq-bakr")
      sacha (v.fact "sacha-noel"))

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") street.id)
             (in tariq.id (home.targets "residents"))))
(assert (= (street.attribute "access") "open"))
(assert (= #((get farah.fields "pronouns")
             (get tariq.fields "pronouns")
             (get sacha.fields "pronouns"))
           #("she" "he" "they")))
(assert (in sacha.id (farah.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("primrose-23-low-meadow" "low-meadow" "farah-bakr"
                     "tariq-bakr" "sacha-noel")
      wet "bakr-grid-wet-patch"
      dry "bakr-grid-dry-patch"
      sheet "bakr-grid-paper"
      tear "bakr-grid-torn-edge"
      tray "bakr-grid-tray"
      stone "bakr-grid-stone"
      wet-strip "bakr-grid-wet-strip"
      dry-strip "bakr-grid-dry-strip"
      chalk "bakr-grid-chalk"
      drawing "bakr-grid-chalk-squares")

(defn paper-place [w]
  (at-item w sheet))

(defn chalk-place [w]
  (at-item w chalk))

(defn edge-state [w]
  (if (in "try-slide" w.story)
    "The wet edge caught when you tried to slide the paper. A small tear is visible."
    "The paper's edge is wet. It has not been pulled."))

(defn cause-state [w]
  (cond
    (in "compare-strips" w.story)
    "The wet strip caught on the paving, while the dry strip slid. The test points to the water at this edge; it doesn't tell you what every gust might do."
    (in "test-strips" w.story)
    "Sacha has set one strip on the wet patch and one on the dry patch. They are ready to compare."
    (in "try-slide" w.story)
    "The paper caught, but the cause hasn't been tested yet."
    True
    "Tariq thinks the breeze moved the paper. The wet edge hasn't been tested."))

(defn plan-state [w]
  (cond
    (in "weight-paper" w.story)
    "The paper is on the tray, with a stone holding it flat."
    (in "lift-paper" w.story)
    "The paper is on the tray. The stone has not been placed on it."
    (in "choose-paper" w.story)
    "Tariq chose to lift the paper onto the tray. Choosing hasn't moved it."
    (in "draw-squares" w.story)
    "The new chalk squares are on the dry patch."
    (in "choose-chalk" w.story)
    "Farah chose to draw on the dry patch. Choosing hasn't moved the paper."
    (in "discuss-plans" w.story)
    "The paper and chalk plans are both possible. No one has chosen yet."
    True
    "No plan has been chosen."))

(defn strip-state [w]
  (+ (at-item w wet-strip) " " (at-item w dry-strip)))

(setv story-type
  (connected-story
    "Tariq's Grid and the Sticking Edge"
    street.id
    "A bottle tips beside Tariq's paper grid, and water runs under one corner. The paper gives a little jump. ‘Wind,’ Tariq says, reaching for it. Farah catches the bottle before any more water runs out. Sacha, passing their neighbor's home, stops beside them. The four of you are on Low Meadow, outside 23 Low Meadow. Tariq has brought a paper pattern for a game of squares; now one edge lies in the little wet patch."
    "Find out why the paper catches, then help make a way to play."
    {"paper-end" #("paper-on-tray"
                    "The paper pattern stays on the dry tray, held flat by the stone.")
     "chalk-end" #("chalk-on-paving"
                    "The new chalk pattern stays on the dry paving; the paper remains by the wet patch.")}
    #(
      (Beat "try-slide" "try-slide" tariq.id
        "‘I'll pull it clear,’ Tariq says. At your suggestion he takes the dry side while you touch the other edge. Together you try to slide the paper. It sticks; a small corner tears with a soft tearing sound. The sheet stays where it is. Tariq lets go at once. ‘I thought the wind was pushing it. That didn't feel like wind.’"
        "The slide they tried failed and left the wet edge torn."
        :reveal #(#(tear sheet))
        :pattern "try sliding the paper with ?thing")

      (Beat "test-strips" "test-strips" sacha.id
        "Sacha takes two small paper strips from their pocket. ‘Let's try both places,’ they say. You lay one strip on the wet patch and the other on the dry paving beside it. Sacha presses each with the same fingertip, then takes their hand away. Both strips are in sight. The breeze lifts neither one while you watch."
        "Two strips were placed for a comparison."
        :after #("try-slide")
        :reveal #(#(wet-strip wet) #(dry-strip dry))
        :pattern "set out the test strips with ?thing")

      (Beat "compare-strips" "compare-strips" tariq.id
        "You gently push the dry strip. It slides with a faint scrape. Tariq nudges the wet one just as gently; its edge stays against the paving and bends. He stops before tearing it. ‘Oh. The water is holding it there.’ Sacha nods. ‘For this pull, yes. We didn't test every breeze.’ Tariq gives the paper grid a more careful look."
        "The wet strip caught while the dry strip slid."
        :after #("test-strips")
        :pattern "compare the strips with ?thing")

      (Beat "discuss-plans" "discuss-plans" farah.id
        "Farah looks from the paper to the open space. ‘I'd like a game before the afternoon goes,’ she says. Tariq wants to keep the pattern he made, torn corner and all. Sacha points to a dry tray and a small stone. Farah has chalk too. You could help lift the paper onto the tray, or draw the squares again on dry paving."
        "The group considered a paper plan and a chalk plan."
        :after #("compare-strips")
        :pattern "weigh the two plans with ?thing")

      (Beat "feel-paving" "feel-paving" farah.id
        "Farah crouches, and you touch the paving beside her. The patch beyond the spill feels dry under your fingers. There's room for a row of squares without drawing across the wet place. Farah smiles. ‘That would do for chalk. The tray would do for paper, if we can lift the edge without pulling it sideways.’ Tariq studies both spaces."
        "The dry patch was checked as a place to draw."
        :after #("discuss-plans")
        :pattern "feel the paving with ?thing")

      (Beat "choose-paper" "choose-paper" tariq.id
        "‘The paper, please,’ Tariq says. ‘I made the little arrows myself. I don't mind if the corner shows what happened.’ You agree to help him lift it onto the tray. Sacha moves a hand near the tray, ready to steady it, but doesn't touch the sheet. The choice is made; the paper still rests on the paving."
        "Tariq chose the tray without moving the paper."
        :after #("feel-paving") :group "grid-plan"
        :pattern "choose the paper plan with ?thing")

      (Beat "lift-paper" "lift-paper" tariq.id
        "Tariq holds the dry side. You ease a fingertip beneath the wet edge, lifting rather than sliding, and together you raise the sheet. The torn corner comes free. Sacha steadies the tray while you lower the paper onto it. A dark wet mark remains at the corner, but the arrows are still there. Tariq lets out a breath."
        "The paper was lifted from the wet patch onto the tray."
        :after #("choose-paper")
        :reveal #(#(sheet tray))
        :pattern "lift the paper with ?thing")

      (Beat "weight-paper" "weight-paper" sacha.id
        "The paper begins to curl at its damp corner. Sacha points to the small stone beside the tray. You set it on a clear part of the sheet, away from the arrows and the tear. The corner settles without being pulled. ‘There,’ Sacha says softly. ‘We can see the pattern and still see where it caught.’ The stone stays on the paper."
        "The stone was placed on the paper."
        :after #("lift-paper")
        :reveal #(#(stone sheet))
        :pattern "steady the paper with ?thing")

      (Beat "read-paper" "read-paper" tariq.id
        "Tariq follows the arrows with a finger held just above the paper. ‘One foot here, then two,’ he says. He pauses at the torn corner and turns his head. The last arrow is still clear. You try the steps beside the tray while he calls them out. Farah gets the order wrong and laughs when Tariq makes her start again."
        "Tariq read the saved pattern and called the steps."
        :after #("weight-paper")
        :pattern "follow the paper pattern with ?thing")

      (Beat "paper-end" "paper-end" farah.id
        "Farah tries the steps again, this time with a long pause before the last one. Tariq calls, ‘Two feet!’ and she lands with both boots together. Sacha claps quietly. The tray stays beside the players, the paper flat under its stone. Tariq can see his arrows when he wants them, and the little tear doesn't stop the game."
        "The group played from the paper pattern on the tray."
        :after #("read-paper")
        :pattern "play from the paper with ?thing")

      (Beat "choose-chalk" "choose-chalk" farah.id
        "Farah points to the dry patch. ‘Let's make the squares big enough for our boots,’ she says. Tariq looks at his paper arrows, then agrees to call the order while you draw. Sacha offers to check the spaces between the squares. Nobody lifts the paper or takes the chalk yet. The new pattern is only in the plan."
        "Farah chose a new chalk pattern without moving the paper."
        :after #("feel-paving") :group "grid-plan"
        :pattern "choose the chalk plan with ?thing")

      (Beat "lend-chalk" "lend-chalk" farah.id
        "Farah takes a short piece of chalk from her pocket and places it in your hand. White dust marks her fingers. ‘Use the dry side,’ she says, pointing rather than stepping over the wet paper. Tariq holds up his hands to show how wide he wants the squares. Sacha asks him to wait until you can see the first line."
        "Farah lent the chalk to the visitor."
        :after #("choose-chalk")
        :reveal #(#(chalk "pack"))
        :pattern "borrow the chalk from ?thing")

      (Beat "draw-squares" "draw-squares" tariq.id
        "With the chalk in your hand, you draw the first square on the dry paving. Tariq calls the next shape, and you add it, then another. The chalk scrapes on the pavement. Sacha points out a narrow space, so you make the next line wider before it meets the first. Soon a row of white squares lies beside the wet patch."
        "The visitor drew a new chalk pattern on the dry patch."
        :after #("lend-chalk") :carry #(chalk)
        :reveal #(#(drawing dry))
        :pattern "draw the squares with ?thing")

      (Beat "count-squares" "count-squares" sacha.id
        "Sacha walks a finger along the chalk shapes without rubbing them out. Tariq calls the steps, and you all count the spaces together. One square is wider than its neighbour, but each has room for a boot. ‘We can use that,’ Sacha says. Tariq tries a careful hop and lands inside the line. Farah asks for a turn."
        "Sacha and Tariq checked the new chalk spaces."
        :after #("draw-squares")
        :pattern "count the chalk spaces with ?thing")

      (Beat "chalk-end" "chalk-end" farah.id
        "You give Farah the chalk. She tucks it back into her pocket, then takes her turn in the white squares. Her boot lands on a line and Tariq calls out at once. ‘I saw that!’ She steps back, with a smile, to try again. The paper stays beside the wet patch; the new game is on the dry paving."
        "The chalk returned to Farah and the new pattern stayed on the paving."
        :after #("count-squares") :carry #(chalk)
        :reveal #(#(chalk farah.id))
        :pattern "return the chalk to ?thing")

      (Beat "doorstep-talk" "doorstep-talk" farah.id
        "Farah glances back at the green trim of 23 Low Meadow. ‘We came out for a little air,’ she says. ‘Tariq brought his game and I brought the chalk. I didn't expect to need both.’ She sets the bottle upright beside her boot. The low front step is behind her; she keeps the conversation out on the street."
        "Farah explained how the game came outside."
        :pattern "ask ?thing about the doorstep")

      (Beat "sacha-saw" "sacha-saw" sacha.id
        "‘I saw the corner jump when the water reached it,’ Sacha says. ‘From where I stood, I couldn't see what was underneath.’ They hold two fingers a little way apart. ‘A small movement can have more than one cause. The strips gave us something else to look at.’ They smile at Tariq, who nods without looking away from the paper."
        "Sacha described their earlier view of the spill."
        :after #("compare-strips")
        :pattern "ask ?thing what they saw")

      (Beat "tariq-arrows" "tariq-arrows" tariq.id
        "Tariq describes the arrows he drew before bringing the paper outside. ‘The short one means one foot. The long one means two. I made the last one point back, so you have to turn.’ He demonstrates the turn with a quick step and nearly bumps Farah. ‘All right,’ he says, with a laugh. ‘Leave a little room for that bit.’"
        "Tariq explained the arrows in his pattern."
        :after #("discuss-plans")
        :pattern "ask ?thing about the arrows")

      (Beat "sacha-lifting" "sacha-lifting" sacha.id
        "Sacha curls their fingers as if holding a very thin edge. ‘When paper catches, I'd try getting underneath it before pulling across the paving,’ they say. ‘And I'd want another pair of hands at the dry side.’ They open their fingers again. ‘That doesn't mend a tear. It just gives the edge a different way to come free.’"
        "Sacha described a way to lift a caught edge."
        :after #("compare-strips")
        :pattern "ask ?thing about lifting paper")

      (Beat "farah-shade" "farah-shade" farah.id
        "Farah holds her hand over the paving, making a small shadow. ‘I thought about whether shade had made the paper look darker,’ she says. She moves her hand away again. The damp part was dark even without her shadow, and the strip test gave them more to work with than its colour. ‘I'm glad we tried it,’ she adds."
        "Farah considered shade as well as the strip test."
        :after #("compare-strips")
        :pattern "ask ?thing about the shade")

      (Beat "tariq-game" "tariq-game" tariq.id
        "‘The pattern isn't a race,’ Tariq says. ‘You can stop and work out where your feet go.’ He taps one boot, then the other. Farah suggests calling the steps aloud for anyone who wants them. Tariq tries the call in his low voice, then louder. Sacha repeats it back with a turn in the wrong place, and he corrects them."
        "Tariq explained how he wants the game to be played."
        :after #("discuss-plans")
        :pattern "ask ?thing how to play")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {farah.id street.id tariq.id street.id sacha.id street.id}
    :props {wet street.id
            dry street.id
            sheet wet
            tear None
            tray street.id
            stone street.id
            wet-strip sacha.id
            dry-strip sacha.id
            chalk farah.id
            drawing None}
    :local {
      wet (Entity "feature" "the wet patch" #("wet patch")
            "A small patch of water on the paving, beside the dry place.")
      dry (Entity "feature" "the dry patch" #("dry patch")
            "A patch of paving beside the spill, with room for a row of squares.")
      sheet (Entity "feature" "the paper grid" #("paper grid" "paper pattern")
              "A sheet with squares and little arrows drawn on it.")
      tear (Entity "feature" "the torn edge" #("torn edge" "tear")
             "A small tear at the edge of Tariq's paper.")
      tray (Entity "feature" "the dry tray" #("tray" "dry tray")
             "A shallow tray, wide enough for the paper pattern.")
      stone (Entity "feature" "the small stone" #("stone" "small stone")
              "A small, smooth stone.")
      wet-strip (Entity "feature" "the wet test strip" #("wet strip")
                  "A small strip of paper used for the wet side of the test.")
      dry-strip (Entity "feature" "the dry test strip" #("dry strip")
                  "A small strip of paper used for the dry side of the test.")
      chalk (Entity "item" "the chalk" #("chalk")
              "A short piece of white chalk.")
      drawing (Entity "feature" "the chalk squares" #("chalk squares")
                "A row of white squares drawn on the paving.")}
    :fixtures [wet dry sheet tear tray stone wet-strip dry-strip drawing]
    :open-holders {wet "on" dry "on" tray "on" sheet "on"}
    :aliases {farah.id #("farah")
              tariq.id #("tariq")
              sacha.id #("sacha")}
    :answers {
      "where is the paper grid" paper-place
      "where is the chalk" chalk-place
      "what happened to the edge" edge-state
      "what caused the sticking" cause-state
      "which plan was chosen" plan-state
      "where are the test strips" strip-state
      "where is the stone" (fn [w] (at-item w stone))}
    :village v))

(setv q #("where is the paper grid")
      common
      (+ #("ask farah about the doorstep") q
         #("try sliding the paper with tariq") q
         #("set out the test strips with sacha") q
         #("compare the strips with tariq") q
         #("weigh the two plans with farah") q
         #("feel the paving with farah") q)
      paper-route
      (+ #("choose the paper plan with tariq") q
         #("lift the paper with tariq") q
         #("steady the paper with sacha") q
         #("follow the paper pattern with tariq") q
         #("play from the paper with farah"))
      chalk-route
      (+ #("choose the chalk plan with farah") q
         #("borrow the chalk from farah") q
         #("draw the squares with tariq") q
         #("count the chalk spaces with sacha") q
         #("return the chalk to farah"))
      extra
      #("ask sacha what they saw"
        "ask tariq about the arrows"
        "ask sacha about lifting paper"
        "ask farah about the shade"
        "ask tariq how to play"))

(setv walkthroughs
  {"paper-end" (+ common paper-route)
   "chalk-end" (+ common chalk-route)})

(setv optional-walkthroughs
  {"paper-end" (+ common extra paper-route)
   "chalk-end" (+ common extra chalk-route)})
