"A last round beside Ned's door."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "eastgate-31-market-walk-doormat")
      home (v.fact "eastgate-31-market-walk")
      street (v.fact "market-walk")
      ned (v.fact "ned-lloyd")
      jem (v.fact "jem-nash")
      reem (v.fact "reem-moss"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" ned.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in "east-avenue" (street.targets "joins"))))
(assert (and (= (get ned.fields "pronouns") "he")
             (= (get jem.fields "pronouns") "they")
             (= (get reem.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("eastgate-31-market-walk-doormat"
                     "eastgate-31-market-walk"
                     "market-walk"
                     "ned-lloyd"
                     "jem-nash"
                     "reem-moss")
      board "mat-count-board"
      cards "mat-count-cards"
      counter "mat-count-counter"
      zero "mat-count-zero"
      one "mat-count-one"
      three "mat-count-three"
      strip "mat-count-strip"
      ring "mat-count-ring")

(defn counter-place [w] (at-item w counter))
(defn cards-place [w] (at-item w cards))

(defn old-count [w]
  (if (in "compare-count" w.story)
    "Jem counted three mats, but Ned had described one mat with three details."
    "Jem has just called three mats. Reem wants to know what they counted."))

(defn rule-state [w]
  (cond
    (in "choose-details" w.story)
      "The final round counts each correct detail. Blue, oval and coir can make three."
    (in "choose-mat" w.story)
      "The final round counts each distinct mat described. All three cards describe Ned's one mat."
    (in "offer-rules" w.story)
      "The players have two proposed plans: count correct details, or count distinct mats. Neither is chosen yet."
    True "The players haven't agreed how to count the final round."))

(defn score-state [w]
  (cond
    (in "score-details" w.story)
      "The counter is on three: the three correct details each count."
    (in "score-mat" w.story)
      "The counter is on one: the cards together describe one mat."
    (in "reset-count" w.story)
      "The counter is on zero. The final score has not been counted."
    (in "catch-counter" w.story)
      "The counter is on the board. The old call was three mats, not a settled final score."
    True "The counter is on the street, away from the board."))

(defn mat-state [w]
  "Ned's blue oval coir doormat is at his home. He remembers seeing it earlier; nobody has brought it out for the game.")

(defn card-reading [w]
  (cond
    (in "lay-details" w.story)
      "The three cards are on the detail strip: blue, oval and coir are separate correct details."
    (in "lay-mat" w.story)
      "The three cards are inside the mat ring: together they describe one mat."
    True "The three cards are on the board. They read blue, oval and coir."))

(setv story-type
  (connected-story
    "Ned's One Mat and Three Cards"
    street.id
    "A blue counter spins across Market Walk. ‘Three mats!’ Jem calls, reaching after it. ‘Three what?’ asks Reem. Ned stands by his closed door, with three word cards on a small board. The cards describe his doormat, which is inside. The last round is still to come, but the players have a count to work out first."
    "Help the players agree what the last round counts, then play it."
    {"details-end" #("three-details" "The detail strip holds the cards, and the counter rests on three.")
     "mat-end" #("one-mat" "The mat ring holds the cards, and the counter rests on one.")}
    #(
      (Beat "catch-counter" "catch-counter" jem.id
        "You stop the blue counter with the side of your hand before it rolls any farther. Jem crouches beside you and sets the board flat. ‘That was nearly a longer game than I planned,’ they say. You set the counter on the board, beside the three cards. Ned looks from the counter to his closed door, then gives a quick smile."
        "The counter was stopped and placed on the board."
        :reveal #(#(counter board))
        :pattern "catch the counter with ?thing")

      (Beat "compare-count" "compare-count" reem.id
        "Reem points at the cards. ‘Jem, did you mean three mats, or three words?’ Jem looks again. ‘I counted blue, oval and coir. Oh. I called them mats.’ Ned holds up one finger. ‘One mat at my door, last time I looked.’ Jem laughs at their own mistake, but Reem keeps a finger by the board. ‘Then that three means something else.’"
        "Jem discovered that three details had been called three mats."
        :after #("catch-counter")
        :pattern "compare the count with ?thing")

      (Beat "recall-mat" "recall-mat" ned.id
        "Ned speaks in his low voice. ‘I saw it this morning. Blue, oval, coir. I wiped my boots on it.’ He taps each card in turn, then draws his hand back. ‘It's one mat, not a blue mat and an oval mat and a coir mat.’ Jem nods. Reem asks if the cards can stay in the game. ‘Please,’ Ned says."
        "Ned recalled three details of his one doormat."
        :after #("compare-count")
        :pattern "hear the mat from ?thing")

      (Beat "test-count" "test-count" reem.id
        "Reem sets a finger on the blue card, then the oval card, then the coir card. ‘Three details,’ she says. She draws a circle in the air around all three. ‘One mat described.’ Jem tries it in the other order and gets the same two numbers. Ned grins. ‘Now tell me which number we're playing for, before I start shouting.’"
        "The players tested a detail count against an object count."
        :after #("recall-mat")
        :pattern "test both counts with ?thing")

      (Beat "reset-count" "reset-count" counter
        "You slide the counter from the board onto the zero mark. It makes a small dry scrape against the card. Jem watches it settle. ‘Good. The last call isn't the next score.’ The three word cards stay on the board. Ned lifts his hands as if ready to begin, but Reem says they still need to agree what a point means."
        "The counter was reset to zero."
        :after #("test-count")
        :reveal #(#(counter zero))
        :pattern "reset ?thing for the round")

      (Beat "offer-rules" "offer-rules" jem.id
        "Jem points to the long strip and the round ring beside it. ‘One point for each right detail would give us a lively three,’ they say. Reem touches the ring. ‘Or one point for each mat. Then we won't call one thing three things.’ Ned considers both. ‘Let our visitor suggest one. I'll play either, if we say it clearly first.’"
        "The players offered two different rules for the final round."
        :after #("reset-count")
        :pattern "weigh the rules with ?thing")

      (Beat "choose-details" "choose-details" ned.id
        "You suggest a point for each correct detail, not for each mat. Ned smiles. ‘I like that. I can remember the blue as well as the shape.’ Jem agrees at once. Reem says, ‘Three points would mean three details about one mat.’ Everyone accepts her wording. The cards remain on the board and the counter stays on zero."
        "The players chose to count correct details."
        :after #("offer-rules")
        :group "final-rule"
        :pattern "propose details to ?thing")

      (Beat "lay-details" "lay-details" cards
        "You lift the three cards together and lay them along the detail strip. Blue comes first, then oval, then coir. Ned reads them in his low voice and touches each word. ‘That's what I saw this morning.’ Jem leaves room between the cards so each can be counted. The counter is still on zero; the players haven't counted the points yet."
        "The three cards were moved onto the detail strip."
        :after #("choose-details")
        :reveal #(#(cards strip))
        :pattern "lay ?thing along the strip")

      (Beat "score-details" "score-details" counter
        "You touch the cards as Ned reads: ‘Blue. Oval. Coir.’ Three correct details, three points. At his nod you slide the counter from zero to the three mark. Jem calls out softly and stops before shouting. Reem smiles. ‘Three details,’ she says, ‘not three mats.’ The cards stay spread along the strip where everyone can read them."
        "The counter was moved to three for three correct details."
        :after #("lay-details")
        :reveal #(#(counter three))
        :pattern "count ?thing for the details")

      (Beat "check-details" "check-details" jem.id
        "Jem reads the cards again, slowly this time. ‘I nearly called it three mats. Three details, one mat.’ They tap the board beside the strip rather than moving a card. Ned says the blue is his favorite part, though the coir does the work when his boots need wiping. Reem looks at the counter on three and gives Jem a satisfied nod."
        "Jem checked what the score of three means."
        :after #("score-details")
        :pattern "read the detail score with ?thing")

      (Beat "details-end" "finish-details" ned.id
        "Ned gives the cards a last look. ‘Three out of three details. I'll take that shout now.’ Jem claps once, and Ned answers with a shy little bow. Reem leaves the counter on three. The cards lie separately on the strip, while Ned's doormat remains at home. The game has a clear winner in the three details Ned remembered."
        "The final round ended with three details counted."
        :after #("check-details")
        :pattern "celebrate the details with ?thing")

      (Beat "choose-mat" "choose-mat" ned.id
        "You suggest one point for each distinct mat described. Ned nods. ‘Then all three words can belong to my one mat.’ Reem likes the sound of that. Jem says, ‘I'll have to keep my big three in my pocket.’ They all agree that a point means a mat, not a word. The cards stay on the board and the counter stays on zero."
        "The players chose to count distinct mats."
        :after #("offer-rules")
        :group "final-rule"
        :pattern "propose mats to ?thing")

      (Beat "lay-mat" "lay-mat" cards
        "You lift the three cards together and set them inside the mat ring. Their corners overlap a little, but all three words can still be read. Ned points to the group. ‘One mat, with all of those on it.’ Jem leans down to see the coir card and says they can read it. The counter remains on zero until the count."
        "The three cards were moved into the mat ring."
        :after #("choose-mat")
        :reveal #(#(cards ring))
        :pattern "gather ?thing inside the ring")

      (Beat "score-mat" "score-mat" counter
        "You point around the ring. Ned says, ‘One blue oval coir mat.’ You slide the counter from zero to the one mark. Jem starts to raise three fingers, sees the ring, and folds two down. Reem laughs softly. ‘One is right for this rule.’ The cards remain together in the ring, with each word still showing."
        "The counter was moved to one for one distinct mat."
        :after #("lay-mat")
        :reveal #(#(counter one))
        :pattern "count ?thing for the mat")

      (Beat "check-mat" "check-mat" reem.id
        "Reem reads the three words and then looks at the counter. ‘We didn't lose two mats,’ she says. ‘We never had them.’ Jem gives a low laugh. Ned points out that the three details are still useful: without them, the cards would say very little about his mat. Reem agrees and leaves the cards together in the ring."
        "Reem checked what the score of one means."
        :after #("score-mat")
        :pattern "read the mat score with ?thing")

      (Beat "mat-end" "finish-mat" ned.id
        "Ned holds up one finger, and Jem answers with one big clap. ‘A small score with a big sound,’ Ned says. Reem leaves the counter on one, and the cards remain together in the ring. The three words still describe his one doormat at home. Jem asks Ned to choose what the game is about next time; he says he'll think of something with stripes."
        "The final round ended with one mat counted."
        :after #("check-mat")
        :pattern "celebrate the mat with ?thing")

      (Beat "jem-mistake" "hear-mistake" jem.id
        "Jem rubs their chin. ‘I saw three cards and said three mats before I thought about what the cards were for.’ They look at Ned. ‘You didn't say there were three.’ Ned shakes his head with a smile. Jem adds, ‘I wanted a high score. My mouth got there ahead of my eyes.’ Reem says she heard the call and wanted to check it."
        "Jem explained the mistaken call."
        :after #("compare-count")
        :pattern "ask ?thing about the mistaken call")

      (Beat "ned-memory" "hear-memory" ned.id
        "‘The coir feels rough under a boot,’ Ned says. ‘The blue is easy to see when I come in.’ He remembers looking at the oval shape that morning, before the game began. He doesn't claim to see the mat from the street now. Jem says the word coir had been the most difficult card to read; Ned sounds it out for them."
        "Ned described his earlier memory of the mat."
        :after #("recall-mat")
        :pattern "ask ?thing about the morning")

      (Beat "reem-target" "hear-target" reem.id
        "Reem says she likes a game where everyone knows what a point is. ‘A small number can still be right. I don't mind a big number either, if we know what it names.’ Jem says a big number is more fun to shout about. Ned says he wants to keep the cards, whatever the score. Reem smiles and lets them have the last word."
        "Reem explained what she wants from the count."
        :after #("offer-rules")
        :pattern "ask ?thing about a good score")

      (Beat "blue-test" "test-blue" jem.id
        "Jem reads ‘blue’ on the card. ‘If I only say blue, you don't know whether I mean a mat, a coat or this counter.’ They point at the counter, not touching it. Ned says that is why the other two words help. Reem adds that even three good words can still describe only one thing. Jem gives her a small bow."
        "Jem tested what the word blue tells the players."
        :after #("recall-mat")
        :pattern "test the blue word with ?thing")

      (Beat "ned-door" "hear-door" ned.id
        "Ned glances toward his closed door. ‘The mat can stay where it is. I remember it well enough for these cards, and I don't want to bring it out for a game.’ Jem says the cards are easier to spread out anyway. Reem asks Ned whether he is happy to use his memory, and he says he is."
        "Ned preferred to leave the doormat at home."
        :after #("recall-mat")
        :pattern "ask ?thing about leaving the mat")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ned.id street.id jem.id street.id reem.id street.id}
    :props {mat.id home.id
            board street.id
            cards board
            counter street.id
            zero street.id
            one street.id
            three street.id
            strip street.id
            ring street.id}
    :local
      {board (Entity "feature" "the game board" #("board")
               "A small board for the word cards and the counter.")
       cards (Entity "feature" "the word cards" #("cards")
               "Three cards read blue, oval and coir.")
       counter (Entity "feature" "the blue counter" #("counter")
                 "A blue counter for the score.")
       zero (Entity "feature" "the zero mark" #("zero")
              "A mark for a score of zero.")
       one (Entity "feature" "the one mark" #("one")
             "A mark for a score of one.")
       three (Entity "feature" "the three mark" #("three")
               "A mark for a score of three.")
       strip (Entity "feature" "the detail strip" #("strip")
               "A long strip with room to spread out the cards.")
       ring (Entity "feature" "the mat ring" #("ring")
              "A round ring with room to group the cards.")}
    :fixtures [mat.id board cards counter zero one three strip ring]
    :open-holders {board "on" zero "on" one "on" three "on"
                   strip "on" ring "in"}
    :aliases {ned.id #("ned") jem.id #("jem") reem.id #("reem")
              mat.id #("doormat")}
    :answers
      {"where is the counter" counter-place
       "where are the cards" cards-place
       "what did jem count" old-count
       "what is the rule" rule-state
       "what is the score" score-state
       "where is neds mat" mat-state
       "what do the cards show" card-reading}
    :village v))

(setv common
  #("catch the counter with jem"
    "compare the count with reem"
    "hear the mat from ned"
    "test both counts with reem"
    "reset counter for the round"
    "weigh the rules with jem"))

(setv walkthroughs
  {"details-end"
     (+ common #("propose details to ned"
                 "lay cards along the strip"
                 "count counter for the details"
                 "read the detail score with jem"
                 "celebrate the details with ned"))
   "mat-end"
     (+ common #("propose mats to ned"
                 "gather cards inside the ring"
                 "count counter for the mat"
                 "read the mat score with reem"
                 "celebrate the mat with ned"))})

(setv optional-walkthroughs
  {"details-end"
     (+ common #("ask jem about the mistaken call"
                 "ask ned about the morning"
                 "ask reem about a good score"
                 "test the blue word with jem"
                 "ask ned about leaving the mat"
                 "propose details to ned"
                 "lay cards along the strip"
                 "count counter for the details"
                 "read the detail score with jem"
                 "celebrate the details with ned"))
   "mat-end"
     (+ common #("propose mats to ned"
                 "gather cards inside the ring"
                 "count counter for the mat"
                 "ask jem about the mistaken call"
                 "ask ned about the morning"
                 "ask reem about a good score"
                 "test the blue word with jem"
                 "ask ned about leaving the mat"
                 "read the mat score with reem"
                 "celebrate the mat with ned"))})
