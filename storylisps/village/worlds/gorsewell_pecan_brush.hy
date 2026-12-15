"A crooked line for Kit and Lou."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "gorsewell-pecan-brush")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      pecan (v.fact "gorsewell-pecan")
      home (v.fact "gorsewell-21-gorse-way")
      road (v.fact "gorse-way")
      sheet "pecan-turn-sheet"
      board "pecan-turn-board"
      mat "pecan-turn-mat"
      stand "pecan-turn-stand"
      pencil "pecan-turn-pencil")

(assert (= (brush.attribute "base") "wood"))
(assert (and (= (brush.one "owner") lou.id)
             (= (brush.one "used-with") pecan.id)))
(assert (brush.allowed? "shift" lou.id))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in "well-steps" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gorsewell-pecan-brush" "lou-hart" "kit-hart"
                     "gorsewell-pecan" "gorsewell-21-gorse-way"
                     "gorse-way" "well-steps"))

(defn sheet-place [w]
  (at-item w sheet))

(defn brush-place [w]
  (at-item w brush.id))

(defn kit-place [w]
  (at-item w kit.id))

(defn rubbing-state [w]
  (if (in "rub-line" w.story)
    "Kit's rubbing made a gray patch. The wrong turn is still there."
    "Kit has not rubbed the wrong turn yet."))

(defn line-state [w]
  (cond
    (in "map-arrow" w.story)
      "The gray patch marks the start, and a new arrow points toward Well Steps. The wrong turn is still visible."
    (in "game-rules" w.story)
      "The gray patch is the game's hidden place. The crooked turn still runs into it."
    (in "trace-brush" w.story)
      "An oval from the brush joins Kit's crooked line. The rubbed patch is still gray."
    (in "rub-line" w.story)
      "The wrong turn is still on the sheet, with a gray patch where Kit rubbed it."
    True
      "Kit's line turns back when he meant it to go on."))

(defn plan-state [w]
  (cond
    (in "map-end" w.story)
      "Kit has left the sheet on the stand at Well Steps as a small route."
    (in "game-end" w.story)
      "Kit has left the sheet on the mat as a game."
    (in "choose-map" w.story)
      "Kit chose a route to Well Steps. The choice itself did not move the sheet."
    (in "choose-game" w.story)
      "Kit chose a game on Gorse Way. The choice itself did not move the sheet."
    (in "offer-turn" w.story)
      "Kit wants a game, while Lou likes the idea of a route. They are waiting for your choice."
    True
      "Kit is still working out what to do with the wrong turn."))

(defn patch-use [w]
  (cond
    (in "map-arrow" w.story)
      "The patch is the starting place on the route; the new arrow shows which way to read it."
    (in "game-rules" w.story)
      "The patch is a hidden place in Kit's finger game."
    (in "offer-turn" w.story)
      "The patch could be a starting place on a route or a hidden place in a game. Neither use has been chosen yet."
    (in "rub-line" w.story)
      "The patch made the drawing less clear, but its dark shape is easy to find."
    True
      "There is no rubbed patch yet."))

