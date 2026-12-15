"An old game, a blue hat, and a middle that won't stay still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ella-webb-rain-hat")
      ella (v.fact "ella-webb")
      zo (v.fact "zo-webb")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-25-violet-row")
      road (v.fact "violet-row"))

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.one "owner") ella.id)
             (hat.allowed? "shift" ella.id)))
(assert (= (get home.fields "access") "family"))
(assert (= (get ella.fields "pronouns") "she"))
(assert (= (get zo.fields "pronouns") "they"))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("ella-webb-rain-hat" "ella-webb" "zo-webb"
                     "dian-webb" "primrose-25-violet-row" "violet-row")
      tray "rain-game-tray"
      slip "rain-game-slip"
      stone "rain-game-stone"
      patch "rain-game-patch"
      ring "rain-game-ring"
      arc "rain-game-arc"
      scratch "rain-game-scratch")

(defn hat-place [w]
  (at-item w hat.id))

(defn slip-place [w]
  (cond
    (and (= (.get w.positions slip) tray)
         (= (.get w.positions hat.id) tray))
      "The game slip is under Ella's hat on the tray. Its marks are hidden."
    True (at-item w slip)))

(defn stone-place [w]
  (at-item w stone))

(defn clue-state [w]
  (cond
    (in "read-clue" w.story)
      "You read the slip while it was open: tap, turn, tap."
    (and (= (.get w.positions slip) tray)
         (= (.get w.positions hat.id) tray))
      "The marks are under the hat. You didn't read them while they were open."
    (= (.get w.positions slip) tray)
      "The slip is open on the tray. Its marks can be read now."
    True
      "Zo has the slip. You haven't read its marks."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "The remembered middle has been played. The stone is on the clear patch."
    (in "new-end" w.story)
      "The new middle has been played. The stone is on the chalk arc."
    (in "new-slide" w.story)
      "The stone has slid to the chalk arc in the new game."
    (in "new-start" w.story)
      "The new game has begun with the stone on the chalk ring."
    (in "old-tap" w.story)
      "The stone is on the clear patch for the remembered middle."
    (in "old-choice" w.story)
      "Ella chose to try the middle you read. The stone hasn't been set out yet."
    (in "new-choice" w.story)
      "Zo chose a new middle with Ella. The stone hasn't been set out yet."
    True
      "No middle has been chosen yet."))

