"An interrupted game outside the Market Repair Shed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "market-repair-shed-finished-rack-rack-peg")
      shed (v.fact "market-repair-shed")
      rack (v.fact "market-repair-shed-finished-rack")
      street (v.fact "market-walk")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss"))

(assert (= (peg.attribute "base") "wood"))
(assert (and (= (peg.one "owner") shed.id)
             (= (peg.one "kept-at") rack.id)))
(assert (and (peg.allowed? "shift" enzo.id)
             (peg.allowed? "lend" enzo.id)))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))
(assert (and (= (get shed.fields "access") "staff")
             (= (get rack.fields "access") "staff")
             (= (street.attribute "access") "open")
             (in "east-avenue" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("market-repair-shed-finished-rack-rack-peg"
                     "market-repair-shed"
                     "market-repair-shed-finished-rack"
                     "market-walk"
                     "enzo-lane"
                     "ciro-lane"
                     "reem-moss")
      board "turn-game-board"
      strip "turn-game-strip"
      counter "turn-game-counter"
      rim "turn-game-rim"
      arch "turn-game-arch"
      star "turn-game-star"
      ledge "turn-game-ledge")

(defn things-place [w]
  (+ (at-item w strip) " " (at-item w peg.id) " " (at-item w counter)))

(defn turn-state [w]
  (cond
    (in "reconstruct" w.story)
      "Ciro's turn was interrupted. Reem had passed the turn to him before the gust."
    (and (in "enzo-saw" w.story) (in "ciro-saw" w.story))
      "Enzo saw Ciro start to move; Ciro remembers Reem passing him the turn. Reem has not yet answered them."
    (in "ciro-saw" w.story)
      "Ciro remembers Reem passing him the turn. Reem has not yet answered him."
    (in "enzo-saw" w.story)
      "Enzo saw Ciro start to move, but the players have not yet settled whose turn it was."
    (in "reem-claim" w.story)
      "Reem thinks it was her turn. Ciro is not sure that her move belongs there."
    True
      "The players have not yet worked out whose turn the gust interrupted."))

(defn strip-state [w]
  (cond
    (in "save-strip" w.story)
      (+ "Enzo picked up the paper strip when the wind caught it. "
         (at-item w strip)
         " The arrow was visible before he picked it up.")
    (in "read-strip" w.story)
      "You saw the chalk arrow point toward Ciro's side. The strip is still on the board."
    True
      "A paper strip lies on the board. Its chalk arrow is visible for now."))

(defn plan-state [w]
  (cond
    (in "reset-end" w.story)
      "Reem chose to return the counter before Ciro played. His move now ends at the arch."
    (in "stay-end" w.story)
      "Reem chose to leave her mistaken move in place. Ciro's move now ends at the star."
    (in "reset-play" w.story)
      "Reem chose a return, and Ciro has moved the counter to the arch."
    (in "stay-play" w.story)
      "Reem chose to leave the counter where she moved it, and Ciro has moved it to the star."
    (in "return-counter" w.story)
      "Reem returned the counter to the board. Ciro has not played his move yet."
    (in "shift-peg" w.story)
      "Enzo shifted the peg to the ledge. Ciro has not played his move yet."
    (in "choose-reset" w.story)
      "Reem chose to return the counter, but it is still at the rim."
    (in "choose-stay" w.story)
      "Reem chose to leave the counter at the rim. She has not moved it again."
    (in "discuss-resume" w.story)
      "Ciro has invited Reem to choose how they resume. She has not chosen yet."
    True
      "The players have not yet agreed how to resume."))

(defn reem-memory [w]
  (cond
    (in "reconstruct" w.story)
      "Reem now accepts that it was Ciro's turn. Earlier, she thought the counter's position was the end of his move."
    (in "reem-claim" w.story)
      "Reem saw the counter near the edge before the gust and thought Ciro had finished."
    True
      "Reem has not yet explained what she saw."))

(setv story-type
  (connected-story
    "Ciro's Turn in the Wind"
    street.id
    "A gust snaps a paper strip against a little game board on Market Walk. Ciro reaches for it, but Reem catches his wrist before he can move the counter. ‘Wait. Wasn't it my turn?’ Enzo stands beside them with a wooden peg in his hand. The chalk arrow on the strip is still visible, though the paper is lifting at one end."
    "Work out whose turn the wind interrupted, then help the players resume."
    {"reset-end" #("turn-from-the-start"
                    "The counter rests at the arch, and Reem reaches across the board for her next turn.")
     "stay-end" #("turn-from-the-rim"
                   "The counter rests at the star, with the peg out on the ledge.")}

    #((Beat "notice" "notice-game" ciro.id
       "Ciro lets his hand fall away from the counter. ‘I was doing something when the paper lifted,’ he says quietly. ‘I thought I was about to move, but Reem was looking at the other side.’ He points to the chalk arrow on the loose strip. The wind lifts its corner again; there may not be much time to read it on the board."
       "Ciro noticed the arrow and the interrupted move."
       :pattern "ask ?thing about the interrupted game")

      (Beat "read-strip" "read-arrow" strip
       "You lean close before the paper lifts again. A chalk arrow points across the board toward Ciro's side. Beside it is a small line where the paper was folded. Ciro nods. ‘We point it at the person whose turn it is.’ Reem bends to look too, but the strip is already beginning to flutter against the counter."
       "The visitor read the arrow while the strip was visible."
       :after #("notice") :pattern "read ?thing closely")

      (Beat "save-strip" "save-paper" enzo.id
       "‘I'll catch it,’ Enzo says. He picks up the strip as it flutters and holds it in his hand. With his other hand he sets the wooden peg on the board so it will not roll away. The arrow is hidden in his hand now. ‘I saw which way it pointed before I picked it up,’ he adds, looking at the two players."
       "Enzo picked up the strip and set the peg on the board."
       :after #("notice")
       :reveal #(#(strip enzo.id) #(peg.id board))
       :pattern "ask ?thing to save the paper")

      (Beat "reem-claim" "claim-turn" reem.id
       "Reem looks at the counter and slides it onto the rim. ‘There. I thought Ciro had finished, so I made my move.’ The counter clicks against the raised edge. Ciro opens his mouth, then stops. Reem sees his face. ‘Oh. I may have been too quick. Please don't move it again until we know what happened.’"
       "Reem moved the counter because she thought it was her turn."
       :after #("save-strip")
       :reveal #(#(counter rim))
       :pattern "ask ?thing what she thought")

      (Beat "compare" "compare-places" board
       "You point to the counter at the rim, then to the clear place it came from. Reem follows your finger. ‘That's where it was when the wind came,’ she says. ‘I saw it near Ciro's hand and thought he'd just finished moving it.’ Ciro shakes his head a little. The two places are close, but they are not the same place."
       "The visitor compared the counter's two positions."
       :after #("reem-claim") :pattern "compare the places on ?thing")

      (Beat "enzo-saw" "hear-enzo" enzo.id
       "Enzo holds the strip carefully without opening his hand. ‘Before the gust, the arrow pointed at Ciro,’ he says. ‘I saw him put his finger beside the counter. I didn't see the counter reach a new place.’ His voice is bright but gentle. ‘That's what I saw then. I can't see the arrow while I'm holding the paper like this.’"
       "Enzo recalled the arrow and Ciro's hand."
       :after #("compare") :pattern "hear what ?thing saw")

      (Beat "ciro-saw" "hear-ciro" ciro.id
       "Ciro rests a finger beside the empty place on the board. ‘Reem passed me the turn. I was going to move from here to the arch, but the paper jumped and I stopped.’ He looks at Reem rather than the counter. ‘I didn't finish. I didn't even touch it.’ The raised rim still holds the counter where Reem slid it."
       "Ciro remembered receiving the turn and stopping before his move."
       :after #("compare") :pattern "hear how ?thing stopped")

      (Beat "reconstruct" "settle-turn" reem.id
       "Reem looks from Ciro's finger to Enzo's closed hand. ‘I passed you the turn, then saw your hand near the counter. I thought that meant you'd moved it.’ She gives a short laugh. ‘I did the moving, not you. Sorry, Ciro.’ He smiles. The counter stays at the rim; saying whose turn it was has not moved it."
       "Reem accepted that Ciro's turn was interrupted."
       :after #("enzo-saw" "ciro-saw")
       :pattern "work out the turn with ?thing")

      (Beat "discuss-resume" "invite-choice" ciro.id
       "‘You can choose how we start again,’ Ciro tells Reem. ‘We could return the counter to the clear place and I can make the move I meant to make. Or we could leave it at the rim and I'll play from there.’ Reem studies the board. ‘Both are all right with you?’ He nods. Neither of them touches the counter."
       "Ciro invited Reem to choose between two ways to resume."
       :after #("reconstruct") :pattern "discuss the restart with ?thing")

      (Beat "choose-reset" "offer-return" reem.id
       "You suggest returning the counter to the clear place. Reem looks at Ciro, who nods again. ‘Yes,’ she says. ‘I want to see the move you were going to make before I jumped in.’ She holds her hand above the board, waiting. The counter is still at the rim; her choice alone has not shifted it."
       "Reem chose to return the counter."
       :after #("discuss-resume") :group "resume-choice"
       :pattern "suggest a return to ?thing")

      (Beat "return-counter" "return-piece" reem.id
       "At your signal, Reem slides the counter away from the rim and back to the clear place. It makes a soft scrape over the board. ‘Your hand was here,’ she says to Ciro, stopping short of touching his finger. The rim is empty again. Enzo keeps the paper in his hand and watches the counter rather than guessing at the next move."
       "Reem returned the counter to its earlier place."
       :after #("choose-reset")
       :reveal #(#(counter board))
       :pattern "ask ?thing to return the counter")

      (Beat "reset-play" "play-arch" ciro.id
       "Ciro sets his finger on the counter and slides it to the little arch. ‘That's the move I had in mind,’ he says. The counter stops inside the chalk curve. Reem leans in with a smile. ‘I was watching the wrong hand.’ Enzo's peg remains on the board, well away from the arch, and the strip stays folded in his hand."
       "Ciro moved the returned counter to the arch."
       :after #("return-counter")
       :reveal #(#(counter arch))
       :pattern "invite ?thing to play from the clear place")

      (Beat "reset-end" "finish-arch" reem.id
       "Reem taps the board beside the arch, not the counter. ‘Now I can see what I need to do,’ she says. Ciro draws his hand back and gives her room. A little wind runs along the street, but the board stays still. Enzo smiles at the game, the paper strip held safely in his hand."
       "The game continued with Ciro's counter at the arch."
       :after #("reset-play") :pattern "finish the arch turn with ?thing")

      (Beat "choose-stay" "offer-rim" reem.id
       "You suggest leaving the counter at the rim. Reem looks at the small star beyond it. ‘Let's try that,’ she says. ‘Ciro can make a different move from there, if he still wants to.’ He nods and traces the air above the star. The counter has not moved; it remains where Reem placed it in her mistaken turn."
       "Reem chose to leave the counter at the rim."
       :after #("discuss-resume") :group "resume-choice"
       :pattern "suggest the rim to ?thing")

      (Beat "shift-peg" "clear-path" enzo.id
       "The peg lies across the short path from the rim to the star. You point it out, and Enzo lifts his wooden peg onto the little ledge beside the board. ‘There. I can still see it,’ he says. The path is clear, but Ciro has not moved the counter. Reem holds the board steady with one finger at the edge."
       "Enzo shifted the peg from the board to the ledge."
       :after #("choose-stay")
       :reveal #(#(peg.id ledge))
       :pattern "ask ?thing to clear the path")

      (Beat "stay-play" "play-star" ciro.id
       "Ciro slides the counter from the rim to the star. It passes through the place where the peg had been and stops at the middle of the chalk shape. ‘I wouldn't have landed here from the clear place,’ he says. Reem lifts her finger from the edge. ‘Good. Now I have a different place to play from too.’"
       "Ciro moved the counter from the rim to the star."
       :after #("shift-peg")
       :reveal #(#(counter star))
       :pattern "invite ?thing to play from the rim")

      (Beat "stay-end" "finish-star" reem.id
       "Reem studies the star, then holds her hand over the next part of the board. ‘I won't pretend I meant to put it at the rim,’ she says. Ciro laughs. ‘You don't have to. That's where we started this time.’ Enzo keeps an eye on the peg on the ledge while the two players look for Reem's next move."
       "The game continued with Ciro's counter at the star."
       :after #("stay-play") :pattern "finish the star turn with ?thing")

      (Beat "game-rule" "ask-rule" ciro.id
       "‘The arrow shows whose turn it is,’ Ciro explains. ‘The counter shows where we are on the board. They're different things.’ He points first toward Enzo's hand and then toward the counter. ‘We made the strip because we kept talking and would forget the turn. It works best when we can both see it.’ He grins at Enzo."
       "Ciro explained the arrow and the counter."
       :after #("save-strip") :pattern "ask ?thing about the arrow rule")

      (Beat "peg-detail" "ask-peg" enzo.id
       "Enzo describes the peg he brought out from the finished rack: plain brown wood, a gray trim and a rounded edge. ‘It's ready for hanging,’ he says. ‘I had it in my hand when I stopped to watch the game.’ He looks for it on the board and the ledge, rather than reaching into either player's space."
       "Enzo described the finished rack peg."
       :after #("save-strip") :pattern "ask ?thing about the wooden peg")

      (Beat "edge-detail" "feel-rim" rim
       "You run a fingertip along the raised rim, keeping clear of the counter. The edge is smooth and just high enough to stop a small piece from sliding off the board. Reem watches your finger. ‘I felt it click when I moved the counter,’ she says. ‘That was my move, whatever we decide to do next.’"
       "The visitor felt the raised rim."
       :after #("reconstruct") :pattern "feel the edge of ?thing")

      (Beat "memory-detail" "ask-memory" reem.id
       "‘I saw Ciro's hand near the counter before the paper lifted,’ Reem says. ‘I filled in the rest myself. I thought he had finished, and I moved the counter without asking.’ She rubs a little chalk from her thumb. ‘He was right to stop me from taking another turn. I want to hear where he meant to go.’"
       "Reem described the mistake she made earlier."
       :after #("reconstruct") :pattern "ask ?thing about her mistake"))

    :rooms [street.id shed.id]
    :closed [shed.id]
    :cast {enzo.id street.id ciro.id street.id reem.id street.id}
    :props {peg.id enzo.id
            board street.id strip board counter board
            rim board arch board star board ledge board}
    :local {board (Entity "feature" "the little game board" #("board")
                         "A small board with a raised rim, a chalk arch and a chalk star.")
            strip (Entity "feature" "the paper strip" #("strip")
                         "A loose strip of paper with a chalk arrow.")
            counter (Entity "feature" "the blue counter" #("counter")
                           "A small blue counter for the game.")
            rim (Entity "feature" "the raised rim" #("rim")
                        "A smooth raised edge on the game board.")
            arch (Entity "feature" "the chalk arch" #("arch")
                         "A small chalk curve on the game board.")
            star (Entity "feature" "the chalk star" #("star")
                         "A chalk star beyond the rim.")
            ledge (Entity "feature" "the little ledge" #("ledge")
                          "A narrow ledge beside the playing surface.")}
    :fixtures [peg.id board strip counter rim arch star ledge]
    :open-holders {board "on" rim "on" arch "on" star "on" ledge "on"}
    :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem")
              peg.id #("peg" "wooden peg")}
    :answers {"where are the game things" things-place
              "where is the peg" (fn [w] (at-item w peg.id))
              "where is the counter" (fn [w] (at-item w counter))
              "what happened to the strip" strip-state
              "whose turn was interrupted" turn-state
              "how will the game resume" plan-state
              "what did reem see" reem-memory}
    :village v))

(setv q #("where are the game things")
      opening #("ask ciro about the interrupted game")
      after-save #("ask reem what she thought"
                   "compare the places on board"
                   "hear what enzo saw"
                   "hear how ciro stopped"
                   "work out the turn with reem"
                   "discuss the restart with ciro")
      common (+ opening q
                #("ask enzo to save the paper")
                q
                #("ask reem what she thought")
                q
                #("compare the places on board"
                  "hear what enzo saw"
                  "hear how ciro stopped"
                  "work out the turn with reem"
                  "discuss the restart with ciro"))
      return-route (+ #("suggest a return to reem")
                      q
                      #("ask reem to return the counter")
                      q
                      #("invite ciro to play from the clear place")
                      q
                      #("finish the arch turn with reem"))
      rim-route (+ #("suggest the rim to reem")
                   q
                   #("ask enzo to clear the path")
                   q
                   #("invite ciro to play from the rim")
                   q
                   #("finish the star turn with reem"))
      optional-common (+ opening
                         #("read strip closely")
                         q
                         #("ask enzo to save the paper")
                         q
                         #("ask ciro about the arrow rule"
                           "ask enzo about the wooden peg"
                           "ask reem what she thought")
                         q
                         #("compare the places on board"
                           "hear what enzo saw"
                           "hear how ciro stopped"
                           "work out the turn with reem"
                           "feel the edge of rim"
                           "ask reem about her mistake"
                           "discuss the restart with ciro")))

(setv walkthroughs
  {"reset-end" (+ common return-route)
   "stay-end" (+ common rim-route)})

(setv optional-walkthroughs
  {"reset-end" (+ optional-common return-route)
   "stay-end" (+ optional-common rim-route)})
