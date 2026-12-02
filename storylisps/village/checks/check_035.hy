"The Drying Line Game, a Coppermead story about making room to play."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story])

(setv village (Village)
      period "summer-afternoon"
      clip (village.fact "nettle-washhouse-clothes-rail-spring-clip")
      rail (village.one clip.id "kept-at")
      sock-shelf (village.fact "nettle-washhouse-loose-sock-shelf")
      sock-slip (village.fact "nettle-washhouse-loose-sock-shelf-stock-slip")
      yard (village.fact "nettle-washhouse-drying-yard")
      marker (village.fact "nettle-washhouse-drying-yard-location-marker")
      basket (village.fact "nettle-washhouse-kit-peg-basket")
      washhouse (village.one basket.id "kept-at")
      nettle (village.one washhouse.id "street")
      shed (village.fact "bell-play-shed")
      hoop-shelf (village.fact "bell-play-shed-hoop-shelf")
      hoop-slip (village.fact "bell-play-shed-hoop-shelf-stock-slip")
      crate (village.fact "bell-play-shed-chalk-crate")
      copper (village.one shed.id "street")
      mika (village.one washhouse.id "stewards")
      ren (village.one shed.id "stewards")
      jay (village.fact "jay-north")
      safa (village.fact "safa-ames")
      socks (get sock-slip.fields "count")
      hoops (get hoop-slip.fields "count")
      hoop "wooden-hoop"
      chalk "short-chalk"
      notice "game-notice"
      yard-peg "yard-toss-peg"
      chalk-stone "chalk-game-stone"
      gate-board "shed-gate-board")

(assert (= (jay.one "parent") mika.id))
(assert (in ren.id (mika.targets "neighbor")))
(assert (and (washhouse.allowed? "manage" mika.id) (shed.allowed? "manage" ren.id)))
(assert (= (get washhouse.fields "address") "46 Nettle End"))
(assert (= (get shed.fields "address") "48 Copper Way"))
(assert (in copper.id (nettle.targets "joins")))
(for [room [rail sock-shelf yard]]
  (assert (= (room.one "building") washhouse.id))
  (assert (= (get room.fields "access") "public")))
(for [room [hoop-shelf crate]]
  (assert (= (room.one "building") shed.id))
  (assert (= (get room.fields "access") "staff")))