(setv story-type
 (connected-story
  "Ella's Hat Over the Middle"
  road.id
  "A gust lifts the blue rain hat belonging to Ella Webb just as Zo says, ‘And then you do the middle!’ Ella catches the hat, but the middle of their pavement game has gone clean out of her head. Zo has a folded game slip and a small stone. Dian stands beside them on Violet Row and smiles at the sudden stop. The house door stays shut."
  "Help Ella and Zo find a middle for their game."
  {"old-end" #("remembered-middle" "The old game has a middle again, and the stone rests on the clear patch.")
   "new-end" #("new-middle" "The new game ends with the stone on the chalk arc and the slip still under the hat.")}
  #((Beat "notice" "notice-surprise" ella.id
     "Ella holds her hat against her coat and laughs. ‘I know the start and the end. It's the bit between that has gone.’ Zo gives the folded slip a little shake. Dian says, ‘We can stand here a minute. The rain hasn't started yet.’ Ella wants to play, not be told that she ought to remember. She asks you to stay and see what turns up."
     "Ella wants to play despite having forgotten the middle."
     :pattern "notice the surprise with ?thing")
    (Beat "show-slip" "show-game-slip" zo.id
     "Zo lays the folded slip open on a small tray beside the pavement. ‘I wrote the middle here when we last played,’ they say. Three words face up in the soft light. Ella bends to see, but her hat slips against her arm and she catches it again. Dian watches the edge of the paper lift in the breeze. The words are there for you to read."
     "Zo opened the game slip on the tray."
     :after #("notice") :reveal #(#(slip tray))
     :pattern "open the game slip with ?thing")
    (Beat "read-clue" "read-game-marks" slip
     "The writing is large and a little crooked: ‘TAP TURN TAP.’ A small arrow curls beside the word turn. Zo says the stone is the thing to turn, not the slip or the tray. Ella tries the words under her breath, then laughs at how much can fit in three short words. You have read the middle while the slip is open."
     "The visitor read tap, turn, tap."
     :after #("show-slip")
     :pattern "read the marks on ?thing")
    (Beat "cover-slip" "cover-game-slip" ella.id
     "A corner of the slip lifts. ‘I'll hold that down,’ Ella says, and sets her blue hat over it on the tray. The hat is light, but its round edge covers the writing. Ella had thought the marks were on the other side. Zo reaches toward the brim, then stops. ‘Oh! Now we can't see the words at all.’"
     "Ella covered the slip with her hat by mistake."
     :after #("show-slip") :group "hide-marks" :reveal #(#(hat.id tray))
     :pattern "steady the paper with ?thing")
    (Beat "mistake" "discuss-covered-marks" zo.id
     "Zo peers around the gray trim. ‘I meant to show the words, not hide them.’ Ella shakes her head. ‘That was my doing. I thought the writing was underneath.’ Dian points out the corner of paper just visible beside the hat. It doesn't show a word. Zo keeps the stone in their hand and asks what the game can be now."
     "Ella and Zo noticed that the writing is hidden."
     :after #("cover-slip")
     :pattern "discuss the hidden marks with ?thing")
    (Beat "consider" "consider-game-middle" ella.id
     "Ella touches the edge of the tray, leaving the hat where it is. ‘If you read the words, we could try that middle,’ she says. Zo opens their hand around the stone. ‘Or we can make a new one. It could have a slide in it.’ Ella likes both ideas. She asks you which game to start; neither has started yet."
     "Ella offered the remembered middle or a new one."
     :after #("mistake")
     :pattern "consider the middle with ?thing")
    (Beat "old-choice" "choose-old-middle" ella.id
     "You tell Ella the words you read: tap, turn, tap. She repeats them once, with a quick smile. ‘That sounds like ours. Let's try it.’ Zo holds up the stone for her to see but keeps it in their hand. Ella leaves her hat over the slip for now. A choice has been made; the stone is not on the pavement yet."
     "Ella chose to try the middle from the slip."
     :after #("read-clue" "consider") :group "middle-choice"
     :pattern "choose the remembered middle with ?thing")
    (Beat "old-tap" "play-old-middle" zo.id
     "Zo sets the stone on a clear patch of pavement. Tap. They turn it under one finger, then tap it again. Ella follows the little movements with her eyes and supplies the last tap with a sound of her own. ‘That's the bit!’ she says. The stone stays on the patch, with its pale side turned up."
     "Zo played tap, turn, tap on the clear patch."
     :after #("old-choice") :reveal #(#(stone patch))
     :pattern "play the remembered middle with ?thing")
    (Beat "old-lift" "lift-old-cover" ella.id
     "Ella lifts her hat from the tray and holds it by the brim. At once Zo picks up the slip from beneath it and folds it into their hand. ‘I want to keep that for another day,’ they say. Ella nods toward the stone on the patch. ‘For today, we have the game in front of us.’ The tray is empty now."
     "Ella lifted her hat and Zo took back the slip."
     :after #("old-tap") :reveal #(#(hat.id ella.id) #(slip zo.id))
     :pattern "lift the hat after the game with ?thing")
    (Beat "old-end" "finish-old-game" zo.id
     "Zo points from the stone to Ella. She makes the last sound of the game: a long, low ‘Oh!’ Zo answers with a much higher one, and Dian nearly loses her own turn as she laughs. The stone remains on the clear patch. Ella holds her hat, and Zo keeps the folded slip. ‘Again,’ Ella says, ‘but let me do the first tap.’"
     "Ella and Zo finished the remembered game."
     :after #("old-lift")
     :pattern "finish the remembered game with ?thing")
    (Beat "new-choice" "choose-new-middle" zo.id
     "‘Let's have the slide,’ you say. Zo looks to Ella, who gives a quick nod. ‘A new middle, then. I can learn that one with you.’ Zo keeps the stone in their hand while they agree on the start. Ella leaves her hat over the slip, and the marks remain hidden. Nothing has been placed on the pavement yet."
     "Ella and Zo chose to make a new middle."
     :after #("consider") :group "middle-choice"
     :pattern "choose a new middle with ?thing")
    (Beat "new-start" "start-new-middle" zo.id
     "Zo sets the stone inside a chalk ring on the pavement. ‘Two taps here,’ they say, and do them slowly enough for Ella to follow. Ella taps the air beside them. Dian offers a third tap, but Zo grins and shakes their head. ‘That's the old sort of surprise. Wait until you see our slide.’ The stone stays in the ring."
     "Zo began the new middle with the stone on the ring."
     :after #("new-choice") :reveal #(#(stone ring))
     :pattern "start the new middle with ?thing")
    (Beat "new-slide" "slide-new-stone" ella.id
     "Ella puts one finger behind the stone and gives it a gentle push. It slides out of the ring and stops on a chalk arc. ‘That far?’ she asks. Zo crouches beside her. ‘Just right. The arc is our finish for the slide.’ Dian tries the two taps on her knee while Ella leaves the stone where it stopped."
     "Ella slid the stone from the ring to the arc."
     :after #("new-start") :reveal #(#(stone arc))
     :pattern "slide the stone with ?thing")
    (Beat "new-end" "finish-new-game" zo.id
     "Zo makes a long, low ‘Oh!’ and Ella answers in a high voice. ‘Our ending still works,’ she says. The stone rests on the chalk arc, and her blue hat remains over the slip on the tray. Dian asks for a turn at the new middle. Zo offers her a place beside the ring, with a warning that she only gets two taps."
     "Ella and Zo finished a game with their new middle."
     :after #("new-slide")
     :pattern "finish the new game with ?thing")
    (Beat "hat-story" "ask-hat-story" ella.id
     "Ella says the little blue hat is hers. ‘It's nylon, so a bit of rain can sit on it while I get home.’ She runs a finger along the gray trim as she talks about it, then points toward the sky. ‘I brought it out because I thought we'd be here a while. I didn't think it would join the game.’"
     "Ella explained why she brought her hat outside."
     :after #("notice")
     :pattern "ask ?thing about the blue hat")
    (Beat "first-sound" "ask-first-sound" zo.id
     "Zo makes a soft ‘Plip’ and waits for you to copy it. ‘That's how the game starts,’ they say. ‘You can make it loud if you like, but Ella makes it very small, like one drop on a window.’ Ella gives the sound a try. Dian answers with a ‘Plop’ so large that Zo has to start again."
     "Zo demonstrated the first sound of the game."
     :after #("notice")
     :pattern "ask ?thing for the first sound")
    (Beat "rain-talk" "ask-rain-talk" dian.id
     "Dian looks up between the roofs. ‘I thought we'd have rain before we got outside. Perhaps it will wait for the game.’ She holds out a hand, then draws it back empty. ‘I'm not very good at guessing the weather.’ Ella says a wrong guess is no trouble if nobody has to run home for a hat."
     "Dian shared her uncertain guess about the rain."
     :after #("notice")
     :pattern "ask ?thing about the sky")
    (Beat "guess" "try-dian-guess" dian.id
     "Dian presses two fingers to her knee. ‘Could the middle be two taps together?’ Zo tilts their head. ‘It could be, if we make it that way. I can't tell you it's the old one just because it sounds good.’ Dian lifts her fingers. ‘Fair enough. I was guessing.’ Ella asks her to keep the idea for a new game."
     "Dian suggested two taps without claiming to remember."
     :after #("mistake")
     :pattern "try a guess with ?thing")
    (Beat "ending-sound" "ask-ending-sound" ella.id
     "Ella rounds her mouth and gives a low ‘Oh!’ Zo answers in a high voice, and the two sounds hang together for a moment. ‘That part I do remember,’ Ella says. ‘Zo always makes theirs higher than mine.’ Dian asks whether she can make an even higher one. Zo tells her she can try, if she doesn't make them all laugh first."
     "Ella demonstrated the ending she remembers."
     :after #("consider")
     :pattern "ask ?thing for the ending sound")
    (Beat "paper-story" "ask-paper-story" zo.id
     "‘I wrote it for Ella after we played,’ Zo says. ‘I made the letters big so we could read them outside.’ They hold a finger up to show the size, then trace a little turn in the air. ‘I thought I would remember without the paper. I remembered that there was a turn, but not where it went.’"
     "Zo described writing the game slip earlier."
     :after #("show-slip")
     :pattern "ask ?thing about the writing")
    (Beat "draw-mark" "draw-little-mark" dian.id
     "Dian finds a bit of chalk beside the ring and draws a short line on the pavement. ‘This can be my place to wait,’ she says. Zo tells her the line looks like a very small road. Dian adds no more to it, leaving room for the game. The pale line stays beside the ring, away from the tray."
     "Dian drew a short chalk line beside the ring."
     :after #("notice") :reveal #(#(scratch road.id))
     :pattern "draw a waiting mark with ?thing"))
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {ella.id road.id zo.id road.id dian.id road.id}
  :props {hat.id ella.id
          tray road.id slip zo.id stone zo.id
          patch road.id ring road.id arc road.id scratch None}
  :local {tray (Entity "feature" "small tray" #("tray")
                "A small tray stands beside the pavement.")
          slip (Entity "feature" "game slip" #("slip" "paper")
                "The large, crooked words say TAP TURN TAP. An arrow curls beside TURN.")
          stone (Entity "feature" "game stone" #("stone")
                 "A small stone with a pale side and a darker side.")
          patch (Entity "feature" "clear patch" #("patch")
                 "A clear patch of pavement beside the chalk marks.")
          ring (Entity "feature" "chalk ring" #("ring")
                "A chalk ring on the pavement.")
          arc (Entity "feature" "chalk arc" #("arc")
               "A chalk arc a short slide from the ring.")
          scratch (Entity "feature" "waiting mark" #("mark" "line")
                   "A short chalk line beside the ring.")}
  :details {hat.id "A small blue nylon rain hat with gray trim and a round edge."}
  :aliases {ella.id #("ella") zo.id #("zo") dian.id #("dian")
            hat.id #("hat" "rain hat")}
  :fixtures [hat.id tray slip stone patch ring arc scratch]
  :open-holders {tray "on" patch "on" ring "on" arc "on"}
  :holder-covers {tray hat.id}
  :answers {"where is the hat" hat-place
            "where is the game slip" slip-place
            "where is the stone" stone-place
            "what were the marks" clue-state
            "what is the game now" game-state}
  :village v))

