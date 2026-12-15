"A round basket and a second pair of hands."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "birchfield-glint-hay-basket")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      glint (v.fact "birchfield-glint")
      home (v.fact "birchfield-29-birch-walk")
      street (v.fact "birch-walk"))

(assert (and (= (basket.one "owner") tess.id)
             (= (basket.one "used-with") glint.id)))
(assert (and (basket.allowed? "shift" tess.id)
             (basket.allowed? "lend" tess.id)))
(assert (= (basket.attribute "base") "reed"))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")
             (= (get glint.fields "pronouns") "it")
             (in noel.id (tess.targets "neighbor"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("birchfield-glint-hay-basket" "tess-lark" "noel-kim"
                     "birchfield-glint" "birchfield-29-birch-walk" "birch-walk")
      mat "glint-seam-mat"
      spot "glint-seam-test-spot"
      tray "glint-seam-tray"
      cloth "glint-seam-cloth"
      hay "glint-seam-hay")

(defn basket-place [w] (at-item w basket.id))
(defn hay-place [w] (at-item w hay))
(defn cloth-place [w] (at-item w cloth))

(defn prediction-state [w]
  (cond
    (in "fall" w.story)
    "You said the basket would tip. Noel's edge test showed that it did."
    (in "edge-test" w.story)
    "You said the basket would tip. Noel has set it on edge, but you haven't watched the result yet."
    (in "predict" w.story)
    "You said the basket would tip. Noel hasn't tried the edge yet."
    True
    "You haven't made a prediction about the basket on its edge."))

(defn test-state [w]
  (cond
    (in "fall" w.story)
    "The basket tipped onto the mat during Noel's test. That was earlier; ask where the basket is to find it now."
    (in "edge-test" w.story)
    "Noel has set the basket on its edge at the testing spot. The result is still to come."
    True
    "Noel hasn't set the basket on its edge."))

(defn plan-state [w]
  (cond
    (in "support-end" w.story)
    "Tess used the folded cloth as a support and left the basket on it."
    (in "turn-end" w.story)
    "You and Tess took turns holding the basket; she left it on the mat."
    (in "support-choice" w.story)
    "You chose to make a cloth support. Choosing it didn't move the basket."
    (in "turn-choice" w.story)
    "You chose to hold the basket for Tess. Choosing it didn't move the basket."
    (in "offer" w.story)
    "Tess would welcome either a hand on the basket or a support made from the cloth."
    True
    "Tess hasn't yet settled on a way to keep the basket still for the seam."))

(defn seam-state [w]
  (cond
    (in "turn-clean" w.story)
    "Tess pulled the caught hay from the seam while you held the basket."
    (in "support-clean" w.story)
    "You pulled the caught hay from the seam while the folded cloth supported the basket."
    True
    "A loose bit of hay is caught at the basket's seam."))

(setv story-type
 (connected-story
  "Glint's Basket on Edge"
  street.id
  "A small basket tilts in the hands of Tess Lark. A bit of hay is caught in its reed seam, and when she tries to pull it free the round basket turns with her hand. Noel Kim points at the mat on Birch Walk. ‘Set it on its edge,’ he says. Tess looks doubtful. ‘Will it stay there?’ She asks you to guess before they try."
  "Predict what the basket will do, then help Tess free the hay by holding it or making a support."
  {"turn-end" #("basket-on-mat" "The basket rests on the mat after you and Tess take turns.")
   "support-end" #("basket-on-cloth" "The basket rests on the folded cloth after you make a support.")}
  #(
    (Beat "predict" "predict-edge" noel.id
     "You tell Noel you think the basket will tip if he stands it on its round edge. He looks at the oval shape and smiles. ‘I thought the wide part would hold it up. Let's find out.’ Tess keeps both hands on her basket for now. The mat is clear enough for the little test, and the caught hay stays at the seam."
     "You predicted that the basket would tip on its edge."
     :pattern "predict the edge test with ?thing")

    (Beat "edge-test" "try-edge" noel.id
     "Tess lets Noel try his idea. He sets the basket on its round edge at the testing spot on the mat, with the caught hay at the top. His fingers open slowly. ‘There,’ he says, watching the gray trim. Tess bends close, her hand ready beside it. For a moment the basket is upright; nobody has pulled at the hay yet."
     "Noel set the basket on its edge for the test."
     :after #("predict") :reveal #(#(basket.id spot))
     :pattern "try the round edge with ?thing")

    (Beat "fall" "watch-tip" noel.id
     "The basket rocks once and tips onto the mat with a soft rustle. The bit of hay is still caught at the seam. Noel blinks, then gives a small laugh. ‘You were right. I thought that side was flatter.’ Tess picks a strand off her sleeve. ‘Now I need it still while I work, not just still for a breath.’"
     "The basket tipped from the testing spot onto the mat."
     :after #("edge-test") :reveal #(#(basket.id mat))
     :pattern "watch the edge test with ?thing")

    (Beat "offer" "offer-hand" tess.id
     "You offer Tess a second pair of hands. She points to the bit caught between the reeds. ‘I want to pull it out without bending the seam. You could hold the basket while I do it, and then we can set it down. Or you could fold that cloth on the tray to support it.’ Noel makes room beside the mat."
     "Tess offered a choice between holding the basket and making a support."
     :after #("fall") :pattern "offer a second hand to ?thing")

    (Beat "turn-choice" "choose-turns" tess.id
     "You choose to hold the basket for Tess. ‘Good,’ she says. ‘I'll tell you when I've got the hay, and then we can change hands to set it down.’ She points to a place for your fingers away from the seam. The basket remains on the mat while you agree on the grip. Noel watches from the other side."
     "You chose to hold the basket; it remains on the mat."
     :after #("offer") :group "basket-method"
     :pattern "choose holding turns with ?thing")

    (Beat "turn-lift" "hold-basket" tess.id
     "With Tess's permission, you lift her basket from the mat and hold it by the sides. It is light, but the round edge shifts against your palms until you find a firm grip. Tess waits for your nod before reaching toward the seam. The little bit of hay is easy to see now, caught between two reeds just below the gray trim."
     "You lifted Tess's basket and hold it for her."
     :after #("turn-choice") :reveal #(#(basket.id "pack"))
     :pattern "hold the basket for ?thing")

    (Beat "turn-clean" "free-hay-together" tess.id
     "You keep the basket steady while Tess pinches the loose hay. It catches once, and she changes the angle of her fingers rather than pulling harder. Then the strand comes free. She lays it on the tray. ‘That's better. I couldn't hold this side and reach that bit at the same time.’ You still have the basket in your hands."
     "Tess removed the caught hay while you held the basket."
     :after #("turn-lift") :carry #(basket.id) :reveal #(#(hay tray))
     :pattern "free the hay with ?thing")

    (Beat "turn-set" "change-hands" tess.id
     "Tess puts her hands under the basket and tells you when she has it. You let go; she lowers it onto the mat, flat side down. The seam faces up, and the hay she removed stays on the tray. ‘A change of hands is easier when we say when,’ she says. Noel gives the basket a little room instead of reaching for it."
     "Tess took the basket from you and set it on the mat."
     :after #("turn-clean") :carry #(basket.id) :reveal #(#(basket.id mat))
     :pattern "change hands with ?thing")

    (Beat "turn-end" "finish-turns" tess.id
     "Tess runs a finger beside the seam without lifting the basket. Nothing catches. ‘I'll take it back in for Glint in a moment,’ she says. Noel looks at the flat basket and then at the narrow testing spot. ‘I like this side better,’ he says. Tess laughs. The basket remains on the mat while she picks up the tray."
     "The basket is on the mat with its seam clear."
     :after #("turn-set") :pattern "finish the holding turn with ?thing")

    (Beat "support-choice" "choose-support" tess.id
     "You choose to make a support from the cloth. Noel leans over the tray. ‘A fold on each side might stop the basket rolling,’ he says. Tess likes the idea of having both hands free, but asks you to try the empty support before moving her basket. For now the cloth and basket are still where they were."
     "You chose a cloth support; neither cloth nor basket has moved."
     :after #("offer") :group "basket-method"
     :pattern "choose the cloth support with ?thing")

    (Beat "fold-support" "fold-cloth" noel.id
     "You lift the cloth from the mat, fold its sides inward, and set it on the tray. The two soft folds leave a shallow space between them. Noel presses one side with a finger and watches it rise again. ‘That looks more like a place for a round thing,’ he says. Tess keeps the basket on the mat while you finish the folds."
     "You folded the cloth on the tray to make a support."
     :after #("support-choice") :reveal #(#(cloth tray))
     :pattern "fold the support with ?thing")

    (Beat "seat-basket" "settle-support" tess.id
     "Tess gives you permission to move her basket. You lift it from the mat and settle it between the folds on the tray. One fold slips outward, so you tuck it back against the round edge. The basket stays with the seam facing up when you let go. ‘Now try the hay,’ Tess says. Noel keeps his hands away to see whether it rolls."
     "You set the basket on the folded cloth."
     :after #("fold-support") :reveal #(#(basket.id cloth))
     :pattern "settle the basket with ?thing")

    (Beat "support-clean" "free-hay-supported" tess.id
     "You pinch the bit of hay at the seam. The basket shifts a little against the cloth, then stays in place as you ease the strand free. Tess points out the end caught under a reed; you pull it along the seam rather than across it. You set the loose hay on the tray. Noel peers at the folds. ‘That held,’ he says."
     "You removed the caught hay while the cloth supported the basket."
     :after #("seat-basket") :reveal #(#(hay tray))
     :pattern "free the supported hay with ?thing")

    (Beat "support-end" "finish-support" tess.id
     "Tess checks the clear seam with one finger. The basket stays in the folded cloth, and she has both hands free to lift the tray when she is ready. ‘I can take it in for Glint like this,’ she says. Noel looks at his earlier testing spot. ‘Your guess was better than mine. That fold has more to hold onto.’"
     "The basket is on the cloth with its seam clear."
     :after #("support-clean") :pattern "finish the cloth support with ?thing")

    (Beat "about-glint" "ask-glint" tess.id
     "‘Glint is my rabbit,’ Tess says. ‘It has a fine way of finding the bit of hay it wants.’ Her voice goes low as she speaks of it. ‘The basket is for its feed. I brought it outside to see this seam in the light; Glint is at home, not out here with us.’ Noel smiles at the thought of the rabbit."
     "Tess described Glint and why she brought the basket outside."
     :pattern "ask ?thing about glint")

    (Beat "about-basket" "ask-basket" tess.id
     "Tess describes the small basket with a tailor's eye. ‘Reed at the base, gray at the trim, and a round edge that likes to turn in your hands.’ It is hers, and she decides who handles it. She wants the seam clear before using it for Glint's feed. ‘I'm glad of help,’ she adds, ‘particularly if you ask me first.’"
     "Tess described her basket and welcomed help with her permission."
     :pattern "ask ?thing about the basket")

    (Beat "about-guess" "ask-guess" noel.id
     "Noel explains why he expected the basket to stand. ‘I looked at the wide oval and forgot to look at the edge. In my head the bottom was flat all the way round.’ He points to his own palm and rocks it from side to side. ‘Your guess made me wait and watch instead of going straight for the seam.’"
     "Noel explained the mistake behind what he expected."
     :after #("fall") :pattern "ask ?thing about his guess")

    (Beat "about-seam" "ask-seam" tess.id
     "Tess shows you with her fingers how the hay caught between two reeds. ‘I tried to pull it across the seam, and the whole basket turned. Pulling along the seam gives the strand a better way out.’ She makes the small movement in the air. ‘The basket is light, so it doesn't take much to make it move.’"
     "Tess explained how the hay caught and how she would pull it."
     :after #("fall") :pattern "ask ?thing about the seam")

    (Beat "about-tray" "ask-tray" noel.id
     "Noel points out the shallow tray beside the mat. ‘There's room for the cloth on that, with the edges folded in. I wouldn't expect the bare tray to hold a round basket still by itself.’ He gives the tray a gentle tap. Tess says she brought it out with the cloth when she came to look at the seam."
     "Noel described what the tray and cloth could do together."
     :after #("fall") :pattern "ask ?thing about the tray")

    (Beat "about-light" "ask-light" tess.id
     "‘Outside I can see the little spaces between the reeds,’ Tess says. She holds up her hand and turns it in the soft light. ‘Inside, I first thought the hay was a loose piece of the basket. When I looked again, I could see it was a strand caught in the seam.’ She is glad she looked twice before pulling."
     "Tess explained how a closer look changed what she saw."
     :after #("fall") :pattern "ask ?thing about the light")

    (Beat "about-turns" "ask-turns" noel.id
     "Noel holds out both hands to show what he means. ‘One person can hold while the other works, then say when it's time to change hands. Or the cloth can do some of the holding.’ He draws his hands apart again. ‘Either way, I'd like to see the basket stay where someone puts it this time.’ Tess gives him a quick smile."
     "Noel described the two ways to steady the basket."
     :after #("offer") :pattern "ask ?thing about steady hands")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {tess.id street.id noel.id street.id}
  :props {basket.id tess.id mat street.id spot mat tray street.id
          cloth mat hay basket.id}
  :local {mat (Entity "feature" "the work mat" #("mat")
                "A mat laid on the public path, with space for the small basket.")
          spot (Entity "feature" "the testing spot" #("testing spot")
                 "A spot on the mat for trying the basket on its round edge.")
          tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray with enough room for the folded cloth.")
          cloth (Entity "feature" "the soft cloth" #("cloth")
                  "A soft cloth that can be folded into a support.")
          hay (Entity "feature" "the loose hay" #("hay" "strand")
                "A small strand of hay, once caught at the basket's seam.")}
  :details {street.id "The paved walk outside 29 Birch Walk is quiet. Tess and Noel have made a little working place on the path."
            home.id "Tess's home stands beside Birch Walk."
            basket.id "A small, light reed basket with gray trim and a round edge."}
  :aliases {tess.id #("tess") noel.id #("noel")
            basket.id #("basket" "hay basket")}
  :fixtures [basket.id mat spot tray cloth hay]
  :open-holders {mat "on" spot "on" tray "on" cloth "on" basket.id "on"}
  :answers {"where is glints hay basket" basket-place
            "where is the loose hay" hay-place
            "where is the cloth" cloth-place
            "what was my prediction" prediction-state
            "what happened in the edge test" test-state
            "what is the plan" plan-state
            "what happened to the seam" seam-state}
  :village v))

(setv common
 #("predict the edge test with noel"
   "what was my prediction"
   "where is glints hay basket"
   "try the round edge with noel"
   "what was my prediction"
   "where is glints hay basket"
   "watch the edge test with noel"
   "what happened in the edge test"
   "where is glints hay basket"
   "offer a second hand to tess"))

(setv walkthroughs
 {"turn-end"
  (+ common
   #("choose holding turns with tess"
     "what is the plan"
     "where is glints hay basket"
     "hold the basket for tess"
     "where is glints hay basket"
     "where is the loose hay"
     "free the hay with tess"
     "where is the loose hay"
     "what happened to the seam"
     "change hands with tess"
     "where is glints hay basket"
     "finish the holding turn with tess"))
  "support-end"
  (+ common
   #("choose the cloth support with tess"
     "what is the plan"
     "where is glints hay basket"
     "fold the support with noel"
     "where is the cloth"
     "where is glints hay basket"
     "settle the basket with tess"
     "where is glints hay basket"
     "free the supported hay with tess"
     "where is the loose hay"
     "what happened to the seam"
     "finish the cloth support with tess"))})

(setv optional-walkthroughs
 {"turn-end"
  (+ common
   #("ask tess about glint"
     "ask tess about the basket"
     "ask noel about his guess"
     "ask tess about the seam"
     "ask noel about the tray"
     "ask tess about the light"
     "ask noel about steady hands"
     "choose holding turns with tess"
     "hold the basket for tess"
     "free the hay with tess"
     "change hands with tess"
     "finish the holding turn with tess"))
  "support-end"
  (+ common
   #("choose the cloth support with tess"
     "fold the support with noel"
     "settle the basket with tess"
     "free the supported hay with tess"
     "ask tess about glint"
     "ask tess about the basket"
     "ask noel about his guess"
     "ask tess about the seam"
     "ask noel about the tray"
     "ask tess about the light"
     "ask noel about steady hands"
     "finish the cloth support with tess"))})
