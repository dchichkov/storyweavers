"An arrow turns the wrong way outside Stone Arch Florist."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "stone-arch-florist-petal-tray-sorting-scoop")
      shop (v.fact "stone-arch-florist")
      tray (v.fact "stone-arch-florist-petal-tray")
      street (v.fact "pear-tree-row")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed"))

(assert (= (scoop.attribute "base") "wood"))
(assert (and (= (scoop.one "owner") shop.id)
             (= (scoop.one "kept-at") tray.id)
             (scoop.allowed? "shift" em.id)
             (scoop.allowed? "lend" em.id)))
(assert (and (= (tray.one "building") shop.id)
             (= (shop.one "street") street.id)
             (= (get tray.fields "setting") "inside")))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (in nell.id (shop.targets "workers"))))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("stone-arch-florist-petal-tray-sorting-scoop"
                     "stone-arch-florist-petal-tray"
                     "stone-arch-florist" "pear-tree-row" "em-daw" "nell-reed")
      table "arrow-route-table"
      ground "arrow-route-paving"
      board "arrow-route-board"
      page "arrow-route-page"
      stone "arrow-route-stone"
      counter "arrow-route-counter")

(defn page-place [w] (at-item w page))
(defn scoop-place [w] (at-item w scoop.id))
(defn stone-place [w] (at-item w stone))
(defn counter-place [w] (at-item w counter))

(defn arrow-state [w]
  (cond
    (in "trace-curve" w.story)
      "The first arrow led the wrong way. You drew a new curve beside it with the scoop."
    (in "test-arrow" w.story)
      "Em tried the arrow with a finger. It led away from the shop, and the page fell."
    (in "spot-error" w.story)
      "Nell has found that the arrow points away from the shop."
    True "The arrow on the drawing points away from the shop."))

(defn drawing-state [w]
  (cond
    (in "draw-game" w.story)
      "The page has a ring and a bent route for the counter game."
    (in "draw-map" w.story)
      "The page has a map with the shop and the bend marked on it."
    (in "trace-curve" w.story)
      "The page has the first arrow and a new curve beside it."
    True "The page has a drawing with an arrow pointing away from the shop."))

(defn choice-state [w]
  (cond
    (in "choose-game" w.story) "Em and Nell chose to make a counter game."
    (in "choose-map" w.story) "Em and Nell chose to make a map."
    (in "compare" w.story) "A map and a counter game are both possible."
    True "No one has chosen what the drawing will become."))

