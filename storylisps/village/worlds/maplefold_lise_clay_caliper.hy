"Sid teaches a visitor to measure without letting the first try decide the answer."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      caliper (v.fact "lise-clay-caliper")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row")
      board "caliper-lesson-board"
      clay "caliper-lesson-clay"
      card "caliper-lesson-card"
      chalk "caliper-lesson-chalk"
      dent "caliper-lesson-dent"
      lines "caliper-lesson-lines")

(assert (= (caliper.attribute "base") "steel"))
(assert (and (= (caliper.one "owner") lise.id)
             (caliper.allowed? "lend" lise.id)))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (in sid.id (lise.targets "housemate")))

(setv entry-room road.id
      anchor-facts #("lise-clay-caliper" "lise-clay" "sid-clay"
                     "maplefold-25-acorn-row" "acorn-row"))

(defn caliper-place [w]
  (at-item w caliper.id))

(defn clay-state [w]
  (cond
    (in "light-touch" w.story)
      "The first dent is still visible on the clay. The later, lighter try did not close the caliper on it."
    (in "press-clay" w.story)
      "The clay has a dent where the caliper was pressed into it. The dent has not been smoothed away."
    (in "choose-press" w.story)
      "The visitor has chosen to try the caliper on the clay, but has not pressed it yet."
    True
      "The clay has no dent from this lesson. It rests on the board."))

(defn card-state [w]
  (cond
    (in "compare-gap" w.story)
      "Two chalk lines remain on the card. The gap of the caliper was compared with them, not used to rub them out or correct them."
    (in "draw-gap" w.story)
      "Two chalk lines are visible on the card. They record the visitor's first guess at the width."
    (in "choose-draw" w.story)
      "The visitor has chosen to draw a guess, but the card has not been marked yet."
    True
      "The card has no chalk lines from this lesson."))

(defn first-try [w]
  (cond
    (in "press-clay" w.story)
      "The visitor first pressed the caliper against the clay. That left a dent, which Sid used to teach a lighter approach."
    (in "draw-gap" w.story)
      "The visitor first drew a gap in chalk. Sid used the two lines to show why a guess and a measured gap are different."
    (in "choose-press" w.story)
      "The visitor has chosen to press the clay, but has not yet made that try."
    (in "choose-draw" w.story)
      "The visitor has chosen to draw a gap, but has not yet made that try."
    True
      "The visitor has not chosen a first try. Sid is willing to teach from either a touch or a drawing."))

(defn sid-lesson [w]
  (cond
    (in "light-touch" w.story)
      "Sid taught the visitor to open the caliper first and approach the clay lightly. The earlier dent remains as evidence of the first pressure."
    (in "teach-pressure" w.story)
      "Sid has shown how to open the caliper before approaching the clay. The visitor has not yet tried his lighter approach."
    (in "compare-gap" w.story)
      "Sid taught the visitor to compare the chalk guess with the opening of the caliper. The original lines are still on the card."
    (in "teach-gap" w.story)
      "Sid has asked the visitor to keep the chalk guess and compare it with the caliper, rather than quietly changing it."
    (or (in "press-clay" w.story) (in "draw-gap" w.story))
      "Sid has seen the visitor's first try. He has not yet given the lesson that follows it."
    True
      "Sid has offered to teach, but he wants to see what the visitor tries first."))

(defn owner-plan [w]
  (cond
    (or (in "press-end" w.story) (in "draw-end" w.story))
      "Lise has taken her caliper back. She lent it for this lesson, not for a later errand."
    (in "lend-caliper" w.story)
      "Lise lent her caliper for the lesson. She asked for it back when the lesson is finished."
    True
      "Lise owns the caliper. She has not yet lent it to the visitor."))

(defn why-clay [w]
  "The clay is soft enough to keep a mark. Sid wants the visitor to notice the effect of a measuring tool, as well as the gap between its ends.")

(defn whose-lesson [w]
  "Sid is teaching the visitor. Lise brought her caliper and is willing to listen; she has not asked Sid to repeat her own lesson.")