(setv story-type
  (connected-story
    "Kit's Turn in the Gray Patch"
    road.id
    "Kit's pencil takes a turn he didn't mean to make. Instead of going on toward Well Steps, the line curls back into itself. ‘Oh,’ he says, holding the pencil still. Lou has brought Pecan's brush out with them and is watching from beside the folding board. Kit wanted to draw a route for you; now the end looks more like a trap than a way through."
    "Help Kit find a use for his wrong turn."
    {"map-end" #("route-on-stand" "The sheet stays on the stand at Well Steps, with the gray start and the new arrow visible.")
     "game-end" #("game-on-mat" "The sheet stays on the mat at Gorse Way, ready for another game.")}
    #(
      (Beat "rub-line" "rub-line" kit.id
        "‘I can get it off,’ Kit says. You hold the board while he rubs the wrong turn with his thumb. The pencil spreads into a gray patch, and the turn is still there. Kit stops rubbing. ‘That's worse. Now I can't see where it starts.’ Lou leans close, then smiles. ‘I can see the patch from here, though.’"
        "The attempt to remove the turn spread pencil into a gray patch."
        :pattern "try rubbing the line with ?thing")

      (Beat "show-brush" "show-brush" lou.id
        "Lou sets Pecan's brush on the folding board beside the sheet. Its gray trim is close to the color of Kit's patch, and its wooden base feels warm in the soft light. ‘I brought it out while Kit was drawing,’ they say. ‘It's Pecan's grooming brush. I thought the shape might give him another idea.’"
        "Lou set their brush beside the sheet."
        :after #("rub-line")
        :reveal #(#(brush.id board))
        :pattern "show the brush with ?thing")

      (Beat "trace-brush" "trace-brush" kit.id
        "Kit holds the brush still while you turn the board toward him. He draws around one end, leaving an oval joined to the crooked line. ‘A cat's hiding place,’ he says. Then he follows the line with his pencil and comes back to the gray patch. ‘Or maybe a place to start.’ He lifts the pencil without covering either mark."
        "Kit added an oval from the brush to the drawing."
        :after #("show-brush")
        :pattern "trace the oval with ?thing")

      (Beat "follow-turn" "follow-turn" kit.id
        "You follow the pencil line with one finger. At the wrong turn you come back toward the patch instead of reaching the edge of the sheet. Kit tries it too, more slowly. ‘I thought that bit went the other way,’ he says. Lou points to the oval. ‘It makes a fine place to stop, even if it isn't the way you planned.’"
        "Following the line exposed the turn back toward the patch."
        :after #("trace-brush")
        :pattern "follow the turn with ?thing")

      (Beat "offer-turn" "offer-turn" lou.id
        "You ask what the turn could be now. Lou would like a route: the dark patch could mark the start, and a new arrow could point toward Well Steps. Kit wants a finger game, with the patch as a hiding place. He tests the word ‘hidden’ in a low voice. Both look at you. The sheet is still on the board."
        "Lou proposed a route and Kit proposed a game."
        :after #("follow-turn")
        :pattern "offer the turn to ?thing")

      (Beat "choose-map" "choose-map" kit.id
        "‘Let's make the route,’ you say. Kit looks once at his oval, then nods. ‘Can the dark bit be where we start? That way I don't have to pretend I rubbed it away.’ Lou likes that. They point out the direction of Well Steps, but leave Kit to decide where the arrow should go. Nothing has moved yet."
        "Kit chose the route; the sheet remains on the board."
        :after #("offer-turn") :group "turn-choice"
        :pattern "choose the route with ?thing")

      (Beat "map-lift" "map-lift" kit.id
        "Kit holds the board steady while you lift the sheet. The paper gives a little crackle as you carry it clear of the brush. Kit sets his pencil in his pocket and heads ahead toward Well Steps. ‘I'll wait by the stand,’ he calls. Lou stays on Gorse Way, beside the brush and the folding board."
        "The visitor took the sheet; Kit went ahead to Well Steps."
        :after #("choose-map")
        :reveal #(#(sheet "pack") #(kit.id "well-steps"))
        :pattern "carry the route with ?thing")

      (Beat "map-arrive" "map-arrive" kit.id
        "Kit is waiting beside a small stand on Well Steps. He points back the way you came. ‘That was Gorse Way. I want someone here to know where the line began, not just see a lot of marks.’ He holds out a finger near the sheet, then waits for you to set it somewhere he can draw."
        "Kit identified the start of the walk from Well Steps."
        :after #("map-lift") :carry #(sheet)
        :pattern "find the start with ?thing")

      (Beat "map-place" "map-place" kit.id
        "You lay the sheet on the stand. Kit smooths its corners with both hands, leaving the gray patch and the oval open to view. The stand gives him a firm place to draw; he doesn't have to balance the paper against his knee. He takes out his pencil and looks from the page to the street."
        "The sheet moved from the visitor's hands to the stand."
        :after #("map-arrive") :carry #(sheet)
        :reveal #(#(sheet stand))
        :pattern "spread the route with ?thing")

      (Beat "map-test" "map-test" kit.id
        "Kit starts at the oval and follows the line toward the patch. ‘That sends me back,’ he says. You try from the patch instead. The crooked bit is still not a picture of every turn in the road, but you can follow it to the edge. Kit taps that edge. ‘I can write the name here. Then it tells us where to go.’"
        "Kit tested the direction in which the line can be read."
        :after #("map-place")
        :pattern "test the route with ?thing")

      (Beat "map-arrow" "map-arrow" kit.id
        "Kit writes ‘Gorse Way’ beside the gray patch. At the far edge he writes ‘Well Steps’ and adds an arrow. The old wrong turn still shows through the gray, but now the patch is easy to find as the start. ‘I liked it better before I rubbed it,’ he says, ‘but I couldn't miss that start if I tried.’"
        "Kit marked the gray start and added an arrow to Well Steps."
        :after #("map-test")
        :pattern "mark the route with ?thing")

      (Beat "map-end" "map-end" kit.id
        "Kit steps back from the stand and asks you to read the route from the patch. Your finger reaches the new arrow. He follows it with his eyes and gives a quick smile. ‘It isn't a drawing of every bit of the street,’ he says. ‘It's a way to remember our walk.’ The sheet stays where another visitor can see it."
        "Kit left the route visible on the stand."
        :after #("map-arrow")
        :pattern "finish the route with ?thing")

      (Beat "choose-game" "choose-game" kit.id
        "‘Let's make the game,’ you say. Kit's face lights up. ‘The gray can be a place where your finger hides. You can't see the old line so well there.’ Lou laughs. ‘I was trying to find a way out of the patch. You want a reason to go in.’ Kit nods. The sheet is still on the board."
        "Kit chose the game; the sheet remains on the board."
        :after #("offer-turn") :group "turn-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-lift" "game-lift" kit.id
        "Kit steadies the board while you lift the sheet away from the brush. He keeps the pencil in his hand, ready to point, but doesn't add any marks. The paper bends in the breeze until you hold both edges. ‘The mat is lower,’ he says. ‘We can both reach it without leaning over the brush.’"
        "The visitor lifted the sheet for the game."
        :after #("choose-game")
        :reveal #(#(sheet "pack"))
        :pattern "carry the game with ?thing")

      (Beat "game-lay" "game-lay" kit.id
        "You spread the sheet on the small mat beside the board. Kit presses the corners flat, then sits back on his heels. The oval and the dark patch are both visible from his side. Lou comes a little closer, leaving the brush on the board. ‘Now show me how a finger hides,’ they say."
        "The sheet moved from the visitor's hands to the mat."
        :after #("game-lift") :carry #(sheet)
        :reveal #(#(sheet mat))
        :pattern "spread the game with ?thing")

      (Beat "game-rules" "game-rules" kit.id
        "Kit points to the oval. ‘Start here. Follow the line to the gray. When your finger gets there, close your eyes and count to three. Then try to come out on the line again.’ He tries it once and comes out on the wrong side. ‘That's the good bit,’ he says. ‘You don't know where you'll be.’"
        "Kit made the gray patch the hidden place in his game."
        :after #("game-lay")
        :pattern "learn the game from ?thing")

      (Beat "game-play" "game-play" kit.id
        "You start at the oval and follow Kit's line. One, two, three: when you open your eyes, your finger is on the wrong side of the patch. Kit grins and tries next. He comes out on the line, but his finger goes back toward the oval. Lou watches both turns. ‘That mistake gives us more than one way to play,’ they say."
        "The visitor and Kit tried different ways out of the patch."
        :after #("game-rules")
        :pattern "play the turn with ?thing")

      (Beat "game-brush" "game-brush" lou.id
        "Lou picks up Pecan's brush from the board and holds it while Kit has another turn. ‘I can take this home when we're done,’ they say. Kit points at the oval he made by tracing. ‘The brush doesn't have to stay here for that part.’ Lou turns the brush over in their hand, then watches your finger approach the patch."
        "Lou picked up and holds Pecan's brush."
        :after #("game-play")
        :reveal #(#(brush.id lou.id))
        :pattern "clear the brush with ?thing")

      (Beat "game-end" "game-end" kit.id
        "Kit asks for one last turn without looking. His finger comes out above the line, and he gives a quiet laugh. ‘I thought I knew where I was that time.’ He leaves the sheet on the mat so you can try again. Lou holds the brush, and the oval it helped make remains beside the crooked path."
        "Kit left the game visible on the mat."
        :after #("game-brush")
        :pattern "finish the game with ?thing")

      (Beat "brush-story" "brush-story" lou.id
        "Lou recalls bringing the brush out before Kit began drawing. ‘Pecan's brush usually has a place on the hook at home. I brought it because Kit wanted a shape, not because Pecan needed to come outside.’ They describe its plain wooden back and rounded edge. ‘It's a good shape for a small hiding place on paper, isn't it?’"
        "Lou described why they brought Pecan's brush."
        :after #("trace-brush")
        :pattern "ask ?thing about the brush shape")

      (Beat "first-turn" "first-turn" kit.id
        "Kit shows you with his finger how he made the first turn. ‘I was looking at the end I wanted, not where the pencil was going.’ He pauses at the place where the line curls back. ‘I thought rubbing would make it disappear. It made a bigger mark instead.’ He sounds less cross about it now."
        "Kit recalled making and rubbing the wrong turn."
        :after #("follow-turn")
        :pattern "ask ?thing about the first turn")
      )
    :rooms [road.id "well-steps" home.id]
    :closed [home.id]
    :cast {lou.id road.id kit.id road.id}
    :props {brush.id lou.id sheet board board road.id mat road.id
            stand "well-steps" pencil kit.id}
    :local {sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
                    "A sheet of paper with room for pencil marks.")
            board (Entity "feature" "the folding board" #("board")
                    "A folding board with a flat top.")
            mat (Entity "feature" "the small mat" #("mat")
                    "A small mat with room for a sheet of paper.")
            stand (Entity "feature" "the route stand" #("stand")
                    "A small stand with a flat top.")
            pencil (Entity "feature" "the drawing pencil" #("pencil")
                    "Kit's pencil makes a gray line.")}
    :details {brush.id "Pecan's brush has a wooden base, gray trim, and a rounded oval shape."}
    :aliases {lou.id #("lou") kit.id #("kit") brush.id #("brush")}
    :fixtures [brush.id sheet board mat stand pencil]
    :open-holders {board "on" mat "on" stand "on"}
    :answers {"where is the sheet" sheet-place
              "where is pecans brush" brush-place
              "where is kit" kit-place
              "what did the rubbing do" rubbing-state
              "what is on the sheet" line-state
              "what is kit planning" plan-state
              "what can the patch be" patch-use}
    :village v))

