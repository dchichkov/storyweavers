"A loose wedge on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pike (v.fact "kingfisher-pike")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      mo (v.fact "mo-aster")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-25-willow-run")
      road (v.fact "willow-run"))

(assert (= (pike.one "owner") vik.id))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get pike.fields "pronouns") "it")))
(assert (and (< (get mo.fields "age") (get tara.fields "age"))
             (< (get tara.fields "age") (get vik.fields "age"))
             (in liv.id (mo.targets "parent"))))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("kingfisher-pike" "vik-crow" "tara-crow" "mo-aster"
                     "liv-aster" "kingfisher-25-willow-run" "willow-run")
      patch "wedge-scene-patch"
      stand "wedge-scene-stand"
      board "wedge-scene-board"
      wedge "wedge-scene-wedge"
      tray "wedge-scene-tray"
      card "wedge-scene-card"
      rubbing "wedge-scene-rubbing")

(defn wedge-place [w]
  (+ (at-item w wedge) " "
     (cond
       (in "fit-wedge" w.story) "Its marked end is inside the slot."
       (in "save-wedge" w.story) "Its marked end is open to view."
       True "The black line on its end faces up.")))

(defn board-place [w]
  (+ (at-item w board) " "
     (cond
       (in "test-frame" w.story) "It stands without Tara holding it."
       (in "lift-board" w.story) "Tara is holding it upright."
       True "It is lying flat.")))

(defn card-place [w]
  (at-item w card))

(defn rubbing-place [w]
  (at-item w rubbing))

(defn mo-memory [w]
  (cond
    (in "correct-vik" w.story)
      "Mo says they saw the wedge fall before Pike gave a bark. They pointed out the order to Vik."
    (in "hear-mo" w.story)
      "Mo says they saw the wedge fall before Pike gave a bark."
    True "Mo has not yet told you what they saw."))

(defn vik-thought [w]
  (cond
    (in "compare-marks" w.story)
      "Vik now thinks the wedge slipped before Pike gave a bark. The matching marks give him another reason to listen to Mo."
    (in "correct-vik" w.story)
      "Mo has corrected Vik's guess. He wants to look at the marks before deciding what happened."
    (in "vik-guess" w.story)
      "Vik guessed that Pike knocked the wedge out. He has not yet heard Mo's correction."
    True "Vik has not yet said what he thinks made the wedge fall."))

(defn plan-state [w]
  (cond
    (in "fit-wedge" w.story)
      "The wedge is back in the slot. The board can stand, but the marked end is covered."
    (in "lift-board" w.story)
      "Tara is holding the board upright. The wedge has not been fitted yet."
    (in "choose-repair" w.story)
      "Tara chose to mend the frame now. The board and wedge have not yet been moved."
    (in "save-wedge" w.story)
      "The wedge is on the tray with its marked end showing; the board remains flat."
    (in "choose-evidence" w.story)
      "Tara chose to keep the broken pieces apart for a closer look. Neither has been moved yet."
    (in "discuss-choice" w.story)
      "Tara has named two possibilities, but has not chosen either."
    True "No plan has been chosen."))

