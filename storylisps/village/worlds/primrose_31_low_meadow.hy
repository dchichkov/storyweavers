"A paper clock and a surprise on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "primrose-31-low-meadow")
      road (v.fact "low-meadow")
      blythe (v.fact "blythe-pope")
      abel (v.fact "abel-nunn")
      sacha (v.fact "sacha-noel")
      potting-house (v.fact "primrose-potting-house")
      clock "meadow-surprise-clock"
      tray "meadow-surprise-tray"
      stool "meadow-surprise-stool"
      box "meadow-surprise-box"
      lid "meadow-surprise-lid"
      bird "meadow-surprise-bird")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") road.id))
(assert (in abel.id (blythe.targets "neighbor")))
(assert (= (get sacha.fields "pronouns") "they"))
(assert (potting-house.allowed? "manage" abel.id))

(setv entry-room road.id
      anchor-facts #("primrose-31-low-meadow" "low-meadow" "blythe-pope"
                     "abel-nunn" "sacha-noel" "primrose-potting-house"))

(defn clock-place [w]
  (at-item w clock))

(defn box-place [w]
  (at-item w box))

(defn lid-place [w]
  (at-item w lid))

(defn bird-place [w]
  (if (= (.get w.positions lid) box)
    "The paper bird is inside the closed box, out of sight."
    (at-item w bird)))

(defn joke-state [w]
  (if (in "clock-joke" w.story)
    "Abel made the ticking sound himself; the clock is paper."
    "The ticking has not yet been explained."))

(defn help-state [w]
  (cond
    (in "give-information" w.story)
      "Blythe told Abel that the box holds something light and easily bent. She did not name it to him."
    (in "wrong-guess" w.story)
      "Abel guessed that the box was empty. The sound inside showed him that he was wrong."
    True
      "Abel has not yet been told what care the box needs."))

