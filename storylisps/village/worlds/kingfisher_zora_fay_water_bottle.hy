"A small game begins with a paper slip on Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "zora-fay-water-bottle")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      vik (v.fact "vik-crow")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      box "fay-game-box"
      tray "fay-game-tray"
      ground "fay-game-patch"
      paper "fay-game-paper"
      ball "fay-game-ball"
      stand "fay-game-stand"
      basin "fay-game-basin"
      pebble "fay-game-pebble")

(assert (and (= (bottle.one "owner") zora.id)
             (bottle.allowed? "shift" zora.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "water") "none")))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (= (get vik.fields "pronouns") "he")))
(assert (and (in eli.id (zora.targets "child"))
             (in zora.id (vik.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("zora-fay-water-bottle" "zora-fay" "eli-fay"
                     "vik-crow" "kingfisher-27-dock-end" "dock-end"))

(defn paper-place [w]
  (at-item w paper))

(defn ball-place [w]
  (at-item w ball))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn paper-history [w]
  (cond
    (in "float-paper" w.story)
      "Eli folded the paper and set it in the basin. It floated when he let go."
    (in "fold-paper" w.story)
      "Eli folded the paper into a boat. He hasn't set it in the basin yet."
    (in "stand-paper" w.story)
      "The paper is standing in the slot as a target."
    (in "place-paper" w.story)
      "The paper is on the tray, ready for Eli to fold."
    (in "try-balance" w.story)
      "Eli tried to balance the paper on the bottle. It slipped onto the patch."
    True
      "Eli has balanced the paper on the bottle and is still holding it."))

(defn game-choice [w]
  (cond
    (in "choose-fold" w.story)
      "Eli chose to fold the paper into a boat."
    (in "choose-aim" w.story)
      "Eli chose to aim the ball at the paper."
    (in "offer-game" w.story)
      "Eli has two ideas: fold a boat or aim a ball."
    True
      "Eli hasn't settled on a new game yet."))

(defn eli-play [w]
  (cond
    (in "aim-end" w.story)
      "Eli's ball reached the stand. The paper is still in its slot."
    (in "roll-again" w.story)
      "Eli adjusted his aim and rolled the ball to the stand."
    (in "roll-wide" w.story)
      "Eli's first roll went wide. The ball stopped on the patch."
    (in "boat-end" w.story)
      "Eli's paper boat is in the basin."
    (in "float-paper" w.story)
      "Eli set his boat in the basin and watched it float."
    (in "try-balance" w.story)
      "Eli's first try at balancing the paper didn't work."
    True
      "Eli is trying to balance the paper by himself."))

(setv story-type
  (connected-story
    "Eli and the Slipping Paper"
    road.id
    "A blue edge shakes on top of Zora's red bottle. Eli has one finger against a piece of paper and is trying to take it away without letting the paper fall. ‘No hands but mine,’ he says. Zora stands beside a low box with an empty tray; Vik has brought a basin of water and hopes the path will stay clear. A small ball waits on the box."
    "Help Eli try his own game and make room for the one he chooses."
    {"boat-end" #("paper-boat" "Eli's boat floats in Vik's basin.")
     "aim-end" #("ball-at-stand" "Eli's ball rests at the paper target.")}
    #(
      (Beat "path-voice" "hear-path" vik.id
        "Vik taps the edge of the paving with his boot. ‘I'd like a clear way past,’ he says, ‘but I'm not asking you to stop playing.’ He points to a patch beside the path, where the basin and the low stand have room. Eli nods without looking away from his paper. Vik waits for him to finish trying."
        "Vik wants a clear way past."
        :pattern "ask ?thing about the path")

      (Beat "try-balance" "try-balance" eli.id
        "Eli takes his finger away. For a moment the paper stays on the round top; then it slips and lands blue edge down on the patch. ‘Oh,’ he says. He had thought it would stay if he let go slowly. Zora starts to reach for it, but he lifts his hand. ‘Please let me think first.’"
        "Eli tried to balance the paper; it fell onto the patch."
        :reveal #(#(paper ground))
        :pattern "try balancing with ?thing")

      (Beat "bottle-talk" "hear-bottle" zora.id
        "Zora draws back her hand. ‘All right. The bottle is mine, and I brought it out empty. I want it ready for a drink later.’ Its red side catches the soft light. She offers to move it herself if Eli needs the box clear; she hasn't moved it yet. Eli studies the paper rather than asking her to pick it up."
        "Zora offered to move her bottle herself."
        :after #("try-balance")
        :pattern "ask ?thing about moving the bottle")

      (Beat "move-bottle" "shift-bottle" zora.id
        "At your suggestion, Zora lifts her bottle from the box and sets it upright on the tray. The steel base makes a small sound against the wood. ‘There. I can find it when I want it,’ she says. The ball is still on the box. Eli looks at the space beside it and then at the paper on the patch."
        "Zora moved her bottle from the box to the tray."
        :after #("bottle-talk")
        :reveal #(#(bottle.id tray))
        :pattern "ask ?thing to shift the bottle")

      (Beat "offer-game" "offer-game" eli.id
        "You ask Eli what he would like to do with the paper now. He points first to Vik's basin, then to the little ball. ‘I could fold a boat. Or I could stand the paper up and roll the ball at it.’ Zora smiles. ‘You decide. Tell us what help you want, and what you want to do alone.’"
        "Eli named two different games."
        :after #("move-bottle")
        :pattern "invite ?thing to choose a game")

      (Beat "choose-fold" "choose-fold" eli.id
        "‘The boat,’ Eli says. He opens and closes his left hand as if making a fold in the air. He asks you to bring the paper to the tray, but he wants to do the folding himself. The paper stays where it fell for now. Vik holds the basin steady with one hand and watches Eli rather than reaching for it."
        "Eli chose folding and asked for the paper on the tray."
        :after #("offer-game")
        :group "game-choice"
        :pattern "choose folding with ?thing")

      (Beat "place-paper" "place-paper" eli.id
        "You pick up the paper and lay it on the tray beside Zora's bottle. Eli turns it so the blue edge faces him. ‘That's the side I want outside,’ he says. Zora gives him room at the tray. The paper is still flat; Eli has not made the first fold, and nobody puts a hand over his."
        "You moved the paper from the patch to the tray."
        :after #("choose-fold")
        :reveal #(#(paper tray))
        :pattern "set the paper on the tray for ?thing")

      (Beat "fold-paper" "fold-paper" eli.id
        "Eli folds one edge to the other, presses the crease with his thumb, and turns the paper. The second fold comes out crooked. He opens it and tries again, taking his time while Vik watches the water. This time the little boat stands. ‘It doesn't have to be yours,’ Eli tells Zora. ‘I made it.’"
        "Eli folded the paper into a boat."
        :after #("place-paper")
        :pattern "watch ?thing fold the boat")

      (Beat "float-paper" "float-paper" eli.id
        "Eli lifts his boat from the tray and lowers it into the basin. One side dips; he lets go anyway. The boat rocks once and floats with its blue edge above the water. Vik lets out a low laugh. ‘I thought that side would go under.’ Eli bends close to watch the little waves move away."
        "Eli moved his folded paper from the tray into the basin."
        :after #("fold-paper")
        :reveal #(#(paper basin))
        :pattern "invite ?thing to float the boat")

      (Beat "boat-end" "finish-boat" eli.id
        "Eli blows gently across the basin. The boat turns, touches the side, and stays afloat. He grins at Zora. ‘I fixed the fold myself.’ She looks at the uneven blue edge and grins back. Vik keeps the basin beside the path, where there is room to watch without standing in anyone's way."
        "Eli played with his floating boat."
        :after #("float-paper")
        :pattern "finish the boat game with ?thing")

      (Beat "choose-aim" "choose-aim" eli.id
        "‘The ball,’ Eli says. He points to the slot in the low stand. ‘Please put the paper there. I'll do the rolling.’ He wants to see whether he can make the ball reach the paper without someone guiding his arm. The paper remains on the patch while you find the slot. Zora keeps her hands at her sides."
        "Eli chose to aim and asked for the paper in the stand."
        :after #("offer-game")
        :group "game-choice"
        :pattern "choose aiming with ?thing")

      (Beat "stand-paper" "stand-paper" eli.id
        "You lift the paper from the patch and slide its lower edge into the slot in the stand. It stays upright, blue edge at the top. Eli crouches to look along the paving toward it. ‘I can see it from here,’ he says. The ball is still on the box; he hasn't rolled it yet."
        "You moved the paper from the patch into the stand."
        :after #("choose-aim")
        :reveal #(#(paper stand))
        :pattern "set the paper in the stand for ?thing")

      (Beat "roll-wide" "roll-wide" eli.id
        "Eli takes the ball from the box and rolls it with his left hand. It passes the stand and stops on the patch. ‘I aimed at the blue bit,’ he says, looking surprised. Vik crouches beside him. ‘The ball went to the side I could see from here.’ Eli looks from his hand to the stand and thinks."
        "Eli rolled the ball wide; it stopped on the patch."
        :after #("stand-paper")
        :reveal #(#(ball ground))
        :pattern "watch ?thing roll wide")

      (Beat "roll-again" "roll-again" eli.id
        "Eli retrieves the ball, shifts a little, and rolls again. This time it reaches the stand and rests against its foot. The paper gives a quick shake but stays in the slot. ‘I moved my hand, not the target,’ he says. Vik looks along the new line and nods. Zora claps once, softly."
        "Eli adjusted his aim and rolled the ball to the stand."
        :after #("roll-wide")
        :reveal #(#(ball stand))
        :pattern "invite ?thing to roll again")

      (Beat "aim-end" "finish-aim" eli.id
        "Eli looks at the ball against the stand and holds his hand out flat. ‘I want another turn in a minute,’ he says. Zora doesn't fetch the ball for him. Vik moves his own feet to one side so Eli can see the line again. The paper's blue edge is still upright in the slot."
        "Eli left the ball at the target between turns."
        :after #("roll-again")
        :pattern "finish the aiming game with ?thing")

      (Beat "bottle-detail" "hear-owner" zora.id
        "‘I keep that bottle at home on a shelf,’ Zora says. ‘Today I brought it out with us. If I need to move it again, I'll do that myself.’ She rubs a thumb over the gray trim and smiles at Eli. ‘You can tell me if it's in your way. You don't have to move it for me.’"
        "Zora explained where she keeps her bottle."
        :after #("try-balance")
        :pattern "ask ?thing where the bottle belongs")

      (Beat "fall-memory" "hear-fall" eli.id
        "Eli holds one finger in the air. ‘I went slowly,’ he says, ‘but the paper still slipped.’ He shows you how he took his finger away, then makes a little falling motion. ‘I thought slow would be enough.’ He sounds more interested than bothered now. Zora listens without reaching for his hands."
        "Eli described his earlier attempt."
        :after #("try-balance")
        :pattern "ask ?thing about the first try")

      (Beat "hands-detail" "hear-hands" zora.id
        "Zora watches Eli's left hand move as he talks. ‘He can ask for help,’ she says quietly, ‘and he can also ask me to wait. I nearly picked the paper up before I heard him.’ Eli gives her a quick look. ‘You stopped,’ he says. She nods, and lets him finish what he was saying."
        "Zora noticed that Eli wanted time to try."
        :after #("offer-game")
        :pattern "ask ?thing about waiting")

      (Beat "ideas-detail" "hear-ideas" eli.id
        "‘A boat needs folds,’ Eli says, making a crease in the air. ‘For the ball, I have to look where my hand sends it.’ He tries each motion once, one after the other. Vik copies the second one and nearly loses his balance. Eli laughs. ‘Not like that. You haven't even got the ball.’"
        "Eli described the different motions in his two ideas."
        :after #("offer-game")
        :pattern "ask ?thing about the two games")

      (Beat "clear-pebble" "shift-pebble" pebble
        "A small pebble sits near the edge of the patch. You move it onto the low box, where it makes a dry click. Vik notices and shifts his boot out of your way. ‘I'd have stepped right over that,’ he says. Eli points out another spot on the paving, then decides it's only a mark."
        "You moved the pebble from the patch onto the box."
        :after #("try-balance")
        :reveal #(#(pebble box))
        :pattern "move aside ?thing")

      (Beat "basin-detail" "hear-basin" vik.id
        "‘I brought the basin out with some water,’ Vik says. ‘I thought Eli might like to make a boat, but it was only an idea.’ He runs a finger around the rim, leaving a little line of water. ‘I like watching things float. I also like having enough room to walk past them.’"
        "Vik explained why he brought the basin."
        :after #("try-balance")
        :pattern "ask ?thing about the basin")

      (Beat "blue-detail" "hear-blue" eli.id
        "Eli points to the blue edge. ‘I like that bit best. It makes the paper easy to see.’ He tells you he picked it out before the game began. Zora says she had noticed the blue too, but not until he held it up. Eli smiles at her. ‘You were looking at the bottle.’"
        "Eli explained why he likes the blue edge."
        :after #("try-balance")
        :pattern "ask ?thing about the blue edge")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zora.id road.id eli.id road.id vik.id road.id}
    :props {bottle.id box
            box road.id
            tray road.id
            ground road.id
            paper bottle.id
            ball box
            stand road.id
            basin road.id
            pebble ground}
    :local {
      box (Entity "feature" "the low box" #("box")
            "A low wooden box beside the public path.")
      tray (Entity "feature" "the wooden tray" #("tray")
            "A wooden tray with a flat surface.")
      ground (Entity "feature" "the clear patch" #("patch")
              "A patch of paving beside the path.")
      paper (Entity "feature" "the blue edged paper" #("paper")
             "A piece of paper with a blue edge.")
      ball (Entity "feature" "the small ball" #("ball")
            "A small wooden ball.")
      stand (Entity "feature" "the low stand" #("stand")
             "A low stand with a slot for a piece of paper.")
      basin (Entity "feature" "the water basin" #("basin")
             "A basin of water beside the path.")
      pebble (Entity "feature" "the small pebble" #("pebble")
              "A small, pale pebble.")}
    :fixtures [bottle.id box tray ground paper ball stand basin pebble]
    :open-holders {box "on" tray "on" ground "on" bottle.id "on"
                   stand "on" basin "in"}
    :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik")
              bottle.id #("bottle" "water bottle")}
    :answers {"where is the paper" paper-place
              "where is the ball" ball-place
              "where is zoras bottle" bottle-place
              "what happened to the paper" paper-history
              "which game did eli choose" game-choice
              "what has eli done" eli-play}
    :village v))

(setv common
  #("ask vik about the path"
    "where is the paper"
    "try balancing with eli"
    "where is the paper"
    "ask zora about moving the bottle"
    "where is zoras bottle"
    "ask zora to shift the bottle"
    "where is zoras bottle"
    "invite eli to choose a game"))

(setv walkthroughs
  {"boat-end"
   (+ common
      #("choose folding with eli"
        "where is the paper"
        "set the paper on the tray for eli"
        "where is the paper"
        "watch eli fold the boat"
        "where is the paper"
        "invite eli to float the boat"
        "where is the paper"
        "finish the boat game with eli"))
   "aim-end"
   (+ common
      #("choose aiming with eli"
        "where is the paper"
        "set the paper in the stand for eli"
        "where is the paper"
        "where is the ball"
        "watch eli roll wide"
        "where is the ball"
        "invite eli to roll again"
        "where is the ball"
        "finish the aiming game with eli"))})

(setv optional-walkthroughs
  {"boat-end"
   (+ common
      #("ask zora where the bottle belongs"
        "ask eli about the first try"
        "ask zora about waiting"
        "ask eli about the two games"
        "move aside pebble"
        "ask vik about the basin"
        "ask eli about the blue edge"
        "choose folding with eli"
        "set the paper on the tray for eli"
        "watch eli fold the boat"
        "invite eli to float the boat"
        "finish the boat game with eli"))
   "aim-end"
   (+ common
      #("ask zora where the bottle belongs"
        "ask eli about the first try"
        "ask zora about waiting"
        "ask eli about the two games"
        "move aside pebble"
        "ask vik about the basin"
        "ask eli about the blue edge"
        "choose aiming with eli"
        "set the paper in the stand for eli"
        "watch eli roll wide"
        "invite eli to roll again"
        "finish the aiming game with eli"))})
