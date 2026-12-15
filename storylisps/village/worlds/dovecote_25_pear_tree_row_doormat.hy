"A count in fingers becomes a choice in blue paper."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-25-pear-tree-row-doormat")
      home (v.fact "dovecote-25-pear-tree-row")
      road (v.fact "pear-tree-row")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (= (mat.one "owner") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "stone-arch" (road.targets "joins"))))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (in anna.id (cora.targets "parent"))))
(assert (and (not (mat.allowed? "shift" anna.id))
             (not (mat.allowed? "shift" cora.id))
             (not (mat.allowed? "take" anna.id))))

(setv entry-room road.id
      anchor-facts #("dovecote-25-pear-tree-row-doormat"
                     "dovecote-25-pear-tree-row"
                     "pear-tree-row"
                     "anna-yu"
                     "cora-yu")
      board "blue-count-board"
      paper "blue-count-paper"
      counters "blue-count-stones"
      stand "blue-count-stand"
      tray "blue-count-tray"
      offcut "blue-count-offcut")

(defn paper-place [w]
  (at-item w paper))

(defn stones-place [w]
  (at-item w counters True))

(defn offcut-place [w]
  (at-item w offcut))

(defn count-state [w]
  (cond
    (in "correct-count" w.story)
    "Four hand placements made sixteen finger marks. Cora's count was right for fingers, not hands."
    (in "count-marks" w.story)
    "There are four groups of four marks. Cora is still calling the sixteen marks hands."
    (in "replay-count" w.story)
    "The stones show the four places where Cora put her hand. The marks have not been counted again."
    (in "hear-count" w.story)
    "Cora said sixteen hands. Her four groups of marks are still waiting on the board."
    True
    "Cora has said the mat is sixteen hands across, but you haven't heard how she counted."))

(defn promise-state [w]
  (cond
    (in "choose-oval" w.story)
    "Cora chose an oval. She agreed that you could tear her sheet for it."
    (in "choose-stand" w.story)
    "Cora chose a folded stand. She agreed that you could fold her sheet, not tear it."
    (in "remember-promise" w.story)
    "Anna promised not to cut Cora's blue sheet before Cora chose what to make. Cora hasn't chosen yet."
    True
    "You haven't heard what Anna promised about Cora's blue sheet."))

(defn making-state [w]
  (cond
    (in "display-fold" w.story)
    "The folded blue paper stands on the shallow tray."
    (in "fold-paper" w.story)
    "The blue sheet is folded on the board; it hasn't been moved to the tray."
    (in "display-oval" w.story)
    "The torn blue oval is on the wooden stand. Its offcut is on the board."
    (in "tear-oval" w.story)
    "The blue oval and its offcut are on the board."
    (in "choose-stand" w.story)
    "Cora chose a folded stand. The sheet hasn't been folded yet."
    (in "choose-oval" w.story)
    "Cora chose an oval. The sheet hasn't been torn yet."
    True
    "The blue sheet is whole. Cora hasn't chosen what to make."))

