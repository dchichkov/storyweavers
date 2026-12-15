"A wrong turn on Jo's page finds two places to go."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "jo-reed-pencil")
      jo (v.fact "jo-reed")
      em (v.fact "em-daw")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      spinney (v.fact "church-spinney")
      sheet "jo-turn-sheet"
      board "jo-turn-board"
      rail "jo-turn-rail"
      stone "jo-turn-stone"
      counter "jo-turn-counter")

(assert (and (= (pencil.one "owner") jo.id)
             (pencil.allowed? "lend" jo.id)
             (pencil.allowed? "shift" jo.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "hue") "blue")
             (= (get pencil.fields "use") "write")))
(assert (and (= (get jo.fields "pronouns") "they")
             (= (get em.fields "pronouns") "they")))
(assert (and (in spinney.id (street.targets "joins"))
             (= (street.attribute "access") "open")))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)))

(setv entry-room street.id
      anchor-facts #("jo-reed-pencil" "jo-reed" "em-daw"
                     "dovecote-21-dove-street" "dove-street" "church-spinney"))

(defn pencil-place [w] (at-item w pencil.id))
(defn sheet-place [w] (at-item w sheet))
(defn jo-place [w] (at-item w jo.id))
(defn counter-place [w] (at-item w counter))

(defn fork-state [w]
  (cond
    (in "compare-bend" w.story)
    "Jo found that the real bend continues into Church Spinney. The extra fork is a pencil line, not another street."
    (in "read-fork" w.story)
    "Em read the extra line as a fork. Jo isn't sure it belongs on the drawing."
    (in "steady-sheet" w.story)
    "Jo's pencil slipped as the corner lifted. There is an extra line by the bend."
    True
    "A lifted corner has carried Jo's pencil past the bend on the drawing."))

(defn plan-state [w]
  (cond
    (in "choose-map" w.story)
    "Jo and Em chose to make a map from the drawing."
    (in "choose-game" w.story)
    "Jo and Em chose to make a game from the drawing."
    (in "weigh-ideas" w.story)
    "There are two ideas: mark the real way on a map, or use the extra line in a game."
    True
    "No plan for the extra line has been chosen."))

(defn drawing-state [w]
  (cond
    (in "try-game" w.story)
    "The old line is part of an open game, with Em's counter resting on the sheet."
    (in "open-game" w.story)
    "The folded sheet is open as a game. Its old line is a route for the counter."
    (in "fold-game" w.story)
    "Jo has folded the sheet for a game; the old line is inside."
    (in "mark-map" w.story)
    "Jo has marked the real bend on the map. The extra line is still visible beside it."
    True
    "The drawing shows a bend and the extra line made when the corner lifted."))

(defn em-memory [w]
  (cond
    (in "compare-bend" w.story)
    "Em saw the line on the page and first read it as a fork. Jo later checked the real bend; Em did not go along for that check."
    (in "read-fork" w.story)
    "Em saw the line on the page and read it as a fork. The real bend has not yet been checked."
    True
    "Em has not yet said what they make of the extra line."))

