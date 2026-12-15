"Ruth and the Edge That Stayed"
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "hazelcross-clock-room-key-shelf-stock-slip")
      room (v.fact "hazelcross-clock-room")
      shelf (v.fact "hazelcross-clock-room-key-shelf")
      lane (v.fact "clock-lane")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang"))

(assert (and (= (slip.attribute "base") "paper")
             (= (get slip.fields "count") 9)))
(assert (= (slip.one "owner") room.id))
(assert (and (= (slip.one "kept-at") shelf.id)
             (slip.allowed? "shift" huw.id)))
(assert (and (= (get room.fields "access") "staff")
             (= (get shelf.fields "setting") "inside")))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (< (get ruth.fields "age") (get huw.fields "age"))
             (= (lane.attribute "access") "open")))

(setv entry-room lane.id
      anchor-facts #("hazelcross-clock-room-key-shelf-stock-slip"
                     "hazelcross-clock-room"
                     "hazelcross-clock-room-key-shelf"
                     "clock-lane"
                     "huw-lang"
                     "ruth-lang")
      board "key-edge-board"
      tray "key-edge-tray"
      stand "key-edge-stand"
      dry-strip "key-edge-dry-strip"
      wet-strip "key-edge-wet-strip"
      stone "key-edge-stone")

(defn slip-place [w] (at-item w slip.id))
(defn dry-place [w] (at-item w dry-strip))
(defn wet-place [w] (at-item w wet-strip))
(defn tray-place [w] (at-item w tray))
(defn stone-place [w] (at-item w stone))

(defn cause-answer [w]
  (cond
    (in "lift-test" w.story)
      "The wet test strip held to the wet patch. Huw also lifted the edge of the stock slip and found water under it. The water explains why that edge stayed down."
    (in "compare-test" w.story)
      "The dry test strip moved in the air, while the strip on the wet patch stayed. Huw hasn't yet lifted the edge of the stock slip to check beneath it."
    (in "blow-test" w.story)
      "The dry test strip moved to the tray; the strip on the wet patch stayed. Ruth wants Huw to compare them before anyone moves the stock slip."
    (in "claim-wind" w.story)
      "Huw thought the wind held the edge down. Ruth wants to test the wet patch as well."
    True
      "One edge stays down and another lifts. Huw and Ruth haven't tested why."))

(defn plan-answer [w]
  (cond
    (in "return-slip" w.story)
      "Huw returned the stock slip to the Key Shelf inside."
    (in "raise-tray" w.story)
      "The stock slip is on the tray, and the tray is on the raised stand outside."
    (in "move-to-tray" w.story)
      "Huw has placed the stock slip on the dry tray. The tray is still beside the board."
    (in "lift-for-shelf" w.story)
      "Huw holds the stock slip. He intends to take it back to the Key Shelf."
    (in "choose-shelf" w.story)
      "Huw chose to return the stock slip inside. It hasn't moved yet."
    (in "choose-tray" w.story)
      "Huw chose to use the dry tray outside. The stock slip hasn't moved yet."
    (in "discuss-options" w.story)
      "Huw can return the slip to its shelf or leave it on a dry tray outside for Ruth to see."
    True
      "Huw hasn't chosen where to move the stock slip."))

(defn trial-answer [w]
  (cond
    (in "lift-test" w.story)
      "The dry strip moved in the air. Ruth lifted the other strip from the wet patch, and Huw checked beneath the edge of the stock slip."
    (in "compare-test" w.story)
      "The dry strip moved to the tray. The strip on the wet patch stayed on the board."
    (in "blow-test" w.story)
      "The dry strip moved to the tray; the other stayed on the board. Ruth hasn't compared them aloud yet."
    (in "set-strips" w.story)
      "The two strips are on the board, one on a dry part and one on the wet patch. They haven't had a puff of air yet."
    True
      "Huw has two small test strips, but they haven't been set on the board."))

(defn count-answer [w]
  (if (in "count-question" w.story)
    "Huw told Ruth that the recorded count on the slip is nine items. They haven't counted the items today."
    "The recorded count on the stock slip is nine items. No count of the shelf's contents has been made here today."))

