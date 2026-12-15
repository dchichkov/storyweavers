"A folded note and a pair of gray gloves on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ewan-knox-gloves")
      ewan (v.fact "ewan-knox")
      beth (v.fact "beth-knox")
      mara (v.fact "mara-gill")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      shed (v.fact "fernwick-bike-shed")
      note "knox-call-note"
      stand "knox-call-stand"
      board "knox-call-board"
      tray "knox-call-tray")

(assert (and (= (gloves.one "owner") ewan.id)
             (gloves.allowed? "shift" ewan.id)))
(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (get ewan.fields "pronouns") "he")
             (= (get beth.fields "pronouns") "she")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (get shed.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (in road.id (home.targets "street")))

(setv entry-room road.id
      anchor-facts #("ewan-knox-gloves" "ewan-knox" "beth-knox"
                     "mara-gill" "fernwick-27-bracken-hill"
                     "bracken-hill" "fernwick-bike-shed"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn note-place [w]
  (at-item w note))

(defn call-plan [w]
  (cond
    (in "short-call" w.story)
      "Mara called out the time and place, without Ewan's private reason."
    (in "private-word" w.story)
      "Mara agreed not to make a public call. Ewan will tell the readers himself."
    (in "compare" w.story)
      "Ewan has offered a short public call or a private word. He hasn't chosen yet."
    (in "public-idea" w.story)
      "Ewan doesn't want his private reason called out."
    True
      "Mara stopped before reading the note aloud. Ewan hasn't discussed a call yet."))

(defn board-state [w]
  (cond
    (in "test-patch" w.story)
      "Beth found water on the board. The gloves touched the damp patch."
    (in "clear-space" w.story)
      "Beth set the gloves on the board and noticed a dark patch beside them."
    True
      "The board is beside the path. Beth hasn't put the gloves on it."))

(defn mara-knowledge [w]
  (cond
    (in "short-call" w.story)
      "Mara saw Ewan's private reason on the note. She also heard the time and place and called out only those."
    (in "private-word" w.story)
      "Mara saw Ewan's private reason on the note. She heard the time and place privately and agreed not to call them out."
    (in "catch-call" w.story)
      "Mara saw Ewan's private reason on the note. She hasn't been given the time and place for the readers."
    True
      "Mara has seen a line of the note, but hasn't read it aloud."))

(defn glove-plan [w]
  (cond
    (in "air-hand" w.story)
      "Ewan is airing the gloves in his hands."
    (in "return-gloves" w.story)
      "Beth returned the gloves to Ewan. He hasn't let them air yet."
    (in "choose-hand" w.story)
      "Ewan chose to hold the gloves. They haven't been returned to him yet."
    (in "spread-wool" w.story)
      "Ewan spread the gloves on the tray."
    (in "set-tray" w.story)
      "Beth set the gloves on the tray. Ewan hasn't spread them yet."
    (in "choose-tray" w.story)
      "Ewan chose the tray. The gloves are still on the board."
    (in "clear-space" w.story)
      "Beth set the gloves on the board."
    (in "lend-hand" w.story)
      "Ewan passed the gloves to Beth so she could set them down."
    True
      "Ewan has his gloves."))

