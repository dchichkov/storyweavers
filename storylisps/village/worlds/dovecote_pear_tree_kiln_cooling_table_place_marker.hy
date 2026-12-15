"A turned drawing sends a kiln marker along two different routes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "pear-tree-kiln-cooling-table-place-marker")
      kiln (v.fact "pear-tree-kiln")
      cooling (v.fact "pear-tree-kiln-cooling-table")
      street (v.fact "church-spinney")
      road (v.fact "dove-street")
      hamid (v.fact "hamid-reed")
      tari (v.fact "tari-okoro")
      jo (v.fact "jo-reed")
      board "turning-route-board"
      tray "turning-route-tray"
      square "turning-route-square"
      drawing "turning-route-drawing"
      slip "turning-route-slip"
      pencil "turning-route-pencil")

(assert (and (= (marker.attribute "base") "clay")
             (= (marker.one "owner") kiln.id)
             (= (marker.one "kept-at") cooling.id)))
(assert (marker.allowed? "shift" hamid.id))
(assert (and (= (get kiln.fields "access") "staff")
             (= (get cooling.fields "access") "staff")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")))
(assert (and (in road.id (street.targets "joins"))
             (in hamid.id (jo.targets "parent"))
             (in kiln.id (tari.targets "works-at"))))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln-cooling-table-place-marker"
                     "pear-tree-kiln" "pear-tree-kiln-cooling-table"
                     "church-spinney" "hamid-reed" "tari-okoro" "jo-reed"))

(defn drawing-place [w]
  (at-item w drawing))

(defn marker-place [w]
  (at-item w marker.id))

(defn pencil-place [w]
  (at-item w pencil))

(defn slip-state [w]
  (cond
    (.get w.story "pocket-slip")
      (if (.get w.story "read-slip")
        "Jo has the slip now. Before they took it, you saw the little loop and the dot inside it."
        "Jo has the slip now. You didn't read the little mark while it was showing.")
    (.get w.story "free-slip")
      "The slip is showing on the board. Its little mark is there to read."
    True
      "A corner of a slip is caught under the drawing. Its mark isn't showing yet."))

(defn plan-state [w]
  (cond
    (.get w.story "choose-map")
      "Jo chose a map. The choice alone didn't move the marker."
    (.get w.story "choose-game")
      "Jo chose a game. The choice alone didn't move the marker."
    (.get w.story "offer-routes")
      "Jo can choose a map or a game. The marker is still where Hamid set it."
    True
      "Jo hasn't chosen what to make of the drawing."))

(defn line-state [w]
  (cond
    (.get w.story "draw-map")
      "You drew the bend on the paper. The line leads back to the oval."
    (.get w.story "play-turn")
      "Jo moved the drawing for the game. The line still leads back to the oval."
    (.get w.story "trace-bend")
      "You followed the line with a finger and found that it leads back to the oval."
    (.get w.story "turn-page")
      "Jo turned the drawing. The bend now runs the same way as the bend in the street."
    (.get w.story "follow-wrong")
      "Tari followed the line as it first lay and found that its bend ran the wrong way."
    True
      "Jo's drawing has a line and an oval. No one has followed the line yet."))

