"One board serves two promises on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-23-kite-rise")
      press (v.fact "orchard-press")
      street (v.fact "kite-rise"))

(assert (and (= (get mae.fields "pronouns") "she")
             (= (get mae.fields "role") "barber")
             (= (get erin.fields "pronouns") "she")))
(assert (and (in erin.id (mae.targets "child"))
             (= (get home.fields "access") "family")))
(assert (and (in mae.id (iona.targets "neighbor"))
             (= (get iona.fields "pronouns") "she")))
(assert (= (street.attribute "access") "open"))
(assert (press.allowed? "manage" mae.id))

(setv entry-room street.id
      anchor-facts #("mae-cole" "erin-cole" "iona-bell"
                     "birchfield-23-kite-rise" "orchard-press" "kite-rise")
      board "cole-board-board"
      stand "cole-board-stand"
      patch "cole-board-patch"
      crate "cole-board-crate"
      sign "cole-board-sign"
      boat "cole-board-boat"
      sail "cole-board-sail")

(defn board-place [w] (at-item w board))
(defn sign-place [w] (at-item w sign))
(defn boat-place [w] (at-item w boat))

(defn promise-state [w]
  (if (in "promise" w.story)
    "You promised Mae the board for her sign first, and Erin the same board for her boat afterward."
    "You haven't yet promised either of them the board."))

(defn writing-state [w]
  (if (in "write-sign" w.story)
    "You wrote Mae's words on the sign: Haircuts today. Ask Mae."
    "The sign is still blank; Mae has told you no words to write yet."))

(defn choice-state [w]
  (cond
    (in "choose-slope" w.story)
      "Erin chose a slope for her boat. The choice itself didn't move the board."
    (in "choose-sail" w.story)
      "Erin chose a flat board and a paper sail. The choice itself didn't move the board."
    True "Erin hasn't chosen a boat test yet."))

(defn test-state [w]
  (cond
    (in "slope-test" w.story)
      "The boat slid down the slope and came to rest on the patch."
    (in "sail-test" w.story)
      "Your breath moved the sail and Erin caught the boat at the edge."
    True "The boat hasn't had its test yet."))

