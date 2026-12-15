"An audible round outside the tool loan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bench (v.fact "birch-tool-loan-marking-bench")
      street (v.fact "kite-rise")
      road (v.fact "birch-walk")
      loan (v.fact "birch-tool-loan")
      tess (v.fact "tess-lark")
      noel (v.fact "noel-kim")
      rim "birch-round-rim"
      board "birch-round-board"
      tile "birch-round-tile"
      tray "birch-round-tray"
      tin "birch-round-tin"
      lid "birch-round-lid")

(assert (and (= (get bench.fields "access") "staff")
             (= (get loan.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (bench.attribute "use") "sweep")
             (= (bench.one "building") loan.id)))
(assert (loan.allowed? "manage" tess.id))
(assert (and (= (get tess.fields "pronouns") "she")
             (= (get noel.fields "pronouns") "he")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("birch-tool-loan-marking-bench" "kite-rise"
                     "birch-tool-loan" "tess-lark" "noel-kim" "birch-walk"))

(defn tile-place [w]
  (if (and (= (.get w.positions tile) tin)
           (= (.get w.positions lid) tin))
    "The blue tile is in the tin, under the lid. It is hidden from view."
    (at-item w tile)))

(defn listener [w]
  (cond
    (or (in "show-tray" w.story) (in "show-tin" w.story))
      "The listening part of this round is over. Tess has turned back."
    (in "change-roles" w.story)
      "Tess is facing away and listening. Noel makes the signals."
    True
      "Noel is facing away and listening. Tess makes the signals."))

(defn tess-view [w]
  (cond
    (in "show-tray" w.story)
      "Tess has turned back. She can see the blue tile on the tray."
    (in "show-tin" w.story)
      "Tess has turned back. She can see the closed tin, but not the tile inside."
    (in "change-roles" w.story)
      "Tess is facing away. She cannot see what happens to the tile."
    (in "settle-tile" w.story)
      "Tess is watching and can see the tile on the board."
    True
      "Tess is watching and can see the tile on the rim."))

(defn signal-state [w]
  (cond
    (in "signal-tin" w.story)
      "Noel gave two taps: the tile was covered."
    (in "signal-tray" w.story)
      "Noel gave one tap: the tile was in the open."
    (in "test-signal" w.story)
      "Tess gave one tap after the tile was moved onto the board."
    (in "agree-signal" w.story)
      "One tap means the tile is in the open. Two mean it is covered. Tess has not tested the signal yet."
    True
      "They have not agreed on a tap signal yet."))

(defn choice-state [w]
  (cond
    (in "cover-tin" w.story)
      "The tile is in the tin with the lid on."
    (in "move-tin" w.story)
      "The tile is in the open tin. The lid is still on the board."
    (in "choose-tin" w.story)
      "The tin has been chosen, but the tile has not been moved there."
    (in "move-tray" w.story)
      "The tile is on the tray."
    (in "choose-tray" w.story)
      "The tray has been chosen, but the tile has not been moved there."
    True
      "No place has been chosen for the second part of the round."))

(defn first-sound [w]
  (cond
    (in "explain-scrape" w.story)
      "Noel first counted a scrape as a tap. Tess said it was her sleeve on the board."
    (in "hear-count" w.story)
      "Noel counted one tap. Tess has not yet told him what made the sound."
    True
      "Noel is listening for the first sound."))

(setv story-type
  (connected-story
    "Tess and Noel's Scrape and Tap"
    street.id
    "‘One!’ Noel says, just as a blue tile slips to the edge of a little board. Tess catches the board against her coat. Noel is facing away; he heard a sound but did not see what made it. Outside Birch Tool Loan, the three of you are in the middle of a round that started beside the Marking Bench."
    "Help Tess and Noel find a sound they can use, then change their roles halfway through the round."
    {"tray-end" #("tile-on-tray"
                   "The blue tile stays in the open on the tray.")
     "tin-end" #("tile-in-tin"
                  "The blue tile stays inside the closed tin.")}
    #(
      (Beat "hear-count" "hear-count" noel.id
        "‘One,’ Noel says again, with a quick smile. He keeps his face toward the street, away from the board. ‘That was the tap, wasn't it?’ Tess holds up a finger to you, but doesn't move the tile. A boot passes on the pavement. Noel hears that too, and his smile gets smaller. He waits for Tess to answer."
        "Noel counted a sound as one tap."
        :pattern "listen to ?thing count")

      (Beat "explain-scrape" "explain-scrape" tess.id
        "‘Not a tap,’ Tess says. ‘My sleeve went across the board when I caught it.’ She shows you the cuff that brushed the wood. Noel turns his head a little, then stops before he can see the tile. ‘I was sure,’ he says. ‘That's the trouble,’ Tess replies gently. The blue tile is still balanced on the rim."
        "Tess identified the sound Noel thought was a tap."
        :after #("hear-count")
        :pattern "ask ?thing about the scrape")

      (Beat "settle-tile" "settle-tile" tile
        "You slide the blue tile off the narrow rim and onto the board. It gives a small, dry scrape. Noel hears it and waits instead of counting. ‘Better,’ Tess says. ‘That was a move, not the signal.’ The tile lies in the open beside the tin lid. Tess keeps the board steady while you lift your hand away."
        "The visitor moved the tile from the rim onto the board."
        :after #("explain-scrape")
        :reveal #(#(tile board))
        :pattern "slide ?thing to the board")

      (Beat "agree-signal" "agree-signal" tess.id
        "Tess taps a finger against her own palm, too softly to count as a signal. ‘One clear tap for the tile in the open. Two for the tile covered.’ Noel asks her to wait until a move is finished before tapping. ‘Then I won't have to guess whether a scrape is part of the count.’ She nods. The tile stays where it is."
        "Tess and Noel agreed on a signal after each move."
        :after #("settle-tile")
        :pattern "agree the signal with ?thing")

      (Beat "test-signal" "test-signal" board
        "Tess gives the board one clear tap with a knuckle. Noel waits a moment for a second, then says, ‘One. The tile is in the open.’ He still hasn't turned to look. Tess smiles at you and says, ‘Yes.’ The tap is sharper than her sleeve's scrape. Nothing on the board moves, and Noel keeps his place for the last moment of his turn."
        "Noel heard one tap and named the open tile."
        :after #("agree-signal")
        :pattern "test the tap on ?thing")

      (Beat "change-roles" "change-roles" noel.id
        "‘Halfway,’ Noel says. He turns back toward the board and points out the tile to Tess before she turns her back. Now she will listen, and he will make the taps. You will move the tile. Tess folds her arms so her sleeves won't brush the board again. ‘Give me time after the first tap,’ she says. ‘I want to hear the second if there is one.’"
        "Noel became the signal maker and Tess became the listener."
        :after #("test-signal")
        :pattern "change places with ?thing")

      (Beat "offer-places" "offer-places" noel.id
        "Noel points to a shallow tray and a small tin beside the board. ‘We could leave it in the open on the tray, or put it in the tin and cover it.’ He keeps his voice down, but Tess hears the two possible places. She doesn't turn. The blue tile remains on the board; Noel asks you to choose before your hand goes near it."
        "Noel offered the tray and the covered tin."
        :after #("change-roles")
        :pattern "consider the places with ?thing")

      (Beat "choose-tray" "choose-tray" noel.id
        "You point to the tray. Noel looks at it, then at the tile. ‘All right. Open, but in a different place.’ Tess hears him speak, though he doesn't say which place you chose. She keeps facing away. Your choice has not moved anything: the blue tile is still on the board, and the tray is clear."
        "The visitor chose the tray without moving the tile."
        :after #("offer-places")
        :group "round-place"
        :pattern "choose the tray with ?thing")

      (Beat "move-tray" "move-tray" tile
        "You lift the blue tile from the board and set it on the shallow tray. It makes a little click against the bottom. Noel waits until your hand is clear. Tess tips her head at the sound but says nothing; a click made by the move isn't the tap she is waiting for. The tile is visible on the tray."
        "The visitor moved the tile from the board onto the tray."
        :after #("choose-tray")
        :reveal #(#(tile tray))
        :pattern "slide ?thing to the tray")

      (Beat "signal-tray" "signal-tray" noel.id
        "Noel taps the board once. Tess waits through the sound of a passing step, then says, ‘In the open.’ ‘Yes,’ Noel says, and keeps his hand still. Tess laughs. ‘I nearly said the board. You didn't promise to tell me where, only whether I could see it if I turned.’ The blue tile remains on the tray while she waits for the end of her turn."
        "Noel signaled once and Tess identified the tile as open."
        :after #("move-tray")
        :pattern "sound the open signal with ?thing")

      (Beat "show-tray" "show-tray" tess.id
        "‘Turn now,’ you say. Tess turns and finds the blue tile on the tray rather than on the board. She reaches toward it, then leaves it where it is. ‘I heard the click as well as the tap, but I couldn't tell what the click struck.’ Noel points to the tray's hard bottom. Tess gives it a light tap of her own."
        "Tess turned and saw the tile on the tray."
        :after #("signal-tray")
        :pattern "show the open result to ?thing")

      (Beat "tray-end" "tray-end" tess.id
        "Tess leaves the tile on the tray and rests her hands on the board. ‘Next time I want to make the taps,’ she says. Noel grins. ‘Then I'll have to wait for the second one again.’ The scrape of Tess's cuff comes back as a small joke between them. On the tray, the blue tile catches the soft afternoon light."
        "Tess and Noel finished with the tile visible on the tray."
        :after #("show-tray")
        :pattern "finish the open round with ?thing")

      (Beat "choose-tin" "choose-tin" noel.id
        "You point to the tin. Noel looks from it to the lid on the board. ‘A covered one, then,’ he says quietly to you. Tess hears his voice but cannot see your hand. She stays facing away. The choice hasn't moved the tile or the lid; the blue tile is still on the board, and the tin is open."
        "The visitor chose the tin without moving the tile."
        :after #("offer-places")
        :group "round-place"
        :pattern "choose the tin with ?thing")

      (Beat "move-tin" "move-tin" tile
        "You lift the blue tile from the board and lower it into the tin. It lands with a bright little clink. Tess turns her head toward the sound, but not far enough to see. ‘I'm waiting,’ she says. Noel holds his hand above the board. The tile is in the open tin; its lid is still beside the empty place on the board."
        "The visitor moved the tile from the board into the open tin."
        :after #("choose-tin")
        :reveal #(#(tile tin))
        :pattern "lower ?thing into the tin")

      (Beat "cover-tin" "cover-tin" lid
        "You lift the lid from the board and fit it onto the tin. It gives a soft click. The blue tile disappears underneath; you know where it is because you put it there. Noel watches the lid settle and then draws his hand back, ready to tap. Tess waits with her back turned. She has heard two different little sounds, but neither was the signal."
        "The visitor covered the tin and hid the tile."
        :after #("move-tin")
        :reveal #(#(lid tin))
        :pattern "cover the tin with ?thing")

      (Beat "signal-tin" "signal-tin" noel.id
        "Noel taps the board twice, with a little space between the taps. Tess waits, then says, ‘Covered. I think it's in the tin.’ Noel smiles but doesn't answer the second part. ‘You heard the lid too, perhaps,’ he says. ‘Perhaps,’ Tess replies. ‘The two taps told me covered. The rest is my guess.’ The lid stays on the tin."
        "Noel signaled twice and Tess identified the tile as covered."
        :after #("cover-tin")
        :pattern "sound the covered signal with ?thing")

      (Beat "show-tin" "show-tin" tess.id
        "You ask Tess to turn. She sees the lid on the tin but cannot see through it. ‘That's where I think it is,’ she says. You tell her you put the tile inside before fitting the lid. She touches the top without opening it. ‘The signal told me less than my guess did. This time my guess was right.’"
        "Tess saw the closed tin and heard where the tile had been placed."
        :after #("signal-tin")
        :pattern "show the covered result to ?thing")

      (Beat "tin-end" "tin-end" noel.id
        "Noel leaves the lid on the tin. ‘I'd like another round with a different sound for the lid,’ he says. Tess taps the board once and he laughs. ‘Not that one. I know that one already.’ The blue tile stays out of sight inside the tin, and the empty tray rests beside it in the afternoon light."
        "Tess and Noel finished with the tile under the lid."
        :after #("show-tin")
        :pattern "finish the covered round with ?thing")

      (Beat "why-listen" "why-listen" noel.id
        "Noel tells you why he agreed to face away at the start. ‘I wanted to see if I could follow without watching every hand. Then I heard that scrape and answered too soon.’ He makes a short sound between a laugh and a sigh. ‘I wasn't trying to be quick. I thought I knew.’ His quiet voice is easy to hear when he stops talking."
        "Noel explained his early mistake."
        :after #("explain-scrape")
        :pattern "ask ?thing why he listened")

      (Beat "bench-story" "bench-story" tess.id
        "Tess points toward the tool loan. ‘I was at the Marking Bench to sweep. The bench is inside, so we brought this little round out here rather than ask you in.’ She manages the building, and she knows the sound of a brush there. ‘A sleeve on a board is another matter,’ she adds. ‘I didn't know I'd made that noise until Noel counted it.’"
        "Tess described bringing the round outside from the staff bench."
        :after #("explain-scrape")
        :pattern "ask ?thing about the bench")

      (Beat "feel-edge" "feel-edge" board
        "You trace the edge of the board with a fingertip and find a tiny notch. It catches your nail with almost no sound. Tess says the board has been knocked about, but the flat part still takes a good clear tap. Noel tries the edge with a finger too. Neither of you moves the tile or makes a signal while you feel it."
        "The visitor found a notch in the board's edge."
        :after #("change-roles")
        :pattern "trace the edge of ?thing")
    )
    :rooms [street.id road.id loan.id bench.id]
    :closed [loan.id bench.id]
    :cast {tess.id street.id noel.id street.id}
    :props {rim street.id board street.id tile rim tray street.id
            tin street.id lid board}
    :local {
      rim (Entity "feature" "the narrow rim" #("rim")
            "A narrow wooden rim beside the board.")
      board (Entity "feature" "the small board" #("board")
              "A small wooden board with a flat top and an edge with notches.")
      tile (Entity "feature" "the blue tile" #("tile")
             "A small blue tile used in this round.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray with a hard bottom.")
      tin (Entity "feature" "the small tin" #("tin")
            "A small tin with room for the blue tile.")
      lid (Entity "feature" "the tin lid" #("lid")
            "A lid that fits the small tin.")}
    :fixtures [rim board tile tray tin lid]
    :open-holders {rim "on" board "on" tray "on" tin "in"}
    :holder-covers {tin lid}
    :aliases {tess.id #("tess") noel.id #("noel")}
    :answers {
      "where is the blue tile" tile-place
      "who is listening" listener
      "what can tess see" tess-view
      "what is the tap signal" signal-state
      "what has been chosen" choice-state
      "what was the first sound" first-sound
      "where is the tin lid" (fn [w] (at-item w lid))}
    :village v))

