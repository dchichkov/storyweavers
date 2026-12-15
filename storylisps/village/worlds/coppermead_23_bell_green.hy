"Rain and Blue Paint on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      hut (v.fact "pond-watch-hut")
      sheet "rain-blue-sheet"
      crate "rain-blue-crate"
      dry-patch "rain-blue-dry-patch"
      wet-patch "rain-blue-wet-patch"
      tray "rain-blue-tray"
      rack "rain-blue-rack"
      hook "rain-blue-hook"
      cloth "rain-blue-cloth"
      mat "rain-blue-mat"
      window-place "rain-blue-window-place"
      streak "rain-blue-streak"
      arrow "rain-blue-arrow")

(assert (= (get home.fields "access") "family"))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")))
(assert (= (home.one "street") street.id))
(assert (and (in june.id (hut.targets "stewards"))
             (hut.allowed? "manage" june.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("coppermead-23-bell-green" "bell-green"
                     "june-cope" "lew-cope" "pond-watch-hut"))

(defn sheet-place [w]
  (if (= (.get w.positions cloth) tray)
    (+ "The sheet is under the cloth on the tray. " (at-item w tray))
    (at-item w sheet)))

(defn cloth-place [w] (at-item w cloth))

(defn paint-state [w]
  (cond
    (in "stand-sheet" w.story)
      "A blue streak has run down the sheet. The pencil marks show through in the light."
    (in "tip-crate" w.story)
      "One edge of the sheet got wet when the crate brushed it. No blue streak has run down it."
    (in "catch-sheet" w.story)
      "The visitor caught the sheet and set it on a dry patch. Its edge has not gone into the water yet."
    True "The blue paint is still damp on the sheet."))

(defn plan-state [w]
  (cond
    (in "cover-sheet" w.story)
      "The cloth covers the sheet on the tray. The paint has less air."
    (in "stand-sheet" w.story)
      "The sheet is on the rack. Its wet blue edge has made a streak, and light can pass through the paper."
    (in "choose-cover" w.story)
      "June chose the cloth. It has not been moved over the sheet yet."
    (in "choose-rack" w.story)
      "June chose the rack. The sheet has not been lifted onto it yet."
    (in "weigh-plans" w.story)
      "June and Lew have two plans: cover the sheet flat, or stand it up where air and light can reach it."
    True "They have not yet settled on a way to keep the sheet in the hut."))

(defn people-place [w]
  (+ (at-item w june.id) " " (at-item w lew.id)))

(defn streak-state [w]
  (if (in "stand-sheet" w.story)
    (at-item w streak)
    "No blue streak has run down the sheet."))

(defn lew-memory [w]
  (cond
    (in "tip-crate" w.story)
      "Lew saw the crate brush the sheet into the water. He thought the crate would stop it."
    (in "catch-sheet" w.story)
      "Lew saw the visitor catch the sheet and set it on a dry patch."
    True "Lew sees the painted sheet starting to slide."))

(setv story-type
  (connected-story
    "Lew's Blue Edge"
    street.id
    "A gust sends Lew's painted sheet sliding off a crate on Bell Green. Rain begins to tap the paving. June reaches for one corner, but a ribbon of water is running beside it. The door of 23 Bell Green is behind them; the public Pond Watch Hut is farther along the street."
    "Help June and Lew find shelter and decide what to do with the damp painted sheet."
    {"cover-end" #("sheet-under-cloth" "Rain taps the hut roof while the covered sheet rests out of the way.")
     "rack-end" #("sheet-in-the-light" "Rain taps the hut roof while the streaked sheet stands in the light.")}
    #(
      (Beat "catch-sheet" "catch-sheet" sheet
        "You catch the high edge before the sheet reaches the ribbon of water. The paper bends against your fingers, and a little blue paint comes away on your thumb. You set it on a dry patch beside the crate. Lew lets out a breath. ‘That was close,’ he says, as he crouches to keep the other edge from curling."
        "The visitor caught the sheet and set it on a dry patch."
        :reveal #(#(sheet dry-patch))
        :pattern "catch the edge of ?thing")
      (Beat "warn-june" "warn-june" june.id
        "‘The rain's coming across the paving,’ you tell June. She looks from the sheet to Lew, then along Bell Green. ‘The hut,’ she says quietly. ‘I can open it. We can both get under its roof.’ Lew wants the drawing to come too. June nods, but asks him to give the wet paint some room rather than fold the paper."
        "June suggested the public hut and room for the wet paint."
        :after #("catch-sheet")
        :pattern "warn ?thing about the rain")
      (Beat "tip-crate" "tip-crate" lew.id
        "Lew pulls the crate toward the sheet. ‘I'll stop it blowing away,’ he says. He tips the crate, thinking its edge will hold the paper, but a foot of the crate brushes the sheet instead. The corner slides into the water. Lew lifts the crate at once. A dark wet line spreads along the paper's edge; the blue paint has not run yet."
        "Lew's crate brushed the sheet into the water."
        :after #("warn-june")
        :reveal #(#(sheet wet-patch))
        :pattern "help ?thing test the crate")
      (Beat "lift-sheet" "lift-sheet" lew.id
        "You hold the wet corner clear while Lew takes the other two corners. Together you lift the sheet without folding it. Water drips from one edge onto the paving. Lew takes its weight in both hands and keeps the painted side facing up. ‘I thought the crate would help,’ he says. June answers, ‘I saw. Let's get you out of the rain.’"
        "Lew took the sheet in both hands."
        :after #("tip-crate")
        :reveal #(#(sheet lew.id))
        :pattern "lift the wet sheet with ?thing")
      (Beat "clear-way" "clear-way" june.id
        "June points to the crate, still across the way Lew needs to use. You turn it onto its narrow side and move it clear of his feet. It gives a hollow knock on the paving. Lew tries a careful step with the sheet held wide. ‘I can see over it,’ he says. June walks ahead, watching the way to the hut."
        "The visitor moved the crate clear of Lew's way."
        :after #("lift-sheet")
        :reveal #(#(crate street.id))
        :pattern "clear the way with ?thing")
      (Beat "open-hut" "open-hut" june.id
        "June leads Lew along Bell Green and opens the Pond Watch Hut. He goes in carrying the sheet flat; she follows him out of the rain. Through the open door you can hear water ticking on the tin roof. June calls back, ‘Come in. There's room to work out where it can go.’ The sheet is still in Lew's hands."
        "June opened the hut and went inside with Lew."
        :after #("clear-way")
        :reveal #(#(june.id hut.id) #(lew.id hut.id))
        :pattern "open the hut with ?thing")
      (Beat "unload-sheet" "unload-sheet" lew.id
        "Inside, you pull a broad tray across the floor while Lew lowers the sheet onto it, painted side up. The wet edge leaves a small dark mark on the tray. June brings a rack closer and points out a cloth hanging on a low hook. Lew rubs his blue thumb on his trouser leg. ‘I want the drawing to dry, not just disappear under something.’"
        "Lew set the sheet painted side up on the tray."
        :after #("open-hut")
        :reveal #(#(sheet tray))
        :pattern "settle the sheet with ?thing")
      (Beat "weigh-plans" "weigh-plans" june.id
        "June holds her hand above the paper without touching it. ‘The cloth would keep drips off, but it would keep the air off too. On the rack, the wet blue might run.’ Lew leans toward the window. ‘If it stands up, light can come through. I could see my pencil marks from the back.’ June asks you which trouble they should choose."
        "June and Lew compared a covered tray with an upright rack."
        :after #("unload-sheet")
        :pattern "weigh the two plans with ?thing")
      (Beat "choose-cover" "choose-cover" june.id
        "You point to the cloth. June looks at Lew, then agrees to keep the sheet flat and covered. ‘I'd rather wait for it to dry than have a drip from the roof find it,’ she says. Lew gives the rack a last look. The cloth is still on the hook, and the sheet is still open on the tray."
        "June chose the cloth; neither cloth nor sheet moved."
        :after #("weigh-plans")
        :group "sheet-choice"
        :pattern "choose the covered tray with ?thing")
      (Beat "cover-sheet" "cover-sheet" cloth
        "You lift the cloth from its hook and spread it over the tray. June holds one end high while you ease the other down, so it rests across the tray rather than being rubbed over the paint. The drawing vanishes beneath the cloth. Lew presses his lips together, then points to a corner of the floor where nobody needs to step."
        "The visitor covered the sheet on the tray."
        :after #("choose-cover")
        :reveal #(#(cloth tray))
        :pattern "spread ?thing over the tray")
      (Beat "slide-tray" "slide-tray" tray
        "You and June slide the tray onto the mat in the corner. The cloth moves with it, and the paper stays hidden underneath. Lew stands beside the clear space you have made. He stretches his wet sleeves away from his sides and smiles at the small blue mark on his thumb. ‘I can wait,’ he says. ‘I won't say I like it.’"
        "The visitor and June moved the covered tray onto the mat."
        :after #("cover-sheet")
        :reveal #(#(tray mat))
        :pattern "slide ?thing onto the mat")
      (Beat "cover-end" "cover-end" june.id
        "June sits on the floor with her back to the wall, leaving the covered tray alone. Lew settles beside her, close enough to hear the rain but not close enough to knock the tray. ‘When the rain stops, we'll give it some air,’ she says. He holds up his blue thumb. ‘And I'll find somewhere else to put the crate.’"
        "June and Lew sheltered beside the covered sheet."
        :after #("slide-tray")
        :pattern "rest under cover with ?thing")
      (Beat "choose-rack" "choose-rack" june.id
        "You point to the rack. Lew's face lights up, though June looks at the wet edge for a long moment. ‘All right,’ she says. ‘We may get a blue run, but we can see what the light shows us.’ Lew makes room beside the tray for you to reach the sheet. It remains flat; nobody has lifted it yet."
        "June chose the rack; the sheet stayed on the tray."
        :after #("weigh-plans")
        :group "sheet-choice"
        :pattern "choose the upright rack with ?thing")
      (Beat "stand-sheet" "stand-sheet" sheet
        "You lift the sheet by its dry corners and set it on the rack. A thin blue streak runs down from the wet edge before Lew can catch it. ‘Oh,’ he says, and his smile drops. Then he moves behind the paper. The window light shows the pencil marks through it, even where the blue has run. He points out a line he had missed."
        "The sheet stood on the rack; a blue streak came into view."
        :after #("choose-rack")
        :reveal #(#(sheet rack) #(streak sheet))
        :pattern "stand ?thing on the rack")
      (Beat "turn-rack" "turn-rack" rack
        "You turn the rack and move it nearer the window, while June steadies its other side. The streak remains visible, but the pencil lines are clearer in the light. Lew crouches behind the sheet and follows one line with a finger held just off the paper. ‘There it is. I thought I'd lost it under the paint.’ He asks you not to turn it back yet."
        "The visitor and June moved the rack nearer the window."
        :after #("stand-sheet")
        :reveal #(#(rack window-place))
        :pattern "turn ?thing toward the window")
      (Beat "rack-end" "rack-end" june.id
        "June and Lew sit together by the wall, watching the sheet stand near the window. Lew still wants the streak to disappear. He also keeps looking through the paper at the line it helped him find. June listens to the rain and gives him a quick smile. ‘You can decide what to do with that blue when it's dry.’"
        "June and Lew sheltered beside the upright sheet."
        :after #("turn-rack")
        :pattern "rest beside the window with ?thing")
      (Beat "home-memory" "home-memory" june.id
        "June glances back toward the street. ‘Our house has a deep porch,’ she says. ‘But the hut gives us a bigger place to spread the paper out, and I'm a steward there.’ Her voice is quiet under the sound of rain. ‘At first I was watching Lew's hands, not the crate. I didn't see it move until the paper did.’"
        "June explained why she thought of the hut."
        :after #("warn-june")
        :pattern "ask ?thing about the house")
      (Beat "drawing-story" "drawing-story" lew.id
        "‘It's the pond,’ Lew says. ‘I drew the lines in pencil first, then put blue over them. I wanted the water to look like it was moving.’ He holds his hands apart to show how wide the sheet is. ‘There's a little boat in the drawing, too. The pencil line under it matters to me, even if nobody else sees it.’"
        "Lew described the drawing and its pencil lines."
        :after #("tip-crate")
        :pattern "ask ?thing about the drawing")
      (Beat "hut-story" "hut-story" june.id
        "June points to the wide window. ‘The hut is for shelter. I help look after it, so I knew where to bring us.’ She listens to a louder rush of rain on the roof. ‘I didn't know what the light would do to Lew's drawing. That's his work; I'd rather ask him than decide what he ought to see in it.’"
        "June described the hut and left the drawing to Lew."
        :after #("open-hut")
        :pattern "ask ?thing about the hut")
      (Beat "water-memory" "water-memory" lew.id
        "Lew looks at his hands. ‘When the crate tipped, I saw the corner touch the water before I could lift the crate again. I thought a heavy edge would hold the paper still.’ He gives a small laugh. ‘It did move it, just not the way I wanted.’ He rubs the blue mark on his thumb; it does not come off."
        "Lew recalled what he saw when the crate tipped."
        :after #("tip-crate")
        :pattern "ask ?thing about the wet corner")
      (Beat "hang-arrow" "hang-arrow" arrow
        "A small paper arrow lies on the hut floor where a wet boot might find it. You pick it up and tuck it onto the low hook. It points toward the door from there. Lew watches and says, ‘That's a better place for it than under me.’ June shifts her feet into the space it leaves, and the paper stays clear of the floor."
        "The visitor moved the paper arrow from the floor to the hook."
        :after #("open-hut")
        :reveal #(#(arrow hook))
        :pattern "tuck ?thing onto the hook")
    )
    :rooms [street.id hut.id home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id}
    :props {sheet crate
            crate street.id
            dry-patch street.id
            wet-patch street.id
            tray hut.id
            rack hut.id
            hook hut.id
            cloth hook
            mat hut.id
            window-place hut.id
            streak None
            arrow hut.id}
    :local {sheet (Entity "feature" "the painted sheet" #("sheet")
                    "A broad sheet of paper with blue paint and pencil marks.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate with a broad side and short feet.")
            dry-patch (Entity "feature" "the dry patch" #("dry patch")
                        "A patch of paving beside the crate.")
            wet-patch (Entity "feature" "the wet patch" #("wet patch")
                        "A shallow ribbon of water on the paving.")
            tray (Entity "feature" "the broad tray" #("tray")
                   "A broad tray with a raised edge.")
            rack (Entity "feature" "the drying rack" #("rack")
                   "A rack that can hold a sheet upright.")
            hook (Entity "feature" "the low hook" #("hook")
                   "A low hook inside the hut.")
            cloth (Entity "feature" "the clean cloth" #("cloth")
                    "A cloth large enough to spread across the tray.")
            mat (Entity "feature" "the corner mat" #("mat")
                  "A mat on the floor by the wall.")
            window-place (Entity "feature" "the window place" #("window place")
                           "A place on the floor near the hut window.")
            streak (Entity "feature" "the blue streak" #("streak")
                     "A thin run of blue paint on the sheet.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A small arrow cut from paper.")}
    :fixtures [sheet crate dry-patch wet-patch tray rack hook cloth mat
               window-place streak arrow]
    :open-holders {crate "on" dry-patch "on" wet-patch "on"
                   tray "on" rack "on" hook "on" mat "on"
                   window-place "on" sheet "on"}
    :holder-covers {tray cloth}
    :aliases {june.id #("june") lew.id #("lew")
              hut.id #("hut")}
    :answers {"where is the sheet" sheet-place
              "where is the cloth" cloth-place
              "what happened to the paint" paint-state
              "what is the plan" plan-state
              "where are june and lew" people-place
              "where is the blue streak" streak-state
              "what did lew see" lew-memory}
    :village v))

(setv common
  #("catch the edge of sheet"
    "warn june about the rain"
    "help lew test the crate"
    "lift the wet sheet with lew"
    "clear the way with june"
    "open the hut with june"
    "go to pond watch hut"
    "settle the sheet with lew"
    "weigh the two plans with june"))

(setv walkthroughs
  {"cover-end"
    (+ common #("choose the covered tray with june"
                "spread cloth over the tray"
                "slide tray onto the mat"
                "rest under cover with june"))
   "rack-end"
    (+ common #("choose the upright rack with june"
                "stand sheet on the rack"
                "turn rack toward the window"
                "rest beside the window with june"))})

(setv optional-walkthroughs
  {"cover-end"
    (+ #("catch the edge of sheet"
         "warn june about the rain"
         "ask june about the house"
         "help lew test the crate"
         "ask lew about the drawing"
         "ask lew about the wet corner"
         "lift the wet sheet with lew"
         "clear the way with june"
         "open the hut with june"
         "go to pond watch hut"
         "ask june about the hut"
         "tuck arrow onto the hook"
         "settle the sheet with lew"
         "weigh the two plans with june")
       #("choose the covered tray with june"
         "spread cloth over the tray"
         "slide tray onto the mat"
         "rest under cover with june"))
   "rack-end"
    (+ common #("tuck arrow onto the hook"
                "ask june about the hut"
                "choose the upright rack with june"
                "stand sheet on the rack"
                "turn rack toward the window"
                "ask lew about the wet corner"
                "ask lew about the drawing"
                "rest beside the window with june"))})
