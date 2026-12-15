"A windy promise outside Cress Steps Library."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lake (v.fact "lake-flint")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      lane (v.fact "cress-lane")
      library (v.fact "cress-steps-library"))

(assert (and (= (get lake.fields "pronouns") "they")
             (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (in lake.id (sam.targets "child")))
(assert (= (get sam.fields "role") "mechanic"))
(assert (in hal.id (library.targets "workers")))
(assert (and (= (lane.attribute "access") "open")
             (= (get library.fields "access") "public")))

(setv entry-room lane.id
      anchor-facts #("lake-flint" "sam-flint" "hal-amin" "cress-lane" "cress-steps-library")
      rack "flint-wind-rack"
      peg "flint-wind-peg"
      rail "flint-wind-rail"
      easel "flint-wind-easel"
      board "flint-wind-board"
      back "flint-wind-board-back"
      picture "flint-wind-picture"
      sail "flint-wind-sail"
      chalk-sign "flint-wind-chalk-sign"
      paper-sign "flint-wind-paper-sign"
      damp "flint-wind-damp"
      smudge "flint-wind-smudge"
      cloth "flint-wind-cloth"
      stone "flint-wind-stone")

(defn board-place [w]
  (at-item w board))

(defn picture-place [w]
  (at-item w picture))

(defn sign-state [w]
  (cond
    (in "turn-board" w.story)
      "Sam's chalk sign is on the back of the board, out of sight. The picture faces out."
    (in "chalk-board" w.story)
      "Sam's chalk sign faces out on the board."
    (in "shelter-sign" w.story)
      "The paper sign is under cover on the peg. The wet mark is still on it."
    (in "rain-sign" w.story)
      "The paper sign is on the rail. Rain has made one word unclear."
    (in "write-paper" w.story)
      "The paper sign is on the board; Sam has written the words."
    True "Sam hasn't made the sign yet."))

(defn promise-state [w]
  (cond
    (in "board-end" w.story)
      "Sam had the board for the sign first. Lake's picture faces out on it now."
    (in "paper-end" w.story)
      "Sam had the board to write the sign first. Lake's picture is on it now."
    (in "turn-board" w.story)
      "Sam has turned the sign away and set Lake's picture on the board."
    (in "shelter-sign" w.story)
      "Sam has finished with the board as a writing support. Lake is waiting for it."
    (in "promise" w.story)
      "You promised Sam the board first and Lake the board afterward."
    True "You haven't made a promise about the board yet."))

(defn mark-state [w]
  (cond
    (in "dry-board" w.story)
      "The first chalk mark spread. Sam wiped it away before making a sign."
    (in "test-chalk" w.story)
      "The first chalk mark spread on a damp patch of the board."
    True "Sam hasn't tested the chalk on the board."))

(defn cost-state [w]
  (cond
    (in "shelter-sign" w.story)
      "Rain made a word on the paper sign unclear. Sam has put the sign under cover, but the mark remains."
    (in "rain-sign" w.story)
      "Rain has made a word on the paper sign unclear; it is still on the rail."
    (in "turn-board" w.story)
      "The chalk sign is no longer visible from the front of the board."
    (in "chalk-board" w.story)
      "The chalk sign is visible now. Turning the board for Lake will hide it."
    True "Neither plan has had its cost yet."))

(setv story-type
  (connected-story
    "Lake's Picture and the Turning Board"
    lane.id
    "A sheet of paper snaps in the wind outside Cress Steps Library. Lake Flint catches one corner under a boot, but the other corner is lifting toward the curb. Sam is beside a board on a low rack; Hal has come out to meet them. Lake calls, ‘That's my boat! Please catch the page before it goes!’"
    "Keep the page, then keep your promise about the one board Sam and Lake both need."
    {"board-end" #("picture-on-rack" "Lake's picture faces the lane from the board on the rack. Sam's chalk sign is on its hidden back.")
     "paper-end" #("picture-on-easel" "Lake's picture faces the lane from the board on the easel. Sam's rain-marked paper sign is under cover.")}
    #(
      (Beat "catch-page" "catch-page" lake.id
        "You catch the lifting corner before the wind can turn the page over. Lake slides their boot away, and together you slip the picture under a peg beneath the little cover by the rail. A blue boat runs across the page, with a very small person aboard. ‘That's me,’ Lake says. ‘The boat is going somewhere I've never been.’"
        "You and Lake secured the picture under the covered peg."
        :reveal #(#(picture peg))
        :pattern "catch the page with ?thing")

      (Beat "sam-need" "sam-need" sam.id
        "Sam taps the blank board on the low rack. ‘I need a sign for the bicycle collection spot. People keep stopping at the wrong end of the lane.’ They glance at Lake's picture. ‘Lake wants this same board to show Hal their boat. I need it first, but I don't want their picture to spend the afternoon under a peg.’"
        "Sam needs the board first for a bicycle collection sign."
        :after #("catch-page")
        :pattern "hear the sign problem from ?thing")

      (Beat "promise" "promise" lake.id
        "‘I can wait a little,’ Lake says, ‘but please don't forget my turn.’ Sam says they need to make the collection spot clear before giving up the board. You promise them both: Sam can use the board first, and afterward you will help Lake display the picture on it. Lake holds out a hand, and you shake on it."
        "You promised Sam the board first and Lake the board afterward."
        :after #("sam-need")
        :pattern "promise a turn to ?thing")

      (Beat "test-chalk" "test-chalk" sam.id
        "Sam draws a quick arrow on the board. Their thumb passes over it, and the white mark spreads into a gray cloud. ‘Oh. I thought that patch was dry.’ Hal bends close enough to see the damp shine beneath the chalk. Lake makes a little sound of disappointment. The arrow no longer points anywhere a visitor could follow."
        "Sam's first chalk arrow spread on a damp patch."
        :after #("promise")
        :reveal #(#(smudge board))
        :pattern "try the chalk with ?thing")

      (Beat "dry-board" "dry-board" sam.id
        "You hold the board steady while Sam wipes the gray chalk away with a cloth from their pocket. The damp patch takes a little longer than they expect. Sam hangs the cloth under the cover and rubs a dry finger over the board. This time it comes away clean. ‘Good,’ they say. ‘Now let's decide what goes on it.’"
        "You steadied the board while Sam dried it."
        :after #("test-chalk")
        :reveal #(#(smudge None) #(cloth peg))
        :pattern "steady the board for ?thing")

      (Beat "plans" "hear-plans" hal.id
        "Hal points to the two sides of the board. ‘Sam could chalk the sign on one side, then turn it for Lake. The sign would be hidden when the picture goes up.’ He opens his hand toward the rail. ‘Or Sam could write on paper, using the board underneath. Then the sign could stay out separately.’ Lake studies both places."
        "Hal proposed a turning board or a separate paper sign."
        :after #("dry-board")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-chalk" "choose-chalk" sam.id
        "You suggest the chalk sign on the board. Sam nods. ‘That will be easy to read from the lane.’ Lake puts a finger on the blue edge of the picture. ‘And then the other side is mine?’ Sam agrees. Hal points out that the collection sign will face away after the turn. Nobody moves the board or the picture yet."
        "You chose the chalk sign; the board and picture have not moved."
        :after #("plans")
        :group "sign-choice"
        :pattern "choose the chalk plan with ?thing")

      (Beat "chalk-board" "chalk-board" sam.id
        "You hold the rack while Sam writes BIKE COLLECTION and draws a broad arrow on the board. The chalk makes a dry, scratchy sound. Sam steps back and reads it aloud. Hal can see the arrow from beside the curb and follows it with his finger. Lake's picture stays under the peg while the sign faces the lane."
        "Sam made the collection sign on the front of the board."
        :after #("choose-chalk")
        :reveal #(#(chalk-sign board))
        :pattern "chalk the board with ?thing")

      (Beat "read-arrow" "read-arrow" hal.id
        "Hal walks a few steps along the lane, then looks back. ‘The arrow is clear from here,’ he calls. Sam asks which way it points, and he gives the right answer without coming closer. Lake waits beside the covered picture, tracing the blue boat in the air. Sam leaves the sign facing out for a little longer."
        "Hal read Sam's arrow from farther along the lane."
        :after #("chalk-board")
        :pattern "read the arrow with ?thing")

      (Beat "turn-board" "turn-board" sam.id
        "Sam says the sign has had its turn and asks you to help turn the board. Together you lift and reverse it on the rack. The chalk words now face the back and can't be read from the lane. Lake brings their picture from the peg, and you secure it to the clean front. The little blue boat faces out."
        "You and Sam turned the board; Lake's picture faces out and the sign is hidden."
        :after #("read-arrow")
        :reveal #(#(chalk-sign back) #(picture board))
        :pattern "turn the board with ?thing")

      (Beat "board-end" "finish-board" lake.id
        "Lake stands beside Hal and points to the tiny person in the boat. ‘They aren't lost,’ Lake says. ‘They're choosing a way.’ Hal follows the blue line all the way to the edge of the page. Sam looks at the back of the board and accepts that the sign can't be seen from the lane while Lake's picture is up."
        "Lake showed Hal the picture on the turned board."
        :after #("turn-board")
        :pattern "show the rack picture to ?thing")

      (Beat "choose-paper" "choose-paper" sam.id
        "You suggest a separate paper sign, with the board underneath while Sam writes. ‘Then Lake can have the board and the sign can stay out,’ Sam says. Lake grins at the idea. Hal looks toward the open rail, then at the cover over the peg. Sam hasn't brought out the sign paper or moved the board yet."
        "You chose the paper sign; the board and picture have not moved."
        :after #("plans")
        :group "sign-choice"
        :pattern "choose the paper plan with ?thing")

      (Beat "write-paper" "write-paper" sam.id
        "Sam takes a clean sheet from their pocket and spreads it on the dry board. You hold one edge while they write BIKE COLLECTION and draw an arrow in thick black letters. ‘The board makes a good writing table,’ Sam says. Lake leans in to see the arrow but keeps their boat picture under the peg for now."
        "Sam used the board as a support to write the paper sign."
        :after #("choose-paper")
        :reveal #(#(paper-sign board))
        :pattern "hold the sign paper for ?thing")

      (Beat "rain-sign" "rain-sign" sam.id
        "Sam lifts the paper sign onto the open rail, sure the sky will stay dry. A few drops patter down before they can step back. Black runs across one word, leaving a gray tail on the paper. ‘I was wrong about that cloud,’ Sam says. The arrow is still clear, but the sign is no longer as neat as they wanted."
        "Sam put the paper sign on the rail; rain made a word unclear."
        :after #("write-paper")
        :reveal #(#(paper-sign rail) #(damp paper-sign))
        :pattern "set the paper sign with ?thing")

      (Beat "shelter-sign" "shelter-sign" hal.id
        "Hal holds the cover up while you and Sam move the paper sign under the peg. The arrow can still be seen, though the gray mark remains across the word. ‘We can read it,’ Hal says, ‘and it won't get any more wet here.’ Sam presses the edge flat. The board is free now, but Lake hasn't put the picture on it."
        "You moved the rain-marked sign under cover; the board is free."
        :after #("rain-sign")
        :reveal #(#(paper-sign peg))
        :pattern "shelter the sign with ?thing")

      (Beat "paper-end" "finish-paper" lake.id
        "You and Lake lift the board from the rack to the little easel beside the rail. Lake brings the picture from under the peg, and you secure it to the board. Hal follows the blue boat with one finger held just short of the paper. Behind them the sign stays under cover, its unclear word still showing beside the clear arrow."
        "Lake showed Hal the picture on the board at the easel."
        :after #("shelter-sign")
        :reveal #(#(board easel) #(picture board))
        :pattern "show the easel picture to ?thing")

      (Beat "boat-story" "hear-boat" lake.id
        "Lake tells you about the small person in the picture. ‘They packed a biscuit, but they ate it before the boat left.’ Lake laughs and points to a little brown mark. ‘That's the crumb.’ Hal asks whether the person has a name. ‘Not yet,’ Lake says. ‘I want to see where they go first.’"
        "Lake described the person and the crumb in the picture."
        :after #("catch-page")
        :pattern "hear the boat story from ?thing")

      (Beat "add-sail" "add-sail" lake.id
        "Lake finds a red pencil in their satchel and asks you to hold the picture steady. They add a small red sail above the blue boat, then lift the pencil to show you. ‘Now it can move even when the person is eating.’ The red point is easy to see beside the blue line, wherever the picture is displayed."
        "Lake added a red sail to the picture."
        :after #("catch-page")
        :reveal #(#(sail picture))
        :pattern "add a sail with ?thing")

      (Beat "stone-rail" "roll-stone" lake.id
        "A smooth stone sits beside the rack. Lake rolls it between their palms and asks whether it can rest on the rail instead of underfoot. You make room, and they set it at the far end. ‘A small island,’ Lake says. Hal looks along the rail and agrees there is still room for a sign at the other end."
        "Lake moved the loose stone to the far end of the rail."
        :after #("catch-page")
        :reveal #(#(stone rail))
        :pattern "roll the stone with ?thing")

      (Beat "sign-purpose" "discuss-purpose" sam.id
        "Sam explains why the arrow matters. ‘A person looking for a bicycle shouldn't have to guess which way to go. I can say it aloud to one person, but I can't stand here speaking all afternoon.’ They draw an arrow in the air, then turn their hand around. ‘It only helps from the side where someone can see it.’"
        "Sam explained why a visible arrow helps at the collection spot."
        :after #("sam-need")
        :pattern "discuss the arrow with ?thing")

      (Beat "chalk-memory" "recall-chalk" hal.id
        "Hal remembers the first chalk arrow spreading under Sam's thumb. ‘For a moment I thought it was just faint,’ he says. ‘Then I saw the damp shine.’ He holds two fingers a little way apart. ‘A clear line and a gray cloud can start with the same piece of chalk. Sam noticed because they touched it.’"
        "Hal recalled what he saw when the first chalk arrow spread."
        :after #("test-chalk")
        :pattern "recall the chalk test with ?thing")
    )
    :rooms [lane.id library.id]
    :cast {lake.id lane.id sam.id lane.id hal.id lane.id}
    :props {rack lane.id peg lane.id rail lane.id easel lane.id
            board rack back board picture lake.id sail None
            chalk-sign None paper-sign None damp None smudge None cloth None
            stone lane.id}
    :local {
      rack (Entity "feature" "the low rack" #("rack") "A low rack beside the lane holds the board.")
      peg (Entity "feature" "the covered peg" #("peg") "A peg beneath a little cover beside the rail.")
      rail (Entity "feature" "the street rail" #("rail") "A low rail with an open top beside the lane.")
      easel (Entity "feature" "the little easel" #("easel") "A small wooden support beside the rail.")
      board (Entity "feature" "the shared board" #("board") "A flat board with two usable sides.")
      back (Entity "feature" "the back of the board" #("board back") "The reverse side of the board.")
      picture (Entity "feature" "the boat picture" #("picture" "drawing" "page") "A blue boat carries a very small person across the paper.")
      sail (Entity "feature" "the red sail" #("sail") "A small red sail above the blue boat.")
      chalk-sign (Entity "feature" "the chalk sign" #("chalk sign") "White chalk words and a broad arrow mark the bicycle collection spot.")
      paper-sign (Entity "feature" "the paper sign" #("paper sign") "A paper sign points toward the bicycle collection spot.")
      damp (Entity "feature" "the gray rain mark" #("rain mark" "wet mark") "Rain has drawn black into a gray tail across a word.")
      smudge (Entity "feature" "the chalk smudge" #("smudge") "A gray cloud where an arrow used to be.")
      cloth (Entity "feature" "the drying cloth" #("cloth") "Sam used this cloth to dry the board.")
      stone (Entity "feature" "the smooth stone" #("stone") "A small, smooth stone, gray on one side and brown on the other.")}
    :fixtures [rack peg rail easel board back picture sail chalk-sign paper-sign damp smudge cloth stone]
    :open-holders {rack "on" peg "on" rail "on" easel "on" board "on"
                   picture "on" paper-sign "on"}
    :aliases {lake.id #("lake") sam.id #("sam") hal.id #("hal")}
    :answers {"where is the board" board-place
              "where is the picture" picture-place
              "what happened to the sign" sign-state
              "what did i promise" promise-state
              "what happened to the chalk" mark-state
              "what did the plan cost" cost-state}
    :village v))

(setv common
  #("catch the page with lake"
    "hear the sign problem from sam"
    "promise a turn to lake"
    "try the chalk with sam"
    "steady the board for sam"
    "weigh the two plans with hal"))

(setv walkthroughs
  {"board-end"
    (+ common #("choose the chalk plan with sam"
                "chalk the board with sam"
                "read the arrow with hal"
                "turn the board with sam"
                "show the rack picture to lake"))
   "paper-end"
    (+ common #("choose the paper plan with sam"
                "hold the sign paper for sam"
                "set the paper sign with sam"
                "shelter the sign with hal"
                "show the easel picture to lake"))})

(setv optional-walkthroughs
  {"paper-end"
    (+ common #("hear the boat story from lake"
                "add a sail with lake"
                "roll the stone with lake"
                "discuss the arrow with sam"
                "recall the chalk test with hal"
                "choose the paper plan with sam"
                "hold the sign paper for sam"
                "set the paper sign with sam"
                "shelter the sign with hal"
                "show the easel picture to lake"))})
