"Meera's wrong turn becomes a route or a game."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "meera-patel-chalk-box")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      road (v.fact "well-steps"))

(assert (= (box.one "owner") meera.id))
(assert (and (= (box.attribute "base") "card")
             (box.allowed? "lend" meera.id)))
(assert (and (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "haw-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("meera-patel-chalk-box" "meera-patel" "kiran-patel"
                     "gorsewell-23-well-steps" "well-steps")
      near "chalk-turn-near-paving"
      far "chalk-turn-far-paving"
      crate "chalk-turn-crate"
      wrong "chalk-turn-wrong-line"
      marker "chalk-turn-paper-marker"
      chalk "chalk-turn-piece"
      detour "chalk-turn-detour"
      arrow "chalk-turn-far-arrow"
      squares "chalk-turn-squares"
      circle "chalk-turn-circle"
      rubbing "chalk-turn-rubbing"
      testmark "chalk-turn-test-mark")

(defn box-place [w]
  (at-item w box.id))

(defn marker-place [w]
  (at-item w marker))

(defn chalk-place [w]
  (if (in "lend-chalk" w.story)
    (at-item w chalk)
    "Meera hasn't lent you a piece of chalk yet."))

(defn drawing-state [w]
  (cond
    (in "far-arrow" w.story)
      "The first line still points at the crate. A detour and a far arrow now show another way."
    (in "draw-detour" w.story)
      "The first line still points at the crate. A new line bends around it, but there is no far arrow yet."
    (in "draw-circle" w.story)
      "The first line still points at the crate. The squares and a circle make a game on the near paving."
    (in "draw-squares" w.story)
      "The first line still points at the crate. The new squares are on the near paving."
    (in "compare-corners" w.story)
      "Meera found that her first line points at the crate, not around it. She hasn't changed that line."
    True
      "A chalk line bends toward the crate. Meera and Kiran haven't yet compared the turn."))

(defn plan-state [w]
  (cond
    (in "choose-map" w.story) "You chose to make a route around the crate."
    (in "choose-game" w.story) "You chose to make a game on this side of the crate."
    (in "weigh-routes" w.story) "A route and a game are both possible. You haven't chosen one."
    True "Nobody has chosen what to make from the wrong turn."))

(defn far-state [w]
  (cond
    (in "far-arrow" w.story)
      "The far paving has an arrow on it. The crate still stands between the two patches."
    (in "walk-detour" w.story)
      "Kiran carried the paper marker around the crate to the far paving. There is no arrow there yet."
    True
      "The crate hides some of the far paving from the first line. You can go around it, but haven't taken the marker there."))

(setv story-type
  (connected-story
    "Meera's Turn at the Crate"
    road.id
    "A white line runs across the paving and turns straight into a wooden crate. Kiran follows it with one finger, stops at the crate, and laughs. ‘The road doesn't go through that!’ Meera stands beside them with her small gray chalk box. She looks from the line to the space beyond the crate. A paper marker rests near the wrong turn."
    "Help Meera and Kiran make something useful or fun from the wrong turn."
    {"map-end" #("chalk-route" "The route bends around the crate and ends at an arrow on the far paving.")
     "game-end" #("chalk-game" "The game stays on the near paving, with the paper marker in a chalk square.")}
    #(
      (Beat "notice-bend" "notice-bend" meera.id
        "Meera crouches beside the line. Chalk dust has caught in the rough paving, making the turn look bright and certain. ‘I wanted to show Kiran a way past the crate,’ she says. ‘From here I thought the far edge was farther left.’ Kiran puts a finger at the bend. Their finger stops against the wood. Meera's quick smile turns into a frown."
        "Meera wanted to draw a way past the crate."
        :pattern "notice the bend with ?thing")
      (Beat "follow-line" "follow-line" kiran.id
        "Kiran follows the line again, this time with the paper marker. They stop it just short of the crate and leave it on the near paving. ‘A boat could go under a bridge,’ they say. ‘This isn't a bridge.’ From the bend, the crate hides part of the paving on the other side. Kiran leans, but can't see the whole far edge."
        "Kiran followed the first line to the crate."
        :after #("notice-bend") :pattern "follow the line with ?thing")
      (Beat "compare-corners" "compare-corners" meera.id
        "You point to the corner Meera used as her guide. She looks around the crate and back at her line. ‘Oh. I drew toward the near corner as if it were the far one.’ She taps her forehead with a finger covered in chalk. Kiran asks whether the line has to go. Meera shakes her head. ‘Not yet. It might tell us where we started.’"
        "Meera found the corner she thought was the far one."
        :after #("follow-line") :pattern "compare the corners with ?thing")
      (Beat "lend-chalk" "lend-chalk" meera.id
        "Meera opens her gray card box and offers you one small piece of chalk. ‘You can use this piece,’ she says, placing it in your hand. ‘I'll keep the box.’ The chalk feels dry and leaves a pale mark on your thumb. Kiran holds up both hands, eager to show a turn, but waits to see what you and Meera decide to draw."
        "Meera lent the visitor one piece and kept her box."
        :after #("compare-corners")
        :reveal #(#(chalk "pack"))
        :pattern "ask ?thing for chalk")
      (Beat "test-gap" "test-gap" kiran.id
        "Kiran walks a little way along the near edge of the crate and points around its end. There is room to pass, but the end of the first line can't be seen from every part of the far patch. ‘If we want a route, someone has to go around before they can mark that side,’ they say. Meera looks past them, measuring the distance with her eyes."
        "Kiran found a way around the crate."
        :after #("compare-corners") :pattern "test the gap with ?thing")
      (Beat "weigh-routes" "weigh-routes" meera.id
        "Meera holds out two fingers. ‘We could draw a bend around the crate and an arrow beyond it. That would make my mistake into a route.’ Kiran raises one finger of their own. ‘Or squares here, with the crate as the end of the game.’ Meera grins. ‘Your choice. Neither needs us to move the crate.’ The paper marker is still beside the first line."
        "Meera and Kiran offered a route and a game."
        :after #("lend-chalk" "test-gap") :pattern "weigh the routes with ?thing")

      (Beat "choose-map" "choose-map" meera.id
        "‘The route,’ you say. Meera looks pleased. ‘Then let's make the turn show the right way, even if my first line didn't.’ Kiran traces a bend in the air, going around the end rather than through the wood. The chalk lines and the paper marker have not moved. Meera waits for you to make the first new mark on the near paving."
        "The visitor chose the route."
        :after #("weigh-routes") :group "chalk-choice"
        :pattern "choose the route with ?thing")
      (Beat "draw-detour" "draw-detour" meera.id
        "You set the chalk beside the wrong line and draw a broad bend toward the open end of the crate. The chalk catches, skips, and leaves a little cloud on your fingers. Meera crouches to follow it. ‘That's the corner I meant,’ she says. The old line still runs straight to the wood; the new bend starts beside it."
        "The visitor drew a detour on the near paving."
        :after #("choose-map") :carry #(chalk)
        :reveal #(#(detour near))
        :pattern "draw the detour with ?thing")
      (Beat "walk-detour" "walk-detour" kiran.id
        "Kiran picks up the paper marker and follows your new bend around the end of the crate. You walk with them. On the far paving they set the marker down and turn back. From here the near end of the line is hidden by the wood. ‘We need something on this side too,’ they call. Meera comes around to see where they have stopped."
        "Kiran carried the marker to the far paving."
        :after #("draw-detour")
        :reveal #(#(marker far))
        :pattern "walk the detour with ?thing")
      (Beat "far-arrow" "far-arrow" meera.id
        "You kneel by the paper marker and draw an arrow on the far paving, pointing away from the crate. Meera watches its two short arms meet. ‘Now someone coming around can see where to continue.’ She walks a few steps back toward the crate and looks again. The arrow is clear from this side, though the crate still hides the first bend."
        "The visitor drew an arrow on the far paving."
        :after #("walk-detour") :carry #(chalk)
        :reveal #(#(arrow far))
        :pattern "draw the far arrow with ?thing")
      (Beat "map-end" "map-end" kiran.id
        "Kiran starts at the old line, takes the new bend, and comes around to the arrow. They stop beside the paper marker. ‘The wrong line is still there,’ they say, ‘but the other one gets me here.’ Meera brushes chalk from her sleeve. ‘Next time I'll look around the corner before I draw it.’ Kiran points down the street and asks where a longer route might go."
        "Kiran followed the new route to the far arrow."
        :after #("far-arrow") :pattern "follow the finished route with ?thing")

      (Beat "choose-game" "choose-game" kiran.id
        "‘The game,’ you say. Kiran's face lights up. ‘Good. The crate can be the end, not a thing we have to get through.’ Meera turns the small piece of chalk in your fingers so its flat side faces the paving. Nothing has been drawn or moved by the choice. Kiran points to a clear space beside the first line and waits."
        "The visitor chose the game."
        :after #("weigh-routes") :group "chalk-choice"
        :pattern "choose the game with ?thing")
      (Beat "draw-squares" "draw-squares" kiran.id
        "You draw a row of chalk squares on the near paving, stopping well before the crate. Kiran counts them aloud, then asks for one wider square at the end. Meera suggests leaving the wrong line beside them as a starting line. You step back to look. The white squares are uneven, but there is room for the paper marker in each one."
        "The visitor drew game squares on the near paving."
        :after #("choose-game") :carry #(chalk)
        :reveal #(#(squares near))
        :pattern "draw the squares with ?thing")
      (Beat "slide-marker" "slide-marker" kiran.id
        "Kiran sets a finger behind the paper marker and gives it a short push. It slides over the paving and stops inside one of the chalk squares. ‘Not the end one!’ they say. ‘That's all right. I get another turn after you.’ Meera bends to see that an edge of the paper is inside the line, then lets Kiran make the call."
        "Kiran slid the paper marker into the game squares."
        :after #("draw-squares")
        :reveal #(#(marker squares))
        :pattern "slide the marker with ?thing")
      (Beat "draw-circle" "draw-circle" meera.id
        "Meera suggests a chalk circle beside the wide end square. ‘You could turn there instead of going on to the crate.’ You draw it, and Kiran tries the turn with their finger, from a square to the circle and back. ‘A boat turning in a very small pool,’ they say. The paper marker stays where Kiran slid it while you finish the circle."
        "The visitor added a turning circle to the game."
        :after #("slide-marker") :carry #(chalk)
        :reveal #(#(circle near))
        :pattern "draw the turning circle with ?thing")
      (Beat "game-end" "game-end" kiran.id
        "Kiran points from the starting line to the squares and then to the circle. ‘One turn out, one turn back,’ they say. ‘We'll see who can get the marker into the wide square.’ Meera laughs and offers to go after you. The marker remains in its first square, and the crate stands beyond the game without being part of the route."
        "Kiran is ready to play the game on the near paving."
        :after #("draw-circle") :pattern "start the chalk game with ?thing")

      (Beat "mistake-story" "mistake-story" kiran.id
        "Kiran points at the first bend. ‘I thought Meera had drawn a secret way through the crate. I was going to follow it all the way.’ They hold their hands apart to show the width of their imagined opening, then bring them together. ‘There wasn't one.’ Meera laughs. ‘You found my mistake before I did. I was looking at the line, not the wood.’"
        "Kiran described how they found the mistake."
        :after #("compare-corners") :pattern "ask ?thing about the mistake")
      (Beat "distance-talk" "distance-talk" meera.id
        "Meera stands near the end of the crate and looks from one patch of paving to the other. ‘A line can tell you where to start, but it can't show you a mark hidden on the other side of this wood.’ She holds her hands apart. ‘I made the gap look small when I drew it. Walking around is different from pointing across it.’"
        "Meera explained what the crate hides."
        :after #("test-gap") :pattern "listen to ?thing on distance")
      (Beat "make-rubbing" "make-rubbing" meera.id
        "Meera finds a small scrap of paper and lays it over a rough corner of the near paving. You rub the side of the chalk across it. Little pale ridges appear, with dark gaps between them. ‘That's why my line skipped,’ she says. She leaves the rubbing beside the paving for Kiran to see. It doesn't cover the first line or the paper marker."
        "The visitor made a rubbing of the rough paving."
        :after #("lend-chalk") :carry #(chalk)
        :reveal #(#(rubbing near))
        :pattern "rub the paving with ?thing")
      (Beat "marker-story" "marker-story" kiran.id
        "Kiran holds up a finger about the size of the paper marker. ‘I cut it for a little boat game. I wanted something that could move without rolling away.’ They show you the motion of a short push on their palm. ‘It doesn't have a top or a bottom, so either side can be up.’ Meera says that makes it easy to use again."
        "Kiran described the paper marker."
        :after #("follow-line") :pattern "ask ?thing about the marker")
      (Beat "test-chalk" "test-chalk" meera.id
        "You make a short test mark on a clear bit of near paving. It comes out broad at one end and thin at the other. Meera points to the chalk in your hand. ‘The flat side makes the wide part. Turn it a little and you get an edge.’ You try the motion in the air. The small test mark stays where you made it."
        "The visitor tested the lent chalk."
        :after #("lend-chalk") :carry #(chalk)
        :reveal #(#(testmark near))
        :pattern "test the chalk with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {meera.id road.id kiran.id road.id}
    :props {box.id meera.id
            near road.id far road.id crate road.id wrong near marker near
            chalk None detour None arrow None squares None circle None
            rubbing None testmark None}
    :local {near (Entity "feature" "the near paving" #("near paving")
                   "A patch of rough paving on the near side of the crate.")
            far (Entity "feature" "the far paving" #("far paving")
                  "A patch of paving beyond the end of the crate.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate stands between the two patches of paving.")
            wrong (Entity "feature" "the first chalk line" #("first line" "wrong line")
                    "A white line bends toward the wooden crate.")
            marker (Entity "feature" "the paper marker" #("marker")
                     "A small piece of paper Kiran cut for a game.")
            chalk (Entity "item" "the lent chalk" #("chalk" "piece of chalk")
                    "A small dry piece of chalk, lent by Meera.")
            detour (Entity "feature" "the chalk detour" #("detour")
                     "A chalk line bends toward the open end of the crate.")
            arrow (Entity "feature" "the far arrow" #("arrow")
                    "A chalk arrow points away from the crate.")
            squares (Entity "feature" "the chalk squares" #("squares")
                      "A row of uneven chalk squares, with a wider square at one end.")
            circle (Entity "feature" "the turning circle" #("circle")
                     "A chalk circle beside the wide end square.")
            rubbing (Entity "feature" "the paving rubbing" #("rubbing")
                      "A scrap of paper shows pale ridges and dark gaps.")
            testmark (Entity "feature" "the chalk test mark" #("test mark")
                       "A short mark, broad at one end and thin at the other.")}
    :fixtures [box.id near far crate wrong marker detour arrow squares circle rubbing testmark]
    :open-holders {near "on" far "on" squares "on"}
    :aliases {meera.id #("meera") kiran.id #("kiran") box.id #("chalk box")}
    :answers {"where is meeras chalk box" box-place
              "where is the paper marker" marker-place
              "where is the lent chalk" chalk-place
              "what happened to the drawing" drawing-state
              "what is the plan" plan-state
              "what is on the far paving" far-state}
    :village v))

(setv common
  #("notice the bend with meera"
    "follow the line with kiran"
    "compare the corners with meera"
    "ask meera for chalk"
    "test the gap with kiran"
    "weigh the routes with meera"))

(setv map-path
  #("choose the route with meera"
    "draw the detour with meera"
    "walk the detour with kiran"
    "draw the far arrow with meera"
    "follow the finished route with kiran"))

(setv game-path
  #("choose the game with kiran"
    "draw the squares with kiran"
    "slide the marker with kiran"
    "draw the turning circle with meera"
    "start the chalk game with kiran"))

(setv extras
  #("ask kiran about the mistake"
    "listen to meera on distance"
    "rub the paving with meera"
    "ask kiran about the marker"
    "test the chalk with meera"))

(setv walkthroughs
  {"map-end" (+ common map-path)
   "game-end" (+ common game-path)})

(setv optional-walkthroughs
  {"map-end" (+ common extras map-path)
   "game-end" (+ common extras game-path)})
