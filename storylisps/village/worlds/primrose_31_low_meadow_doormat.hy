"An arrow on a paper strip, and two ways to keep its place."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-31-low-meadow-doormat")
      home (v.fact "primrose-31-low-meadow")
      street (v.fact "low-meadow")
      road (v.fact "primrose-road")
      blythe (v.fact "blythe-pope")
      abel (v.fact "abel-nunn")
      strip "cuff-arrow-paper-strip"
      arrow "cuff-arrow-chalk-mark"
      board "cuff-arrow-small-board"
      stone "cuff-arrow-smooth-stone")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" blythe.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get blythe.fields "pronouns") "she")
             (= (get abel.fields "pronouns") "he")
             (in abel.id (blythe.targets "neighbor"))))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("primrose-31-low-meadow-doormat"
                     "primrose-31-low-meadow"
                     "low-meadow"
                     "primrose-road"
                     "blythe-pope"
                     "abel-nunn"))

(defn strip-place [w]
  (at-item w strip))

(defn arrow-place [w]
  (if (.get w.story "brush-away")
    "The chalk arrow was brushed away. It is no longer on the strip."
    "The chalk mark is on the paper strip."))

(defn arrow-memory [w]
  (if (.get w.story "trace-arrow")
    "You finished tracing the arrow. Its point faced the torn corner of the strip."
    "You haven't done the tracing of the chalk arrow yet."))

(defn abel-move [w]
  (if (.get w.story "brush-away")
    "Abel brushed at the small brown bits, rubbed away the arrow, and picked up the strip."
    "Abel hasn't brushed the strip or picked it up."))

(defn blythe-plan [w]
  (cond
    (.get w.story "hand-finish")
      "Blythe holds the folded strip and plans to take it inside."
    (.get w.story "board-finish")
      "The strip is under the stone on the board, ready for Blythe to study outside."
    (.get w.story "fold-strip")
      "Blythe has folded the strip and holds it; she hasn't taken it inside."
    (.get w.story "hand-transfer")
      "Blythe has the strip in her hand, still open."
    (.get w.story "weight-strip")
      "The strip is on the board with the stone holding it."
    (.get w.story "board-transfer")
      "The strip is on the board; the stone isn't on it yet."
    (.get w.story "choose-hand")
      "Blythe wants to fold the strip and carry it inside, but Abel still has it."
    (.get w.story "choose-board")
      "Blythe wants to study the strip on the board, but Abel still has it."
    (.get w.story "weigh-plans")
      "Blythe is thinking about her hand and the board. She hasn't chosen."
    True
      "Blythe hasn't decided what to do with the strip."))

(defn mat-place [w]
  (at-item w mat.id))

