"A folded sheet and a borrowed marker on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "cress-print-room-stamp-desk-location-marker")
      desk (v.fact "cress-print-room-stamp-desk")
      print-room (v.fact "cress-print-room")
      road (v.fact "fern-road")
      miles (v.fact "miles-knox")
      ewan (v.fact "ewan-knox")
      board "cress-show-board"
      tray "cress-show-tray"
      ledge "cress-show-ledge"
      sheet "cress-show-sheet")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (and (= (marker.one "owner") print-room.id)
             (= (marker.one "kept-at") desk.id)))
(assert (and (marker.allowed? "shift" miles.id)
             (marker.allowed? "lend" miles.id)))
(assert (and (= (get print-room.fields "access") "staff")
             (= (get desk.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= (get miles.fields "pronouns") "he")
             (= (get ewan.fields "pronouns") "he")
             (in print-room.id (road.targets "buildings"))))

(setv entry-room road.id
      anchor-facts #("cress-print-room-stamp-desk-location-marker"
                     "cress-print-room-stamp-desk"
                     "cress-print-room"
                     "fern-road"
                     "miles-knox"
                     "ewan-knox"))

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn pattern-state [w]
  (cond
    (in "spread-sheet" w.story)
      "The blue squares face up on the flat sheet in the tray. The plain side is underneath."
    (in "tent-sheet" w.story)
      "The sheet stands folded on the ledge. One side shows blue squares; the other looks plain."
    (in "test-fold" w.story)
      "Ewan opened the fold and found the blue squares inside, then folded the sheet again. The plain side faces up on the board."
    True
      "The folded sheet looks plain on the board. Ewan says he saw blue squares before he turned it."))

(defn show-plan [w]
  (cond
    (in "choose-open" w.story)
      (if (in "spread-sheet" w.story)
        "The open show has a flat sheet in the tray. The squares are in sight."
        "You chose the open show. The sheet is still folded on the board.")
    (in "choose-fold" w.story)
      (if (in "tent-sheet" w.story)
        "The folded show has a standing sheet on the ledge, with a different side facing each way."
        "You chose the folded show. The sheet is still on the board.")
    (in "compare-ideas" w.story)
      "Ewan has offered an open show or a folded show. Neither has been chosen."
    True
      "There is no show plan yet."))

(defn loan-state [w]
  (cond
    (in "open-end" w.story)
      "Miles lent you the marker for the show, and you gave it back to him."
    (in "fold-end" w.story)
      "Miles lent you the marker for the show. With his agreement, you passed it to Ewan to carry back to him."
    (in "borrow-marker" w.story)
      "Miles lent you the marker for this show. He wants it back afterward."
    (in "fetch-marker" w.story)
      "Miles brought the marker outside, but he has not lent it yet."
    True
      "Miles has not brought the marker outside or lent it."))

(defn ewan-memory [w]
  (cond
    (in "test-fold" w.story)
      (+ "Ewan first saw blue squares before he turned the paper. "
         "He saw them again inside the fold. " (pattern-state w))
    True
      "Ewan says he saw blue squares before he turned the paper. He has not yet opened the fold to check."))

