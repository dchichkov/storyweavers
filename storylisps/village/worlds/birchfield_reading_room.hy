"An afternoon remembered outside the Birchfield Reading Room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      library (v.fact "birchfield-reading-room")
      road (v.fact "birch-walk")
      steps (v.fact "birchfield-reading-room-reading-steps")
      iona (v.fact "iona-bell")
      mae (v.fact "mae-cole")
      edna (v.fact "edna-marsh"))

(assert (= (library.one "street") road.id))
(assert (library.allowed? "manage" iona.id))
(assert (= (get steps.fields "setting") "outside"))
(assert (= (get mae.fields "pronouns") "she"))
(assert (in iona.id (mae.targets "neighbor")))

(setv entry-room road.id
      anchor-facts #("birchfield-reading-room" "birch-walk"
                     "birchfield-reading-room-reading-steps"
                     "iona-bell" "mae-cole" "edna-marsh")
      board "afternoon-memory-board"
      ledge "afternoon-memory-ledge"
      sheet "afternoon-memory-sheet"
      dry-card "afternoon-memory-dry-card"
      rain-card "afternoon-memory-rain-card")

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-words [w]
  (cond
    (in "read-sheet" w.story)
      "Mae's sheet says, ‘First: dry by the window. Later: rain under the window.’ She says she wrote it that afternoon. It supports that order, though it cannot tell Edna exactly when the first drop fell."
    (in "set-sheet" w.story)
      "The sheet is open for you to read, but you have not yet read its writing. Mae says she made it on the afternoon they are discussing."
    True
      "Mae has a folded sheet from the afternoon. You have not seen its writing, so its marks cannot yet settle anything."))

(defn mae-memory [w]
  (cond
    (in "notice-mistake" w.story)
      "Mae first remembered rain before they began reading. After seeing her own words, she admitted she had taken the dark mark for an early rain mark. She still remembers the two of them taking shelter together later."
    (in "hear-mae" w.story)
      "Mae remembers rain before the reading began and wants Edna to hear about Mae and Iona taking shelter together. She has not yet compared that order with the writing on her sheet."
    True
      "Mae has not yet told you her account of the afternoon."))

(defn iona-memory [w]
  (if (in "hear-iona" w.story)
    "Iona remembers a dry beginning by the wide window and rain later. She wants Edna to hear the beginning, but she does not claim to know the exact minute the rain started."
    "Iona has not yet told you her account of the afternoon."))

(defn edna-story [w]
  (cond
    (in "dry-end" w.story)
      "Edna heard about the dry beginning and the later rain, with the sheet offered as evidence for that order. The sheet is on the ledge; the dry card is on the board."
    (in "rain-end" w.story)
      "Edna heard about Mae and Iona taking shelter together, with the dry beginning placed before the rain. Mae has the folded sheet; the rain card is on the board."
    (in "choose-dry" w.story)
      "You chose to tell Edna about the dry beginning. The account has not yet been given; the choice itself did not move the sheet."
    (in "choose-rain" w.story)
      "You chose to tell Edna about the later shelter. The account has not yet been given; the choice itself did not move the sheet."
    (in "hear-edna" w.story)
      "Edna wants one part of the afternoon to tell, with enough of the order to make sense of it. She has not yet received your account."
    True
      "Edna has not yet explained what she wants to hear."))

(defn evidence-state [w]
  (cond
    (in "notice-mistake" w.story)
      "The time is not proved by the dark mark alone. Mae says she wrote the words that afternoon, and those words put the dry window before the rain. Her earlier reading of the mark was a mistake."
    (in "read-sheet" w.story)
      "The words put the dry window first and the rain later. Mae says she wrote them that afternoon. The dark mark still needs an explanation."
    (in "set-sheet" w.story)
      "Mae has opened her sheet on the board. It is visible, but you have not yet read the words or asked about the dark mark."
    True
      "The folded sheet is with Mae. Neither its words nor its dark mark has been checked in this conversation."))