(setv story-type
  (connected-story
    "Mo and the Falling Wedge"
    road.id
    "A wooden board lands flat on Willow Run with a sharp clack. A small wedge skips across the paving just as Pike barks. Vik stops beside the little tan dog; Tara reaches toward the fallen board, then pauses. Mo points at the wedge. A shallow tray stands beside the board, and a wooden stand leans nearby. Tara was using the board to show a walking route."
    "Find out what Mo saw, then help Tara decide what to do with the broken frame."
    {"repair-end" #("frame-standing" "The route board stands on its frame again.")
     "evidence-end" #("marks-kept" "The board and wedge remain apart for a closer look.")}
    #(
      (Beat "hear-mo" "hear-mo" mo.id
        "Mo holds both hands out, one above the other. ‘It went down before the bark,’ they say. ‘The little bit first, then the big board. I heard the clack, and then Pike went bark.’ They point to the wedge without touching it. Tara crouches beside them. Vik is still looking at Pike, whose long tail moves slowly."
        "Mo described the order they saw and heard."
        :pattern "hear what ?thing noticed")

      (Beat "vik-guess" "vik-guess" vik.id
        "Vik looks from Pike to the board. ‘Perhaps Pike bumped the stand and knocked the wedge out,’ he says. He wants the route board standing again before a breeze catches its paper. Tara looks at the small wooden piece. ‘Perhaps,’ she says, ‘but Mo was looking this way.’ Vik has not yet asked Mo about the order."
        "Vik guessed that Pike knocked the wedge loose."
        :after #("hear-mo") :pattern "hear the guess from ?thing")

      (Beat "correct-vik" "correct-vik" mo.id
        "‘No, Vik. The little bit fell first,’ Mo says, in a quiet voice that makes him bend closer. ‘Pike was beside you. It gave a bark after the board came down.’ Vik opens his mouth, then shuts it. ‘I got that backwards,’ he says. Tara smiles at Mo. Nobody has moved the wedge or the board."
        "Mo corrected Vik's account of the fall."
        :after #("vik-guess") :pattern "invite ?thing to correct the order")

      (Beat "compare-marks" "compare-marks" tara.id
        "Tara points at a black line on the wedge and a black edge inside the slot in the stand. Without lifting either piece, she shows you where they would meet. ‘The wedge could have worked loose here,’ she says. Vik crouches to look. ‘I called it a bump without looking,’ he says. The marks do not show exactly when the slipping began."
        "Tara compared the marks without moving the pieces."
        :after #("correct-vik") :pattern "compare the marks with ?thing")

      (Beat "draw-card" "draw-card" vik.id
        "At your suggestion Vik draws the slot and the wedge on a small card, then lays the card on the tray. His pencil makes a dry scratching sound. Mo asks him to add the black line. He does, though he cannot draw every tiny mark. ‘Now I can remember which way round it was,’ he says."
        "Vik drew the arrangement and placed the card on the tray."
        :after #("compare-marks") :reveal #(#(card tray))
        :pattern "draw the arrangement with ?thing")

      (Beat "discuss-choice" "discuss-choice" tara.id
        "Tara taps the edge of the tray. ‘I want my route board up where people can read it. We could stand it up and fit the wedge now.’ She glances at Mo. ‘Or we could keep the wedge out, with the mark showing, and look more closely at the break.’ Vik likes the first idea; Mo wants another look."
        "Tara offered a repair now or a closer look at the pieces."
        :after #("draw-card") :pattern "weigh the two plans with ?thing")

      (Beat "choose-repair" "choose-repair" tara.id
        "Tara studies the route paper, then nods toward the stand. ‘Let's get it up. I can read the card later if I forget how it looked.’ Mo looks disappointed, but agrees to watch the wedge go in. Tara asks you to help her lift the board first. The board is still flat, and the wedge is still beside it."
        "Tara chose to mend the frame; neither piece has moved yet."
        :after #("discuss-choice") :group "frame-choice"
        :pattern "choose the standing board with ?thing")

      (Beat "lift-board" "lift-board" tara.id
        "You take one edge while Tara takes the other. Together you lift the board from the paving and set it upright against the wooden stand. The route paper rustles; a corner flaps against Tara's sleeve. She keeps one hand on the board so it cannot tip. The wedge remains on the ground, with its black line facing up."
        "The board is upright against the stand, held by Tara."
        :after #("choose-repair") :reveal #(#(board stand))
        :pattern "raise the board with ?thing")

      (Beat "fit-wedge" "fit-wedge" tara.id
        "Tara holds the board while you slide the wedge into the slot. Its black end disappears inside, and the frame draws together with a soft wooden knock. Tara eases her hand away a little, ready to catch the board. Mo bends to see where the line went. It is inside the slot now, not open to view."
        "You fitted the wedge into the slot."
        :after #("lift-board") :reveal #(#(wedge board))
        :pattern "fit the wedge with ?thing")

      (Beat "test-frame" "test-frame" vik.id
        "Vik waits until Tara has both hands clear, then gives the edge a gentle touch. The board rocks once and settles. ‘That's better,’ he says, though he keeps a hand nearby while Mo reads the first arrow. Tara lets out a breath. Pike watches Vik's hand, then turns its brown eyes toward Tara."
        "Vik tested the upright board; it remained standing."
        :after #("fit-wedge") :pattern "test the frame with ?thing")

      (Beat "repair-end" "repair-end" tara.id
        "Tara smooths the route paper with her palm. The arrow points along the paved street again, and Mo traces its direction in the air. ‘I can use it now,’ she says. Vik leaves his drawing on the tray. He cannot see the black end of the wedge in the slot, but he knows where he drew it."
        "Tara's route board is standing and ready to read."
        :after #("test-frame") :pattern "finish the standing board with ?thing")

      (Beat "choose-evidence" "choose-evidence" tara.id
        "Tara holds her hand above the board, then pulls it back. ‘The route can wait a little. I'd like to see what made the wedge slip.’ Mo gives her a quick smile. Vik offers the tray for the loose piece. Tara has chosen to keep the pieces apart, but the wedge is still on the paving."
        "Tara chose to keep the pieces apart; neither has moved yet."
        :after #("discuss-choice") :group "frame-choice"
        :pattern "choose the open marks with ?thing")

      (Beat "save-wedge" "save-wedge" tara.id
        "You lift the wedge by its clean sides and set it on the tray, with the black line on top. Tara turns the tray a little so Mo can see without reaching across the board. The wooden piece makes a small click against the tray. The board stays flat on the paving; its slot is still empty."
        "You placed the wedge on the tray with its mark showing."
        :after #("choose-evidence") :reveal #(#(wedge tray))
        :pattern "save the wedge with ?thing")

      (Beat "make-rubbing" "make-rubbing" mo.id
        "Mo holds a small sheet of paper over the dark edge of the slot while you rub it with the side of Vik's pencil. A rough black shape appears. Mo lifts the paper carefully and lays it on the tray beside the wedge. ‘That bit is wider than the line,’ they say. Tara leans in for a look."
        "You and Mo made a rubbing and placed it on the tray."
        :after #("save-wedge") :reveal #(#(rubbing tray))
        :pattern "make a rubbing with ?thing")

      (Beat "read-marks" "read-marks" vik.id
        "Vik compares the rubbing with the line on the wedge. ‘The dark edge spreads to one side,’ he says. ‘I hadn't noticed that.’ Mo points to the same wider place on the slot itself. It may show where the wood rubbed, but it cannot tell them when the slipping started. Vik leaves both pieces where they are."
        "Vik compared the rubbing and the original marks."
        :after #("make-rubbing") :pattern "read the dark marks with ?thing")

      (Beat "evidence-end" "evidence-end" tara.id
        "Tara places the drawing beside the rubbing on the tray. She reads her route from the board on the ground, following it with one finger instead of raising the frame. ‘I still want it up,’ she says, ‘but not yet.’ Mo can see the black line on the wedge, and Vik can see the dark edge of the empty slot."
        "Tara left the frame apart so its marks remain visible."
        :after #("read-marks") :pattern "finish with the open marks with ?thing")

      (Beat "pike-detail" "pike-detail" vik.id
        "Vik bends and speaks softly to Pike. The small dog looks up at him, its ears swinging beside its face. ‘It has a fine loud bark for a dog so small,’ he says. ‘I heard that and looked round too late to see the first part.’ Pike presses close to his leg while he talks."
        "Vik explained what he heard before he looked."
        :after #("hear-mo") :pattern "ask ?thing about pike")

      (Beat "mo-detail" "mo-detail" mo.id
        "Mo holds up one finger, then another. ‘Clack, bark,’ they say, giving each sound its own finger. ‘I was looking at the little bit because it was moving.’ Their voice is soft, but they repeat the order readily when Vik asks. Tara listens without putting words in their mouth."
        "Mo repeated the order of the sounds."
        :after #("correct-vik") :pattern "ask ?thing about the sounds")

      (Beat "tara-detail" "tara-detail" tara.id
        "Tara points along the route drawn on the paper. ‘I made the arrows big so Mo could follow them too,’ she says. One arrow has a wide tail and a very small point. Mo laughs and turns their head to read it. Tara laughs too. ‘All right, that one could be better.’"
        "Tara showed why she made the route arrows large."
        :after #("compare-marks") :pattern "ask ?thing about the arrows")

      (Beat "vik-detail" "vik-detail" vik.id
        "Vik taps his pencil against his sleeve. ‘I wanted a quick answer,’ he says. ‘I heard Pike and put the bark first in my head.’ He looks at Mo. ‘You were watching; I wasn't.’ Mo nods once. The pencil leaves a tiny dark dot on Vik's cuff, and Tara offers him the clean side of the card."
        "Vik described how he made his mistake."
        :after #("draw-card") :pattern "ask ?thing about his guess")

      (Beat "mark-detail" "mark-detail" mo.id
        "Mo points with one finger but stops short of touching. ‘I saw the black line when the little bit fell,’ they say. ‘I didn't see it while it was inside.’ Tara asks whether the line made a sound. Mo shakes their head. ‘The wood did. I saw the line after.’"
        "Mo distinguished what they saw from what they heard."
        :after #("compare-marks") :pattern "ask ?thing about the black line")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {vik.id road.id tara.id road.id mo.id road.id pike.id road.id}
    :props {patch road.id stand road.id board patch wedge patch tray patch
            card None rubbing None}
    :local {
      patch (Entity "feature" "the clear paving" #("paving" "patch")
                    "A clear patch of paving beside the road.")
      stand (Entity "feature" "the wooden stand" #("stand")
                    "A wooden stand has a slot for a small wedge.")
      board (Entity "feature" "the route board" #("board")
                    "A wooden board carries a paper route with large arrows.")
      wedge (Entity "feature" "the wooden wedge" #("wedge")
                    "A small wooden wedge fits the slot in the stand.")
      tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray has room for a few small things.")
      card (Entity "feature" "the drawing card" #("card" "drawing")
                   "Vik drew the wedge and slot on this card.")
      rubbing (Entity "feature" "the rubbing" #("rubbing" "sheet")
                      "A pencil rubbing shows the dark edge of the slot.")}
    :fixtures [patch stand board wedge tray card rubbing]
    :open-holders {patch "on" stand "on" board "in" tray "on"}
    :aliases {vik.id #("vik") tara.id #("tara") mo.id #("mo") pike.id #("pike")}
    :details {
      road.id "Willow Run is paved, with a low curb and a gravel edge. The street bends under an open sky."
      home.id "A family home stands beside Willow Run."
      pike.id "Pike is a small tan dog with brown eyes, a long tail and ears that hang down."}
    :answers {
      "where is the wedge" wedge-place
      "where is the board" board-place
      "where is the card" card-place
      "where is the rubbing" rubbing-place
      "what did mo see" mo-memory
      "what does vik think" vik-thought
      "what is the plan" plan-state}
    :village v))

(setv common
  #("hear what mo noticed"
    "hear the guess from vik"
    "invite mo to correct the order"
    "compare the marks with tara"
    "where is the card"
    "draw the arrangement with vik"
    "where is the card"
    "weigh the two plans with tara"))

(setv repair-route
  #("choose the standing board with tara"
    "where is the board"
    "raise the board with tara"
    "where is the board"
    "where is the wedge"
    "fit the wedge with tara"
    "where is the wedge"
    "test the frame with vik"
    "finish the standing board with tara"))

(setv evidence-route
  #("choose the open marks with tara"
    "where is the wedge"
    "save the wedge with tara"
    "where is the wedge"
    "where is the rubbing"
    "make a rubbing with mo"
    "where is the rubbing"
    "read the dark marks with vik"
    "finish with the open marks with tara"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-walkthroughs
  {"repair-end"
    (+ common
       #("ask vik about pike" "ask mo about the sounds"
         "ask tara about the arrows" "ask vik about his guess"
         "ask mo about the black line")
       repair-route)
   "evidence-end"
    (+ common
       #("ask vik about pike" "ask mo about the sounds"
         "ask tara about the arrows" "ask vik about his guess"
         "ask mo about the black line")
       evidence-route)})
