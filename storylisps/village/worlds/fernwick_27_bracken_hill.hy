"A wrong turn outside 27 Bracken Hill."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      beth (v.fact "beth-knox")
      miles (v.fact "miles-knox")
      ewan (v.fact "ewan-knox")
      shed (v.fact "fernwick-bike-shed")
      pad "knox-turn-pad"
      sheet "knox-turn-sheet"
      bend "knox-turn-bend"
      arrow "knox-turn-arrow"
      display "knox-turn-display"
      label "knox-turn-label"
      grid "knox-turn-grid"
      counter "knox-turn-counter")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (home.attribute "step") "high")))
(assert (and (= (road.attribute "access") "open")
             (in "school-brae" (road.targets "joins"))))
(assert (and (= (get beth.fields "pronouns") "she")
             (in beth.id (home.targets "residents"))
             (in ewan.id (beth.targets "child"))))
(assert (and (= (get miles.fields "pronouns") "he")
             (= (get ewan.fields "pronouns") "he")
             (in ewan.id (miles.targets "child"))))
(assert (and (= (get shed.fields "access") "staff")
             (shed.allowed? "manage" beth.id)))

(setv entry-room road.id
      anchor-facts #("fernwick-27-bracken-hill" "bracken-hill" "beth-knox"
                     "miles-knox" "ewan-knox" "fernwick-bike-shed" "school-brae"))

(defn sheet-place [w] (at-item w sheet))
(defn arrow-place [w] (at-item w arrow))
(defn label-place [w] (at-item w label))
(defn counter-place [w] (at-item w counter))

(defn drawing-state [w]
  (cond
    (in "map-arrow" w.story)
      "The old line is still visible. The arrow now points away from the drawn door and toward the joined streets."
    (in "follow-turn" w.story)
      "Following the old line led to the drawn door, not the street Ewan wanted. Nobody has rubbed the line out."
    True
      "Ewan's line bends toward a little door. He hasn't followed it with the arrow yet."))

(defn choice-state [w]
  (cond
    (in "choose-map" w.story)
      "Beth and Ewan chose to make a map. The choice alone didn't move the sheet."
    (in "choose-game" w.story)
      "Ewan chose to make a game of the wrong turn. The choice alone didn't move the sheet or the arrow."
    (in "weigh-routes" w.story)
      "A map and a game are both possible. Nobody has chosen between them yet."
    True
      "The group hasn't decided what to make of the drawing."))

(defn join-state [w]
  (if (in "compare-streets" w.story)
    "Beth showed that School Brae joins Bracken Hill. The little door in Ewan's drawing is not that join."
    "Beth hasn't compared the drawn turn with the street join yet."))

