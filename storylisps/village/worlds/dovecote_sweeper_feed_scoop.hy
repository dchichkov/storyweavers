"A picture, a scoop, and a little room for a surprise."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "dovecote-sweeper-feed-scoop")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      sweeper (v.fact "dovecote-sweeper")
      home (v.fact "dovecote-25-pear-tree-row")
      road (v.fact "pear-tree-row")
      tray "scoop-surprise-tray"
      board "scoop-surprise-board"
      picture "scoop-surprise-picture")

(assert (and (= (scoop.one "owner") anna.id)
             (= (scoop.one "used-with") sweeper.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (get scoop.fields "use") "feed")))
(assert (and (scoop.allowed? "lend" anna.id)
             (scoop.allowed? "shift" anna.id)))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get sweeper.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in "stone-arch" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("dovecote-sweeper-feed-scoop" "anna-yu" "cora-yu"
                     "dovecote-sweeper" "dovecote-25-pear-tree-row"
                     "pear-tree-row" "stone-arch"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn picture-place [w]
  (at-item w picture))

(defn loan-state [w]
  (if (in "loan" w.story)
    "Anna agreed that you could set her feed scoop on the clean tray and return it to her. She did not give it away."
    "Anna has not yet agreed to lend her feed scoop for the picture."))

(defn surprise-state [w]
  (cond
    (in "panel-end" w.story)
      "Anna saw Cora's picture of Sweeper in a hat. Cora left the picture on the board."
    (in "hand-end" w.story)
      "Anna saw Cora's picture of Sweeper in a hat. Cora is holding the picture."
    (in "confide" w.story)
      "Cora showed you her picture of Sweeper in a hat. She wants Anna to see it at the end."
    True
      "Cora is trying to keep something from Anna, but she has not yet shown it to you."))

(defn plan-state [w]
  (cond
    (in "panel-end" w.story)
      "The picture is on the board, and Anna has seen it."
    (in "hand-end" w.story)
      "Cora has her picture back, and Anna has seen it."
    (in "ease-fold" w.story)
      "The picture is on the board, with its back toward Anna. Cora has adjusted its fold."
    (in "fix-picture" w.story)
      "The picture is on the board, with its back toward Anna."
    (in "return-scoop" w.story)
      "Anna has her scoop back. You are holding Cora's folded picture."
    (in "hold-picture" w.story)
      "You are holding Cora's folded picture. The scoop is still on the tray."
    (in "choose-panel" w.story)
      "Cora chose the board, but the picture has not been placed on it."
    (in "choose-hand" w.story)
      "Cora chose to keep the picture folded, but she has not passed it to you."
    (in "compare" w.story)
      "Cora can put the picture on the board or let you hold it folded while Anna takes back the scoop."
    True
      "Cora has not yet settled on a way to show Anna the picture."))

