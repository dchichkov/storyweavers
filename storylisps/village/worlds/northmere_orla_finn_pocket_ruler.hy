"An unexpected voyage on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "orla-finn-pocket-ruler")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      bryn (v.fact "bryn-lake")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      tray "voyage-tray"
      paper "voyage-paper"
      stone "voyage-stone"
      box "voyage-box"
      label "voyage-label")

(assert (and (= (ruler.one "owner") orla.id)
             (ruler.allowed? "shift" orla.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "hue") "blue")
             (= (ruler.attribute "mark") "none")))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "mirror-turn" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("orla-finn-pocket-ruler" "orla-finn" "asha-finn"
                     "bryn-lake" "northmere-25-dock-leaf" "dock-leaf"))

(defn ruler-place [w]
  (if (in "lift-paper" w.story)
    (at-item w ruler.id)
    "The ruler has not been uncovered yet."))

(defn paper-place [w]
  (at-item w paper))

(defn claim-state [w]
  (cond
    (in "weigh-claims" w.story)
      "Orla's account and Asha's earlier sighting fit. Bryn accepts that the plain ruler may be Orla's, but the color alone did not settle it."
    (in "witness" w.story)
      "Asha remembers seeing Orla place a ruler on the tray. Bryn has not yet answered that account."
    (in "compare-claims" w.story)
      "Orla and Bryn have both thought about whether the ruler could be theirs. Neither has settled the question by color alone."
    True
      "Orla is looking for her ruler. Bryn has not yet compared their own account with hers."))

(defn sight-state [w]
  (cond
    (in "witness" w.story)
      "Asha saw Orla set a ruler on the tray earlier, before the sheet covered it. That is an account of then, not a claim about where it is now."
    (in "lift-paper" w.story)
      "A blue wooden ruler is uncovered. Asha has not yet told you what she remembers seeing earlier."
    True
      "The sheet covers the tray. Asha has not yet told you what she remembers seeing earlier."))

(defn choice-state [w]
  (cond
    (in "hand-end" w.story)
      "Orla keeps the ruler in her hand."
    (in "box-end" w.story)
      "The ruler remains visible in the open box."
    (in "hand-move" w.story)
      "Orla has lifted the ruler into her hand."
    (in "box-move" w.story)
      "Orla has placed the ruler in the open box."
    (in "choose-hand" w.story)
      "Orla has chosen to hold the ruler, but has not lifted it yet."
    (in "choose-box" w.story)
      "Orla has chosen the box, but has not moved the ruler yet."
    True
      "No one has chosen what to do with the ruler yet."))

(defn bag-state [w]
  (if (in "search-bag" w.story)
    "Bryn looked in their satchel and did not find their ruler there. They still do not know where it is."
    "Bryn has not looked through their satchel with you."))

