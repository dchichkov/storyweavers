"A square, a missing middle, and a marker on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "basin-sports-hut-short-mat-location-marker")
      hut (v.fact "basin-sports-hut")
      mat (v.fact "basin-sports-hut-short-mat")
      street (v.fact "mirror-turn")
      lane (v.fact "northmere-lane")
      celia (v.fact "celia-cruz")
      gita (v.fact "gita-sen")
      patch "middle-game-patch"
      board "middle-game-board"
      tray "middle-game-tray"
      square "middle-game-square"
      line "middle-game-line"
      dots "middle-game-dots")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") hut.id)
             (marker.allowed? "shift" celia.id)))
(assert (= (get (get mat.slots "shelf") "access") "keeper"))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (and (= (get gita.fields "group") "elder")
             (= (get gita.fields "pronouns") "she")
             (= (get celia.fields "pronouns") "she")))
(assert (in celia.id (hut.targets "stewards")))

(setv entry-room street.id
      anchor-facts #("basin-sports-hut-short-mat-location-marker"
                     "basin-sports-hut" "basin-sports-hut-short-mat"
                     "mirror-turn" "northmere-lane" "celia-cruz" "gita-sen"))

(defn square-place [w] (at-item w square))
(defn marker-place [w] (at-item w marker.id))

(defn square-history [w]
  (cond
    (in "new-square" w.story)
      "Gita's square is on the tray beside the marker. It waits there for the new game."
    (in "old-square" w.story)
      "The square is on the board at the place Gita chose for the middle."
    (in "wrong-turn" w.story)
      "Gita's tap sent the square off the board and onto the patch. It is still there."
    (in "save-square" w.story)
      "You saved the square from the paving and set it on the board."
    True
      "The square has landed on the patch of paving beside the board."))

(defn board-state [w]
  (cond
    (in "draw-dots" w.story)
      "Two fresh chalk dots are on the board for the new game."
    (in "draw-line" w.story)
      "A fresh chalk line joins the old marks on the board."
    True
      "The board has faint old marks, but no fresh line or dots."))

(defn memory-state [w]
  (cond
    (in "old-test" w.story)
      "Gita found a middle that works with the marks she remembers. She isn't certain it is the old one."
    (in "remember-ends" w.story)
      "Gita remembers the first and last parts, but not what happened between them."
    True
      "Gita says she has forgotten the middle of the game."))

(defn game-state [w]
  (cond
    (in "new-end" w.story)
      "Gita and Celia have played a turn of the new waiting game."
    (in "old-end" w.story)
      "Gita and Celia have tried a middle for the old game."
    (in "choose-new" w.story)
      "Gita chose a new waiting game. The choice itself did not move the square."
    (in "choose-old" w.story)
      "Gita chose to try the old game. The choice itself did not move the square."
    True
      "Gita has not chosen between finding a middle and making a new game."))

(defn marker-work [w]
  (if (in "shift-marker" w.story)
    "Celia shifted the Short Mat marker from its shelf to the tray. She plans to return it later."
    "The Short Mat marker is still at the Short Mat. Celia has not shifted it for this game."))