(setv story-type
  (connected-story
    "Jo's Bend and Hamid's Green Oval"
    street.id
    "A sheet of paper jumps against a board on Church Spinney. Jo catches one corner, but the line they drew seems to send Tari straight across the bend instead of around it. A smaller slip is caught under the paper. Hamid comes over from the kiln and smiles at the three people all looking at one crooked line."
    "Find out where Jo's line leads, then help turn it into a map or a game."
    {"map-end" #("bend-map" "The drawing and the green marker remain together on the board.")
     "game-end" #("bend-game" "The drawing rests on the tray, and the green marker waits on the paving square.")}
    #(
      (Beat "free-slip" "free-slip" jo.id
        "Jo holds the board against their knee while you lift the corner of the drawing. A thin slip slides out and lands face up on the board. ‘Oh! I thought I'd lost that,’ they say. A little pencil mark shows on it, but Jo is still busy keeping the larger sheet from lifting. Tari leans close to the line on the drawing."
        "The slip came out from under the drawing."
        :reveal #(#(slip board))
        :pattern "free the corner with ?thing")

      (Beat "read-slip" "read-slip" slip
        "On the slip is a small loop with a dot inside it. A short line comes in at one side and goes out at the other. The pencil has pressed hard enough to leave a groove. It isn't a name or an arrow. Jo sees you studying it and grins. ‘That was my first try. I wanted a way back as well as a way out.’"
        "You saw Jo's first little loop and its dot."
        :after #("free-slip")
        :pattern "read the mark on ?thing")

      (Beat "pocket-slip" "pocket-slip" jo.id
        "A breeze lifts the little slip. Jo catches it before it can slide off the board, folds it and puts it in their bag. ‘I'll keep that one,’ they say. The larger drawing stays on the board, held by their other hand. Tari taps its long line. ‘May I try following this? I think I know where it goes.’"
        "Jo took the small slip and kept it."
        :after #("free-slip")
        :reveal #(#(slip jo.id))
        :pattern "let ?thing save the slip")

      (Beat "follow-wrong" "follow-wrong" tari.id
        "Tari slides the drawing from the board onto the tray and follows the line with her finger. ‘Past the oval, then straight on.’ She looks up at Church Spinney and stops. The paving bends the other way. ‘I've made the road go backward!’ She laughs, but Jo shakes their head. ‘No, that's how I drew it. I was standing on the other side.’"
        "Tari followed the drawing and found the bend reversed."
        :after #("pocket-slip")
        :reveal #(#(drawing tray))
        :pattern "follow the wrong line with ?thing")

      (Beat "bring-marker" "bring-marker" hamid.id
        "Hamid looks from the drawn oval to the kiln. ‘I know something that shape,’ he says softly. He goes inside alone and returns with the Cooling Table place marker in his hand. It is a small green clay tile, plain on both sides, with a round edge. ‘I can shift it for a little while. Let's not draw on the tile itself.’"
        "Hamid brought the Cooling Table marker outside."
        :after #("follow-wrong")
        :reveal #(#(marker.id hamid.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "set-marker" "set-marker" hamid.id
        "Hamid sets the green marker on the tray beside the paper. It makes a small, dry sound. The oval on the drawing is not quite the same shape, but it is close enough to make Tari smile. ‘I thought that was a tree,’ she says. Jo replies, ‘I meant it to be a place to start. I didn't know what shape to give it.’"
        "Hamid set the marker beside the drawing."
        :after #("bring-marker")
        :reveal #(#(marker.id tray))
        :pattern "set the oval beside the line with ?thing")

      (Beat "turn-page" "turn-page" jo.id
        "Jo lifts the drawing from the tray, turns it around and lays it on the board. They hold the corners flat. Now the bend on the paper runs the same way as the bend in the street. Tari moves her head from side to side. ‘I was following the paper from my side. You drew it from yours. That's why I got a different road.’"
        "Jo turned the drawing and placed it on the board."
        :after #("set-marker")
        :reveal #(#(drawing board))
        :pattern "turn the drawing with ?thing")

      (Beat "trace-bend" "trace-bend" drawing
        "You set a finger on the drawn oval and follow the line around the bend. It comes close to the edge of the paper, turns again and arrives back at the oval. ‘A road that comes home,’ Jo says. Tari tries the route from the other end and reaches the same place. Hamid watches both fingers meet without moving the green tile."
        "You followed the line back to the oval."
        :after #("turn-page")
        :pattern "trace the bend on ?thing")

      (Beat "offer-routes" "offer-routes" jo.id
        "Jo looks at the line for a long moment. ‘We could make it a map, with the bend clear enough for Tari to follow. Or we could make it a game: the marker starts on that paving square and has to find its way back.’ Tari wants to try the turn; Hamid likes the clear map. Jo asks you to help them choose."
        "Jo offered a map or a game."
        :after #("trace-bend")
        :pattern "weigh the two routes with ?thing")

      (Beat "choose-map" "choose-map" jo.id
        "‘A map,’ Jo says when you point to the bend. ‘Not a map of every place, just this turn and the way back.’ Tari asks for a line she can follow from the side where she stands. Hamid points to the board as a place for the green oval. For now the marker stays on the tray and the drawing stays on the board."
        "Jo chose to make a map."
        :after #("offer-routes") :group "route-choice"
        :pattern "choose the bend map with ?thing")

      (Beat "set-map" "set-map" hamid.id
        "Hamid lifts the marker from the tray and places it on the board at the drawn oval. He leaves enough of the pencil line showing for Tari to follow. ‘There,’ he says. ‘You can start from either side of the board.’ The green tile has no mark of its own; the line on the paper gives it a place in Jo's drawing."
        "Hamid moved the marker from the tray to the board."
        :after #("choose-map")
        :reveal #(#(marker.id board))
        :pattern "place the map oval with ?thing")

      (Beat "draw-map" "draw-map" drawing
        "Jo lends you their pencil. You draw a second, clearer line along the bend, stopping before it reaches the green tile. Tari follows the new line from where she stands, pauses at the turn and comes back to the oval. ‘This time I didn't make the road go backward,’ she says. Jo asks to have the pencil back when you are done."
        "You drew a clearer bend with Jo's pencil."
        :after #("set-map")
        :reveal #(#(pencil "pack"))
        :pattern "draw the bend on ?thing")

      (Beat "return-pencil" "return-pencil" jo.id
        "You pass the pencil back to Jo. They turn it in their fingers and study the two lines. ‘The first one is still there,’ they say. ‘Good. I can see why Tari turned the wrong way.’ Tari follows it once more, then follows your darker line. The marker stays at the oval while Jo holds the pencil above the paper."
        "You returned the pencil to Jo."
        :after #("draw-map") :carry #(pencil)
        :reveal #(#(pencil jo.id))
        :pattern "return the pencil to ?thing")

      (Beat "map-end" "map-end" jo.id
        "Jo rests a hand on the edge of the board. ‘I want to leave it like this for a little while,’ they say. Tari stands on the other side and follows the bend without turning the sheet. Hamid stays beside the board with the green tile in sight; he says he will return it to the Cooling Table afterward. Jo gives the paper a pleased little tap."
        "The map remains on the board with the marker."
        :after #("return-pencil")
        :pattern "finish the bend map with ?thing")

      (Beat "choose-game" "choose-game" jo.id
        "‘A game,’ Jo says when you point to the paving square. ‘The marker can start there, and the drawing can show us the turn without being the road itself.’ Tari wants the first try at following it. Hamid looks at the square and nods. Nobody moves the marker yet; it remains on the tray beside the empty space where the drawing was."
        "Jo chose to make a game."
        :after #("offer-routes") :group "route-choice"
        :pattern "choose the turning game with ?thing")

      (Beat "start-game" "start-game" hamid.id
        "Hamid lifts the marker from the tray and sets it on the paving square. The green oval stands out against the gray stone. ‘There's your starting place,’ he says. Tari crouches beside it, keeping her hand clear. Jo points to the drawing on the board and asks her to find the way around the bend before anyone shifts the marker again."
        "Hamid moved the marker from the tray to the paving square."
        :after #("choose-game")
        :reveal #(#(marker.id square))
        :pattern "start the square with ?thing")

      (Beat "play-turn" "play-turn" jo.id
        "Jo moves the drawing from the board to the tray and sets the tray beside the square. You follow the line with your finger while Tari follows it with hers, starting from the other side. Her finger goes the wrong way at first. ‘Wait, turn the paper in your head,’ Jo says. Tari tries again and arrives back at the oval."
        "Jo moved the drawing to the tray for the game."
        :after #("start-game")
        :reveal #(#(drawing tray))
        :pattern "play the paper turn with ?thing")

      (Beat "game-end" "game-end" jo.id
        "Tari holds her finger over the drawn oval. ‘I want another turn,’ she says, ‘but this time you start from my side.’ Jo laughs and makes room at the tray. Hamid stays by the paving square; he will return the marker to the Cooling Table when they have finished playing. For now the green oval waits at the start, apart from the paper."
        "The game leaves the marker on the square and the drawing on the tray."
        :after #("play-turn")
        :pattern "finish the turning game with ?thing")

      (Beat "ask-tari" "ask-tari" tari.id
        "‘I was sure that oval was a tree,’ Tari says. ‘Then I followed the line as if the paper faced me. The bend went the wrong way, and I thought I'd made a funny mistake.’ She smiles at Jo. ‘I did make one: I didn't ask which side you drew from. Once you turned the sheet, I could see what you'd seen.’"
        "Tari explained how she first read the drawing."
        :after #("turn-page")
        :pattern "ask ?thing about the wrong bend")

      (Beat "ask-hamid" "ask-hamid" hamid.id
        "Hamid holds his thumb and finger an oval apart. ‘The tile is for marking a place at the Cooling Table,’ he says. ‘It belongs to the kiln. I brought it out because Jo's shape made me think of it.’ He tells you it was plain before he brought it outside. ‘The paper can take pencil. The clay doesn't need any.’"
        "Hamid described the marker and why he brought it."
        :after #("bring-marker")
        :pattern "ask ?thing about the green oval")

      (Beat "ask-jo" "ask-jo" jo.id
        "‘I wanted a line that came back,’ Jo says. ‘I drew it while I was standing on the other side, and I didn't think about anyone looking from here.’ They make a loop in the air. ‘When Tari said it was backward I nearly rubbed it all out. I'm glad we tried turning the paper before I did that.’"
        "Jo explained why they drew a returning line."
        :after #("trace-bend")
        :pattern "ask ?thing about the returning line")

      (Beat "try-other-side" "try-other-side" drawing
        "You lean over the other side of the drawing without moving it. The same bend runs away from you in a different direction. Tari follows your finger from her side and then changes places with you. ‘It's still the same line,’ she says, ‘but I have to begin somewhere else.’ Jo points out the oval again, and both of you find it."
        "You tried following the drawing from the other side."
        :after #("turn-page")
        :pattern "try the other side of ?thing")
      )
    :rooms [street.id road.id kiln.id cooling.id]
    :closed [kiln.id cooling.id]
    :cast {hamid.id street.id tari.id street.id jo.id street.id}
    :props {marker.id cooling.id
            board street.id tray street.id square street.id
            drawing board slip None pencil jo.id}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board with room for a sheet of paper.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a broad, flat bottom.")
            square (Entity "feature" "the paving square" #("square")
                     "A square of gray paving beside the board.")
            drawing (Entity "feature" "the drawing" #("paper" "sheet")
                      "A sheet of paper with a pencil line and an oval.")
            slip (Entity "feature" "the little slip" #("slip")
                   "A small slip with a loop, a dot and a short line in pencil.")
            pencil (Entity "item" "Jo's pencil" #("pencil")
                     "A pencil with a dark point.")}
    :fixtures [marker.id board tray square drawing slip]
    :open-holders {board "on" tray "on" square "on"}
    :aliases {hamid.id #("hamid") tari.id #("tari") jo.id #("jo")
              marker.id #("marker" "green oval" "tile")}
    :answers {"where is the drawing" drawing-place
              "where is the marker" marker-place
              "where is the pencil" pencil-place
              "what happened to the slip" slip-state
              "what did jo choose" plan-state
              "what happened to the line" line-state}
    :village v))

