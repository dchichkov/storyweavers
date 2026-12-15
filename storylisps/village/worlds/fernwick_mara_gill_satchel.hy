"One dry place before the rain."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "mara-gill-satchel")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      bothy (v.fact "bracken-bothy")
      lane (v.fact "cress-lane"))

(assert (and (= (satchel.one "owner") mara.id)
             (= (satchel.one "kept-at") home.id)
             (satchel.allowed? "shift" mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in mara.id (bothy.targets "stewards"))
             (= (get bothy.fields "access") "public")))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("mara-gill-satchel" "mara-gill" "tom-gill"
                     "fernwick-25-school-brae" "school-brae"
                     "bracken-bothy" "cress-lane")
      stool "mara-rain-stool"
      ledge "mara-rain-ledge"
      rail "mara-rain-rail"
      board "mara-rain-board"
      line "mara-rain-line"
      screen "mara-rain-screen"
      card "mara-rain-card"
      cloth "mara-rain-cloth"
      stone "mara-rain-stone"
      peg "mara-rain-peg"
      spots "mara-rain-spots"
      drops "mara-rain-drops")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (at-item w card))

(defn cloth-place [w]
  (at-item w cloth))

(defn card-history [w]
  (if (.get w.story "shake")
    (+ "Tom shook the cloth and damp spots landed on the card. "
       (at-item w card))
    (+ "Tom has not shaken the cloth. " (at-item w card))))

(defn screen-state [w]
  (if (.get w.story "brace")
    "You moved the screen against the rail, leaving the narrow way clear."
    "The screen is across the narrow way to the sheltered board and line."))

(defn first-errand [w]
  (cond
    (.get w.story "card-end")
      "The card reached the sheltered board first. The cloth waited on the ledge when the rain began."
    (.get w.story "cloth-end")
      "The cloth reached the sheltered line first. The card waited on the ledge when the rain began."
    (.get w.story "send-card")
      "The card has reached the board. The cloth is still on the ledge."
    (.get w.story "hang-cloth")
      "The cloth has reached the line. The card is still on the ledge."
    (.get w.story "card-choice")
      "You chose the card first. Tom has not moved it yet."
    (.get w.story "cloth-choice")
      "You chose the cloth first. Tom has not moved it yet."
    True
      "Neither errand has been chosen first."))

(defn rain-state [w]
  (cond
    (.get w.story "card-end")
      "Rain has reached the cloth on the ledge. The card is under the awning."
    (.get w.story "cloth-end")
      "Rain has reached the card on the ledge. the cloth is under the awning."
    True
      "The rain has not started here yet. The dark cloud is coming closer."))

