"Tom gives a lesson on School Brae."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "tom-gill-chalk-box")
      tom (v.fact "tom-gill")
      mara (v.fact "mara-gill")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      road (v.fact "bracken-hill")
      board "chalk-lesson-board"
      crate "chalk-lesson-crate"
      chalk "chalk-lesson-chalk"
      chip "chalk-lesson-chip"
      line "chalk-lesson-line"
      practice "chalk-lesson-practice"
      bridge "chalk-lesson-bridge"
      paper "chalk-lesson-paper"
      dots "chalk-lesson-dots")

(assert (= (box.one "owner") tom.id))
(assert (and (box.allowed? "lend" tom.id) (= (box.attribute "base") "card")))
(assert (and (= (get home.fields "access") "family")
             (= (box.one "kept-at") home.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("tom-gill-chalk-box" "tom-gill" "mara-gill"
                     "fernwick-25-school-brae" "school-brae" "bracken-hill"))

(defn box-place [w]
  (at-item w box.id))

(defn chalk-place [w]
  (at-item w chalk))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Mara said she had promised to ask Tom before moving or lending his box. Tom decides what to lend."
    "Mara has not yet told you about her promise to Tom."))

(defn drawing-state [w]
  (cond
    (in "draw-dots" w.story)
      "A broken line is on the board. A dotted path is on the paper beside it."
    (in "draw-bridge" w.story)
      "A broken line and a light bridge across its gap are on the board."
    (in "practice-touch" w.story)
      "A broken line and a small light mark are on the board."
    (in "first-line" w.story)
      "A white line stops at a gap on the board."
    True "The board has no chalk marks from this lesson yet."))

(defn lesson-state [w]
  (cond
    (in "draw-dots" w.story) "Tom has taught you to make a path of separate dots."
    (in "draw-bridge" w.story) "Tom has taught you to join the gap with a light stroke."
    (in "choose-dots" w.story) "You chose the dotted path. It has not been drawn yet."
    (in "choose-bridge" w.story) "You chose the bridge. It has not been drawn yet."
    (in "options" w.story) "Tom has offered a light bridge or a path of dots."
    (in "first-line" w.story) "Your first stroke broke the chalk. Tom is looking at the gap."
    (in "teach" w.story) "Tom has agreed to teach, but you have not tried a stroke yet."
    True "Tom has not yet agreed to teach."))

