"A gust puts a small pencil clue between two errands."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "hazelcross-handel-lead")
      lena (v.fact "lena-vega")
      inez (v.fact "inez-vega")
      santi (v.fact "santi-vega")
      huw (v.fact "huw-lang")
      handel (v.fact "hazelcross-handel")
      home (v.fact "hazelcross-21-hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      street (v.fact "hazel-crescent")
      road (v.fact "clock-lane")
      slip "bell-run-arrow-slip"
      sample "bell-run-book-sample"
      board "bell-run-board"
      tray "bell-run-tray"
      patch "bell-run-corner-patch")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") lena.id)
             (= (lead.one "used-with") handel.id)
             (lead.allowed? "shift" lena.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get bindery.fields "access") "staff")
             (in lena.id (bindery.targets "stewards"))
             (= (huw.one "works-at") bindery.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")
             (= (get huw.fields "pronouns") "he")
             (= (get handel.fields "pronouns") "it")))

(setv entry-room street.id
      anchor-facts #("hazelcross-handel-lead" "lena-vega" "hazelcross-handel"
                     "inez-vega" "santi-vega" "huw-lang" "hazel-crescent"
                     "clock-lane-bookbindery" "hazelcross-21-hazel-crescent"
                     "clock-lane"))

(defn slip-place [w] (at-item w slip))
(defn sample-place [w] (at-item w sample))
(defn dog-place [w] (at-item w handel.id))
(defn lead-place [w] (at-item w lead.id))

(defn first-errand [w]
  (cond
    (in "choose-walk" w.story)
      "You chose Handel's walk first. Huw's sample must wait."
    (in "choose-sample" w.story)
      "You chose Huw's sample first. Handel's walk must wait."
    True "Neither errand has been chosen first."))

(defn arrow-knowledge [w]
  (cond
    (in "read-arrow" w.story)
      "You saw a blue star beside the arrow. Santi says he drew it."
    (in "walk-to-patch" w.story)
      "Inez took the slip before you read the small mark beside the arrow."
    (in "pass-sample" w.story)
      "Inez took the slip before you read the small mark beside the arrow."
    (in "catch-slip" w.story)
      "The arrow slip is open on the board. There is a small mark beside the arrow."
    True "Lena has the arrow slip; you have not read it."))

(defn deadline-state [w]
  (cond
    (in "sample-bell" w.story)
      "The sample was on the tray when the bell sounded. Handel had not walked to the patch."
    (in "walk-bell" w.story)
      "Handel reached the patch before the bell. The sample had not reached Huw."
    (in "walk-to-patch" w.story)
      "Handel has reached the patch. The bell has not sounded yet."
    (in "show-sample" w.story)
      "Huw has set out the sample. The bell has not sounded yet."
    (in "pass-sample" w.story)
      "Huw has the sample, but has not set it out. The bell has not sounded yet."
    True "The bell has not sounded; neither errand has reached its end."))

