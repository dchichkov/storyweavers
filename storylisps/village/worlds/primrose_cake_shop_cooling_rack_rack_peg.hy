"An afternoon remembered beside a blue peg."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "primrose-cake-shop-cooling-rack-rack-peg")
      rack (v.fact "primrose-cake-shop-cooling-rack")
      shop (v.fact "primrose-cake-shop")
      road (v.fact "primrose-road")
      sacha (v.fact "sacha-noel")
      tari (v.fact "tari-day")
      farah (v.fact "farah-bakr"))

(assert (and (= (peg.one "owner") shop.id) (= (peg.one "kept-at") rack.id)))
(assert (peg.allowed? "shift" sacha.id))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get tari.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (= (shop.one "street") road.id))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("primrose-cake-shop-cooling-rack-rack-peg"
                     "primrose-cake-shop-cooling-rack"
                     "primrose-cake-shop"
                     "primrose-road"
                     "sacha-noel"
                     "tari-day"
                     "farah-bakr")
      sheet "peg-afternoon-sheet"
      board "peg-afternoon-board"
      tray "peg-afternoon-tray"
      rest "peg-afternoon-rest")

(defn peg-place [w]
  (at-item w peg.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn tari-memory [w]
  (cond
    (in "compare-memories" w.story)
    "Tari remembered putting the sheet up after the bell. He now accepts that the note points the other way, though he still remembers the bell first."
    (in "hear-tari" w.story)
    "Tari remembers the bell first and putting the sheet up afterward."
    True
    "Tari hasn't described his memory yet."))

(defn sacha-memory [w]
  (if (in "hear-sacha" w.story)
    "Sacha remembers the sheet hanging before the bell, and the peg falling when it rang."
    "Sacha hasn't described their memory yet."))

(defn note-state [w]
  (cond
    (in "read-note" w.story)
    "The folded sheet says, in Sacha's writing, that the bell rang and the peg fell. It doesn't say exactly when the sheet was hung."
    (in "find-fold" w.story)
    "There is writing inside the fold, but it hasn't been read yet."
    True
    "The writing inside the fold hasn't been found yet."))

(defn suggestion-state [w]
  (if (in "suggest-hanging" w.story)
    "You suggested hanging the sheet straight away. Sacha didn't agree: they wanted to read it before covering its fold."
    "You haven't suggested hanging the sheet."))

(defn report-state [w]
  (cond
    (in "tell-bell" w.story)
    "Farah has heard about the bell and the falling peg, with the note in front of her."
    (in "tell-doubt" w.story)
    "Farah has heard that the two memories differ and that the note cannot settle every part."
    (in "choose-bell" w.story)
    "You chose to tell Farah about the bell and the falling peg, but haven't told her yet."
    (in "choose-doubt" w.story)
    "You chose to tell Farah about the difference in the memories, but haven't told her yet."
    True
    "You haven't chosen what to tell Farah."))

(setv story-type
  (connected-story
    "Sacha and Tari's Bell Sheet"
    road.id
    "A gust lifts a folded sheet from a tray outside the Primrose Cake Shop. Tari catches one corner, but the other flaps toward the street. ‘That was the afternoon of the bell,’ he says. Sacha, holding a small blue peg, says, ‘I remember that afternoon differently.’ Farah stops beside them. She wants to hear what happened, not just who is right."
    "Save the sheet, compare the two memories with what it says, and decide what to show Farah."
    {"bell-end" #("bell-told" "Farah has the bell note on the tray to read.")
     "doubt-end" #("difference-told" "The sheet stays on the board with the blue peg across its edge.")}
    #((Beat "steady-sheet" "steady-sheet" sheet
       "You press the lifting corner down, then slide the folded sheet onto a flat board beside the tray. Tari lets out a breath and takes his hand away. The paper stays on the board, its fold still closed. ‘I nearly let it go again,’ he says. Farah puts a hand near the board but leaves the sheet for you to read."
       "You moved the sheet from the tray to the board."
       :reveal #(#(sheet board))
       :pattern "steady ?thing against the board")

      (Beat "suggest-hanging" "suggest-hanging" sacha.id
       "You suggest hanging the sheet at once, as it was that afternoon. Sacha shakes their head. ‘Not yet. If I hold the fold shut with the peg, we might miss something inside it.’ Their voice is soft, but their hand stays closed around the peg. Tari looks at the sheet. ‘I thought the outside was all there was,’ he says."
       "Sacha didn't agree with hanging the folded sheet before reading it."
       :after #("steady-sheet")
       :pattern "suggest hanging it to ?thing")

      (Beat "hear-tari" "hear-tari" tari.id
       "Tari taps the edge of the tray. ‘I heard the bell, then I put the sheet up. I'm sure I had this in my hand when it rang.’ He lifts an empty hand to show you. ‘Sacha was by the rack. I remember the sound first because it made me jump.’ He smiles, then waits for Sacha to answer."
       "Tari remembered the bell before he hung the sheet."
       :after #("suggest-hanging")
       :pattern "ask ?thing when the bell rang")

      (Beat "hear-sacha" "hear-sacha" sacha.id
       "‘I remember the sheet already hanging,’ Sacha says. ‘The bell rang, the peg fell, and I picked it up.’ They move one finger down through the air. Tari frowns. ‘Then why do I remember holding the sheet?’ Sacha gives a small lift of the shoulders. ‘You might have held it at another moment. Let's see what we wrote, if anything.’"
       "Sacha remembered the sheet hanging before the bell and the peg falling."
       :after #("hear-tari")
       :pattern "ask ?thing about the falling peg")

      (Beat "find-fold" "find-fold" sheet
       "You lift the fold without taking the sheet off the board. A line of small writing shows on the inside. Tari bends closer, and Farah shades the page with her hand. ‘There is something there,’ Tari says. Sacha's quick smile returns. The fold had hidden the writing from all three of them until you opened it."
       "You found writing inside the fold."
       :after #("hear-sacha")
       :pattern "open the fold in ?thing")

      (Beat "read-note" "read-note" sheet
       "Inside, the words read: ‘Bell rang. Peg fell. Picked it up.’ Sacha recognizes their own writing and remembers making the note that afternoon. Tari reads it twice. ‘It doesn't say when I put the sheet up,’ he says. ‘No,’ Sacha agrees. ‘But I wrote that the peg fell when the bell rang.’ The sheet remains open on the board."
       "Sacha's note records the bell and the peg falling, not when the sheet was hung."
       :after #("find-fold")
       :pattern "read the writing on ?thing")

      (Beat "compare-memories" "compare-memories" tari.id
       "Tari looks from the note to Sacha. ‘If the peg fell then, it was up when the bell rang. I may have put the sheet back after you picked it up.’ He rubs his forehead. ‘I still remember the bell first.’ Sacha nods. ‘The note helps with the peg. It doesn't tell us everything you did afterward.’"
       "Tari accepted what the note suggests about the peg while keeping his own memory."
       :after #("read-note")
       :pattern "compare the memories with ?thing")

      (Beat "set-out-peg" "set-out-peg" sacha.id
       "You ask to see the peg. Sacha opens their hand and sets it on a small rest beside the board. ‘I brought it out from the cooling rack,’ they say. ‘The shop owns it, and I'll put it back. I haven't lent it.’ In the soft light the blue wood looks plain. Farah leans in without touching it."
       "Sacha placed the shop's peg on the rest for everyone to see."
       :after #("compare-memories")
       :reveal #(#(peg.id rest))
       :pattern "ask ?thing to show the peg")

      (Beat "study-peg" "study-peg" peg.id
       "You study the small oval peg where Sacha set it. Its blue face is plain, its edge round and its wood dry. There is no mark to tell you when it fell. ‘I thought I could show you a mark,’ Tari says. ‘I was wrong about that.’ Sacha points to the note instead, and Tari follows their finger."
       "The peg has no mark that dates its fall."
       :after #("set-out-peg")
       :pattern "study ?thing by the light")

      (Beat "offer-accounts" "offer-accounts" farah.id
       "Farah looks at the open sheet, then at the peg. ‘I'd like one part to start with,’ she says. ‘Tell me about the bell, or tell me why you two remember it differently. I can ask for the rest afterward.’ Tari wants her to hear what he remembers. Sacha wants her to see the note without calling it a complete account."
       "Farah asked which part the visitor would tell first."
       :after #("study-peg")
       :pattern "discuss the account with ?thing")

      (Beat "choose-bell" "choose-bell" farah.id
       "You choose the bell and the falling peg as the part to tell first. Farah points to the tray. ‘Could I have the sheet there while you tell me? The light is better on that side.’ Tari looks pleased that she wants the words as well as the story. The sheet is still on the board; nobody has moved it yet."
       "You chose to tell Farah about the bell; the sheet remains on the board."
       :after #("offer-accounts")
       :group "account-choice"
       :pattern "choose the bell for ?thing")

      (Beat "slide-sheet" "slide-sheet" sheet
       "You slide the open sheet from the board onto the tray, turning the writing toward Farah. The paper catches for a moment on the tray's edge, then lies flat. Sacha keeps their hands clear so you can make the words easy to see. The blue peg stays on its rest; it is not needed to hold the sheet here."
       "You moved the open sheet from the board to the tray."
       :after #("choose-bell")
       :reveal #(#(sheet tray))
       :pattern "slide ?thing onto the tray")

      (Beat "tell-bell" "tell-bell" farah.id
       "You tell Farah that Sacha wrote down the bell and the falling peg that afternoon. Farah follows the line with a finger above the paper. ‘And the sheet?’ she asks. ‘The note doesn't say when it went up,’ you answer. Tari adds that he remembers the bell first. Farah reads the line again, slowly this time."
       "Farah heard about the bell and the limit of the note."
       :after #("slide-sheet")
       :pattern "tell the bell account to ?thing")

      (Beat "bell-end" "bell-end" farah.id
       "Farah leaves the sheet open on the tray and gives Tari a warm smile. ‘Now I'd like to hear what you remember holding.’ Tari shows her with his empty hand, and Sacha watches him rather than reaching for the paper. The blue peg remains on its rest. The light falls across the short line of writing."
       "Farah can read the note on the tray while Tari describes his memory."
       :after #("tell-bell")
       :pattern "leave the bell account with ?thing")

      (Beat "choose-doubt" "choose-doubt" farah.id
       "You choose the difference between the two memories as the part to tell first. Farah looks at the loose edge of the sheet. ‘Can it stay open while I listen?’ she asks. Sacha offers to place the peg across that edge. They have not touched it yet. Tari waits, his hand resting on the side of the board."
       "You chose to tell Farah about the different memories; the peg remains on its rest."
       :after #("offer-accounts")
       :group "account-choice"
       :pattern "choose the difference for ?thing")

      (Beat "weight-sheet" "weight-sheet" sacha.id
       "At your request, Sacha lifts the blue peg from its rest and lays it across the edge of the open sheet on the board. The writing stays clear. A little air moves the free corner, but it does not fold over. ‘There,’ Sacha says. Farah can see the note and the peg together without either being passed to her."
       "Sacha moved the peg from its rest onto the board across the sheet."
       :after #("choose-doubt")
       :reveal #(#(peg.id board))
       :pattern "ask ?thing to weight the sheet")

      (Beat "tell-doubt" "tell-doubt" farah.id
       "You tell Farah that Tari remembers the bell before he hung the sheet, while Sacha remembers the sheet already hanging. You show her Sacha's note and explain that it records the peg falling, but not when the sheet went up. ‘So I can hear both of you,’ Farah says. Tari nods. Sacha leaves the peg where it is."
       "Farah heard both memories and what the note does not settle."
       :after #("weight-sheet")
       :pattern "tell the difference to ?thing")

      (Beat "doubt-end" "doubt-end" farah.id
       "Farah rests a hand beside the board. ‘Tari, tell me about the moment you remember. Then, Sacha, I'd like yours.’ Tari begins with the sound of the bell. Sacha listens, their hands at their sides. The open sheet stays on the board, with the blue peg across its edge and the writing visible beside it."
       "Farah invites both accounts beside the weighted sheet."
       :after #("tell-doubt")
       :pattern "leave the two accounts with ?thing")

      (Beat "ask-writing" "ask-writing" sacha.id
       "‘I wrote it quickly,’ Sacha says, looking at the line. ‘I wanted to remember the bell and the peg, not make a record of every hand in the room.’ Tari gives a short laugh. ‘I wish you'd written what I did next.’ Sacha smiles. ‘So do I. The words we have are the words we have.’"
       "Sacha explained why the note is brief."
       :after #("read-note")
       :pattern "ask ?thing about the writing")

      (Beat "ask-sound" "ask-sound" tari.id
       "Tari closes his eyes for a moment. ‘The bell was loud enough to make me jump. That's the part I can almost hear now.’ He opens them again. ‘Hearing it in my head doesn't tell me where the sheet was. I know that now.’ Farah asks whether it rang only once. ‘I don't remember,’ he says."
       "Tari described the sound without claiming it fixes the position of the sheet."
       :after #("compare-memories")
       :pattern "ask ?thing about the sound")

      (Beat "ask-farah" "ask-farah" farah.id
       "Farah says she was not there that afternoon. ‘I can read the note, and I can listen to both of them. I can't add a memory of my own.’ She looks at Tari and Sacha in turn. ‘Start wherever you think helps. I won't treat the first part as the only part.’"
       "Farah explained that she has no memory of that afternoon."
       :after #("offer-accounts")
       :pattern "ask ?thing what she saw"))
    :rooms [road.id]
    :cast {sacha.id road.id tari.id road.id farah.id road.id}
    :props {peg.id sacha.id sheet tray board road.id tray road.id rest road.id}
    :local {sheet (Entity "feature" "the bell sheet" #("sheet")
                    "A folded sheet with writing inside its fold.")
            board (Entity "feature" "the flat board" #("board")
                    "A flat board beside the tray, large enough for the sheet.")
            tray (Entity "feature" "the light tray" #("tray")
                   "A tray in the light beside the board.")
            rest (Entity "feature" "the small rest" #("rest")
                   "A small, clear rest beside the board.")}
    :fixtures [peg.id sheet board tray rest]
    :open-holders {board "on" tray "on" rest "on"}
    :aliases {sacha.id #("sacha") tari.id #("tari") farah.id #("farah")
              peg.id #("peg" "blue peg")}
    :answers {"where is the peg" peg-place
              "where is the sheet" sheet-place
              "what did tari remember" tari-memory
              "what did sacha remember" sacha-memory
              "what does the note say" note-state
              "what happened to the suggestion" suggestion-state
              "what will farah hear" report-state}
    :village v))

(setv common
  #("steady sheet against the board"
    "suggest hanging it to sacha"
    "ask tari when the bell rang"
    "ask sacha about the falling peg"
    "open the fold in sheet"
    "read the writing on sheet"
    "compare the memories with tari"
    "ask sacha to show the peg"
    "study peg by the light"
    "discuss the account with farah"))

(setv walkthroughs
  {"bell-end"
   (+ common #("choose the bell for farah"
               "slide sheet onto the tray"
               "tell the bell account to farah"
               "leave the bell account with farah"))
   "doubt-end"
   (+ common #("choose the difference for farah"
               "ask sacha to weight the sheet"
               "tell the difference to farah"
               "leave the two accounts with farah"))})

(setv optional-walkthroughs
  {"doubt-end"
   (+ common #("ask sacha about the writing"
               "ask tari about the sound"
               "ask farah what she saw"
               "choose the difference for farah"
               "ask sacha to weight the sheet"
               "tell the difference to farah"
               "leave the two accounts with farah"))})