(setv story-type
  (connected-story
    "Ewan's Note at the Green Sign"
    road.id
    "‘Ewan, your note says—’ Mara stops as Ewan calls, ‘Wait!’ On Bracken Hill, Beth has just given Mara a folded note meant for Beth. Mara has seen one line. Ewan holds his gray wool gloves against his coat, and a small board and tray stand beside the path. The green road sign catches the light. Mara wants to help the readers find their meeting; Ewan wants to decide what they hear."
    "Help Ewan deal with his gloves and decide what Mara should tell the readers."
    {"tray-end" #("short-public-call"
                  "The gloves remain spread on the tray, and the readers have a short call to follow.")
     "hand-end" #("private-message"
                  "Ewan holds his gloves and will speak to the readers himself.")}
    #(
      (Beat "catch-call" "catch-call" ewan.id
        "You catch Ewan's eye before Mara reads another word. He speaks softly: ‘My hands shake when I read to people. I wrote that to Beth, not for a call in the street.’ Beth's face falls. She gave Mara the wrong folded paper. Mara holds it still and says, ‘I saw that line. I won't read it out.’ Ewan's gloves press against his coat."
        "Ewan stopped the reading and explained the private line."
        :pattern "catch ?thing before the call")

      (Beat "public-idea" "offer-public-call" ewan.id
        "You suggest calling out the whole message so everyone will understand why Ewan needs a little time. He shakes his head at once. ‘No. They don't need to know about my hands.’ Beth starts to speak, then lets him finish. ‘They do need to know where to come,’ he says. Mara lowers the paper and waits for a better idea."
        "Ewan rejected a call containing his private reason."
        :after #("catch-call")
        :pattern "suggest a public call to ?thing")

      (Beat "fold-note" "fold-note" mara.id
        "You ask Mara to fold the note with the writing inside. She makes a careful crease, then sets it on the small stand beside her. ‘I thought Beth wanted me to read it,’ she says. Beth admits she passed over the wrong paper in a hurry. Mara can help with a message, but she waits for Ewan to decide its words."
        "Mara folded the note and placed it on the stand."
        :after #("public-idea")
        :reveal #(#(note stand))
        :pattern "fold the note with ?thing")

      (Beat "lend-hand" "lend-hand" ewan.id
        "Ewan wants both hands free to show where the readers can meet. He asks Beth to set his gloves down for a moment and passes the wool pair to her. ‘On the board will do,’ he says, pointing beside the path. Beth takes them, her thumb over the gray seam. The note stays folded on the stand; no one opens it."
        "Ewan gave Beth his gloves to set down."
        :after #("fold-note")
        :reveal #(#(gloves.id beth.id))
        :pattern "ask ?thing to lend a hand")

      (Beat "clear-space" "clear-space" beth.id
        "You clear a little space beside the path while Beth sets the gloves on the board. She thought the board was dry, but a dark patch appears beside the gray wool. ‘Oh,’ she says, bending close. The board had been lying under a damp cloth earlier. Ewan stops pointing at the sign and looks down. The gloves remain where Beth placed them."
        "Beth put the gloves on the board and noticed a dark patch."
        :after #("lend-hand")
        :reveal #(#(gloves.id board))
        :pattern "clear a space with ?thing")

      (Beat "test-patch" "test-patch" beth.id
        "Beth touches the board beside the gloves and rubs her finger against her thumb. ‘Water. I should have checked the other side.’ A little damp has reached the wool. Ewan isn't cross, but he wants the pair moved before the water spreads. The tray beside the board is dry. Beth keeps her hands back while he considers it."
        "Beth found that the board was wet."
        :after #("clear-space")
        :pattern "test the damp patch with ?thing")

      (Beat "compare" "compare-ways" ewan.id
        "Ewan looks from the damp board to the dry tray. ‘Beth could set them there, and I could spread them out. Or she could give them back and I could hold them in the air.’ He also has two ways to reach the readers: Mara could call out just a time and place, or he could tell them himself. He asks you which pair of plans to try."
        "Ewan offered two ways to handle the gloves and the message."
        :after #("test-patch")
        :pattern "weigh the options with ?thing")

      (Beat "choose-tray" "choose-tray" ewan.id
        "You suggest the dry tray and a short call with no reason in it. Ewan nods. ‘Three o'clock, by the green sign. Mara can say that much.’ He asks Beth to move the gloves when she is ready. For now they are still on the damp board. Mara listens to the words he has chosen, not the words on the folded note."
        "Ewan chose the tray and a short public call."
        :after #("compare")
        :group "knox-plan"
        :pattern "choose the tray with ?thing")

      (Beat "set-tray" "set-tray" beth.id
        "Beth lifts the gloves by their cuffs and sets the pair on the dry tray. The dark patch on the board is uncovered. ‘I thought that board was ready to use,’ she says. ‘Next time I'll touch it first.’ Ewan leans over the tray to see the wool. The gloves are together, not yet spread out."
        "Beth moved Ewan's gloves from the board to the tray."
        :after #("choose-tray")
        :reveal #(#(gloves.id tray))
        :pattern "set the gloves on the tray with ?thing")

      (Beat "spread-wool" "spread-wool" ewan.id
        "Ewan separates the gloves on the tray, turning the damp sides toward the air. The gray wool lies against the pale surface, with a little space between the cuffs. He runs a finger along one seam. ‘They aren't soaked,’ he says, ‘but I'd rather leave them here a bit.’ Beth moves the wet board away from the edge of the tray."
        "Ewan spread the gloves on the tray."
        :after #("set-tray")
        :pattern "spread the wool with ?thing")

      (Beat "short-call" "send-short-call" mara.id
        "You give Mara Ewan's chosen words: ‘Reading at three, by the green sign.’ She calls them clearly along the street. A passerby looks up and nods. Mara doesn't add Ewan's name or the reason he asked for time. Ewan listens with his hands resting on the edge of the tray. ‘That tells them enough,’ he says."
        "Mara called out only the time and place."
        :after #("spread-wool")
        :pattern "send the short call with ?thing")

      (Beat "tray-end" "finish-tray" ewan.id
        "Ewan watches the gloves on the tray lift a little in the air and settle again. He turns the cuffs so they won't hang over the edge. ‘I'll collect them before I go,’ he says. Beth stands beside him, and Mara keeps the folded note on the stand for Beth. From farther along the street comes a small answering wave."
        "Ewan left his gloves spread on the tray."
        :after #("short-call")
        :pattern "finish beside the tray with ?thing")

      (Beat "choose-hand" "choose-hand" ewan.id
        "You suggest that Ewan hold the gloves and speak to the readers himself. He smiles. ‘I can tell each person where to come. Mara doesn't have to call anything out.’ He asks Beth to hand the pair back to him. She reaches toward the board, then waits for him to make room. The gloves have not moved yet."
        "Ewan chose to hold his gloves and tell the readers himself."
        :after #("compare")
        :group "knox-plan"
        :pattern "choose to hold them with ?thing")

      (Beat "return-gloves" "return-gloves" beth.id
        "Beth lifts the gloves from the damp board and gives them back to Ewan. He holds the cuffs between his fingers, keeping the wool clear of his coat. The dark patch is now bare. ‘Sorry about that,’ Beth says. Ewan gives her a quick smile. ‘You didn't know the board was wet. I didn't either.’"
        "Beth returned the gloves to Ewan."
        :after #("choose-hand")
        :reveal #(#(gloves.id ewan.id))
        :pattern "bring the gloves to ewan with ?thing")

      (Beat "air-hand" "air-hand" ewan.id
        "Ewan holds the gloves apart and lets the air reach the damp wool. One cuff turns inside out; he puts it right with his thumb. ‘I can carry them like this while I find the others,’ he says. Beth tips the wet board so the dark side can dry. The tray stays empty, and Ewan keeps the gloves in his hands."
        "Ewan let the gloves air while holding them."
        :after #("return-gloves")
        :pattern "air the wool with ?thing")

      (Beat "private-word" "keep-private-word" mara.id
        "You tell Mara quietly that Ewan will meet the readers at three by the green sign and will speak to them himself. ‘Then I won't call it out,’ she says, just as quietly. Ewan gives her a nod. Mara folds her hands rather than raising her voice, and Beth reaches for the note only after Ewan says she may."
        "Mara heard the time and place privately and agreed not to call."
        :after #("air-hand")
        :pattern "keep the message between us with ?thing")

      (Beat "hand-end" "finish-hand" ewan.id
        "Ewan gathers the cuffs in one hand, leaving the damp wool open to the air. He looks along Bracken Hill toward the green sign. ‘I'll find the others and tell them,’ he says. Mara gives him room to pass. Beth stays by the stand with the folded note, and Ewan takes the first step with his gloves still in his hand."
        "Ewan kept his gloves and planned to tell the readers himself."
        :after #("private-word")
        :pattern "finish with the gloves with ?thing")

      (Beat "note-memory" "ask-note-memory" mara.id
        "Mara speaks in a low voice. ‘I saw one line before Ewan stopped me. I thought Beth had given me a message to read to the readers.’ She looks toward Beth. ‘I should have asked whose words they were.’ She won't say the line aloud. Ewan hears her and gives a small nod without asking her to repeat it."
        "Mara described what she saw before Ewan stopped her."
        :after #("catch-call")
        :pattern "ask ?thing about the writing")

      (Beat "wool-detail" "ask-wool-detail" ewan.id
        "Ewan rubs his thumb against a fingertip. ‘The gloves are wool. I like that they don't shine, and they fit in my pocket when I don't need them.’ He glances toward Beth. ‘A little water won't make them disappear, but I don't want to leave them sitting in it.’ His voice is soft, with a quick smile at the end."
        "Ewan described his gray wool gloves."
        :after #("test-patch")
        :pattern "ask ?thing about the wool")

      (Beat "beth-memory" "ask-beth-memory" beth.id
        "Beth points to the board. ‘I saw the dark patch only after I set the gloves down. The top looked dry to me.’ She holds out her finger to show where she tested it, then lets her hand fall. ‘I was thinking about the note and didn't stop to check.’ She doesn't ask Ewan to say that the mistake didn't matter."
        "Beth described when she noticed the damp patch."
        :after #("test-patch")
        :pattern "ask ?thing what she noticed")

      (Beat "message-detail" "ask-message-detail" ewan.id
        "Ewan looks toward the green sign. ‘The readers need a time and a place. They don't need the line I wrote to Beth.’ He presses his lips together, then adds, ‘I do want them to come. I just don't want the whole street to know how I feel before I start.’ Mara listens without offering to choose his words for him."
        "Ewan explained which details the readers need."
        :after #("compare")
        :pattern "ask ?thing about the message")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {ewan.id road.id beth.id road.id mara.id road.id}
    :props {gloves.id ewan.id note mara.id
            stand road.id board road.id tray road.id}
    :local {note (Entity "item" "the folded note" #("note" "paper")
                   "A sheet of paper folded with the writing inside.")
            stand (Entity "feature" "the small stand" #("stand")
                    "A small stand beside the path, with a flat top.")
            board (Entity "feature" "the board" #("board")
                    "A board beside the path, with a dark patch on its surface.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A pale tray with room for a pair of gloves.")}
    :details {road.id "Bracken Hill has a paved path and a green sign. A small stand, a board and a tray are beside the path."
              gloves.id "A small pair of plain gray wool gloves, with rounded edges and seams."}
    :aliases {ewan.id #("ewan") beth.id #("beth") mara.id #("mara")
              gloves.id #("gloves")}
    :fixtures [gloves.id note stand board tray]
    :open-holders {stand "on" board "on" tray "on"}
    :answers {"where are ewans gloves" glove-place
              "where is the note" note-place
              "what is the plan for the gloves" glove-plan
              "what happened to the board" board-state
              "what did ewan say about the call" call-plan
              "what does mara know" mara-knowledge}
    :village v))

