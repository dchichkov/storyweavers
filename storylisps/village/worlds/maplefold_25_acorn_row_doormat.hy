"Sid's notice and the tan oval."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-25-acorn-row-doormat")
      home (v.fact "maplefold-25-acorn-row")
      street (v.fact "acorn-row")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      moss (v.fact "moss-dan")
      board "acorn-rumor-board"
      tray "acorn-rumor-tray"
      notice "acorn-rumor-notice"
      sample "acorn-rumor-sample"
      card "acorn-rumor-card")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "kept-at") home.id))
(assert (not (mat.allowed? "shift" lise.id)))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in sid.id (home.targets "residents"))
             (in lise.id (home.targets "residents"))))

(setv entry-room street.id
      anchor-facts #("maplefold-25-acorn-row-doormat"
                     "maplefold-25-acorn-row"
                     "acorn-row"
                     "lise-clay"
                     "sid-clay"
                     "moss-dan"))

(defn mat-state [w]
  (cond
    (in "lise-check" w.story)
      "Lise went inside and saw the doormat in its place. She has come back out; you cannot see it from here."
    (in "lise-account" w.story)
      "Lise saw the doormat inside before she came out. That was earlier, not a view of it now."
    True
      "The doormat belongs at 25 Acorn Row. It is inside, out of sight from the street."))

(defn moss-state [w]
  (if (in "moss-account" w.story)
    "Moss saw the tan paper oval they were carrying. They did not see anyone take the doormat."
    "Moss has not yet told you what they saw."))

(defn sid-state [w]
  (cond
    (in "practice-words" w.story)
      "Sid has told Moss and Lise that he guessed about the mat and was wrong to say Moss saw it taken."
    (in "sid-source" w.story)
      "Sid heard Moss mention a tan oval and guessed it was the mat. He then said Moss saw the mat taken."
    (in "sid-alarm" w.story)
      "Sid has repeated that Moss saw the mat taken. You do not yet know how he reached that story."
    True
      "Sid has called out that Moss saw the mat carried away."))

(defn notice-state [w]
  (+ (at-item w notice)
     (cond
       (in "swap-card" w.story)
         " Sid has the old question; the drawing has taken its place."
       (in "fold-notice" w.story)
         " Sid folded the old question after speaking to Moss and Lise."
       (in "post-claim" w.story)
         " Its question about the mat can be read from the street."
       True
         " Sid has written a question on it, but has not posted it.")))

(defn card-state [w]
  (+ (at-item w card)
     (if (in "draw-card" w.story)
       " It has a drawing of Moss's paper oval and words about what Lise checked."
       " It is blank.")))

(defn choice-state [w]
  (cond
    (in "choose-picture" w.story)
      "Sid chose a drawing and a written correction. Choosing did not move the notice."
    (in "choose-words" w.story)
      "Moss and Sid chose to speak the correction. Choosing did not move the notice."
    True
      "No way of correcting the notice has been chosen."))

(defn things-state [w]
  (+ (notice-state w) " " (card-state w) " " (at-item w sample)))

