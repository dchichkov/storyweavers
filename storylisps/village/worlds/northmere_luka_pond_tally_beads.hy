"Six red beads and a page on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      beads (v.fact "luka-pond-tally-beads")
      luka (v.fact "luka-pond")
      asha (v.fact "asha-finn")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      note "pond-count-note"
      sketch "pond-count-sketch"
      tray "pond-count-tray"
      board "pond-count-board")

(assert (= (get beads.fields "count") 6))
(assert (and (= (beads.attribute "base") "wood")
             (= (beads.one "owner") luka.id)
             (beads.allowed? "shift" luka.id)))
(assert (and (= (get luka.fields "pronouns") "he")
             (= (get asha.fields "pronouns") "she")
             (< (get luka.fields "age") (get asha.fields "age"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get orla.fields "pronouns") "she")
             (in asha.id (orla.targets "child"))))

(setv entry-room street.id
      anchor-facts #("luka-pond-tally-beads" "luka-pond" "asha-finn"
                     "orla-finn" "northmere-27-basin-edge" "basin-edge"))

(defn bead-place [w]
  (at-item w beads.id))

(defn note-place [w]
  (at-item w note))

(defn sketch-place [w]
  (at-item w sketch))

(defn count-answer [w]
  (cond
    (in "correct-count" w.story)
      "Luka used one bead for each pass. Asha now accepts that six passes need not mean six boats."
    (in "compare-sketch" w.story)
      "The two drawings have a stripe and two small cuts in common. Luka says they show the same boat going out and coming back."
    (in "count-beads" w.story)
      "There are six beads. Luka says each one stood for a pass, not a different boat."
    (in "challenge" w.story)
      "Luka says Asha's six boats may be a count of passes instead. The beads have not settled the question by themselves."
    True
      "Asha wrote six boats. Luka wants her to wait before giving that number to Orla."))

(defn note-answer [w]
  (cond
    (in "write-return" w.story)
      "The note says that Luka saw the striped boat turn and come back."
    (in "write-count" w.story)
      "The note says six passes, not necessarily six boats."
    True
      "The note still says six boats. Asha wrote that before Luka said otherwise."))

(defn memory-answer [w]
  (cond
    (in "correct-count" w.story)
      "Asha remembers three passes and then three more. She first called them six boats; she now accepts Luka's correction."
    (in "hear-asha" w.story)
      "Asha remembers three passes and then three more. She thought each pass was a different boat."
    True
      "Asha wrote six boats, but she has not yet explained how she counted."))

(defn luka-answer [w]
  (cond
    (in "compare-sketch" w.story)
      "Luka remembers a striped boat going out and coming back. His two drawings share a stripe and two cuts; they support his memory, though a drawing alone cannot prove it."
    (in "challenge" w.story)
      "Luka remembers a boat coming back. He says he counted passes, not separate boats."
    True
      "Luka has not yet explained why he wants Asha to wait."))

(defn orla-answer [w]
  (cond
    (in "tell-return" w.story)
      "Orla has heard about the striped boat's return. The note can give her that memory to keep."
    (in "tell-count" w.story)
      "Orla has heard that the six beads counted passes, not necessarily six boats."
    (in "choose-return" w.story)
      "Luka and the visitor chose the return for Orla, but have not told her yet."
    (in "choose-count" w.story)
      "Luka and the visitor chose the count for Orla, but have not told her yet."
    (in "ask-orla" w.story)
      "Orla wants one useful line from the afternoon. She has not heard either chosen account yet."
    True
      "Orla has not yet heard Asha and Luka's account."))