(setv story-type
  (connected-story
    "Em's Arrow and the Red Scoop" street.id
    "A paper arrow points straight away from Stone Arch Florist. ‘That's meant to bring people here,’ Nell says. Em follows it with one eye and laughs. ‘Then they'll have a long walk.’ The drawing lies on a little table outside the shop. Em holds the small red sorting scoop they brought from the Petal Tray; Nell has a pencil ready."
    "Find out where the wrong arrow leads, then help make the drawing into a map or a game."
    {"map-end" #("arrow-map" "The map stays on the board, and Nell has the scoop.")
     "game-end" #("arrow-game" "The game stays on the table, and Em has the scoop.")}
    #(
      (Beat "spot-error" "spot-error" nell.id
        "Nell puts a finger at the little drawing of the shop. ‘I meant the arrow to point here, not out there.’ Her pencil has made a fine dark line, but the tip of the arrow is at the wrong end. Em leans over her shoulder. ‘Perhaps it knows somewhere we don't,’ they say. Nell gives you the pencil and asks you to follow the line before she changes it."
        "Nell found the arrow pointing away from the shop."
        :pattern "show the wrong arrow to ?thing")

      (Beat "test-arrow" "test-arrow" em.id
        "You follow the line with the pencil. Em tries it with a finger too, starting at the shop as Nell did. ‘Past the bend and away we go!’ Their sleeve catches the edge of the paper. It slides off the table and lands on the paving. Nell reaches for it, then stops; the pencil line is still clear from where you stand."
        "Em followed the arrow and accidentally sent the page onto the paving."
        :after #("spot-error")
        :reveal #(#(page ground))
        :pattern "follow the arrow with ?thing")

      (Beat "pin-corner" "pin-corner" nell.id
        "A little breeze lifts one corner. Nell points to a smooth stone on the table. You set it on the edge of the page before the paper can turn over. ‘Good,’ she says as she crouches beside you. ‘I can see the whole line now.’ Em keeps the scoop in their hand and looks down at the drawing, bright red against their sleeve."
        "You weighted the page on the paving."
        :after #("test-arrow")
        :reveal #(#(stone ground))
        :pattern "steady the page with ?thing")

      (Beat "read-bend" "read-bend" nell.id
        "Nell follows the pencil line with her eyes. ‘That bend is the part I like. It looks like the curve in the row, even if the arrow doesn't lead to my door.’ Em bends down beside her. ‘We could turn the arrow round,’ they say, ‘or let the bend go somewhere new.’ Nell asks you to bring the page back up first."
        "Nell noticed that the bent line could still be useful."
        :after #("pin-corner")
        :pattern "read the bend with ?thing")

      (Beat "raise-page" "raise-page" nell.id
        "You lift the stone, pick up the page and set both back on the table. Nell smooths the paper with the side of her hand. A faint crease runs across one corner, but the line has not rubbed away. ‘It doesn't have to be the drawing I first meant,’ she says. Em holds the scoop above the table, its round edge catching the soft light."
        "You returned the page and stone to the table."
        :after #("read-bend")
        :reveal #(#(page table) #(stone table))
        :pattern "lift the page with ?thing")

      (Beat "lend-scoop" "lend-scoop" em.id
        "‘May I use the scoop for the curve?’ you ask. Em turns it over in their hand. ‘Yes, I'll lend it to you. The shop keeps it for sorting, so please give it back when we've finished.’ They place the light wooden scoop in your hand. Nell holds the page still while you bring its round edge close to the line."
        "Em lent you the shop's sorting scoop."
        :after #("raise-page")
        :reveal #(#(scoop.id "pack"))
        :pattern "ask ?thing to lend the scoop")

      (Beat "trace-curve" "trace-curve" nell.id
        "You hold the scoop against the paper while Nell draws along its oval edge. The new curve turns toward the little shop instead of away from it. It doesn't quite meet the old line, and that makes Em smile. ‘A gap! We could make that a place to stop.’ Nell studies the two marks, then puts her pencil across the table."
        "You and Nell added a new curve beside the first arrow."
        :after #("lend-scoop") :carry #(scoop.id)
        :pattern "trace the scoop edge with ?thing")

      (Beat "compare" "compare" em.id
        "Em points to the gap. ‘Put a counter there, and the bend could be a game. You'd have to find the way round it.’ Nell has another idea: ‘Or I could mark the shop and the bend as a map, and hang it where people can see it.’ They both look at you. The pencil rests beside the page; neither plan has changed it yet."
        "Em suggested a game and Nell suggested a map."
        :after #("trace-curve")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-map" "choose-map" nell.id
        "‘Let's make the map,’ you say. Nell smiles at the little shop she has drawn. ‘Then I can show the bend without sending anyone the wrong way.’ Em looks at the gap and says it can mark a place to pause. Nell picks up her pencil, but waits for you to show her where the shop should go. The page stays on the table."
        "You chose the map; the page stayed on the table."
        :after #("compare") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "draw-map" "draw-map" nell.id
        "You point to the end nearest the shop window. Nell adds a small square there and writes SHOP beside it. At the other end she makes a second mark for the bend. Em follows the new curve with a finger, stopping at the gap. ‘That works from either end,’ they say. Nell leaves the first arrow visible, with a cross through its head."
        "Nell marked the shop and the bend on the map."
        :after #("choose-map")
        :pattern "mark the shop with ?thing")

      (Beat "mount-map" "mount-map" nell.id
        "Nell opens the folding board beside the table. You carry the map to it and lay the page on the board; she moves the stone onto its corner. The map is visible from the paving, with the shop mark nearest the actual shop. Em steps back to see it. ‘Now the line brings my eye in, not out,’ they say."
        "You moved the map to the board, and Nell weighted it there."
        :after #("draw-map")
        :reveal #(#(page board) #(stone board))
        :pattern "set the map up with ?thing")

      (Beat "test-map" "test-map" em.id
        "Em stands beside the board and starts at the bend mark. You follow the curve with them, over the gap and in to the square. Em stops there and looks up at the shop window. ‘I can find it from this side,’ they say. Nell asks them to try the other end as well; they trace back without turning the paper."
        "Em tried the map from both marked ends."
        :after #("mount-map")
        :pattern "try the map with ?thing")

      (Beat "map-end" "map-end" nell.id
        "You offer the scoop to Nell. Em nods, and Nell takes it by its firm handle. ‘I'll take it back to the Petal Tray,’ she says. For now she holds it while looking at the map on the board. The crossed arrow is still visible. Em points to it and laughs again. ‘That was a very good way to find a bend.’"
        "You handed the scoop to Nell; the map remains on the board."
        :after #("test-map") :carry #(scoop.id)
        :reveal #(#(scoop.id nell.id))
        :pattern "return the scoop through ?thing")

      (Beat "choose-game" "choose-game" em.id
        "‘Let's make the game,’ you say. Em taps the table beside the page. ‘The gap can be the place where a counter has to stop.’ Nell likes the bend too much to rub it out. She takes up the pencil and asks where the counter should start. Nothing has moved on the drawing yet; you have only chosen what to make."
        "You chose the game; the page stayed on the table."
        :after #("compare") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "draw-game" "draw-game" em.id
        "You point to the open end of the curve. Nell draws a ring there, then another at the far end. Em puts a finger in the first ring and follows the bend. ‘Start here, stop at the gap, then try to reach the other ring.’ Nell adds a small line beside the gap so a player can see where to pause."
        "Nell added two rings and a pause line for the game."
        :after #("choose-game")
        :pattern "draw the game with ?thing")

      (Beat "set-game" "set-game" em.id
        "Em opens their hand and shows you a small wooden counter. ‘I was going to keep this for another game. It fits here.’ They set it in the first ring on the page. Nell moves the stone a little way from the drawing so it won't cover the route. The page stays flat on the table, with the counter ready at its start."
        "Em placed their counter on the game page."
        :after #("draw-game")
        :reveal #(#(counter page))
        :pattern "set the counter with ?thing")

      (Beat "play-game" "play-game" nell.id
        "You slide the counter along the curve, stop it at the gap, then guide it to the far ring. Nell tries to follow your route with her pencil without touching the counter. At the end you lift the counter off the page and set it on the table beside it. ‘Again later,’ Em says. ‘I want a turn from the other end.’"
        "You played the route and left the counter beside the page."
        :after #("set-game")
        :reveal #(#(counter table))
        :pattern "play the bend with ?thing")

      (Beat "game-end" "game-end" em.id
        "You hold out the scoop to Em, and they take it from your hand. ‘I'll return it to the Petal Tray,’ they say. Nell turns the page so Em can start the next game from the other ring. The counter waits beside it on the table. Em holds the red scoop up for a moment. ‘A good curve, and it didn't cost us an arrow.’"
        "You returned the scoop to Em; the game remains on the table."
        :after #("play-game") :carry #(scoop.id)
        :reveal #(#(scoop.id em.id))
        :pattern "hand the scoop back to ?thing")

      (Beat "scoop-detail" "scoop-detail" em.id
        "Em describes the scoop as they remember it at the Petal Tray: small, light and red, with a round edge. ‘It belongs to the shop. I can lend it, but I want it to go back when we're done.’ Nell says the edge is just the shape she was trying to draw. Em's forehead rises on one side. ‘Even my sorting tool has ideas today.’"
        "Em explained the scoop's shape and its place at the shop."
        :after #("spot-error")
        :pattern "ask ?thing about the red scoop")

      (Beat "drawing-detail" "drawing-detail" nell.id
        "Nell says she first drew the little shop and then added the line in one quick movement. ‘I was looking at the bend, not the end of my pencil. That's how I put the tip of the arrow on the wrong side.’ She smiles at the memory. ‘I thought I'd have to start all over, but the bend itself was worth keeping.’"
        "Nell explained how she drew the arrow the wrong way."
        :after #("spot-error")
        :pattern "ask ?thing how she drew it")

      (Beat "fall-detail" "fall-detail" em.id
        "‘My sleeve caught the paper when I followed that arrow,’ Em says. ‘For a moment I thought I'd lost the whole drawing.’ They describe the corner lifting on the paving before you set the stone down. Nell remembers seeing the pencil line there too. ‘It was still clear,’ she says. ‘That was when I saw how much I liked the bend.’"
        "Em remembered the page falling and its corner lifting."
        :after #("pin-corner")
        :pattern "ask ?thing about the falling page")
      )
    :rooms [street.id]
    :cast {em.id street.id nell.id street.id}
    :props {scoop.id em.id table street.id ground street.id board street.id
            page table stone table counter em.id}
    :local {
      table (Entity "feature" "the little table" #("table")
              "A little table stands outside the shop window.")
      ground (Entity "feature" "the clear paving" #("paving")
               "A clear patch of paving beside the table.")
      board (Entity "feature" "the folding board" #("board")
              "A folding board stands beside the table.")
      page (Entity "feature" "the drawing" #("page" "paper")
             "A sheet of paper with a pencil drawing on it.")
      stone (Entity "feature" "the smooth stone" #("stone")
              "A small smooth stone, heavy enough to hold a page.")
      counter (Entity "feature" "the wooden counter" #("counter")
                "A small wooden counter for a game.")}
    :fixtures [table ground board page stone counter]
    :open-holders {table "on" ground "on" board "on" page "on"}
    :aliases {em.id #("em") nell.id #("nell") scoop.id #("scoop" "sorting scoop")}
    :answers {"where is the drawing" page-place
              "where is the scoop" scoop-place
              "where is the stone" stone-place
              "where is the counter" counter-place
              "what happened to the arrow" arrow-state
              "what is on the drawing" drawing-state
              "what did they choose" choice-state}
    :village v))

(setv common
  #("show the wrong arrow to nell"
    "follow the arrow with em"
    "steady the page with nell"
    "read the bend with nell"
    "lift the page with nell"
    "ask em to lend the scoop"
    "trace the scoop edge with nell"
    "weigh the two ideas with em"))

