"A drawing of Lune finds two ways through Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "hazelcross-lune-brush")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      femi (v.fact "femi-blake")
      home (v.fact "hazelcross-27-cross-piece")
      cafe (v.fact "cross-piece-cafe")
      cross (v.fact "cross-piece")
      crescent "hazel-crescent"
      drawing "lune-route-drawing"
      board "lune-route-board"
      slab "lune-route-slab"
      stand "lune-route-stand"
      mat "lune-route-mat"
      counter "lune-route-counter"
      chalk "lune-route-chalk")

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.one "owner") deniz.id)))
(assert (brush.allowed? "shift" deniz.id))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")
             (= (get femi.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (in crescent (cross.targets "joins"))
             (= (cafe.one "street") cross.id)))

(setv entry-room cross.id
      anchor-facts #("hazelcross-lune-brush" "deniz-lowe" "oded-lowe"
                     "femi-blake" "hazelcross-27-cross-piece"
                     "cross-piece" "cross-piece-cafe"))

(defn drawing-place [w] (at-item w drawing))
(defn counter-place [w] (at-item w counter))
(defn brush-place [w] (at-item w brush.id))

(defn deniz-plan [w]
  (cond
    (in "show-tail" w.story)
      "Deniz wants to keep Oded's oval. They now know why its line has a gap."
    (in "report-cafe" w.story)
      "Deniz knows the arrow led away from the cafe, but still thinks the oval is a bad mark on a map."
    (in "wrong-turn" w.story)
      "Deniz thinks the oval marks the cafe and wants to rub it out if the route is wrong."
    True
      "Deniz thinks Oded has drawn a map and wants to make its route clear."))

(defn arrow-story [w]
  (cond
    (in "ask-tail" w.story)
      "Oded says the line leads to Lune in his game. The gap in the oval is for a tail."
    (in "compare-brush" w.story)
      "The oval fits the brush. Oded has not yet explained the gap or the line."
    (in "ask-drawing" w.story)
      "Oded drew the line, but has not yet explained where he meant it to lead."
    True
      "Oded has not yet told you about the line."))

(defn choice-story [w]
  (cond
    (in "map-end" w.story)
      "The drawing is a map on the stand, with a note for the cafe."
    (in "mount-map" w.story)
      "The marked map is on the stand."
    (in "mark-map" w.story)
      "The cafe has been marked on the drawing; the drawing has not yet been moved to the stand."
    (in "choose-map" w.story)
      "Oded chose a map. The drawing has not been marked for the cafe yet."
    (in "game-end" w.story)
      "The drawing is a game on the mat, with the counter on the drawing."
    (in "game-counter" w.story)
      "The drawing and counter are together on the mat."
    (in "spread-game" w.story)
      "The drawing is on the mat, but the counter is not on it yet."
    (in "choose-game" w.story)
      "Oded chose a game. The drawing is still on the board."
    (in "offer-ways" w.story)
      "Oded can make the drawing into a map or a game; he has not chosen yet."
    True
      "Oded has not yet chosen what to do with the drawing."))

(defn wrong-place [w]
  (cond
    (in "ask-femi" w.story)
      "Femi said the cafe is on Cross Piece, not Hazel Crescent."
    (in "wrong-turn" w.story)
      "Deniz followed the arrow toward Hazel Crescent. Nobody has checked the cafe with Femi yet."
    True
      "Deniz has not yet followed the arrow."))

