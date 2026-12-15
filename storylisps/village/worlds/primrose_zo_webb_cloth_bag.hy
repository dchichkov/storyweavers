"Zo's gray bag meets a runaway label."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "zo-webb-cloth-bag")
      zo (v.fact "zo-webb")
      farah (v.fact "farah-bakr")
      dian (v.fact "dian-webb")
      street (v.fact "violet-row")
      home (v.fact "primrose-25-violet-row"))

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "loan") "ask")))
(assert (and (= (bag.one "owner") zo.id)
             (bag.allowed? "lend" zo.id)
             (bag.allowed? "shift" zo.id)))
(assert (and (= (get zo.fields "pronouns") "they")
             (= (get farah.fields "pronouns") "she")
             (= (get dian.fields "pronouns") "she")))
(assert (in farah.id (dian.targets "neighbor")))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("zo-webb-cloth-bag" "zo-webb" "farah-bakr"
                     "dian-webb" "violet-row" "primrose-25-violet-row")
      pavement "labels-pavement"
      gutter "labels-gutter"
      tray "labels-tray"
      board "labels-board"
      ledge "labels-ledge"
      stone "labels-stone"
      stack "labels-stack"
      wet "labels-wet-card")

(defn bag-place [w]
  (at-item w bag.id))

(defn labels-place [w]
  (at-item w stack))

(defn card-place [w]
  (at-item w wet))

(defn bag-plan [w]
  (cond
    (in "pouch-end" w.story)
      "The labels are in Zo's bag. The bag needs a wipe and time to dry before Zo's shop trip."
    (in "pouch-fill" w.story)
      "Farah has filled the bag. The damp card got in as well, and its blue ink marked the cloth."
    (in "pouch-open" w.story)
      "Zo has opened the bag on the pavement. Farah hasn't filled it yet."
    (in "pouch-choice" w.story)
      "Zo chose to use the bag as a pouch. They haven't set it down yet."
    (in "screen-end" w.story)
      "The bag is a screen on the tray, with a stone holding it. The dry labels are on the board."
    (in "screen-spread" w.story)
      "The stone holds the bag on the tray. Farah has spread the dry labels on the board beside it."
    (in "screen-weight" w.story)
      "The stone holds the bag on the tray, but the labels are still in the tray."
    (in "screen-drape" w.story)
      "Zo has set the bag against the tray. It needs the stone to hold its shape."
    (in "screen-choice" w.story)
      "Zo chose to use the bag as a screen. They haven't set it down yet."
    (in "bag-test" w.story)
      "Zo has tested the bag and is thinking about a pouch or a screen."
    (in "bring-bag" w.story)
      "Zo has brought their bag out. They haven't chosen a use for it."
    (in "suggest-bag" w.story)
      "Zo is thinking about their bag, but hasn't brought it out."
    True "Nobody has chosen a use for Zo's bag."))

(defn ink-state [w]
  (cond
    (in "pouch-fill" w.story)
      "The damp card left blue ink on the gray cloth. The mark still needs a wipe."
    (in "rescue-card" w.story)
      "Farah's first lift brought the damp card against the top label and left a blue mark there. The bag has not been marked."
    True
      "The card at the gutter is damp. Nobody has lifted it yet."))

(defn card-history [w]
  (cond
    (in "pouch-separate" w.story)
      "Farah took the damp card back out of the bag after its ink marked the cloth."
    (in "pouch-fill" w.story)
      "The damp card slipped back among the other labels and Farah put it in the bag by mistake."
    (in "separate-card" w.story)
      "Farah separated the damp card after it marked the top label."
    (in "rescue-card" w.story)
      "Farah lifted the damp card onto the labels, and its ink marked the top one."
    True
      "Farah has not lifted the damp card from the gutter."))