(setv story-type
 (connected-story
  "Mara's One Dry Place"
  street.id
  "A cardboard screen bangs across School Brae, and Tom's card slides to the edge of a low ledge. Mara catches it with one finger. She has brought her small gray satchel outside; a cotton cloth and Tom's card came out while she looked for something inside. A dark cloud is coming. The sheltered board and line by the bothy are across the narrow way, behind the screen."
  "Help Mara and Tom decide which errand reaches shelter before the rain."
  {"card-end" #("card-first" "The card is on the sheltered board. The cloth waits on the wet ledge.")
   "cloth-end" #("cloth-first" "The cloth is on the sheltered line. The card waits on the wet ledge.")}
  #(
    (Beat "steady" "steady-satchel" mara.id
     "The screen bangs again. Mara catches her satchel before it slips from her arm, then sets it on a little stool beside the ledge. ‘There. My hands are free,’ she says. You hold the stool steady while she lets go. The satchel stays there, its gray cloth catching the soft light. Tom keeps a finger on his card."
     "Mara set her satchel on the stool."
     :reveal #(#(satchel.id stool))
     :pattern "steady the satchel with ?thing")

    (Beat "shake" "shake-cloth" tom.id
     "Tom sees a damp fold in the cloth. ‘I can shake that out,’ he says, and gives it a quick snap over the ledge. Cold drops fly from the fold onto his card. The blue line runs a little at one corner. Tom's smile disappears. Mara says, gently, ‘We can still read it. Let's not shake anything else over it.’"
     "Tom shook the cloth; damp spots landed on the card."
     :after #("steady")
     :reveal #(#(spots card))
     :pattern "shake out the cloth with ?thing")

    (Beat "spot" "study-spots" tom.id
     "You lean close with Tom. The blue line has spread at the corner, but the large words are still clear. He touches the dry edge, not the wet ink. ‘I thought the cloth was only creased,’ he says. ‘I didn't see the water in that fold.’ He wants the card on the board before the rest of it gets wet."
     "Tom noticed the water in the fold only after shaking it."
     :after #("shake")
     :pattern "study the spots with ?thing")

    (Beat "distance" "measure-way" mara.id
     "Mara points past the screen. Under the bothy awning are a board for Tom's card and a line where her cloth can dry. ‘I want that cloth for the tap,’ she says. ‘Tom wants his card where people can read it. The rain is close, and the screen makes the short way much longer. We may have time for only one first.’"
     "Mara described the two errands and the blocked short way."
     :after #("spot")
     :pattern "measure the way with ?thing")

    (Beat "brace" "brace-screen" screen
     "You press the bent screen against the rail. It scrapes along the paving and comes to rest there, leaving the narrow way open. Tom can see the board and the line now. Mara tests the screen with one hand; it stays against the rail. The cloud has not reached them yet, but the air smells of rain."
     "You moved the screen against the rail."
     :after #("distance")
     :reveal #(#(screen rail))
     :pattern "brace ?thing against the rail")

    (Beat "weigh" "weigh-errands" tom.id
     "Tom looks from his card to Mara's cloth. ‘The card tells people about my drawing,’ he says. ‘I want them to see it today.’ Mara wants the cloth dry enough to wipe the bothy tap. There is time to carry one thing across, secure it under the awning and come back; the cloud is almost overhead. They ask you to choose."
     "Tom and Mara asked the visitor which errand should go first."
     :after #("brace")
     :pattern "weigh the errands with ?thing")

    (Beat "card-choice" "choose-card" tom.id
     "‘The card first,’ you say. Tom lets out a breath and nods. Mara looks at the cloth, then at the cloud. ‘All right. Mine can wait on the ledge.’ She does not promise it will stay dry. Tom keeps his hand near the card, ready to move it when you give him room. Nothing has been carried across yet."
     "The visitor chose the card first; neither object moved."
     :after #("weigh")
     :group "first-errand"
     :pattern "choose the card with ?thing")

    (Beat "send-card" "send-card" tom.id
     "You clear a way beside the rail. Tom lifts the card by its dry edges and carries it under the awning to the board. He sets it face up, with the wet corner away from the wall. The blue mark is still visible. Mara watches the cloth on the open ledge; it has not been brought across."
     "Tom carried the card to the sheltered board."
     :after #("card-choice")
     :reveal #(#(card board))
     :pattern "send the card with ?thing")

    (Beat "weight-card" "weight-card" tom.id
     "A breeze lifts the card's dry edge. Tom reaches for the small stone on the rail, but you get there first. You set it on the edge of the card without covering the words. The card settles against the board. Tom peers at the corner where the blue line ran and gives a small laugh, no longer worried."
     "You set the stone on the board to hold the card."
     :after #("send-card")
     :reveal #(#(stone board))
     :pattern "secure the card with ?thing")

    (Beat "read-card" "read-card" mara.id
     "Mara stands beside the board and reads the large words aloud. Tom corrects one word she nearly misses; the damp corner has made the line thick. ‘I can still make it out,’ she says, and reads it again. Tom turns the stone a little so it does not hide his drawing. The cloth remains across the way."
     "Mara read the card on the board."
     :after #("weight-card")
     :pattern "read the card with ?thing")

    (Beat "card-end" "finish-card" tom.id
     "The first rain taps the open ledge before Tom can return for the cloth. Dark drops spread across the cotton. Under the awning, the card stays on the board beneath its stone. Tom watches the rain for a moment. ‘I'll help you with the cloth when this passes,’ he tells Mara. She stands beside him and watches the drops."
     "Rain reached the waiting cloth; the card remained sheltered."
     :after #("read-card")
     :reveal #(#(drops cloth))
     :pattern "watch the rain with ?thing")

    (Beat "cloth-choice" "choose-cloth" mara.id
     "‘The cloth first,’ you say. Mara nods toward the line. Tom looks at his card, then moves his hand away from its edge. ‘I wanted it up today,’ he says. ‘But I can wait for it.’ The card is still on the ledge, damp at one corner. Mara has not yet carried the cloth across."
     "The visitor chose the cloth first; neither object moved."
     :after #("weigh")
     :group "first-errand"
     :pattern "choose the cloth with ?thing")

    (Beat "hang-cloth" "hang-cloth" tom.id
     "You hold the screen against the rail as Tom gathers the cloth. He carries it to the line under the awning and spreads it over the cord. ‘Not another snap,’ he says, with a quick look at his card. Mara catches the hanging edge before it folds over itself. The card remains on the exposed ledge."
     "Tom carried the cloth to the sheltered line."
     :after #("cloth-choice")
     :reveal #(#(cloth line))
     :pattern "hang the cloth with ?thing")

    (Beat "peg-cloth" "peg-cloth" mara.id
     "Mara holds the cloth flat while you reach for the peg on the rail. Together you clip the cloth to the line. A little water falls from its lower edge, but the air can reach both sides. ‘That will dry better than a tight fold,’ she says. Tom glances back at the card and the dark cloud above it."
     "You and Mara fastened the cloth on the line with pegs."
     :after #("hang-cloth")
     :reveal #(#(peg line))
     :pattern "peg the cloth with ?thing")

    (Beat "feel-cloth" "feel-cloth" mara.id
     "Mara touches the edge of the cloth. ‘Still damp here,’ she says, ‘but not as wet as the fold was.’ She leaves it spread on the line rather than packing it away. Tom watches a drop fall from the hem. ‘I didn't know it held that much water,’ he says, keeping his hands at his sides."
     "Mara felt the damp cloth and left it spread."
     :after #("peg-cloth")
     :pattern "feel the cloth with ?thing")

    (Beat "cloth-end" "finish-cloth" mara.id
     "Rain taps the ledge before Tom can return for his card. Drops darken its face and the blue corner runs farther. The cloth hangs under the awning, held open by the peg. Tom watches his drawing get wet. Mara says, ‘We'll bring it in when the rain eases.’ He nods, though he keeps looking at the ledge."
     "Rain reached the waiting card; the cloth remained sheltered."
     :after #("feel-cloth")
     :reveal #(#(drops card))
     :pattern "shelter from the rain with ?thing")

    (Beat "about-satchel" "ask-satchel" mara.id
     "Mara rests a hand near the satchel. ‘It's mine,’ she says. ‘I brought it out from home. The cloth and card were in it together, and I set them on the ledge while I looked inside.’ She smiles at Tom. ‘Next time, perhaps the damp cloth can have its own place.’"
     "Mara explained why the cloth and card were together."
     :after #("steady")
     :pattern "ask ?thing about her satchel")

    (Beat "about-card" "ask-card" tom.id
     "Tom tells you about the drawing on his card. He made a blue line for the road and drew the bothy beside it. ‘I wanted people to see which way I came,’ he says. The words are large because he wanted them to be read from the path, not just by someone holding the card."
     "Tom explained his drawing."
     :after #("shake")
     :pattern "ask ?thing about his drawing")

    (Beat "about-cloth" "ask-cloth" mara.id
     "‘I brought the cloth to wipe the tap at the bothy,’ Mara says. ‘It was damp from an earlier job. I thought some air would help before I used it again.’ She folds one hand over the other. ‘I didn't know there was enough water in it to run Tom's blue line.’"
     "Mara explained her errand for the cloth."
     :after #("shake")
     :pattern "ask ?thing about the cloth")

    (Beat "about-screen" "recall-screen" tom.id
     "Tom shows you the width of the bent screen with his hands. ‘When it fell across the way, I thought I could just step over it. Then I saw how far it reached.’ He lifts one boot and sets it down again. ‘Going around it would have taken us away from the board and the line first.’"
     "Tom recalled how the screen blocked the short way."
     :after #("brace")
     :pattern "recall the screen with ?thing")

    (Beat "about-bothy" "ask-bothy" mara.id
     "Mara looks toward the bothy. She visits and helps look after it, and she knows the tap well. ‘People come here to shelter,’ she says. ‘I like to leave the tap clean for the next person.’ She rubs a thumb across her palm. ‘A cloth that has had a little air is easier to use.’"
     "Mara explained why she cares about the bothy tap."
     :after #("distance")
     :pattern "ask ?thing about the bothy")

    (Beat "about-spots" "recall-spots" tom.id
     "Tom makes a quick shaking motion with his empty hands, then stops himself. ‘I saw the drops go over the card,’ he says. ‘I thought shaking the cloth would make it ready sooner. I was wrong about where the water would go.’ His voice is soft, but he looks straight at you as he says it."
     "Tom recalled the result of shaking the cloth."
     :after #("shake")
     :pattern "recall the drops with ?thing")
    )
  :rooms [street.id lane.id home.id bothy.id]
  :closed [home.id]
  :cast {mara.id street.id tom.id street.id}
  :props {satchel.id mara.id
          stool street.id
          ledge street.id
          rail street.id
          board street.id
          line street.id
          screen street.id
          card ledge
          cloth ledge
          stone rail
          peg rail
          spots None
          drops None}
  :local {
    stool (Entity "feature" "the little stool" #("stool")
      "A little stool beside the ledge.")
    ledge (Entity "feature" "the low ledge" #("ledge")
      "A low ledge on the open side of the path.")
    rail (Entity "feature" "the path rail" #("rail")
      "A rail beside the narrow way to the bothy awning.")
    board (Entity "feature" "the sheltered board" #("board")
      "A board under the bothy awning, where a card can be read from the path.")
    line (Entity "feature" "the sheltered line" #("line")
      "A short line under the bothy awning.")
    screen (Entity "feature" "the cardboard screen" #("screen")
      "A broad cardboard screen with a bent edge.")
    card (Entity "feature" "Tom's card" #("card")
      "Tom's card has large words and a drawing with a blue road.")
    cloth (Entity "feature" "Mara's cloth" #("cloth")
      "A cotton cloth with a gray edge.")
    stone (Entity "feature" "the small stone" #("stone")
      "A smooth stone, small enough to hold down an edge of paper.")
    peg (Entity "feature" "the wooden peg" #("peg")
      "A wooden peg for holding cloth to a line.")
    spots (Entity "feature" "the damp spots" #("spots")
      "Damp spots at the corner where the blue line has run.")
    drops (Entity "feature" "the rain drops" #("rain drops")
      "Dark drops of rain.")}
  :fixtures [satchel.id stool ledge rail board line screen card cloth
             stone peg spots drops]
  :open-holders {stool "on" ledge "on" rail "on" board "on"
                 line "on" card "on" cloth "on"}
  :aliases {mara.id #("mara") tom.id #("tom") satchel.id #("satchel")}
  :answers {"where is maras satchel" satchel-place
            "where is the card" card-place
            "where is the cloth" cloth-place
            "what happened to the card" card-history
            "what blocks the way" screen-state
            "which errand comes first" first-errand
            "has the rain started" rain-state}
  :village v))

(setv common
  #("steady the satchel with mara"
    "shake out the cloth with tom"
    "study the spots with tom"
    "measure the way with mara"
    "brace the screen against the rail"
    "weigh the errands with tom"))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose the card with tom"
        "send the card with tom"
        "secure the card with tom"
        "read the card with mara"
        "watch the rain with tom"))
   "cloth-end"
   (+ common
      #("choose the cloth with mara"
        "hang the cloth with tom"
        "peg the cloth with mara"
        "feel the cloth with mara"
        "shelter from the rain with mara"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask mara about her satchel"
        "ask tom about his drawing"
        "ask mara about the cloth"
        "recall the screen with tom"
        "ask mara about the bothy"
        "recall the drops with tom"
        "go to cress lane"
        "go to school brae"
        "choose the card with tom"
        "send the card with tom"
        "secure the card with tom"
        "read the card with mara"
        "watch the rain with tom"))
   "cloth-end"
   (+ common
      #("ask mara about her satchel"
        "ask tom about his drawing"
        "ask mara about the cloth"
        "recall the screen with tom"
        "ask mara about the bothy"
        "recall the drops with tom"
        "go to cress lane"
        "go to school brae"
        "choose the cloth with mara"
        "hang the cloth with tom"
        "peg the cloth with mara"
        "feel the cloth with mara"
        "shelter from the rain with mara"))})
