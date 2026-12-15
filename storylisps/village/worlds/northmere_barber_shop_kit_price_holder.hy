"An early invitation and a clip on Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "northmere-barber-shop-kit-price-holder")
      shop (v.fact "northmere-barber-shop")
      lane (v.fact "northmere-lane")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      orla (v.fact "orla-finn"))

(assert (and (= (holder.one "owner") shop.id)
             (holder.allowed? "shift" aled.id)
             (holder.allowed? "lend" aled.id)))
(assert (and (= (holder.attribute "base") "steel")
             (= (holder.attribute "form") "clip")))
(assert (and (= (lane.attribute "access") "open")
             (= (shop.one "street") lane.id)))
(assert (and (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")
             (in aled.id (luka.targets "parent"))))
(assert (and (= (get orla.fields "pronouns") "she")
             (in orla.id (aled.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("northmere-barber-shop-kit-price-holder"
                     "northmere-barber-shop" "northmere-lane"
                     "aled-pond" "luka-pond" "orla-finn")
      board "early-clip-board"
      patch "early-clip-patch"
      tray "early-clip-tray"
      hook "early-clip-hook"
      sheet "early-clip-sheet")

(defn holder-place [w]
  (at-item w holder.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn invitation [w]
  (cond
    (in "hear-luka" w.story)
      "Luka expected an early haircut. Aled meant an early chance to help with the price sheet."
    True
      "Luka has arrived early, but you haven't yet heard what he expected."))

(defn prediction [w]
  (cond
    (in "shake" w.story)
      "You predicted that the clip and sheet would stay on the board. They fell together when you shook it."
    (in "predict" w.story)
      "You predicted that the clip and sheet would stay on the board. The shake hasn't happened yet."
    True
      "You haven't made a prediction yet."))

(defn luka-part [w]
  (cond
    (in "tray-finish" w.story)
      "Luka's sheet is on the tray, and he has shown Orla where to read it."
    (in "hang-clip" w.story)
      "Luka has set the sheet on the tray; Aled has hung the clip on the stand."
    (in "lay-sheet" w.story)
      "Luka has set the sheet on the tray. The clip is still on the patch."
    (in "choose-tray" w.story)
      "Luka has chosen the tray. The sheet is still held by the clip on the patch."
    (in "board-finish" w.story)
      "Luka has shown Orla the sheet held against the board."
    (in "point-price" w.story)
      "Luka has pointed out the price on the sheet against the board."
    (in "fasten-board" w.story)
      "Luka helped guide the sheet while Aled fastened the clip to the board."
    (in "choose-board" w.story)
      "Luka has chosen the board. The sheet is still held by the clip on the patch."
    (in "offer-choice" w.story)
      "Luka can choose the board or the tray; he hasn't chosen yet."
    True
      "Luka wants to be included, but the two ways haven't been offered yet."))

(defn clip-test [w]
  (cond
    (in "shake" w.story)
      "The clip held the sheet, but neither stayed on the board when you shook it."
    (in "set-test" w.story)
      "The clip is holding the sheet on the board, but it isn't fastened to the board."
    True
      "The clip and sheet haven't been set on the board for the test."))

(setv story-type
  (connected-story
    "Luka and the Falling Price Clip"
    lane.id
    "Aled says, ‘Oh!’ as Luka arrives at the barber shop door and tries the handle. The door stays shut. ‘You said come early,’ Luka says, looking at his hair in the wide window. Aled has a red clip in his hand and a price sheet tucked under his arm. Orla pauses on Northmere Lane. The three of them look at one another."
    "Find out what the invitation meant, try the clip, and help Luka choose a way to show the price."
    {"board-finish" #("price-on-board"
                      "The sheet is held against the board, where Luka and Orla can read it.")
     "tray-finish" #("price-on-tray"
                     "The sheet lies on the tray, and the clip hangs on the stand.")}

    #((Beat "hear-luka" "hear-luka" luka.id
       "Luka lets go of the door. ‘I thought early meant I could get my hair cut before anyone else,’ he says. ‘I got here before you said to meet.’ He looks at the sheet under Aled's arm and then at the window. ‘Is this not a haircut?’ His voice is bright at first, then small. Orla waits without answering for him."
       "Luka expected an early haircut."
       :pattern "ask ?thing about the invitation")

      (Beat "explain-invitation" "explain-invitation" aled.id
       "Aled's quick smile goes away. ‘I asked you to come early and give me a hand with the price sheet. I didn't say what I needed the hand for.’ He holds up the small red clip. ‘I'm sorry, Luka. The shop isn't open for a haircut now.’ Luka looks down at his boots. Aled waits for him to look up again."
       "Aled explained his invitation and said sorry."
       :after #("hear-luka") :pattern "ask ?thing what he meant")

      (Beat "read-with-orla" "read-with-orla" orla.id
       "Orla leans toward the folded sheet without taking it from Aled. ‘I came to see the price, but I can wait while you set it out,’ she says. ‘I'd like to read it from here, not guess through the fold.’ Luka says he can help make the writing face the lane. Orla gives him a quick smile and steps back."
       "Orla wants to read the price from the lane."
       :after #("explain-invitation") :pattern "invite ?thing to read the price")

      (Beat "predict" "predict" aled.id
       "Aled points to the low board beside the door. ‘I think the clip will keep the sheet there if we lay them on top,’ he says. You predict that they will stay when you give the board a little shake. Luka puts his hand over his mouth, thinking. ‘The clip holds the paper,’ he says. ‘Does it hold the board too?’"
       "You predicted the clip and sheet would stay through a shake."
       :after #("read-with-orla") :pattern "predict it will stay with ?thing")

      (Beat "set-test" "set-test" aled.id
       "Aled clips the top of the price sheet and lays the clip on the board, with the sheet hanging from it. He doesn't fasten the clip to the board. The red steel is dull in the soft light, and the paper makes a dry sound against the wood. ‘Ready when you are,’ he says. Luka watches the edge of the board."
       "Aled set the clipped sheet on the board."
       :after #("predict")
       :reveal #(#(holder.id board) #(sheet holder.id))
       :pattern "set the clip for a test with ?thing")

      (Beat "shake" "shake" aled.id
       "You give the board one small shake. The clip slides, and the clip and sheet fall together onto the clear patch below. The sheet stays in the clip. ‘Oh,’ says Aled. ‘It held the paper, not the board. I should have looked at both.’ Luka's eyes open wider. Your prediction was wrong, but now you can see what happened."
       "The shake sent the clip and sheet onto the patch."
       :after #("set-test")
       :reveal #(#(holder.id patch))
       :pattern "shake the board beside ?thing")

      (Beat "offer-choice" "offer-choice" luka.id
       "You point out two ways Luka could help. Aled could fasten the clip and sheet to the board while Luka guides the paper. Or Luka could lay the sheet flat on the low tray, and Aled could hang the clip on the stand. ‘Can I choose?’ Luka asks. ‘Yes,’ says Aled. Nothing has moved from the patch yet."
       "Luka can choose between the board and the tray."
       :after #("shake") :pattern "offer the two places to ?thing")

      (Beat "choose-board" "choose-board" luka.id
       "Luka points to the board. ‘There. I want the writing to face Orla without her bending down.’ Orla says she can stand back and tell him what she sees. Aled kneels beside the fallen sheet, but keeps his hands off it for a moment. The clip is still holding the paper on the patch; Luka has made a choice, not moved it."
       "Luka chose the board."
       :after #("offer-choice") :group "display-choice"
       :pattern "choose the board with ?thing")

      (Beat "fasten-board" "fasten-board" aled.id
       "You steady the board while Aled lifts the clip and sheet together. Luka guides the loose end of the paper. This time Aled opens the clip and grips both the sheet and the edge of the board. The sheet hangs against the wood, facing the lane. ‘Now it's holding both,’ Luka says. Aled gives the clip a gentle touch."
       "Aled fastened the clip and sheet to the board."
       :after #("choose-board")
       :reveal #(#(holder.id board))
       :pattern "fasten the sheet with ?thing")

      (Beat "point-price" "point-price" luka.id
       "Luka stands beside the board and points to the price without covering the writing. Orla takes a step back, then another. ‘There. I can read it from here,’ she says. Luka tries standing where she is and sees the same line. Aled keeps his hands at his sides. The clip stays on the board while they look."
       "Luka showed Orla the price on the board."
       :after #("fasten-board") :pattern "point out the price with ?thing")

      (Beat "board-finish" "board-finish" luka.id
       "‘I didn't get a haircut,’ Luka says, ‘but I got to choose where the price goes.’ Aled nods. ‘Next time I'll tell you what I'm asking you to come for.’ Orla reads the line once more and thanks Luka for showing her. The sheet remains against the board, held by the red clip, as Aled stands beside them."
       "The sheet remains clipped to the board."
       :after #("point-price") :pattern "finish by the board with ?thing")

      (Beat "choose-tray" "choose-tray" luka.id
       "Luka points to the low tray. ‘I want to lay it flat. Then I can show Orla the line with my finger.’ Orla says she is happy to come closer. Aled looks at the little hook on the stand and says he can hang the clip there. For now, the clip and sheet are still together on the patch."
       "Luka chose the tray."
       :after #("offer-choice") :group "display-choice"
       :pattern "choose the tray with ?thing")

      (Beat "lay-sheet" "lay-sheet" luka.id
       "Aled opens the clip, and you hold the tray steady while Luka lifts the sheet free. He lays it flat on the tray with the writing facing up. The red clip stays on the patch. Luka smooths one corner with his palm. ‘There,’ he says. Orla comes close enough to see, and the sheet no longer hangs from the clip."
       "Luka laid the sheet on the tray."
       :after #("choose-tray")
       :reveal #(#(sheet tray))
       :pattern "lay the price sheet with ?thing")

      (Beat "hang-clip" "hang-clip" aled.id
       "Aled picks up the red clip from the patch and hangs it on the little hook on the stand. ‘It can wait here while we use the tray,’ he says. Luka keeps one hand near the sheet but doesn't cover the price. You let go of the tray. Orla bends a little and follows the line Luka points out."
       "Aled hung the clip on the stand."
       :after #("lay-sheet")
       :reveal #(#(holder.id hook))
       :pattern "hang the clip with ?thing")

      (Beat "tray-finish" "tray-finish" luka.id
       "‘I didn't get a haircut,’ Luka says, ‘but I got to choose where the price goes.’ Aled nods. ‘Next time I'll tell you what I'm asking you to come for.’ Orla thanks Luka for showing her the line. The sheet stays flat on the tray, and the red clip hangs separately on the stand beside it."
       "The sheet remains on the tray and the clip on the hook."
       :after #("hang-clip") :pattern "finish by the tray with ?thing")

      (Beat "early-words" "early-words" luka.id
       "‘Early can mean before the shop opens,’ Luka says, ‘but I thought it meant before the other people who wanted haircuts.’ He runs a hand over his hair and laughs a little. ‘I even looked in the window to see if it was still sticking up.’ He doesn't ask you to promise when he can have it cut."
       "Luka explained what early meant to him."
       :after #("hear-luka") :pattern "ask ?thing about early")

      (Beat "clip-detail" "clip-detail" aled.id
       "Aled describes the shop's price holder: a small, oval steel clip, red and dull, with a firm grip and a round edge. ‘It's for marking a price,’ he says. ‘The shop keeps it on a hook. I can shift it or lend it, but I want to see where it goes today.’ He turns his attention back to Luka."
       "Aled described the shop's clip."
       :after #("explain-invitation") :pattern "ask ?thing about the red clip")

      (Beat "orla-wait" "orla-wait" orla.id
       "Orla folds her arms loosely and looks along the lane. ‘I was passing and wanted the price,’ she says. ‘I'm not in so much of a hurry that Luka has to give up his turn to help.’ She glances back at him. ‘Show me when you're ready. I can come close or stand back, whichever helps you show me.’"
       "Orla offered Luka time to show the price."
       :after #("read-with-orla") :pattern "ask ?thing about waiting")

      (Beat "luka-witness" "luka-witness" luka.id
       "Luka holds his hands apart. ‘I saw the clip slide off, and the paper came with it,’ he says. ‘It didn't let go of the paper.’ He moves one hand a little way over the other to show you. ‘I thought the board might move under it. I didn't know the clip would fall until you shook it.’"
       "Luka described the fall he saw."
       :after #("shake") :pattern "ask ?thing what he saw")

      (Beat "aled-mistake" "aled-mistake" aled.id
       "Aled rubs a finger against his thumb. ‘I felt how firmly the clip held the paper and thought that was enough. I didn't think about the smooth top of the board.’ He gives a short laugh. ‘Your shake showed me the difference. If we use that board, I'll clip it to the edge as well as the sheet.’"
       "Aled recognized why his first arrangement fell."
       :after #("shake") :pattern "ask ?thing about his mistake")

      (Beat "orla-reading" "orla-reading" orla.id
       "‘The writing is small enough that the way it faces matters,’ Orla says. ‘If it's up on the board I can stand back. If it's flat on the tray I can come close.’ She looks at Luka rather than reaching for the sheet. ‘You can point to the line. I'll tell you if I need to move.’"
       "Orla explained how she could read either display."
       :after #("read-with-orla") :pattern "ask ?thing how she reads")

      (Beat "luka-wish" "luka-wish" luka.id
       "Luka touches the end of a curl. ‘I still want a haircut another day,’ he says. ‘Today I want to do something with the sheet, not just stand here while the grownups talk.’ He looks at Aled. Aled says, ‘That's fair. Tell me what you want to do when we've worked out where it can go.’"
       "Luka wants a part in showing the sheet."
       :after #("explain-invitation") :pattern "ask ?thing what he wants"))

    :rooms [lane.id]
    :cast {aled.id lane.id luka.id lane.id orla.id lane.id}
    :props {holder.id aled.id sheet aled.id
            board lane.id patch lane.id tray lane.id hook lane.id}
    :local
      {board (Entity "feature" "the low board" #("board")
               "A low wooden board beside the shop door, with an edge a clip can grip.")
       patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving below the board.")
       tray (Entity "feature" "the low tray" #("tray")
              "A low tray with a flat surface for the sheet.")
       hook (Entity "feature" "the stand hook" #("hook" "stand")
              "A little hook on a stand beside the tray.")
       sheet (Entity "feature" "the price sheet" #("sheet" "price sheet")
               "A sheet with a price written on it.")}
    :fixtures [holder.id sheet board patch tray hook]
    :open-holders {board "on" patch "on" tray "on" hook "on" holder.id "in"}
    :aliases {aled.id #("aled") luka.id #("luka") orla.id #("orla")
              holder.id #("clip" "price holder")}
    :answers {"where is the price holder" holder-place
              "where is the price sheet" sheet-place
              "what did luka expect" invitation
              "what did you predict" prediction
              "what can luka do" luka-part
              "what happened in the test" clip-test}
    :village v))

(setv common
  #("ask luka about the invitation"
    "what did luka expect"
    "ask aled what he meant"
    "invite orla to read the price"
    "predict it will stay with aled"
    "what did you predict"
    "set the clip for a test with aled"
    "where is the price holder"
    "shake the board beside aled"
    "what did you predict"
    "where is the price holder"
    "offer the two places to luka"))

(setv walkthroughs
  {"board-finish"
    (+ common
       #("choose the board with luka"
         "what can luka do"
         "fasten the sheet with aled"
         "where is the price sheet"
         "point out the price with luka"
         "finish by the board with luka"))
   "tray-finish"
    (+ common
       #("choose the tray with luka"
         "what can luka do"
         "lay the price sheet with luka"
         "where is the price sheet"
         "hang the clip with aled"
         "where is the price holder"
         "finish by the tray with luka"))})

(setv optional-walkthroughs
  {"board-finish"
    (+ #("ask luka pond about the invitation"
         "ask luka about early"
         "ask aled pond what he meant"
         "ask luka what he wants"
         "ask aled about the red clip"
         "invite orla finn to read the price"
         "ask orla about waiting"
         "ask orla how she reads"
         "predict it will stay with aled"
         "set the clip for a test with aled"
         "what happened in the test"
         "shake the board beside aled"
         "ask luka what he saw"
         "ask aled about his mistake"
         "offer the two places to luka"
         "choose the board with luka"
         "fasten the sheet with aled"
         "point out the price with luka"
         "what can luka do")
       #("finish by the board with luka"))
   "tray-finish"
    (+ common
       #("ask luka about early"
         "ask luka what he wants"
         "ask aled about the red clip"
         "ask orla about waiting"
         "ask luka what he saw"
         "ask aled about his mistake"
         "choose the tray with luka"
         "lay the price sheet with luka"
         "ask orla how she reads"
         "hang the clip with aled"
         "what can luka do"
         "finish by the tray with luka"))})
