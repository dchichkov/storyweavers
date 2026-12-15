"Rin's bottle finds a slope."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "rin-dan-water-bottle")
      rin (v.fact "rin-dan")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      board "rin-slope-board"
      wedge "rin-slope-wedge"
      cloth "rin-slope-cloth"
      mark "rin-slope-mark"
      tray "rin-slope-tray")

(assert (= (bottle.one "owner") rin.id))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "shape") "oval")))
(assert (bottle.allowed? "shift" rin.id))
(assert (and (= (get rin.fields "pronouns") "they")
             (= (get moss.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("rin-dan-water-bottle" "rin-dan" "moss-dan"
                     "maplefold-23-red-sill" "red-sill"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn prediction [w]
  (if (in "predict" w.story)
    "Rin thought the bottle would stay where they put it on its side."
    "Rin hasn't made a prediction yet."))

(defn first-roll [w]
  (cond
    (in "first-roll" w.story)
      "Rin set the bottle on its side; it rolled down the raised board onto the cloth. That was the first try."
    (in "set-bottle" w.story)
      "Rin has set the bottle on its side on the raised board. The first try isn't over yet."
    True
      "The first try hasn't happened yet."))

(defn board-state [w]
  (cond
    (in "lower-board" w.story)
      "The board is flat on the street. The wedge is beside it."
    (in "raise-board" w.story)
      "One end of the board rests on the wedge. The other end is low."
    True
      "The board is flat on the street; the wedge is beside it."))

(defn test-state [w]
  (cond
    (in "side-roll" w.story)
      "The bottle rolled down the board a second time and stopped in the tray."
    (in "side-start" w.story)
      "Rin has set the bottle on its side at the mark for the second roll."
    (in "choose-slope" w.story)
      "You chose another roll on the raised board. Rin hasn't set the bottle at the mark yet."
    (in "upright-nudge" w.story)
      "Rin gave the upright bottle a small push on the flat board. It stayed up."
    (in "stand-bottle" w.story)
      "Rin has stood the bottle on the flat board, ready for a small push."
    (in "choose-flat" w.story)
      "You chose to try the bottle upright on a flat board. Rin hasn't stood it there yet."
    (in "compare" w.story)
      "You can choose an upright try on the flat board or another sideways roll on the slope."
    True
      "No second test has been chosen."))

(defn tray-place [w]
  (at-item w tray))

(setv story-type
 (connected-story
  "Rin's Bottle Takes a Turn"
  street.id
  "A red bottle gives a little clack against Rin's boot on Red Sill. ‘It didn't do that at home,’ Rin says. They catch it before it can move again. Moss has brought a short board, a wedge, and a cloth outside. Rin wants to know what their bottle will do; Moss wants to keep it out of the road. The bottle came from Rin's shelf, and Rin is holding it."
  "Make a prediction with Rin, watch the first try, and choose a way to test the surprise."
  {"flat-end" #("upright-bottle" "The bottle stands on the flat board.")
   "slope-end" #("bottle-in-tray" "The bottle rests in the catch tray.")}
  #(
   (Beat "predict" "predict-bottle" rin.id
    "Rin holds the small red bottle in both hands. ‘If I lay it on that board, it'll stay there,’ they say. They turn it so you can see its oval shape and its steel base. Moss looks at the board and then at the wedge. ‘I want to see your guess before we try it,’ Moss says. Rin grins. ‘That's my guess.’"
    "Rin predicted that the bottle would stay on its side."
    :pattern "predict the bottle with ?thing")

   (Beat "raise-board" "raise-board" moss.id
    "You slide the wedge under one end of the short board. The other end stays on the paving, and the board now slopes toward the cloth. Moss pats the cloth flat near the low end. ‘There,’ they say, ‘we can see the whole way down.’ Rin holds the bottle close and looks along the board. Neither of them has put the bottle on it yet."
    "You raised one end of the board on the wedge."
    :after #("predict") :reveal #(#(board wedge))
    :pattern "raise the board with ?thing")

   (Beat "set-bottle" "set-bottle" rin.id
    "Rin lays their bottle on its side near the high end of the board. The red side touches the wood, and their hand stays close for a moment. ‘I said it would stay,’ they tell Moss. Moss crouches beside the cloth, watching the low end. Rin lets go. There is a tiny sound as the bottle begins to move under its own weight."
    "Rin set the bottle on its side on the raised board."
    :after #("raise-board") :reveal #(#(bottle.id board))
    :pattern "start the first try with ?thing")

   (Beat "first-roll" "watch-first-roll" rin.id
    "The bottle turns, bumps along the board, and lands on the cloth with a soft thump. Rin's mouth opens. ‘I forgot the board was up!’ They had looked at the bottle, not the slope beneath it. Moss keeps a hand near the cloth but doesn't touch the bottle. ‘We can try something else,’ they say. Rin smiles at the red bottle lying there."
    "The bottle rolled from the board onto the cloth."
    :after #("set-bottle") :reveal #(#(bottle.id cloth))
    :pattern "watch the first roll with ?thing")

   (Beat "mark-start" "mark-start" board
    "You draw a short chalk line across the high end of the board. Moss holds the board steady while you do it. The white line is easy to see against the wood. Rin points to it. ‘I can start there next time,’ they say. The bottle is still on the cloth; the line doesn't move it or tell you which way it will turn."
    "You marked a starting line on the raised board."
    :after #("first-roll") :reveal #(#(mark board))
    :pattern "draw a starting line on ?thing")

   (Beat "hear-ideas" "hear-ideas" moss.id
    "Moss taps the paving beside the wedge. ‘We could make the board flat and stand the bottle up. Or we could leave the slope and let it roll again, with a tray at the bottom.’ Rin likes the sound of both. They want to see whether the bottle can stay still, but they also want to hear another thump. Moss waits for your suggestion."
    "Moss offered a flat upright test and another roll on the slope."
    :after #("mark-start") :pattern "hear the test ideas from ?thing")

   (Beat "compare" "compare-ends" rin.id
    "Rin points first at the base of the bottle and then at its red side. ‘These won't touch the board the same way,’ they say. They don't pick it up yet. You can suggest standing it on its base on the flat board, or sending it down the slope on its side again. Moss finds a shallow tray nearby and waits, without placing it."
    "Rin compared the base and side before the choice."
    :after #("hear-ideas") :pattern "compare the bottle surfaces with ?thing")

   (Beat "choose-flat" "choose-flat" rin.id
    "‘Let's try it standing up on the flat board,’ you say. Rin nods, then holds a hand above the bottle without lifting it. ‘I'll give it just a little push when it's ready.’ Moss reaches toward the wedge but waits for you to help lower the board. For now the bottle remains on the cloth, and the board remains raised."
    "You chose an upright test on the flat board."
    :after #("compare") :group "test-choice"
    :pattern "choose the upright test with ?thing")

   (Beat "lower-board" "lower-board" board
    "You lift the high end a little while Moss pulls the wedge clear. Together you lower the board onto the paving. It lands with a wooden knock, and the chalk line stays at the same end. Rin presses a fingertip on each end to check that the board doesn't wobble. The red bottle is still lying on the cloth, just beside the board."
    "You and Moss lowered the board flat."
    :after #("choose-flat") :reveal #(#(board street.id))
    :pattern "lower the test board beside ?thing")

   (Beat "stand-bottle" "stand-bottle" rin.id
    "Rin lifts their bottle from the cloth and stands it on its steel base beside the chalk line. They take their hand away slowly. It stays upright. Moss brings their eyes down to the level of the board. ‘Now we can see what a little push does,’ they say. Rin holds one finger ready, but waits for you to say when."
    "Rin stood the bottle upright on the flat board."
    :after #("lower-board") :reveal #(#(bottle.id board))
    :pattern "stand the bottle with ?thing")

   (Beat "upright-nudge" "nudge-upright" rin.id
    "At your word, Rin gives the upright bottle a small push with one finger. It rocks and settles on its base without falling. Rin tries to make the same sound again with their mouth: ‘Clack, clack.’ Moss laughs. ‘That was a little push on a flat board,’ they say. Rin looks pleased that this time the bottle stayed where they could reach it."
    "The upright bottle moved from side to side and stayed on its base."
    :after #("stand-bottle") :pattern "signal the small nudge to ?thing")

   (Beat "flat-end" "finish-upright" moss.id
    "Moss puts the wedge beside the cloth and looks at the upright bottle. Rin leaves it on the flat board for a moment, with the chalk line showing behind it. ‘I thought it would stay before,’ they say. ‘This time it did.’ Moss smiles down at the bottle. ‘It might be waiting for a pair of boots,’ they say quietly."
    "The bottle remains upright on the flat board."
    :after #("upright-nudge") :pattern "finish the upright try with ?thing")

   (Beat "choose-slope" "choose-slope" rin.id
    "‘Let's see it roll down again,’ you say. Rin gives a quick clap. ‘From the white line this time!’ Moss wants the tray at the low end before Rin lets go. The bottle remains on the cloth, and the board stays on the wedge. Rin bends toward the bottle, then waits while you make room for the tray."
    "You chose another sideways roll on the raised board."
    :after #("compare") :group "test-choice"
    :pattern "choose the rolling test with ?thing")

   (Beat "set-tray" "set-catch-tray" moss.id
    "Moss brings the shallow tray over, and you set it at the low end of the board. Its rim meets the edge of the cloth with a little scrape. Rin crouches beside it and checks that they can see inside. ‘A red boat might fit,’ they say. Moss points back up to the white line. The bottle is still on the cloth."
    "You placed the catch tray at the foot of the board."
    :after #("choose-slope") :reveal #(#(tray street.id))
    :pattern "set the catch tray with ?thing")

   (Beat "side-start" "set-side-start" rin.id
    "Rin picks up their bottle and lays it on its side at the chalk line. They keep one hand on it, so it cannot roll yet. Moss holds the board beside the wedge and looks down toward the tray. ‘Tell me when you can see both ends,’ Rin says. You move a little to one side, where the line and the tray are both visible."
    "Rin set the bottle sideways at the line and held it."
    :after #("set-tray") :reveal #(#(bottle.id board))
    :pattern "set the sideways start with ?thing")

   (Beat "side-roll" "release-sideways" rin.id
    "You say you can see, and Rin lifts their hand. The bottle turns down the board, crosses the cloth, and bumps into the tray. The tray rattles once. Rin looks from the line to the bottle. ‘It went down again!’ Moss touches the empty board. ‘And the tray gave it a different place to stop.’ Rin leans over the rim without taking it out."
    "The bottle rolled from the line into the tray."
    :after #("side-start") :reveal #(#(bottle.id tray))
    :pattern "signal the sideways release to ?thing")

   (Beat "slope-end" "finish-sideways" moss.id
    "Rin sits back on their heels and watches the bottle in the tray. The chalk line is still up at the high end, and the cloth lies between the board and the tray. Moss gives the tray a light tap; the bottle stays inside. ‘It hasn't got a sail,’ Rin says quietly. ‘Perhaps that's why it came by board.’"
    "The bottle remains in the catch tray."
    :after #("side-roll") :pattern "finish the rolling try with ?thing")

   (Beat "bottle-story" "ask-bottle-story" rin.id
    "‘It's mine,’ Rin says, with a quick smile. ‘I brought it from my shelf. I use it for a drink, but there's no water in it for this try.’ They show you the shape with their hands rather than reaching for it. The red finish is plain, without a mark to show which way the bottle has turned. Rin likes the colour anyway."
    "Rin described their bottle and its usual use."
    :after #("predict") :pattern "ask ?thing about the red bottle")

   (Beat "slope-story" "ask-slope-story" moss.id
    "Moss points to the chalk dust on their finger. ‘I saw the bottle go from the high end to the low end on that first try. Rin noticed the raised board only after it moved.’ They hold one hand higher than the other to show the slope they saw. ‘I was watching where it might stop,’ Moss adds, ‘not just where it started.’"
    "Moss described what they watched during the first roll."
    :after #("first-roll") :pattern "ask ?thing about the first slope")

   (Beat "rin-story" "ask-rin-story" rin.id
    "Rin holds up one finger and then spreads both hands wide. ‘A little push, or a big roll,’ they say. ‘I wanted to see both, but we can start with one.’ They remember the first thump on the cloth and make the sound again, softer this time. ‘That one was a surprise. I didn't know I could forget a whole slope.’"
    "Rin recalled the two ideas and their surprise."
    :after #("compare") :pattern "ask ?thing about the two ideas")

   (Beat "cloth-story" "ask-cloth-story" moss.id
    "Moss rubs the edge of the cloth between a finger and thumb. ‘It made a softer sound than the paving would have,’ they say. ‘I put it near the low end before Rin let go the first time.’ Rin presses a palm to the cloth and makes a very small thump. Moss listens. ‘That one didn't surprise me,’ they say."
    "Moss recalled the cloth catching the first roll."
    :after #("first-roll") :pattern "ask ?thing about the soft cloth")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {rin.id street.id moss.id street.id}
  :props {bottle.id rin.id board street.id wedge street.id cloth street.id
          mark None tray None}
  :local {
    board (Entity "feature" "the test board" #("board")
      "A short wooden board, with room for Rin's bottle.")
    wedge (Entity "feature" "the wooden wedge" #("wedge")
      "A small wooden wedge that can support one end of the board.")
    cloth (Entity "feature" "the soft cloth" #("cloth")
      "A folded cloth beside the board's low end.")
    mark (Entity "feature" "the starting line" #("line")
      "A short white chalk line across one end of the board.")
    tray (Entity "feature" "the catch tray" #("tray")
      "A shallow tray with a rim.")
  }
  :fixtures [bottle.id board wedge cloth mark tray]
  :open-holders {board "on" wedge "on" cloth "on" tray "in"}
  :aliases {rin.id #("rin") moss.id #("moss") bottle.id #("bottle")}
  :answers {
    "where is rins bottle" bottle-place
    "what did rin predict" prediction
    "what happened on the first try" first-roll
    "what is the board doing" board-state
    "what is the second test" test-state
    "where is the catch tray" tray-place
  }
  :village v))

(setv common
 #("predict the bottle with rin"
   "where is rins bottle"
   "raise the board with moss"
   "where is rins bottle"
   "start the first try with rin"
   "where is rins bottle"
   "watch the first roll with rin"
   "where is rins bottle"
   "draw a starting line on board"
   "where is rins bottle"
   "hear the test ideas from moss"
   "compare the bottle surfaces with rin"))

(setv flat-route
 #("choose the upright test with rin"
   "where is rins bottle"
   "lower the test board beside board"
   "where is rins bottle"
   "stand the bottle with rin"
   "where is rins bottle"
   "signal the small nudge to rin"
   "where is rins bottle"
   "finish the upright try with moss"))

(setv slope-route
 #("choose the rolling test with rin"
   "where is rins bottle"
   "set the catch tray with moss"
   "where is rins bottle"
   "set the sideways start with rin"
   "where is rins bottle"
   "signal the sideways release to rin"
   "where is rins bottle"
   "finish the rolling try with moss"))

(setv extra-talk
 #("ask rin about the red bottle"
   "ask moss about the first slope"
   "ask rin about the two ideas"
   "ask moss about the soft cloth"))

(setv walkthroughs
 {"flat-end" (+ common flat-route)
  "slope-end" (+ common slope-route)})

(setv optional-walkthroughs
 {"flat-end" (+ common extra-talk flat-route)
  "slope-end" (+ common extra-talk slope-route)})
