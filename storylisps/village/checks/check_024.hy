"The Chalk Instructions, a game you can teach without explaining the answer."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      period "autumn-afternoon"
      lee (village.fact "lee-bell")
      oona (village.one lee.id "sibling")
      danny (village.fact "danny-bell")
      home (village.one lee.id "home")
      walk (village.one home.id "street")
      william (village.fact "birchfield-william")
      mae (village.one william.id "owner")
      cole (village.one william.id "home")
      rise (village.one cole.id "street")
      pencil (village.fact "danny-bell-pencil")
      boat (village.fact "lee-bell-toy-boat")
      tin (village.fact "lee-bell-pocket-tin")
      book (village.fact "lee-bell-notebook")
      satchel (village.fact "lee-bell-satchel")
      chalk (village.fact "oona-bell-chalk-box")
      hat (village.fact "oona-bell-rain-hat")
      bag (village.fact "oona-bell-cloth-bag")
      bottle (village.fact "oona-bell-water-bottle")
      paving "dry-paving"
      sheet "route-sheet"
      chalk-course "chalk-course"
      table "window-table")

(assert (in danny.id (lee.targets "parent")))
(assert (= (oona.one "home") (danny.one "home") home.id))
(assert (= "cat" (get william.fields "species")))
(assert (= (mae.one "home") cole.id))
(assert (in rise.id (walk.targets "joins")))
(for [[fact owner use]
      [[pencil danny "write"] [boat lee "float"] [tin lee "keep"]
       [book lee "record"] [satchel lee "carry"] [chalk oona "draw"]
       [hat oona "wear"] [bag oona "shop"] [bottle oona "drink"]]]
  (assert (= (fact.one "owner") owner.id))
  (assert (= (get fact.fields "use") use))
  (assert (fact.allowed? "lend" owner.id))
  (setv slot (cond (in use #("write" "record")) "desk"
                   (in use #("float" "keep" "draw" "drink")) "shelf"
                   True "hook"))
  (assert (= (village.initial-placement fact.id) #(home.id slot))))

(defn route-answer [world]
  (cond
    (= (.get world.positions chalk-course) paving)
      (+ "The chalk instructions are on the dry paving at " home.name ".")
    (= (.get world.positions sheet) table)
      (+ "The paper instructions are on the window table at " cole.name ". No chalk was used there.")
    (in "drafted" world.story) "The directions are drafted. There's no course to follow yet."
    True "Oona hasn't settled the directions yet."))

(defn boat-answer [world]
  (cond
    (= (get world.positions boat.id) bottle.id) "The boat is at the green bottle on the dry paving."
    (= (get world.positions boat.id) satchel.id) "The boat is on the folded satchel at Mae's window table."
    True (at-item world boat.id)))

(defn host-answer [world]
  (cond
    (= world.ending "chalk-lesson") "The Bells can show a visitor the chalk course at their front path."
    (= world.ending "quiet-lesson") "Mae is keeping the game by the window so visitors can play it quietly in turns."
    True "Nobody is ready to host the finished game yet."))

(defn pencil-answer [world]
  (cond
    (world.carried? pencil.id) "You're carrying Danny's pencil."
    (and (= (get world.positions pencil.id) danny.id) world.ending)
      (+ danny.name " has his pencil back.")
    True (at-item world pencil.id)))

(setv ChalkInstructions
  (connected-story
    "The Chalk Instructions" home.id
    (+ "You are Lee Bell. At " home.name " the shower has passed, leaving a narrow dry strip below the front step. "
       "Oona has arranged two pebbles and a leaf on the sill. She pushes the leaf between the pebbles and waits. "
       "‘It has to stop before you say home,’ she tells you. Earlier, Dad guessed her game was a race. "
       "She watched him put everything away without asking her how to play. This time she wants him to have a go from her instructions, "
       "without anyone whispering the answers to him.")
    "Help Oona turn her boat game into instructions somebody can follow."
    {"finished-chalk" #("chalk-lesson"
      "Before going in, Danny follows the arrows again with his finger. Oona is already deciding whom she'll ask next. There's just enough space on the dry strip for another pair of shoes.")
     "finished-paper" #("quiet-lesson"
      "Mae slides the directions back beside the tin. William puts its chin on its paws. Oona says she can show Mae the next route tomorrow.")}

    #((Beat "heard-oona" "ask-course" oona.id
        "You ask Oona to start where she wants. ‘One bend, then a harbor,’ she says. ‘They have to stop there. If I tell them where, that's just me playing twice.’ She holds up a pebble, then sets it down again. ‘Can we make the stop easy to see?’"
        "Oona specified a bend and a stop at the harbor before a player calls home."
        :pattern "ask ?thing about the game")
      (Beat "borrowed-pencil" "borrow-pencil" danny.id
        (+ "Danny takes his " (pencil.attribute "hue" period) " pencil down. ‘I can lend you this. What did I miss earlier?’ "
           "Oona thinks for a moment. ‘You went straight from start to home.’ He holds the pencil out by the blunt end. "
           "‘Give me enough marks to find that middle bit on my own, would you?’")
        "Danny lent his pencil and agreed to try the instructions without hints."
        :after #("heard-oona") :reveal #(#(pencil.id "pack")) :pattern "ask ?thing for the pencil")
      (Beat "drafted" "draw-instructions" oona.id
        (+ "You open the " (book.attribute "hue" period) " notebook and make a bend. Oona turns it sideways. "
           "‘Arrow points this way. The harbor should be where the boat stops.’ She puts her finger on the far edge. "
           "You pencil three pictures on a loose sheet from the back. Oona checks that she can point to all three without reading any words.")
        "You and Oona drew three pictures on a sheet, one for each step of the route."
        :after #("borrowed-pencil") :carry #(pencil.id book.id) :reveal #(#(sheet "pack"))
        :pattern "draft the directions with ?thing")
      (Beat "agreed-chalk" "choose-paving" oona.id
        (+ "‘I'd like to see Dad walk it,’ says Oona. She pulls on her " (hat.attribute "hue" period)
           " hat and empties the damp leaves out of her cloth bag. ‘I'll bring my chalk out. The bottle can be the harbor. "
           "We can leave the ground clear by the gate so nobody trips over it.’")
        "You chose a chalk course on the dry paving. Oona put on her rain hat and agreed where to set the harbor."
        :after #("drafted") :group "course-medium"
        :reveal #(#(hat.id oona.id) #(bag.id paving) #(chalk.id "pack") #(bottle.id paving))
        :pattern "ask ?thing to use chalk")
      (Beat "drawn-chalk" "mark-paving" paving
        "Oona checks the picture while you chalk a bend just wide enough to step around without treading on a line. She draws a ring around the water bottle, leaves an opening in the ring, and puts the unused sticks in her cloth bag. ‘There. You have to get into it.’"
        "The chalk course and Oona's bottle now mark the bend and the harbor on the Bell path."
        :after #("agreed-chalk") :carry #(chalk.id sheet)
        :reveal #(#(chalk-course paving) #(chalk.id bag.id))
        :pattern "draw the chalk course on ?thing")
      (Beat "finished-chalk" "run-chalk-test" danny.id
        "You lend Dad your boat. He walks to the bend, crouches to put the boat inside the chalk ring, and looks up. Oona presses her lips together. He waits a moment, then calls ‘Home!’ She grins. ‘That's it. I didn't even have to point.’ You put his pencil back in his hand."
        "Danny followed Oona's chalk route and stopped the toy boat at the bottle. He has his pencil back."
        :after #("drawn-chalk") :carry #(boat.id pencil.id)
        :reveal #(#(boat.id bottle.id) #(pencil.id danny.id))
        :pattern "test the chalk course with ?thing")
      (Beat "agreed-paper" "choose-paper" oona.id
        "You hold a hand out past the eaves. A drop lands on your thumb. ‘The chalk will go gray if it starts again,’ you say. Oona peers at the sheet in your hand again. ‘Mae said we could come over after lunch. William goes after anything that rolls, though. Let's ask where we can play without making it chase the boat.’"
        "You chose to carry the paper game to Mae rather than chalk on the damp side of the path."
        :after #("drafted") :group "course-medium" :pattern "ask ?thing to use paper")
      (Beat "invited-indoors" "request-table" mae.id
        (+ "Mae checks that William is still by the warm corner of the window. ‘You can use the small table,’ she says. "
           "‘That " (william.attribute "back" period) " back will come up fast if you send something clattering down the boards. "
           "Put something soft under the boat and keep any loose bits in one place. Tell Dad to come with Oona when you're ready.’")
        "Mae invited the children and Danny in on the condition that moving pieces would stay quiet and on the table."
        :after #("agreed-paper") :pattern "ask ?thing about the window table")
      (Beat "fetched-family" "invite-danny" danny.id
        "You tell Dad what Mae said. He holds the gate while Oona squeezes through, still showing him the bend with two fingers in the air. ‘We'll go on to Mae's,’ he says. ‘Pack what you need and meet us there. I won't look at the pictures until you've laid them out.’"
        "Danny and Oona went ahead to Mae's, leaving you to carry the supplies."
        :after #("invited-indoors") :reveal #(#(danny.id cole.id) #(oona.id cole.id))
        :pattern "send ?thing to the quiet game")
      (Beat "laid-paper" "lay-quiet-course" table
        (+ "You fold your " (satchel.attribute "hue" period) " satchel flat to make a soft place for the boat. "
           "You set the closed " (tin.attribute "hue" period) " tin at the far corner for the harbor and tuck the loose sheet beneath it. "
           "Oona turns the beginning toward Dad so he can start without leaning across William. With the boat on cloth, even its sharp little bow makes no sound.")
        "The folded satchel and closed pocket tin made a quiet course at Mae's, with the directions weighed down on the table."
        :after #("fetched-family") :carry #(satchel.id tin.id sheet boat.id)
        :reveal #(#(satchel.id table) #(tin.id table) #(sheet table) #(boat.id satchel.id))
        :pattern "lay the paper course on ?thing")
      (Beat "finished-paper" "run-paper-test" danny.id
        "Dad slides the boat around the bend on the cloth. He sees the tin and moves one slow inch at a time until he's beside it. ‘Home,’ he says, at the same volume he would read a bedtime story. William stays stretched out. Oona lets her breath out, then asks if Mae would like to try. You hand Dad back his pencil."
        "Danny followed Oona's paper instructions using a cloth runway and a tin harbor. Mae can teach the next visitor quietly."
        :after #("laid-paper") :carry #(pencil.id) :reveal #(#(pencil.id danny.id))
        :pattern "test the paper course with ?thing"))

    :rooms [home.id walk.id rise.id cole.id]
    :cast {danny.id home.id oona.id home.id mae.id cole.id}
    :props {pencil.id danny.id boat.id None tin.id None book.id None satchel.id None chalk.id oona.id
            hat.id None bag.id None bottle.id None william.id cole.id
            paving home.id sheet None chalk-course None table cole.id}
    :fixtures [hat.id bag.id bottle.id]
    :local {paving (Entity "feature" "the dry paving" #("paving") "The wall keeps a narrow strip dry between the step and the gate.")
            sheet (Entity "item" "the route sheet" #("sheet" "directions") "Three drawings show a start arrow, a bend, and a gap into a ring.")
            chalk-course (Entity "feature" "the chalk instructions" #() "A chalk bend leads to an opening in a chalk ring.")
            table (Entity "feature" "the window table" #("table") "The small table stands inside the threshold, close enough to the window to see William.")}

    :details {home.id (+ "The edge of the wet paving makes a dark line along the step at " home.name ". "
                         "You can hear Oona counting out loud whenever she gets stuck.")
              walk.id "On Birch Walk a wet leaf sticks to the toe of your shoe. The fronts of the houses are still dripping."
              rise.id "Rain runs off the gutter on Kite Rise. You pass a dry spot just wide enough to shake the water from one sleeve."
              cole.id (+ "At " cole.name " there is a warm patch by the window. Mae opens the front door just far enough for you to see William.")
              danny.id "Dad is waiting for Oona to show him where he went wrong."
              oona.id "Oona waits until you stop talking before she starts again. She wants you to hear the whole order this time."
              mae.id "Mae stops halfway through folding a towel so she can hear what you've come to ask."
              pencil.id (+ "Danny writes with this " (pencil.attribute "hue" period) " pencil. The wood shows through just below the point.")
              boat.id (+ "Your small " (boat.attribute "hue" period) " wooden boat has a blunt stern you can push with one finger.")
              tin.id (+ "Your " (tin.attribute "hue" period) " pocket tin clicks shut. For the game it can stay closed.")
              book.id (+ "Your " (book.attribute "hue" period) " notebook has some blank paper left at the back.")
              satchel.id (+ "Your " (satchel.attribute "hue" period) " cloth satchel folds flat when nothing is inside it.")
              chalk.id "Oona keeps short pieces of chalk in the card box. She can pick the thick ones out by touch."
              hat.id (+ "Oona's " (hat.attribute "hue" period) " rain hat has a brim wide enough to keep drops off her eyes.")
              bag.id "Oona brought the cloth bag home from the shops. Now she can use it to bring the chalk in again."
              bottle.id (+ "Oona's " (bottle.attribute "hue" period) " steel bottle has a flat bottom that stands without rocking.")
              william.id (+ "William, Mae's cat, has a " (william.attribute "back" period)
                            " back. Its ears twitch when something scrapes the floor.")}

    :aliases {danny.id #("dad" "danny") oona.id #("oona") mae.id #("mae")
              pencil.id #("pencil") boat.id #("boat" "toy boat") tin.id #("tin" "pocket tin")
              book.id #("book" "notebook") satchel.id #("satchel") chalk.id #("chalk" "chalk box")
              bag.id #("cloth bag") bottle.id #("bottle" "water bottle")}
    :answers {"where are the instructions" route-answer
              "where is the boat" boat-answer
              "who can show the game next" host-answer
              "who has the pencil" pencil-answer}
    :village village))

(defn verify-route [ending]
  (setv session (AdventureSession (instance ChalkInstructions)))
  (defn relay [command expected]
    (setv answer (session.turn command))
    (assert (in expected answer) #(command expected answer))
    (print (+ "> " command "\n" answer "\n")))
  (print (+ "## " (if (= ending "chalk-lesson") "Walk the chalk course" "Keep the table game quiet") "\n\n" (session.look) "\n"))
  (assert (in "belongs where it is" (session.turn (session.world.command "take" bottle.id))))
  (relay "Where are the instructions?" "hasn't settled")
  (relay "Take Danny’s pencil." "out of reach")
  (relay "Ask Oona about the game." "One bend")
  (relay "Take Lee’s notebook." "pick up")
  (relay "Ask Danny for the pencil." "blunt end")
  (relay "Draft the directions with Oona." "three pictures")
  (relay "Where are the instructions?" "directions are drafted")
  (relay "Take the toy boat." "pick up")
  (if (= ending "chalk-lesson")
    (do
      (relay "Test the chalk course with Danny." "something to discover")
      (assert (session.world.carried? boat.id))
      (relay "Ask Oona to use chalk." "bottle can be the harbor")
      (relay "Ask Oona to use paper." "already made your choice")
      (relay "Draw the chalk course on the dry paving." "get into it")
      (relay "Where are the instructions?" "dry paving")
      (relay "Test the chalk course with Danny." "didn't even have to point")
      (relay "Where is the boat?" "at the green bottle")
      (relay "Who can show the game next?" "Bells can show")
      (assert (= (get session.world.positions boat.id) bottle.id))
      (assert (= (get session.world.positions hat.id) oona.id))
      (assert (= (get session.world.positions chalk.id) bag.id))
      (assert (session.world.carried? sheet)))
    (do
      (relay "Ask Oona to use paper." "without making it chase")
      (relay "Take Lee’s satchel." "pick up")
      (relay "Take Lee’s pocket tin." "pick up")
      (relay "Go to Birch Walk." "wet leaf")
      (relay "Go to Kite Rise." "gutter")
      (relay "Go to 23 Kite Rise." "warm patch")
      (relay "Examine William." "Mae's cat")
      (relay "Ask Mae about the window table." "loose bits")
      (relay "Lay the paper course on the window table." "something to discover")
      (assert (session.world.carried? boat.id))
      (relay "Go to Kite Rise." "gutter")
      (relay "Go to Birch Walk." "wet leaf")
      (relay "Go to 21 Birch Walk." "dark line")
      (relay "Send Danny to the quiet game." "meet us there")
      (relay "Go to Birch Walk." "wet leaf")
      (relay "Go to Kite Rise." "gutter")
      (relay "Go to 23 Kite Rise." "warm patch")
      (relay "Lay the paper course on the window table." "no sound")
      (relay "Where are the instructions?" "No chalk was used")
      (relay "Test the paper course with Danny." "bedtime story")
      (relay "Where is the boat?" "folded satchel")
      (relay "Who can show the game next?" "Mae is keeping")
      (assert (= (get session.world.positions boat.id) satchel.id))
      (assert (= (get session.world.positions sheet) table))
      (assert (= (get session.world.positions chalk.id) oona.id))
      (assert (= (get session.world.positions bottle.id) home.id))))
  (relay "Who has the pencil?" "Danny Bell has")
  (relay "What solved the problem?" "Danny followed")
  (assert (= (get session.world.positions pencil.id) danny.id))
  (assert (= session.world.ending ending)))

(defn verify-sampler []
  (setv endings (Counter (gfor seed (range 60)
                  (get (sample-one ChalkInstructions (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"chalk-lesson" "quiet-lesson"}))
  (assert (= (sum (.values endings)) 60))
  (print (dict endings)))

(when (= __name__ "__main__")
  (match (cut sys.argv 1 None)
    ["--play"] (play-connected ChalkInstructions)
    ["--check-sampler"] (verify-sampler)
    _ (do (verify-route "chalk-lesson") (verify-route "quiet-lesson"))))
