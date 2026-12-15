"Dev's red hat gives a wrong turn a second life."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "dev-patel-rain-hat")
      dev (v.fact "dev-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      lane (v.fact "haw-lane"))

(assert (= (hat.one "owner") dev.id))
(assert (hat.allowed? "shift" dev.id))
(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("dev-patel-rain-hat" "dev-patel" "kiran-patel"
                     "gorsewell-23-well-steps" "well-steps" "haw-lane")
      tray "hat-route-tray"
      board "hat-route-board"
      sheet "hat-route-drawing"
      strip "hat-route-strip"
      ledge "hat-route-ledge")

(defn hat-place [w]
  (at-item w hat.id))

(defn drawing-place [w]
  (at-item w sheet))

(defn strip-place [w]
  (if (in "cut-strip" w.story)
    (at-item w strip)
    "The narrow strip is still part of Kiran's drawing."))

(defn route-plan [w]
  (cond
    (in "game-choice" w.story)
      "Kiran chose a game along the turn into Haw Lane. The drawing will lose a strip."
    (in "map-choice" w.story)
      "Kiran chose a map on Well Steps, with Dev's hat beside the drawing."
    (in "test-turn" w.story)
      "Kiran has two ideas: make a map here or use the wrong turn for a game."
    True
      "Kiran hasn't chosen what to do with the wrong turn."))

(defn wrong-turn [w]
  (cond
    (in "turn-drawing" w.story)
      "Kiran first followed the line as a route to a red island. Turning the drawing showed that the oval was a hat."
    (in "follow-island" w.story)
      "Kiran followed the line with a finger, but found no island at the end."
    True
      "Kiran thinks the red oval might be an island at the end of the line."))

(defn drawing-state [w]
  (cond
    (in "cut-strip" w.story)
      "Kiran pulled a narrow strip from the drawing for the game, tearing it. The drawing has lost that edge."
    (in "turn-drawing" w.story)
      "The drawing has been turned over and moved to the board. Its edge is still whole."
    True
      "The drawing is on the tray, with the red oval showing."))

(defn people-place [w]
  (+ (at-item w dev.id) " " (at-item w kiran.id)))

(setv story-type
  (connected-story
    "Kiran's Red Island"
    street.id
    "‘An island!’ Kiran points at a red oval on a drawing. Their finger follows a pencil line off the paper and across the tray. But Well Steps is dry, and the line seems to end at the turn into Haw Lane. Dev leans closer. ‘That's a surprising place for water,’ he says. A breeze lifts one corner of the drawing."
    "Find out what Kiran drew, then help make either a map or a game from the wrong turn."
    {"map-end" #("hat-map" "The drawing and Dev's red hat remain together on the board.")
     "game-end" #("hat-game" "Dev's hat marks the turn on Haw Lane; the drawing has lost a narrow strip.")}
    #(
      (Beat "follow-island" "follow-island" kiran.id
        "Kiran tries to follow the line to the island. They step to the turn and stop: Haw Lane is there, but no water and no island. ‘I was so sure,’ they say, looking back at the paper. Dev keeps his place by the tray. Kiran returns to him, confused rather than ready to rub the drawing out."
        "Kiran's first attempt to find the island failed."
        :pattern "follow the island with ?thing")

      (Beat "turn-drawing" "turn-drawing" kiran.id
        "Kiran holds the tray while you lift the drawing onto the board and turn it over. On the back, a few pencil words say red hat, not red island. The paper makes a dry crackle under your hand. Kiran blinks, then laughs. ‘I drew it from the other side and forgot which way the line went.’"
        "The drawing moved from the tray to the board and its other side showed the hat."
        :after #("follow-island")
        :reveal #(#(sheet board))
        :pattern "turn the drawing with ?thing")

      (Beat "ask-oval" "ask-oval" dev.id
        "Dev bends over the board. ‘That might be mine. I left my rain hat at home.’ He makes an oval with his hands, then tilts it as Kiran did in the drawing. Kiran points out the line running past it. ‘I meant to show where we turned, not send anyone to an island,’ they say."
        "Dev recognized the oval as perhaps his rain hat."
        :after #("turn-drawing")
        :pattern "ask ?thing about the oval")

      (Beat "bring-hat" "bring-hat" dev.id
        "Dev goes to his home and comes back with his rain hat in his hand. The red nylon is dull in the soft light, with gray trim around the edge. He holds it beside Kiran's drawing without putting it down. ‘There's no mark on it,’ he says. ‘You gave it a rather more exciting place to sit.’"
        "Dev brought his own hat outside and holds it."
        :after #("ask-oval")
        :reveal #(#(hat.id dev.id))
        :pattern "invite ?thing to bring the hat")

      (Beat "compare-oval" "compare-oval" dev.id
        "Dev holds the hat low while you compare its round edge with the red oval. Kiran has made the oval a little wider, but the shape is easy to recognize now. ‘The line is the odd part,’ Dev says. Kiran traces it back toward the turn. ‘I drew the road as I saw it, then turned the paper around.’"
        "The hat matched the oval; Kiran explained the reversed line."
        :after #("bring-hat")
        :pattern "compare the oval with ?thing")

      (Beat "test-turn" "test-turn" kiran.id
        "You trace the turn on the drawing while Kiran points toward Haw Lane. From this side, the line can lead someone the wrong way. Kiran taps the board. ‘We could show the real turn here. Or we could make the wrong turn part of a game.’ Dev smiles. ‘Either way, let's know which way we're facing.’"
        "The visitor tested the line and Kiran offered a map or a game."
        :after #("compare-oval")
        :pattern "test the turn with ?thing")

      (Beat "mistake-detail" "mistake-detail" kiran.id
        "‘I saw the red shape first,’ Kiran says. ‘Then I made the line fit what I thought it was.’ They hold up a finger and draw an oval in the air. ‘It looked like an island to me until I read the words on the back.’ Dev says he likes the island, even though he has never found it."
        "Kiran described how they were mistaken when they thought the oval was an island."
        :after #("turn-drawing")
        :pattern "ask ?thing about the mistake")

      (Beat "hat-detail" "hat-detail" dev.id
        "‘It's a light nylon hat,’ Dev says. ‘I wear it when I want the rain off my head. The edge is round, and it doesn't have a picture on it.’ He smiles at Kiran. ‘Your picture gave it a whole road of its own.’ Kiran says a hat ought to be allowed an interesting afternoon."
        "Dev described his hat and its use."
        :after #("bring-hat")
        :pattern "ask ?thing about the hat")

      (Beat "back-detail" "back-detail" kiran.id
        "Kiran says they wrote the words on the back so they would remember what the red shape was. ‘Then I looked at the front and forgot to read them.’ Their voice grows small for a moment. Dev answers, ‘You remembered to draw the words somewhere. That gave us another way to find out.’ Kiran grins at him."
        "Kiran explained the words on the back."
        :after #("turn-drawing")
        :pattern "ask ?thing about the words")

      (Beat "road-detail" "road-detail" dev.id
        "Dev points along Well Steps and then toward Haw Lane. ‘The roads join at that turn,’ he says. ‘A line on paper can show it, but you have to know which way the paper is facing.’ Kiran holds both hands up as if they were roads and turns around. ‘That was my problem,’ they say."
        "Dev pointed out where the two public streets join."
        :after #("test-turn")
        :pattern "ask ?thing about the roads")

      (Beat "game-detail" "game-detail" kiran.id
        "‘A game needs a way to tell a wrong turn from a right one,’ Kiran says. They suggest a strip of the drawing as a small sign, with the red hat at the other end. ‘But I'd have to tear the strip off. I can't make the edge whole again just by putting the pieces close.’"
        "Kiran explained the strip and its cost."
        :after #("test-turn")
        :pattern "ask ?thing about the game")

      (Beat "rain-detail" "rain-detail" dev.id
        "Dev looks up at the pale sky. ‘It isn't raining now. That's why I can spare the hat for a little while.’ He rubs a thumb across his palm. ‘If rain comes later, I'll want it back.’ Kiran says they can make the hat a stop on the route rather than a prize for anyone to keep."
        "Dev said he can spare the hat for a little while."
        :after #("bring-hat")
        :pattern "ask ?thing about rain")

      (Beat "map-choice" "map-choice" kiran.id
        "Kiran chooses the map. ‘Let's show the turn as it really is, and put the hat beside it. Someone can stand here and compare the two.’ Dev agrees to set down his hat himself. He still has it in his hand. Kiran points to an open space on the board, leaving the pencil line clear."
        "Kiran chose the map; Dev has not put down his hat."
        :after #("test-turn")
        :group "route-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-hat" "map-hat" dev.id
        "Dev lowers his hat onto the board beside the drawing, red side up. The oval in the picture and the real hat sit close enough to compare without either covering the line. Kiran leans over them. ‘The island has come home,’ they say. Dev taps the board beside the hat. ‘And the road is still visible.’"
        "Dev placed his hat on the board beside the drawing."
        :after #("map-choice")
        :reveal #(#(hat.id board))
        :pattern "set the hat beside the map with ?thing")

      (Beat "map-trace" "map-trace" kiran.id
        "You trace from Well Steps to Haw Lane on the drawing, then point to the real turn. Kiran watches from the other side of the board. ‘Now I can tell which way to hold it,’ they say. They add a small arrow in pencil beside the line, away from the red oval. Dev follows it with his eyes."
        "Kiran added an arrow showing the turn on the map."
        :after #("map-hat")
        :pattern "trace the map with ?thing")

      (Beat "map-end" "map-end" dev.id
        "Dev stands back while Kiran looks from the board to the road and back again. ‘I can leave the hat here for a little while,’ he says. Kiran points to the arrow rather than the oval this time. A breeze moves the paper's edge, but the hat and drawing remain side by side on the board."
        "The map is ready to compare with the turn and the hat."
        :after #("map-trace")
        :pattern "finish the map with ?thing")

      (Beat "game-choice" "game-choice" kiran.id
        "Kiran chooses the game. ‘The wrong turn can be the first turn. Then the player has to find the red hat at the real one.’ They look at the edge of the drawing. ‘I'll need a strip for a sign. That means the drawing won't have its whole edge afterward.’ Dev waits for them to decide."
        "Kiran chose the game; nothing has been torn or moved yet."
        :after #("test-turn")
        :group "route-choice"
        :pattern "choose the game with ?thing")

      (Beat "cut-strip" "cut-strip" kiran.id
        "Kiran folds a narrow edge of the drawing back and forth. You hold the rest flat while they tear along the fold. The sound is louder than either of you expects. Kiran lays the strip on the tray and looks at the uneven edge left on the drawing. ‘Oh. That's a real piece gone,’ they say, and touch the gap."
        "Kiran pulled a strip from the drawing, tearing it, and placed the strip on the tray."
        :after #("game-choice")
        :reveal #(#(strip tray))
        :pattern "tear the strip with ?thing")

      (Beat "game-route" "game-route" kiran.id
        "Kiran draws a small arrow on the strip, pointing toward Haw Lane. They leave it on the tray for a player starting here. ‘Follow the wrong island line first, then find the hat at the turn,’ they say. Dev carries his hat as he and Kiran walk into Haw Lane. You can follow them there."
        "Kiran left the arrow strip on the tray; Kiran and Dev went to Haw Lane."
        :after #("cut-strip")
        :reveal #(#(dev.id lane.id) #(kiran.id lane.id))
        :pattern "start the route with ?thing")

      (Beat "game-hat" "game-hat" dev.id
        "At the turn, Dev sets his hat on a low ledge beside the public way. Its red top is easy to see against the gray surface. Kiran walks a few steps away and looks back. ‘There it is! The island that isn't an island.’ Dev asks them to point back toward the drawing; they find the way at once."
        "Dev placed his hat on the ledge at the Haw Lane turn."
        :after #("game-route")
        :reveal #(#(hat.id ledge))
        :pattern "set the hat at the turn with ?thing")

      (Beat "game-end" "game-end" kiran.id
        "Kiran takes the first turn of the game, pointing back toward Well Steps before finding the red hat again. ‘I nearly went the wrong way even when I knew,’ they say. Dev laughs. The hat stays on the ledge for another turn. Back on the board, the drawing is missing the strip Kiran used for the sign."
        "Kiran played the first turn; the hat remains on the ledge."
        :after #("game-hat")
        :pattern "finish the game with ?thing")
      )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {dev.id street.id kiran.id street.id}
    :props {hat.id home.id
            tray street.id
            board street.id
            sheet tray
            strip None
            ledge lane.id}
    :local {
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray beside the public way.")
      board (Entity "feature" "the drawing board" #("board")
        "A flat board with space for a drawing and a hat.")
      sheet (Entity "feature" "Kiran's drawing" #("drawing")
        "A pencil drawing with a red oval and a line.")
      strip (Entity "feature" "the paper strip" #("strip")
        "A narrow strip of paper with a pencil arrow.")
      ledge (Entity "feature" "the low ledge" #("ledge")
        "A gray ledge beside the public way at the turn.")
      }
    :fixtures [hat.id tray board sheet strip ledge]
    :open-holders {tray "on" board "on" ledge "on"}
    :aliases {dev.id #("dev") kiran.id #("kiran") hat.id #("hat" "rain hat")}
    :answers {
      "where is devs hat" hat-place
      "where is the drawing" drawing-place
      "where is the strip" strip-place
      "what is the plan" route-plan
      "what happened to the island" wrong-turn
      "what happened to the drawing" drawing-state
      "where are dev and kiran" people-place}
    :village v))

(setv common
  #("follow the island with kiran"
    "where is the drawing"
    "turn the drawing with kiran"
    "where is the drawing"
    "ask dev about the oval"
    "where is devs hat"
    "invite dev to bring the hat"
    "where is devs hat"
    "compare the oval with dev"
    "test the turn with kiran"))

(setv map-route
  #("choose the map with kiran"
    "where is devs hat"
    "set the hat beside the map with dev"
    "where is devs hat"
    "trace the map with kiran"
    "finish the map with dev"))

(setv game-route
  #("choose the game with kiran"
    "where is the strip"
    "tear the strip with kiran"
    "where is the strip"
    "where are dev and kiran"
    "start the route with kiran"
    "where are dev and kiran"
    "go to haw lane"
    "where is devs hat"
    "set the hat at the turn with dev"
    "where is devs hat"
    "finish the game with kiran"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv extra
  #("ask kiran about the mistake"
    "ask dev about the hat"
    "ask kiran about the words"
    "ask dev about the roads"
    "ask kiran about the game"
    "ask dev about rain"))

(setv optional-walkthroughs
  {"map-end" (+ common extra map-route)
   "game-end" (+ common extra game-route)})