(setv story-type
  (connected-story
    "Ewan's Door in the Road" road.id
    "‘That's our door in the middle of the road!’ Ewan says. His paper rattles on a small drawing pad outside 27 Bracken Hill. A line on it runs straight into a sketch of the house. Beth bends to see; Miles holds back a laugh. A little card arrow waits beside the drawing. Ewan had meant to show a turn, not send anyone through the front door."
    "Follow the wrong turn, then help make either a useful map or a game from it."
    {"map-end" #("door-map" "The sheet stays on the display, with the arrow and street label on it.")
     "game-end" #("door-game" "The arrow stays on the game grid and the counter rests at the chalk bend.")}
    #(
      (Beat "follow-turn" "follow-turn" ewan.id
        "You follow Ewan's pencil line with the card arrow. At the end you slide the arrow onto a chalk circle beside the pad, where Ewan has drawn the same little door. ‘Oh,’ he says. ‘I'd have sent you up our front path.’ The high step at 27 is just beyond you. Miles looks at the arrow and lets out the laugh he was holding."
        "The arrow followed the mistaken line to the chalk door." 
        :reveal #(#(arrow bend))
        :pattern "follow the drawn turn with ?thing")

      (Beat "compare-streets" "compare-streets" beth.id
        "Beth points along Bracken Hill, then toward the join with School Brae. ‘That turn doesn't go through our house,’ she says. She holds her hands apart to show the difference between the street join and the front path. Ewan peers over her shoulder. ‘I put both bends in the same place.’ Beth nods. ‘Let's make the difference easy to see.’"
        "Beth compared the real street join with the drawn front path."
        :after #("follow-turn")
        :pattern "compare the bends with ?thing")

      (Beat "challenge-turn" "challenge-turn" ewan.id
        "Ewan looks from the chalk door to his paper. ‘I thought the arrow would make my line clear. It made the wrong bit clear instead.’ He tries saying the directions aloud, stops at the door, and starts to laugh too. ‘What if a wrong turn got a point?’ Miles likes that idea. Beth asks whether anyone could still find the street on the paper."
        "Ewan discovered that following his line exposed the mistake."
        :after #("compare-streets")
        :pattern "challenge the line with ?thing")

      (Beat "weigh-routes" "weigh-routes" beth.id
        "Beth offers two ideas. The sheet could go on the display, with the arrow and a label showing the street join. Or Ewan could keep the sheet on the pad and use the chalk marks for a guessing game. ‘One needs a clear direction,’ she says. ‘The other needs a good clue.’ Ewan wants to try both, but agrees to start with one."
        "Beth offered a map or a game without moving either prop."
        :after #("challenge-turn")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-map" "choose-map" beth.id
        "You choose the map. Beth smiles and points to the empty display beside the pad. ‘We can leave the old line showing, so a reader can see what the arrow is correcting.’ Ewan agrees, though he asks to be the first reader. The sheet is still on the pad, and the arrow is still at the chalk door. Choosing has not moved them."
        "The group chose the map; the sheet and arrow stayed where they were."
        :after #("weigh-routes") :group "turn-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-sheet" "map-sheet" beth.id
        "You lift the sheet from the pad and lay it on the display. Beth holds one edge until it settles. The drawing is easier to see from here: the small door and the road bend no longer sit under the raised edge of the pad. ‘I can read that standing up,’ Ewan says. Miles steps aside to give him a clear view."
        "The sheet moved from the pad to the display."
        :after #("choose-map") :reveal #(#(sheet display))
        :pattern "set the map out with ?thing")

      (Beat "map-arrow" "map-arrow" ewan.id
        "You bring the card arrow back from the chalk door and set it on the sheet, pointing away from the little door and toward the drawn street join. Ewan follows it with a finger, then looks up at the actual join. ‘That way makes sense,’ he says. The old pencil line still shows beside the card; you haven't pretended it was never there."
        "The arrow moved from the chalk bend to the sheet and points toward the join."
        :after #("map-sheet") :reveal #(#(arrow sheet))
        :pattern "aim the map arrow with ?thing")

      (Beat "map-label" "map-label" beth.id
        "Beth gives you a small label marked School Brae. You place it on the sheet beside the arrow's point. She reads the label, then traces the space between it and the little door without covering either. ‘Now the name has somewhere to sit,’ she says. Ewan leans in from the other side and reads the name in the same direction."
        "The School Brae label was placed on the sheet."
        :after #("map-arrow") :reveal #(#(label sheet))
        :pattern "label the street with ?thing")

      (Beat "map-end" "read-map" ewan.id
        "Ewan reads the map from Bracken Hill to School Brae. At the old line he pauses, notices the arrow, and turns his finger toward the label instead of the door. ‘I nearly went home again,’ he says. Beth asks him what helped; he taps the card and the name. The sheet remains on the display for another reader."
        "Ewan read the corrected direction using the arrow and label."
        :after #("map-label")
        :pattern "invite ?thing to read the map")

      (Beat "choose-game" "choose-game" ewan.id
        "You choose the game. Ewan gives a quick smile. ‘I'll give a clue, and you can move the counter where you think it ends.’ Beth wants the wrong line to stay visible, so nobody has to guess what started the game. Ewan points at the empty chalk grid. The sheet stays on the pad; the arrow is still at the chalk door."
        "The group chose the game; the sheet and arrow stayed where they were."
        :after #("weigh-routes") :group "turn-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-arrow" "game-arrow" ewan.id
        "You move the arrow from the chalk door to the game grid. Ewan turns the sheet a little on the pad so he can see his old line while he thinks of a clue. ‘The arrow can show the start,’ he says. Miles tries following it with his eyes, then asks for a counter so he won't lose his place."
        "The arrow moved from the chalk bend to the game grid."
        :after #("choose-game") :reveal #(#(arrow grid))
        :pattern "start the game arrow with ?thing")

      (Beat "game-counter" "game-counter" miles.id
        "Miles offers a flat wooden counter from his pocket. You set it beside the arrow on the chalk grid. It makes a small dry click on the paving. ‘The best bit of equipment for a baker,’ he says, keeping his voice very firm. Ewan asks him what it is for. ‘Today? For being wrong in a new place.’ Beth laughs before Ewan does."
        "The wooden counter was placed on the game grid."
        :after #("game-arrow") :reveal #(#(counter grid))
        :pattern "set the counter with ?thing")

      (Beat "game-clue" "answer-clue" ewan.id
        "Ewan gives his clue: ‘Follow the line that ends where we live, not the one that joins another street.’ You slide the counter from the grid to the chalk door. He checks the sheet, then gives you a point with a clap. ‘You found my mistake on purpose.’ Miles says that is harder than following a good map, and asks for another turn."
        "The counter moved from the game grid to the chalk door."
        :after #("game-counter") :reveal #(#(counter bend))
        :pattern "answer the door clue with ?thing")

      (Beat "game-end" "finish-game" miles.id
        "Miles gives a clue of his own, asking which mark caught Ewan's first arrow. Ewan points to the chalk door, and Miles gives him a point without moving the counter. ‘A fine game,’ he says, ‘though I wouldn't use it to deliver bread.’ The counter stays at the door, the arrow stays on the grid, and Ewan keeps his drawing on the pad."
        "Miles gave a clue and left the game pieces in place."
        :after #("game-clue")
        :pattern "finish the guessing game with ?thing")

      (Beat "edge-detail" "study-edge" ewan.id
        "Ewan shows you the raised edge of the pad. ‘I tucked the paper in there so the breeze wouldn't take it. Then I drew the house too close to the bend.’ He holds a finger above the edge, not on the drawing. ‘I could see the door perfectly. I just didn't notice where my line ended until you followed it.’"
        "Ewan explained how he made the drawing."
        :after #("follow-turn")
        :pattern "study the pad edge with ?thing")

      (Beat "step-detail" "hear-step" miles.id
        "Miles glances at the high step outside the house. ‘That's a good place for a door,’ he says, ‘but a bad place to send someone looking for a street.’ He lifts a boot as if to climb it, then puts his foot back on the paving. ‘I might have followed the drawing. I was looking at the arrow, not the end of the line.’"
        "Miles described what he nearly missed in the drawing."
        :after #("follow-turn")
        :pattern "hear the step joke from ?thing")

      (Beat "join-detail" "name-join" beth.id
        "Beth names the two streets again and points out their join from the public paving. ‘A name and a direction do different jobs,’ she says. ‘If I say School Brae but point at our door, you still have a puzzle.’ She smiles at Ewan. ‘That might be useful for a game. For a map, I'd rather make the two agree.’"
        "Beth distinguished a street name from a direction."
        :after #("compare-streets")
        :pattern "name the street join with ?thing")

      (Beat "bread-detail" "hear-bread" miles.id
        "Miles says he likes a clue that can be tested. ‘If I say the bread is by the door, you can go there and see whether I was right. If I say it's somewhere nice, you might be hungry for a long time.’ Ewan asks if there is any bread. Miles pats his empty pocket. ‘That was a clue about a clue.’"
        "Miles described the kind of clue he likes."
        :after #("challenge-turn")
        :pattern "hear the bread clue from ?thing")

      (Beat "clue-detail" "invent-clue" ewan.id
        "Ewan tries a clue on you without moving anything: ‘I have a door but I'm not a house.’ He waits, then points to the little door in his drawing. ‘All right, a drawing of a house is nearly a house.’ Beth suggests asking where the line ends instead. Ewan repeats that version and nods. ‘That's better. You can actually find the answer.’"
        "Ewan improved a clue by making its answer possible to find."
        :after #("challenge-turn")
        :pattern "invent a clue with ?thing")

      (Beat "map-detail" "discuss-map" beth.id
        "Beth holds her hands like the edges of a page. ‘A map doesn't need every door and window,’ she says. ‘It does need the parts that help a reader tell one turn from another.’ Miles asks whether a mistake must always be rubbed out. ‘Not if we can show a reader which way to go,’ Beth says. Ewan likes keeping the first line."
        "Beth explained what she wants a map to show."
        :after #("weigh-routes")
        :pattern "discuss map making with ?thing")

      (Beat "game-detail" "discuss-game" ewan.id
        "Ewan says a game can use a wrong answer without asking anyone to believe it is right. ‘The clue tells you which kind of answer to find,’ he says. Miles offers to make a clue so hard that nobody gets a point. Ewan shakes his head. ‘Then nobody gets a turn at being pleased, either.’ Miles gives him a very small bow."
        "Ewan described how he wants the guessing game to work."
        :after #("weigh-routes")
        :pattern "discuss guessing with ?thing")
    )
    :rooms [road.id "school-brae" home.id shed.id]
    :closed [home.id shed.id]
    :cast {beth.id road.id miles.id road.id ewan.id road.id}
    :props {pad road.id sheet pad bend road.id arrow pad
            display road.id label None grid road.id counter None}
    :local {
      pad (Entity "feature" "the drawing pad" #("pad")
        "A small pad with a raised edge stands on the public paving.")
      sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
        "A pencil line bends toward a little door. The sheet also shows a street join.")
      bend (Entity "feature" "the chalk door" #("chalk door" "door mark")
        "A chalk circle beside the pad has a little door drawn in it.")
      arrow (Entity "feature" "the card arrow" #("arrow")
        "A small card cut into an arrow, with a clear point.")
      display (Entity "feature" "the display" #("display")
        "A low display has a flat top for a sheet of paper.")
      label (Entity "feature" "the street label" #("label")
        "A small label reads School Brae.")
      grid (Entity "feature" "the game grid" #("grid")
        "A few chalk lines make a grid on the paving.")
      counter (Entity "feature" "the wooden counter" #("counter")
        "A flat round wooden counter.")
    }
    :fixtures [pad sheet bend arrow display label grid counter]
    :open-holders {pad "on" bend "on" display "on" sheet "on" grid "on"}
    :aliases {beth.id #("beth") miles.id #("miles") ewan.id #("ewan")}
    :details {
      road.id "Bracken Hill is paved. The front of 27 and the street join can be seen from here."
      "school-brae" "School Brae joins Bracken Hill."
      home.id "A stone home with a high front step and a wooden door."
      shed.id "The bike shed stands on Bracken Hill."
    }
    :answers {
      "where is the drawing sheet" sheet-place
      "where is the card arrow" arrow-place
      "where is the street label" label-place
      "where is the wooden counter" counter-place
      "what happened to the drawing" drawing-state
      "what did they choose" choice-state
      "which streets join" join-state
    }
    :village v))