(setv story-type
  (connected-story
    "The Boat That Passed Twice" street.id
    "A gust flips Asha's note onto the pavement. In large letters it says SIX BOATS. Luka reaches for the page, then stops. ‘Wait,’ he says. ‘One of them came back.’ Asha looks from him to Orla, who has come to hear what Asha and Luka saw that afternoon. A shallow tray and a small display board stand beside them on Basin Edge."
    "Help Luka and Asha test their memories, then choose what to tell Orla."
    {"count-end" #("the-count-on-show"
                   "The note stays on the display board. Orla can read the count, and anyone passing can see the careful line.")
     "return-end" #("the-return-in-hand"
                    "Orla keeps the folded note. The display board is empty, and Asha and Luka's small boat story is hers to carry.")}
    #(
      (Beat "challenge" "question-count" luka.id
        "Luka points at the fallen page. ‘I didn't count six boats,’ he says, his voice bright despite his quick glance at Asha. ‘I counted six times a boat went past us.’\n\nAsha opens her mouth, then shuts it. Orla waits without picking up the note. Luka says he remembers one boat coming back, but he wants to show his friend why."
        "Luka distinguished passes from boats."
        :pattern "ask ?thing about the count")

      (Beat "catch-note" "rescue-page" asha.id
        "You catch the page before the breeze can turn it again. Asha holds the shallow tray steady while you lay the page on it. The words SIX BOATS face up, with a little chalk dust at the edge.\n\n‘That's what I thought,’ she says. ‘Please don't rub it out yet. I want to know where I went wrong, if I did.’"
        "The visitor moved Asha's note from the pavement onto the tray."
        :after #("challenge")
        :reveal #(#(note tray))
        :pattern "catch the page with ?thing")

      (Beat "hear-asha" "hear-memory" asha.id
        "Asha holds up three fingers, lowers them, then holds them up again. ‘Three went past. Later three went past the other way. I thought that made six boats.’\n\nShe smiles at Luka. ‘You were moving your beads each time. I thought you were counting boats too.’ The chalk on her fingers leaves a pale mark on her sleeve."
        "Asha explained why she wrote six boats."
        :after #("catch-note")
        :pattern "hear the afternoon from ?thing")

      (Beat "show-beads" "show-beads" luka.id
        "Luka opens his hand. Six red wooden beads lie on their string. He sets his beads on the tray beside the note; the round edges make a soft sound against the wood.\n\n‘They're mine,’ he says. ‘I brought them out from home. Watch how I used them, please. I wasn't trying to count how many boats there were.’"
        "Luka placed his own tally beads on the tray."
        :after #("challenge" "catch-note")
        :reveal #(#(beads.id tray))
        :pattern "ask ?thing to show the beads")

      (Beat "count-beads" "trace-passes" beads.id
        "You point to the beads one by one as Luka tells the story. He touches each bead for a pass: three going out, then three coming back. Six beads, six passes.\n\nAsha leans close. ‘I saw you count. I didn't ask what you were counting.’ Luka nods, but says the beads alone cannot show whether a boat returned."
        "The six beads recorded six passes, not six identified boats."
        :after #("show-beads")
        :pattern "trace the passes on ?thing")

      (Beat "show-sketch" "unfold-sketch" luka.id
        "Luka takes a folded sheet from his pouch and opens it on the tray. He made two quick drawings that afternoon, one before the boat turned and one as it came back. Blue chalk has rubbed onto the fold.\n\n‘I wanted to draw the stripe,’ he says. ‘Asha was looking the other way when I saw it turn.’ He keeps one finger beside each picture."
        "Luka opened his two drawings on the tray."
        :after #("show-beads")
        :reveal #(#(sketch tray))
        :pattern "ask ?thing to unfold the drawing")

      (Beat "compare-sketch" "match-drawings" sketch
        "You compare the two little boats. Each has a blue stripe and two small nicks at one end. The bows point in different directions. Luka taps the nicks. ‘I saw those before it turned, and again when it came back.’\n\nAsha looks closely. A drawing cannot prove that both pictures show the same boat, but the marks fit Luka's account."
        "The matching marks support Luka's memory of a return."
        :after #("count-beads" "show-sketch")
        :pattern "compare the boats on ?thing")

      (Beat "correct-count" "accept-correction" asha.id
        "Asha studies the two drawings, then looks at Luka. ‘You were right to stop me. I saw six passes; I don't know that I saw six boats.’\n\nLuka grins. ‘I was trying to tell you!’ Asha laughs and gives him room beside the tray. She still remembers both groups of three, but she no longer treats the groups as six separate boats."
        "Asha accepted Luka's correction without changing her memory of six passes."
        :after #("hear-asha" "compare-sketch")
        :pattern "offer the correction to ?thing")

      (Beat "ask-orla" "ask-for-line" orla.id
        "Orla takes off her glasses and wipes one lens on her sleeve. ‘I only asked for one line about your afternoon,’ she says. ‘I can hear about the count, or I can hear about the boat that returned. Which would you like me to have?’\n\nAsha looks at Luka. He looks at you, then at the note, still lying on the tray."
        "Orla invited Asha and Luka to choose one account."
        :after #("correct-count")
        :pattern "ask ?thing what she wants to hear")

      (Beat "choose-count" "choose-count" luka.id
        "You suggest telling Orla about the count. Luka presses one finger beside the beads. ‘Then we should say passes,’ he says. Asha agrees and offers you her chalk.\n\nThe note still says SIX BOATS. Nobody has changed or moved it yet. Luka points toward the little display board: the corrected line could go there for people passing on the street."
        "Luka chose the count; the note has not yet been changed."
        :after #("ask-orla")
        :group "account-choice"
        :pattern "choose the count with ?thing")

      (Beat "write-count" "write-passes" note
        "You rub out SIX BOATS and write SIX PASSES, NOT NECESSARILY SIX BOATS. Asha steadies the page with the side of her hand. The chalk makes a dry scratch, and the new line is smaller than the old one.\n\nLuka reads it slowly. ‘That says what my beads can tell us,’ he says. The note remains on the tray."
        "The visitor changed the note to the careful count."
        :after #("choose-count")
        :pattern "write the careful count on ?thing")

      (Beat "tell-count" "tell-count" orla.id
        "You tell Orla that Luka counted six passes, not necessarily six boats. Asha adds that she saw three passes and then three more, and mistook those for six separate boats.\n\nOrla puts her glasses back on and reads the line. ‘That is a useful difference,’ she says. Luka moves his finger along the air beside the beads, counting silently."
        "Orla heard the count and the correction."
        :after #("write-count")
        :pattern "tell the careful count to ?thing")

      (Beat "display-count" "display-count" note
        "Asha holds the display board while you lift the note from the tray and fasten it to the board. A corner rises in the breeze, then settles under the clip. The corrected line faces the street.\n\n‘People can read it without needing my drawings,’ Luka says. Asha steps aside to see whether the small writing is clear from the pavement."
        "The visitor moved the count note onto the display board."
        :after #("tell-count")
        :reveal #(#(note board))
        :pattern "fasten the count note on ?thing")

      (Beat "count-end" "finish-count" orla.id
        "Orla steps back until she can read the note from the pavement. ‘Six passes,’ she says, following the line with a finger in the air. Asha looks pleased that the smaller words can still be read.\n\nLuka stays by his beads and sketch. ‘Next time I'll say what I'm counting,’ he says. Orla smiles at him, then makes room for a passerby."
        "Orla read the corrected count on the board."
        :after #("display-count")
        :pattern "finish the count with ?thing")

      (Beat "choose-return" "choose-return" luka.id
        "You suggest telling Orla about the returning boat. Luka smiles at the little blue drawings. ‘The turn was the best bit,’ he says. Asha offers you her chalk and asks for the story on the note, so Orla can take it with her.\n\nThe page still says SIX BOATS. The choice has not yet changed its words or moved it."
        "Luka chose the return; the note has not yet been changed."
        :after #("ask-orla")
        :group "account-choice"
        :pattern "choose the return with ?thing")

      (Beat "write-return" "write-return" note
        "You rub out SIX BOATS and write LUKA SAW THE STRIPED BOAT TURN AND COME BACK. Asha adds a short blue line under the words, leaving the rest of the page for the sentence.\n\nLuka reads it and nods. ‘That's the part I wanted to show her.’ The page stays on the tray beside the open drawings."
        "The visitor changed the note to Luka's memory of the return."
        :after #("choose-return")
        :pattern "write the boat story on ?thing")

      (Beat "tell-return" "tell-return" orla.id
        "You tell Orla about the striped boat turning and passing the friends again. Luka points to the two drawings and describes the nicks he noticed. Asha adds that she was looking the other way at the turn.\n\n‘I'd have liked to see that,’ Orla says. She bends to look at the blue line on the note, without taking the page yet."
        "Orla heard Luka's account of the returning boat."
        :after #("write-return")
        :pattern "tell the boat story to ?thing")

      (Beat "give-return" "fold-and-give" note
        "You fold the note with the writing inside and give it to Orla. She takes it carefully between two fingers, then opens one edge to see Asha's blue line.\n\n‘I'll keep this,’ she says. The tray has room around the beads and sketch now; the display board remains empty. Asha brushes the last chalk dust from her hand."
        "The visitor gave Orla the folded return note."
        :after #("tell-return")
        :reveal #(#(note orla.id))
        :pattern "fold and give ?thing to orla")

      (Beat "return-end" "finish-return" orla.id
        "Orla folds the note once more and holds it against her palm. ‘A boat with two nicks and a blue stripe,’ she says. ‘I'll watch for it.’\n\nLuka laughs. ‘It might have gone a long way by now.’ Asha points to the drawings. ‘At least we can show you what to look for.’ Orla leans in for another look."
        "Orla kept the private note about the returning boat."
        :after #("give-return")
        :pattern "finish the boat story with ?thing")

      (Beat "bead-detail" "ask-bead-owner" luka.id
        "Luka describes the beads with a quick smile. ‘They're wood. I like the red, and I can move them when I count.’ He curls a finger as if touching each one in turn.\n\n‘You have to ask what I was counting, though,’ he adds. He glances at Asha, who gives him a small bow. Neither of them needs to handle the beads to answer."
        "Luka described his wooden counting beads."
        :pattern "ask ?thing about his beads")

      (Beat "asha-detail" "ask-first-memory" asha.id
        "‘I can still see the two groups,’ Asha says. She holds up three fingers twice, then lets her hand fall. ‘I was so sure the second three were new boats that I didn't ask Luka what his beads meant.’\n\nShe looks at him. ‘You saw the turn. I missed it.’ Luka makes a little turning motion with his hand."
        "Asha separated what she saw from the turn Luka saw."
        :after #("correct-count")
        :pattern "ask ?thing about her first memory")

      (Beat "orla-detail" "ask-about-line" orla.id
        "Orla says she likes hearing a small part of an afternoon in the friends' own words. ‘A number can be interesting. So can a boat turning round. I don't need you to make either part bigger than it was.’\n\nShe smiles at Asha, then at Luka. ‘Tell me the part you want me to carry away.’"
        "Orla explained why she asked for a single line."
        :pattern "ask ?thing about the single line")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {luka.id street.id asha.id street.id orla.id street.id}
    :props {beads.id luka.id note street.id sketch luka.id tray street.id board street.id}
    :local {note (Entity "feature" "the note" #("note" "page")
                   "A sheet of paper with room for a short line.")
            sketch (Entity "feature" "the boat sketch" #("sketch" "drawing")
                     "A folded sheet with two small boat drawings.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow wooden tray with a flat bottom.")
            board (Entity "feature" "the display board" #("board")
                    "A small board with a clip for a page.")}
    :details {beads.id "Six red wooden beads on a string, with round edges."}
    :aliases {luka.id #("luka") asha.id #("asha") orla.id #("orla")
              beads.id #("beads" "tally beads")}
    :fixtures [beads.id note sketch tray board]
    :open-holders {tray "on" board "on"}
    :answers {"where are lukas beads" bead-place
              "where is the note" note-place
              "where is the sketch" sketch-place
              "what does the count show" count-answer
              "what does the note say" note-answer
              "what did asha remember" memory-answer
              "what did luka see" luka-answer
              "what will orla hear" orla-answer}
    :village v))

