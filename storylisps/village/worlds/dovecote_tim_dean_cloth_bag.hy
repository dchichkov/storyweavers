"Tim's Red Bag and the Falling Card."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "tim-dean-cloth-bag")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      anna (v.fact "anna-yu")
      home (v.fact "dovecote-27-stone-arch")
      road (v.fact "stone-arch")
      table "tim-card-street-table"
      card "tim-card-paper-card"
      strip "tim-card-paper-strip")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "hue") "red")
             (= (bag.attribute "store") "hook")))
(assert (and (= (bag.one "owner") tim.id)
             (= (bag.one "kept-at") home.id)
             (bag.allowed? "shift" tim.id)
             (bag.allowed? "lend" tim.id)))
(assert (and (= (get tim.fields "pronouns") "he")
             (= (get billy.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in tim.id (billy.targets "child"))))
(assert (and (= (road.attribute "access") "open")
             (in "pear-tree-row" (road.targets "joins"))
             (= (get anna.fields "role") "weaver")))

(setv entry-room road.id
      anchor-facts #("tim-dean-cloth-bag" "tim-dean" "billy-dean"
                     "anna-yu" "dovecote-27-stone-arch" "stone-arch"))

(defn bag-place [w] (at-item w bag.id))
(defn card-place [w] (at-item w card))
(defn strip-place [w] (at-item w strip))

(defn test-state [w]
  (cond
    (in "brace-end" w.story)
      "The strip held the mouth open for the card. Tim has lent you the bag, with the card and strip still on it."
    (in "turn-end" w.story)
      "The card stayed on the turned bag. Tim gave the bag to Anna, and she left the card on the table."
    (in "brace-check" w.story)
      "The card stayed across the braced mouth when Billy blew gently."
    (in "turn-check" w.story)
      "The card stayed on the turned bag when Billy blew gently."
    (in "brace-card" w.story)
      "The card is across the braced mouth; Billy has not blown on it yet."
    (in "turn-card" w.story)
      "The card is on the turned bag; Billy has not blown on it yet."
    (in "brace-strip" w.story)
      "The strip is across the mouth, but the card has not been set on it."
    (in "turn-bag" w.story)
      "The bag has been turned over, but the card has not been set on it."
    (in "choose-brace" w.story)
      "You chose the strip test. The strip has not been placed yet."
    (in "choose-turn" w.story)
      "You chose the turned bag test. The bag has not been turned yet."
    (in "fall" w.story)
      "The card fell when the open mouth folded in. The next test has not been chosen."
    True "The card has not yet been set across the open bag."))

(defn prediction-state [w]
  (cond
    (in "fall" w.story)
      "Billy predicted that the card would stay across the mouth. It fell when the cloth folded in."
    (in "predict" w.story)
      "Billy predicted that the card would stay across the open mouth. It has not been tested yet."
    True "Billy has not yet said what he thinks the card will do."))

(defn bag-shape [w]
  (cond
    (in "turn-bag" w.story)
      "Tim turned the bag over; its closed base faces up."
    (in "brace-strip" w.story)
      "The paper strip supports the open mouth of the bag."
    (in "fall" w.story)
      "The mouth folded in during the first test. No strip has been placed across it."
    True "The cloth bag has fallen flat on the table."))

