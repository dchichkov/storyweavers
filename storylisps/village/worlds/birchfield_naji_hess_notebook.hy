"Erin's paper frog interrupts a game on Lime Fold."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "naji-hess-notebook")
      naji (v.fact "naji-hess")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold"))

(assert (and (= (notebook.one "owner") naji.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (notebook.allowed? "shift" naji.id)
             (notebook.allowed? "lend" naji.id)))
(assert (and (= (get naji.fields "pronouns") "he")
             (= (get erin.fields "pronouns") "she")
             (= (get mae.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in "kite-rise" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("naji-hess-notebook" "naji-hess" "erin-cole"
                     "mae-cole" "birchfield-25-lime-fold" "lime-fold")
      board "frog-game-board"
      patch "frog-game-patch"
      bridge "frog-game-bridge"
      corner "frog-game-corner"
      stone "frog-game-stone"
      frog "frog-game-frog")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn stone-place [w]
  (at-item w stone))

(defn frog-place [w]
  (at-item w frog))

(defn turn-state [w]
  (cond
    (in "bridge-move" w.story)
      "Erin has played at the bridge. Naji can take the next turn."
    (in "corner-move" w.story)
      "Erin has played at the corner. Naji can take the next turn."
    (in "trace-turns" w.story)
      "Naji played last. Erin's turn was interrupted, and she can choose how to play it."
    (in "open-record" w.story)
      "The last three recorded turns are Naji, Erin, Naji. The players have not yet worked out what that means."
    (in "follow-stone" w.story)
      "Naji guessed that Erin played last. The fallen stone alone does not settle it."
    True
      "The players have not yet worked out whose turn was interrupted."))

(defn choice-state [w]
  (cond
    (in "bridge-move" w.story)
      "Erin chose the bridge, and the green stone is on the bridge line."
    (in "corner-move" w.story)
      "Erin chose the corner, and the green stone is on the corner."
    (in "choose-bridge" w.story)
      "Erin chose the bridge. The stone has not been moved there yet."
    (in "choose-corner" w.story)
      "Erin chose the corner. The stone has not been moved there yet."
    (in "offer-turn" w.story)
      "Erin can choose the bridge or the corner. She has not chosen yet."
    True
      "Erin has not been offered a choice for the interrupted turn yet."))

(defn guess-state [w]
  (cond
    (in "trace-turns" w.story)
      "Naji guessed Erin had played last. The notebook and Erin's memory show that he played last."
    (in "follow-stone" w.story)
      "Naji guessed Erin had played last because the stone fell near her. He has not proved it."
    True
      "Naji has not yet made a guess about the last turn."))

(setv story-type
  (connected-story
    "Naji and Erin's Jumping Frog"
    street.id
    "A paper frog lands on a game board on Lime Fold. Naji jumps, and a green stone rolls off the board onto the paving. Erin tries not to laugh; Mae's warm laugh gives her away. Naji looks from the stone to his notebook. ‘Was that your turn or mine?’ he asks Erin. She opens her mouth, then closes it again."
    "Help the players find whose turn was interrupted, and let Erin decide where the stone goes."
    {"bridge-end" #("bridge-played" "The green stone stays on the bridge line, ready for Naji's next turn.")
     "corner-end" #("corner-played" "The green stone stays at the corner, with the paper frog back on the board.")}
    #(
      (Beat "notice-frog" "notice-frog" erin.id
        "Erin points at the folded paper on the board. ‘It was meant to jump at him, not make the stone roll away.’ Naji gives her a quick smile, then looks at the paving. Mae says she saw the stone fall but wasn't watching the game before that. Erin offers to pick up her frog; the stone can wait while they work out the turn."
        "Erin admitted the joke and offered to move her frog."
        :pattern "notice the frog with ?thing")
      (Beat "catch-frog" "catch-frog" erin.id
        "You hold the board steady while Erin lifts the paper frog. Its folded feet spring apart in her hand, and she presses them together again. ‘That part worked,’ she says. Naji laughs at last. The green stone remains on the clear patch of paving, away from the board. Neither player has put it back or decided whose move it was."
        "Erin lifted her paper frog from the board."
        :after #("notice-frog")
        :reveal #(#(frog erin.id))
        :pattern "catch the frog with ?thing")
      (Beat "follow-stone" "follow-stone" naji.id
        "Naji crouches by the green stone without picking it up. ‘It came to rest near Erin, so she must have played it,’ he says in his low voice. Erin shakes her head. The paving slopes so little that the stone could have rolled from either side of the board. Naji looks at the board again, less certain of his answer."
        "Naji guessed from the position of the stone that Erin played last."
        :after #("catch-frog")
        :pattern "follow the stone with ?thing")
      (Beat "test-guess" "test-guess" erin.id
        "Erin holds one finger above the empty board. ‘It went past my boot after Naji jumped. That doesn't tell us who had it first.’ Naji tries following its path with his eyes and admits that she is right. Erin remembers three turns, but not their order. Naji taps the small notebook in his hand. ‘I wrote them down as we played.’"
        "Erin showed why the fallen stone cannot establish the last turn."
        :after #("follow-stone")
        :pattern "test the guess with ?thing")
      (Beat "open-record" "open-record" naji.id
        "Naji sets his tan notebook on the board and opens it himself. The paper has a faint smell of wood. On the page are three short entries: Naji, Erin, Naji. ‘I put a name down after each turn, not before it,’ he says. Erin leans close enough to read without touching the book. The stone is still on the paving."
        "Naji placed his notebook on the board and showed the recorded turns."
        :after #("test-guess")
        :reveal #(#(notebook.id board))
        :pattern "open the record with ?thing")
      (Beat "trace-turns" "trace-turns" erin.id
        "You point to the names in order, and Erin says them aloud. At the last one Naji touches his own chest. ‘That was me moving the stone across the board,’ he says. Erin remembers waiting for him to finish before making the frog jump. Her turn came next; the joke interrupted it before she could move the stone."
        "The record and Erin's memory establish that her turn was interrupted."
        :after #("open-record")
        :pattern "trace the turns with ?thing")
      (Beat "offer-turn" "offer-turn" erin.id
        "Naji starts to reach for the stone, then stops. ‘Your turn. You decide.’ Erin studies the bridge line and the corner of the board. The bridge would bring the stone close to Naji's side; the corner would leave it farther away. She asks you to help place it once she has chosen. For now, the stone stays on the paving."
        "Erin can choose how to resume her interrupted turn."
        :after #("trace-turns")
        :pattern "offer the turn to ?thing")
      (Beat "choose-bridge" "choose-bridge" erin.id
        "Erin points to the short bridge line. ‘There. I want to see if Naji can get past me.’ She grins at him, and he studies the narrow space on either side of the line. Choosing has not moved the green stone: it is still on the paving. Erin waits for you to help set it where she has shown you."
        "Erin chose the bridge without moving the stone."
        :after #("offer-turn") :group "erin-route"
        :pattern "choose the bridge with ?thing")
      (Beat "bridge-move" "bridge-move" erin.id
        "At Erin's direction, you lift the green stone from the paving and set it on the bridge line. It makes a small click against the board. Erin checks that it sits on the line she chose, then takes her hand away. Naji bends to see the space left for his next turn. The patch where the stone fell is empty."
        "The visitor placed the stone on Erin's chosen bridge line."
        :after #("choose-bridge")
        :reveal #(#(stone bridge))
        :pattern "guide the stone to the bridge with ?thing")
      (Beat "bridge-read" "bridge-read" naji.id
        "Naji follows the bridge line with a finger, stopping short of the stone. ‘I thought that would leave me no way past,’ he says. ‘There's a little space here after all.’ Erin leans down beside him. She hadn't noticed it either. They leave the stone exactly where she chose while Naji thinks about what he might do next."
        "Naji found a possible way past Erin's bridge move."
        :after #("bridge-move")
        :pattern "read the bridge with ?thing")
      (Beat "bridge-end" "bridge-end" erin.id
        "Erin sits back on her heels. ‘Don't tell him which way to go,’ she says, though her smile gives away how much she wants to watch him work it out. Naji holds his finger over the board without making a move. Mae offers to keep the paper frog company while he thinks. Erin keeps it in her own hand for now."
        "Erin completed her bridge turn and Naji is thinking about his next move."
        :after #("bridge-read")
        :pattern "finish the bridge turn with ?thing")
      (Beat "choose-corner" "choose-corner" erin.id
        "Erin points to the far corner. ‘I want room for the frog to watch, and I want Naji to come after the stone.’ Naji gives the frog a questioning look, but says nothing. Erin has made her choice; the stone remains on the paving until someone places it. She shows you the exact corner she means."
        "Erin chose the corner without moving the stone."
        :after #("offer-turn") :group "erin-route"
        :pattern "choose the corner with ?thing")
      (Beat "corner-move" "corner-move" erin.id
        "You lift the green stone from the paving and set it on the corner Erin showed you. She brings her eye close to the board and nods. ‘Yes, right there.’ The stone stays put when you remove your hand. Naji looks from the corner to the open middle of the board, already working out how he might reach it."
        "The visitor placed the stone on Erin's chosen corner."
        :after #("choose-corner")
        :reveal #(#(stone corner))
        :pattern "guide the stone to the corner with ?thing")
      (Beat "seat-frog" "seat-frog" erin.id
        "Erin sets her paper frog on the board, away from the stone. She presses its folded feet flat so it won't spring at Naji again. ‘It can watch this time,’ she says. Naji gives the frog a careful look and moves his face a little farther away. Erin laughs, but leaves both the frog and the stone where they are."
        "Erin placed her paper frog back on the board."
        :after #("corner-move")
        :reveal #(#(frog board))
        :pattern "seat the frog with ?thing")
      (Beat "corner-read" "corner-read" naji.id
        "Naji counts the spaces from his side toward the corner. ‘I can get close, but not in one turn,’ he says. Erin counts with him, tapping the air above each space. They reach the same number. The frog sits still beside the game, and the green stone remains at the corner while Naji considers which space to use first."
        "Naji counted a route toward Erin's corner move."
        :after #("seat-frog")
        :pattern "count the corner with ?thing")
      (Beat "corner-end" "corner-end" erin.id
        "Erin folds her hands in her lap and watches Naji study the board. ‘The frog won't help you,’ she tells him. Naji asks whether it might give him a hint anyway. Mae makes a very small frog noise, and Erin nearly falls over as she laughs. The stone remains at the corner; Naji has not yet made his next move."
        "Erin completed her corner turn and left the frog watching."
        :after #("corner-read")
        :pattern "finish the corner turn with ?thing")
      (Beat "fall-witness" "fall-witness" mae.id
        "Mae points to the patch of paving. ‘I saw Naji jump and the stone roll off. I didn't see the turn before that.’ She had been looking at Erin's folded frog, trying not to spoil the surprise. ‘I can tell you about the fall,’ she says, ‘but don't give me credit for seeing the game I missed.’"
        "Mae distinguished the fall she saw from the earlier play."
        :after #("notice-frog")
        :pattern "ask ?thing about the fall")
      (Beat "mae-game" "mae-game" mae.id
        "Mae says she likes watching the two players make up ways around each other on the little board. ‘Erin sees a corner and wants to know what's hiding there. Naji likes to follow a line all the way across.’ She smiles at their faces. ‘That's what I've noticed before today. You two can still surprise me.’"
        "Mae described how she has seen the players approach the game."
        :after #("notice-frog")
        :pattern "ask ?thing about the players")
      (Beat "frog-fold" "frog-fold" erin.id
        "Erin shows you how she folded the frog, using her fingers to trace the folds in the air. ‘The back feet have to be pressed down, and then you let go.’ She admits she hoped Naji would jump, but not that the stone would fall. Naji says her frog is much better at jumping than the one he once tried to make."
        "Erin explained the folds and the intended joke."
        :after #("catch-frog")
        :pattern "ask ?thing about the folds")
      (Beat "book-cover" "book-cover" naji.id
        "Naji points out the gray trim on his small tan notebook. ‘I brought it out because I wanted to keep our turns straight,’ he says. The cover is plain and the paper is light. He likes being able to find the game among his other notes. He asks you to let him handle the notebook himself, and turns the page back to the game."
        "Naji described his notebook and kept it for his own use."
        :after #("open-record")
        :pattern "ask ?thing about the notebook")
      (Beat "name-marks" "name-marks" naji.id
        "Naji says he wrote each name only after that person finished a turn. ‘If I'd written them before, the last name would mean something different.’ He remembers pausing after the last entry to let Erin think. He is pleased the small record helped, though he admits he should have looked at it before guessing from the fallen stone."
        "Naji explained when he recorded each name."
        :after #("open-record")
        :pattern "ask ?thing about the names")
      (Beat "erin-plan" "erin-plan" erin.id
        "Erin points out the bridge line and the far corner as two places she considered for the interrupted turn. ‘The bridge makes Naji look for a way past. The corner makes him come after me.’ She likes both kinds of game. She says the choice belongs to the player whose turn it is, not to the person who made the frog."
        "Erin explained the two places she considered for her turn."
        :after #("trace-turns")
        :pattern "ask ?thing about the two places")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {naji.id street.id erin.id street.id mae.id street.id}
    :props {notebook.id naji.id
            board street.id patch street.id bridge board corner board
            stone patch frog board}
    :local
      {board (Entity "feature" "the game board" #("board")
               "A small game board with a bridge line and a far corner.")
       patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving beside the game board.")
       bridge (Entity "feature" "the bridge line" #("bridge")
                "A short line across the game board.")
       corner (Entity "feature" "the far corner" #("corner")
                "A corner of the game board, away from Naji's side.")
       stone (Entity "feature" "the green stone" #("stone")
               "A small green stone used in the game.")
       frog (Entity "feature" "the paper frog" #("frog")
              "A folded paper frog with feet that spring.")}
    :fixtures [notebook.id board patch bridge corner stone frog]
    :open-holders {board "on" patch "on" bridge "on" corner "on"}
    :aliases {naji.id #("naji") erin.id #("erin") mae.id #("mae")
              notebook.id #("notebook")}
    :answers {"where is najis notebook" notebook-place
              "where is the stone" stone-place
              "where is the frog" frog-place
              "whose turn is it" turn-state
              "what did erin choose" choice-state
              "what did naji guess" guess-state}
    :village v))

(setv common
  #("notice the frog with erin"
    "where is the frog"
    "catch the frog with erin"
    "where is the frog"
    "follow the stone with naji"
    "test the guess with erin"
    "where is najis notebook"
    "open the record with naji"
    "where is najis notebook"
    "trace the turns with erin"
    "offer the turn to erin"))

(setv bridge-route
  #("where is the stone"
    "choose the bridge with erin"
    "where is the stone"
    "guide the stone to the bridge with erin"
    "where is the stone"
    "read the bridge with naji"
    "finish the bridge turn with erin"))

(setv corner-route
  #("where is the stone"
    "choose the corner with erin"
    "where is the stone"
    "guide the stone to the corner with erin"
    "where is the stone"
    "where is the frog"
    "seat the frog with erin"
    "where is the frog"
    "count the corner with naji"
    "finish the corner turn with erin"))

(setv walkthroughs
  {"bridge-end" (+ common bridge-route)
   "corner-end" (+ common corner-route)})

(setv optional-walkthroughs
  {"corner-end"
    (+ common
       #("ask mae about the fall"
         "ask mae about the players"
         "ask erin about the folds"
         "ask naji about the notebook"
         "ask naji about the names"
         "ask erin about the two places")
       corner-route)})
