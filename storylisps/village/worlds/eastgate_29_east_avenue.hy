"An unexpected place for Titch on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      titch "eastgate-titch"
      pen "titch-strip-pen"
      pad "titch-strip-pad"
      strip "titch-strip-paper"
      dish "titch-strip-dish"
      board "titch-strip-board"
      cloth "titch-strip-cloth"
      corner "titch-strip-corner")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")))
(assert (and (in titch (home.targets "pets"))
             (in titch (jem.targets "pets"))))
(assert (and (= (street.attribute "access") "open")
             (in "market-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("eastgate-29-east-avenue" "east-avenue" "jem-nash"
                     "bina-gray" "eastgate-titch" "market-walk"))

(defn dish-place [w] (at-item w dish))
(defn strip-place [w] (at-item w strip))
(defn titch-place [w] (at-item w titch))
(defn cloth-place [w] (at-item w cloth))

(defn plan-state [w]
  (cond
    (in "near-end" w.story)
    "Jem's next offer is beside the pad. Titch came to the dish on this try."
    (in "far-end" w.story)
    "The dish is on the board, and the strip marks the pad. Titch stayed away from the dish on this try."
    (in "choose-near" w.story)
    "Jem chose the pad for the dish. The choice itself did not move it."
    (in "choose-board" w.story)
    "Jem chose the board for the dish. The choice itself did not move it."
    True
    "Jem has not chosen where to set the dish for the next try."))

(defn titch-choice [w]
  (cond
    (in "near-watch" w.story)
    "Earlier, Titch chose the paper strip instead of the dish. On the next try, Titch came onto the pad beside the dish."
    (in "board-watch" w.story)
    "Earlier, Titch chose the paper strip instead of the dish. On the next try, Titch stayed away from the dish on the board."
    (in "lift-strip" w.story)
    "Titch chose the paper strip instead of the dish, then stepped off while you lifted the strip."
    True
    "Titch has chosen the paper strip instead of the dish."))

(defn jem-mistake [w]
  (if (in "lift-strip" w.story)
    "Jem thought Titch was heading for the dish. Lifting the strip showed them the crease Titch had chosen to stand on."
    "Jem thought Titch was heading for the dish, but Titch stopped on the paper strip."))

(setv story-type
 (connected-story
  "Titch Chooses the Crease"
  street.id
  "A seed dish is waiting in Titch's little pen outside 29 East Avenue. Titch has walked past it and settled on a narrow paper strip instead. Jem Nash stops with one hand in the air. ‘Oh. I thought that was a straight line to the food.’ Their neighbour Bina Gray bends to see what Titch has found."
  "Help Jem and Bina find out what Titch chose, then prepare a different next try."
  {"near-end" #("dish-by-pad" "The dish stays beside Titch on the pad; the strip marks the edge of the pen.")
   "far-end" #("dish-on-board" "The dish stays on the board; the strip marks the place Titch chose.")}
  #(
   (Beat "notice" "notice-titch" jem.id
    "Jem lets their raised hand fall. ‘I was so sure Titch was going to the dish.’ The small pen is on the paved walk, with room for people to pass. Inside it, the dish is still where Jem set it. Titch has stopped on a strip of paper over a pad. Jem wants to offer the food again, but first they want to know what they missed."
    "Jem noticed that Titch chose the strip, not the dish."
    :pattern "ask ?thing about titch")

   (Beat "bina-saw" "hear-bina" bina.id
    "Bina crouches without putting a hand into the pen. ‘I saw the turn,’ she says quietly. ‘Titch came past the dish, then stopped at the paper. I can't tell you why.’ She is a painter, and the little change in direction caught her eye. She points out one raised edge of the strip. Jem leans in, then waits for you to see it too."
    "Bina saw Titch turn toward the paper."
    :after #("notice") :pattern "hear what ?thing saw")

   (Beat "lift-strip" "lift-strip" jem.id
    "Jem waits until Titch steps off the paper and onto the floor of the pen. You lift the strip and set it on the broad board at the other side. A sharp crease runs across the paper where Titch had stood. ‘I didn't see that from here,’ Jem says. The pad underneath is plain. The dish has not moved."
    "You lifted the strip after Titch stepped off it."
    :after #("bina-saw")
    :reveal #(#(titch pen) #(strip board))
    :pattern "lift the strip with ?thing")

   (Beat "wait" "wait-with-jem" jem.id
    "For a little while nobody offers anything. Titch remains on the floor of the pen, and the paper rests on the board. Jem watches with their hands at their sides. ‘I was ready to call that a missed dish,’ they say. ‘But Titch did get somewhere.’ Bina gives a small nod. She wants the next offer to show which place Titch goes to."
    "Jem waited and noticed that Titch had reached the paper."
    :after #("lift-strip") :pattern "wait beside ?thing")

   (Beat "board" "study-board" bina.id
    "Bina shows you the broad board inside the pen. There is room on it for the strip and the dish without stacking them. The pad is on the other side. ‘If we separate the places, we may see a turn,’ she says. ‘If we bring the dish close, Titch may reach it sooner, but the places will be harder to tell apart.’"
    "Bina compared a separated dish with a dish beside the pad."
    :after #("wait") :pattern "study the board with ?thing")

   (Beat "compare" "compare-tries" jem.id
    "Jem looks from the pad to the board. ‘I'd like Titch to have the food now,’ they say. Bina answers, ‘And I'd like to see what happens when the places are apart.’ You can help Jem set the dish beside the pad, or set it on the board and leave the pad clear. Jem asks you to choose one before anybody moves the dish."
    "Jem and Bina offered two different next tries."
    :after #("board") :pattern "compare the tries with ?thing")

   (Beat "remember-turn" "remember-turn" bina.id
    "Bina traces a short turn in the air with one finger. ‘I saw Titch pass the dish before stopping on the paper. I didn't see a reason, only the turn.’ Her quiet voice makes Jem stop guessing for a moment. ‘That is more than I saw,’ they say. Bina smiles. ‘It isn't a lot, but it is ours to start from.’"
    "Bina separated the turn she saw from its unknown reason."
    :after #("bina-saw") :pattern "recall the turn with ?thing")

   (Beat "jem-wish" "hear-jem" jem.id
    "‘I brought the dish out because I wanted a little time with Titch,’ Jem says. ‘I had food ready and a place to sit nearby. I didn't expect the paper to be the interesting part.’ Their quick smile returns. ‘A grocer can be too sure that food is the answer.’ Bina laughs softly, then asks what Titch will make of the next offer."
    "Jem explained why they brought the dish outside."
    :after #("notice") :pattern "hear why ?thing brought food")

   (Beat "fold-cloth" "fold-cloth" bina.id
    "You and Bina fold the spare cloth into a small square and set it on the broad board. It had been spread across part of the pen floor. ‘There,’ she says. ‘Now I can see the edge of the pad without that cloth crossing it.’ There is still room on the board for the paper and the dish. Bina smooths one corner with a fingertip."
    "You and Bina moved the spare cloth onto the board."
    :after #("lift-strip") :reveal #(#(cloth board))
    :pattern "fold the cloth with ?thing")

   (Beat "corner-view" "view-corner" corner
    "From the Market Walk corner, East Avenue opens out beside the low curb. You can see why Jem got the first line of movement wrong: from here the pad and dish are close together. The little crease in the paper would be difficult to pick out at this distance. A few steps bring the pen back into a clearer view."
    "The corner gives a longer view of the two places."
    :after #("notice") :pattern "study the junction at ?thing")

   (Beat "paper-question" "question-paper" jem.id
    "‘Does the crease matter?’ Jem asks. They do not wait for you to make up an answer. ‘We know where Titch stopped, not what Titch was thinking.’ Bina says a mark can still be useful when it helps someone find a place again. Jem grins. ‘Then let's keep the paper in sight while we try something, rather than calling it an answer.’"
    "Jem and Bina considered what the paper can show."
    :after #("lift-strip") :pattern "question the paper with ?thing")

   (Beat "choose-near" "choose-near" jem.id
    "‘Let's bring the dish beside the pad,’ you suggest. Jem likes the chance that Titch will find the food without another long turn. Bina would rather keep the two places apart, but she agrees to watch closely. Nobody moves the dish yet. Jem points to the open part of the pad and asks you to slide the dish there when you are ready."
    "Jem chose a dish beside the pad; it has not moved yet."
    :after #("compare") :group "dish-plan"
    :pattern "choose the pad with ?thing")

   (Beat "near-move" "slide-near" jem.id
    "You slide the dish onto the pad. Its bottom makes a soft scrape, and the seeds shift to one side. Jem steadies the edge of the pen while you take your hand out. Titch watches from the pen floor. The paper remains on the board, apart from the dish. ‘Now we wait,’ Jem says, their low voice almost lost under the scrape."
    "You moved the dish from the pen floor to the pad."
    :after #("choose-near") :reveal #(#(dish pad))
    :pattern "slide the dish to the pad with ?thing")

   (Beat "near-watch" "watch-near" titch
    "Titch crosses onto the pad and reaches the dish. Jem's face opens into a quick smile as Titch begins to eat. Bina watches the short movement, then tilts her head. ‘Food and the place Titch chose are together now,’ she says. ‘That's good for this offer. I still can't tell which one drew Titch across.’ Jem accepts that and lets Titch eat."
    "Titch came onto the pad and ate from the nearby dish."
    :after #("near-move") :reveal #(#(titch pad))
    :pattern "watch the close offer with ?thing")

   (Beat "near-mark" "mark-near" bina.id
    "Bina asks you to move the strip from the board to the edge of the pen, away from the dish. You set it down where both of you can see the crease. ‘For another day, we can find the place again before we change anything,’ she says. Jem looks at the mark, then at Titch. The dish remains on the pad."
    "You moved the strip to the pen edge as a visible mark."
    :after #("near-watch") :reveal #(#(strip pen))
    :pattern "mark the pen edge with ?thing")

   (Beat "near-end" "finish-near" jem.id
    "Jem sits beside the pen while Titch stays on the pad at the dish. ‘That was the result I wanted,’ they say, ‘though Bina's question is still a good one.’ Bina points to the paper at the edge. ‘Next time we can start by finding that place.’ Jem leaves the dish where it is and offers you the last bit of space beside them."
    "The close dish remains on the pad with Titch."
    :after #("near-mark") :pattern "finish the close offer with ?thing")

   (Beat "choose-board" "choose-board" jem.id
    "‘Let's set the dish on the board and keep the places apart,’ you suggest. Jem looks at the food, then at Titch. ‘Titch might not go to it,’ they say. Bina agrees; that is just what would make the turn easier to see. Jem decides to try it. The dish is still on the pen floor while you make the choice."
    "Jem chose the board; the dish has not moved yet."
    :after #("compare") :group "dish-plan"
    :pattern "choose the board with ?thing")

   (Beat "board-move" "slide-board" jem.id
    "You slide the dish onto the broad board, leaving a little space between it and the paper. The seeds make a dry sound against the dish. Jem holds the pen steady until your hand is out. The pad lies clear on the other side. ‘I hope Titch comes over,’ they say. Bina keeps her eyes on the space between the two places."
    "You moved the dish from the pen floor to the board."
    :after #("choose-board") :reveal #(#(dish board))
    :pattern "slide the dish to the board with ?thing")

   (Beat "board-watch" "watch-board" titch
    "Titch does not cross to the dish. Instead, Titch turns toward the empty pad and stays on the pen floor. Jem's smile disappears. ‘No food yet.’ Bina points out the clear space between Titch and the board. ‘But we can see the turn now. The dish didn't bring Titch straight across.’ Jem looks again and gives a slow nod."
    "Titch turned toward the pad and stayed away from the board dish."
    :after #("board-move") :pattern "watch the separate offer with ?thing")

   (Beat "board-mark" "mark-pad" bina.id
    "You lift the paper strip from the board and set it back on the pad, with its crease showing. Bina watches where you place it. ‘Now we can find the first place without guessing from the dish,’ she says. Jem would still like Titch to eat, but they leave the dish on the board for this observation. Titch remains on the pen floor."
    "You moved the strip from the board to the pad."
    :after #("board-watch") :reveal #(#(strip pad))
    :pattern "mark the pad with ?thing")

   (Beat "far-end" "finish-board" jem.id
    "Jem looks at the untouched dish, then at the strip on the pad. ‘Not the result I wanted,’ they say. ‘But I can see the two places now.’ Bina smiles. For a later offer they can begin with that difference instead of assuming Titch was going to the food. Jem stays beside the pen; the dish remains on the board."
    "The separate dish remains on the board, with the first place marked."
    :after #("board-mark") :pattern "finish the separate offer with ?thing")
  )
  :rooms [street.id "market-walk" home.id]
  :closed [home.id]
  :cast {jem.id street.id bina.id street.id titch strip}
  :props {pen street.id pad pen strip pad dish pen board pen cloth pen
          corner "market-walk"}
  :local {
    pen (Entity "feature" "the little pen" #("pen")
      "A little pen with space for Titch, a pad and a broad board.")
    pad (Entity "feature" "the floor pad" #("pad")
      "A plain pad at one side of the pen.")
    strip (Entity "feature" "the paper strip" #("strip" "paper")
      "A narrow strip of paper with a sharp crease across it.")
    dish (Entity "feature" "the seed dish" #("dish")
      "A small dish with seeds in it.")
    board (Entity "feature" "the broad board" #("board")
      "A broad board at one side of the pen, with room for several small things.")
    cloth (Entity "feature" "the spare cloth" #("cloth")
      "A soft cloth that can be folded into a small square.")
    corner (Entity "feature" "the corner view" #("corner" "junction")
      "A view from the junction of Market Walk and East Avenue.")}
  :fixtures [titch pen pad strip dish board cloth corner]
  :open-holders {pen "in" pad "on" strip "on" board "on"}
  :aliases {jem.id #("jem") bina.id #("bina") titch #("titch")}
  :details {street.id "East Avenue rises gently past the stone front of 29 East Avenue. The paved walk has room beside the little pen."
            "market-walk" "Market Walk meets East Avenue at a corner with a view along the paved walk."
            home.id "The stone home has a wood door and a low front step."
            jem.id "Jem Nash has a low voice and a quick smile."
            bina.id "Bina Gray has gray curls and a quiet voice."}
  :answers {"where is the dish" dish-place
            "where is the strip" strip-place
            "where is titch" titch-place
            "where is the cloth" cloth-place
            "what is the plan" plan-state
            "what did titch choose" titch-choice
            "what did jem mistake" jem-mistake}
  :village v))

(setv common
  #("ask jem about titch"
    "hear what bina saw"
    "where is the strip"
    "where is titch"
    "lift the strip with jem"
    "where is the strip"
    "where is titch"
    "wait beside jem"
    "study the board with bina"
    "compare the tries with jem"
    "where is the dish"
    "what is the plan"))

(setv near-route
  #("choose the pad with jem"
    "what is the plan"
    "where is the dish"
    "slide the dish to the pad with jem"
    "where is the dish"
    "where is titch"
    "watch the close offer with titch"
    "where is titch"
    "where is the strip"
    "mark the pen edge with bina"
    "where is the strip"
    "finish the close offer with jem"))

(setv board-route
  #("choose the board with jem"
    "what is the plan"
    "where is the dish"
    "slide the dish to the board with jem"
    "where is the dish"
    "where is titch"
    "watch the separate offer with titch"
    "where is titch"
    "where is the strip"
    "mark the pad with bina"
    "where is the strip"
    "finish the separate offer with jem"))

(setv walkthroughs
  {"near-end" (+ common near-route)
   "far-end" (+ common board-route)})

(setv optional-walkthroughs
  {"near-end"
   (+ common
      #("recall the turn with bina"
        "hear why jem brought food"
        "where is the cloth"
        "fold the cloth with bina"
        "where is the cloth"
        "question the paper with jem"
        "go to market walk"
        "study the junction at corner view"
        "go to east avenue")
      near-route)})