(setv story-type
  (connected-story
    "The Ruler That Went to Sea"
    street.id
    "Asha drops a sheet onto a small tray outside on Dock Leaf. A boat is drawn on it, and underneath she has written, ‘Your ruler has gone to sea!’ Orla reaches for her pocket and her smile disappears. Her ruler really is missing. Bryn, beside an open box, says they cannot find theirs either. Asha's joke has landed rather harder than she meant."
    "Lift the sheet from the ruler, test the two accounts, and help decide where it should wait."
    {"hand-end" #("ruler-in-hand" "Orla keeps the ruler with her.")
     "box-end" #("ruler-in-box" "The ruler waits in the open box.")}

    #((Beat "joke" "hear-joke" asha.id
       "Asha points at the paper boat, then sees Orla as she pats her empty pocket. ‘I only meant the drawing to go to sea,’ she says. ‘I didn't mean to make you lose anything.’ Her bright voice goes quiet. Orla gives her a quick smile, but keeps searching her coat. Bryn looks from the paper to their own satchel and stops."
       "Asha's joke has brought to mind the ruler Orla is missing and the one Bryn is missing."
       :pattern "ask ?thing about the joke")

      (Beat "trace" "trace-paper" orla.id
       "Orla runs a finger along the edge of the sheet without lifting it. The tray was clear enough to hold a small ruler when she came outside. ‘I brought mine from home,’ she says softly. ‘I had it a little while ago, but I can't remember putting it away.’ Asha watches her finger stop at the paper's corner."
       "Orla remembers bringing her ruler outside."
       :after #("joke") :pattern "trace the paper with ?thing")

      (Beat "compare-claims" "compare-claims" bryn.id
       "Bryn opens their satchel a little, then closes it again. ‘I was going to measure something today. I thought my ruler was in here, but I can't feel it.’ They nod toward the covered tray. ‘If there's one under that paper, I might have left it there. Orla might have done the same. I don't want to guess and carry it off.’"
       "Bryn offers a second possible account."
       :after #("trace") :pattern "compare the missing rulers with ?thing")

      (Beat "lift-paper" "lift-paper" asha.id
       "Asha holds one corner while you lift the sheet and lay it on the flat stone. A small blue ruler appears on the tray. Its wood is dull, its edge round, and there is no name or mark on either plain face. ‘Oh,’ Asha says. The joke covered a real ruler. Orla and Bryn both lean closer, but neither reaches for it."
       "The sheet is on the stone and the ruler is uncovered."
       :after #("compare-claims")
       :reveal #(#(paper stone))
       :pattern "lift the paper with ?thing")

      (Beat "test-ruler" "test-ruler" orla.id
       "Orla points without picking the ruler up. ‘Mine is blue wood, small enough for my pocket. It has plain faces and a round edge.’ The ruler on the tray fits her words. Bryn bends to see it too. ‘That fits what I remember of mine as well,’ they say. Orla lets out a breath. The color is a clue, not a name."
       "The visible ruler fits Orla's description, but Bryn is not certain."
       :after #("lift-paper") :pattern "test the ruler with ?thing")

      (Beat "witness" "question-witness" asha.id
       "Asha presses her hands against her coat. ‘I saw you put a ruler on the tray, Orla. I was drawing my boat and I forgot I'd seen you do it.’ She had thought she was covering an empty tray. Orla asks when. ‘Before Bryn came over,’ Asha says. Her mistake has given her joke an answer she did not expect."
       "Asha remembers Orla placing a ruler on the tray earlier."
       :after #("test-ruler") :pattern "question the witness ?thing")

      (Beat "weigh-claims" "weigh-claims" bryn.id
       "Bryn thinks for a moment, one hand on the satchel. ‘I came over after Asha was drawing. I don't remember putting a ruler on that tray.’ They look at Orla. ‘I still need to find mine, but Asha's account fits yours better than mine.’ Orla nods. She is ready to decide what to do, without pretending the blue color proved everything."
       "Bryn accepts that the earlier sighting supports Orla's account."
       :after #("witness") :pattern "weigh the claims with ?thing")

      (Beat "choose-hand" "choose-hand" orla.id
       "Orla considers the open box, then holds out her empty hand beside the tray. ‘I could keep it with me. Asha saw me put a ruler here, and I need mine.’ Bryn agrees that this is a reasonable choice. The ruler is still lying on the tray; Orla waits for you to say whether she should lift it."
       "Orla chose to hold the ruler; it remains on the tray."
       :after #("weigh-claims") :group "ruler-choice"
       :pattern "choose the hand with ?thing")

      (Beat "hand-move" "return-ruler" orla.id
       "You tell Orla to lift the ruler. She picks it up from the tray and closes her fingers around it. The blue wood disappears into her hand; the tray is bare. Bryn watches, then gives a small nod. ‘I'll look for mine again,’ they say. Orla does not put the ruler back in her pocket yet."
       "Orla lifted the ruler and holds it."
       :after #("choose-hand") :reveal #(#(ruler.id orla.id))
       :pattern "return the ruler with ?thing")

      (Beat "hand-measure" "measure-boat" orla.id
       "Orla opens her hand and uses the ruler to measure the drawn boat on Asha's sheet. Asha follows the edge with one finger, careful not to move the paper. ‘That boat is longer than I thought,’ she says. Orla lifts the ruler again and keeps it in her hand. For a moment the joke is just a boat on a sheet."
       "Orla measured the drawn boat and kept the ruler."
       :after #("hand-move") :pattern "measure the boat with ?thing")

      (Beat "hand-end" "finish-hand" orla.id
       "‘I'll keep this with me,’ Orla says. Asha folds her arms, then unfolds them when Orla smiles. Bryn promises to search for their own ruler instead of assuming it was the one on the tray. Orla turns the small ruler in her hand. ‘Next time your boat can carry a note,’ she tells Asha. ‘Not my whole afternoon.’"
       "Orla keeps the ruler in her hand."
       :after #("hand-measure") :pattern "finish the hand plan with ?thing")

      (Beat "choose-box" "choose-box" orla.id
       "Orla studies the open box beside Bryn. ‘We could leave it visible for a little while instead. If Bryn remembers something else, we can talk again before I take it home.’ Bryn likes having that time. Orla points to the box, but the ruler has not moved: it is still on the tray beneath their eyes."
       "Orla chose the open box; the ruler remains on the tray."
       :after #("weigh-claims") :group "ruler-choice"
       :pattern "choose the box with ?thing")

      (Beat "box-move" "settle-ruler" orla.id
       "You point to the open box. Orla lifts the ruler from the tray and lays it flat inside. Its blue face is visible over the low edge, and the tray is bare. Bryn does not close the box or take it away. ‘There,’ Orla says. ‘We can still see exactly which ruler we are talking about.’"
       "Orla moved the ruler into the open box."
       :after #("choose-box") :reveal #(#(ruler.id box))
       :pattern "settle the ruler with ?thing")

      (Beat "box-label" "label-box" asha.id
       "Asha makes a small paper label and sets it beside the ruler in the box. It says, ‘Orla's account; Bryn is still looking.’ Bryn reads it aloud and smiles. ‘That's better than writing that my ruler has gone to sea.’ The label does not cover the ruler. Orla can see the blue wood and the plain face beside it."
       "Asha placed a label beside the ruler."
       :after #("box-move") :reveal #(#(label box))
       :pattern "label the box with ?thing")

      (Beat "box-end" "finish-box" bryn.id
       "Bryn leaves the box open where it is. ‘I'll look for mine, and I'll come back if I remember anything about the tray,’ they say. Orla agrees to leave her ruler there for now. Asha looks at the boat on the stone and gives it a small wave. The blue ruler and her label remain side by side in the box."
       "The ruler and label remain visible in the open box."
       :after #("box-label") :pattern "finish the box plan with ?thing")

      (Beat "joke-words" "ask-joke-words" asha.id
       "‘I drew the boat first,’ Asha says. ‘Then I wrote about the ruler because Orla uses hers for little things. I thought she'd laugh at a ruler going to sea.’ She gives the boat a doubtful look. ‘I didn't know I'd covered a real one.’ Her joke was on the sheet; its surprise was what lay beneath."
       "Asha explains what she meant by the joke."
       :after #("joke") :pattern "ask ?thing about the words")

      (Beat "search-bag" "search-bag" bryn.id
       "Bryn opens their satchel properly and feels through it. A pencil rolls against their hand, but their ruler is not there. ‘I was so sure I'd brought it,’ they say. ‘Now I'm not sure at all.’ They close the satchel again. An empty place in a bag cannot tell them where the ruler was left."
       "Bryn looked through their satchel without finding their ruler."
       :after #("compare-claims") :pattern "search the satchel with ?thing")

      (Beat "ask-hook" "ask-hook" orla.id
       "Orla describes the hook at home where she keeps her pocket ruler. ‘That's where I usually leave it when I've finished measuring,’ she says. ‘Today I brought it outside with me.’ She touches her coat pocket and smiles at its depth. ‘A deep pocket is useful, unless I decide I must have put something in it when I didn't.’"
       "Orla describes the usual hook for her ruler."
       :after #("trace") :pattern "ask ?thing about the hook")

      (Beat "ask-color" "ask-color" bryn.id
       "‘Blue is easy to remember,’ Bryn says, ‘but it isn't a person's name.’ They trace a short line in the air, not touching the ruler. ‘I thought I could tell at a glance. When I stopped to think, I wasn't so certain.’ Their warm voice sounds a little sorry. They would rather correct a guess than keep it."
       "Bryn explains why color did not settle their claim."
       :after #("test-ruler") :pattern "ask ?thing about the color")

      (Beat "ask-tray" "ask-tray" asha.id
       "Asha closes her eyes and tries the earlier moment again. Orla set a ruler down; then Asha bent over her drawing. Bryn arrived after that. ‘I saw the hand and the blue wood,’ she says. ‘I didn't watch the tray every moment after. I can tell you what I saw, not everything that happened.’ Orla thanks her for making that clear."
       "Asha separates her earlier sighting from what she did not watch."
       :after #("witness") :pattern "ask ?thing about the tray")

      (Beat "ask-loan" "ask-loan" orla.id
       "Orla says that when someone wants to borrow her ruler, she would like them to ask her. ‘It's a small thing, and I can lose sight of it quickly,’ she says. She makes a little oval with her fingers. ‘That doesn't mean I won't lend it. It means I'd like to know where it has gone.’ Asha nods at the paper boat."
       "Orla explains that a loan starts with a question."
       :after #("trace") :pattern "ask ?thing about a loan"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {orla.id street.id asha.id street.id bryn.id street.id}
    :props {ruler.id tray tray street.id paper tray stone street.id
            box street.id label None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray standing outside on the public street.")
            paper (Entity "feature" "the boat sheet" #("sheet" "paper")
                    "A sheet with a boat drawn on it and a joke written underneath.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the tray.")
            box (Entity "feature" "the open box" #("box")
                  "A small open box with a low edge.")
            label (Entity "feature" "the paper label" #("label")
                    "A label about Orla's account and Bryn's search.")}
    :details {ruler.id "A small blue wooden ruler with a round edge and two plain faces."}
    :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn")
              ruler.id #("ruler")}
    :fixtures [ruler.id tray paper stone box label]
    :open-holders {tray "on" stone "on" box "in"}
    :holder-covers {tray paper}
    :answers {"where is the ruler" ruler-place
              "where is the paper" paper-place
              "who claims the ruler" claim-state
              "what did asha see" sight-state
              "what is the plan" choice-state
              "what did bryn find" bag-state}
    :village v))

(setv common
  #("ask asha about the joke"
    "trace the paper with orla"
    "compare the missing rulers with bryn"
    "where is the ruler"
    "lift the paper with asha"
    "where is the ruler"
    "test the ruler with orla"
    "question the witness asha"
    "weigh the claims with bryn"))

(setv walkthroughs
  {"hand-end"
   (+ common #("choose the hand with orla"
               "where is the ruler"
               "return the ruler with orla"
               "where is the ruler"
               "measure the boat with orla"
               "finish the hand plan with orla"))
   "box-end"
   (+ common #("choose the box with orla"
               "where is the ruler"
               "settle the ruler with orla"
               "where is the ruler"
               "label the box with asha"
               "finish the box plan with bryn"))})

(setv optional-common
  #("ask asha about the joke"
    "ask asha about the words"
    "trace the paper with orla"
    "ask orla about the hook"
    "ask orla about a loan"
    "compare the missing rulers with bryn"
    "what did bryn find"
    "search the satchel with bryn"
    "what did bryn find"
    "where is the ruler"
    "lift the paper with asha"
    "where is the ruler"
    "test the ruler with orla"
    "ask bryn about the color"
    "question the witness asha"
    "ask asha about the tray"
    "weigh the claims with bryn"))

(setv optional-walkthroughs
  {"hand-end"
   (+ optional-common #("choose the hand with orla"
                        "what is the plan"
                        "where is the ruler"
                        "return the ruler with orla"
                        "where is the ruler"
                        "measure the boat with orla"
                        "finish the hand plan with orla"))
   "box-end"
   (+ optional-common #("choose the box with orla"
                        "what is the plan"
                        "where is the ruler"
                        "settle the ruler with orla"
                        "where is the ruler"
                        "label the box with asha"
                        "finish the box plan with bryn"))})
