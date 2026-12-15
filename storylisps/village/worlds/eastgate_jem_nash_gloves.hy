"A gust, a green pair of gloves, and two things due at the bell."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "jem-nash-gloves")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue")
      sample "jem-rush-sample"
      parcel "jem-rush-parcel"
      ledge "jem-rush-ledge"
      board "jem-rush-board"
      patch "jem-rush-patch"
      tray "jem-rush-tray"
      tin "jem-rush-tin"
      replacement "jem-rush-replacement")

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") jem.id)
             (gloves.allowed? "shift" jem.id)
             (gloves.allowed? "lend" jem.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get ned.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (in bina.id (jem.targets "neighbor"))
             (in ned.id (jem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("jem-nash-gloves" "jem-nash" "bina-gray" "ned-lloyd"
                     "eastgate-29-east-avenue" "east-avenue"))

(defn sample-place [w] (at-item w sample))
(defn parcel-place [w] (at-item w parcel))
(defn glove-place [w] (at-item w gloves.id))
(defn replacement-place [w] (at-item w replacement))

(defn bell-state [w]
  (cond
    (in "sample-bell" w.story)
      "The bell has sounded. Bina's sample was ready, but Ned's parcel was still waiting."
    (in "parcel-bell" w.story)
      "The bell has sounded. Ned had his parcel, but Bina's sample fell into the wet patch."
    True
      "The bell hasn't sounded yet. Both errands are waiting for work."))

(defn paint-state [w]
  (cond
    (in "make-replacement" w.story)
      "Bina used the last paint in the tin on a replacement. She has none left in it for her other board."
    (in "parcel-bell" w.story)
      "The first sample is wet. Bina still has the paint in her tin, but she hasn't made a replacement."
    True
      "Bina has a little paint in her tin. She hoped to keep it for another board."))

(defn choice-state [w]
  (cond
    (in "choose-sample" w.story)
      "You chose to help Bina's sample first."
    (in "choose-parcel" w.story)
      "You chose to help Ned's parcel first."
    (in "compare" w.story)
      "Jem has explained both jobs. You haven't chosen one."
    True
      "You haven't chosen which errand comes first."))

(setv story-type
  (connected-story
    "Jem's Gloves and the Sloping Ledge"
    street.id
    "A square of paper slides across East Avenue and catches against your boot. Bina reaches for it, then stops: a fresh green stripe shines on the paper. Jem stands by a low ledge with Ned and a tied parcel. A bell will sound soon, and both the paper and the parcel need attention before then."
    "Help Jem decide which errand can be ready before the bell, and deal with what follows."
    {"sample-end" #("sample-ready" "Bina has a sample ready, and Ned has his parcel after the bell.")
     "parcel-end" #("parcel-ready" "Ned has his parcel in time, and Bina has made a new sample.")}

    #(
      (Beat "catch" "catch-card" jem.id
        "You stop the square with your boot before it can slide into a wet patch. Jem bends, lifts it by a dry corner, and sets it on the low ledge beside Ned's parcel. ‘There,’ they say. Bina looks at the sloping stone. ‘Only for a moment, please. The paint is still soft.’ A green mark shines in the pale light."
        "The sample stopped on the ledge."
        :reveal #(#(sample ledge))
        :pattern "catch the card with ?thing")

      (Beat "gloves" "fetch-gloves" jem.id
        "Jem looks at their bare hands and blows on their fingers. ‘I'll be back before that paper learns to fly again.’ They go to their own door and return with their small green wool gloves. They pull them on, bending each hand. ‘Better. The wool gives me a grip on a dry edge, though I won't touch Bina's wet stripe.’"
        "Jem fetched and put on their gloves."
        :after #("catch")
        :reveal #(#(gloves.id jem.id))
        :pattern "ask ?thing to fetch the gloves")

      (Beat "ned-job" "hear-ned" ned.id
        "Ned touches the parcel's loose cord with one finger. ‘My friend is meeting me at the corner when the bell sounds. This is for him.’ His hand shakes as he tries the knot; he lets the ends fall rather than pull them tight in the wrong place. ‘Jem offered to hold it while someone ties. I'd like to get there on time.’"
        "Ned needs the parcel tied before meeting his friend."
        :after #("catch")
        :pattern "hear about the parcel from ?thing")

      (Beat "bina-test" "test-stripe" bina.id
        "Bina holds her board steady while you touch a dry corner of the card. The middle curves up. ‘The sample needs to lie flat until the paint sets,’ she says. She presses one edge and the other rises. Jem tries the opposite edge; it lies flat. Bina wants the sample ready by the bell for a person waiting to see the colour."
        "Bina found that the sample needs steady pressure at both edges."
        :after #("gloves")
        :pattern "test the sample with ?thing")

      (Beat "compare" "compare-jobs" jem.id
        "Jem looks from the cord to the lifting corners. ‘Both will take us until the bell. I can hold a parcel or a card, not both, and I need your hands for the other side.’ Bina must steady her board; Ned's hand is shaking. Jem leaves the two things where they are. ‘Which shall we do first? The other will have to wait.’"
        "Jem asked the visitor to choose a job."
        :after #("ned-job" "bina-test")
        :pattern "weigh the two jobs with ?thing")

      (Beat "choose-sample" "choose-sample" bina.id
        "‘The sample first,’ you say. Bina lets out a breath. ‘Then I'll keep the board still.’ Ned glances toward the corner, but doesn't reach for the parcel. Jem puts a gloved hand near the card without lifting it. The card remains on the ledge beside the parcel; the decision has not yet made either one ready."
        "The visitor chose the sample first."
        :after #("compare") :group "first-job"
        :pattern "choose the sample with ?thing")

      (Beat "lift-sample" "lift-sample" jem.id
        "You lift the card by its dry corners. Jem holds out a hand beneath it, ready to catch it if the breeze comes back. The green stripe is still soft, so you carry the card flat rather than folding it. Bina keeps her board steady at the edge of the path. Ned watches the parcel on the ledge, then looks toward the corner."
        "The visitor lifted the sample."
        :after #("choose-sample")
        :reveal #(#(sample "pack"))
        :pattern "lift the sample with ?thing")

      (Beat "press-sample" "press-sample" bina.id
        "You lay the card on Bina's board and press one dry edge. Jem presses the other with a green wool thumb. Bina keeps the board from sliding and watches the stripe rather than touching it. The three of you stay there while the paint sets. The corners stop lifting. On the ledge, the parcel's loose cord moves in the air."
        "The sample was pressed flat on Bina's board."
        :after #("lift-sample") :carry #(sample)
        :reveal #(#(sample board))
        :pattern "press the sample with ?thing")

      (Beat "sample-bell" "hear-sample-bell" ned.id
        "The bell sounds. Bina lifts her hand from the board and smiles at the flat card. Ned looks up the street; his friend is already beyond the corner. ‘I said I'd be there with it,’ he says quietly. The parcel is still on the ledge, its cord loose. ‘I'll have to walk farther to catch him. First, though, it needs that knot.’"
        "The sample was ready at the bell; Ned missed his meeting."
        :after #("press-sample")
        :pattern "hear the bell with ?thing")

      (Beat "late-parcel" "tie-late-parcel" ned.id
        "Jem holds the parcel steady while you cross the cord ends and pull them into a firm knot. This time Ned can lift it without the wrapping coming open. He takes it in both hands and tests the knot with a thumb. ‘That'll do. I know which way he went.’ The ledge is empty where the parcel had been."
        "Ned received the tied parcel after the bell."
        :after #("sample-bell")
        :reveal #(#(parcel ned.id))
        :pattern "tie the late parcel for ?thing")

      (Beat "sample-end" "finish-sample" bina.id
        "Bina tips the board so you can see the green stripe, now flat and clear. ‘That's the colour I wanted to show,’ she says. She leaves the card on the board for the person coming to see it. Ned holds his parcel close and sets off toward the corner. Jem pulls a glove snug at the wrist and calls, ‘I'll see you later, Ned.’"
        "The sample remains on the board while Ned carries his parcel."
        :after #("late-parcel")
        :pattern "finish the sample job with ?thing")

      (Beat "choose-parcel" "choose-parcel" ned.id
        "‘The parcel first,’ you say. Ned's shoulders ease. ‘I'd like to meet him where I said I would.’ Bina steadies her board and glances at the card. Jem points out the dry part of the ledge where they left it. Neither the card nor the parcel moves yet; Jem waits for you to start on the cord."
        "The visitor chose the parcel first."
        :after #("compare") :group "first-job"
        :pattern "choose the parcel with ?thing")

      (Beat "lift-parcel" "lift-parcel" jem.id
        "You lift the parcel from the ledge. Its wrapping gives a little under your fingers, and the loose cord trails over your wrist. Jem takes hold of the other side with both gloved hands. ‘Keep the paper together while I find the ends,’ they say. Bina watches the card for a moment, then turns her attention back to her unsteady board."
        "The visitor lifted the parcel."
        :after #("choose-parcel")
        :reveal #(#(parcel "pack"))
        :pattern "lift the parcel with ?thing")

      (Beat "tie-parcel" "tie-parcel" ned.id
        "Jem holds the wrapping closed while you work the cord around it. One end slips, so you start the knot again, pulling slowly against Jem's steady grip. At last the cord lies firm. You give the parcel to Ned, who holds it against his coat. ‘I can take it like this,’ he says. The card is still on the sloping ledge."
        "Ned received the tied parcel before the bell."
        :after #("lift-parcel") :carry #(parcel)
        :reveal #(#(parcel ned.id))
        :pattern "tie the parcel for ?thing")

      (Beat "parcel-bell" "hear-parcel-bell" bina.id
        "The bell sounds. Ned turns toward the corner with his parcel. At the same moment a gust lifts the card from the ledge. Bina reaches, but the card slips past her fingers and lands in the wet patch. The green stripe spreads into the water. Jem looks at the ledge. ‘I thought it would stay there. I'm sorry, Bina.’"
        "The parcel was ready at the bell; the sample fell into water."
        :after #("tie-parcel")
        :reveal #(#(sample patch))
        :pattern "hear the bell beside ?thing")

      (Beat "salvage" "lift-wet-card" bina.id
        "You lift the wet card by a corner and lay it on the shallow tray. Water gathers at one edge; the green stripe has run into a pale blur. Bina bends close. ‘That won't show the colour. I thought the ledge would hold it too.’ She looks at her paint tin, then at the empty board. ‘I can make another, but it'll cost me.’"
        "The sample, no longer usable, was moved to the tray."
        :after #("parcel-bell")
        :reveal #(#(sample tray))
        :pattern "lift the wet card with ?thing")

      (Beat "make-replacement" "paint-replacement" bina.id
        "Bina tips the last paint from her tin and draws a fresh stripe on a new card. You steady the card while she works; Jem holds the board beneath it. Bina sets the empty tin on the ledge. ‘I was saving that for another board,’ she says. ‘Now I'll need more paint for it.’ The new sample rests on her board."
        "Bina used the remaining paint to make a replacement."
        :after #("salvage")
        :reveal #(#(replacement board) #(tin ledge))
        :pattern "make another sample with ?thing")

      (Beat "parcel-end" "finish-parcel" jem.id
        "Ned has his parcel in time to meet his friend at the corner. Bina studies the fresh stripe, keeping the board level. The first card lies on the tray, its colour spread by water. Jem looks at the empty tin. ‘Next time I'll find a flat place,’ they say. Bina gives them a small smile. ‘And I'll need a little more green.’"
        "Ned has his parcel; Bina has a replacement and an empty tin."
        :after #("make-replacement")
        :pattern "finish the parcel job with ?thing")

      (Beat "ask-gloves" "ask-gloves" jem.id
        "Jem turns a hand over, showing the plain green wool and gray trim. ‘These are mine. I keep them on the hook at home when I'm not using them.’ They rub a thumb against a finger. ‘Warm hands make a difference when I'm trying to hold something still.’ The gloves fit their small hands; Jem doesn't offer them away."
        "Jem described their own gloves."
        :after #("gloves")
        :pattern "ask ?thing about the gloves")

      (Beat "ask-knot" "ask-knot" ned.id
        "Ned demonstrates the crossing motion in the air. ‘I know the knot. Today my hand won't keep the two ends where I want them.’ He gives a quick, shy smile. ‘I don't need a special bow. A firm knot I can open again will do.’ He lets his hands rest against his coat and looks toward Jem."
        "Ned explained the knot he wants."
        :after #("ned-job")
        :pattern "ask ?thing about the knot")

      (Beat "ask-paint" "ask-paint" bina.id
        "Bina points out the green on her fingertip. ‘I mixed that colour for a board. There was only a little in my tin, and I hoped to use it on another board too.’ She holds her finger up to the light. ‘A stripe on paper is easier to carry than the whole board, if the stripe stays where I put it.’"
        "Bina explained why the small amount of paint matters."
        :after #("bina-test")
        :pattern "ask ?thing about the paint")

      (Beat "ask-gust" "ask-gust" bina.id
        "Bina remembers the first gust. ‘I saw the card lift before I could catch it. You stopped it with your boot, and Jem put it on the ledge.’ She presses her palm flat to show how the paper had moved. ‘The wet stripe was facing up then. I didn't see the underside until Jem lifted a corner.’"
        "Bina described the earlier gust."
        :after #("catch")
        :pattern "ask ?thing what she saw")
     )

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {jem.id street.id bina.id street.id ned.id street.id}
    :props {gloves.id home.id
            sample street.id parcel ledge ledge street.id board street.id
            patch street.id tray street.id tin street.id replacement None}
    :local {
      sample (Entity "feature" "the sample card" #("sample" "card")
        "A square of paper with a green stripe.")
      parcel (Entity "feature" "Ned's parcel" #("parcel")
        "A paper parcel with a length of cord around it.")
      ledge (Entity "feature" "the low ledge" #("ledge")
        "A sloping stone ledge beside the path.")
      board (Entity "feature" "Bina's board" #("board")
        "A small board with room for a card.")
      patch (Entity "feature" "the wet patch" #("wet patch" "puddle")
        "A shallow patch of water beside the path.")
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray beside Bina's board.")
      tin (Entity "feature" "the paint tin" #("tin")
        "A small tin with green paint around its rim.")
      replacement (Entity "feature" "the new sample" #("new sample")
        "A square of paper with a fresh green stripe.")}
    :fixtures [gloves.id sample parcel ledge board patch tray tin replacement]
    :open-holders {ledge "on" board "on" patch "in" tray "on"}
    :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned")
              gloves.id #("gloves")}
    :answers {
      "where is the sample card" sample-place
      "where is neds parcel" parcel-place
      "where are jems gloves" glove-place
      "where is the new sample" replacement-place
      "what happened at the bell" bell-state
      "what happened to the paint" paint-state
      "which job comes first" choice-state}
    :village v))

(setv common
  #("catch the card with jem"
    "ask jem to fetch the gloves"
    "hear about the parcel from ned"
    "test the sample with bina"
    "weigh the two jobs with jem"))

(setv walkthroughs
  {"sample-end"
    (+ common
       #("choose the sample with bina"
         "lift the sample with jem"
         "press the sample with bina"
         "hear the bell with ned"
         "tie the late parcel for ned"
         "finish the sample job with bina"))
   "parcel-end"
    (+ common
       #("choose the parcel with ned"
         "lift the parcel with jem"
         "tie the parcel for ned"
         "hear the bell beside bina"
         "lift the wet card with bina"
         "make another sample with bina"
         "finish the parcel job with jem"))})

(setv optional-walkthroughs
  {"sample-end"
    (+ common
       #("ask jem about the gloves"
         "ask ned about the knot"
         "ask bina about the paint"
         "ask bina what she saw"
         "choose the sample with bina"
         "lift the sample with jem"
         "press the sample with bina"
         "hear the bell with ned"
         "tie the late parcel for ned"
         "finish the sample job with bina"))
   "parcel-end"
    (+ common
       #("ask jem about the gloves"
         "ask ned about the knot"
         "choose the parcel with ned"
         "lift the parcel with jem"
         "tie the parcel for ned"
         "hear the bell beside bina"
         "lift the wet card with bina"
         "make another sample with bina"
         "ask bina about the paint"
         "ask bina what she saw"
         "finish the parcel job with jem"))})
