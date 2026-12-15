"A sheet on Dock End gives an early guest two ways to join in."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "eli-fay-pencil")
      eli (v.fact "eli-fay")
      zora (v.fact "zora-fay")
      vik (v.fact "vik-crow")
      home (v.fact "kingfisher-27-dock-end")
      street (v.fact "dock-end")
      sheet "early-sheet-paper"
      board "early-sheet-board"
      patch "early-sheet-patch"
      table "early-sheet-table"
      clip "early-sheet-clip")

(assert (and (= (pencil.one "owner") eli.id)
             (= (pencil.one "kept-at") home.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (pencil.allowed? "lend" eli.id)
             (pencil.allowed? "shift" eli.id)))
(assert (and (= (get eli.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in vik.id (zora.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("eli-fay-pencil" "eli-fay" "zora-fay" "vik-crow"
                     "kingfisher-27-dock-end" "dock-end"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn invitation-state [w]
  (cond
    (in "clear-invitation" w.story)
      "Eli meant Vik could help as soon as he arrived. Vik had thought he was meant to wait until Eli was ready."
    (in "wind-mistake" w.story)
      "Vik heard Eli say to come when he was ready and thought he should wait. They haven't yet compared what each meant."
    True
      "Eli has called to Vik, but they haven't yet spoken about what the invitation meant."))

(defn early-state [w]
  (cond
    (in "clear-invitation" w.story)
      "Vik arrived early and is welcome to join in now. He has said he would like to help make the sheet."
    (in "wind-mistake" w.story)
      "Vik arrived early. He is waiting because he thinks Eli wants him to wait."
    True
      "Vik has arrived early. Eli has called to him across the paving."))

(defn choice-state [w]
  (cond
    (in "choose-draw" w.story)
      "Vik chose to draw a boat on the sheet. Eli chose the table as the place for it."
    (in "choose-words" w.story)
      "Vik chose to say the words for the visitor to write. Eli chose the clip as the place for the sheet."
    (in "make-plan" w.story)
      "Vik can draw, or he can say the words while the visitor writes. Nobody has chosen yet."
    True
      "They haven't settled how Vik will help make the sheet."))

(defn sheet-mark [w]
  (cond
    (in "draw-boat" w.story)
      "Vik drew a boat on the sheet with Eli's pencil."
    (in "write-words" w.story)
      "The visitor wrote Vik's words, Vik is here early, on the sheet."
    True
      "The sheet has no writing or drawing on it yet."))

(defn wind-state [w]
  (if (in "wind-mistake" w.story)
    (+ "The wind carried the sheet from the board to the patch. "
       (sheet-place w))
    (+ "The sheet hasn't blown off the board. " (sheet-place w))))

(setv story-type
 (connected-story
  "Vik's Early Sheet"
  street.id
  "Eli is trying to keep a sheet of paper on a small board on Dock End. A corner lifts in the breeze. Vik has arrived early and is standing a few steps away; Eli calls, ‘Come and help when you're ready!’ Zora holds a folding table steady nearby. Eli has brought his gray pencil out from home, and he wants to make something with Vik before they walk on."
  "Help Eli and Vik understand the invitation, then make a sheet that includes Vik."
  {"draw-end" #("boat-on-table" "The boat sheet stays on the table while Vik and Eli stand together beside it.")
   "words-end" #("words-on-clip" "The words stay on the clip where Vik and Eli can read them together.")}
  #((Beat "steady-start" "steady-start" eli.id
     "You press the lifting corner against the board. Eli keeps another corner flat with his left hand. ‘I thought Vik would like to make a sheet with me,’ he says in a low voice. ‘He came early!’ Vik smiles, but he doesn't come any closer. The paper makes a small dry sound under your fingers, and Zora shifts her foot against the table."
     "Eli wants Vik to help make a sheet."
     :pattern "steady the corner with ?thing")
    (Beat "wind-mistake" "wind-mistake" vik.id
     "You call to Vik to catch the corner. ‘I thought I was meant to wait until Eli was ready,’ he says, and holds back for a moment. The corner slips from your fingers. A gust lifts the whole sheet from the board and drops it onto a clear patch of paving. Eli's face falls. ‘I meant you could come now!’"
     "Vik held back; the wind moved the sheet to the patch."
     :after #("steady-start")
     :reveal #(#(sheet patch))
     :pattern "signal ?thing to catch the corner")
    (Beat "clear-invitation" "clear-invitation" vik.id
     "You invite Vik to tell Eli what he heard. ‘I heard “when you're ready” and thought you meant when you were ready,’ Vik says. Eli shakes his head. ‘I meant when you were ready, Vik. I wanted you here early.’ Vik lets out a breath. ‘I am ready. I didn't want to get in your way.’"
     "Eli and Vik found the two meanings in the invitation."
     :after #("wind-mistake")
     :pattern "invite ?thing to explain")
    (Beat "lend-pencil" "lend-pencil" eli.id
     "Eli takes his gray pencil from his pocket and offers it to you. ‘You can use it for our sheet,’ he says. ‘Vik can use it too, if he wants to draw. Please bring it back to me afterward.’ The wood feels light in your hand. Vik watches the paper on the paving rather than reaching for the pencil."
     "Eli lent his pencil for the sheet."
     :after #("clear-invitation")
     :reveal #(#(pencil.id "pack"))
     :pattern "ask ?thing to lend the pencil")
    (Beat "lift-sheet" "lift-sheet" eli.id
     "You and Eli lift the sheet from the patch and lay it back on the board. One edge is a little dusty, but the paper is still whole. Zora puts a finger on the corner until Eli has both hands free. ‘That was a short trip,’ she says. Vik comes alongside the board instead of waiting several steps away."
     "The visitor and Eli returned the sheet to the board."
     :after #("lend-pencil")
     :reveal #(#(sheet board))
     :pattern "lift the sheet with ?thing")
    (Beat "try-idea" "try-idea" vik.id
     "Vik points to the blank paper. ‘I could draw a boat. It might come out a bit wonky, but I like drawing boats.’ He pauses. ‘Or I could say what I want it to say, if you'd rather write.’ Eli looks at him. ‘I didn't know you liked drawing them.’ Vik smiles. ‘You didn't ask me yet.’"
     "Vik offered a drawing or words."
     :after #("lift-sheet")
     :pattern "try an idea with ?thing")
    (Beat "make-plan" "make-plan" eli.id
     "Eli looks from the table to a low clip on the board. ‘A boat could lie flat on the table,’ he says. ‘Words could hang on the clip so we can read them standing up.’ Vik likes both ideas. You can help him choose one; Eli keeps his hand on the sheet while they decide. Neither place has the paper yet."
     "Eli offered a different place for each kind of sheet."
     :after #("try-idea")
     :pattern "compare the places with ?thing")
    (Beat "choose-draw" "choose-draw" vik.id
     "‘The boat, please,’ Vik says. ‘I came early enough to draw it without hurrying.’ Eli points to the table and asks you to help move the sheet there. Zora keeps the table steady. The sheet is still on the board, and the pencil is still yours to use for the moment. Vik holds out an empty hand but waits."
     "Vik chose to draw; the sheet has not moved yet."
     :after #("make-plan") :group "sheet-choice"
     :pattern "choose the boat with ?thing")
    (Beat "table-sheet" "table-sheet" eli.id
     "You lift the sheet with Eli and set it flat on the folding table. Zora holds the edge while you smooth the paper. The dusty corner stays visible, a little gray against the white. ‘There,’ says Eli. ‘A whole wide place for your boat.’ Vik bends to see, keeping his hands clear until you offer the pencil."
     "The visitor and Eli moved the sheet onto the table."
     :after #("choose-draw")
     :reveal #(#(sheet table))
     :pattern "set the sheet on the table with ?thing")
    (Beat "draw-boat" "draw-boat" vik.id
     "You pass Eli's pencil to Vik. He draws a low boat with a tall sail, slowly enough that the paper doesn't slide. ‘The sail is leaning,’ he says. Eli tilts his head. ‘Then the wind is helping it.’ Vik adds a short line for the water and sets the pencil in his own hand, looking pleased rather than hurried."
     "Vik drew a boat and holds Eli's pencil."
     :after #("table-sheet") :carry #(pencil.id)
     :reveal #(#(pencil.id vik.id))
     :pattern "offer the pencil for a boat to ?thing")
    (Beat "draw-end" "draw-end" eli.id
     "Vik gives the pencil back to Eli, who tucks it into his pocket. The boat stays on the table, its sail leaning toward the dusty corner. ‘Can we show it to you before you go?’ Eli asks Zora. She bends down beside them. Vik points out the water line, and Eli adds, ‘He was here early enough to make all of it.’"
     "Vik returned the pencil; the boat sheet remains on the table."
     :after #("draw-boat")
     :reveal #(#(pencil.id eli.id))
     :pattern "show the boat to ?thing")
    (Beat "choose-words" "choose-words" vik.id
     "‘The words, please,’ Vik says. ‘I know what I want them to say.’ Eli points to the low clip and asks you to help put the sheet there. Zora steadies the board while they make room. The sheet is still flat on the board; choosing the clip hasn't moved it. Vik tries the words softly under his breath."
     "Vik chose words; the sheet has not moved yet."
     :after #("make-plan") :group "sheet-choice"
     :pattern "choose the words with ?thing")
    (Beat "clip-sheet" "clip-sheet" eli.id
     "You and Eli lift the sheet and fasten its top edge on the low clip. The paper hangs against it, with the dusty corner at the bottom. Zora releases the board, and the sheet stays in place. Vik takes a step back. ‘I can see that without bending,’ he says. Eli leaves space beside him for you to write."
     "The visitor and Eli moved the sheet onto the clip."
     :after #("choose-words")
     :reveal #(#(sheet clip))
     :pattern "fasten the sheet with ?thing")
    (Beat "write-words" "write-words" vik.id
     "Vik says, ‘Please write: Vik is here early.’ You use Eli's pencil to make the letters large on the hanging sheet. Eli reads them aloud, slowly, and Vik gives a little bow. ‘That's exactly what I wanted,’ he says. You keep the pencil in your hand; the sheet remains on the clip, with the words easy to see."
     "The visitor wrote Vik's words on the sheet."
     :after #("clip-sheet") :carry #(pencil.id)
     :pattern "write the early words for ?thing")
    (Beat "words-end" "words-end" eli.id
     "You return the pencil to Eli. He slips it into his pocket and stands beside Vik to read the sheet again. Zora comes around the board to see the letters. ‘I can see them from here,’ she says. Vik points to his name. ‘I didn't have to wait to be on it after all.’ The paper hangs on the clip."
     "The visitor returned the pencil; the words remain on the clip."
     :after #("write-words") :carry #(pencil.id)
     :reveal #(#(pencil.id eli.id))
     :pattern "read the early words with ?thing")
    (Beat "early-story" "early-story" vik.id
     "Vik says he arrived before he expected to see the others. ‘I nearly walked on and came back later, but I saw Eli with the board.’ He taps the side of his boot. ‘I didn't want to arrive and start doing things nobody had asked me to do.’ He is glad Eli told him what the invitation meant."
     "Vik explained why he waited when he arrived early."
     :after #("clear-invitation")
     :pattern "ask ?thing about arriving early")
    (Beat "eli-voice" "eli-voice" eli.id
     "‘I wanted Vik to help make it, not just look at it,’ Eli says. ‘I said “when you're ready” because I thought he might have something else to do first.’ He rubs a dusty fingertip on his trouser leg. ‘Next time I can say he can come straight over. That takes more words, but he can hear them.’"
     "Eli explained what he meant by the invitation."
     :after #("clear-invitation")
     :pattern "ask ?thing what he meant")
    (Beat "zora-wind" "zora-wind" zora.id
     "Zora looks at the clear patch. ‘I saw the sheet lift before I could reach it. It went farther than I thought it would.’ She moves her hand like a little boat on water, then laughs. ‘I was holding the table, not watching the corner. You two saw the wind get under it before I did.’"
     "Zora described seeing the sheet blow onto the paving."
     :after #("wind-mistake")
     :pattern "ask ?thing about the gust")
    (Beat "pencil-detail" "pencil-detail" eli.id
     "Eli says the pencil is his, and that he keeps it at the desk at home. ‘It's gray all round, and the wood smells good when it's close to your nose.’ He curls his left hand as though holding it. ‘I like this one because it fits my hand. I brought it out because I wanted to make the sheet.’"
     "Eli described his pencil and why he brought it."
     :after #("lend-pencil")
     :pattern "ask ?thing about his pencil")
    (Beat "vik-boat" "vik-boat" vik.id
     "‘A boat doesn't have to be straight to look as if it can move,’ Vik says. He draws a shape in the air with one finger. ‘A little lean can make the sail look full of wind. I like a bit of water under it too, so it isn't just a boat hanging in the air.’ Eli follows his finger."
     "Vik described how he likes to draw a boat."
     :after #("try-idea")
     :pattern "ask ?thing about drawing boats")
    (Beat "zora-words" "zora-words" zora.id
     "‘Those two heard the same words in different ways,’ Zora says softly. ‘I heard Eli calling, but I didn't know what Vik thought he meant until Vik said it.’ She gives Vik a quick smile. ‘I'm glad you said it out loud.’ Vik nods. ‘I nearly kept quiet. I thought I'd made a mistake just by coming early.’"
     "Zora heard the call but learned Vik's meaning from him."
     :after #("clear-invitation")
     :pattern "ask ?thing about the call"))
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {eli.id street.id zora.id street.id vik.id street.id}
  :props {pencil.id eli.id sheet board board street.id patch street.id
          table street.id clip street.id}
  :local {sheet (Entity "feature" "the sheet" #("sheet" "paper")
                        "A whole sheet of paper with a dusty corner.")
          board (Entity "feature" "the small board" #("board")
                        "A small board brought out for the sheet.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch of paving beside the board.")
          table (Entity "feature" "the folding table" #("table")
                        "Zora's folding table stands on the public street.")
          clip (Entity "feature" "the low clip" #("clip")
                       "A low clip beside the board can hold the top of a sheet.")}
  :fixtures [sheet board patch table clip]
  :open-holders {board "on" patch "on" table "on" clip "on"}
  :aliases {eli.id #("eli") zora.id #("zora") vik.id #("vik")
            pencil.id #("pencil")}
  :answers {"where is the sheet" sheet-place
            "where is elis pencil" pencil-place
            "what did the invitation mean" invitation-state
            "why is vik here early" early-state
            "how will vik help" choice-state
            "what is on the sheet" sheet-mark
            "what did the wind do" wind-state}
  :village v))

(setv common
  #("steady the corner with eli"
    "where is the sheet"
    "signal vik to catch the corner"
    "where is the sheet"
    "invite vik to explain"
    "where is elis pencil"
    "ask eli to lend the pencil"
    "where is elis pencil"
    "where is the sheet"
    "lift the sheet with eli"
    "where is the sheet"
    "try an idea with vik"
    "compare the places with eli"))

(setv draw-route
  #("choose the boat with vik"
    "where is the sheet"
    "set the sheet on the table with eli"
    "where is the sheet"
    "where is elis pencil"
    "offer the pencil for a boat to vik"
    "where is elis pencil"
    "what is on the sheet"
    "show the boat to eli"))

(setv words-route
  #("choose the words with vik"
    "where is the sheet"
    "fasten the sheet with eli"
    "where is the sheet"
    "write the early words for vik"
    "what is on the sheet"
    "where is elis pencil"
    "read the early words with eli"))

(setv walkthroughs
  {"draw-end" (+ common draw-route)
   "words-end" (+ common words-route)})

(setv optional-walkthroughs
  {"draw-end"
   (+ common
      #("ask vik about arriving early"
        "ask eli what he meant"
        "ask zora about the gust"
        "ask eli about his pencil"
        "ask vik about drawing boats"
        "ask zora about the call")
      draw-route)
   "words-end"
   (+ common
      #("ask zora about the call"
        "ask eli about his pencil"
        "ask vik about arriving early"
        "ask eli what he meant"
        "ask zora about the gust"
        "ask vik about drawing boats")
      words-route)})
