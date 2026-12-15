"A red tin tips during a game on Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "celia-cruz-pocket-tin")
      celia (v.fact "celia-cruz")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn"))

(assert (and (= (get celia.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")))
(assert (= (tin.one "owner") celia.id))
(assert (and (tin.allowed? "shift" celia.id)
             (tin.allowed? "lend" celia.id)))
(assert (in turn.id (lane.targets "joins")))
(assert (and (= (get home.fields "access") "family")
             (= (tin.one "kept-at") home.id)
             (= (tin.attribute "base") "tin")))

(setv entry-room lane.id
      anchor-facts #("celia-cruz-pocket-tin" "celia-cruz" "bea-cruz"
                     "northmere-21-northmere-lane" "northmere-lane" "mirror-turn")
      mat "cruz-game-mat"
      card "cruz-game-card"
      blue "cruz-game-blue-disk"
      red "cruz-game-red-disk"
      strip "cruz-game-strip"
      square "cruz-game-square"
      tray "cruz-game-tray")

(defn turn-answer [w]
  (cond
    (in "settle-turn" w.story)
      "Celia's turn was interrupted. Bea had already placed the red piece; Celia had picked up the blue one."
    (in "bea-memory" w.story)
      "Bea remembers Celia picking up the blue piece. Celia has not yet said whether she remembers it too."
    (in "celia-guess" w.story)
      "Celia guessed it was Bea's turn, but Bea has not agreed."
    True "They have not yet worked out whose turn was interrupted."))

(defn choice-answer [w]
  (cond
    (in "choose-aim" w.story)
      "Bea chose a steady aim at the tin. Celia can resume with the blue piece."
    (in "choose-pattern" w.story)
      "Bea chose a matching pattern. Celia can resume with the blue piece."
    (in "ready-disk" w.story)
      "The blue piece is ready on the strip. Bea has not yet chosen how to resume."
    True "Bea has not yet chosen how to resume."))

(defn evidence-answer [w]
  (cond
    (in "bea-memory" w.story)
      "Bea saw Celia pick up the blue piece before the tin tipped. Bea had placed the red piece on the card earlier."
    (in "compare-card" w.story)
      "Bea says she placed the red disk on the card. What happened next is still in question."
    True "The red piece and the game card may help them remember."))

(defn guess-answer [w]
  (cond
    (in "settle-turn" w.story)
      "Celia first guessed it was Bea's turn because the blue piece was on the mat. She now remembers picking it up herself."
    (in "celia-guess" w.story)
      "Celia guessed it was Bea's turn because she saw the blue disk on the mat."
    True "Celia has not yet explained her guess."))

(defn tin-answer [w] (at-item w tin.id))
(defn blue-answer [w] (at-item w blue))
(defn red-answer [w] (at-item w red))

(setv story-type
  (connected-story
    "Celia's Tin and the Blue Turn"
    lane.id
    "Clack! Celia's little red tin tips onto its side on a mat beside the pavement. A blue piece slips from her fingers and lands beside it. Bea catches the edge of a card before it can blow away. A red piece is on the card. ‘Was that my turn?’ Celia asks. Bea opens her mouth, then stops."
    "Help Celia and Bea work out whose turn was interrupted, then let Bea choose how the game continues."
    {"aim-end" #("steady-aim" "The blue piece rests on Celia's tin, now on the tray.")
     "pattern-end" #("matched-pattern" "The blue and red pieces rest together on the square.")}
    #(
      (Beat "hear-sound" "hear-sound" bea.id
        "Bea holds the card flat with one hand. ‘The tin made a much bigger sound than the piece,’ she says. ‘I was watching the card, then I looked up. I saw the tin tip, but everything moved at once.’ Celia gives a small laugh. ‘I thought a little box would be quiet.’ The pieces and tin stay where they landed."
        "Bea described the moment the tin tipped."
        :pattern "ask ?thing about the sound")

      (Beat "celia-guess" "celia-guess" celia.id
        "Celia looks at the blue piece on the mat. ‘I think it was Bea's turn. I saw that one down there and thought she'd just played it.’ Bea frowns behind her glasses. ‘I don't think so. Please don't start another turn yet.’ Celia keeps her hands still. The blue piece is still beside the tin, not back in play."
        "Celia guessed it was Bea's turn."
        :after #("hear-sound")
        :pattern "ask ?thing whose turn it was")

      (Beat "compare-card" "compare-card" bea.id
        "You point to the red piece on the circle drawn on the card. Bea taps the card's edge, not the piece. ‘Red is mine. I put it there before the tin tipped. I remember because it went a little over the circle and I had to move it back.’ Celia bends to see. ‘So the blue one wasn't yours?’"
        "Bea identified her earlier red move."
        :after #("celia-guess")
        :pattern "compare the card with ?thing")

      (Beat "bea-memory" "bea-memory" bea.id
        "‘Blue is yours,’ Bea tells Celia. ‘After my red move, you picked blue up. Your sleeve caught the tin, and it tipped before you could play the piece.’ Celia looks at her sleeve, then at the mat. Bea adds, ‘I saw you pick it up. I didn't see where you were going to put it.’"
        "Bea recalled Celia picking up blue before the interruption."
        :after #("compare-card")
        :pattern "ask ?thing what she saw")

      (Beat "settle-turn" "settle-turn" celia.id
        "Celia touches her sleeve and smiles. ‘Yes. I had blue in my hand. When I saw it on the mat, I thought Bea had just put it there.’ She looks at Bea. ‘That was a bad guess.’ Bea shakes her head. ‘It all happened fast. It was your turn, though. I hadn't started another one.’"
        "Celia remembered her interrupted turn."
        :after #("bea-memory")
        :pattern "settle the turn with ?thing")

      (Beat "ready-disk" "ready-disk" celia.id
        "Celia points to the short strip beside the mat. ‘Would you slide blue there for me? Then we can see where the turn starts.’ You move the piece onto the strip. It makes a soft scrape and stops flat. Celia leaves her tin where it is. Bea watches the piece, her finger still resting on the edge of the card."
        "The visitor moved the blue piece from the mat to the strip."
        :after #("settle-turn")
        :reveal #(#(blue strip))
        :pattern "slide the blue disk with ?thing")

      (Beat "choose-aim" "choose-aim" bea.id
        "Bea studies the strip and the tin. ‘Let's try a steady aim. Celia can slide blue onto the tin without sending it off the other side.’ Celia raises one side of her forehead. ‘That little lid?’ Bea grins. ‘It's wide enough if you go slowly.’ The blue piece remains on the strip. Bea's choice has not moved it."
        "Bea chose the steady aim."
        :after #("ready-disk") :group "resume-choice"
        :pattern "offer the aim to ?thing")

      (Beat "aim-line" "aim-line" bea.id
        "Bea crouches beside the mat and looks along the strip. ‘A little to the left,’ she says. Celia looks from the blue piece to the plain lid. ‘I can see the line now.’ You hold the strip in place while they look; the piece stays where it is. Bea takes her hand away from the card so Celia has room."
        "Bea helped Celia find a line toward the tin."
        :after #("choose-aim")
        :pattern "line up the aim with ?thing")

      (Beat "aim-slide" "aim-slide" celia.id
        "At Celia's nod, you slide the blue piece along the line she and Bea chose. It crosses onto the flat lid of the tin and stops near the middle. Celia lets out the breath she was holding. ‘I was sure it would go straight off.’ Bea leans close, then laughs. ‘It hasn't. Look at that little bit of space on each side.’"
        "The visitor slid the blue piece onto the tin."
        :after #("aim-line")
        :reveal #(#(blue tin.id))
        :pattern "send the blue disk with ?thing")

      (Beat "aim-shift" "aim-shift" celia.id
        "Celia sets the tin upright and shifts it onto the shallow tray, keeping the piece on its lid. Her fingers are steady around the rounded edge of the tin. The blue piece wobbles but does not fall. ‘There,’ she says softly. ‘Now I can see it without bending over the mat.’ Bea watches the last little movement stop."
        "Celia shifted her tin to the tray with blue on its lid."
        :after #("aim-slide")
        :reveal #(#(tin.id tray))
        :pattern "ask ?thing to shift her tin")

      (Beat "aim-end" "aim-end" bea.id
        "Bea looks across the tray at Celia. ‘You kept it on through the move as well. I didn't ask for that bit.’ Celia gives her a quick smile. ‘That was for me.’ The blue piece rests on the tin; the red piece is still on the card. Bea taps the pavement beside the mat, ready to think of another game."
        "The aim ended with blue on the tin and red on the card."
        :after #("aim-shift")
        :pattern "finish the aim with ?thing")

      (Beat "choose-pattern" "choose-pattern" bea.id
        "Bea turns toward the small square beside the mat. ‘Let's make a pattern instead. Celia can put blue on the square, then I'll add red beside it.’ Celia smiles. ‘I like having time to look first.’ Bea points to the square but does not touch either piece. Blue is still on the strip, and red is still on the card."
        "Bea chose the matching pattern."
        :after #("ready-disk") :group "resume-choice"
        :pattern "offer the pattern to ?thing")

      (Beat "pattern-blue" "pattern-blue" celia.id
        "Celia points to one side of the square. ‘Please slide blue there, with a little room beside it.’ You move the piece from the strip to the square. Bea bends low enough to see the space around it. ‘Not too close to the edge,’ she says. Celia nods. ‘There's room for your red one too.’"
        "The visitor moved blue from the strip to the square."
        :after #("choose-pattern")
        :reveal #(#(blue square))
        :pattern "set blue in the pattern with ?thing")

      (Beat "pattern-red" "pattern-red" bea.id
        "Bea lifts the red piece from the card and places it on the square beside blue. She leaves a narrow gap between the two. ‘They nearly touch, but not quite.’ Celia looks at them from the other side. ‘Now the gap is the first thing I see.’ Bea moves her hand away, leaving both pieces on the square."
        "Bea moved red from the card to the square."
        :after #("pattern-blue")
        :reveal #(#(red square))
        :pattern "add red to the pattern with ?thing")

      (Beat "pattern-look" "pattern-look" celia.id
        "Celia lowers her head until her eyes are level with the square. ‘From here the gap looks like a little road,’ she says. Bea looks too. ‘And from my side it's a stripe.’ They trade places for a moment and try each other's view. Neither moves the pieces. The card is clear, and the two colors remain side by side."
        "Celia and Bea compared the gap from different sides."
        :after #("pattern-red")
        :pattern "view the gap with ?thing")

      (Beat "pattern-end" "pattern-end" bea.id
        "Bea holds her hands on either side of the square without covering it. ‘I want to leave this for a minute,’ she says. ‘It took both of us to make the gap.’ Celia agrees and rests her hands in her lap. The blue and red pieces stay on the square, and Celia's tin stays on the mat."
        "The pattern ended with both pieces on the square."
        :after #("pattern-look")
        :pattern "finish the pattern with ?thing")

      (Beat "tin-detail" "tin-detail" celia.id
        "Celia turns her hand palm up beside the little tin. ‘It's mine. I keep it on a shelf at home, but I brought it out today.’ She likes its smooth, plain red face and its rounded edge. ‘I thought it would make a good part of our game. I can move it myself when we need it somewhere else.’"
        "Celia described her tin and how she uses it today."
        :after #("hear-sound")
        :pattern "ask ?thing about her tin")

      (Beat "red-detail" "red-detail" bea.id
        "Bea holds up one finger. ‘My red move came first. I remember putting it on the circle and moving it back when it went over the line.’ She makes a little circle in the air. ‘That's what I remember doing then. It doesn't tell us what anyone can see from here now; for that we have to look.’"
        "Bea described her earlier red move."
        :after #("compare-card")
        :pattern "ask ?thing about her red move")

      (Beat "guess-detail" "guess-detail" celia.id
        "Celia rubs one cuff between her fingers. ‘I saw blue on the mat after the noise and made up the rest too quickly. Bea saw my hand before the noise; that was the bit I missed.’ She glances at Bea. ‘Thank you for saying so.’ Bea answers, ‘I nearly didn't. I thought you might remember something I hadn't seen.’"
        "Celia explained why her first guess was mistaken."
        :after #("settle-turn")
        :pattern "ask ?thing about her guess")

      (Beat "game-detail" "game-detail" bea.id
        "‘We made this game up while we were waiting,’ Bea says. ‘The colors help us remember whose piece is whose. Sometimes we try to aim; sometimes we make a shape together. We can choose when we start again.’ She presses a corner of the card flat. ‘I like a game where we can change our minds about what to try next.’"
        "Bea explained the two kinds of play."
        :after #("settle-turn")
        :pattern "ask ?thing about the game")

      (Beat "sleeve-detail" "sleeve-detail" celia.id
        "Celia lifts her sleeve a little and looks at its cuff. ‘I was reaching across the mat when it caught the tin. I didn't notice until I heard the clack.’ She lets the sleeve fall. ‘I can reach from the side next time.’ Bea says, ‘The sound made me jump. But it made us both stop and look.’"
        "Celia recalled how her sleeve caught the tin."
        :after #("bea-memory")
        :pattern "ask ?thing about her sleeve")
      )
    :rooms [lane.id turn.id home.id]
    :closed [home.id]
    :cast {celia.id lane.id bea.id lane.id}
    :props {tin.id mat mat lane.id card lane.id blue mat red card
            strip lane.id square lane.id tray lane.id}
    :local {
      mat (Entity "feature" "the game mat" #("mat")
            "A small mat beside the pavement gives the game a clear place.")
      card (Entity "feature" "the game card" #("card")
            "A card with a circle drawn on it lies beside the mat.")
      blue (Entity "feature" "the blue disk" #("blue disk" "blue")
            "A small flat round blue piece is Celia's piece in the game.")
      red (Entity "feature" "the red disk" #("red disk" "red")
            "A small flat round red piece is Bea's piece in the game.")
      strip (Entity "feature" "the starting strip" #("strip")
            "A short strip marks a place to start a move.")
      square (Entity "feature" "the pattern square" #("square")
            "A small square has room for both pieces and a gap between them.")
      tray (Entity "feature" "the shallow tray" #("tray")
            "A shallow tray stands beside the mat.")
      }
    :details {tin.id "Celia's small oval tin is dull red, with a plain face and a rounded edge."}
    :aliases {celia.id #("celia") bea.id #("bea") tin.id #("tin" "pocket tin")}
    :fixtures [tin.id mat card blue red strip square tray]
    :open-holders {mat "on" card "on" strip "on" square "on" tray "on" tin.id "on"}
    :answers {"whose turn was interrupted" turn-answer
              "how will the game resume" choice-answer
              "what did bea see" evidence-answer
              "what did celia guess" guess-answer
              "where is celias tin" tin-answer
              "where is the blue disk" blue-answer
              "where is the red disk" red-answer}
    :village v))

(setv common #("ask bea about the sound"
               "ask celia whose turn it was"
               "compare the card with bea"
               "ask bea what she saw"
               "settle the turn with celia"
               "slide the blue disk with celia")
      aim-route #("offer the aim to bea"
                  "line up the aim with bea"
                  "send the blue disk with celia"
                  "ask celia to shift her tin"
                  "finish the aim with bea")
      pattern-route #("offer the pattern to bea"
                      "set blue in the pattern with celia"
                      "add red to the pattern with bea"
                      "view the gap with celia"
                      "finish the pattern with bea"))

(setv walkthroughs
  {"aim-end" (+ common aim-route)
   "pattern-end" (+ common pattern-route)})

(setv optional-walkthroughs
  {"aim-end" (+ common
                #("ask celia about her tin"
                  "ask bea about her red move"
                  "ask celia about her guess"
                  "ask bea about the game"
                  "ask celia about her sleeve"
                  "go to mirror turn"
                  "go to northmere lane")
                aim-route)
   "pattern-end" (+ common
                    #("ask celia about her tin"
                      "ask bea about her red move"
                      "ask celia about her guess"
                      "ask bea about the game"
                      "ask celia about her sleeve")
                    pattern-route)})