(setv common
  #("try rubbing the line with kit"
    "what did the rubbing do"
    "where is pecans brush"
    "show the brush with lou"
    "where is pecans brush"
    "trace the oval with kit"
    "what is on the sheet"
    "follow the turn with kit"
    "offer the turn to lou"
    "what can the patch be"
    "what is kit planning"))

(setv map-tail
  #("choose the route with kit"
    "what is kit planning"
    "where is the sheet"
    "where is kit"
    "carry the route with kit"
    "where is the sheet"
    "where is kit"
    "go to well steps"
    "find the start with kit"
    "where is the sheet"
    "spread the route with kit"
    "where is the sheet"
    "test the route with kit"
    "what is on the sheet"
    "mark the route with kit"
    "what is on the sheet"
    "what can the patch be"
    "finish the route with kit"))

(setv game-tail
  #("choose the game with kit"
    "what is kit planning"
    "where is the sheet"
    "carry the game with kit"
    "where is the sheet"
    "spread the game with kit"
    "where is the sheet"
    "learn the game from kit"
    "what can the patch be"
    "play the turn with kit"
    "where is pecans brush"
    "clear the brush with lou"
    "where is pecans brush"
    "finish the game with kit"))

(setv walkthroughs
  {"map-end" (+ common map-tail)
   "game-end" (+ common game-tail)})

(setv optional-common
  (+ common #("ask lou about the brush shape"
              "ask kit about the first turn")))

(setv optional-walkthroughs
  {"map-end" (+ optional-common map-tail)
   "game-end" (+ optional-common game-tail)})