(setv common #("follow the drawn turn with ewan"
               "compare the bends with beth"
               "challenge the line with ewan"
               "weigh the two ideas with beth"))

(setv walkthroughs
  {"map-end" (+ common
     #("choose the map with beth"
       "set the map out with beth"
       "aim the map arrow with ewan"
       "label the street with beth"
       "invite ewan to read the map"))
   "game-end" (+ common
     #("choose the game with ewan"
       "start the game arrow with ewan"
       "set the counter with miles"
       "answer the door clue with ewan"
       "finish the guessing game with miles"))})

(setv optional-walkthroughs
  {"map-end" (+ common
     #("study the pad edge with ewan"
       "hear the step joke from miles"
       "name the street join with beth"
       "hear the bread clue from miles"
       "invent a clue with ewan"
       "discuss map making with beth"
       "discuss guessing with ewan"
       "go to school brae"
       "go to bracken hill"
       "choose the map with beth"
       "set the map out with beth"
       "aim the map arrow with ewan"
       "label the street with beth"
       "invite ewan to read the map"))
   "game-end" (+ common
     #("study the pad edge with ewan"
       "hear the step joke from miles"
       "name the street join with beth"
       "hear the bread clue from miles"
       "invent a clue with ewan"
       "discuss map making with beth"
       "discuss guessing with ewan"
       "go to school brae"
       "go to bracken hill"
       "choose the game with ewan"
       "start the game arrow with ewan"
       "set the counter with miles"
       "answer the door clue with ewan"
       "finish the guessing game with miles"))})
