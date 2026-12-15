(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "hal-amin-cloth-bag")
      hal (v.fact "hal-amin")
      joan (v.fact "joan-fox")
      home (v.fact "fernwick-21-fern-road")
      street (v.fact "fern-road")
      tray "hal-game-tray"
      mat "hal-game-mat"
      red "hal-game-red-disk"
      yellow "hal-game-yellow-disk"
      blue "hal-game-blue-disk")

(assert (and (= (bag.one "owner") hal.id)
             (bag.allowed? "shift" hal.id)
             (bag.allowed? "take" hal.id)
             (bag.allowed? "lend" hal.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "hue") "brown")
             (= (get bag.fields "use") "shop")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in hal.id (joan.targets "neighbor"))
             (= (get joan.fields "pronouns") "she")
             (= (get joan.fields "age") 70)))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("hal-amin-cloth-bag" "hal-amin" "joan-fox"
                     "fernwick-21-fern-road" "fern-road"))

(defn bag-place [w] (at-item w bag.id))
(defn red-place [w] (at-item w red))
(defn yellow-place [w] (at-item w yellow))
(defn blue-place [w] (at-item w blue))

(defn game-choice [w]
  (cond
    (in "new-choice" w.story)
      "Joan chose the new sound game. The remembered game is still missing its middle."
    (in "old-choice" w.story)
      "Joan chose to work out the remembered game. The choice did not move a round counter."
    (in "options" w.story)
      "Joan has heard both ideas but has not chosen one."
    True
      "Joan has not yet chosen how to play."))

(defn game-order [w]
  (cond
    (in "old-blue" w.story)
      "The remembered game runs red, yellow, blue on the mat."
    (in "old-yellow" w.story)
      "Red is first and yellow is in the middle. The last place is empty."
    (in "old-red" w.story)
      "Red is first on the mat. The middle and last places are empty."
    (in "clear-blue" w.story)
      "The mat is clear. The remembered order has not yet been laid out."
    (in "stow-blue" w.story)
      "For the new game, blue is in the bag; Joan holds yellow and red is on the tray."
    (in "give-yellow" w.story)
      "For the new game, Joan holds yellow. Blue is still on the mat."
    (in "guess" w.story)
      "Hal put blue in the middle. Joan has not accepted it as the remembered order."
    True
      "No order has been laid out on the mat."))

(defn remembered-clue [w]
  (cond
    (in "compare" w.story)
      "Joan remembered that the last round counter had three dots. Blue has three; Hal's middle guess did not fit."
    (in "remember" w.story)
      "Joan remembers red at the start and blue at the end, but not the middle."
    True
      "Joan has not yet told you what she remembers of the order."))

