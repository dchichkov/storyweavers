"Jules and the Tin That Wouldn't Wait"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "jules-penn-pocket-tin")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      ada (v.fact "ada-firth")
      home (v.fact "alderbank-23-brook-turn")
      road (v.fact "brook-turn")
      lane (v.fact "wren-lane"))

(assert (and (= (tin.one "owner") jules.id)
             (tin.allowed? "shift" jules.id)))
(assert (= (tin.attribute "base") "tin"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (in ada.id (jules.targets "neighbor"))
             (in lane.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("jules-penn-pocket-tin" "jules-penn" "rafi-penn"
                     "ada-firth" "alderbank-23-brook-turn" "brook-turn"
                     "wren-lane")
      slope "tin-game-sloping-board"
      patch "tin-game-clear-patch"
      cloth "tin-game-folded-cloth"
      tray "tin-game-flat-tray"
      card "tin-game-blue-card")

(defn tin-place [w]
  (at-item w tin.id))

(defn jules-wish [w]
  (cond
    (in "choose-new" w.story)
      "Jules agreed to try Rafi's new game. Rafi can choose when to answer."
    (in "choose-old" w.story)
      "Jules agreed to try the remembered game, with a wait in the middle."
    (in "compare" w.story)
      "Jules wanted only the old game, but hearing Rafi ask for time changed his mind. He'll try a new game too."
    True
      "Jules wants to remember the old game before changing it."))

(defn middle-state [w]
  (cond
    (in "remember" w.story)
      "Ada remembers one tap, a wait for the other player to say now, and a second tap."
    (in "hear-ada" w.story)
      "Ada remembers a wait and the sound of cloth, but hasn't yet put the middle into words."
    (in "try-taps" w.story)
      "Rafi guessed two quick taps. The tin slid, and the others still don't know the middle."
    True
      "Jules has forgotten the middle. Rafi has a guess, but hasn't tried it yet."))

(defn rafi-attempt [w]
  (cond
    (in "stop-slide" w.story)
      "Rafi tried two quick taps on the sloping board. The tin slid; you stopped it and set it on the clear patch."
    (in "try-taps" w.story)
      "Rafi tried two quick taps on the sloping board. The tin slid and is still on the board."
    True
      "Rafi hasn't tried his two quick taps yet."))

(defn game-state [w]
  (cond
    (in "new-end" w.story)
      "The new game ended with the tin on the blue card."
    (in "old-end" w.story)
      "The remembered game ended with the tin on the flat tray."
    (in "play-new" w.story)
      "Rafi and Jules have played the new game; the tin is on the blue card."
    (in "play-old" w.story)
      "Rafi and Jules have played the remembered middle; the tin is on the flat tray."
    (in "move-new" w.story)
      "The tin is on the blue card, ready for the new game."
    (in "move-old" w.story)
      "The tin is on the flat tray, ready for the remembered game."
    (in "choose-new" w.story)
      "The new game has been chosen, but the choice didn't move the tin."
    (in "choose-old" w.story)
      "The remembered game has been chosen, but the choice didn't move the tin."
    True
      "No game has been chosen yet."))

(defn cloth-state [w]
  (cond
    (in "compare" w.story)
      "Rafi pressed the cloth and asked for time to answer. Jules heard him and became willing to try a new game."
    (in "feel-cloth" w.story)
      "You felt the fold in the cloth. It can soften a tap, but you haven't compared the sounds yet."
    True
      "The folded cloth is beside the playing places. Nobody has tried it in this game yet."))

(setv story-type
  (connected-story
    "Jules and the Tin That Wouldn't Wait"
    road.id
    "A small brown tin slides down a board on Brook Turn. Jules reaches for it, but Rafi's hand is in the way. ‘It's going to get away!’ Rafi calls. Ada is close enough to help, and the paving is clear. Jules brought the tin from his shelf for a game he used to play with his neighbor. He remembers the first tap and the last, but not what came between."
    "Stop the tin, discover what the players need, and help them play a remembered or a new game."
    {"old-end" #("remembered-game" "The tin rests on the flat tray after the remembered game.")
     "new-end" #("new-game" "The tin rests on the blue card after the new game.")}
    #(
      (Beat "catch" "steady-tin" jules.id
        "You put a hand across the board just below the sliding tin. Jules lifts Rafi's hand clear, and together you stop the tin at your fingers. At Jules's nod, you set it on a clear patch of paving. Its round edge gives a little click. ‘That was faster than I meant,’ Jules says softly. Rafi watches the tin rather than the board."
        "You stopped the tin and set it on the clear patch."
        :reveal #(#(tin.id patch))
        :pattern "steady the tin with ?thing")

      (Beat "ask-rafi" "hear-guess" rafi.id
        "Rafi holds up two fingers. ‘I think it's tap tap, and then it's your turn.’ He makes the sounds with his mouth, very fast. Jules smiles, but shakes his head. ‘There was something between the taps. I want to get it right.’ Rafi looks at the board. ‘Can I try what I think? Then we'll hear it.’"
        "Rafi offered a guess at the missing middle."
        :after #("catch") :pattern "hear the guess from ?thing")

      (Beat "try-taps" "try-guess" rafi.id
        "You agree to Rafi's try. Jules puts his tin back on the sloping board, and Rafi taps twice in a hurry. Tap, tap: the tin slides toward the lower edge again. ‘Oh!’ Rafi pulls his hand back. The quick sounds give nobody time to answer, and the tin is still moving slowly down the board. Jules reaches toward it."
        "Rafi's quick taps sent the tin sliding and left no time for an answer."
        :after #("ask-rafi") :reveal #(#(tin.id slope))
        :pattern "try two taps with ?thing")

      (Beat "stop-slide" "stop-slide" jules.id
        "You stop the tin with your palm before it reaches the edge. This time Jules asks you to set it on the clear patch again. Rafi lets out a breath. ‘I thought two taps would help us remember,’ he says. ‘I didn't mean to send it away.’ Jules looks at the sloping board, then at the cloth beside it."
        "You stopped the second slide and returned the tin to the patch."
        :after #("try-taps") :reveal #(#(tin.id patch))
        :pattern "stop the slide with ?thing")

      (Beat "hear-ada" "hear-memory" ada.id
        "Ada crouches beside the patch. ‘I remember a wait,’ she says. ‘Not a long one. And I remember the soft sound when the tin was on cloth.’ She taps her knee once, then waits, looking at Jules. He starts to answer and stops. ‘I can almost hear it,’ he says. Ada smiles. ‘Almost is a good place to start.’"
        "Ada remembered a wait and the soft sound of cloth."
        :after #("stop-slide") :pattern "listen to the memory from ?thing")

      (Beat "feel-cloth" "feel-fold" cloth
        "You press the folded cloth with a fingertip. The top layer gives under your hand, and the paving feels hard beneath it. Rafi presses beside you. ‘It doesn't go click when I do that.’ Ada says the fold might make the tin sound different from the board. Jules watches your hands. The tin remains on the clear patch."
        "You and Rafi felt the cloth and noticed its soft fold."
        :after #("hear-ada") :pattern "feel the fold in ?thing")

      (Beat "compare" "compare-sounds" jules.id
        "At Jules's nod, you lift his tin onto the folded cloth. Rafi taps it once: the sound is softer. He waits, then says, ‘I like having time to choose when I answer.’ Jules looks surprised. ‘I was so busy getting the old game right that I didn't hear that.’ He smiles at Rafi. ‘We could make a new one too.’"
        "Hearing Rafi ask for time made Jules willing to try a new game."
        :after #("feel-cloth") :reveal #(#(tin.id cloth))
        :pattern "compare the sounds with ?thing")

      (Beat "remember" "recover-middle" ada.id
        "Ada taps her knee again. ‘Now I have it! One tap, then you wait until the other person says now. Then one more tap.’ Jules tries the words under his breath and nods. ‘That's the middle I forgot.’ Rafi says his own guess was too fast for an answer. The tin stays on the folded cloth while they consider what to play."
        "Ada recovered the wait and the word that ended it."
        :after #("compare") :pattern "recover the middle with ?thing")

      (Beat "choose-old" "choose-remembered" jules.id
        "You suggest trying Ada's remembered middle. Jules gives Rafi a quick look. ‘One tap, wait for now, then the second tap. Would you like that?’ Rafi nods. Ada points to the flat tray as a place to play. Jules agrees, but nobody moves the tin yet. It remains on the folded cloth until you are ready to help."
        "The players chose the remembered game without moving the tin."
        :after #("remember") :group "game-choice"
        :pattern "choose the remembered game with ?thing")

      (Beat "move-old" "set-tray" jules.id
        "Jules asks you to move his tin, and you lift it from the cloth onto the flat tray. It settles with a clear little click and stays where you set it. Rafi puts a finger near the rim without touching it. Ada holds her hands ready for her turn. ‘That's a better place for the sound,’ Jules says."
        "You moved Jules's tin from the cloth to the flat tray."
        :after #("choose-old") :reveal #(#(tin.id tray))
        :pattern "set the tin on the tray with ?thing")

      (Beat "play-old" "play-remembered" rafi.id
        "Rafi taps the tin once. Jules opens his mouth, then waits, giving Ada the turn she asked for. She takes her time and says, ‘Now.’ Rafi taps again. The second click is bright against the quiet street. ‘That's it,’ Jules says and smiles at Ada. Rafi asks to say now on the next turn, and Ada gives him the word."
        "Rafi played the recovered middle on the tray."
        :after #("move-old") :pattern "play the remembered middle with ?thing")

      (Beat "old-end" "finish-remembered" ada.id
        "Ada taps once, and Rafi waits with his lips pressed together. At last he calls, ‘Now!’ Her second tap comes so quickly that he laughs. Jules leaves his tin on the flat tray while they ask for another turn. ‘I thought I'd lost that bit,’ he tells Ada. She answers, ‘You had two other people to help you find it.’"
        "The remembered game continues with the tin on the tray."
        :after #("play-old") :pattern "finish the tray game with ?thing")

      (Beat "choose-new" "choose-new-game" rafi.id
        "You suggest making a game of Rafi's own. ‘The answer can be a sound instead of a word,’ he says. Jules likes that, and Ada points out the blue card: Rafi can tap it while the tin makes the other sound. They agree to try it. The tin is still on the folded cloth; the choice itself has not moved it."
        "The players chose Rafi's new game without moving the tin."
        :after #("remember") :group "game-choice"
        :pattern "choose the new game with ?thing")

      (Beat "move-new" "set-card" jules.id
        "Jules asks you to lift his tin onto the blue card, leaving room beside it for Rafi's hand. You do, and the card gives a dry little sound against the paving. Rafi presses one corner flat with a finger. ‘My sound can be here,’ he says. Jules turns the tin slightly so its round edge is clear of that corner."
        "You moved Jules's tin from the cloth to the blue card."
        :after #("choose-new") :reveal #(#(tin.id card))
        :pattern "set the tin on the card with ?thing")

      (Beat "play-new" "play-new-game" rafi.id
        "Jules taps the tin once. Rafi waits, watching him, then pats the card beside it. The card makes a dry sound, quite different from the tin. Jules answers with another tap. Rafi grins. ‘Now you have to wait for me again.’ Ada leans close to hear the two sounds, and Rafi makes her wait too."
        "Rafi played his new answer sound on the card."
        :after #("move-new") :pattern "play the new answer with ?thing")

      (Beat "new-end" "finish-new-game" jules.id
        "Ada taps the tin, and Rafi holds his hand above the card. Jules waits without giving him a word. At last Rafi pats the card and Ada answers on the tin. ‘Again,’ Rafi says, before the sound has quite gone. Jules leaves the tin on the card and offers Rafi the first tap this time."
        "The new game continues with the tin on the card."
        :after #("play-new") :pattern "finish the card game with ?thing")

      (Beat "tin-story" "hear-tin-story" jules.id
        "Jules turns his palm up, showing about how much room the small tin takes. ‘I keep it on my shelf at home,’ he says. ‘I brought it out because Ada and I used to play with it, and Rafi wanted to hear the game.’ His voice drops on the last words. Rafi leans in anyway, close enough to hear."
        "Jules explained why he brought his own tin outside."
        :after #("catch") :pattern "hear the tin story from ?thing")

      (Beat "rafi-sound" "hear-sound-wish" rafi.id
        "‘I like the click,’ Rafi says. He makes it with his tongue, then makes a much softer sound. ‘And I like it when someone waits for me to answer.’ He holds out one hand, palm up, as though the answer might land there. Jules listens. Ada tries both sounds herself and makes Rafi laugh at the second one."
        "Rafi explained that he likes both sounds and time to answer."
        :after #("ask-rafi") :pattern "hear the sound wish from ?thing")

      (Beat "board-story" "hear-board-story" jules.id
        "Jules points along the board from its high end to its low end. ‘I work with wheels, and I should have noticed that slope,’ he says. He gives it a light touch, then takes his hand away. ‘A round edge can travel farther than you expect.’ Rafi follows the line with his eyes. The board doesn't move."
        "Jules noticed the slope after the tin slid."
        :after #("stop-slide") :pattern "hear about the slope from ?thing")

      (Beat "ada-sound" "hear-old-sound" ada.id
        "Ada rubs a fold of the cloth between finger and thumb. ‘The sound I remembered was small,’ she says. ‘I had to be near Jules to hear it when we played before.’ She smiles at him. ‘You used to hold your breath while you waited.’ Jules says he hadn't known she could hear that as well."
        "Ada described a sound she remembered from an earlier game."
        :after #("hear-ada") :pattern "hear the old sound from ?thing")

      (Beat "ada-wait" "hear-wait-story" ada.id
        "Ada holds up one finger, then waits until Rafi looks at her. ‘The wait was my favorite part,’ she says. ‘You could make it short, or make someone wonder when the answer would come.’ Rafi tries holding his own finger up without a laugh. Jules counts silently on his fingers, then lets his hands fall."
        "Ada explained what she liked about waiting."
        :after #("remember") :pattern "hear about waiting from ?thing")
    )
    :rooms [road.id lane.id home.id]
    :closed [home.id]
    :cast {jules.id road.id rafi.id road.id ada.id road.id}
    :props {tin.id slope slope road.id patch road.id cloth road.id
            tray road.id card road.id}
    :local {
      slope (Entity "feature" "the sloping board" #("board")
              "A small board with one end higher than the other.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of paving beside the board.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
              "A soft cloth folded on the paving.")
      tray (Entity "feature" "the flat tray" #("tray")
              "A flat tray with room for the small tin.")
      card (Entity "feature" "the blue card" #("card")
              "A blue card with room for a tin and a hand.")
    }
    :details {tin.id "Jules's small oval tin is brown and dull, with a plain face and a round edge."}
    :aliases {jules.id #("jules") rafi.id #("rafi") ada.id #("ada")
              tin.id #("tin")}
    :fixtures [tin.id slope patch cloth tray card]
    :open-holders {slope "on" patch "on" cloth "on" tray "on" card "on"}
    :answers {"where is jules tin" tin-place
              "what does jules want" jules-wish
              "what is the middle" middle-state
              "what did rafi try" rafi-attempt
              "what game are they playing" game-state
              "what happened with the cloth" cloth-state}
    :village v))

(setv common
  #("steady the tin with jules"
    "where is jules tin"
    "hear the guess from rafi"
    "what did rafi try"
    "try two taps with rafi"
    "where is jules tin"
    "what did rafi try"
    "stop the slide with jules"
    "where is jules tin"
    "listen to the memory from ada"
    "what is the middle"
    "feel the fold in cloth"
    "what does jules want"
    "compare the sounds with jules"
    "where is jules tin"
    "what does jules want"
    "recover the middle with ada"
    "what is the middle"))

(setv old-route
  #("choose the remembered game with jules"
    "where is jules tin"
    "set the tin on the tray with jules"
    "where is jules tin"
    "play the remembered middle with rafi"
    "finish the tray game with ada"))

(setv new-route
  #("choose the new game with rafi"
    "where is jules tin"
    "set the tin on the card with jules"
    "where is jules tin"
    "play the new answer with rafi"
    "finish the card game with jules"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-walkthroughs
  {"old-end" (+ common
                #("hear the tin story from jules"
                  "hear the sound wish from rafi"
                  "hear about the slope from jules"
                  "hear the old sound from ada"
                  "hear about waiting from ada")
                old-route)
   "new-end" (+ common
                #("hear the tin story from jules"
                  "hear the sound wish from rafi"
                  "hear about the slope from jules"
                  "hear the old sound from ada"
                  "hear about waiting from ada")
                new-route)})
