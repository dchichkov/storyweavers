"A caught loop changes Jemal's morning."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "jemal-kade-gloves")
      jemal (v.fact "jemal-kade")
      eva (v.fact "eva-piper")
      home (v.fact "gorsewell-29-gorse-way")
      road (v.fact "gorse-way")
      board "kade-loop-board"
      table "kade-loop-table"
      patch "kade-loop-patch"
      shaving "kade-loop-shaving")

(assert (and (= (gloves.one "owner") jemal.id)
             (gloves.allowed? "shift" jemal.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (get gloves.fields "slot") "hook")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (in eva.id (jemal.targets "neighbor"))
             (= (get jemal.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")))
(assert (in "well-steps" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("jemal-kade-gloves" "jemal-kade" "eva-piper"
                     "gorsewell-29-gorse-way" "gorse-way"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn board-place [w]
  (at-item w board))

(defn shaving-place [w]
  (at-item w shaving))

(defn snag-state [w]
  (cond
    (in "free-on-table" w.story)
      "The strip of wood is free. Jemal's gloves remain on the board, which is on the table."
    (in "free-on-road" w.story)
      "The strip of wood is free. Jemal's gloves were left on the board until he picked them up."
    (in "spot-shaving" w.story)
      "A thin strip of wood is caught in a wool loop. The gloves are still on the board."
    (in "try-pull" w.story)
      "Jemal's pull stopped at something on the board. They have not seen what caught the wool yet."
    True
      "A loop of the gloves has caught on the board. Nobody has tried to free it yet."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story)
      "Jemal has his gloves. The board is still beside the road."
    (in "table-end" w.story)
      "The gloves are on the board on the table, ready for Jemal to return for them."
    (in "choose-hand" w.story)
      "Jemal chose to have the strip of wood gently slid out before he picks up the gloves."
    (in "choose-table" w.story)
      "Jemal chose to move the board to the table before freeing the wool."
    (in "weigh-ways" w.story)
      "Jemal has heard both ways, but he has not chosen one."
    True
      "Jemal has not chosen what to do with the caught gloves."))

(defn rub-state [w]
  (cond
    (in "spot-shaving" w.story)
      "Eva saw the thin strip of wood after she did not agree with rubbing. It was caught in a loop of wool."
    (in "suggest-rub" w.story)
      "You suggested rubbing the gloves free. Eva did not agree: she wanted to see what held them first."
    True
      "Nobody has suggested rubbing the gloves yet."))

(defn wish-state [w]
  (cond
    (in "weigh-ways" w.story)
      "Jemal would like warm hands soon. Eva would rather give the wool room than pull it."
    (in "suggest-rub" w.story)
      "Jemal wants his gloves for the morning. Eva wants to find what caught them."
    True
      "Jemal has brought his gloves out for the morning. Eva is beside him."))

(setv story-type
  (connected-story
    "Jemal and the Caught Loop"
    road.id
    "A light board clatters against the paving on Gorse Way. Jemal reaches for his tan gloves, but they stop halfway across it. A loop of wool has caught. Eva bends beside him; Jemal gives the board a surprised look. He had brought the gloves from their hook at home to warm his hands. The little board, the gloves and a clear patch are within reach."
    "Find what caught the wool, then help Jemal decide where to free his gloves."
    {"hand-end" #("gloves-in-hand" "Jemal has his gloves; the board stays beside Gorse Way.")
     "table-end" #("gloves-on-board" "The freed gloves stay on the board on the table.")}
    #(
      (Beat "try-pull" "try-pulling" jemal.id
        "Jemal pinches the gloves and tries to slide them across the board. The wool draws tight, and the board comes a little way with it. He stops before the gloves come free. ‘That usually takes no time at all,’ he says, with a bright but confused laugh. He lets go. The gloves and board are still together on the paving."
        "Jemal's first pull failed; the gloves remain on the board."
        :pattern "try pulling with ?thing")

      (Beat "suggest-rub" "suggest-rubbing" eva.id
        "You suggest rubbing the gloves over the wood to loosen them. Eva shakes her head. ‘Not yet. If something has gone through a loop, rubbing might only draw it farther in.’ Jemal opens his mouth, then looks down again. ‘I thought it was just the rough edge,’ he says. Eva asks you to look along the wool with her."
        "Eva did not agree with rubbing before they had found the catch."
        :after #("try-pull")
        :pattern "suggest rubbing to ?thing")

      (Beat "spot-shaving" "point-shaving" eva.id
        "You point to a pale line almost the same color as the board. Eva leans close. ‘There. That isn't the edge.’ A thin strip of wood has gone through a loop in the wool. Jemal had mistaken it for a mark on the board and pulled against it. Now he sees why the gloves stopped. Eva touches the board beside it, not the loop."
        "The visitor and Eva found the strip of wood through the wool."
        :after #("suggest-rub")
        :reveal #(#(shaving board))
        :pattern "point out the shaving to ?thing")

      (Beat "weigh-ways" "weigh-ways" jemal.id
        "Jemal holds his hands out to the cool air. ‘I'd like those back on my hands soon.’ Eva points first beside the board, then toward the small table. You could ease the strip of wood out here, or move the whole board to the table first. The gloves would travel with it. Jemal looks at both places. Neither plan has moved anything yet."
        "Jemal considered freeing the wool here or moving the board first."
        :after #("spot-shaving")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-hand" "choose-hand" jemal.id
        "You suggest freeing the wool beside the road, then giving Jemal the gloves. He nods. ‘My hands will be glad of that.’ Eva kneels where she can see the thin end of the strip of wood. She asks you to come around to the other side so your hand will not hide it from her. For now the gloves and strip of wood remain on the board."
        "Jemal chose to free the wool beside the road."
        :after #("weigh-ways") :group "glove-plan"
        :pattern "choose the quick way with ?thing")

      (Beat "free-on-road" "ease-road" eva.id
        "You hold the thin end of the strip of wood while Eva shows you which way it entered the wool. A small turn, then a gentle slide: the strip of wood comes out into your fingers. You lay it on the clear patch. Jemal watches without pulling. The gloves remain on the board, their loop no longer caught. Eva lets out the breath she was holding."
        "The visitor freed the strip of wood and laid it on the patch."
        :after #("choose-hand")
        :reveal #(#(shaving patch))
        :pattern "ease the shaving here with ?thing")

      (Beat "take-gloves" "recover-gloves" jemal.id
        "Jemal lifts his gloves from the board himself. This time they come away without bringing the board after them. He turns the pair in his hands, finding the loop Eva showed him. ‘Still there,’ he says, with a smile. ‘Only a little longer than its neighbors.’ He gathers the gloves together and keeps them in his hand rather than setting them down again."
        "Jemal picked up and holds his freed gloves."
        :after #("free-on-road")
        :reveal #(#(gloves.id jemal.id))
        :pattern "recover the gloves with ?thing")

      (Beat "hand-end" "finish-hand" jemal.id
        "Jemal slips his hands into the gloves. He spreads his fingers, then closes them again. ‘Much better,’ he says. Eva brushes a little dust off her knees and grins at the empty board. Jemal leaves it beside the path for the moment; he can collect it after he has warmed his hands. The strip of wood lies apart on the clear patch."
        "Jemal wears his gloves; the board remains beside the road."
        :after #("take-gloves")
        :pattern "finish with warm hands with ?thing")

      (Beat "choose-table" "choose-table" jemal.id
        "You suggest moving the whole board to the table before anyone works on the loop. Jemal glances at his bare hands, then agrees. ‘All right. A little longer for a better look.’ Eva puts her hands at either end of the board to show where it can be lifted without touching the gloves. She waits. The board has not moved yet."
        "Jemal chose to move the board before freeing the wool."
        :after #("weigh-ways") :group "glove-plan"
        :pattern "choose the table way with ?thing")

      (Beat "move-board" "raise-board" eva.id
        "You take one end of the light board and Eva takes the other. Together you raise it and lay it flat on the small table. The gloves travel on the board, still caught on the strip of wood. Jemal follows the movement with his eyes. ‘I can see the loop from here,’ he says. Nothing has been pulled through it yet."
        "The visitor and Eva moved the board and gloves to the table."
        :after #("choose-table")
        :reveal #(#(board table))
        :pattern "raise the board with ?thing")

      (Beat "free-on-table" "ease-table" eva.id
        "At the table, Eva points out the thin end of the strip of wood. You turn it gently and slide it back through the loop. It comes free without taking the gloves with it. You carry the strip of wood to the clear patch and lay it down. The gloves stay on the board. Jemal bends closer and finds the loop without having to touch it."
        "The visitor freed the strip of wood; the gloves remain on the board."
        :after #("move-board")
        :reveal #(#(shaving patch))
        :pattern "ease the shaving there with ?thing")

      (Beat "smooth-gloves" "smooth-gloves" jemal.id
        "Jemal runs a finger along the wool, then lays the long loop back among its neighbors. He leaves the pair on the board. ‘I'll let them rest here while I see to the board,’ he says. Eva looks from the table to his bare hands. ‘You'll be cold.’ He laughs. ‘Only for a little while. I want to remember this edge.’"
        "Jemal smoothed the loop and left his gloves on the board."
        :after #("free-on-table")
        :pattern "smooth the wool with ?thing")

      (Beat "table-end" "finish-table" jemal.id
        "Jemal turns the board slightly on the table so he can see its edge. The gloves remain flat on top, clear of the loose strip of wood. Eva offers to stay while he looks; he accepts and blows on his hands. ‘You were right about that little line,’ he tells you. He has not put the gloves on, but he knows where to find them."
        "Jemal left the freed gloves on the board on the table."
        :after #("smooth-gloves")
        :pattern "finish beside the table with ?thing")

      (Beat "morning-talk" "hear-morning" jemal.id
        "‘I came out with a board and my gloves,’ Jemal says. ‘I meant to get the board ready, then go on with warm hands. I didn't expect the two to want to stay together.’ His laugh is easy, but he looks at the wood with new interest. ‘I should have looked before I pulled. That little stop told me something.’"
        "Jemal described his plan and the unexpected stop."
        :after #("try-pull")
        :pattern "hear about the morning from ?thing")

      (Beat "wool-talk" "hear-wool" eva.id
        "Eva rubs her thumb against her own sleeve. ‘A loop can catch on a very small bit of wood,’ she says. ‘Pull from the wrong side and it can get longer before you see why.’ She makes a tiny ring with her fingers and moves her other hand through it. ‘I'd rather find the end first than guess at it.’"
        "Eva showed how a small piece of wood can catch a loop."
        :after #("suggest-rub")
        :pattern "hear about wool from ?thing")

      (Beat "hook-talk" "hear-hook" jemal.id
        "Jemal points toward his home. ‘The gloves have a hook there. I can find them quickly when the air turns cool.’ He bends his fingers. ‘I brought them out with me today. Usually getting them is the easy part.’ He smiles at that, then asks Eva whether she has ever had a bit of wood catch in a sleeve."
        "Jemal described the gloves' usual hook at home."
        :after #("try-pull")
        :pattern "hear about the hook from ?thing")

      (Beat "shaving-talk" "hear-shaving" eva.id
        "‘At first I saw a pale line,’ Eva says. ‘When you pointed it out, I could see its end through the wool.’ She holds one finger across another to show the angle she saw. ‘It was easy to mistake for part of the board. Jemal stopped pulling soon enough for us to see it without making the loop much longer.’"
        "Eva described what she saw when the strip of wood was found."
        :after #("spot-shaving")
        :pattern "hear what caught from ?thing")

      (Beat "board-talk" "hear-board" jemal.id
        "Jemal holds his hands a short distance apart, as if measuring the edge. ‘I thought that side was smooth. I was wrong.’ He draws a finger along his palm. ‘A thin strip of wood can lie flat enough to look like a line until something lifts it.’ He gives you a quick smile. ‘You saw the end I missed. That's a useful pair of eyes.’"
        "Jemal admitted that he had mistaken the strip of wood for a line."
        :after #("spot-shaving")
        :pattern "hear about the edge from ?thing")

      (Beat "trace-talk" "trace-loop" eva.id
        "Eva makes a loop with her finger and thumb and asks you to trace an imaginary strip of wood through it. You try to pull it straight out; she turns her hand. ‘Along the way it went in,’ she says softly. You try again and the fingers part. Jemal watches the little game. ‘That makes more sense than my great tug,’ he says."
        "Eva showed the visitor the direction for easing a catch."
        :after #("spot-shaving")
        :pattern "trace the loop with ?thing")

      (Beat "hands-talk" "hear-hands" jemal.id
        "‘My hands feel the cold before the rest of me,’ Jemal says. ‘That's why I brought the gloves.’ He holds one hand near the other, leaving a little space between them. ‘But I don't want warm hands at the cost of a long loose thread. I can wait if waiting gives us a better way to see.’ Eva gives him a small nod."
        "Jemal explained why he wants the gloves without rushing."
        :after #("weigh-ways")
        :pattern "hear about cold hands from ?thing")

      (Beat "space-talk" "hear-space" eva.id
        "Eva sets her hands apart to show the width she would like for working. ‘I want to see both ends, and I don't want another hand between my eyes and the wool.’ She moves one hand to the side and smiles. ‘There. You can help from here and I can still point. A little room is sometimes better than another pull.’"
        "Eva showed where the visitor can help without hiding the work."
        :after #("weigh-ways")
        :pattern "hear about working space from ?thing")
     )
    :rooms [road.id "well-steps" home.id]
    :closed [home.id]
    :cast {jemal.id road.id eva.id road.id}
    :props {gloves.id board
            board road.id
            table road.id
            patch road.id
            shaving None}
    :local {board (Entity "feature" "the light board" #("board")
                    "A light wooden board with a thin edge.")
            table (Entity "feature" "the small table" #("table")
                    "A small table beside the public path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paving.")
            shaving (Entity "feature" "the wood shaving" #("shaving")
                      "A thin, pale strip of wood.")}
    :fixtures [gloves.id board table patch shaving]
    :open-holders {board "on" table "on" patch "on"}
    :aliases {jemal.id #("jemal")
              eva.id #("eva")
              gloves.id #("gloves")}
    :answers {"where are jemals gloves" glove-place
              "where is the board" board-place
              "where is the shaving" shaving-place
              "what caught the gloves" snag-state
              "what is the plan" plan-state
              "why not rub the gloves" rub-state
              "what do jemal and eva want" wish-state}
    :village v))

(setv common
  #("try pulling with jemal"
    "what caught the gloves"
    "suggest rubbing to eva"
    "point out the shaving to eva"
    "what caught the gloves"
    "weigh the two ways with jemal"
    "where are jemals gloves"))

(setv walkthroughs
  {"hand-end"
    (+ common
       #("choose the quick way with jemal"
         "where are jemals gloves"
         "ease the shaving here with eva"
         "where are jemals gloves"
         "recover the gloves with jemal"
         "where are jemals gloves"
         "finish with warm hands with jemal"))
   "table-end"
    (+ common
       #("choose the table way with jemal"
         "where are jemals gloves"
         "raise the board with eva"
         "where are jemals gloves"
         "ease the shaving there with eva"
         "where are jemals gloves"
         "smooth the wool with jemal"
         "finish beside the table with jemal"))})

(setv optional-walkthroughs
  {"hand-end"
    (+ common
       #("hear about the morning from jemal"
         "hear about wool from eva"
         "hear about the hook from jemal"
         "hear what caught from eva"
         "hear about the edge from jemal"
         "trace the loop with eva"
         "hear about cold hands from jemal"
         "hear about working space from eva"
         "choose the quick way with jemal"
         "ease the shaving here with eva"
         "recover the gloves with jemal"
         "finish with warm hands with jemal"))
   "table-end"
    (+ common
       #("hear about the morning from jemal kade"
         "hear about wool from eva piper"
         "hear about the hook from jemal"
         "hear what caught from eva"
         "hear about the edge from jemal"
         "trace the loop with eva"
         "hear about cold hands from jemal"
         "hear about working space from eva"
         "choose the table way with jemal"
         "raise the board with eva"
         "ease the shaving there with eva"
         "smooth the wool with jemal"
         "finish beside the table with jemal"))})
