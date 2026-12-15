"Two views of a red patch outside 23 Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      moss (v.fact "moss-dan")
      lise (v.fact "lise-clay")
      tom (v.fact "tom-soto")
      shop (v.fact "acorn-woodshop"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (get moss.fields "pronouns") "they"))
(assert (and (in lise.id (moss.targets "neighbor"))
             (in tom.id (moss.targets "neighbor"))))
(assert (in shop.id (lise.targets "works-at")))

(setv entry-room street.id
      anchor-facts #("maplefold-23-red-sill" "red-sill" "moss-dan"
                     "lise-clay" "tom-soto" "acorn-woodshop")
      drawing "red-afternoon-drawing"
      slip "red-afternoon-slip"
      ledge "red-afternoon-ledge"
      stand "red-afternoon-stand"
      screen "red-afternoon-screen"
      rest "red-afternoon-screen-rest"
      slot "red-afternoon-screen-slot")

(defn drawing-place [w]
  (at-item w drawing))

(defn slip-place [w]
  (at-item w slip))

(defn screen-state [w]
  (if (in "raise-screen" w.story)
    "The screen stands between the ledge and Tom's place. The small stand is on Tom's side."
    "The screen is flat on its rest. It does not yet stand between Tom and the ledge."))

(defn tom-view [w]
  (cond
    (in "set-picture" w.story)
      "Tom can see the drawing on the small stand. The written slip is still on the ledge behind the screen."
    (in "pass-slip" w.story)
      "Tom has the written slip. The drawing is still on the ledge behind the screen."
    (in "raise-screen" w.story)
      "From his place Tom cannot see the ledge behind the screen. He can hear the others."
    True
      (+ "The screen is down. " (at-item w drawing))))

(defn memory-state [w]
  (cond
    (in "reconsider" w.story)
      "Moss remembers seeing a red patch before the rain. They now know the patch in the drawing need not have been the paper."
    (in "moss-memory" w.story)
      "Moss remembers red paper on the step before the rain."
    True
      "Moss has not yet said what they remember about the afternoon."))

(defn writing-state [w]
  (cond
    (in "read-slip" w.story)
      "The slip says rain then red paper. Lise says she wrote it that afternoon; it is her record, not a new view of the event."
    (in "find-slip" w.story)
      "Lise has put her folded slip on the ledge. Its line has not yet been read."
    True
      "Lise has not yet brought out the written slip."))

(defn choice-state [w]
  (cond
    (in "note-end" w.story)
      "Tom has heard the written line and holds the slip."
    (in "picture-end" w.story)
      "Tom has seen the red patch on the drawing and heard that its identity is uncertain."
    (in "pass-slip" w.story)
      "The written line was chosen, and Tom has the slip; he has not read it aloud yet."
    (in "set-picture" w.story)
      "The red patch was chosen, and the drawing is on Tom's side; he has not yet looked closely at it."
    (in "choose-note" w.story)
      "The written line was chosen. The slip is still on the ledge."
    (in "choose-picture" w.story)
      "The red patch was chosen. The drawing is still on the ledge."
    True
      "No part has been chosen for Tom yet."))