(setv story-type
  (connected-story
    "The Scoop and the Secret Hat"
    road.id
    "A tin rattle stops you on Pear Tree Row. Cora is trying to prop a folded sheet against the scoop in Anna's hand. Anna pulls the scoop back before the sheet can settle. Sweeper gives a small cluck beside them. ‘It's for feed,’ Anna says. Cora presses the sheet to her chest. ‘But it's a surprise!’"
    "Help Cora show Anna her surprise without taking Anna's feed scoop for your own."
    {"panel-end" #("picture-on-board" "The picture stays on the board, with the scoop on the tray.")
     "hand-end" #("picture-in-hand" "Cora holds her picture, and Anna has her scoop back.")}
    #(
      (Beat "confide" "confide" cora.id
        "Cora turns her back to Anna and opens one corner of the sheet for you. Sweeper is in the picture, wearing a very large hat. ‘I want Mum to laugh when she sees it,’ Cora whispers. ‘The fold keeps closing, and I thought the scoop could hold it open.’ She folds the corner again before Anna can see."
        "Cora showed you her picture and asked to keep it a surprise."
        :pattern "hear the secret from ?thing")

      (Beat "ask-scoop" "ask-scoop" anna.id
        "Anna holds out the small, dull tin scoop so you can see its round edge, then draws it back. ‘It's Sweeper's feed scoop. I keep it on the shelf at home, and I've just brought it out.’ She smiles at Cora. ‘I don't need to know the surprise yet. I do need to know what you want to do with my scoop.’"
        "Anna explained what the scoop is for."
        :after #("confide") :pattern "ask ?thing about the scoop")

      (Beat "explain-need" "explain-need" cora.id
        "You tell Cora that Anna needs to know how her scoop will be used, not what the picture shows. Cora thinks for a moment. ‘Could it stay by the board, to hold the board steady? No paint, no paper inside it.’ Anna hears that much and nods. Cora keeps the folded side of the sheet toward her."
        "Cora explained the proposed use without telling Anna the surprise."
        :after #("ask-scoop") :pattern "help ?thing explain the need")

      (Beat "loan" "loan" anna.id
        "‘That helps,’ Anna says. She points to a clean tray beside the little board. ‘You may set the scoop on that tray against the board's foot, then give it back to me. Please don't carry it away.’ She keeps the scoop in her hand for now. Cora watches you both, one finger holding the fold shut."
        "Anna agreed to a limited loan of the scoop."
        :after #("explain-need") :pattern "ask ?thing to lend the scoop")

      (Beat "settle-scoop" "settle-scoop" anna.id
        "With Anna's agreement, you take the scoop from her hand and set it on the clean tray, against the foot of the board. The tin gives a light tap. The board stops moving when Cora touches its edge. Anna keeps her hands free and looks away from the folded sheet. ‘Now I know where it is,’ she says."
        "You set Anna's scoop on the tray."
        :after #("loan") :reveal #(#(scoop.id tray))
        :pattern "settle the scoop with ?thing")

      (Beat "compare" "compare" cora.id
        "Cora tests the fold without opening the sheet toward Anna. ‘I could put it on the board, back out, and turn it when she's ready. Or you could hold it folded while she takes the scoop back, then give it to me to show her.’ Anna waits, looking at Sweeper. Cora asks you which plan to try."
        "Cora offered a board plan and a folded picture plan."
        :after #("settle-scoop") :pattern "compare the plans with ?thing")

      (Beat "choose-panel" "choose-panel" cora.id
        "You suggest the board. Cora presses the sheet flat between her palms and nods. ‘Then Mum can see the whole hat at once.’ Anna stays turned toward Sweeper while Cora gets ready. The picture is still in Cora's hands; choosing the board has not put it there. The scoop rests on the tray by the board."
        "Cora chose to use the board."
        :after #("compare") :group "picture-choice"
        :pattern "choose the board with ?thing")

      (Beat "fix-picture" "fix-picture" cora.id
        "Cora passes you the folded picture, and together you place it on the board with its plain back toward Anna. The board shifts a little, then stops against the scoop. ‘I thought it would stand without anything,’ Cora admits. ‘It didn't.’ She holds the paper's edge until you have it set, then lets go."
        "You and Cora placed the picture on the board."
        :after #("choose-panel") :reveal #(#(picture board))
        :pattern "place the picture with ?thing")

      (Beat "ease-fold" "ease-fold" cora.id
        "Cora eases the fold from her side of the board. The paper makes a soft crackle, but its plain back still faces Anna. ‘The hat was almost in two pieces,’ she says and grins at the line down the middle. You hold the board steady while she smooths the edge. The scoop remains on the tray."
        "Cora adjusted the fold while keeping the drawing from Anna."
        :after #("fix-picture") :pattern "smooth the fold with ?thing")

      (Beat "panel-end" "panel-end" anna.id
        "At Cora's signal, you invite Anna to step around the board. She sees Sweeper under a hat wider than its body and gives the laugh Cora hoped for. Sweeper takes a slow step beside her. Cora leaves the picture on the board for Anna to see, while the scoop stays on the tray against its foot."
        "Anna saw the picture on the board."
        :after #("ease-fold") :pattern "show the board to ?thing")

      (Beat "choose-hand" "choose-hand" cora.id
        "You suggest keeping the picture folded until Anna has her scoop back. Cora nods. ‘Then I can hold it up myself. Will you keep it for a moment while I help Mum?’ She has not passed the sheet to you yet. Anna waits beside Sweeper, with the scoop still on its tray."
        "Cora chose to show the folded picture from her own hands."
        :after #("compare") :group "picture-choice"
        :pattern "choose the folded sheet with ?thing")

      (Beat "hold-picture" "hold-picture" cora.id
        "Cora slips the folded picture into your hands, with the drawing on the inside. ‘Don't open it yet,’ she says, and gives Anna a quick smile. The sheet is light, but the fold wants to spring apart. You keep its edges together while Cora moves to the tray. Anna has not taken the scoop back yet."
        "Cora passed the folded picture to you."
        :after #("choose-hand") :reveal #(#(picture "pack"))
        :pattern "hold the sheet for ?thing")

      (Beat "return-scoop" "return-scoop" anna.id
        "Cora points out the scoop on the tray. You keep the folded picture in one hand while Anna lifts her scoop with the other. The board gives a little wobble without it. Cora catches the board and laughs. ‘I thought that foot was heavier!’ Anna holds the scoop and waits for Cora to be ready."
        "Anna lifted her scoop from the tray."
        :after #("hold-picture") :carry #(picture)
        :reveal #(#(scoop.id anna.id))
        :pattern "return the scoop to ?thing")

      (Beat "hand-end" "hand-end" cora.id
        "You give the folded picture back to Cora. She opens it with both hands and holds it up to Anna: Sweeper wears a hat wider than its body. Anna laughs, and Cora laughs too. The fold runs right down the hat, but the whole picture can be seen. Cora keeps holding it; Anna keeps her scoop."
        "Cora took back and showed her picture."
        :after #("return-scoop") :carry #(picture)
        :reveal #(#(picture cora.id))
        :pattern "give the picture to ?thing")

      (Beat "hat-detail" "hat-detail" cora.id
        "Cora whispers that she drew the hat far too small the first time. ‘Sweeper looked as if it had an acorn on its head.’ She made the next hat much wider, then folded the paper before Anna could see. She asks you not to tell Anna what is in the drawing before she shows it herself."
        "Cora described how she drew the hat."
        :after #("compare") :pattern "ask ?thing about the hat")

      (Beat "tin-detail" "tin-detail" anna.id
        "Anna remembers the little tap when the scoop met the tray. ‘I was worried Cora wanted to put something in it,’ she says. ‘Once she told me she only wanted to steady the board, I could decide.’ She speaks quietly, so Cora can keep the drawing a surprise. She asks you not to describe it yet."
        "Anna explained why the proposed use mattered to her."
        :after #("settle-scoop") :pattern "ask ?thing about the tap")

      (Beat "hen-detail" "hen-detail" cora.id
        "Cora tells you that Sweeper heard the tin rattle when Anna drew the scoop away. ‘It took one step and looked at us,’ she says. ‘I thought it might want to see my picture too.’ She gives a small cluck of her own, then puts a hand over her mouth to stop a laugh."
        "Cora recalled Sweeper's step when the scoop rattled."
        :after #("compare") :pattern "ask ?thing about the rattle")
      )
    :rooms [road.id "stone-arch" home.id]
    :closed [home.id]
    :cast {anna.id road.id cora.id road.id sweeper.id road.id}
    :props {scoop.id anna.id picture cora.id tray road.id board road.id}
    :local {picture (Entity "item" "the picture" #("picture" "sheet" "paper")
                            "A folded sheet of paper.")
            tray (Entity "feature" "the clean tray" #("tray")
                         "A clean tray beside the foot of the board.")
            board (Entity "feature" "the picture board" #("board")
                          "A little board with a foot and a place for a sheet.")}
    :details {scoop.id "A small, light tin scoop with a round edge and a dull finish."
              sweeper.id "Sweeper is a small hen with tan and gray feathers."}
    :aliases {anna.id #("anna") cora.id #("cora") sweeper.id #("sweeper")
              scoop.id #("scoop" "feed scoop")}
    :fixtures [scoop.id picture tray board sweeper.id]
    :open-holders {tray "on" board "on"}
    :answers {"where is the scoop" scoop-place
              "where is the picture" picture-place
              "what did anna agree" loan-state
              "what is coras surprise" surprise-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("hear the secret from cora"
    "ask anna about the scoop"
    "help cora explain the need"
    "ask anna to lend the scoop"
    "settle the scoop with anna"
    "compare the plans with cora"))

(setv panel-route
  #("choose the board with cora"
    "place the picture with cora"
    "smooth the fold with cora"
    "show the board to anna"))

(setv hand-route
  #("choose the folded sheet with cora"
    "hold the sheet for cora"
    "return the scoop to anna"
    "give the picture to cora"))

(setv walkthroughs
  {"panel-end" (+ common panel-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"panel-end" (+ common
                  #("ask cora about the hat" "ask anna about the tap"
                    "ask cora about the rattle")
                  panel-route)
   "hand-end" (+ common
                 #("ask anna about the tap" "ask cora about the rattle"
                   "ask cora about the hat")
                 hand-route)})
