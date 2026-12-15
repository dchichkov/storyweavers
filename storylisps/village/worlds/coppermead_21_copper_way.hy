"A paper crossing outside 21 Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      green (v.fact "bell-green")
      mira (v.fact "mira-kaur")
      nila (v.fact "nila-kaur")
      ravi (v.fact "ravi-kaur")
      boat "crossing-paper-boat"
      ticket "crossing-paper-ticket"
      mat "crossing-dry-mat"
      bowl "crossing-water-bowl"
      board "crossing-wooden-board"
      scrap "crossing-paper-scrap"
      pebble "crossing-passenger-pebble"
      flag "crossing-signal-flag")

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (in green.id (street.targets "joins")))
(assert (and (in mira.id (home.targets "residents"))
             (in nila.id (home.targets "residents"))
             (in ravi.id (home.targets "residents"))))
(assert (and (= (get mira.fields "pronouns") "she")
             (= (get nila.fields "pronouns") "she")
             (= (get ravi.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("coppermead-21-copper-way" "copper-way" "bell-green"
                     "mira-kaur" "nila-kaur" "ravi-kaur"))

(defn boat-place [w]
  (at-item w boat))

(defn ticket-place [w]
  (+ (at-item w ticket)
     (if (= (.get w.positions ticket) boat)
       (+ " " (at-item w boat))
       "")))

(defn crossing-choice [w]
  (cond
    (in "choose-water" w.story)
      "You chose the water crossing. The choice alone did not move the boat."
    (in "choose-board" w.story)
      "You chose the board crossing. The choice alone did not move the boat."
    (in "weigh-crossings" w.story)
      "The water and the board are both waiting for your choice."
    True "Mira has not yet asked you to choose a crossing."))

(defn seam-state [w]
  (cond
    (in "find-leak" w.story)
      "Nila saw water reach the boat's fold. The fold opened at one end."
    (in "float-boat" w.story)
      "The boat is on the water, but Nila has not yet checked its fold."
    (in "slide-boat" w.story)
      "The boat crossed on the board. Its fold has not been tested in water."
    (in "test-scrap" w.story)
      "The scrap took up water. That test did not show whether the boat's fold would hold."
    True "The fold has not been tested in water."))

(defn scrap-place [w]
  (at-item w scrap))

(defn flag-place [w]
  (at-item w flag))

(setv story-type
 (connected-story
  "Mira's Boat and the Two Crossings"
  street.id
  "A paper boat comes to a stop with its nose over the edge of a dry mat. Just beyond it is a bowl of water. ‘Don't sail yet!’ calls Mira. Nila has a finger on the boat's fold, and Ravi is holding a little paper flag. Outside 21 Copper Way, a wooden board offers the boat another way across."
  "Help Mira's paper boat make a crossing, and find out what your choice changes."
  {"water-end" #("water-crossing" "The boat stays on the water while Mira holds the dry ticket up to the light.")
   "board-end" #("board-crossing" "The boat and its passenger stay on the board, with the ticket still aboard.")}
  #(
   (Beat "invite-aboard" "invite-aboard" mira.id
    "‘You're just in time,’ Mira says. ‘I'm the captain, and you're the person who chooses our crossing.’ Her paper boat has a folded ticket inside. A pebble waits on the mat as a passenger. The bowl is her sea; the board is a high, dry way over it. She wants the boat to arrive today, not spend all afternoon in the harbor."
    "Mira invited the visitor to choose the boat's crossing."
    :pattern "invite ?thing aboard")

   (Beat "loose-ticket" "loose-ticket" nila.id
    "Nila presses the boat's fold. ‘It's shut tight. The ticket can't fall out.’ She lifts the edge to show you, and the ticket slips onto the mat. For a moment she only looks at it. Then she laughs, a little too loudly. ‘All right. I meant the other edge.’ Mira reaches for the ticket, but Nila asks you to set it back."
    "Nila's loose fold let the ticket fall onto the mat."
    :after #("invite-aboard")
    :reveal #(#(ticket mat))
    :pattern "nudge ?thing about the fold")

   (Beat "return-ticket" "return-ticket" ticket
    "You slide the ticket back into the paper boat. Its corner catches on the fold, so you ease it past with one finger. Mira leans close enough for her hair to brush her cheek. ‘That's our ticket to the far side,’ she says. Nila watches the corner settle. She doesn't press the fold again, though her hand stays close."
    "The visitor returned the ticket to the boat."
    :after #("loose-ticket")
    :reveal #(#(ticket boat))
    :pattern "return ?thing to the boat")

   (Beat "test-scrap" "test-scrap" scrap
    "You set the spare paper scrap on the water. At first it floats flat. Then a dark edge spreads across it, and one corner bends down. ‘That was quick,’ Nila says. She touches the boat's higher fold without moving the boat. ‘The boat isn't flat like that scrap, though.’ Mira gives the scrap a little room in her sea."
    "The visitor floated a scrap and saw its edge take up water."
    :after #("return-ticket")
    :reveal #(#(scrap bowl))
    :pattern "test ?thing in the water")

   (Beat "weigh-crossings" "weigh-crossings" mira.id
    "Mira points to the bowl. ‘A real sea for a paper captain!’ Then she points to the board. ‘Or a high road, and the ticket stays dry.’ Nila likes the board; she doesn't want the writing to run. Ravi says quietly, ‘The water might tell us something about that fold.’ Mira gives you the big decision a captain makes, but leaves the boat where it is."
    "Mira offered the water crossing or the dry board."
    :after #("test-scrap")
    :pattern "weigh the crossings with ?thing")

   (Beat "choose-water" "choose-water" mira.id
    "‘The sea, please,’ you say. Mira lifts both arms as if the wind has caught her sleeves. ‘A proper journey!’ Nila makes a face at the wet scrap, then nods. She wants to watch the fold from close by. The boat is still on the mat, with the ticket inside; Mira waits for you to launch it."
    "The visitor chose water without moving the boat."
    :after #("weigh-crossings") :group "crossing-choice"
    :pattern "choose the water with ?thing")

   (Beat "float-boat" "float-boat" boat
    "You lift the boat by its high sides and lower it onto the bowl. The paper gives a soft rustle. For a breath it sits level; then the bow turns toward the wet scrap. Mira makes a low toot like a boat. Nila bends over the bowl, close enough to see the fold, but keeps her hands clear of the ticket."
    "The visitor moved the boat from the mat onto the water."
    :after #("choose-water")
    :reveal #(#(boat bowl))
    :pattern "float ?thing across the water")

   (Beat "find-leak" "find-leak" nila.id
    "‘Oh. There,’ says Nila. A dark line is running along the bottom fold, and one end of it opens. The ticket is still above the water, but the boat's bottom is wet. She had thought the fold would hold because its sides stood up. ‘I was wrong about this part. Now we know where to mend it,’ she says, pointing without touching."
    "Nila found the wet fold and saw one end open."
    :after #("float-boat")
    :pattern "ask ?thing to watch the seam")

   (Beat "save-ticket" "save-ticket" ticket
    "You lift the ticket by its dry corner and set it on the mat. A small drop stays behind on the boat, not on the writing. Nila lets out her breath. Mira watches the boat turn a little in the bowl. ‘The passenger can wait,’ she says. ‘I want to see how long my captain can stay afloat.’"
    "The visitor moved the dry ticket from the wet boat to the mat."
    :after #("find-leak")
    :reveal #(#(ticket mat))
    :pattern "rescue ?thing from the boat")

   (Beat "water-end" "water-end" mira.id
    "Mira gives the boat a soft puff of air. It turns beside the scrap, its open fold plain to see. ‘A very short journey,’ she says, ‘and a very useful one.’ Nila points out the damp line again, already thinking about a better fold. Mira takes the ticket from the mat and holds it up; the writing is clear."
    "Mira took the dry ticket and kept watching the boat on the water."
    :after #("save-ticket")
    :reveal #(#(ticket mira.id))
    :pattern "finish the sea voyage with ?thing")

   (Beat "choose-board" "choose-board" mira.id
    "‘The high road,’ you say. Nila smiles at the ticket. Mira looks at the bowl for a moment, then holds her hand high over the board. ‘A bridge above a very deep sea,’ she says. She doesn't move the boat yet. The visitor who chose the crossing gets to guide it onto the board, while Nila watches the ticket."
    "The visitor chose the board without moving the boat."
    :after #("weigh-crossings") :group "crossing-choice"
    :pattern "choose the high road with ?thing")

   (Beat "slide-boat" "slide-boat" boat
    "You lift the boat from the mat and settle it on the wooden board. It slides a short way with a dry scrape, then stops. The ticket stays inside. Mira crouches so that the board is level with her eyes. ‘The sea is far below,’ she says, though the bowl is only beside her. Nila checks the corner of the ticket without pulling it out."
    "The visitor moved the boat from the mat onto the board."
    :after #("choose-board")
    :reveal #(#(boat board))
    :pattern "slide ?thing onto the high road")

   (Beat "board-passenger" "board-passenger" pebble
    "You set the pebble passenger in the boat beside the ticket. The paper dips, but the board holds its bottom level. ‘One passenger, one ticket,’ Mira says. She gives the pebble a tiny bow. Nila is pleased that the writing is still dry. She also looks at the bowl: this crossing hasn't shown her whether the fold would have held in water."
    "The visitor put the pebble passenger into the boat on the board."
    :after #("slide-boat")
    :reveal #(#(pebble boat))
    :pattern "seat ?thing in the boat")

   (Beat "high-view" "high-view" nila.id
    "Nila crouches beside Mira and peers along the board. From here the pebble almost hides the ticket, so she asks Mira to look from the other side. ‘There it is,’ Mira says. Neither of them takes it out. Nila likes being able to read it before the journey ends, even if she still has a question about the fold."
    "Nila found a view of the ticket beside the pebble."
    :after #("board-passenger")
    :pattern "share the high view with ?thing")

   (Beat "board-end" "board-end" mira.id
    "Mira taps the far end of the board. ‘We've arrived at the high island. The passenger may get out when the captain says so.’ She lets the pebble stay aboard for now. Nila reads the ticket from the side she found, and Ravi gives the little boat a nod of approval. Its bottom and its untested fold remain dry."
    "Mira ended the journey with the boat and passenger on the board."
    :after #("high-view")
    :pattern "finish the high voyage with ?thing")

   (Beat "ticket-story" "ticket-story" mira.id
    "‘The ticket is for a place with trees all the way to the water,’ Mira says. ‘The passenger has never been there, but I have. In the story, I mean.’ She gives you a quick smile. ‘It doesn't say what happens after we arrive. I thought we could make that part up when we see how the crossing goes.’"
    "Mira described the place on the ticket."
    :after #("invite-aboard")
    :pattern "ask ?thing about the island")

   (Beat "fold-story" "fold-story" nila.id
    "Nila shows you the fold in the air with two fingers. ‘I like a corner that stays where I put it. Mira likes a boat that looks as if it might fly.’ She makes a sharp little angle, then opens her hand. ‘Those aren't always the same thing.’ Mira says a flying boat would need an entirely different ticket."
    "Nila described the kind of fold she likes."
    :after #("invite-aboard")
    :pattern "ask ?thing about corners")

   (Beat "ravi-voice" "ravi-voice" ravi.id
    "Ravi watches the children from the edge of the mat. ‘Mira wants a journey. Nila wants to be able to read the ticket at the end,’ he says. ‘I'm interested in what the paper does.’ He raises his small flag and gives it a quiet wave. ‘I can be the person on shore, if the captain needs one.’"
    "Ravi offered to be the person on shore."
    :after #("invite-aboard")
    :pattern "ask ?thing about the shore")

   (Beat "set-flag" "set-flag" ravi.id
    "‘A signal needs a place people can see it,’ Ravi says. He sets his little paper flag on the dry mat, with the colored side up. Mira salutes it like a captain. Nila says that a flag lying flat isn't much use to a boat far away. ‘Then this is a very near shore,’ Ravi replies, and she grins."
    "Ravi placed his signal flag on the mat."
    :after #("ravi-voice")
    :reveal #(#(flag mat))
    :pattern "ask ?thing to set the signal")

   (Beat "scrap-lesson" "scrap-lesson" nila.id
    "Nila points at the scrap in the bowl. Its bent corner is darker than the dry paper was. ‘That piece was flat when it went in,’ she says. ‘The boat has sides and a bottom fold, so it isn't quite the same test.’ She doesn't take the scrap out. Mira says it can be a small island until the water is put away."
    "Nila compared the wet scrap with the folded boat."
    :after #("test-scrap")
    :pattern "compare the wet scrap with ?thing")

   (Beat "captains-words" "captains-words" mira.id
    "‘A captain can change the story when something surprising happens,’ Mira says. She makes a circle in the air with her finger. ‘The island might be small, or high, or it might be a place we haven't named yet.’ Ravi asks whether the passenger gets a say. ‘Of course,’ she says. ‘As soon as the passenger learns to talk.’"
    "Mira described how she makes room for surprises in her game."
    :after #("weigh-crossings")
    :pattern "ask ?thing about being captain")
  )
  :rooms [street.id green.id home.id]
  :closed [home.id]
  :cast {mira.id street.id nila.id street.id ravi.id street.id}
  :props {boat mat ticket boat mat street.id bowl street.id board street.id
          scrap mat pebble mat flag ravi.id}
  :local {
    boat (Entity "feature" "paper boat" #("boat")
      "A small paper boat with high sides and a fold along its bottom.")
    ticket (Entity "feature" "paper ticket" #("ticket")
      "A small ticket with writing on one side.")
    mat (Entity "feature" "dry mat" #("mat")
      "A small dry mat beside the game.")
    bowl (Entity "feature" "water bowl" #("bowl")
      "A shallow bowl of water, set down for the game.")
    board (Entity "feature" "wooden board" #("board" "high road")
      "A short wooden board beside the bowl.")
    scrap (Entity "feature" "paper scrap" #("scrap")
      "A spare piece of paper, separate from the boat.")
    pebble (Entity "feature" "passenger pebble" #("pebble" "passenger")
      "A small smooth pebble, playing the boat's passenger.")
    flag (Entity "feature" "signal flag" #("flag")
      "A little paper flag with one colored side.")}
  :fixtures [boat ticket mat bowl board scrap pebble flag]
  :open-holders {mat "on" bowl "in" board "on" boat "in"}
  :aliases {mira.id #("mira") nila.id #("nila") ravi.id #("ravi")}
  :answers {"where is the boat" boat-place
            "where is the ticket" ticket-place
            "which crossing was chosen" crossing-choice
            "what happened to the fold" seam-state
            "where is the scrap" scrap-place
            "where is the flag" flag-place}
  :village v))

(setv common
  #("invite mira aboard"
    "nudge nila about the fold"
    "where is the ticket"
    "return paper ticket to the boat"
    "where is the ticket"
    "test paper scrap in the water"
    "where is the scrap"
    "weigh the crossings with mira"))

(setv walkthroughs
  {"water-end"
   (+ common
      #("choose the water with mira"
        "where is the boat"
        "float paper boat across the water"
        "where is the boat"
        "ask nila to watch the seam"
        "what happened to the fold"
        "where is the ticket"
        "rescue paper ticket from the boat"
        "where is the ticket"
        "finish the sea voyage with mira"))
   "board-end"
   (+ common
      #("choose the high road with mira"
        "where is the boat"
        "slide paper boat onto the high road"
        "where is the boat"
        "seat passenger pebble in the boat"
        "where is the ticket"
        "share the high view with nila"
        "what happened to the fold"
        "finish the high voyage with mira"))})

(setv optional-common
  #("invite mira aboard"
    "ask mira about the island"
    "ask nila about corners"
    "ask ravi about the shore"
    "where is the flag"
    "ask ravi to set the signal"
    "where is the flag"
    "go to bell green"
    "go to copper way"
    "nudge nila about the fold"
    "where is the ticket"
    "return paper ticket to the boat"
    "where is the ticket"
    "test paper scrap in the water"
    "compare the wet scrap with nila"
    "weigh the crossings with mira"
    "ask mira about being captain"))

(setv optional-walkthroughs
  {"water-end"
   (+ optional-common
      #("choose the water with mira"
        "which crossing was chosen"
        "where is the boat"
        "float paper boat across the water"
        "where is the boat"
        "ask nila to watch the seam"
        "what happened to the fold"
        "where is the ticket"
        "rescue paper ticket from the boat"
        "where is the ticket"
        "finish the sea voyage with mira"))
   "board-end"
   (+ optional-common
      #("choose the high road with mira"
        "which crossing was chosen"
        "where is the boat"
        "slide paper boat onto the high road"
        "where is the boat"
        "seat passenger pebble in the boat"
        "where is the ticket"
        "share the high view with nila"
        "what happened to the fold"
        "finish the high voyage with mira"))})