(setv story-type
  (connected-story
    "Blythe and the Vanishing Arrow"
    street.id
    "A paper strip sails out of Blythe Pope's hand and lands on Low Meadow. A small white mark faces up. Abel Nunn bends toward it with the edge of his sleeve, but Blythe calls, ‘Wait! That's the bit that tells me which way round it goes.’ A few small brown bits have come out with the paper. The three of you are outside; Blythe's home remains closed."
    "Save what you can learn from the mark, then help Blythe decide where to keep the strip."
    {"hand-finish" #("strip-in-hand" "Blythe holds the folded strip, ready to take it home.")
     "board-finish" #("strip-on-board" "The strip lies on the board under the smooth stone.")}
    #(
      (Beat "call-blythe" "call-blythe" blythe.id
        "Blythe steps into the light beside the fallen strip. ‘I drew an arrow on that for my cuff,’ she says. ‘One end is meant to face the cuff edge. I was coming out to show Abel before I folded it away.’ She holds her hands open. A breeze moves her sleeve, but the strip stays where it fell."
        "Blythe explained why the arrow matters."
        :pattern "call ?thing into the light")

      (Beat "ask-fold" "ask-fold" abel.id
        "Abel crouches beside the paper without touching it. ‘I thought the ends were alike,’ he says quietly. The torn corner and the straight end are easy to tell apart once Blythe points them out. He wants her to have a clean strip to work from. ‘I can brush those brown bits off,’ he offers, bringing his sleeve a little closer."
        "Abel noticed the different ends and offered to brush the strip."
        :after #("call-blythe")
        :pattern "ask ?thing about the fold")

      (Beat "trace-arrow" "trace-arrow" arrow
        "You follow the little chalk line without rubbing it. At one end the line divides into two short strokes: the point faces the torn corner. Blythe bends close enough to see. ‘That end to the cuff edge,’ she says. The other end is straight. Abel holds his sleeve back while you both look, and the white mark stays on the paper."
        "The arrow pointed toward the torn corner."
        :after #("ask-fold")
        :pattern "trace ?thing with your finger")

      (Beat "show-corner" "show-corner" blythe.id
        "You point from the arrow to the torn corner. Blythe follows the line with a finger held just above it. ‘I drew that after I tried the strip against the cuff,’ she says. ‘I don't want to turn it round by mistake.’ She asks you to remember the corner as well. Abel watches from the other side of the paper."
        "Blythe and the visitor noticed which corner the arrow faced."
        :after #("trace-arrow")
        :pattern "show the corner to ?thing")

      (Beat "brush-away" "brush-away" abel.id
        "Abel gives the small brown bits a quick brush with his sleeve. The white arrow goes with them. ‘Oh,’ he says. He picks up the strip and turns it toward the light, but the chalk has gone. Blythe reaches out, then stops. Abel holds the paper by its straight end. ‘I wanted to clean it, not take your mark away.’"
        "Abel brushed away the arrow and picked up the strip."
        :after #("show-corner")
        :reveal #(#(arrow None) #(strip abel.id))
        :pattern "brush the strip with ?thing")

      (Beat "compare-ends" "compare-ends" blythe.id
        "‘The torn corner,’ you say, pointing to the end away from Abel's hand. Blythe nods. ‘Yes. I saw it too, just before it went.’ Abel holds that end still while she compares it with the straight one. She doesn't need to draw a new arrow this instant; the different ends let her keep the direction in mind."
        "Blythe used the remembered arrow and the torn corner to recover the direction."
        :after #("brush-away")
        :pattern "compare the ends with ?thing")

      (Beat "weigh-plans" "weigh-plans" blythe.id
        "Blythe looks toward her door, then at the small board beside you. ‘I could fold the strip and take it in. Or I could leave it open on the board and study it here a little longer.’ Abel offers the smooth stone to hold it if she wants the board. He still has the strip. Blythe asks which plan you think will help her."
        "Blythe considered carrying the strip or studying it on the board."
        :after #("compare-ends")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-hand" "choose-hand" blythe.id
        "‘My hand, then,’ Blythe says. ‘I want to take it in before I start work on the cuff.’ She shows Abel how she means to fold the torn end over the straight end, without making the fold yet. ‘That way I'll remember which end I put on top.’ Abel keeps hold of the paper until she is ready to receive it."
        "Blythe chose to carry the strip; Abel still holds it."
        :after #("weigh-plans")
        :group "strip-choice"
        :pattern "choose the hand plan with ?thing")

      (Beat "hand-transfer" "hand-transfer" abel.id
        "Abel passes the open strip to Blythe, straight end first. She takes it between finger and thumb, leaving the torn corner visible at the other end. ‘I have it,’ she says. He lets go and puts his hands in his pockets. The board remains empty, and the stone stays beside it. Blythe turns the paper gently in the light."
        "Abel gave the open strip to Blythe."
        :after #("choose-hand")
        :reveal #(#(strip blythe.id))
        :pattern "pass the strip to blythe with ?thing")

      (Beat "fold-strip" "fold-strip" blythe.id
        "Blythe brings the torn end over the straight end and presses a small crease with her thumb. ‘Torn end on top,’ she says. She opens it just enough to check the corner, then closes it again. The strip stays in her hand. Abel smiles. ‘That is a better use for a sleeve than mine was,’ he says, and she laughs."
        "Blythe folded the strip with the torn end on top."
        :after #("hand-transfer")
        :pattern "fold the strip with ?thing")

      (Beat "hand-finish" "hand-finish" blythe.id
        "Blythe holds the folded paper against her palm. ‘I'll take this in and try the cuff again,’ she says. ‘The torn end goes to the cuff edge.’ She starts toward her front path, then turns to thank you and Abel. The board and stone remain on Low Meadow; the strip is in her hand, ready to go with her."
        "Blythe kept the folded strip in her hand."
        :after #("fold-strip")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-board" "choose-board" blythe.id
        "‘The board, please,’ Blythe says. ‘I want to see both ends while I think about the cuff.’ She points to a clear place on the board. Abel offers to lay the strip there, and she asks for the torn corner to face her. He has not moved it yet. The stone is still beside the board, not on the paper."
        "Blythe chose to study the strip on the board; Abel still holds it."
        :after #("weigh-plans")
        :group "strip-choice"
        :pattern "choose the board plan with ?thing")

      (Beat "board-transfer" "board-transfer" abel.id
        "Abel lays the strip flat on the small board, with the torn corner toward Blythe. He takes his hand away. The paper rests open, its straight end and torn end both visible. ‘There,’ he says. Blythe leans over it and keeps one hand near the board as a little air passes along the street. The stone remains beside them."
        "Abel placed the open strip on the board."
        :after #("choose-board")
        :reveal #(#(strip board))
        :pattern "lay the strip out with ?thing")

      (Beat "weight-strip" "weight-strip" blythe.id
        "Blythe places the smooth stone on the middle of the strip. Both ends remain visible. ‘I can turn the board without losing my place,’ she says, and gives it a small turn to try. Abel watches the paper stay under the stone. She points at the torn corner again and smiles. ‘That is the end I want at the cuff.’"
        "Blythe weighted the strip on the board with the stone."
        :after #("board-transfer")
        :reveal #(#(stone strip))
        :pattern "weight the strip with ?thing")

      (Beat "board-finish" "board-finish" blythe.id
        "Blythe studies the open strip in the light. ‘I can see what I need now,’ she says. The stone holds the middle, leaving the torn corner and straight end clear. Abel stands back so she can turn the board toward herself. She doesn't fold the paper or take it inside yet; for now it stays on the board."
        "The open strip remained weighted on the board."
        :after #("weight-strip")
        :pattern "finish the board plan with ?thing")

      (Beat "mat-memory" "mat-memory" blythe.id
        "‘I wiped my boots on my doormat before I came out,’ Blythe says. ‘It's the plain brown coir one. It was dry when I saw it.’ She had thought the small brown bits might have come from there, though she didn't see them fall. The mat is inside at her home; she doesn't ask you to fetch or move it."
        "Blythe described the mat she saw before coming outside."
        :pattern "ask ?thing about the mat")

      (Beat "abel-hurry" "abel-hurry" abel.id
        "Abel glances at the loose small brown bits. ‘I mend small things all day,’ he says, ‘and I like a clear surface. Sometimes my hand starts before I've asked what I'm clearing.’ He gives a small, sorry smile. ‘Blythe has a better eye for this paper than I do. I should listen to her about the marks on it.’"
        "Abel explained why he wanted a clear surface."
        :pattern "ask ?thing about clear paper")

      (Beat "board-detail" "board-detail" board
        "The small board has a flat face and enough room for the strip to lie open. Its edge is smooth under your finger. Beside it is a rounded stone, small enough to leave both ends of the paper showing if placed in the middle. Blythe says she brought the board out to give Abel a clear view of her work."
        "The board offers a flat place to study the strip."
        :pattern "study ?thing in the light")

      (Beat "arrow-recall" "arrow-recall" blythe.id
        "Blythe holds one finger out as if the strip were still beneath it. ‘The point faced the torn corner,’ she says. ‘I saw that when you showed me. The corner is the end I tried against the cuff.’ She pauses, then points toward her sleeve. ‘I wanted to be able to find that end again after folding the paper.’"
        "Blythe recalled what she saw when the arrow was visible."
        :after #("show-corner")
        :pattern "remember the arrow with ?thing")

      (Beat "abel-apology" "abel-apology" abel.id
        "‘I'm sorry I rubbed it away,’ Abel says to Blythe. ‘You had a reason for that little line, and I didn't stop to ask before I brushed.’ Blythe gives him a quick smile. ‘We saw which way it pointed. Help me keep the ends straight now.’ Abel nods. He doesn't claim that the chalk can still be read."
        "Abel said sorry for removing the chalk arrow."
        :after #("brush-away")
        :pattern "hear the apology from ?thing")

      (Beat "cuff-question" "cuff-question" blythe.id
        "Blythe touches the edge of her sleeve. ‘I was trying the strip here before I drew the arrow,’ she says. ‘The torn corner is the end I want at the cuff edge. The straight end reaches farther up.’ She spreads her fingers to show the short distance. ‘It isn't a long piece, but I still want it the right way round.’"
        "Blythe explained how the strip relates to her cuff."
        :after #("compare-ends")
        :pattern "ask ?thing about the cuff")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {blythe.id street.id abel.id street.id}
    :props {mat.id home.id
            strip street.id
            arrow strip
            board street.id
            stone street.id}
    :local {strip (Entity "feature" "paper strip" #("strip")
                    "A narrow strip of paper with a torn corner and a straight end.")
            arrow (Entity "feature" "chalk mark" #("mark" "chalk arrow")
                    "A small white chalk arrow. Its point faces the torn corner.")
            board (Entity "feature" "small board" #("board")
                    "A small board with a flat face and smooth edges.")
            stone (Entity "feature" "smooth stone" #("stone")
                    "A small rounded stone.")}
    :fixtures [mat.id strip arrow board stone]
    :open-holders {strip "on" board "on"}
    :aliases {blythe.id #("blythe") abel.id #("abel") mat.id #("doormat" "mat")}
    :answers {"where is the paper strip" strip-place
              "where is the chalk mark" arrow-place
              "what did the arrow show" arrow-memory
              "what did abel do" abel-move
              "what will blythe do" blythe-plan
              "where is the doormat" mat-place}
    :village v))

(setv common
  #("call blythe into the light"
    "where is the paper strip"
    "where is the chalk mark"
    "ask abel about the fold"
    "trace chalk mark with your finger"
    "what did the arrow show"
    "show the corner to blythe"
    "where is the paper strip"
    "where is the chalk mark"
    "brush the strip with abel"
    "where is the paper strip"
    "where is the chalk mark"
    "what did abel do"
    "compare the ends with blythe"
    "weigh the choices with blythe"
    "what will blythe do"))

(setv hand-route
  #("choose the hand plan with blythe"
    "what will blythe do"
    "where is the paper strip"
    "pass the strip to blythe with abel"
    "where is the paper strip"
    "what will blythe do"
    "fold the strip with blythe"
    "what will blythe do"
    "finish the hand plan with blythe"))

(setv board-route
  #("choose the board plan with blythe"
    "what will blythe do"
    "where is the paper strip"
    "lay the strip out with abel"
    "where is the paper strip"
    "what will blythe do"
    "weight the strip with blythe"
    "where is the paper strip"
    "what will blythe do"
    "finish the board plan with blythe"))

(setv walkthroughs
  {"hand-finish" (+ common hand-route)
   "board-finish" (+ common board-route)})

(setv optional-walkthroughs
  {"board-finish"
    (+ common
       #("go to primrose road"
         "go to low meadow"
         "where is the doormat"
         "ask blythe about the mat"
         "ask abel about clear paper"
         "study small board in the light"
         "remember the arrow with blythe"
         "hear the apology from abel"
         "ask blythe about the cuff")
       board-route)})
