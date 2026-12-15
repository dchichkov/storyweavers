"A rain shower, a clay rim, and a drawing on Billy's porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      sponge (v.fact "tari-okoro-rim-sponge")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      home (v.fact "dovecote-29-dove-street")
      shop (v.fact "pear-row-frame-shop")
      street (v.fact "dove-street")
      porch "rim-rain-porch"
      wall "rim-rain-wall"
      ledge "rim-rain-ledge"
      crate "rim-rain-crate"
      board "rim-rain-board"
      tray "rim-rain-tray"
      bowl "rim-rain-bowl"
      paper "rim-rain-paper"
      strip "rim-rain-strip")

(assert (= (sponge.one "owner") tari.id))
(assert (and (= (sponge.attribute "base") "sponge")
             (sponge.allowed? "shift" tari.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get shop.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in billy.id (shop.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("tari-okoro-rim-sponge" "tari-okoro" "billy-dean"
                     "dovecote-29-dove-street" "pear-row-frame-shop" "dove-street"))

(defn things-place [w]
  (+ (at-item w bowl) " "
     (at-item w sponge.id) " "
     (at-item w paper) " "
     (at-item w crate) " "
     (at-item w board)))

(defn paper-state [w]
  (+ (cond
       (in "crate-out" w.story)
       "Billy's drawing fell into the rain when the crate went out. One ink line ran."
       True "Billy's drawing has not fallen into the rain.")
     " " (at-item w paper)))

(defn shelter-state [w]
  (cond
    (in "board-against-wall" w.story)
    "The crate is out and the board is against the wall. Tari and Billy have room under the porch."
    (in "crate-against-wall" w.story)
    "The board is out and the crate is against the wall. Tari and Billy have room under the porch."
    (in "crate-out" w.story)
    "The crate is out, but the board still takes up part of the sheltered space."
    (in "board-out" w.story)
    "The board is out, but the crate still takes up part of the sheltered space."
    True
    "The crate and board both take up space under the porch."))

(defn rim-state [w]
  (cond
    (in "wipe-rim" w.story)
    "Tari wiped the wet rim with her own sponge. The bowl is on the tray."
    (in "see-rim" w.story)
    "Tari has seen a drop on the rim, but has not wiped it."
    (in "steady-bowl" w.story)
    "The bowl is on the tray. Tari has not yet looked closely at its rim."
    True
    "The bowl is on the crate. Its rim has not yet been checked."))

(defn choice-state [w]
  (cond
    (in "choose-crate" w.story)
    "You chose to move the crate out and keep the board under the porch."
    (in "choose-board" w.story)
    "You chose to move the board out and keep the crate under the porch."
    (in "compare-spaces" w.story)
    "Billy has shown you both plans. You have not chosen one."
    True
    "Billy has not yet shown you both plans."))

(defn sponge-state [w]
  (+ (if (in "wipe-rim" w.story)
       "Tari used her sponge on the rim."
       "Tari has not used her sponge on the rim.")
     " " (at-item w sponge.id)))

(setv story-type
  (connected-story
    "Tari's Rim and Billy's Rain Drawing"
    street.id
    "Rain arrives in a sudden silver sheet on Dove Street. Billy catches the edge of a long board outside Pear Row Frame Shop; Tari catches a small clay bowl before it can roll off a crate. They want to get under the deep porch, but their things fill the dry space. A paper drawing lies inside the crate. The thin rim of the bowl needs care."
    "Help Tari and Billy make room under the porch without losing sight of the bowl and drawing."
    {"crate-end" #("drawing-ran"
                   "Rain ticks on the crate outside. Under the porch, the wet line of the drawing is still visible on the ledge.")
     "board-end" #("board-wet"
                   "Rain runs down the board outside. Under the porch, the drawing stays dry on the ledge.")}

    #((Beat "jammed-slide" "try-slide" crate
       "You try to slide the crate away from the middle of the porch. It catches on the foot of Billy's board and won't go. The board taps the crate; the bowl rocks, and Tari puts out both hands. ‘That rim is thin,’ she says softly. Billy braces the board. ‘Let's give the bowl a better place before we try that again.’"
       "The first attempt caught the board and left the crate in place."
       :pattern "try sliding ?thing")

      (Beat "steady-bowl" "settle-bowl" bowl
       "You lift the bowl with both hands and settle it on the empty tray beside the wall. The tray is under the porch, away from the edge of the rain. The bowl stops rocking. Tari lets out a breath and smiles at you. Billy keeps his hand on the board until you have stepped clear of its long end."
       "The visitor moved the bowl from the crate to the sheltered tray."
       :after #("jammed-slide") :reveal #(#(bowl tray))
       :pattern "settle ?thing on the tray")

      (Beat "see-rim" "show-rim" tari.id
       "Tari bends close to the bowl without lifting it. A drop has landed on the thin rim and is beginning to run down the side. ‘I was taking it along to show Billy the shape,’ she says. ‘I'd like that edge to stay as it is.’ Billy peers over her shoulder. ‘I can see the line now. It's very fine.’"
       "Tari found a drop on the rim of the bowl."
       :after #("steady-bowl") :pattern "show the rim to ?thing")

      (Beat "wipe-rim" "wipe-rim" tari.id
       "Tari brings out her small cream sponge, the one she keeps at home for wiping. She touches its rounded edge to the drop and lifts the water from the rim. ‘There. I don't want to rub the clay away.’ She sets the sponge on the tray beside the bowl. Billy lets go of the board; it stays where it is."
       "Tari wiped the rim and set her sponge on the tray."
       :after #("see-rim") :reveal #(#(sponge.id tray))
       :pattern "ask ?thing to wipe the rim")

      (Beat "mark-space" "mark-space" billy.id
       "Billy takes a short strip of wood from beside the wall and lays it across the porch floor. ‘Two pairs of feet, about here,’ he says. You stand beside Tari to try the space. Billy has to stand out in the rain: the board and crate leave room for only two. He shakes water from his sleeve and gives the strip a little tap."
       "Billy marked where the two people could stand."
       :after #("wipe-rim") :reveal #(#(strip porch))
       :pattern "mark the standing space with ?thing")

      (Beat "compare-spaces" "compare-spaces" billy.id
       "Billy points with one wet finger. ‘The crate can go out, and the board can stand along the wall. Or the board can go out, and the crate can go along the wall.’ Tari looks at the bowl, then at the rain. ‘The tray can stay here either way.’ Billy nods toward his drawing inside the crate. ‘I'd like that to stay dry too.’"
       "Billy offered two ways to clear the standing space."
       :after #("mark-space") :pattern "compare the two spaces with ?thing")

      (Beat "sponge-detail" "ask-sponge" tari.id
       "‘It's my rim sponge,’ Tari says. ‘I keep it on a hook at home. I brought it because I wanted to show Billy this bowl, and a drop can make a mark on the clay.’ She holds up a finger to show how small the rim is. ‘The sponge has a firm grip. I can use its edge without pressing hard.’"
       "Tari explained why she brought her sponge."
       :after #("wipe-rim") :pattern "ask ?thing about the sponge")

      (Beat "billy-detail" "ask-drawing" billy.id
       "Billy describes the drawing with a smile. ‘It's a frame I want to try. I drew the corners larger than they really are, because I kept losing the little lines.’ He traces a square in the air. ‘Tari wanted to show me the curve of her bowl. I thought the frame and the bowl might look well together, though they don't have to match.’"
       "Billy described the drawing and his interest in the bowl."
       :after #("compare-spaces") :pattern "ask ?thing about the drawing")

      (Beat "rim-detail" "ask-clay" tari.id
       "‘Before I wiped it, the drop was starting to run,’ Tari says. ‘I saw it from the side, where the light caught the water. A dry rim and a wet rim can look nearly alike from above.’ She makes a small circle with her finger in the air. ‘Billy saw the shape once he came close. I'm glad I brought it out.’"
       "Tari described what she saw before wiping the rim."
       :after #("wipe-rim") :pattern "ask ?thing about the clay")

      (Beat "space-detail" "ask-strip" billy.id
       "Billy points to the short strip he put on the floor. ‘That isn't a measure of the whole porch. It's just where I tried standing with you and Tari.’ He spreads his feet, then brings them together again. ‘I made the space too small at first. When I stepped out, I could see why Tari was leaning into the rain.’"
       "Billy explained how he tested the standing space."
       :after #("mark-space") :pattern "ask ?thing about the strip")

      (Beat "choose-crate" "choose-crate" billy.id
       "You point to the crate. ‘That one goes out. The board can go along the wall.’ Billy follows your finger and nods. Tari keeps her hands near the tray while you and Billy get ready. The crate, board and drawing are still where they were; choosing has not shifted them. Rain drums on the edge of the porch."
       "The visitor chose to move the crate out."
       :after #("compare-spaces") :group "space-choice"
       :pattern "choose the crate plan with ?thing")

      (Beat "crate-out" "shift-crate" billy.id
       "You and Billy lift the crate clear of the board and set it on the wet pavement. A corner of his drawing catches on the board as the crate passes. The sheet flips out into the rain before Billy can catch it. A dark line runs across the paper. ‘Oh,’ he says. ‘I thought it was flat at the bottom.’"
       "The crate went out and the drawing fell into the rain."
       :after #("choose-crate") :reveal #(#(crate street.id) #(paper street.id))
       :pattern "shift the crate out with ?thing")

      (Beat "rescue-paper" "lift-drawing" paper
       "You lift the wet sheet by two corners and lay it on the sheltered ledge. The paper bends between your hands, but it doesn't tear. One ink line has spread into a dark blur. Billy leans close without touching it. ‘That was the corner I wanted to keep clear,’ he says. ‘I can still see the other three.’"
       "The visitor moved the wet drawing to the ledge."
       :after #("crate-out") :reveal #(#(paper ledge))
       :pattern "lift ?thing onto the ledge")

      (Beat "board-against-wall" "stand-board" billy.id
       "You take one end of the board while Billy takes the other. Together you stand it along the wall, clear of the tray and the strip on the floor. Billy tests it with a light hand; it stays. Tari steps beside him under the porch. Both can stand clear of the rain now, with the bowl still between them on its tray."
       "The board went against the wall, making room for both people."
       :after #("rescue-paper") :reveal #(#(board wall))
       :pattern "stand the board along the wall with ?thing")

      (Beat "read-wet-line" "read-wet-line" billy.id
       "Billy studies the line that ran. ‘I can draw that corner again,’ he says, ‘but I can't tell where the first line ended.’ He points to an untouched corner instead. Tari compares its angle with the curve of her bowl and laughs. ‘They're not much alike.’ ‘Good,’ Billy says. ‘I was hoping you'd say that.’ He leaves the sheet on the ledge."
       "Billy found that one corner of the drawing needs to be drawn again."
       :after #("board-against-wall") :pattern "read the wet line with ?thing")

      (Beat "crate-end" "finish-crate" tari.id
       "Tari draws Billy a little farther under the porch as another sudden rush of rain hits the pavement. He watches the wet drawing on the ledge, already following an unseen line with his finger. The bowl and sponge remain on the tray. ‘I'll show you the rim again when the rain stops,’ Tari says. Billy smiles. ‘And I'll bring a better corner.’"
       "Tari and Billy sheltered while the wet drawing stayed on the ledge."
       :after #("read-wet-line") :pattern "finish the crate plan with ?thing")

      (Beat "choose-board" "choose-board" billy.id
       "You point to the board. ‘That one goes out. The crate can go along the wall.’ Billy looks up at the rain and then at his drawing. ‘The board can dry. I'd rather not lose those lines.’ Tari agrees to keep an eye on the tray. Nothing has moved yet; Billy waits for you to take the other end."
       "The visitor chose to move the board out."
       :after #("compare-spaces") :group "space-choice"
       :pattern "choose the board plan with ?thing")

      (Beat "board-out" "carry-board" billy.id
       "You and Billy carry the long board out from the porch and lay it on the pavement. Rain makes dark spots along its pale face. Billy turns it so it doesn't lie across the path. ‘It was dry enough to use this afternoon,’ he says, watching the spots join. ‘Now I'll have to wait for it to dry again.’"
       "The board went onto the wet pavement and got wet."
       :after #("choose-board") :reveal #(#(board street.id))
       :pattern "carry the board out with ?thing")

      (Beat "crate-against-wall" "edge-crate" billy.id
       "With the board out of the way, you and Billy slide the crate along the wall. This time it moves without catching. The drawing stays inside, and the tray doesn't shake. Tari steps into the space by the strip; Billy joins her. His shoulders come under the roof at last, and water runs from the end of his sleeve onto the pavement."
       "The crate went against the wall, making room for both people."
       :after #("board-out") :reveal #(#(crate wall))
       :pattern "edge the crate along the wall with ?thing")

      (Beat "save-drawing" "shelve-drawing" paper
       "You lift the drawing from the crate and lay it on the ledge under the porch. Its corners are dry, and the fine lines remain clear. Billy points out the corner he had drawn twice. ‘That one took me longer than the others.’ Tari looks from it to the bowl. ‘Your straight line makes my rim look even rounder.’"
       "The visitor moved the dry drawing from the crate to the ledge."
       :after #("crate-against-wall") :reveal #(#(paper ledge))
       :pattern "shelve ?thing on the ledge")

      (Beat "keep-sponge" "return-sponge" tari.id
       "Tari picks up her sponge from beside the bowl and holds it in her hand. ‘I don't want it to roll off when I lift the tray later,’ she says. She looks out at Billy's board, dark with rain. Billy looks where she is looking. ‘I'll turn it when the rain stops. No frame from that piece this afternoon, though.’"
       "Tari picked up her sponge; Billy noticed the wet board."
       :after #("save-drawing") :reveal #(#(sponge.id tari.id))
       :pattern "offer the sponge back to ?thing")

      (Beat "board-end" "finish-board" billy.id
       "Billy stands beside Tari and looks at the dry drawing on the ledge. Beyond the porch, rain beads on his board. ‘The corner is still there,’ he says, ‘even if the board needs a rest.’ Tari tips her head toward the bowl without touching its rim. ‘Then we can look at both while we wait.’ Billy makes room for her at the ledge."
       "Tari and Billy sheltered with the dry drawing on the ledge."
       :after #("keep-sponge") :pattern "finish the board plan with ?thing"))

    :rooms [street.id home.id shop.id]
    :closed [home.id shop.id]
    :cast {tari.id street.id billy.id street.id}
    :props {sponge.id tari.id
            porch street.id wall porch ledge porch
            crate porch board porch tray porch bowl crate paper crate strip None}
    :local {porch (Entity "feature" "the shop porch" #("porch")
                    "The deep porch outside Pear Row Frame Shop gives a little shelter from the rain.")
            wall (Entity "feature" "the porch wall" #("wall")
                   "There is room along the wall for one of the larger things.")
            ledge (Entity "feature" "the sheltered ledge" #("ledge")
                    "A narrow ledge under the porch, clear of the rain.")
            crate (Entity "feature" "the packing crate" #("crate")
                    "A low wooden crate with an open top.")
            board (Entity "feature" "the long board" #("board")
                    "A long pale board with straight edges.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A flat tray beside the wall, under the porch.")
            bowl (Entity "feature" "the clay bowl" #("bowl")
                   "A small clay bowl with a thin, rounded rim.")
            paper (Entity "feature" "the frame drawing" #("drawing" "paper")
                    "Billy's paper drawing has fine lines at its corners.")
            strip (Entity "feature" "the short strip" #("strip")
                    "A short strip of wood used to mark a standing space.")}
    :fixtures [sponge.id porch wall ledge crate board tray bowl paper strip]
    :open-holders {porch "on" wall "on" ledge "on" crate "in" tray "on"}
    :aliases {tari.id #("tari") billy.id #("billy") sponge.id #("sponge")}
    :answers {"where are the things" things-place
              "what happened to the drawing" paper-state
              "is there room under the porch" shelter-state
              "what happened to the rim" rim-state
              "which plan was chosen" choice-state
              "where is the sponge" sponge-state}
    :village v))

(setv common
  #("try sliding crate"
    "where are the things"
    "settle bowl on the tray"
    "where are the things"
    "show the rim to tari"
    "where are the things"
    "ask tari to wipe the rim"
    "where are the things"
    "mark the standing space with billy"
    "compare the two spaces with billy"))

(setv crate-route
  #("choose the crate plan with billy"
    "where are the things"
    "shift the crate out with billy"
    "where are the things"
    "lift drawing onto the ledge"
    "where are the things"
    "stand the board along the wall with billy"
    "where are the things"
    "read the wet line with billy"
    "finish the crate plan with tari"))

(setv board-route
  #("choose the board plan with billy"
    "where are the things"
    "carry the board out with billy"
    "where are the things"
    "edge the crate along the wall with billy"
    "where are the things"
    "shelve drawing on the ledge"
    "where are the things"
    "offer the sponge back to tari"
    "where are the things"
    "finish the board plan with billy"))

(setv walkthroughs
  {"crate-end" (+ common crate-route)
   "board-end" (+ common board-route)})

(setv optional-talk
  #("ask tari about the sponge"
    "ask billy about the drawing"
    "ask tari about the clay"
    "ask billy about the strip"
    "what happened to the drawing"
    "is there room under the porch"))

(setv optional-walkthroughs
  {"crate-end" (+ common optional-talk crate-route)
   "board-end" (+ common optional-talk board-route)})