(setv story-type
  (connected-story
    "Tim's Red Bag and the Falling Card"
    road.id
    "A red bag gives a soft thump on a little table on Stone Arch. Tim has tried to stand it open, but its cloth sides have folded flat. Billy says a card ought to sit across the mouth anyway. Anna, passing on the paved walk, stops with a quick smile. Tim holds a card and looks from the bag to you. ‘Would it?’ he asks."
    "Help Tim test Billy's prediction, then choose another way to set the card on the bag."
    {"brace-end" #("bag-lent-to-visitor"
                    "You have Tim's bag on loan, with the paper card and strip still resting on it.")
     "turn-end" #("bag-given-to-anna"
                   "Anna has Tim's bag for her trip; the card rests on the table.")}
    #(
      (Beat "notice" "notice-collapse" tim.id
        "Tim presses one finger into the red cloth and watches the side fold again. ‘I thought it would stand up while I got my card,’ he says quietly. ‘It doesn't even have anything in it.’ He lifts the mouth for you to see the empty inside, then lets it fall. Billy leans close, ready with an idea before Tim can try again."
        "Tim showed that his empty cloth bag falls flat."
        :pattern "notice the collapse with ?thing")

      (Beat "predict" "predict-card" billy.id
        "Billy holds his hands apart above the bag. ‘The card is light. Open the mouth and lay it across. I think it'll stay there.’ Tim looks at the soft edge rather than the card. Anna says, ‘Let's see before we say yes.’ Billy grins and moves his hands away, leaving Tim and you room at the little table."
        "Billy predicted that the card would stay across the open mouth."
        :after #("notice") :pattern "forecast the card with ?thing")

      (Beat "fall" "test-first-card" tim.id
        "Tim opens the bag and you lay his card across its mouth. For a moment the card bridges the gap. Then the cloth folds inward, and the card slips down onto the table with a dry tick. Billy blinks. ‘I was watching the card, not the sides.’ Tim gives a quick smile and taps the empty space where the card had been."
        "The open mouth folded in and the card fell onto the table."
        :after #("predict") :reveal #(#(card table))
        :pattern "lay the first card with ?thing")

      (Beat "trace" "trace-falling-card" anna.id
        "Anna bends until her eyes are level with the table. ‘The card didn't have far to fall. The edge moved out from under it.’ She opens the mouth with two fingers and lets the cloth go again. ‘I'm a weaver, and I like cloth that can fold. Here, though, Tim wants the edge to hold a shape.’ She leaves the card where it landed."
        "Anna noticed that the soft edge moved under the card."
        :after #("fall") :pattern "trace the fall with ?thing")

      (Beat "compare" "compare-card-tests" billy.id
        "Billy points to the mouth, then to the closed base. ‘We could give the mouth a little paper support and try the card again. Or turn the bag over and try the card on the base.’ He keeps his hands off both. Tim likes the first idea because the bag could stay open; Anna is curious about the second. Billy asks you to pick one."
        "Billy proposed a supported mouth or a turned bag."
        :after #("trace") :pattern "compare the tests with ?thing")

      (Beat "permission" "discuss-bag-loan" tim.id
        "Tim rubs the gray trim between his fingers. ‘It's my shopping bag. I brought it out from its hook, and I'd like it back after a loan.’ He says you may help with either test. If you support the mouth, he'll lend it to you to carry for a while. If you turn it, he wants to lend it to Anna for her trip."
        "Tim offered a different temporary loan for each test."
        :after #("compare") :pattern "discuss the loan with ?thing")

      (Beat "ready" "ready-paper-support" anna.id
        "Anna folds a narrow paper strip and brings it to the table. It is long enough to rest across the mouth, with a little at either end. ‘No glue,’ she says. ‘We can lift it away again.’ She sets the strip beside the fallen card. Tim keeps the bag on the table and waits for your choice; nothing is fitted to it yet."
        "Anna placed a removable paper strip beside the card."
        :after #("permission") :reveal #(#(strip table))
        :pattern "ready the strip with ?thing")

      (Beat "choose-brace" "choose-open-test" tim.id
        "‘Let's keep the mouth open,’ Tim says when you point to the strip. ‘I want to see if the card can bridge it when the edge has help.’ Anna nods, though she would still like to try the other way another day. The strip and card remain beside the flat bag. Tim asks you to set the strip in place yourself."
        "The supported mouth test was chosen; nothing was moved."
        :after #("ready") :group "tim-card-test-choice"
        :pattern "choose the open mouth with ?thing")

      (Beat "brace-strip" "fit-paper-support" anna.id
        "You open the bag while Anna holds one side, then set the folded strip across the mouth. Its ends rest on the cloth edge and keep the two sides apart. When Anna takes her fingers away, the strip stays in place. ‘Now the edge has some help,’ she says. The card is still on the table, beside Tim's hand."
        "The paper strip was placed across the open mouth."
        :after #("choose-brace") :reveal #(#(strip bag.id))
        :pattern "fit the strip with ?thing")

      (Beat "brace-card" "balance-open-card" tim.id
        "You lift the card from the table and lay it across the supported mouth. This time the strip takes its weight and the card stays up. Tim brings his face close, then laughs so suddenly that Billy laughs too. ‘It wasn't too heavy for paper,’ Tim says. ‘It was too heavy for that edge when it had nothing to hold it open.’"
        "The card remained on the supported mouth."
        :after #("brace-strip") :reveal #(#(card bag.id))
        :pattern "balance the open card with ?thing")

      (Beat "brace-check" "breathe-on-open-card" billy.id
        "Billy gives the card one gentle breath. Its near edge lifts and settles, but it doesn't fall. ‘I was right about the light card and wrong about the mouth,’ he says. Anna points out that a harder breath might move it; Billy doesn't try one. Tim wants to keep this small result just as it is for a moment."
        "A gentle breath lifted the card's edge without moving it out of place."
        :after #("brace-card") :pattern "breathe on the open card with ?thing")

      (Beat "brace-end" "accept-supported-bag" tim.id
        "Tim slips his hands under the bag and offers it to you. You accept it carefully, with the strip and card still resting across the mouth. ‘You can carry it for a while,’ he says. ‘Then please bring it back to me.’ Anna watches the card settle after the handover. Billy holds the table steady until your hands are clear."
        "Tim lent the supported bag to the visitor."
        :after #("brace-check") :reveal #(#(bag.id "pack"))
        :pattern "accept the supported bag from ?thing")

      (Beat "choose-turn" "choose-turned-test" tim.id
        "You point to the closed base instead. Tim considers the bag, then nods. ‘All right. Let's see what the card does on that side.’ Anna smiles at Billy, who makes a little bow toward the table. The bag is still flat where it was, and the card and strip are beside it. Tim waits for you to turn it."
        "The turned bag test was chosen; nothing was moved."
        :after #("ready") :group "tim-card-test-choice"
        :pattern "choose the turned bag with ?thing")

      (Beat "turn-bag" "turn-empty-bag" tim.id
        "You lift the empty bag and turn it over on the table. Its closed base now faces up; the mouth and its soft edge are underneath. Tim smooths one corner of the cloth with his palm, then moves his hand away. ‘That's a very different top,’ he says. The card and the unused strip remain side by side on the table."
        "The bag was turned over with its closed base facing up."
        :after #("choose-turn") :reveal #(#(bag.id table))
        :pattern "turn the empty bag with ?thing")

      (Beat "turn-card" "balance-turned-card" anna.id
        "You lift the card and lay it flat on the turned bag. The cloth gives a little beneath it, but there is no open gap for the card to bridge, and it stays where you put it. Anna taps the table, not the bag. ‘That is the part I wanted to see,’ she says. Tim reaches for the card, then stops to let Billy look."
        "The card remained on the closed base of the turned bag."
        :after #("turn-bag") :reveal #(#(card bag.id))
        :pattern "balance the turned card with ?thing")

      (Beat "turn-check" "breathe-on-turned-card" billy.id
        "Billy gives the card one gentle breath. Its near edge lifts and settles on the cloth. ‘There it is,’ he says. ‘Same card, different side of the bag.’ Tim points to the mouth underneath. ‘And no gap this time.’ Anna agrees, but says a harder breath might still move the card. Billy keeps the rest of his breath to himself."
        "A gentle breath lifted the card's edge without moving it out of place."
        :after #("turn-card") :pattern "breathe on the turned card with ?thing")

      (Beat "turn-end" "lend-turned-bag" tim.id
        "Anna lifts the card off the bag and sets it on the table. Tim picks up his bag and hands it to her. ‘You can use it for your trip, if you bring it back,’ he says. She accepts, smoothing the red cloth over her arm. The unused strip lies beside the card. Billy steps back and gives Anna room to turn."
        "Tim lent his bag to Anna; the card was left on the table."
        :after #("turn-check") :reveal #(#(card table) #(bag.id anna.id))
        :pattern "lend the turned bag with ?thing")

      (Beat "bag-story" "hear-bag-story" tim.id
        "‘It's my shop bag,’ Tim says. ‘At home it has a hook. I like the way the handle sits in my hand, and the red is easy to find.’ He rubs his fingers together as though feeling the cloth again. ‘I didn't bring it out to see a card fall, though. I was going to take it along for the trip.’"
        "Tim described his shopping bag and its hook at home."
        :after #("notice") :pattern "hear the bag story from ?thing")

      (Beat "cloth-talk" "hear-cloth-talk" anna.id
        "Anna holds out the edge of her sleeve. It bends over her finger and hangs down again when she lets it go. ‘Cloth can be useful because it folds,’ she says. ‘A bag doesn't need to be stiff all the time.’ Tim smiles at the sleeve. He says he likes being able to fold his bag when he isn't using it."
        "Anna showed how cloth can fold without a stiff edge."
        :after #("trace") :pattern "hear the cloth talk from ?thing")

      (Beat "prediction-talk" "hear-billy-prediction" billy.id
        "Billy raises one finger. ‘My thought was that a light card would stay up. I didn't give enough thought to what was holding it.’ He puts the finger down again and looks at Tim. ‘You can tell me when I'm looking at the wrong part.’ Tim answers, ‘I might be looking at the wrong part too.’ Anna says that is why she likes a test."
        "Billy explained the thought behind his prediction."
        :after #("fall") :pattern "hear the prediction from ?thing")

      (Beat "fall-memory" "recall-card-fall" tim.id
        "Tim makes a small bridge with two fingers and lets them fold together. ‘The card was there for a moment,’ he says. ‘Then the mouth went in and the card went down.’ Billy tries the same motion, but makes his fingers fall apart instead. Tim laughs and shows him again, slowly enough for Anna to see the difference."
        "Tim described what he saw during the first fall."
        :after #("fall") :pattern "recall the fall with ?thing")

      (Beat "test-talk" "hear-test-difference" anna.id
        "Anna draws two shapes in the air: an open oval, then a flat line. ‘With the strip, the card has a bridge across the mouth. Turn the bag over and the card has cloth underneath instead.’ She lowers her hand. ‘They aren't quite the same test. That's what makes both interesting.’ Billy asks her to draw the oval once more."
        "Anna distinguished the two ways to support the card."
        :after #("compare") :pattern "hear the test difference from ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tim.id road.id billy.id road.id anna.id road.id}
    :props {bag.id table table road.id card tim.id strip None}
    :local {table (Entity "feature" "the little street table" #("table" "street table")
                    "A little table on the paved walk, with room for the bag and paper.")
            card (Entity "feature" "the paper card" #("card")
                   "A light paper card, wide enough to bridge the mouth of the bag.")
            strip (Entity "feature" "the folded paper strip" #("strip" "paper strip")
                    "A narrow folded strip of paper, long enough to reach across the bag's mouth.")}
    :details {road.id "The paved walk on Stone Arch has room for a little table beside the way."
              bag.id "Tim's red cloth bag is a middle size, with gray trim and a soft, plain surface."
              tim.id "Tim has a quiet voice and a quick smile."
              billy.id "Billy speaks in a low voice and watches Tim's card closely."
              anna.id "Anna has a warm voice and stops to watch the cloth."}
    :aliases {tim.id #("tim") billy.id #("billy") anna.id #("anna")
              bag.id #("bag" "red bag" "cloth bag")}
    :fixtures [bag.id table card strip]
    :open-holders {table "on" bag.id "on"}
    :answers {"where is tims bag" bag-place
              "where is the card" card-place
              "where is the strip" strip-place
              "what happened in the test" test-state
              "what did billy predict" prediction-state
              "what shape is the bag" bag-shape}
    :village v))

(setv common
  #("notice the collapse with tim"
    "forecast the card with billy"
    "what did billy predict"
    "lay the first card with tim"
    "what happened in the test"
    "trace the fall with anna"
    "compare the tests with billy"
    "discuss the loan with tim"
    "ready the strip with anna"))

(setv walkthroughs
  {"brace-end"
     (+ common #("choose the open mouth with tim"
                 "what happened in the test"
                 "fit the strip with anna"
                 "where is the strip"
                 "balance the open card with tim"
                 "breathe on the open card with billy"
                 "accept the supported bag from tim"))
   "turn-end"
     (+ common #("choose the turned bag with tim"
                 "what happened in the test"
                 "turn the empty bag with tim"
                 "what shape is the bag"
                 "balance the turned card with anna"
                 "breathe on the turned card with billy"
                 "lend the turned bag with tim"))})

(setv optional-walkthroughs
  {"brace-end"
     (+ common #("hear the bag story from tim"
                 "hear the cloth talk from anna"
                 "hear the prediction from billy"
                 "recall the fall with tim"
                 "hear the test difference from anna"
                 "choose the open mouth with tim"
                 "fit the strip with anna"
                 "balance the open card with tim"
                 "where is the card"
                 "breathe on the open card with billy"
                 "accept the supported bag from tim"))
   "turn-end"
     (+ common #("choose the turned bag with tim"
                 "turn the empty bag with tim"
                 "balance the turned card with anna"
                 "breathe on the turned card with billy"
                 "hear the bag story from tim"
                 "hear the cloth talk from anna"
                 "hear the prediction from billy"
                 "recall the fall with tim"
                 "hear the test difference from anna"
                 "where is tims bag"
                 "lend the turned bag with tim"))})