(setv story-type
  (connected-story
    "Cora's Sixteen Hands"
    road.id
    "‘Sixteen hands!’ Cora says, and Anna nearly drops the blue paper. Cora means the width of the oval doormat at home, but sixteen hands would make a mat wide enough for a crowd. Four groups of little pencil marks wait on a board on Pear Tree Row. Cora wants to know where her count went wrong, and she wants to make something with her blue sheet."
    "Find out how Cora counted, then help her make the thing she chooses."
    {"oval-end" #("blue-oval" "The blue oval stays on the wooden stand, with the offcut on the board.")
     "stand-end" #("blue-stand" "The folded blue paper stays upright on the shallow tray.")}
    #(
      (Beat "hear-count" "hear-count" cora.id
        "Cora puts her hand beside the first group of pencil marks. ‘I put it down four times,’ she says. ‘Then I counted everything I could see. Sixteen hands!’ Anna looks at her own hand, then at the board. ‘That would be a very wide mat,’ she says. Cora's face grows warm. ‘I counted carefully. Please don't rub any of it out.’"
        "Cora described putting her hand down four times and kept her marks."
        :pattern "hear the count from ?thing")

      (Beat "replay-count" "replay-count" board
        "You set four small stones on the board, one beside each group of marks. Cora puts her hand alongside the first stone, then lifts it and puts it beside the next. She does the same for the other two. ‘That's how I went across,’ she says. Anna watches the hand move rather than counting aloud. The stones stay beside the four groups."
        "Four stones now show the four times Cora put her hand down."
        :after #("hear-count")
        :reveal #(#(counters board))
        :pattern "set out the count on ?thing")

      (Beat "count-marks" "count-marks" cora.id
        "Cora touches each pencil mark with one fingertip. ‘Four, eight, twelve, sixteen,’ she says, more quietly now. There are four marks in each group and four groups beside the stones. Anna asks what made each mark. Cora spreads her fingers over one group. Each fingertip reaches a mark, while her thumb rests clear of the pencil line."
        "Cora counted sixteen marks and matched them to her fingers."
        :after #("replay-count")
        :pattern "count the marks with ?thing")

      (Beat "correct-count" "correct-count" anna.id
        "‘Those are fingers, not hands,’ Anna says. She spreads her own hand and counts four fingers, then moves the whole hand once. Cora tries it too and gives a short laugh. ‘I gave each finger a whole hand's name!’ Four hand placements made the sixteen finger marks. Anna leaves the stones and marks in place so Cora can show the difference."
        "Cora found that sixteen finger marks came from four hand placements."
        :after #("count-marks")
        :pattern "sort fingers from hands with ?thing")

      (Beat "remember-promise" "remember-promise" cora.id
        "Cora draws the blue sheet close to her marks without moving it from the board. ‘You said I could choose first,’ she tells Anna. Anna's hand stops above the paper. ‘I did. I promised I wouldn't cut it before you chose what to make.’ Cora looks at you too. ‘Please wait for my choice. I only have this one blue sheet here.’"
        "Anna remembered her promise to let Cora choose before the sheet is cut."
        :after #("correct-count")
        :pattern "hear the promise from ?thing")

      (Beat "compare-ideas" "compare-ideas" board
        "You trace an oval in the air above the blue sheet, then bring your hands together to show a fold. Cora leans over the board. An oval could go on Anna's wooden stand; a folded shape could stand on the shallow tray. ‘The oval would leave a piece,’ Cora says. ‘The fold wouldn't.’ She looks from one support to the other without touching the sheet."
        "Cora compared tearing an oval with folding the whole sheet."
        :after #("remember-promise")
        :pattern "show the two ideas on ?thing")

      (Beat "ready-choice" "ready-choice" anna.id
        "Anna turns the wooden stand so Cora can see its broad edge. ‘I'd like to see the oval,’ she says, ‘but I can wait.’ Cora taps the shallow tray. ‘I like things that stand up by themselves.’ You can help with either idea once Cora has chosen. For now the blue sheet lies whole, with the pencil marks and stones beside it."
        "Anna and Cora said they wanted different things; the sheet remains whole."
        :after #("compare-ideas")
        :pattern "weigh the ideas with ?thing")

      (Beat "choose-oval" "choose-oval" cora.id
        "Cora looks at the four groups once more. ‘An oval, please. I want Anna to see the shape I was thinking about.’ She asks you to tear the sheet, and asks Anna to hold the stand ready. Anna smiles, but keeps her hands away from the paper. The sheet is still whole on the board; choosing a shape hasn't made it yet."
        "Cora chose an oval and agreed to the sheet being torn."
        :after #("ready-choice")
        :group "blue-choice"
        :pattern "choose an oval with ?thing")

      (Beat "tear-oval" "tear-oval" paper
        "You tear slowly around the blue sheet while Cora turns the board a little. The edge comes out uneven, but the middle is plainly oval. A long blue offcut separates from it and falls beside the stones. ‘That bit looks like a little river,’ Cora says. The oval and the offcut are both on the board; neither has gone onto the stand yet."
        "The sheet became an oval and a separate offcut on the board."
        :after #("choose-oval")
        :reveal #(#(offcut board))
        :pattern "tear the oval from ?thing")

      (Beat "display-oval" "display-oval" paper
        "You lift the blue oval from the board and set it on the wooden stand. Cora presses one end into the little slot in the stand, and it stays there facing the street. A breeze moves its uneven edge. The long offcut remains beside the stones. Anna steps back to see the shape and leaves Cora room to look at it from the other side."
        "The blue oval moved from the board to the wooden stand."
        :after #("tear-oval")
        :reveal #(#(paper stand))
        :pattern "set the oval upright with ?thing")

      (Beat "oval-end" "finish-oval" anna.id
        "Anna puts one finger near the oval without flattening its edge. ‘It's not the same size as the mat,’ she says, ‘but I know which shape you mean.’ Cora points to the offcut and asks if she can keep that too. ‘Of course,’ Anna says. Cora leaves both pieces where they are for now and holds up four fingers with a smile."
        "Anna saw Cora's blue oval; Cora kept the offcut."
        :after #("display-oval")
        :pattern "finish the oval with ?thing")

      (Beat "choose-stand" "choose-stand" cora.id
        "Cora sets a fingertip beside the shallow tray. ‘The fold, please. I want to see it stand by itself.’ She asks you to fold the blue sheet, but not to tear it. Anna nods and turns the tray so the flat part faces you. The sheet is still whole and flat on the board; Cora's choice hasn't folded or moved it."
        "Cora chose a fold and agreed to folding, not tearing, the sheet."
        :after #("ready-choice")
        :group "blue-choice"
        :pattern "choose a fold with ?thing")

      (Beat "fold-paper" "fold-paper" paper
        "You bring the two long edges of the blue sheet together and press the fold with your palm. Cora holds one corner steady and then opens the sides just a little. The paper makes a low tent on the board. ‘It can have two feet,’ she says. No piece has been torn off, and the folded sheet hasn't gone onto the tray yet."
        "The whole blue sheet was folded on the board."
        :after #("choose-stand")
        :pattern "fold the blue sheet with ?thing")

      (Beat "display-fold" "display-fold" paper
        "You lift the folded sheet by its top and place its two edges on the shallow tray. At first it leans. Cora spreads the edges a little farther apart, and the blue paper stands without either of you holding it. Anna looks through the small space underneath. The board still holds the stones and pencil marks, but not the blue sheet."
        "The folded sheet moved from the board to the tray and stands there."
        :after #("fold-paper")
        :reveal #(#(paper tray))
        :pattern "stand the fold on the tray with ?thing")

      (Beat "stand-end" "finish-stand" cora.id
        "Cora puts her eye level with the tray. ‘It has a little room under it,’ she says, and looks at Anna through the fold. Anna looks back from the other side. ‘I wanted an oval, but I like your two feet.’ Cora laughs and leaves the paper standing. She raises her hand once, then counts its four fingers without calling them four hands."
        "Cora's folded sheet stands on the tray."
        :after #("display-fold")
        :pattern "finish the fold with ?thing")

      (Beat "ask-memory" "ask-memory" cora.id
        "Cora says she made the pencil marks after looking at the mat at home. ‘I didn't bring it out. I wanted to tell Anna about it when she came outside.’ She remembers putting her hand down and marking her fingers each time. She is describing what she did earlier; she doesn't claim that she can see the mat from the board now."
        "Cora described making the marks earlier, without bringing out the mat."
        :after #("hear-count")
        :pattern "ask ?thing about the marks")

      (Beat "ask-weaving" "ask-weaving" anna.id
        "Anna rubs a finger and thumb together. ‘Coir has a rough feel. It's different from the threads I like to weave.’ She says the mat at home is blue, with a gray edge and a plain face. Cora says blue paper feels much less rough. Anna agrees, and lets Cora feel the paper for herself instead of trying to make the two materials sound alike."
        "Anna described the coir mat and compared it with paper."
        :after #("hear-count")
        :pattern "ask ?thing about the coir")

      (Beat "ask-four" "ask-four" cora.id
        "Cora holds up her hand again. ‘I left my thumb out when I made those marks. Four fingers each time was easier for me to count.’ She puts the thumb behind her palm to show you. ‘I can count all five if I want, but then I'd need different marks.’ Anna says Cora can keep this set just as it is."
        "Cora explained why each hand placement made four marks."
        :after #("count-marks")
        :pattern "ask ?thing about four fingers")

      (Beat "ask-board" "ask-board" anna.id
        "Anna taps the edge of the board, clear of Cora's marks. ‘I brought this out so the paper wouldn't lie on the paving. The stones make the places easy to see.’ Cora says she likes being able to point at a group without covering it with her hand. A little grit catches the light at the edge of the board."
        "Anna explained why the board and stones are useful."
        :after #("replay-count")
        :pattern "ask ?thing about the board")

      (Beat "ask-promise" "ask-promise" anna.id
        "‘Cora had an idea for the sheet before I did,’ Anna says. ‘I promised to let her choose. A promise doesn't tell her what she has to choose, and it doesn't make my idea disappear.’ Cora gives her a quick smile. Anna adds that a fold and a tear are different: one can leave the sheet whole, and the other makes an edge."
        "Anna explained why Cora gets to choose what happens to her sheet."
        :after #("remember-promise")
        :pattern "ask ?thing why the promise matters")

      (Beat "ask-shape" "ask-shape" cora.id
        "Cora draws an oval in the air with her finger. ‘Round at both ends, but longer one way,’ she says. Then she makes a sharp angle with both hands. ‘A fold can make a shape too, though it doesn't look like the mat.’ She is pleased with the difference. Anna tries the two hand shapes and gets the angle backwards, making Cora laugh."
        "Cora described an oval and a folded angle."
        :after #("compare-ideas")
        :pattern "ask ?thing about the shapes")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {anna.id road.id cora.id road.id}
    :props {mat.id home.id
            board road.id
            paper board
            counters None
            stand road.id
            tray road.id
            offcut None}
    :local {board (Entity "feature" "counting board" #("board")
                    "A board with four groups of pencil marks.")
            paper (Entity "feature" "blue paper" #("paper" "sheet")
                    "Cora's blue paper has a smooth surface.")
            counters (Entity "feature" "counting stones" #("stones")
                       "Four small stones used to show the four times Cora put her hand down.")
            stand (Entity "feature" "wooden stand" #("stand")
                    "A small wooden stand with a slot along its top.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray with a flat middle.")
            offcut (Entity "feature" "blue offcut" #("offcut")
                     "A long piece of blue paper.")}
    :fixtures [mat.id board paper counters stand tray offcut]
    :open-holders {board "on" stand "on" tray "on"}
    :aliases {anna.id #("anna") cora.id #("cora") mat.id #("doormat" "mat")}
    :answers {"where is the blue paper" paper-place
              "where are the counting stones" stones-place
              "where is the blue offcut" offcut-place
              "how did cora count" count-state
              "what did anna promise" promise-state
              "what is being made" making-state}
    :village v))

(setv common
  #("hear the count from cora"
    "where are the counting stones"
    "set out the count on counting board"
    "where are the counting stones"
    "count the marks with cora"
    "sort fingers from hands with anna"
    "hear the promise from cora"
    "show the two ideas on counting board"
    "weigh the ideas with anna"))

(setv oval-route
  #("where is the blue paper"
    "choose an oval with cora"
    "where is the blue paper"
    "where is the blue offcut"
    "tear the oval from blue paper"
    "where is the blue offcut"
    "where is the blue paper"
    "set the oval upright with blue paper"
    "where is the blue paper"
    "finish the oval with anna"))