(setv story-type
  (connected-story
    "The Red Patch at Number 23"
    street.id
    "A gust pulls a folded drawing out of Lise's hand outside 23 Red Sill. It glides toward the curb. Moss reaches for one corner; Tom calls, ‘That'll be in the road!’ Lise makes a quick grab and misses. The three neighbors have been trying to remember an afternoon at the house, and the drawing may help. First, it needs to stop moving."
    "Find what the drawing and Lise's old slip can show, then choose one part to bring to Tom."
    {"note-end" #("written-line" "Tom keeps the slip in his hand while Lise waits for him to finish reading.")
     "picture-end" #("red-patch" "The drawing remains on the small stand, with its red patch visible to Tom.")}
    #((Beat "catch-drawing" "catch-drawing" moss.id
       "You and Moss stop the drawing with your hands just short of the curb. Moss sets it on a low ledge by the path, where a little stone holds down one corner. ‘That was close,’ they say. Lise rubs her empty fingers together. Tom has a small stand across the path; he had been about to use it for the drawing."
       "The drawing stopped at the curb and was set on the ledge."
       :reveal #(#(drawing ledge))
       :pattern "catch the drawing with ?thing")

      (Beat "moss-memory" "hear-moss-memory" moss.id
       "Moss points toward the low step at 23 Red Sill. ‘I remember the red paper there before the rain,’ they say. ‘I went to bring it in, but the first drops beat me to it.’ Their voice is low, though the memory comes quickly. Lise opens her mouth, then waits. Moss looks at her. ‘You remember it another way?’"
       "Moss remembered red paper on the step before the rain."
       :after #("catch-drawing")
       :pattern "hear the afternoon from ?thing")

      (Beat "lise-memory" "hear-lise-memory" lise.id
       "‘Rain first,’ Lise says. ‘I came out after it stopped, and the red paper was on the step then.’ She taps a finger against her glasses. ‘I thought I'd remember because I was trying to keep a drawing dry.’ Moss smiles, but shakes their head. Neither can say where the paper had been before the part they remember."
       "Lise remembered seeing the paper after the rain."
       :after #("moss-memory")
       :pattern "hear the other memory from ?thing")

      (Beat "tom-request" "hear-tom-request" tom.id
       "Tom wants one part of the afternoon to tell Ami when he next sees her. ‘She likes that red paper,’ he says, ‘but I don't want to make up the bit I can't know.’ He has brought the small stand for the drawing. It is on his side of a low wooden screen that is lying flat beside the path."
       "Tom wanted one honest part of the afternoon for Ami."
       :after #("lise-memory")
       :pattern "hear the request from ?thing")

      (Beat "raise-screen" "raise-screen" screen
       "Tom asks you to lift the screen into its slot so it can keep the next gust off his stand. You raise the broad board and settle its bottom edge. It blocks the wind, but also blocks Tom's view of the ledge. ‘Oh,’ he says from the other side. ‘I made a good wall, didn't I? I can't see a thing there now.’"
       "The screen was raised between Tom and the ledge."
       :after #("tom-request")
       :reveal #(#(screen slot))
       :pattern "raise ?thing against the wind")

      (Beat "trace-patch" "trace-patch" drawing
       "You hold down the corner and trace the red patch with one finger. Lise's drawing shows the cream step, a dark line for water, and a red shape near the edge. The shape has no writing on it. ‘I thought that was the paper,’ Moss says. Lise leans close. ‘I drew a red block there too. I can't tell which I meant.’"
       "The drawing showed a red patch whose identity was uncertain."
       :after #("raise-screen")
       :pattern "trace the red patch on ?thing")

      (Beat "test-view" "test-tom-view" tom.id
       "You ask Tom what he can see from his place. He bends, then stands on his toes, but the wooden screen still fills his view of the ledge. ‘I can hear you both,’ he calls. ‘I can't tell what your finger is on.’ The stand beside him is clear, and the screen keeps the air still on that side."
       "Tom could hear the others but could not see the ledge."
       :after #("raise-screen")
       :pattern "test the view with ?thing")

      (Beat "find-slip" "find-old-slip" lise.id
       "Lise feels in her pocket and brings out a small folded slip. ‘I wrote something when I made the drawing. I thought I'd left it at home.’ She sets it beside the drawing on the ledge and unfolds one corner. Moss holds the stone while Lise frees the paper. The writing is small, and the fold runs through the line."
       "Lise brought her old slip out of her pocket."
       :after #("trace-patch" "test-view")
       :reveal #(#(slip ledge))
       :pattern "ask ?thing for the old slip")

      (Beat "read-slip" "read-old-slip" slip
       "You open the fold and read the line: ‘Rain, then red paper.’ Lise says she wrote it that afternoon, while the drawing was new. Moss reads it too, with a finger under each word. The slip records Lise's order; it does not show where the paper was before she saw it. Across the screen, Tom asks what you have found."
       "Lise's old line put rain before red paper."
       :after #("find-slip")
       :pattern "read the fold in ?thing")

      (Beat "reconsider" "reconsider-patch" moss.id
       "Moss looks from the words to the red shape. ‘I joined two things in my head,’ they say. ‘I saw red before the rain, but perhaps it was the block.’ They are quiet for a moment. ‘I still remember trying to bring paper in. I just can't use this patch to prove when I did it.’ Lise nods without taking the drawing away."
       "Moss separated the red patch from their memory of the paper."
       :after #("read-slip")
       :pattern "compare the patch with ?thing")

      (Beat "discuss-parts" "discuss-parts" tom.id
       "You tell Tom there is a written line and a red patch in the drawing. ‘Could I have one to take to Ami?’ he asks. ‘The words would give me Lise's order. The picture would give her something to see, even if we don't know exactly what the red bit is.’ He waits across the screen. Neither paper has moved toward him."
       "Tom considered the written order and the uncertain red patch."
       :after #("reconsider" "test-view")
       :pattern "weigh the two parts with ?thing")

      (Beat "choose-note" "choose-written-line" tom.id
       "You choose the written line for Tom. ‘I'd like the words as they were written,’ he says. ‘I can tell Ami whose words they are.’ Lise agrees to lend him the slip. It is still on the ledge, beside the drawing, and Tom holds out his hand on the far side of the screen. The choice has not moved the paper."
       "The written line was chosen for Tom."
       :after #("discuss-parts") :group "part-choice"
       :pattern "choose the written line with ?thing")

      (Beat "pass-slip" "pass-old-slip" slip
       "You lift the slip from the ledge and walk around the end of the screen. Tom takes it carefully by the edge. For a moment he holds it too far from his eyes, then brings it closer and laughs. ‘That is small writing.’ Behind the screen, the drawing remains under its stone. Lise watches his hands from her side."
       "The slip was passed from the ledge to Tom."
       :after #("choose-note")
       :reveal #(#(slip tom.id))
       :pattern "pass the old ?thing")

      (Beat "tom-reads" "hear-tom-read" tom.id
       "Tom reads, ‘Rain, then red paper.’ He turns the slip slightly toward the light. ‘Those were your words, Lise, on that afternoon?’ ‘Yes,’ she says. ‘I wrote what I remembered then.’ Tom tries the line again in his bright voice, this time adding her name. Moss listens from the ledge and does not have to move the drawing."
       "Tom read Lise's line and identified it as her record."
       :after #("pass-slip")
       :pattern "ask ?thing to read the note")

      (Beat "note-end" "settle-note-story" tom.id
       "‘Lise wrote that the rain came first,’ Tom says. ‘I can say that to Ami.’ He folds the slip along its old crease, not across the words, and keeps it in his hand for now. Lise asks for it back after he has shown her. Moss lifts the stone just enough to free a corner of the drawing, then sets it down again."
       "Tom kept the slip to show Ami before returning it."
       :after #("tom-reads")
       :pattern "settle the written story with ?thing")

      (Beat "choose-picture" "choose-red-patch" tom.id
       "You choose the red patch for Tom. He smiles. ‘Ami can see that with me. Tell me what you don't know about it as well.’ Lise agrees that the drawing can go on his stand. It remains on the ledge for the moment, under the stone; the slip is beside it. Tom clears his side of the stand with his sleeve."
       "The red patch was chosen for Tom."
       :after #("discuss-parts") :group "part-choice"
       :pattern "choose the red patch with ?thing")

      (Beat "set-picture" "set-picture-stand" drawing
       "You lift the stone, carry the drawing around the screen, and set it on the small stand. Tom catches the edge before the paper can curl. The screen keeps this side still, and the red shape faces him. Lise's slip stays on the ledge on the other side. ‘Now I can see what you were talking about,’ Tom says."
       "The drawing moved from the ledge to Tom's stand."
       :after #("choose-picture")
       :reveal #(#(drawing stand))
       :pattern "set ?thing on the small stand")

      (Beat "tom-sees" "show-tom-patch" tom.id
       "Tom bends over the drawing. ‘There's the step, and that must be the water line.’ He points to the red patch but stops short of touching it. You tell him Lise may have drawn a block as well as the paper. ‘Then I won't give the red bit a name I can't be sure of,’ he says. He looks again, more slowly."
       "Tom saw the red patch and heard why its identity was uncertain."
       :after #("set-picture")
       :pattern "show the red shape to ?thing")

      (Beat "picture-end" "settle-picture-story" tom.id
       "Tom leaves the drawing on the stand and tries his words: ‘Lise drew a red patch by the step.’ He grins. ‘Ami can tell me what she thinks it looks like.’ Lise comes around the screen to see it with him. Moss stays by the ledge, where the written slip lies open, and calls that the red block was small enough to fit the shape."
       "Tom kept the drawing visible and chose words for its uncertain patch."
       :after #("tom-sees")
       :pattern "settle the picture story with ?thing")

      (Beat "lise-drawing" "hear-drawing-origin" lise.id
       "‘I made the drawing while the afternoon was still fresh,’ Lise says. ‘I wanted the step and the water line, not a perfect picture of every little thing.’ She works at the woodshop, but this was a quick drawing for herself. ‘The red block and the paper were both there that day. I wish I'd drawn one of them bigger.’"
       "Lise described making her quick drawing."
       :after #("read-slip")
       :pattern "ask ?thing about making the drawing")

      (Beat "moss-block" "hear-block-memory" moss.id
       "Moss remembers the little red block as well as the paper. ‘It was easy to see against the cream step,’ they say. ‘I used to set it there when I needed a hand free.’ They turn a palm upward and smile at Lise. ‘I was so sure the patch was paper. You were right to ask me how I knew.’"
       "Moss remembered a red block that could account for the patch."
       :after #("reconsider")
       :pattern "ask ?thing about the block")

      (Beat "tom-ami" "hear-ami-plan" tom.id
       "Tom says Ami likes to point at things and hear their names. ‘Sometimes she points again when I get one wrong,’ he says, with a quick smile. ‘I want to give her something I can stand by, not just the loudest answer.’ He asks whether Lise and Moss would mind if he told Ami that they remembered different parts."
       "Tom explained why he wanted a careful account for Ami."
       :after #("discuss-parts")
       :pattern "ask ?thing about telling ami"))
    :rooms [street.id home.id shop.id]
    :closed [home.id shop.id]
    :cast {moss.id street.id lise.id street.id tom.id street.id}
    :props {drawing lise.id slip lise.id ledge street.id stand street.id
            screen rest rest street.id slot street.id}
    :local {drawing (Entity "feature" "the folded drawing" #("drawing")
                      "A folded drawing of the step, with a red patch near its edge.")
            slip (Entity "feature" "the old slip" #("slip")
                   "A small slip with a line in Lise's handwriting.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the public path, with a little stone on it.")
            stand (Entity "feature" "the small stand" #("stand")
                    "A small stand on Tom's side of the path.")
            screen (Entity "feature" "the wooden screen" #("screen")
                     "A broad wooden screen that can stand in a slot.")
            rest (Entity "feature" "the screen rest" #("screen rest")
                   "A flat rest beside the path.")
            slot (Entity "feature" "the screen slot" #("screen slot")
                   "A slot for the bottom edge of the screen.")}
    :fixtures [drawing slip ledge stand screen rest slot]
    :open-holders {ledge "on" stand "on" rest "on" slot "in"}
    :aliases {moss.id #("moss") lise.id #("lise") tom.id #("tom")}
    :answers {"where is the drawing" drawing-place
              "where is the slip" slip-place
              "where is the screen" screen-state
              "what can tom see" tom-view
              "what did moss remember" memory-state
              "what did lise write" writing-state
              "what was chosen for tom" choice-state}
    :village v))

