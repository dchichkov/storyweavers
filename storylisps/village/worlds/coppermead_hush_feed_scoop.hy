"A wet edge gives Ravi and Nila a different problem from the wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "coppermead-hush-feed-scoop")
      ravi (v.fact "ravi-kaur")
      nila (v.fact "nila-kaur")
      hush (v.fact "coppermead-hush")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way"))

(assert (= (scoop.one "owner") ravi.id))
(assert (and (= (scoop.one "used-with") hush.id)
             (scoop.allowed? "shift" ravi.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "size") "small")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get nila.fields "pronouns") "she")
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("coppermead-hush-feed-scoop" "ravi-kaur"
                     "nila-kaur" "coppermead-hush"
                     "coppermead-21-copper-way" "copper-way")
      cup "hush-edge-cup"
      rest "hush-edge-cup-rest"
      board "hush-edge-board"
      stand "hush-edge-stand"
      wet-dish "hush-edge-wet-dish"
      dry-dish "hush-edge-dry-dish"
      catch-dish "hush-edge-catch-dish"
      wet-grain "hush-edge-wet-grain"
      dry-grain "hush-edge-dry-grain"
      screen "hush-edge-screen"
      wedge "hush-edge-wedge"
      cloth "hush-edge-cloth"
      tab "hush-edge-tab")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn cup-place [w]
  (at-item w cup))

(defn screen-place [w]
  (if (in "screen-edge" w.story)
    "The card stands at the near side of the wet dish."
    "The card is on the cup rest; it isn't screening the dish."))

(defn grain-place [w]
  (cond
    (in "test-wet" w.story)
      "The wet sample is still on the wet dish. The dry sample is in the catch dish."
    (in "test-dry" w.story)
      "The dry sample is in the catch dish. The wet sample is on the wet dish."
    (in "spill-sample" w.story)
      "A little grain is on the wet dish. Nila still has the other sample."
    True
      "Nila has the samples; neither has been tipped onto a dish."))

(defn cause-state [w]
  (cond
    (in "test-wet" w.story)
      "With the card screening the wet dish, its grain stayed on the damp edge when the dish was tilted. The dry sample slid. That points to the wet edge, not just the wind."
    (in "test-dry" w.story)
      "The dry sample slid into the catch dish. The wet sample hasn't been tilted yet."
    (in "screen-edge" w.story)
      "The wet sample is sheltered from the breeze, but it hasn't been tilted yet."
    (in "spill-sample" w.story)
      "Nila thought the breeze moved the grain. The wet edge is another possible cause; neither has been tested yet."
    True
      "The cause hasn't been tested. Nila has noticed the breeze, and there is water at the edge of one dish."))

(defn plan-state [w]
  (cond
    (in "home-end" w.story)
      "Ravi has returned the scoop to its shelf at home."
    (in "stand-end" w.story)
      "The scoop is on the dry stand outside for a short while. Ravi plans to take it home afterward."
    (in "stand-move" w.story)
      "Ravi moved the scoop onto the dry stand. It isn't back on its shelf."
    (in "lift-scoop" w.story)
      "Ravi has lifted the scoop from the board; he hasn't returned it to the shelf yet."
    (in "choose-home" w.story)
      "Ravi chose to return the scoop home. It is still on the board."
    (in "choose-stand" w.story)
      "Ravi chose the stand for a short wait. The scoop is still on the board."
    (in "set-scoop" w.story)
      "The scoop is on the dry board; Ravi hasn't chosen where to put it next."
    True
      "Ravi hasn't chosen where to put the scoop next."))