(setv story-type
 (connected-story
  "Joan's Missing Middle"
  street.id
  "‘Blue!’ says Hal. Joan laughs, then stops. ‘No, that was the end. What was the middle?’ On Fern Road, Hal holds his small brown cloth bag while Joan studies a little game mat and a tray. They have three dotted round counters in the bag and a few minutes before Hal goes to the shop. Joan wants to remember an old game. If she can't, she has another idea."
  "Help Joan find a middle for the game, either by working out the old order or by making a new game."
  {"remember-end" #("remembered-order" "The three round counters stay in their remembered order on the mat.")
   "sound-end" #("sound-game" "Joan holds yellow, blue rests in Hal's bag, and red stays on the tray.")}
  #(
   (Beat "listen" "listen-to-joan" joan.id
    "Joan holds her hands out, palms up. ‘I can remember the start and the end, but the middle has gone clean away.’ She gives a little laugh. ‘Don't tell me I'm too old to play. I'm just cross that I can't remember this one.’ Hal smiles. ‘I'm not in the shop yet. Let's give it a little time.’"
    "Joan wants time to remember the game."
    :pattern "listen to ?thing about the game")

   (Beat "spread" "spread-the-disks" hal.id
    "Hal sets his brown cloth bag on the tray and takes out three small round counters. He lays red, yellow and blue beside the bag, with their dotted sides up. The light round counters make a soft clack on the wood. ‘The bag's meant for my shopping,’ he says, ‘but these were in my pocket when Joan asked for a game.’"
    "Hal set his bag and the three round counters on the tray."
    :after #("listen")
    :reveal #(#(bag.id tray) #(red tray) #(yellow tray) #(blue tray))
    :pattern "ask ?thing to set out the pieces")

   (Beat "remember" "hear-the-edges" joan.id
    "Joan points at red without touching it. ‘That was the start. And I remember saying blue at the end, as if it were the last word in a song.’ She draws a breath, ready to say what came between, and shakes her head. ‘No. It's still not there. Perhaps the dots will help us, if we give them a chance.’"
    "Joan remembered red first and blue last."
    :after #("spread") :pattern "hear ?thing recall the edges")

   (Beat "guess" "try-the-middle" hal.id
    "Hal slides blue from the tray to the middle of the mat. ‘There. Blue in the middle, then we can start.’ Joan opens her mouth, then presses her lips together. Hal has moved quickly, and the round blue counter sits alone on the pale cloth. A breeze lifts one corner of the mat. Hal puts a finger on the corner, not on the counter."
    "Hal guessed blue for the middle and moved it to the mat."
    :after #("remember") :reveal #(#(blue mat))
    :pattern "watch ?thing try the middle")

   (Beat "compare" "compare-the-dots" joan.id
    "Joan leans close to the round blue counter. ‘Three dots. I remember now: we said one, two, three as we set them down. Three came last.’ Hal looks at the counter, then at her. ‘I put the last one in the middle. Sorry, Joan.’ She grins. ‘You did. That's useful, though. Now we know what doesn't fit.’"
    "Joan remembered the count; Hal saw that his guess did not fit."
    :after #("guess") :pattern "compare the dots with ?thing")

   (Beat "options" "weigh-the-games" joan.id
    "Joan touches the edge of the mat. ‘We could use the dots to find the old middle. Or we could leave the old game for another day and make one with sounds instead.’ Hal taps the tray: tap, tap, pause, tap. Joan answers with a single tap and laughs. ‘That might be good too. Which shall we try?’"
    "Joan offered a remembered order or a new sound game."
    :after #("compare") :pattern "weigh the two games with ?thing")

   (Beat "old-choice" "choose-remembered" joan.id
    "You suggest working out the remembered game. Joan nods at once. ‘Yes. I want to know what belongs between the beginning and the end.’ Hal holds the corner of the mat while she counts the dots on the round counters with her eyes. Blue is still where he placed it. Joan waits for you rather than moving it herself."
    "Joan chose the remembered game without moving a round counter."
    :after #("options") :group "game-choice"
    :pattern "choose the remembered game with ?thing")

   (Beat "clear-blue" "slide-blue-back" blue
    "You slide blue off the mat and back onto the tray. It comes to rest beside the bag with its three dots showing. Joan watches the empty mat. ‘That's better. Now we can start at the start, not in a place Hal chose in a hurry.’ Hal lets go of the corner of the mat; the breeze has dropped for the moment."
    "You returned blue to the tray, leaving the mat clear."
    :after #("old-choice") :reveal #(#(blue tray))
    :pattern "slide ?thing back to the tray")

   (Beat "old-red" "set-red-first" red
    "You set the round red counter at the start of the mat. Its single dot stands out against the red. Joan says ‘one’ in a low voice, and Hal echoes her. She doesn't ask him to hurry. There is room on the mat for two more round counters, and the yellow and blue ones remain on the tray beside the cloth bag."
    "You set red first on the mat."
    :after #("clear-blue") :reveal #(#(red mat))
    :pattern "set ?thing at the start")

   (Beat "old-yellow" "set-yellow-middle" yellow
    "You count two dots on yellow and slide it onto the mat after red. Joan's hand comes down on her knee. ‘Yellow! I used to say it slowly, because it took longer to say than red.’ She tries it again, stretching the word until Hal laughs. Blue, with its three dots, is still beside the bag on the tray."
    "You found and placed yellow in the remembered middle."
    :after #("old-red") :reveal #(#(yellow mat))
    :pattern "set ?thing in the middle")

   (Beat "old-blue" "set-blue-last" blue
    "You bring blue from the tray and set it after yellow. Joan counts the dots across the mat: one, two, three. Then she says the colours, saying yellow slowly and giving blue a bright finish. Hal tries the same, but makes yellow so long that Joan has to wait for him. She waves him on with a laugh."
    "You set blue last and completed the remembered order."
    :after #("old-yellow") :reveal #(#(blue mat))
    :pattern "set ?thing at the end")

   (Beat "remember-end" "finish-remembered" joan.id
    "Joan runs through the game once more without pointing. ‘Red, yellow, blue.’ This time she gives yellow its long sound and stops just before blue, making Hal wait. He gives her a questioning look. ‘Now who's taking her time?’ She says the last word at last. The round counters stay on the mat while Hal reaches for his shopping list."
    "Joan played the remembered order."
    :after #("old-blue") :pattern "finish the remembered game with ?thing")

   (Beat "new-choice" "choose-sound" joan.id
    "You suggest making a sound game instead. Joan looks at the round counters, then taps her knee. ‘I don't have to know the old middle to do that, do I?’ Hal shakes his head. ‘Make me listen instead of guess.’ Blue remains on the mat where he put it; choosing a new game has not moved it."
    "Joan chose a new sound game without moving a round counter."
    :after #("options") :group "game-choice"
    :pattern "choose a sound game with ?thing")

   (Beat "rhythm" "trade-a-rhythm" joan.id
    "You tap the tray twice, pause, and tap once more. Joan listens with her head to one side. She taps once, pauses, then taps twice. Hal starts to copy the first sound but stops and listens again. ‘I nearly missed the change,’ he says. Joan smiles. ‘Good. In this game you have to hear the space too.’"
    "You and Joan made a call and an answering rhythm."
    :after #("new-choice") :pattern "trade a rhythm with ?thing")

   (Beat "give-yellow" "give-yellow" yellow
    "You offer yellow to Joan as the sign for her turn. She takes the round counter and holds it up between finger and thumb. ‘When I have this, I answer your tapping,’ she says. She gives the tray one tap, a pause, and two more. Hal watches her hand. Red stays on the tray, and blue stays on the mat."
    "You gave yellow to Joan for her turn."
    :after #("rhythm") :reveal #(#(yellow joan.id))
    :pattern "give ?thing to joan")

   (Beat "stow-blue" "tuck-blue-away" blue
    "You pick blue up from the mat and tuck it inside Hal's open cloth bag. Hal has offered the bag for the game and holds its mouth open while you do it. ‘The blue one can wait there until we want another sound,’ Joan says. She keeps yellow in her hand. Red remains on the tray, ready for the next turn."
    "You tucked blue into Hal's bag with his help."
    :after #("give-yellow") :reveal #(#(blue bag.id))
    :pattern "tuck ?thing inside the bag")

   (Beat "sound-end" "finish-sound" joan.id
    "You tap twice, pause, and tap once. Joan answers once, pauses, and taps twice. Hal tries to join in and comes in during the pause. He stops, puts a hand over his mouth, and waits for her next turn. Joan laughs so hard that she almost drops yellow. She catches it and starts the answering taps again."
    "Joan played the new sound game with you."
    :after #("stow-blue") :pattern "finish the sound game with ?thing")

   (Beat "bag-story" "hear-about-the-bag" hal.id
    "Hal rubs a thumb along the cloth bag's seam. ‘It's light even when I fold it into my pocket, and it has room for my shopping. Today it had a little room for a game as well.’ He says he brought it out himself. ‘I'd rather keep this one, but I'm happy for you to help with the round counters.’"
    "Hal explained why he brought his bag."
    :after #("spread") :pattern "hear ?thing talk about the bag")

   (Beat "joan-memory" "hear-joans-memory" joan.id
    "Joan gives the mat a warm look. ‘I remember being pleased when someone waited for me to find the next word. I don't remember every time we played, though.’ She taps her knee. ‘A game can change. The person waiting can have a turn too.’ She looks at you with a quick smile. ‘You don't have to be quiet all afternoon.’"
    "Joan described what she liked about the game."
    :after #("remember") :pattern "hear ?thing speak about waiting")

   (Beat "hal-mistake" "hear-hals-mistake" hal.id
    "Hal points to his own hand. ‘That was the hand that put blue in the middle. I thought getting a round counter onto the mat would get us started.’ He shakes his head. ‘Joan had already said blue was the end, and I didn't listen.’ Joan says, ‘You listened when I counted the dots.’ Hal gives her a small bow."
    "Hal described his earlier mistake and what corrected it."
    :after #("compare") :pattern "hear ?thing explain his guess")

   (Beat "joan-sounds" "hear-joans-sounds" joan.id
    "Joan taps her knee twice and waits. A bird calls from farther along the road. She gives one more tap. ‘That little space is part of it,’ she says. ‘You can make the sounds with a hand, or say them, or ask someone else to answer. You don't need to remember what I did yesterday to make a good sound today.’"
    "Joan described how a pause can be part of a sound."
    :after #("options") :pattern "hear ?thing talk about sounds")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {hal.id street.id joan.id street.id}
  :props {bag.id hal.id tray street.id mat street.id
          red bag.id yellow bag.id blue bag.id}
  :local {tray (Entity "feature" "game tray" #("tray")
                 "A small wooden tray with room for the bag and round counters.")
          mat (Entity "feature" "game mat" #("mat")
                "A pale cloth mat with room for three round counters in a line.")
          red (Entity "feature" "red disk" #("red")
                "A small round red counter with one dot on one side.")
          yellow (Entity "feature" "yellow disk" #("yellow")
                   "A small round yellow counter with two dots on one side.")
          blue (Entity "feature" "blue disk" #("blue")
                 "A small round blue counter with three dots on one side.")}
  :fixtures [bag.id tray mat red yellow blue]
  :open-holders {tray "on" mat "on" bag.id "in"}
  :aliases {hal.id #("hal") joan.id #("joan") bag.id #("bag" "cloth bag")}
  :answers {"where is hals bag" bag-place
            "where is red disk" red-place
            "where is yellow disk" yellow-place
            "where is blue disk" blue-place
            "which game did joan choose" game-choice
            "what is on the mat" game-order
            "what did joan remember" remembered-clue}
  :village v))

(setv common
 #("listen to joan about the game"
   "where is blue disk"
   "ask hal to set out the pieces"
   "where is blue disk"
   "hear joan recall the edges"
   "where is blue disk"
   "watch hal try the middle"
   "where is blue disk"
   "compare the dots with joan"
   "weigh the two games with joan"
   "where is blue disk"))

(setv remembered-route
 #("choose the remembered game with joan"
   "where is blue disk"
   "slide blue disk back to the tray"
   "where is blue disk"
   "set red disk at the start"
   "where is blue disk"
   "set yellow disk in the middle"
   "where is blue disk"
   "set blue disk at the end"
   "where is blue disk"
   "finish the remembered game with joan"))

(setv sound-route
 #("choose a sound game with joan"
   "trade a rhythm with joan"
   "where is blue disk"
   "give yellow disk to joan"
   "where is blue disk"
   "tuck blue disk inside the bag"
   "where is blue disk"
   "finish the sound game with joan"))

(setv walkthroughs
 {"remember-end" (+ common remembered-route)
  "sound-end" (+ common sound-route)})

(setv optional-common
 (+ common
    #("hear hal talk about the bag"
      "hear joan speak about waiting"
      "hear hal explain his guess"
      "hear joan talk about sounds")))

(setv optional-walkthroughs
 {"remember-end" (+ optional-common remembered-route)
  "sound-end" (+ optional-common sound-route)})