(setv story-type
  (connected-story
    "Lune's Tail at the Turn"
    cross.id
    "A cream counter slides across a drawing and stops at the end of an arrow. 'That's the cafe,' Deniz says. Oded looks closely at the oval at the other end of the line. 'It isn't,' he says, so quietly that Deniz doesn't hear. On Cross Piece, a little chalk dust lifts in the breeze. Deniz has brought Lune's small brush from home and has it in their hand."
    "Find out what Oded drew, then help him make a map or a game."
    {"map-end" #("lune-map" "The drawing stays on the stand as a map.")
     "game-end" #("lune-game" "The drawing stays on the mat as a game.")}
    #(
      (Beat "ask-drawing" "hear-drawing" oded.id
        "Oded puts a finger beside the arrow, not quite touching the chalk. 'I made that line go all the way round,' he says. Deniz wants to use the picture to show the way to the cafe. Oded opens his mouth, then closes it. He turns the board a little so you can see the small gap in the oval."
        "Oded showed you the line and the gap in his drawing."
        :pattern "ask ?thing about the drawing")

      (Beat "wrong-turn" "follow-arrow" deniz.id
        "Deniz follows the arrow with a finger and points toward Hazel Crescent. 'There, that must be the cafe end.' They set the cream counter on a small slab at the edge of Cross Piece to mark the turn. Oded frowns. The arrow on the paper points that way, but the counter cannot tell anyone whether the cafe is there."
        "Deniz followed the arrow and set the counter at the turn."
        :after #("ask-drawing") :reveal #(#(counter slab))
        :pattern "follow the arrow with ?thing")

      (Beat "ask-femi" "check-cafe" femi.id
        "Femi looks back toward the junction when you ask about the cafe. 'Cross Piece,' he says. 'Not this street. You came onto Hazel Crescent at that turn.' He holds up a hand, with two fingers apart for the two roads. 'A line can be neat and still take you the wrong way. Which end did the child mean?'"
        "Femi identified the cafe's street and asked about the line."
        :after #("wrong-turn") :pattern "ask ?thing about the cafe")

      (Beat "report-cafe" "report-turn" deniz.id
        "You tell Deniz what Femi said. They look from the turn to the drawing and let out a short breath. 'I sent us away from it. I thought this oval was the cafe.' Their thumb hovers over the chalk. Oded catches their sleeve. 'Please don't rub it out yet,' he says. Deniz lifts their hand and waits."
        "Deniz learned that their reading led away from the cafe."
        :after #("ask-femi") :pattern "tell ?thing about the turn")

      (Beat "compare-brush" "compare-oval" deniz.id
        "You ask Deniz to compare the oval with the brush they brought out for Lune. They lay the small wooden brush on the board beside the drawing. Its rounded shape fits the chalk oval closely. 'I thought it was a building,' Deniz says. Oded smiles, though he keeps one hand over the little gap in the line."
        "Deniz placed Lune's brush on the board for comparison."
        :after #("report-cafe") :reveal #(#(brush.id board))
        :pattern "compare the oval with ?thing")

      (Beat "ask-tail" "uncover-tail" oded.id
        "Oded lifts his hand. A short chalk line comes out of the gap and curls back. 'That's Lune's tail. I drew round the brush, then I made the line go to it.' He taps the arrow. 'You follow it to find Lune. It's not the way to the cafe.' The small curl was hidden under his hand before."
        "Oded explained the tail and the game's line."
        :after #("compare-brush") :pattern "ask ?thing about the gap")

      (Beat "show-tail" "show-tail" deniz.id
        "You point out the tail to Deniz. They bend close, then give Oded a quick smile. 'I was ready to rub out your cat. I'm glad you stopped me.' They trace the air above the curl without touching it. 'I wanted a clear map, but this isn't a bad map. You made something else.' Oded's hand leaves their sleeve."
        "Deniz changed their mind after seeing the tail."
        :after #("ask-tail") :pattern "show the tail to ?thing")

      (Beat "offer-ways" "weigh-ways" oded.id
        "Oded studies the drawing. 'Could it be both?' Deniz suggests adding a cafe mark and setting it up as a map, or keeping the line as a game on the mat. 'The tail can stay either way,' they say. Oded likes the game, but he also likes the idea of helping someone find the cafe. He asks you to help him choose."
        "Oded considered a map and a game without moving the drawing."
        :after #("show-tail") :pattern "weigh the two ways with ?thing")

      (Beat "choose-map" "choose-map" oded.id
        "Oded points to the stand. 'Let's make the cafe easy to find. Lune can still be on the paper.' Deniz nods and offers you the chalk. The drawing stays on the board for now, and the counter remains at the turn. Oded wants the new mark to be clear enough that nobody will mistake the cat for a building."
        "Oded chose a map; the drawing has not moved."
        :after #("offer-ways") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "mark-map" "mark-map" deniz.id
        "You use the chalk to add a small square and write CAFE beside it. Deniz points out the part of the drawing for Cross Piece while you work. Oded keeps the brush clear of your hand and makes sure the cat's tail still shows. The arrow is crossed out, not rubbed away, so its old turn can still be seen."
        "You marked the cafe on the drawing and crossed out the old arrow."
        :after #("choose-map") :pattern "mark the cafe with ?thing")

      (Beat "mount-map" "mount-map" oded.id
        "You lift the marked drawing from the board and set it on the stand. Oded brings the counter back from the slab and sets it on a corner of the paper to hold it in the breeze. The square and its label face the street; the little tail shows below them. The brush remains on the board beside the chalk."
        "You moved the map to the stand; Oded brought the counter to it."
        :after #("mark-map")
        :reveal #(#(drawing stand) #(counter drawing))
        :pattern "set the map up with ?thing")

      (Beat "map-end" "finish-map" deniz.id
        "Deniz reads the label from the street side. 'Cafe, Cross Piece. And a cat who doesn't look much like a cafe now.' Oded grins and points out the crossed arrow. He wants to remember why it is there. The counter holds the corner of his drawing on the stand, while Lune's brush rests back on the board."
        "The marked drawing remains on the stand as a map."
        :after #("mount-map") :pattern "finish the map with ?thing")

      (Beat "choose-game" "choose-game" oded.id
        "Oded points to the mat. 'The long way to Lune. I want someone to try it.' Deniz agrees to leave the arrow as it is. The drawing is still on the board, and the counter is still at the turn. Oded bends his finger along the air above the line, showing where he wants the game to begin."
        "Oded chose a game; the drawing has not moved."
        :after #("offer-ways") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "spread-game" "spread-game" oded.id
        "You lift the drawing from the board and spread it on the mat. Oded holds one edge until it lies flat. The long line now runs toward him, ending at the oval and its curled tail. 'Start at the other end,' he says. The counter is still on the slab at the turn, and the brush is still on the board."
        "You moved the drawing from the board to the mat."
        :after #("choose-game") :reveal #(#(drawing mat))
        :pattern "spread the game with ?thing")

      (Beat "game-counter" "bring-counter" oded.id
        "You bring the counter back from the slab and set it at the start of the line on Oded's drawing. He crouches beside the mat, his glasses low on his nose. 'It has to go the long way,' he says. 'No jumping over the line.' The counter covers the head of the old arrow, leaving the oval and tail in view."
        "You moved the counter from the slab onto the game."
        :after #("spread-game") :reveal #(#(counter drawing))
        :pattern "bring the counter with ?thing")

      (Beat "test-game" "test-game" deniz.id
        "Deniz crouches on the other side of the mat. You point along the line, following its bends with your eye rather than taking a short cut across the paper. At the end, Oded points to the tail. 'Found it!' Deniz says. Oded laughs. The counter stays at the start, ready for someone to follow the route again."
        "You tested the route by sight and found Lune's tail."
        :after #("game-counter") :pattern "test the line with ?thing")

      (Beat "game-end" "finish-game" oded.id
        "Oded leaves the counter at the start of the line. He invites Deniz to try the long way next and turns the mat so they can see it. Deniz settles beside him. 'I nearly sent everyone the other way,' they say. 'Now I know what I'm looking for.' The drawing and counter stay together on the mat."
        "The game remains on the mat with its counter at the start."
        :after #("test-game") :pattern "finish the game with ?thing")

      (Beat "femi-marks" "hear-marks" femi.id
        "Femi draws a short line in the air with one finger, then bends it at a right angle. 'When I make a mark on wood, I want to know which side of the line matters,' he says. 'On paper, I'd still ask the person who made it.' He glances toward Cross Piece. 'The child may have a good reason for that oval.'"
        "Femi suggested asking the person who made the mark."
        :after #("ask-femi") :pattern "ask ?thing about marks")

      (Beat "femi-work" "hear-work" femi.id
        "Femi rubs a little dust from his cuff. 'I'm a carpenter,' he says. 'A square can help me draw a straight corner, but it can't choose the corner for me.' He smiles at your account of the arrow. 'I have followed a mark before asking what it meant, too. It makes for a longer walk.'"
        "Femi described how he thinks about a drawn mark."
        :after #("ask-femi") :pattern "ask ?thing about his work")

      (Beat "brush-detail" "hear-brush" deniz.id
        "Deniz runs a finger along the air beside the brush without moving it. 'That one is Lune's. I brought it from home; I use it to groom Lune,' they say. 'The wood feels good in my hand, and the end is round.' Oded says the shape was just right for his cat. Deniz asks him to show you the tail."
        "Deniz described Lune's brush and its use."
        :after #("ask-tail") :pattern "ask ?thing about the brush")

      (Beat "oded-line" "hear-line" oded.id
        "Oded holds up a finger and traces a bend in the air. 'I wanted the line to take a long time,' he says. 'If you go straight across, you find Lune too soon.' He gives a quick smile. 'I didn't say it was the cafe. I just didn't say what it was before Deniz pointed.'"
        "Oded explained why he drew a long line."
        :after #("ask-tail") :pattern "ask ?thing about the long line")
     )
    :rooms [cross.id crescent home.id]
    :closed [home.id]
    :cast {deniz.id cross.id oded.id cross.id femi.id crescent}
    :props {brush.id deniz.id
            drawing board
            board cross.id
            slab cross.id
            stand cross.id
            mat cross.id
            counter deniz.id
            chalk board}
    :local {drawing (Entity "feature" "the drawing" #("drawing" "paper")
                      "A chalk drawing on a sheet of paper.")
            board (Entity "feature" "the drawing board" #("board")
                    "A small board with a flat top.")
            slab (Entity "feature" "the turn slab" #("slab")
                   "A flat slab at the edge of Cross Piece.")
            stand (Entity "feature" "the map stand" #("stand")
                    "A low stand with a flat top facing the street.")
            mat (Entity "feature" "the game mat" #("mat")
                  "A small mat spread beside the path.")
            counter (Entity "feature" "the cream counter" #("counter")
                      "A small cream counter.")
            chalk (Entity "feature" "the chalk" #("chalk")
                    "A short piece of white chalk.")}
    :fixtures [brush.id drawing board slab stand mat counter chalk]
    :open-holders {board "on" slab "on" stand "on" mat "on" drawing "on"}
    :aliases {deniz.id #("deniz") oded.id #("oded") femi.id #("femi")
              brush.id #("brush")}
    :answers {"where is the drawing" drawing-place
              "where is the counter" counter-place
              "where is lunes brush" brush-place
              "what does deniz want" deniz-plan
              "what does the line mean" arrow-story
              "what did oded choose" choice-story
              "where is the cafe" wrong-place}
    :village v))

(setv opening-commands
  #("ask oded about the drawing"
    "where is the counter"
    "follow the arrow with deniz"
    "where is the counter"
    "go to hazel crescent"
    "ask femi about the cafe"))

(setv return-commands
  #("go to cross piece"
    "tell deniz about the turn"
    "where is lunes brush"
    "compare the oval with deniz"
    "where is lunes brush"
    "ask oded about the gap"
    "show the tail to deniz"
    "weigh the two ways with oded"))

(setv common (+ opening-commands return-commands))

(setv map-commands
  #("choose the map with oded"
    "mark the cafe with deniz"
    "where is the drawing"
    "where is the counter"
    "set the map up with oded"
    "where is the drawing"
    "where is the counter"
    "finish the map with deniz"))

(setv game-commands
  #("choose the game with oded"
    "where is the drawing"
    "spread the game with oded"
    "where is the drawing"
    "where is the counter"
    "bring the counter with oded"
    "where is the counter"
    "test the line with deniz"
    "finish the game with oded"))

(setv walkthroughs
  {"map-end" (+ common map-commands)
   "game-end" (+ common game-commands)})

(setv optional-common
  (+ opening-commands
     #("ask femi about marks" "ask femi about his work")
     return-commands
     #("ask deniz about the brush" "ask oded about the long line")))

(setv optional-walkthroughs
  {"game-end" (+ optional-common game-commands)})
