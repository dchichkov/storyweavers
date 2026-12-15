"The End Against the Table"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      square (village.fact "jemal-kade-square") jemal (village.one square.id "owner") home (village.one square.id "kept-at")
      enid (village.fact "enid-pike") gorse (village.one home.id "street") steps (village.fact "well-steps")
      board "enid-writing-board" cut-result "cut-board-place" turned-result "turned-board-place")
(assert (= "mark" (get square.fields "use")))
(assert (= (village.initial-placement square.id) #(home.id "hook")))
(assert (square.allowed? "lend" jemal.id))
(assert (not (square.allowed? "take" enid.id)))
(assert (= "carpenter" (get jemal.fields "role")))
(assert (in jemal.id (enid.targets "neighbor")))
(assert (in steps.id (gorse.targets "joins")))
(defn board-answer [w]
  (cond (in "finish-cut" w.story) "Enid kept the smaller cut board with its checked corner at the working end." (in "finish-turn" w.story) "Enid kept the whole board and a reminder of which end meets the table." (in "choose-cut" w.story) "Enid chose to mark and cut the checked corner." (in "choose-turn" w.story) "Enid chose to keep the board whole and use the other end." True "Enid has not chosen how to use the board."))
(defn corner-answer [w]
  (cond (in "check-square" w.story) "Jemal checked the same corner against one straight side twice; a gap remained." True "The corner has not yet been checked."))
(defn tool-answer [w]
  (cond (in "ask-loan" w.story) "Jemal kept his square and offered a paper tracing as a separate reference." True "Jemal has his own square."))
(defn limit-answer [w]
  (cond (in "ask-edge" w.story) "The reference is one straight side; the other edge has not been checked." True "The group has not discussed the limit of the check."))

(setv story-type
 (connected-story "The End Against the Table" gorse.id
 "On Gorse Way, Jemal and Enid are checking one corner of a board she uses for paper work. Jemal has brought his own square. They can cut the checked end to meet a table edge or keep the board whole and use the other end. Enid wants to know how much page space a cut would leave before she chooses."
 "Check one corner, compare the two uses and let Enid choose."
 {"finish-cut" #("finish-cut" "Enid keeps a smaller board with the checked end cut to fit.") "finish-turn" #("finish-turn" "Enid keeps the whole board and a reminder of which end to use.")}
 #(
  (Beat "ask-jemal" "ask-jemal" jemal.id
   "Jemal has brought his square to Gorse Way with a thin board for Enid. ‘The board is a base for her paper work,’ he says. ‘She noticed that one corner does not sit close to the edge of her table. I can check that corner and mark a cut, or leave the board whole and show her which way it fits.’ He asks Enid what she needs before changing the board. His square stays in his hand until they agree on a check."
   "Jemal offers to check the corner before deciding whether to change the board." :pattern "ask ?thing about the board")
  (Beat "ask-enid" "ask-enid" enid.id
   "Enid puts the board on the outside table. One corner stands away from the table edge. ‘I can turn the board and work at the other end,’ she says. ‘But if Jemal cuts it, I want to know what will be lost from the page space.’ She asks to see the difference before giving permission. Jemal agrees that a board she will use should not be cut merely because a tool shows a gap."
   "Enid can turn the board, but wants to see the cost before allowing a cut." :pattern "ask ?thing about the gap" :after #("ask-jemal"))
  (Beat "check-square" "check-square" jemal.id
   "Jemal sets one arm of his square against the straight side of the board. The other arm meets one corner but leaves a thin gap at the one Enid noticed. He lifts the square and turns it over, then checks the same side again; the gap is still there. ‘This tells us about this corner against this side,’ he says. ‘It does not tell us every edge of the board is straight.’ Enid asks him to keep that limit in any mark they make."
   "Jemal checked the same corner twice against one side; the gap remains." :pattern "check the corner with ?thing" :after #("ask-enid"))
  (Beat "compare-cost" "compare-cost" enid.id
   "Jemal lays a loose paper strip along the line a cut would follow. Enid can see how much of the board would be removed, without a blade touching it. She places a sheet on the remaining part and can still reach the corner. Then she turns the board so the other end meets the table edge. Both plans can support her paper, but one changes the board and the other leaves a gap at the first end. She asks for a moment to choose."
   "Enid compared a loose cut line with turning the whole board." :pattern "compare the two uses with ?thing" :after #("check-square"))
  (Beat "ask-reference" "ask-reference" jemal.id
   "You ask what the paper corner will do when someone takes it away. Jemal places the paper against the two arms of the square and draws along the inside of each. He marks the place where the two lines meet. ‘Line the two paper lines up with the two edges you want to compare,’ he says. ‘It tells you whether that one corner follows this reference. It does not tell you a length or check the other corners.’ Enid repeats the limit before he puts the square back beside the board."
   "Jemal explained how two drawn lines can check one corner, not a length or every corner." :pattern "ask ?thing how a paper corner works" :after #("check-square"))
  (Beat "ask-table" "ask-table" enid.id
   "Enid asks you to hold the board just above the table while she tries the two ends. You set it down only when she says she is ready. At the first end she sees the gap; at the second the edge meets the table. Jemal asks whether she wants to keep both uses available. ‘That is the question the cut will decide,’ she says. She lifts the page clear and leaves the board whole until she makes her choice."
   "Enid tried both ends without cutting or marking the board." :pattern "ask ?thing to try both ends" :after #("compare-cost"))
  (Beat "choose-cut" "choose-cut" enid.id
   "Enid chooses to have Jemal mark a cut. ‘The remaining space fits my page, and I want that end to meet the table,’ she says. Jemal repeats the choice before touching the board with a pencil. The group will check the line against the square, then Jemal will take the board to his work area for the cut. This early choice changes the board and gives Enid a straight checked corner at the end she chose."
   "Enid agreed to a cut after checking the space left for her page." :pattern "choose the cut with ?thing" :after #("compare-cost") :group "board")
  (Beat "choose-turn" "choose-turn" enid.id
   "Enid chooses to keep the whole board. ‘The other end works for my page, and I don't want to lose this much space,’ she says. Jemal agrees not to mark a cutting line on it. The group will show her which way to turn it and leave a small reminder with the board. This early choice preserves the board's full size, but the first corner will still have the gap they found."
   "Enid chose to keep the board whole and use the other end." :pattern "choose to turn the board with ?thing" :after #("compare-cost") :group "board")
  (Beat "mark-cut" "mark-cut" jemal.id
   "Jemal places his square against the same straight side and draws a line along the arm at the corner. Enid lays her page on the part that will remain and confirms it still fits. Jemal takes the board to his work area himself and cuts on the agreed line. When he brings it back, Enid sets that end against the table. It meets the edge without the earlier gap. Jemal returns his own square to his hand."
   "Jemal marked and cut the agreed corner; Enid confirmed the remaining page space." :pattern "mark the agreed cut with ?thing" :after #("choose-cut") :reveal #(#(board cut-result)))
  (Beat "mark-turn" "mark-turn" jemal.id
   "Jemal turns the board to the end Enid chose and sets it against the table. It meets the edge while the first corner, still uncut, points away. Enid places her page there and reaches its far side. Jemal makes a small paper reminder showing that orientation rather than marking the board. ‘The gap is still there, but it isn't at the working end,’ Enid says. She keeps the whole board and the reminder together."
   "Jemal showed the uncut board in the other orientation and made a separate reminder." :pattern "show the turned board with ?thing" :after #("choose-turn") :reveal #(#(board turned-result)))
  (Beat "finish-cut" "finish-cut" enid.id
   "Enid puts her page on the cut board and sets it at the table edge herself. The checked corner meets the edge, and the page still fits. She keeps the smaller board; the removed strip cannot also remain part of it. Jemal keeps his square and asks her to say if the new edge needs attention later. The choice changed the material to make the selected working end fit."
   "Enid kept the cut board with its checked corner at the working end." :pattern "finish with the cut board and ?thing" :after #("mark-cut") :group "ending")
  (Beat "finish-turn" "finish-turn" enid.id
   "Enid turns the full board using the paper reminder and puts her page on it. The working end meets the table, while the original gap remains at the other end. She keeps the whole board and the reminder. Jemal keeps his square. The choice preserved the page space and asks Enid to use the same orientation whenever she wants that end against the table."
   "Enid kept the whole board and a reminder of which end meets the table." :pattern "finish with the turned board and ?thing" :after #("mark-turn") :group "ending")
  (Beat "ask-loan" "ask-loan" jemal.id
   "You ask to take Jemal's square while Enid considers. He says he owns it and will lend it for a particular check, then wants it back. He holds it out so you can see the two arms, but keeps the tool until a task is agreed. Enid points to the board rather than reaching for it. Jemal says he can trace the meeting of the arms on spare paper if someone needs a reminder that can travel."
   "Jemal kept his square and offered to trace a reference on spare paper." :pattern "ask ?thing about lending the square" :after #("ask-jemal"))
  (Beat "ask-gap" "ask-gap" enid.id
   "You ask Enid whether the gap makes the whole board of no use. She puts a page at the other end and writes a line on it. ‘I can work here. I only want the end I use to meet the table so the board doesn't turn when I lean on it,’ she says. Jemal asks before moving her page. She lets him lift it by the clean edge. The problem concerns one working position, not every use of the board."
   "Enid can use the other end and wants a stable edge for her writing." :pattern "ask ?thing where she writes" :after #("ask-enid"))
  (Beat "ask-turn-square" "ask-turn-square" jemal.id
   "You ask why Jemal turned the square over during the check. He says he wanted to see whether a bit of dirt on one face was making the tool sit away from the board. He wipes his own square, puts the same arm against the same straight side, and looks again. The gap remains at the checked corner. ‘That is a useful repeat of this check, not a check of the other three corners,’ he says."
   "Jemal cleaned and turned his square to repeat the same corner check." :pattern "ask ?thing why he turned the square" :after #("check-square"))
  (Beat "ask-edge" "ask-edge" enid.id
   "Enid traces the straight side with a finger and stops before reaching the corner. ‘This is the side Jemal used for the check,’ she says. You ask if the other long side has been checked too. She says no. Jemal nods: a square set against one known side gives a line across that side. If the group later needs the other edge, they must check it separately. The paper strip remains loose."
   "Enid identified the reference side and left the other edge unchecked." :pattern "ask ?thing about the checked side" :after #("compare-cost"))
  (Beat "ask-paper" "ask-paper" jemal.id
   "Jemal sets a spare sheet beside the square and shows how to hold it flat. One arm lies along the paper edge; the other gives a line that meets it at the square's corner. He asks you not to crease the paper while tracing. Enid asks whether the paper line will tell her the length of either arm. ‘No. It is a corner guide, not a ruler,’ Jemal says. They can make a separate copy if you ask after the check."
   "Jemal explained how a paper tracing can show one corner without giving a length." :pattern "ask ?thing about tracing the corner" :after #("check-square"))
  (Beat "ask-page" "ask-page" enid.id
   "Enid slides her page across the loose strip that stands for the cut. A narrow part of the board lies beyond it, but the page stays on the remaining section. She asks to try lifting the page from the table edge as well. Jemal holds the board while she does. She can reach it without using the part that would be removed. This test tells her about her current page, not every possible future sheet."
   "Enid checked that her current page fits and can be lifted from the smaller part." :pattern "ask ?thing to try the page" :after #("compare-cost"))
  (Beat "ask-return" "ask-return" jemal.id
   "Jemal shows you where his square will go after the check: in his own bag, then back to the hook at home. You ask if Enid can keep it as a reminder. ‘She can keep a paper mark we make for her board, but I need the tool for other work,’ he says. Enid agrees. They can share an explanation or a tracing without changing who owns the square."
   "Jemal will keep his square; a separate paper mark can be shared." :pattern "ask ?thing about returning the square" :after #("check-square"))
  (Beat "ask-next" "ask-next" enid.id
   "You ask what Enid would tell someone using the board next. ‘I would show them the end I use and say why,’ she says. ‘If we cut it, I'd point to the new corner. If we don't, I'd show how to turn it.’ Jemal asks her to include the part they have not checked. Enid agrees that a good reminder must not turn a single corner check into a promise about every side."
   "Enid will describe the chosen working end and the limit of the single-corner check." :pattern "ask ?thing what the next person should know" :after #("compare-cost")))
 :rooms [gorse.id steps.id]
 :cast {jemal.id gorse.id enid.id gorse.id}
 :props {square.id jemal.id board gorse.id cut-result gorse.id turned-result gorse.id}
 :local {board (Entity "feature" "Enid board" #("board") "The board Enid uses for paper work.") cut-result (Entity "feature" "the cut end" #("cut end") "The chosen end after Jemal cuts the checked corner.") turned-result (Entity "feature" "the turned end" #("turned end") "The other working end with the board left whole.")}
 :fixtures [square.id board cut-result turned-result]
 :aliases {jemal.id #("jemal") enid.id #("enid")}
 :answers {"board" board-answer "corner" corner-answer "tool" tool-answer "limit" limit-answer}
 :village village))
(defclass JemalCorner [story-type]
  (setv entities (| story-type.entities {"jemal-corner-guide"
    (Entity "item" "Jemal's paper corner guide" #("corner guide" "paper guide")
      "Two lines drawn along Jemal's square meet at a corner. Line them up with two edges to compare one corner; they do not measure a length.")})
    beats (+ story-type.beats #((Beat "made-corner-guide" "make-corner-guide" jemal.id
      "Jemal lays a clean piece of paper flat against his square. He traces along both arms and marks the point where the two lines meet. You line the two drawn lines up with the same two edges of a small practice corner, and the lines meet them. ‘It is a copy of one corner, not a ruler,’ Jemal says. Enid asks whether it checks every corner of a cover. ‘No. Match it to each corner you want to check.’ Jemal gives you the separate paper guide and keeps his square."
      "Jemal gave you a paper tracing of one corner; it does not measure a length." :after #("check-square") :reveal #(#("jemal-corner-guide" "pack")) :pattern "ask ?thing for a paper corner guide")))
    answers (| story-type.answers {"what can the paper corner check" (fn [w] (if (in "made-corner-guide" w.story) "Match the two lines to two edges to compare one corner; the guide does not measure a length." "Jemal has not made a paper corner guide."))})))
(setv story-type JemalCorner)
(setv entry-room gorse.id anchor-facts #("jemal-kade-square" "jemal-kade" "gorsewell-29-gorse-way" "enid-pike" "gorse-way" "well-steps")
 walkthroughs {"finish-cut" #("ask jemal about the board" "ask enid about the gap" "check the corner with jemal" "compare the two uses with enid" "choose the cut with enid" "mark the agreed cut with jemal" "finish with the cut board and enid") "finish-turn" #("ask jemal about the board" "ask enid about the gap" "check the corner with jemal" "compare the two uses with enid" "choose to turn the board with enid" "show the turned board with jemal" "finish with the turned board and enid")})
(setv optional-walkthroughs {"finish-turn" #("ask jemal about the board" "ask jemal about lending the square" "ask enid about the gap" "ask enid where she writes" "check the corner with jemal" "ask jemal why he turned the square" "ask jemal about tracing the corner" "ask jemal how a paper corner works" "ask jemal about returning the square" "ask jemal for a paper corner guide" "compare the two uses with enid" "ask enid about the checked side" "ask enid to try the page" "ask enid what the next person should know" "ask enid to try both ends" "choose to turn the board with enid" "show the turned board with jemal" "finish with the turned board and enid")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
