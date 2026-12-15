"Deniz and Oded make room for a ball on Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "deniz-lowe-water-bottle")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe")
      home (v.fact "hazelcross-27-cross-piece")
      road (v.fact "cross-piece"))

(assert (and (= (bottle.one "owner") deniz.id)
             (bottle.allowed? "shift" deniz.id)))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")
             (in oded.id (deniz.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "hazel-crescent" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("deniz-lowe-water-bottle" "deniz-lowe" "oded-lowe"
                     "hazelcross-27-cross-piece" "cross-piece")
      start "deniz-run-start"
      lane "deniz-run-lane"
      patch "deniz-run-patch"
      landing "deniz-run-landing"
      far "deniz-run-far"
      tray "deniz-run-tray"
      ball "deniz-run-ball"
      card "deniz-run-card"
      leaf "deniz-run-leaf"
      verge "deniz-run-verge"
      arrow "deniz-run-arrow")

(defn ball-place [w] (at-item w ball))
(defn bottle-place [w] (at-item w bottle.id))
(defn card-place [w] (at-item w card))

(defn trial-answer [w]
  (cond
    (in "second-roll" w.story)
      "Oded reset the ball and rolled it to the landing mark himself. On his first try it struck the bottle."
    (in "first-roll" w.story)
      "Oded rolled the ball himself. It struck the bottle and both rolled onto the patch."
    True
      "Oded hasn't tried his roll yet."))

(defn deniz-answer [w]
  (cond
    (in "change-mind" w.story)
      "Deniz has changed their mind: Oded can set up and play his run while they stay nearby."
    (in "deniz-worry" w.story)
      "Deniz thought Oded needed someone to guide each roll. They haven't agreed to his plan yet."
    (in "first-roll" w.story)
      "Deniz caught the surprise of the first roll but hasn't said what they think Oded needs."
    True
      "Deniz hasn't said what they think Oded needs for the run."))

(defn plan-answer [w]
  (cond
    (in "choose-long" w.story)
      "Oded chose the long run to the far mark."
    (in "choose-tray" w.story)
      "Oded chose the run into the shallow tray."
    (in "talk-play" w.story)
      "Oded has described a long run and a tray run, but hasn't chosen one."
    True
      "Oded hasn't described his two runs yet."))

(defn leaf-place [w] (at-item w leaf))

(setv story-type
  (connected-story
    "Oded's Ball and the Gray Bottle"
    road.id
    "A blue ball is waiting at a chalk start on Cross Piece. Oded points down a short lane of paving stones. ‘I made a run. I want to do it myself.’ Beside the lane, Deniz has set their gray water bottle down after bringing it from the shelf at home. The first roll is ready; the bottle is closer to the lane than either of them thinks."
    "Help Oded try his run, then let him choose where the ball will finish."
    {"long-end" #("ball-at-far-mark" "The blue ball rests at the far mark, beside Oded's card.")
     "tray-end" #("ball-in-tray" "The blue ball rests in the shallow tray, beside Oded's card.")}
    #(
      (Beat "first-roll" "invite-first-roll" oded.id
        "‘Watch this,’ Oded says. He pushes the blue ball along the paving with one finger. It runs wide, taps Deniz's bottle with a clear clink, and sends it rolling onto the chalk patch. The ball follows it there. Deniz reaches out too late. Oded looks at the two things on the patch, then says quietly, ‘That wasn't my end.’"
        "Oded's first roll moved the ball and bottle onto the patch."
        :reveal #(#(ball patch) #(bottle.id patch))
        :pattern "invite ?thing to roll")

      (Beat "lift-bottle" "ask-bottle-lift" deniz.id
        "You point to the bottle before another roll. Deniz picks it up from the patch and holds it in their hand. The gray steel is dry, and the bottle is still closed. ‘I put it too close,’ they say. Oded watches the clear lane. His ball remains on the patch; moving the bottle hasn't sent it back to the start."
        "Deniz lifted their bottle and holds it."
        :after #("first-roll")
        :reveal #(#(bottle.id deniz.id))
        :pattern "ask ?thing to lift the bottle")

      (Beat "deniz-worry" "hear-deniz-worry" deniz.id
        "Deniz looks at Oded's ball, then at the chalk. ‘I thought I should guide every roll,’ they say. ‘It went straight at my bottle. Perhaps the lane is too hard for him to use alone.’ Oded folds his arms. ‘I can set it up,’ he says. ‘I just didn't see the bottle beside it.’ Deniz is not sure yet."
        "Deniz said why they thought Oded needed advice."
        :after #("lift-bottle")
        :pattern "hear ?thing explain the worry")

      (Beat "reset-ball" "invite-reset" oded.id
        "You ask Oded how he would start again. He walks to the patch, picks up his ball, and sets it on the chalk start himself. He turns it until the blue side faces up, although the ball is blue all over. ‘There,’ he says, with a quick smile. Deniz keeps the bottle in their hand and lets him do the setting."
        "Oded moved his ball from the patch to the start."
        :after #("lift-bottle")
        :reveal #(#(ball start))
        :pattern "invite ?thing to reset the ball")

      (Beat "second-roll" "watch-second-roll" oded.id
        "Oded crouches, looks along the paving and gives the ball a small push. It rattles over a seam, stays inside the chalk and stops at the landing mark. He stands without asking anyone to move it for him. ‘I can do that part,’ he says. Deniz has seen the whole roll. They look from the landing mark to Oded's face."
        "Oded rolled the ball from the start to the landing mark."
        :after #("reset-ball" "deniz-worry")
        :reveal #(#(ball landing))
        :pattern "watch ?thing try the lane again")

      (Beat "change-mind" "ask-deniz-view" deniz.id
        "You ask Deniz what they saw. They smile at Oded. ‘You put it back and aimed it yourself. I was wrong to think you needed my hand for every roll.’ Oded gives a small, pleased nod. Deniz still wants to stay nearby with their bottle, but agrees that Oded can choose and set up his own next run."
        "Deniz changed their mind after seeing Oded reset and aim."
        :after #("second-roll")
        :pattern "ask ?thing what changed")

      (Beat "talk-play" "hear-oded-plans" oded.id
        "Oded points past the landing mark. ‘I could make a long run to that far mark. Or I could send it into my shallow tray and hear it stop.’ He has a small paper card for an end sign. ‘You can help me set the card where I choose. I'll roll the ball.’ Deniz listens without choosing for him."
        "Oded offered a far mark and a tray as different ends."
        :after #("change-mind")
        :pattern "hear ?thing describe the runs")

      (Beat "choose-long" "choose-long-run" oded.id
        "‘The far mark,’ Oded says. He stretches an arm toward it and traces the way through the air. He wants to see whether a longer push will keep the ball on the paving. The ball stays at the landing mark for now, and the card stays at the start. Oded asks you to set his card beside the far mark."
        "Oded chose the far mark without moving the ball or card."
        :after #("talk-play")
        :group "run-choice"
        :pattern "choose the long run with ?thing")

      (Beat "long-card" "set-long-card" oded.id
        "You carry the paper card from the start and set it beside the far mark, just as Oded asks. Its pale edge lifts in the air, then settles against the stone. Oded crouches to look from the landing mark toward the card. ‘I can see it from here,’ he says. The blue ball is still at the landing mark."
        "The visitor moved Oded's card to the far mark."
        :after #("choose-long")
        :reveal #(#(card far))
        :pattern "set the far card with ?thing")

      (Beat "long-roll" "roll-to-far" oded.id
        "Oded collects the ball at the landing mark and places it for his long roll. He draws his hand back, then gives it a firmer push than before. The ball crosses the seam, wobbles, and reaches the far mark beside the card. ‘It went past the little crack!’ he says. Deniz lets out a breath and gives him a wide smile."
        "Oded rolled the ball to the far mark beside the card."
        :after #("long-card")
        :reveal #(#(ball far))
        :pattern "watch the long roll with ?thing")

      (Beat "long-end" "finish-far-run" oded.id
        "Oded walks to the far mark and bends to see the ball beside his card. ‘Next time I might try from farther back,’ he says. He leaves both where they are for a moment so Deniz can see. Deniz holds their bottle and answers, ‘You can show me when you're ready.’ Oded grins at the long line of paving."
        "The ball and card remain together at the far mark."
        :after #("long-roll")
        :pattern "finish the far run with ?thing")

      (Beat "choose-tray" "choose-tray-run" oded.id
        "‘The tray,’ Oded says. He taps its shallow edge and listens to the little sound. He wants the ball to arrive with a clack he can hear. The ball remains at the landing mark, and the card is still at the start. He asks you to set the card inside the tray, where he can see the end."
        "Oded chose the tray without moving the ball or card."
        :after #("talk-play")
        :group "run-choice"
        :pattern "choose the tray run with ?thing")

      (Beat "tray-card" "set-tray-card" oded.id
        "You carry the card from the start and lay it inside the shallow tray. Oded looks along the paving, then points to the pale card. ‘That's the end. I can see it.’ He taps the edge of the tray once, pleased with the sound. The ball remains at the landing mark until he is ready to roll it."
        "The visitor moved Oded's card into the tray."
        :after #("choose-tray")
        :reveal #(#(card tray))
        :pattern "set the tray card with ?thing")

      (Beat "tray-roll" "roll-to-tray" oded.id
        "Oded picks up the ball at the landing mark and lines it up with the tray. His first touch is gentle; the ball travels across the paving and bumps over the shallow edge. Clack. It stops beside the card. Oded laughs at the sound and taps the tray again. Deniz laughs too, but lets him keep the next turn."
        "Oded rolled the ball into the tray beside the card."
        :after #("tray-card")
        :reveal #(#(ball tray))
        :pattern "watch the tray roll with ?thing")

      (Beat "tray-end" "finish-tray-run" oded.id
        "Oded bends over the tray, looking at the ball and the pale card together. ‘I heard it before I saw it stop,’ he says. He leaves them there for a moment and makes the clack again with a fingertip on the edge. Deniz holds their bottle and listens. Oded is already thinking about another sound for another run."
        "The ball and card remain together in the tray."
        :after #("tray-roll")
        :pattern "finish the tray run with ?thing")

      (Beat "first-sight" "hear-first-sight" oded.id
        "‘I saw the ball turn,’ Oded says, describing his first roll. He points to the place where the bottle had stood beside the chalk. ‘Then I heard the clink. I didn't mean to hit it.’ He shows you the little push he used, keeping his finger in the air. He is talking about that earlier roll, not making another one."
        "Oded described what he saw on his first roll."
        :after #("first-roll")
        :pattern "hear ?thing recall the first roll")

      (Beat "bottle-story" "hear-bottle-story" deniz.id
        "Deniz turns the bottle in their hand. Its gray surface catches a little soft light. ‘It's mine. I brought it from the shelf at home because I wanted a drink while we were out.’ They touch its round edge with a thumb. ‘I should have looked where I set it.’ Oded glances up, then goes back to studying his paving stones."
        "Deniz described bringing and holding their bottle."
        :after #("lift-bottle")
        :pattern "hear ?thing describe the bottle")

      (Beat "aim-story" "hear-aim-story" oded.id
        "Oded shows you how he looked along the chalk for his second roll. He puts one eye near the level of his hand and points along the lane. ‘The seam makes it jump a little,’ he says. ‘I pushed this way so it came back inside the line.’ He is explaining the roll he already made, not promising the next one."
        "Oded explained how he aimed his second roll."
        :after #("second-roll")
        :pattern "hear ?thing explain the aim")

      (Beat "move-leaf" "sweep-leaf" oded.id
        "A dry leaf lies on the lane, its edge curled up from the stone. Oded asks whether you can move it without rubbing out his chalk. You pinch the stem and set it on the gravel verge. The leaf makes a soft scrape as it settles. ‘Now I can see that bit of the line,’ he says, and points rather than touching it."
        "The visitor moved the leaf from the lane to the verge."
        :after #("first-roll")
        :reveal #(#(leaf verge))
        :pattern "sweep the leaf aside with ?thing")

      (Beat "draw-arrow" "draw-start-arrow" oded.id
        "Oded offers you a bit of chalk and points beside his start. You draw a small arrow in the direction he indicates. He crouches to inspect it, then adds a short line with his finger in the air. ‘That's the way I mean,’ he says. The arrow is a sign at the start; drawing it doesn't move the ball."
        "The visitor drew an arrow at Oded's start."
        :after #("reset-ball")
        :reveal #(#(arrow start))
        :pattern "draw the start arrow with ?thing")

      (Beat "home-story" "hear-home-story" deniz.id
        "Deniz points toward the blue trim of their home across the way. ‘The bottle usually lives on our shelf. I brought it out, and Oded brought the ball and the tray for his game.’ They give a little laugh. ‘I was thinking about a drink, not where a ball might go.’ The door stays shut while everyone talks outside."
        "Deniz explained what they brought outside."
        :after #("lift-bottle")
        :pattern "hear ?thing describe coming outside")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {deniz.id road.id oded.id road.id}
    :props {bottle.id lane
            start road.id lane road.id patch road.id landing road.id
            far road.id tray road.id ball start card start
            leaf lane verge road.id arrow None}
    :local {
      start (Entity "feature" "the chalk start" #("start" "chalk start")
                    "A short chalk line marks the start of Oded's run.")
      lane (Entity "feature" "the chalk lane" #("lane" "chalk lane")
                   "Two chalk lines follow the paving toward a landing mark.")
      patch (Entity "feature" "the chalk patch" #("patch" "chalk patch")
                    "A pale patch of chalk lies beside the lane.")
      landing (Entity "feature" "the landing mark" #("landing" "landing mark")
                      "A small mark ends the first length of the lane.")
      far (Entity "feature" "the far mark" #("far mark")
                  "A chalk mark lies farther along the paving.")
      tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
                   "Oded's tray has a shallow edge and a hard bottom.")
      ball (Entity "feature" "the blue ball" #("ball" "blue ball")
                   "Oded's small ball is blue all over.")
      card (Entity "feature" "the paper card" #("card" "paper card")
                   "A pale card can mark an end for Oded's run.")
      leaf (Entity "feature" "the dry leaf" #("leaf" "dry leaf")
                   "A dry leaf has a curled edge and a short stem.")
      verge (Entity "feature" "the gravel verge" #("verge" "gravel verge")
                    "A strip of gravel runs along the edge of the paving.")
      arrow (Entity "feature" "the chalk arrow" #("arrow" "chalk arrow")
                    "A small arrow points along Oded's lane.")}
    :fixtures [bottle.id start lane patch landing far tray ball card leaf verge arrow]
    :open-holders {start "on" lane "on" patch "on" landing "on"
                   far "on" tray "in" verge "on"}
    :aliases {deniz.id #("deniz") oded.id #("oded") bottle.id #("bottle" "water bottle")}
    :answers {"where is the ball" ball-place
              "where is the bottle" bottle-place
              "where is the card" card-place
              "where is the leaf" leaf-place
              "what did oded do" trial-answer
              "what does deniz think" deniz-answer
              "what is odeds plan" plan-answer}
    :village v))

(setv common
  #("invite oded to roll"
    "where is the ball"
    "where is the bottle"
    "ask deniz to lift the bottle"
    "where is the ball"
    "where is the bottle"
    "hear deniz explain the worry"
    "invite oded to reset the ball"
    "where is the ball"
    "watch oded try the lane again"
    "where is the ball"
    "ask deniz what changed"
    "hear oded describe the runs"))

(setv walkthroughs
  {"long-end"
    (+ common
       #("choose the long run with oded"
         "where is the card"
         "set the far card with oded"
         "where is the card"
         "where is the ball"
         "watch the long roll with oded"
         "where is the ball"
         "finish the far run with oded"))
   "tray-end"
    (+ common
       #("choose the tray run with oded"
         "where is the card"
         "set the tray card with oded"
         "where is the card"
         "where is the ball"
         "watch the tray roll with oded"
         "where is the ball"
         "finish the tray run with oded"))})

(setv optional-walkthroughs
  {"long-end"
    (+ common
       #("hear oded recall the first roll"
         "hear deniz describe the bottle"
         "hear oded explain the aim"
         "where is the leaf"
         "sweep the leaf aside with oded"
         "where is the leaf"
         "draw the start arrow with oded"
         "hear deniz describe coming outside"
         "choose the long run with oded"
         "set the far card with oded"
         "watch the long roll with oded"
         "finish the far run with oded"))
   "tray-end"
    (+ common
       #("hear oded recall the first roll"
         "hear deniz describe the bottle"
         "hear oded explain the aim"
         "sweep the leaf aside with oded"
         "draw the start arrow with oded"
         "hear deniz describe coming outside"
         "choose the tray run with oded"
         "set the tray card with oded"
         "watch the tray roll with oded"
         "finish the tray run with oded"))})