(setv story-type
  (connected-story
    "Sid's Notice and the Tan Oval"
    street.id
    "‘Moss saw our mat carried away!’ Sid calls across Acorn Row. He has a paper question in one hand and a small notice board by the curb. Lise has just come out of 25 Acorn Row; Moss is nearby with a tan paper oval. Sid wants to alert people, but Moss looks surprised. The doormat is inside the family home, not in view from the street."
    "Find out what each person knows, then help Sid deal with the notice."
    {"picture-end" #("drawn-correction"
                     "The drawing stays on the board, and Sid keeps the old notice.")
     "words-end" #("spoken-correction"
                   "Sid keeps the folded notice; the board has no new paper on it.")}
    #(
      (Beat "sid-alarm" "hear-alarm" sid.id
        "Sid holds out a small notice. In thick pencil he has written, ‘MAT TAKEN?’ His curls bob as he points toward Moss. ‘They said there was a tan oval at our door. Then it was gone. I told you they saw our mat carried away.’ Lise stops beside him. ‘Did Moss actually say that?’ she asks. Sid opens his mouth, then looks at the paper."
        "Sid repeated a claim about what Moss saw."
        :pattern "hear the news from ?thing")

      (Beat "post-claim" "post-question" sid.id
        "Sid pushes the notice onto his little board. ‘If someone has it, they might bring it back,’ he says. The paper lifts at one corner in the breeze, but the question is easy to read. Moss turns at the sound of their name and comes closer. Lise frowns at the board. She has not said that anything is missing."
        "Sid posted his question before checking the story."
        :after #("sid-alarm")
        :reveal #(#(notice board))
        :pattern "help ?thing post the question")

      (Beat "moss-account" "hear-moss" moss.id
        "‘I saw my own paper,’ Moss says. They take a tan oval from their satchel and lay it on the street tray. ‘I was carrying this past your door, Sid. I said there was a tan oval at the door. I meant this one, in my hand.’ They tap its edge. ‘I didn't see anyone carry your mat away.’"
        "Moss showed the paper oval and said they had not seen the mat taken."
        :after #("post-claim")
        :reveal #(#(sample tray))
        :pattern "hear what ?thing actually saw")

      (Beat "lise-account" "hear-lise" lise.id
        "Lise speaks in a low voice. ‘Before I came out, I saw our coir mat on the floor inside. It was where it belongs.’ She glances toward the house, then back at Sid. ‘That was before I came outside. I can't see it from here now.’ Sid presses a fingertip against the board, holding down the corner of his notice."
        "Lise described seeing the mat earlier, inside."
        :after #("moss-account")
        :pattern "hear when ?thing saw the mat")

      (Beat "sid-source" "trace-rumor" sid.id
        "Sid looks from Moss's paper to his notice. ‘You said “tan oval at the door.” I thought you meant our mat. Then you walked on, and the oval went with you.’ His voice gets quieter. ‘I told the visitor you'd seen someone take the mat. You didn't say that. I made the rest up because I thought I knew.’ Moss nods once."
        "Sid found that his claim came from a mistaken guess."
        :after #("lise-account")
        :pattern "trace the story with ?thing")

      (Beat "lise-check" "check-inside" lise.id
        "‘I'll see it for myself,’ Lise says. She goes back into her home while you, Sid and Moss wait on Acorn Row. A moment later she returns with a little smile. ‘The mat is on the floor, just where I left it.’ Sid lets out a breath. Moss picks a bit of pencil from the tray. Nobody has moved the mat."
        "Lise checked inside and returned; the mat was in place."
        :after #("sid-source")
        :pattern "ask ?thing to check inside")

      (Beat "compare" "compare-ovals" lise.id
        "You and Lise compare Moss's paper with her description of the mat. The paper is thin and bends; the mat is coir, with a gray trim. Both are tan and oval, but that outline alone could not tell Sid what had been carried. ‘And my check tells us where the mat was just now,’ Lise says. Sid looks at his posted question again."
        "Lise compared the oval shapes with the latest check."
        :after #("lise-check")
        :pattern "compare the ovals with ?thing")

      (Beat "choose-picture" "choose-drawing" sid.id
        "Sid picks up the pencil, then offers it to you. ‘Could we draw what Moss had and write what Lise found? Someone who reads the board could see both.’ Moss likes the idea of showing the thin paper beside a few clear words. The old notice is still on the board, and the card on the tray is still blank."
        "Sid chose a drawn correction without moving the notice."
        :after #("compare") :group "correction-choice"
        :pattern "choose a drawing with ?thing")

      (Beat "draw-card" "draw-correction" card
        "You draw Moss's oval on the card, with a little curl at one edge to show how the paper bends. Beside it you write, ‘Moss carried paper. Lise checked: the mat was inside.’ Sid reads the words aloud, slowly. ‘That says who knows each part,’ he says. The card stays on the tray while he reads it again."
        "The card now has a drawing and a checked correction."
        :after #("choose-picture")
        :pattern "draw the correction on ?thing")

      (Beat "swap-card" "replace-notice" sid.id
        "At Sid's nod, you lift the question from the board and hand it to him. You place the drawn card where the question was. Moss smooths one edge with a fingertip; the curl in your drawing is still visible. Sid folds the old paper once and holds it. ‘That looks less like a call to search for a mat,’ he says."
        "The corrected drawing replaced the notice on the board."
        :after #("draw-card")
        :reveal #(#(notice sid.id) #(card board))
        :pattern "replace the question with ?thing")

      (Beat "picture-end" "finish-drawing" lise.id
        "Lise reads the card from the curb. ‘Good. It doesn't ask anyone to find a missing mat.’ She points to the small paper curl and smiles at Moss. Sid holds his folded question against his coat, where it can't be read as a warning. A breeze moves the new card, and Moss presses its corner back against the board."
        "The drawn correction remains visible."
        :after #("swap-card")
        :pattern "finish the drawing with ?thing")

      (Beat "choose-words" "choose-speaking" moss.id
        "Moss touches the edge of Sid's notice. ‘You told us and the visitor. We can all hear you put it right, if you want.’ Sid takes a breath. He would rather speak than make a new sign, though he wants help finding the words. Lise waits beside the board. The notice is still posted; nobody has folded it yet."
        "Sid chose a spoken correction without moving the notice."
        :after #("compare") :group "correction-choice"
        :pattern "choose to speak with ?thing")

      (Beat "practice-words" "speak-correction" sid.id
        "You help Sid find a short way to say it. He faces Moss and Lise. ‘I said Moss saw our mat taken. They didn't. I heard about a paper oval and guessed. Lise checked, and the mat was inside.’ Moss answers, ‘That's what I heard too.’ Sid tries the words once more, without lowering his voice, while you listen."
        "Sid corrected his claim aloud to the people present."
        :after #("choose-words")
        :pattern "practice the correction with ?thing")

      (Beat "fold-notice" "fold-question" sid.id
        "Sid reaches for the notice and you hold the board steady. He pulls the paper free, folds the question inward and slips it into his pocket. A pale mark is left where the paper had been. ‘I don't want someone to read only the old part,’ he says. The board is bare; Moss's paper oval is still on the tray."
        "Sid removed the old notice and put it in his pocket."
        :after #("practice-words")
        :reveal #(#(notice sid.id))
        :pattern "fold the question with ?thing")

      (Beat "words-end" "finish-speaking" moss.id
        "Moss looks at the bare board, then at Sid. ‘I can tell the difference between what I said and what you thought I meant now.’ Sid gives a quick smile, looking uncomfortable. ‘I'll ask next time before I make a notice.’ Lise taps the board lightly. The pencil question is folded away, and the people who heard Sid have heard his correction."
        "Sid's spoken correction stands and the notice is folded away."
        :after #("fold-notice")
        :pattern "finish the conversation with ?thing")

      (Beat "sid-wish" "ask-sid-wish" sid.id
        "‘I don't like the idea of someone coming home and finding a thing gone,’ Sid says. ‘I wanted to do something before it got late.’ He rubs a pencil mark from his thumb onto his trouser leg. ‘Making a question seemed better than doing nothing. I didn't think enough about what I was asking other people to believe.’"
        "Sid explained why he wanted to act quickly."
        :after #("sid-alarm")
        :pattern "ask ?thing why he hurried")

      (Beat "moss-paper" "ask-paper" moss.id
        "Moss explains that the tan oval is a paper shape for a garden plan. ‘I wanted to see how much space an oval would take on my drawing. It's only paper, not a small mat.’ They pinch the air to show how its edge bends. ‘When I spoke near Sid's door, I didn't think my words sounded like a report about his home.’"
        "Moss explained the paper shape and their earlier words."
        :after #("moss-account")
        :pattern "ask ?thing about the paper shape")

      (Beat "lise-mat" "ask-mat" lise.id
        "‘Coir,’ Lise says, rubbing her palms together as if feeling the rough surface. ‘Ours is tan, with a gray edge, and oval all the way around. There isn't a picture on its face.’ She does not point into the house or ask you to follow her. ‘The shape is useful to know, but it wasn't enough to identify what Moss carried.’"
        "Lise described what she knew about the doormat."
        :after #("lise-account")
        :pattern "ask ?thing to describe the mat")

      (Beat "sid-question" "ask-question" sid.id
        "Sid remembers pressing the notice onto the board. ‘I wrote a question, not a sentence saying it was gone. But I put it up because I thought the answer was yes.’ He looks down at his hands. ‘A person reading that could start looking for it without knowing why I asked. I didn't mean to send anyone on a search for nothing.’"
        "Sid considered what his posted question could suggest."
        :after #("post-claim")
        :pattern "ask ?thing about his question")

      (Beat "moss-words" "ask-moss-words" moss.id
        "‘At the door’ sounded clear enough to Moss when they said it. ‘I knew I had the paper in my hand,’ they say. ‘Sid couldn't see what I meant just by hearing those words.’ Moss pauses. ‘I can tell you what I carried. Lise can tell you what she saw inside. Neither of those is the same as seeing a mat taken.’"
        "Moss separated their words from Sid's guess."
        :after #("sid-source")
        :pattern "ask ?thing about those words")

      (Beat "lise-work" "ask-lise-work" lise.id
        "Lise holds her hands apart, then brings them a little closer. ‘At the woodshop I measure a piece before I say it'll fit. A shape I remember is a useful start, but it isn't a measurement.’ She smiles at Sid. ‘You can have a good guess and still need another look.’ Sid asks whether she ever gets a guess wrong. ‘Often enough,’ she says."
        "Lise described how she checks a remembered shape."
        :pattern "ask ?thing about her work")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {lise.id street.id sid.id street.id moss.id street.id}
    :props {mat.id home.id
            board street.id
            tray street.id
            notice sid.id
            sample moss.id
            card tray}
    :local {board (Entity "feature" "notice board" #("board")
                          "Sid's small board stands by the curb.")
            tray (Entity "feature" "street tray" #("tray")
                         "A shallow tray beside Sid's board holds paper and a pencil.")
            notice (Entity "feature" "question notice" #("notice" "question")
                           "A small paper notice with Sid's question about the mat.")
            sample (Entity "feature" "paper oval" #("oval" "paper")
                           "A thin tan paper shape with an edge that bends.")
            card (Entity "feature" "drawing card" #("card")
                         "A small card with room for a drawing and a few words.")}
    :fixtures [mat.id board tray notice sample card]
    :open-holders {board "on" tray "on"}
    :aliases {lise.id #("lise")
              sid.id #("sid")
              moss.id #("moss")
              mat.id #("doormat" "mat")}
    :answers {"where is the doormat" mat-state
              "what did moss see" moss-state
              "what did sid say" sid-state
              "where is the notice" notice-state
              "what is on the card" card-state
              "what was chosen" choice-state
              "where are the things" things-state}
    :village v))

(setv q "where are the things"
      common #("hear the news from sid"
               q
               "help sid post the question"
               q
               "hear what moss actually saw"
               q
               "hear when lise saw the mat"
               "trace the story with sid"
               "ask lise to check inside"
               "compare the ovals with lise"
               q)
      drawing-route #("choose a drawing with sid"
                      q
                      "draw the correction on card"
                      q
                      "replace the question with sid"
                      q
                      "finish the drawing with lise")
      speaking-route #("choose to speak with moss"
                       q
                       "practice the correction with sid"
                       "fold the question with sid"
                       q
                       "finish the conversation with moss"))

(setv walkthroughs
  {"picture-end" (+ common drawing-route)
   "words-end" (+ common speaking-route)})

(setv optional-walkthroughs
  {"picture-end"
    (+ common #("ask sid why he hurried"
                "ask moss about the paper shape"
                "ask lise to describe the mat"
                "ask sid about his question"
                "ask moss about those words"
                "ask lise about her work")
       drawing-route)
   "words-end"
    (+ common #("ask lise about her work"
                "ask moss about those words"
                "ask sid about his question"
                "ask lise to describe the mat"
                "ask moss about the paper shape"
                "ask sid why he hurried")
       speaking-route)})
