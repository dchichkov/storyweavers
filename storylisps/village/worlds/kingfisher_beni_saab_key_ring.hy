"Fia's Roundabout Line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "beni-saab-key-ring")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      workshop (v.fact "leat-boat-workshop")
      road (v.fact "kingfisher-way")
      slab "saab-round-line-slab"
      sheet "saab-round-line-sheet"
      board "saab-round-line-board"
      tray "saab-round-line-tray"
      arrow "saab-round-line-arrow"
      counter "saab-round-line-counter"
      scrap "saab-round-line-scrap")

(assert (and (= (ring.one "owner") beni.id)
             (ring.allowed? "shift" beni.id)
             (= (ring.attribute "base") "steel")))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (in beni.id (fia.targets "parent"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get workshop.fields "access") "staff")
             (= (workshop.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("beni-saab-key-ring" "beni-saab" "fia-saab"
                     "kingfisher-21-kingfisher-way" "leat-boat-workshop"
                     "kingfisher-way"))

(defn ring-place [w] (at-item w ring.id))
(defn drawing-place [w] (at-item w sheet))
(defn arrow-place [w] (at-item w arrow))
(defn counter-place [w] (at-item w counter))

(defn drawing-plan [w]
  (cond
    (in "game-end" w.story) "Fia's round line is a game, with a counter on the drawing."
    (in "map-end" w.story) "Fia's round line is a map, with an arrow beside the drawing."
    (in "game-counter" w.story) "The drawing is in the tray, and the counter is on it."
    (in "map-arrow" w.story) "The drawing and an arrow are on the board."
    (in "game-move" w.story) "The drawing is in the tray. The counter is not on it yet."
    (in "map-move" w.story) "The drawing is on the board. The arrow is not beside it yet."
    (in "choose-game" w.story) "Fia chose a game. The drawing has not moved for that choice yet."
    (in "choose-map" w.story) "Fia chose a map. The drawing has not moved for that choice yet."
    (in "plans" w.story) "Fia can make the line into a map or a game. She has not chosen either."
    True "Fia has not yet decided what to make of the line."))

(defn mistake-state [w]
  (cond
    (in "follow-line" w.story) "Fia followed her line with a finger and found that its round turn joins the line again."
    (in "suggest-erase" w.story) "Fia says the round turn was a mistake, but she wants to see where it goes."
    True "Fia's drawing has a round turn she did not mean to make."))

(defn ring-story [w]
  (cond
    (in "lift-ring" w.story) "Beni put his ring back in his hand after Fia followed the line."
    (in "place-ring" w.story) "Beni set his ring on the drawing so Fia could compare the round turn."
    (in "beni-ring" w.story) "Beni offered to set his ring on the drawing; he has not set it there yet."
    True "Beni has his own ring. Fia's drawing already has a round turn."))

(setv story-type
  (connected-story
    "Fia's Roundabout Line"
    road.id
    "A pencil rolls across the paving, and Fia catches it with her boot. ‘Oh! That wasn't the way I meant to go.’ On a sheet on a low slab, her line makes a round turn and meets itself. Beni stands beside her with his key ring in his hand. A board and a shallow tray wait nearby."
    "Help Fia find a use for the surprising turn in her drawing."
    {"map-end" #("round-line-map" "The drawing stays on the board, with its arrow beside it.")
     "game-end" #("round-line-game" "The drawing stays in the tray, with its counter on it.")}
    #(
      (Beat "suggest-erase" "suggest-erase" fia.id
        "You suggest rubbing out the round turn. Fia puts a hand over the sheet. ‘No, wait. I know I made it by mistake, but I like the way it comes back.’ She lifts her hand again so you can see. ‘If we rub it out now, we won't know where I could have gone.’ Beni bends down to look."
        "Fia wants to explore the mistake instead of erasing it."
        :pattern "suggest erasing the turn to ?thing")

      (Beat "beni-ring" "beni-ring" beni.id
        "Beni holds up his small steel ring. ‘This might show us where the turn begins. I can set it down for a moment.’ Fia says her pencil slipped while she was drawing a road, not while she was trying to draw a ring. Beni smiles. ‘Then let's see how near it came, rather than call it the same shape.’"
        "Beni offered his ring for a comparison."
        :after #("suggest-erase") :pattern "hear the ring idea from ?thing")

      (Beat "place-ring" "place-ring" beni.id
        "At your suggestion, Beni sets his own ring on the sheet, around the most rounded part of Fia's line. The steel is dull in the soft light. The pencil line comes out from under one edge and goes back under another. ‘It doesn't fit all the way,’ Fia says. ‘Good. I thought I had made a perfect circle by accident.’"
        "Beni placed his ring on the drawing."
        :after #("beni-ring") :reveal #(#(ring.id sheet))
        :pattern "compare the turn with ?thing")

      (Beat "follow-line" "follow-line" fia.id
        "Fia follows the pencil line with her finger, stopping at the edge of Beni's ring and picking it up again on the other side. ‘Look! It comes back to the first line, but not at the place I expected.’ She had thought she had drawn a road with an end. Now she can see a way round instead."
        "Fia found where her accidental turn joins the line again."
        :after #("place-ring") :pattern "follow the pencil line with ?thing")

      (Beat "lift-ring" "lift-ring" beni.id
        "Beni lifts his ring from the sheet and closes his fingers around it. ‘There. You can see all your road again.’ A little round patch of paper looks pale beside the pencil marks. Fia leans closer and finds the place where the line joins itself. Beni keeps the ring in his own hand while she looks."
        "Beni lifted his ring from the drawing."
        :after #("follow-line") :reveal #(#(ring.id beni.id))
        :pattern "clear the drawing with ?thing")

      (Beat "trace-line" "trace-line" sheet
        "You follow the line with a fingertip, taking the round turn instead of stopping where Fia meant the road to end. Your finger comes back to the joining place. Fia watches it arrive. ‘That's longer than my first road,’ she says, ‘and it gets you back. Maybe it could be somewhere to go, not just a wrong line.’"
        "The visitor followed the surprising route."
        :after #("lift-ring") :pattern "trace the turn on ?thing")

      (Beat "plans" "plans" fia.id
        "Fia points to the board and then the tray. ‘We could make it a map and put an arrow beside it. Or we could make it a game and move a counter round the line.’ Beni likes the idea of a map he can read from a little way off. Fia likes both ideas and asks you to help her pick one."
        "Fia offered a map or a game."
        :after #("trace-line") :pattern "weigh the two ideas with ?thing")

      (Beat "choose-map" "choose-map" fia.id
        "You choose the map. Fia nods, although she gives the tray one last look. ‘All right. The round part can be a place to turn, and the arrow can show which way we start.’ Beni says he would like to try reading it from the other side of the slab. The sheet is still where it was."
        "Fia chose to make a map."
        :after #("plans") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-move" "map-move" fia.id
        "You and Fia lift the sheet by its edges and set it on the board. It lies flat, with the round turn facing Beni. He steps to the other side and looks down. ‘I can see the line from here,’ he says, ‘but I don't know where you want me to start.’ Fia holds up a small paper arrow."
        "The drawing moved from the slab to the board."
        :after #("choose-map") :reveal #(#(sheet board))
        :pattern "set the map in place with ?thing")

      (Beat "map-arrow" "map-arrow" fia.id
        "Fia lets you set the paper arrow on the board beside the sheet. You point it toward the start of her line, not across the round turn. Beni follows the arrow and then the pencil with his eyes. ‘Now I know which way you mean,’ he says. Fia turns the board a little so all three of you can see."
        "The arrow was placed beside the drawing."
        :after #("map-move") :reveal #(#(arrow board))
        :pattern "aim the map arrow with ?thing")

      (Beat "map-end" "map-end" fia.id
        "Fia asks Beni to follow the map without using his finger. He starts at the arrow, goes round the turn and comes back to the join. ‘I thought I'd miss that little bend,’ he says. Fia grins. ‘I did miss it, the first time.’ She leaves the sheet and arrow on the board for him to look at again."
        "Beni followed Fia's map."
        :after #("map-arrow") :pattern "read the round map with ?thing")

      (Beat "choose-game" "choose-game" fia.id
        "You choose the game. Fia's face lights up. ‘Then the round part can be the long way home. You have to follow every bit of the line.’ Beni had wanted a map, but he asks how a player will know where to start. Fia points to the join. The sheet has not moved from the slab yet."
        "Fia chose to make a game."
        :after #("plans") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-move" "game-move" fia.id
        "You and Fia lift the sheet by its edges and lay it in the shallow tray. The raised sides keep the paper from sliding off when a breeze comes along the road. ‘Now a counter has somewhere to stay if it misses the line,’ Fia says. Beni looks at the join and asks for the first turn."
        "The drawing moved from the slab into the tray."
        :after #("choose-game") :reveal #(#(sheet tray))
        :pattern "set the game in place with ?thing")

      (Beat "game-counter" "game-counter" fia.id
        "Fia gives you a little flat counter, and you set it on the drawing at the join. Beni moves it along the pencil line with one finger. He takes the short way at first. ‘No, the round way!’ Fia calls. He brings it back to the join and tries again, this time following her accidental turn."
        "The counter was placed on the drawing."
        :after #("game-move") :reveal #(#(counter sheet))
        :pattern "start the counter with ?thing")

      (Beat "game-end" "game-end" fia.id
        "Beni brings the counter back to the join by the long way. ‘I wanted a map,’ he says, ‘but I didn't know a road could give me a turn as well.’ Fia laughs and asks you to try next. The counter stays on the drawing in the tray, ready for another trip around the line."
        "Beni tried the game by following the round turn."
        :after #("game-counter") :pattern "finish the round game with ?thing")

      (Beat "save-scrap" "save-scrap" fia.id
        "Fia has a small scrap of paper in her hand. You suggest keeping it for another try at a road. She lays it on the slab, away from the edge, and draws a tiny dot on one corner. ‘That's where the next one can start,’ she says. She leaves the scrap there, separate from the drawing you are working on."
        "Fia set a marked scrap on the slab for another drawing."
        :after #("follow-line") :reveal #(#(scrap slab))
        :pattern "save a fresh start with ?thing")

      (Beat "ask-witness" "ask-witness" beni.id
        "‘I saw the pencil slip,’ Beni says. ‘Fia was trying to make the road go straight. Then the tip went round and met the line again.’ He holds a finger in the air to show the movement. ‘I thought she might be cross, but she wanted to follow it. That surprised me more than the turn did.’"
        "Beni described the earlier pencil slip."
        :after #("follow-line") :pattern "ask what happened earlier to ?thing")

      (Beat "ask-ring" "ask-ring" beni.id
        "Beni opens his hand just enough to show his ring. ‘It's mine. I brought it out with me, and I set it down for the comparison myself.’ He closes his fingers again. ‘The line wasn't quite the same shape, was it? I like that Fia saw the difference instead of making her drawing fit the ring.’"
        "Beni explained the ring comparison."
        :after #("lift-ring") :pattern "ask about the steel ring of ?thing")

      (Beat "ask-first-road" "ask-first-road" fia.id
        "‘I wanted a road that went away and stopped,’ Fia says. ‘I was going to draw a little boat at the end.’ She makes a boat shape in the air with both hands. ‘When my pencil came back to the road, I thought I'd lost the end. Then I saw I could keep going instead.’"
        "Fia described the road she first meant to draw."
        :after #("follow-line") :pattern "ask about the first road of ?thing")

      (Beat "ask-work" "ask-work" beni.id
        "Beni looks toward the boat workshop. ‘When I make something, I usually want to know where each line is going before I start.’ He taps his own palm. ‘But a drawing can let you try a turn before you make anything from it. Fia found one I wouldn't have put there on purpose.’ She gives him a quick smile."
        "Beni compared the drawing with his boat work."
        :after #("trace-line") :pattern "ask about lines at work of ?thing")

      (Beat "ask-turn" "ask-turn" fia.id
        "Fia makes a small round movement with her finger in the air. ‘You can go round and come back to the join. You don't have to pretend there's an end there.’ She pauses. ‘You could go round again, too, if you wanted a very long trip.’ Beni says he would need a rest before the second one."
        "Fia described another way to follow the turn."
        :after #("plans") :pattern "ask about another turn of ?thing")
    )
    :rooms [road.id home.id workshop.id]
    :closed [home.id workshop.id]
    :cast {beni.id road.id fia.id road.id}
    :props {ring.id beni.id slab road.id sheet slab board road.id tray road.id
            arrow None counter None scrap fia.id}
    :local {
      slab (Entity "feature" "the low slab" #("slab")
             "A low slab beside the paved way, with a flat top.")
      sheet (Entity "feature" "the drawing" #("sheet" "road drawing")
              "A sheet of paper with a pencil line and a round turn.")
      board (Entity "feature" "the board" #("board")
              "A flat board with room for a sheet and a small arrow.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray with room for a sheet of paper.")
      arrow (Entity "feature" "the paper arrow" #("arrow")
              "A small paper arrow, with a clear point.")
      counter (Entity "feature" "the flat counter" #("counter")
                "A little flat counter, small enough to follow a pencil line.")
      scrap (Entity "feature" "the paper scrap" #("scrap")
              "A small scrap of paper with a dot near one corner.")}
    :fixtures [ring.id slab sheet board tray arrow counter scrap]
    :open-holders {slab "on" sheet "on" board "on" tray "in"}
    :aliases {beni.id #("beni") fia.id #("fia") ring.id #("ring" "key ring")}
    :answers {
      "where is benis key ring" ring-place
      "where is the drawing" drawing-place
      "where is the arrow" arrow-place
      "where is the counter" counter-place
      "what is fias plan" drawing-plan
      "what was the mistake" mistake-state
      "what happened to the ring" ring-story}
    :village v))

(setv common
  #("suggest erasing the turn to fia"
    "where is benis key ring"
    "hear the ring idea from beni"
    "where is benis key ring"
    "compare the turn with beni"
    "where is benis key ring"
    "follow the pencil line with fia"
    "where is benis key ring"
    "clear the drawing with beni"
    "where is benis key ring"
    "trace the turn on drawing"
    "weigh the two ideas with fia"
    "where is the drawing"))

(setv map-route
  #("choose the map with fia"
    "where is the drawing"
    "set the map in place with fia"
    "where is the drawing"
    "where is the arrow"
    "aim the map arrow with fia"
    "where is the arrow"
    "read the round map with fia"))

(setv game-route
  #("choose the game with fia"
    "where is the drawing"
    "set the game in place with fia"
    "where is the drawing"
    "where is the counter"
    "start the counter with fia"
    "where is the counter"
    "finish the round game with fia"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end"
   (+ common
      #("save a fresh start with fia"
        "ask what happened earlier to beni"
        "ask about the steel ring of beni"
        "ask about the first road of fia"
        "ask about lines at work of beni"
        "ask about another turn of fia")
      map-route)
   "game-end"
   (+ common
      #("save a fresh start with fia"
        "ask about the first road of fia"
        "ask what happened earlier to beni"
        "ask about the steel ring of beni"
        "ask about lines at work of beni"
        "ask about another turn of fia")
      game-route)})
