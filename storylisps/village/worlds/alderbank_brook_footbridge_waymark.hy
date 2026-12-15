"Jules Penn and the folded middle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      waymark (v.fact "brook-footbridge-waymark")
      street (v.fact "brook-turn")
      bridge (v.fact "brook-footbridge")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      ada (v.fact "ada-firth"))

(assert (and (= (waymark.one "owner") street.id)
             (= (waymark.one "kept-at") bridge.id)
             (not (waymark.allowed? "shift" jules.id))))
(assert (and (= (waymark.attribute "base") "wood")
             (= (waymark.attribute "mark") "none")
             (= (waymark.attribute "move") "no")))
(assert (and (= (street.attribute "access") "open")
             (= (get bridge.fields "access") "public")
             (= (bridge.one "street") street.id)))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")))
(assert (and (in ada.id (jules.targets "neighbor"))
             (in rafi.id (jules.targets "child"))
             (> (get jules.fields "age") (get ada.fields "age"))))

(setv entry-room street.id
      anchor-facts #("brook-footbridge-waymark" "brook-turn" "brook-footbridge"
                     "jules-penn" "rafi-penn" "ada-firth")
      sheet "folded-middle-sheet"
      street-patch "folded-middle-street-patch"
      rail "folded-middle-rail"
      board "folded-middle-board"
      stone-patch "folded-middle-stone-patch"
      stone "folded-middle-stone")

(defn sheet-place [w]
  (at-item w sheet))

(defn stone-place [w]
  (at-item w stone))

(defn game-choice [w]
  (cond
    (in "new-choice" w.story)
      "Rafi chose a new game of watching and moving the stone."
    (in "old-choice" w.story)
      "Jules chose to recover the old game from the folded sheet."
    True
      "The old game and a new game are both still possible."))

(defn missing-middle [w]
  (cond
    (in "spread-sheet" w.story)
      "The writing under the fold says clap: the old line is tap, clap, clap, tap."
    (in "wrong-middle" w.story)
      "Jules tried a tap in the middle, but the sheet has not shown whether that was right."
    True
      "Jules has not found the missing middle."))

(defn wrong-sound [w]
  (if (in "wrong-middle" w.story)
    "Jules tried a tap where he was unsure. Rafi repeated it, and the two taps at the end made Jules doubt his memory."
    "Jules has not yet tried his guess about the middle."))

(defn game-progress [w]
  (cond
    (in "new-play" w.story)
      "Rafi played his new watching game, and the stone went from the board to the rail."
    (in "new-stone" w.story)
      "The stone is on the board for Rafi's new game."
    (in "old-play" w.story)
      "Jules and Rafi played the recovered sound line."
    (in "spread-sheet" w.story)
      "The old sound line is open on the board."
    (in "head-bridge" w.story)
      "The sheet is at the bridge. Nobody has opened its middle yet."
    True
      "The sheet has not reached the bridge."))

