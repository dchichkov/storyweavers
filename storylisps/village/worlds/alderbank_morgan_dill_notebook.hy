"An impossible length on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "morgan-dill-notebook")
      morgan (v.fact "morgan-dill")
      ada (v.fact "ada-firth")
      home (v.fact "alderbank-27-alder-close")
      road (v.fact "alder-close"))

(assert (= (notebook.one "owner") morgan.id))
(assert (notebook.allowed? "shift" morgan.id))
(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (get morgan.fields "pronouns") "they")
             (= (get ada.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in ada.id (morgan.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("morgan-dill-notebook" "morgan-dill" "ada-firth"
                     "alderbank-27-alder-close" "alder-close")
      tray "dill-length-tray"
      board "dill-length-board"
      card "dill-length-card"
      label "dill-length-label"
      ruler "dill-length-ruler"
      pencil "dill-length-pencil"
      ledge "dill-length-ledge")

(defn notebook-place [w] (at-item w notebook.id))
(defn label-place [w] (at-item w label))
(defn card-place [w] (at-item w card))
(defn board-place [w] (at-item w board))

(defn entry-state [w]
  (cond
    (in "correct-entry" w.story)
      "Morgan wrote thirty metres first, then added thirty centimetres beside it. Both entries remain."
    (in "measure-board" w.story)
      "Morgan wrote thirty metres in the notebook. They haven't corrected that entry yet."
    True
      "Morgan hasn't written the board's length during this visit yet."))

(defn test-state [w]
  (cond
    (in "lift-label" w.story)
      "The comparison showed thirty centimetres. The label has been lifted, and the card's own unit can be read."
    (in "compare-ruler" w.story)
      "The ruler showed thirty centimetres for the same board. The label is still on the card."
    (in "measure-board" w.story)
      "The card gave a reading of thirty metres. The ruler hasn't been compared with it yet."
    True
      "The board hasn't been measured during this visit yet."))

(defn choice-state [w]
  (cond
    (in "choose-sign" w.story)
      "The choice was a joke sign. The board and label still need to be brought together unless that has already been done."
    (in "choose-card" w.story)
      "The choice was a card with a folded warning tab. The card still needs to be passed to Ada unless that has already been done."
    (in "hear-options" w.story)
      "Ada and Morgan have offered a joke sign or a warning tab. Neither has been chosen."
    True
      "There isn't a plan for the label yet."))

(defn plan-state [w]
  (cond
    (in "raise-board" w.story)
      "The joke sign is on the ledge, with the label on the board."
    (in "label-board" w.story)
      "The label is on the board; the board hasn't been raised onto the ledge yet."
    (in "pass-card" w.story)
      "Ada has the card with its folded warning tab."
    (in "fold-label" w.story)
      "The folded label is on the card; Ada hasn't been given the card yet."
    (in "choose-sign" w.story)
      "The sign was chosen, but the label hasn't been placed on the board."
    (in "choose-card" w.story)
      "The warning tab was chosen, but the label hasn't been folded onto the card."
    True
      "Neither a sign nor a warning tab has been made."))

(setv story-type
  (connected-story
    "Morgan and the Thirty Metres"
    road.id
    "A small board on a tray is thirty metres long. Or that's what Ada's card appears to say. Ada is trying not to laugh; Morgan, their blue notebook in hand, is looking from the card to the board. A wooden ledge stands beside them on the public street. The board would fit under one arm, but the number on the card is enormous."
    "Repeat the unusual reading, find its cause, and make something with the label."
    {"sign-end" #("joke-sign" "The board stands on the ledge with Ada's label on it.")
     "card-end" #("warning-tab" "Ada has the card with the folded label on it.")}
    #(
      (Beat "invite-ada" "invite-ada" ada.id
        "Ada presses her lips together, then gives up and laughs. ‘I thought Morgan might enjoy a very big number on a very small board. I made one little change to the card.’ She points, but doesn't touch it. ‘Try the reading before I tell you where. I want to know if my joke works on anyone else.’ Morgan raises an eyebrow."
        "Ada invited a test of her joke."
        :pattern "invite ?thing to explain the joke")

      (Beat "plan-morgan" "plan-morgan" morgan.id
        "Morgan turns the board so its ends lie beside the card. ‘I wanted its length for a small piece of work,’ they say in a low voice. ‘I brought my notebook out from home to record it.’ They glance at Ada. ‘If I get an unusual answer, I want to see how I got it, not just hear that it's wrong.’"
        "Morgan wants a usable length and a record of the test."
        :after #("invite-ada")
        :pattern "ask ?thing about the board")

      (Beat "measure-board" "measure-board" morgan.id
        "You line up the ends of the board with the ends of the card and read the far mark: thirty. The label says metres. Morgan sets their notebook on the tray and writes ‘30 metres’ with the pencil. ‘There. I trusted the card for a moment,’ they say. Ada's smile widens, but she says nothing about the label yet."
        "The visitor reproduced thirty metres; Morgan recorded it."
        :after #("plan-morgan")
        :reveal #(#(notebook.id tray))
        :pattern "read the board with ?thing")

      (Beat "compare-ruler" "compare-ruler" morgan.id
        "You set the ruler beside the same board, with zero at the near end. Its far end reaches thirty centimetres. Morgan looks along the two edges again. ‘Same board, same number, different unit. I nearly used my first entry to work out how much wood to get.’ Ada stops and is quiet for a moment. ‘Oh. That's a better joke before anyone buys wood.’"
        "The ruler showed thirty centimetres for the board."
        :after #("measure-board")
        :pattern "compare the ruler with ?thing")

      (Beat "lift-label" "lift-label" ada.id
        "Ada points to the edge of the paper label. You lift it from the card and set it on the tray. Underneath, beside the marks, the card says centimetres. ‘I only covered that word,’ Ada admits. ‘I thought the board itself would give me away.’ Morgan taps the two readings with a fingertip. ‘It did, once we stopped to compare.’"
        "The label was lifted from the card, exposing centimetres."
        :after #("compare-ruler")
        :reveal #(#(label tray))
        :pattern "lift the label with ?thing")

      (Beat "correct-entry" "correct-entry" morgan.id
        "Morgan draws a single line beside the first entry, leaving it legible, and writes ‘30 centimetres’ next to it. They add a small note about the covered word. ‘I want to remember how the first number got there,’ they say. The pencil makes a dry sound on the paper. Ada leans close enough to read, then nods at the second unit."
        "Morgan added the corrected length without hiding the first entry."
        :after #("lift-label")
        :pattern "correct the entry with ?thing")

      (Beat "hear-options" "hear-options" ada.id
        "Ada picks up the edge of the loose label and lets it settle again. ‘We could make the board into a joke sign for the ledge. The word would be easy to see.’ Morgan has another idea: fold the label onto the card as a warning tab, leaving the scale clear. ‘Ada could keep the card,’ they say. Neither object moves."
        "Ada and Morgan offered two uses for the label."
        :after #("correct-entry")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-sign" "choose-sign" morgan.id
        "‘The sign,’ you say. Morgan smiles. ‘A small board making a large claim. I can stand it on the ledge where the whole thing can be seen.’ Ada likes the idea of leaving the joke out in the open instead of slipping it onto another measure. The board and the label remain where they are while the three of you decide."
        "The visitor chose the sign; nothing moved."
        :after #("hear-options") :group "label-choice"
        :pattern "choose the joke sign with ?thing")

      (Beat "label-board" "label-board" ada.id
        "You set the label across the board, and Ada presses its corners flat. The word ‘metres’ now sits on the little piece of wood rather than over the card's unit. Morgan holds one end steady while you work. ‘That's a claim anyone can check with one glance,’ Ada says. The board is still on the tray, within easy reach."
        "The label was placed on the board."
        :after #("choose-sign")
        :reveal #(#(label board))
        :pattern "make the joke sign with ?thing")

      (Beat "raise-board" "raise-board" morgan.id
        "Morgan lifts the board from the tray and stands it on the low ledge. You steady one end until it rests against the back. The label faces the street, and the little board can be seen beside the large word. Ada steps back and laughs again. ‘Much better. Now the joke doesn't have to borrow a measuring card.’"
        "Morgan moved the labelled board onto the ledge."
        :after #("label-board")
        :reveal #(#(board ledge))
        :pattern "raise the sign with ?thing")

      (Beat "sign-end" "sign-end" morgan.id
        "Morgan picks up their notebook from the tray and holds it closed. ‘I have the real length as well as my first answer,’ they say. Ada points at the sign without touching it. ‘And I have thirty metres of board, if anyone asks from far enough away.’ Morgan looks at its short edge and gives a quick, quiet laugh."
        "Morgan took back their notebook; the sign remains on the ledge."
        :after #("raise-board")
        :reveal #(#(notebook.id morgan.id))
        :pattern "finish the sign with ?thing")

      (Beat "choose-card" "choose-card" ada.id
        "‘The warning tab,’ you say. Ada nods. ‘I can keep the card and show the fold to anyone who wants to try the joke without changing the scale.’ Morgan points out that the word needs to sit clear of the numbers. For the moment the label is still on the tray and the card is beside the board."
        "The visitor chose the warning tab; nothing moved."
        :after #("hear-options") :group "label-choice"
        :pattern "choose the warning tab with ?thing")

      (Beat "fold-label" "fold-label" ada.id
        "You fold one end of the label and press it onto the back edge of the card, leaving a little tab with ‘metres’ on it. The card's numbers and its own word, centimetres, are clear. Ada turns the card slightly on the tray. ‘I can show both words,’ she says, ‘and let someone find out why they don't agree.’"
        "The label became a tab on the card."
        :after #("choose-card")
        :reveal #(#(label card))
        :pattern "fold the warning with ?thing")

      (Beat "pass-card" "pass-card" ada.id
        "You lift the card from the tray and pass it to Ada. She takes it by the clear edge, with the folded label still attached. ‘I'll keep this one for the next person who wants to try,’ she says. Morgan points to the uncovered unit before Ada closes her hand around the card. The tray has the small board and ruler on it."
        "Ada received the card with its folded label."
        :after #("fold-label")
        :reveal #(#(card ada.id))
        :pattern "pass the card to ?thing")

      (Beat "card-end" "card-end" morgan.id
        "Morgan picks up their notebook from the tray and holds it closed. ‘I almost made a very large order from a very small board,’ they say. Ada holds the card and grins. ‘Next time I'll ask before I cover a word on your measure.’ Morgan looks at the board. ‘And I'll read both ends before I order anything.’"
        "Morgan took back their notebook; Ada keeps the card."
        :after #("pass-card")
        :reveal #(#(notebook.id morgan.id))
        :pattern "finish the warning with ?thing")

      (Beat "joke-origin" "joke-origin" ada.id
        "‘I wrote the label because the word was just the right size to cover the other one,’ Ada says. ‘I wanted Morgan to look at the board, look at the number, and look at the board again.’ She holds her hands apart by a very small distance. ‘Then I was going to ask where we'd keep all that wood.’"
        "Ada described how she planned the joke."
        :after #("invite-ada")
        :pattern "ask ?thing how the joke began")

      (Beat "wood-plan" "wood-plan" morgan.id
        "Morgan rubs a thumb along one edge of the small board. ‘I work with wood, so I like to write a length before I start thinking about the next cut,’ they say. ‘This piece is only for a small job. A number is useful when I know what it measures; on its own, thirty could mean almost anything.’"
        "Morgan explained why the unit matters to their work."
        :after #("plan-morgan")
        :pattern "ask ?thing about working with wood")

      (Beat "first-reading" "first-reading" ada.id
        "Ada recalls watching you line up the board and card. ‘You put the ends together just as I hoped. I heard you read thirty, and Morgan wrote metres. For one moment I thought the joke had worked perfectly.’ Her smile grows a little smaller. ‘Then I thought about them ordering wood from that entry. I hadn't meant anyone to do that.’"
        "Ada described what she saw at the first reading."
        :after #("measure-board")
        :pattern "ask ?thing what she saw")

      (Beat "ruler-talk" "ruler-talk" morgan.id
        "‘The ruler gave us another unit to read,’ Morgan says. ‘The marks reached the same number on both pieces, which made the covered word easy to miss.’ They hold two fingers apart as if lining up the ends again. ‘I don't need to rub out what happened. I'd rather keep the first answer beside the one we checked.’"
        "Morgan recalled why the comparison mattered."
        :after #("compare-ruler")
        :pattern "ask ?thing about the comparison")

      (Beat "paper-talk" "paper-talk" morgan.id
        "Morgan describes their small blue notebook: paper inside, a plain cover, and a firm grip for a hand. ‘I keep it at home on my desk when I'm not using it. I brought it out for this job.’ They smile at Ada. ‘It has room for a mistake as well as a correction. That may turn out to be useful.’"
        "Morgan described their notebook and why they brought it."
        :after #("plan-morgan")
        :pattern "ask ?thing about the notebook")

      (Beat "ada-wish" "ada-wish" ada.id
        "‘I still like a joke that makes someone stop and look,’ Ada says. ‘I don't like the thought of Morgan getting the wrong wood because of mine.’ She considers the small size of the label. ‘A sign makes the joke plain from the start. A tab lets me show how it worked. Either way, I'd rather keep the real unit clear.’"
        "Ada explained what she wants from either plan."
        :after #("hear-options")
        :pattern "ask ?thing what she wants")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {morgan.id road.id ada.id road.id}
    :props {notebook.id morgan.id
            tray road.id board tray card tray label card
            ruler tray pencil tray ledge road.id}
    :local {
      tray (Entity "feature" "the work tray" #("tray")
             "A shallow tray with room for small pieces of work.")
      board (Entity "feature" "the small board" #("board")
              "A short piece of wood with two straight ends.")
      card (Entity "feature" "the measuring card" #("card")
             "A card with numbered marks along one edge.")
      label (Entity "feature" "the paper label" #("label")
              "A small paper label with the word metres on it.")
      ruler (Entity "feature" "the comparison ruler" #("ruler")
              "A ruler marked in centimetres.")
      pencil (Entity "feature" "the writing pencil" #("pencil")
               "A pencil for writing on paper.")
      ledge (Entity "feature" "the low ledge" #("ledge")
              "A low wooden ledge with a back to rest a small board against.")}
    :fixtures [notebook.id tray board card label ruler pencil ledge]
    :open-holders {tray "on" board "on" card "on" ledge "on"}
    :aliases {morgan.id #("morgan") ada.id #("ada")
              notebook.id #("notebook")}
    :answers {"where is morgans notebook" notebook-place
              "where is the label" label-place
              "where is the card" card-place
              "where is the board" board-place
              "what did morgan write" entry-state
              "what did the test show" test-state
              "what was chosen" choice-state
              "what have they made" plan-state}
    :village v))

(setv common
  #("invite ada to explain the joke"
    "ask morgan about the board"
    "read the board with morgan"
    "compare the ruler with morgan"
    "lift the label with ada"
    "correct the entry with morgan"
    "weigh the two ideas with ada"))

(setv walkthroughs
  {"sign-end"
    (+ common #("choose the joke sign with morgan"
                "make the joke sign with ada"
                "raise the sign with morgan"
                "finish the sign with morgan"))
   "card-end"
    (+ common #("choose the warning tab with ada"
                "fold the warning with ada"
                "pass the card to ada"
                "finish the warning with morgan"))})

(setv optional-walkthroughs
  {"sign-end"
    (+ common #("ask ada how the joke began"
                "ask morgan about working with wood"
                "ask ada what she saw"
                "ask morgan about the comparison"
                "ask morgan about the notebook"
                "ask ada what she wants"
                "choose the joke sign with morgan"
                "make the joke sign with ada"
                "raise the sign with morgan"
                "finish the sign with morgan"))
   "card-end"
    (+ common #("ask ada how the joke began"
                "ask morgan about working with wood"
                "ask ada what she saw"
                "ask morgan about the comparison"
                "ask morgan about the notebook"
                "ask ada what she wants"
                "choose the warning tab with ada"
                "fold the warning with ada"
                "pass the card to ada"
                "finish the warning with morgan"))})
