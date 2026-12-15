"A paper boat takes a different course at Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      meg (v.fact "meg-gray")
      nia (v.fact "nia-gray")
      bina (v.fact "bina-gray")
      home (v.fact "eastgate-27-gravel-cross")
      cross (v.fact "gravel-cross")
      avenue (v.fact "east-avenue"))

(assert (= (get meg.fields "role") "florist"))
(assert (in nia.id (meg.targets "child")))
(assert (in bina.id (nia.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (in avenue.id (cross.targets "joins")))

(setv entry-room cross.id
      anchor-facts #("meg-gray" "nia-gray" "bina-gray"
                     "eastgate-27-gravel-cross" "gravel-cross" "east-avenue")
      boat "paper-crossing-boat"
      tray "paper-crossing-tray"
      patch "paper-crossing-patch"
      sheet "paper-crossing-sheet"
      blue "paper-crossing-blue-card"
      red "paper-crossing-red-card"
      first "paper-crossing-first-place"
      second "paper-crossing-second-place")

(defn boat-place [w] (at-item w boat))
(defn sheet-place [w] (at-item w sheet))

(defn card-order [w]
  (cond
    (in "order-stops" w.story)
      "The blue card is on the first place and the red card is on the second place."
    True
      "The blue and red cards are together on the tray; no order has been set."))

(defn crossing-choice [w]
  (cond
    (in "choose-fold" w.story)
      "You chose the folded crossing. Nia wants the boat to travel on the sheet."
    (in "choose-stops" w.story)
      "You chose the ordered stops. Nia wants the boat to reach the tray."
    True
      "No course has been chosen yet."))

(defn fall-memory [w]
  (if (in "test-crossing" w.story)
    "Nia pushed the boat too hard; it slid off the tray onto the patch."
    "Nia has not tested the boat on the tray yet."))

(setv story-type
  (connected-story
    "The Boat with Two Destinations"
    cross.id
    "A paper boat wobbles on a tray at Gravel Cross. ‘It has to reach East Avenue before the flowers go to sleep,’ Nia says. Meg steadies the tray while Bina watches the boat's pointed bow. Nia offers you the important part: when the boat meets trouble, you may choose its way onward."
    "Help Nia send her paper boat onward by folding a crossing or ordering its stops."
    {"fold-end" #("boat-on-crossing"
                  "The boat rests on the folded sheet, with its bow toward the imagined East Avenue.")
     "stops-end" #("boat-at-stops"
                   "The boat rests on the tray, beside a route set out in two colors.")}
    #(
      (Beat "hear-journey" "hear-journey" nia.id
        "‘I'm the captain,’ Nia says, tapping the tray. ‘You're the person who chooses where we go when the water gets difficult.’ The blue and red cards are stops, and the folded paper boat carries flowers that are only in her story. Meg smiles. ‘Then I'd like them to arrive before they close.’"
        "Nia gave the visitor a choice in her journey."
        :pattern "hear the journey from ?thing")

      (Beat "test-crossing" "test-crossing" nia.id
        "Nia gives the boat a quick push. Its bow lifts, its paper bottom slips over the tray's edge, and it lands on the clear patch beside the path. ‘Oh! I thought the tray was longer,’ she says. Meg catches the tray before the cards follow. The boat is still on the patch."
        "Nia's test sent the boat from the tray to the patch."
        :after #("hear-journey")
        :reveal #(#(boat patch))
        :pattern "test the crossing with ?thing")

      (Beat "study-fall" "study-fall" bina.id
        "Bina crouches beside the patch without touching the boat. ‘The edge stopped being water rather suddenly,’ she says. Nia laughs, then sees that the little paper bow is bent. Bina points to the sheet and the two cards still on the tray. ‘We can make a crossing, or make a new route.’"
        "Bina noticed the bent bow and two ways onward."
        :after #("test-crossing")
        :pattern "study the fall with ?thing")

      (Beat "measure-space" "measure-space" meg.id
        "Meg holds her hands apart above the patch. ‘This much room is enough for our sheet,’ she says softly. As a florist she often measures stems, but today her hands are the measure. Nia puts her own small hands beside Meg's and finds the space is wider than her boat."
        "Meg measured room for the sheet with her hands."
        :after #("study-fall")
        :pattern "ask ?thing for a measure")

      (Beat "plan-journey" "plan-journey" nia.id
        "Nia considers the bent bow. ‘We can fold the sheet into a crossing and send the boat over it. Or we can put the stops in order and sail back to the tray, which can be our new landing.’ She looks at you. ‘You choose. I won't move the boat until we make the way.’"
        "Nia offered a fold or an ordered route."
        :after #("measure-space")
        :pattern "plan the journey with ?thing")

      (Beat "choose-fold" "choose-fold" nia.id
        "‘A crossing!’ Nia says when you choose the fold. She holds her hands like two sides of a hollow and asks Meg how to make the paper stand between them. Bina offers to welcome the boat at the far side. The boat remains on the patch while everyone looks at the sheet."
        "The visitor chose the folded crossing."
        :after #("plan-journey") :group "course"
        :pattern "choose the fold with ?thing")

      (Beat "fold-sheet" "fold-sheet" meg.id
        "You and Meg lift the sheet from the tray. She shows you where to press two long folds, and you set the folded sheet on the patch beside the boat. Its raised sides make a little channel. Nia peers along it. ‘The water can go this way without a drop going into the sky.’"
        "The sheet moved from the tray to the patch as a folded channel."
        :after #("choose-fold")
        :reveal #(#(sheet patch))
        :pattern "fold the sheet with ?thing")

      (Beat "send-boat" "send-boat" nia.id
        "Nia asks you to hold one end of the folded sheet. She eases the bent bow straight, then places the boat on the channel and gives it a much smaller push. It comes to rest on the sheet. ‘I can see the far bank,’ she says. Bina waits there with her hands open."
        "Nia moved the boat from the patch onto the folded sheet."
        :after #("fold-sheet")
        :reveal #(#(boat sheet))
        :pattern "send the boat across with ?thing")

      (Beat "fold-end" "welcome-boat" bina.id
        "Bina bends close to the far end without picking up the boat. ‘Welcome to East Avenue. Are those flowers for me?’ Nia says they are for everyone who has waited on the bank. Meg gives a soft shout of approval. The boat stays on the folded channel; the two stop cards remain together on the tray."
        "Bina welcomed the boat on its folded crossing."
        :after #("send-boat")
        :pattern "welcome the boat with ?thing")

      (Beat "choose-stops" "choose-stops" nia.id
        "‘A new landing!’ Nia says when you choose the stops. She points to two places beside the tray. ‘The blue stop comes first, because it has water. The red one comes next, because that's where the flowers go.’ The boat remains on the patch; the cards have not been moved yet."
        "The visitor chose to order the stops."
        :after #("plan-journey") :group "course"
        :pattern "choose the stops with ?thing")

      (Beat "order-stops" "order-stops" bina.id
        "You and Bina sort the cards. At Nia's direction, you set blue on the first place and red on the second. Bina checks the order aloud: ‘Water first, flowers next.’ Nia points from one color to the other, pleased that the route can be read before the boat starts. The tray is ready as a landing."
        "The blue and red cards moved into their two ordered places."
        :after #("choose-stops")
        :reveal #(#(blue first) #(red second))
        :pattern "order the stops with ?thing")

      (Beat "sail-tray" "sail-tray" nia.id
        "Nia follows your finger from the blue card to the red. Then she picks up the boat from the patch and sets it on the tray. ‘We've stopped for water and come to the flower landing,’ she says. She presses the bent bow gently, and the boat stands with its point up again."
        "Nia moved the boat from the patch to the tray."
        :after #("order-stops")
        :reveal #(#(boat tray))
        :pattern "sail the boat to the tray with ?thing")

      (Beat "stops-end" "read-route" meg.id
        "Meg reads the colors in order, blue and then red, while Nia stands by the tray. ‘A very good delivery,’ she says. ‘I didn't even have to cut the stems.’ Nia says the flowers are imaginary, so they can be any size. The boat remains on the tray and the two cards stay in their places."
        "Meg read the ordered route to the boat's landing."
        :after #("sail-tray")
        :pattern "read the route with ?thing")

      (Beat "stem-talk" "stem-talk" meg.id
        "Meg holds up a finger as if it were a flower stem. ‘When I measure a real one, I look at the space it has to fit,’ she says. ‘A little longer or shorter can change how it sits.’ Nia holds up two fingers. ‘Mine can grow again if I don't like them.’"
        "Meg described measuring real stems."
        :after #("hear-journey")
        :pattern "ask ?thing about stems")

      (Beat "paint-talk" "paint-talk" bina.id
        "Bina points to the blue and red on Nia's cards. ‘I like a color that can be seen from the other side of the path,’ she says. As a painter, she notices how colors sit next to one another. Nia says blue sounds like water even when nobody is looking at it."
        "Bina spoke about the colors on the cards."
        :after #("hear-journey")
        :pattern "ask ?thing about colors")

      (Beat "cargo-talk" "cargo-talk" nia.id
        "‘The boat carries flowers that smell like warm bread,’ Nia says. ‘There's one for Meg, one for Bina, and one for you, but you have to imagine your own color.’ She closes her eyes for a moment. ‘Mine is blue on one side and red on the other. It changes when it turns.’"
        "Nia described the boat's imaginary flowers."
        :after #("hear-journey")
        :pattern "ask ?thing about the flowers")

      (Beat "road-talk" "road-talk" nia.id
        "Nia points along Gravel Cross toward East Avenue. ‘Those roads really join,’ she says, ‘but in my story the water joins them too.’ Meg follows her finger and smiles. ‘That's a shorter boat journey than I expected.’ Nia says a short journey can still have a very surprising ending."
        "Nia placed her imaginary water between two adjoining roads."
        :after #("plan-journey")
        :pattern "ask ?thing about the roads")
    )
    :rooms [cross.id avenue.id]
    :cast {meg.id cross.id nia.id cross.id bina.id cross.id}
    :props {boat tray tray cross.id patch cross.id sheet tray
            blue tray red tray first cross.id second cross.id}
    :local
      {boat (Entity "feature" "the paper boat" #("boat")
                    "A small paper boat with a pointed bow.")
       tray (Entity "feature" "the play tray" #("tray")
                    "A shallow tray used for Nia's journey.")
       patch (Entity "feature" "the clear patch" #("patch")
                     "A clear patch beside the path.")
       sheet (Entity "feature" "the folding sheet" #("sheet")
                     "A sheet of paper for the journey.")
       blue (Entity "feature" "the blue stop card" #("blue card")
                    "A blue card for the water stop.")
       red (Entity "feature" "the red stop card" #("red card")
                   "A red card for the flower stop.")
       first (Entity "feature" "the first place" #("first place")
                     "The first place for a stop card.")
       second (Entity "feature" "the second place" #("second place")
                      "The second place for a stop card.")}
    :fixtures [boat tray patch sheet blue red first second]
    :open-holders {tray "on" patch "on" sheet "on" first "on" second "on"}
    :aliases {meg.id #("meg") nia.id #("nia") bina.id #("bina")}
    :answers {"where is the boat" boat-place
              "where is the sheet" sheet-place
              "what order are the cards in" card-order
              "which course was chosen" crossing-choice
              "what happened in the test" fall-memory}
    :village v))

(setv common
  #("hear the journey from nia"
    "where is the boat?"
    "test the crossing with nia"
    "where is the boat?"
    "study the fall with bina"
    "ask meg for a measure"
    "plan the journey with nia"))

(setv fold-route
  #("choose the fold with nia"
    "where is the boat?"
    "fold the sheet with meg"
    "where is the boat?"
    "send the boat across with nia"
    "where is the boat?"
    "welcome the boat with bina"))

(setv stops-route
  #("choose the stops with nia"
    "where is the boat?"
    "order the stops with bina"
    "where is the boat?"
    "sail the boat to the tray with nia"
    "where is the boat?"
    "read the route with meg"))

(setv extra
  #("ask meg about stems"
    "ask bina about colors"
    "ask nia about the flowers"
    "ask nia about the roads"))

(setv walkthroughs
  {"fold-end" (+ common fold-route)
   "stops-end" (+ common stops-route)})

(setv optional-walkthroughs
  {"fold-end" (+ common extra fold-route)
   "stops-end" (+ common extra stops-route)})