(setv story-type
 (connected-story
  "Santi's Star at the Bell" street.id
  "A slip jumps out of Lena's hand just as she presses a blue book cover the wrong way. A gust blows it toward the curb. On a board by the public path is the small book sample; beside Lena, Handel waits on its gray lead. Huw needs the sample set out before the bell. Santi wants to see Handel reach the corner patch before that same bell. There is time for one errand, but not both."
  "Catch the slip, find out which way the sample folds, and decide which errand goes first."
  {"walk-end" #("walk-before-bell" "Handel reached the patch before the bell. Inez holds the sample for Huw to show later.")
   "sample-end" #("sample-before-bell" "Huw set out the sample before the bell. Handel still waits with Lena.")}
  #(
   (Beat "catch-slip" "catch-slip" lena.id
    "You catch the slip against your palm before it reaches the curb. Lena lets out a breath. ‘I thought the blue went outside,’ she says, looking at the sample she has just pressed. A dusty thumb mark shows on the blue. You lay the slip open on the board beside it. An arrow and a small mark are visible in the pencil lines."
    "You caught the slip and laid it open." :reveal #(#(slip board))
    :pattern "catch the slip with ?thing")

   (Beat "compare-fold" "compare-fold" sample
    "You lift the corner of the sample and compare its old fold with the one Lena has made. The crease brings the blue to the inside, not the outside. Lena opens it and follows the old line instead. The dusty mark is still there, but now it is inside the fold. ‘I was too quick,’ she says. Huw gives the edge an interested look."
    "The old crease showed the blue belongs inside." :after #("catch-slip")
    :pattern "compare the folds on ?thing")

   (Beat "hear-deadline" "hear-deadline" huw.id
    "Huw sets a flat tray beside the board. ‘A customer is due at the bell,’ he says in a low voice. ‘I want the sample on this tray so it can be seen as soon as they arrive.’ He glances at the corrected fold. ‘I can show it later if I have to, but the first chance will be gone.’"
    "Huw needs the sample on the tray before the bell." :after #("compare-fold")
    :pattern "hear the time from ?thing")

   (Beat "hear-patch" "hear-patch" santi.id
    "Santi points along the curve of Hazel Crescent. ‘That patch! I want to see Handel get there before the bell.’ Inez says she is taking him home when it sounds, so a later walk will not be the one he hoped to watch. Handel sniffs near Lena's boot. Lena keeps the lead in her hand and gives it room to stand."
    "Santi wants to see Handel reach the patch before the bell." :after #("compare-fold")
    :pattern "hear the walk wish from ?thing")

   (Beat "read-arrow" "read-arrow" slip
    "You bend close to the slip while it lies open. Beside the arrow is a tiny blue star, with one point much longer than the others. Santi leans over the board. ‘I made that! The long bit points in.’ Inez smiles at the uneven point. The star is small enough that you could have missed it from the other side of the board."
    "You saw Santi's small blue star beside the arrow." :after #("catch-slip")
    :pattern "read the mark on ?thing")

   (Beat "talk-mistake" "talk-mistake" inez.id
    "Inez rubs the dusty mark with a fingertip and stops before it spreads. ‘I saw Lena press the blue out. I nearly said it was right, because the color is so lovely.’ She studies the old crease instead. ‘The fold told us more than the color did.’ Lena laughs once, quietly. ‘We were both ready to send it the wrong way.’"
    "Inez noticed how easily she had agreed with the wrong fold."
    :after #("compare-fold") :pattern "ask ?thing about the wrong fold")

   (Beat "talk-lead" "talk-lead" lena.id
    "Lena shows you the gray strap in her hand without letting go. ‘It's Handel's lead. I brought it out and clipped it on; I'll hold it for the walk.’ The nylon bends easily around her fingers. Handel looks up at her, then back toward the patch. Lena loosens her grip enough for the strap to hang in a gentle curve."
    "Lena explained that she holds Handel's lead."
    :pattern "ask ?thing about the gray lead")

   (Beat "talk-huw" "talk-huw" huw.id
    "Huw draws a line in the air along an imaginary fold. ‘A sample tells someone what a book can be like. It doesn't need to be a whole book.’ He has a quick smile for the little blue mark. ‘The inside matters too. I'd rather show this fold than hurry and show the blue on the wrong side.’"
    "Huw explained what he wants the sample to show."
    :after #("compare-fold") :pattern "ask ?thing about the sample")

   (Beat "talk-star" "talk-star" santi.id
    "Santi holds up one finger for the long point of his star, then spreads the others. ‘It was going in, in, in!’ Inez says he made the mark while she held the slip steady. He tries to draw another star in the air, loses a point, and laughs. The star you saw was on the slip, not on the book sample."
    "Santi described making the star you saw."
    :after #("read-arrow") :pattern "ask ?thing about the star")

   (Beat "feel-edge" "feel-edge" sample
    "You trace the pale edge of the sample with one finger. The old crease is soft from being folded; the edge Lena pressed has a sharper feel. Huw watches without taking it from you. ‘Those two lines are easy to mix up in a hurry,’ he says. The blue is tucked inside now, and the pale side is on the outside."
    "You felt the two different creases."
    :after #("compare-fold") :pattern "feel the edge of ?thing")

   (Beat "talk-wait" "talk-wait" lena.id
    "Lena listens to the little sounds along the street: a boot on paving, Handel's nail taps, the board moving in the breeze. ‘I can wait for Huw, or he can wait for me,’ she says. ‘Please choose the first thing, not for both of us to hurry at once.’ She looks toward Santi. ‘He should know which thing he will see.’"
    "Lena asked for one clear first errand."
    :after #("hear-deadline" "hear-patch") :pattern "ask ?thing about waiting")

   (Beat "choose-walk" "choose-walk" lena.id
    "You tell Lena to take Handel to the patch first. Santi jumps up and down on his heels. Huw looks toward his tray, then nods. ‘I'll miss the first chance to show the sample, but I can show it later.’ Lena points along the curve and asks Santi to watch from beside Inez. No one has moved the sample or started the walk yet."
    "You chose the walk first; neither errand has moved yet."
    :after #("hear-deadline" "hear-patch") :group "first-errand"
    :pattern "choose the walk with ?thing")

   (Beat "walk-to-patch" "walk-to-patch" lena.id
    "Lena walks Handel along the curve to the corner patch, holding its lead. Its ears lift as it sniffs the grass. Santi counts their steps aloud from beside Inez. A fresh gust lifts the arrow slip; Inez catches it and folds it into her hand. The sample remains on the board, and Huw's tray is still empty."
    "Handel reached the patch; Inez caught the slip."
    :after #("choose-walk") :reveal #(#(handel.id patch) #(slip inez.id))
    :pattern "walk to the patch with ?thing")

   (Beat "walk-bell" "walk-bell" huw.id
    "The bell sounds while Lena and Handel are at the patch. Huw's hand rests on the empty tray. He had hoped to have the sample ready for the customer at the sound, but it is still on the board. ‘Later, then,’ he says. Santi calls out the last number he counted, and Inez turns her head so he can see her smile."
    "The bell sounded with the sample still on the board."
    :after #("walk-to-patch") :pattern "hear the walk bell with ?thing")

   (Beat "hold-sample" "hold-sample" inez.id
    "Inez lifts the folded sample from the board and holds it carefully by its pale edges. ‘I'll keep this for Huw until he wants to show it,’ she says. The dusty mark is still inside. Santi asks to touch the blue, and she opens a corner for him before closing it again. Huw moves his empty tray out of the breeze."
    "Inez took the sample to hold for Huw."
    :after #("walk-bell") :reveal #(#(sample inez.id))
    :pattern "save the sample with ?thing")

   (Beat "walk-end" "walk-end" lena.id
    "Lena stops with Handel at the patch and lets Santi have a good look from where he stands. Handel sniffs once more, then turns its head toward her. ‘You got your walk to watch,’ she calls. Santi gives it a wave. Huw has missed his first chance, but Inez has the sample ready for the later one."
    "Handel remains at the patch while Inez holds the sample."
    :after #("hold-sample") :pattern "finish the patch visit with ?thing")

   (Beat "choose-sample" "choose-sample" huw.id
    "You tell Huw to set out the sample first. He draws the tray a little closer to the board. Santi's face falls. Lena crouches beside him and says Handel will still get a walk, but he will not see it reach the patch before the bell. Huw thanks you and waits for the sample; it is still on the board."
    "You chose the sample first; it is still on the board."
    :after #("hear-deadline" "hear-patch") :group "first-errand"
    :pattern "choose the sample with ?thing")

   (Beat "pass-sample" "pass-sample" huw.id
    "You lift the sample by its pale edges and pass it to Huw. He holds the old fold together with his thumb. The breeze catches the arrow slip at the same moment, and Inez takes it into her hand before it can slide away. Santi watches Handel instead of the board. The dog remains beside Lena, short of the patch."
    "You passed Huw the sample; Inez caught the slip."
    :after #("choose-sample") :reveal #(#(sample huw.id) #(slip inez.id))
    :pattern "pass the sample to ?thing")

   (Beat "show-sample" "show-sample" huw.id
    "Huw sets the sample on the flat tray, pale side up. He opens one corner to show the blue inside, then leaves it folded where it can be seen from the path. The dusty thumb mark stays inside. ‘There,’ he says, stepping back. Lena keeps Handel beside her, and Santi counts the stones between the dog and the patch."
    "Huw set the sample on the tray."
    :after #("pass-sample") :reveal #(#(sample tray))
    :pattern "set out the sample with ?thing")

   (Beat "sample-bell" "sample-bell" huw.id
    "The bell sounds with the sample on Huw's tray. He can show the pale outside and open the blue fold for the customer. ‘That was just in time,’ he says. Across the board, Santi stops counting stones. Handel has not reached the patch. Lena stays beside the dog and lets Santi take a moment before she speaks."
    "The bell sounded with the sample ready and Handel still waiting."
    :after #("show-sample") :pattern "hear the sample bell with ?thing")

   (Beat "sample-end" "sample-end" santi.id
    "Santi gives Handel a small wave from beside Inez. ‘I wanted to see the patch,’ he says. Lena nods. ‘I know. I'll take Handel later, after you go in.’ Santi looks at the sample on the tray, then waves at the dog again. Huw leaves the sample where it can be seen, with the blue folded inside."
    "The sample remains on the tray; Handel's walk waits."
    :after #("sample-bell") :pattern "finish the waiting walk with ?thing")
  )
  :rooms [street.id road.id home.id bindery.id]
  :closed [home.id bindery.id]
  :cast {lena.id street.id inez.id street.id santi.id street.id
         huw.id street.id handel.id street.id}
  :props {lead.id lena.id slip lena.id sample board board street.id
          tray street.id patch street.id}
  :local {slip (Entity "feature" "the arrow slip" #("slip" "arrow slip")
                        "A small slip with a pencilled arrow and a tiny blue star.")
          sample (Entity "feature" "the book sample" #("sample" "book sample")
                          "A small folded book sample with pale and blue sides.")
          board (Entity "feature" "the wooden board" #("board")
                         "A wooden board set beside the public path.")
          tray (Entity "feature" "the flat tray" #("tray")
                        "A flat tray set beside the board.")
          patch (Entity "feature" "the corner patch" #("patch" "corner patch")
                         "A patch of grass along the curve of Hazel Crescent.")}
  :fixtures [lead.id handel.id slip sample board tray patch]
  :open-holders {board "on" tray "on" patch "on"}
  :aliases {lena.id #("lena") inez.id #("inez") santi.id #("santi")
            huw.id #("huw") handel.id #("handel") lead.id #("lead")}
  :answers {"where is the arrow slip" slip-place
            "where is the book sample" sample-place
            "where is handel" dog-place
            "where is handels lead" lead-place
            "which errand comes first" first-errand
            "what did the arrow show" arrow-knowledge
            "what happened to the deadline" deadline-state}
  :village v))

(setv common #("catch the slip with lena"
               "where is the arrow slip"
               "compare the folds on book sample"
               "hear the time from huw"
               "hear the walk wish from santi"
               "where is handel"
               "where is the book sample"
               "where is the arrow slip")
      walk-commands #("choose the walk with lena"
                      "which errand comes first"
                      "where is handel"
                      "where is the arrow slip"
                      "walk to the patch with lena"
                      "where is handel"
                      "where is the arrow slip"
                      "hear the walk bell with huw"
                      "where is the book sample"
                      "save the sample with inez"
                      "where is the book sample"
                      "finish the patch visit with lena")
      sample-commands #("choose the sample with huw"
                        "which errand comes first"
                        "where is the book sample"
                        "where is the arrow slip"
                        "pass the sample to huw"
                        "where is the book sample"
                        "where is the arrow slip"
                        "set out the sample with huw"
                        "where is the book sample"
                        "hear the sample bell with huw"
                        "finish the waiting walk with santi"))

(setv walkthroughs
      {"walk-end" (+ common walk-commands)
       "sample-end" (+ common sample-commands)}
      optional-walkthroughs
      {"walk-end"
       (+ common #("read the mark on arrow slip"
                   "what did the arrow show"
                   "ask santi about the star"
                   "ask inez about the wrong fold"
                   "ask lena about the gray lead"
                   "ask huw about the sample"
                   "feel the edge of book sample"
                   "ask lena about waiting")
          walk-commands)
       "sample-end"
       (+ common #("read the mark on arrow slip"
                   "what did the arrow show"
                   "ask santi about the star"
                   "ask inez about the wrong fold"
                   "ask lena about the gray lead"
                   "ask huw about the sample"
                   "feel the edge of book sample"
                   "ask lena about waiting")
          sample-commands)})