(setv story-type
 (connected-story
  "Ruth and the Edge That Stayed"
  lane.id
  "A brown slip jumps on Huw's board, but one edge stays flat. Ruth points at a dark patch of water beneath it. Huw has brought the Key Shelf stock slip outside to show her; he is already reaching for the edge. A little air moves along Clock Lane, and the clock can be heard through the workshop wall."
  "Help Ruth and Huw test what holds the edge, then choose where the stock slip goes."
  {"tray-end" #("slip-outside" "The slip stays visible on the raised tray while Huw and Ruth remain outside.")
   "shelf-end" #("slip-returned" "The slip is back at the Key Shelf; Huw and Ruth remain on Clock Lane.")}
  #(
   (Beat "notice-edge" "notice-edge" ruth.id
    "Ruth catches your sleeve before Huw touches the paper. ‘That bit isn't doing what the other bit does.’ The free edge lifts and settles; the other stays against the board. A dark line runs beside it. Huw stops with his hand above the slip. ‘All right,’ he says. ‘Show me what you mean before I pick it up.’"
    "Ruth noticed that the two edges behaved differently."
    :pattern "notice the edge with ?thing")

   (Beat "claim-wind" "claim-wind" huw.id
    "Huw looks along the lane and feels a little air against his cheek. ‘The wind must be pressing that edge down,’ he says. He turns his hand to show the direction he has in mind. Ruth watches the free edge lift again. ‘But the wind gets to that bit too,’ she says. Huw leaves his hand in the air."
    "Huw guessed that wind held the edge down."
    :after #("notice-edge") :pattern "hear the wind idea from ?thing")

   (Beat "ruth-proposal" "ruth-proposal" ruth.id
    "Ruth crouches beside the board, careful not to touch the stock slip. ‘What if it's the water?’ she asks. ‘We could try two little bits of paper. One on the wet patch and one on the dry bit. Then we can give them both the same puff.’ Huw has two small strips in his hand and offers them to you."
    "Ruth proposed comparing paper on wet and dry parts of the board."
    :after #("claim-wind") :pattern "hear the paper idea from ?thing")

   (Beat "set-strips" "set-strips" huw.id
    "Huw gives you the two little strips. They are alike in size. You set one on a dry part of the board and lay the other on the wet patch, away from the stock slip. The wet patch darkens the second strip at its edge. Huw puts the empty tray close beside the board. Ruth bends low enough to see both strips."
    "The visitor set one test strip on each part of the board."
    :after #("ruth-proposal")
    :reveal #(#(dry-strip board) #(wet-strip board))
    :pattern "set the test strips with ?thing")

   (Beat "blow-test" "blow-test" ruth.id
    "Ruth holds a finger up, then nods. You give both strips one gentle puff from the same side. The dry strip slides off the board and lands on the tray with a faint tap. The strip on the wet patch stays where it is. The stock slip lifts at its free edge but does not leave the board. Huw raises the hair above his eyes."
    "The dry strip moved in the puff; the strip on the wet patch stayed."
    :after #("set-strips") :reveal #(#(dry-strip tray))
    :pattern "blow across the strips with ?thing")

   (Beat "compare-test" "compare-test" ruth.id
    "‘Mine didn't fly,’ Ruth says, pointing at the strip on the wet patch. ‘The other one did. So the air can move paper, but something here holds this one.’ Huw looks from the tray to the board. ‘I was too quick about the wind.’ Ruth asks him to check the strip and the edge of the stock slip before he decides."
    "Ruth used the two strips to challenge Huw's wind guess."
    :after #("blow-test") :pattern "compare the two strips with ?thing")

   (Beat "lift-test" "lift-test" huw.id
    "Ruth lifts the test strip from the wet patch; it clings for a moment before coming away. Huw carefully raises just the held edge of the stock slip, leaving the rest on the board. A fine line of water shows underneath. ‘There it is,’ he says. He lowers the edge without rubbing it. Ruth keeps the little test strip in her hand."
    "The wet strip held, and Huw found water under the edge of the stock slip."
    :after #("compare-test") :reveal #(#(wet-strip ruth.id))
    :pattern "check beneath the edge with ?thing")

   (Beat "discuss-options" "discuss-options" huw.id
    "Huw looks at the dry tray. ‘I can lift the slip onto that, and Ruth can still see it while we talk. We could set the tray on the raised stand.’ Ruth likes that idea. Huw also offers to take the slip straight back to its Key Shelf inside. ‘Your choice,’ he tells you. His hand stays clear of the paper."
    "Huw offered a dry tray outside or a return to the shelf."
    :after #("lift-test") :pattern "weigh the two places with ?thing")

   (Beat "choose-tray" "choose-tray" huw.id
    "You choose the tray, so Ruth can stay and see the slip a little longer. Huw nods and puts his fingers beside the board, ready to lift it. ‘I'll handle the slip,’ he says. Ruth clears her view of the tray without touching it. The stock slip remains on the board; Huw has not lifted it yet."
    "The visitor chose the tray; the stock slip stayed on the board."
    :after #("discuss-options") :group "slip-place-choice"
    :pattern "choose the outside tray with ?thing")

   (Beat "move-to-tray" "move-to-tray" huw.id
    "Huw eases the stock slip off the damp board and places it on the dry tray, beside the little dry test strip. He does not wipe the paper against the board. The dark patch is left behind. Ruth looks across the tray without leaning on it. ‘Now I can see both ends,’ she says, and Huw lets out a breath."
    "Huw moved the stock slip from the board to the dry tray."
    :after #("choose-tray") :reveal #(#(slip.id tray))
    :pattern "settle the slip on the tray with ?thing")

   (Beat "raise-tray" "raise-tray" ruth.id
    "Huw asks you to lift the tray by its sides. You carry it a short step to the raised stand and set it down flat. The stock slip and the dry strip travel with it; neither leaves the tray. Ruth watches the edge instead of reaching across it. The wet board remains beside the stand, its dark patch still plain to see."
    "The visitor moved the tray and its contents onto the stand."
    :after #("move-to-tray") :reveal #(#(tray stand))
    :pattern "raise the tray with ?thing")

   (Beat "tray-end" "tray-end" ruth.id
    "Ruth stands beside you and points, without touching, at the two edges of the stock slip. ‘That one isn't stuck now.’ Huw smiles. ‘And I know what I want to check next time an edge stays down.’ The slip remains on the tray, high enough for Ruth to see, while the two little test strips have their separate places."
    "The stock slip remains visible on the raised tray."
    :after #("raise-tray") :pattern "finish beside the tray with ?thing")

   (Beat "choose-shelf" "choose-shelf" huw.id
    "You choose the shelf. Huw agrees to take the stock slip back inside rather than leave it out by the wet board. Ruth would have liked a longer look, but she can still ask him about it on the lane. Huw holds his hand beside the paper, waiting. The choice has not moved the slip from the board."
    "The visitor chose the shelf; the stock slip stayed on the board."
    :after #("discuss-options") :group "slip-place-choice"
    :pattern "choose the inside shelf with ?thing")

   (Beat "lift-for-shelf" "lift-for-shelf" huw.id
    "Huw eases the stock slip from the board and holds it by its dry side. The wet patch remains on the wood. Ruth watches his hand; the paper is no longer on the board for her to inspect there. ‘I'll take it in now,’ he says. He turns toward the workshop door, carrying the actual stock slip rather than a test strip."
    "Huw lifted and now holds the stock slip."
    :after #("choose-shelf") :reveal #(#(slip.id huw.id))
    :pattern "lift the slip for the shelf with ?thing")

   (Beat "return-slip" "return-slip" huw.id
    "Huw takes the stock slip through the workshop door and returns it to the Key Shelf. You and Ruth wait on the lane. When he comes back, he closes the door behind him. Ruth is still holding her little test strip. ‘The shelf is inside,’ Huw says, ‘but I can tell you what we found out here.’"
    "Huw returned the stock slip to the Key Shelf."
    :after #("lift-for-shelf") :reveal #(#(slip.id shelf.id))
    :pattern "return the slip inside with ?thing")

   (Beat "shelf-end" "shelf-end" ruth.id
    "Ruth looks at the dark patch left on the board. ‘I nearly thought the paper was tied down,’ she says. Huw laughs softly. ‘You asked for a test instead.’ She raises the little strip in her hand and watches its loose end move. The stock slip is inside again, and the dry strip remains on the tray outside."
    "The stock slip is on its shelf; the test pieces remain outside."
    :after #("return-slip") :pattern "finish outside the workshop with ?thing")

   (Beat "shelf-history" "shelf-history" huw.id
    "Huw tells you that the stock slip belongs to the Clock Room and is kept at the Key Shelf. He brought it out himself to show Ruth the slip and talk about its count. ‘I can shift it,’ he says. ‘I don't want a wet board deciding where it stays.’ He glances at Ruth, who is studying the patch of water."
    "Huw explained where the slip belongs and why he brought it out."
    :after #("notice-edge") :pattern "hear the shelf story from ?thing")

   (Beat "binding-talk" "binding-talk" huw.id
    "‘At the bookbindery I get used to watching how paper lies,’ Huw says. ‘That doesn't mean I can name a cause just by looking once.’ He holds his two hands flat, then lifts the fingers of one. ‘A small difference can matter. I should have asked what was under the edge before I said the air was the cause.’"
    "Huw related the question to his work with paper."
    :after #("claim-wind") :pattern "discuss paper work with ?thing")

   (Beat "count-question" "count-question" ruth.id
    "Ruth asks Huw what the slip is for. ‘Its count is nine items,’ he tells her. She begins to count on her fingers, then stops at nine. ‘Does that mean there are nine there now?’ Huw shakes his head. ‘That's the recorded count. We haven't counted the shelf's contents today.’ Ruth folds down her last finger and thinks about that."
    "Huw distinguished the recorded count from a count made today."
    :after #("notice-edge") :pattern "ask about the count with ?thing")

   (Beat "mark-patch" "mark-patch" ruth.id
    "Ruth finds a small stone beside the board and asks you to mark the wet patch with it. You set the stone on the board beside the water, not on either piece of paper. ‘There,’ she says. ‘I can see which place we meant even from the other side.’ Huw moves around for a better view without disturbing the stone."
    "The visitor placed a stone beside the wet patch."
    :after #("ruth-proposal") :reveal #(#(stone board))
    :pattern "mark the wet patch with ?thing")

   (Beat "huw-reconsiders" "huw-reconsiders" huw.id
    "Huw looks at Ruth and gives a small, quick smile. ‘I said the wind must be doing it. I didn't know that.’ Ruth points out that the puff did move the dry strip. ‘Yes,’ he says, ‘and that made the difference easier to see.’ He thanks her for asking for two strips instead of letting him guess from one edge."
    "Huw acknowledged that Ruth's comparison changed his mind."
    :after #("compare-test") :pattern "hear the changed mind from ?thing")
   )
  :rooms [lane.id room.id shelf.id]
  :closed [room.id shelf.id]
  :cast {huw.id lane.id ruth.id lane.id}
  :props {slip.id board
          board lane.id
          tray lane.id
          stand lane.id
          dry-strip huw.id
          wet-strip huw.id
          stone lane.id}
  :local {board (Entity "feature" "the test board" #("board")
                  "A board with a dry part and a dark patch of water.")
          tray (Entity "feature" "the dry tray" #("tray")
                 "A small tray with a flat, dry surface.")
          stand (Entity "feature" "the raised stand" #("stand")
                  "A low, steady stand beside the board.")
          dry-strip (Entity "feature" "the dry test strip" #("dry strip")
                      "A small strip of paper used in Ruth's comparison.")
          wet-strip (Entity "feature" "the wet test strip" #("wet strip")
                      "A small strip of paper used in Ruth's comparison.")
          stone (Entity "feature" "the small stone" #("stone")
                  "A small stone from beside the board.")}
  :details {lane.id "Clock Lane runs past the Clock Room. You can hear a clock through the workshop wall."
            room.id "The Clock Room is a workshop on Clock Lane."
            shelf.id "The Key Shelf is inside the Clock Room."
            slip.id "A light brown paper stock slip with a round edge."
            huw.id "Huw Lang speaks in a low voice and watches the paper closely."
            ruth.id "Ruth Lang has brown curls and a careful way of looking."}
  :aliases {huw.id #("huw") ruth.id #("ruth") slip.id #("stock slip" "slip")}
  :fixtures [slip.id board tray stand dry-strip wet-strip stone]
  :open-holders {board "on" tray "on" stand "on"}
  :answers {"where is the stock slip" slip-place
            "where is the dry test strip" dry-place
            "where is the wet test strip" wet-place
            "where is the dry tray" tray-place
            "where is the small stone" stone-place
            "what holds the edge" cause-answer
            "what is the plan" plan-answer
            "what happened in the test" trial-answer
            "what is the count" count-answer}
  :village v))

(setv common
 #("notice the edge with ruth"
   "where is the stock slip"
   "hear the wind idea from huw"
   "hear the paper idea from ruth"
   "where is the dry test strip"
   "where is the wet test strip"
   "set the test strips with huw"
   "where is the dry test strip"
   "where is the wet test strip"
   "blow across the strips with ruth"
   "where is the dry test strip"
   "where is the wet test strip"
   "compare the two strips with ruth"
   "what holds the edge"
   "check beneath the edge with huw"
   "where is the wet test strip"
   "what holds the edge"
   "weigh the two places with huw"))

(setv tray-route
 #("choose the outside tray with huw"
   "what is the plan"
   "where is the stock slip"
   "settle the slip on the tray with huw"
   "where is the stock slip"
   "where is the dry tray"
   "raise the tray with ruth"
   "where is the dry tray"
   "where is the stock slip"
   "finish beside the tray with ruth"))

(setv shelf-route
 #("choose the inside shelf with huw"
   "what is the plan"
   "where is the stock slip"
   "lift the slip for the shelf with huw"
   "where is the stock slip"
   "return the slip inside with huw"
   "where is the stock slip"
   "finish outside the workshop with ruth"))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "shelf-end" (+ common shelf-route)})

(setv optional-walkthroughs
 {"tray-end"
  (+ common
     #("hear the shelf story from huw"
       "discuss paper work with huw"
       "ask about the count with ruth"
       "what is the count"
       "where is the small stone"
       "mark the wet patch with ruth"
       "where is the small stone"
       "hear the changed mind from huw")
     tray-route)
  "shelf-end"
  (+ common
     #("hear the shelf story from huw"
       "discuss paper work with huw"
       "ask about the count with ruth"
       "what is the count"
       "where is the small stone"
       "mark the wet patch with ruth"
       "where is the small stone"
       "hear the changed mind from huw")
     shelf-route)})
