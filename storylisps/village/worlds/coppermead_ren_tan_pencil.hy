"Two Blue Lines on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ren-tan-pencil")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      home (v.fact "coppermead-29-copper-way")
      road (v.fact "copper-way")
      shed (v.fact "bell-play-shed")
      board "blue-line-board"
      stripe "blue-line-stripe"
      pad "blue-line-pad"
      sample-a "blue-line-first-sample"
      sample-b "blue-line-second-sample"
      mark-a "blue-line-first-mark"
      mark-b "blue-line-second-mark"
      flap-a "blue-line-first-fold"
      flap-b "blue-line-second-fold"
      card "blue-line-card"
      near-mark "blue-line-near-mark"
      far-mark "blue-line-far-mark"
      card-fold "blue-line-card-fold")

(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "hue") "blue")))
(assert (and (= (pencil.one "owner") ren.id)
             (pencil.allowed? "lend" ren.id)
             (pencil.allowed? "shift" ren.id)))
(assert (and (= (get ren.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")
             (in mika.id (ren.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get shed.fields "access") "staff")
             (in shed.id (road.targets "buildings"))
             (in ren.id (shed.targets "stewards"))))

(setv entry-room road.id
      anchor-facts #("ren-tan-pencil" "ren-tan" "mika-north"
                     "coppermead-29-copper-way" "copper-way" "bell-play-shed"))

(defn pencil-place [w]
  (if (in "fetch-pencil" w.story)
    (at-item w pencil.id)
    "Ren's pencil is on his desk at 29 Copper Way."))

(defn card-place [w]
  (at-item w card))

(defn instruction-state [w]
  (cond
    (in "find-reason" w.story)
      "Mika's words allowed a mark beside the line on the card, or a card beside the line on the board. The fold test showed why the difference matters."
    (in "far-test" w.story)
      "The samples show both readings: a mark beside the card's line, and a card beside the board's line with a mark farther from its fold."
    (in "near-test" w.story)
      "One sample has a mark beside its own blue line. The other reading has not yet been tested."
    True
      "Mika said, 'Mark the card by the blue line.' There is a blue line on the card and another on the board."))

(defn fold-state [w]
  (cond
    (in "fold-tests" w.story)
      "Both samples were folded. The first fold covers its mark; the second mark remains visible on the outside."
    (in "far-test" w.story)
      "Both marks are in place, but neither sample has been folded."
    (in "near-test" w.story)
      "The first sample has been marked; the folds have not been tested."
    True
      "The samples have not been marked or folded."))

(defn preference-state [w]
  (cond
    (in "find-reason" w.story)
      "Mika first wanted the mark beside the card's line. After seeing the fold cover it, they prefer the mark farther from the fold for a card that must travel folded."
    (in "catch-words" w.story)
      "Mika first preferred a mark beside the line on the card. They have not yet seen the fold test."
    True
      "Mika has not yet explained which reading they meant."))

(defn result-state [w]
  (cond
    (in "far-fold" w.story)
      "The card is folded beside the board's blue line. Its mark is visible on the outside."
    (in "far-mark" w.story)
      "The card has a mark away from its fold, but has not yet been folded."
    (in "near-display" w.story)
      "The card lies flat on the board, with its mark beside the blue line on the card."
    (in "near-mark" w.story)
      "The card has a mark beside its own blue line; it has not yet been moved onto the board for display."
    (in "far-choice" w.story)
      "The folded plan has been chosen, but the card has not yet been marked."
    (in "near-choice" w.story)
      "The flat plan has been chosen, but the card has not yet been marked."
    True
      "The card has not yet been marked for either plan."))

(setv story-type
  (connected-story
    "Ren and Mika's Two Blue Lines"
    road.id
    "A blue card slips from Mika's fingers and lands beside a second blue line. 'Mark the card by the blue line,' they call to Ren. He stops with his hand half raised: one line is on the card, the other on the board beneath it. A breeze lifts a corner. Ren wants a mark he can read on his route; Mika wants the card to fold into a pocket."
    "Test what Mika's words could mean, then help make a card for the way it will be used."
    {"near-end" #("flat-card" "The marked card stays flat where Ren can read it.")
     "far-end" #("folded-card" "The folded card stays by the board's blue line, with its mark showing.")}
    #(
      (Beat "catch-words" "catch-words" mika.id
        "Mika catches the lifted corner. 'I meant a little mark next to this line,' they say, touching the blue line on the card. Ren points instead to the line on the board. 'I thought you wanted the card over there when I marked it.' Mika smiles, then looks at the card's fold. 'Let's see both before we decide.'"
        "Mika and Ren gave different readings of the instruction."
        :pattern "hear the instruction from ?thing")

      (Beat "fetch-pencil" "fetch-pencil" ren.id
        "Ren crosses to his own door and comes back with his small blue pencil. Its wood feels smooth where his fingers turn it; the gray trim catches the soft light. 'It's mine,' he says. 'I'll make the marks. You can show me where.' He keeps it in his hand, ready above the two spare cards on the board."
        "Ren brought his pencil from his desk and holds it."
        :after #("catch-words")
        :reveal #(#(pencil.id ren.id))
        :pattern "ask ?thing to bring his pencil")

      (Beat "near-test" "near-test" ren.id
        "You point to the first spare card's blue line. Ren sets his pencil beside that line and makes a short dark mark. 'That is how I heard Mika,' you say. Mika bends close. 'Yes. Neat and easy to find.' The mark is close to the fold as well as the line. Nobody folds the card yet."
        "Ren marked the first sample beside its own line."
        :after #("fetch-pencil")
        :reveal #(#(mark-a sample-a))
        :pattern "show ?thing the first reading")

      (Beat "place-test" "place-test" mika.id
        "You slide the second spare card over until it sits beside the blue line on the board. Mika watches its edge meet the stripe. 'Oh,' they say. 'The card can be by a line, not just the mark.' The first sample stays where it is. The second has not been marked, so Ren still has a place to make the other reading clear."
        "The visitor placed the second sample beside the board's line."
        :after #("near-test")
        :reveal #(#(sample-b stripe))
        :pattern "show ?thing where the card could go")

      (Beat "far-test" "far-test" ren.id
        "Ren leaves the second sample beside the board's line and marks it farther from its fold. 'The card is by the blue line, and I've marked it,' he says. 'Those words don't tell me where on the card.' Mika looks from one sample to the other. Both fit the words, but the little dark marks are in different places."
        "Ren marked the second sample away from its fold."
        :after #("place-test")
        :reveal #(#(mark-b sample-b))
        :pattern "try the other reading with ?thing")

      (Beat "fold-tests" "fold-tests" mika.id
        "You fold each sample along its crease. The first fold comes down over the mark beside its blue line. On the second, the mark remains on the outside, clear of the fold. Mika turns the samples toward the light. 'Oh. I was so sure the first mark was best.' Ren waits while they look, his pencil resting in his hand."
        "The first fold covered its mark; the second left its mark visible."
        :after #("far-test")
        :reveal #(#(flap-a sample-a) #(flap-b sample-b))
        :pattern "fold the samples for ?thing")

      (Beat "find-reason" "find-reason" mika.id
        "Mika presses the first fold lightly and opens it just enough to find the hidden mark, then lets it close again. 'I need to read this without opening it when it is in a pocket,' they say. 'I change my mind. For a folded card, the other mark is better.' Ren nods, but points out that a flat card would show the first mark well."
        "Mika changed their preference after finding the mark under the fold."
        :after #("fold-tests")
        :pattern "find the hidden mark with ?thing")

      (Beat "ready-card" "ready-card" mika.id
        "You lift the actual card from the board and set it on the clear pad. Mika keeps a finger near one corner until the breeze passes. The card is still blank apart from its blue line. 'For my pocket, I would fold it,' they say. Ren answers, 'For my next stop, I could leave it flat and read it at a glance.'"
        "The visitor moved the unmarked card to the clear pad."
        :after #("find-reason")
        :reveal #(#(card pad))
        :pattern "settle the card with ?thing")

      (Beat "near-choice" "near-choice" ren.id
        "You suggest keeping the card flat for Ren's next stop, with the mark beside its own blue line. Ren likes having the line and mark together where he can see them. Mika agrees to leave this card open rather than tuck it into a pocket. The pencil has not touched the card yet; it still rests on the pad."
        "The visitor chose the flat plan without moving or marking the card."
        :after #("ready-card") :group "card-plan"
        :pattern "choose the flat plan with ?thing")

      (Beat "near-mark" "near-mark" ren.id
        "You indicate the card's blue line, and Ren draws one short mark beside it. His hand moves slowly; the pencil makes a faint dry sound against the card. He lifts the point before the breeze can turn the corner. Mika can see the mark while the card is open. They leave the fold alone, remembering where it would fall."
        "Ren marked the actual card beside its line."
        :after #("near-choice")
        :reveal #(#(near-mark card))
        :pattern "mark beside the card line with ?thing")

      (Beat "near-display" "near-display" mika.id
        "You move the open card from the pad onto the broad part of the board. Mika steadies the corner while you set it down, then takes their hand away. The line and the dark mark remain visible together. 'I can read that from here,' Ren says. The folded samples stay where they were, one by the board's stripe."
        "The visitor placed the marked card flat on the board."
        :after #("near-mark")
        :reveal #(#(card board))
        :pattern "set out the flat card with ?thing")

      (Beat "near-end" "near-end" ren.id
        "Ren reads the mark once from where he stands. 'That will do for this stop,' he says. Mika leaves the card open on the board and taps the pad, now clear. 'If I need a pocket card later, I'll say so before we mark it.' Ren turns his pencil in his fingers, ready for the next note."
        "Ren can read the flat card and Mika leaves it open."
        :after #("near-display")
        :pattern "finish the flat plan with ?thing")

      (Beat "far-choice" "far-choice" mika.id
        "You suggest making the card for Mika's pocket, with a mark away from the fold. Mika's face becomes brighter. Ren agrees to read it on the outside while it is folded. The card stays on the pad, unmarked; choosing this plan has not folded it or moved it beside the board's blue line. Ren waits for you to show him the place."
        "The visitor chose the folded plan without moving or marking the card."
        :after #("ready-card") :group "card-plan"
        :pattern "choose the pocket plan with ?thing")

      (Beat "far-mark" "far-mark" ren.id
        "You point to the clear part of the card away from its fold. Ren makes a short mark there with his pencil, then lifts his hand. Mika checks it against the second sample without folding the actual card yet. 'That should stay outside,' they say. Ren asks you to try the fold rather than simply trust the guess."
        "Ren marked the actual card away from its fold."
        :after #("far-choice")
        :reveal #(#(far-mark card))
        :pattern "mark away from the fold with ?thing")

      (Beat "far-fold" "far-fold" mika.id
        "You fold the card and slide it beside the blue stripe on the board. The mark stays visible on the outside. Mika leans down until their eyes are level with it, then grins. 'I can read it without opening it.' Ren checks from the other side. The card remains on the board, not yet in anyone's pocket."
        "The visitor folded the card and placed it beside the board's stripe."
        :after #("far-mark")
        :reveal #(#(card-fold card) #(card stripe))
        :pattern "fold the pocket card with ?thing")

      (Beat "far-end" "far-end" mika.id
        "Mika reads the outside mark again, this time without touching the card. 'I can pick it up when I'm ready,' they say. Ren holds his pencil above the board, then puts his hand back at his side. The little folded card stays beside the blue stripe, its mark showing even with the fold closed."
        "The folded card remains visible beside the board's stripe."
        :after #("far-fold")
        :pattern "finish the pocket plan with ?thing")

      (Beat "words-again" "words-again" mika.id
        "Mika says the words again, slowly: 'Mark the card by the blue line.' They tap the line on the board, then point to the line on a card. 'I knew what I meant, so I didn't hear the other way.' Ren says he heard the other way first. Neither of them needs to change the words on the samples."
        "Mika repeated the instruction and pointed out the two lines."
        :after #("catch-words")
        :pattern "hear the words again from ?thing")

      (Beat "pencil-detail" "pencil-detail" ren.id
        "Ren rolls the pencil between his fingers. 'It's wood, and the blue is easy to spot against the board,' he says. 'I brought it from my desk for this.' He offers to make the marks himself, so you can point and watch the result. Mika says that leaves both of their hands free to steady a card if the breeze returns."
        "Ren described his pencil and offered to make the marks."
        :after #("fetch-pencil")
        :pattern "ask ?thing about his pencil")

      (Beat "first-detail" "first-detail" ren.id
        "Ren describes what he did to the first sample: he put the pencil mark beside the blue line on that card. 'I didn't mean to test the fold at the same time,' he says. 'The line happened to be close to it.' He points to the crease, not to any mark that might now be under the fold."
        "Ren explained where he made the first sample mark."
        :after #("near-test")
        :pattern "ask ?thing about the first mark")

      (Beat "fold-detail" "fold-detail" mika.id
        "Mika remembers looking under the first fold. 'I could find the mark when I opened it,' they say. 'But I wanted to read it while it was shut.' The second sample gave them a different view: its mark stayed outside. They do not claim that a mark on every folded card would end up in the same place."
        "Mika explained what the two sample folds showed."
        :after #("find-reason")
        :pattern "ask ?thing about the fold test")

      (Beat "route-detail" "route-detail" ren.id
        "Ren says he likes a flat card when he can set it down and read it. 'A folded one is easier for Mika to carry, though. I can read a mark on its outside too.' He looks at the board rather than reaching for the card. Mika says either plan can work if they use the card in the way they choose."
        "Ren explained why either card plan could serve a different use."
        :after #("ready-card")
        :pattern "ask ?thing about reading the card")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {ren.id road.id mika.id road.id}
    :props {pencil.id home.id
            board road.id stripe board pad board
            sample-a board sample-b board card board
            mark-a None mark-b None flap-a None flap-b None
            near-mark None far-mark None card-fold None}
    :local {
      board (Entity "feature" "the small board" #("board")
        "A small board with a blue stripe and a clear space for cards.")
      stripe (Entity "feature" "the board's blue line" #("board line" "stripe")
        "A blue line across one side of the board.")
      pad (Entity "feature" "the clear pad" #("pad")
        "A clear pad on the board, large enough for a card.")
      sample-a (Entity "feature" "the first sample" #("first sample")
        "A spare card with a blue line close to its fold.")
      sample-b (Entity "feature" "the second sample" #("second sample")
        "A spare card with a fold and room for a mark away from it.")
      mark-a (Entity "feature" "the first sample mark" #("first mark")
        "A short pencil mark beside the first sample's blue line.")
      mark-b (Entity "feature" "the second sample mark" #("second mark")
        "A short pencil mark away from the second sample's fold.")
      flap-a (Entity "feature" "the first fold" #("first fold")
        "The folded part of the first sample covers the mark beneath it.")
      flap-b (Entity "feature" "the second fold" #("second fold")
        "The folded part of the second sample leaves its mark showing.")
      card (Entity "feature" "the blue card" #("card")
        "A card with a blue line near its fold.")
      near-mark (Entity "feature" "the mark by the card line" #("near mark")
        "A short pencil mark beside the blue line on the card.")
      far-mark (Entity "feature" "the outside mark" #("outside mark")
        "A short pencil mark away from the card's fold.")
      card-fold (Entity "feature" "the card fold" #("card fold")
        "The card is folded, with the outside mark still showing.")}
    :details {pencil.id "Ren's small blue wood pencil has a dull finish, gray trim and a round edge."}
    :aliases {ren.id #("ren") mika.id #("mika") pencil.id #("pencil")}
    :fixtures [pencil.id board stripe pad sample-a sample-b card
               mark-a mark-b flap-a flap-b near-mark far-mark card-fold]
    :open-holders {board "on" stripe "on" pad "on" sample-a "on"
                   sample-b "on" card "on"}
    :holder-covers {sample-a flap-a}
    :answers {"where is rens pencil" pencil-place
              "where is the card" card-place
              "what did the instruction mean" instruction-state
              "what happened to the samples" fold-state
              "what does mika prefer" preference-state
              "what happened to the card" result-state}
    :village v))

(setv common
  #("hear the instruction from mika"
    "where is rens pencil"
    "ask ren to bring his pencil"
    "where is rens pencil"
    "show ren the first reading"
    "show mika where the card could go"
    "try the other reading with ren"
    "what happened to the samples"
    "fold the samples for mika"
    "what happened to the samples"
    "find the hidden mark with mika"
    "settle the card with mika"))

(setv walkthroughs
  {"near-end"
    (+ common #("choose the flat plan with ren"
                "what happened to the card"
                "mark beside the card line with ren"
                "what happened to the card"
                "set out the flat card with mika"
                "finish the flat plan with ren"))
   "far-end"
    (+ common #("choose the pocket plan with mika"
                "what happened to the card"
                "mark away from the fold with ren"
                "what happened to the card"
                "fold the pocket card with mika"
                "finish the pocket plan with mika"))})

(setv optional-walkthroughs
  {"far-end"
    #("hear the instruction from mika"
      "hear the words again from mika"
      "what did the instruction mean"
      "ask ren to bring his pencil"
      "ask ren about his pencil"
      "show ren the first reading"
      "show mika where the card could go"
      "try the other reading with ren"
      "fold the samples for mika"
      "ask ren about the first mark"
      "find the hidden mark with mika"
      "ask mika about the fold test"
      "settle the card with mika"
      "ask ren about reading the card"
      "choose the pocket plan with mika"
      "mark away from the fold with ren"
      "fold the pocket card with mika"
      "where is the card"
      "finish the pocket plan with mika")})