(setv story-type
  (connected-story
    "Gita's Missing Middle"
    street.id
    "A square of card flies off a little board and lands on the paving at Gita Sen's feet. ‘That's not the middle,’ she says. ‘I can't even remember what the middle was.’ Celia Cruz catches the board before it follows the square. Outside the Basin Sports Hut, the two have begun an old game, but neither knows how to finish it. Celia has an idea using the hut's Short Mat marker."
    "Help Gita find a middle that works, or make a new game with her."
    {"old-end" #("middle-found" "The square and the fresh line remain on the board; the marker stays on the tray.")
     "new-end" #("new-game" "The square waits beside the marker on the tray, and two fresh dots remain on the board.")}
    #(
      (Beat "save-square" "save-square" gita.id
        "You pick the square up from the patch and set it on the board Celia is holding. Its corners are soft from many hands. Gita gives a quick laugh. ‘Good catch. I thought I had lost the game before we had even found it.’ Celia sets the board down where both can reach it. The square rests near one end."
        "You saved the square and placed it on the board."
        :reveal #(#(square board))
        :pattern "save the square for ?thing")

      (Beat "remember-ends" "remember-ends" gita.id
        "Gita points to a faint mark at each end of the board. ‘We started here, and we wanted to reach there. I remember that much.’ She rests a finger in the space between. ‘But did we stop in the middle, or pass it?’ Celia asks her to show the first move. Gita moves her finger, not the square."
        "Gita remembered the ends but not the middle."
        :after #("save-square")
        :pattern "hear the old ends from ?thing")

      (Beat "wrong-turn" "wrong-turn" gita.id
        "‘Perhaps it went straight across,’ Gita says. She taps the square toward the far end. It slips over the edge and lands on the paving again. Celia holds the board still, too late to catch it. Gita bends to see where it fell. ‘That was a bad guess. I haven't shown you a middle at all.’ The square stays on the patch."
        "Gita tried a straight move and sent the square onto the paving."
        :after #("remember-ends")
        :reveal #(#(square patch))
        :pattern "try the straight move with ?thing")

      (Beat "marker-idea" "marker-idea" celia.id
        "Celia looks toward the hut. ‘The Short Mat has a location marker. I can shift it out for a little while, so we know where to bring the game when we're done.’ She points to a tray beside the board. ‘It can wait there, not serve as a piece in the game.’ Gita likes having one thing with a clear place."
        "Celia suggested using the marker to mark where the game will go."
        :after #("wrong-turn")
        :pattern "hear the marker idea from ?thing")

      (Beat "shift-marker" "shift-marker" celia.id
        "Celia goes into the hut and returns with the oval wooden marker from the Short Mat shelf. She sets it on the tray beside the board. Its cream face catches the soft light; there is no writing on it. ‘I can shift it,’ she says. ‘I'll take it back later.’ The fallen square remains on the paving, separate from the marker."
        "Celia shifted the marker from the Short Mat to the tray."
        :after #("marker-idea")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to shift the marker")

      (Beat "compare-games" "compare-games" gita.id
        "Gita studies the two old end marks. ‘We could find a middle that lets the square stop before the far end,’ she says. ‘Or we could make a game where waiting is a turn of its own.’ Celia smiles. ‘The second one may take longer.’ Gita smiles back. ‘Then we get longer to play.’ Neither reaches for the square yet."
        "Gita offered a guessed middle or a new waiting game."
        :after #("wrong-turn" "shift-marker")
        :pattern "weigh the two games with ?thing")

      (Beat "choose-old" "choose-old" gita.id
        "‘Let's try to find a middle,’ you suggest. Gita agrees, though she won't call it the old middle until it feels right to her. Celia turns the board so Gita can see both end marks. The square is still on the paving; choosing a plan has not brought it back. Gita points to the space where she would like to try it."
        "Gita chose to try a middle; the square has not moved."
        :after #("compare-games") :group "game-choice"
        :pattern "choose the old game with ?thing")

      (Beat "old-square" "old-square" gita.id
        "At Gita's direction, you lift the square from the patch and set it between the two old marks. She shifts her head from side to side, looking along the board. ‘There. Not so close to the end that it can fall off with one tap.’ Celia keeps her hands clear. The square now rests on the board rather than on the paving."
        "You placed the square between the old marks."
        :after #("choose-old")
        :reveal #(#(square board))
        :pattern "set the middle square for ?thing")

      (Beat "draw-line" "draw-line" gita.id
        "Gita takes a bit of chalk from her pocket and offers it to you. You draw a short line from the first old mark toward the square, stopping before its edge. The white line is much brighter than the old marks. ‘Now I can see the first part,’ she says. Celia leans down beside her and follows the line with one finger."
        "You drew a fresh line toward the square."
        :after #("old-square")
        :reveal #(#(line board))
        :pattern "draw the middle line for ?thing")

      (Beat "old-test" "old-test" gita.id
        "Gita puts a finger at the first mark, follows the fresh line, pauses at the square, then points to the far mark. ‘A stop in the middle fits,’ she says. ‘I can't swear it was our old way, but I like this way.’ Celia tries the same turn with her finger. The square stays where you set it."
        "Gita tested a middle that works without claiming to be certain."
        :after #("draw-line")
        :pattern "test the middle with ?thing")

      (Beat "old-end" "old-end" gita.id
        "Gita and Celia each take a turn pointing along the line and pausing beside the square. Gita makes Celia wait an extra moment, then lifts her hand from the board with a smile. ‘My turn to be slow.’ The square remains between the marks, and the bright line remains beside it. Celia leaves the marker on the tray for now."
        "Gita and Celia played the version with a middle stop."
        :after #("old-test")
        :pattern "finish the middle game with ?thing")

      (Beat "choose-new" "choose-new" gita.id
        "‘Let's make the waiting game,’ you suggest. Gita nods at once. ‘A long turn is not a lost turn, then.’ Celia asks what will happen to the square. ‘It can wait beside your marker, until we need it,’ Gita says. For now it is still on the paving. The two look at the board and consider a new beginning."
        "Gita chose a new waiting game; the square has not moved."
        :after #("compare-games") :group "game-choice"
        :pattern "choose the waiting game with ?thing")

      (Beat "new-square" "new-square" gita.id
        "You pick up the square and place it on the tray beside the oval marker. The small card looks rather plain next to the cream wood. ‘That means the square is waiting, not lost,’ Gita says. Celia leaves a little space between the two things so each is easy to see. The patch of paving is clear again."
        "You placed the square on the tray beside the marker."
        :after #("choose-new")
        :reveal #(#(square tray))
        :pattern "set the waiting square for ?thing")

      (Beat "draw-dots" "draw-dots" celia.id
        "Gita offers you a bit of chalk, and Celia points to two places on the board. You make a dot at each place. ‘One for a turn, one for a wait,’ Celia says softly. Gita asks which is which. Celia looks again and laughs. ‘We can decide each time.’ The two fresh dots stand apart from the faint old marks."
        "You drew two dots for the new game."
        :after #("new-square")
        :reveal #(#(dots board))
        :pattern "draw the waiting dots for ?thing")

      (Beat "new-test" "new-test" gita.id
        "Gita points at the first dot and waits. Celia points at the second and waits too. For a moment nothing seems to happen. Then Gita notices that Celia can see both marks without the square covering either one. ‘Slower, but clearer,’ she says. She leaves the square on the tray and asks Celia to take the first turn again."
        "Gita found that waiting leaves both dots visible."
        :after #("draw-dots")
        :pattern "test the waiting turn with ?thing")

      (Beat "new-end" "new-end" celia.id
        "Celia points to a dot, waits, and lets Gita choose the next one. Gita takes her time, then points to the other. ‘I might remember this middle tomorrow,’ she says. ‘If not, we can make another.’ The square remains on the tray beside the marker, while both dots stay clear on the board. Celia has not yet returned the marker."
        "Gita and Celia played a turn of the new waiting game."
        :after #("new-test")
        :pattern "finish the waiting game with ?thing")

      (Beat "ask-shelf" "ask-shelf" celia.id
        "‘The marker belongs to the hut,’ Celia says. ‘Its place is at the Short Mat, on a high shelf. I can shift it when we need it.’ She touches the edge of the tray, not the marker. ‘I thought it would help to have a place for the game things to go back to, even if the game itself changes.’"
        "Celia explained where the marker was and her reason for shifting it."
        :after #("shift-marker")
        :pattern "ask ?thing about the marker shelf")

      (Beat "ask-first" "ask-first" gita.id
        "Gita holds her finger over the first faint mark. ‘We used to begin here. I remember because I always wanted the other end, and then I would forget and start here anyway.’ She laughs at herself. ‘Don't ask me who won. I remember the feeling of waiting for a turn better than the feeling of a win.’ Celia says that sounds like Gita."
        "Gita remembered the first mark and the wait for a turn."
        :after #("remember-ends")
        :pattern "ask ?thing about the first mark")

      (Beat "ask-tray" "ask-tray" celia.id
        "Celia runs a fingertip along the rim of the tray. ‘I brought this out for the marker. It's broad enough that we can see what is beside it, too.’ She tilts her head toward the board. ‘The marker tells me where these things should go later. It doesn't tell Gita what the missing move was. That's for us to find or make.’"
        "Celia explained why the tray is useful."
        :after #("shift-marker")
        :pattern "ask ?thing about the tray")

      (Beat "ask-slip" "ask-slip" gita.id
        "‘I was so sure a straight move would help,’ Gita says. She shows the tap in the air, well away from the board. ‘Then the square went right over the edge.’ Celia says she saw it land on the patch. Gita grins. ‘Still, now I know that a fast answer can send a small square a long way.’"
        "Gita recalled the tap that sent the square off the board."
        :after #("wrong-turn")
        :pattern "ask ?thing about the missed move")

      (Beat "ask-later" "ask-later" celia.id
        "Celia glances toward the hut. ‘I'll return the marker to the Short Mat shelf later. For the moment I want to see what Gita does with the game.’ Gita gives her a questioning look. ‘You want to see if I remember the end.’ Celia answers, ‘I want to see what end you choose.’ Gita gives her a long, pleased look."
        "Celia plans to return the marker after the game."
        :after #("shift-marker")
        :pattern "ask ?thing about the marker later")
    )
    :rooms [street.id lane.id hut.id mat.id]
    :cast {celia.id street.id gita.id street.id}
    :props {marker.id mat.id
            patch street.id board street.id tray street.id
            square patch line None dots None}
    :local {patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch of paving beside the board.")
            board (Entity "feature" "game board" #("board")
                    "A small board with faint old marks near its ends.")
            tray (Entity "feature" "game tray" #("tray")
                    "A broad tray with a shallow rim.")
            square (Entity "feature" "card square" #("square")
                    "A small square of card with soft corners.")
            line (Entity "feature" "chalk line" #("line")
                    "A short bright chalk line.")
            dots (Entity "feature" "chalk dots" #("dots")
                    "Two fresh chalk dots, a little way apart.")}
    :details {marker.id "A light, cream, oval wooden marker with a plain face and rounded edge."}
    :aliases {celia.id #("celia")
              gita.id #("gita")
              marker.id #("marker" "short mat marker")}
    :fixtures [marker.id patch board tray square line dots]
    :open-holders {patch "on" board "on" tray "on"}
    :answers {"where is the square" square-place
              "where is the marker" marker-place
              "what happened to the square" square-history
              "what is on the board" board-state
              "what does gita remember" memory-state
              "which game is this" game-state
              "what happened to the marker" marker-work}
    :village v))

(setv common
  #("save the square for gita"
    "where is the square"
    "hear the old ends from gita"
    "try the straight move with gita"
    "where is the square"
    "hear the marker idea from celia"
    "where is the marker"
    "ask celia to shift the marker"
    "where is the marker"
    "weigh the two games with gita"
    "where is the square"
    "what is on the board"))

(setv walkthroughs
  {"old-end"
    (+ common
       #("choose the old game with gita"
         "where is the square"
         "set the middle square for gita"
         "where is the square"
         "what is on the board"
         "draw the middle line for gita"
         "what is on the board"
         "test the middle with gita"
         "finish the middle game with gita"))
   "new-end"
    (+ common
       #("choose the waiting game with gita"
         "where is the square"
         "set the waiting square for gita"
         "where is the square"
         "what is on the board"
         "draw the waiting dots for celia"
         "what is on the board"
         "test the waiting turn with gita"
         "finish the waiting game with celia"))})

(setv optional-walkthroughs
  {"old-end"
    (+ common
       #("ask celia about the marker shelf"
         "ask gita about the first mark"
         "ask celia about the tray"
         "ask gita about the missed move"
         "choose the old game with gita"
         "set the middle square for gita"
         "draw the middle line for gita"
         "test the middle with gita"
         "ask celia about the marker later"
         "finish the middle game with gita"))
   "new-end"
    (+ common
       #("ask gita about the first mark"
         "ask gita about the missed move"
         "ask celia about the marker shelf"
         "choose the waiting game with gita"
         "set the waiting square for gita"
         "draw the waiting dots for celia"
         "test the waiting turn with gita"
         "ask celia about the tray"
         "ask celia about the marker later"
         "finish the waiting game with celia"))})