(assert (= (get yard.fields "setting") "outside"))
(for [[item owner room slot purpose steward]
      [[clip washhouse rail "shelf" "clip" mika]
       [sock-slip washhouse sock-shelf "shelf" "count" mika]
       [marker washhouse yard "shelf" "mark" mika]
       [basket washhouse washhouse "hook" "hang" mika]
       [hoop-slip shed hoop-shelf "shelf" "count" ren]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (= (get item.fields "use") purpose))
  (assert (item.allowed? "shift" steward.id))
  (assert (not (item.allowed? "take" jay.id))))
(assert (= (get crate.fields "use") "mark"))

(defn game-answer [world]
  (setv position (.get world.positions notice))
  (cond
    (= position clip.id) "One hoop at the short end of Drying Yard. The rest of the yard is for washing."
    (= position gate-board) "Chalk jumps in the forecourt of Bell Play Shed. The whole Drying Yard stays open for washing."
    True "No place has been agreed for the game yet."))

(defn hoop-count [world]
  (setv count (if (= (.get world.positions hoop) hoop-shelf.id) hoops (- hoops 1)))
  (+ "There are " (str count) " hoops at the shed."
     (if (= count hoops) "" " Ren lent the other hoop for the game.")))

(setv DryingLineGame
  (connected-story
    "The Drying Line Game" rail.id
    (+ "You are Jay North. At " (get washhouse.fields "address")
       " a shirt on the Clothes Rail fills with air each time somebody opens the door. Safa is counting the seconds it takes to go flat. "
       "You promised her a game after lunch, and she wants one that people with a basket can stop and join. "
       "Mika says the path past the washing has to stay clear. You look from the rail to the yard door and try to work out how much room a game actually takes.")
    "Ask Mika what space the washhouse needs, then talk to Ren about one hoop in the yard or a chalk game by the shed."
    {"set-short-game" #("one-hoop-in-the-yard"
      "Safa rolls the hoop back to you instead of calling out a score. A woman with a basket steps through the gap without stopping. When she comes back empty-handed she asks if she can have the next go.")
     "draw-shed-game" #("chalk-at-the-shed"
      "Safa jumps the two chalk marks in one go and stops with her heels just inside the last line. Back at the washhouse the basket goes from hand to hand. Nobody has to ask who gets to stand where.")}
    #((Beat "heard-mika" "ask-mika-for-space" mika.id
        (+ "“Could we play at the short end?” you ask. Mika pushes the shirt back from the gap. “Maybe, if a person carrying a sheet can still get through without turning sideways. "
           "Look at the stock slip before you tell me everyone has gone home. I still have a basket of pegs on its hook and washing going out to the yard.”")
        "Mika asked Jay to leave room for people carrying washing, and pointed out the loose sock list and peg basket."
        :pattern "ask ?thing about room for a game")
      (Beat "read-socks" "read-sock-list" sock-slip.id
        (+ "You look up at the " (sock-slip.attribute "hue" period) " stock slip above "
           sock-shelf.name ". There are " (str socks) " loose socks on it. Safa calls from the doorway. "
           "“Do they have to come back " (str socks) " times?” “That many socks,” you say. “Could be one person who loses all their socks.” She counts on her fingers anyway.")
        "The stock slip lists loose socks still waiting to be claimed, so the washhouse must keep access open."
        :after #("heard-mika") :reveal #(#(safa.id sock-shelf.id)) :pattern "read the pickup list at ?thing")
      (Beat "walked-lane" "check-drying-lane" marker.id
        (+ "You start beside the " (marker.attribute "base" period) " yard marker and walk the long way a basket would go. "
           "At the door Safa puts her elbows out to stand in for someone carrying a sheet. You both fit while she stands at the short end, but when she takes two steps back to throw, your elbows meet. "
           "“A roll would fit,” she says. “A throw wouldn't.”")
        "Jay and Safa found room at the short end for a slow roll while leaving the full walking lane free."
        :after #("read-socks") :reveal #(#(safa.id yard.id)) :pattern "walk the laundry lane from ?thing")
      (Beat "heard-ren" "ask-ren-for-game" ren.id
        (+ "Ren waits outside " (get shed.fields "address") " while you tell him about the elbows. "
           "He looks through the doorway at " hoop-shelf.name " and reads its stock slip aloud. “" (str hoops)
           " hoops. I can lend one, if you're rolling it and keeping it at the short end.” "
           "He pushes the door a little farther open and points past " crate.name ". “Or I can bring out a bit of chalk. "
           "We can draw a game here in the forecourt, out of the road. That would leave Mika all of the yard.”")
        "Ren checked the Hoop Shelf stock slip and offered one hoop or a piece of chalk from the staff side."
        :after #("walked-lane") :pattern "ask ?thing what game would fit")
      (Beat "borrowed-hoop" "ask-ren-for-a-hoop" ren.id
        (+ "“I'd like people to join while they wait for washing,” you say. Ren goes inside and brings back a hoop just wide enough to hold under one arm. "
           "“Tell them to roll it,” he says. “If the first person throws, the next one thinks throwing is the rule.” "
           "He checks the rim with his thumb and hands it over.")
        "Ren lent one hoop from Hoop Shelf for a rolling game."
        :group "game-material" :after #("heard-ren") :reveal #(#(hoop "pack"))
        :pattern "borrow one hoop from ?thing")
      (Beat "clipped-yard-notice" "ask-mika-to-clip-notice" mika.id
        (+ "You put the hoop upright next to your knee and show Mika where the elbow test worked. Mika lifts the "
           (basket.attribute "base" period) " peg basket off its hook. “I'll put this beside the marker, where you stop. The pegs stay within reach and nobody will think the game goes any farther.” "
           "You write ROLL HERE and an arrow on a scrap of card. Mika brings the " (clip.attribute "base" period)
           " spring clip out from Clothes Rail and fastens the card beside the marker.")
        "Mika moved the peg basket and spring clip to the yard marker and posted Jay's rolling sign outside the washing lane."
        :after #("borrowed-hoop") :carry #(hoop)
        :reveal #(#(clip.id marker.id) #(notice clip.id) #(basket.id yard.id))
        :pattern "ask ?thing to mark the short end")
      (Beat "set-short-game" "set-yard-hoop" yard-peg
        (+ "You lay the hoop around the low peg at the short end. Safa stands by the sign and gives herself a practice roll. "
           "The hoop drops on its side before the marker. When she goes after it, both her feet stay on the game side. "
           "“I could do that with a sock in my hand,” she says. She brings the hoop back to the peg. “Let's see who can.”")
        "Jay set up the one-hoop game at the short end of the yard, clear of the path to the laundry."
        :after #("clipped-yard-notice") :carry #(hoop) :reveal #(#(hoop yard-peg))
        :pattern "set the hoop by ?thing")
      (Beat "borrowed-chalk" "ask-ren-for-chalk" ren.id
        (+ "“Mika might need to open the other line,” you tell Ren. “Let's draw something here.” "
           "He brings a short piece of chalk out from the crate, and breaks the soft end off with a fingernail. "
           "“Start where a person can see you from the door,” he says. “Give Safa a short jump and give yourself a longer one. They don't both have to be the same game.”")
        (+ "Ren offered chalk from Chalk Crate and left all " (str hoops) " hoops at the shed.")
        :group "game-material" :after #("heard-ren") :reveal #(#(chalk "pack"))
        :pattern "ask ?thing for chalk")
      (Beat "signed-laundry-only" "ask-mika-for-a-direction-card" mika.id
        (+ "“We'll use the shed forecourt,” you tell Mika. “Can we leave a word for people looking for us?” "
           "Mika sets the last peg back in the basket. “Take a card to the shed. Anyone who wants washing already knows to come straight in here.” "
           "Safa leans over the counter and holds the card steady while you write CHALK GAME AT THE PLAY SHED. She asks for one more line. “Put that it's all right to watch first.”")
        "Mika kept the laundry equipment in place and gave Jay a sign to post at the play shed."
        :after #("borrowed-chalk") :reveal #(#(notice "pack") #(safa.id rail.id))
        :pattern "tell ?thing the game is moving")
      (Beat "draw-shed-game" "draw-a-chalk-game" chalk-stone
        (+ "You draw a short pair of steps on the flat stone and space the second pair farther apart. Safa tries the first pair without having to jump over the last line. "
           "You put the chalk down at the side so the next person can shift a mark. Ren stands the card by the door with the bottom edge under his board. "
           "A boy stops to watch. Safa looks at your card and says, “That counts as joining too.”")
        "Jay drew a chalk game in the shed forecourt and Ren posted the invitation where people can see it."
        :after #("signed-laundry-only") :carry #(chalk notice)
        :reveal #(#(notice gate-board) #(chalk chalk-stone) #(safa.id copper.id))
        :pattern "draw the game on ?thing"))
    :rooms [rail.id washhouse.id sock-shelf.id yard.id nettle.id copper.id shed.id hoop-shelf.id crate.id]
    :closed [shed.id hoop-shelf.id crate.id]
    :cast {mika.id rail.id ren.id copper.id safa.id yard.id}
    :props {clip.id None sock-slip.id None marker.id None basket.id None hoop-slip.id None
            hoop hoop-shelf.id chalk None notice None yard-peg yard.id chalk-stone copper.id gate-board copper.id}
    :local {hoop (Entity "item" "the wooden hoop" #("hoop") "The wooden hoop is light enough to roll with one hand.")
            chalk (Entity "item" "the piece of chalk" #("chalk") "There is enough chalk for short and long jumps.")
            notice (Entity "item" "the game notice" #("notice") "The lettering is wide enough to read without getting in anyone's way.")
            yard-peg (Entity "feature" "the short-end peg" #("peg") "The peg stands on the game side of the marker.")
            chalk-stone (Entity "feature" "the flat stone" #("stone") "The stone is flat and dry in the forecourt, clear of the road.")
            gate-board (Entity "feature" "the gate board" #("board") "The bottom edge can hold a card at the shed door.")}
    :aliases {mika.id #("mika") ren.id #("ren") safa.id #("safa") clip.id #("spring clip")
              sock-slip.id #("sock slip") marker.id #("yard marker") basket.id #("peg basket")}
    :fixtures [clip.id sock-slip.id marker.id basket.id hoop-slip.id]
    :open-holders {clip.id "on" marker.id "on" yard-peg "on" chalk-stone "on" gate-board "on"}
    :details {rail.id "The rail rattles softly when the back door opens."
              washhouse.id "The peg basket hangs inside the door beside a clear gap for people carrying washing."
              sock-shelf.id "The shelf is just under the place where people set their baskets down to look for socks."
              yard.id "The dry short end and the washing lane meet at the yard marker. There is room to stop without stepping into the lane."
              nettle.id (+ "You can reach the washhouse directly from " nettle.name ". Its address is " (get washhouse.fields "address") ".")
              copper.id (+ "Ren is outside " shed.name " at " (get shed.fields "address") ". A flat stone lies clear of the road.")
              clip.id (+ "The " (clip.attribute "base" period) " clip holds a folded card without tearing it.")
              sock-slip.id (+ "The slip lists " (str socks) " loose socks awaiting pickup.")
              marker.id "The marker faces the lane. A person with a basket can pass on its far side."
              basket.id "People take their pegs from the basket one handful at a time."
              ren.id (+ "Ren keeps his " (ren.attribute "coat" period) " coat across his arm while he watches the door.")}
    :answers {"where are we playing" game-answer
              "how many hoops are still at the shed" hoop-count
              "where is the game notice" (fn [world] (at-item world notice))
              "where is the peg basket" (fn [world] (at-item world basket.id))
              "where is the wooden hoop" (fn [world] (at-item world hoop))
              "where is safa" (fn [world] (at-item world safa.id))}
    :village village))

(setv questions
  {"set-short-game" [["Where are we playing?" "One hoop at the short end"]
                     ["How many hoops are still at the shed?" (+ "There are " (str (- hoops 1)) " hoops")]
                     ["Where is the game notice?" "on Clothes Rail spring clip"]
                     ["Where is the peg basket?" "at Drying Yard"]
                     ["Where is the wooden hoop?" "on the short-end peg"]
                     ["Where is Safa?" "at Drying Yard"]]
   "draw-shed-game" [["Where are we playing?" "Chalk jumps in the forecourt"]
                     ["How many hoops are still at the shed?" (+ "There are " (str hoops) " hoops")]
                     ["Where is the game notice?" "on the gate board"]
                     ["Where is the peg basket?" "at Nettle Washhouse"]
                     ["Where is the wooden hoop?" "at Hoop Shelf"]
                     ["Where is Safa?" "at Copper Way"]]})

(when (= __name__ "__main__") (run-story-check DryingLineGame questions))
