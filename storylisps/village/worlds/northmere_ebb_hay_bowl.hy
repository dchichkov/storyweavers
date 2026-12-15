"Bea's Ring and Ebb's Bowl"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "northmere-ebb-hay-bowl")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      ebb (v.fact "northmere-ebb")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      sheet "ebb-ring-sheet"
      tray "ebb-ring-tray"
      rest "ebb-ring-rest"
      board "ebb-ring-board")

(assert (= (bowl.one "owner") pavel.id))
(assert (bowl.allowed? "shift" pavel.id))
(assert (= (bowl.attribute "base") "clay"))
(assert (in ebb.id (bowl.targets "used-with")))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")
             (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")))

(setv entry-room lane.id
      anchor-facts #("northmere-ebb-hay-bowl" "pavel-cruz" "bea-cruz"
                     "northmere-ebb" "northmere-21-northmere-lane" "northmere-lane"))

(defn bowl-place [w]
  (at-item w bowl.id))

(defn sheet-place [w]
  (setv place (.get w.positions sheet))
  (cond
    (= place bea.id)
      "Bea has the sheet. She showed you the ring when she turned it; she is holding the paper now."
    (= place board)
      "The marked sheet is on the upright board, with its ring visible."
    (and (= place rest) (= (.get w.positions bowl.id) rest))
      "The marked sheet is under Ebb's bowl on the low rest. The bowl is visible, but the ring is covered."
    (= place rest)
      "The marked sheet is on the low rest."
    (= place tray)
      (if (in "set-sheet" w.story)
        "The marked sheet is on the shallow tray, with its ring visible."
        "The marked sheet is on the shallow tray, with its plain back up. The ring is not visible.")
    True (at-item w sheet)))

(defn prediction-state [w]
  (cond
    (in "turn-sheet" w.story)
      "You predicted that the ring had gone. Turning the sheet showed that it was on the other face."
    (in "predict-ring" w.story)
      "You predicted that the ring had gone. The sheet has not been turned to test that yet."
    True
      "You have not made a prediction about the ring yet."))

(defn plan-state [w]
  (cond
    (in "cover-choice" w.story)
      (if (in "cover-slide" w.story)
        "You chose the hiding show, and the sheet is under the bowl."
        "You chose the hiding show. The sheet is still on the tray; it has not been slid under the bowl.")
    (in "show-choice" w.story)
      (if (in "show-mount" w.story)
        "You chose the open show, and the sheet is on the board."
        "You chose the open show. The sheet is still on the tray; it has not been moved to the board.")
    (in "make-plan" w.story)
      "Bea has offered a hiding show and an open show. You have not chosen between them."
    True
      "Bea has not offered the two shows yet."))

(defn sight-state [w]
  (if (in "turn-sheet" w.story)
    (+ "Earlier, Bea saw the ring when the sheet was turned. " (sheet-place w))
    (+ "Bea has not seen the other face since the sheet was turned over. " (sheet-place w))))

