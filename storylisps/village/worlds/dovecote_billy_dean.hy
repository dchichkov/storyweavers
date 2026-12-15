"A round of wood and brass on Stone Arch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      anna (v.fact "anna-yu")
      street (v.fact "stone-arch")
      dove (v.fact "dove-street")
      home (v.fact "dovecote-27-stone-arch")
      shop (v.fact "pear-row-frame-shop")
      tray "dean-round-tray"
      board "dean-round-board"
      groove "dean-round-groove"
      wood "dean-round-wood"
      bell "dean-round-bell")

(assert (and (= (get billy.fields "role") "builder")
             (= (get billy.fields "pronouns") "he")))
(assert (and (= (get tim.fields "pronouns") "he")
             (in billy.id (tim.targets "parent"))))
(assert (and (= (get anna.fields "role") "weaver")
             (= (get anna.fields "pronouns") "she")
             (in billy.id (anna.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (in dove.id (street.targets "joins"))))
(assert (and (= (get shop.fields "access") "staff")
             (shop.allowed? "manage" billy.id)
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("billy-dean" "tim-dean" "anna-yu" "stone-arch"
                     "dove-street" "dovecote-27-stone-arch" "pear-row-frame-shop"))

(defn pieces-place [w]
  (+ (at-item w wood) " " (at-item w bell)))

(defn round-roles [w]
  (cond
    (or (in "sound-end" w.story) (in "touch-end" w.story))
      "The round is over. Tim has shown you the pieces again."
    (in "switch-roles" w.story)
      "Tim is making the second half. You have turned away and can hear him; he can answer your questions."
    (in "turn-tim" w.story)
      "Tim has turned away. He can hear the first half, while Billy and you work with the pieces."
    True "Tim has not turned away yet. Billy wants him to have a turn making the sounds too."))

(defn first-sounds [w]
  (cond
    (in "guess-first" w.story)
      "Tim heard two wooden knocks and then a bell. He named the wood and the bell."
    (in "ring-bell" w.story)
      "Tim heard two wooden knocks and then a bell. He has not named both pieces yet."
    (in "hear-knocks" w.story)
      "Tim heard two wooden knocks. Billy had meant the second sound to be the bell."
    (in "wrong-taps" w.story)
      "Billy made two wooden knocks. Tim has not yet told you what he heard."
    True "The round has not had its first two knocks yet."))

(defn chosen-plan [w]
  (cond
    (in "sound-end" w.story)
      "Tim finished a sound pattern with both pieces on the tray."
    (in "touch-end" w.story)
      "Tim finished a touch pattern with the bell on the tray and the wood in the groove."
    (in "choose-sound" w.story)
      "You chose a sound pattern. Tim will make a short beat for you to hear."
    (in "choose-touch" w.story)
      "You chose a touch pattern. Tim will use the shapes and the groove, and tell you what his hands find."
    (in "offer-plans" w.story)
      "Anna has offered a sound pattern or a touch pattern. You have not chosen either."
    True "There is no choice of second-half pattern yet."))

(defn mistake-state [w]
  (cond
    (in "ring-bell" w.story)
      "Billy's second knock was wood, not brass. You have since moved and rung the bell."
    (in "wrong-taps" w.story)
      "Billy knocked twice with the wood, though he meant to use the bell for the second sound."
    True "Billy has not yet made the two planned sounds."))

(defn turn-state [w]
  (cond
    (in "sound-end" w.story)
      "Tim made the beat, and you listened. He has now shown you the pieces."
    (in "touch-end" w.story)
      "Tim made the touch pattern, and you listened to his account. He has now shown you the pieces."
    (in "switch-roles" w.story)
      "Tim is the maker now. You are the listener, turned away from the pieces."
    (in "turn-tim" w.story)
      "Tim is listening with his back to the pieces. The change of roles has not happened yet."
    True "Everyone can see the pieces; the listening turn has not begun."))

(setv story-type
 (connected-story
  "Billy Dean and the Twice Knocked Wood"
  street.id
  "A hollow knock comes from a tray on Stone Arch. Billy Dean lifts a small block of wood and gives Tim a quick smile. ‘That was meant to sound like a bell.’ Anna Yu laughs, then covers her mouth. Tim wants to play a round in which one person turns away and can only hear what the others do. He wants a turn making the sounds as well."
  "Help Tim hear the first half of the round, then change places and guide the second half."
  {"sound-end" #("sound-pattern" "The wood and the bell rest together on the tray.")
   "touch-end" #("touch-pattern" "The bell rests on the tray and the wood sits in the groove.")}
  #(
    (Beat "call-billy" "call-billy" billy.id
      "Billy sets the block beside the little brass bell on a shallow tray. ‘I'm good at putting things together,’ he says, ‘but I nearly started without saying who was listening.’ Tim points at you and then at himself. ‘Both of us, but not at once.’ Anna draws a board closer with her foot. Its long groove catches a line of soft light."
      "Billy and Tim started a round with two listening turns."
      :pattern "call ?thing into the round")

    (Beat "turn-tim" "turn-tim" tim.id
      "Tim turns his back to the tray and holds his hands behind him. ‘I can hear you, but I can't see the pieces like this. Don't tell me which one until I've had a guess.’ Billy lifts the wood a little, ready to make a sound. Anna stands beside the board, watching his hands rather than giving Tim a sign."
      "Tim turned away to listen to the first half."
      :after #("call-billy") :pattern "invite ?thing to listen")

    (Beat "wrong-taps" "wrong-taps" billy.id
      "Billy moves the wooden block from the tray onto the board. Knock, knock. He stops with his hand above it. ‘I meant to knock once and ring once,’ he says quietly to you and Anna. He was looking at Tim and picked up the wood again without checking. Tim stays turned away, waiting for what he thinks may be the whole pattern."
      "Billy moved the wood and made two knocks by mistake."
      :after #("turn-tim") :reveal #(#(wood board))
      :pattern "start the pattern with ?thing")

    (Beat "hear-knocks" "hear-knocks" tim.id
      "‘Two knocks,’ Tim says. ‘Both low. Was the second one meant to be different?’ Billy's quick smile disappears. Anna taps her own palm, once and once again. ‘He heard what you did, not what you meant.’ Tim doesn't turn around. He asks for the other sound before he names the pieces, and Billy leaves room beside the board for you."
      "Tim noticed that the two sounds were alike."
      :after #("wrong-taps") :pattern "hear the first guess from ?thing")

    (Beat "ring-bell" "ring-bell" anna.id
      "At Anna's nod, you lift the little bell from the tray and set it on the board beside the wood. You ring it once. Its clear note hangs in the air after your hand is still. ‘Oh,’ says Tim, ‘that one is quite different.’ Billy looks at the wood and laughs at himself. ‘I was so sure I'd changed hands.’"
      "You moved the bell onto the board and rang it."
      :after #("hear-knocks") :reveal #(#(bell board))
      :pattern "ring the other sound with ?thing")

    (Beat "guess-first" "guess-first" tim.id
      "Tim says, ‘Wood for the two low knocks, then a bell.’ He turns his head only after Billy tells him the guess is right. Anna asks which part helped most. ‘The end of the bell kept going,’ Tim says. He grins at Billy. ‘You can make the same mistake twice if you want, but I may hear it twice too.’"
      "Tim named the wood and the bell by their sounds."
      :after #("ring-bell") :pattern "ask ?thing to name the sounds")

    (Beat "switch-roles" "switch-roles" billy.id
      "Billy offers Tim the place for the maker by the board. Tim steps up at once. You turn away from the pieces, as Tim did, and listen while he takes charge. ‘You can ask me to say what I'm doing,’ Tim tells you. Billy stays near enough to hear but lets his son decide how to use the pieces in this half."
      "Tim became the maker and you became the listener."
      :after #("guess-first") :pattern "change the turn with ?thing")

    (Beat "offer-plans" "offer-plans" anna.id
      "Anna suggests two ways to finish the round. Tim could make a beat for you to hear and place both pieces on the tray. Or he could make a pattern by touch, finding the groove with his fingers and leaving the pieces apart. ‘Ask for the one you want,’ she says. Tim waits with both pieces still on the board."
      "Anna offered a sound pattern or a touch pattern."
      :after #("switch-roles") :pattern "consider the patterns with ?thing")

    (Beat "choose-sound" "choose-sound" tim.id
      "You ask for the sound pattern. ‘A beat, then,’ Tim says. He tests a quiet knock with one finger, without moving either piece. ‘I'll give you two sounds to follow, and I'll say when each piece has a place.’ Billy keeps his own hands still. Anna asks you to listen for the space between the sounds as well as the sounds themselves."
      "You chose the sound pattern; neither piece moved."
      :after #("offer-plans") :group "round-pattern"
      :pattern "choose a sound pattern with ?thing")

    (Beat "sound-wood" "sound-wood" tim.id
      "‘Wood first,’ you say. Tim knocks twice, leaving a little space between the knocks, then lifts the block from the board to the tray. The tray gives a softer sound than the board did. ‘That's the same wood on a different place,’ he says. You hear the change and ask him to leave it there for the rest of the beat."
      "Tim moved the wood from the board to the tray."
      :after #("choose-sound") :reveal #(#(wood tray))
      :pattern "set the wooden beat with ?thing")

    (Beat "sound-bell" "sound-bell" tim.id
      "You ask Tim for the bright sound after the two knocks. He rings the bell once, waits, then carries it from the board to the tray beside the wood. The brass gives a small clink as it settles. ‘Knock, knock, ring,’ he says, keeping the spaces even. Billy tries the words under his breath, then stops to let you listen."
      "Tim rang the bell and moved it onto the tray."
      :after #("sound-wood") :reveal #(#(bell tray))
      :pattern "add the bell beat with ?thing")

    (Beat "sound-end" "sound-end" tim.id
      "Tim makes the beat once more: two soft knocks on the tray and one clear ring. You name the sounds in order before turning back. The wood and bell sit side by side on the tray. ‘I like the little wait before the ring,’ Tim says. Billy tries it, waits too long, and Tim gives him a good deal of time to hear the difference."
      "Tim finished the sound pattern and showed you the tray."
      :after #("sound-bell") :pattern "finish the beat with ?thing")

    (Beat "choose-touch" "choose-touch" tim.id
      "You ask for the touch pattern. Tim runs a finger along the edge of the board without moving the pieces. ‘The groove has an end I can feel,’ he says. ‘The bell is round, and the wood has corners.’ You ask him to tell you what his hands find, since you are still turned away. Anna lets him take his time."
      "You chose the touch pattern; neither piece moved."
      :after #("offer-plans") :group "round-pattern"
      :pattern "choose a touch pattern with ?thing")

    (Beat "touch-bell" "touch-bell" tim.id
      "You ask Tim to find the round piece first. ‘The bell has a smooth rim,’ he says, turning it between his fingers. He moves it from the board onto the tray, where it gives one small clink. ‘Now the board has room for the other piece.’ You cannot see his hands, but his words and the sound tell you where the bell went."
      "Tim identified the bell by touch and moved it to the tray."
      :after #("choose-touch") :reveal #(#(bell tray))
      :pattern "find the round piece with ?thing")

    (Beat "touch-wood" "touch-wood" tim.id
      "‘Follow the groove to its end,’ you tell Tim, ‘then fit the wood there.’ His finger makes a faint scrape. He turns the block until its long side rests in the groove. ‘I can feel both ends,’ he says. The wood stays there when he lifts his hand. Anna asks him which way it runs, and he tells her along the board."
      "Tim fitted the wooden block into the groove."
      :after #("touch-bell") :reveal #(#(wood groove))
      :pattern "fit the wooden piece with ?thing")

    (Beat "touch-end" "touch-end" tim.id
      "Tim asks you to turn back. The bell sits on the tray, and the wooden block lies lengthwise in the groove. He puts one finger at each end of the block. ‘I found those without looking at them,’ he says. Billy tries the groove with his own finger and smiles. Anna asks Tim to leave the pattern there so she can feel it too."
      "Tim finished the touch pattern and showed you the pieces."
      :after #("touch-wood") :pattern "finish the fitting with ?thing")

    (Beat "billy-work" "billy-work" billy.id
      "Billy says he builds things and helps manage the frame shop on Dove Street. He likes a piece of wood that tells his hand which way it wants to lie. ‘That doesn't mean I always pick up the right piece,’ he adds, with a glance at the board. Tim asks if a builder can be surprised by a block. ‘This one can,’ Billy says."
      "Billy spoke about building and his frame shop."
      :pattern "ask ?thing about building")

    (Beat "billy-mistake" "billy-mistake" billy.id
      "Billy holds up two fingers. ‘I meant one knock and one ring. What I made was two knocks.’ He says he was watching Tim and did not check the piece in his hand. ‘Tim caught it before I did.’ He doesn't ask for the first sounds to be forgotten. Instead, he wants them kept in the round as part of what Tim heard."
      "Billy described the difference between his plan and his knocks."
      :after #("hear-knocks") :pattern "ask ?thing about the mistake")

    (Beat "tim-listening" "tim-listening" tim.id
      "Tim says the first two knocks were short and low, while the bell kept ringing after it was struck. ‘I couldn't see Billy's hands, so I waited for the end of each sound.’ He remembers wondering whether the two knocks were meant to be alike. He is pleased that asking made room for another sound, rather than ending his turn at once."
      "Tim described what he heard in the first half."
      :after #("guess-first") :pattern "ask ?thing about listening")

    (Beat "anna-pieces" "anna-pieces" anna.id
      "Anna says the bell has a round rim and the wooden block has corners. She puts her fingers against her own palm to show the difference, then stops herself from pointing toward the pieces. ‘You don't need my hands to decide,’ she says. As a weaver, she likes finding an edge by touch; today she wants to hear what Tim makes of the shapes."
      "Anna described the shapes without moving either piece."
      :after #("offer-plans") :pattern "ask ?thing about the shapes")

    (Beat "anna-turn" "anna-turn" anna.id
      "Anna says she liked the moment Tim asked whether the second knock was meant to be different. ‘He wasn't simply waiting for us to tell him he was right.’ Now it is his turn as maker and he can answer your questions. She asks Billy to keep his guesses quiet for a little while. He presses his lips together, then gives Tim a quick nod."
      "Anna recalled Tim's question and welcomed his turn as maker."
      :after #("switch-roles") :pattern "ask ?thing about the change")
   )
  :rooms [street.id dove.id home.id shop.id]
  :closed [home.id shop.id]
  :cast {billy.id street.id tim.id street.id anna.id street.id}
  :props {tray street.id board street.id groove board wood tray bell tray}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray with room for two small pieces.")
          board (Entity "feature" "the grooved board" #("board")
                  "A wooden board with a long groove.")
          groove (Entity "feature" "the long groove" #("groove")
                   "A groove running along the board.")
          wood (Entity "feature" "the wooden block" #("wood" "block")
                 "A small wooden block with straight sides and corners.")
          bell (Entity "feature" "the brass bell" #("bell")
                 "A little brass bell with a smooth round rim.")}
  :fixtures [tray board groove wood bell]
  :open-holders {tray "on" board "on" groove "in"}
  :aliases {billy.id #("billy") tim.id #("tim") anna.id #("anna")}
  :answers {"where are the pieces" pieces-place
            "who is listening" round-roles
            "what did tim hear" first-sounds
            "what pattern was chosen" chosen-plan
            "what was billys mistake" mistake-state
            "whose turn is it" turn-state}
  :village v))

(setv common
  #("call billy into the round"
    "where are the pieces"
    "invite tim to listen"
    "start the pattern with billy"
    "where are the pieces"
    "hear the first guess from tim"
    "ring the other sound with anna"
    "where are the pieces"
    "ask tim to name the sounds"
    "change the turn with billy"
    "consider the patterns with anna"))

(setv walkthroughs
  {"sound-end"
    (+ common #("choose a sound pattern with tim"
                "where are the pieces"
                "set the wooden beat with tim"
                "where are the pieces"
                "add the bell beat with tim"
                "where are the pieces"
                "finish the beat with tim"))
   "touch-end"
    (+ common #("choose a touch pattern with tim"
                "where are the pieces"
                "find the round piece with tim"
                "where are the pieces"
                "fit the wooden piece with tim"
                "where are the pieces"
                "finish the fitting with tim"))})

(setv optional-walkthroughs
  {"sound-end"
    (+ common #("ask billy about building"
                "ask billy about the mistake"
                "ask tim about listening"
                "ask anna about the shapes"
                "ask anna about the change"
                "choose a sound pattern with tim"
                "set the wooden beat with tim"
                "add the bell beat with tim"
                "finish the beat with tim"))
   "touch-end"
    (+ common #("ask billy about building"
                "ask billy about the mistake"
                "ask tim about listening"
                "ask anna about the shapes"
                "ask anna about the change"
                "choose a touch pattern with tim"
                "find the round piece with tim"
                "fit the wooden piece with tim"
                "finish the fitting with tim"))})