(setv story-type
 (connected-story
  "Nila and the Wet Edge"
  road.id
  "A cup tips beside Nila on Copper Way. Water runs onto the edge of a shallow dish, and the cup rolls toward the curb. Nila reaches after it. Ravi, just outside 21 Copper Way, has a hand on the door. He had meant to fetch Hush's feed scoop, but the little spill has stopped him."
  "Catch the cup, test what holds the sample grain, and help Ravi decide where his scoop will wait."
  {"home-end" #("scoop-on-shelf" "The scoop is back on its shelf at 21 Copper Way.")
   "stand-end" #("scoop-on-stand" "The scoop waits on the dry stand outside with Ravi nearby.")}
  #(
    (Beat "catch-cup" "catch-cup" nila.id
     "You catch the rolling cup before it reaches the curb and set it on the little cup rest. A last drop runs down its side. Nila pulls her hand back and laughs once, rather loudly. ‘I was going to catch it,’ she says, then looks at the wet dish. ‘Well, I was going to try.’ Ravi shuts the door behind him and comes over."
     "The visitor caught the cup and set it on the rest."
     :reveal #(#(cup rest))
     :pattern "catch the cup with ?thing")

    (Beat "fetch-scoop" "fetch-scoop" ravi.id
     "Ravi looks from the water to the door. ‘Hush's scoop was dry on its shelf. I'll bring it out, but let's keep it away from that splash.’ He goes inside and returns with the small green scoop in his hand. Its round edge catches the soft light. Nila moves the wet dish aside, leaving a clear space on the board."
     "Ravi brought his scoop outside in his hand."
     :after #("catch-cup")
     :reveal #(#(scoop.id ravi.id))
     :pattern "ask ?thing to fetch the scoop")

    (Beat "set-scoop" "set-scoop" ravi.id
     "Ravi sets the scoop on the dry board, well away from the wet dish. The tin gives a small click against the wood. ‘I need it ready for Hush,’ he says. ‘I don't want a bit of water on the edge to go unnoticed.’ Nila points to the cup rest. ‘That drop wasn't anywhere near the scoop,’ she says."
     "Ravi placed the dry scoop on the board."
     :after #("fetch-scoop")
     :reveal #(#(scoop.id board))
     :pattern "ask ?thing to set the scoop safely")

    (Beat "spill-sample" "spill-sample" nila.id
     "Nila tips a few grains from her little packet toward the wet dish. A breeze lifts the edge of the packet, and more grain falls than she meant to pour. Some lands on the damp rim and stays there. ‘See? The wind did that,’ she says. Ravi points to the water. ‘It may have helped the grain fall. Did it make the grain stick?’"
     "Nila spilled a sample onto the wet edge and said the wind was to blame."
     :after #("set-scoop")
     :reveal #(#(wet-grain wet-dish))
     :pattern "try the sample with ?thing")

    (Beat "screen-edge" "screen-edge" wet-dish
     "You take the card from the cup rest and wedge it upright at the near side of the wet dish. It makes a small screen between the dish and the breeze. The grain is still on the damp rim; the card has not touched it. Nila bends for a closer view. ‘Now the wind can't reach that side so easily,’ she says."
     "The visitor sheltered the wet dish with the card."
     :after #("spill-sample")
     :reveal #(#(screen wet-dish))
     :pattern "screen the edge of ?thing")

    (Beat "test-dry" "test-dry" nila.id
     "Nila puts a second pinch on the dry dish. You tilt that dish over the catch dish, and the grain slides down with a faint patter. None stays at the edge. Nila sets the dry dish level again. ‘Same sort of grain,’ she says. Ravi nods toward the sheltered dish. ‘Now we can see what the wet one does when it tilts.’"
     "The dry sample slid into the catch dish."
     :after #("screen-edge")
     :reveal #(#(dry-grain catch-dish))
     :pattern "tilt the dry dish with ?thing")

    (Beat "test-wet" "test-wet" wet-dish
     "You tilt the wet dish to much the same angle and leave the little wedge under it. The sheltered grain stays on the damp rim. Nila waits, then taps the card, not the dish. Nothing falls. ‘Oh,’ she says. ‘I saw the packet move and thought the wind did all of it.’ Ravi smiles. ‘The water has a part in this one.’"
     "The sheltered wet grain stayed on the tilted rim."
     :after #("test-dry")
     :reveal #(#(wedge wet-dish))
     :pattern "tilt the wet edge of ?thing")

    (Beat "consider" "consider" ravi.id
     "Ravi looks at his scoop on the dry board. ‘It hasn't been in the water. I can wipe it and put it back on its shelf now, or leave it on the dry stand while I clear each dish away.’ Nila likes the stand: she wants to see that it really stays dry. Ravi likes the shelf. He asks you which plan to try."
     "Ravi offered the shelf or a short wait on the stand."
     :after #("test-wet")
     :pattern "weigh the scoop plans with ?thing")

    (Beat "choose-home" "choose-home" ravi.id
     "You suggest the shelf. Ravi gives a quick nod. ‘I'd rather know where it is before I clear up.’ Nila looks at the stand, then at the scoop. ‘We can test the stand another day,’ she says. Ravi agrees to lift and wipe his scoop before taking it in. For the moment it remains exactly where he set it, on the board."
     "Ravi chose the shelf; the scoop remains on the board."
     :after #("consider")
     :group "scoop-plan"
     :pattern "choose the shelf with ?thing")

    (Beat "lift-scoop" "lift-scoop" ravi.id
     "Ravi lifts the scoop from the board by its firm grip. He turns the round edge toward the light, keeping it clear of each dish. ‘No splash that I can see,’ he says. Nila offers to move the cup farther away, but he has room to stand without reaching over it. The board is clear where the scoop lay."
     "Ravi lifted his scoop and holds it."
     :after #("choose-home")
     :reveal #(#(scoop.id ravi.id))
     :pattern "ask ?thing to lift the scoop")

    (Beat "wipe-scoop" "wipe-scoop" ravi.id
     "Ravi takes a clean cloth from his pocket and wipes the scoop's edge and grip. He keeps the scoop in his hand and sets the cloth on the board. Nila watches the cloth rather than trying to touch the tin. ‘A little water can be hard to see,’ she says. ‘Yes,’ Ravi answers, ‘so I like a clean, dry edge.’"
     "Ravi wiped the scoop and set the cloth on the board."
     :after #("lift-scoop")
     :reveal #(#(cloth board))
     :pattern "ask ?thing to wipe the scoop")

    (Beat "home-end" "home-end" ravi.id
     "Ravi picks up the cloth, carries the scoop inside and returns it to its shelf. He comes back out with the cloth in his hand. Nila is still in a crouch by the sheltered dish, watching the grains that won't move. ‘They didn't know the test was over,’ she says. Ravi laughs and holds the catch dish ready for her while you lift the card away."
     "Ravi returned the scoop to its shelf."
     :after #("wipe-scoop")
     :reveal #(#(scoop.id home.id) #(cloth ravi.id) #(screen rest))
     :pattern "return the scoop home with ?thing")

    (Beat "choose-stand" "choose-stand" ravi.id
     "You suggest the stand for a short wait. Nila looks pleased. ‘Then we can check the place, not just guess from here.’ Ravi studies the stand before agreeing. He will move his own scoop if the top is dry and clear. The choice has not moved it: the scoop is still on the board, and the stand is a step away."
     "Ravi chose the stand; the scoop remains on the board."
     :after #("consider")
     :group "scoop-plan"
     :pattern "choose the stand with ?thing")

    (Beat "stand-move" "stand-move" ravi.id
     "Ravi runs a finger over the top of the stand, then lifts his scoop from the board and sets it there. The stand is beyond the cup rest and the wet dish. Nila puts her hands behind her back and looks at the space between them. ‘That's farther than I thought,’ she says. Ravi keeps the scoop clear of the edge."
     "Ravi moved his scoop from the board to the dry stand."
     :after #("choose-stand")
     :reveal #(#(scoop.id stand))
     :pattern "ask ?thing to move the scoop to the stand")

    (Beat "stand-test" "stand-test" nila.id
     "Nila gives you a clean paper tab. You press it onto an empty part of the stand, away from the scoop, then lift one corner. The paper comes up dry. You leave it on the stand where Ravi can see it. ‘That tells us about this spot now,’ Nila says. ‘It doesn't tell us what the splash did over there.’"
     "The visitor tested the stand with a paper tab."
     :after #("stand-move")
     :reveal #(#(tab stand))
     :pattern "test the stand with ?thing")

    (Beat "stand-end" "stand-end" ravi.id
     "Ravi leaves the scoop on the stand for the short time it will take to clear each dish away. The paper tab lies beside it, with a little space between them. ‘I'll take the scoop back to its shelf afterward,’ he says. Nila holds the catch dish while you lift the card from the wet one. The scoop remains visible on the stand."
     "The scoop waits on the stand while Ravi clears each dish away."
     :after #("stand-test")
     :reveal #(#(screen rest))
     :pattern "leave the scoop waiting with ?thing")

    (Beat "hush-talk" "hush-talk" ravi.id
     "‘Hush is a hen,’ Ravi says. ‘It can be shy, so I don't want a great clatter when I bring its feed.’ He makes a small rattling sound with his fingers, then stops and smiles. ‘The scoop is mine, and I use it for Hush's feed. I'll handle it myself today.’ Nila says the little sound is much more pleasant than a dropped cup."
     "Ravi described Hush and his use of the scoop."
     :pattern "ask ?thing about hush")

    (Beat "splash-talk" "splash-talk" wet-dish
     "You trace the line of the splash with a finger beside the dish, without touching the sample. It came from the cup, across one side of the dish, and stopped short of the dry board. Nila follows the line with her eyes. ‘I saw the cup go,’ she says, ‘but I didn't see each drop land.’ Ravi says the line is still useful."
     "The visitor followed the outline of the splash beside the wet dish."
     :after #("spill-sample")
     :pattern "trace the splash beside ?thing")

    (Beat "guess-talk" "guess-talk" nila.id
     "‘When the packet lifted, I thought the wind had done the whole thing,’ Nila says. ‘I saw it move before the grain fell. I didn't stop to look at the wet edge first.’ She presses her lips together, then grins. ‘The packet did move. I was wrong to make that the answer to every part of what happened.’"
     "Nila described her first guess about the wind."
     :after #("spill-sample")
     :pattern "ask ?thing about her first guess")

    (Beat "tin-talk" "tin-talk" ravi.id
     "Ravi draws an oval in the air with one finger. ‘The scoop is small, with a round edge and a firm grip. It's tin, and the green is quite plain.’ Nila says she likes the little sound it makes on wood. ‘So do I,’ Ravi says, ‘as long as I mean to set it down and haven't dropped it.’"
     "Ravi described the scoop's shape and material."
     :pattern "ask ?thing about the tin")

    (Beat "compare-talk" "compare-talk" nila.id
     "Nila holds her hands at the angles you used for the dry dish and the wet dish. ‘The dry grain slid, and the wet grain stayed,’ she says. ‘We sheltered the wet one before we tilted it, so the breeze wasn't the whole answer.’ Ravi points out that the test used only a little grain. Nila nods. ‘It's enough to make me look for water next time.’"
     "Nila compared the two samples and the screen."
     :after #("test-wet")
     :pattern "compare the samples with ?thing")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {ravi.id road.id nila.id road.id}
  :props {scoop.id home.id
          cup wet-dish
          rest road.id
          board road.id
          stand road.id
          wet-dish road.id
          dry-dish road.id
          catch-dish road.id
          wet-grain None
          dry-grain None
          screen rest
          wedge None
          cloth ravi.id
          tab None}
  :local
  {cup (Entity "feature" "the water cup" #("cup")
         "A small cup with a little water left inside.")
   rest (Entity "feature" "the cup rest" #("cup rest")
          "A flat rest set beside the dishes.")
   board (Entity "feature" "the dry board" #("board")
           "A clean board set apart from the wet dish.")
   stand (Entity "feature" "the dry stand" #("stand")
           "A small stand a step from the board.")
   wet-dish (Entity "feature" "the wet dish" #("wet dish")
              "A shallow dish with a damp edge.")
   dry-dish (Entity "feature" "the dry dish" #("dry dish")
              "A shallow dry dish for a separate sample.")
   catch-dish (Entity "feature" "the catch dish" #("catch dish")
                "A dish for catching the test grain.")
   wet-grain (Entity "feature" "the wet sample" #("wet sample")
               "A few grains used to test the damp edge.")
   dry-grain (Entity "feature" "the dry sample" #("dry sample")
               "A few grains used for the dry comparison.")
   screen (Entity "feature" "the card screen" #("card" "screen")
            "A small stiff card.")
   wedge (Entity "feature" "the little wedge" #("wedge")
           "A small wedge that can support a dish at an angle.")
   cloth (Entity "feature" "the clean cloth" #("cloth")
           "Ravi's cloth for wiping the scoop.")
   tab (Entity "feature" "the paper tab" #("tab")
         "A small piece of clean paper for testing a surface.")}
  :fixtures [scoop.id cup rest board stand wet-dish dry-dish catch-dish
             wet-grain dry-grain screen wedge cloth tab]
  :open-holders {rest "on" board "on" stand "on"
                 wet-dish "on" dry-dish "on" catch-dish "in"}
  :aliases {ravi.id #("ravi") nila.id #("nila") scoop.id #("scoop")}
  :answers {"where is the scoop" scoop-place
            "where is the cup" cup-place
            "where is the screen" screen-place
            "where are the samples" grain-place
            "what made the grain stick" cause-state
            "what is the scoop plan" plan-state}
  :village v))

(setv common
 #("ask ravi about hush"
   "where is the scoop"
   "catch the cup with nila"
   "where is the scoop"
   "ask ravi to fetch the scoop"
   "where is the scoop"
   "ask ravi to set the scoop safely"
   "where is the scoop"
   "try the sample with nila"
   "where is the scoop"
   "screen the edge of wet dish"
   "where is the scoop"
   "tilt the dry dish with nila"
   "where is the scoop"
   "tilt the wet edge of wet dish"
   "where is the scoop"
   "weigh the scoop plans with ravi"
   "where is the scoop"))

(setv walkthroughs
 {"home-end"
   (+ common
      #("choose the shelf with ravi"
        "where is the scoop"
        "ask ravi to lift the scoop"
        "where is the scoop"
        "ask ravi to wipe the scoop"
        "where is the scoop"
        "return the scoop home with ravi"
        "where is the scoop"))
  "stand-end"
   (+ common
      #("choose the stand with ravi"
        "where is the scoop"
        "ask ravi to move the scoop to the stand"
        "where is the scoop"
        "test the stand with nila"
        "where is the scoop"
        "leave the scoop waiting with ravi"
        "where is the scoop"))})

(setv optional-walkthroughs
 {"home-end"
   (+ common
      #("trace the splash beside wet dish"
        "ask nila about her first guess"
        "ask ravi about the tin"
        "compare the samples with nila"
        "what made the grain stick"
        "choose the shelf with ravi"
        "where is the scoop"
        "ask ravi to lift the scoop"
        "where is the scoop"
        "ask ravi to wipe the scoop"
        "where is the scoop"
        "return the scoop home with ravi"))
  "stand-end"
   (+ common
      #("choose the stand with ravi"
        "what is the scoop plan"
        "ask ravi to move the scoop to the stand"
        "where is the scoop"
        "trace the splash beside wet dish"
        "ask nila about her first guess"
        "ask ravi about the tin"
        "compare the samples with nila"
        "test the stand with nila"
        "where is the scoop"
        "leave the scoop waiting with ravi"))})
