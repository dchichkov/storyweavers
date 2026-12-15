"Rafi's stubborn fan and Jules's small spanner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spanner (v.fact "jules-penn-pedal-spanner")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      home (v.fact "alderbank-23-brook-turn")
      shed (v.fact "brook-cycle-shed")
      road (v.fact "brook-turn"))

(assert (and (= (spanner.one "owner") jules.id)
             (spanner.allowed? "shift" jules.id)
             (= (spanner.attribute "base") "steel")))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (in jules.id (rafi.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (shed.one "street") road.id)
             (in jules.id (shed.targets "workers"))))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("jules-penn-pedal-spanner" "jules-penn" "rafi-penn"
                     "alderbank-23-brook-turn" "brook-cycle-shed" "brook-turn")
      cart "fan-play-cart"
      fan "fan-play-fan"
      ribbon "fan-play-ribbon"
      patch "fan-play-patch"
      ring "fan-play-ring"
      board "fan-play-board")

(defn spanner-place [w]
  (at-item w spanner.id))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn cart-place [w]
  (at-item w cart))

(defn rafi-attempt [w]
  (cond
    (in "press-again" w.story)
      "Rafi pressed the pedal again by himself, and the fan turned."
    (in "press-fan" w.story)
      "After Jules made the nut less tight, Rafi pressed the pedal by himself and the fan turned."
    (in "roll-cart" w.story)
      "Rafi pushed the cart into the chalk ring by himself. He has not turned the stiff pedal."
    (in "first-try" w.story)
      "Rafi pressed the pedal, but the fan did not turn. His ribbon slipped onto the paving."
    True
      "Rafi wants to play by himself. He has not tried the pedal today yet."))

(defn nut-state [w]
  (cond
    (in "ease-nut" w.story)
      "Jules made the nut less tight with his spanner and left the spanner on the cart."
    (in "find-rub" w.story)
      "Jules found that the nut was pressing against the fan. He has not made it less tight."
    True
      "Nobody has found what is holding the fan yet."))

(defn play-plan [w]
  (cond
    (in "choose-fan" w.story)
      "Rafi chose to have the fan freed before he plays with the pedal."
    (in "choose-roll" w.story)
      "Rafi chose to play by pushing the cart, without waiting for the fan."
    (in "make-plans" w.story)
      "Rafi has heard both ideas but has not chosen one."
    True
      "Rafi has not compared the two ways to play yet."))