(setv walkthroughs
  {"map-end"
   (+ common #("choose the map with nell"
               "mark the shop with nell"
               "set the map up with nell"
               "try the map with em"
               "return the scoop through nell"))
   "game-end"
   (+ common #("choose the game with em"
               "draw the game with em"
               "set the counter with em"
               "play the bend with nell"
               "hand the scoop back to em"))})

(setv optional-walkthroughs
  {"map-end"
   (+ #("show the wrong arrow to nell"
        "ask em about the red scoop"
        "ask nell how she drew it"
        "follow the arrow with em"
        "steady the page with nell"
        "ask em about the falling page"
        "read the bend with nell"
        "lift the page with nell"
        "ask em to lend the scoop"
        "trace the scoop edge with nell"
        "weigh the two ideas with em")
      #("choose the map with nell"
        "mark the shop with nell"
        "set the map up with nell"
        "try the map with em"
        "return the scoop through nell"))
   "game-end"
   (+ #("show the wrong arrow to nell"
        "ask em about the red scoop"
        "ask nell how she drew it"
        "follow the arrow with em"
        "steady the page with nell"
        "ask em about the falling page"
        "read the bend with nell"
        "lift the page with nell"
        "ask em to lend the scoop"
        "trace the scoop edge with nell"
        "weigh the two ideas with em")
      #("choose the game with em"
        "draw the game with em"
        "set the counter with em"
        "play the bend with nell"
        "hand the scoop back to em"))})