(setv story-type
  (connected-story
    "Jules Penn and the Folded Middle"
    street.id
    "A sheet of paper slides across the paving of Brook Turn. Rafi makes a grab and misses. ‘That's the middle!’ he cries, as Jules reaches after it. Ada catches the corner of her coat and laughs. ‘Your older neighbor has lost a game, not just a sheet,’ she says. Jules looks at the paper with a small, worried smile. ‘I know how it starts. I thought I knew the rest.’"
    "Keep the sheet from blowing away, then help the neighbors recover the old game or make a new one."
    {"old-end" #("old-game" "The old sound line stays open on the board.")
     "new-end" #("new-game" "The stone rests on the rail beside the folded sheet.")}
    #(
      (Beat "catch-sheet" "catch-sheet" rafi.id
        "You catch the sheet before it reaches the curb and set it on a clear patch of paving. Rafi crouches beside it, holding one corner with a finger. ‘It was in my hand a moment ago,’ he says. Jules lets out a breath. The sheet has a fold across its middle, and some writing shows at either end."
        "The visitor caught the sheet and set it on the patch."
        :reveal #(#(sheet street-patch))
        :pattern "catch the sheet with ?thing")

      (Beat "hear-start" "hear-start" jules.id
        "Jules taps his boot, claps once, and holds up his hand. ‘There was something here. Then one last tap.’ He tries to carry on, but his hand hangs in the air. ‘I used to know it without thinking.’ Rafi watches his hand instead of his face. Ada says, ‘Give him a moment. He isn't a clock.’"
        "Jules remembered the beginning and end, but not the middle."
        :after #("catch-sheet")
        :pattern "hear the old game from ?thing")

      (Beat "wrong-middle" "wrong-middle" rafi.id
        "‘A tap, I think,’ Jules says, and gives his boot two taps at the end. Rafi copies him: tap, clap, tap, tap. He laughs at the last two sounds, close together. Jules tries them again and frowns. ‘That doesn't feel like the game I remember. I was too quick to say I knew.’ Ada doesn't tell him he is wrong; she cannot be sure."
        "Jules guessed a tap and then was unsure of it."
        :after #("hear-start")
        :pattern "try the missing beat with ?thing")

      (Beat "consider-fold" "consider-fold" ada.id
        "Ada points at the crease without opening it. ‘There are words on both sides of that fold. The middle might be tucked inside.’ She remembers hearing Jules play before, but not well enough to settle the question. Rafi wants to make a game with his own hands instead. ‘Can we do that if the paper doesn't tell us?’ he asks."
        "Ada noticed writing at the fold; Rafi proposed another game."
        :after #("wrong-middle")
        :pattern "consider the fold with ?thing")

      (Beat "head-bridge" "head-bridge" jules.id
        "Jules lifts the sheet from the patch and carries it toward the footbridge with Ada and Rafi. He lays it on the wooden rail, away from the path, with the fold still closed. ‘Come along,’ he says. ‘There's room to stand there.’ Rafi has noticed a small stone on a clear patch by the bridge and keeps his eye on it."
        "Jules took the sheet to the bridge rail."
        :after #("consider-fold")
        :reveal #(#(sheet rail) #(jules.id bridge.id) #(rafi.id bridge.id) #(ada.id bridge.id))
        :pattern "walk toward the bridge with ?thing")

      (Beat "read-waymark" "read-waymark" waymark.id
        "At the bridge, the green wooden waymark stands with its plain oval face in the soft light. There is no mark on it to give Jules his answer. ‘It's here to guide people,’ Ada says. Rafi looks from the post to the sheet on the rail. ‘We can use the paper instead,’ he says. Jules nods and leaves the post where it stands."
        "The waymark is a plain guide, not an answer to the game."
        :after #("head-bridge")
        :pattern "read ?thing before playing")

      (Beat "old-choice" "old-choice" jules.id
        "‘Let's see what the paper says,’ you suggest. Jules smiles at Rafi. ‘I'd like to hear that old line again, if it's there.’ Rafi agrees to help him read, though he still gives the stone a look. The sheet stays on the rail, folded across its middle. Choosing to read it has not opened it or moved it."
        "Jules chose to recover the old game; the sheet remains folded."
        :after #("read-waymark")
        :group "game-choice"
        :pattern "choose the old sounds with ?thing")

      (Beat "spread-sheet" "spread-sheet" sheet
        "You lift the sheet from the rail, open the fold, and spread it on the flat board beside the bridge. Under the crease is the word ‘clap’. The whole line reads: tap, clap, clap, tap. Jules leans close. ‘Two claps! I put the extra tap in the wrong place.’ Rafi points at the little space between the claps."
        "The visitor opened the sheet on the board and exposed the missing clap."
        :after #("old-choice")
        :reveal #(#(sheet board))
        :pattern "spread ?thing flat")

      (Beat "read-line" "read-line" rafi.id
        "Rafi follows the words with his finger, stopping at each one while Jules reads aloud. ‘Tap, clap, clap, tap.’ Rafi repeats the line without making the sounds yet. He reaches the end and goes back to the two claps. ‘They sit together,’ he says. Jules grins. ‘That's what I couldn't get hold of.’"
        "Rafi followed the recovered line of words."
        :after #("spread-sheet")
        :pattern "trace the sound words with ?thing")

      (Beat "old-play" "old-play" jules.id
        "You give the first tap. Jules answers with two claps, and Rafi taps his boot for the end. They try once more, this time letting Rafi begin. His second clap comes a little late, but Jules waits for it instead of filling the space. Ada hears the four sounds and moves from side to side on her feet. ‘There it is,’ Jules says softly."
        "The three played the recovered sound line."
        :after #("read-line")
        :pattern "sound the old line with ?thing")

      (Beat "old-end" "old-end" rafi.id
        "Rafi rests his finger beside the two written claps. ‘Now I can show you if you forget again,’ he tells Jules. Jules laughs. ‘And I can wait while you find your place.’ The open sheet stays on the board, its crease crossing the middle word. The stone Rafi noticed is still on its patch by the bridge."
        "The open sheet remains on the board after the old game."
        :after #("old-play")
        :pattern "leave the old line open with ?thing")

      (Beat "new-choice" "new-choice" rafi.id
        "‘Let's make your game,’ you tell Rafi. He looks at the stone and then at Jules. ‘You have to watch, not listen,’ he says. Jules agrees, pleased to have something he doesn't have to remember. The stone is still on its patch, and the sheet is still folded on the rail. Rafi points to the board as a place to begin."
        "Rafi chose a new watching game; neither object has moved."
        :after #("read-waymark")
        :group "game-choice"
        :pattern "choose a new game with ?thing")

      (Beat "new-stone" "new-stone" stone
        "You pick up the small stone from the clear patch and set it in the middle of the board. Rafi puts a hand on either side, leaving it where you placed it. ‘You watch which hand I lift,’ he says. Jules bends to see. The folded sheet remains on the rail, and there is room for everyone to stand back from the board."
        "The visitor moved the stone from the patch to the board."
        :after #("new-choice")
        :reveal #(#(stone board))
        :pattern "set ?thing on the board")

      (Beat "new-sign" "new-sign" rafi.id
        "Rafi lifts his left hand and then his right. ‘One hand means leave it. Two hands means move it to the rail.’ He tries both signs slowly while Jules watches. Ada lifts one hand too soon and reaches for the stone. Rafi shakes his head with a smile. She pulls her hand back; the stone has not moved."
        "Rafi made two signs for leaving or moving the stone."
        :after #("new-stone")
        :pattern "learn the hand signs from ?thing")

      (Beat "new-play" "new-play" ada.id
        "Rafi lifts one hand. You leave the stone alone. Then he lifts both, and you move it from the board to the rail beside the folded sheet. Ada watches his hands instead of reaching ahead this time. Jules takes the next turn at giving signs, lifting his hands so slowly that Rafi can hardly hold back a laugh."
        "The visitor watched Rafi's signs and moved the stone to the rail."
        :after #("new-sign")
        :reveal #(#(stone rail))
        :pattern "follow the hand signs with ?thing")

      (Beat "new-end" "new-end" rafi.id
        "Rafi holds both hands up again, but nobody moves. ‘That was just a stretch,’ he says, and gives Jules a smile. Jules asks for another turn at making signs. The little stone stays on the rail beside the folded sheet; the board is clear. Ada says she wants to watch his hands closely this time."
        "The stone remains on the rail after the new game."
        :after #("new-play")
        :pattern "rest after the new game with ?thing")

      (Beat "jules-start-detail" "jules-start-detail" jules.id
        "Jules taps his boot once, quietly. ‘That was the part I could hear in my head. Then came a clap, and a tap at the end. I wanted to fill the space between them so badly that I guessed.’ He rubs his hands together. ‘Rafi's face when I made those last two taps was worth seeing.’"
        "Jules described the sounds he remembered and his guess."
        :after #("read-waymark")
        :pattern "ask ?thing about the first sound")

      (Beat "rafi-stone-detail" "rafi-stone-detail" rafi.id
        "Rafi says the stone is small enough to move with one finger. He shows you the finger, then curls it back into his hand. ‘I saw it when we came over. It looked like it wanted a turn in a game.’ Ada says stones don't usually ask. ‘This one did,’ Rafi answers, very low."
        "Rafi explained why he noticed the stone."
        :after #("read-waymark")
        :pattern "ask ?thing about his stone")

      (Beat "ada-hearing-detail" "ada-hearing-detail" ada.id
        "Ada remembers hearing Jules play the sound game before, but she cannot put every sound in order. ‘I thought there were two claps somewhere. I wouldn't want to say where just because I like being right.’ Jules gives her a quick smile. ‘I tried that already,’ he says. Rafi makes one very small clap."
        "Ada remembered two claps but not their places."
        :after #("read-waymark")
        :pattern "ask ?thing what she heard")

      (Beat "jules-post-detail" "jules-post-detail" jules.id
        "Jules looks at the waymark's plain face. ‘I sometimes notice the green post before I notice the bridge,’ he says. ‘It tells me where I am, even when I'm thinking about something else.’ Rafi walks around it and finds the back plain too. He returns to the others without adding anything to the post."
        "Jules described using the plain post as a guide."
        :after #("read-waymark")
        :pattern "ask ?thing about the green post")

      (Beat "ada-fold-detail" "ada-fold-detail" ada.id
        "‘The crease was across the middle when the sheet fell,’ Ada says. ‘I could see writing on either side, but I couldn't see what was inside the fold.’ She holds her hands a little way apart to show the space. ‘That was why I wanted to open it, not because I already knew what it said.’"
        "Ada distinguished what she saw earlier from the hidden writing."
        :after #("read-waymark")
        :pattern "ask ?thing about the crease")
    )
    :rooms [street.id bridge.id]
    :cast {jules.id street.id rafi.id street.id ada.id street.id}
    :props {waymark.id bridge.id
            sheet street.id street-patch street.id
            rail bridge.id board bridge.id
            stone-patch bridge.id stone stone-patch}
    :local {
      sheet (Entity "feature" "the folded sheet" #("sheet" "paper")
        "A sheet of paper with writing and a crease across its middle.")
      street-patch (Entity "feature" "the paving patch" #("paving patch")
        "A clear patch of paving beside the path.")
      rail (Entity "feature" "the wooden rail" #("rail")
        "A wooden rail beside the footbridge, with a flat top.")
      board (Entity "feature" "the flat board" #("board")
        "A flat wooden board beside the bridge, with room for a sheet or a stone.")
      stone-patch (Entity "feature" "the bridge patch" #("bridge patch")
        "A clear patch beside the footbridge.")
      stone (Entity "feature" "the small stone" #("stone")
        "A small, smooth stone.")
    }
    :details {
      street.id "Brook Turn bends between its paved edges. The footbridge is nearby."
      bridge.id "The wooden footbridge has a wide path and a wooden rail. The still air smells of grass."
      waymark.id "A green wooden post with a plain oval face and a plain back. It stands at the footbridge as a guide."
    }
    :aliases {jules.id #("jules") rafi.id #("rafi") ada.id #("ada")
              waymark.id #("waymark" "post")}
    :fixtures [waymark.id sheet street-patch rail board stone-patch stone]
    :open-holders {street-patch "on" rail "on" board "on" stone-patch "on"}
    :answers {
      "where is the sheet" sheet-place
      "where is the stone" stone-place
      "which game did they choose" game-choice
      "what is the missing middle" missing-middle
      "what did jules guess" wrong-sound
      "how is the game going" game-progress
    }
    :village v))

(setv common
  #("catch the sheet with rafi"
    "hear the old game from jules"
    "try the missing beat with rafi"
    "consider the fold with ada"
    "walk toward the bridge with jules"
    "go to brook footbridge"
    "read waymark before playing"))

(setv old-route
  #("choose the old sounds with jules"
    "spread sheet flat"
    "trace the sound words with rafi"
    "sound the old line with jules"
    "leave the old line open with rafi"))

(setv new-route
  #("choose a new game with rafi"
    "set stone on the board"
    "learn the hand signs from rafi"
    "follow the hand signs with ada"
    "rest after the new game with rafi"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-prefix
  (+ common
    #("ask jules about the first sound"
      "ask rafi about his stone"
      "ask ada what she heard"
      "ask jules about the green post"
      "ask ada about the crease")))

(setv optional-walkthroughs
  {"old-end" (+ optional-prefix old-route)
   "new-end" (+ optional-prefix new-route)})
