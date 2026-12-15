"An oval bowl and a folded surprise on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "birchfield-wiggle-hay-bowl")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      iona (v.fact "iona-bell")
      wiggle (v.fact "birchfield-wiggle")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      road (v.fact "lime-fold")
      paper "oval-surprise-paper"
      tray "oval-surprise-tray"
      board "oval-surprise-board"
      ground "oval-surprise-ground")

(assert (and (= (bowl.attribute "base") "clay")
             (= (bowl.attribute "shape") "oval")
             (= (bowl.attribute "use") "feed")))
(assert (and (= (bowl.one "owner") mae.id)
             (= (bowl.one "used-with") wiggle.id)
             (bowl.allowed? "shift" mae.id)))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (= (get iona.fields "pronouns") "she")
             (= (get wiggle.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (wiggle.one "home") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("birchfield-wiggle-hay-bowl" "mae-cole" "erin-cole"
                     "iona-bell" "birchfield-wiggle" "birchfield-23-kite-rise"
                     "kite-rise" "lime-fold"))

(defn bowl-place [w]
  (at-item w bowl.id))

(defn paper-place [w]
  (at-item w paper))

(defn prediction [w]
  (cond
    (in "paper-falls" w.story)
      "You guessed the folded paper would stand. It leaned against the oval bowl, then fell onto the clear patch."
    (in "try-paper" w.story)
      "You guessed the folded paper would stand. Erin has set it beside the bowl; you haven't seen what it will do next."
    (in "predict" w.story)
      "You guessed the folded paper would stand. Erin hasn't tried it beside the bowl yet."
    True
      "You haven't made a guess about the folded paper yet."))

(defn iona-knowledge [w]
  (cond
    (in "clue" w.story)
      "Iona knows Erin is working with paper for the outside of an oval bowl. Erin kept the reason for the surprise to herself."
    (in "invite" w.story)
      "Iona wants to help, but Erin hasn't told her what shape to allow for."
    True
      "Iona hasn't yet been asked to help with Erin's paper."))

(defn paper-result [w]
  (cond
    (in "mat-end" w.story)
      "Erin's paper is a mat on the low board, with the bowl on it. Mae has seen the surprise."
    (in "weight-mat" w.story)
      "Erin's paper is a mat on the low board, with the bowl on it. Mae hasn't yet seen the whole surprise."
    (in "spread-mat" w.story)
      "Erin has spread the paper on the low board. The bowl is still on the tray."
    (in "collar-end" w.story)
      "Erin's paper stands around the bowl on the tray. Mae has seen the surprise."
    (in "shape-collar" w.story)
      "Erin's paper stands around the bowl on the tray. Mae hasn't yet seen the whole surprise."
    (in "lift-collar" w.story)
      "The paper is back on the tray beside the bowl. Its new folds aren't finished."
    (in "paper-falls" w.story)
      "The paper fell onto the clear patch after leaning against the bowl."
    (in "try-paper" w.story)
      "Erin set the folded paper beside the bowl; it is leaning against the edge."
    True
      "Erin has kept her folded paper with her. She hasn't tried it beside the bowl."))

(defn surprise-state [w]
  (cond
    (in "mat-end" w.story)
      "Erin has shown Mae her paper mat for Wiggle's bowl."
    (in "collar-end" w.story)
      "Erin has shown Mae her paper collar for Wiggle's bowl."
    (in "notice" w.story)
      "Erin wants to make something for Mae to put around or under Wiggle's bowl. She wants Mae to see it when it is ready."
    True
      "Erin is holding a folded piece of paper close, but she hasn't told you her plan."))

(setv story-type
  (connected-story
    "Erin's Oval Surprise"
    street.id
    "A fold of green paper pops out of Erin's hands on Kite Rise. She catches it against her coat before the breeze can take it. Mae stands nearby with Wiggle's hay bowl, while Iona holds a low board steady with her foot. ‘Don't look yet, Mum!’ Erin says. Mae turns her head with a smile and nearly bumps the bowl against the tray."
    "Help Erin test her paper, then make a surprise that Mae can see."
    {"collar-end" #("paper-collar" "The paper stands around Wiggle's bowl on the tray.")
     "mat-end" #("paper-mat" "The bowl rests on Erin's paper mat on the low board.")}
    #(
      (Beat "notice" "notice-fold" erin.id
        "Erin opens her hands just enough for you to see a green fold. ‘It's for Mum,’ she whispers. She wants to make a little paper ring around Wiggle's bowl, with the points standing up like a petal on a flower. Mae knows Erin is making something, but not what. Erin glances at Iona. ‘I need help. I don't want to tell everything.’"
        "Erin shared her plan with the visitor."
        :pattern "notice the fold with ?thing")
      (Beat "invite" "invite-help" iona.id
        "Iona bends toward Erin, keeping her voice soft. ‘I can help with a fold, but I need to know what it has to fit.’ Erin presses the paper to her coat. ‘It's a surprise for Mum.’ Iona nods. ‘Then tell me only the part I need.’ Mae looks toward the street and gives them a little time."
        "Iona asked for enough information to help."
        :after #("notice") :pattern "invite help from ?thing")
      (Beat "clue" "offer-clue" erin.id
        "You suggest telling Iona the shape without telling her the reason. Erin thinks, then says, ‘It goes outside a bowl. The bowl is oval, not round.’ Iona draws an oval in the air with one finger. ‘That helps. I won't ask whose idea it was or what you want Mum to say.’ Erin's shoulders come down a little."
        "Erin told Iona the shape while keeping her surprise."
        :after #("invite") :pattern "offer a shape clue with ?thing")
      (Beat "set-bowl" "set-bowl" mae.id
        "Mae hears that the bowl is wanted for a test. She sets Wiggle's empty green clay bowl on the tray, its long sides facing Erin. ‘I brought it out myself,’ she says. ‘You can show me when you're ready.’ She steps to the other side of the board and looks down Lime Fold, leaving the bowl where everyone can see its oval edge."
        "Mae moved her bowl from her hand to the tray."
        :after #("clue") :reveal #(#(bowl.id tray))
        :pattern "ask ?thing to set out the bowl")
      (Beat "predict" "predict-standing" erin.id
        "Erin holds up the folded paper without letting Mae see its pointed edge. The opening looks almost round. You guess that the paper will stand beside the bowl without help. ‘I think so too,’ Erin says quickly. Iona looks from the paper to the longer sides of the bowl. ‘Let's find out,’ she says, rather than changing the folds for them."
        "The visitor predicted that the paper would stand."
        :after #("set-bowl") :pattern "guess the paper will stand with ?thing")
      (Beat "try-paper" "try-paper" erin.id
        "You steady one side while Erin sets her folded paper on the tray around the bowl. The green points rise, but the round opening presses against the long ends of the bowl. Erin lets go first, then you do. For a moment the paper leans on the clay. ‘See?’ she says, watching its edge rather than Mae. Iona holds her hands still."
        "Erin placed the paper on the tray for the test."
        :after #("predict") :reveal #(#(paper tray))
        :pattern "try the paper with ?thing")
      (Beat "paper-falls" "watch-fall" iona.id
        "A folded point slips past the edge of the bowl. The paper tips off the tray and lands on the clear patch with a dry rustle. ‘Oh,’ says Erin. Iona points to the two ends. ‘I thought your round fold might hold. I was wrong too; the bowl is longer than the opening.’ Mae turns at the sound, but the paper's points face away from her."
        "The paper fell; Iona saw why the round opening failed."
        :after #("try-paper") :reveal #(#(paper ground))
        :pattern "watch the fold with ?thing")
      (Beat "choose-collar" "choose-collar" erin.id
        "Erin crouches beside the paper without picking it up. ‘I still want the points to stand,’ she says. You suggest widening the fold into an oval collar. Iona thinks the ends can open out if the side folds are made shorter. Erin chooses to try that instead of making a flat mat. The paper remains on the patch for now."
        "Erin chose an oval collar; the paper has not moved."
        :after #("paper-falls") :group "paper-choice"
        :pattern "choose standing points with ?thing")
      (Beat "lift-collar" "lift-collar" erin.id
        "You lift one edge of the paper while Erin lifts the other. Together you bring it back to the tray, beside the bowl. Erin opens the round fold at its two ends; the green points bend outward but do not tear. ‘It's wider already,’ she says. Iona holds the tray steady, leaving room for Erin's hands to work."
        "The visitor and Erin moved the paper back to the tray."
        :after #("choose-collar") :reveal #(#(paper tray))
        :pattern "lift the fold with ?thing")
      (Beat "shape-collar" "shape-collar" iona.id
        "Iona shows Erin how to make a short fold along each side. You press the creases while Erin opens the ends around the bowl. The paper now stands as an oval collar on the tray, with its points outside the clay edge. ‘It needs more room at the ends,’ Erin says, and adjusts one point until it stands clear."
        "The paper collar stands around the bowl on the tray."
        :after #("lift-collar") :pattern "shape the oval with ?thing")
      (Beat "collar-end" "show-collar" mae.id
        "Erin asks Mae to turn around. ‘It's a flower for Wiggle's bowl,’ she says. Mae looks at the green points around the clay and gives a quick smile. ‘You made the long ends fit!’ Erin points out the fold she changed after the fall. The bowl and its paper collar remain on the tray while Mae looks closely."
        "Mae saw Erin's standing paper collar."
        :after #("shape-collar") :pattern "show the standing surprise to ?thing")
      (Beat "choose-mat" "choose-mat" erin.id
        "Erin looks at the fallen paper, then at the low board. ‘The points could lie flat like a flower,’ she says. You suggest a mat beneath the bowl instead of a standing collar. Iona says the board will give her a flat place to work. Erin chooses the mat. She leaves the paper on the patch until they are ready to move it."
        "Erin chose a flat mat; the paper has not moved."
        :after #("paper-falls") :group "paper-choice"
        :pattern "choose flat points with ?thing")
      (Beat "spread-mat" "spread-mat" erin.id
        "You hold the paper by one edge as Erin carries the other to the low board. She opens the round fold and presses the points flat with her palms. Iona keeps the board from shifting. A crease still rises in the middle, so Erin runs a finger along it twice. ‘There. The bowl can go in the middle,’ she says."
        "The visitor and Erin spread the paper on the board."
        :after #("choose-mat") :reveal #(#(paper board))
        :pattern "spread the paper with ?thing")
      (Beat "weight-mat" "weight-mat" mae.id
        "Erin asks Mae to move the bowl, still without showing her the paper points. Mae lifts the empty clay bowl from the tray and sets it in the middle of the paper on the board. The long sides cover the raised crease. Erin checks that a green point shows at each end. ‘All right,’ she says. ‘You can turn now.’"
        "Mae moved the bowl from the tray onto Erin's paper mat."
        :after #("spread-mat") :reveal #(#(bowl.id paper))
        :pattern "ask ?thing to set the bowl in the middle")
      (Beat "mat-end" "show-mat" iona.id
        "Iona turns the board a little so Mae can see the points. Erin says, ‘It's a flower mat for Wiggle's bowl. The flat one was my second idea.’ Mae smiles and traces the air above a green point. ‘I like that I can see both ends.’ The bowl stays on the paper, and the paper stays on the low board."
        "Mae saw Erin's paper mat beneath the bowl."
        :after #("weight-mat") :pattern "show the flat surprise with ?thing")
      (Beat "about-wiggle" "ask-wiggle" mae.id
        "Mae says Wiggle is at home. ‘It's a little guinea, and hay goes in that bowl,’ she says. ‘I brought the bowl out; I didn't bring Wiggle for the paper test.’ She smiles at Erin's careful hands. ‘I'll see what you've made when you're ready. I can wait that long, even if I do want to know.’"
        "Mae explained that Wiggle is at home."
        :after #("notice") :pattern "ask ?thing about wiggle")
      (Beat "about-paper" "ask-paper" erin.id
        "Erin says she chose green paper because it goes with the green bowl. ‘I wanted points all the way around, so it would look like a flower from above.’ She makes a small circle with her fingers, then stretches it into an oval. ‘I didn't think about the bowl being longer one way when I made the first fold.’"
        "Erin explained her first paper fold."
        :after #("notice") :pattern "ask ?thing about the green paper")
      (Beat "about-edge" "ask-edge" iona.id
        "Iona points out the round edge of the bowl and its long oval shape. ‘Those are two different things,’ she says. ‘The edge is round to the touch, but the whole opening isn't a circle.’ Erin holds her fingers apart to show the long direction. Iona nods. ‘That is the bit we have to allow for when we fold.’"
        "Iona distinguished the round edge from the oval opening."
        :after #("set-bowl") :pattern "ask ?thing about the edge")
      (Beat "about-secret" "ask-secret" erin.id
        "Erin says she was glad Iona didn't need the whole story before helping. ‘I could tell her the shape and still keep the flower for Mum.’ She lowers her voice on the last word. Iona gives her a little nod but doesn't add anything. Mae is looking the other way, with one hand resting on the edge of the board."
        "Erin explained which part of her plan she kept for Mae."
        :after #("clue") :pattern "ask ?thing about the secret")
      (Beat "about-fall" "ask-fall" iona.id
        "Iona remembers the first test: the paper leaned against the bowl, then slipped off the tray. ‘I saw it catch at the long ends,’ she says. ‘I should have looked at those before saying it might hold.’ Erin grins. ‘I said it would hold too.’ Iona grins back. ‘Then we both got to see what happened.’"
        "Iona described the earlier fall and her mistake."
        :after #("paper-falls") :pattern "ask ?thing about the fall")
      (Beat "about-waiting" "ask-waiting" mae.id
        "Mae keeps her eyes on Lime Fold while she talks. ‘Erin asked me not to look, so I'm giving her time. I know she's using paper and that she wanted the bowl. That's all I need for now.’ She laughs quietly. ‘I can hear the two of you thinking. I didn't know thinking could make quite so much rustling.’"
        "Mae explained what she knew while waiting for Erin."
        :after #("notice") :pattern "ask ?thing about waiting")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {mae.id street.id erin.id street.id iona.id street.id}
    :props {bowl.id mae.id paper erin.id tray street.id board street.id ground street.id}
    :local {
      paper (Entity "feature" "Erin's paper" #("paper" "green paper")
        "A piece of green paper with folds and pointed edges.")
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray with room for the bowl and paper.")
      board (Entity "feature" "the low board" #("board")
        "A low flat board with room for the bowl.")
      ground (Entity "feature" "the clear patch" #("patch")
        "A clear patch beside the paved walk.")}
    :details {
      bowl.id "Wiggle's bowl is green clay, with a round edge and an oval opening."}
    :aliases {mae.id #("mae") erin.id #("erin") iona.id #("iona")
              bowl.id #("hay bowl" "bowl")}
    :fixtures [bowl.id paper tray board ground]
    :open-holders {tray "on" board "on" ground "on" paper "on"}
    :answers {
      "where is wiggles hay bowl" bowl-place
      "where is erins paper" paper-place
      "what did i predict" prediction
      "what does iona know" iona-knowledge
      "what happened to the paper" paper-result
      "what is erins surprise" surprise-state}
    :village v))

(setv common
  #("notice the fold with erin"
    "invite help from iona"
    "offer a shape clue with erin"
    "where is wiggles hay bowl"
    "ask mae to set out the bowl"
    "where is wiggles hay bowl"
    "guess the paper will stand with erin"
    "where is erins paper"
    "try the paper with erin"
    "where is erins paper"
    "watch the fold with iona"
    "where is erins paper"))

(setv collar-route
  #("choose standing points with erin"
    "where is erins paper"
    "lift the fold with erin"
    "where is erins paper"
    "shape the oval with iona"
    "show the standing surprise to mae"))

(setv mat-route
  #("choose flat points with erin"
    "where is erins paper"
    "spread the paper with erin"
    "where is erins paper"
    "where is wiggles hay bowl"
    "ask mae to set the bowl in the middle"
    "where is wiggles hay bowl"
    "show the flat surprise with iona"))

(setv walkthroughs
  {"collar-end" (+ common collar-route)
   "mat-end" (+ common mat-route)})

(setv optional-walkthroughs
  {"collar-end"
    (+ common
      #("ask mae about wiggle"
        "ask erin about the green paper"
        "ask iona about the edge"
        "ask erin about the secret"
        "ask iona about the fall"
        "ask mae about waiting"
        "what did i predict"
        "what does iona know"
        "go to lime fold"
        "go to kite rise")
      collar-route)
   "mat-end"
    (+ common
      #("ask iona about the fall"
        "ask erin about the secret"
        "what happened to the paper"
        "what is erins surprise")
      mat-route)})
