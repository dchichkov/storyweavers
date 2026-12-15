"Lee Bell's pocket tin and the bright crease."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "lee-bell-pocket-tin")
      lee (v.fact "lee-bell")
      danny (v.fact "danny-bell")
      oona (v.fact "oona-bell")
      home (v.fact "birchfield-21-birch-walk")
      walk (v.fact "birch-walk")
      rise (v.fact "kite-rise")
      patch "bell-crease-patch"
      board "bell-crease-board"
      tray "bell-crease-tray"
      paper "bell-crease-paper"
      drawing "bell-crease-drawing")

(assert (= (tin.one "owner") lee.id))
(assert (and (tin.allowed? "shift" lee.id) (tin.allowed? "lend" lee.id)))
(assert (= (tin.attribute "base") "tin"))
(assert (and (= (get lee.fields "pronouns") "they")
             (= (get home.fields "access") "family")))
(assert (and (= (walk.attribute "access") "open")
             (in rise.id (walk.targets "joins"))))

(setv entry-room walk.id
      anchor-facts #("lee-bell-pocket-tin" "lee-bell" "danny-bell"
                     "oona-bell" "birchfield-21-birch-walk"
                     "birch-walk" "kite-rise"))

(defn places [w]
  (+ (at-item w tin.id) " " (at-item w drawing)))

(defn seam [w]
  (cond
    (in "press-seam" w.story)
      "The edge has been pressed down. The bright crease is flatter, and the seam closes."
    (in "danny-try" w.story)
      "Danny's try left a bright crease in the raised edge. The seam still has a gap."
    True
      "The fall left a gap at the seam. No one has pressed the edge yet."))

(defn lee-wish [w]
  (cond
    (in "choose-fix" w.story)
      "Lee chose to close the tin now, even though pressing will flatten the crease."
    (in "choose-keep" w.story)
      "Lee chose to leave the crease as it is and make a drawing of it."
    (in "weigh-choices" w.story)
      "Lee wants to choose between a closed tin and a clear view of the crease."
    True
      "Lee wants their tin to keep things again, but they are still finding out what happened."))

(defn danny-memory [w]
  (if (in "danny-try" w.story)
    "Danny saw the edge lift when he pressed it. He knows his try made the bright crease."
    "Danny has not yet tried to close the seam."))

(defn drawing-state [w]
  (if (in "draw-edge" w.story)
    "The drawing shows the raised edge and the bright crease as they looked before any repair."
    "There is no drawing of the edge yet."))

(defn tin-owner [w]
  "Lee owns the pocket tin. Lee can lend it or shift it; the others ask them first.")