(setv story-type
  (connected-story
    "The Clock That Ticked by Mouth"
    road.id
    "A clock on the curb ticks loudly, though its hands are drawn on paper. Abel stands nearby with his lips pressed together. Blythe holds a small closed box, and Sacha has stopped beside her. In front of 31 Low Meadow, the blue trim catches the light. A tray and a low stool stand on the paved street."
    "Find out what the box needs, then help Blythe choose when to show her surprise."
    {"show-end" #("bird-in-sight" "The paper bird stands on the stool, where Sacha can see it.")
     "keep-end" #("surprise-kept" "The closed box rests on the tray, with its surprise still inside.")}
    #(
      (Beat "hear-ticking" "hear-ticking" sacha.id
        "Sacha stops with one foot still raised. ‘Did that clock just tick at me?’ They lower their foot and listen again. Another sharp tick comes from the curb. Blythe's mouth moves as if she is trying not to laugh. Sacha looks from the paper face to Abel, but he is studying the sky with great care."
        "Sacha noticed the impossible ticking."
        :pattern "ask ?thing about the ticking")

      (Beat "clock-joke" "clock-joke" abel.id
        "Abel gives up and makes one last loud tick. ‘A very quiet clock,’ he says. He lifts the paper clock from the curb and lays it on the tray. Sacha laughs. ‘I nearly asked you to fix it.’ Blythe says that a watchmaker ought to know better; Abel says that he does, which is why he used paper."
        "Abel admitted the joke and moved the paper clock."
        :after #("hear-ticking")
        :reveal #(#(clock tray))
        :pattern "invite ?thing to explain the clock")

      (Beat "secret" "secret" blythe.id
        "Blythe draws you a little aside, keeping the box in her hands. ‘I made Sacha a paper bird,’ she says softly. ‘I'd like them to have a surprise, not a full account before they see it.’ The lid stays on. She wants Abel's help with the box, but she has not yet decided how much to tell him."
        "Blythe wants to surprise Sacha with a paper bird."
        :after #("clock-joke")
        :pattern "ask ?thing about the closed box")

      (Beat "wrong-guess" "wrong-guess" abel.id
        "Abel reaches toward the box, then stops short. ‘It's empty, isn't it? You could carry it on its side.’ Blythe tips it a little to show him why not. Something inside gives a faint rustle. She levels the box again at once. Abel's smile disappears. ‘I guessed wrong. I need to know how to help.’"
        "Abel guessed the box was empty and heard something inside."
        :after #("secret")
        :pattern "ask ?thing how to carry the box")

      (Beat "give-information" "give-information" blythe.id
        "You suggest telling Abel what care the box needs, without naming what is inside. Blythe nods. ‘It's light and easily bent. Keep the box level, please.’ Abel holds his hands flat to show that he understands. ‘That I can do,’ he says. Blythe keeps the box for now, and the lid remains in place."
        "Blythe gave Abel useful information without naming the bird."
        :after #("wrong-guess")
        :pattern "suggest a little information to ?thing")

      (Beat "ask-space" "ask-space" sacha.id
        "Sacha points to the stool and tray. ‘Would you like me to stand back, or am I meant to help?’ You tell them Blythe is deciding about a surprise and could use a little room. ‘Room I can give,’ they say, stepping aside. They do not ask what is in the box, though their eyes stay on Blythe."
        "Sacha agreed to give Blythe room without being told the surprise."
        :after #("give-information")
        :pattern "ask ?thing for a little room")

      (Beat "consider" "consider" blythe.id
        "Blythe looks at Sacha, then at the tray. ‘I could show them now, while we're all here. Or I could leave the box closed until later.’ Abel says the tray is level and he can keep the paper clock out of its way. Blythe asks you to help her choose. She has not moved the box."
        "Blythe considered showing the bird now or keeping it for later."
        :after #("ask-space")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-show" "choose-show" blythe.id
        "‘Let's show Sacha now,’ you say. Blythe's quick smile returns. ‘All right. I want to see their face.’ She asks Abel to keep the tray steady while she puts down the box. Sacha turns toward them but cannot see through the lid. Blythe still holds the box; choosing has not moved it."
        "Blythe chose to show the surprise now."
        :after #("consider") :group "surprise-choice"
        :pattern "choose to show it with ?thing")

      (Beat "show-place" "show-place" blythe.id
        "Blythe lowers the box onto the tray beside the paper clock. Abel steadies the edge with one hand, leaving the box itself to her. The lid stays on, and the bird remains hidden inside. Sacha leans forward. ‘Is this the part where the clock makes another noise?’ Abel closes his mouth with a very firm look."
        "Blythe placed the closed box on the tray."
        :after #("choose-show")
        :reveal #(#(box tray))
        :pattern "settle the box with ?thing")

      (Beat "show-open" "show-open" blythe.id
        "Blythe lifts the lid and holds it against her coat. Inside the box is a small paper bird with a folded tail. Sacha bends close, then stops before touching it. ‘You made that for me?’ Blythe nods. The bird stays in the open box for a moment while Sacha looks at the careful folds."
        "Blythe removed the lid, making the bird visible."
        :after #("show-place")
        :reveal #(#(lid blythe.id))
        :pattern "invite ?thing to lift the lid")

      (Beat "show-bird" "show-bird" blythe.id
        "At Sacha's request, Blythe lifts the bird from the box and sets it on the low stool. Its paper tail casts a thin shadow. Sacha crouches for a better view. ‘The wings are different,’ they say. ‘I know,’ Blythe replies. ‘I made one, then learned how to make the other.’ Abel gives a soft tick of approval."
        "Blythe moved the bird from the box onto the stool."
        :after #("show-open")
        :reveal #(#(bird stool))
        :pattern "set the bird out with ?thing")

      (Beat "show-end" "show-end" sacha.id
        "Sacha looks up from the bird. ‘I like that you left the first wing as it was.’ Blythe says she nearly folded it again, but the bird would not have stood quite the same way. Abel keeps his next tick to himself. The bird remains on the stool, and the open box rests on the tray."
        "Sacha saw the bird and its two different wings."
        :after #("show-bird")
        :pattern "admire the bird with ?thing")

      (Beat "choose-keep" "choose-keep" blythe.id
        "‘Keep it for later,’ you suggest. Blythe gives Sacha a look, barely holding back a laugh. ‘Later, then. But not so late that I forget where I put it.’ Abel offers to make space on the tray. The box is still in Blythe's hands, with the lid on; nobody has moved it yet."
        "Blythe chose to keep the surprise closed for now."
        :after #("consider") :group "surprise-choice"
        :pattern "choose to wait with ?thing")

      (Beat "keep-place" "keep-place" blythe.id
        "Blythe sets the closed box on the tray, keeping it level as Abel steadies the edge. The paper clock lies beside it. Sacha sees the box but not what it holds. ‘I can wait,’ they say, though they draw out the last word. Blythe presses a finger to her lips, and Abel looks away to hide his smile."
        "Blythe placed the still-closed box on the tray."
        :after #("choose-keep")
        :reveal #(#(box tray))
        :pattern "rest the closed box with ?thing")

      (Beat "clear-clock" "clear-clock" abel.id
        "Abel lifts his paper clock off the tray and puts it back by the curb. ‘More room for the box,’ he says. He does not touch the lid. Sacha watches the clock land and gives a small tick of their own. Abel answers with two, and Blythe tells them both that their timing needs work."
        "Abel moved the paper clock back to the curb."
        :after #("keep-place")
        :reveal #(#(clock road.id))
        :pattern "clear the tray with ?thing")

      (Beat "keep-end" "keep-end" sacha.id
        "Sacha steps back beside Blythe. ‘I'm not going to guess,’ they say. ‘You'd see it on my face if I got it right.’ Blythe promises to tell them when she is ready. The box stays closed on the tray, with the bird inside; the paper clock lies by the curb, silent unless someone supplies its voice."
        "Sacha will wait while the closed box remains on the tray."
        :after #("clear-clock")
        :pattern "leave the surprise with ?thing")

      (Beat "clock-talk" "clock-talk" abel.id
        "Abel taps his own wrist. ‘A paper clock is much easier to mend than a watch,’ he says. ‘If a hand is wrong, I draw another one.’ Sacha asks whether that is his official advice. ‘Only for paper,’ he says, so quietly that Blythe has to ask him to repeat it."
        "Abel compared his paper clock with a watch."
        :after #("clock-joke")
        :pattern "ask ?thing about paper clocks")

      (Beat "home-talk" "home-talk" blythe.id
        "Blythe glances toward the blue trim of her home. ‘I like this bit of the street,’ she says. ‘I can see who is passing, and they can see me.’ She pulls a face at Abel. ‘Sometimes that means I can see a man pretending not to tick.’ He says she has a very good view."
        "Blythe spoke about the view from her home."
        :after #("clock-joke")
        :pattern "ask ?thing about the view")
     )
    :rooms [road.id home.id potting-house.id]
    :closed [home.id potting-house.id]
    :cast {blythe.id road.id abel.id road.id sacha.id road.id}
    :props {clock road.id tray road.id stool road.id
            box blythe.id lid box bird box}
    :local {clock (Entity "feature" "the paper clock" #("clock")
                    "A clock face and hands drawn on paper.")
            tray (Entity "feature" "the flat tray" #("tray")
                   "A flat tray set beside the public path.")
            stool (Entity "feature" "the low stool" #("stool")
                    "A low stool with a flat top.")
            box (Entity "feature" "the surprise box" #("box")
                  "A small box made to hold something light.")
            lid (Entity "feature" "the box lid" #("lid")
                  "A lid that fits the small box.")
            bird (Entity "feature" "the paper bird" #("bird")
                   "A folded paper bird with two different wings.")}
    :fixtures [clock tray stool box lid bird]
    :open-holders {tray "on" stool "on" box "in"}
    :holder-covers {box lid}
    :aliases {blythe.id #("blythe") abel.id #("abel") sacha.id #("sacha")}
    :answers {"where is the paper clock" clock-place
              "where is the surprise box" box-place
              "where is the box lid" lid-place
              "where is the paper bird" bird-place
              "who made the ticking" joke-state
              "what does abel know" help-state}
    :village v))

(setv common
  #("ask sacha about the ticking"
    "where is the paper clock"
    "invite abel to explain the clock"
    "where is the paper clock"
    "ask blythe about the closed box"
    "ask abel how to carry the box"
    "suggest a little information to blythe"
    "ask sacha for a little room"
    "weigh the choices with blythe"))

(setv walkthroughs
  {"show-end"
   (+ common
      #("choose to show it with blythe"
        "where is the surprise box"
        "settle the box with blythe"
        "where is the surprise box"
        "where is the box lid"
        "invite blythe to lift the lid"
        "where is the box lid"
        "where is the paper bird"
        "set the bird out with blythe"
        "where is the paper bird"
        "admire the bird with sacha"))
   "keep-end"
   (+ common
      #("choose to wait with blythe"
        "where is the surprise box"
        "rest the closed box with blythe"
        "where is the surprise box"
        "where is the paper clock"
        "clear the tray with abel"
        "where is the paper clock"
        "leave the surprise with sacha"))})

(setv optional-walkthroughs
  {"show-end"
   (+ common
      #("ask abel about paper clocks"
        "ask blythe about the view"
        "choose to show it with blythe"
        "where is the surprise box"
        "settle the box with blythe"
        "where is the surprise box"
        "where is the box lid"
        "invite blythe to lift the lid"
        "where is the box lid"
        "where is the paper bird"
        "set the bird out with blythe"
        "where is the paper bird"
        "admire the bird with sacha"))})