(setv common
  #("catch ewan before the call"
    "suggest a public call to ewan"
    "fold the note with mara"
    "ask ewan to lend a hand"
    "clear a space with beth"
    "test the damp patch with beth"
    "weigh the options with ewan"))

(setv walkthroughs
  {"tray-end"
    (+ common
       #("choose the tray with ewan"
         "set the gloves on the tray with beth"
         "spread the wool with ewan"
         "send the short call with mara"
         "finish beside the tray with ewan"))
   "hand-end"
    (+ common
       #("choose to hold them with ewan"
         "bring the gloves to ewan with beth"
         "air the wool with ewan"
         "keep the message between us with mara"
         "finish with the gloves with ewan"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("where are ewans gloves"
         "where is the note"
         "what happened to the board"
         "ask mara about the writing"
         "ask ewan about the wool"
         "ask beth what she noticed"
         "ask ewan about the message"
         "choose the tray with ewan"
         "what is the plan for the gloves"
         "set the gloves on the tray with beth"
         "where are ewans gloves"
         "spread the wool with ewan"
         "send the short call with mara"
         "what did ewan say about the call"
         "what does mara know"
         "finish beside the tray with ewan"))
   "hand-end"
    (+ common
       #("where are ewans gloves"
         "what is the plan for the gloves"
         "choose to hold them with ewan"
         "what is the plan for the gloves"
         "bring the gloves to ewan with beth"
         "where are ewans gloves"
         "air the wool with ewan"
         "keep the message between us with mara"
         "ask mara about the writing"
         "ask ewan about the wool"
         "ask beth what she noticed"
         "ask ewan about the message"
         "what did ewan say about the call"
         "what does mara know"
         "finish with the gloves with ewan"))})