(defn card-state [w]
  (cond
    (in "mark-dry" w.story)
      (+ "You set out the dry card. " (at-item w dry-card))
    (in "mark-rain" w.story)
      (+ "You set out the rain card. " (at-item w rain-card))
    True
      "No card has been set out. Choosing what to tell Edna does not place either card."))

(setv story-type
 (connected-story
  "The Afternoon by the Window" road.id
  "‘It was raining before we opened the book,’ Mae says. ‘No,’ says Iona, ‘the window was dry.’ Edna has stopped on Birch Walk with a question about the afternoon Mae and Iona spent by the reading room window. Mae has a folded sheet from that day. Find out what it can show, then decide which part Edna should hear."
  "Hear both of them, examine the sheet, and give Edna one supported account."
  {"dry-end" #("dry-beginning" "The sheet remains open on the ledge, beside the story of the dry beginning.")
   "rain-end" #("later-shelter" "Mae holds the folded sheet, and Edna has the story of the later shelter.")}
  #(
    (Beat "hear-mae" "hear-mae" mae.id
      "Mae taps the folded sheet against her palm. ‘Rain first. I remember the sound on the glass before we opened the book.’ Her warm voice slows. ‘I want Edna to hear how we stayed together under that window, not just that we read.’ Edna begins to repeat ‘rain first,’ and Iona raises a hand."
      "Mae remembered rain first and wanted to tell about the shelter."
      :pattern "ask ?thing for her afternoon")

    (Beat "hear-iona" "hear-iona" iona.id
      "Iona shakes her head, her voice soft enough that Edna leans nearer. ‘The light came in clear when we began. I remember the dry sill and Mae turning a page. Rain came later.’ She wants Edna to hear that bright beginning. ‘I could be wrong about the minute,’ she adds, ‘but not about why I remember it.’"
      "Iona remembered a dry beginning and wanted Edna to hear it."
      :after #("hear-mae")
      :pattern "ask ?thing for her account")

    (Beat "hear-edna" "hear-edna" edna.id
      "Edna studies their faces rather than the folded paper. ‘I want a part I can tell again,’ she says. ‘Not a contest about who has the better memory.’ The reading room door is shut behind her, its green trim bright against the brick. She asks you to look for something Mae and Iona can both consider before you choose."
      "Edna asked for one part of the afternoon and some evidence."
      :after #("hear-iona")
      :pattern "ask ?thing what she wants")

    (Beat "set-sheet" "set-sheet" mae.id
      "Mae opens her hand. ‘I drew this that afternoon, and wrote on it too. You may open it here.’ You lift the folded sheet from her palm and spread it on the small board beside the public walk. A dark patch crosses one corner; two short lines of writing lie beneath the drawing of a window."
      "The visitor opened Mae's sheet on the board."
      :after #("hear-edna")
      :reveal #(#(sheet board))
      :pattern "spread the sheet with ?thing")

    (Beat "read-sheet" "read-sheet" sheet
      "You read aloud: ‘First: dry by the window. Later: rain under the window.’ Mae bends close, following each word with a finger. The drawing shows two small figures and a wide window, though it cannot show when the rain began. ‘I wrote that before I went home,’ she says. Iona lets out a long breath."
      "Mae's reported words from that day put the dry window before the rain."
      :after #("set-sheet")
      :pattern "read the writing on ?thing")

    (Beat "notice-mistake" "notice-mistake" mae.id
      "Mae points at the dark corner. ‘I thought that was rain, and I thought I drew it first.’ She turns the edge toward the light. The patch is on top of the window line, not under it. ‘I made that mark later. I put too much pencil there.’ She smiles at Iona. ‘I had the order wrong.’"
      "Mae recognized her mistake about the dark mark and the order."
      :after #("read-sheet")
      :pattern "compare the dark mark with ?thing")

    (Beat "compare-accounts" "compare-accounts" iona.id
      "Iona traces the air above the words, leaving the paper untouched. ‘The writing helps with the order. It doesn't tell us the first minute of rain.’ Mae nods. ‘And it doesn't say how it felt when we stayed there together.’ Edna waits beside the board. You can give her the dry beginning or the later shelter."
      "Mae and Iona distinguished the written order from their memories."
      :after #("notice-mistake")
      :pattern "weigh the accounts with ?thing")

    (Beat "choose-dry" "choose-dry" edna.id
      "You tell Edna you will start with the dry window. Iona's quick smile appears; Mae tilts her head, listening. ‘Then let me see the words too,’ Edna says. The sheet remains open on the board. You have chosen the part to tell, not moved the paper or given the account yet."
      "The visitor chose the dry beginning without moving the sheet."
      :after #("compare-accounts") :group "afternoon-choice"
      :pattern "choose the dry beginning for ?thing")

    (Beat "mark-dry" "mark-dry" board
      "You bring out a small card marked ‘dry first’ and set it on the board, clear of Mae's writing. It gives Edna a place to begin without covering the drawing. Mae watches your hand. ‘That part is in my words,’ she says, ‘even if I forgot it when I saw the dark corner.’ The sheet is still on the board."
      "The dry card was placed on the board."
      :after #("choose-dry")
      :reveal #(#(dry-card board))
      :pattern "mark the dry beginning on ?thing")

    (Beat "display-sheet" "display-sheet" sheet
      "Mae agrees when you ask to move her sheet. You lift it from the board and lay it open on the low ledge beside Edna. Its writing faces her; the dry card stays on the board. Edna bends to read both lines, then looks back at Mae and Iona. ‘There is a later line as well,’ she says."
      "The visitor moved the open sheet to the ledge."
      :after #("mark-dry")
      :reveal #(#(sheet ledge))
      :pattern "show the open writing on ?thing")

    (Beat "dry-end" "tell-dry" edna.id
      "‘They began by the dry window,’ you tell Edna. ‘Mae's writing from that afternoon puts the rain later. It cannot give us the minute.’ Edna reads the sheet once more. Iona points out the drawn window without touching it, and Mae adds that they stayed together when the rain came. The sheet remains open on the ledge."
      "Edna heard the dry beginning with the later rain in order."
      :after #("display-sheet")
      :pattern "tell the dry beginning to ?thing")

    (Beat "choose-rain" "choose-rain" edna.id
      "You tell Edna you will start with Mae and Iona taking shelter together. Mae's face grows bright, and Iona nods toward the second line of writing. ‘I want to hear the beginning too, if it belongs there,’ Edna says. The sheet remains open on the board. Choosing this part has not folded or moved it."
      "The visitor chose the later shelter without moving the sheet."
      :after #("compare-accounts") :group "afternoon-choice"
      :pattern "choose the later shelter for ?thing")

    (Beat "mark-rain" "mark-rain" board
      "You bring out a small card marked ‘rain later’ and set it on the board, beside the open sheet. Mae reads the card and gives a little laugh. ‘Later, yes. I can keep the sound of it without putting it at the start.’ Iona watches the drawing while Edna waits for you to finish preparing the account."
      "The rain card was placed on the board."
      :after #("choose-rain")
      :reveal #(#(rain-card board))
      :pattern "mark the later shelter on ?thing")

    (Beat "fold-sheet" "fold-sheet" sheet
      "Mae asks for her sheet back before you speak. You fold it along its old crease and hand it to her; she holds it against her coat. The rain card remains visible on the board. ‘I can open the sheet again if Edna wants the words,’ Mae says. Edna nods, ready to listen first."
      "The visitor folded the sheet and returned it to Mae."
      :after #("mark-rain")
      :reveal #(#(sheet mae.id))
      :pattern "fold the evidence in ?thing")

    (Beat "rain-end" "tell-rain" edna.id
      "‘They began at a dry window,’ you tell Edna, ‘and later stayed together while the rain sounded on the glass.’ Mae holds the folded sheet and adds that its writing puts the rain later. Edna repeats the order softly, then asks what they were reading. Iona laughs. ‘That is another thing we may remember differently.’"
      "Edna heard how Mae and Iona took shelter together after the rain began."
      :after #("fold-sheet")
      :pattern "tell the later shelter to ?thing")

    (Beat "mae-drawing" "ask-drawing" mae.id
      "Mae describes how she made the drawing: a broad window first, then two figures small enough to fit beside it. ‘I wanted the page to hold the place, not make us look important.’ She used pencil for the window, the figures and the corner. The drawing matters to her because both Mae and Iona are there."
      "Mae described making the drawing of Mae and Iona."
      :after #("hear-mae")
      :pattern "ask ?thing about making the drawing")

    (Beat "iona-window" "ask-window" iona.id
      "Iona describes the wide window of the reading room. ‘I remember the light on the sill, and Mae's hand turning the page. I was pleased we had a quiet place for a while.’ She is careful about the limits of that memory: she cannot say exactly when the weather changed just from remembering the light."
      "Iona described her memory of the window and its limits."
      :after #("hear-iona")
      :pattern "ask ?thing about the window")

    (Beat "edna-listener" "ask-listener" edna.id
      "Edna says she likes a story with a place she can picture. ‘A window is enough to start me. Give me the part you think worth carrying, and tell me if something is only a guess.’ Her quiet voice carries along the paved walk. She would rather hear a small, clear account than an invented detail told confidently."
      "Edna explained what makes an account useful to her."
      :after #("hear-edna")
      :pattern "ask ?thing about listening")
   )
  :rooms [road.id library.id]
  :closed [library.id]
  :cast {iona.id road.id mae.id road.id edna.id road.id}
  :props {board road.id ledge road.id sheet mae.id dry-card None rain-card None}
  :local {board (Entity "feature" "the small board" #("board")
                  "A small board set beside the public walk, with room for a sheet and a card.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low ledge beside the walk, where an open sheet can be read.")
          sheet (Entity "feature" "Mae's afternoon sheet" #("sheet" "afternoon sheet")
                  "Mae's sheet has a drawing of a wide window, a dark corner and two lines of writing.")
          dry-card (Entity "feature" "the dry card" #("dry card")
                     "A small card marked ‘dry first’.")
          rain-card (Entity "feature" "the rain card" #("rain card")
                      "A small card marked ‘rain later’.")}
  :fixtures [board ledge sheet dry-card rain-card]
  :open-holders {board "on" ledge "on"}
  :aliases {iona.id #("iona") mae.id #("mae") edna.id #("edna")
            library.id #("reading room") road.id #("walk")}
  :details {road.id "Birch Walk is paved and quiet outside the brick reading room. Its wide window faces the walk; the green-trimmed door is shut."
            library.id "The reading room's wooden door is shut. The conversation and the evidence are outside."}
  :answers {"where is the afternoon sheet" sheet-place
            "what does the sheet say" sheet-words
            "what did mae remember" mae-memory
            "what did iona remember" iona-memory
            "what will edna hear" edna-story
            "what is the evidence" evidence-state
            "where are the cards" card-state}
  :village v))

(setv common
  #("ask mae for her afternoon"
    "ask iona for her account"
    "ask edna what she wants"
    "where is the afternoon sheet"
    "spread the sheet with mae"
    "where is the afternoon sheet"
    "read the writing on sheet"
    "compare the dark mark with mae"
    "weigh the accounts with iona"))

(setv dry-route
  #("choose the dry beginning for edna"
    "where is the afternoon sheet"
    "mark the dry beginning on board"
    "where is the afternoon sheet"
    "show the open writing on sheet"
    "where is the afternoon sheet"
    "tell the dry beginning to edna"))

(setv rain-route
  #("choose the later shelter for edna"
    "where is the afternoon sheet"
    "mark the later shelter on board"
    "where is the afternoon sheet"
    "fold the evidence in sheet"
    "where is the afternoon sheet"
    "tell the later shelter to edna"))

(setv walkthroughs
  {"dry-end" (+ common dry-route)
   "rain-end" (+ common rain-route)})

(setv optional-questions
  #("ask mae about making the drawing"
    "ask iona about the window"
    "ask edna about listening"
    "what is the evidence"
    "what did mae remember"
    "what did iona remember"
    "where are the cards"
    "what will edna hear"))

(setv optional-walkthroughs
  {"dry-end" (+ common optional-questions dry-route)
   "rain-end" (+ common optional-questions rain-route)})
