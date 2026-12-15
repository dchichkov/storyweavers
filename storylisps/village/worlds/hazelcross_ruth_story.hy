"Ruth chooses how two chalk pictures tell a story."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) ruth (v.fact "ruth-lang") huw (v.fact "huw-lang") aki (v.fact "aki-kish") home (v.fact "hazelcross-23-clock-lane") road (v.one home.id "street") chalk (v.fact "ruth-lang-chalk-box")
 board "ruth-story-board" left "ruth-story-left" right "ruth-story-right" tree "ruth-story-tree" bird "ruth-story-bird" arrow "ruth-story-arrow" frame "ruth-story-frame" sequence-note "ruth-story-sequence-note" together-note "ruth-story-together-note" test-card "ruth-story-test-card")
(assert (= huw.id (ruth.one "parent")))
(assert (= home.id (ruth.one "home")))
(assert (= "family" (get home.fields "access")))
(assert (= ruth.id (chalk.one "owner")))
(assert (= home.id (chalk.one "kept-at")))
(assert (chalk.allowed? "take" ruth.id))
(assert (not (chalk.allowed? "take" aki.id)))
(defn picture-answer [w] (cond (in "choose-sequence" w.story) "Ruth's board shows the tree first and the bird arriving second, linked by a chalk arrow." (in "choose-together" w.story) "Ruth's board shows the tree and bird together inside one chalk frame." (in "draw-bird" w.story) "Ruth drew a tree and a bird in separate spaces; she has not yet chosen how to connect them." (in "draw-tree" w.story) "Ruth drew the tree; the bird has not yet been drawn." True "Ruth has not yet drawn the two story pictures."))
(defn choice-answer [w] (cond (in "choose-sequence" w.story) "Ruth chose to tell a before-and-after story with an arrow." (in "choose-together" w.story) "Ruth chose to show the tree and bird together in one frame." True "Ruth has not yet chosen how the pictures fit together."))
(defn chalk-answer [w] (cond (= (.get w.positions chalk.id) ruth.id) "Ruth has her chalk box outside the family home." (= (.get w.positions chalk.id) board) "Ruth placed her chalk box on the story board." True "Ruth's chalk box is kept at the family home."))
(setv story-type (connected-story "Ruth's Two Pictures" road.id
 "Outside her Clock Lane home, Ruth wants to tell Aki a small chalk story about a tree and a bird. Aki asks whether the bird arrives later or is already in the tree. Ruth has not decided. Huw helps her make space for two pictures while keeping the family home private and the walking route clear."
 "Help Ruth draw the tree and bird, compare two ways to connect them, and let her tell Aki the chosen story."
 {"finish-sequence" #("finish-sequence" "Ruth uses an arrow to tell a before-and-after story.") "finish-together" #("finish-together" "Ruth uses one frame to show the tree and bird together.")}
 #(
 (Beat "ask-ruth" "ask-ruth" ruth.id
 "Ruth says she wants to draw a tree and a bird for Aki. ‘I know what both look like, but I have not decided if the bird comes later or is already there,’ she says. Aki asks if they can hear the story before guessing. Ruth agrees to draw the two things first, then choose how they belong together. Huw says the choice is Ruth's because it is her story."
 "Ruth has two picture ideas and has not yet chosen how they fit together." :pattern "ask ?thing about the story")
 (Beat "ask-aki" "ask-aki" aki.id
 "Aki says they would like to know whether to read the pictures in order or look at them as one scene. They offer to describe what they see without adding a missing action. Ruth likes that idea. ‘If I decide the bird arrives, I can show that,’ she says. ‘If they are together, I can show that too.’ Aki agrees not to choose the story for her."
 "Aki will describe the pictures and let Ruth decide their meaning." :after #("ask-ruth") :pattern "ask ?thing about the pictures")
 (Beat "ask-huw" "ask-huw" huw.id
 (+ "Huw and Ruth live at " (get home.fields "address") ", which remains a family home. Ruth owns her chalk box and may bring it outside; Aki may not take it. Huw offers a separate drawing board beside the path so the visitor need not enter the house. Ruth agrees to handle her chalk herself and asks Huw to check that neighbors can still pass.")
 "Ruth will use her own chalk outside while Huw keeps the family home closed." :after #("ask-aki") :pattern "ask ?thing about the chalk")
 (Beat "prepare-board" "prepare-board" huw.id
 "Huw places a small board at the side of the path and walks past it toward the family door. The route remains clear. He marks a left space and a right space on the board without drawing Ruth's story for her. Ruth brings her own chalk box from its home shelf and sets it beside the board. Aki can stand where both spaces are visible without entering the family home."
 "The drawing board has two visible spaces and leaves the route clear." :after #("ask-huw") :pattern "prepare the board with ?thing" :reveal #(#(board road.id) #(left board) #(right board) #(chalk.id ruth.id)))
 (Beat "plan-tree" "plan-tree" ruth.id
 "Ruth points to the left space and says she wants a tree there. Huw asks whether he should draw it for her. ‘No, please hold the board still,’ Ruth says. He agrees. Aki watches from the clear side of the path. Ruth opens her own chalk box and chooses a piece, keeping the box in her care. Nothing has been drawn yet."
 "Ruth plans a tree on the left and asks Huw to steady the board." :after #("prepare-board") :pattern "plan the tree with ?thing")
 (Beat "draw-tree" "draw-tree" ruth.id
 "Ruth draws a tree in the left space while Huw steadies the board. Aki describes the tree and the branches they can see. Ruth says that is her tree, and sets her chalk box on the board where she can reach it. The right space is still blank. Huw asks whether the bird is already in the tree; Ruth says she wants to draw it before deciding."
 "Ruth drew the tree in the left space; the right space is still blank." :after #("plan-tree") :pattern "draw the tree with ?thing" :reveal #(#(tree left) #(chalk.id board)))
 (Beat "plan-bird" "plan-bird" ruth.id
 "Ruth points to the right space for the bird. Aki asks whether that means it is far away from the tree. ‘It means I have room to draw it,’ Ruth says. ‘I can decide what the two spaces mean afterward.’ Huw agrees not to add an arrow or frame before she chooses. The tree remains in the left space while Ruth prepares the second drawing."
 "Ruth reserves the right space for the bird without yet assigning it a time or distance." :after #("draw-tree") :pattern "plan the bird with ?thing")
 (Beat "draw-bird" "draw-bird" ruth.id
 "Ruth draws a bird in the right space. Aki says they can see a bird and a tree but cannot tell whether the bird is arriving or already part of the same scene. Ruth says that is exactly the choice she wants to make. Huw leaves both drawings as they are. The chalk box remains on the board and the family path stays clear."
 "Ruth drew the bird in the right space; how they fit together is still undecided." :after #("plan-bird") :pattern "draw the bird with ?thing" :reveal #(#(bird right)))
 (Beat "try-order" "try-order" aki.id
 "Aki points to the tree, then the bird, and asks whether Ruth might want to tell a before-and-after story. Ruth says she could draw a small arrow from the tree space to the bird space and explain that the bird arrives later. They trace the direction in the air only; nothing is added to the board yet. Huw says the two pictures would stay in their separate places."
 "An arrow could show a before-and-after order, but none has been drawn yet." :after #("draw-bird") :pattern "try an order with ?thing")
 (Beat "try-together" "try-together" huw.id
 "Huw points around both spaces without touching the chalk and asks whether one frame could show a single scene. Ruth says she could draw a line around the tree and the bird and tell Aki that both are there together. Aki repeats the idea without inventing a later arrival. They trace the frame in the air only; the board remains unchanged until Ruth chooses."
 "One frame could show a shared scene, but none has been drawn yet." :after #("try-order") :pattern "try one frame with ?thing")
 (Beat "discuss-story" "discuss-story" ruth.id
 "Ruth compares the two ideas. An arrow would give Aki a direction to follow and a before-and-after story. One frame would gather the two drawings into a single scene with no arrival time supplied. Aki says either can be clear if Ruth tells them what she chose. Huw offers to steady the board again and leaves the chalk decision to Ruth."
 "Ruth can choose an ordered story or a single shared scene." :after #("try-together") :pattern "discuss the story with ?thing")
 (Beat "choose-sequence" "choose-sequence" ruth.id
 "Ruth chooses the before-and-after story. She uses her chalk to draw a small arrow from the tree space toward the bird space. ‘First the tree is here; then the bird comes,’ she tells Aki. Huw writes FIRST TREE, THEN BIRD on a separate note at the board. The two drawings remain in their places, with the arrow connecting their order."
 "Ruth drew an arrow and chose a tree-then-bird story." :after #("discuss-story") :group "choice" :pattern "choose the ordered story with ?thing" :reveal #(#(arrow board) #(sequence-note board)))
 (Beat "finish-sequence" "finish-sequence" aki.id
 "Aki follows Ruth's arrow from the tree to the bird and tells her the order back: the tree first, then the bird arrives. Ruth says that matches the story she wanted. Huw checks that the drawing board still leaves the family path clear. Ruth keeps her chalk box on the board, and the arrow and note remain visible for the next reader."
 "Aki followed Ruth's arrow and read the chosen before-and-after story." :after #("choose-sequence") :group "ending" :pattern "finish the ordered story with ?thing")
 (Beat "choose-together" "choose-together" ruth.id
 "Ruth chooses the single scene. She uses her chalk to draw one frame around both the tree space and the bird space. ‘They are here together,’ she tells Aki. Huw writes TREE AND BIRD TOGETHER on a separate note at the board. The two drawings remain in their places, with the frame gathering them into one scene and no arrow between them."
 "Ruth drew one frame and chose a shared tree-and-bird scene." :after #("discuss-story") :group "choice" :pattern "choose the shared scene with ?thing" :reveal #(#(frame board) #(together-note board)))
 (Beat "finish-together" "finish-together" aki.id
 "Aki looks inside Ruth's frame and describes the tree and bird together. They do not add that the bird arrived later. Ruth says that matches the scene she wanted. Huw checks that the drawing board still leaves the family path clear. Ruth keeps her chalk box on the board, and the frame and note remain visible for the next reader."
 "Aki read Ruth's tree-and-bird scene inside the frame without adding an arrival." :after #("choose-together") :group "ending" :pattern "finish the shared scene with ?thing")
 (Beat "ask-house" "ask-house" huw.id
 "Huw explains that their Clock Lane house is for the family. Ruth has brought her own chalk outside, and the board stands beside the path where Aki and the visitor can see it. They do not need to enter the house or move the family doorway to tell this story. Huw checks the clear route whenever they change the board's position."
 "The drawing is outside the closed family home and the path remains clear." :after #("ask-huw") :pattern "ask ?thing about the house")
 (Beat "ask-box" "ask-box" ruth.id
 "Ruth shows Aki her chalk box. It belongs to her and is kept at the family home when she is not using it. She may take or lend it; Aki cannot take it without her agreement. Today Ruth chooses the chalk herself and offers Aki the role of reader. Aki says that is enough, and Huw does not move the box away from Ruth."
 "Ruth owns and handles her chalk box while Aki reads the pictures." :after #("prepare-board") :pattern "ask ?thing about the box")
 (Beat "ask-tree" "ask-tree" aki.id
 "Aki points out the tree and its branches in the left space. The tree alone gives no time for a bird's arrival. Huw says the tree can stay in that space in either story. Ruth says it's the mark between or around the pictures that tells Aki how to read them together."
 "The left picture is Ruth's tree; it does not by itself set the bird's time." :after #("draw-tree") :pattern "ask ?thing about the tree")
 (Beat "ask-bird" "ask-bird" ruth.id
 "Ruth points to her bird in the right space. The separate space gives her room to draw. Aki says the bird's place alone does not tell them how far away it is or when it arrives. For that they look at Ruth's connecting mark or listen to her account."
 "The bird's separate drawing space does not by itself decide the story." :after #("draw-bird") :pattern "ask ?thing about the bird")
 (Beat "ask-arrow" "ask-arrow" ruth.id
 "Ruth traces an arrow in the air from the tree space toward the bird space. ‘If you follow that line you get the tree first, then the bird,’ she tells Aki. Aki repeats the order and points out that this is one way to read the two pictures."
 "The arrow is an option for showing order; Ruth makes the choice." :after #("try-order") :pattern "ask ?thing about the arrow")
 (Beat "ask-frame" "ask-frame" aki.id
 "Aki traces a wide frame in the air around both drawing spaces. Ruth says a frame can gather the pictures into one scene without saying which came first. Aki repeats that they would describe both together rather than invent a later arrival. Huw says the frame and arrow are different marks; Ruth can use the one that fits the story she wants."
 "The frame is an option for showing a single scene." :after #("try-together") :pattern "ask ?thing about the frame")
 (Beat "ask-reader" "ask-reader" huw.id
 "Huw asks what Aki looks for when they read a picture story. ‘I follow the mark Ruth draws, then tell her what I see,’ Aki says. Ruth can say whether they understood it the way she meant it. Huw keeps the path clear and steadies the board so Ruth can tell it her way."
 "Aki will read Ruth's chosen mark and Ruth can confirm the meaning." :after #("discuss-story") :pattern "ask ?thing about the reader")
 ) :rooms [road.id home.id] :closed [home.id] :cast {ruth.id road.id huw.id road.id aki.id road.id} :props {chalk.id home.id board None left None right None tree None bird None arrow None frame None sequence-note None together-note None test-card None}
 :local {board (Entity "feature" "Ruth's story board" #("board") "A small board with two spaces for Ruth's chalk story.") left (Entity "feature" "left picture space" #("left space") "The left space where Ruth draws her tree.") right (Entity "feature" "right picture space" #("right space") "The right space where Ruth draws her bird.") tree (Entity "item" "chalk tree" #("tree") "Ruth's chalk tree in the left picture space.") bird (Entity "item" "chalk bird" #("bird") "Ruth's chalk bird in the right picture space.") arrow (Entity "item" "chalk story arrow" #("arrow") "An arrow from the tree space toward the bird space.") frame (Entity "item" "chalk story frame" #("frame") "One chalk frame around both picture spaces.") sequence-note (Entity "item" "ordered story note" #("order note") "FIRST TREE, THEN BIRD.") together-note (Entity "item" "shared scene note" #("scene note") "TREE AND BIRD TOGETHER.") test-card (Entity "item" "story test card" #("test card") "A spare card for trying a story idea.")}
 :fixtures [chalk.id board left right tree bird arrow frame sequence-note together-note test-card] :open-holders {board "on" left "on" right "on"} :aliases {ruth.id #("ruth") huw.id #("huw") aki.id #("aki") chalk.id #("chalk box")} :answers {"pictures" picture-answer "story choice" choice-answer "chalk box" chalk-answer "where is the tree" (fn [w] (at-item w tree)) "where is the bird" (fn [w] (at-item w bird))} :village v))
(setv entry-room road.id anchor-facts #("ruth-lang" "ruth-lang-chalk-box" "huw-lang" "aki-kish" "hazelcross-23-clock-lane" "clock-lane"))
(setv walkthroughs {"finish-sequence" #("ask ruth about the story" "ask aki about the pictures" "ask huw about the chalk" "prepare the board with huw" "plan the tree with ruth" "draw the tree with ruth" "plan the bird with ruth" "draw the bird with ruth" "try an order with aki" "try one frame with huw" "discuss the story with ruth" "choose the ordered story with ruth" "finish the ordered story with aki") "finish-together" #("ask ruth about the story" "ask aki about the pictures" "ask huw about the chalk" "prepare the board with huw" "plan the tree with ruth" "draw the tree with ruth" "plan the bird with ruth" "draw the bird with ruth" "try an order with aki" "try one frame with huw" "discuss the story with ruth" "choose the shared scene with ruth" "finish the shared scene with aki")})
(setv optional-walkthroughs {"finish-sequence" #("ask ruth about the story" "ask aki about the pictures" "ask huw about the chalk" "ask huw about the house" "prepare the board with huw" "ask ruth about the box" "plan the tree with ruth" "draw the tree with ruth" "ask aki about the tree" "plan the bird with ruth" "draw the bird with ruth" "ask ruth about the bird" "try an order with aki" "ask ruth about the arrow" "try one frame with huw" "ask aki about the frame" "discuss the story with ruth" "ask huw about the reader" "choose the ordered story with ruth" "finish the ordered story with aki")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