(setv common
  #("catch the drawing with moss"
    "where is the drawing"
    "hear the afternoon from moss dan"
    "hear the other memory from lise clay"
    "hear the request from tom soto"
    "raise screen against the wind"
    "what can tom see"
    "trace the red patch on drawing"
    "test the view with tom"
    "ask lise for the old slip"
    "where is the slip"
    "read the fold in slip"
    "compare the patch with moss"
    "weigh the two parts with tom"))

(setv walkthroughs
  {"note-end"
    (+ common #("choose the written line with tom"
                "where is the slip"
                "pass the old slip"
                "where is the slip"
                "ask tom to read the note"
                "settle the written story with tom"))
   "picture-end"
    (+ common #("choose the red patch with tom"
                "where is the drawing"
                "set drawing on the small stand"
                "where is the drawing"
                "show the red shape to tom"
                "settle the picture story with tom"))})

(setv optional-walkthroughs
  {"note-end"
    (+ common #("ask lise about making the drawing"
                "ask moss about the block"
                "ask tom about telling ami"
                "choose the written line with tom"
                "pass the old slip"
                "what can tom see"
                "ask tom to read the note"
                "settle the written story with tom"))
   "picture-end"
    (+ common #("ask lise about making the drawing"
                "ask moss about the block"
                "ask tom about telling ami"
                "choose the red patch with tom"
                "set drawing on the small stand"
                "what can tom see"
                "show the red shape to tom"
                "settle the picture story with tom"))})