(setv story-type
  (connected-story
    "The Blue Mark on Zo's Bag"
    street.id
    "A paper label slides across Violet Row and catches at the edge of the gutter. Farah has a tray of shop labels and one hand over the rest; the breeze keeps lifting their corners. Zo and Dian have stopped beside her. Zo points at the label by the water. ‘It's going to go!’ Farah can't hold the stack and reach it at once."
    "Help Farah keep her labels together, and find a use for Zo's bag that Zo chooses."
    {"pouch-end" #("labels-in-bag" "The labels stay together in the bag. Zo has a blue mark to deal with before the bag's next shop trip.")
     "screen-end" #("labels-behind-screen" "The labels stay on the board behind Zo's bag. The bag is still spread against the tray.")}
    #(
      (Beat "catch-stack" "brace-labels" farah.id
        "You catch the lifting corners while Farah slides the stack from the pavement into her shallow tray. The paper makes a dry little rattle against the cardboard. ‘That's better,’ she says, though the corners still twitch. Her free hand reaches toward the single label at the gutter. Zo crouches nearby, ready to point if it starts to move again."
        "The visitor and Farah moved the stack into the tray."
        :reveal #(#(stack tray))
        :pattern "brace the labels with ?thing")

      (Beat "rescue-card" "lift-card" farah.id
        "Farah reaches the card with two fingers and lifts it clear of the water. ‘Got you,’ she says, and lays it on the stack before she notices the blue running from its edge. A mark spreads across the top label. She pulls her hand back quickly. ‘Oh. I thought only the corner was wet.’ Zo leans closer, looking surprised."
        "Farah lifted the damp card onto the stack and marked its top label."
        :after #("catch-stack")
        :reveal #(#(wet tray))
        :pattern "lift the wet card with ?thing")

      (Beat "separate-card" "separate-card" farah.id
        "You point out a dry ledge beside the path. Farah lifts the damp card by its blank edge and lays it there, close enough to watch. The marked top label stays with the stack in the tray. ‘I can write that one again,’ she says. ‘I'd rather not have blue on all of them.’ The breeze lifts a corner of the stack again."
        "Farah moved the damp card to the ledge."
        :after #("rescue-card")
        :reveal #(#(wet ledge))
        :pattern "separate the wet card with ?thing")

      (Beat "suggest-bag" "suggest-bag" zo.id
        "Zo watches Farah press the labels down. ‘My bag is small, but it might help,’ they say. You suggest that the cloth could hold the labels or perhaps stop the breeze. Zo looks toward home, then back at the tray. ‘I use it for the shop. Let me see it before we decide what to do with it.’"
        "Zo considered using their bag for Farah's labels."
        :after #("separate-card")
        :pattern "suggest a cloth catch to ?thing")

      (Beat "bring-bag" "bring-bag" zo.id
        "Zo goes along the front path and returns with their gray cloth bag. They hold it by the handles and turn the plain side toward Farah. It is light enough to move in the breeze, with a soft round edge and a firm grip at the handles. ‘It's mine,’ Zo says. ‘You can help me work out where it should go.’"
        "Zo brought their own bag to the street."
        :after #("suggest-bag")
        :reveal #(#(bag.id zo.id))
        :pattern "ask ?thing to bring the bag")

      (Beat "bag-test" "test-bag" zo.id
        "Zo opens the bag with both hands while you hold a corner of the tray. The stack would fit inside, but the damp card could mark the cloth. Zo then holds one side of the bag up beside the labels. The corners settle in its shade; when they lower it, the paper lifts again. ‘It can catch them or shelter them,’ Zo says."
        "Zo tested the bag as a pouch and as a screen."
        :after #("bring-bag")
        :pattern "test the bag with ?thing")

      (Beat "compare-uses" "compare-uses" farah.id
        "Farah studies the tray. ‘In the bag, the labels will be easy to carry. Behind the bag, I can spread them out and let the marked one air.’ Dian points to a small stone near the curb. It could hold the soft cloth against the tray. Zo considers both ideas without moving the bag. ‘Which shall we try?’ they ask you."
        "Farah and Zo considered two uses for the bag."
        :after #("bag-test")
        :pattern "weigh the two uses with ?thing")

      (Beat "pouch-choice" "choose-pouch" zo.id
        "You point to the bag's opening. Zo nods. ‘Let's use it as a pouch. Farah can carry the labels together, and I can get my bag back when she's finished.’ Farah reaches for the tray, then waits for Zo to set the bag down. The damp card remains on the ledge; the stack is still in the tray."
        "Zo chose the pouch; nothing has been moved by the choice."
        :after #("compare-uses") :group "bag-use"
        :pattern "choose the pouch with ?thing")

      (Beat "pouch-open" "open-pouch" zo.id
        "Zo kneels and sets the bag on the pavement beside the tray. They pull the handles apart and hold the mouth open for Farah. The cloth folds softly at the bottom, making a gray pocket for the paper. Farah turns the tray toward it. The damp card is still separate on the ledge, and the other labels are still in the tray."
        "Zo opened the bag on the pavement."
        :after #("pouch-choice")
        :reveal #(#(bag.id pavement))
        :pattern "open the pouch with ?thing")

      (Beat "pouch-fill" "fill-pouch" farah.id
        "Farah tips the dry stack toward the open bag. A breeze slides the damp card off the nearby ledge and against the other labels. Farah gathers the papers quickly, not noticing the extra card until they are inside. Blue ink rubs onto the gray cloth. ‘Oh, Zo, I'm sorry. I thought I'd kept it apart.’ Zo holds the bag still and peers in."
        "Farah put the labels and damp card in the bag; ink marked the cloth."
        :after #("pouch-open")
        :reveal #(#(stack bag.id) #(wet bag.id))
        :pattern "fill the pouch with ?thing")

      (Beat "pouch-separate" "recover-card" farah.id
        "Farah takes the damp card out by its blank edge and puts it back on the ledge. The other labels stay in the bag. Zo turns a handle aside so they can see the blue mark. ‘I wanted to take it to the shop later,’ they say. ‘I'll need to wipe that and let the cloth dry first.’ Farah offers to help."
        "Farah returned the damp card to the ledge; the bag remains marked."
        :after #("pouch-fill")
        :reveal #(#(wet ledge))
        :pattern "recover the damp card with ?thing")

      (Beat "pouch-end" "finish-pouch" zo.id
        "Zo looks at the little blue streak, then at Farah. ‘I still want you to use it for the labels,’ they say. ‘Please bring it back when you're done.’ Farah agrees and keeps a hand beside the open bag. The papers are together, though Zo's clean shop bag will need attention. Dian offers Zo a cloth when they are ready to wipe it."
        "The labels remain in Zo's bag, which needs a wipe and time to dry."
        :after #("pouch-separate")
        :pattern "settle the pouch plan with ?thing")

      (Beat "screen-choice" "choose-screen" zo.id
        "You point to the side of the tray where the breeze reaches the paper. Zo smiles. ‘Let's make a screen. Farah can see the labels while they air.’ Dian offers the small stone to hold the cloth, but waits for Zo to place the bag. For now Zo still has it in their hands, and the labels remain in the tray."
        "Zo chose the screen; nothing has been moved by the choice."
        :after #("compare-uses") :group "bag-use"
        :pattern "choose the screen with ?thing")

      (Beat "screen-drape" "drape-screen" zo.id
        "Zo spreads one side of the bag against the back edge of the tray. It stops the breeze for a moment, then the soft cloth folds forward. Zo catches it before it reaches the labels. ‘It doesn't stand by itself,’ they say. You hold the tray steady while they keep the cloth raised. The stone is still on the pavement."
        "Zo set the bag against the tray and holds the cloth up."
        :after #("screen-choice")
        :reveal #(#(bag.id tray))
        :pattern "drape the screen with ?thing")

      (Beat "screen-weight" "weight-screen" farah.id
        "You pick up the small stone and set it on the bottom edge of the cloth in the tray. Zo eases their hand away. This time the bag stays raised against the edge, and the corners of the labels settle. Farah gives a short laugh. ‘A shop bag has never been a wall for me before.’ The stone leaves a clear patch on the pavement."
        "The stone holds Zo's bag against the tray."
        :after #("screen-drape")
        :reveal #(#(stone tray))
        :pattern "weight the screen with ?thing")

      (Beat "screen-spread" "spread-labels" farah.id
        "Farah slides the stack from the tray onto her dry board beside it, on the sheltered side of the bag. She spreads the top labels so the blue mark can air without touching the others. You steady the board while she works. The damp card stays on its separate ledge. Zo watches the corners; this time they barely lift."
        "Farah moved the stack onto the board behind the screen."
        :after #("screen-weight")
        :reveal #(#(stack board))
        :pattern "spread the labels with ?thing")

      (Beat "screen-end" "finish-screen" farah.id
        "Farah draws a finger beside the blue mark without touching it. ‘I can write that one again when it's dry,’ she says. Zo checks that the stone still holds the cloth and leaves the bag against the tray for now. Dian rests the board's edge flat on the pavement. The labels can air where Farah can see them."
        "The bag shelters the labels while they air on the board."
        :after #("screen-spread")
        :pattern "settle the screen plan with ?thing")

      (Beat "cards-detail" "ask-cards" farah.id
        "‘They're labels for my shop,’ Farah says. ‘I was going to write on them as I needed them, not give the breeze a whole stack to play with.’ She smiles at Zo. ‘The blue is only ink. If a label gets too marked to read, I can write another. I would like to keep the others together, though.’"
        "Farah explained what she wants the labels for."
        :pattern "ask ?thing about the cards")

      (Beat "bag-detail" "ask-bag" zo.id
        "Zo shows you the gray handles. ‘I usually use my bag for a shop trip. I like that it folds small when I don't need it.’ They rub a thumb along a seam. ‘I didn't think of it as a screen until you said something. I want to choose what happens to it, but I'm glad it can help Farah.’"
        "Zo described their bag and their interest in helping."
        :after #("bring-bag")
        :pattern "ask ?thing about the gray cloth")

      (Beat "breeze-detail" "ask-breeze" dian.id
        "Dian tips her head toward the gap between the buildings. ‘Feel how the air comes along there? It doesn't take much to lift a corner of paper.’ She holds out her hand for a moment, then lowers it. ‘A screen doesn't have to be tall. It just needs to stay where the breeze can meet it first.’"
        "Dian described the breeze along the row."
        :after #("catch-stack")
        :pattern "ask ?thing about the breeze")

      (Beat "gutter-detail" "trace-gutter" dian.id
        "You trace the line of the gutter with Dian, keeping your feet on the pavement. There is a little water at its edge, enough to wet the paper that reached it. ‘I saw that card stop there,’ she says. ‘I couldn't tell how wet it was from where I stood.’ She glances back toward Farah rather than guessing about the ink."
        "Dian described what she saw at the gutter."
        :after #("catch-stack")
        :pattern "trace the gutter with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {zo.id street.id farah.id street.id dian.id street.id}
    :props {bag.id home.id
            pavement street.id gutter street.id tray street.id
            board street.id ledge street.id stone pavement
            stack pavement wet gutter}
    :local {pavement (Entity "feature" "the pavement" #("pavement")
                       "The paved edge of Violet Row.")
            gutter (Entity "feature" "the gutter" #("gutter")
                     "A narrow gutter with a little water at its edge.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "Farah's shallow cardboard tray.")
            board (Entity "feature" "the dry board" #("board")
                    "A small flat board with room for paper.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A low ledge beside the path.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone, heavy enough to hold an edge of cloth.")
            stack (Entity "feature" "the label stack" #("labels" "stack")
                    "A stack of small paper shop labels.")
            wet (Entity "feature" "the damp card" #("card" "wet card")
                  "A small paper label with blue ink.")}
    :details {bag.id "Zo's small gray cloth bag has two handles and a plain face."}
    :aliases {zo.id #("zo") farah.id #("farah") dian.id #("dian")
              bag.id #("bag" "gray bag")}
    :fixtures [bag.id pavement gutter tray board ledge stone stack wet]
    :open-holders {pavement "on" gutter "in" tray "on" board "on"
                   ledge "on" bag.id "in"}
    :answers {"where is the bag" bag-place
              "where are the labels" labels-place
              "where is the wet card" card-place
              "what is the bag plan" bag-plan
              "what happened to the ink" ink-state
              "what did farah do with the card" card-history}
    :village v))

(setv questions #("where is the bag" "where are the labels" "where is the wet card")
      common (+ #("ask farah about the cards")
                questions
                #("brace the labels with farah")
                questions
                #("lift the wet card with farah")
                questions
                #("separate the wet card with farah")
                questions
                #("suggest a cloth catch to zo"
                  "ask zo to bring the bag")
                questions
                #("test the bag with zo"
                  "weigh the two uses with farah"))
      pouch (+ #("choose the pouch with zo")
               questions
               #("open the pouch with zo")
               questions
               #("fill the pouch with farah")
               questions
               #("recover the damp card with farah")
               questions
               #("settle the pouch plan with zo"))
      screen (+ #("choose the screen with zo")
                questions
                #("drape the screen with zo")
                questions
                #("weight the screen with farah")
                questions
                #("spread the labels with farah")
                questions
                #("settle the screen plan with farah")))

(setv walkthroughs
  {"pouch-end" (+ common pouch)
   "screen-end" (+ common screen)})

(setv optional-walkthroughs
  {"pouch-end" (+ common
                  #("ask zo about the gray cloth"
                    "ask dian about the breeze"
                    "trace the gutter with dian"
                    "what happened to the ink")
                  pouch)
   "screen-end" (+ common
                   #("trace the gutter with dian"
                     "ask dian about the breeze"
                     "ask zo about the gray cloth"
                     "what did farah do with the card")
                   screen)})