(setv common #(
  "listen to noel count"
  "what was the first sound"
  "ask tess about the scrape"
  "what was the first sound"
  "where is the blue tile"
  "slide blue tile to the board"
  "where is the blue tile"
  "agree the signal with tess"
  "what is the tap signal"
  "test the tap on board"
  "what is the tap signal"
  "who is listening"
  "change places with noel"
  "who is listening"
  "consider the places with noel"))

(setv walkthroughs
  {"tray-end" (+ common #(
     "where is the blue tile"
     "choose the tray with noel"
     "what has been chosen"
     "where is the blue tile"
     "slide blue tile to the tray"
     "where is the blue tile"
     "sound the open signal with noel"
     "what can tess see"
     "show the open result to tess"
     "what can tess see"
     "finish the open round with tess"))
   "tin-end" (+ common #(
     "where is the blue tile"
     "choose the tin with noel"
     "what has been chosen"
     "where is the blue tile"
     "lower blue tile into the tin"
     "where is the blue tile"
     "where is the tin lid"
     "cover the tin with lid"
     "where is the blue tile"
     "where is the tin lid"
     "sound the covered signal with noel"
     "what can tess see"
     "show the covered result to tess"
     "what can tess see"
     "finish the covered round with noel"))})

(setv optional-walkthroughs
  {"tray-end" (+ common #(
     "ask noel why he listened"
     "ask tess about the bench"
     "trace the edge of board"
     "choose the tray with noel"
     "slide blue tile to the tray"
     "sound the open signal with noel"
     "show the open result to tess"
     "finish the open round with tess"))
   "tin-end" (+ common #(
     "choose the tin with noel"
     "lower blue tile into the tin"
     "cover the tin with lid"
     "sound the covered signal with noel"
     "show the covered result to tess"
     "ask noel why he listened"
     "ask tess about the bench"
     "trace the edge of board"
     "finish the covered round with noel"))})
