"Rafi and Elin change what their last round counts."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "rafi-penn-pocket-tin")
      rafi (v.fact "rafi-penn")
      elin (v.fact "elin-venn")
      jules (v.fact "jules-penn")
      home (v.fact "alderbank-23-brook-turn")
      road (v.fact "brook-turn")
      waiting "penn-round-waiting-mat"
      game "penn-round-game-mat"
      tray "penn-round-prize-tray"
      slip "penn-round-trial-slip"
      blue "penn-round-blue-counters"
      red "penn-round-red-counters"
      ribbon "penn-round-ribbon")

(assert (and (= (tin.attribute "base") "tin")
             (= (tin.one "owner") rafi.id)
             (= (tin.one "kept-at") home.id)))
(assert (and (tin.allowed? "shift" rafi.id)
             (tin.allowed? "lend" rafi.id)))
(assert (and (= (get rafi.fields "pronouns") "he")
             (= (get elin.fields "pronouns") "she")
             (= (get jules.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "miller-row" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("rafi-penn-pocket-tin" "rafi-penn" "elin-venn"
                     "jules-penn" "alderbank-23-brook-turn" "brook-turn"))

(defn tin-place [w] (at-item w tin.id))
(defn slip-place [w] (at-item w slip))
(defn blue-place [w] (at-item w blue))
(defn red-place [w] (at-item w red))

(defn rule-state [w]
  (cond
    (in "choose-stones" w.story)
      "The final round counts counters on the game mat. A counter counts once, whatever way a player chose to throw it."
    (in "choose-turns" w.story)
      "The final round counts turns that land one or more counters on the game mat."
    (in "offer-rules" w.story)
      "Rafi and Elin have offered two rules, but haven't chosen one yet."
    True
      "No rule for the final round has been agreed yet."))

(defn trial-state [w]
  (cond
    (in "find-error" w.story)
      "The trial was one landed counter each. The clicks were two for Rafi and three for Elin; they weren't the counters that landed."
    (in "unfold-slip" w.story)
      "The trial slip records one landed counter each and two clicks for Rafi against three for Elin."
    True
      "Elin called the trial three to two, but the players haven't checked what made those sounds."))

(defn final-state [w]
  (cond
    (in "finish-stones" w.story)
      "The final count was two counters each. Rafi set his tin on the prize tray for the shared result."
    (in "finish-turns" w.story)
      "The final count was one landing turn for Rafi and two for Elin. Rafi took his tin into his hand; Elin set the ribbon on the prize tray."
    (in "count-stones" w.story)
      "There are two counters each on the game mat, so the counter rule gives a draw."
    (in "count-turns" w.story)
      "Rafi had one landing turn and Elin had two, so the turn rule gives Elin the win."
    (or (in "red-stones" w.story) (in "red-turns" w.story))
      "Both players have finished throwing. The agreed count hasn't been called yet."
    (or (in "blue-stones" w.story) (in "blue-turns" w.story))
      "Rafi's two counters landed together. Elin hasn't made her throw yet."
    True
      "The final round hasn't been played."))

(setv story-type
  (connected-story
    "The Clicks in Rafi's Tin"
    road.id
    "Clack, clack, clack. Elin raises three fingers on Brook Turn. ‘Three to two. I win!’ Rafi holds his small blue tin against his coat and looks at the game mat. ‘But mine landed too.’ Jules, standing beside them, looks from the mat to the tin. There is a last round still to play, if the players can agree what to count."
    "Find out what the trial count meant, then help Rafi and Elin agree a rule and play the final round."
    {"finish-stones" #("shared-count" "The ribbon rests beside the tin. Rafi and Elin have a draw to call their own.")
     "finish-turns" #("landing-turns" "Elin's ribbon is on the tray, and Rafi has his tin back in his hand.")}
    #(
      (Beat "unfold-slip" "challenge-clicks" rafi.id
        "‘The sounds aren't the same as the counters,’ you say. Rafi gives a quick nod and pulls a folded slip from his pocket. He spreads it on the waiting mat. One blue dot and one red dot sit beside the numbers two and three. ‘Jules wrote the dots when they landed,’ Rafi says. ‘We can look before I fold it again.’"
        "Rafi put the trial slip on the waiting mat."
        :reveal #(#(slip waiting))
        :pattern "challenge the clicks with ?thing")

      (Beat "fold-slip" "fold-trial" rafi.id
        "Rafi runs a finger along the two dots, then folds the slip small. ‘I don't want the wind to take it,’ he says. He puts it in his hand and closes his fingers around it. The paper is no longer on the waiting mat. Elin still has three fingers raised, but she turns her hand over and looks at the mat instead."
        "Rafi folded the slip and holds it."
        :after #("unfold-slip") :reveal #(#(slip rafi.id))
        :pattern "fold the trial slip with ?thing")

      (Beat "find-error" "test-clicks" elin.id
        "Elin taps a fingertip against the side of the closed tin: clack, clack. ‘I counted those,’ she says, and taps once more. ‘Not the counters on the mat.’ Her face gets warm. ‘I thought three sounds meant three landed. Sorry, Rafi.’ He smiles. ‘I thought the tin was telling you something I couldn't hear.’"
        "Elin found that her trial count was of taps, not counters that landed."
        :after #("fold-slip")
        :pattern "test the clicks with ?thing")

      (Beat "place-tin" "settle-tin" rafi.id
        "Rafi turns the small oval tin in his hand. Its blue face is plain, and the gray edge catches the light. ‘It can wait here while we play,’ he says. He sets his own tin on the waiting mat, clear of the counters. Jules moves his foot back from the mat. Elin stops tapping and listens to the quiet."
        "Rafi set his tin on the waiting mat."
        :after #("find-error") :reveal #(#(tin.id waiting))
        :pattern "settle the tin with ?thing")

      (Beat "trial-sounds" "recall-sounds" elin.id
        "‘Rafi's tin clicked twice when he moved it,’ Elin says. ‘I tapped it three times with my finger. I liked the sound, so I called that the score.’ She laughs a little, then shakes her head. ‘Jules's dots were about where the counters went. I didn't ask what his numbers were for until now.’"
        "Elin described the sounds she counted in the trial."
        :after #("find-error")
        :pattern "recall the trial sounds with ?thing")

      (Beat "offer-rules" "offer-rules" elin.id
        "Elin points to the two blue counters and the two red ones. ‘We could count each counter that lands on the game mat. Or we could count each turn that lands one or more.’ Rafi considers both. ‘I like throwing mine together. You like throwing one at a time.’ Elin nods. ‘Then those rules might give us different answers.’"
        "Elin offered a counter rule and a landing turn rule."
        :after #("place-tin")
        :pattern "compare the counts with ?thing")

      (Beat "rafi-wish" "hear-wish" rafi.id
        "Rafi holds two fingers close together. ‘I want both blue ones to fly at once,’ he says. ‘I can see them better that way.’ He opens his hand wide. ‘I also want the tin to stay mine. If we draw, I could set it on the prize tray for us to see. If Elin wins, she can choose where I keep it for now.’"
        "Rafi explained his throw and his hopes for the tin."
        :after #("offer-rules")
        :pattern "hear the throwing wish from ?thing")

      (Beat "set-format" "set-format" rafi.id
        "Rafi asks you to throw his blue counters together for him. Elin will throw her red counters in two separate turns. They agree to throw from beside the waiting mat and leave landed counters on the game mat until the count. ‘Tell us which count to use before the throws,’ Rafi says. Elin holds out her hand, ready to hear your choice."
        "The players agreed who would throw and how."
        :after #("offer-rules")
        :pattern "arrange the final throws with ?thing")

      (Beat "paired-question" "discuss-pair" elin.id
        "Elin holds two fingers together, then separates them. ‘If both of Rafi's land together, that's two counters but only one turn. If both of mine land in separate throws, that's two counters and two turns.’ She looks at Rafi. ‘Neither way is a secret. I just want to know which one we're playing before we start.’"
        "Elin explained how paired and separate throws differ."
        :after #("set-format")
        :pattern "discuss the paired throw with ?thing")

      (Beat "choose-stones" "choose-counters" elin.id
        "‘Count the counters on the mat,’ you suggest. Elin considers the blue pair. ‘Even if they land together?’ Rafi answers, ‘Each one counts.’ Elin agrees: every landed counter is worth one, and a counter outside the mat is worth nothing. Rafi points to the blue pair for you. Nobody has made a throw or moved a counter yet."
        "The players chose to count landed counters."
        :after #("set-format") :group "final-rule"
        :pattern "choose landed counters with ?thing")

      (Beat "blue-stones" "send-blue-stones" blue
        "You lift the two blue counters together and give them a gentle throw. They click against each other in the air. Both land inside the game mat, one near its edge and one close to the middle. Rafi makes a small happy sound. ‘Two counters,’ he says, but leaves them where they are for Elin to see."
        "Both blue counters landed together on the game mat."
        :after #("choose-stones") :reveal #(#(blue game))
        :pattern "send ?thing for counters")

      (Beat "red-stones" "send-red-stones" elin.id
        "Elin takes one red counter from the waiting mat and rolls it onto the game mat. It stops beside the blue pair. Her second throw goes farther, but that counter also stays on the mat. ‘That's two for me,’ she says. She leaves both red counters where they stopped and waits for Rafi to look before anyone calls the result."
        "Elin landed both red counters in separate throws."
        :after #("blue-stones") :reveal #(#(red game))
        :pattern "send the red counters for counters with ?thing")

      (Beat "count-stones" "count-counters" rafi.id
        "Rafi points without touching. ‘One, two blue. One, two red.’ Elin bends to see the counter near the edge; it is still on the mat. ‘Two each,’ she says. Rafi looks up at you with a smile. The four counters remain where they landed. No one has moved the tin or the ribbon to the prize tray."
        "The landed counter rule gives two each."
        :after #("red-stones")
        :pattern "count the landed counters with ?thing")

      (Beat "finish-stones" "finish-draw" elin.id
        "Elin offers Rafi the prize tray. ‘A draw needs room for both of us,’ she says. Rafi lifts his tin from the waiting mat and sets it on the tray; Elin lays the ribbon beside it. ‘There,’ he says, peering at the blue face. The four counters stay on the game mat, two blue and two red."
        "Rafi put his tin on the tray for the draw."
        :after #("count-stones")
        :reveal #(#(tin.id tray) #(ribbon tray))
        :pattern "settle the draw with ?thing")

      (Beat "choose-turns" "choose-turns" elin.id
        "‘Count the turns that land something,’ you suggest. Elin raises one finger. ‘A turn with two counters is still one turn?’ Rafi nods. They agree that a turn counts once if one or more counters land on the mat, and not at all if neither does. Rafi points to his blue pair. The counters are still on the waiting mat."
        "The players chose to count landing turns."
        :after #("set-format") :group "final-rule"
        :pattern "choose landing turns with ?thing")

      (Beat "blue-turns" "send-blue-turns" blue
        "You lift the two blue counters together and give them a gentle throw. They click against each other in the air. Both land inside the game mat, one near its edge and one close to the middle. ‘One good turn!’ Rafi says. He keeps his hands back so Elin can see both counters before she throws."
        "Both blue counters landed in Rafi's single turn."
        :after #("choose-turns") :reveal #(#(blue game))
        :pattern "send ?thing for turns")

      (Beat "red-turns" "send-red-turns" elin.id
        "Elin takes one red counter from the waiting mat and rolls it onto the game mat. It stops beside the blue pair. She takes a breath before her second throw. The other red counter rolls farther, but stays on the mat too. ‘Two turns landed,’ she says, and holds up two fingers without moving the counters."
        "Elin landed a red counter on each of her two turns."
        :after #("blue-turns") :reveal #(#(red game))
        :pattern "send the red counters for turns with ?thing")

      (Beat "count-turns" "count-turns" rafi.id
        "Rafi puts one finger down beside the blue pair. ‘Mine was one turn, even though both landed.’ Elin puts down two fingers beside the red counters. ‘Mine were two turns.’ Rafi studies the mat, then grins at her. ‘You win that count.’ The counters stay on the mat, and the tin is still on the waiting mat."
        "The landing turn rule gives Rafi one and Elin two."
        :after #("red-turns")
        :pattern "count the landing turns with ?thing")

      (Beat "finish-turns" "finish-win" elin.id
        "Elin touches the ribbon. ‘I'd like this on the prize tray, and I'd like you to have your tin back, Rafi.’ He picks the tin up from the waiting mat and closes his hand around it. Elin sets the ribbon on the tray. ‘Your two went together so well,’ she tells him. Rafi asks if he can throw them again another day."
        "Rafi took his tin into his hand; Elin set the ribbon on the tray."
        :after #("count-turns")
        :reveal #(#(tin.id rafi.id) #(ribbon tray))
        :pattern "settle the win with ?thing")

      (Beat "slip-witness" "remember-slip" elin.id
        "‘I saw the two dots on Rafi's slip,’ Elin says. ‘One blue and one red. Jules made them for the counters that landed in the trial.’ She curls a finger as if drawing a dot in the air. ‘The numbers beside them were the clicks. I missed that difference when I called the score.’"
        "Elin recalled the trial dots and the click numbers."
        :after #("fold-slip")
        :pattern "remember the trial dots with ?thing")

      (Beat "jules-note" "hear-jules" jules.id
        "Jules rubs a thumb across his palm. ‘I should have said what I was writing,’ he says softly. ‘I made a dot for each trial counter on the mat and wrote the clicks as numbers beside them.’ He glances at Rafi and Elin. ‘You two decide the final rule. I'll watch where the counters stop if you want another pair of eyes.’"
        "Jules explained his trial marks and offered to watch."
        :after #("find-error")
        :pattern "hear the trial marks from ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {rafi.id road.id elin.id road.id jules.id road.id}
    :props {tin.id rafi.id
            waiting road.id game road.id tray road.id
            slip None blue waiting red waiting ribbon waiting}
    :local {
      waiting (Entity "feature" "waiting mat" #("waiting mat")
        "A small mat beside the game mat, with room for the counters and the tin.")
      game (Entity "feature" "game mat" #("game mat")
        "A flat mat with a clear edge for the counters to land inside.")
      tray (Entity "feature" "prize tray" #("prize tray" "tray")
        "A shallow tray beside the mats.")
      slip (Entity "feature" "trial slip" #("trial slip" "slip")
        "A blue dot and a red dot record the counters that landed in the trial. The numbers two and three record the clicks.")
      blue (Entity "feature" "blue counters" #("blue counters")
        "Two small blue counters for Rafi's paired throw.")
      red (Entity "feature" "red counters" #("red counters")
        "Two small red counters for Elin's separate throws.")
      ribbon (Entity "feature" "ribbon" #("ribbon")
        "A short ribbon for the prize tray.")}
    :details {road.id "The paved street bends beside the houses. Two small mats and a tray are set out on a clear patch."
              tin.id "Rafi's small oval tin is blue with a gray edge. Its plain face has no mark."}
    :aliases {rafi.id #("rafi") elin.id #("elin") jules.id #("jules")
              tin.id #("tin" "rafis tin")}
    :fixtures [tin.id waiting game tray slip blue red ribbon]
    :open-holders {waiting "on" game "on" tray "on"}
    :answers {"where is rafis tin" tin-place
              "where is the trial slip" slip-place
              "where are the blue counters" blue-place
              "where are the red counters" red-place
              "what is the final rule" rule-state
              "what happened in the trial" trial-state
              "what happened in the final round" final-state}
    :village v))

(setv common #("challenge the clicks with rafi"
               "where is the trial slip"
               "examine trial slip"
               "fold the trial slip with rafi"
               "where is the trial slip"
               "test the clicks with elin"
               "settle the tin with rafi"
               "where is rafis tin"
               "compare the counts with elin"
               "arrange the final throws with rafi")
      stone-route #("choose landed counters with elin"
                    "what is the final rule"
                    "send blue counters for counters"
                    "where are the blue counters"
                    "send the red counters for counters with elin"
                    "count the landed counters with rafi"
                    "what happened in the final round"
                    "settle the draw with elin")
      turn-route #("choose landing turns with elin"
                   "what is the final rule"
                   "send blue counters for turns"
                   "where are the blue counters"
                   "send the red counters for turns with elin"
                   "count the landing turns with rafi"
                   "what happened in the final round"
                   "settle the win with elin")
      longer-common (+ common #("recall the trial sounds with elin"
                                "hear the throwing wish from rafi"
                                "discuss the paired throw with elin"
                                "remember the trial dots with elin"
                                "hear the trial marks from jules"
                                "what happened in the trial")))

(setv walkthroughs {"finish-stones" (+ common stone-route)
                    "finish-turns" (+ common turn-route)}
      optional-walkthroughs {"finish-stones" (+ longer-common stone-route)
                             "finish-turns" (+ longer-common turn-route)})
