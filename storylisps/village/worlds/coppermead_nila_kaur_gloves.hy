"An interrupted turn on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "nila-kaur-gloves")
      nila (v.fact "nila-kaur")
      mira (v.fact "mira-kaur")
      home (v.fact "coppermead-21-copper-way")
      street (v.fact "copper-way")
      tray "kaur-turn-tray"
      card "kaur-turn-card"
      center "kaur-turn-center"
      near "kaur-turn-near"
      far "kaur-turn-far"
      pebble "kaur-turn-pebble")

(assert (and (= (gloves.one "owner") nila.id)
             (= (gloves.attribute "base") "wool")))
(assert (gloves.allowed? "shift" nila.id))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get nila.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (in "bell-green" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("nila-kaur-gloves" "nila-kaur" "mira-kaur"
                     "coppermead-21-copper-way" "copper-way"))

(defn game-places [w]
  (+ (at-item w card) " " (at-item w pebble) " " (at-item w gloves.id)))

(defn turn-state [w]
  (cond
    (or (in "near-place" w.story) (in "far-place" w.story))
    "Mira has placed the pebble. Nila gets the next turn."
    (in "agree-turn" w.story)
    "It was Mira's turn when the card slipped. She has not placed the pebble yet."
    (in "mira-memory" w.story)
    "Mira remembers reaching for the pebble. Nila has not yet agreed whose turn it was."
    True
    "The players have not yet worked out whose turn was interrupted."))

(defn choice-state [w]
  (cond
    (in "near-place" w.story) "Mira chose the near square, and the pebble is there."
    (in "far-place" w.story) "Mira chose the far square, and the pebble is there."
    (in "near-choice" w.story) "Mira chose the near square. The pebble has not been moved there yet."
    (in "far-choice" w.story) "Mira chose the far square. The pebble has not been moved there yet."
    (in "invite-choice" w.story) "Mira can choose either square; she has not chosen yet."
    True "Mira has not been asked to choose a square yet."))

(defn glove-state [w]
  (cond
    (in "far-gloves" w.story)
    "Nila put her gloves on the tray so she could use her fingers for her next turn."
    True
    "Nila has her blue wool gloves. She brought them out from their hook at home."))

(defn card-state [w]
  (if (in "steady-card" w.story)
    "The card is on the tray. Its three marked places can be seen."
    "The card is on the pavement, with the pebble back at its center."))

(defn first-idea [w]
  (if (in "try-restart" w.story)
    "You tried to start the game again. Mira stopped the restart because her turn might be lost."
    "No one has tried to start the game again yet."))