(setv story-type
  (connected-story
    "The Width of a First Try"
    road.id
    "A soft roll of clay is bending between Lise's fingers. ‘Oh! I only meant to carry it,’ she says, and sets it on a little board outside 25 Acorn Row. The roll was to be the sample for a lesson; now it already has a flat side. Sid, who is quiet and shares her home, looks at the roll and then at you. ‘There is still a round side,’ he says. Lise has brought her own caliper out from home, and Sid would like a turn at teaching. He wants to see your first attempt before he tells you what to do. Lise wants her caliper returned when you have finished. A card and a piece of chalk lie beside the clay. You can try the caliper on the clay, or draw the width you think you see. Neither choice has been made yet."
    "Let Sid teach from your first try, then return Lise's caliper."
    {"press-end" #("clay-dent" "The dent remains on the clay, and Sid's lighter approach has been tried.")
     "draw-end" #("chalk-gap" "The visitor's chalk guess remains on the card beside the clay.")}
    #(
      (Beat "ask-lise" "hear-lise" lise.id
        "Lise turns the clay so the flat side faces her. ‘That was my thumb. I thought I could carry it and the board in one hand.’ She laughs, but leaves the mark alone. ‘We can still use the round side. This is my caliper; ask me before you take it. Sid has been waiting to show someone his way of measuring.’"
        "Lise admitted making the flat side and offered Sid the lesson."
        :pattern "ask ?thing about the clay")
      (Beat "ask-sid" "hear-sid" sid.id
        "Sid speaks softly enough that Lise stops moving the board to listen. ‘I want to see what you do before I explain,’ he tells you. ‘A first try gives me something to work with.’ He points to the round side of the clay, then to the blank card. ‘You can use a tool, or make a picture of the width you expect.’"
        "Sid asked to see a first try before teaching."
        :after #("ask-lise")
        :pattern "ask ?thing about teaching")
      (Beat "lend-caliper" "borrow-caliper" lise.id
        "‘For this lesson, yes,’ Lise says. She brings her dull gray steel caliper into view and lays it on the board. ‘Please give it back at the end.’ The ends make a small click against the wood. Sid waits rather than reaching for it. The visitor may take the caliper from the board; Lise has not given it away."
        "Lise lent her caliper for this lesson and placed it on the board."
        :after #("ask-sid")
        :reveal #(#(caliper.id board))
        :pattern "ask ?thing to lend the caliper")
      (Beat "discuss-tries" "weigh-tries" sid.id
        "Sid holds a finger above the clay without touching it. ‘You could close the caliper on this side and see how it feels. Or you could draw two lines first, then compare the space with the caliper.’ Lise starts to speak, catches Sid's eye, and smiles. ‘Your lesson,’ she says. Nothing on the board has moved while they talk."
        "Sid offered a direct touch or a drawn guess."
        :after #("lend-caliper")
        :pattern "discuss the first try with ?thing")

      (Beat "choose-press" "choose-pressure" sid.id
        "‘I'll try the clay with the caliper,’ you say. Sid nods once. He does not tell you how hard to close it, and Lise keeps her hands at her sides. The clay is still on the board, and the caliper is wherever you left it. Sid asks you to use the round side rather than the flat place Lise made."
        "The visitor chose to try the caliper on the clay."
        :after #("discuss-tries") :group "first-try"
        :pattern "choose the clay with ?thing")
      (Beat "press-clay" "press-clay" caliper.id
        "You close the ends around the round side. The clay gives before you expect it to; a dent stays when you ease your hand. ‘Oh,’ you say. Sid bends close, and Lise lets out a little breath through her nose. You leave the caliper resting on the clay. The gap you felt is not quite the undisturbed width any more."
        "The visitor pressed the clay and left a visible dent."
        :after #("choose-press") :carry #(caliper.id)
        :reveal #(#(caliper.id clay) #(dent clay))
        :pattern "press the clay with ?thing")
      (Beat "teach-pressure" "learn-pressure" sid.id
        "Sid lifts the caliper from the clay and sets it on the board. ‘The clay answered the pressure,’ he says. ‘That makes the gap tell you about the squeeze as well as the width.’ He opens his fingers wide, then brings them nearer without touching. ‘Start wide. Come in slowly, and stop at the surface. You can leave that dent for us to see.’"
        "Sid connected the dent to pressure and showed a lighter approach."
        :after #("press-clay")
        :reveal #(#(caliper.id board))
        :pattern "listen to ?thing about pressure")
      (Beat "light-touch" "try-lightly" clay
        "With the caliper in your hand again, you open it before approaching the clay. Sid watches the ends rather than your face. This time you stop as they meet the round side, without closing them into it. ‘There,’ he says, and his quiet voice carries. The first dent remains; the careful second touch has not made it disappear."
        "The visitor tried Sid's lighter approach; the first dent remains."
        :after #("teach-pressure") :carry #(caliper.id)
        :pattern "try a lighter touch on ?thing")
      (Beat "press-end" "return-after-touch" lise.id
        "You give the caliper back to Lise. She turns it once in her hand, then looks at the clay rather than smoothing it. ‘I was going to tell you to be careful,’ she says to Sid. ‘You showed what careful meant.’ Sid smiles at the dent. He asks you to leave the roll on the board for a little longer."
        "Lise took back her caliper. The dent is still in the clay."
        :after #("light-touch") :carry #(caliper.id)
        :reveal #(#(caliper.id lise.id))
        :pattern "return the caliper after the touch to ?thing")

      (Beat "choose-draw" "choose-drawing" sid.id
        "‘I'll draw the gap first,’ you say. Sid slides his hand back to give you room, without moving the card or chalk. ‘Draw what you think you see, not what you think I want,’ he says. Lise watches the round side of the clay. The card is still blank; choosing a drawing has not put any lines on it."
        "The visitor chose to draw a guess at the width of the clay."
        :after #("discuss-tries") :group "first-try"
        :pattern "choose the drawing with ?thing")
      (Beat "draw-gap" "draw-gap" card
        "You draw two short chalk lines on the card, guessing the space needed for the round side of the clay. The chalk leaves a pale dust on your finger, and you set it on the card. Sid leans over the marks. ‘Keep those,’ he says, before you can rub one out. They are your first guess, not a measurement yet."
        "The visitor drew two chalk lines and left the chalk on the card."
        :after #("choose-draw")
        :reveal #(#(chalk card) #(lines card))
        :pattern "draw a guessed gap on ?thing")
      (Beat "teach-gap" "learn-gap" sid.id
        "Sid picks up the chalk and sets it back on the board, leaving the two lines untouched. ‘A drawing can hold your guess still,’ he says. ‘Now open the caliper around the clay and bring that gap over to the card. Don't move the lines to meet it.’ Lise bends to see. ‘I would have rubbed mine out already,’ she admits."
        "Sid kept the guess visible and proposed a comparison."
        :after #("draw-gap")
        :reveal #(#(chalk board))
        :pattern "listen to ?thing about the gap")
      (Beat "compare-gap" "compare-gap" caliper.id
        "You open the caliper around the round side of the clay, then carry its opening over the card. Against the two chalk lines, the gap is narrower than your guess. You set the caliper on the card without moving the lines. Sid points between the marks and the ends. ‘Now we can see both answers,’ he says, ‘and know which one was a guess.’"
        "The visitor compared the opening of the caliper with the wider chalk guess."
        :after #("teach-gap") :carry #(caliper.id)
        :reveal #(#(caliper.id card))
        :pattern "compare the chalk lines with ?thing")
      (Beat "draw-end" "return-after-drawing" caliper.id
        "Lise takes her caliper back, leaving the chalk lines on the card. ‘I like being able to see the first answer,’ she says. Sid holds the card steady while she lifts the tool; the pale lines stay where you drew them. He grins at you. ‘Next time you can guess again. Just keep the guess long enough to compare it.’"
        "Lise took back her caliper; the chalk guess remains visible."
        :after #("compare-gap")
        :reveal #(#(caliper.id lise.id))
        :pattern "return the caliper after the drawing with ?thing")

      (Beat "ask-steel" "discuss-steel" lise.id
        "Lise describes the caliper in her low voice. ‘Steel, and light enough for my hand. I keep it at home on a hook when I'm not using it.’ She spreads her fingers to show the kind of gap the ends can hold. ‘It belongs to me, so I decide when to lend it. A loan for a lesson is still a loan.’"
        "Lise described her caliper and its usual storage."
        :after #("ask-lise")
        :pattern "ask ?thing about the caliper")
      (Beat "ask-sample" "discuss-sample" sid.id
        "Sid points to the clay. ‘It keeps a mark easily. That's useful if we want to see what happened, but it can change the very width we're trying to find.’ He cups his hands without closing them. ‘You can learn from a mark without pretending it was there before your hand touched the clay.’ Lise nods and gives him room to finish."
        "Sid explained why soft clay makes pressure visible."
        :after #("ask-sid")
        :pattern "ask ?thing about the sample")
      (Beat "ask-guess" "discuss-guess" sid.id
        "‘A guess isn't a bad thing to have,’ Sid says. He taps the edge of the board, not the card. ‘It gives you something to compare with what you find. But if you change the guess before looking at it, you can't see the difference.’ Lise says, ‘That sounds like something I need to remember.’ Sid's smile is quick."
        "Sid explained why an unchanged guess can be useful."
        :after #("discuss-tries")
        :pattern "ask ?thing about guessing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lise.id road.id sid.id road.id}
    :props {caliper.id lise.id
            board road.id clay board card board chalk board
            dent None lines None}
    :local {
      board (Entity "feature" "the small board" #("board")
        "A small wooden board rests beside the public path. There is room on it for the clay, the card, the chalk, and Lise's caliper.")
      clay (Entity "feature" "the clay roll" #("clay" "roll")
        "A soft roll of clay has one flat side from Lise's thumb and another, round side for the lesson.")
      card (Entity "feature" "the lesson card" #("card")
        "A small card lies beside the clay. Its broad face has room for a pair of short chalk lines.")
      chalk (Entity "feature" "the chalk" #("piece of chalk")
        "A short piece of pale chalk, small enough to hold between finger and thumb.")
      dent (Entity "feature" "the caliper dent" #("dent")
        "A dent in the clay marks where the caliper pressed into the round side.")
      lines (Entity "feature" "the chalk lines" #("lines" "chalk marks")
        "Two pale chalk lines preserve the visitor's first guess at the width of the clay.")
    }
    :fixtures [board clay card chalk dent lines]
    :open-holders {board "on" clay "on" card "on"}
    :aliases {lise.id #("lise") sid.id #("sid")
              caliper.id #("caliper")}
    :details {
      road.id "Acorn Row is a paved public street. Outside 25 Acorn Row, a small board gives a place for the lesson."
      home.id "Lise and Sid's home is private. The lesson is outside, on the public street."
      lise.id "Lise Clay speaks in a low voice. She owns the caliper and has brought it outside."
      sid.id "Sid Clay speaks quietly. He has asked for a chance to teach the visitor."
      caliper.id "Lise's caliper is a light, dull gray pair of steel measuring ends."
    }
    :answers {
      "where is the caliper" caliper-place
      "what happened to the clay" clay-state
      "what is on the card" card-state
      "what did the visitor try" first-try
      "what did sid teach" sid-lesson
      "what did lise agree" owner-plan
      "why use clay" why-clay
      "whose lesson is this" whose-lesson
    }
    :village v))

(setv common
  #("ask lise about the clay"
    "ask sid about teaching"
    "ask lise to lend the caliper"
    "discuss the first try with sid"))

(setv walkthroughs
  {"press-end"
    (+ common #("choose the clay with sid"
                "take caliper"
                "press the clay with caliper"
                "listen to sid about pressure"
                "take caliper"
                "try a lighter touch on clay"
                "return the caliper after the touch to lise"))
   "draw-end"
    (+ common #("choose the drawing with sid"
                "draw a guessed gap on card"
                "listen to sid about the gap"
                "take caliper"
                "compare the chalk lines with caliper"
                "return the caliper after the drawing with caliper"))})

(setv optional-walkthroughs
  {"press-end"
    (+ #("ask lise about the clay"
         "ask lise about the caliper"
         "ask sid about teaching"
         "ask sid about the sample"
         "ask lise to lend the caliper"
         "discuss the first try with sid"
         "ask sid about guessing")
       #("choose the clay with sid"
         "take caliper"
         "press the clay with caliper"
         "listen to sid about pressure"
         "take caliper"
         "try a lighter touch on clay"
         "return the caliper after the touch to lise"))
   "draw-end"
    (+ #("ask lise about the clay"
         "ask lise about the caliper"
         "ask sid about teaching"
         "ask sid about the sample"
         "ask lise to lend the caliper"
         "discuss the first try with sid")
       #("choose the drawing with sid"
         "draw a guessed gap on card"
         "listen to sid about the gap"
         "take caliper"
         "compare the chalk lines with caliper"
         "ask sid about guessing"
         "return the caliper after the drawing with caliper"))})
