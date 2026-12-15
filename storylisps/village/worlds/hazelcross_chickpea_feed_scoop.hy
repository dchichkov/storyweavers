"An independent game begins with a counter on the pavement."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "hazelcross-chickpea-feed-scoop")
      femi (v.fact "femi-blake")
      oded (v.fact "oded-lowe")
      deniz (v.fact "deniz-lowe")
      hen (v.fact "hazelcross-chickpea")
      home (v.fact "hazelcross-29-hazel-crescent")
      road (v.fact "hazel-crescent"))

(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.one "owner") femi.id)
             (= (scoop.one "used-with") hen.id)
             (scoop.allowed? "lend" femi.id)
             (scoop.allowed? "shift" femi.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get femi.fields "role") "carpenter")
             (= (hen.one "owner") femi.id)))
(assert (and (= (get oded.fields "pronouns") "he")
             (= (get oded.fields "group") "child")
             (in deniz.id (oded.targets "parent"))))
(assert (and (= (get deniz.fields "pronouns") "they")
             (in femi.id (deniz.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in "cross-piece" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("hazelcross-chickpea-feed-scoop" "femi-blake"
                     "oded-lowe" "deniz-lowe" "hazelcross-chickpea"
                     "hazelcross-29-hazel-crescent" "hazel-crescent")
      tray "scoop-game-tray"
      ground "scoop-game-ground"
      counter "scoop-game-counter"
      slip "scoop-game-slip"
      paper "scoop-game-paper"
      tin "scoop-game-tin"
      strip "scoop-game-strip"
      marker "scoop-game-marker")

(defn scoop-place [w] (at-item w scoop.id))
(defn counter-place [w] (at-item w counter))
(defn slip-place [w] (at-item w slip))

(defn slip-reading [w]
  (cond
    (in "read-slip" w.story)
      "You saw a dot, an arrow and a small oval. The arrow pointed from the dot to the oval."
    (in "fold-slip" w.story)
      "Oded folded the slip before you read it. He has it now."
    (in "try-scoop" w.story)
      "The slip is open on the tray. You can read it now."
    True
      "You haven't seen a slip yet."))

(defn oded-attempt [w]
  (cond
    (in "try-scoop" w.story)
      "Oded lifted the counter with the scoop by himself. It slipped off when he tipped the scoop."
    (in "lend-scoop" w.story)
      "Oded has a chance to try the scoop, but he hasn't tried it yet."
    True
      "Oded wants to try his game himself; he hasn't tried the scoop."))

(defn game-plan [w]
  (cond
    (in "paper-move" w.story)
      "The red counter is on the paper for Oded's open game."
    (in "tin-move" w.story)
      "The red counter is in the tin for Oded's covered game."
    (in "choose-paper" w.story)
      "Oded chose an open game on paper. The counter hasn't been moved to the paper yet."
    (in "choose-tin" w.story)
      "Oded chose a game with the counter in a tin. The counter hasn't been moved into the tin yet."
    (in "discuss-game" w.story)
      "Oded is thinking about the paper and the tin."
    True
      "Oded hasn't chosen where to start the game."))

(setv story-type
  (connected-story
    "Oded and the Arrow Under the Counter"
    road.id
    "A red wooden counter jumps off Oded's tray and knocks against Femi's boot. Oded catches it before it reaches the curb. ‘I can make a game,’ he says, putting it back on the tray. ‘I want to do the first bit myself.’ Femi stands beside him with Chickpea's feed scoop in his hand; Deniz is watching from the grass edge of Hazel Crescent."
    "Help Oded try his idea, then make a place for the game he chooses."
    {"paper-end" #("paper-game" "Oded's counter is on the paper, ready for an open game.")
     "tin-end" #("tin-game" "Oded's counter is in the tin, ready for a game of finding it.")}
    #(
      (Beat "notice-game" "notice-game" oded.id
        "Oded sets a little tray on the pavement. A red counter, a blue marker and a narrow strip are his game things. He has folded paper and a small tin too. ‘The counter has to travel,’ he says. ‘Not in my hand. That would be too easy.’ Deniz smiles but doesn't tell him how to make it move. Femi turns the small scoop in his hand."
        "Oded wants the counter to travel without carrying it in his hand."
        :pattern "ask ?thing about the tray")

      (Beat "lend-scoop" "lend-scoop" femi.id
        "‘May I try that?’ Oded asks, pointing at the scoop. Femi looks at its clean, round edge. ‘Yes, for one try with your wooden counter. Then please give it back; it's Chickpea's feed scoop.’ He sets it on the tray for Oded. The little tin scoop is light, with a firm grip. Deniz lets Oded reach for it himself."
        "Femi lent his scoop to Oded for a try."
        :after #("notice-game")
        :reveal #(#(scoop.id tray))
        :pattern "ask ?thing to lend the scoop")

      (Beat "try-scoop" "try-scoop" oded.id
        "Oded grips the scoop and slides its round edge under the red counter. He lifts it clear of the tray without help. ‘Look, I did it!’ Then he tips the scoop too far. The counter clicks onto the pavement, and a small folded slip that had been under it opens on the tray. Oded looks at the fallen counter. ‘Oh. I went too fast.’"
        "Oded lifted the counter alone, then tipped it onto the pavement."
        :after #("lend-scoop")
        :reveal #(#(scoop.id oded.id) #(counter ground) #(slip tray))
        :pattern "invite ?thing to try the scoop")

      (Beat "read-slip" "read-slip" slip
        "On the little slip is a dot, an arrow and a small oval. The arrow points from the dot to the oval. The pencil line is pale, but the shapes are clear while the slip lies open. Oded notices you reading it. ‘That's my first idea,’ he says. ‘I drew it before I knew if I could lift the counter.’ He doesn't say it has to be the game."
        "You saw Oded's dot, arrow and oval."
        :after #("try-scoop")
        :pattern "read the marks on ?thing")

      (Beat "fold-slip" "fold-slip" oded.id
        "Oded folds the slip small again and closes it in his hand. ‘I don't need the drawing to tell me what happened,’ he says. He gives the scoop back to Femi, who holds it by the firm grip. The counter is still on the pavement. Deniz crouches beside Oded, leaving him room to see it rather than reaching across him."
        "Oded folded his slip and returned the scoop to Femi."
        :after #("try-scoop")
        :reveal #(#(slip oded.id) #(scoop.id femi.id))
        :pattern "ask ?thing to fold the slip")

      (Beat "recover-counter" "recover-counter" counter
        "You guide the red counter back onto the tray with one finger. It makes a small wooden click beside the strip. Oded watches the short trip. ‘That counts as moving it,’ he says, ‘but I want a game where I choose where it goes.’ The pavement where the counter landed is clear. Femi keeps the scoop in his own hand."
        "You moved the red counter from the pavement to the tray."
        :after #("fold-slip")
        :reveal #(#(counter tray))
        :pattern "guide ?thing back to the tray")

      (Beat "discuss-game" "discuss-game" deniz.id
        "Deniz asks Oded what he wants to do next. ‘A place for the counter,’ he says. He offers his folded paper and his small tin as two ideas. On paper he could see the counter travel; in the tin he could close his eyes and find it by sound. ‘Both are yours to try,’ Deniz says. ‘Which shall we get ready?’"
        "Deniz helped Oded name two different games."
        :after #("recover-counter")
        :pattern "discuss the next game with ?thing")

      (Beat "choose-paper" "choose-paper" oded.id
        "‘The paper,’ Oded says. ‘I want to see where the counter goes this time.’ He holds up the folded sheet but doesn't open it yet. The counter stays on the tray. Deniz asks where he would like the paper, and Oded points to a clear patch beside him. Femi shifts his feet to leave that patch open."
        "Oded chose an open game on paper."
        :after #("discuss-game") :group "game-choice"
        :pattern "choose the paper game with ?thing")

      (Beat "open-paper" "open-paper" oded.id
        "Oded gives you the folded sheet and holds one corner while you open it. Together you lay it on the clear patch. A crease runs across the middle, and the corners curl a little in the air. ‘That's my road,’ Oded says. ‘A very short road.’ The red counter is still on the tray, waiting for a starting place."
        "You and Oded opened the paper on the pavement."
        :after #("choose-paper")
        :reveal #(#(paper road.id))
        :pattern "open the game paper with ?thing")

      (Beat "paper-move" "paper-move" counter
        "You set the red counter on the open paper, just where Oded points. It rocks once on the crease and settles. Oded bends close to see the gap between it and the edge. ‘I can push it from here,’ he says. He tries a small push with one finger, then stops it before it reaches the curled corner."
        "You moved the counter onto the paper."
        :after #("open-paper")
        :reveal #(#(counter paper))
        :pattern "place ?thing on the game paper")

      (Beat "paper-end" "paper-end" oded.id
        "Oded sits beside the paper and gives the counter another small push. ‘This road has a hill,’ he says as it climbs the crease. Deniz sits nearby, watching his hand rather than taking a turn. Femi smiles at the tiny journey and keeps hold of the scoop. The red counter remains on the paper, ready for Oded's next move."
        "Oded began his open paper game."
        :after #("paper-move")
        :pattern "start the paper game with ?thing")

      (Beat "choose-tin" "choose-tin" oded.id
        "‘The tin,’ Oded says. ‘I want to hear it before I look.’ He holds the small tin up beside his ear and gives it a shake. It makes no sound yet. The red counter remains on the tray; choosing the tin hasn't put it inside. Deniz asks him where the tin should stand, and he points beside the tray."
        "Oded chose a game with the counter in the tin."
        :after #("discuss-game") :group "game-choice"
        :pattern "choose the tin game with ?thing")

      (Beat "set-tin" "set-tin" oded.id
        "Oded passes you the small tin. You set it beside the tray and lift its lid. He peers into the empty space. ‘Now it needs a passenger,’ he says. Femi gives a quiet laugh at that. Deniz asks whether Oded wants to put the counter in himself or point out the place; he points into the middle of the tin."
        "You opened the tin beside the tray."
        :after #("choose-tin")
        :reveal #(#(tin road.id))
        :pattern "ready the little tin with ?thing")

      (Beat "tin-move" "tin-move" counter
        "You settle the red counter in the middle of the tin. It lands with a bright little tap. Oded closes his eyes and tilts his head. ‘Again?’ he asks. You tip the open tin just enough for the counter to slide against the side. He points toward the sound, opens his eyes and grins at finding it there."
        "You moved the counter into the tin."
        :after #("set-tin")
        :reveal #(#(counter tin))
        :pattern "settle ?thing in the little tin")

      (Beat "tin-end" "tin-end" oded.id
        "Oded takes a turn tilting the open tin, keeping it low beside him. The counter taps the side, and he closes his eyes to listen. ‘I knew that one,’ he says, opening them again. Deniz asks for a turn listening next. Femi holds the scoop while the red counter remains in the tin for the little sound game."
        "Oded began his tin sound game."
        :after #("tin-move")
        :pattern "start the tin game with ?thing")

      (Beat "scoop-story" "scoop-story" femi.id
        "Femi rubs a thumb along the scoop's firm grip. ‘It's Chickpea's,’ he says, then corrects himself with a quick smile. ‘Well, it's my scoop for Chickpea's feed. I brought it out when I came to see what all the tapping was.’ He wanted Oded to have a chance to try it, and he asked for it back after that try."
        "Femi explained why he brought and lent the scoop."
        :after #("lend-scoop")
        :pattern "ask ?thing about chickpeas scoop")

      (Beat "witness" "witness" deniz.id
        "‘I saw him get the scoop under the counter,’ Deniz says. ‘I nearly reached in when it began to tip, but he was already watching it.’ They make a little tipping motion with one hand. ‘He did lift it. The fall was part of that try too.’ Oded nods. ‘Next time I'll stop my hand sooner,’ he says."
        "Deniz described Oded's earlier attempt."
        :after #("try-scoop")
        :pattern "ask ?thing what they saw")

      (Beat "oded-wish" "oded-wish" oded.id
        "‘I like it when you wait for me to try,’ Oded says. ‘I don't mind help after that. I just want to find out what my hands can do first.’ He makes a careful lifting motion and then a much smaller tipping motion. ‘That was the hard part.’ Deniz watches his hands and leaves the next move to him."
        "Oded explained why trying for himself matters to him."
        :after #("try-scoop")
        :pattern "ask ?thing about trying alone")

      (Beat "move-marker" "move-marker" marker
        "The blue marker has rolled a short way from the tray. You bring it back and set it beside the narrow strip. Oded says it can stand for a person in either game. ‘A very small person,’ Femi says. ‘A person with no feet,’ Oded replies. Deniz puts a finger beside the marker to show how small it is."
        "You moved the blue marker onto the tray."
        :after #("recover-counter")
        :reveal #(#(marker tray))
        :pattern "return ?thing beside the strip")

      (Beat "paper-strip" "paper-strip" strip
        "You lay the narrow strip across one side of the paper. Oded presses its ends down and calls it a bridge. The counter has room to travel beside it as well as across it. ‘The bridge can be the hard way,’ he says. He tests the strip with a fingertip; it stays flat against the sheet."
        "You made a small bridge on the paper."
        :after #("paper-move")
        :reveal #(#(strip paper))
        :pattern "lay ?thing across the game paper")

      (Beat "tin-strip" "tin-strip" strip
        "You set the narrow strip inside the tin beside the counter. Oded tips the tin gently. The counter touches the strip with a softer sound than it made against the side. He listens again, with a smile at the difference. ‘That one sounds like a little foot,’ he says. Deniz closes their eyes and tries to tell which sound comes next."
        "You added the strip to the tin for a softer sound."
        :after #("tin-move")
        :reveal #(#(strip tin))
        :pattern "add ?thing to the little tin")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {femi.id road.id oded.id road.id deniz.id road.id}
    :props {scoop.id femi.id
            tray road.id ground road.id counter tray slip None
            paper oded.id tin oded.id strip tray marker ground}
    :local {
      tray (Entity "feature" "the game tray" #("tray")
             "A small tray with room for Oded's game things.")
      ground (Entity "feature" "the clear patch" #("patch")
             "A clear patch of pavement beside the tray.")
      counter (Entity "feature" "the red counter" #("counter")
                "A small red wooden counter, smooth at the edge.")
      slip (Entity "feature" "the little slip" #("slip")
             "A pale pencil dot and a small oval are joined by an arrow pointing from the dot to the oval.")
      paper (Entity "feature" "the game paper" #("paper" "sheet")
              "A sheet with a crease across its middle.")
      tin (Entity "feature" "the little tin" #("tin")
            "A small tin with a lid and a bright inside.")
      strip (Entity "feature" "the narrow strip" #("strip")
              "A narrow, flat strip for Oded's game.")
      marker (Entity "feature" "the blue marker" #("marker")
               "A little blue wooden marker.")
    }
    :fixtures [scoop.id tray ground counter slip paper tin strip marker]
    :open-holders {tray "on" ground "on" paper "on" tin "in"}
    :aliases {femi.id #("femi") oded.id #("oded") deniz.id #("deniz")
              scoop.id #("scoop")}
    :answers {
      "where is the scoop" scoop-place
      "where is the red counter" counter-place
      "where is the slip" slip-place
      "what did the slip show" slip-reading
      "what did oded try" oded-attempt
      "what game did oded choose" game-plan
    }
    :village v))

(setv common
  #("ask oded about the tray"
    "ask femi to lend the scoop"
    "invite oded to try the scoop"
    "ask oded to fold the slip"
    "guide counter back to the tray"
    "discuss the next game with deniz"))

(setv walkthroughs
  {"paper-end"
    (+ common #("choose the paper game with oded"
                "open the game paper with oded"
                "place counter on the game paper"
                "start the paper game with oded"))
   "tin-end"
    (+ common #("choose the tin game with oded"
                "ready the little tin with oded"
                "settle counter in the little tin"
                "start the tin game with oded"))})

(setv optional-common
  #("ask oded about the tray"
    "ask femi to lend the scoop"
    "ask femi about chickpeas scoop"
    "invite oded to try the scoop"
    "read the marks on slip"
    "ask deniz what they saw"
    "ask oded about trying alone"
    "ask oded to fold the slip"
    "guide counter back to the tray"
    "return marker beside the strip"
    "discuss the next game with deniz"))

(setv optional-walkthroughs
  {"paper-end"
    (+ optional-common #("choose the paper game with oded"
                         "open the game paper with oded"
                         "place counter on the game paper"
                         "lay strip across the game paper"
                         "start the paper game with oded"))
   "tin-end"
    (+ optional-common #("choose the tin game with oded"
                         "ready the little tin with oded"
                         "settle counter in the little tin"
                         "add strip to the little tin"
                         "start the tin game with oded"))})
