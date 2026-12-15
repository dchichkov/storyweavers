"A game with an oval middle."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "dovecote-pantry-service-door-location-marker")
      pantry (v.fact "dovecote-pantry")
      door (v.fact "dovecote-pantry-service-door")
      street (v.fact "stone-arch")
      row (v.fact "pear-tree-row")
      anna (v.fact "anna-yu")
      billy (v.fact "billy-dean")
      cora (v.fact "cora-yu")
      board "oval-game-board"
      card "oval-game-card"
      tray "oval-game-tray"
      stone "oval-game-stone")

(assert (= (marker.one "owner") pantry.id))
(assert (and (= (marker.one "kept-at") door.id)
             (= (marker.attribute "base") "wood")
             (marker.allowed? "shift" anna.id)))
(assert (and (= (get pantry.fields "access") "staff")
             (= (get door.fields "access") "staff")))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")
             (= (get cora.fields "pronouns") "she")
             (in anna.id (billy.targets "neighbor"))))
(assert (and (in row.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("dovecote-pantry-service-door-location-marker"
                     "dovecote-pantry" "dovecote-pantry-service-door"
                     "stone-arch" "pear-tree-row" "anna-yu"
                     "billy-dean" "cora-yu"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) door.id)
    "The Service Door location marker is on its shelf inside the Service Door."
    (at-item w marker.id)))

(defn card-place [w] (at-item w card))
(defn stone-place [w] (at-item w stone))

(defn middle-state [w]
  (cond
    (in "old-stone" w.story)
      "The stone is on the card, between its two circles. Billy can play the middle he remembers."
    (in "new-stone" w.story)
      "The stone is on the board beside the card. Cora can play her new outside turn."
    (in "old-choice" w.story)
      "Billy chose to try his remembered middle. The stone has not been set there yet."
    (in "new-choice" w.story)
      "Cora chose a new outside turn. The stone has not been set beside the card yet."
    (in "ideas" w.story)
      "Billy has a possible old middle, and Cora has an idea for a new turn. Neither has been chosen."
    True
      "Billy remembers the two ends of the game, but not what came between them."))

(defn marker-plan [w]
  (cond
    (or (in "old-end" w.story) (in "new-end" w.story))
      "Anna has returned the pantry marker to its shelf."
    (in "display-marker" w.story)
      "Anna set the marker on the tray for the game. She intends to return it afterward."
    (in "fetch-marker" w.story)
      "Anna brought the marker out and has it in her hand."
    (in "permission" w.story)
      "Anna agreed to bring the marker out herself and return it afterward."
    True
      "The marker belongs to the pantry. Anna has not yet agreed to bring it out."))

(defn mistake-state [w]
  (cond
    (in "fold" w.story)
      "Cora first took the fold for an end. Billy showed her a circle on each side of it."
    (in "mistake" w.story)
      "Cora called the fold an end; Billy has not yet shown her what is on its other side."
    True
      "Cora has not yet tried to read the fold."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "Billy played a middle he remembers. The stone remains on the card."
    (in "new-end" w.story)
      "Cora made a new outside turn. The stone remains on the board beside the card."
    (in "old-play" w.story)
      "Billy has tried his remembered middle, but the game has not finished."
    (in "new-play" w.story)
      "Cora has tried her new outside turn, but the game has not finished."
    (in "listen" w.story)
      "Billy remembers how the game began and ended, but the middle is uncertain."
    True
      "Billy has a card for a game whose middle he cannot remember."))