(setv story-type
  (connected-story
    "The Line With a Gap"
    street.id
    "A board lands with a bang on the pavement beside Tom Gill. Mara has set it down for a chalk lesson, but the small box in Tom's hand is still shut. ‘You teach this time,’ she says. Tom looks at you, then at the board. ‘Will you learn from me?’"
    "Let Tom teach, try a stroke, and choose what to make from the result."
    {"bridge-end" #("light-bridge" "The joined line stays on the board, with Tom's box beside it.")
     "dots-end" #("dotted-path" "The dotted paper stays on the board while Tom holds his box.")}
    #(
      (Beat "surprise" "hear-surprise" tom.id
        "Tom smiles at the bang. ‘She said she'd put it down gently.’ Mara raises both hands. Tom's voice is quiet, but he waits until you can hear him. ‘I wanted to show someone how a line can turn. Not a perfect one. Just one that gives you somewhere to go.’ He looks at the board again."
        "Tom wants to teach a line that turns."
        :pattern "ask ?thing about the surprise")
      (Beat "promise" "hear-promise" mara.id
        "Mara points at the box in Tom's hand and then pulls her finger back. ‘I promised I'd ask him before moving or lending that. I nearly offered it to you myself.’ Tom nods. ‘You can ask me instead.’ Mara gives a quick laugh. ‘There. My first lesson, and I haven't even picked up a piece of chalk.’"
        "Mara remembered her promise to ask Tom about his box."
        :after #("surprise") :pattern "ask ?thing about the promise")
      (Beat "teach" "invite-teacher" tom.id
        "‘Yes,’ Tom says when you invite him to teach. He puts his small tan box on the crate beside the board. Its plain card has a soft, dull look. Mara leans forward, ready with an idea, but Tom lifts one finger. ‘Let the learner try before we tell them what the line should look like.’"
        "Tom agreed to teach and set his box on the crate."
        :after #("promise") :reveal #(#(box.id crate))
        :pattern "invite ?thing to teach")
      (Beat "lend-chalk" "request-chalk" tom.id
        "Tom opens his box and sets a piece of white chalk on the crate. ‘You may use this piece,’ he says. ‘The box stays with me.’ Mara asks whether you should draw a turn straight away. ‘First, a long line,’ Tom says. He moves back to give you room, watching your hand rather than taking it."
        "Tom lent a piece of chalk for the lesson."
        :after #("teach") :reveal #(#(chalk crate))
        :pattern "ask ?thing for chalk")
      (Beat "first-line" "try-long-line" tom.id
        "You pick up the chalk and press hard as you draw. It gives a sharp little crack. A white line runs across the board, then stops; a bit lands beside the shorter piece. ‘Oh,’ you say. Mara starts to reach for the box, but stops. Tom bends close to the gap. ‘Wait. That's something I can show you.’"
        "The hard first stroke broke the chalk and left a gap."
        :after #("lend-chalk")
        :reveal #(#(chalk board) #(chip board) #(line board))
        :pattern "try a long line with ?thing")
      (Beat "study" "study-break" tom.id
        "Tom points to the thick beginning of your line, then to the gap. ‘You pushed all the way down. I do that when I want a mark to come out quickly.’ He touches the board with one finger. A little white dust stays on it. ‘A smaller piece can still draw. Try letting it do less work.’"
        "Tom noticed the pressure and changed his lesson."
        :after #("first-line") :pattern "study the break with ?thing")
      (Beat "options" "hear-options" tom.id
        "Mara wants an arrow at the end. Tom considers it, then shakes his head. ‘First we can join the gap with one light bridge. Or we can make a path of dots on paper, with a little space after each one.’ He looks at you. ‘Both use the short piece. Which would you like to learn?’"
        "Tom offered two ways to learn using the short chalk."
        :after #("study") :pattern "hear the choices from ?thing")
      (Beat "choose-bridge" "choose-bridge" tom.id
        "You choose the bridge. Tom traces the air above the gap without touching the board. ‘One side to the other, slowly enough to see where you're going.’ Mara puts her hands behind her back. ‘I'll save my arrow for another day.’ Nothing has been added to the line yet; Tom waits for your hand."
        "You chose to learn a light bridge."
        :after #("options") :group "lesson-choice"
        :pattern "choose the bridge with ?thing")
      (Beat "practice-touch" "practice-touch" tom.id
        "You use the short piece to make a small mark at the edge of the board. It is pale, but it shows. ‘That much is enough,’ Tom says. He holds his own hand above yours to show the space between his fingers and the board, then takes it away. The gap in the long line is still open."
        "You practiced a light touch on the board."
        :after #("choose-bridge") :reveal #(#(practice board))
        :pattern "practice a light touch with ?thing")
      (Beat "draw-bridge" "draw-bridge" tom.id
        "You set the chalk at one end of the gap and draw lightly across. The new mark is thinner than the first, but it reaches the other side. Tom follows it with his eyes. ‘See? You can tell where you changed your hand.’ You set the chalk on the board. Mara bends to see the pale join."
        "You joined the gap with a light stroke."
        :after #("practice-touch") :reveal #(#(bridge board) #(chalk board))
        :pattern "draw the bridge with ?thing")
      (Beat "bridge-end" "finish-bridge" tom.id
        "Tom lifts his box from the crate and sets it on the board beside the joined line. ‘I like being able to see both parts,’ he says. Mara looks from the thick white stroke to the pale bridge. ‘I was going to tell you where to draw,’ she admits. Tom grins. ‘You can ask next time.’"
        "Tom placed his box beside the joined line."
        :after #("draw-bridge") :reveal #(#(box.id board))
        :pattern "finish the bridge with ?thing")
      (Beat "choose-dots" "choose-dots" tom.id
        "You choose the dots. Tom taps the air once, twice, three times. ‘A little space gives your hand a rest. You can turn whenever you leave a space.’ Mara smiles. ‘That might make a fine arrow too.’ Tom smiles back but doesn't draw one. The dotted path has not been made yet."
        "You chose to learn a dotted path."
        :after #("options") :group "lesson-choice"
        :pattern "choose the dots with ?thing")
      (Beat "spread-paper" "spread-paper" tom.id
        "Tom brings a small sheet of paper from his pocket and spreads it on the board beside the broken line. He holds one corner while you smooth the other. ‘Let's make the path here,’ he says. ‘We can keep the first line in sight as well.’ The paper lies flat; the short chalk is still on the board."
        "Tom placed paper beside the broken line."
        :after #("choose-dots") :reveal #(#(paper board))
        :pattern "spread the paper with ?thing")
      (Beat "draw-dots" "draw-dots" tom.id
        "You touch the short chalk to the paper, lift it, and touch it down again. The first two dots are close; the next three turn away in a small curve. Tom counts under his breath. ‘You gave each one room.’ You leave the chalk on the paper. Mara follows the curve with her finger in the air."
        "You drew a dotted path and left the chalk on the paper."
        :after #("spread-paper") :reveal #(#(dots paper) #(chalk paper))
        :pattern "draw the dots with ?thing")
      (Beat "dots-end" "finish-dots" tom.id
        "Tom picks up his box from the crate and holds it while you and Mara look at the paper. ‘The spaces are part of it,’ he says. Mara follows the dots once more, without touching them. ‘I wanted a quick arrow. I didn't know a turn could take that many stops.’ Tom's quiet laugh reaches you both."
        "Tom holds his box beside the dotted paper."
        :after #("draw-dots") :reveal #(#(box.id tom.id))
        :pattern "finish the dots with ?thing")
      (Beat "witness" "ask-witness" mara.id
        "‘I saw the chalk break when you pressed down,’ Mara says. ‘I was ready to fetch another piece, and Tom stopped me by looking so interested.’ She smiles at him. ‘I thought the lesson had gone wrong. He saw a way to change it.’ Tom rubs the white dust from his finger onto his trouser leg."
        "Mara described what she saw when the chalk broke."
        :after #("study") :pattern "ask ?thing what she saw")
      (Beat "box-story" "hear-box-story" tom.id
        "Tom says the box usually lives on a shelf at home. ‘I brought it out because I wanted to draw with you. I can lend a piece without lending the whole box.’ Mara nods. ‘I remember asking you about it before. Today I nearly forgot to ask again.’ Tom gives her a quick smile."
        "Tom explained why lending a piece differs from lending his box."
        :after #("teach") :pattern "ask ?thing about his box")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {tom.id street.id mara.id street.id}
    :props {box.id tom.id board street.id crate street.id
            chalk None chip None line None practice None bridge None
            paper None dots None}
    :local {
      board (Entity "feature" "the practice board" #("board")
               "A flat board with room for a chalk lesson.")
      crate (Entity "feature" "the small crate" #("crate")
               "A small crate beside the board.")
      chalk (Entity "feature" "the white chalk" #("chalk")
               "A piece of white chalk with a dusty edge.")
      chip (Entity "feature" "the chalk chip" #("chip")
               "A small bit of white chalk.")
      line (Entity "feature" "the first line" #("line")
               "A thick white line that stops at a gap.")
      practice (Entity "feature" "the practice mark" #("practice mark")
               "A small, pale chalk mark.")
      bridge (Entity "feature" "the chalk bridge" #("bridge")
               "A thin white stroke across the gap.")
      paper (Entity "feature" "the small paper" #("paper" "sheet")
               "A small sheet of paper.")
      dots (Entity "feature" "the dotted path" #("dots" "path")
               "White dots turn across the paper.")
    }
    :fixtures [box.id board crate chalk chip line practice bridge paper dots]
    :open-holders {board "on" crate "on" paper "on"}
    :aliases {tom.id #("tom") mara.id #("mara") box.id #("chalk box" "box")}
    :answers {
      "where is toms chalk box" box-place
      "where is the chalk" chalk-place
      "what did mara promise" promise-state
      "what is on the board" drawing-state
      "what is tom teaching" lesson-state
    }
    :village v))

(setv common #("ask tom about the surprise"
               "where is toms chalk box?"
               "ask mara about the promise"
               "where is toms chalk box?"
               "invite tom to teach"
               "where is toms chalk box?"
               "ask tom for chalk"
               "where is toms chalk box?"
               "try a long line with tom"
               "where is toms chalk box?"
               "study the break with tom"
               "where is toms chalk box?"
               "hear the choices from tom"
               "where is toms chalk box?"))

(setv bridge-route #("choose the bridge with tom"
                     "where is toms chalk box?"
                     "practice a light touch with tom"
                     "where is toms chalk box?"
                     "draw the bridge with tom"
                     "where is toms chalk box?"
                     "finish the bridge with tom"))

(setv dots-route #("choose the dots with tom"
                   "where is toms chalk box?"
                   "spread the paper with tom"
                   "where is toms chalk box?"
                   "draw the dots with tom"
                   "where is toms chalk box?"
                   "finish the dots with tom"))

(setv walkthroughs
  {"bridge-end" (+ common bridge-route)
   "dots-end" (+ common dots-route)})

(setv optional-walkthroughs
  {"bridge-end" (+ common
                    #("ask mara what she saw"
                      "where is toms chalk box?"
                      "ask tom about his box"
                      "where is toms chalk box?")
                    bridge-route)
   "dots-end" (+ common
                  #("ask tom about his box"
                    "where is toms chalk box?"
                    "ask mara what she saw"
                    "where is toms chalk box?")
                  dots-route)})