(setv common
  #("ask luka about the count"
    "where is the note"
    "catch the page with asha"
    "where is the note"
    "hear the afternoon from asha"
    "where are lukas beads"
    "ask luka to show the beads"
    "where are lukas beads"
    "trace the passes on beads"
    "where is the sketch"
    "ask luka to unfold the drawing"
    "where is the sketch"
    "compare the boats on sketch"
    "offer the correction to asha"
    "ask orla what she wants to hear"))

(setv count-route
  #("choose the count with luka"
    "write the careful count on note"
    "tell the careful count to orla"
    "where is the note"
    "fasten the count note on note"
    "where is the note"
    "finish the count with orla"))

(setv return-route
  #("choose the return with luka"
    "write the boat story on note"
    "tell the boat story to orla"
    "where is the note"
    "fold and give note to orla"
    "where is the note"
    "finish the boat story with orla"))

(setv walkthroughs
  {"count-end" (+ common count-route)
   "return-end" (+ common return-route)})

(setv optional-walkthroughs
  {"count-end" (+ common
                  #("ask luka about his beads"
                    "ask asha about her first memory"
                    "ask orla about the single line")
                  count-route)
   "return-end" (+ common
                   #("ask luka about his beads"
                     "ask asha about her first memory"
                     "ask orla about the single line")
                   return-route)})