(setv story-type
  (connected-story
    "Ewan and the Vanishing Squares"
    road.id
    "‘They've gone!’ Ewan turns a folded sheet toward you. It is quite plain. A moment ago, he says, blue squares covered it. Miles stands beside him on Fern Road, holding the corner of a small board against the breeze. Ewan wants to make a little show of the trick; Miles would like to know where the squares went first."
    "Find the squares and help Ewan make a show, using Miles's borrowed marker."
    {"open-end" #("open-show" "Miles takes the marker back. The blue squares remain open to view.")
     "fold-end" #("folded-show" "Ewan takes the marker, ready to return it to Miles. The folded sheet remains standing.")}
    #(
      (Beat "hear-ewan" "hear-ewan" ewan.id
        "Ewan taps the plain paper with one finger. ‘I turned it over and the squares went away. I thought the blue had come off on my hand, but look.’ His fingers are clean. Miles gives a quick smile. ‘Paper can have two sides,’ he says softly. Ewan squints at the fold. ‘Then let's find the side that ran away.’"
        "Ewan described his missing squares."
        :pattern "hear the surprise from ?thing")

      (Beat "test-fold" "test-fold" ewan.id
        "You hold the board steady while Ewan lifts the folded edge. Blue squares appear inside, bright against the white paper. ‘Oh! I folded them in,’ he says. He folds the edge back as it was; the side facing up is plain again. Miles laughs, and Ewan laughs too. The squares have not rubbed off after all."
        "Ewan found the squares inside the fold."
        :after #("hear-ewan") :pattern "test the fold with ?thing")

      (Beat "miles-idea" "miles-idea" miles.id
        "Miles studies the plain side, then the edge where a little blue shows. ‘You could let someone guess before you open it,’ he says. Ewan likes that, but he wants the two sides to be easy to point out without a finger covering a square. Miles glances toward the print room. ‘There is a small plain marker I may be able to lend.’"
        "Miles suggested a guessing show and a pointer."
        :after #("test-fold") :pattern "consider a pointer with ?thing")

      (Beat "ask-marker" "ask-marker" miles.id
        "‘The marker belongs to the print room,’ Miles says. ‘It is a little cream wooden tag, kept at the Stamp Desk. Both faces are plain, so it won't make anyone think it has a pattern too.’ He can shift and lend it. Ewan asks for it at once; Miles shakes his head. ‘I'll bring it out first, then we can agree about the loan.’"
        "Miles explained where the marker is kept."
        :after #("miles-idea") :pattern "ask ?thing about the marker")

      (Beat "fetch-marker" "fetch-marker" miles.id
        "Miles goes into the print room and comes back with the small oval tag. You wait outside with Ewan. The wood is cream, with no shine and a rounded edge; Miles turns it in his fingers to show that the back is plain too. ‘No blue squares here,’ Ewan says. Miles keeps the marker in his hand while you decide what to ask for."
        "Miles brought the marker from the Stamp Desk."
        :after #("ask-marker") :reveal #(#(marker.id miles.id))
        :pattern "invite ?thing to fetch the marker")

      (Beat "borrow-marker" "borrow-marker" miles.id
        "‘May I use it to point?’ you ask. Miles nods and places the marker in your hand. ‘For this show. Please give it back to me afterward, or pass it to Ewan if he agrees to bring it to me.’ The smooth wood is light in your palm. Ewan holds up both hands. ‘I'll keep my fingers off the squares.’"
        "Miles lent the marker for the show."
        :after #("fetch-marker") :reveal #(#(marker.id "pack"))
        :pattern "borrow the marker from ?thing")

      (Beat "try-pointer" "try-pointer" ewan.id
        "You point with the marker at the plain side, then at the thin blue edge showing in the fold. Ewan leans close. ‘I can see where you mean without your hand hiding it.’ He tries to guess how many squares are inside, but stops at three. Miles suggests keeping the number a surprise until the paper is arranged for the show."
        "The marker made the edge easy to point out."
        :after #("borrow-marker") :carry #(marker.id)
        :pattern "try the pointer with ?thing")

      (Beat "compare-ideas" "compare-ideas" ewan.id
        "Ewan offers two ideas. ‘We could open it flat and let the blue appear all at once. Or stand it up folded, so one person sees plain and another sees squares.’ Miles likes the clear flat view; Ewan likes the two different views. They leave the paper on the board while you decide which show to make."
        "Ewan offered a flat show and a folded show."
        :after #("try-pointer") :pattern "compare the shows with ?thing")

      (Beat "choose-open" "choose-open" ewan.id
        "You choose the flat show. Ewan looks a little disappointed that nobody will have to walk around the paper, but he likes the idea of a sudden spread of blue. Miles points to the empty tray beside the board. Ewan agrees to open the sheet there. For now it remains folded on the board, just as it was."
        "The flat show was chosen; the sheet has not moved."
        :after #("compare-ideas") :group "show-choice"
        :pattern "choose the open show with ?thing")

      (Beat "spread-sheet" "spread-sheet" ewan.id
        "At your signal, Ewan lifts the sheet from the board and opens it in the tray. The fold makes a soft crackle. Blue squares spread across the upper face, with a white space between each one. He presses the crease gently with his palm. ‘There! All at once.’ Miles tilts his head to see the squares from the road."
        "Ewan opened the sheet in the tray."
        :after #("choose-open") :reveal #(#(sheet tray))
        :pattern "spread the sheet with ?thing")

      (Beat "trace-open" "trace-open" miles.id
        "You follow a row with the rounded marker, keeping it just above the paper. Miles counts quietly: ‘One, two, three, four.’ Ewan had stopped at three when only the edge showed. He bends to check the last square and grins. ‘The fold kept that one from me.’ The sheet stays flat, and the marker remains in your hand."
        "Miles counted the squares in an open row."
        :after #("spread-sheet") :carry #(marker.id)
        :pattern "trace the open row with ?thing")

      (Beat "show-open" "show-open" ewan.id
        "Ewan stands at the far side of the tray. You point first to the crease, then along the blue row, and he pretends to be the person seeing it for the first time. ‘Four!’ he says, louder than before. Miles smiles at the little show. Ewan leaves the sheet open; he wants the whole row to stay visible for a while."
        "Ewan tried the flat show."
        :after #("trace-open") :carry #(marker.id)
        :pattern "present the blue row to ?thing")

      (Beat "open-end" "return-open" miles.id
        "You place the marker back in Miles's hand. He curls his fingers around the little wooden tag and looks once more at the sheet in the tray. ‘A good use for a plain thing,’ he says. Ewan points to the fourth square with his own finger now. ‘And I know where that one was hiding.’ The open sheet stays where he placed it."
        "Miles received the marker after the open show."
        :after #("show-open") :carry #(marker.id)
        :reveal #(#(marker.id miles.id))
        :pattern "return the marker to ?thing")

      (Beat "choose-fold" "choose-fold" ewan.id
        "You choose the folded show. Ewan's face lights up. ‘One side for each of us!’ Miles admits that a flat sheet would be easier to see, but he wants to try Ewan's idea. There is a low ledge beside the board where the fold could stand. Ewan does not move the sheet yet; he waits for your signal."
        "The folded show was chosen; the sheet has not moved."
        :after #("compare-ideas") :group "show-choice"
        :pattern "choose the folded show with ?thing")

      (Beat "tent-sheet" "tent-sheet" ewan.id
        "You give the signal, and Ewan lifts the folded sheet onto the ledge. He opens the fold just enough for it to stand like a little tent. From your side the paper is plain; from his side a row of blue squares faces out. Miles moves his head and sees the difference. ‘That is better than I expected,’ he says."
        "Ewan stood the folded sheet on the ledge."
        :after #("choose-fold") :reveal #(#(sheet ledge))
        :pattern "stand the fold with ?thing")

      (Beat "trace-fold" "trace-fold" miles.id
        "You hold the marker near the top of the fold while Miles looks from one side, then the other. ‘Plain here, blue there,’ he says. Ewan asks him not to turn the sheet; the change is in where Miles stands, not in the paper moving. Miles steps back to the first side and finds the plain face again."
        "Miles saw both sides of the standing fold."
        :after #("tent-sheet") :carry #(marker.id)
        :pattern "trace the folded edge with ?thing")

      (Beat "show-fold" "show-fold" ewan.id
        "Ewan takes a place opposite you across the ledge. You point to the plain side with the marker; he points to a blue square on his side. ‘We're both right,’ he says. Miles tries each place in turn and laughs at how quickly his answer changes. The sheet remains standing, and you still hold the marker."
        "Ewan tried the two sided show."
        :after #("trace-fold") :carry #(marker.id)
        :pattern "present the two sides to ?thing")

      (Beat "fold-end" "pass-fold" ewan.id
        "Ewan asks to carry the marker back to Miles. Miles agrees, holding out his hand for it when Ewan is ready. You pass the little wooden tag to Ewan, who closes his fingers around it. ‘First the plain side,’ he says, looking at the standing sheet, ‘then the blue.’ Miles waits beside him; the folded show stays on the ledge."
        "Ewan received the marker with Miles's agreement."
        :after #("show-fold") :carry #(marker.id)
        :reveal #(#(marker.id ewan.id))
        :pattern "pass the marker to ?thing")

      (Beat "first-turn" "recall-turn" ewan.id
        "‘I saw the squares before I turned it,’ Ewan says. ‘Then I folded the paper and saw a plain face. I was so sure the blue had come off that I looked at my fingers instead of the other side.’ He holds up his clean hand again and makes a face. ‘A good way to miss a whole row.’"
        "Ewan recalled his first mistake."
        :after #("hear-ewan") :pattern "recall the first turn with ?thing")

      (Beat "plain-tag" "discuss-tag" miles.id
        "Miles describes the marker as a small oval tag, plain on both faces. ‘It marks a place at the Stamp Desk. For this show, its shape makes it handy to point with.’ Ewan asks whether the tag has any secret blue underneath. ‘Not that I saw,’ Miles says with a smile. ‘The paper is doing the surprising work today.’"
        "Miles described the plain marker."
        :after #("ask-marker") :pattern "discuss the plain tag with ?thing")

      (Beat "count-edge" "count-edge" ewan.id
        "Ewan remembers trying to count the squares from the small blue edge. ‘I stopped at three because I couldn't see the last one. I could have said three as if I knew, but I wanted to see the rest first.’ He holds up three fingers, then adds a fourth. Miles says a good guess and a good look are not quite the same thing."
        "Ewan recalled the incomplete count."
        :after #("try-pointer") :pattern "recall the edge count with ?thing")

      (Beat "two-views" "discuss-views" miles.id
        "‘A flat sheet gives everyone the same view from above,’ Miles says. ‘A folded one can give two people different views at the same time.’ Ewan walks a finger along the edge of the board as he listens. ‘I like finding out what someone on the other side can see,’ he says. Miles nods. ‘That could make a good show too.’"
        "Miles compared the two ways of showing the paper."
        :after #("compare-ideas") :pattern "discuss the two views with ?thing")
    )
    :rooms [road.id print-room.id desk.id]
    :closed [print-room.id desk.id]
    :cast {miles.id road.id ewan.id road.id}
    :props {marker.id desk.id board road.id tray road.id ledge road.id sheet board}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small board beside the public path.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for a sheet of paper.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge with room for a folded sheet.")
            sheet (Entity "item" "the paper sheet" #("sheet" "paper")
                    "A sheet of paper with blue squares on one side and a plain other side.")}
    :fixtures [board tray ledge sheet]
    :open-holders {board "on" tray "in" ledge "on"}
    :aliases {miles.id #("miles") ewan.id #("ewan")
              marker.id #("marker" "tag")}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "where are the squares" pattern-state
              "what is the show plan" show-plan
              "what did miles lend" loan-state
              "what did ewan see" ewan-memory}
    :village v))

(setv common
  #("hear the surprise from ewan"
    "where are the squares"
    "test the fold with ewan"
    "where are the squares"
    "consider a pointer with miles"
    "ask miles about the marker"
    "where is the marker"
    "invite miles to fetch the marker"
    "where is the marker"
    "borrow the marker from miles"
    "where is the marker"
    "try the pointer with ewan"
    "compare the shows with ewan"))

(setv open-route
  #("choose the open show with ewan"
    "what is the show plan"
    "where is the sheet"
    "spread the sheet with ewan"
    "where is the sheet"
    "where are the squares"
    "trace the open row with miles"
    "present the blue row to ewan"
    "where is the marker"
    "return the marker to miles"))

(setv fold-route
  #("choose the folded show with ewan"
    "what is the show plan"
    "where is the sheet"
    "stand the fold with ewan"
    "where is the sheet"
    "where are the squares"
    "trace the folded edge with miles"
    "present the two sides to ewan"
    "where is the marker"
    "pass the marker to ewan"))

(setv walkthroughs
  {"open-end" (+ common open-route)
   "fold-end" (+ common fold-route)})

(setv optional-common
  #("hear the surprise from ewan knox"
    "recall the first turn with ewan"
    "test the fold with ewan"
    "what did ewan see"
    "consider a pointer with miles knox"
    "ask miles about the marker"
    "discuss the plain tag with miles"
    "where is the marker"
    "invite miles to fetch the marker"
    "where is the marker"
    "borrow the marker from miles"
    "where is the marker"
    "what did miles lend"
    "try the pointer with ewan"
    "recall the edge count with ewan"
    "compare the shows with ewan"
    "discuss the two views with miles"))

(setv optional-walkthroughs
  {"open-end" (+ optional-common open-route)
   "fold-end" (+ optional-common fold-route)})
