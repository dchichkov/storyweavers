"Tom's arrow takes the long way home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-25-school-brae-doormat")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      beth (v.fact "beth-knox")
      patch "oval-route-patch"
      stand "oval-route-stand"
      game-place "oval-route-game-place"
      drawing "oval-route-drawing"
      clue "oval-route-strip"
      arrow "oval-route-arrow")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (= (mat.attribute "face") "plain")))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (not (mat.allowed? "shift" mara.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (= (get street.fields "surface") "paved")))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get beth.fields "pronouns") "she")
             (in mara.id (tom.targets "parent"))
             (in beth.id (mara.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("fernwick-25-school-brae-doormat"
                     "fernwick-25-school-brae" "school-brae"
                     "mara-gill" "tom-gill" "beth-knox"))

(defn drawing-place [w] (at-item w drawing))
(defn clue-place [w] (at-item w clue))
(defn arrow-place [w] (at-item w arrow))

(defn route-state [w]
  (cond
    (in "game-trial" w.story)
    "The game sends a player to the blue sign and back to the green oval."
    (in "map-trial" w.story)
    "The map sends a reader to the blue sign and back to the green oval."
    (in "trace-return" w.story)
    "The strip gave Tom a return from the blue sign to the green oval."
    (in "tuck-strip" w.story)
    "Tom read the strip aloud: blue sign, then back to the green oval."
    (in "test-arrow" w.story)
    "Tom's first route stopped at the oval. The strip may help him find the rest."
    True
    "Tom has drawn an arrow into a green oval, but he has not tested the route."))

(defn choice-state [w]
  (cond
    (in "game-choice" w.story)
    "Tom chose a game on the paving. The position of the drawing can be checked separately."
    (in "map-choice" w.story)
    "Tom chose a map for the stand. The position of the drawing can be checked separately."
    (in "beth-idea" w.story)
    "Beth offered a map on the stand or a game on the paving. Tom has not chosen."
    True
    "Tom has not yet been offered the two plans."))

(defn mistake-state [w]
  (if (in "test-arrow" w.story)
    "Tom tried to follow his arrow and found that it stopped inside the oval."
    "Tom has drawn an arrow into the oval, but has not yet tried to follow it."))

(setv story-type
  (connected-story
    "Tom's Arrow Takes the Long Way Home"
    street.id
    "A gust lifts the edge of Tom's drawing on School Brae. A blue arrow runs straight into a green oval, and Tom is sure that can't be the way he meant to go. Mara reaches for one corner; Beth catches her breath. Tom has a small blue paper arrow in his hand and a question for you: can a wrong turn lead somewhere good?"
    "Help Tom discover where the arrow in the drawing goes, then make it into a map or a game."
    {"map-end" #("arrow-map" "The drawing stays on the stand as a map.")
     "game-end" #("arrow-game" "The drawing stays on the paving as part of a game.")}
    #(
      (Beat "mat-memory" "recall-mat" mara.id
        "Mara smiles at the oval. ‘That looks like our mat, Tom. Green coir, round at the edge, and plain on its face. There's no arrow on it.’ She taps the air above the paper rather than touching the drawing. ‘It's inside at home. I know it because I wipe my boots there.’ Tom squints. ‘I meant to draw the shape, not the way in.’"
        "Mara recognized Tom's drawing of the plain mat."
        :pattern "ask ?thing about the mat")

      (Beat "catch-drawing" "steady-drawing" tom.id
        "You catch the lifting edge with Tom and settle the drawing on a clear patch of paving. The paper makes a dry flap under your hand. Tom keeps his little blue paper arrow in his other hand. ‘Thanks. I thought I could finish it in the breeze,’ he says. Beth moves the small stand closer, ready to hold a picture if Tom wants it."
        "You and Tom settled the drawing on the patch."
        :reveal #(#(drawing patch))
        :pattern "steady the drawing with ?thing")

      (Beat "test-arrow" "test-arrow" tom.id
        "Tom follows the drawn line with one finger. ‘Along the street, past the sign, and then... oh.’ His finger stops inside the green oval. He had meant the arrow to show a way home, but he drew its point where the mat should be. When he lifts a fold to see the end of the line, a narrow strip slips out onto the patch."
        "Tom's first attempt stopped at the oval; a strip slipped free."
        :after #("catch-drawing")
        :reveal #(#(clue patch))
        :pattern "test the arrow with ?thing")

      (Beat "read-strip" "read-strip" clue
        "On the strip Tom has written, ‘Blue sign, then back to the green oval.’ A small turn is drawn under the words. The pencil is pale, but the turn is clear when you hold the strip flat with one finger. Tom leans over beside you. ‘I wrote that before I drew the big arrow,’ he says. ‘I forgot the back part.’"
        "You read the strip while it was on the patch."
        :after #("test-arrow")
        :pattern "read the words on ?thing")

      (Beat "tuck-strip" "tuck-strip" tom.id
        "The breeze lifts the strip again. Tom reads it aloud: ‘Blue sign, then back to the green oval.’ He catches it and tucks it into his pocket before it can cross the paving. ‘I don't want to lose that bit,’ he says. The strip is no longer out to read, but you have heard his words. His blue paper arrow remains in his hand."
        "Tom read the strip aloud and put it in his pocket."
        :after #("test-arrow")
        :reveal #(#(clue tom.id))
        :pattern "save the strip with ?thing")

      (Beat "trace-return" "trace-return" tom.id
        "You trace a way with Tom: from the oval to the blue sign, then back again. The sign is there on School Brae, but the oval on the paper stands for the mat inside the house. Tom laughs softly. ‘I thought the arrow had to end at the mat. It can turn around first.’ He leaves the paper where it is while he thinks."
        "You and Tom found a return route in the drawing."
        :after #("mat-memory" "tuck-strip")
        :pattern "trace the return with ?thing")

      (Beat "beth-idea" "offer-plans" beth.id
        "Beth bends beside the patch. ‘That turn is the good part,’ she says. ‘We could show it on a map on this stand. Or we could leave the picture low and make a game: go to the sign, turn, and come back to the oval.’ Tom likes both. Mara likes being able to see the line. Beth waits for Tom to choose."
        "Beth offered a map or a game."
        :after #("trace-return")
        :pattern "hear the two ideas from ?thing")

      (Beat "map-choice" "choose-map" tom.id
        "Tom points at the stand. ‘A map, please. I want someone to see the turn before they start.’ Beth says the stand has a wide flat face, so the picture can rest there. Mara asks him which way the arrow should point when it comes back. Tom holds up his blue paper arrow, but the drawing has not moved from the patch yet."
        "Tom chose the map; the drawing remains on the patch."
        :after #("beth-idea") :group "route-choice"
        :pattern "choose a map with ?thing")

      (Beat "display-map" "display-map" beth.id
        "You and Beth lift the drawing by its edges and set it on the stand. The green oval is now easy to see from a little way back. Beth holds the lower edge until it rests flat. ‘There,’ she says. ‘Now the street can be the long part, and the oval can be home.’ Tom keeps hold of his separate blue paper arrow."
        "You and Beth moved the drawing onto the stand."
        :after #("map-choice")
        :reveal #(#(drawing stand))
        :pattern "display the drawing with ?thing")

      (Beat "map-arrow" "set-map-arrow" tom.id
        "Tom turns his blue paper arrow until its point faces back toward the oval. You set it on the drawing where he indicates. Its blue is brighter than the pencil line beneath it. ‘Now the first arrow goes out and this one comes back,’ Tom says. He steps away from the stand to see whether the two directions can be read together."
        "You placed Tom's blue arrow on the drawing."
        :after #("display-map")
        :reveal #(#(arrow drawing))
        :pattern "set the return arrow with ?thing")

      (Beat "map-trial" "try-map" beth.id
        "Beth starts at the green oval with her finger. She follows Tom's drawn line to the sign, pauses, and follows the blue paper arrow back. ‘I nearly stopped at the first point,’ she says. ‘Then the second arrow sent me home.’ Tom asks her to try it once more without his help. This time she takes the whole route without stopping."
        "Beth followed the outward and return lines on the map."
        :after #("map-arrow")
        :pattern "try the map with ?thing")

      (Beat "map-end" "finish-map" tom.id
        "Tom stands beside the map and lets Mara try. She traces the long way out and the short turn home, then gives him a bright smile. ‘I like that you can see where to return,’ she says. Tom leaves both the drawing and the blue arrow on the stand. The green oval at the end still has no arrow drawn on it."
        "Tom left the map and its blue arrow on the stand."
        :after #("map-trial")
        :pattern "finish the map with ?thing")

      (Beat "game-choice" "choose-game" tom.id
        "Tom points to the paving. ‘A game. I want to move, not just follow it with my finger.’ Beth suggests using the drawing for home and the blue paper arrow for the turn. Mara says she will try the route once it is ready. Tom holds his arrow up like a tiny sign; for now the drawing is still on the patch."
        "Tom chose the game; the drawing remains on the patch."
        :after #("beth-idea") :group "route-choice"
        :pattern "choose a game with ?thing")

      (Beat "place-game" "lay-game" tom.id
        "You lift the drawing with Tom and lay it on the clear game place beside the path. He smooths one corner with his palm. ‘The oval is home,’ he says. ‘We start next to the picture, not on it.’ Beth steps back to give him room. The blue paper arrow is still in Tom's hand, waiting for its place in the game."
        "You and Tom moved the drawing to the game place."
        :after #("game-choice")
        :reveal #(#(drawing game-place))
        :pattern "lay out the game with ?thing")

      (Beat "game-arrow" "set-game-arrow" beth.id
        "Tom offers the blue paper arrow to you. Beth points to a spot on the game place beside the drawing, and you lay it there with its point toward the oval. ‘That's our turn for the game,’ Beth says. ‘The real blue sign is farther along the street; we can see it from here.’ Tom puts his feet together, ready to start."
        "You placed the blue arrow beside the drawing for the game."
        :after #("place-game")
        :reveal #(#(arrow game-place))
        :pattern "mark the game turn with ?thing")

      (Beat "game-trial" "try-game" tom.id
        "You and Tom start beside the picture. He points toward the blue sign, then turns at the paper arrow and comes back to the green oval. ‘I wanted to keep going,’ he admits with a laugh. ‘But then I saw the point.’ Mara tries next, taking small steps and making a big turn. Beth counts the steps in a quiet voice."
        "You and Tom tried the outward and return game."
        :after #("game-arrow")
        :pattern "play the return with ?thing")

      (Beat "game-end" "finish-game" mara.id
        "Mara comes back to the oval and stops beside the picture. ‘Again,’ she says, though she still has a smile on her face from her own big turn. Tom leaves the drawing and the blue arrow on the game place so they can start there. Beth offers to count for another player. The picture is low enough for Tom to point out home without lifting it."
        "The drawing and arrow remain on the game place."
        :after #("game-trial")
        :pattern "finish the game with ?thing")

      (Beat "tom-first" "remember-first" tom.id
        "‘I was thinking about getting home,’ Tom says, ‘so I put the point right on the mat. Then I tried to follow the line and got stuck there.’ He makes a small turning motion with his finger. ‘The words on the strip were mine too. I just didn't use them when I drew the big arrow.’ He grins at his own mistake."
        "Tom explained how he made the first arrow."
        :after #("test-arrow")
        :pattern "ask ?thing about the first arrow")

      (Beat "mara-oval" "discuss-oval" mara.id
        "Mara holds her hands in an oval. ‘The mat is plain on both sides,’ she says. ‘Tom's green shape is a picture of it, not a sign that there's a mark on the mat.’ She lowers her hands. ‘I knew what he meant as soon as I saw the shape. The arrow was another matter.’ Tom gives her a quick smile."
        "Mara distinguished the picture from the plain mat."
        :after #("mat-memory")
        :pattern "discuss the oval with ?thing")

      (Beat "beth-turn" "discuss-turn" beth.id
        "Beth makes a turn in the air with one finger. ‘I like the bit where a person has to change direction,’ she says. ‘A straight line tells you where to go, but this one lets you notice where you've been.’ She looks a little shy after saying so. Tom asks her to make the turn again, and she does it more slowly."
        "Beth explained why she likes the turn."
        :after #("beth-idea")
        :pattern "discuss the turn with ?thing")

      (Beat "tom-sign" "remember-sign" tom.id
        "Tom points toward the blue sign on the street. ‘I picked that because I can see it from here. I didn't want the game to need a place nobody could find.’ He pauses, then adds, ‘Or the map. Either way, it's the place to turn.’ Mara follows his pointing hand and nods. The sign gives the line a place outside the paper."
        "Tom explained why he chose the blue sign."
        :after #("trace-return")
        :pattern "ask ?thing about the blue sign")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mara.id street.id tom.id street.id beth.id street.id}
    :props {mat.id home.id
            patch street.id
            stand street.id
            game-place street.id
            drawing street.id
            clue None
            arrow tom.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the path.")
      stand (Entity "feature" "the small stand" #("stand")
        "A small stand with a flat face for a picture.")
      game-place (Entity "feature" "the game place" #("game place")
        "A clear place on the paving beside the path.")
      drawing (Entity "feature" "the drawing" #("picture")
        "Tom's drawing has a green oval and a pencil arrow pointing into it.")
      clue (Entity "feature" "the narrow strip" #("strip" "clue")
        "The pale pencil words say: blue sign, then back to the green oval. A little turn is drawn underneath.")
      arrow (Entity "feature" "the blue arrow" #("paper arrow")
        "A small blue paper arrow with a clear point.")}
    :details {mat.id "The green coir mat is oval and plain on its face."}
    :aliases {mara.id #("mara") tom.id #("tom") beth.id #("beth")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id patch stand game-place drawing clue arrow]
    :open-holders {patch "on" stand "on" game-place "on" drawing "on"}
    :answers {"where is the drawing" drawing-place
              "where is the clue" clue-place
              "where is the blue arrow" arrow-place
              "what is the route" route-state
              "what did tom choose" choice-state
              "what happened to the first arrow" mistake-state
              "what is the mat like"
                (fn [w] "The mat at 25 School Brae is green coir, oval and plain on its face.")}
    :village v))

(setv common
  #("ask mara about the mat"
    "where is the drawing"
    "steady the drawing with tom"
    "where is the drawing"
    "where is the clue"
    "test the arrow with tom"
    "where is the clue"
    "read the words on strip"
    "where is the clue"
    "save the strip with tom"
    "where is the clue"
    "trace the return with tom"
    "hear the two ideas from beth"))

(setv walkthroughs
  {"map-end"
    (+ common
       #("choose a map with tom"
         "where is the drawing"
         "display the drawing with beth"
         "where is the drawing"
         "where is the blue arrow"
         "set the return arrow with tom"
         "where is the blue arrow"
         "try the map with beth"
         "finish the map with tom"))
   "game-end"
    (+ common
       #("choose a game with tom"
         "where is the drawing"
         "lay out the game with tom"
         "where is the drawing"
         "where is the blue arrow"
         "mark the game turn with beth"
         "where is the blue arrow"
         "play the return with tom"
         "finish the game with mara"))})

(setv optional-walkthroughs
  {"map-end"
    (+ common
       #("ask tom about the first arrow"
         "discuss the oval with mara"
         "discuss the turn with beth"
         "ask tom about the blue sign"
         "choose a map with tom"
         "where is the drawing"
         "display the drawing with beth"
         "where is the drawing"
         "where is the blue arrow"
         "set the return arrow with tom"
         "where is the blue arrow"
         "try the map with beth"
         "finish the map with tom"))
   "game-end"
    (+ common
       #("choose a game with tom"
         "where is the drawing"
         "lay out the game with tom"
         "where is the drawing"
         "where is the blue arrow"
         "mark the game turn with beth"
         "where is the blue arrow"
         "play the return with tom"
         "ask tom about the first arrow"
         "discuss the oval with mara"
         "discuss the turn with beth"
         "ask tom about the blue sign"
         "finish the game with mara"))})