(setv story-type
  (connected-story
    "Jo's Turn That Wasn't There"
    street.id
    "Jo is halfway through drawing a route when the sheet lifts. Their blue pencil runs past the bend and makes a sharp new line. Em leans over the board. ‘Oh! Is that another way?’ Jo catches the corner before it lifts again, but the line is already there. Across the paved street, the real bend leads out of sight."
    "Find out where the line goes, then help Jo and Em give the drawing a use."
    {"map-end" #("a-map-on-the-rail"
                  "The map stays open on the rail, with the extra line still visible beside Jo's marked bend.")
     "game-end" #("a-game-on-the-stone"
                   "The game stays open on the stone, with Em's counter on its first turn.")}
    #(
      (Beat "steady-sheet" "steady-corner" jo.id
        "You hold the corner flat while Jo lifts the pencil. The paper makes a dry little sound against the board. ‘I was trying to draw the bend,’ they say. ‘That bit went on when the paper moved.’ Em follows the new line with a finger, stopping just short of the edge. Jo looks from the page to the street, then back again."
        "Jo showed where the pencil slipped." :pattern "steady the corner with ?thing")
      (Beat "read-fork" "read-extra-line" em.id
        "Em turns their head to read the drawing from the other side. ‘It looks like a fork to me. One way must go past the bend and the other must go somewhere else.’ Jo gives a quick smile, but doesn't agree. ‘I only meant to draw one way. Would you mind waiting while I see what the street actually does?’"
        "Em thought the extra line was a second way."
        :after #("steady-sheet") :pattern "read the extra line with ?thing")
      (Beat "walk-bend" "follow-bend" jo.id
        "Jo leaves the sheet on the board and sets off toward Church Spinney, keeping their pencil in hand. ‘Come along the bend,’ they call. ‘We can see it from there, without guessing from the page.’ Em stays by the board, with a hand near the loose corner. Jo goes ahead as far as the joining street and waits there for you."
        "Jo went to Church Spinney to check the bend."
        :after #("read-fork") :reveal #(#(jo.id spinney.id))
        :pattern "follow the bend with ?thing")
      (Beat "compare-bend" "compare-turn" jo.id
        "From Church Spinney, Jo points back along the paved way. ‘There. Dove Street bends into this street. I can't see another street coming off it where I drew that line.’ They trace the shape in the air, then stop at the place where the pencil ran on. ‘Em read what was on the paper. I drew something that wasn't there.’"
        "Jo checked the actual joining streets and found no second fork."
        :after #("walk-bend") :pattern "compare the turn with ?thing")
      (Beat "return-bend" "return-bend" jo.id
        "Jo takes one more look along the bend, then starts back toward Em. ‘I don't want to rub it all out yet,’ they say. ‘That line made us come and see.’ Their boots sound on the pavement as they go ahead to Dove Street. The drawing is still with Em; you can follow Jo back along the same public way."
        "Jo returned to Dove Street ahead of the visitor."
        :after #("compare-bend") :reveal #(#(jo.id street.id))
        :pattern "return along the bend with ?thing")
      (Beat "weigh-ideas" "weigh-ideas" em.id
        "Em listens to Jo's account and laughs at their own guess. ‘I was so sure there were two ways! Could we make the real turn clear and leave the odd line beside it?’ Jo has another idea: fold the page into a little game and let the odd line be a route. They both look at you. Neither has moved the sheet."
        "Em suggested a map; Jo suggested a game."
        :after #("return-bend") :pattern "weigh the ideas with ?thing")

      (Beat "choose-map" "choose-map" em.id
        "You choose Em's idea: make a map that shows the real turn. Em nods, pleased, and Jo holds the pencil ready. ‘The extra line can stay,’ Jo says. ‘I'll make the way we walked clear beside it.’ The sheet remains on the board. Em points toward a low rail where the finished map could be opened for someone to read."
        "The group chose a map, without moving the sheet."
        :after #("weigh-ideas") :group "drawing-choice"
        :pattern "choose the map with ?thing")
      (Beat "point-bend" "point-real-bend" jo.id
        "You put a finger by the bend on the page and follow the curve you saw from Church Spinney. Jo watches closely. ‘So this line carries on,’ they say, ‘and this little one is the one my hand made by mistake.’ Em leans in from the other side. Jo keeps the pencil above the paper while you finish showing the turn."
        "The visitor showed Jo which line follows the real bend."
        :after #("choose-map") :pattern "point out the real bend to ?thing")
      (Beat "mark-map" "mark-real-way" jo.id
        "Jo draws a small arrow along the real bend and writes Church Spinney beside it. Their blue pencil makes a soft sound on the paper. They put a short cross by the extra line, leaving it easy to see. Em reads the page again. ‘Now I know which way you mean,’ they say. Jo holds the corner while you look."
        "Jo marked the real way and crossed the extra line."
        :after #("point-bend") :pattern "mark the real way with ?thing")
      (Beat "raise-map" "raise-map" sheet
        "You lift the sheet from the board and spread it on the low rail. Jo holds one end while you settle the other. The arrow and the crossed line both face up; the bend can be read from the street side. Em steps back to look. ‘I can see where I went wrong now,’ they say, with a smile."
        "The visitor moved the map from the board to the rail."
        :after #("mark-map") :reveal #(#(sheet rail))
        :pattern "raise ?thing to the rail")
      (Beat "rest-pencil" "rest-pencil" jo.id
        "Jo lays the blue pencil on the board where the sheet was. They turn it so it won't roll against the edge, then look at the map on the rail. ‘I can take it home when we're done,’ they say. Em points at the little cross but doesn't touch the pencil. There is room on the board for Jo to pick it up again."
        "Jo placed their pencil on the board."
        :after #("raise-map") :reveal #(#(pencil.id board))
        :pattern "ask ?thing to rest the pencil")
      (Beat "map-end" "finish-map" em.id
        "Em follows the arrow with a finger in the air, not quite touching the page. ‘The turn is clear, and the funny line is still there. I like that.’ Jo stands beside them, looking at the drawing from the street. A breeze lifts one corner against the rail; you and Jo settle it together, leaving the map open to read."
        "The map remains open on the rail."
        :after #("rest-pencil") :pattern "finish the map with ?thing")

      (Beat "choose-game" "choose-game" em.id
        "You choose Jo's idea: use the extra line in a game. Em's eyes grow bright. ‘Then my wrong turn can be the first one!’ Jo smiles and says they can fold the page so the line runs across a small playing space. They haven't touched the sheet yet. Em keeps a little counter ready in their hand while Jo considers the fold."
        "The group chose a game, without moving the sheet."
        :after #("weigh-ideas") :group "drawing-choice"
        :pattern "choose the game with ?thing")
      (Beat "fold-game" "fold-game" jo.id
        "Jo lifts the sheet from the board and folds it in their hands. The paper makes a crackle at the crease. ‘I want the odd line inside until we're ready,’ they say. ‘Then we can open it and see where it takes the counter.’ Em watches the edges meet and keeps the counter in their hand. Jo holds the folded sheet for a moment."
        "Jo lifted and folded the sheet."
        :after #("choose-game") :reveal #(#(sheet jo.id))
        :pattern "fold the game with ?thing")
      (Beat "open-game" "open-game" jo.id
        "Jo opens the folded sheet on the flat stone. The crease crosses the old line, making a place for a turn. ‘Start on the line and stop at the crease,’ they say. ‘Then choose which way to go next.’ They keep their pencil in hand. Em crouches beside the stone and holds out the small counter, eager to try."
        "Jo opened the game sheet on the stone."
        :after #("fold-game") :reveal #(#(sheet stone))
        :pattern "open the game with ?thing")
      (Beat "try-game" "try-game" em.id
        "At your suggestion, Em sets the counter on the sheet and slides it along the extra line to the crease. ‘I thought this was a real fork,’ they say. ‘Now I get to choose one.’ Jo points to either side of the fold. Em chooses the side nearest the bend and leaves the counter there, waiting to see what you will do next."
        "Em placed the counter on the game sheet."
        :after #("open-game") :reveal #(#(counter sheet))
        :pattern "try the first turn with ?thing")
      (Beat "game-end" "finish-game" jo.id
        "You trace a second turn in the air above the paper. Jo follows it with their eyes and laughs. ‘That goes right across my first bend!’ Em leaves the counter where it stopped, ready for another turn. Jo keeps the pencil, and the open sheet rests on the stone. The little route can go somewhere quite different from the street."
        "The game remains open on the stone with the counter on it."
        :after #("try-game") :pattern "finish the game with ?thing")

      (Beat "pencil-story" "hear-pencil-story" jo.id
        "Jo tells you that the pencil is theirs. ‘It's the blue one I keep at my desk at home. I brought it out because I wanted to draw this bend while I could see it.’ They smile at the thought of the long extra line. ‘It writes just as well when I hold the paper still. The paper had other ideas.’"
        "Jo described their pencil and why they brought it."
        :pattern "hear about the pencil from ?thing")
      (Beat "em-memory" "hear-em-memory" em.id
        "Em remembers following the line on the page with a finger. ‘I saw the mark, not another street. I should have said it looked like a fork instead of being so sure.’ They lift their hand and draw a small turn in the air. ‘Still, it was a good enough question to send Jo to the bend for a look.’"
        "Em described the mistake as a reading of the page."
        :after #("compare-bend") :pattern "hear what the line meant to ?thing")
      (Beat "bend-memory" "hear-bend-memory" jo.id
        "Jo remembers standing at the joining street and tracing the bend in the air. ‘I thought I knew the shape already. Looking back made the difference easy to see.’ They curl a finger to show the turn, then lift it away where the extra line would begin. ‘That second bit was on my page, not on the street I checked.’"
        "Jo described what they saw at the bend."
        :after #("compare-bend") :pattern "hear about the bend from ?thing")
      (Beat "paper-idea" "hear-paper-idea" jo.id
        "Jo runs a thumb along the edge of their board. ‘I nearly started a fresh page as soon as the pencil slipped. Then Em saw a fork, and I wanted to know why it looked so real.’ They pause. ‘A sheet can hold a wrong line and still be useful. I didn't know what we'd do with it when we went to look.’"
        "Jo explained why they kept the marked page."
        :after #("weigh-ideas") :pattern "hear about the page from ?thing")
      )
    :rooms [street.id spinney.id home.id]
    :closed [home.id]
    :cast {jo.id street.id em.id street.id}
    :props {pencil.id jo.id
            board street.id rail street.id stone street.id
            sheet board counter em.id}
    :local {board (Entity "feature" "drawing board" #("board")
                    "A small board with a flat face and an edge.")
            rail (Entity "feature" "low rail" #("rail")
                   "A low rail beside the public path, broad enough for a sheet.")
            stone (Entity "feature" "flat stone" #("stone")
                    "A flat stone beside the path, with a dry upper face.")
            sheet (Entity "feature" "drawing sheet" #("sheet" "page")
                    "A sheet of paper with Jo's pencil drawing on it.")
            counter (Entity "feature" "small counter" #("counter")
                      "A small, round counter for a game.")}
    :fixtures [pencil.id board rail stone sheet counter]
    :open-holders {board "on" rail "on" stone "on" sheet "on"}
    :aliases {jo.id #("jo") em.id #("em") pencil.id #("pencil")}
    :details {street.id "Dove Street bends toward Church Spinney. The paved public path runs beside it."
              spinney.id "From Church Spinney you can look back along the bend into Dove Street."
              home.id "Jo's family home stands on Dove Street."}
    :answers {"where is jos pencil" pencil-place
              "where is the sheet" sheet-place
              "where is jo" jo-place
              "where is the counter" counter-place
              "what happened to the fork" fork-state
              "what has been chosen" plan-state
              "what is on the sheet" drawing-state
              "what did em see" em-memory}
    :village v))

(setv common
  #("steady the corner with jo"
    "what happened to the fork"
    "read the extra line with em"
    "where is jo"
    "follow the bend with jo"
    "where is jo"
    "go to church spinney"
    "compare the turn with jo"
    "what happened to the fork"
    "where is jo"
    "return along the bend with jo"
    "where is jo"
    "go to dove street"
    "weigh the ideas with em"))

(setv map-route
  #("choose the map with em"
    "what has been chosen"
    "point out the real bend to jo"
    "mark the real way with jo"
    "what is on the sheet"
    "where is the sheet"
    "raise sheet to the rail"
    "where is the sheet"
    "where is jos pencil"
    "ask jo to rest the pencil"
    "where is jos pencil"
    "finish the map with em"))

(setv game-route
  #("choose the game with em"
    "what has been chosen"
    "where is the sheet"
    "fold the game with jo"
    "where is the sheet"
    "what is on the sheet"
    "where is the sheet"
    "open the game with jo"
    "where is the sheet"
    "where is the counter"
    "try the first turn with em"
    "where is the counter"
    "what is on the sheet"
    "finish the game with jo"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end" (+ common
                #("hear about the pencil from jo"
                  "hear what the line meant to em"
                  "hear about the bend from jo"
                  "hear about the page from jo"
                  "what did em see")
                map-route)
   "game-end" (+ common
                 #("hear about the pencil from jo"
                   "hear what the line meant to em"
                   "hear about the bend from jo"
                   "hear about the page from jo"
                   "what did em see")
                 game-route)})
