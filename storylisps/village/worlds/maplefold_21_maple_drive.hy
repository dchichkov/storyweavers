"A board, a breeze, and two promises on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-21-maple-drive")
      street (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      mina (v.fact "mina-soto"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (home.one "street") street.id))
(assert (and (= (tom.one "home") home.id) (= (mina.one "home") home.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("maplefold-21-maple-drive" "maple-drive" "tom-soto" "mina-soto")
      patch "soto-board-patch"
      trestle "soto-board-trestle"
      crate "soto-board-crate"
      board "soto-board-work-board"
      sheet "soto-board-pattern-sheet"
      card "soto-board-recipe-card"
      cup "soto-board-cup"
      spill "soto-board-spill"
      arrow "soto-board-arrow")

(defn board-place [w] (at-item w board))
(defn sheet-place [w] (at-item w sheet))
(defn card-place [w] (at-item w card))

(defn spill-state [w]
  (cond
    (in "wipe-board" w.story)
      "Mina's spill has been wiped from the board."
    (in "spill-cup" w.story)
      "There is a wet patch on the board. One word on Mina's card has run."
    True
      "Mina hasn't spilled her cup on the board."))

(defn promise-state [w]
  (cond
    (in "mina-end" w.story)
      "Mina used the board first. Tom used it after the spill was wiped."
    (in "tom-end" w.story)
      "Tom used the board first. Mina used it after he lifted his sheet."
    (in "mina-trace" w.story)
      "Mina has used the board, and Tom has put his sheet on it."
    (in "mina-write" w.story)
      "Mina has used the board first. Tom is still waiting to use it."
    (in "tom-write" w.story)
      "Tom used the board first, and Mina has put her card on it."
    (in "tom-trace" w.story)
      "Tom has used the board first. Mina is still waiting to use it."
    (in "choose-mina" w.story)
      "Mina will use the board first, but neither job has been done yet."
    (in "choose-tom" w.story)
      "Tom will use the board first, but neither job has been done yet."
    (in "promise" w.story)
      "You promised to make time for both jobs. The order is still open."
    True
      "You haven't made a promise about the board yet."))

(defn things-place [w]
  (+ (board-place w) " " (sheet-place w) " " (card-place w) " "
     (spill-state w)))

(setv story-type
  (connected-story
    "Mina's Cup and Tom's Flying Sheet"
    street.id
    "A sheet of paper skips across Maple Drive outside 21 Maple Drive. Tom darts after it, but a breeze lifts one corner again. Mina stands beside a work board with a card and a cup in her hands. Both of them want the board, and both need it at a different time. The paved street is open; the Soto home stays behind them."
    "Save Tom's sheet and keep a promise to make time for both jobs."
    {"tom-end" #("card-on-trestle" "Mina's card rests on the board on the trestle. Tom has his marked sheet.")
     "mina-end" #("sheet-on-crate" "Tom's sheet rests on the board on the crate. Mina has her card, with one word written again.")}
    #(
      (Beat "warn" "warn-sheet" tom.id
        "‘That way!’ Tom points as the sheet glides over the paving. You step in front of it, and the paper settles against your boot instead of passing the curb. Tom gives a quick, rather shy smile. ‘I thought the board would hold it. I didn't think about the breeze.’ The sheet is still on the clear patch, but you have stopped it for the moment."
        "You stopped the sheet from blowing farther."
        :pattern "warn ?thing about the flying sheet")

      (Beat "save-sheet" "save-sheet" tom.id
        "You lift the sheet by two corners and give it to Tom. He catches it against his coat before the breeze can turn it over. A line of pencil curves across the paper; he says it is a pattern he wants to finish marking. ‘I'd rather not draw that curve again,’ he says, holding the sheet close."
        "You returned the sheet to Tom."
        :after #("warn") :reveal #(#(sheet tom.id))
        :pattern "lift the sheet for ?thing")

      (Beat "hear-mina" "hear-mina" mina.id
        "Mina raises her card. ‘I need a flat place to write the last part of a recipe. My cup can stay beside it while I work.’ She speaks quietly, but she has a firm grip on both things. Tom looks at the board and then at his sheet. ‘That's the flat place I was going to use,’ he says."
        "Mina needs the board for her recipe card."
        :after #("save-sheet")
        :pattern "hear ?thing explain the card")

      (Beat "hear-tom" "hear-tom" tom.id
        "Tom opens his sheet just enough to show you a corner. He wants to follow the curved line and add a mark to his pattern, work that is much easier against the board than against his coat. ‘I can wait a little,’ he says. ‘I just don't want the paper to make another trip down the street.’"
        "Tom needs the board for his pattern."
        :after #("hear-mina")
        :pattern "hear ?thing explain the pattern")

      (Beat "promise" "promise-time" mina.id
        "You promise Mina and Tom that each will have time with the board. Mina nods. ‘One at a time will do. I don't need to write on top of his work.’ Tom laughs and folds one corner of his sheet in, away from the breeze. Neither of them has chosen who goes first, and the board stays on its trestle."
        "You promised time on the board to both people."
        :after #("hear-tom")
        :pattern "promise ?thing time for both jobs")

      (Beat "consider" "consider-places" tom.id
        "Tom shows you the low trestle holding the board and a crate beside the grass. The board could stay on the trestle, or you could set it on the crate where Mina can reach it more easily. ‘I can work at either height,’ he says. Mina tries the reach with an empty hand and smiles at the lower place."
        "Tom and Mina considered the two supports."
        :after #("promise")
        :pattern "consider the board places with ?thing")

      (Beat "choose-tom" "choose-tom-first" tom.id
        "You offer Tom the first turn, with Mina to follow. He agrees to leave the board on the trestle for his pattern. Mina shifts her cup to her other hand. ‘I'll wait here,’ she says. ‘Don't hurry the curve for me.’ Tom still holds the sheet; choosing the order has not put it on the board."
        "Tom will use the board first."
        :after #("consider") :group "turn-order"
        :pattern "offer the first turn to ?thing")

      (Beat "tom-trace" "trace-first" tom.id
        "You steady the board while Tom spreads his sheet over it. He follows the pencil curve and adds a short mark at its end. The board stays on the trestle, and the sheet stays flat despite a little movement of air. ‘There,’ he says, lifting his pencil. ‘That's the part I couldn't do against my coat.’"
        "Tom marked his sheet on the board."
        :after #("choose-tom") :reveal #(#(sheet board))
        :pattern "steady the pattern for ?thing")

      (Beat "tom-lift" "lift-pattern" tom.id
        "Tom lifts the marked sheet from the board and holds it against his coat again. You catch the far corner for a moment as he gathers it. The board is clear for Mina. Tom studies the new mark, then gives a small nod. ‘The curve is still mine, and the street hasn't had another chance at it.’"
        "Tom lifted and holds his marked sheet."
        :after #("tom-trace") :reveal #(#(sheet tom.id))
        :pattern "clear the pattern with ?thing")

      (Beat "tom-write" "write-second" mina.id
        "Mina sets her card on the board. You hold one edge while she writes the last line, taking care not to let her sleeve brush the pencil. Her cup remains in her other hand. ‘Oats first, then the apple,’ she says under her breath. When she lifts the pencil, the card remains on the board where she can read it."
        "Mina wrote on her card after Tom's turn."
        :after #("tom-lift") :reveal #(#(card board))
        :pattern "hold the card for ?thing")

      (Beat "tom-end" "finish-trestle" mina.id
        "Mina reads the last line once more and leaves the card on the board. Tom stands beside her with his pattern held close, looking pleased with its short new mark. ‘You kept a place for me,’ Mina says. She raises her cup a little and salutes. The board is still on the trestle, with the card visible on top."
        "Both people used the board; the card remains on it."
        :after #("tom-write")
        :pattern "finish the trestle turn with ?thing")

      (Beat "choose-mina" "choose-mina-first" mina.id
        "You offer Mina the first turn, with Tom to follow. She would like the board on the lower crate so she can write without reaching up. Tom agrees to wait with his sheet against his coat. ‘I'll keep it close this time,’ he says. The board is still on the trestle; Mina has only chosen where she wants it."
        "Mina will use the board first."
        :after #("consider") :group "turn-order"
        :pattern "give the first turn to ?thing")

      (Beat "move-board" "move-board-crate" mina.id
        "You lift the work board from the trestle and set it across the crate. Mina presses one corner, then the other. It stays level, and she can reach the middle without stretching. ‘That's much better,’ she says. Tom steps aside with his sheet. The trestle is empty now, and the board rests on the lower support."
        "You moved the board from the trestle to the crate."
        :after #("choose-mina") :reveal #(#(board crate))
        :pattern "set the board lower for ?thing")

      (Beat "mina-write" "write-first" mina.id
        "Mina places her card and cup on the board. You hold the card steady while she writes the last line of her recipe. ‘Oats first, then the apple,’ she says softly, pleased to have room for her hand. Tom waits with his pattern. Mina leaves the cup near the edge while she turns the card to read what she has written."
        "Mina wrote on her card before Tom's turn."
        :after #("move-board") :reveal #(#(card board) #(cup board))
        :pattern "steady the recipe for ?thing")

      (Beat "spill-cup" "spill-cup" mina.id
        "Mina turns the card and catches the cup with her sleeve. The cup tips; a little water runs across the board and over the card. ‘Oh, I thought that was farther in,’ she says. The word ‘oats’ has become a dark smudge. Tom keeps his sheet against his coat rather than spreading it on the wet board."
        "Mina tipped her cup; the card and board got wet."
        :after #("mina-write") :reveal #(#(spill board))
        :pattern "watch the cup tip with ?thing")

      (Beat "repair-card" "repair-card" mina.id
        "Mina lifts the card carefully and finds that the rest of the writing can still be read. Tom remembers the word she said aloud. You remind her that it was ‘oats,’ and she writes it again on a dry corner. ‘A cost for that lower place,’ she says, with a sorry smile. She takes her cup in her other hand."
        "Mina wrote the smudged word again and holds her card."
        :after #("spill-cup") :reveal #(#(card mina.id) #(cup mina.id))
        :pattern "restore the lost word with ?thing")

      (Beat "wipe-board" "wipe-board" mina.id
        "Mina takes a cloth from her pocket and passes it to you. You wipe the water from the board, working from the middle toward the edge. She takes the cloth back and touches the surface. ‘Dry enough for paper now,’ she says. Tom brings his pattern nearer, though he keeps hold of it until the board is ready."
        "You wiped the spill from the board."
        :after #("repair-card") :reveal #(#(spill None))
        :pattern "wipe the work surface with ?thing")

      (Beat "mina-trace" "trace-second" tom.id
        "Tom lays his sheet on the dry board and follows the pencil curve. You hold the far edge while he adds a short mark. At the lower height he bends a little, but his hand stays steady. ‘There it is,’ he says. He leaves the sheet on the board and steps back so you can see the new mark."
        "Tom marked his sheet after Mina's turn."
        :after #("wipe-board") :reveal #(#(sheet board))
        :pattern "steady the later pattern for ?thing")

      (Beat "mina-end" "finish-crate" tom.id
        "Tom looks at his mark once more. Mina holds her card up to the light and finds the word she wrote again. ‘I'll remember where I put the cup next time,’ she says. Tom gives her a quick smile. His sheet remains visible on the board, which is still on the crate; the trestle beside it is empty."
        "Both people used the board; the sheet remains on it."
        :after #("mina-trace")
        :pattern "finish the crate turn with ?thing")

      (Beat "sheet-memory" "recall-flight" tom.id
        "Tom points toward the curb. ‘I saw the corner lift, and then the whole sheet went. For a moment I thought it would go all the way across.’ He smiles at your boot. ‘You were quicker than I was.’ He is talking about the first flight, not claiming that the sheet is still on the paving."
        "Tom recalled the first flight of the sheet."
        :after #("save-sheet")
        :pattern "ask ?thing about the flying corner")

      (Beat "recipe-memory" "recall-recipe" mina.id
        "Mina tells you the words she wanted on the card: oats first, then apple. ‘I can remember the food,’ she says, ‘but I like the order written down when I'm in a hurry.’ She says the words slowly enough for Tom to hear. He repeats them once, getting the order right and looking rather pleased with himself."
        "Mina said the two recipe words aloud."
        :after #("hear-mina")
        :pattern "ask ?thing about the recipe words")

      (Beat "mark-patch" "mark-patch" tom.id
        "Tom finds a small piece of chalk in his pocket and lends it to you. You draw an arrow on the clear patch, pointing away from the curb. ‘For a flying sheet?’ he asks. ‘Or for a flying visitor?’ He takes the chalk back, leaving the little arrow on the paving for anyone passing to see."
        "You drew an arrow on the patch."
        :after #("promise") :reveal #(#(arrow patch))
        :pattern "draw a street arrow with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id mina.id street.id}
    :props {patch street.id trestle street.id crate street.id
            board trestle sheet patch card mina.id cup mina.id
            spill None arrow None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the path.")
      trestle (Entity "feature" "the low trestle" #("trestle")
        "A low support with room for the work board.")
      crate (Entity "feature" "the wooden crate" #("crate")
        "A sturdy crate beside the grass, lower than the trestle.")
      board (Entity "feature" "the work board" #("board")
        "A flat board with room for a sheet or a card.")
      sheet (Entity "feature" "the pattern sheet" #("sheet" "pattern")
        "A paper pattern with a curved pencil line.")
      card (Entity "feature" "the recipe card" #("card" "recipe")
        "Mina's small card for her recipe.")
      cup (Entity "feature" "the water cup" #("cup")
        "Mina's small cup of water.")
      spill (Entity "feature" "the wet patch" #("water" "spill")
        "A little water on the work board.")
      arrow (Entity "feature" "the chalk arrow" #("arrow")
        "A small chalk arrow pointing away from the curb.")}
    :fixtures [patch trestle crate board sheet card cup spill arrow]
    :open-holders {patch "on" trestle "on" crate "on" board "on"}
    :aliases {tom.id #("tom") mina.id #("mina")}
    :answers {
      "where is the board" board-place
      "where is the pattern" sheet-place
      "where is the recipe card" card-place
      "what happened to the water" spill-state
      "what was promised" promise-state
      "where are the things" things-place}
    :village v))

(setv common
  #("warn tom about the flying sheet"
    "where are the things"
    "lift the sheet for tom"
    "where are the things"
    "hear mina explain the card"
    "hear tom explain the pattern"
    "promise mina time for both jobs"
    "consider the board places with tom"))

(setv tom-route
  #("offer the first turn to tom"
    "where are the things"
    "steady the pattern for tom"
    "where are the things"
    "clear the pattern with tom"
    "where are the things"
    "hold the card for mina"
    "where are the things"
    "finish the trestle turn with mina"))

(setv mina-route
  #("give the first turn to mina"
    "where are the things"
    "set the board lower for mina"
    "where are the things"
    "steady the recipe for mina"
    "where are the things"
    "watch the cup tip with mina"
    "where are the things"
    "restore the lost word with mina"
    "where are the things"
    "wipe the work surface with mina"
    "where are the things"
    "steady the later pattern for tom"
    "where are the things"
    "finish the crate turn with tom"))

(setv optional
  #("ask tom about the flying corner"
    "ask mina about the recipe words"
    "draw a street arrow with tom"))

(setv walkthroughs
  {"tom-end" (+ common tom-route)
   "mina-end" (+ common mina-route)})

(setv optional-walkthroughs
  {"tom-end" (+ common optional tom-route)
   "mina-end" (+ common optional mina-route)})