(setv common
  #("free the corner with jo"
    "what happened to the slip"
    "where is the drawing"
    "let jo save the slip"
    "what happened to the slip"
    "where is the drawing"
    "follow the wrong line with tari"
    "where is the drawing"
    "where is the marker"
    "ask hamid to bring the marker"
    "where is the marker"
    "set the oval beside the line with hamid"
    "where is the marker"
    "where is the drawing"
    "turn the drawing with jo"
    "where is the drawing"
    "trace the bend on drawing"
    "weigh the two routes with jo"
    "what did jo choose"))

(setv walkthroughs
  {"map-end"
    (+ common
       #("choose the bend map with jo"
         "what did jo choose"
         "where is the marker"
         "place the map oval with hamid"
         "where is the marker"
         "where is the pencil"
         "draw the bend on drawing"
         "where is the pencil"
         "what happened to the line"
         "return the pencil to jo"
         "where is the pencil"
         "finish the bend map with jo"))
   "game-end"
    (+ common
       #("choose the turning game with jo"
         "what did jo choose"
         "where is the marker"
         "start the square with hamid"
         "where is the marker"
         "where is the drawing"
         "play the paper turn with jo"
         "where is the drawing"
         "what happened to the line"
         "finish the turning game with jo"))})

(setv optional-walkthroughs
  {"map-end"
    #("free the corner with jo"
      "read the mark on slip"
      "what happened to the slip"
      "let jo save the slip"
      "what happened to the slip"
      "follow the wrong line with tari"
      "ask hamid to bring the marker"
      "ask hamid about the green oval"
      "set the oval beside the line with hamid"
      "turn the drawing with jo"
      "ask tari about the wrong bend"
      "try the other side of drawing"
      "trace the bend on drawing"
      "ask jo about the returning line"
      "weigh the two routes with jo"
      "choose the bend map with jo"
      "place the map oval with hamid"
      "draw the bend on drawing"
      "return the pencil to jo"
      "go to dove street"
      "go to church spinney"
      "finish the bend map with jo")
   "game-end"
    #("free the corner with jo"
      "read the mark on slip"
      "let jo save the slip"
      "follow the wrong line with tari"
      "ask hamid to bring the marker"
      "set the oval beside the line with hamid"
      "turn the drawing with jo"
      "try the other side of drawing"
      "trace the bend on drawing"
      "weigh the two routes with jo"
      "choose the turning game with jo"
      "start the square with hamid"
      "play the paper turn with jo"
      "ask tari about the wrong bend"
      "ask hamid about the green oval"
      "ask jo about the returning line"
      "finish the turning game with jo")})