(setv story-type
 (connected-story
  "Nila's Gloves and the Slipping Card" street.id
  "A card slides across the pavement outside 21 Copper Way. Nila catches a pebble and sets it in the center of the card, but Mira says, ‘That was my turn!’ Nila has her blue wool gloves in one hand. The two sisters look at the card, then at you. A shallow tray stands nearby; a breeze lifts one corner of the paper."
  "Find out whose turn was interrupted and let Mira decide where to place the pebble."
  {"near-end" #("near-square" "The pebble remains on the near square. Nila has her gloves for the next turn.")
   "far-end" #("far-square" "The pebble remains on the far square. Nila's gloves rest on the tray.")}
  #(
   (Beat "try-restart" "try-restart" nila.id
    "You reach toward the card and suggest starting again. ‘Wait,’ says Mira, putting her hand beside the pebble. ‘I don't want my turn to disappear.’ Nila stops you before the pebble moves. ‘I thought it was my turn next,’ she says, ‘but I was busy catching things. Let's find out first.’ The pebble stays in the center."
    "The proposed restart failed; the pebble stayed in place."
    :pattern "try a restart with ?thing")

   (Beat "steady-card" "steady-card" nila.id
    "Nila holds the shallow tray level while you lift the card onto it. The pebble moves with the paper, still in the center. Mira presses a corner until the breeze passes, then takes her hand away. ‘There,’ Nila says. ‘Now we can see the marks without chasing them.’ The tray and card stay outside on the pavement."
    "The visitor moved the card and its pebble onto the tray."
    :after #("try-restart") :reveal #(#(card tray))
    :pattern "steady the card with ?thing")

   (Beat "mira-memory" "mira-memory" mira.id
    "Mira points to the center of the card. ‘I had just picked up the pebble. I was going to choose a square, and then the card slid.’ She holds her finger above it, not quite touching. ‘I hadn't put it in either square.’ Nila looks at the two chalk marks. ‘I saw you reach,’ she says, ‘but I missed the rest.’"
    "Mira remembered picking up the pebble before the card slid."
    :after #("steady-card") :pattern "ask ?thing about her hand")

   (Beat "nila-memory" "nila-memory" nila.id
    "Nila lifts her blue gloves a little. ‘I had taken these off the hook at home. I was going to put them on when the card moved.’ She remembers catching the pebble and setting it in the center. ‘I thought Mira had finished with it. I didn't see her put it down; I just thought she had.’"
    "Nila remembered returning the pebble without seeing Mira finish."
    :after #("mira-memory") :pattern "ask ?thing about the catch")

   (Beat "trace-marks" "trace-marks" nila.id
    "You trace the three chalk places with a finger, without moving the pebble. Nila names the center and the two squares. Mira shows where her hand was when the paper slipped: above the center, on its way toward the squares. ‘That doesn't tell us which square I wanted,’ she says. ‘I hadn't decided that part yet.’"
    "The players compared Mira's remembered hand position with the marks."
    :after #("nila-memory") :pattern "trace the marks with ?thing")

   (Beat "agree-turn" "agree-turn" nila.id
    "Nila looks from Mira's hand to the center. ‘I put it back because I thought you'd finished. I was wrong about that.’ Mira's face clears. ‘I was still choosing.’ Nila gives a quick smile. ‘Then it's your turn, not mine.’ She keeps her gloves in her hand and waits for Mira, leaving the pebble where it is."
    "Nila accepted that Mira's turn was interrupted."
    :after #("trace-marks") :pattern "settle the turn with ?thing")

   (Beat "invite-choice" "invite-choice" mira.id
    "You ask Mira how she wants to continue. She studies the squares, one close to her and one farther away. ‘I still want to place it,’ she says. ‘The near square gives Nila a close next move. The far one makes her reach across.’ Nila gives her a doubtful look. ‘I'll manage either.’ Neither player moves the pebble while Mira thinks."
    "Mira was invited to choose where to finish her turn."
    :after #("agree-turn") :pattern "invite a choice from ?thing")

   (Beat "near-choice" "near-choice" mira.id
    "‘The near square,’ Mira says at last. ‘I want to see what Nila does with it close by.’ She points rather than reaching across the card. Nila holds the tray steady and watches the pebble in the center. Mira has made her choice, but the pebble is still where Nila put it after catching it."
    "Mira chose the near square without moving the pebble."
    :after #("invite-choice") :group "square-choice"
    :pattern "choose the near square with ?thing")

   (Beat "near-place" "near-place" mira.id
    "At Mira's request, you lift the pebble from the center and set it in the near square. It makes a small tap on the card. Mira leans close to see that it is within the chalk lines, then draws back. ‘That's my turn,’ she says. Nila lets go of the tray; the pebble stays on the near square."
    "The visitor placed the pebble in Mira's chosen near square."
    :after #("near-choice") :reveal #(#(pebble near))
    :pattern "place the near pebble for ?thing")

   (Beat "near-reply" "near-reply" nila.id
    "Nila brings her gloves against her coat and studies the near square. ‘That is close,’ she says. ‘I thought you'd make me reach.’ Mira laughs. ‘You said you'd manage either.’ Nila smiles and bends to look along the chalk line, but leaves the pebble alone. She wants a moment to think before she uses her own turn."
    "Nila considered the near placement without moving the pebble."
    :after #("near-place") :pattern "hear the near reply from ?thing")

   (Beat "near-end" "near-end" mira.id
    "Mira sits back on her heels. ‘I was nearly ready to let you start over,’ she tells you. ‘Then I'd have lost the bit I was thinking about.’ Nila holds up the gloves. ‘I'll keep these close while I decide.’ The breeze lifts the card's edge against the tray, but the pebble remains inside the near square."
    "Mira finished her turn at the near square."
    :after #("near-reply") :pattern "finish the near game with ?thing")

   (Beat "far-choice" "far-choice" mira.id
    "‘The far square,’ Mira says. She reaches over the tray to point at the chalk, then pulls her hand back. ‘I want to make you stretch, Nila.’ Nila gives her a bright look. ‘You do, do you?’ The pebble is still in the center; Mira's choice has not moved it. She asks you to place it for her."
    "Mira chose the far square without moving the pebble."
    :after #("invite-choice") :group "square-choice"
    :pattern "choose the far square with ?thing")

   (Beat "far-place" "far-place" mira.id
    "You lift the pebble from the center and place it in the far square, where Mira pointed. It taps the paper and settles just inside the chalk. Mira stretches out one finger to show Nila the distance, careful not to touch the pebble. ‘That's my turn,’ she says. Nila bends toward the far side of the tray."
    "The visitor placed the pebble in Mira's chosen far square."
    :after #("far-choice") :reveal #(#(pebble far))
    :pattern "place the far pebble for ?thing")

   (Beat "far-gloves" "far-gloves" nila.id
    "Nila reaches toward the far square with the gloves still in her hand. The wool brushes the edge of the card, and she stops before it can shift. ‘I need my fingers free for this,’ she says. She sets her gloves on an open part of the tray, away from the card. The pebble stays in Mira's square."
    "Nila moved her gloves onto the tray."
    :after #("far-place") :reveal #(#(gloves.id tray))
    :pattern "free the fingers with ?thing")

   (Beat "far-end" "far-end" mira.id
    "Mira watches Nila test her reach above the far square. ‘You can get there,’ she says. ‘I didn't say I couldn't,’ Nila answers, and both laugh. Nila leaves the pebble alone while she thinks about her turn. Her gloves lie on the tray beside the card, and Mira's pebble remains at the far end."
    "Mira finished her turn at the far square."
    :after #("far-gloves") :pattern "finish the far game with ?thing")

   (Beat "mira-sight" "mira-sight" mira.id
    "‘I saw the card slide before I saw Nila catch the pebble,’ Mira says. She shows you the quick reach she made, stopping her hand well above the paper. ‘For a moment I thought it would go right into the road.’ She remembers the reach and the slide; she does not pretend she saw what Nila was thinking."
    "Mira described what she saw when the card slid."
    :after #("mira-memory") :pattern "hear the slide from ?thing")

   (Beat "glove-story" "glove-story" nila.id
    "‘They're mine,’ Nila says when you ask about the blue gloves. ‘I brought them from their hook because my hands get cold.’ She turns one so you can see the gray trim. The wool is soft and the pair is small. ‘I can shift them myself. I just hadn't expected a game to need so much catching.’"
    "Nila described her gloves and why she brought them."
    :after #("try-restart") :pattern "ask ?thing about her gloves")

   (Beat "game-idea" "game-idea" mira.id
    "Mira explains the little game with her hands held apart. Each player takes a turn placing the pebble in one of the squares; the next player must reach it from the other side of the tray. ‘The fun is choosing where the other person has to reach,’ she says. ‘It isn't a race. I like having time to choose.’"
    "Mira explained the square game."
    :after #("invite-choice") :pattern "hear the game from ?thing")

   (Beat "nila-mistake" "nila-mistake" nila.id
    "‘I saw the pebble come off the card and caught it,’ Nila says. ‘I didn't see the part just before that. I filled it in with a guess.’ She rubs a chalk mark from her fingertip against her coat. ‘Mira remembered having the pebble in her hand. That was the part I needed to hear.’"
    "Nila separated what she saw from what she guessed."
    :after #("agree-turn") :pattern "ask ?thing about her guess")

   (Beat "mira-evidence" "mira-evidence" mira.id
    "Mira holds a finger over the center and then over each square. ‘I remember picking it up here,’ she says, pointing to the center. ‘I don't remember choosing either of these before the card slipped.’ She gives Nila a sideways look. ‘I might have chosen the far one anyway, but that isn't something I saw happen.’"
    "Mira distinguished her memory from a possible choice."
    :after #("trace-marks") :pattern "ask ?thing about the marks")

   (Beat "tray-test" "tray-test" tray
    "You tap the rim of the tray. It gives a low wooden sound and stays level on the pavement. The sisters listen. ‘That's better than the loose paper,’ Nila says. Mira presses the rim with one finger, then lets go. Neither of them treats the tray as part of a turn; they leave the game pieces alone."
    "The visitor tested the tray without moving the game pieces."
    :after #("steady-card") :pattern "tap the rim of ?thing")

   (Beat "next-turn" "next-turn" mira.id
    "‘After I place the pebble, Nila gets the next turn,’ Mira says. ‘She can take her time too.’ Nila nods. ‘Particularly if you make me reach across.’ Mira grins at that. She tells you she likes watching the other player think as much as making her own choice, because a pause can make the game more interesting."
    "Mira explained what follows her placement."
    :after #("invite-choice") :pattern "ask ?thing about the next turn")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {nila.id street.id mira.id street.id}
  :props {gloves.id nila.id tray street.id card street.id
          center card near card far card pebble center}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                       "A shallow wooden tray on the pavement.")
          card (Entity "feature" "the game card" #("card")
                       "A paper card with a center and two chalk squares.")
          center (Entity "feature" "the center mark" #("center")
                         "The center mark on the game card.")
          near (Entity "feature" "the near square" #("near square")
                       "A chalk square close to Mira's side of the card.")
          far (Entity "feature" "the far square" #("far square")
                      "A chalk square across the card from Mira.")
          pebble (Entity "feature" "the game pebble" #("pebble")
                         "A small, smooth pebble for the square game.")}
  :fixtures [gloves.id tray card center near far pebble]
  :open-holders {tray "on" card "on" center "on" near "on" far "on"}
  :aliases {nila.id #("nila") mira.id #("mira") gloves.id #("gloves")}
  :answers {"where are the game things" game-places
            "whose turn is it" turn-state
            "what did mira choose" choice-state
            "where are nilas gloves" glove-state
            "where is the card" card-state
            "what happened to the first idea" first-idea}
  :village v))

(setv q "where are the game things"
      common #("try a restart with nila"
               "where are the game things"
               "steady the card with nila"
               "where are the game things"
               "ask mira about her hand"
               "ask nila about the catch"
               "trace the marks with nila"
               "settle the turn with nila"
               "invite a choice from mira"))

(setv walkthroughs
 {"near-end"
  (+ common #("where are the game things"
              "choose the near square with mira"
              "where are the game things"
              "place the near pebble for mira"
              "where are the game things"
              "hear the near reply from nila"
              "finish the near game with mira"))
  "far-end"
  (+ common #("where are the game things"
              "choose the far square with mira"
              "where are the game things"
              "place the far pebble for mira"
              "where are the game things"
              "free the fingers with nila"
              "where are the game things"
              "finish the far game with mira"))})

(setv optional-walkthroughs
 {"near-end"
  (+ common #("hear the slide from mira"
              "ask nila about her gloves"
              "hear the game from mira"
              "ask nila about her guess"
              "ask mira about the marks"
              "tap the rim of tray"
              "ask mira about the next turn"
              "where are the game things"
              "choose the near square with mira"
              "where are the game things"
              "place the near pebble for mira"
              "where are the game things"
              "hear the near reply from nila"
              "finish the near game with mira"))
  "far-end"
  (+ common #("hear the slide from mira"
              "ask nila about her gloves"
              "hear the game from mira"
              "ask nila about her guess"
              "ask mira about the marks"
              "tap the rim of tray"
              "ask mira about the next turn"
              "where are the game things"
              "choose the far square with mira"
              "where are the game things"
              "place the far pebble for mira"
              "where are the game things"
              "free the fingers with nila"
              "where are the game things"
              "finish the far game with mira"))})
