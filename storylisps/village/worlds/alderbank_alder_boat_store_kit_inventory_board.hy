"Jules's list and the line that would not stop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "alder-boat-store-kit-inventory-board")
      store (v.fact "alder-boat-store")
      road (v.fact "wren-lane")
      jules (v.fact "jules-penn")
      ada (v.fact "ada-firth")
      rafi (v.fact "rafi-penn")
      tray "alder-line-tray"
      stone "alder-line-stone"
      sheet "alder-line-sheet"
      copy-sheet "alder-line-copy")

(assert (and (= (board.one "owner") store.id)
             (board.allowed? "lend" jules.id)
             (board.allowed? "shift" jules.id)))
(assert (= (get store.fields "access") "staff"))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")
             (= (get rafi.fields "pronouns") "he")))
(assert (and (in store.id (road.targets "buildings"))
             (in jules.id (rafi.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("alder-boat-store-kit-inventory-board"
                     "alder-boat-store" "wren-lane"
                     "jules-penn" "ada-firth" "rafi-penn"))

(defn board-place [w]
  (at-item w board.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn copy-place [w]
  (at-item w copy-sheet))

(defn line-state [w]
  (cond
    (in "fold-test" w.story)
      "The line follows the fold into the margin. It isn't a crossing out."
    (in "trace-line" w.story)
      "Ada saw that the line goes beyond the row. It still needs a closer test."
    (in "guess-line" w.story)
      "Jules thought the line crossed out a row. Rafi wanted to see it closer."
    True
      "Jules has seen a line on the folded list, but hasn't shown it yet."))

(defn reading-state [w]
  (cond
    (in "read-rows" w.story)
      "Rafi read two separate rows after the fold was opened. He didn't check the kit itself."
    (in "fold-test" w.story)
      "The sheet is open, but Rafi hasn't read the two rows aloud yet."
    True
      "Rafi hasn't read the rows aloud."))

(defn plan-state [w]
  (cond
    (in "lend-board" w.story)
      "Jules lent you the board. The original sheet is on the stone."
    (in "hand-board" w.story)
      "Jules lent the board to Ada. She has the original sheet, and her copy is on the tray."
    (in "make-copy" w.story)
      "Ada has made a copy on the tray. Jules still has the board."
    (in "move-sheet" w.story)
      "Ada has the original sheet. Jules still has the board."
    (in "slide-sheet" w.story)
      "The original sheet is on the stone. Jules still has the board."
    (in "choose-copy" w.story)
      "Ada will make a copy. The choice alone didn't move the sheet."
    (in "choose-loan" w.story)
      "Jules will lend you the board. The choice alone didn't move the sheet."
    (in "compare" w.story)
      "Ada and Jules have offered two ways to keep the rows clear."
    True
      "No way to handle the sheet has been chosen."))

(setv story-type
  (connected-story
    "Jules and the Line in the Fold"
    road.id
    "A sheet slips from the blue board in Jules's hand and catches against his sleeve. ‘Oh,’ he says. ‘I thought that row had gone.’ Rafi stands on his toes beside him. Ada has stopped on Wren Lane and set a little tray on the paving. Jules keeps hold of the sheet and board while the three of them look at the dark line in the fold."
    "Help Jules find out what the line means, then settle who will take the board."
    {"hand-board" #("board-with-ada"
                    "Ada holds the board with the original sheet. Her copy remains on the tray.")
     "lend-board" #("board-with-visitor"
                    "You have the board on loan. The original sheet remains on the stone.")}

    #((Beat "spread" "spread-list" jules.id
       "You hold Ada's tray steady while Jules eases the folded sheet out from his sleeve and lays it on the tray. The paper gives a dry little crackle. He keeps the blue board in his other hand. ‘I use this list when I check the kit,’ he says. ‘I nearly went straight back to look for something I thought was missing.’"
       "Jules placed the original sheet on the tray."
       :reveal #(#(sheet tray))
       :pattern "steady the tray with ?thing")

      (Beat "guess-line" "guess-line" rafi.id
       "Rafi leans near the tray, his glasses slipping down his nose. ‘That line goes right over the words,’ he says. Jules nods. ‘I thought someone had crossed the row out. I was going to leave it off my next check.’ Rafi points at the end of the line. ‘But it goes on. Can we see the rest?’"
       "Jules admitted his first reading; Rafi noticed the line continues."
       :after #("spread")
       :pattern "hear the first guess from ?thing")

      (Beat "trace-line" "trace-line" ada.id
       "Ada bends over the tray without taking the sheet. ‘Look here, past the words,’ she says. You follow her finger to a faint line in the margin. It is at the same angle as the dark one. Jules gives a small, quick smile. ‘I didn't look past the row. I was already thinking about where to search.’"
       "Ada noticed a line beyond the row."
       :after #("guess-line")
       :pattern "follow the line with ?thing")

      (Beat "fold-test" "fold-test" jules.id
       "At your suggestion Jules lifts one edge of the sheet, brings it gently to the old fold, and opens it again on the tray. The dark line and the faint line meet at the fold. ‘Oh. The fold picked up the mark,’ he says. ‘It wasn't a word crossed out at all.’ Ada turns the tray so Rafi can see the two parts together."
       "Jules tested the fold and left the sheet open on the tray."
       :after #("trace-line")
       :pattern "test the fold with ?thing")

      (Beat "read-rows" "read-rows" rafi.id
       "Rafi reads the two short rows slowly, with a finger beside each one. He stops at a word and Jules helps him sound it out. ‘Two rows,’ Rafi says, pleased. Jules nods. ‘They both belong on the list. We haven't checked the kit by reading them, though.’ Ada gives Rafi room to see the end of the sheet."
       "Rafi read both rows; the kit itself has not been checked."
       :after #("fold-test")
       :pattern "read the rows with ?thing")

      (Beat "invite" "invite-help" jules.id
       "Jules turns the blue board in his hand. Its round edge catches the soft light. ‘The store keeps this board on a hook,’ he says. ‘I can lend it, if that helps us keep the list clear. Or Ada could make a fresh copy while I wait.’ He looks from you to Ada. ‘I'd rather not fold the line over the words again today.’"
       "Jules offered to lend the board or wait for a copy."
       :after #("read-rows")
       :pattern "ask ?thing how to keep the rows clear")

      (Beat "compare" "compare-ways" ada.id
       "Ada holds the tray level. ‘I can copy the rows here and keep the original with me while I do it,’ she says. ‘Then Jules can lend me the board to carry it on.’ Jules adds, ‘Or I can lend you the board, and we can leave the original open on that dry stone for now.’ Rafi likes being able to see the words either way."
       "Ada and Jules offered two different ways to continue."
       :after #("invite")
       :pattern "compare the two ways with ?thing")

      (Beat "choose-copy" "choose-copy" ada.id
       "‘Let's make the copy,’ you say. Ada nods. ‘Good. I want the two rows easy to read without that fold in the way.’ She points to the clear part of the tray where she can lay the new sheet. Jules keeps the board in his hand. The original is still on the tray; Ada hasn't picked it up yet."
       "The copy was chosen; nothing moved."
       :after #("compare") :group "list-choice"
       :pattern "choose the fresh copy with ?thing")

      (Beat "move-sheet" "give-sheet" ada.id
       "You lift the original sheet from the tray and pass it to Ada. She takes it by its edge, keeping the fold open, and holds it where she can read both rows. The tray is clear for the new sheet. ‘I won't have to guess which row that line belongs to,’ she says. Jules waits with the board beside her."
       "The original sheet passed from the tray to Ada."
       :after #("choose-copy") :reveal #(#(sheet ada.id))
       :pattern "pass the original to ?thing")

      (Beat "make-copy" "make-copy" ada.id
       "Ada lays a fresh sheet on the tray and copies the two rows from the original she is holding. Her letters are broad and plain. Rafi follows each row with his finger beside the paper, then points out a word she has nearly left off. She adds it, laughs, and thanks him. The new sheet stays open on the tray."
       "Ada made a separate copy and left it on the tray."
       :after #("move-sheet") :reveal #(#(copy-sheet tray))
       :pattern "help make the copy with ?thing")

      (Beat "hand-board" "hand-board" jules.id
       "Jules offers Ada the board. She takes it while keeping hold of the original sheet, and rests the sheet against its blue face. ‘I'll keep this open until I can deal with the fold,’ she says. The fresh copy remains on the tray for Jules and Rafi to read. Jules lets go of the board; Ada has it on loan."
       "Jules lent the actual board to Ada."
       :after #("make-copy") :reveal #(#(board.id ada.id))
       :pattern "ask ?thing to lend ada the board")

      (Beat "choose-loan" "choose-loan" jules.id
       "‘I'll take the board on loan,’ you say. Jules agrees, but keeps hold of it for the moment. ‘First let's make a clear place for the sheet,’ he says. You point to the dry stone beside the tray. Rafi wants the words left open so he can read them again. The original is still on the tray."
       "The loan was chosen; nothing moved."
       :after #("compare") :group "list-choice"
       :pattern "choose the board loan with ?thing")

      (Beat "slide-sheet" "slide-sheet" jules.id
       "You lift the original sheet from the tray and spread it on the dry stone. Jules steadies one corner until it lies flat, then takes his hand away. The line is still there, running through the fold, but neither row is hidden. ‘That's better,’ Rafi says, as he crouches beside the stone. Jules still holds the board."
       "The original sheet moved from the tray to the stone."
       :after #("choose-loan") :reveal #(#(sheet stone))
       :pattern "spread the sheet on stone with ?thing")

      (Beat "stone-words" "check-stone" rafi.id
       "Rafi crouches at the stone and reads the two rows again, this time without Jules saying the difficult word first. He gets it, then looks up with a smile. ‘Both of them!’ Ada reads over his shoulder. Jules turns the board so its plain face is toward you. The open sheet stays where Rafi can see it."
       "Rafi read the rows on the stone."
       :after #("slide-sheet")
       :pattern "check the open words with ?thing")

      (Beat "lend-board" "lend-board" jules.id
       "Jules puts the blue board into your hands. It is light, with a firm grip and a smooth round edge. ‘It's a loan,’ he says. ‘I can use the open sheet here while you hold it.’ Rafi stays by the stone, reading one row under his breath. Jules lets go; the board is yours to carry for now."
       "Jules lent the actual board to the visitor."
       :after #("stone-words") :reveal #(#(board.id "pack"))
       :pattern "receive the board from ?thing")

      (Beat "board-detail" "notice-board" jules.id
       "You ask about the board, and Jules describes its plain blue face and wooden back. ‘The list goes with it. The board itself isn't the list,’ he says. He shows you the shape with a curve of his hand. ‘It fits my hand well enough, and the edge is round. I like that when I'm carrying a sheet too.’"
       "Jules described the board and its use."
       :after #("spread")
       :pattern "ask ?thing about the blue board")

      (Beat "first-sight" "recall-sight" rafi.id
       "Rafi shows you where he first saw the line. He holds one finger in the air, then lets it travel past an imaginary row. ‘I thought it was very long,’ he says. ‘Jules thought it meant the row was gone. I wanted to see the end.’ His glasses slide again, and he pushes them up with a smile."
       "Rafi recalled what he noticed at first."
       :after #("guess-line")
       :pattern "ask ?thing what he noticed first")

      (Beat "fold-detail" "discuss-fold" ada.id
       "Ada rubs a finger and thumb together. ‘A fold can pick up a mark and carry it across a page,’ she says. ‘This one looked like a line through the words until we followed it past them.’ She smiles at Jules. ‘You were ready to act on it. I was ready to believe you, until Rafi pointed to the end.’"
       "Ada explained why the line was easy to mistake."
       :after #("fold-test")
       :pattern "ask ?thing about the fold")

      (Beat "hook-detail" "discuss-hook" jules.id
       "‘The board has a hook at the store,’ Jules says. ‘It's kept there for the list. The store owns it, and I can lend or shift it when there's a reason.’ He rubs the side of his thumb. ‘I don't want a mark on a folded sheet to decide what goes on the list. That's why I stopped.’"
       "Jules explained where the board is kept and why he stopped."
       :after #("invite")
       :pattern "ask ?thing about the hook")

      (Beat "reading-detail" "discuss-reading" rafi.id
       "‘I got the long word with help the first time,’ Rafi says. ‘I wanted to try it myself after that.’ He draws two short lines in the air, one below the other. ‘I can tell which row is which now.’ Jules says that reading the list and looking at the kit are two different jobs. Rafi nods."
       "Rafi described reading the two rows."
       :after #("read-rows")
       :pattern "ask ?thing about the long word")

      (Beat "ways-detail" "discuss-ways" ada.id
       "Ada taps the edge of her tray. ‘A copy gives us a fresh sheet to read. A loan gives you the board to hold while the original stays open here.’ She lifts her hands apart. ‘Either way, the first thing is not to fold those words under again.’ Rafi says he likes a page he can see without standing on his toes."
       "Ada described the difference between a copy and a loan."
       :after #("compare")
       :pattern "ask ?thing about the two ways"))

    :rooms [road.id store.id]
    :closed [store.id]
    :cast {jules.id road.id ada.id road.id rafi.id road.id}
    :props {board.id jules.id
            tray road.id stone road.id sheet jules.id copy-sheet None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "Ada's small tray has a flat, clear surface.")
            stone (Entity "feature" "the dry stone" #("stone")
                    "A flat dry stone beside the tray has room for a sheet.")
            sheet (Entity "feature" "the original sheet" #("sheet" "original")
                    "A list sheet with two rows and a line along an old fold.")
            copy-sheet (Entity "feature" "the fresh copy" #("copy")
                         "Ada's fresh sheet has two plainly written rows.")}
    :fixtures [board.id tray stone sheet copy-sheet]
    :open-holders {tray "on" stone "on"}
    :aliases {jules.id #("jules") ada.id #("ada") rafi.id #("rafi")
              board.id #("board" "inventory board")}
    :answers {"where is the board" board-place
              "where is the original sheet" sheet-place
              "where is the copy" copy-place
              "what does the line mean" line-state
              "what did rafi read" reading-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("steady the tray with jules"
    "where is the original sheet"
    "hear the first guess from rafi"
    "follow the line with ada"
    "test the fold with jules"
    "what does the line mean"
    "read the rows with rafi"
    "ask jules how to keep the rows clear"
    "compare the two ways with ada"))

(setv walkthroughs
  {"hand-board"
   (+ common #("choose the fresh copy with ada"
               "where is the original sheet"
               "pass the original to ada"
               "where is the original sheet"
               "help make the copy with ada"
               "where is the copy"
               "where is the board"
               "ask jules to lend ada the board"))
   "lend-board"
   (+ common #("choose the board loan with jules"
               "where is the original sheet"
               "spread the sheet on stone with jules"
               "where is the original sheet"
               "check the open words with rafi"
               "where is the board"
               "receive the board from jules"))})

(setv optional-prefix
  #("steady the tray with jules"
    "ask jules about the blue board"
    "hear the first guess from rafi"
    "ask rafi what he noticed first"
    "follow the line with ada"
    "test the fold with jules"
    "ask ada about the fold"
    "read the rows with rafi"
    "ask rafi about the long word"
    "ask jules how to keep the rows clear"
    "ask jules about the hook"
    "compare the two ways with ada"))

(setv optional-walkthroughs
  {"hand-board"
   (+ optional-prefix
      #("choose the fresh copy with ada"
        "pass the original to ada"
        "help make the copy with ada"
        "ask ada about the two ways"
        "ask jules to lend ada the board"))})