(setv story-type
  (connected-story
    "Rafi and the Stubborn Fan"
    road.id
    "A paper fan on a little cart refuses to turn. Rafi puts his boot beside the pedal and looks up as Jules bends to help. ‘Wait. I want to do it myself.’ A blue ribbon flaps from the handle of the cart. They are on the paving outside their home, with a low board nearby."
    "Help Rafi find a way to play independently, with or without the fan."
    {"roll-end" #("cart-play" "Rafi has room to push his cart in the chalk ring.")
     "fan-end" #("fan-play" "Rafi can press the freed pedal and turn the fan himself.")}
    #(
      (Beat "first-try" "try-pedal" rafi.id
        "‘Watch my foot, not your hands,’ Rafi says. He presses the pedal with his boot. It hardly moves, and the fan stays still. He pushes harder; the cart rocks and the loose ribbon slides right off onto the paving. ‘That was the wrong way,’ he says, looking down. Jules holds back the hand he had started to offer."
        "Rafi's pedal attempt failed and the ribbon fell."
        :reveal #(#(ribbon patch))
        :pattern "ask ?thing to try the pedal")

      (Beat "save-ribbon" "save-ribbon" ribbon
        "You pick up the blue ribbon before a breeze can carry it farther. Rafi points to the low board beside the path. You lay the ribbon there, with its loop clear of the edge. ‘I can see it,’ he says. Jules watches the cart instead; its paper fan has not moved, and the pedal is still where Rafi left it."
        "The visitor moved the ribbon onto the board."
        :after #("first-try")
        :reveal #(#(ribbon board))
        :pattern "rescue ?thing from the paving")

      (Beat "test-wheel" "test-wheel" cart
        "You turn one wheel with a finger. It rolls freely, with a faint dry sound, although the little pedal and fan do not follow it. Rafi crouches beside you and turns the wheel back. ‘So it can still go!’ he says. Jules nods. The fan has its own axle; the cart need not wait for that axle to turn."
        "The wheel can roll independently of the fan."
        :after #("save-ribbon")
        :pattern "spin the wheel of ?thing")

      (Beat "bring-spanner" "bring-spanner" jules.id
        "Jules looks toward the house. ‘I have a small spanner on my hook. Let me fetch it.’ He goes in and comes back with the gray steel tool, then lays it on the low board beside the ribbon. He speaks softly to Rafi: ‘It is mine, and I will use it if we need it. First let's see what is catching.’"
        "Jules brought his spanner out and placed it on the board."
        :after #("test-wheel")
        :reveal #(#(spanner.id board))
        :pattern "ask ?thing to fetch his spanner")

      (Beat "find-rub" "find-rub" jules.id
        "Jules bends close to the paper fan, without turning the nut. ‘Oh. I made that too tight when I put it on,’ he says. The nut presses the fan against its support, so the pedal cannot turn it. Rafi peers over his shoulder. ‘Your turn was too big?’ Jules gives a quick smile. ‘It looks that way.’"
        "Jules found the nut pressing against the fan."
        :after #("bring-spanner")
        :pattern "ask ?thing to find the catch")

      (Beat "make-plans" "make-plans" rafi.id
        "Rafi looks from the free wheel to the stiff fan. ‘I could push the cart and make a road for it,’ he says. Jules points out another possibility: he could ease the nut with his spanner, and Rafi could try the pedal again. Rafi wants to choose. Neither the ribbon nor the cart moves while the two ideas are on offer."
        "Rafi considered pushing the cart or freeing the fan."
        :after #("find-rub")
        :pattern "weigh the play ideas with ?thing")

      (Beat "choose-roll" "choose-roll" rafi.id
        "‘The road first,’ Rafi says. ‘I don't want to wait for the fan.’ Jules puts his hands in his pockets and lets him point out the place he has in mind: a chalk ring on the paving. Rafi would like the blue ribbon back on the cart before he starts. For now it is still on the board."
        "Rafi chose to push the cart; nothing moved yet."
        :after #("make-plans")
        :group "play-choice"
        :pattern "choose the cart road with ?thing")

      (Beat "return-ribbon" "return-ribbon" ribbon
        "Rafi holds the cart steady while you slip the loop of the ribbon over the little handle of the cart. The blue strip hangs down the side, clear of the wheel. He lets go and gives the handle a careful tap; the ribbon stays in place. ‘A flag for my road,’ he says. Jules watches without reaching for the spanner."
        "The visitor placed the ribbon on the cart."
        :after #("choose-roll")
        :reveal #(#(ribbon cart))
        :pattern "hang ?thing on the cart")

      (Beat "roll-cart" "roll-cart" rafi.id
        "You step back from the handle. Rafi puts both hands on it and pushes. The wheels make a soft sound on the paving as the cart rolls from the patch into the chalk ring. The ribbon travels with it. He stops inside the ring without a hand from either adult, then looks back with a wide smile."
        "Rafi pushed the cart into the chalk ring."
        :after #("return-ribbon")
        :reveal #(#(cart ring))
        :pattern "invite ?thing to roll the cart")

      (Beat "road-play" "road-play" rafi.id
        "Rafi turns the cart within the ring and rolls it a short way back, then forward again. He keeps both wheels inside his chalk road. ‘There is a bend here,’ he says, making a low sound for the cart as it goes. Jules stays beside you. The pedal is still stiff, but the free wheels are enough for this game."
        "Rafi played in the ring without help."
        :after #("roll-cart")
        :pattern "watch ?thing play on his road")

      (Beat "roll-end" "finish-road" rafi.id
        "Rafi puts the cart inside the chalk ring, its blue ribbon hanging from the handle. He is already planning another bend. Jules glances at the small spanner still on the board and then at the road. ‘I think,’ he says quietly, ‘that cart has more places to be than I do.’ Rafi makes the cart sound once more."
        "The cart with the ribbon remains in the chalk ring."
        :after #("road-play")
        :pattern "finish the road game with ?thing")

      (Beat "choose-fan" "choose-fan" rafi.id
        "Rafi touches the edge of the paper fan. ‘I want to make this go round. Can you fix it, Dad? Then I want to press it myself.’ Jules agrees to ease the nut with his own spanner. He has not picked the tool up yet, and the ribbon is still on the board where you placed it."
        "Rafi chose to have Jules free the fan; nothing moved yet."
        :after #("make-plans")
        :group "play-choice"
        :pattern "choose the fan game with ?thing")

      (Beat "ease-nut" "ease-nut" jules.id
        "Jules takes his spanner from the board and fits it to the nut. He turns it a little, then stops and checks the fan with one finger. The paper moves without scraping its support. He lays the spanner across the cart, away from the wheel. ‘I went too far before,’ he says. ‘This time I stopped to look.’"
        "Jules made the nut less tight and placed his spanner on the cart."
        :after #("choose-fan")
        :reveal #(#(spanner.id cart))
        :pattern "ask ?thing to ease the nut")

      (Beat "press-fan" "press-fan" rafi.id
        "Rafi puts his boot on the pedal again. This time it goes down, and the paper fan turns above it with a light rustle. He lifts his foot, presses once more and laughs. Neither adult touches the pedal. Jules watches the fan rather than reaching for it. ‘I did that bit,’ Rafi says, keeping his boot ready."
        "Rafi pressed the pedal himself and turned the fan."
        :after #("ease-nut")
        :pattern "invite ?thing to press the pedal")

      (Beat "press-again" "press-again" rafi.id
        "You point to one blue edge of the fan. ‘Can you make that come back?’ Rafi watches closely and presses the pedal in short pushes. The blue edge comes round, disappears, then returns. ‘There!’ he says. Jules smiles but does not touch the cart. The ribbon stays on the board; it is not needed for this game."
        "Rafi turned the fan again while following its blue edge."
        :after #("press-fan")
        :pattern "follow the blue edge with ?thing")

      (Beat "fan-end" "finish-fan" rafi.id
        "Rafi gives the pedal another small push. The fan turns and settles, ready for the next one. The cart is still on the patch, with Jules's spanner resting across it; the ribbon remains on the board. Jules watches the paper edge go by and says softly, ‘That fan is getting more turns than I am.’"
        "The freed fan and spanner remain on the cart."
        :after #("press-again")
        :pattern "finish the fan game with ?thing")

      (Beat "wish" "hear-wish" rafi.id
        "Rafi holds his hands out, palms up. ‘I like it when someone watches,’ he says, ‘but I don't want someone else to do all of it.’ He makes the sound of a cart rolling, very quietly, and grins at you. Jules says he can watch and wait. Rafi seems pleased to have an audience as well as a little space."
        "Rafi explained that he wants to do the playing himself."
        :after #("first-try")
        :pattern "ask ?thing what he wants")

      (Beat "fall-story" "hear-fall" rafi.id
        "‘I saw the ribbon go past my boot,’ Rafi says. He shows you the size of the movement with two fingers, then spreads his hands much wider. ‘It felt this big, though.’ Jules says the cart moved back and forth when Rafi pushed the stiff pedal. Rafi agrees, but says he noticed the blue ribbon before he noticed the cart."
        "Rafi described what he saw when the ribbon fell."
        :after #("first-try")
        :pattern "ask ?thing what fell")

      (Beat "tool-story" "hear-tool" jules.id
        "Jules describes his spanner: small, gray steel, with a firm grip. He keeps it on a hook at home and brought it out himself today. ‘I use it for turning,’ he says. ‘A small turn can make a difference.’ He rubs his thumb against a finger to show how little he means, and Rafi tries the same gesture."
        "Jules described his own spanner and a small turn."
        :after #("bring-spanner")
        :pattern "ask ?thing about his spanner")

      (Beat "work-story" "hear-work" jules.id
        "‘I work at Brook Cycle Shed,’ Jules says and nods toward the building along Brook Turn. ‘There are bigger wheels there than this one.’ Rafi stretches his arms wide to show how big he thinks a wheel could be. Jules raises one hand a little higher. ‘Some are nearly that big,’ he says, and Rafi looks very happy."
        "Jules and Rafi compared the cart wheel with bigger wheels."
        :after #("test-wheel")
        :pattern "ask ?thing about bigger wheels")

      (Beat "fan-story" "hear-fan" rafi.id
        "Rafi points to the blue edge of the paper fan. ‘I like that bit best. When it goes round, I try to see it come back.’ He shuts one eye, then opens it again. ‘Two eyes are better,’ he decides. Jules keeps a straight face for a moment before his quick smile gives him away."
        "Rafi explained his game of watching the blue edge."
        :after #("first-try")
        :pattern "ask ?thing about the blue edge")
    )
    :rooms [road.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {jules.id road.id rafi.id road.id}
    :props {spanner.id None
            cart patch
            fan cart
            ribbon cart
            patch road.id
            ring road.id
            board road.id}
    :local {
      cart (Entity "feature" "the little cart" #("cart")
        "A small cart with free wheels and a pedal on its side.")
      fan (Entity "feature" "the paper fan" #("fan")
        "A paper fan on the pedal axle has one blue edge.")
      ribbon (Entity "feature" "the blue ribbon" #("ribbon")
        "A blue ribbon has a loop at one end.")
      patch (Entity "feature" "the paving patch" #("patch")
        "A clear patch of paving beside the path.")
      ring (Entity "feature" "the chalk ring" #("ring")
        "A broad chalk ring on the paving makes a little road.")
      board (Entity "feature" "the low board" #("board")
        "A low board beside the path has room for small things.")}
    :details {road.id "Brook Turn bends past the Penn home and the cycle shed. The paving is dry."
              spanner.id "Jules's small gray steel spanner has a firm grip."}
    :aliases {jules.id #("jules") rafi.id #("rafi") spanner.id #("spanner")}
    :fixtures [spanner.id cart fan ribbon patch ring board]
    :open-holders {patch "on" ring "on" board "on" cart "on"}
    :answers {"where is the spanner" spanner-place
              "where is the ribbon" ribbon-place
              "where is the cart" cart-place
              "what can rafi do" rafi-attempt
              "what is wrong with the fan" nut-state
              "what has rafi chosen" play-plan}
    :village v))

(setv common
  #("ask rafi to try the pedal"
    "ask rafi what he wants"
    "what can rafi do"
    "where is the ribbon"
    "rescue ribbon from the paving"
    "where is the ribbon"
    "spin the wheel of cart"
    "ask jules penn to fetch his spanner"
    "where is the spanner"
    "ask jules to find the catch"
    "what is wrong with the fan"
    "weigh the play ideas with rafi penn"))

(setv roll-route
  #("choose the cart road with rafi"
    "what has rafi chosen"
    "where is the ribbon"
    "hang ribbon on the cart"
    "where is the ribbon"
    "where is the cart"
    "invite rafi to roll the cart"
    "where is the cart"
    "what can rafi do"
    "watch rafi play on his road"
    "finish the road game with rafi"))

(setv fan-route
  #("choose the fan game with rafi"
    "what has rafi chosen"
    "where is the spanner"
    "ask jules to ease the nut"
    "where is the spanner"
    "what is wrong with the fan"
    "what can rafi do"
    "invite rafi to press the pedal"
    "what can rafi do"
    "follow the blue edge with rafi"
    "finish the fan game with rafi"))

(setv walkthroughs
  {"roll-end" (+ common roll-route)
   "fan-end" (+ common fan-route)})

(setv optional-talk
  #("ask rafi what fell"
    "ask jules about his spanner"
    "ask jules about bigger wheels"
    "ask rafi about the blue edge"))

(setv optional-walkthroughs
  {"roll-end" (+ common optional-talk roll-route)
   "fan-end" (+ common optional-talk fan-route)})