(setv fold-route
  #("where is the blue paper"
    "choose a fold with cora"
    "where is the blue paper"
    "fold the blue sheet with blue paper"
    "where is the blue paper"
    "stand the fold on the tray with blue paper"
    "where is the blue paper"
    "finish the fold with cora"))

(setv walkthroughs
  {"oval-end" (+ common oval-route)
   "stand-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"oval-end"
   (+ #("hear the count from cora"
        "ask cora about the marks"
        "ask anna about the coir"
        "where are the counting stones"
        "set out the count on counting board"
        "where are the counting stones"
        "ask anna about the board"
        "count the marks with cora"
        "ask cora about four fingers"
        "sort fingers from hands with anna"
        "hear the promise from cora"
        "ask anna why the promise matters"
        "show the two ideas on counting board"
        "ask cora about the shapes"
        "weigh the ideas with anna")
      oval-route)
   "stand-end"
   (+ #("hear the count from cora"
        "ask cora about the marks"
        "ask anna about the coir"
        "where are the counting stones"
        "set out the count on counting board"
        "where are the counting stones"
        "ask anna about the board"
        "count the marks with cora"
        "ask cora about four fingers"
        "sort fingers from hands with anna"
        "hear the promise from cora"
        "ask anna why the promise matters"
        "show the two ideas on counting board"
        "ask cora about the shapes"
        "weigh the ideas with anna")
      fold-route)})