(setv story-type
  (connected-story
    "Billy's Oval Middle"
    street.id
    "A card slips from the hand of Billy Dean and lands on Stone Arch. Two circles face up, one on either side of a fold. ‘That's the beginning and the end,’ Billy says. ‘The bit between them has gone clean out of my head.’ Cora Yu catches the card with her boot before it can slide farther. Anna Yu looks from the fold to the pantry. ‘I may have something with that shape,’ she says."
    "Help Billy and Cora make a middle for the game."
    {"old-end" #("remembered-middle" "The stone stays between the circles on Billy's card.")
     "new-end" #("outside-turn" "The stone stays beside the card on the board.")}
    #((Beat "listen" "hear-game" billy.id
        "Billy bends to lift the edge of the card, then lets Cora keep her boot beside it. ‘I used to play this with a stone,’ he says in his low voice. ‘Start at one circle, finish at the other. I know there was a turn in the middle.’ He gives the fold a doubtful look. ‘I can't remember what it asked us to do.’"
        "Billy remembers the ends but not the middle."
        :pattern "hear the game from ?thing")
      (Beat "pin" "fix-card" billy.id
        "You lift the card and set it on Billy's small board, tucking one corner under its wooden edge. The card stays open instead of sliding over the paving. Cora takes her boot away and tries blowing on the free corner; it lifts, but the card holds. ‘Good,’ says Billy. ‘Now I can look at it without having to run after it.’"
        "The visitor fixed the card on the board."
        :after #("listen") :reveal #(#(card board))
        :pattern "fix the card with ?thing")
      (Beat "mistake" "guess-fold" cora.id
        "Cora points to the fold. ‘That's the end. Look, the card stops there.’ She puts a finger on the crease and starts to tell Billy he has won already. He smiles, but doesn't move the card. ‘Does it stop,’ he asks, ‘or does it go on over your finger?’ Cora lifts her hand and looks again."
        "Cora thought the fold was an end."
        :after #("pin") :pattern "guess the fold with ?thing")
      (Beat "fold" "follow-fold" billy.id
        "You follow the fold with Billy, then point across it. A second circle sits on the other side, as clear as the first. Cora's face warms. ‘Oh. I made the game very short.’ Billy laughs. ‘You saved me a great deal of thinking.’ The crease is between the circles, not an end; it might still have something to do with the missing turn."
        "The visitor showed Cora the circle beyond the fold."
        :after #("mistake") :pattern "follow the fold with ?thing")
      (Beat "permission" "ask-oval" anna.id
        "Anna says the pantry has a small cream wooden marker, kept on a high shelf at the Service Door. Its oval shape reminds her of the fold. ‘It belongs to the pantry, not to me,’ she says. ‘I can bring it out for a little while, then put it back. You can look at it here; I'll do the moving.’ Billy nods."
        "Anna agreed to bring out and return the pantry marker."
        :after #("fold") :pattern "ask ?thing about the oval")
      (Beat "fetch-marker" "invite-marker" anna.id
        "Anna goes inside and comes back with the marker in her hand. Its wood has a soft cream face and a gray edge; there is no picture or writing on either side. She holds it up for Billy and Cora. ‘It marks a place at the Service Door,’ she says. ‘Today we can also see whether its shape helps you remember.’"
        "Anna brought the marker from its shelf and holds it."
        :after #("permission") :reveal #(#(marker.id anna.id))
        :pattern "invite ?thing to bring the marker")
      (Beat "display-marker" "set-marker" anna.id
        "Anna sets the marker on the little tray beside the board. In the soft light, its round edge looks almost like the line Billy has made with his finger over the fold. Cora leans close but keeps her hands on the board. ‘It hasn't got a word on it,’ she says. ‘No,’ says Anna. ‘The shape is what I thought might help.’"
        "Anna set the marker on the tray."
        :after #("fetch-marker") :reveal #(#(marker.id tray))
        :pattern "set the marker out with ?thing")
      (Beat "stone" "offer-stone" cora.id
        "Cora brings a little stone from her pocket and sets it on the tray. ‘Mine can be the player,’ she says. It is round enough to roll, but one flat side keeps it still. Billy brings his eye close to the card. ‘That's like the one I used,’ he says, then adds, ‘Or perhaps every small stone looks like it today.’"
        "Cora offered her stone and placed it on the tray."
        :after #("display-marker") :reveal #(#(stone tray))
        :pattern "offer a stone with ?thing")
      (Beat "compare" "compare-ends" billy.id
        "You point from one circle to the other, then trace an oval in the air above the fold. Billy follows your finger. ‘A round turn,’ he says. ‘I think the stone waited in the middle while we named something round.’ Cora tries the word ‘moon’ and then ‘bun’. Billy smiles at the second one. ‘That sounds like a game I would have liked.’"
        "The oval helped Billy suggest a remembered turn."
        :after #("stone") :pattern "compare the ends with ?thing")
      (Beat "ideas" "invite-ideas" billy.id
        "Billy wants to try the middle he almost remembers: set the stone between the circles and name something round. Cora wants the stone to wait outside the card while someone names a thing that can roll. ‘A bun can do both,’ she says. Anna taps the tray beside the marker. ‘Let's pick one and see what happens. We can leave the other idea for another game.’"
        "Billy and Cora offered different middles."
        :after #("compare") :pattern "invite ideas from ?thing")
      (Beat "old-choice" "choose-memory" billy.id
        "Billy looks at the crease for a moment. ‘Let's try the one I think I remember,’ he says. Cora agrees, though she keeps her rolling idea ready for another time. The stone is still on the tray; nobody has moved it as part of the choice. Billy points between the circles and asks you to set it there when you are ready."
        "Billy chose his remembered middle; the stone remains on the tray."
        :after #("ideas") :group "middle-choice"
        :pattern "choose the remembered turn with ?thing")
      (Beat "old-stone" "place-middle" billy.id
        "You lift Cora's stone from the tray and set its flat side on the card, between the two circles. Billy watches it settle across the fold. It doesn't roll. ‘That's the place,’ he says, and his voice is suddenly certain about that much. Cora puts a finger near the first circle. ‘Now do we have to name a very round thing?’"
        "The visitor placed the stone on the card."
        :after #("old-choice") :reveal #(#(stone card))
        :pattern "place the stone in the middle with ?thing")
      (Beat "old-play" "play-memory" billy.id
        "Billy names a moon. Cora names a bun, then laughs because she has used it twice. You name a pebble, and Billy points at Cora's stone. ‘That one counts, even if it isn't quite round.’ He moves his finger from the first circle past the stone to the second. ‘I remember waiting there. The words may have been different, but the waiting feels right.’"
        "Billy tried the remembered turn and recalled waiting."
        :after #("old-stone") :pattern "play the remembered turn with ?thing")
      (Beat "old-end" "finish-memory" billy.id
        "Anna picks up the pantry marker and takes it back to its shelf inside the Service Door. The stone stays on the card, so Billy can show the waiting place without asking anyone to remember it. Cora traces the two circles without touching the stone. Billy looks at the fold and says quietly, ‘I hope the bun remembers the rest.’"
        "Anna returned the marker; the stone remains on the card."
        :after #("old-play") :reveal #(#(marker.id door.id))
        :pattern "finish the remembered game with ?thing")
      (Beat "new-choice" "choose-outside" cora.id
        "Cora asks to try her new turn instead. ‘The stone can wait outside while we think of something that rolls,’ she says. Billy is willing to leave his old middle uncertain for now. The stone is still on the tray; the choice has not moved it. Cora points to an open patch of board beside the card, leaving both circles clear."
        "Cora chose an outside turn; the stone remains on the tray."
        :after #("ideas") :group "middle-choice"
        :pattern "choose the outside turn with ?thing")
      (Beat "new-stone" "place-outside" cora.id
        "You lift Cora's stone from the tray and set it on the board beside the card. Its flat side catches, then it tips onto its round edge and rolls a little. Cora stops it with one finger before it reaches the wooden edge. ‘Even the player wants a turn,’ she says. The stone rests beside the card, not between the circles."
        "The visitor placed the stone beside the card."
        :after #("new-choice") :reveal #(#(stone board))
        :pattern "place the stone outside with ?thing")
      (Beat "new-play" "play-outside" cora.id
        "Cora names a wheel. Billy names a stone, and Cora gives his stone a small tap; it rolls against her finger and stops on the board. You name a bun, and all three of you look at one another. ‘That still counts,’ Cora says. She moves her finger from the first circle to the second while the stone waits outside."
        "Cora tried the new turn with the stone beside the card."
        :after #("new-stone") :pattern "play the outside turn with ?thing")
      (Beat "new-end" "finish-outside" billy.id
        "Anna picks up the pantry marker and takes it back to its shelf inside the Service Door. Cora leaves her stone beside the card to show where the new turn starts. Billy studies the two circles and the space outside them. ‘Your game has a good middle,’ he tells her. Then he adds quietly, ‘The bun is doing very well too.’"
        "Anna returned the marker; the stone remains beside the card."
        :after #("new-play") :reveal #(#(marker.id door.id))
        :pattern "finish the outside game with ?thing")
      (Beat "card-story" "ask-card" billy.id
        "Billy says he made the two circles himself, but cannot say when he folded the card. ‘I carried it in my pocket, and things in my pocket have a way of folding,’ he says. The circles were meant to show where a turn began and ended. He never wrote the missing words down, which is why he is glad Cora stopped the card."
        "Billy described making the card and carrying it."
        :after #("pin") :pattern "ask ?thing about the card")
      (Beat "stone-story" "ask-stone" cora.id
        "Cora says she found the little stone and put it in her pocket because one side was flat. ‘I thought it could be a tiny table,’ she says. Billy asks what would sit at a tiny table. ‘A very small bun,’ she says. She doesn't need the stone back yet; she likes seeing what it can do in a game."
        "Cora explained why she carries the stone."
        :after #("stone") :pattern "ask ?thing about the stone")
      (Beat "marker-story" "ask-marker" anna.id
        "Anna says she noticed the oval shape when she was at the pantry. The marker itself has no picture and no word on its face; its place at the Service Door gives it its use there. ‘I thought the shape might give Billy an idea,’ she says. ‘I didn't know whether it would. A shape can remind one person and not another.’"
        "Anna explained why she thought of the marker."
        :after #("display-marker") :pattern "ask ?thing about the marker")
      (Beat "first-game" "ask-first" billy.id
        "Billy says he remembers the two circles better than the words that went with them. ‘I can see my finger going from here to there,’ he says, pointing without moving the card. ‘The middle comes and goes.’ He is pleased the oval gave him an idea, but he won't say that every word of the old game has come back."
        "Billy distinguished his clear memory from his uncertain one."
        :after #("compare") :pattern "ask ?thing about the first game"))
    :rooms [street.id row.id pantry.id door.id]
    :closed [pantry.id door.id]
    :cast {anna.id street.id billy.id street.id cora.id street.id}
    :props {marker.id door.id board street.id card street.id
            tray street.id stone cora.id}
    :local {board (Entity "feature" "the game board" #("board")
                    "Billy's small wooden board has an edge that can hold a card.")
            card (Entity "feature" "the game card" #("card")
                   "A card has two circles, with a fold between them.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A little tray stands beside the game board.")
            stone (Entity "feature" "Cora's little stone" #("stone")
                    "The little stone has one flat side. Cora brought it for the game.")}
    :fixtures [marker.id board card tray stone]
    :open-holders {board "on" card "on" tray "on"}
    :aliases {anna.id #("anna") billy.id #("billy") cora.id #("cora")
              marker.id #("marker" "location marker")}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "where is the stone" stone-place
              "what is the middle" middle-state
              "what did anna agree" marker-plan
              "what did cora mistake" mistake-state
              "what game are they playing" game-state}
    :village v))

(setv common
  #("hear the game from billy"
    "fix the card with billy"
    "guess the fold with cora"
    "follow the fold with billy"
    "ask anna about the oval"
    "invite anna to bring the marker"
    "set the marker out with anna"
    "offer a stone with cora"
    "compare the ends with billy"
    "invite ideas from billy"))

(setv walkthroughs
  {"old-end"
    (+ common #("choose the remembered turn with billy"
                "place the stone in the middle with billy"
                "play the remembered turn with billy"
                "finish the remembered game with billy"))
   "new-end"
    (+ common #("choose the outside turn with cora"
                "place the stone outside with cora"
                "play the outside turn with cora"
                "finish the outside game with billy"))})

(setv optional-walkthroughs
  {"old-end"
    (+ common #("ask billy about the card"
                "ask cora about the stone"
                "ask anna about the marker"
                "ask billy about the first game"
                "go to pear tree row"
                "go to stone arch"
                "choose the remembered turn with billy"
                "place the stone in the middle with billy"
                "play the remembered turn with billy"
                "finish the remembered game with billy"))
   "new-end"
    (+ common #("ask billy about the card"
                "ask cora about the stone"
                "ask anna about the marker"
                "ask billy about the first game"
                "choose the outside turn with cora"
                "place the stone outside with cora"
                "play the outside turn with cora"
                "finish the outside game with billy"))})
