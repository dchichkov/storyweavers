"The two taps on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "rami-saab-gloves")
      rami (v.fact "rami-saab")
      fia (v.fact "fia-saab")
      beni (v.fact "beni-saab")
      road (v.fact "kingfisher-way")
      home (v.fact "kingfisher-21-kingfisher-way"))

(assert (= (gloves.one "owner") rami.id))
(assert (and (= (gloves.attribute "base") "wool")
             (gloves.allowed? "lend" rami.id)
             (gloves.allowed? "shift" rami.id)))
(assert (and (= (get rami.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (and (in fia.id (rami.targets "sibling"))
             (in rami.id (beni.targets "child"))))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("rami-saab-gloves" "rami-saab" "fia-saab"
                     "beni-saab" "kingfisher-way"
                     "kingfisher-21-kingfisher-way")
      board "taps-game-board"
      red "taps-red-card"
      blue "taps-blue-card"
      red-square "taps-red-square"
      blue-square "taps-blue-square"
      tray "taps-glove-tray"
      patch "taps-grass-patch"
      strip "taps-wind-strip")

(defn glove-place [w]
  (at-item w gloves.id))

(defn red-place [w]
  (at-item w red))

(defn blue-place [w]
  (at-item w blue))

(defn promise-state [w]
  (cond
    (in "tray-gloves" w.story)
      "Fia promised not to move Rami's gloves unless he asked. He asked her to hold them and then to set them on the tray; she did both."
    (in "lend-gloves" w.story)
      "Fia promised not to move Rami's gloves unless he asked. He has asked her to hold them and set them on the tray; she has them now."
    (in "remember" w.story)
      "Fia promised not to move Rami's gloves unless he asked. He has not asked her to move them in this round."
    True
      "Fia has not yet told you about her promise to Rami."))

(defn rule-state [w]
  (cond
    (in "choose-steady" w.story)
      "They chose the steady rule: a card scores one if it stays in its own square for two beats. Touches do not count."
    (in "choose-landing" w.story)
      "They chose the landing rule: a card scores one if it comes to rest in its own square. Touches do not count."
    (in "weigh-rules" w.story)
      "They have discussed a landing rule and a steady rule, but have not chosen either."
    (in "twice" w.story)
      "The old count gave points for touches. The players have seen that two touches can leave only one card on the board."
    True
      "Fia has called two touches a score of two. The players have not yet tested that count."))

(defn score-state [w]
  (cond
    (in "steady-blue" w.story)
      "Rami's red card stayed in its square for two beats. Fia's blue card landed on the grass, so the steady score is one to Rami and none to Fia."
    (in "steady-red" w.story)
      "Rami's red card stayed in its square for two beats. Fia has not played her final card yet."
    (in "landing-blue" w.story)
      "Each card came to rest in its own square. The landing score is one each."
    (in "landing-red" w.story)
      "Rami's red card came to rest in its square. Fia has not played her final card yet."
    (in "count" w.story)
      "Fia first counted two touches for Rami's one card. There is no final score yet."
    True
      "Fia has called two for Rami's card, but no final round has been played."))

(defn strip-place [w]
  (at-item w strip))

(setv story-type
  (connected-story
    "Rami's Two Taps"
    road.id
    "‘Two!’ Fia calls. Rami's red card has only just stopped in its square, but it tapped the board twice on the way down. Beni looks at the card, then at his child. Rami bends his fingers inside his tan wool gloves. ‘Did I get two for one card?’ he asks. The little game is set up beside the path on Kingfisher Way. There is one final round to play."
    "Find out what the old count counted, then help the players agree on and play a final round."
    {"landing-end" #("landing-round" "The two cards rest in their squares. Rami keeps his gloves on, and Fia calls the score one each.")
     "steady-end" #("steady-round" "The red card rests in its square, the blue card lies on the grass, and Rami's gloves are on the tray.")}

    #((Beat "count" "hear-count" fia.id
       "Fia holds up two fingers. ‘I heard tap, tap. That's two, isn't it?’ Her blue card is still on the board, waiting for the final round. Rami points at the single red card in its square. ‘I wanted a point for landing it, not for making a noise.’ Beni bends close to the board. ‘Let's see what your count does,’ he says."
       "Fia counted two touches for one card."
       :pattern "ask ?thing about the count")

      (Beat "slide-back" "slide-back" red
       "You slide the red card out of its square and back onto the board. Its edge makes a soft scrape, and the square is empty. Beni holds the board still with a finger. ‘That was one card moving,’ he says. Fia leans forward, ready to count. Rami keeps his gloved hands at his sides and watches your finger."
       "The visitor moved the red card back to the board."
       :after #("count") :reveal #(#(red board))
       :pattern "slide ?thing back to the board")

      (Beat "twice" "tap-twice" red
       "You tap the red card twice without moving it. Tap, tap. Fia's fingers jump up again, but she stops at two and looks at the card. ‘It hasn't gone anywhere!’ Rami laughs. ‘I could win by tapping all afternoon.’ Beni nods. The old count notices touches, not cards that reach a square. Fia lowers her hand and asks for another way."
       "Two taps left the red card on the board."
       :after #("slide-back") :pattern "tap ?thing twice")

      (Beat "remember" "remember-promise" fia.id
       "Fia looks at Rami's gloves and tucks her hands behind her back. ‘Last time I moved them before asking. I promised I wouldn't do that again unless you asked me to.’ Rami nods. ‘I remember. You can hold them if I ask, but I haven't asked yet.’ Fia gives him a quick smile. ‘Then I'll leave them with you.’"
       "Fia recalled her promise to move the gloves only if Rami asks."
       :after #("twice") :pattern "recall the promise with ?thing")

      (Beat "weigh-rules" "weigh-rules" rami.id
       "Rami points to the two squares. ‘One point if your card comes to rest in your square. That's the landing rule.’ Fia offers another: ‘Or it has to stay there while Beni says one, two.’ Beni likes a count he can see as well as hear. Rami bends his gloved fingers. He'll try the first rule with gloves on, or the steady rule with bare fingers."
       "The players offered a landing rule and a two beat steady rule."
       :after #("remember") :pattern "weigh the rules with ?thing")

      (Beat "choose-landing" "choose-landing" fia.id
       "‘Let's count where the card lands,’ you suggest. Fia looks at Rami, who nods. One card resting in its own square will score one point; a tap on the way will not score anything. Rami will keep his gloves on. Fia points to the red card, still on the board. ‘You can start it when we're ready,’ she says."
       "The players chose the landing rule without moving a card."
       :after #("weigh-rules") :group "final-rule"
       :pattern "choose the landing rule with ?thing")

      (Beat "landing-red" "land-red" red
       "At Rami's request, you slide the red card toward its square. He gives it a small push with a wool-covered finger. It bumps the edge, turns, and comes to rest inside. Fia starts to count the bump, catches herself, and says, ‘One card, one point.’ Rami lifts both hands. ‘Those gloves can stay warm after all.’"
       "The red card came to rest in its square under the landing rule."
       :after #("choose-landing") :reveal #(#(red red-square))
       :pattern "send ?thing into its square")

      (Beat "landing-blue" "land-blue" fia.id
       "Fia sends her blue card across the board with one quick finger. It slides along the edge of her square and turns, but stays inside. ‘One for me, too,’ she says. Beni checks the card rather than the sound it made. Rami grins at Fia. The cards lie in their separate squares, and the little board has stopped rattling."
       "Fia's blue card came to rest in its square under the landing rule."
       :after #("landing-red") :reveal #(#(blue blue-square))
       :pattern "ask ?thing to land her card")

      (Beat "landing-end" "finish-landing" beni.id
       "Beni says, ‘One each. That's a tie.’ Fia holds out her hand to Rami, and he shakes it with a warm wool glove. ‘Next time I might try for a quieter landing,’ he says. ‘Next time I might count the cards first,’ Fia answers. They leave both cards in their squares for a moment, where everyone can see the result."
       "The landing round ended in a tie, with both cards in their squares."
       :after #("landing-blue") :pattern "finish the landing round with ?thing")

      (Beat "choose-steady" "choose-steady" rami.id
       "‘Try Fia's two beats,’ you say. Rami agrees, and Fia taps the edge of the board in time with Beni's low ‘one, two.’ A card will score one only if it stays in its own square for both beats. Rami wants bare fingers for his turn. The gloves and cards have not moved; he looks to Fia before he takes them off."
       "The players chose the steady rule without moving the gloves or cards."
       :after #("weigh-rules") :group "final-rule"
       :pattern "choose steady beats with ?thing")

      (Beat "lend-gloves" "lend-gloves" rami.id
       "Rami pulls off his gloves and holds the pair out to Fia. ‘Will you hold these and then put them on the little tray for me?’ She takes them with both hands. ‘Yes. You asked, so I can.’ The tan wool is soft against her fingers. Rami rubs his bare hands together and looks at the red card, ready for a careful push."
       "Rami asked Fia to hold his gloves and set them on the tray."
       :after #("choose-steady") :reveal #(#(gloves.id fia.id))
       :pattern "ask ?thing to lend the gloves")

      (Beat "tray-gloves" "tray-gloves" fia.id
       "Fia sets the pair of gloves on the tray, as Rami asked. The gray trim lies across the tan wool, and the gloves stay clear of the two squares. She gives the tray a little space on the grass. ‘I can see them from here,’ Rami says. Fia returns to her side of the board, leaving his gloves where he wanted them."
       "Fia placed Rami's gloves on the tray at his request."
       :after #("lend-gloves") :reveal #(#(gloves.id tray))
       :pattern "ask ?thing to set the gloves on the tray")

      (Beat "steady-red" "steady-red" red
       "You slide the red card toward Rami. With one bare finger he nudges it into the red square. Beni says, ‘One, two,’ slowly. The card stays within the lines for both beats. Rami lets out a breath. ‘That was harder than a tap.’ Fia gives him one point and sets her finger beside her own card."
       "The red card stayed in its square for two beats."
       :after #("tray-gloves") :reveal #(#(red red-square))
       :pattern "guide ?thing for two beats")

      (Beat "steady-blue" "steady-blue" fia.id
       "Fia gives the blue card a quick push. It crosses her square and slips off the board onto the grass before Beni can finish saying ‘one.’ She reaches for it, then stops. ‘That didn't stay in at all.’ Beni agrees: no point for that card. Rami's red card is still in its square. Fia laughs at her own fast finger."
       "Fia's blue card missed the two beat hold and landed on the grass."
       :after #("steady-red") :reveal #(#(blue patch))
       :pattern "ask ?thing to try the steady turn")

      (Beat "steady-end" "finish-steady" rami.id
       "‘You have one, I have none,’ Fia says. ‘I wanted to go fast and I did.’ Rami offers her his bare hand. ‘You can make me try again another day.’ Beni smiles at the blue card on the grass. The gloves remain on the tray, and Rami says he'll put them on when he's ready. For now he enjoys having won by one point."
       "Rami won the steady round; his gloves remain on the tray."
       :after #("steady-blue") :pattern "finish the steady round with ?thing")

      (Beat "bounce-witness" "ask-bounce" beni.id
       "Beni holds two fingers close together. ‘I saw the red card strike the board, lift a little, and strike again before it stopped in the square.’ He smiles at Fia. ‘Your ears were right about the two sounds. The trouble was calling each sound a card.’ He does not move either card as he shows you the little rise and fall with his fingers."
       "Beni described the earlier rise and fall without moving a card."
       :after #("count") :pattern "ask ?thing about the bounce")

      (Beat "wool-talk" "ask-wool" rami.id
       "Rami tells you his gloves are a pair of tan wool gloves with gray trim. ‘They keep my hands warm, but the wool makes a small card feel different,’ he says. He rubs a finger against his thumb to show the size of the push he means. ‘I don't mind trying a game either way. I do want to decide about my own gloves.’"
       "Rami described his wool gloves and his wish to decide about them."
       :after #("count") :pattern "ask ?thing about the wool")

      (Beat "fia-wish" "ask-wish" fia.id
       "‘I want a count I can call out,’ Fia says, ‘but I want the count to mean something too.’ She likes the little sounds the cards make and is not ready to give up calling numbers altogether. Beni offers a low ‘one, two’ and she answers with a brighter one. Rami says they sound like a very small choir."
       "Fia wants a count that is fun to say and means something."
       :after #("count") :pattern "ask ?thing what she wants")

      (Beat "old-score" "ask-old-score" beni.id
       "‘Earlier, Fia called two because she heard two taps,’ Beni says. ‘That was before you tested the red card on the board.’ He holds up one finger for the card and two for its sounds. ‘I work with boats, and a count is useful only when I know what I'm counting.’ He lets his hands fall and leaves the cards alone."
       "Beni distinguished the earlier sounds from the single card."
       :after #("twice") :pattern "ask ?thing about the old score")

      (Beat "strip-board" "move-strip" strip
       "A little paper strip lies on the grass beside the board. You lift it and lay it across an empty edge of the board, clear of both squares. The end flutters once in the air. ‘A wind flag,’ Fia says. Beni watches it settle. The strip is not a playing card and will not count for a point under either rule."
       "The visitor moved the wind strip from the grass onto the board."
       :after #("count") :reveal #(#(strip board))
       :pattern "lay ?thing across the board")

      (Beat "round-talk" "ask-round" fia.id
       "Fia points to the two squares. ‘Each of us gets one card for the final round. Mine is blue and Rami's is red.’ She traces a square in the air without touching the board. ‘For landing, it matters where the card comes to rest. For steady, it has to stay there for two beats.’ She likes that both ideas give her something clear to count."
       "Fia explained the two proposed ways to count the final cards."
       :after #("weigh-rules") :pattern "ask ?thing about the final round"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {rami.id road.id fia.id road.id beni.id road.id}
    :props {gloves.id rami.id
            board road.id
            red red-square
            blue board
            red-square board
            blue-square board
            tray road.id
            patch road.id
            strip patch}
    :local {board (Entity "feature" "the game board" #("board")
                    "A small board with a red square and a blue square.")
            red (Entity "feature" "the red card" #("red card")
                  "A red card for Rami's turn.")
            blue (Entity "feature" "the blue card" #("blue card")
                   "A blue card for Fia's turn.")
            red-square (Entity "feature" "the red square" #("red square")
                         "A red square on the game board.")
            blue-square (Entity "feature" "the blue square" #("blue square")
                          "A blue square on the game board.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A small tray beside the game.")
            patch (Entity "feature" "the grass patch" #("grass" "patch")
                    "A patch of grass beside the board.")
            strip (Entity "feature" "the wind strip" #("strip" "paper strip")
                    "A narrow paper strip, light enough to move in the air.")}
    :fixtures [gloves.id board red blue red-square blue-square tray patch strip]
    :open-holders {board "on" red-square "on" blue-square "on"
                   tray "on" patch "on"}
    :aliases {rami.id #("rami") fia.id #("fia") beni.id #("beni")
              gloves.id #("gloves")}
    :answers {"where are ramis gloves" glove-place
              "where is the red card" red-place
              "where is the blue card" blue-place
              "what did fia promise" promise-state
              "what is the rule" rule-state
              "what is the score" score-state
              "where is the wind strip" strip-place}
    :village v))

(setv common
  #("ask fia about the count"
    "slide red card back to the board"
    "tap red card twice"
    "recall the promise with fia"
    "weigh the rules with rami"))

(setv walkthroughs
  {"landing-end"
    (+ common #("choose the landing rule with fia"
                "send red card into its square"
                "ask fia to land her card"
                "finish the landing round with beni"))
   "steady-end"
    (+ common #("choose steady beats with rami"
                "ask rami to lend the gloves"
                "ask fia to set the gloves on the tray"
                "guide red card for two beats"
                "ask fia to try the steady turn"
                "finish the steady round with rami"))})

(setv optional-walkthroughs
  {"landing-end"
    (+ common #("ask beni about the bounce"
                "ask rami about the wool"
                "ask fia what she wants"
                "ask beni about the old score"
                "lay wind strip across the board"
                "ask fia about the final round"
                "choose the landing rule with fia"
                "send red card into its square"
                "ask fia to land her card"
                "finish the landing round with beni"))
   "steady-end"
    (+ common #("ask beni about the bounce"
                "ask rami about the wool"
                "ask fia what she wants"
                "ask beni about the old score"
                "lay wind strip across the board"
                "ask fia about the final round"
                "choose steady beats with rami"
                "ask rami to lend the gloves"
                "ask fia to set the gloves on the tray"
                "guide red card for two beats"
                "ask fia to try the steady turn"
                "finish the steady round with rami"))})
