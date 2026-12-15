"Reem's Arrow Under the Clip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      holder (v.fact "eastgate-parcel-room-kit-price-holder")
      room (v.fact "eastgate-parcel-room")
      street (v.fact "east-avenue")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      enzo (v.fact "enzo-lane"))

(assert (= (holder.one "owner") room.id))
(assert (and (holder.allowed? "shift" reem.id)
             (not (holder.allowed? "take" reem.id))))
(assert (= (holder.attribute "base") "steel"))
(assert (and (= (room.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get reem.fields "pronouns") "she")
             (= (get faris.fields "pronouns") "he")
             (= (get enzo.fields "pronouns") "he")
             (in reem.id (faris.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("eastgate-parcel-room-kit-price-holder"
                     "eastgate-parcel-room" "east-avenue"
                     "reem-moss" "faris-moss" "enzo-lane")
      board "arrow-test-board"
      card "arrow-test-card"
      high "arrow-test-high-stand"
      low "arrow-test-low-stand"
      tray "arrow-test-tray"
      left "arrow-test-left-patch"
      marker "arrow-test-red-marker")

(defn holder-place [w]
  (at-item w holder.id))

(defn board-place [w]
  (at-item w board))

(defn marker-place [w]
  (at-item w marker))

(defn arrow-view [w]
  (cond
    (in "shift-clip" w.story)
    "From the front, the arrow's right point is clear. Earlier, Enzo saw that point from the low side while the clip covered it from the front."
    (in "low-view" w.story)
    "The clip still covers the right point from the front. Enzo saw it from the low side; the arrow points right."
    True
    "From the front, the clip covers the right end. A dark spot at the left could be mistaken for a point; nobody has checked the low side yet."))

(defn marker-story [w]
  (cond
    (in "clear-marker" w.story)
    "Faris first set the red marker at the left patch. After the low view showed the right point, he picked the marker up; he has it now."
    (in "mark-left" w.story)
    "Faris set the red marker at the left patch. He has not picked it up yet."
    True
    "Faris has the red marker. He has not set it at either side."))

(defn plan-state [w]
  (cond
    (in "front-end" w.story)
    "Reem left the clip on the tray. The board is on the high stand and the arrow point is clear from the front."
    (in "low-end" w.story)
    "The board is on the low stand with the clip still on it. The low side gives a view of the arrow point."
    (in "shift-clip" w.story)
    "Reem moved the clip to the tray. The board remains on the high stand."
    (in "lower-board" w.story)
    "You and Reem moved the board to the low stand. The clip remains on the board."
    (in "choose-front" w.story)
    "Reem agreed to move the clip to the tray. She has not moved it yet."
    (in "choose-low" w.story)
    "Reem agreed to help lower the board with its clip in place. The board has not moved yet."
    True
    "No change to the board or clip has been chosen."))

(setv story-type
  (connected-story
    "Reem's Arrow Under the Clip"
    street.id
    "A small red marker lands against Faris's boot just as he says, 'It points left!' Reem has brought the Parcel Room's price holder outside to try it on a card. The card says WAIT, but the holder partly covers its arrow. On East Avenue, Enzo bends to see what Faris is pointing at. Reem wants a view people can trust before she uses the card."
    "Find the arrow's point, then make a way to see it clearly."
    {"front-end" #("clear-front" "The arrow board stays high, with the clip on the tray and the right point clear from the front.")
     "low-end" #("low-side" "The arrow board rests low, with the clip still in place and the right point visible from the low side.")}
    #(
      (Beat "call-faris" "call-faris" faris.id
        "Faris catches the red marker with his boot and picks it up. 'There,' he says, pointing to a dark spot at the card's left end. 'That's the point.' Reem looks from the front and is not quite sure. Enzo stands to one side, his hands in his pockets. The little steel clip lies across the other end of the arrow."
        "Faris pointed out what he thought was the arrow point."
        :pattern "call ?thing to the card")

      (Beat "mark-left" "mark-left" faris.id
        "Faris sets his red marker on the left patch beside the board. He steps back, pleased to have made the direction easy to see. Reem starts to turn the board toward the patch, then stops with her hand above it. 'Let's check first,' she says. The marker now makes his guess look like a real direction, though nobody has seen the covered end."
        "Faris put his marker at the left patch before checking."
        :after #("call-faris")
        :reveal #(#(marker left))
        :pattern "mark the left side with ?thing")

      (Beat "low-view" "low-view" enzo.id
        "You crouch beside Enzo. From low down at the board's right side, a little point shows beneath the rounded edge of the clip. 'There it is,' he says, his face brighter. 'The arrow goes right.' From the front, the point is still hidden. Faris looks from the point to his red marker at the left patch and opens his mouth without speaking."
        "The low side showed the arrow's right point."
        :after #("mark-left")
        :pattern "compare the low view with ?thing")

      (Beat "clear-marker" "clear-marker" faris.id
        "Faris picks the red marker up from the left patch and holds it in his fist. 'I made my guess look like the answer,' he says quietly. Reem thanks him for taking another look. The patch is clear again; the arrow card and its clip have not moved. Faris crouches once more and finds the real point for himself."
        "Faris removed the marker after seeing the right point."
        :after #("low-view")
        :reveal #(#(marker faris.id))
        :pattern "clear the wrong mark with ?thing")

      (Beat "weigh-ways" "weigh-ways" reem.id
        "Reem taps the edge of the high stand, not the card. 'I can move the clip onto this tray, so the point shows from the front. Or we can lower the board and leave the clip where it is.' Enzo offers to steady the low stand. Faris wants to see the arrow himself. Reem waits for you to choose which test to try."
        "Reem offered a clear front or a lower board."
        :after #("clear-marker")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-front" "choose-front" reem.id
        "'Let's clear the front,' you tell Reem. She nods toward the tray beside the high stand. 'I'll move the clip; you and Faris can tell me what the front looks like afterward.' Faris leans forward, then catches himself and waits. Reem has agreed to the change, but the clip is still on the board and the point is still covered from the front."
        "Reem agreed to move the clip to the tray."
        :after #("weigh-ways") :group "arrow-choice"
        :pattern "choose the clear front with ?thing")

      (Beat "shift-clip" "shift-clip" reem.id
        "Reem lifts the small oval clip from the board and sets it on the tray. Its rounded steel edge makes a soft click. The right point is now clear on the card, even from straight in front. Faris moves his head to check that the point does not disappear again. The board remains on the high stand; the clip remains on the tray."
        "Reem moved the clip from the board to the tray."
        :after #("choose-front")
        :reveal #(#(holder.id tray))
        :pattern "shift the clip with ?thing")

      (Beat "read-front" "read-front" faris.id
        "Faris stands in front of the high board and follows the line with one finger in the air. 'It goes this way,' he says, pointing right. He looks at the spot on the left and laughs. 'That bit isn't even joined to the line.' Reem asks him to step aside, then sees the same point from the place where he stood."
        "Faris read the uncovered point from the front."
        :after #("shift-clip")
        :pattern "read the front with ?thing")

      (Beat "front-end" "front-end" reem.id
        "Reem leaves the clip on the tray while she considers how to hold the card without covering its point. 'The front view works now,' she says. Faris holds his red marker against his coat instead of setting it down. Enzo stands by the low stand, no longer needed for this test, and gives the clear right point one last look."
        "The front view is clear with the clip on the tray."
        :after #("read-front")
        :pattern "settle the front view with ?thing")

      (Beat "choose-low" "choose-low" reem.id
        "'Let's try the low stand,' you tell Reem. She agrees to keep the clip in place while you help with the board. Enzo checks that the stand sits flat, and Faris makes room for your hands. Nothing has moved yet: the board is still high, with the clip across the card. Reem waits beside it, ready to hold the clip."
        "Reem agreed to lower the board with the clip in place."
        :after #("weigh-ways") :group "arrow-choice"
        :pattern "choose the low stand with ?thing")

      (Beat "lower-board" "lower-board" board
        "You lift one edge of the board while Reem takes the other and holds the clip in place. Together you ease the board onto the low stand. The card and clip travel with it; neither is removed. Enzo steadies the stand until the board rests flat. Faris bends his knees and peers along the right edge, close to the new level of the card."
        "The board moved to the low stand with its card and clip."
        :after #("choose-low")
        :reveal #(#(board low))
        :pattern "ease ?thing onto the low stand")

      (Beat "trace-low" "trace-low" board
        "You trace the arrow in the air from the low side, keeping your hand clear of the card. The right point shows beneath the rounded edge of the clip. Faris follows your finger and points the same way. From straight in front the clip still hides the end; lowering the board has made the useful side view easier to reach, not changed the arrow."
        "The low side of the lowered board showed the right point."
        :after #("lower-board")
        :pattern "trace the arrow on ?thing")

      (Beat "low-end" "low-end" reem.id
        "Reem presses the board gently to check that it sits flat on the low stand. The clip is still on the board, and the right point remains visible from the low side. 'That took a different kind of looking,' she says. Faris bends beside you for one more view, while Enzo takes his hand away from the steady stand."
        "The lowered board gives a low side view with the clip in place."
        :after #("trace-low")
        :pattern "settle the low view with ?thing")

      (Beat "fleck-talk" "fleck-talk" faris.id
        "Faris points out the dark spot without touching the card. 'I thought it was the point because it was at the end I could see,' he says. 'Then Enzo found the other end.' He holds his finger beside the spot and finds a little space between it and the arrow line. 'I didn't notice that space before,' he adds."
        "Faris explained why he thought the spot was the point."
        :after #("low-view")
        :pattern "ask ?thing about the fleck")

      (Beat "steel-talk" "steel-talk" reem.id
        "Reem describes the holder as a small steel clip with a rounded edge. 'It's firm enough to grip a card,' she says. 'That doesn't tell me which bit of a card it will cover.' She holds her thumb and finger close together to show its size. In the soft light its plain surface gives little shine, so the dark edge is easy to follow."
        "Reem described the steel clip and its grip."
        :after #("call-faris")
        :pattern "ask ?thing about the steel")

      (Beat "edge-talk" "edge-talk" enzo.id
        "Enzo holds a hand near his eye and then lowers it. 'Your eye and the edge make a line,' he says. 'Change the place you're looking from and you can see a little more underneath.' He lets his hand fall. 'That doesn't mean the card changed. It means we found a view the front didn't give us.'"
        "Enzo explained the difference between two views."
        :after #("low-view")
        :pattern "ask ?thing about the edge")

      (Beat "card-talk" "card-talk" reem.id
        "'This is a card for a test,' Reem says. 'I wrote WAIT and added the arrow so we could see what the holder covers. It isn't a price.' She wants the writing and point to be easy to read together before she decides what to use. Faris asks if the next card can be blue. 'It can,' she says with a smile."
        "Reem explained the test card."
        :after #("call-faris")
        :pattern "ask ?thing about the writing")

      (Beat "stand-talk" "stand-talk" enzo.id
        "Enzo runs a finger along the edge of the low stand. It sits flat on the paved walk, with room for the board above it. 'A lower place can help an eye find the side,' he says, 'but the board still needs to sit steady.' He gives the stand a light press, then steps back so Faris can see around it."
        "Enzo described the low stand and its level surface."
        :after #("weigh-ways")
        :pattern "ask ?thing about the stand")

      (Beat "marker-talk" "marker-talk" faris.id
        "'I wanted Reem to see my answer quickly,' Faris says. He remembers putting the red marker at the left patch before anyone had checked the other end. 'It looked as if I knew.' He rubs his thumb over the edge of the marker. 'Next time I can say it's a guess first.' Enzo says he likes guesses that leave room for another look."
        "Faris explained why he used the red marker."
        :after #("clear-marker")
        :pattern "ask ?thing about his marker")

      (Beat "clip-talk" "clip-talk" reem.id
        "Reem says the holder belongs to the Parcel Room and that she can shift it. She brought it out herself for this test. 'I want to try it without losing sight of the card,' she says. 'A firm grip is useful, but only if the part people need to read isn't hidden.' Faris asks to see its round edge; she points it out."
        "Reem explained her use of the Parcel Room's holder."
        :after #("call-faris")
        :pattern "ask ?thing about the holder")

      (Beat "guess-talk" "guess-talk" enzo.id
        "Enzo smiles at Faris. 'I nearly agreed with you from the front,' he says. 'The spot caught my eye too.' He holds his hands apart to show the two places where he looked. 'The useful bit was trying the other place before we turned the board.' Faris asks whether Enzo can see under his own hat. Enzo pats his bare head and laughs."
        "Enzo admitted he nearly made the same mistake from the front too."
        :after #("low-view")
        :pattern "ask ?thing about his guess")
    )
    :rooms [street.id room.id]
    :cast {reem.id street.id faris.id street.id enzo.id street.id}
    :props {holder.id board
            board high
            card board
            high street.id
            low street.id
            tray street.id
            left street.id
            marker faris.id}
    :local {board (Entity "feature" "arrow board" #("board")
                    "A small board for Reem's card.")
            card (Entity "feature" "arrow card" #("card")
                   "A test card with WAIT and an arrow.")
            high (Entity "feature" "high stand" #("high stand")
                   "A stand for the arrow board.")
            low (Entity "feature" "low stand" #("low stand")
                  "A low stand with a flat top.")
            tray (Entity "feature" "small tray" #("tray")
                   "A small tray beside the stands.")
            left (Entity "feature" "left patch" #("left patch" "patch")
                   "A patch of pavement to the left of the stands.")
            marker (Entity "feature" "red marker" #("marker")
                     "Faris's small red marker.")}
    :fixtures [holder.id board card high low tray left marker]
    :open-holders {board "on" high "on" low "on" tray "on" left "on"}
    :aliases {reem.id #("reem")
              faris.id #("faris")
              enzo.id #("enzo")
              holder.id #("price holder" "holder" "clip")}
    :answers {"where is the price holder" holder-place
              "where is the arrow board" board-place
              "where is the red marker" marker-place
              "what does the arrow show" arrow-view
              "what did faris mark" marker-story
              "what is the plan" plan-state
              "who can shift the holder"
                (fn [w] "The Parcel Room owns the holder. Reem can shift it; she has not lent it to you.")}
    :village v))

(setv common
  #("call faris to the card"
    "where is the red marker"
    "what did faris mark"
    "what does the arrow show"
    "mark the left side with faris"
    "where is the red marker"
    "what did faris mark"
    "compare the low view with enzo"
    "what does the arrow show"
    "clear the wrong mark with faris"
    "where is the red marker"
    "what did faris mark"
    "weigh the two ways with reem"))

(setv front-route
  #("choose the clear front with reem"
    "what is the plan"
    "where is the price holder"
    "where is the arrow board"
    "what does the arrow show"
    "shift the clip with reem"
    "where is the price holder"
    "where is the arrow board"
    "what does the arrow show"
    "what is the plan"
    "read the front with faris"
    "settle the front view with reem"))

(setv low-route
  #("choose the low stand with reem"
    "what is the plan"
    "where is the price holder"
    "where is the arrow board"
    "what does the arrow show"
    "ease arrow board onto the low stand"
    "where is the price holder"
    "where is the arrow board"
    "what does the arrow show"
    "what is the plan"
    "trace the arrow on arrow board"
    "settle the low view with reem"))

(setv walkthroughs
  {"front-end" (+ common front-route)
   "low-end" (+ common low-route)})

(setv optional-walkthroughs
  {"front-end"
    (+ common
       #("ask faris about the fleck"
         "ask reem about the steel"
         "ask enzo about the edge"
         "ask reem about the writing"
         "ask enzo about the stand"
         "ask faris about his marker"
         "ask reem about the holder"
         "ask enzo about his guess")
       front-route)
   "low-end"
    (+ common
       #("choose the low stand with reem"
         "where is the arrow board"
         "ease arrow board onto the low stand"
         "where is the arrow board"
         "trace the arrow on arrow board"
         "ask faris about the fleck"
         "ask reem about the steel"
         "ask enzo about the edge"
         "ask reem about the writing"
         "ask enzo about the stand"
         "ask faris about his marker"
         "ask reem about the holder"
         "ask enzo about his guess"
         "settle the low view with reem"))})