(setv common #("notice the surprise with ella"
               "where is the game slip"
               "open the game slip with zo"
               "where is the game slip"))

(setv walkthroughs
 {"old-end"
   (+ common #("what were the marks"
               "read the marks on game slip"
               "what were the marks"
               "steady the paper with ella"
               "where is the game slip"
               "discuss the hidden marks with zo"
               "consider the middle with ella"
               "what is the game now"
               "choose the remembered middle with ella"
               "what is the game now"
               "where is the stone"
               "play the remembered middle with zo"
               "where is the stone"
               "where is the hat"
               "lift the hat after the game with ella"
               "where is the hat"
               "where is the game slip"
               "finish the remembered game with zo"))
  "new-end"
   (+ common #("steady the paper with ella"
               "where is the game slip"
               "what were the marks"
               "discuss the hidden marks with zo"
               "consider the middle with ella"
               "what is the game now"
               "choose a new middle with zo"
               "what is the game now"
               "where is the stone"
               "start the new middle with zo"
               "where is the stone"
               "slide the stone with ella"
               "where is the stone"
               "where is the hat"
               "finish the new game with zo"))})

(setv optional-walkthroughs
 {"old-end"
   (+ common #("ask ella about the blue hat"
               "ask zo for the first sound"
               "ask dian about the sky"
               "draw a waiting mark with dian"
               "ask zo about the writing"
               "read the marks on game slip"
               "steady the paper with ella"
               "discuss the hidden marks with zo"
               "try a guess with dian"
               "consider the middle with ella"
               "ask ella for the ending sound"
               "choose the remembered middle with ella"
               "play the remembered middle with zo"
               "lift the hat after the game with ella"
               "where is the game slip"
               "finish the remembered game with zo"))})