(setv story-type
  (connected-story
    "Mae's Sign and Erin's Little Boat"
    street.id
    "A blank sheet flies off a board on Kite Rise and lands at Mae's boot. Erin catches a little paper boat against her coat. ‘Not that too!’ she says. Mae wants the board for a haircut sign; Erin wants it for her boat afterward. Iona is near enough to see the sheet fall. The board rests on a small stand beside the path."
    "Keep your promise to Mae and Erin, using the board for Mae's sign first and Erin's boat afterward."
    {"slope-end" #("boat-on-slope" "The board stays tilted against the crate, and the boat rests on the patch.")
     "sail-end" #("boat-with-sail" "The board stays flat on the patch, and Erin holds the boat with its sail.")}
    #(
      (Beat "offer" "offer-help" mae.id
        "Mae stops the loose sheet with her boot, but a corner is already lifting in the breeze. ‘I need that for a sign,’ she says, with a quick, shy smile. Erin presses her paper boat to her coat and watches the board. You offer to help. ‘Thank you,’ Mae says. ‘First let's stop my paper going all the way down the street.’"
        "Mae accepted your offer of help."
        :pattern "offer help to ?thing")

      (Beat "save-sign" "save-sign" mae.id
        "You catch the corner before it slips from under Mae's boot. The paper is smooth and blank, with a little dust along one edge. Mae holds the board steady on its stand while you spread the sheet on top. Erin reaches for the board, then draws her hand back. ‘Can I have it afterward?’ she asks. Mae looks from the sheet to the boat."
        "You moved the blank sign from the patch onto the board."
        :after #("offer") :reveal #(#(sign board))
        :pattern "save the sign with ?thing")

      (Beat "hear-boat" "hear-boat" erin.id
        "Erin opens her hand enough to show you her little paper boat. ‘I made it myself. I want to see it move, but the path is too rough.’ She wants the smooth board after Mae has written her sign. Mae turns toward her. ‘I only need it long enough to write clearly,’ she says. Erin grins. ‘Then it's my sea.’"
        "Erin explained why she wants the board after Mae."
        :after #("save-sign")
        :pattern "hear the boat plan from ?thing")

      (Beat "promise" "promise-board" mae.id
        "You promise Mae the board first for the sign, and promise Erin the very same board afterward for her boat. Mae lets out a breath. ‘I can give you the words, if you'll write them,’ she says. Erin nods, though her fingers keep moving around the boat. Iona smiles at her. ‘Waiting is easier when you know what you're waiting for.’"
        "You promised the board to Mae first and Erin afterward."
        :after #("hear-boat")
        :pattern "promise the board with ?thing")

      (Beat "write-sign" "write-sign" mae.id
        "Mae gives you a pencil and tells you what she wants to say. You write slowly on the sheet: ‘Haircuts today. Ask Mae.’ The board keeps the paper flat under your hand. Mae reads the words, pushes her wire glasses up and laughs. ‘That's much clearer than my writing on my knee.’ Erin bends to see, taking care not to touch the fresh marks."
        "You wrote Mae's haircut sign on the board."
        :after #("promise")
        :pattern "write the sign with ?thing")

      (Beat "lift-sign" "lift-sign" mae.id
        "Mae lifts the finished sign from the board by two corners. ‘I'll keep it with me until I can show it,’ she says. A little pencil dust stays on her thumb. Now the board is clear for Erin. Mae steps back from the stand and gives Erin an inviting nod. ‘Your turn. What would you like this sea to do?’"
        "Mae took the sign, leaving the board clear for Erin."
        :after #("write-sign") :reveal #(#(sign mae.id))
        :pattern "free the board with ?thing")

      (Beat "choose-slope" "choose-slope" erin.id
        "Erin points at the low crate by the stand. ‘Could we make a hill for the boat? I want to see how far it slides without a push.’ Iona suggests resting one end of the board on the crate and the other on the patch. Erin likes that idea. You agree to try the slope; the board is still on the stand."
        "Erin chose a slope; the board has not moved yet."
        :after #("lift-sign") :group "boat-plan"
        :pattern "choose the slope with ?thing")

      (Beat "brace-slope" "brace-slope" erin.id
        "You lift the board from the stand with Erin at the other end. Together you rest one end on the low crate and the other on the patch. Erin looks along the edge, then asks you to shift it a little so it sits straight. You do, and the board stays in place. ‘A hill sea,’ she says, pleased with the sound of it."
        "You and Erin moved the board from the stand to the crate."
        :after #("choose-slope") :reveal #(#(board crate))
        :pattern "brace the slope with ?thing")

      (Beat "set-slope-boat" "set-slope-boat" erin.id
        "Erin puts her little paper boat at the high end of the board and holds it there with one finger. You crouch beside her to see which way its point faces. It is turned toward the edge, so Erin turns it down the length instead. ‘No push,’ she reminds you. Iona watches the low end, ready to see where the boat stops."
        "Erin placed the boat at the top of the board."
        :after #("brace-slope") :reveal #(#(boat board))
        :pattern "set the hill boat with ?thing")

      (Beat "slope-test" "slope-test" iona.id
        "At Iona's quiet ‘Ready,’ Erin lifts her finger. The boat slides, turns a little, and runs off the low end onto the patch. It stops there with its point bent up. Erin had expected it to stay straight. She crouches beside it, then laughs. ‘The hill turned my boat!’ Iona says the turn was worth seeing; Erin agrees and leaves it where it stopped."
        "The boat slid down the board and stopped on the patch."
        :after #("set-slope-boat") :reveal #(#(boat patch))
        :pattern "watch the slope with ?thing")

      (Beat "slope-end" "finish-slope" erin.id
        "Erin studies the bent point without picking the boat up. ‘Next time I might make the front wider,’ she says. Mae holds her sign where she can read it and smiles at the little boat on the patch. The board remains sloping against the crate. Erin has had her turn after Mae, and asks if the hill can stay up a little longer."
        "Erin finished her slope test with the board against the crate."
        :after #("slope-test")
        :pattern "finish the hill test with ?thing")

      (Beat "choose-sail" "choose-sail" erin.id
        "Erin looks at the crate, then shakes her head. ‘I want a flat sea. Could I make a sail and see if my breath moves it?’ Iona offers to watch the far edge while you help Erin fold the paper. Mae likes the sound of a boat moved by wind. You agree to try the sail; the board is still on the stand."
        "Erin chose a flat board and a sail; the board has not moved yet."
        :after #("lift-sign") :group "boat-plan"
        :pattern "choose the sail with ?thing")

      (Beat "lay-flat" "lay-flat" erin.id
        "You and Erin lift the board from the stand and lower it flat onto the patch. One corner rocks on a little stone. Erin thought the patch was clear, but now she can hear the board tap each time she presses it. She finds the stone and moves it aside. You settle the board again. This time the top stays level under her palm."
        "You and Erin moved the board from the stand onto the patch."
        :after #("choose-sail") :reveal #(#(board patch))
        :pattern "level the sea with ?thing")

      (Beat "fold-sail" "fold-sail" erin.id
        "Erin places her boat on the flat board. You fold a small piece of paper into a sail while she holds the boat still. Your first fold is too wide for the little boat; Erin points out that it tips to one side. You make a narrower fold, and she fits it in the boat. It stands up. ‘Now it can catch a breath,’ she says."
        "You folded a sail and Erin fitted it to the boat on the board."
        :after #("lay-flat") :reveal #(#(boat board) #(sail boat))
        :pattern "fold the sail with ?thing")

      (Beat "sail-test" "sail-test" iona.id
        "Iona waits at the far end of the board. You blow gently into the little sail. The boat moves farther than Erin expected, straight toward the edge. ‘Oh!’ She reaches across and catches it before it falls, then holds it up so Iona can see the sail still standing. Iona laughs. ‘That was a good breath.’ Erin wants to try it again later."
        "Your breath moved the boat and Erin caught it."
        :after #("fold-sail") :reveal #(#(boat erin.id))
        :pattern "send the boat toward ?thing")

      (Beat "sail-end" "finish-sail" erin.id
        "Erin holds the boat close and turns it to see the narrow sail from both sides. ‘I'll keep this fold,’ she says. Mae has her sign, and the board is still flat on the patch where Erin used it. Iona offers Erin a finger to steady the sail while she looks. Erin lets her, then carefully takes the boat back in both hands."
        "Erin finished her sail test and holds the boat."
        :after #("sail-test")
        :pattern "finish the sail test with ?thing")

      (Beat "iona-time" "talk-time" iona.id
        "Iona watches Erin's fingers close around the paper boat. ‘A little waiting can feel very long when you're seven,’ she says softly. She tells you she likes knowing what comes before her turn, rather than being told only to wait. Erin hears her and nods. Mae smiles at Iona, her neighbour, and says she likes knowing that too."
        "Iona explained why a clear order can make waiting easier."
        :after #("hear-boat")
        :pattern "talk about waiting with ?thing")

      (Beat "mae-words" "talk-words" mae.id
        "Mae tells you she chose short words for the sign because she wants someone passing to read them at a glance. ‘I can talk about the rest when they ask me,’ she says. As a barber she spends a good deal of time listening as well as cutting. She likes a sign that leaves room for the first hello."
        "Mae explained why she chose a short sign."
        :after #("write-sign")
        :pattern "talk about the words with ?thing")

      (Beat "erin-fold" "talk-fold" erin.id
        "Erin shows you with her hands how she folded the little boat earlier. Her fingers meet to make a point, then spread for the sides. ‘This bit was hard,’ she says, pinching the air at the front. ‘I kept making one side taller.’ She tried the fold again until both sides looked right to her. Mae says she remembers the sound of all that paper."
        "Erin described making her paper boat."
        :after #("hear-boat")
        :pattern "hear the folding story from ?thing")

      (Beat "iona-breeze" "talk-breeze" iona.id
        "Iona holds out a hand and feels the air on her palm. ‘There's a little breeze, though it comes and goes,’ she says. Erin asks whether a paper boat could notice it. ‘Perhaps. A sail would give the air more to catch.’ Erin makes a sail shape with her fingers and then a long slope. ‘Or it could come down a hill.’"
        "Iona and Erin considered wind and a slope."
        :after #("hear-boat")
        :pattern "feel the breeze with ?thing")

      (Beat "mae-press" "talk-press" mae.id
        "Mae says she visits Orchard Press and helps manage the place. ‘Today I'm thinking about hair, not apples,’ she says, touching the end of her hair. She likes the smell of the press, but she also likes meeting people as a barber. Iona asks if the sign will bring anyone along. Mae gives her a quick smile. ‘I hope it will make asking easier.’"
        "Mae spoke about the press and her work as a barber."
        :after #("offer")
        :pattern "talk about apples with ?thing")

      (Beat "erin-promise" "talk-promise" erin.id
        "Erin says she heard you promise the board to her after Mae. ‘I nearly asked for it before the writing,’ she admits. ‘Then the letters might have gone all wonky.’ Mae makes a very wonky shape in the air, and Erin laughs. She says she likes knowing that her turn is part of the plan, not something everyone has to remember afterward."
        "Erin explained what the promise meant to her."
        :after #("promise")
        :pattern "talk about the promise with ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mae.id street.id erin.id street.id iona.id street.id}
    :props {board stand stand street.id patch street.id crate street.id
            sign patch boat erin.id sail None}
    :local {
      board (Entity "feature" "the smooth board" #("board")
        "A smooth wooden board, wide enough for a sheet of paper or a little boat.")
      stand (Entity "feature" "the small stand" #("stand")
        "A small stand beside the path.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A patch beside the path, with room for the board.")
      crate (Entity "feature" "the low crate" #("crate")
        "A low wooden crate beside the stand.")
      sign (Entity "feature" "Mae's sign" #("sign" "sheet")
        "A sheet of paper for Mae's haircut sign.")
      boat (Entity "feature" "Erin's paper boat" #("boat" "paper boat")
        "A little boat folded from paper.")
      sail (Entity "feature" "the paper sail" #("sail")
        "A narrow folded paper sail.")
    }
    :fixtures [board stand patch crate sign boat sail]
    :open-holders {stand "on" patch "on" crate "on" board "on" boat "on"}
    :aliases {mae.id #("mae") erin.id #("erin") iona.id #("iona")}
    :answers {
      "where is the board" board-place
      "where is the sign" sign-place
      "where is the boat" boat-place
      "what did i promise" promise-state
      "what is written on the sign" writing-state
      "what did erin choose" choice-state
      "what happened to the boat" test-state
    }
    :village v))

(setv common
  #("offer help to mae"
    "where is the sign"
    "where is the board"
    "save the sign with mae"
    "where is the sign"
    "where is the board"
    "hear the boat plan from erin"
    "what did i promise"
    "promise the board with mae"
    "what did i promise"
    "what is written on the sign"
    "write the sign with mae"
    "what is written on the sign"
    "where is the sign"
    "free the board with mae"
    "where is the sign"))

(setv slope-route
  #("where is the board"
    "choose the slope with erin"
    "what did erin choose"
    "where is the board"
    "brace the slope with erin"
    "where is the board"
    "where is the boat"
    "set the hill boat with erin"
    "where is the boat"
    "what happened to the boat"
    "watch the slope with iona"
    "where is the boat"
    "what happened to the boat"
    "finish the hill test with erin"))

(setv sail-route
  #("where is the board"
    "choose the sail with erin"
    "what did erin choose"
    "where is the board"
    "level the sea with erin"
    "where is the board"
    "where is the boat"
    "fold the sail with erin"
    "where is the boat"
    "what happened to the boat"
    "send the boat toward iona"
    "where is the boat"
    "what happened to the boat"
    "finish the sail test with erin"))

(setv walkthroughs {
  "slope-end" (+ common slope-route)
  "sail-end" (+ common sail-route)
})

(setv optional-walkthroughs {
  "slope-end" (+ common
    #("talk about waiting with iona"
      "talk about the words with mae"
      "hear the folding story from erin"
      "feel the breeze with iona"
      "talk about apples with mae"
      "talk about the promise with erin")
    slope-route)
  "sail-end" (+ common
    #("hear the folding story from erin"
      "feel the breeze with iona"
      "talk about the promise with erin"
      "talk about apples with mae"
      "talk about waiting with iona"
      "talk about the words with mae")
    sail-route)
})