(setv story-type
  (connected-story
    "Bea's Ring and Ebb's Bowl"
    lane.id
    "‘It's gone!’ Bea points at a small square of paper on a shallow tray. A moment ago she drew a ring on it, then turned it over. Now the face on top is plain. Pavel pauses beside her on Northmere Lane. ‘Did it rub off?’ he asks. Bea presses her lips together. She wants to make a little show, but first she wants to know where her ring went."
    "Test the missing ring, then help Bea make one of two little shows."
    {"cover-end" #("ring-under-bowl" "The bowl stands over the hidden sheet, ready for Bea's hiding show.")
     "show-end" #("ring-on-board" "The ring stays in view on the board, ready for Bea's open show.")}
    #((Beat "hear-bea" "hear-bea" bea.id
       "Bea points at the plain paper again. ‘I drew a ring as big as my thumb. Then I turned the paper over, and it wasn't there.’ Her voice is low, but her finger taps the tray hard enough to make it rattle. Pavel bends to see. ‘Maybe the pencil came off,’ he says. Bea looks at her clean fingers and frowns."
       "Bea described the missing ring." :pattern "hear the surprise from ?thing")

      (Beat "predict-ring" "predict-ring" bea.id
       "You predict that the ring has rubbed away. Bea checks her fingertips once more. ‘I thought so too,’ she says, though she still can't see any pencil on them. Pavel points to an edge of the paper. ‘We can turn it and find out.’ Bea keeps her hands beside the tray, leaving you a clear edge to lift."
       "You predicted that the ring had gone." :after #("hear-bea") :pattern "predict the ring is gone with ?thing")

      (Beat "turn-sheet" "turn-sheet" sheet
       "You lift the paper by its edge and turn it. There is the dark ring, just where Bea drew it. She catches the little square before the breeze can carry it and holds up the marked face. ‘Oh! It was on the other side,’ she says. Pavel laughs softly. Your prediction was wrong, and Bea's first guess was wrong too."
       "The turn revealed the ring; Bea caught the sheet." :after #("predict-ring") :reveal #(#(sheet bea.id)) :pattern "turn ?thing to find the ring")

      (Beat "set-sheet" "set-sheet" bea.id
       "Bea lays the sheet back on the tray with the ring facing up. She traces a circle in the air above it, without touching the pencil. ‘Now I can see the whole thing. I want someone else to have that surprise too.’ Pavel watches the paper settle flat. A little breeze moves one corner, but the tray keeps it close."
       "Bea set the sheet ring up on the tray." :after #("turn-sheet") :reveal #(#(sheet tray)) :pattern "settle the ring with ?thing")

      (Beat "ask-bowl" "ask-bowl" pavel.id
       "You ask Pavel whether Ebb's hay bowl could help with the show. He thinks for a moment. ‘It's small enough to cover that paper, and the outside is plain. I'll bring it out and handle it myself.’ Bea smiles. ‘A plain bowl and a ring underneath. People can guess what they'll find before we show them.’ Pavel nods toward home."
       "Pavel agreed to bring and handle Ebb's bowl." :after #("set-sheet") :pattern "ask ?thing for the hay bowl")

      (Beat "fetch-bowl" "fetch-bowl" pavel.id
       "Pavel goes to his home and returns with Ebb's hay bowl. He sets it on a low rest beside the tray, leaving the sheet where it is. The small green clay bowl has a round edge and gray trim; its face is plain. ‘Ebb isn't coming out for the show,’ he says. ‘I'll take the bowl back afterward.’"
       "Pavel brought the bowl outside and set it on the rest." :after #("ask-bowl") :reveal #(#(bowl.id rest)) :pattern "invite ?thing to bring the bowl")

      (Beat "compare-bowl" "compare-bowl" pavel.id
       "Pavel turns the bowl in his hands, then returns it to the rest. ‘Plain here, plain there,’ he says. ‘Turning this won't give us a ring like turning the paper did.’ Bea leans close to the gray trim. ‘The bowl can hide the ring, though.’ Pavel grins. ‘Or we can leave the ring out and let the bowl be part of the show.’"
       "Pavel compared the plain bowl with the marked sheet." :after #("fetch-bowl") :pattern "compare the plain bowl with ?thing")

      (Beat "make-plan" "make-plan" bea.id
       "Bea points first to the low rest, then to an upright board beside the tray. ‘We could hide the sheet under the bowl and let people guess. Or we could show the ring on the board and set the bowl beside it.’ She looks at you. ‘You found the ring. Which show shall we make?’ Nothing has moved while she talks."
       "Bea offered a hiding show and an open show." :after #("compare-bowl") :pattern "plan a little show with ?thing")

      (Beat "cover-choice" "choose-cover" bea.id
       "You choose the hiding show. Bea cups her hands around an empty patch of air. ‘First they see the bowl. Then they have to guess what is underneath.’ Pavel is ready to lift the bowl while you slide the sheet beneath it. For now, the bowl remains on the low rest and the ring is still visible on the tray."
       "You chose the hiding show without moving the sheet." :after #("make-plan") :group "show-choice" :pattern "choose the hiding show with ?thing")

      (Beat "cover-slide" "cover-slide" sheet
       "Pavel lifts the bowl just clear of the rest. You slide the small sheet across from the tray, ring up, and he lowers the bowl over it. The green clay covers the paper. Bea crouches and peers at the edge. ‘I can't see even a bit of the ring!’ The empty tray is beside the bowl, and your hand is free."
       "You slid the sheet under the bowl." :after #("cover-choice") :reveal #(#(sheet rest)) :pattern "slide ?thing under the bowl")

      (Beat "cover-invite" "cover-invite" bea.id
       "Bea stands where a visitor would stand and fixes her eyes on the bowl. ‘Is there a coin under it?’ she asks. Then she laughs at her own question. ‘No, I know what we put there. But I can't see it now.’ Pavel taps the empty tray. Bea asks you not to give away the answer too soon."
       "Bea tried the first question in the hiding show." :after #("cover-slide") :pattern "try the hidden question with ?thing")

      (Beat "cover-clue" "cover-clue" pavel.id
       "Pavel considers a clue. ‘It's round, but it isn't the edge of this bowl.’ Bea repeats it slowly, then shakes her head. ‘That tells them a shape, not where the pencil is. Good.’ Pavel keeps the bowl where it is. He likes that a guess can come before the answer, even when the people making the show already know it."
       "Pavel offered a clue without lifting the bowl." :after #("cover-invite") :pattern "make a hidden clue with ?thing")

      (Beat "cover-end" "cover-end" bea.id
       "Bea stands beside the low rest as if a small audience has gathered. ‘What round thing is hiding here?’ she asks the air. She waits long enough for a real guess, then points to Pavel as the person who can lift the bowl when they are ready. For now it stays over the sheet. ‘That wait is the best bit,’ she says."
       "Bea left the ring hidden for her show." :after #("cover-clue") :pattern "finish the hiding show with ?thing")

      (Beat "show-choice" "choose-show" bea.id
       "You choose the open show. Bea holds both hands wide. ‘We'll let them see the ring from the start, then ask which face is plain.’ She points to the board and asks you to place the paper there. Pavel offers to move the bowl beside it afterward. The sheet remains on the tray while you make the choice."
       "You chose the open show without moving the sheet." :after #("make-plan") :group "show-choice" :pattern "choose the open show with ?thing")

      (Beat "show-mount" "show-mount" sheet
       "You lift the little sheet from the tray and set it on the upright board, ring facing out. A narrow edge on the board holds the paper in place. Bea steps back until she can see the whole circle. ‘That looks like a big eye,’ she says. The bowl is still on its rest, and the tray is empty."
       "You placed the sheet ring out on the board." :after #("show-choice") :reveal #(#(sheet board)) :pattern "mount ?thing on the board")

      (Beat "show-bowl" "show-bowl" pavel.id
       "Pavel lifts Ebb's bowl from the low rest and sets it on the empty tray below the board. He turns its plain side toward Bea. ‘Here's something round with no pencil ring,’ he says. Bea moves a step to one side. She can still see her ring above the bowl, and the rest where the bowl stood is clear."
       "Pavel moved the bowl to the tray below the board." :after #("show-mount") :reveal #(#(bowl.id tray)) :pattern "arrange the bowl with ?thing")

      (Beat "show-invite" "show-invite" bea.id
       "Bea points to the paper and asks, ‘What will you see if I turn it?’ She waits, then answers her own question: ‘The plain back, not another ring.’ Pavel looks from the paper to the bowl. ‘And turning the bowl gives you another plain side.’ Bea likes that the two turns give people different things to notice."
       "Bea tried the question in the open show." :after #("show-bowl") :pattern "try the open question with ?thing")

      (Beat "show-end" "show-end" pavel.id
       "Pavel stands beside the tray while Bea points out the ring on the board. ‘Let them see it before they guess,’ she tells him. He nods and leaves the bowl below it, its plain side facing out. Bea holds her hand beside the paper without turning it yet. The ring remains visible, waiting for a visitor's prediction."
       "The ring stayed visible above the bowl for the show." :after #("show-invite") :pattern "finish the open show with ?thing")

      (Beat "ask-ebb" "ask-ebb" pavel.id
       "‘Ebb likes hay,’ Pavel says. His voice warms as he speaks of the little animal at home. ‘The bowl is for feeding it, so I'll bring the bowl back when we're done.’ Bea makes a small squeak, and Pavel smiles. ‘That's a good Ebb sound. But Ebb isn't here to tell us what it thinks of our show.’"
       "Pavel spoke about Ebb and the bowl." :after #("ask-bowl") :pattern "ask ?thing about ebb")

      (Beat "ask-mistake" "ask-mistake" bea.id
       "Bea touches the rim of the tray and thinks about her first guess. ‘I was sure the pencil had come off. I didn't even turn the paper back before I said it.’ She grins at you. ‘You guessed that too. When we did turn it, the ring was there.’ She likes that the answer was close, even when neither of you saw it at first."
       "Bea remembered the first guess and the turn." :after #("turn-sheet") :pattern "ask ?thing about the first guess")

      (Beat "ask-faces" "ask-faces" bea.id
       "Bea draws a circle in the air with one finger. ‘One face has my ring and the other doesn't. The paper doesn't have to lose the ring for someone to stop seeing it.’ She turns her hand over to show you. Pavel copies her with a broad palm, and she laughs. ‘Your hand doesn't have my ring on either side!’"
       "Bea explained the two faces of her paper." :after #("make-plan") :pattern "ask ?thing about the two faces"))
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {pavel.id lane.id bea.id lane.id}
    :props {bowl.id home.id sheet tray tray lane.id rest lane.id board lane.id}
    :local {sheet (Entity "item" "marked sheet" #("sheet" "paper")
                    "A small square of paper has a pencil ring on one face and a plain back.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray stands beside the low rest.")
            rest (Entity "feature" "low rest" #("rest")
                   "A low, flat rest has room for the small bowl.")
            board (Entity "feature" "upright board" #("board")
                    "A narrow edge on the upright board can hold a small sheet.")}
    :fixtures [bowl.id sheet tray rest board]
    :open-holders {tray "on" rest "on" board "on"}
    :holder-covers {rest bowl.id}
    :aliases {pavel.id #("pavel") bea.id #("bea") bowl.id #("hay bowl" "bowl")}
    :answers {"where is the bowl" bowl-place
              "where is the marked sheet" sheet-place
              "what did i predict" prediction-state
              "what is the plan" plan-state
              "what did bea see" sight-state
              "where is ebb" (fn [w] "Ebb is at home. Pavel says it isn't coming out for the show.")}
    :village v))

(setv common
  #("hear the surprise from bea"
    "where is the marked sheet"
    "predict the ring is gone with bea"
    "what did i predict"
    "where is the marked sheet"
    "turn marked sheet to find the ring"
    "where is the marked sheet"
    "what did i predict"
    "settle the ring with bea"
    "where is the marked sheet"
    "ask pavel for the hay bowl"
    "where is the bowl"
    "invite pavel to bring the bowl"
    "where is the bowl"
    "compare the plain bowl with pavel"
    "plan a little show with bea"
    "what is the plan"))

(setv hiding
  #("choose the hiding show with bea"
    "what is the plan"
    "where is the marked sheet"
    "where is the bowl"
    "slide marked sheet under the bowl"
    "where is the marked sheet"
    "where is the bowl"
    "try the hidden question with bea"
    "make a hidden clue with pavel"))

(setv showing
  #("choose the open show with bea"
    "what is the plan"
    "where is the marked sheet"
    "mount marked sheet on the board"
    "where is the marked sheet"
    "where is the bowl"
    "arrange the bowl with pavel"
    "where is the bowl"
    "where is the marked sheet"
    "try the open question with bea"))

(setv walkthroughs
  {"cover-end" (+ common hiding #("finish the hiding show with bea"))
   "show-end" (+ common showing #("finish the open show with pavel"))})

(setv optional-walkthroughs
  {"cover-end" (+ common hiding
                  #("ask pavel about ebb"
                    "ask bea about the first guess"
                    "ask bea about the two faces"
                    "what did bea see"
                    "finish the hiding show with bea"))
   "show-end" (+ common showing
                 #("ask pavel about ebb"
                   "ask bea about the first guess"
                   "ask bea about the two faces"
                   "what did bea see"
                   "finish the open show with pavel"))})
