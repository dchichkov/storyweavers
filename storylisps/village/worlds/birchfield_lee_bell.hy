"Lee and Mae find two ways to show an afternoon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lee (v.fact "lee-bell")
      mae (v.fact "mae-cole")
      edna (v.fact "edna-marsh")
      road (v.fact "birch-walk")
      library (v.fact "birchfield-reading-room")
      steps (v.fact "birchfield-reading-room-reading-steps"))

(assert (= (get lee.fields "pronouns") "they"))
(assert (= #((get mae.fields "pronouns") (get edna.fields "pronouns")) #("she" "she")))
(assert (= (road.attribute "access") "open"))
(assert (= (get steps.fields "setting") "outside"))
(assert (and (in library.id (road.targets "buildings"))
             (= (steps.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("lee-bell" "mae-cole" "edna-marsh" "birch-walk"
                     "birchfield-reading-room" "birchfield-reading-room-reading-steps")
      slip "lee-afternoon-slip"
      wet "lee-afternoon-wet-patch"
      ledge "lee-afternoon-dry-ledge"
      board "lee-afternoon-board"
      blue "lee-afternoon-blue-mark")

(defn slip-place [w]
  (at-item w slip))

(defn lee-memory [w]
  (cond
    (in "read-slip" w.story)
      "Lee first remembered the bell before the rain. After reading their words, they think they had that order wrong."
    (in "lee-recalls" w.story)
      "Lee remembers the bell before the rain, though they haven't read the slip yet."
    True "Lee hasn't told you their order yet."))

(defn mae-memory [w]
  (if (in "mae-recalls" w.story)
    "Mae remembers rain on Lee's sleeve before she heard the bell. She wasn't beside Lee for the whole afternoon."
    "Mae hasn't told you her memory yet."))

(defn evidence [w]
  (cond
    (in "read-slip" w.story)
      "Lee's strip says rain on the sleeve, then bell now. Lee says they wrote the words as things happened; the blue sun is also on the strip."
    (in "lift-slip" w.story)
      "The strip is out of the wet patch, but its writing hasn't been read."
    True "The writing on the folded strip hasn't been read."))

(defn choice-state [w]
  (cond
    (in "choose-order" w.story)
      "You chose to show Edna the order Lee wrote."
    (in "choose-blue" w.story)
      "You chose to show Edna the blue sun without leaving Lee's words out."
    (in "edna-wish" w.story)
      "Edna is waiting for you to choose what she can use."
    True "No part has been chosen for Edna's drawing."))

(defn board-state [w]
  (cond
    (in "blue-mark" w.story)
      "A blue sun is on Edna's board. Lee's strip isn't on the board."
    (in "show-order" w.story)
      "Lee's strip is on Edna's board, with the written order visible."
    True "Edna's board is blank."))

(setv story-type
  (connected-story
    "Lee's Rain and Mae's Bell"
    road.id
    "Lee reaches for a folded strip on a dry ledge beside the Reading Steps. Mae says, ‘Wait, that might be the bit with the blue sun!’ A wet patch shines just below it. Edna has brought a little board outside for a drawing of that afternoon, but Lee and Mae remember the rain and the bell in a different order. Lee asks you to help protect the strip before it slips."
    "Hear both memories, read the strip, and choose what Edna can use for her drawing."
    {"order-end" #("written-order" "The strip remains visible on Edna's board.")
     "blue-end" #("blue-sun" "The blue sun remains on Edna's board; Lee holds the strip.")}
    #(
      (Beat "shield-slip" "shield-slip" lee.id
        "You put a hand beside the strip as Lee reaches. Mae tries to hold its blue edge, but the paper slips between your hands and lands in the wet patch. ‘Oh! I thought I had it,’ Mae says. Lee's quick smile goes away. The folded writing is against the paving, while a corner with a blue mark stays above the water."
        "Mae missed the strip, which fell into the wet patch."
        :reveal #(#(slip wet))
        :pattern "shield the slip with ?thing")

      (Beat "mae-recalls" "mae-recalls" mae.id
        "Mae keeps her hands back from the wet paper. ‘I remember rain on Lee's sleeve before I heard the bell,’ she says. ‘I came along by the steps and saw the sleeve first.’ She wasn't with Lee all afternoon. Her voice is warm, but she sounds less sure when Lee says the bell came first. She wants Edna to draw what they can remember."
        "Mae described the rain she saw before she heard the bell."
        :after #("shield-slip")
        :pattern "hear the afternoon from ?thing")

      (Beat "lee-recalls" "lee-recalls" lee.id
        "Lee pushes their wire glasses up. ‘The bell came first. I was making a blue sun, and then the rain started.’ They say it quickly, as if the whole afternoon were still in front of them. Then they look down at the strip. ‘I wrote something on that. Please get it onto the dry ledge, and we can see what I said then.’"
        "Lee remembered the bell before the rain and asked you to save the strip."
        :after #("mae-recalls")
        :pattern "hear the bell from ?thing")

      (Beat "lift-slip" "lift-slip" slip
        "You lift the strip by its dry corner and lay it on the ledge. A little water stays on the paving. The paper is damp along one fold, but the blue mark hasn't run. Lee leans close without opening it. ‘That's mine,’ they say. ‘I made the sun in the corner so I'd know which side was the front.’"
        "You moved Lee's strip from the wet patch to the ledge."
        :after #("lee-recalls")
        :reveal #(#(slip ledge))
        :pattern "lift ?thing to the dry ledge")

      (Beat "read-slip" "read-slip" lee.id
        "Lee opens the fold on the ledge. Inside, in their small writing, are the words ‘rain on sleeve’ and underneath, ‘bell now’. A blue sun sits at the edge. ‘I wrote each bit when it happened,’ Lee says. They touch the first line. ‘I think I put the bell first in my head afterward.’ Mae lets out a long breath."
        "Lee read their notes and reconsidered the order."
        :after #("lift-slip")
        :pattern "read the folded words with ?thing")

      (Beat "test-memory" "test-memory" mae.id
        "Mae points to the two lines. ‘I saw the wet sleeve, but I didn't see you write. Was this really at the time?’ Lee nods. They remember holding the pencil under their hand to keep it dry. Mae turns the strip just enough to see the blue sun and then leaves it on the ledge. ‘I can use that bit too,’ she says."
        "Mae asked when Lee wrote; Lee remembered writing in the rain."
        :after #("read-slip")
        :pattern "test the memory with ?thing")

      (Beat "edna-wish" "edna-wish" edna.id
        "Edna looks from the ledge to her little board. ‘I want a picture people can understand,’ she says softly. ‘You could leave the written order where I can see it, or show me the blue sun and let Lee keep the words.’ Lee likes the sun; Mae likes the order. Edna asks you to choose which part she should use today."
        "Edna offered a choice of the written order or the blue sun."
        :after #("test-memory")
        :pattern "offer the two parts to ?thing")

      (Beat "choose-order" "choose-order" edna.id
        "You choose the written order. Edna nods and clears a place on her board with the side of her hand. Lee agrees to let the strip stay there while Edna draws; Mae smiles at the space below the two lines. The strip is still on the ledge. Lee asks you to bring it over with the writing facing up."
        "You chose the written order; the strip remains on the ledge."
        :after #("edna-wish")
        :group "afternoon-choice"
        :pattern "choose the written order for ?thing")

      (Beat "show-order" "show-order" slip
        "You carry the actual strip the short way from the ledge and set it on Edna's board, open to Lee's two lines. The damp fold makes a small dark mark on the board. Lee holds one edge while Edna finds a dry corner for it. The words and the blue sun can both be seen; Lee hasn't given the strip away."
        "You placed Lee's strip on Edna's board with the words visible."
        :after #("choose-order")
        :reveal #(#(slip board))
        :pattern "show ?thing on the board")

      (Beat "point-order" "point-order" mae.id
        "Mae points first to ‘rain on sleeve’, then to ‘bell now’. ‘I can see why I remembered the wet sleeve,’ she says. Lee adds that their note is from the time, while Mae's memory starts when she arrived. Edna follows the lines with her finger in the air. She wants to put the rain above the bell in her picture."
        "Mae and Lee showed Edna how their evidence fits together."
        :after #("show-order")
        :pattern "trace the two lines with ?thing")

      (Beat "order-end" "order-end" edna.id
        "Edna makes a little rain mark above a bell on her board, beside the open strip. ‘I can follow that,’ she says. Lee looks at the first line and laughs at their own earlier answer. Mae asks whether the bell should be bigger. Edna holds up a finger, then gives it a wide mouth. The strip stays where all three can see it."
        "Edna drew the written order beside Lee's visible strip."
        :after #("point-order")
        :pattern "finish the rain and bell with ?thing")

      (Beat "choose-blue" "choose-blue" edna.id
        "You choose the blue sun. Lee looks pleased. ‘The words can stay with me, then,’ they say, and Edna agrees that she only needs to see the sun. Mae finds a piece of blue chalk beside the board. The strip is still on the ledge; Lee holds out a hand for it before anyone starts to draw."
        "You chose the blue sun; the strip remains on the ledge."
        :after #("edna-wish")
        :group "afternoon-choice"
        :pattern "choose the blue sun for ?thing")

      (Beat "return-slip" "return-slip" lee.id
        "You lift the strip from the ledge and pass it to Lee. They hold it open long enough for Edna to see the small blue sun, then fold the writing inward and keep the strip in their hand. ‘It had six lines around it, not eight,’ Lee says. Mae counts the lines before Lee folds the corner in too."
        "You returned the strip to Lee, who holds it folded."
        :after #("choose-blue")
        :reveal #(#(slip lee.id))
        :pattern "return the folded strip to ?thing")

      (Beat "blue-mark" "blue-mark" mae.id
        "Mae offers you the blue chalk. You make a round sun on Edna's board and add six short lines, counting aloud with Lee. Mae starts to say seven, then catches herself and laughs. Edna tilts the board toward the light. The mark is bright against the pale surface, and Lee's folded strip remains in their hand."
        "You drew a blue sun on Edna's board."
        :after #("return-slip")
        :reveal #(#(blue board))
        :pattern "draw the blue sun with ?thing")

      (Beat "blue-end" "blue-end" edna.id
        "Edna adds a small patch of rain beside the blue sun. ‘I like a picture with room to breathe,’ she says. Lee points out that the sun was only a drawing, not the weather; Edna makes its lines shorter so it looks like a mark on paper. Mae grins. Lee keeps the folded strip, and the blue sun stays on the board."
        "Edna used the blue sun while Lee kept the strip."
        :after #("blue-mark")
        :pattern "finish the blue picture with ?thing")

      (Beat "why-sun" "why-sun" lee.id
        "‘Why a sun in the rain?’ Lee repeats. ‘Because my blue pencil was the only one I had.’ They make a circle in the air. ‘It wasn't a picture of the sky. I was trying to make the corner easy to find when the paper was folded.’ Lee likes that Edna could use the little mark without needing every word."
        "Lee explained why they drew the blue sun."
        :after #("read-slip")
        :pattern "ask ?thing why the sun is blue")

      (Beat "mae-arrival" "mae-arrival" mae.id
        "Mae remembers arriving with her sleeves dry and seeing Lee hold a damp arm close. ‘I heard the bell after that, but I can't tell you what I missed before I got there.’ She makes a little space between her hands. ‘My bit starts here, not at the start of Lee's day.’ Lee says that is just the bit they needed to hear."
        "Mae distinguished her arrival from the earlier afternoon."
        :after #("mae-recalls")
        :pattern "ask ?thing about arriving")

      (Beat "edna-picture" "edna-picture" edna.id
        "Edna says she doesn't want to make a picture that says more than anyone knows. ‘A bell and some rain can be close without showing which came first,’ she says. ‘If I use Lee's words, I can show the order Lee wrote. If I use the sun, I can leave that order out.’ She waits for you rather than beginning the picture herself."
        "Edna explained what the two pictures could show."
        :after #("edna-wish")
        :pattern "ask ?thing about the picture")

      (Beat "lee-writing" "lee-writing" lee.id
        "Lee says the two lines were written while the afternoon was happening, not copied out later. ‘I wanted to remember the sound of the bell with the rain on my sleeve. I didn't think I'd get the order mixed up.’ They rub a thumb against their pencil finger and smile. ‘I can still remember being sure. That part was real too.’"
        "Lee described making the notes and being sure of the wrong order."
        :after #("read-slip")
        :pattern "ask ?thing about the writing")

      (Beat "mae-blue" "mae-blue" mae.id
        "Mae says that when she first saw the blue corner she thought it might be a bell. ‘I was so ready to find a bell that I didn't look at the lines around it.’ Lee makes the six short lines in the air, and Mae copies them. ‘A sun,’ she says. ‘Now I can see what you meant, even in blue.’"
        "Mae explained how she thought the blue sun was a bell."
        :after #("read-slip")
        :pattern "ask ?thing about the blue corner")

      (Beat "lee-friend" "lee-friend" lee.id
        "Lee says Mae is good at noticing small things. ‘She saw my sleeve before she heard the bell, and she said so even when I was sure she was wrong.’ Mae gives Lee a little bow. ‘You wrote it down,’ she answers. Lee gives a bow in return, nearly losing their glasses, and catches them with both hands before they can fall."
        "Lee and Mae described what each brought to the memory."
        :after #("test-memory")
        :pattern "ask ?thing about listening to mae")
    )
    :rooms [road.id]
    :cast {lee.id road.id mae.id road.id edna.id road.id}
    :props {slip ledge wet road.id ledge road.id board road.id blue None}
    :local {
      slip (Entity "feature" "Lee's strip" #("strip" "slip")
        "A small strip of paper with a blue mark at one edge.")
      wet (Entity "feature" "the wet patch" #("wet patch" "patch")
        "A shallow wet patch on the paving.")
      ledge (Entity "feature" "the dry ledge" #("ledge")
        "A dry ledge beside the Reading Steps.")
      board (Entity "feature" "Edna's board" #("board")
        "Edna's little drawing board rests beside the steps.")
      blue (Entity "feature" "the blue sun" #("blue sun" "sun")
        "A blue circle with six short lines around it.")}
    :fixtures [slip wet ledge board blue]
    :open-holders {wet "on" ledge "on" board "on"}
    :aliases {lee.id #("lee") mae.id #("mae") edna.id #("edna")}
    :answers {
      "where is the strip" slip-place
      "what did lee remember" lee-memory
      "what did mae remember" mae-memory
      "what does the strip say" evidence
      "what was chosen" choice-state
      "what is on the board" board-state}
    :village v))

(setv common
  #("shield the slip with lee"
    "where is the strip"
    "hear the afternoon from mae"
    "hear the bell from lee"
    "where is the strip"
    "lift strip to the dry ledge"
    "where is the strip"
    "read the folded words with lee"
    "what does the strip say"
    "test the memory with mae"
    "offer the two parts to edna"))

(setv order-route
  #("what was chosen"
    "choose the written order for edna"
    "what was chosen"
    "where is the strip"
    "show strip on the board"
    "where is the strip"
    "what is on the board"
    "trace the two lines with mae"
    "finish the rain and bell with edna"))

(setv blue-route
  #("what was chosen"
    "choose the blue sun for edna"
    "what was chosen"
    "where is the strip"
    "return the folded strip to lee"
    "where is the strip"
    "what is on the board"
    "draw the blue sun with mae"
    "what is on the board"
    "finish the blue picture with edna"))

(setv walkthroughs
  {"order-end" (+ common order-route)
   "blue-end" (+ common blue-route)})

(setv optional-prefix
  (+ common
     #("ask lee why the sun is blue"
       "ask mae about arriving"
       "ask edna about the picture"
       "ask lee about the writing"
       "ask mae about the blue corner"
       "ask lee about listening to mae"
       "what did lee remember"
       "what did mae remember")))

(setv optional-walkthroughs
  {"order-end" (+ optional-prefix order-route)
   "blue-end" (+ optional-prefix blue-route)})
