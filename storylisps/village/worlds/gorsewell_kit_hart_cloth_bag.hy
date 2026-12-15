"Kit's cloth bag gives an audience a way to choose a story."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "kit-hart-cloth-bag")
      kit (v.fact "kit-hart")
      lou (v.fact "lou-hart")
      enid (v.fact "enid-pike")
      home (v.fact "gorsewell-21-gorse-way")
      road (v.fact "gorse-way")
      mat "bag-ending-cloth"
      board "bag-ending-board"
      red "bag-ending-red-circle"
      blue "bag-ending-blue-circle"
      pebble "bag-ending-pebble"
      table "bag-ending-table"
      outline "bag-ending-outline"
      star "bag-ending-paper-star")

(assert (and (= (bag.one "owner") kit.id)
             (bag.allowed? "shift" kit.id)
             (bag.allowed? "lend" kit.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "face") "plain")
             (= (bag.attribute "back") "plain")))
(assert (and (= (get kit.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")
             (= (get enid.fields "pronouns") "she")
             (< (get kit.fields "age") (get enid.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "well-steps" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kit-hart-cloth-bag" "kit-hart" "lou-hart"
                     "enid-pike" "gorsewell-21-gorse-way" "gorse-way"))

(defn bag-place [w] (at-item w bag.id))
(defn pebble-place [w] (at-item w pebble))

(defn chosen-ending [w]
  (cond
    (in "kit-tells" w.story)
      "Kit has told his ending: the bag goes to the shop and comes home again."
    (in "enid-tells" w.story)
      "Enid has told her ending: the bag waits outside for a friend."
    (in "choose-kit" w.story)
      "You chose Kit's ending, but he has not told it yet."
    (in "choose-enid" w.story)
      "You chose Enid's ending, but she has not told it yet."
    (in "compare" w.story)
      "Kit and Enid have each offered an ending. You have not chosen one."
    True "Nobody has offered a choice of endings yet."))

(defn star-state [w]
  (cond
    (in "show-faces" w.story)
      "Kit showed both sides of his bag. They are plain; the star was part of Enid's story, not a mark on his bag."
    (in "correct-enid" w.story)
      "Kit says both sides are plain. He has not yet turned the bag over for Enid."
    (in "enid-reaches" w.story)
      "Enid thought a star was sewn on the bag. Kit stopped her reaching for it before she could look."
    True "Enid has not yet said what she thinks is on the bag."))

(defn enid-saw [w]
  (cond
    (in "show-faces" w.story)
      (+ "Earlier, Kit turned the bag so Enid could see both plain sides. "
         (bag-place w))
    (in "enid-reaches" w.story)
      (+ "Enid saw the side Kit was holding, but he stopped her reaching for the bag. "
         (bag-place w))
    True (+ "Enid has not yet tried to see the other side. " (bag-place w))))

(defn vote-state [w]
  (cond
    (in "vote-kit" w.story)
      (+ "The pebble marked Kit's ending. " (pebble-place w))
    (in "vote-enid" w.story)
      (+ "The pebble marked Enid's ending. " (pebble-place w))
    (in "choose-kit" w.story)
      (+ "You said you wanted Kit's ending; the pebble has not marked it yet. "
         (pebble-place w))
    (in "choose-enid" w.story)
      (+ "You said you wanted Enid's ending; the pebble has not marked it yet. "
         (pebble-place w))
    True (+ "The pebble has not marked an ending. " (pebble-place w))))

(setv story-type
 (connected-story
  "Kit's Bag and the Missing Star"
  road.id
  "A story stops with a thump. Enid has just said that Kit's cloth bag has a star on it, and Kit has stamped one boot on the pavement. He holds the tan bag against his coat. Lou, beside him, looks from his face to Enid's. A folded cloth and a little board wait at their feet; the public path is clear around them."
  "Hear the two endings, then help the audience choose which voice tells the last part."
  {"kit-end" #("kit-ending" "Kit holds his bag, and his journey home is the last part of the story.")
   "enid-end" #("enid-ending" "The bag rests on the little table, and Enid's waiting friend has the last word.")}
  #(
   (Beat "catch-words" "catch-words" kit.id
    "Kit catches his breath. ‘She said my bag had a star. It doesn't!’ His quiet voice is quite clear on the last word. Enid lifts a hand, a smile still on her face. ‘A fine star, too, right in the middle.’ Lou bends down to hear Kit better. He keeps both hands on the bag, its gray trim against his fingers."
    "Kit argued against Enid's star."
    :pattern "catch the words with ?thing")

   (Beat "enid-reaches" "enid-reaches" enid.id
    "‘Let me find it,’ Enid says, reaching for the bag. Kit takes a step back and keeps hold of it. Her hand closes on air. ‘Oh. I thought I saw it when you came out.’ She looks at him, not at Lou. ‘May I see the other side?’ Kit says she may, but he will turn it himself."
    "Enid tried to take the bag; Kit kept it."
    :after #("catch-words") :pattern "test the star with ?thing")

   (Beat "correct-enid" "correct-enid" kit.id
    "Kit rubs the tan cloth with his thumb. ‘Both sides are plain. I know because I use it for the shop.’ Enid's eyes go wide. Lou says, ‘Then we can find out without guessing.’ Kit nods. ‘I'll show you on the cloth, so you can see the whole side.’ He still has the bag in his hands."
    "Kit corrected Enid and offered to show the bag."
    :after #("enid-reaches") :pattern "hear the correction from ?thing")

   (Beat "show-faces" "show-faces" kit.id
    "Kit spreads Lou's folded cloth on the pavement and sets his bag on it. He turns the bag over once, holding the gray trim, then leaves it flat. Both faces are plain. Enid leans close, her white hair falling forward. ‘Not even a little star,’ she says. Kit grins. The bag lies in full view on the cloth."
    "Kit put his bag on the cloth and showed both sides."
    :after #("correct-enid") :reveal #(#(bag.id mat))
    :pattern "turn the bag with ?thing")

   (Beat "enid-notices" "enid-notices" enid.id
    "Enid touches her own forehead. ‘I put the star there in my head. Then I told you it was really there.’ Kit says, ‘You can have one in the story, if you say it's in the story.’ Enid laughs. ‘A paper one, perhaps. But now I want to know what happened to the bag at the end.’"
    "Enid admitted that she imagined the star."
    :after #("show-faces") :pattern "hear the mistake from ?thing")

   (Beat "set-board" "set-board" lou.id
    "Lou sets a smooth pebble from their pocket on the little board. Two chalk circles, one red and one blue, are already drawn there. ‘The audience can use this,’ they say. ‘One pebble, one ending.’ Enid wants to begin at once. Kit raises a finger. ‘They need to hear what they're choosing first.’ Lou gives him the floor."
    "Lou placed a pebble on the voting board."
    :after #("enid-notices") :reveal #(#(pebble board))
    :pattern "set the voting board with ?thing")

   (Beat "compare" "compare-endings" lou.id
    "Kit wants the bag to go to the shop and come home to its hook. Enid wants it to wait outside until a friend finds it. ‘Red for Kit, blue for Enid,’ Lou says. ‘You can say which one you want, then move the pebble into that circle.’ Kit and Enid both look at you. Neither has told the last part yet."
    "Lou offered a choice between two endings."
    :after #("set-board") :pattern "hear the choices from ?thing")

   (Beat "choose-kit" "choose-kit" kit.id
    "‘Yours,’ you tell Kit. He draws a quick breath and smiles, then presses his lips together as if keeping the last words inside. Enid gives him a bow. ‘I shall listen, even if nobody waits outside in my ending.’ The pebble has not moved. The red circle is ready for your hand; the blue one is still empty too."
    "The visitor chose Kit's ending."
    :after #("compare") :group "ending-choice"
    :pattern "choose the journey with ?thing")

   (Beat "vote-kit" "mark-kit" pebble
    "You slide the pebble into the red circle. It makes a small, gritty sound against the board and stays there. Kit points, then pulls his hand back without touching it. ‘Now I know it's my turn.’ Enid settles beside Lou to listen. The bag has not moved from the cloth while the audience made its choice."
    "The visitor marked Kit's ending with the pebble."
    :after #("choose-kit") :reveal #(#(pebble red))
    :pattern "mark the journey with ?thing")

   (Beat "kit-tells" "hear-kit-ending" kit.id
    "Kit looks at the plain bag. ‘It went to the shop with a list,’ he begins. ‘It carried apples home, and one apple rolled right to the bottom. The bag kept it there until I found it.’ He gives Enid a quick look. ‘Then it went back on its hook. No star. Just an apple smell.’ Lou laughs softly."
    "Kit told the shop journey."
    :after #("vote-kit") :pattern "hear the journey from ?thing")

   (Beat "kit-lifts" "gather-kit-bag" kit.id
    "Kit reaches down and lifts his bag from the cloth. He holds it by the handles, close to his side, and takes one careful step as if starting for the shop. ‘I can carry it like this,’ he says. Enid watches the empty cloth. The red pebble stays on the board; the bag is in Kit's hands again."
    "Kit lifted his bag from the cloth."
    :after #("kit-tells") :reveal #(#(bag.id kit.id))
    :pattern "gather the journey bag with ?thing")

   (Beat "kit-end" "close-kit-ending" lou.id
    "Lou gives Kit a little bow. ‘I could almost smell those apples.’ Kit swings the handles once, just enough to make the cloth rustle. Enid asks whether the apple was red. ‘You can decide that bit,’ he says. She thinks hard, then says, ‘Green.’ Lou laughs, and Kit keeps hold of his bag for the walk home."
    "Kit kept his bag after telling the journey."
    :after #("kit-lifts") :pattern "close the journey with ?thing")

   (Beat "choose-enid" "choose-enid" enid.id
    "‘Yours,’ you tell Enid. She puts a hand to her chest. ‘Then someone is going to wait a little while.’ Kit tips his head, interested despite himself. The pebble is still on the board, outside both circles. Enid looks at it but doesn't move it for you. The blue circle is there when you are ready."
    "The visitor chose Enid's ending."
    :after #("compare") :group "ending-choice"
    :pattern "choose the waiting story with ?thing")

   (Beat "vote-enid" "mark-enid" pebble
    "You slide the pebble into the blue circle. It makes a small, gritty sound against the board and stays there. Enid gives Kit a proper little bow. ‘Thank you for the loan of your bag to play a part in the story.’ Kit laughs. The real bag remains on the cloth; only the pebble has changed places for the vote."
    "The visitor marked Enid's ending with the pebble."
    :after #("choose-enid") :reveal #(#(pebble blue))
    :pattern "mark the waiting story with ?thing")

   (Beat "enid-tells" "hear-enid-ending" enid.id
    "‘The bag waited on a table,’ Enid says, her voice low. ‘A friend came along, looking for a place to leave a note. The bag could not speak, so it made a little rustle instead.’ She rubs her sleeve for the sound. Kit supplies a louder rustle with his own cuff. ‘And the friend found it,’ Enid finishes."
    "Enid told the waiting story."
    :after #("vote-enid") :pattern "hear the waiting story from ?thing")

   (Beat "table-bag" "stage-waiting-bag" kit.id
    "Kit picks his bag up from the cloth and sets it on the little table beside the board. ‘Now it's waiting like yours,’ he says. He leaves the handles together at the top. Enid leans in and makes the rustling sound once more. The blue pebble remains in its circle, and the bag is visible on the table."
    "Kit moved his bag from the cloth to the table."
    :after #("enid-tells") :reveal #(#(bag.id table))
    :pattern "stage the waiting bag with ?thing")

   (Beat "enid-end" "close-enid-ending" kit.id
    "Kit walks past the table, stops, and comes back. ‘I heard it,’ he says. He pretends to leave a note beside the bag, drawing a little square in the air. Enid puts on a most stern face. ‘A very good listener.’ Lou claps once. Kit leaves the bag on the table while he takes another bow."
    "Kit left the bag on the table for Enid's ending."
    :after #("table-bag") :pattern "close the waiting story with ?thing")

   (Beat "draw-outline" "draw-bag-outline" kit.id
    "Kit takes a bit of chalk and draws an oval on the pavement beside the cloth. ‘That's the shape I meant,’ he says. His line goes a little wide at one end, so he adds a second line there. Lou crouches to look. ‘I like both lines.’ Kit leaves the chalk outline where everyone can see it."
    "Kit drew an outline of his bag."
    :after #("show-faces") :reveal #(#(outline road.id))
    :pattern "draw the bag shape with ?thing")

   (Beat "memory" "hear-enid-memory" enid.id
    "‘I saw Kit come out with his bag,’ Enid says. ‘I was already making up the story. I think I gave it a star before I had a good look.’ She folds her hands. ‘He knew his own bag, and I was sure of something I hadn't checked.’ Kit says, ‘The star can still be in a different story.’"
    "Enid explained how she imagined the star."
    :after #("enid-notices") :pattern "hear the first sight from ?thing")

   (Beat "paper-star" "make-paper-star" enid.id
    "Enid folds a scrap of paper and tears a small star from it. One point is much longer than the others. ‘This one really is a star,’ she says, placing it on the edge of the board. Kit studies the long point. ‘It could be going somewhere fast.’ Enid leaves it there, separate from the bag."
    "Enid made a paper star and set it on the board."
    :after #("enid-notices") :reveal #(#(star board))
    :pattern "make a paper star with ?thing")

   (Beat "board-story" "hear-board-story" lou.id
    "Lou taps the edge of the board, well away from the circles. ‘We drew those for a game this morning. Kit wanted one color for each answer, and I had this pebble in my pocket.’ Kit says the pebble is much better than a shout. Enid agrees: ‘A shout can be hard to give back to the person who made it.’"
    "Lou explained where the voting board came from."
    :after #("set-board") :pattern "hear the board story from ?thing")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {kit.id road.id lou.id road.id enid.id road.id}
  :props {bag.id kit.id
          mat road.id board road.id red board blue board
          pebble lou.id table road.id outline None star None}
  :local {
    mat (Entity "feature" "the folded cloth" #("cloth")
                "A cloth spread on the pavement for Kit's bag.")
    board (Entity "feature" "the voting board" #("board")
                  "A little board with a red circle and a blue circle.")
    red (Entity "feature" "the red circle" #("red circle")
                "A red chalk circle on the voting board.")
    blue (Entity "feature" "the blue circle" #("blue circle")
                 "A blue chalk circle on the voting board.")
    pebble (Entity "feature" "the voting pebble" #("pebble")
                   "A small, smooth pebble for choosing an ending.")
    table (Entity "feature" "the little table" #("table")
                  "A low table beside the voting board.")
    outline (Entity "feature" "the chalk outline" #("outline")
                    "An oval chalk outline, with two lines at one end.")
    star (Entity "feature" "the paper star" #("paper star")
                 "A small paper star with one long point.")}
  :fixtures [bag.id mat board red blue pebble table outline star]
  :open-holders {mat "on" board "on" red "on" blue "on" table "on"}
  :aliases {kit.id #("kit") lou.id #("lou") enid.id #("enid")
            bag.id #("cloth bag" "bag")}
  :answers {"where is kits bag" bag-place
            "where is the pebble" pebble-place
            "who gets to tell the ending" chosen-ending
            "what happened to the star" star-state
            "what did enid see" enid-saw
            "what did the pebble choose" vote-state}
  :village v))

(setv common
  #("catch the words with kit"
    "test the star with enid"
    "hear the correction from kit"
    "where is kits bag"
    "turn the bag with kit"
    "where is kits bag"
    "hear the mistake from enid"
    "where is the pebble"
    "set the voting board with lou"
    "where is the pebble"
    "hear the choices from lou"))

(setv kit-route
  #("choose the journey with kit"
    "where is the pebble"
    "mark the journey with pebble"
    "where is the pebble"
    "hear the journey from kit"
    "where is kits bag"
    "gather the journey bag with kit"
    "where is kits bag"
    "close the journey with lou"))

(setv enid-route
  #("choose the waiting story with enid"
    "where is the pebble"
    "mark the waiting story with pebble"
    "where is the pebble"
    "hear the waiting story from enid"
    "where is kits bag"
    "stage the waiting bag with kit"
    "where is kits bag"
    "close the waiting story with kit"))

(setv walkthroughs
  {"kit-end" (+ common kit-route)
   "enid-end" (+ common enid-route)})

(setv optional-prefix
  (+ common #("draw the bag shape with kit"
              "hear the first sight from enid"
              "make a paper star with enid"
              "hear the board story from lou"
              "what happened to the star"
              "what did enid see")))

(setv optional-walkthroughs
  {"kit-end" (+ optional-prefix kit-route)
   "enid-end" (+ optional-prefix enid-route)})