(setv story-type
  (connected-story
    "Lee Bell and the Bright Crease"
    walk.id
    "Clack! Lee's small red pocket tin has slipped from their hand and landed on a clear patch of Birch Walk. Its seam has opened a little. Lee crouches beside it; Danny and Oona stop close by. A board, a tray, and a sheet of paper are on the pavement. Lee reaches for the tin, then stops. ‘Did it bend when it fell?’"
    "Help Lee decide whether to close the tin now or keep the bent edge visible."
    {"fix-end" #("tin-closed" "The tin is closed on the tray, with its crease pressed flatter.")
     "keep-end" #("crease-kept" "The tin rests on the paper with its raised crease still visible.")}

    #((Beat "call-lee" "call-lee" lee.id
       "Lee looks up through their glasses. ‘It was ready when I brought it out. I wanted to keep a little thing in it, but I hadn't put anything inside yet.’ They point at the oval tin without touching it. ‘I heard one clack, not two. Could you look with me before anybody pushes the edge?’ Danny bends closer, his hand still at his side."
       "Lee asked for a look at the fallen tin."
       :pattern "call ?thing over to the tin")

      (Beat "hear-oona" "hear-oona" oona.id
       "Oona kneels on the other side of the patch. ‘I saw the red side turn over,’ she says. ‘Then it went clack.’ She holds out two hands to show the turn, nearly touching the tin, but pulls them back. ‘I didn't see the little edge until it stopped.’ Lee thanks her. Danny says a turn in the air might explain the sound, but he isn't sure."
       "Oona described the fall and what she did not see."
       :after #("call-lee") :pattern "hear ?thing describe the fall")

      (Beat "danny-try" "danny-try" danny.id
       "Danny asks Lee if he can try the edge. Lee nods. He lifts the tin onto the board and presses where the seam looks highest. There is a small click, but the gap grows instead of closing. A bright crease catches the light. ‘Oh. I pushed the wrong bit,’ he says quietly. Lee leans in. ‘Please don't try it again yet.’"
       "Danny moved the tin to the board and made a bright crease."
       :after #("call-lee") :reveal #(#(tin.id board))
       :pattern "invite ?thing to try the edge")

      (Beat "trace-edge" "trace-edge" tin.id
       "You follow the raised edge with your eyes, not your finger. The bright line is short, with a little turn at one end. Danny points from a little way off. ‘That turn wasn't what I meant to make.’ Lee tips their head until the line catches the light. Oona says it looks like a tiny bent road. No one presses the tin."
       "The raised edge and the new crease can be seen."
       :after #("danny-try") :pattern "trace the bent edge of ?thing")

      (Beat "weigh-choices" "weigh-choices" lee.id
       "Lee taps the board beside the tin. ‘I could press the edge down and have it close today. Or I could leave that little turn alone and draw it while I can still see it.’ Danny says pressing may make the line harder to read. Oona wants to draw the turn before it changes. Lee looks at you. ‘Help me pick one for now.’"
       "Lee compared closing the tin with keeping the crease visible."
       :after #("trace-edge") :pattern "weigh the two plans with ?thing")

      (Beat "choose-fix" "choose-fix" lee.id
       "Lee takes a breath. ‘I'd rather have it close now. I can remember that Danny made the crease, even if I can't see its shape so well afterward.’ Oona touches the corner of the paper and lets go. Danny offers to hold the tray steady. Lee says you may help press the edge, but nobody moves the tin yet."
       "Lee chose to close the tin; it remains on the board."
       :after #("weigh-choices") :group "tin-plan"
       :pattern "choose the closing plan with ?thing")

      (Beat "press-seam" "press-seam" tin.id
       "With Lee's leave, you move the tin onto the tray. Danny steadies the tray while Lee shows you the high bit. You press the edge gently against the flat surface. It gives with a faint tick. The gap comes together, and the bright crease becomes a flatter line. Oona bends low to see it. ‘The little road is almost straight,’ she says."
       "The tin moved to the tray and its edge was pressed flat."
       :after #("choose-fix") :reveal #(#(tin.id tray))
       :pattern "press the seam of ?thing")

      (Beat "test-closed" "test-closed" lee.id
       "Lee puts a fingertip on the lid and gives it a small lift, then closes it again. This time the edges meet. ‘It works,’ they say, with a quick smile. Danny lets go of the tray. Oona looks for the sharp turn she saw before. She can still find a bright line, but she has to move her head to catch it in the light."
       "Lee tested the lid; it closes, though the crease is harder to see."
       :after #("press-seam") :pattern "test the lid with ?thing")

      (Beat "fix-end" "fix-end" lee.id
       "Lee leaves the closed tin on the tray for a moment and holds out a hand for Oona to see the edge. ‘I can use it again,’ they say. Oona smiles, though she gives the faint line one more look. Danny says, ‘Next time I'll look longer before I press.’ Lee nudges his sleeve. ‘You can look with me now.’"
       "Lee has a closed tin on the tray."
       :after #("test-closed") :pattern "finish the closing plan with ?thing")

      (Beat "choose-keep" "choose-keep" lee.id
       "Lee shakes their head at the tray. ‘I want to see that turn again, just as it is. We can close the tin another day.’ Oona looks brighter. Danny says the open seam means Lee cannot count on the lid staying shut. ‘I know,’ Lee says. ‘That's why I won't put anything inside.’ The tin stays where it is on the board."
       "Lee chose to keep the raised crease visible; the tin has not moved."
       :after #("weigh-choices") :group "tin-plan"
       :pattern "choose the keeping plan with ?thing")

      (Beat "move-to-paper" "move-to-paper" lee.id
       "Lee lends you the tin for a moment and shows you where to hold its smooth sides. You lift it from the board and set it on the paper in the tray, with the bright crease facing up. Lee takes their hands away only when it is still. ‘Now the red stands out,’ Oona says. The seam remains open; nobody presses it."
       "The tin moved from the board onto the paper, with the crease raised."
       :after #("choose-keep") :reveal #(#(tin.id paper))
       :pattern "settle the tin on paper with ?thing")

      (Beat "draw-edge" "draw-edge" oona.id
       "Oona holds the paper still at one corner while you draw the raised edge on a separate small sheet. You add the short bright line and its turn. Lee checks from the side. ‘The turn goes this way,’ they say, pointing without touching the tin. You finish the line and set the drawing on the board. Oona compares the two shapes."
       "A drawing of the raised edge was made and set on the board."
       :after #("move-to-paper") :reveal #(#(drawing board))
       :pattern "draw the raised edge with ?thing")

      (Beat "compare-drawing" "compare-drawing" danny.id
       "Danny looks from the drawing to the tin. ‘There. That's the bit I couldn't explain.’ He points to the turn on the drawing, then holds his hand above the tin without touching it. Lee can see how his push changed the edge. Oona asks whether the drawing will help later. ‘It might,’ Lee says. ‘We can see what we're trying to change, if nothing else.’"
       "Danny and Lee compared the drawing with the still raised edge."
       :after #("draw-edge") :pattern "compare the drawing with ?thing")

      (Beat "keep-end" "keep-end" lee.id
       "Lee leaves the tin on its paper and the drawing on the board. The lid still has a gap, but the little turn in the edge is clear. ‘I like knowing where to look,’ they say. Oona holds her hand beside the drawing, careful not to cover it. Danny watches the bright line catch the light. ‘We'll have another look another day.’"
       "The tin remains open on the paper, and its drawing remains visible."
       :after #("compare-drawing") :pattern "finish the keeping plan with ?thing")

      (Beat "tin-story" "tin-story" lee.id
       "Lee says they brought the pocket tin out from its shelf at home. ‘It's light, but I wasn't watching my hand when it slipped.’ They make a small oval with their fingers. ‘I like that it fits in one hand. I was going to find something small enough to keep in it, not fill it all at once.’ Their quick smile comes back."
       "Lee described bringing out their pocket tin."
       :after #("call-lee") :pattern "ask ?thing about bringing the tin")

      (Beat "danny-memory" "danny-memory" danny.id
       "Danny holds his hand above the board to show where he pressed earlier. ‘I thought the highest bit needed to go down. Instead it turned under my finger and made that bright line.’ He draws his hand back. ‘I didn't see the edge clearly enough before I tried.’ His voice stays quiet, but he does not pretend the crease was already there."
       "Danny explained the mistake he made earlier."
       :after #("danny-try") :pattern "ask ?thing about his first try")

      (Beat "oona-fall" "oona-fall" oona.id
       "Oona puts one hand high and the other low. ‘I saw it turn like this. I didn't see which bit hit first.’ She turns her hands again, more slowly, then laughs when she loses the shape. Lee asks whether she heard the click Danny made afterward. ‘Yes! That was a smaller sound,’ Oona says. She makes both sounds, clack and click."
       "Oona separated the sound of the fall from Danny's later click."
       :after #("danny-try") :pattern "ask ?thing about the two sounds")

      (Beat "lee-use" "lee-use" lee.id
       "‘I don't need the tin to hold anything this minute,’ Lee says. ‘If it closes, I can choose something for it later. If it stays open, I can leave it empty until we decide what to do.’ They hold a finger and thumb apart to show a small gap. ‘Either way, I don't want a little thing falling out without my seeing it.’"
       "Lee explained why they can leave the tin empty for now."
       :after #("weigh-choices") :pattern "ask ?thing about using the tin")

      (Beat "danny-light" "danny-light" danny.id
       "Danny moves his head from side to side, showing how the light caught the crease when he first made it. ‘From here it looked almost white. From over there I could see the red edge again.’ He asks Lee to try the same angle. Lee does, then steps aside so Oona can see. Nobody needs to touch the tin to find the line."
       "Danny showed the others an angle for seeing the bright line."
       :after #("trace-edge") :pattern "ask ?thing about the light")

      (Beat "oona-lines" "oona-lines" oona.id
       "Oona holds an imaginary pencil over her palm. ‘I'd draw the long side first, then the little turn. If I start with the little bit, I make it too big.’ She looks at Lee with a straight face. ‘A drawing can show where to look, but it can't hold a thing like a tin can.’ Danny smiles. ‘That's a useful difference,’ he says."
       "Oona described how she would draw the edge."
       :after #("weigh-choices") :pattern "ask ?thing about drawing lines")

      (Beat "paper-corner" "paper-corner" oona.id
       "Oona points to a clear corner of the paper. ‘It's pale enough for the red to show. And if I hold this corner, I don't have to cover the middle.’ She spreads her fingers on her own knee to show the space she means. Lee says a steady sheet would be useful for looking closely. Oona keeps her hands to herself while she waits."
       "Oona showed how she could hold a corner clear of the middle."
       :after #("danny-try") :pattern "discuss the paper corner with ?thing"))

    :rooms [walk.id rise.id home.id]
    :closed [home.id]
    :cast {lee.id walk.id danny.id walk.id oona.id walk.id}
    :props {tin.id patch patch walk.id board walk.id tray walk.id
            paper tray drawing None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                         "A clear patch of pavement beside the path.")
            board (Entity "feature" "the small board" #("board")
                         "A flat board with room for a small thing.")
            tray (Entity "feature" "the shallow tray" #("tray")
                        "A shallow tray with a flat bottom.")
            paper (Entity "feature" "the pale paper" #("paper" "sheet")
                          "A pale sheet in the tray.")
            drawing (Entity "feature" "the edge drawing" #("drawing")
                            "A small drawing of the raised edge of the tin.")}
    :fixtures [tin.id patch board tray paper drawing]
    :open-holders {patch "on" board "on" tray "in" paper "on"}
    :aliases {lee.id #("lee") danny.id #("danny") oona.id #("oona")
              tin.id #("tin" "pocket tin")}
    :answers {"where are the tin and drawing" places
              "what shape is the seam" seam
              "what does lee want" lee-wish
              "what did danny see" danny-memory
              "what does the drawing show" drawing-state
              "who owns the tin" tin-owner}
    :village v))

(setv common
  #("call lee over to the tin"
    "hear oona describe the fall"
    "where are the tin and drawing"
    "invite danny to try the edge"
    "where are the tin and drawing"
    "trace the bent edge of tin"
    "weigh the two plans with lee"))

(setv fix-route
  #("choose the closing plan with lee"
    "where are the tin and drawing"
    "press the seam of tin"
    "where are the tin and drawing"
    "test the lid with lee"
    "finish the closing plan with lee"))

(setv keep-route
  #("choose the keeping plan with lee"
    "where are the tin and drawing"
    "settle the tin on paper with lee"
    "where are the tin and drawing"
    "draw the raised edge with oona"
    "where are the tin and drawing"
    "compare the drawing with danny"
    "finish the keeping plan with lee"))

(setv extra-talk
  #("ask lee about bringing the tin"
    "ask danny about his first try"
    "ask oona about the two sounds"
    "ask lee about using the tin"
    "ask danny about the light"
    "ask oona about drawing lines"
    "discuss the paper corner with oona"))

(setv walkthroughs
  {"fix-end" (+ common fix-route)
   "keep-end" (+ common keep-route)})

(setv optional-walkthroughs
  {"fix-end" (+ common extra-talk fix-route)
   "keep-end" (+ common extra-talk keep-route)})
