"Anna's pencil and the corner that would not lift."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "anna-yu-pencil")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      em (v.fact "em-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      row (v.fact "pear-tree-row")
      board "pencil-wind-board"
      tray "pencil-wind-tray"
      note "pencil-wind-note"
      weight "pencil-wind-pebble"
      dry-strip "pencil-wind-dry-strip"
      wet-strip "pencil-wind-wet-strip")

(assert (and (= (pencil.one "owner") anna.id)
             (pencil.allowed? "lend" anna.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (row.attribute "access") "open")))
(assert (and (= (home.one "street") row.id)
             (in "stone-arch" (row.targets "joins"))))

(setv entry-room row.id
      anchor-facts #("anna-yu-pencil" "anna-yu" "cora-yu" "em-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row"))

(defn note-place [w] (at-item w note))
(defn pencil-place [w] (at-item w pencil.id))

(defn test-result [w]
  (if (in "compare-strips" w.story)
    "On the board, the dry strip lifted in the breeze, but the damp strip stayed against the wood. Em's test showed a difference at those two spots."
    "The two strips have not been tested. The dark edge might be damp, but nobody has compared it with a dry one yet."))

(defn strip-place [w]
  (if (in "compare-strips" w.story)
    "Both test strips are on the board. The dry one is loose; the damp one is still against the wood."
    "Em has not brought out the test strips."))

(defn plan-state [w]
  (cond
    (in "choose-shade" w.story)
    "Cora chose the tray in the shade. She wants the note to rest there while Anna's pattern is added."
    (in "choose-wind" w.story)
    "Em chose the board in the breeze, with the pebble to hold the note down."
    True "No place has been chosen for the note yet."))

(defn note-writing [w]
  (cond
    (in "shade-mark" w.story)
    "Cora's joke is on the note, and you have added Anna's short weaving pattern."
    (in "wind-mark" w.story)
    "Cora's joke is on the note, and Anna has added her short weaving pattern."
    True "Cora's joke is on the note. Anna's weaving pattern has not been added yet."))

(defn corner-state [w]
  (cond
    (in "lift-note" w.story)
    "You and Anna lifted the damp edge together. It is no longer stuck to the board."
    (in "compare-strips" w.story)
    "The edge of the note is still against the board. The two strips showed what damp and dry paper did there."
    (in "try-corner" w.story)
    "Anna tried the corner. It stayed against the board, and she stopped pulling."
    True "The note is on the board. Anna has not tried its dark corner."))

(setv story-type
  (connected-story
    "Anna's Pencil and the Stubborn Corner"
    row.id
    "A note on a board says, ‘The wind has taken this note.’ Yet there it sits, with one dark edge stuck fast. Cora is trying not to laugh. Anna has brought her green pencil from her desk to add a weaving pattern to the note; Em has stopped beside them on Pear Tree Row. A breeze lifts the loose corner, but the dark one won't move."
    "Find out why the corner sticks, then help Anna and Cora make a place for the note and its pattern."
    {"shade-end" #("note-in-shade" "The note rests on the tray in the shade, and Anna has her pencil.")
     "wind-end" #("note-in-breeze" "The note rests under the pebble on the board, with Anna's pencil beside it.")}
    #(
      (Beat "read-joke" "read-joke" cora.id
        "Cora points at the note and puts on a very straight face. ‘The wind has taken it,’ she says. ‘You can see that it has.’ Then the free corner lifts and drops, and she laughs. Anna laughs too, though she keeps one finger near the green pencil in her hand. Em bends to read the note without touching its dark edge."
        "Cora showed everyone her joke."
        :pattern "read the joke with ?thing")

      (Beat "try-corner" "try-corner" anna.id
        "Anna tries to lift the dark corner. It clings to the board, and the paper begins to bend. ‘I thought it was caught on the wood,’ she says, stopping before it tears. Cora looks at the board. ‘It isn't even rough there.’ The breeze lifts the other corner again. Em suggests finding out what is different before anyone pulls harder."
        "Anna tried the corner and found that it stuck."
        :after #("read-joke") :pattern "try the corner with ?thing")

      (Beat "compare-strips" "compare-strips" em.id
        "Em brings out two small paper strips. They set one on a dry part of the board and touch the other to the dark, damp patch beside the note. A breath of wind lifts the dry strip; the damp one stays flat. ‘There,’ Em says. Anna smiles at Cora. ‘I said it was the wood too soon.’ Both strips remain where Em set them."
        "Em compared a dry strip with a damp strip."
        :after #("try-corner")
        :reveal #(#(dry-strip board) #(wet-strip board))
        :pattern "compare the strips with ?thing")

      (Beat "lift-note" "lift-note" anna.id
        "At your suggestion, Anna eases one side of the damp corner while you support the rest of the note. This time it comes away without a tear. She receives it carefully in her free hand; her pencil is in the other. A dark patch remains on the board. Cora watches the lifted edge and lets out the breath she was holding."
        "You and Anna lifted the note; Anna holds it."
        :after #("compare-strips")
        :reveal #(#(note anna.id))
        :pattern "lift the note with ?thing")

      (Beat "choose-shade" "choose-shade" cora.id
        "Cora points to the tray in the shade. ‘I'd like the joke to stay where we can read it. We could spread the note there and add Mum's pattern beside it.’ Anna likes having room for both. She still holds the note and pencil; pointing at the tray has not moved either one. Em leaves the pebble where it is."
        "Cora chose the tray in the shade."
        :after #("lift-note") :group "note-place-choice"
        :pattern "choose the shade with ?thing")

      (Beat "shade-lay" "shade-lay" cora.id
        "You and Cora clear a space on the tray. Anna passes you the note, and you lay it down with the damp edge open to the air. Cora smooths only the dry middle with a fingertip. The joke is visible again, and there is a clear space beside it. ‘That's where the pattern can go,’ she says, pointing without pressing."
        "The note was laid on the tray."
        :after #("choose-shade")
        :reveal #(#(note tray))
        :pattern "spread the note with ?thing")

      (Beat "shade-lend" "shade-lend" anna.id
        "Anna offers you her green pencil, round and smooth in your hand. ‘Would you draw the little pattern? I'll tell you the turns.’ She has brought it from the desk at home, and she is lending it for this. Cora makes room beside the tray. Anna points to the clear space on the note, but lets you hold the pencil yourself."
        "Anna lent you her pencil for the pattern."
        :after #("shade-lay")
        :reveal #(#(pencil.id "pack"))
        :pattern "borrow the pencil from ?thing")

      (Beat "shade-mark" "shade-mark" pencil.id
        "You draw a short line, then another crossing it, following Anna's quiet directions. ‘Over, under, over,’ she says, tapping the air. Cora adds the words aloud as you work, then grins at the little woven square beside her joke. The pencil makes a soft sound on the dry middle of the note. You keep it in your hand when you finish."
        "You drew Anna's pattern beside Cora's joke."
        :after #("shade-lend") :carry #(pencil.id)
        :pattern "draw the pattern with ?thing")

      (Beat "shade-return" "shade-return" anna.id
        "You offer the pencil back. Anna takes it and turns it once between her fingers, looking at the lines you made. ‘That's the turn I wanted,’ she says. Cora leans over the tray to read her joke next to the pattern, careful not to put a hand on the damp edge. The pencil is back with its owner."
        "Anna took back her pencil."
        :after #("shade-mark") :carry #(pencil.id)
        :reveal #(#(pencil.id anna.id))
        :pattern "return the pencil to ?thing")

      (Beat "shade-end" "shade-end" cora.id
        "Cora reads the joke again, this time adding, ‘The wind tried, but the note had other ideas.’ Anna laughs and points out the first crossing in the pattern. The note stays spread on the shaded tray, where both can see it. Em stands back to give them the light, and Cora reads the whole thing once more, slowly and with great feeling."
        "Cora enjoyed the note and pattern on the tray."
        :after #("shade-return") :pattern "read the finished note with ?thing")

      (Beat "choose-wind" "choose-wind" em.id
        "Em points to the dry part of the board. ‘The breeze can reach it there. That pebble could keep the note from joining the wind.’ Cora likes the idea of the wind being allowed another try. Anna agrees to add the pattern once the note is settled. She still holds both note and pencil; nobody has moved them to the board yet."
        "Em chose the board and the pebble."
        :after #("lift-note") :group "note-place-choice"
        :pattern "choose the breeze with ?thing")

      (Beat "wind-lay" "wind-lay" em.id
        "You take the note from Anna and set it on the dry side of the board, away from the dark patch. Em holds one corner lightly while you bring your hands away. The damp edge is open to the air, and the free edge begins to rise. ‘It really does want to go,’ Cora says, reaching for the nearby pebble."
        "The note was placed on the dry side of the board."
        :after #("choose-wind")
        :reveal #(#(note board))
        :pattern "settle the note with ?thing")

      (Beat "wind-weigh" "wind-weigh" em.id
        "Cora offers you the small pebble. You place it on the dry corner while Em keeps the paper from lifting. Em lets go, and the edge flutters once but stays on the board. ‘The wind has a harder job now,’ Cora says. The pebble leaves the joke and a clear space beside it uncovered, so Anna can still reach the paper."
        "You set the pebble on the note."
        :after #("wind-lay")
        :reveal #(#(weight board))
        :pattern "weight the corner with ?thing")

      (Beat "wind-mark" "wind-mark" anna.id
        "Anna bends over the board and draws her little weaving pattern beside the joke. The pebble holds the note as she makes each crossing. ‘Over, under, over,’ she says, and Cora follows the lines with her eyes. When Anna finishes, she sets her green pencil on the board beside the note, where she can reach it again."
        "Anna drew the pattern and set her pencil on the board."
        :after #("wind-weigh")
        :reveal #(#(pencil.id board))
        :pattern "invite the pattern from ?thing")

      (Beat "wind-end" "wind-end" cora.id
        "Cora gives the free edge a little wave of her hand. It flutters against the board, but the pebble keeps the note in place. ‘The wind nearly had it,’ she says. Anna shows her how the lines of the pattern cross. Em watches the edge settle, and Cora leaves the pebble where it is rather than asking the wind for another try."
        "Cora saw the weighted note move in the breeze."
        :after #("wind-mark") :pattern "watch the finished note with ?thing")

      (Beat "joke-origin" "joke-origin" cora.id
        "‘I wrote it before you came,’ Cora tells you. ‘I wanted Mum to look for a note that was right in front of her.’ She gives a small, pleased smile. ‘I nearly said the wind had taken her pencil too, but then I saw it in her hand.’ Anna says she would have looked in all her pockets first."
        "Cora explained the beginning of her joke."
        :after #("read-joke") :pattern "ask ?thing how the joke began")

      (Beat "water-origin" "water-origin" cora.id
        "Cora remembers rinsing her hands before she set out the note. ‘I shook them over the board,’ she says. ‘I didn't think the little drops would matter.’ She had wanted a surprise, not a stuck corner. Anna says she had not noticed the drops either. Cora looks at the dark patch and gives the board a little nod, thinking."
        "Cora remembered shaking water onto the board."
        :after #("try-corner") :pattern "ask ?thing about the drops")

      (Beat "weaving-talk" "weaving-talk" anna.id
        "Anna holds up her fingers like two crossing threads. ‘The pattern is only a little bit of weaving on paper,’ she says. ‘I wanted Cora to see the turn that gave me trouble this morning.’ Cora makes her own fingers cross and then move apart. ‘Mine are much bigger threads,’ she says. Anna tries to copy her and gets them in a tangle."
        "Anna described the pattern she wanted to show Cora."
        :pattern "ask ?thing about the pattern")

      (Beat "pencil-talk" "pencil-talk" anna.id
        "‘It's my pencil,’ Anna says. ‘I keep it at my desk and brought it out for the pattern.’ She likes its plain green side and the way the wood feels in her hand. ‘If someone wants to use it, they can ask me.’ Cora says she likes asking for a turn because Anna sometimes lets her draw the first line."
        "Anna described her pencil and how she lends it."
        :pattern "ask ?thing about the pencil")

      (Beat "test-talk" "test-talk" em.id
        "Em describes the test they made earlier: one strip went on a dry spot, the other on a damp one. ‘I watched the paper, not just the dark color,’ they say. ‘The dry strip lifted and the damp one stayed.’ They cannot tell from that one test what every wet note will do. Anna says the difference was enough to change her mind about the board."
        "Em recalled what the two strips showed."
        :after #("compare-strips") :pattern "ask ?thing about the strips")

      (Beat "wind-talk" "wind-talk" em.id
        "‘I saw the free corner lift before we touched it,’ Em says. ‘That told me there was a breeze, not why the other corner stayed down.’ They make a small wave with one hand. Cora waves back and nearly laughs again. Em says a breeze can be useful for drying paper, though a loose note may need something to keep it from traveling."
        "Em separated the breeze they saw from the cause of the sticking."
        :after #("try-corner") :pattern "ask ?thing about the breeze")
      )
    :rooms [row.id home.id]
    :closed [home.id]
    :cast {anna.id row.id cora.id row.id em.id row.id}
    :props {pencil.id anna.id
            board row.id tray row.id note board weight row.id
            dry-strip None wet-strip None}
    :local {board (Entity "feature" "the board" #("board")
                    "A small board with room for a note and two paper strips.")
            tray (Entity "feature" "the shade tray" #("tray" "shade tray")
                   "A shallow tray in the shade, with a clear flat middle.")
            note (Entity "feature" "the note" #("note")
                   "A paper note with Cora's joke and room beside it.")
            weight (Entity "feature" "the pebble" #("pebble")
                     "A small smooth pebble, heavy enough to hold a paper corner.")
            dry-strip (Entity "feature" "the dry strip" #("dry strip")
                        "A small strip of paper used in Em's test.")
            wet-strip (Entity "feature" "the damp strip" #("damp strip")
                        "A small strip of paper used in Em's test.")}
    :fixtures [pencil.id board tray note weight dry-strip wet-strip]
    :open-holders {board "on" tray "on"}
    :aliases {anna.id #("anna") cora.id #("cora") em.id #("em")
              pencil.id #("green pencil" "pencil")}
    :answers {"where is the note" note-place
              "where is annas pencil" pencil-place
              "what did the test show" test-result
              "where are the test strips" strip-place
              "what did they choose" plan-state
              "what is on the note" note-writing
              "what happened to the corner" corner-state}
    :village v))

(setv common
  #("read the joke with cora"
    "where is the note"
    "try the corner with anna"
    "what did the test show"
    "where are the test strips"
    "compare the strips with em"
    "what did the test show"
    "where are the test strips"
    "where is the note"
    "lift the note with anna"
    "where is the note"))

(setv shade-route
  #("choose the shade with cora"
    "what did they choose"
    "where is the note"
    "spread the note with cora"
    "where is the note"
    "where is annas pencil"
    "borrow the pencil from anna"
    "where is annas pencil"
    "what is on the note"
    "draw the pattern with green pencil"
    "what is on the note"
    "where is annas pencil"
    "return the pencil to anna"
    "where is annas pencil"
    "read the finished note with cora"))

(setv wind-route
  #("choose the breeze with em"
    "what did they choose"
    "where is the note"
    "settle the note with em"
    "where is the note"
    "weight the corner with em"
    "where is the note"
    "where is annas pencil"
    "what is on the note"
    "invite the pattern from anna"
    "where is annas pencil"
    "what is on the note"
    "watch the finished note with cora"))

(setv walkthroughs
  {"shade-end" (+ common shade-route)
   "wind-end" (+ common wind-route)})

(setv optional-walkthroughs
  {"shade-end"
   (+ #("read the joke with cora"
        "ask cora how the joke began"
        "ask anna about the pencil"
        "ask anna about the pattern"
        "try the corner with anna"
        "ask cora about the drops"
        "ask em about the breeze"
        "compare the strips with em"
        "ask em about the strips"
        "lift the note with anna")
      shade-route)
   "wind-end"
   (+ #("read the joke with cora"
        "try the corner with anna"
        "compare the strips with em"
        "lift the note with anna"
        "ask cora how the joke began"
        "ask cora about the drops"
        "ask anna about the pattern"
        "ask anna about the pencil"
        "ask em about the strips"
        "ask em about the breeze")
      wind-route)})
