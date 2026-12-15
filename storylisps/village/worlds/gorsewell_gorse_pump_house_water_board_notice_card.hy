"An oval sends a pencil down the wrong road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      card (v.fact "gorse-pump-house-water-board-notice-card")
      house (v.fact "gorse-pump-house")
      board (v.fact "gorse-pump-house-water-board")
      road (v.fact "gorse-way")
      lou (v.fact "lou-hart")
      dev (v.fact "dev-patel")
      tray "oval-route-tray"
      sheet "oval-route-sheet"
      table "oval-route-map-table"
      mat "oval-route-game-mat"
      line "oval-route-pencil-line"
      pebble "oval-route-pebble"
      start-mark "oval-route-start-mark"
      end-mark "oval-route-end-mark")

(assert (and (= (card.one "owner") house.id)
             (= (card.one "kept-at") board.id)))
(assert (card.allowed? "shift" lou.id))
(assert (= (get board.fields "access") "staff"))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get dev.fields "pronouns") "he")))
(assert (in "well-steps" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("gorse-pump-house-water-board-notice-card"
                     "gorse-pump-house"
                     "gorse-pump-house-water-board"
                     "gorse-way"
                     "lou-hart"
                     "dev-patel"))

(defn card-place [w]
  (at-item w card.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn pebble-place [w]
  (at-item w pebble))

(defn drawing-state [w]
  (cond
    (in "trace-map" w.story)
      "A new pencil line shows the turn from Gorse Way to Well Steps. The oval is still on the sheet."
    (in "start-game" w.story)
      "The old drawing is now a game. The oval is a place to circle, not a pump house."
    (in "compare-oval" w.story)
      "Dev found that his oval came from the card, not from the shape of the pump house."
    True
      "Dev's drawing sends a line into an oval. He thinks the oval stands for the pump house."))

(defn plan-state [w]
  (cond
    (in "choose-map" w.story)
      "Lou chose a map. The choice alone did not move the sheet."
    (in "choose-game" w.story)
      "Dev chose a game. The choice alone did not move the sheet."
    (in "weigh-choices" w.story)
      "Lou and Dev offered a map or a game; neither has been chosen."
    True
      "Lou and Dev have not yet settled on a use for the drawing."))

(defn card-story [w]
  (cond
    (or (in "map-end" w.story) (in "game-end" w.story))
      "Lou has returned the card to the Water Board. The drawing is separate from it."
    (in "fetch-card" w.story)
      "Lou brought the card out for the comparison. It is separate from Dev's drawing."
    True
      "The card is kept at the Water Board. Lou has not brought it out yet."))

(setv story-type
  (connected-story
    "The Road Around an Oval"
    road.id
    "A pencil line runs straight into an oval on Dev's drawing. ‘That can't be the way to Well Steps,’ Lou says. Dev looks from the paper to the pump house and his smile disappears. On Gorse Way, beside a tray and a small table, they have room to find out where the line went wrong."
    "Find the mistake and help Lou and Dev turn the drawing into a map or a game."
    {"map-end" #("oval-map" "The sheet stays on the map table, with a new line to Well Steps.")
     "game-end" #("oval-game" "The sheet stays on the mat, with the pebble at the end of the game.")}

    #((Beat "ask-lou" "ask-lou" lou.id
       "Lou taps the edge of the tray. ‘Dev wanted a little drawing of the turn to Well Steps. I wanted to see whether someone could follow it without asking us which way to go.’ They point at the oval. ‘I know a card with that shape. I can bring it out from the Water Board for a look.’"
       "Lou offered to bring the card for comparison."
       :pattern "ask ?thing about the card")

      (Beat "ask-dev" "ask-dev" dev.id
       "Dev leans over his sheet, his pencil still in his hand. ‘I drew that oval first,’ he says. ‘I thought I was drawing the pump house. Then I sent the road to it.’ He had seen the card earlier and drew from memory. He wants a useful drawing, but he can't explain the line at its end."
       "Dev explained how he made the drawing."
       :after #("ask-lou")
       :pattern "ask ?thing about the drawing")

      (Beat "fetch-card" "fetch-card" lou.id
       "Lou goes into the pump house and brings the notice card from its high shelf at the Water Board. They set it on the tray beside Dev's sheet. Its gray face is plain, and its edge is round. ‘There,’ Lou says. ‘Don't draw on this one. It goes back when we've finished looking.’"
       "Lou brought the actual notice card outside and set it on the tray."
       :after #("ask-dev")
       :reveal #(#(card.id tray))
       :pattern "ask ?thing to fetch the card")

      (Beat "compare-oval" "compare-oval" dev.id
       "You hold a finger beside each oval while Dev compares them. He looks at the card, then up at the brick pump house. ‘Oh. I drew the card, not the house.’ His pencil had followed the remembered edge, and the road ended at it. Lou laughs softly. Dev turns the pencil around and rests the blunt end on the tray."
       "Dev discovered the source of his mistaken oval."
       :after #("fetch-card")
       :pattern "compare the oval with ?thing")

      (Beat "weigh-choices" "weigh-choices" lou.id
       "Lou looks toward Well Steps. ‘We could add the real turn and leave a map on the table.’ Dev points to the oval. ‘Or keep my wrong road and make a game of going around it.’ He likes that the mistake could stay. Lou wants a map people can follow. Both wait for you to choose."
       "Lou offered a map and Dev offered a game."
       :after #("compare-oval")
       :pattern "weigh the choices with ?thing")

      (Beat "choose-map" "choose-map" lou.id
       "‘A map,’ you say. Lou smiles and points to the small table, where the sheet will lie flat. Dev looks once more at his oval. ‘Leave that part there,’ he says. ‘I want to see where I went wrong.’ The sheet remains on the tray while you make room for it."
       "Lou chose the map; the sheet has not moved."
       :after #("weigh-choices")
       :group "drawing-choice"
       :pattern "choose the map with ?thing")

      (Beat "spread-map" "spread-map" table
       "You lift Dev's sheet from the tray and spread it on the map table. Lou holds one corner until the paper lies flat, then lets go. The notice card stays on the tray. Dev brings his pencil over and studies the space beside the oval. There's enough room for a second line."
       "The visitor moved the sheet from the tray to the map table."
       :after #("choose-map")
       :reveal #(#(sheet table))
       :pattern "spread the sheet at ?thing")

      (Beat "trace-map" "trace-map" dev.id
       "You point along Gorse Way and show Dev the turn toward Well Steps. He draws a fresh line beside the old one, leaving a gap between the road and the oval. ‘That's the turn I meant,’ he says. Lou follows it with a finger, stopping where the line meets the name Well Steps."
       "Dev drew the real turn on the sheet."
       :after #("spread-map")
       :reveal #(#(line sheet))
       :pattern "trace the true turn with ?thing")

      (Beat "test-map" "test-map" lou.id
       "Lou starts at the name Gorse Way and follows the new pencil line. At the turn they glance up the street, then back at the paper. ‘Well Steps, not the middle of the card,’ they say. Dev asks them to try the old line too. It still runs into the oval; the two routes are easy to tell apart."
       "Lou tested both lines on the map."
       :after #("trace-map")
       :pattern "test the map with ?thing")

      (Beat "map-end" "map-end" dev.id
       "Lou takes the notice card back inside to its shelf and returns to the street. The sheet stays open on the table, with the new line and the old oval both visible. Dev looks at his first line for a long moment. ‘My road has learned to turn,’ he says quietly. ‘It may be better at thinking than I am.’"
       "Lou returned the card; the map remains on the table."
       :after #("test-map")
       :reveal #(#(card.id board.id))
       :pattern "leave the map with ?thing")

      (Beat "choose-game" "choose-game" dev.id
       "‘A game,’ you say. Dev's face grows bright. ‘We can make the oval a place to go around, instead of a house to walk into.’ Lou points to the low mat beside the tray. ‘Then the sheet can stay there while we play.’ No one has moved the paper yet."
       "Dev chose the game; the sheet has not moved."
       :after #("weigh-choices")
       :group "drawing-choice"
       :pattern "choose the game with ?thing")

      (Beat "spread-game" "spread-game" mat
       "You lift the sheet from the tray and lay it on the low mat. Its corners curl a little, so Lou smooths them with a palm. The gray card remains on the tray. Dev kneels beside the mat, looking at the line that used to be a road. ‘It can be the way into the game,’ he says."
       "The visitor moved the sheet from the tray to the game mat."
       :after #("choose-game")
       :reveal #(#(sheet mat))
       :pattern "lay the sheet by ?thing")

      (Beat "start-game" "start-game" pebble
       "You set the small pebble at Dev's new start mark on the sheet. He adds an end mark on the other side of the oval. ‘Go around, then stop there,’ he says. Lou tries to go straight across with a finger. ‘That's much too quick,’ Dev says. Lou moves their finger back with a smile."
       "The pebble is at the game start; Dev added an end mark."
       :after #("spread-game")
       :reveal #(#(start-mark sheet) #(end-mark sheet) #(pebble start-mark))
       :pattern "start the game with ?thing")

      (Beat "play-game" "play-game" lou.id
       "You guide the pebble around the pencil oval while Lou watches the end mark. At the far side you set it down on the mark. Dev has to lean across the mat to see it. ‘You took the long way,’ he says. ‘Good. That's the whole game.’ Lou asks for a turn after you."
       "The visitor moved the pebble around the oval to the end mark."
       :after #("start-game")
       :reveal #(#(pebble end-mark))
       :pattern "play the long way with ?thing")

      (Beat "game-end" "game-end" lou.id
       "Lou takes the notice card back to its shelf inside, then comes out and kneels by the mat again. The pebble is still at the end mark. Dev offers Lou the next turn, but they look at the oval first. ‘I usually take longer to get no further,’ Lou says quietly, and reaches for the pebble."
       "Lou returned the card; the game and pebble remain on the mat."
       :after #("play-game")
       :reveal #(#(card.id board.id))
       :pattern "leave the game with ?thing")

      (Beat "card-detail" "card-detail" lou.id
       "Lou remembers reaching up to the Water Board shelf for the card. ‘It's light, and the edge is round. Both sides are plain.’ They hold their hands apart to show its size. ‘I brought it out so Dev could compare shapes, not so we could make marks on it. The paper is ours to draw on.’"
       "Lou described the card and the earlier comparison."
       :after #("fetch-card")
       :pattern "ask ?thing about its shape")

      (Beat "mistake-detail" "mistake-detail" dev.id
       "Dev rubs his thumb over the end of his pencil. ‘I saw the card earlier, and I thought I remembered the house. I didn't stop to look up before I drew.’ He gives a small laugh. ‘The line was easy. It was the thing at the end that didn't belong where I put it.’"
       "Dev described how he made the mistake."
       :after #("compare-oval")
       :pattern "ask ?thing about his mistake")

      (Beat "route-detail" "route-detail" lou.id
       "Lou points along Gorse Way toward the turn. ‘Well Steps joins this road. That's the part I wanted someone to find.’ They look back at Dev. ‘A game can go around an oval as often as it likes, but I wouldn't use that old line to tell anyone where the street goes.’ Dev nods."
       "Lou distinguished the real turn from the game."
       :after #("compare-oval")
       :pattern "ask ?thing about the turn"))

    :rooms [road.id house.id board.id]
    :closed [house.id board.id]
    :cast {lou.id road.id dev.id road.id}
    :props {card.id board.id
            tray road.id
            sheet tray
            table road.id
            mat road.id
            line None
            pebble road.id
            start-mark None
            end-mark None}
    :local {tray (Entity "feature" "the tray" #("tray")
                   "A tray beside the drawing table.")
            sheet (Entity "feature" "the sheet" #("sheet" "drawing")
                    "A sheet of paper with Dev's pencil drawing on it.")
            table (Entity "feature" "the map table" #("map table" "table")
                    "A small table with a flat top.")
            mat (Entity "feature" "the game mat" #("game mat" "mat")
                  "A low mat with room for the sheet.")
            line (Entity "feature" "the new pencil line" #("new line" "pencil line")
                   "A pencil line showing the turn to Well Steps.")
            pebble (Entity "feature" "the pebble" #("pebble")
                     "A small, smooth pebble.")
            start-mark (Entity "feature" "the start mark" #("start mark")
                         "Dev's start mark, beside the oval.")
            end-mark (Entity "feature" "the end mark" #("end mark")
                       "Dev's end mark, across the oval from the start.")}
    :details {card.id "A light gray oval card, plain on both sides, with a round edge."}
    :aliases {lou.id #("lou")
              dev.id #("dev")
              card.id #("notice card" "card")}
    :fixtures [card.id tray sheet table mat line pebble start-mark end-mark]
    :open-holders {tray "on" table "on" mat "on" sheet "on"
                   start-mark "on" end-mark "on"}
    :answers {"where is the notice card" card-place
              "where is the sheet" sheet-place
              "where is the pebble" pebble-place
              "what happened to the drawing" drawing-state
              "what is the plan" plan-state
              "what happened to the card" card-story}
    :village v))

(setv common
  #("ask lou about the card"
    "where is the notice card"
    "where is the sheet"
    "ask dev about the drawing"
    "ask lou to fetch the card"
    "where is the notice card"
    "compare the oval with dev"
    "weigh the choices with lou"))

(setv map-route
  #("choose the map with lou"
    "where is the sheet"
    "spread the sheet at the map table"
    "where is the sheet"
    "trace the true turn with dev"
    "test the map with lou"
    "leave the map with dev"))

(setv game-route
  #("choose the game with dev"
    "where is the sheet"
    "lay the sheet by the game mat"
    "where is the sheet"
    "where is the pebble"
    "start the game with the pebble"
    "where is the pebble"
    "play the long way with lou"
    "where is the pebble"
    "leave the game with lou"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end" (+ common
                #("ask lou about its shape"
                  "ask dev about his mistake"
                  "ask lou about the turn")
                map-route)
   "game-end" (+ common
                 #("ask dev about his mistake"
                   "ask lou about the turn"
                   "ask lou about its shape")
                 game-route)})
