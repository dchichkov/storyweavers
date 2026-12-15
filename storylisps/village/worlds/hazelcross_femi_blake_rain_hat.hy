"Femi's red hat and a sentence with two meanings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "femi-blake-rain-hat")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      rosa (v.fact "rosa-dale")
      home (v.fact "hazelcross-29-hazel-crescent")
      store (v.fact "hazel-stage-store")
      road (v.fact "hazel-crescent")
      board "hat-rain-board"
      tray "hat-rain-tray"
      card "hat-rain-card"
      blot "hat-rain-blot")

(assert (and (= (hat.one "owner") femi.id)
             (hat.allowed? "shift" femi.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "red")
             (= (hat.attribute "shape") "oval")))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (= (get rosa.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (get store.fields "access") "staff")))
(assert (and (= (road.attribute "access") "open")
             (in deniz.id (femi.targets "neighbor"))
             (in deniz.id (store.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("femi-blake-rain-hat" "femi-blake" "deniz-lowe"
                     "rosa-dale" "hazelcross-29-hazel-crescent"
                     "hazel-stage-store" "hazel-crescent"))

(defn hat-place [w]
  (at-item w hat.id))

(defn card-place [w]
  (setv place (.get w.positions card))
  (cond
    (and (= place board) (= (.get w.positions hat.id) board))
      "The card is on the board, under Femi's hat. You can't see it from outside."
    (= place board)
      "The card is visible on the board."
    (= place tray)
      "The card is visible on the tray."
    True (at-item w card)))

(defn instruction-state [w]
  (cond
    (in "card-reading" w.story)
      "Femi meant the card. Deniz first understood him to mean the hat; both readings have now been shown."
    (in "hat-reading" w.story)
      "Deniz showed one reading by turning the hat over. Femi says he meant something else, but hasn't shown it yet."
    True
      "Femi said, 'Turn it over.' The hat and the card are both by the board, and he hasn't said which he means."))

(defn writing-state [w]
  (cond
    (in "card-reading" w.story)
      "The first side has a small rain smudge. You turned that side down; the other side is now up."
    (in "rain-test" w.story)
      "A drop reached the card and left a small smudge on the writing. The smudge is still on the upper side."
    (in "hat-reading" w.story)
      "The writing is uncovered, but no drop has reached it yet."
    True
      "The writing is under the hat. You haven't seen a drop reach it."))

(defn plan-state [w]
  (cond
    (in "cover-hat" w.story)
      "Femi put his hat over the card on the board. The card is sheltered but hidden."
    (in "wear-hat" w.story)
      (if (in "slide-card" w.story)
        "Femi is wearing his hat, and you moved the card to the tray."
        "Femi is wearing his hat. The card is still on the board.")
    (in "choose-cover" w.story)
      "Femi chose to shelter the card with his hat. He hasn't moved the hat yet."
    (in "choose-wear" w.story)
      "Femi chose to wear his hat. He hasn't moved it yet."
    True
      "Femi hasn't chosen where his hat will go next."))

(defn deniz-witness [w]
  (cond
    (in "rain-test" w.story)
      "Deniz saw the exposed card catch a drop. Whether it is visible now depends on where Femi's hat is."
    (in "hat-reading" w.story)
      "Deniz saw the card when they moved the hat. No drop has reached it yet."
    True
      "Deniz has not moved the hat or seen the card catch a drop."))

(setv story-type
  (connected-story
    "Femi's Hat and the Word It"
    road.id
    "A drop taps Femi's red rain hat. It is on a board outside the Hazel Stage Store, covering a card. Beside it sits an empty tray. Femi points toward the board and says to Deniz, 'Turn it over, please.' Deniz reaches out, then stops. 'The hat or the card?' Rosa looks up at the sky. 'I'd choose quickly,' she says. Femi wants the other side of the card ready for a note, but he has not yet explained what he means."
    "Predict what will happen, show both readings of Femi's instruction, and help him choose what to shelter."
    {"cover-end" #("card-under-hat" "The red hat remains over the card on the board.")
     "wear-end" #("hat-on-femi" "Femi wears the red hat; the card remains on the tray.")}

    #((Beat "predict" "predict-dry" deniz.id
       "You say you think the card will stay dry if Deniz turns the hat over. Deniz holds their hand above the red crown without touching it. 'I thought he meant this,' they say. Femi opens his mouth, then waits; he wants to see why the words led Deniz there. Rosa watches the next drop gather at the edge of the board."
       "You predicted that the card would stay dry."
       :pattern "predict a dry card with ?thing")

      (Beat "hat-reading" "show-hat-reading" deniz.id
       "Deniz lifts Femi's hat, turns it crown down, and sets it on the tray. The card is left on the board with its written side up. 'That's the way I heard it,' they say. The red nylon makes a soft sound against the tray. Femi leans forward. 'Oh! I meant the card, not my hat.'"
       "Deniz showed the hat reading, exposing the card."
       :after #("predict")
       :reveal #(#(hat.id tray))
       :pattern "show the hat reading with ?thing")

      (Beat "rain-test" "watch-rain-test" rosa.id
       "A drop lands on the card before anyone moves it. The ink runs a little at the edge of one word. Rosa bends closer, keeping her hands at her sides. 'There goes your dry card,' she says gently. Your prediction was wrong: turning the hat over left the writing open to the rain. Femi takes a breath through his teeth."
       "A drop smudged the exposed writing."
       :after #("hat-reading")
       :reveal #(#(blot card))
       :pattern "watch the rain test with ?thing")

      (Beat "see-smudge" "notice-smudge" deniz.id
       "Deniz points to the small dark blur. 'I moved the hat because I thought that was the job. I didn't think about what it was covering.' They sound cross with themselves. Femi shakes his head. 'I pointed at both things. I should have named one.' The rest of the writing can still be read, though the edge of that word has run."
       "Deniz noticed the result of their reading."
       :after #("rain-test")
       :pattern "notice the smudge with ?thing")

      (Beat "card-reading" "turn-card" femi.id
       "You lift the card by its dry corners and turn it over on the board. The smudged side is now underneath; the other side is up and ready for Femi's note. He points to it. 'That is what I meant by turn it over.' Deniz nods. The hat remains crown down on the tray, and the rain has not yet reached this side."
       "You showed the card reading by turning the card."
       :after #("see-smudge")
       :reveal #(#(card board) #(blot None))
       :pattern "turn the card with ?thing")

      (Beat "compare" "compare-readings" rosa.id
       "Rosa holds one palm over the board and the other over the tray. 'Those were two different jobs,' she says. 'One left the card open; the other gave Femi a clean side to write on.' Femi wants to keep that side dry. He could cover it with his hat, or wear the hat and let you move the card to the tray under the eaves."
       "Rosa compared the two readings and the two places."
       :after #("card-reading")
       :pattern "compare the readings with ?thing")

      (Beat "choose-cover" "choose-cover" femi.id
       "You suggest using the hat as a cover until Femi is ready to write. He looks at the board, then at the gray sky. 'Yes. I can wait a little before I need the note.' Rosa shifts aside to give him room. Femi has chosen the cover, but his hat is still on the tray and the card is still open."
       "Femi chose to cover the card."
       :after #("compare") :group "hat-choice"
       :pattern "choose the card cover with ?thing")

      (Beat "cover-hat" "cover-card" femi.id
       "Femi picks up his own hat from the tray, turns it crown up, and sets it over the card on the board. The red crown hides the card completely. He leaves the edge resting on the board rather than pressing the writing. 'There,' he says. A drop rolls down the nylon. Deniz smiles at the clear little red shelter."
       "Femi put his hat over the card."
       :after #("choose-cover")
       :reveal #(#(hat.id board))
       :pattern "cover the card with ?thing")

      (Beat "cover-signal" "agree-cover-signal" deniz.id
       "Deniz raises a finger toward the red crown. 'When you want the card, I'll ask you to lift the hat, not tell you to turn it.' Femi laughs. 'And I'll tell you which side I need.' Rosa watches another drop slide off the edge onto the board. The card remains hidden; no one claims to have read it through the hat."
       "Deniz and Femi agreed on clear words for lifting the hat."
       :after #("cover-hat")
       :pattern "agree on the cover signal with ?thing")

      (Beat "cover-end" "finish-cover" femi.id
       "Femi leaves the hat over the card while he waits for the rain to ease. 'My head can get a little wet,' he says. 'The note can wait.' Rosa offers him a place under the eaves, and he joins her there. Deniz stays where they can see the red crown on the board, ready to ask before moving it."
       "The card remains under Femi's hat."
       :after #("cover-signal")
       :pattern "finish the covered card with ?thing")

      (Beat "choose-wear" "choose-wear" femi.id
       "You suggest that Femi wear his hat and that the card go on the tray under the eaves. He touches his damp hair and grins. 'I'd like my head dry this time.' Deniz points out the clear space on the tray. Nothing has moved yet: the hat is still there, and the card is still on the board."
       "Femi chose to wear his hat."
       :after #("compare") :group "hat-choice"
       :pattern "choose the rain hat with ?thing")

      (Beat "wear-hat" "wear-own-hat" femi.id
       "Femi lifts his hat from the tray, turns it the right way up, and puts it on his head. The red edge shades his eyes. 'Much better,' he says, looking up at the eaves. The tray is now clear, but the card is still on the board. He asks you to carry the card across the short space."
       "Femi put on his own hat."
       :after #("choose-wear")
       :reveal #(#(hat.id femi.id))
       :pattern "ask ?thing to wear his hat")

      (Beat "slide-card" "shelter-card" femi.id
       "You take the card by its corners and move it from the board to the tray under the eaves. Its clean side stays up. Femi tips his red hat back enough to see the space beside the card. 'I can write there when the rain stops,' he says. Deniz points out that the first side still has its small smudge underneath."
       "You moved the card to the sheltered tray."
       :after #("wear-hat")
       :reveal #(#(card tray))
       :pattern "shelter the card with ?thing")

      (Beat "wear-end" "finish-wearing" deniz.id
       "Deniz looks from Femi's hat to the card on the tray. 'Both in different places, and I can name both,' they say. Femi gives the edge of his hat a small tap. Rosa holds out a hand beyond the eaves and catches a drop. 'I think we have a minute to wait,' she says. The clean side stays visible."
       "Femi wears the hat and the card is on the tray."
       :after #("slide-card")
       :pattern "finish under the eaves with ?thing")

      (Beat "hat-detail" "ask-hat-detail" femi.id
       "Femi describes his hat with a quick smile. 'Red nylon, a round edge, and not much weight. I brought it because the sky looked like this.' He runs a finger around his own head to show where the edge sits when he wears it. 'It's mine, so I'll move it when we decide what to do with it.'"
       "Femi described his own rain hat."
       :after #("predict")
       :pattern "ask ?thing about his rain hat")

      (Beat "deniz-detail" "ask-painter" deniz.id
       "Deniz says that in their work as a painter, 'the top' can mean the top edge of a board or the face that points up. 'I usually ask which one before I start,' they say. They make a small turning motion with an empty hand. 'Today I heard Femi's sentence and thought I knew. I was too quick.'"
       "Deniz described another reason to name the part."
       :after #("hat-reading")
       :pattern "ask ?thing about the top")

      (Beat "rosa-detail" "ask-gardener" rosa.id
       "Rosa rubs a little earth from her thumb. 'In the garden, turn the pot can mean turn it around or turn it upside down,' she says. 'One gives the other side some light. The other gives you a plant on your boots.' She gives Femi a sideways look. 'I like plants on the ground, but not quite like that.'"
       "Rosa gave another example of a sentence with two readings."
       :after #("predict")
       :pattern "ask ?thing about a pot")

      (Beat "rain-witness" "ask-rain-witness" deniz.id
       "Deniz remembers the drop landing on the exposed writing. 'I saw the ink spread at the edge of one word,' they say. 'I didn't see the whole word wash away.' They hold their thumb and finger a small distance apart to show the size of the blur. Their account is of that moment, not a claim about what is visible now."
       "Deniz described the drop they saw."
       :after #("rain-test")
       :pattern "ask ?thing about the drop")

      (Beat "femi-meaning" "ask-femi-meaning" femi.id
       "Femi says he wanted the other side of the card for a short note. 'I could see the hat and the card together, and I thought you could see what was in my head too.' He gives a quick, shy smile. 'Next time I'll say card. It takes hardly any longer than saying it.' Deniz tries the sentence aloud and likes its sound."
       "Femi explained what he had meant."
       :after #("card-reading")
       :pattern "ask ?thing what he meant")

      (Beat "blot-detail" "inspect-blot" blot
       "You lean close to the little wet mark. The ink has spread into the paper at one edge, but the rest of the line is still there. Deniz watches without touching it. 'I thought turning the hat would be a very small change,' they say. Rosa points out the drop resting at the end of the line, ready to spread farther."
       "You saw the fresh smudge before turning the card."
       :after #("rain-test")
       :pattern "study the wet edge of ?thing")

      (Beat "signal-detail" "practice-signal" rosa.id
       "Rosa points first at the tray and then at the board. 'Move the card to the tray,' she says, and leaves her hands still. 'That's a sentence you can answer without guessing which thing I mean.' Femi points back at the board. 'Leave the hat over the card,' he tries. Deniz laughs. 'Now I know which two things to watch.'"
       "Rosa practiced naming both the object and its place."
       :after #("compare")
       :pattern "practice clear words with ?thing"))

    :rooms [road.id home.id store.id]
    :closed [home.id store.id]
    :cast {femi.id road.id deniz.id road.id rosa.id road.id}
    :props {hat.id board board road.id tray road.id card board blot None}
    :local {board (Entity "feature" "the work board" #("board")
                    "A small board set outside on Hazel Crescent.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray stands under the eaves beside the board.")
            card (Entity "feature" "the note card" #("card")
                   "A card with writing on one side and room for a note on the other.")
            blot (Entity "feature" "the wet mark" #("mark" "blot")
                   "A small mark where rain reached the writing.")}
    :fixtures [hat.id board tray card blot]
    :open-holders {board "on" tray "on" card "on"}
    :holder-covers {board hat.id}
    :aliases {femi.id #("femi") deniz.id #("deniz") rosa.id #("rosa")
              hat.id #("rain hat" "hat")}
    :answers {"where is femis rain hat" hat-place
              "where is the card" card-place
              "what did femi mean" instruction-state
              "what happened to the writing" writing-state
              "what is the plan" plan-state
              "what did deniz see" deniz-witness}
    :village v))

(setv common
  #("predict a dry card with deniz"
    "where is femis rain hat"
    "show the hat reading with deniz"
    "where is femis rain hat"
    "where is the card"
    "watch the rain test with rosa"
    "where is femis rain hat"
    "what happened to the writing"
    "notice the smudge with deniz"
    "where is femis rain hat"
    "turn the card with femi"
    "where is femis rain hat"
    "what did femi mean"
    "compare the readings with rosa"))

(setv walkthroughs
  {"cover-end"
   (+ common
      #("choose the card cover with femi"
        "what is the plan"
        "where is femis rain hat"
        "cover the card with femi"
        "where is femis rain hat"
        "where is the card"
        "agree on the cover signal with deniz"
        "finish the covered card with femi"))
   "wear-end"
   (+ common
      #("choose the rain hat with femi"
        "what is the plan"
        "where is femis rain hat"
        "ask femi to wear his hat"
        "where is femis rain hat"
        "shelter the card with femi"
        "where is femis rain hat"
        "where is the card"
        "finish under the eaves with deniz"))})

(setv optional-common
  #("predict a dry card with deniz"
    "ask femi about his rain hat"
    "ask rosa about a pot"
    "where is femis rain hat"
    "show the hat reading with deniz"
    "where is femis rain hat"
    "ask deniz about the top"
    "watch the rain test with rosa"
    "where is femis rain hat"
    "study the wet edge of mark"
    "ask deniz about the drop"
    "notice the smudge with deniz"
    "turn the card with femi"
    "where is femis rain hat"
    "ask femi what he meant"
    "compare the readings with rosa"
    "practice clear words with rosa"))

(setv optional-walkthroughs
  {"cover-end"
   (+ optional-common
      #("choose the card cover with femi"
        "where is femis rain hat"
        "cover the card with femi"
        "where is femis rain hat"
        "what did deniz see"
        "agree on the cover signal with deniz"
        "finish the covered card with femi"))
   "wear-end"
   (+ optional-common
      #("choose the rain hat with femi"
        "where is femis rain hat"
        "ask femi to wear his hat"
        "where is femis rain hat"
        "shelter the card with femi"
        "where is femis rain hat"
        "what happened to the writing"
        "finish under the eaves with deniz"))})
